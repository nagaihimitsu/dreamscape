import type * as L from "leaflet";
import type { Leaflet } from "./leaflet";
import { OSM_TILES } from "./PlaceMap";

/**
 * A still Leaflet map over the OSM tiles, for the maps that only show (the night's route NightRecap.tsx, the place
 * card's PlaceInsetMap.tsx, the ride's TravelTransition.tsx): no controls, no drag or zoom, nothing to focus (a swipe
 * over it scrolls the page).
 */
type StillMapOptions = {
  /** More of Leaflet's map options (e.g. `zoomSnap: 0`). */
  map?: L.MapOptions;
  /**
   * With the OSM credit on the map, without Leaflet's prefix: its link stays the one thing a reader can reach, as the
   * tiles and marks are pictures only (the map pane aria-hidden). `onTilesFailed` is told once, at the second tile that
   * fails. Without it, no credit (the caller shows its own) and nothing is told.
   */
  credit?: { onTilesFailed: () => void };
  /** Size the map again whenever its frame changes size. */
  watchSize?: boolean;
};

/** The map in `frame`, with its tiles; `remove` takes it away (and stops watching its frame). */
export function stillMap(L: Leaflet, frame: HTMLElement, { map: more, credit, watchSize = false }: StillMapOptions): { map: L.Map; remove: () => void } {
  const map = L.map(frame, {
    zoomControl: false, ...(credit ? {} : { attributionControl: false }), dragging: false, touchZoom: false, doubleClickZoom: false,
    scrollWheelZoom: false, boxZoom: false, keyboard: false, ...more,
  });
  if (credit) {
    map.attributionControl.setPrefix(false);
    map.getPane("mapPane")?.setAttribute("aria-hidden", "true");
    let errors = 0;
    L.tileLayer(OSM_TILES.url, { maxZoom: 19, attribution: OSM_TILES.attribution }).on("tileerror", () => {
      if (++errors === 2) credit.onTilesFailed();
    }).addTo(map);
  } else {
    L.tileLayer(OSM_TILES.url, { maxZoom: 19 }).addTo(map);
  }
  const resized = watchSize ? new ResizeObserver(() => map.invalidateSize()) : null;
  resized?.observe(frame);
  return {
    map,
    remove: () => {
      resized?.disconnect();
      map.remove();
      // As PlaceMap: a zoom animation's timer that remove() leaves running would move the removed panes.
      (map as unknown as { _animatingZoom?: boolean })._animatingZoom = false;
    },
  };
}
