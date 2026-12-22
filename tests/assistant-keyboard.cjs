// node tests/assistant-keyboard.cjs (Playwright + Chromium; or set CHROMIUM_PATH)
// No app server, login, or account data. Only browser metrics are simulated.
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const ts = require('typescript');
const { chromium } = require('playwright');
const read = name => fs.readFileSync(path.join(__dirname, '../app', name), 'utf8');
const hook = ts.transpileModule(read('_components/useVisualViewport.ts'), {
  compilerOptions: { module: ts.ModuleKind.CommonJS, target: ts.ScriptTarget.ES2020 },
}).outputText;
const staff = `<div class="toolbar"><button>New chat</button><select><option>Chat</option></select></div>
  <div class="assistant-chat-messages"></div><form class="assistant-composer">
  <div class="assistant-composer-row"><button>+</button><textarea rows="1"></textarea><button>Send</button></div></form>
  <details class="assistant-info"><summary>About</summary></details>`;
const fixtures = {
  proprietor: `<main class="assistantShell"><header class="assistantTopbar"><button class="assistantMenu"></button></header>
    <div class="assistantConversation"></div><form class="assistantComposer"><textarea rows="3"></textarea>
    <div class="assistantComposerFoot"><button class="assistantSend">Send</button></div></form></main>`,
  page: `<div style="height:70px"></div><div class="assistant-simple-page"><header class="assistant-page-brand">My Assistant</header>${staff}<p class="assistant-back-link">Back</p></div>`,
  floating: `<div class="assistant-panel-backdrop"><div class="assistant-panel"><div class="assistant-panel-top">My Assistant</div><div class="assistant-chat-shell">${staff}</div></div></div>`,
};
async function run() {
  const browser = await chromium.launch({ executablePath: process.env.CHROMIUM_PATH });
  try {
    console.log('Chromium', browser.version());
    const page = await browser.newPage({ viewport: { width: 360, height: 800 }, hasTouch: true, isMobile: true,
      userAgent: 'Mozilla/5.0 (Linux; Android 15; SM-A075F; wv)', reducedMotion: 'reduce' });
    for (const [name, html] of Object.entries(fixtures)) {
      await page.goto('about:blank');
      await page.setContent(`<!doctype html><meta name="viewport" content="width=device-width,initial-scale=1"><style>
        * {box-sizing:border-box} body {margin:0} ${read('assistant.css')} ${read('staff-assistant.css')}
        ${read('_components/StaffChats.module.css')}</style>${html}<div style="height:1500px"></div>`);
      await page.evaluate(({ hook, name }) => {
        const vv = Object.assign(new EventTarget(), { width: 360, height: 800, offsetTop: 0, offsetLeft: 0, scale: 1 });
        const vk = Object.assign(new EventTarget(), { boundingRect: new DOMRect() });
        Object.defineProperty(window, 'visualViewport', { value: vv, configurable: true });
        Object.defineProperty(navigator, 'virtualKeyboard', { value: vk, configurable: true });
        const api = {}, cleanups = [];
        new Function('exports', 'require', hook)(api, () => ({ useEffect: fn => cleanups.push(fn()) }));
        api.useVisualViewport();
        if (name === 'floating') { api.useVisualViewport(); cleanups.pop()(); }
        window.cleanup = cleanups.pop();
        window.simulate = (height, offset, overlay) => {
          vv.height = height; vv.offsetTop = offset;
          vk.boundingRect = new DOMRect(0, 800 - overlay, 360, overlay);
          if (overlay) vk.dispatchEvent(new Event('geometrychange'));
          else vv.dispatchEvent(new Event(offset ? 'scroll' : 'resize'));
        };
      }, { hook, name });
      const measure = () => page.evaluate(async () => {
        await new Promise(done => requestAnimationFrame(() => requestAnimationFrame(done)));
        const form = document.querySelector('form').getBoundingClientRect();
        const frame = document.querySelector('.assistantShell,.assistant-simple-page,.assistant-panel-backdrop');
        const matrix = new DOMMatrix(getComputedStyle(frame).transform === 'none' ? undefined : getComputedStyle(frame).transform);
        return { bottom: form.bottom, top: form.top, dy: matrix.m42, open: document.documentElement.hasAttribute('data-assistant-keyboard') };
      });
      const start = await measure();
      for (const [mode, height, offset, overlay, lift] of [
        ['Chrome', 480, 0, 0, 320], ['overlay', 800, 0, 320, 320], ['both', 480, 0, 320, 320],
        ['pan', 480, 90, 0, 230], ['layout', 480, 0, 0, 0], ['silent', 800, 0, 0, 352],
      ]) {
        await page.evaluate(() => document.querySelector('textarea').focus({ preventScroll: true }));
        if (mode === 'layout') await page.setViewportSize({ width: 360, height: 480 });
        await page.evaluate(([h, o, k]) => { if (o) scrollTo(0, 120); simulate(h, o, k); }, [height, offset, overlay]);
        if (mode === 'silent' || mode === 'layout') await page.waitForTimeout(550);
        const m = await measure();
        const edge = (mode === 'layout' ? 480 : 800) - lift;
        console.log(name, mode, m, 'keyboard top', edge);
        assert(m.open && m.dy === -lift && m.top >= offset && m.bottom <= edge && edge - m.bottom <= 25);
        if (mode === 'Chrome') {
          // Android Back can dismiss the keyboard without blurring the field.
          await page.evaluate(() => simulate(800, 0, 0));
          await page.waitForTimeout(500);
          assert.deepEqual(await measure(), start, `${name} keyboard dismissed while focused`);
        }
        await page.evaluate(() => { document.querySelector('textarea').blur(); simulate(800, 0, 0); scrollTo(0, 0); });
        if (mode === 'layout') await page.setViewportSize({ width: 360, height: 800 });
        assert.deepEqual(await measure(), start, `${name} ${mode} blur`);
      }
      assert(await page.evaluate(() => { cleanup(); return !document.documentElement.style.getPropertyValue('--assistant-keyboard-height'); }));
    }
  } finally { await browser.close(); }
}
run().catch(error => { console.error(error); process.exitCode = 1; });
