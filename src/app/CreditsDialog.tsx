import { useEffect, useState } from "react";
import { ImageCredit } from "../components/ImageCredit";
import { Modal, ModalTitle } from "../components/Modal";
import {
  FONT_CREDIT,
  MAP_CREDIT,
  OWN_ARTWORK_NOTE_JA,
  parseThirdPartyLicenses,
  musicCredits,
  ambienceCredits,
  movieCredits,
  photoCredits,
  SOUND_LICENSE_TEXT,
  soundCredits,
  THIRD_PARTY_LICENSES_FILE,
  voiceCredits,
  type JourneyMovieCredits,
  type JourneyPhotoCredits,
  type SoundCredit,
  type ThirdPartyLicense,
  type VoiceCredit,
} from "../content/credits";
import { loadCreditsData } from "../content/credits-data";
import "./credits.css";
import { served } from "../components/served";

import { inEnglish, t } from "../i18n";
/**
 * The library licences of the list: the production build's `third-party-licenses.json`
 * (decision D7), `dev` on the development server (it has no such file), `failed` when the
 * file cannot be read.
 */
export type LicenceListState =
  | { status: "dev" }
  | { status: "loading" }
  | { status: "failed" }
  | { status: "ready"; licenses: ThirdPartyLicense[] };

function useThirdPartyLicenses(): LicenceListState {
  const [state, setState] = useState<LicenceListState>(() => (import.meta.env.PROD ? { status: "loading" } : { status: "dev" }));
  useEffect(() => {
    if (!import.meta.env.PROD) return;
    let live = true;
    fetch(served(THIRD_PARTY_LICENSES_FILE))
      .then((response) => (response.ok ? response.json() : null))
      .then((value: unknown) => {
        const licenses = parseThirdPartyLicenses(value);
        if (live) setState(licenses ? { status: "ready", licenses } : { status: "failed" });
      })
      .catch(() => {
        if (live) setState({ status: "failed" });
      });
    return () => {
      live = false;
    };
  }, []);
  return state;
}

function Licences({ state }: { state: LicenceListState }) {
  if (state.status === "dev") return <p className="fine-print">{t("開発用のサーバーでは表示しません。公開版（本番ビルド）では、ここに一覧が出ます。")}</p>;
  if (state.status === "loading") return <p role="status">{t("読み込み中…")}</p>;
  if (state.status === "failed") return <p role="status">{t("ライブラリのライセンス一覧を読み込めませんでした。ページを開き直してください。")}</p>;
  return <ul className="credits-licences" data-testid="credits-licences">
    {state.licenses.map((licence) => <li key={`${licence.name}@${licence.version}`}>
      <details>
        <summary>{licence.name} {licence.version}（{licence.identifier}）</summary>
        <pre>{licence.text}</pre>
      </details>
    </li>)}
  </ul>;
}

/**
 * The sound effects' or the music's sources (2026-11-12): each work once, with its author, licence (and its link), the
 * page it comes from (none for one made for Dreamscape), the credit its author asks for, and what its sounds or tracks
 * are used for (`usesLabelJa`).
 */
function SoundCredits({ sounds, usesLabelJa = t("使っている音") }: { sounds: readonly SoundCredit[]; usesLabelJa?: string }) {
  return <ul className="credits-sounds">
    {sounds.map(({ source, usesJa }) => {
      const licence = SOUND_LICENSE_TEXT[source.license];
      return <li key={source.id}>
        <p className="credits-place">{source.titleJa}</p>
        <p>{t("作者：{author}", { author: source.author })}</p>
        <p>{t("ライセンス：")}{licence.url ? <a href={licence.url} target="_blank" rel="noreferrer">{licence.labelJa}</a> : licence.labelJa}</p>
        {source.creditJa && <p>{source.creditJa}</p>}
        {source.license !== "own" && source.url && <p>
          <a href={source.url} target="_blank" rel="noreferrer">{source.site ? t("元の作品（{site}）", { site: source.site }) : t("元の作品")}</a>
        </p>}
        <p>{usesLabelJa}{t("：")}{usesJa.join(t("、"))}</p>
      </li>;
    })}
  </ul>;
}

/**
 * The works inside the journeys' opening movies (2026-11-17), journey by journey: what each is in the movie, the work,
 * its author and licence (with its link), the credit its author asks for, what was changed for the movie and its page.
 */
function MovieCredits({ movies }: { movies: readonly JourneyMovieCredits[] }) {
  return <>
    {movies.map((journey) => <details key={journey.journeyId} className="credits-journey" data-testid={`credits-movie-${journey.journeyId}`}>
      <summary>{journey.headingJa}</summary>
      <ul className="credits-sounds">
        {journey.credits.map((credit) => <li key={`${credit.useJa}-${credit.url}`}>
          <p className="credits-place">{credit.useJa}</p>
          <p>{credit.titleJa}</p>
          <p>{t("作者：{author}", { author: credit.author })}</p>
          <p>{t("ライセンス：")}<a href={credit.licenseUrl} target="_blank" rel="noreferrer">{credit.license}</a></p>
          {credit.creditJa && <p>{credit.creditJa}</p>}
          {credit.changesJa && <p>{credit.changesJa}</p>}
          <p><a href={credit.url} target="_blank" rel="noreferrer">{t("元の作品")}</a></p>
        </li>)}
      </ul>
    </details>)}
  </>;
}

/**
 * The body of 「出典・権利の一覧」: every served tourism photo by journey (preparing journeys
 * marked, D1: on the development server only, as a production build serves none of their photos), the sound effects', the music's and the ambience's sources, the voices' (by journey: only the
 * journeys with voices; 2026-11-13), the works inside the opening movies (by journey; 2026-11-17), the map, the fonts
 * (D4), the libraries (D7) and the note that artwork made for Dreamscape is not listed (D5). Each journey's photos and
 * movie works, the sounds' and the music's sources and each licence text open on demand. While the photos' and the
 * sounds' credits are still coming, or could not come (`pending`), the photos' section says so.
 */
export function CreditsList({ photos, sounds = [], music = [], ambience = [], voices = [], movies = [], licences, pending }: {
  photos: readonly JourneyPhotoCredits[]; sounds?: readonly SoundCredit[]; music?: readonly SoundCredit[]; ambience?: readonly SoundCredit[];
  voices?: readonly VoiceCredit[]; movies?: readonly JourneyMovieCredits[]; licences: LicenceListState; pending?: "loading" | "failed";
}) {
  return <div className="credits-list">
    <section aria-labelledby="credits-photos-title">
      <h3 id="credits-photos-title">{t("写真")}</h3>
      <p className="fine-print">{t("観光地と背景の写真です。旅行編ごとに開いて、作者・元の画像・ライセンスを確かめられます。")}</p>
      {pending === "loading" && <p role="status">{t("読み込み中…")}</p>}
      {pending === "failed" && <p role="status">{t("写真と音の出典を読み込めませんでした。通信を確かめて、ページを読み込み直してください。")}</p>}
      {photos.map((journey) => <details key={journey.journeyId} className="credits-journey" data-testid={`credits-journey-${journey.journeyId}`}>
        <summary>{journey.headingJa}</summary>
        {journey.kinds.map((group) => <section key={group.kind}>
          <h4>{group.labelJa}</h4>
          <ul className="credits-photos">
            {group.credits.map((credit) => <li key={credit.asset.id}>
              <p className="credits-place">{credit.labelJa}</p>
              <ImageCredit asset={credit.asset} sourceLabelJa={credit.sourceLinkJa} />
            </li>)}
          </ul>
        </section>)}
      </details>)}
    </section>
    {sounds.length > 0 && <section aria-labelledby="credits-sounds-title" data-testid="credits-sounds">
      <h3 id="credits-sounds-title">{t("効果音")}</h3>
      <p className="fine-print">{t("ゲームの中で鳴る音です。開くと、もとの作品ごとに作者・ライセンスと、使っている音を確かめられます。")}</p>
      <details className="credits-journey">
        <summary>{t("効果音の出典（{count}件）", { count: sounds.length })}</summary>
        <SoundCredits sounds={sounds} />
      </details>
    </section>}
    {music.length > 0 && <section aria-labelledby="credits-music-title" data-testid="credits-music">
      <h3 id="credits-music-title">{t("音楽")}</h3>
      <p className="fine-print">{t("ゲームの中で流れる曲です。開くと、もとの作品ごとに作者・ライセンスと、使っている場面を確かめられます。")}</p>
      <details className="credits-journey">
        <summary>{t("音楽の出典（{count}件）", { count: music.length })}</summary>
        <SoundCredits sounds={music} usesLabelJa={t("使っている場面")} />
      </details>
    </section>}
    {ambience.length > 0 && <section aria-labelledby="credits-ambience-title" data-testid="credits-ambience">
      <h3 id="credits-ambience-title">{t("環境音")}</h3>
      <p className="fine-print">{t("場面の後ろで小さく流れる、場所の音です。開くと、もとの録音ごとに作者・ライセンスと、使っている音を確かめられます。")}</p>
      <details className="credits-journey">
        <summary>{t("環境音の出典（{count}件）", { count: ambience.length })}</summary>
        <SoundCredits sounds={ambience} usesLabelJa={t("使っている音")} />
      </details>
    </section>}
    {voices.length > 0 && <section aria-labelledby="credits-voices-title" data-testid="credits-voices">
      <h3 id="credits-voices-title">{t("声")}</h3>
      <p className="fine-print">{t("台詞の声の作り方です。声のある旅行編だけに載せています。開くと、声ごとに使ったモデル・作者・ライセンスを確かめられます。")}</p>
      <details className="credits-journey">
        <summary>{t("声の出典（{count}件）", { count: voices.length })}</summary>
        <ul className="credits-sounds">
          {voices.map((voice) => <li key={`${voice.journeyId}-${voice.url}`}>
            <p className="credits-place">{voice.journeyNameJa}</p>
            <p>{t("{use}：{title}（{author}、{license}）", { use: voice.useJa, title: voice.titleJa, author: voice.author, license: voice.license })}</p>
            {voice.creditJa && <p>{voice.creditJa}</p>}
            <p><a href={voice.url} target="_blank" rel="noreferrer">{t("元の作品")}</a></p>
          </li>)}
        </ul>
      </details>
    </section>}
    {movies.length > 0 && <section aria-labelledby="credits-movies-title" data-testid="credits-movies">
      <h3 id="credits-movies-title">{t("オープニングムービー")}</h3>
      <p className="fine-print">{t("旅をはじめるときに流れる動画の中の、写真と音楽です。旅行編ごとに開いて、作者・ライセンスと、動画のために変えたところを確かめられます。")}</p>
      <MovieCredits movies={movies} />
    </section>}
    <section aria-labelledby="credits-map-title" data-testid="credits-map">
      <h3 id="credits-map-title">{t("地図")}</h3>
      <p>{MAP_CREDIT.textJa}</p>
      <p><a href={MAP_CREDIT.url} target="_blank" rel="noreferrer">{t("OpenStreetMap の著作権とライセンス")}</a></p>
      <p className="fine-print">{MAP_CREDIT.noteJa}</p>
    </section>
    <section aria-labelledby="credits-fonts-title">
      <h3 id="credits-fonts-title">{t("文字（フォント）")}</h3>
      <p>{FONT_CREDIT.textJa}</p>
      <p>{FONT_CREDIT.links.map((link, index) => <span key={link.url}>
        {index > 0 && " · "}
        <a href={link.url} target="_blank" rel="noreferrer">{link.labelJa}</a>
      </span>)}</p>
    </section>
    <section aria-labelledby="credits-libraries-title">
      <h3 id="credits-libraries-title">{t("ライブラリ")}</h3>
      <Licences state={licences} />
    </section>
    <p className="fine-print credits-own-artwork">{OWN_ARTWORK_NOTE_JA}</p>
  </div>;
}

/** The photos' and the sounds' credits of the list (src/content/credits-data.ts loadCreditsData), once they are in. */
type SourceCreditsState =
  | { status: "loading" | "failed" }
  | { status: "ready"; photos: JourneyPhotoCredits[]; sounds: SoundCredit[]; music: SoundCredit[]; ambience: SoundCredit[] };

function useSourceCredits(): SourceCreditsState {
  const [state, setState] = useState<SourceCreditsState>({ status: "loading" });
  useEffect(() => {
    let live = true;
    loadCreditsData()
      .then((data) => {
        if (live) setState({ status: "ready", photos: photoCredits(data), sounds: soundCredits(data), music: musicCredits(data), ambience: ambienceCredits(data) });
      })
      .catch(() => {
        if (live) setState({ status: "failed" });
      });
    return () => {
      live = false;
    };
  }, []);
  return state;
}

/**
 * 「出典・権利の一覧」 (WP20b), opened from the title screen and from ≡メニュー → 「画面の出典」 (ゲームの設定 until 2026-11-20).
 * It lists every journey's photos and sounds, whichever is open (src/content/credits-data.ts, which this file alone imports:
 * a production build fetches each journey's from its pack as the list opens).
 */
export function CreditsDialog({ onClose }: { onClose: () => void }) {
  const sources = useSourceCredits();
  // English play has no voices (2026-11-29): nor their credits.
  const [voices] = useState(() => (inEnglish ? [] : voiceCredits()));
  const [movies] = useState(movieCredits);
  const licences = useThirdPartyLicenses();
  const ready = sources.status === "ready" ? sources : null;
  return <Modal labelledBy="credits-title" className="credits-modal" onClose={onClose} settlePresses closeOnBackdrop>
    <ModalTitle id="credits-title" onClose={onClose} closeTestId="credits-close">{t("出典・権利の一覧")}</ModalTitle>
    <CreditsList photos={ready?.photos ?? []} sounds={ready?.sounds} music={ready?.music} ambience={ready?.ambience} voices={voices} movies={movies}
      licences={licences} pending={sources.status === "ready" ? undefined : sources.status} />
  </Modal>;
}
