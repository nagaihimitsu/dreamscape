import type { ComponentProps } from "react";
import { ExhibitShowLayer } from "./ExhibitShow";
import { ItemOutLayer } from "./ItemOut";
import { ItemShowLayer } from "./ItemShow";
import { PhotoShowLayer, RecallLayer } from "./LineStage";
import { NameCutInPlate } from "./NameCutIn";
import { WeatherLayer } from "./SceneAtmosphere";

/**
 * The layers every talk's scene (a date, a guide, an epilogue, a quiz's talk, an encounter) lays over its picture, in
 * the one order they stack in: the weather, a remembered picture (# recall:), a photo shown large (# photo:), an exhibit
 * of 旅の展示室 (# exhibit:), the name cut-in (# cutin: name), the line's item on its card (# item_show:) and the item taken
 * out (# item_out:).
 */
export function SceneOverlays({ weather, recall, photo, exhibit, nameCut, itemShow, aboveHeads, quiet, itemOut }: {
  weather: ComponentProps<typeof WeatherLayer>["weather"];
  recall: ComponentProps<typeof RecallLayer>["imageId"];
  photo: ComponentProps<typeof PhotoShowLayer>["photo"];
  exhibit: ComponentProps<typeof ExhibitShowLayer>["exhibit"];
  nameCut: ComponentProps<typeof NameCutInPlate>["cutIn"];
  itemShow: ComponentProps<typeof ItemShowLayer>["itemId"];
  aboveHeads?: ComponentProps<typeof ItemShowLayer>["aboveHeads"];
  quiet: boolean;
  itemOut: ComponentProps<typeof ItemOutLayer>["card"];
}) {
  return <>
    <WeatherLayer weather={weather} />
    <RecallLayer imageId={recall} />
    <PhotoShowLayer photo={photo} />
    <ExhibitShowLayer exhibit={exhibit} />
    <NameCutInPlate cutIn={nameCut} />
    <ItemShowLayer itemId={itemShow} aboveHeads={aboveHeads} quiet={quiet} />
    <ItemOutLayer card={itemOut} quiet={quiet} />
  </>;
}
