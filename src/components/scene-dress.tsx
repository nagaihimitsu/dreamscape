import { createContext, useContext, useMemo } from "react";
import type { ReactNode } from "react";

/**
 * The scene and city that dress the figures on a stage (resolveCharacterCostume: the heroine's outfit from the wardrobe,
 * another person's from their `sceneCostumes`, as Kamla's pink saree in the Jaipur finale). Each story screen gives it
 * once around its stage (SceneDress), so every picture of a figure there (CharacterPortrait, CharacterFace,
 * CharacterFigure: the portraits, the faces by the quiz card, the figures a mini-game puts on its field) wears what the
 * scene gives, as the background loading names it (src/media/scene-media.ts SceneLook). Empty outside a scene: no
 * scene's outfit, the city's when a note names it (HeroineNote).
 */
export type SceneDressing = {
  /** A date's ID, a battle's ID, a guide's landmark, an encounter's or an epilogue's scene (the wardrobe's `scenes` keys). */
  sceneId?: string;
  cityId?: string;
};

const SceneDressContext = createContext<SceneDressing>({});

export const useSceneDress = (): SceneDressing => useContext(SceneDressContext);

/** Dresses the figures drawn inside it by `sceneId` and `cityId`. */
export function SceneDress({ sceneId, cityId, children }: SceneDressing & { children: ReactNode }) {
  const dressing = useMemo(() => ({ sceneId, cityId }), [sceneId, cityId]);
  return <SceneDressContext value={dressing}>{children}</SceneDressContext>;
}
