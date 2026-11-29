import { useLayoutEffect, useRef } from "react";
import { countLines, fitScale } from "./fit-text";
import "./fit-text.css";

/**
 * A heading's words (a name a writer gives: a place, a term, an item, a chapter), set to fit the heading
 * (docs/02_TECH_ARCHITECTURE.md「見出しの字の収め方」): they wrap as any Japanese text, and take the largest size, from the heading's own down to `minScale` of it, that keeps them to one line; failing that, the
 * heading's own size on two balanced lines (up to `maxLines`, then smaller). Put it inside the heading element, which
 * keeps its own size, font and width: the words are measured against the heading's width, so the heading must not take
 * its width from its words. Refits when the heading's width or size (the 文字の大きさ setting) changes, and when a web
 * font arrives. Where nothing can be measured (a hidden heading, the tests' DOM), the words stay at the heading's size.
 */
export function FitText({ text, className, minScale = 0.8, maxLines = 2 }: { text: string; className?: string; minScale?: number; maxLines?: number }) {
  const ref = useRef<HTMLSpanElement>(null);
  useLayoutEffect(() => {
    const words = ref.current;
    const heading = words?.parentElement;
    if (!words || !heading) return;
    let seen = "";
    const fit = () => {
      const width = heading.clientWidth;
      const basePx = Number.parseFloat(getComputedStyle(heading).fontSize);
      const key = `${width}/${basePx}`;
      if (key === seen) return;
      seen = key;
      words.style.removeProperty("--fit-scale");
      if (width === 0 || !(basePx > 0) || typeof document.createRange !== "function") return;
      const range = document.createRange();
      range.selectNodeContents(words);
      if (typeof range.getClientRects !== "function") return;
      // Each scale is laid out once (a layout of the page each time); the heading's own size (1) is the words without a
      // scale of their own, as they are after the removal above, so it needs no change of style before it is measured.
      const measured = new Map<number, number>();
      const linesAt = (scale: number) => {
        const known = measured.get(scale);
        if (known !== undefined) return known;
        if (scale === 1) words.style.removeProperty("--fit-scale");
        else words.style.setProperty("--fit-scale", String(scale));
        const count = countLines(Array.from(range.getClientRects()));
        measured.set(scale, count);
        return count;
      };
      if (linesAt(1) === 0) {
        words.style.removeProperty("--fit-scale");
        return;
      }
      const scale = fitScale(basePx, linesAt, { minScale, maxLines });
      if (scale === 1) words.style.removeProperty("--fit-scale");
      else words.style.setProperty("--fit-scale", String(scale));
    };
    fit();
    const refit = () => { seen = ""; fit(); };
    // Fitted on the next frame, not inside the observer: the fit changes the heading's height, which inside the
    // observer's callback is a size change it cannot deliver in the same frame (「ResizeObserver loop completed with
    // undelivered notifications」, an error on the page).
    let frame = 0;
    const observer = typeof ResizeObserver === "function"
      ? new ResizeObserver(() => { cancelAnimationFrame(frame); frame = requestAnimationFrame(fit); })
      : undefined;
    observer?.observe(heading);
    document.fonts?.addEventListener?.("loadingdone", refit);
    return () => {
      cancelAnimationFrame(frame);
      observer?.disconnect();
      document.fonts?.removeEventListener?.("loadingdone", refit);
    };
  }, [text, minScale, maxLines]);
  return <span ref={ref} className={className ? `fit-text ${className}` : "fit-text"}>{text}</span>;
}
