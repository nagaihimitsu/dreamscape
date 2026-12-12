import { useLayoutEffect, useSyncExternalStore } from "react";

/**
 * Whether motion is reduced: one state (2026-12-13 user decision 「全部止める」: the game's 「演出を短縮する」 stops what the
 * system's reduced motion stops, in the same way). It is on while the system's reduced motion is on or a screen's
 * 「演出を短縮する」 is (`useGameMotionSetting`), and the page's root (`<html>`) carries `.reduce-motion` while it is on:
 * the stylesheets ask for that class alone, the code asks here (`motionReduced`, or `useMotionReduced` to follow it as it
 * changes). Debug's 音と演出の見本 puts the class on its own stage as well (its own 「演出を短縮する」), which
 * `motionReduced`'s `at` reads.
 */
const ROOT_CLASS = "reduce-motion";
const QUERY = "(prefers-reduced-motion: reduce)";
/** The screens that hold a 「演出を短縮する」 now, and whether it is on in each (the title and the game hand over in turn). */
const gameSettings = new Map<symbol, boolean>();
const listeners = new Set<() => void>();
let watching = false;

/** The system's reduced motion alone (what the game's 「演出を短縮する」 leaves as it is: the typing of a line). */
export function systemMotionReduced(): boolean {
  return typeof window !== "undefined" && !!window.matchMedia?.(QUERY).matches;
}

function gameMotionReduced(): boolean {
  for (const on of gameSettings.values()) if (on) return true;
  return false;
}

/** The one state: the system's reduced motion or the game's 「演出を短縮する」. */
function reducedNow(): boolean {
  return systemMotionReduced() || gameMotionReduced();
}

function changed() {
  if (typeof document !== "undefined") document.documentElement.classList.toggle(ROOT_CLASS, reducedNow());
  for (const listener of listeners) listener();
}

/**
 * Puts `.reduce-motion` on the page's root and keeps it in step with the system's setting (main.tsx calls it once, before
 * the first screen, so nothing moves before the class is there; Debug's pages and the game alike).
 */
export function watchReducedMotion() {
  if (watching || typeof window === "undefined") return;
  watching = true;
  window.matchMedia?.(QUERY)?.addEventListener?.("change", changed);
  changed();
}

/** A screen's 「演出を短縮する」 (the title's, the game's): while the screen is there and it is on, motion is reduced. */
export function useGameMotionSetting(on: boolean) {
  useLayoutEffect(() => {
    const id = Symbol("reduce-motion");
    gameSettings.set(id, on);
    changed();
    return () => {
      gameSettings.delete(id);
      changed();
    };
  }, [on]);
}

/**
 * Whether motion is reduced now: `setting` (a screen's own 「演出を短縮する」, its `reduceMotion`) or the one state; with
 * `at`, also a `.reduce-motion` around that element (Debug's 音と演出の見本 puts the class on its own stage).
 */
export function motionReduced(setting = false, at?: Element | null): boolean {
  if (setting || reducedNow()) return true;
  if (typeof document === "undefined") return false;
  return at ? at.closest(`.${ROOT_CLASS}`) !== null : document.documentElement.classList.contains(ROOT_CLASS);
}

function subscribe(listener: () => void) {
  listeners.add(listener);
  const query = typeof window !== "undefined" ? window.matchMedia?.(QUERY) : undefined;
  query?.addEventListener?.("change", listener);
  return () => {
    listeners.delete(listener);
    query?.removeEventListener?.("change", listener);
  };
}

/** `motionReduced(setting)`, followed as it changes (the system's setting turned on or off while a screen shows). */
export function useMotionReduced(setting = false): boolean {
  const reduced = useSyncExternalStore(subscribe, reducedNow, () => false);
  return setting || reduced;
}
