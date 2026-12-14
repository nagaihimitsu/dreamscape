import { useEffect, useMemo, useRef, useState, type FormEvent } from "react";
import App from "../app/App";
import { browserStorage, type DebugGameAccess } from "../app/app-storage";
import { DEBUG_PANEL_SLOT, useDebugShot } from "../app/debug-mode";
import DebugShotSetting from "../app/DebugShotSetting";
import { getCities, getCityContent } from "../content";
import { loadGame, saveGame } from "../persistence";
import { debugTemplateDescription, installPreparingJourneyTestCities } from "./test-cities";
import { installDebugHook, type DebugSceneInfo } from "./debug-hook";
import { debugQueryString, debugValueRanges, parseDebugQuery, settingsQuery, type DebugDataMode, type DebugQuery } from "./debug-query";
import {
  debugDefaultProgress, debugPlaces, debugSceneLocation, debugSceneRoute, debugSceneTargets, defaultDebugCityId, defaultDebugSettings, openDebugScene,
  resolveDebugLaunch, type DebugSettings,
} from "./debug-state";
import { rollTickets } from "./scenario-builders";
import { relationshipAxisLabels } from "../domain/relationship-change";
import { PrototypePreview } from "./PrototypePreview";
import { OccasionCandidatesView } from "./OccasionCandidatesView";
import { SnsDebugView } from "./SnsDebugView";
import { EffectsRoom } from "./EffectsRoom";
import { MiniGameRoom } from "./MiniGameRoom";
import { debugClueGroups, debugClueIds, debugFlagGroups, debugFlagIds, debugPersonGroups, debugStories } from "./debug-edits";
import { DebugClockFields, DebugClueChooser, DebugEditDialog, DebugFlagChooser, DebugMetChooser, DebugStageField, DebugStoryChooser } from "./DebugStateTools";
import "./debug-mode.css";

type MemoryStorage = { getItem(key: string): string | null; setItem(key: string, value: string): void; removeItem(key: string): void };
function newStorage(): MemoryStorage {
  const data = new Map<string, string>();
  return {
    getItem: (key) => data.get(key) ?? null,
    setItem: (key, value) => { data.set(key, value); },
    removeItem: (key) => { data.delete(key); },
  };
}
type Session = { storage: MemoryStorage; roll: () => number; key: number; info: DebugSceneInfo };

const errorText = (error: unknown, fallback: string) => error instanceof Error ? error.message : fallback;
/** The address bar shows what a reload opens: the open scene's launch URL, or 「場面の確認」. */
const showInAddressBar = (search: string) => window.history.replaceState(null, "", search);
/** A prototype city's map and transport: its city alone. */
const mapQuery = (dataMode: DebugDataMode, cityId: string): DebugQuery => ({ dataMode, cityId });
/** A scene's launch URL, with 撮影の形 while it is on (so the URL opens the same view on another device). */
const sceneSearch = (dataMode: DebugDataMode, settings: DebugSettings, shot: boolean) =>
  debugQueryString({ ...settingsQuery(dataMode, settings), ...(shot ? { shot: true as const } : {}) });

export default function DebugMode() {
  // A URL with more than ?debug opens its scene directly (see debug-query.ts).
  const [launch] = useState(() => parseDebugQuery(window.location.search));
  // 撮影の形 (src/app/debug-mode.ts): this device's Debug preference, or on for this page with a launch URL's shot=1. While it
  // is on, the open scene shows no Debug bar, and the game leaves out Debug's marks (GameApp's debugShot).
  const shot = useDebugShot(browserStorage, launch.kind === "launch" && launch.query.shot === true);
  const [launching, setLaunching] = useState(launch.kind === "launch");
  const [launchError, setLaunchError] = useState(launch.kind === "error" ? launch.message : "");
  const [dataMode, setDataMode] = useState<DebugDataMode>("real");
  const fixtureCleanup = useRef<(() => void) | null>(null);
  useEffect(() => () => { fixtureCleanup.current?.(); fixtureCleanup.current = null; }, []);
  const [template] = useState(debugTemplateDescription);
  const [settings, setSettings] = useState<DebugSettings>(() => defaultDebugSettings());
  const cityId = settings.cityId ?? defaultDebugCityId;
  const sceneTargets = useMemo(() => debugSceneTargets(cityId), [cityId, dataMode]);
  const places = useMemo(() => debugPlaces(cityId), [cityId, dataMode]);
  const flagGroups = useMemo(() => debugFlagGroups(cityId), [cityId, dataMode]);
  const clueGroups = useMemo(() => debugClueGroups(cityId), [cityId, dataMode]);
  const personGroups = useMemo(() => debugPersonGroups(cityId), [cityId, dataMode]);
  const cityStories = useMemo(() => debugStories(cityId), [cityId, dataMode]);
  const [session, setSession] = useState<Session | null>(null);
  // The Debug bar's 「フラグ・時刻・予算・段階・人」 (DebugEditDialog) and its way into the running game (GameApp sets it).
  const [editing, setEditing] = useState(false);
  const [panelsOpen, setPanelsOpen] = useState(false);
  const gameAccess = useRef<DebugGameAccess | null>(null);
  const [prototype, setPrototype] = useState<DebugSceneInfo | null>(null);
  const [message, setMessage] = useState("");
  const [copyMessage, setCopyMessage] = useState("");
  const urlField = useRef<HTMLInputElement>(null);
  // 音と演出の見本 (EffectsRoom) shows in place of 場面の確認; closing it gives the focus back to its button.
  const [effectsRoom, setEffectsRoom] = useState(false);
  const effectsRoomButton = useRef<HTMLButtonElement>(null);
  const effectsRoomClosed = useRef(false);
  useEffect(() => {
    if (effectsRoom || !effectsRoomClosed.current) return;
    effectsRoomClosed.current = false;
    effectsRoomButton.current?.focus();
  }, [effectsRoom]);
  // ミニゲームの見本 (MiniGameRoom, docs/13 6.6) likewise.
  const [miniGameRoom, setMiniGameRoom] = useState(false);
  const miniGameRoomButton = useRef<HTMLButtonElement>(null);
  const miniGameRoomClosed = useRef(false);
  useEffect(() => {
    if (miniGameRoom || !miniGameRoomClosed.current) return;
    miniGameRoomClosed.current = false;
    miniGameRoomButton.current?.focus();
  }, [miniGameRoom]);
  const isPrototype = getCityContent(cityId).city.productionStatus === "prototype";
  const sceneUrl = new URL(isPrototype ? debugQueryString(mapQuery(dataMode, cityId)) : sceneSearch(dataMode, settings, shot.on), window.location.href).href;

  // Read-only view of the open scene for tests, removed with this screen. Development server
  // only: a production build drops it (Debug itself ships behind Debug mode; the hook never does).
  const shown = useRef({ session, prototype });
  useEffect(() => { shown.current = { session, prototype }; });
  useEffect(() => import.meta.env.DEV ? installDebugHook(window, {
    state: () => {
      const current = shown.current.session;
      const loaded = current ? loadGame(current.storage) : null;
      return loaded?.status === "loaded" ? loaded.state : null;
    },
    scene: () => shown.current.session?.info ?? shown.current.prototype,
  }) : undefined, []);

  function update(next: DebugSettings) {
    // The flags, clues and people chosen belong to the city's journey (another city keeps those of its journey); the day and time,
    // to any scene. The 話 played first belong to the city, from the journey's start (a cleared city has played them all). `prep`,
    // `without` and `before` (only a launch URL sets them) belong to the scene: another scene or city drops them.
    const { stories, prep, without, before, ...rest } = next;
    const keepStories = !!stories?.length && next.cityId === settings.cityId && next.progress === "initial";
    const keepScene = next.scene === settings.scene && next.cityId === settings.cityId;
    const offered = next.flags?.length && next.cityId !== settings.cityId ? debugFlagIds(next.cityId ?? defaultDebugCityId) : null;
    const offeredClues = next.clues?.length && next.cityId !== settings.cityId ? debugClueIds(next.cityId ?? defaultDebugCityId) : null;
    const offeredPeople = next.met?.length && next.cityId !== settings.cityId
      ? debugPersonGroups(next.cityId ?? defaultDebugCityId).flatMap((group) => group.people.map((person) => person.id)) : null;
    setSettings({ ...rest, ...(keepScene ? { ...(prep ? { prep } : {}), ...(without ? { without } : {}), ...(before ? { before } : {}) } : {}),
      ...(keepStories ? { stories } : {}),
      ...(offered ? { flags: next.flags!.filter((flag) => offered.includes(flag)) } : {}),
      ...(offeredClues ? { clues: next.clues!.filter((clue) => offeredClues.includes(clue)) } : {}),
      ...(offeredPeople ? { met: next.met!.filter((person) => offeredPeople.includes(person)) } : {}) });
    setCopyMessage("");
  }
  /** `settings` with the scene (none: free time) chosen in `city`: its progress the scene's own, its place the hotel. */
  function choose(city: string, scene: string | undefined): DebugSettings {
    const { scene: _scene, place: _place, ...rest } = settings;
    return { ...rest, cityId: city, ...(scene ? { scene } : {}), progress: debugDefaultProgress(city, scene) };
  }
  /**
   * Open `chosen` (a prototype city's map, else its scene in fresh memory storage; an encounter the cleared city will not
   * start, with the settings that start it, shown in the panel: openDebugScene); throws a message.
   */
  function openScene(mode: DebugDataMode, chosen: DebugSettings) {
    const target = chosen.cityId ?? defaultDebugCityId;
    const city = getCityContent(target).city;
    if (city.productionStatus === "prototype") {
      const search = debugQueryString(mapQuery(mode, target));
      setPrototype({ dataMode: mode, settings: null, cityId: target, url: search, location: city.nameJa });
      showInAddressBar(search);
      return;
    }
    const { settings: next, state } = openDebugScene(chosen);
    if (next !== chosen) setSettings(next);
    const storage = newStorage();
    const result = saveGame(storage, state);
    if (!result.ok) throw new Error(result.message);
    const search = sceneSearch(mode, next, shot.on);
    const ticket = rollTickets[next.roll];
    setSession({ storage, roll: () => ticket, key: Date.now(),
      info: { dataMode: mode, settings: next, cityId: target, url: search, location: debugSceneLocation(state) } });
    showInAddressBar(search);
    window.scrollTo(0, 0);
  }
  // The address bar follows 撮影の形 while a scene is open, so that a reload (or the URL copied from it) opens the same view.
  useEffect(() => {
    const info = session?.info;
    if (info?.settings) showInAddressBar(sceneSearch(info.dataMode, info.settings, shot.on));
  }, [shot.on, session]);
  useEffect(() => {
    if (launch.kind !== "launch") return;
    const { query } = launch;
    try {
      // Installed here (not while rendering) so React's development double run removes and re-adds it once.
      if (query.dataMode === "fixture") fixtureCleanup.current = installPreparingJourneyTestCities();
      setDataMode(query.dataMode);
      const resolved = resolveDebugLaunch(query);
      const next = resolved.kind === "map" ? defaultDebugSettings(resolved.cityId) : resolved.settings;
      setSettings(next);
      openScene(query.dataMode, next);
    } catch (error) {
      setLaunchError(errorText(error, "場面を開けませんでした。"));
    }
    setLaunching(false);
  }, [launch]);

  function selectDataMode(next: DebugDataMode) {
    if (next === dataMode) return;
    try {
      if (next === "fixture") fixtureCleanup.current = installPreparingJourneyTestCities();
      else { fixtureCleanup.current?.(); fixtureCleanup.current = null; }
      // 仮の場面 replace the scenes of a city: a scene chosen before may be gone.
      const kept = settings.scene && debugSceneTargets(cityId).some((item) => item.id === settings.scene) ? settings.scene : undefined;
      update(choose(cityId, kept));
      setDataMode(next);
      setMessage("");
    } catch (error) {
      setMessage(errorText(error, "データを切り替えられませんでした。"));
    }
  }
  function submit(event: FormEvent) {
    event.preventDefault();
    try {
      openScene(dataMode, settings);
      setMessage("");
    } catch (error) {
      setMessage(errorText(error, "場面を開けませんでした。"));
    }
  }
  async function copyUrl() {
    try {
      if (!navigator.clipboard) throw new Error("Clipboard API unavailable");
      await navigator.clipboard.writeText(sceneUrl);
      setCopyMessage("この場面のURLをコピーしました。");
    } catch {
      // Not offered on an http:// address other than localhost (e.g. a phone on the LAN).
      setCopyMessage("自動でコピーできませんでした。選択したURLを長押し（またはCtrl+C）でコピーしてください。");
      urlField.current?.select();
    }
  }
  function backToSettings() {
    setEditing(false);
    setSession(null);
    setPrototype(null);
    showInAddressBar("?debug");
  }

  if (launching) return <main className="debug-panel"><p role="status">場面を準備しています…</p></main>;
  if (launchError) return (
    <main className="debug-panel debug-launch-error" data-testid="debug-launch-error">
      <h1>場面を開けませんでした</h1>
      <p role="alert">{launchError}</p>
      <p>使えるURLの項目は docs/10_DEVELOPMENT_CHECKS.md の「Debug起動URL」にあります。場面の確認で選び直すこともできます。</p>
      <p><a href="?debug">場面の確認へ</a></p>
      <a href={import.meta.env.BASE_URL}>通常プレイに戻る</a>
    </main>
  );
  if (prototype) return <PrototypePreview key={prototype.cityId} cityId={prototype.cityId} onClose={backToSettings} />;
  // The bar's buttons wrap at their <wbr> on a phone (debug-mode.css), leaving the label its room. 撮影の形 leaves the bar out
  // (and the game its marks: debugShot); ゲームの設定's 「制作者向け」 turns it off again.
  if (session) return (
    <div className="debug-session" data-testid="debug-session" data-shot={shot.on || undefined}>
      {!shot.on && <header className="debug-session-bar">
        <div><strong>Debug · 通常セーブとは別</strong><span data-testid="debug-place">開始地点: {session.info.location}</span></div>
        <button type="button" aria-expanded={panelsOpen} aria-controls={DEBUG_PANEL_SLOT} onClick={() => setPanelsOpen(!panelsOpen)}><span className="debug-bar-keep">候補</span></button>
        <button type="button" data-testid="debug-edit-open" onClick={() => setEditing(true)}><span className="debug-bar-keep">フラグ・時刻・</span><wbr /><span className="debug-bar-keep">予算・段階・人</span></button>
        <button type="button" onClick={backToSettings}><span className="debug-bar-keep">場面の選択へ</span><wbr /><span className="debug-bar-keep">戻る</span></button>
      </header>}
      {!shot.on && <div id={DEBUG_PANEL_SLOT} className="debug-panel-sheet" hidden={!panelsOpen} />}
      <App key={session.key} storage={session.storage} nextRomanceRoll={session.roll} debug debugAccess={gameAccess} debugShot={shot}
        debugPanel={(state) => <><OccasionCandidatesView state={state} /><SnsDebugView state={state} /></>} />
      {editing && !shot.on && <DebugEditDialog access={gameAccess} onClose={() => setEditing(false)} />}
    </div>
  );
  // Never beside a game: no scene is open while it shows, so its music is the only one asked for.
  if (effectsRoom) return <EffectsRoom onClose={() => {
    effectsRoomClosed.current = true;
    setEffectsRoom(false);
  }} />;
  if (miniGameRoom) return <MiniGameRoom onClose={() => {
    miniGameRoomClosed.current = true;
    setMiniGameRoom(false);
  }} />;
  return (
    <main className="debug-panel" data-testid="debug-panel">
      <h1>場面の確認</h1>
      <p>確認用の一時データです。制作中の都市は実際の候補地点・推定経路を確認できます。通常のセーブ・クイズと旅のことばの記録・設定は変更しません。</p>
      <p className="debug-template" data-testid="debug-template">{template.text}{template.note}</p>
      <form onSubmit={submit}>
        <label>確認データ
          <select data-testid="debug-data-mode" value={dataMode} onChange={(event) => selectDataMode(event.target.value as DebugDataMode)}>
            <option value="real">都市データ</option><option value="fixture">仮の場面</option>
          </select>
        </label>
        <label>都市
          <select data-testid="debug-city" value={cityId} onChange={(event) => {
            const next = event.target.value;
            // A scene of the journey runs in each of its cities (`hotel any`): it stays; another city's scene is not there.
            const kept = settings.scene && debugSceneTargets(next).some((item) => item.id === settings.scene) ? settings.scene : undefined;
            update(choose(next, kept));
          }}>
            {getCities().map((item) => <option key={item.id} value={item.id}>{item.nameJa}{item.productionStatus === "prototype" ? "（制作中）" : ""}</option>)}
          </select>
        </label>
        {isPrototype ? <p>物語・クイズは未制作です。候補地点と登録された交通手段を確認できます。</p> : <>
        <label>場面
          <select data-testid="debug-scene" value={settings.scene ?? ""} onChange={(event) => update(choose(cityId, event.target.value || undefined))}>
            <option value="">街歩き（地図）</option>
            {sceneTargets.map((item) => <option key={item.id} value={item.id} disabled={!!item.unavailable}>
              {item.name ? `${item.name} ` : ""}({item.id})・{item.startJa}{item.unavailable ? `（${item.unavailable}）` : ""}</option>)}
          </select>
        </label>
        {!settings.scene && <label>地点
          <select data-testid="debug-free-place" value={settings.place ?? places[0]?.id ?? ""} onChange={(event) => update({ ...settings, place: event.target.value })}>
            {places.map((item) => <option key={item.id} value={item.id} disabled={!!item.unavailable}>
              {item.name} ({item.id}){item.unavailable ? `（${item.unavailable}）` : ""}</option>)}
          </select>
        </label>}
        <label>旅の進行
          <select data-testid="debug-progress" value={settings.progress} onChange={(event) => update({ ...settings, progress: event.target.value as DebugSettings["progress"] })}>
            <option value="completed">都市クリア後</option><option value="initial">旅の開始時</option>
          </select>
        </label>
        <DebugClockFields use={!settings.scene ? "free" : debugSceneRoute(settings.scene, cityId).via === "hotel" ? "hotel" : "other"}
          time={settings.time} day={settings.day}
          onChange={(clock) => update({ ...settings, ...clock })} />
        <div className="debug-values">
          {([["affection", relationshipAxisLabels.affection], ["trust", relationshipAxisLabels.trust], ["spark", relationshipAxisLabels.spark]] as const).map(([key, label]) => {
            const [min, max] = debugValueRanges[key];
            return <label key={key}>{label}<input data-testid={`debug-${key}`} type="number" min={min} max={max} step="1" value={settings[key]}
              onChange={(event) => update({ ...settings, [key]: Math.min(max, Math.max(min, Math.trunc(Number(event.target.value)) || 0)) })} /></label>;
          })}
        </div>
        <DebugStageField stage={settings.stage} onChange={(stage) => {
          const { stage: _stage, ...rest } = settings;
          update(stage === undefined ? rest : { ...rest, stage });
        }} />
        <label>デートの反応
          <select data-testid="debug-roll" value={settings.roll} onChange={(event) => update({ ...settings, roll: event.target.value as DebugSettings["roll"] })}>
            <option value="positive">成功寄り（抽選値 0）</option><option value="negative">失敗寄り（抽選値 9999）</option>
          </select>
        </label>
        {settings.progress === "initial" && <DebugStoryChooser stories={cityStories} cityNameJa={getCityContent(cityId).city.nameJa}
          chosen={settings.stories ?? []} onChange={(stories) => update({ ...settings, stories })} />}
        <DebugFlagChooser groups={flagGroups} cityId={cityId} chosen={settings.flags ?? []} onChange={(flags) => update({ ...settings, flags })} />
        <DebugClueChooser groups={clueGroups} cityId={cityId} chosen={settings.clues ?? []} onChange={(clues) => update({ ...settings, clues })} />
        <DebugMetChooser groups={personGroups} cityId={cityId} chosen={settings.met ?? []} onChange={(met) => update({ ...settings, met })} />
        </>}
        {message && <p role="alert">{message}</p>}
        <button type="submit" className="primary">{isPrototype ? "地図・交通を確認" : "この場面を開く"}</button>
      </form>
      {!isPrototype && <DebugShotSetting heading="h2" on={shot.on} onChange={shot.change} message={shot.message} />}
      <section className="debug-url" aria-labelledby="debug-url-title">
        <h2 id="debug-url-title">この場面のURL</h2>
        <p>開くと上の設定のまま、この場面から始まります。画面の確認や共有に使えます。</p>
        <input ref={urlField} data-testid="debug-url" aria-labelledby="debug-url-title" readOnly value={sceneUrl} onFocus={(event) => event.currentTarget.select()} />
        <button type="button" className="secondary" data-testid="debug-copy-url" onClick={copyUrl}>この場面のURLをコピー</button>
        <p role="status">{copyMessage}</p>
      </section>
      <section className="debug-room-entry" aria-labelledby="debug-room-title">
        <h2 id="debug-room-title">音と演出の見本</h2>
        <p>登録されている効果音・BGM・環境音・声を鳴らし、天気・揺れ・品物の札・上の帯の手応えなどの演出を、遊ばずに確かめられます。</p>
        <button ref={effectsRoomButton} type="button" className="secondary" data-testid="debug-open-effects-room"
          onClick={() => setEffectsRoom(true)}>音と演出の見本を開く</button>
      </section>
      <section className="debug-room-entry" aria-labelledby="debug-minigame-room-title">
        <h2 id="debug-minigame-room-title">ミニゲームの見本</h2>
        <p>登録されているミニゲームの結果・札の引数・絵・使っている場面を一覧し、物語なしで遊べます（自分で・おまかせの各結果で・動きを減らして）。</p>
        <button ref={miniGameRoomButton} type="button" className="secondary" data-testid="debug-open-minigame-room"
          onClick={() => setMiniGameRoom(true)}>ミニゲームの見本を開く</button>
      </section>
      <p><a href="?character-preview">背景・人物・表情を確認</a></p>
      <a href={import.meta.env.BASE_URL}>通常プレイに戻る</a>
    </main>
  );
}
