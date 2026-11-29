import backdrop from "./generated/title-backdrop.json";

type Backdrop = { captionJa?: string; fallback?: string; imagePath?: string | null; imagePosition?: { x: number; y: number } };

/**
 * The title's scene under a journey without title art (and its fallback under one with it): the shared default background
 * (default-background.ts), written alone by content:build (scripts/content-outputs.ts TITLE_BACKDROP_FILE) so the title
 * reads it without the game's files and shows before they are in (EarlyTitle.tsx). Its picture is its `imagePath` (the
 * default background names no registered photograph).
 */
export const titleBackdrop: Backdrop = backdrop;
