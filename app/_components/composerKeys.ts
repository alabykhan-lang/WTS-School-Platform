
/**
 * Composer Enter behaviour.
 * Desktop: Enter sends once, Shift+Enter is a newline.
 * Touch/coarse pointer: Enter is the keyboard's newline key and NEVER
 * sends — the Send button sends. Android/Gboard Shift is one-shot
 * capitalisation, so Shift then Enter arrives with shiftKey=false;
 * treating touch Enter as send is exactly the reported bug.
 */
export type ComposerKey = {
  key: string;
  shiftKey?: boolean;
  isComposing?: boolean;
  keyCode?: number;
  coarsePointer?: boolean;
  shiftHeld?: boolean;
};

export function shouldSendOnEnter(event: ComposerKey): boolean {
  if (event.key !== "Enter") return false;
  if (event.shiftKey || event.shiftHeld) return false;
  if (event.isComposing || event.keyCode === 229) return false;
  if (event.coarsePointer) return false;
  return true;
}

export function isCoarsePointer(): boolean {
  if (typeof window === "undefined") return false;
  return window.matchMedia?.("(pointer: coarse)").matches === true

}

/** True only when the form was submitted by its Send button, not Enter. */
export function submittedByButton(event: { nativeEvent?: unknown }): boolean {
  const native = event.nativeEvent as { submitter?: unknown } | undefined;
  if (!native || !("submitter" in native)) return true;
  return Boolean(native.submitter);
}
