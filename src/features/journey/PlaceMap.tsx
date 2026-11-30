import { motionReduced } from "../../components/reduced-motion";
import { PLACE_MARK } from "./place-marks";
import { useEffect, useMemo, useRef, useState, type ReactNode } from "react";
import type * as L from "leaflet";
import { useLeaflet, type Leaflet } from "./leaflet";
import { getCityContent } from "../../content";
import type { TravelEvent, TravelPlace } from "../../content/travel-schemas";
import type { GameState } from "../../domain/game";
import { Icon } from "../../components/icons";
import { Modal, ModalTitle } from "../../components/Modal";
import { fitZoom, getFocusView, labelMaxWidth } from "./map-focus";
import { placeDisplayName } from "./travel-labels";
import { FOCUS_MS, type PressKind } from "./travel-selection";
import type { PressScope, TravelSelectionApi } from "./useTravelSelection";
import { trailPlaceIds, visitedPlaceIds } from "./visited-places";
import "./place-map.css";
import { t } from "../../i18n";

const TILE_ERROR_JA = t("地図の一部を読み込めません。通信を確認してください。行き先一覧は引き続き利用できます。");

type Props = { game: GameState; events: TravelEvent[] };
type Place = TravelPlace;
type MapView = { center: L.LatLng; zoom: number };
type MarkerPress = (placeId: string, kind: PressKind) => void;

/**
 * A place's glyphs on the map, each in its colour (2026-11-27 user request: the kinds must read at a glance): ◆ the story
 * in the ink, ♥ a date in the markers' rose, ● anything else (the inn and such) muted. The legend shows the same.
 */
export function markGlyphs(main: boolean, date: boolean): string {
  if (!main && !date) return `<span class="travel-map-glyph is-other">${PLACE_MARK.other}</span>`;
  return `${main ? `<span class="travel-map-glyph is-main">${PLACE_MARK.main}</span>` : ""}${date ? `<span class="travel-map-glyph is-date">${PLACE_MARK.date}</span>` : ""}`;
}

export const escapeHtml = (text: string) => text.replace(/[&<>"']/gu, (char) => `&#${char.charCodeAt(0)};`);
/** The public OSM tiles every map uses, with their credit (shown on each map). */
export const OSM_TILES = {
  url: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
  attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap contributors</a>',
};

type MapCanvasProps = Props & {
  places: Place[];
  selectedId: string | null;
  onMarker: MarkerPress;
  onFocusEnd?: (until: number) => void;
  mapRef: { current: L.Map | null };
  initialView?: MapView | null;
  expanded?: boolean;
  /** Where the caller shows the tile error itself (the small map: under its legend, U10). */
  onTilesFailed?: () => void;
};

const mapLabel = (cityNameJa: string) => t("{city}の地図。ドラッグで移動、ピンチまたはプラス・マイナスで拡大縮小できます。", { city: cityNameJa });

/** Both map sizes use the same tiles, markers and selection behavior. Until Leaflet is loaded (leaflet.ts), the empty frame. */
function MapCanvas(props: MapCanvasProps) {
  const L = useLeaflet();
  if (L) return <LeafletMapCanvas L={L} {...props} />;
  return <div className="travel-map-frame" role="region" aria-label={mapLabel(getCityContent(props.game.currentCityId).city.nameJa)}
    data-testid={props.expanded ? "travel-map-expanded-canvas" : "travel-map-canvas"} />;
}

function LeafletMapCanvas({ L, game, events, places, selectedId, onMarker, onFocusEnd, mapRef, initialView, expanded = false, onTilesFailed }: MapCanvasProps & { L: Leaflet }) {
  const [tilesFailed, setTilesFailed] = useState(false);
  const { city } = getCityContent(game.currentCityId);
  const container = useRef<HTMLDivElement>(null);
  const markersRef = useRef<L.LayerGroup | null>(null);
  const onMarkerRef = useRef(onMarker);
  onMarkerRef.current = onMarker;
  const onFocusEndRef = useRef(onFocusEnd);
  onFocusEndRef.current = onFocusEnd;
  // What the first view reads when the frame has its size (it may come after this render).
  const latest = useRef({ places, selectedId });
  latest.current = { places, selectedId };
  /** Whether the map has its first view (it waits until its frame has a size). */
  const placed = useRef(false);

  /**
   * The selection's focus (map-focus.ts): the destination at the centre, zoomed in as far as the current place still
   * shows, for the frame's size now; null without a selection or a size.
   */
  function focusView(map: L.Map, placeId: string | null): MapView | null {
    const { places: marks } = latest.current;
    const place = marks.find((item) => item.id === placeId);
    const size = map.getSize();
    if (!place || !size.x || !size.y) return null;
    const frame = { width: size.x, height: size.y };
    const current = marks.find((item) => item.id === game.travel.currentPlaceId) ?? null;
    const view = getFocusView({ destination: place, current, frame, overviewZoom: fitZoom(marks, frame, 24, 15) });
    return { center: L.latLng(view.center.latitude, view.center.longitude), zoom: view.zoom };
  }

  useEffect(() => {
    if (!container.current) return;
    const frame = container.current;
    const map = L.map(frame, { zoomControl: true, scrollWheelZoom: true });
    mapRef.current = map;
    const zoomIn = map.zoomControl.getContainer()?.querySelector<HTMLElement>(".leaflet-control-zoom-in");
    const zoomOut = map.zoomControl.getContainer()?.querySelector<HTMLElement>(".leaflet-control-zoom-out");
    zoomIn?.setAttribute("aria-label", t("地図を拡大"));
    zoomOut?.setAttribute("aria-label", t("地図を縮小"));
    if (zoomIn) zoomIn.title = t("地図を拡大");
    if (zoomOut) zoomOut.title = t("地図を縮小");
    // The public OSM service supplies interactive tiles on demand; do not prefetch.
    let errors = 0;
    L.tileLayer(OSM_TILES.url, { maxZoom: 19, attribution: OSM_TILES.attribution }).on("tileerror", () => {
      if (++errors < 2) return;
      setTilesFailed(true);
      onTilesFailed?.();
    }).addTo(map);
    markersRef.current = L.layerGroup().addTo(map);
    // The first view, once the frame has a visible size (a modal's children mount before showModal(), and its size may
    // come later still): the view it was opened with (the small map's), else the selection's focus (2026-11-14, the UI
    // audit: the expanded map opened with the selected place off the frame), else every mark.
    const firstView = () => {
      map.invalidateSize();
      const size = map.getSize();
      if (!size.x || !size.y) return;
      placed.current = true;
      const view = initialView ?? focusView(map, latest.current.selectedId);
      if (view) map.setView(view.center, view.zoom, { animate: false });
      else map.fitBounds(L.latLngBounds(latest.current.places.map((place) => [place.latitude, place.longitude])), { padding: [24, 24], maxZoom: 15 });
    };
    const start = requestAnimationFrame(() => {
      if (!placed.current) firstView();
    });
    // The sticky frame's height follows the header and the band: keep Leaflet's size and the
    // selected label's width (the frame less both side paddings) in step.
    const resized = new ResizeObserver(() => {
      if (placed.current) map.invalidateSize();
      else firstView();
      frame.style.setProperty("--map-label-max", `${labelMaxWidth(frame.clientWidth)}px`);
    });
    resized.observe(frame);
    return () => {
      cancelAnimationFrame(start);
      resized.disconnect();
      map.remove();
      // Leaflet 1.9 ends a zoom animation from a 250 ms timer that remove() leaves running; when a
      // destination is chosen right after a zoom tap the timer then moves the removed panes and
      // throws (found by the weekly monkey, docs/10「探索テスト」). Mark the animation as over.
      (map as unknown as { _animatingZoom?: boolean })._animatingZoom = false;
      mapRef.current = null;
      markersRef.current = null;
      placed.current = false;
    };
  // A map is initialized once per opening; marker updates do not reset its pan or zoom.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  useEffect(() => {
    const group = markersRef.current;
    if (!group) return;
    group.clearLayers();
    // The places the party has been to (visited-places.ts): a stamp on their mark, 「行った場所」 in their name. A remaining
    // destination may share a place with a completed event: the categories are the remaining events' only.
    const visitedIds = visitedPlaceIds(game);
    for (const place of places) {
      const here = place.id === game.travel.currentPlaceId;
      const selected = place.id === selectedId;
      const categories = new Set(events.filter((event) => event.placeId === place.id).map((event) => event.category));
      const visited = visitedIds.includes(place.id);
      const label = [place.nameJa, here && t("現在地"), categories.has("main") && t("観光"), categories.has("date") && t("デート"), visited && t("行った場所")]
        .filter(Boolean).join(t("、"));
      const symbol = markGlyphs(categories.has("main"), categories.has("date"));
      const classes = `travel-map-marker${here ? " is-here" : ""}${visited ? " is-visited" : ""}${selected ? " is-selected" : ""}`;
      // The selected marker (U21): the glyph in yellow on a dark disc, larger, with its name above (display only).
      const html = `<span class="${classes}" aria-hidden="true">${symbol}</span>${selected ? `<span class="travel-map-marker-label" aria-hidden="true">${escapeHtml(placeDisplayName(game, place))}</span>` : ""}`;
      const size = selected ? 44 : 32;
      const icon = L.divIcon({ className: "travel-map-marker-wrap", html, iconSize: [size, size], iconAnchor: [size / 2, size / 2] });
      const marker = L.marker([place.latitude, place.longitude], { icon, keyboard: true, zIndexOffset: selected ? 1000 : 0 });
      // The element exists once the map has its first view (Leaflet adds layers then).
      marker.on("add", () => {
        const element = marker.getElement();
        if (!element) return;
        // The name is the label only: no `title` tooltip repeating it beside the marker.
        element.setAttribute("aria-label", selected ? t("{label}、選択中", { label }) : label);
        element.dataset.testid = `map-marker-${place.id}`;
        if (selected) element.dataset.selected = "true";
        // Enter selects on keydown (and cancels Leaflet's own keypress → click); Space selects on keyup,
        // so focus moves to the row only after the key is released (§3.5 「Keyboard」).
        element.addEventListener("keydown", (key) => {
          if (key.key === "Enter") {
            key.preventDefault();
            if (!key.repeat) onMarkerRef.current(place.id, "keyboard");
          } else if (key.key === " ") key.preventDefault();
        });
        element.addEventListener("keyup", (key) => {
          if (key.key !== " ") return;
          key.preventDefault();
          onMarkerRef.current(place.id, "keyboard");
        });
      });
      marker.on("click", () => onMarkerRef.current(place.id, "pointer")).addTo(group);
    }
    // The trail (visited-places.ts trailPlaceIds): the places been to that have no mark above keep a small stamp, which
    // cannot be chosen or focused (the list holds every destination); the legend names it.
    const { travel } = getCityContent(game.currentCityId);
    for (const id of trailPlaceIds(game, places.map((place) => place.id))) {
      const place = travel.places.find((item) => item.id === id);
      if (!place) continue;
      const icon = L.divIcon({ className: "travel-map-trail-wrap", html: '<span class="travel-map-trail" aria-hidden="true">✓</span>', iconSize: [16, 16], iconAnchor: [8, 8] });
      const trail = L.marker([place.latitude, place.longitude], { icon, interactive: false, keyboard: false, zIndexOffset: -1000 });
      trail.on("add", () => {
        const element = trail.getElement();
        if (!element) return;
        element.setAttribute("aria-hidden", "true");
        element.dataset.testid = `map-trail-${place.id}`;
      });
      trail.addTo(group);
    }
  }, [places, events, selectedId, game]);

  // A new selection moves the map to its focus (before the first view, that view takes it).
  useEffect(() => {
    const map = mapRef.current;
    const view = map && placed.current ? focusView(map, selectedId) : null;
    if (!map || !view) return;
    const reduced = motionReduced();
    if (reduced) map.setView(view.center, view.zoom, { animate: false });
    else map.flyTo(view.center, view.zoom, { duration: FOCUS_MS / 1000 });
    onFocusEndRef.current?.(performance.now() + (reduced ? 0 : FOCUS_MS));
  // Only a new selection moves the map; clearing keeps the view.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [selectedId]);

  return <>
    <div ref={container} className="travel-map-frame" role="region" aria-label={mapLabel(city.nameJa)} data-testid={expanded ? "travel-map-expanded-canvas" : "travel-map-canvas"} />
    {tilesFailed && !onTilesFailed && <p role="status">{TILE_ERROR_JA}</p>}
  </>;
}

/** The map's legend: each mark named by its shape, never by its colour alone (UI redesign §3.5). */
function MapLegend() {
  return <p className="travel-map-legend">
    <span><span className="travel-map-glyph is-main" aria-hidden="true">{PLACE_MARK.main}</span> {t("観光")}</span>
    <span><span className="travel-map-glyph is-date" aria-hidden="true">{PLACE_MARK.date}</span> {t("デート")}</span>
    <span><span className="travel-map-glyph is-other" aria-hidden="true">{PLACE_MARK.other}</span> {t("ホテルなど")}</span>
    <span>{t("輪つき 現在地")}</span>
    <span><span className="travel-map-legend-visited" aria-hidden="true">✓</span> {t("行った場所")}</span>
    <span><span className="travel-map-legend-disc" aria-hidden="true" /> {t("大きな丸 選んだ場所")}</span>
  </p>;
}

/** The live region of the selection (cleared before each text, so a repeated text is read again). */
export function Announce({ message, testId }: { message: { text: string; key: number }; testId: string }) {
  return <p className="sr-only" aria-live="polite" data-testid={testId}>{message.text && <span key={message.key}>{message.text}</span>}</p>;
}

/**
 * The places a map marks (the hotel, the current place and each candidate event's), in the list's order when the
 * destinations are given (current place, nearby, other, hotel), so Tab follows the list.
 */
export function mapPlaces(game: GameState, events: readonly TravelEvent[], destinations?: { nearby: readonly { id: string }[]; other: readonly { id: string }[] }): Place[] {
  const { travel } = getCityContent(game.currentCityId);
  const shown = travel.places.filter((place) =>
    place.id === game.travel.hotelPlaceId || place.id === game.travel.currentPlaceId || events.some((event) => event.placeId === place.id));
  if (!destinations) return shown;
  const order = [game.travel.currentPlaceId, ...destinations.nearby.map((place) => place.id), ...destinations.other.map((place) => place.id), game.travel.hotelPlaceId];
  const rank = (id: string) => { const index = order.indexOf(id); return index < 0 ? order.length : index; };
  return [...shown].sort((a, b) => rank(a.id) - rank(b.id));
}

/**
 * The expanded map (UI redesign §3.5): the shared title band with 「× 閉じる」 (ModalTitle), every marker, the legend,
 * 「地点を名前で探す」 (U12: choosing a name selects, it never travels) and, in free time, the live region and the slot
 * 「選んだ行き先」 (the selected card). With a `bar` (B案: the way and 「行く」 or 「休む」 of the selection), the bar is
 * pinned at the dialog's foot under the scrolling part, so 「行く」 is in reach after every marker press (2026-11-14, the UI
 * audit); it is then the selection's part that a keyboard marker press focuses (`map-selection`). Opened from the map
 * block's 「大きく」 (PlaceMap) and from B案's 「地図」 (PhotoCardFreeTime).
 */
export function PlaceMapDialog({ game, events, places, selectedId, onMarker, onFocusEnd, mapRef, initialView = null, onClose, selection }: Props & {
  places: Place[];
  selectedId: string | null;
  onMarker: MarkerPress;
  onFocusEnd?: (until: number) => void;
  mapRef?: { current: L.Map | null };
  initialView?: MapView | null;
  onClose: () => void;
  selection?: { message: { text: string; key: number }; slot: ReactNode; bar?: ReactNode };
}) {
  const { city } = getCityContent(game.currentCityId);
  const ownMapRef = useRef<L.Map | null>(null);
  const bar = selection?.bar ?? null;
  return <Modal labelledBy="travel-map-expanded-title" className="travel-map-modal" onClose={onClose} closeOnBackdrop>
    <ModalTitle id="travel-map-expanded-title" onClose={onClose}>{t("{city}の地図", { city: city.nameJa })}</ModalTitle>
    <div className="travel-map-modal-body">
      <div className="travel-map-modal-map">
        <MapCanvas game={game} events={events} places={places} selectedId={selectedId} onMarker={onMarker} onFocusEnd={onFocusEnd} mapRef={mapRef ?? ownMapRef} initialView={initialView} expanded />
      </div>
      <MapLegend />
      <label className="travel-map-modal-place">{t("地点を名前で探す")} <select data-testid="map-place-select" value={selectedId ?? ""}
        onChange={(event) => { if (event.currentTarget.value) onMarker(event.currentTarget.value, "pointer"); }}>
        <option value="">{t("地点を選択")}</option>{places.map((place) => <option key={place.id} value={place.id}>{placeDisplayName(game, place)}</option>)}
      </select></label>
      {selection && <>
        <Announce message={selection.message} testId="map-announce" />
        <section className="travel-map-selection" data-testid={bar ? "map-selection-detail" : "map-selection"} aria-label={t("選んだ行き先")}>
          <h3>{t("選んだ行き先")}</h3>
          {selection.slot}
        </section>
      </>}
    </div>
    {bar && <section className="travel-map-bar" data-testid="map-selection" aria-label={t("選んだ行き先へ")}>{bar}</section>}
  </Modal>;
}

/**
 * The city's map (UI redesign §3.4–§3.5): the map block (the part that stays under the
 * header while the list scrolls, with 「大きく」 in its corner), its legend, the tile error
 * and the live region, then the list (children). With `selection` (free time) its markers
 * select through the shared selection; without it (Debug's map check) they select here only.
 * Itinerary selection remains available even if map tiles fail to load.
 */
export function PlaceMap({ game, events, selection, children }: Props & {
  selection?: { api: TravelSelectionApi; slot: ReactNode };
  children?: ReactNode;
}) {
  const { travel } = getCityContent(game.currentCityId);
  const api = selection?.api;
  const [expanded, setExpanded] = useState(false);
  const [tilesFailed, setTilesFailed] = useState(false);
  const [localSelected, setLocalSelected] = useState<string | null>(null);
  const mapRef = useRef<L.Map | null>(null);
  const expandedMapRef = useRef<L.Map | null>(null);
  const blockRef = useRef<HTMLDivElement>(null);
  const initialView = useRef<MapView | null>(null);
  // Markers in the list's order (current place, nearby, other, hotel), so Tab follows the list. mapPlaces reads only
  // the city's places and these ids of the game.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  const places = useMemo(() => mapPlaces(game, events, api?.destinations), [travel.places, game.travel.hotelPlaceId, game.travel.currentPlaceId, events, api]);
  const selectedId = api ? api.selectedMarkerId : localSelected;

  function openExpanded() {
    const map = mapRef.current;
    initialView.current = map && Number.isFinite(map.getZoom()) ? { center: map.getCenter(), zoom: map.getZoom() } : null;
    setExpanded(true);
  }
  function closeExpanded() {
    const map = expandedMapRef.current;
    if (map && Number.isFinite(map.getZoom()) && mapRef.current) mapRef.current.setView(map.getCenter(), map.getZoom(), { animate: false });
    setExpanded(false);
  }
  // Before a travel or a sleep chosen in the expanded map, the dialog closes.
  useEffect(() => {
    if (!api) return;
    api.leaveRef.current = expanded ? closeExpanded : null;
    return () => { api.leaveRef.current = null; };
  });

  /** Whether the map block is stuck under the header now (a marker press may then scroll the list). */
  function stuck() {
    const block = blockRef.current;
    if (!block) return false;
    const style = getComputedStyle(block);
    return style.position === "sticky" && Math.abs(block.getBoundingClientRect().top - parseFloat(style.top)) < 1;
  }
  const press = (scope: PressScope): MarkerPress => (placeId, kind) => {
    if (api) api.pressMarker(placeId, kind, scope === "page" && stuck(), scope);
    else setLocalSelected(placeId);
  };

  return <>
    <div className="travel-map" data-testid="travel-map" ref={blockRef}>
      <div className="travel-map-preview">
        <MapCanvas game={game} events={events} places={places} selectedId={selectedId} onMarker={press("page")} onFocusEnd={api?.focusEnd} mapRef={mapRef} onTilesFailed={() => setTilesFailed(true)} />
        <button type="button" className="travel-map-expand" data-testid="map-expand" aria-label={t("地図を大きく見る")} onClick={openExpanded}>
          <Icon name="map" /><span>{t("大きく")}</span>
        </button>
      </div>
    </div>
    <div className="travel-map-notes">
      <MapLegend />
      {tilesFailed && <p role="status" className="travel-map-error">{TILE_ERROR_JA}</p>}
      {api && <Announce message={api.message} testId="travel-announce" />}
    </div>
    {children}
    {expanded && <PlaceMapDialog game={game} events={events} places={places} selectedId={selectedId} onMarker={press("dialog")} onFocusEnd={api?.focusEnd}
      mapRef={expandedMapRef} initialView={initialView.current} onClose={closeExpanded} selection={api && selection ? { message: api.message, slot: selection.slot } : undefined} />}
  </>;
}
