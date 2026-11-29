import { PLACE_MARK } from "./place-marks";
import { useEffect, useRef, useState } from "react";
import type * as L from "leaflet";
import { useLeaflet, type Leaflet } from "./leaflet";
import type { TravelPlace } from "../../content/travel-schemas";
import { escapeHtml, markGlyphs, OSM_TILES } from "./PlaceMap";
import { motionReduced } from "../../components/reduced-motion";
import { whenLaidOut } from "./when-laid-out";
import "./place-map.css";
import "./travel-menu.css";
import { t } from "../../i18n";

/** The closest the small map comes (both marks still show with their labels; 2026-11-29: from 16, where two places a
 * street apart drew their marks over each other). */
const INSET_MAX_ZOOM = 18;
/** Room around the marks: the selected place's name above its disc (its 22-px radius, a gap and the name's line),
 * 「現在地」 under its ring and clear of the map's credit. */
const INSET_PADDING = { paddingTopLeft: [36, 48] as L.PointTuple, paddingBottomRight: [36, 48] as L.PointTuple, maxZoom: INSET_MAX_ZOOM };
/** With the selected place to the south, the names change sides: 「現在地」 above its ring, the place's name under
 * its larger disc and clear of the credit. */
const INSET_PADDING_SOUTH = { paddingTopLeft: [36, 40] as L.PointTuple, paddingBottomRight: [36, 60] as L.PointTuple, maxZoom: INSET_MAX_ZOOM };
/** Two places so close that, with room for their names, their marks would meet (the disc's and the ring's drawn radii,
 * 28 and 17 px, and a little air): the names are left out and the marks get that room (2026-11-29 user decision). */
const INSET_CROWDED_PX = 48;
/** Room around the marks without their names: the disc's drawn radius, and under it clear of the map's credit. */
const INSET_PADDING_BARE = { paddingTopLeft: [36, 28] as L.PointTuple, paddingBottomRight: [36, 52] as L.PointTuple, maxZoom: INSET_MAX_ZOOM };
const INSET_FLY_S = 0.4;

const mark = (L: Leaflet, place: TravelPlace, html: string, size: number) => L.marker([place.latitude, place.longitude], {
  icon: L.divIcon({ className: "travel-map-marker-wrap", html, iconSize: [size, size], iconAnchor: [size / 2, size / 2] }),
  interactive: false,
  keyboard: false,
});

/**
 * The introduction card's small map (B案, map ①): the current place and the selected place only, display only (no
 * controls, no drag or zoom, nothing to focus; a swipe over it scrolls the page). It moves to each new selection so
 * both marks show. Its OSM credit stays on it; when the tiles fail, a line under it says so (the cards still choose).
 */
type InsetProps = {
  /** The current place (null when it cannot be found). */
  here: TravelPlace | null;
  /** The selected place. */
  there: TravelPlace;
  /** The selected place's name as the screens write it (placeDisplayName). */
  name: string;
  /** Its mark: ◆ sightseeing, ♥ a date. */
  glyph: string;
  /** The places the party has been to (visited-places.ts): their marks carry the stamp of 「行った場所」. */
  visited?: readonly string[];
  /** Each time the view has settled on the marks (after a move, or its animation): what lies over the map can step aside. */
  onView?: () => void;
};

/** Until Leaflet is loaded (leaflet.ts), the empty frame. */
export function PlaceInsetMap(props: InsetProps) {
  const L = useLeaflet();
  if (L) return <LeafletInsetMap L={L} {...props} />;
  return <div className="place-inset"><div className="place-inset-map" data-testid="place-inset-map" /></div>;
}

function LeafletInsetMap({ L, here, there, name, glyph, visited = [], onView }: InsetProps & { L: Leaflet }) {
  const [tilesFailed, setTilesFailed] = useState(false);
  const container = useRef<HTMLDivElement>(null);
  const mapRef = useRef<L.Map | null>(null);
  const marks = useRef<L.LayerGroup | null>(null);
  const viewed = useRef(false);
  const onViewRef = useRef(onView);
  onViewRef.current = onView;
  // A list made anew each render would redraw the marks (and move the view again): its ids stand for it.
  const visitedKey = visited.join(" ");

  useEffect(() => {
    const frame = container.current;
    if (!frame) return;
    // zoomSnap 0: the view fits the two marks exactly. On whole zoom steps it could come out up to twice as far,
    // and two places far apart drew their marks over each other in the 136-px frame (2026-11-29, Delhi at 320 px).
    const map = L.map(frame, { zoomSnap: 0, zoomControl: false, dragging: false, touchZoom: false, doubleClickZoom: false, scrollWheelZoom: false, boxZoom: false, keyboard: false });
    map.attributionControl.setPrefix(false);
    // Tiles and marks are pictures only: the credit's link stays the one thing a reader can reach.
    map.getPane("mapPane")?.setAttribute("aria-hidden", "true");
    let errors = 0;
    L.tileLayer(OSM_TILES.url, { maxZoom: 19, attribution: OSM_TILES.attribution }).on("tileerror", () => {
      if (++errors === 2) setTilesFailed(true);
    }).addTo(map);
    marks.current = L.layerGroup().addTo(map);
    // Leaflet ends every view change with moveend, an animated one at its end. On the first view the marks are put
    // on the map only after it (the map's whenReady), so they are read a frame later, where they will stay.
    let frameId = 0;
    map.on("moveend", () => {
      cancelAnimationFrame(frameId);
      frameId = requestAnimationFrame(() => onViewRef.current?.());
    });
    mapRef.current = map;
    const resized = new ResizeObserver(() => map.invalidateSize());
    resized.observe(frame);
    return () => {
      cancelAnimationFrame(frameId);
      resized.disconnect();
      map.remove();
      // As PlaceMap: a zoom animation's timer that remove() leaves running would move the removed panes.
      (map as unknown as { _animatingZoom?: boolean })._animatingZoom = false;
      mapRef.current = null;
      marks.current = null;
      viewed.current = false;
    };
  }, []);

  useEffect(() => {
    const map = mapRef.current;
    const group = marks.current;
    const frame = container.current;
    if (!map || !group || !frame) return;
    group.clearLayers();
    // At the current place one mark only: the selected disc with the current place's ring.
    const from = here && here.id !== there.id ? here : null;
    const stamp = (place: TravelPlace) => (visitedKey.split(" ").includes(place.id) ? " is-visited" : "");
    // Each name on the outer side of its mark: the selected place's above its disc and 「現在地」 under its ring, or the
    // other way round when the selected place lies to the south (2026-11-29: two places a street apart north and south
    // put both names between the marks, over the ring).
    const south = !!from && there.latitude < from.latitude;
    if (from) mark(L, from,`<span class="travel-map-marker is-here${stamp(from)}" aria-hidden="true">${markGlyphs(false, false)}</span><span class="travel-map-marker-label${south ? "" : " is-below"}" aria-hidden="true">${t("現在地")}</span>`, 32).addTo(group);
    mark(L, there,`<span class="travel-map-marker is-selected${here && !from ? " is-here" : ""}${stamp(there)}" aria-hidden="true">${markGlyphs(glyph === PLACE_MARK.main, glyph === PLACE_MARK.date)}</span><span class="travel-map-marker-label${south ? " is-below" : ""}" aria-hidden="true">${escapeHtml(name)}</span>`, 44).addTo(group);
    // The view needs the frame's size (in a dialog, a frame or so later).
    return whenLaidOut(frame, () => {
      map.invalidateSize();
      const animate = viewed.current && !motionReduced();
      viewed.current = true;
      if (!from) {
        map.setView([there.latitude, there.longitude], INSET_MAX_ZOOM, { animate });
        return;
      }
      const bounds = L.latLngBounds([[from.latitude, from.longitude], [there.latitude, there.longitude]]);
      const named = south ? INSET_PADDING_SOUTH : INSET_PADDING;
      // How far apart the marks would stand with room for their names.
      const zoom = Math.min(map.getBoundsZoom(bounds, false, L.point(named.paddingTopLeft).add(named.paddingBottomRight)), INSET_MAX_ZOOM);
      const apart = map.project([from.latitude, from.longitude], zoom).distanceTo(map.project([there.latitude, there.longitude], zoom));
      const crowded = apart < INSET_CROWDED_PX;
      frame.toggleAttribute("data-crowded", crowded);
      const padding = crowded ? INSET_PADDING_BARE : named;
      if (animate) map.flyToBounds(bounds, { ...padding, duration: INSET_FLY_S });
      else map.fitBounds(bounds, { ...padding, animate: false });
    });
  }, [L, here, there, name, glyph, visitedKey]);

  return <div className="place-inset">
    <div ref={container} className="place-inset-map" data-testid="place-inset-map" />
    {tilesFailed && <p role="status" className="place-inset-error">{t("地図を読み込めません。通信を確認してください。写真札からは引き続き選べます。")}</p>}
  </div>;
}
