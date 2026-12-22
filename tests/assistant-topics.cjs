// Run from repo root with @electric-sql/pglite, esbuild, playwright on NODE_PATH.
// Real migration in isolated Postgres, real hook in Chromium; no school data.
const {PGlite} = require('@electric-sql/pglite');
const {chromium} = require('playwright');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const uuid = () => crypto.randomUUID();
(async () => {
  const db = new PGlite();
  await db.exec(`create schema wts_internal; create role anon; create role authenticated; create role service_role;
    create table public.school_identity_accounts(id uuid primary key);
    create table public.school_identity_sessions(id uuid, identity_account_id uuid, revoked_at timestamptz, expires_at timestamptz);`);
  await db.exec(fs.readFileSync('supabase/migrations/20261222220000_assistant_topics.sql','utf8'));
  const a = uuid(), b = uuid();
  for (const id of [a,b]) {
    await db.query('insert into public.school_identity_accounts values ($1)',[id]);
    await db.query("insert into public.school_identity_sessions values ($1,$2,null,now()+interval '1 hour')", [uuid(),id]);
  }
  async function call(account, surface='staff', owner=null, id=null, revision=null, topic=null) {
    return (await db.query(`select public.assistant_topics_api((select id from public.school_identity_sessions where identity_account_id=$1),$2,$3,$4,$5,$6) result`,[account,surface,owner,id,revision,topic])).rows[0].result;
  }
  assert.equal((await call(uuid())).ok,false);
  const bundle = require('esbuild').buildSync({stdin:{contents:`import React from 'react';import {createRoot} from 'react-dom/client';
    import {useChats} from './app/_components/useChats';
    function Test(){window.c=useChats('staff', true);return null}createRoot(document.body).render(React.createElement(Test));`,resolveDir:process.cwd()},bundle:true,write:false}).outputFiles[0].text;
  const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH,args:['--no-sandbox']});
  try {
    const page=await browser.newPage();
    await page.route('https://test.invalid/**',async route=>{
      if(route.request().method()==='GET')return route.fulfill({contentType:'text/html',body:'<body></body>'});
      const {surface,owner,id,revision,topic}=route.request().postDataJSON();
      await route.fulfill({json:await call(a,surface,owner,id,revision,topic && {...topic,id})});
    });
    const load=async()=>{await page.goto('https://test.invalid/'); await page.addScriptTag({content:bundle});await page.waitForFunction(()=>window.c?.ready)};
    async function step(fn){await page.evaluate(fn);await page.waitForTimeout(60);await page.waitForFunction(()=>!c.saving);assert.equal(await page.evaluate(()=>c.error),'')}
    await load();
    const first=await page.evaluate(()=>c.activeId);
    await step(()=>{const user={role:'user',content:'Algebra',approval:{token:'TEST'}}; c.update(c.activeId,[user]);c.update(c.activeId,[user,{role:'assistant',content:'Equations'}])});
    const saved=(await call(a)).threads[0];
    assert.equal(saved.messages.length,2);assert.equal(saved.messages[0].approval,undefined);
    assert.deepEqual((await call(b)).threads,[]);assert.deepEqual((await call(a,'management')).threads,[]);
    assert.equal((await call(b,'staff',a,first,saved.revision)).ok,false);
    assert.equal((await call(b,'staff',b,first,saved.revision)).ok,false);
    await step(()=>c.rename(c.activeId,'Maths'));
    assert.equal((await call(a,'staff',a,first,saved.revision,saved)).ok,false);
    await step(()=>c.create());await step(()=>c.update(c.activeId,[{role:'user',content:'Biology'}]));
    await load();assert.equal(await page.evaluate(()=>c.threads.find(t=>t.id===c.activeId).title),'Biology');
    await step(()=>c.select(c.threads.find(t=>t.title==='Maths').id));await load();
    assert.equal(await page.evaluate(()=>c.activeId),first);
    await step(()=>c.archive(c.activeId));await load();assert.notEqual(await page.evaluate(()=>c.activeId),first);
    await step(()=>c.archive(c.threads.find(t=>t.archived).id));await step(()=>c.remove(c.threads.find(t=>t.title==='Maths').id));
    await load();assert.deepEqual(await page.evaluate(()=>c.threads.map(t=>t.title)),['Biology']);
    await db.query('update public.school_identity_sessions set revoked_at=now()');assert.equal((await call(a)).ok,false);
    console.log('PASS: prompt/reply ordering, redaction, new, rename, switch, reload, archive/restore, delete, owner/surface isolation, stale writes and revocation');
  } finally {await browser.close();await db.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
