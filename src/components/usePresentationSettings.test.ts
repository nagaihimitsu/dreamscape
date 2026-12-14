import { describe, expect, it } from "vitest";
import { readPresentationSettings } from "./usePresentationSettings";

// The display settings of this device (dreamscape.presentation.v1; docs/07): settings that earlier versions stored and this
// one no longer has are ignored when the settings are read, and never make them unreadable.
const stored = (item: Record<string, unknown>) => JSON.stringify({ schemaVersion: 1, reduceMotion: true, ...item });

describe("reading the stored display settings", () => {
  it("reads the settings this version writes", () => {
    const read = readPresentationSettings(stored({ dialogueSpeed: 45, voice: false, bgmVolume: 0.2 }));
    expect(read).toMatchObject({ reduceMotion: true, dialogueSpeed: 45, voice: false, bgmVolume: 0.2, autoSave: true });
  });

  it("ignores the settings earlier versions stored, whatever their values", () => {
    const now = readPresentationSettings(stored({ miniGameAuto: true }));
    for (const old of [
      { confirmChoices: true, readAloud: true, autoReadAloud: false, englishOff: true },
      { confirmChoices: false },
      { readAloud: "yes", englishOff: 1 },
    ]) {
      const read = readPresentationSettings(stored({ miniGameAuto: true, ...old }));
      expect(read).toEqual(now);
      for (const name of Object.keys(old)) expect(read).not.toHaveProperty(name);
    }
  });

  it("reads settings stored before the choices' confirmation went", () => {
    expect(readPresentationSettings(JSON.stringify({ schemaVersion: 1, confirmChoices: true, reduceMotion: false }))).toMatchObject({ reduceMotion: false });
  });

  it("still refuses a setting it does not know", () => {
    expect(readPresentationSettings(stored({ somethingNew: true }))).toBeNull();
  });
});
