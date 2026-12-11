# 12 開発の手引き

Dreamscapeを開発・制作する人の入口です。起動とコマンド、生成と編集の流れ、公開のしかた、今の実装の範囲をまとめ、詳しい資料へ案内します。遊び方は[遊び方](11_HOW_TO_PLAY.md)、仕様の優先順位は [AGENTS.md](../AGENTS.md) を見てください。

## 資料の案内

すべての資料と、それぞれの役目は [README の「資料」](../README.md#資料) にあります。開発でよく開くのは次の資料です。

- [02 技術設計](02_TECH_ARCHITECTURE.md)：フォルダ構成、旅行編フォルダと統合、生成時の検査、生成物、IDの付け方、場面の時点と順番、画面の決まり。
- [07 データ契約・検証・テスト](07_DATA_AND_TESTS.md)：保存の仕組み、セーブの版、受け入れテスト。
- [10 開発時の確認](10_DEVELOPMENT_CHECKS.md)：変更ごとの確認、テストの組、E2E、探索テスト、Debug起動URL、CI。
- [コンテンツ制作ガイド](../authoring/CONTENT_GUIDE.md)と[新しい都市を1つ足す手引き](../authoring/NEW_CITY_GUIDE.md)：会話・クイズ・データの書き方と、都市を足す順番。
- [15 編パックとサイトの移行](15_JOURNEY_PACKS.md)：旅行編のフォルダ（`journeys/<旅行編ID>/`）と、サイトをレンタルサーバーへ移す計画。

## 準備と起動

- Node.js 22.12以上を勧めます（開発・検証の環境は Node.js 24.19.0 / npm 11.9.0）。Viteの要件は `^20.19.0 || >=22.12.0` です。
- `npm ci` で依存関係を入れ、`npm run dev` で開発サーバーを起動します。表示されたURL（ふつうは `http://localhost:5173`）で遊べます。
- Viteは `0.0.0.0` で待ち受けます。同じネットワークのスマートフォンからは、開発機のIPアドレスと表示されたポートで開きます。外部のクラウド開発環境では、環境のポート公開のURLを使います。
- `npm run dev:sample` は、見本の編を含めて生成し、開発サーバーを起動します（[見本の編](02_TECH_ARCHITECTURE.md#見本の編)）。
- `npm run build` で本番の出力を `dist/` に作り、`npm run preview` で確かめます。`dist/` は静的なホスティングで配信できます。相対パスで組んでいるので、サブディレクトリにも置けます。HTMLファイルを直接開かず、HTTPで開いてください。
- バックエンド・アカウント・クラウドの保存はありません。
- Playwrightを初めて使うときは `npx playwright install chromium` を実行します。

## コマンド

| コマンド | 内容 |
| --- | --- |
| `npm run dev` | コンテンツを生成してから開発サーバーを起動 |
| `npm run dev:sample` | 見本の編（`authoring/templates/sample_trip/`）を含めて生成し、開発サーバーを起動。タイトル画面に「見本の旅」が並ぶ（`npm run dev` に戻すと消える。[見本の編](02_TECH_ARCHITECTURE.md#見本の編)） |
| `npm run content:build`（`content:check`） | 共通データと全旅行編を検証・統合し、`src/content/generated/` に書き出す。成功すると旅行編ごとに提供内容の件数を1行ずつ表示し、警告は件数だけ出す（`-- --verbose` で一覧。[生成時の検査と報告](02_TECH_ARCHITECTURE.md#生成時の検査と報告)）。`-- --with-sample` で見本の編も加える（単体テストの前の生成はこの形） |
| `npm run content:watch` | 生成を1回行い、その後は `content/`・`journeys/<旅行編ID>/content/`・`public/` のファイル（Ink・JSON・画像）を保存するたびに生成し直す（`-- --with-sample` で見本の編も含めて監視）。失敗しても監視を続け、生成物は前回のまま。Ctrl+C で終了 |
| `npm run dev:watch` | `content:watch` と開発サーバーを一緒に起動し、保存した Ink・JSON・画像を開いている画面へ反映する。開発サーバーは最初に生成に成功してから起動する（`npm run dev` と同じ）。Ctrl+C で両方を終了（`-- --with-sample` で見本の編も） |
| `npm run typecheck` | 型検査（`tsc --noEmit`）。生成物を読むので、空のチェックアウトでは先に `npm run content:check` |
| `npm run lint` | `src/` の React のフックの決まりの検査（eslint。`eslint.config.js`）。フックの呼び方の誤り（`rules-of-hooks`）は失敗、依存の書き漏れ（`exhaustive-deps`）は警告で、警告では止まらない。PRのCIでも動く（約15秒） |
| `npm run test:quick` | コンテンツを生成してから速い組の単体テスト（日常の確認。全件は `npm test`・`verify`。[テストの組](10_DEVELOPMENT_CHECKS.md#単体テストの組と所要時間)） |
| `npm test` | コンテンツを生成してから全単体テスト |
| `npm run test:with-sample -- [vitest の引数]` | 見本の編を含めて生成し、引数を `vitest run` に渡して単体テストを流し、最後に見本なしで生成し直す（テストが失敗しても、Ctrl+C で止めても戻す。終了コードは vitest のもの）。見本の編を前提とするテストを絞って流すときに使う（例：`npm run test:with-sample -- tests/sample_trip/`）。`npm test`・`test:quick` は、前の生成で入れた見本を残したまま終わる（毎回見本なしに戻すと1回約18秒長くなるため、このままにする。2026-11-16 のユーザー判断） |
| `npm run test:saves` | コンテンツを生成してから保存関連の単体テスト（`src/persistence/`）だけ。過去のセーブが更新後に再開できることを保証するものではない |
| `npm run build` | 生成・型検査・本番ビルド（`dist/`）と、`dist/` にテスト用のコードやデータがないか、タイトル画面で読み込むファイルにDebugが入っていないか、ライブラリのライセンス一覧（`third-party-licenses.json`）があるかの検査 |
| `npm run verify` | 見本の編を含めた生成・全単体テストの後、見本なしで生成し直して型検査・本番ビルド・`dist/` の検査を行う（公開前・大きな変更） |
| `npm run site:publish` | 本番ビルドを作って、レンタルサーバーへ上げる（変わったファイルだけ。[公開（レンタルサーバー）](#公開レンタルサーバー)）。`-- --dry-run` で何を上げるかだけ表示。`-- --journey <旅行編ID>` で1つの旅行編だけを上げる |
| `npm run journey:pack -- <旅行編ID>` | 1つの旅行編のパックを `dist/` に作って確かめる（公開している旅行編だけ。IDの頭の印、`npm run build`、その旅行編の予算のテストと探索テスト。[1つの旅行編だけを公開する](#1つの旅行編だけを公開する)） |
| `npm run dist:check` | ビルド済みの `dist/` にテスト用の読み取り口・仮データ・見本の旅行編がないか、Debug・プレビューがタイトル画面で読み込まない別のファイルだけにあるか、`package.json` の `dependencies` がすべてライブラリのライセンス一覧に載っているかを検査（`build`・`verify` が自動で実行） |
| `npm run branch:after-squash -- <合流した PR の最後のコミットの SHA> [-m <段落>]...` | GitHub が作業ブランチの PR を squash で合流した後、手元のブランチを `origin/main` に合わせ、合流したコミットを `git merge -s ours` で履歴としてつなぐ（中身は `origin/main` のまま。次の push は PR のブランチへの fast-forward）。コミットしていない変更がある、HEAD が渡した SHA でない、ブランチで変えたファイルが `origin/main` で違う内容のときは、理由と次の手を出して止める。追跡先（upstream）は変えない。push はせず、push のコマンドを出す。`-m` の段落は既定の1行目（`Merge branch head <短いSHA> into <ブランチ> after the squash merge of #<番号>`）の後に足す（署名の行は1つの `-m` に改行でつなぐ） |
| `npm run test:e2e` | E2E（Playwright）の開発サーバーの段（合否判定 `gate`）（[E2Eの段](10_DEVELOPMENT_CHECKS.md#e2eの段)） |
| `npm run test:e2e:prod` | 本番ビルド（`npm run build` の後の `vite preview`）でのE2E。起動・全旅行編の開始画面・ミラノの最初の流れ・Debugモードがオフの間は `?debug` を無視しDebugのファイルを読み込まないこと、ゲームの設定のパスワードでDebugモードをオンにしてDebugを開けること、タイトル画面までの読み込み量の報告 |
| `npm run test:walk` | 見本の編を含めて生成してから、ゲーム関数の層のランダムウォーク（全旅行編を種付きで歩き、保存・詰みを毎手確かめ、固定の歩みではどの開始地点からも1回以上その都市を出て、全都市をクリアしてエピローグを読むことを確かめる）を実行し、到達した内容の要約を表示する。種と手数は `DREAMSCAPE_WALK_SEEDS`・`DREAMSCAPE_WALK_STEPS`（[探索テスト](10_DEVELOPMENT_CHECKS.md#探索テスト)） |
| `npm run test:e2e:webkit` | `@smoke` のテストを iPhone 13 の WebKit で実行（WebKit を入れた環境だけ。CIでは手動の実行だけ） |
| `npm run content:inspect -- <ファイル>` | 1ファイル（`.ink`、`*.data.json` など）の形式とInkコンパイルを確認（使い方は[制作ガイドの「確認と公開前レビュー」](../authoring/CONTENT_GUIDE.md#確認と公開前レビュー)） |
| `npm run journey:new -- <旅行編ID> --name <日本語名> --city <都市ID> --city-name <日本語名>` | 見本の編を複製して新しい旅行編（準備中）を `journeys/<旅行編ID>/content/` に作る。`--prefix <接頭辞>`（省略時は旅行編ID）、`--with-optional`（見本の README の「任意の部分」も複製：推理クイズB・C、時点の場面と品物、ほかの時点の場面、貸し自転車、その国の言葉、旅の図鑑など）。置き換えるものは作った旅行編の `CHECKLIST.md`。見本の出典・画像・文章が残っているうちは `journey:readiness` が示し、`journey:release` は止まる（[新しい編を追加する手順](02_TECH_ARCHITECTURE.md#新しい編を追加する手順)） |
| `npm run journey:scaffold`・`journey:readiness`・`journey:release` | 旅行編へシナリオとクイズを取り込む制作ツール（[手順](../authoring/JOURNEY_AUTHORING.md)） |
| `npm run journey:readthrough -- --journey <旅行編ID>` | 観光地ごとの場面の並びと、各場面の行を道ごとに書き出す（点検の読み物。何も検査しない。先に `npm run content:build`） |
| `npm run story:move-memos -- --journey <旅行編ID> --from <ストーリーID> --to <ストーリーID> [--write]` | 場面を場所のファイルへ移したときに、表情と無言の反応のメモ（`presentation/dialogue-expressions.json`・`dialogue-reactions.json`）のストーリーIDを書き換える（`--write` なしでは件数だけ） |
| `npm run india:draft`・`india:scaffold`・`india:readiness`・`india:release` | インド編だけの制作ツールと、共通の `journey:*` をインド編で動かす短い名前（[旅行編の制作手順](../authoring/JOURNEY_AUTHORING.md)） |
| `npm run journey:transit -- --journey <旅行編ID>` | 都市ごと・乗り物ごとの交通判断（使う・使わない・走っていない・特定できず）の件数と、徒歩の経路がない向き（そのうち、どの経路もない・逆向きだけ徒歩がある向きは注意）・出典のない経路（注意）を表示（`--json` も可。「特定できず」が残ると終了コード1。[乗り物と交通判断台帳](02_TECH_ARCHITECTURE.md#乗り物と交通判断台帳)） |
| `npm run balance:report -- [--journey <旅行編ID>] [--out <ファイル>]` | 旅行編のお金・関係値の出入りと合計を、都市ごとに Markdown の表にする（開発用。先に `npm run content:build`。[お金・関係値のまとめ](10_DEVELOPMENT_CHECKS.md#お金関係値のまとめ)） |
| `npm run voice:script -- --journey <旅行編ID> [--out <フォルダ>]` | 台詞を、声を作る人に渡す台本（ヒロインの `heroine_lines.txt`。ほかの人物は配役 `cast.json` があるとき依頼先ごとの `Aibishub.txt`・`voicevox.txt`）と全員の台詞のデータ（`entries.json`）にして `artifacts/voice/<旅行編ID>/` に書く（1行＝1ファイル。ID は前に渡した台本・`# voice:` のまま変わらない。[台詞の声の台本](../authoring/CONTENT_GUIDE.md#台詞の声の台本と台詞が変わったときの確認2026-11-13)） |
| `npm run voice:tag -- --journey <旅行編ID> --from <フォルダ>` | 届いた声（`<ID>.mp3`・`<ID>.wav`）の行の前に `# voice: <ID>` を書き、その声が言っている文を `journeys/<旅行編ID>/authoring/voice/recorded.json` に記録する（文が台本と違う声・MP3 がまだ `public/assets/voice/` にない声は付けずに理由を出す） |
| `npm run voice:changes -- --journey <旅行編ID>` | 録音した行を `recorded.json` の文と、まだ録音していない行を渡した最新の台本（`journeys/<旅行編ID>/authoring/voice/<日付>/`）と比べ、録り直しが要る行（先に出す）・変わった・なくなった・台本にない台詞を出す（録音した行が変わると `content:build` も注意を出す） |
| `npm run voice:pitch -- <音声ファイル> [...]` | 声の高さ（中央値・10%・90%の Hz と、その幅の半音）を1ファイル1行の JSON で出す（ffmpeg が要る。声の配役で、モデルの見本や届いた声を測る。[人物の声の作り方](../authoring/CHARACTER_VOICE_GUIDE.md#34-声の高さを測る)） |
| `npm run schemas:build` | エディタの入力補助（JSON Schema）を作り直す。`authoring/schemas/` に、旅行編の `manifest.json`・都市・経路・旅行設定・交通判断台帳・クイズ・各カタログのスキーマを書き、`.vscode/settings.json` でそれぞれのファイルに結び付ける（VS Code で項目の候補・型・書き間違いが出る）。データの書式を変えたときに実行し、作ったファイルもコミットする。入力の補助だけで、検査は `content:build` |
| `npm run icons:build` | `authoring/brand/favicon-master.png` から `public/` のファビコン（16・32・48px、顔の切り抜き）、Apple touch icon（180px）、アプリアイコン（192・512px）を作り直す。元画像を差し替えたときだけ実行し、生成した画像もコミットする |
| `npm run images:optimize` | 観光写真を配信用の WebP（品質80）にし、立ち絵の配信用の軽い版（非可逆の WebP 品質85、透明度は可逆）を `authoring/` の元の絵（可逆のPNG）から作る。そのままでは確認だけで、`--write` を付けると書き換える（`--journey <旅行編ID>` で1つの旅行編だけ。例 `npm run images:optimize -- --journey <旅行編ID> --write`）。観察で拡大する写真（観光地の画像と観察資料の画像）は同じ大きさ、ほかは幅1600px・高さ1800pxの枠に収め、写真の色の情報（ICCプロファイル）は残す。カタログの `path`・`width`・`height`・`modificationJa` と観察資料の `path`・`sha256` も書き換え、元のファイルを消す（出典と確認日は変えない）。仮の画像（`isPlaceholder`）と見本の画像は変えない。立ち絵は元の絵から作り直し、変わったものだけ書き換える（元の絵のない可逆の立ち絵は、先にそれを元の絵として残す）。変換できる写真や可逆のまま配信している立ち絵があると `content:build` が警告する |

どの確認をいつ行うかは[開発時の確認](10_DEVELOPMENT_CHECKS.md)にあります。

## 制作ツールのメッセージ

制作ツール（`content:build`・`journey:*`・`voice:*` など）の止める文と注意は、次の決まりで書きます。読むのは、コードを読まない書き手です。文だけで、どこを・どう直すかが分かるようにします。

- **日本語で書き、ファイルはリポジトリの直下からの相対パスで示す。** 絶対パスは機械ごとに違い、長く、報告や資料にそのまま写せません。相対パスは `scripts/content-sources.ts` の `displayPath` で作ります。
- **何が重なったか・食い違ったかと、その場所を名指しする。** 両方のファイルと、そのIDを書きます。「Duplicate battleId」としか言わないと、どのIDが、どのファイルとどのファイルで重なったのかを、書き手が探すことになります。
- **次にすることを書く。** 直し方を一文で言います。
- 思いがけない例外のほかは、stack（コードの呼び出しの跡）を出しません。

例（`scripts/album-images.ts`）：

```text
同じIDのアルバムの絵が2つあります：journeys/trip_a/content/photos/album/a_tower.webp と journeys/trip_b/content/photos/album/a_tower.jpg。ID はファイル名（拡張子を除く）で、すべての旅行編で1つだけにします。どちらかの名前を変えてください（Duplicate album image ID: a_tower）。
```

作り替えのときの改善案の一覧には、この種の直しが8件ありました。絶対パスが入る、成功の行は日本語なのに失敗の文だけ英語、stack ごと出す、「Duplicate battleId」としか言わない、などです。今の重なりの検査（`scripts/content-validation-utils.ts` の `unique()`）は、IDと、分かるときは両方のファイルを言うようになりましたが、文はまだ英語です。

## 生成と編集の流れ

- ゲームは `content/` を直接読まず、`npm run content:build` が書き出す生成物（`src/content/generated/`）だけを読みます。生成物は手で編集しません（[生成物](02_TECH_ARCHITECTURE.md#生成物手動で編集しない)）。Ink・JSON・画像を編集した後は `npm run content:build` を実行します。`dev`・`test`・`test:quick`・`build`・`verify` は自動で実行します。
- `vite` を直接起動するときも、先に `npm run content:build` を実行します。生成していないと、警告なしに画像のない状態で起動します。空のチェックアウトで `npm run typecheck` だけを実行するときも、先に `npm run content:check` で生成します。
- Inkは公式のinkjsのコンパイラ（`inkjs/compiler/Compiler`）でコンパイルし、`src/content/generated/stories.json` に書きます。独自のInkパーサー・外部コマンド・.NETの準備は要りません。ブラウザでは `inkjs` のランタイムで動かします。
- 開発サーバーを起動したままInkを書き直したら、別のターミナルで `npm run content:build` を実行します。生成したJSONの変化をViteが反映します。
- 保存のたびに自動で生成し直すには、開発サーバーの代わりに `npm run dev:watch` を使います（開発サーバーをもう起動しているときは、別のターミナルで `npm run content:watch`）。Ink・JSON・画像のどれを保存しても、約5秒で生成し直します。失敗したときは理由を表示し、生成物を前回のままにして、直して保存するのを待ちます。`dev:watch` の最初の生成が失敗したときは、直して生成に成功してから開発サーバーを起動します。
- 監視している間は `npm test`・`npm run test:quick` を実行しないでください。テストの前の生成は見本の編を含め、次の自動の生成が見本なしに戻すためです。生成物は開発サーバーとテストで共通の1つです。
- 監視は Linux・Node 22 で確かめています。Linux ではフォルダごとに監視するので、一時ファイルに書いて置き換える保存（`journey:release` の書き込み、`sed -i`、安全な保存をするエディタ）の後の保存も、新しく作ったフォルダの中の保存も拾います。macOS・Windows では Node の再帰的なファイル監視を使います（まだ確かめていません）。

## Debugモード

制作・確認用のDebug（「場面の確認」と起動URL）と、公開版でDebugモードをオンにする方法は、[開発時の確認の「Debug起動URL」](10_DEVELOPMENT_CHECKS.md#debug起動url)と[技術設計の「UX/スマホ」のDebugモードの項](02_TECH_ARCHITECTURE.md#uxスマホ)にあります。Debugで遊んだ場面は、通常のセーブの保存・再開の確認の代わりにしません。

## 公開（GitHub Pages）

- 公開先：https://nagaihimitsu.github.io/dreamscape/
- `.github/workflows/pages.yml` が、`main` へのpushで本番ビルド（コンテンツの検証・型検査・`dist/` の検査を含む）を行い、成功した `dist/` をGitHub Pagesへ公開します。PRでは `ci.yml` の本番ビルドとフックの検査（`npm run lint`）だけが動きます。単体テスト・E2E・探索は手動（Actionsから実行）だけです（[CI](10_DEVELOPMENT_CHECKS.md#cigithub-actions)）。
- 初めてのときだけ、リポジトリの **Settings → Pages → Build and deployment → Source: GitHub Actions** を選びます。設定の後は、Actionsの「Deploy to GitHub Pages」から手で実行することもできます。公開の設定とデプロイには、GitHub側の権限が要ります。
- 公開のたびに、ビルドに公開の番号が入ります（`DREAMSCAPE_RELEASE`。`pages.yml` がワークフローの実行番号を渡します。手元のビルドは0）。「オフラインで遊ぶ」で旅行編を端末に入れた人は、番号の小さい版を受け取りません。前の版に戻すときは、古い実行のやり直し（Re-run）ではなく、取り消しのコミットを `main` に入れるか、手動実行で新しく公開してください。`pages.yml` は名前を変えず、作り直さないでください：実行番号はワークフローのファイルごとに数えるので1に戻り、旅行編を入れた端末は、番号が前の値を超えるまで何も言わずに前の版のままになります（名前を変えず作り直さなければ、番号に手を入れることはありません。どうしても名前を変えるか作り直すときだけ、前のファイルの最後の実行番号を、ビルドの前の手順で足します。GitHub Actions の式では足し算ができないので、シェルで計算します。最後の番号が412なら `- run: echo "DREAMSCAPE_RELEASE=$(( ${{ github.run_number }} + 412 ))" >> "$GITHUB_ENV"` とし、ビルドの手順の `env` から `DREAMSCAPE_RELEASE` を外します）（[技術設計の「オフラインで遊ぶ」](02_TECH_ARCHITECTURE.md#オフラインで遊ぶ)）。
- 旅行編の「公開中」（`manifest.json` の `status: "available"`）は、このソースでのビルドの登録状態です。サイトに出すには、別にGitHub Pagesへのデプロイが要ります。

### 別のサイトに置く

本番ビルドの `dist/` の中身一式が、そのままゲームです（2026-11-29。別のホームページへ移すための切り出し）。サーバーの仕組みは要らず、ファイルを置けるサイトならどこでも動きます。

- 受け取り方：Actions の「Deploy Dreamscape to GitHub Pages」を手で実行（Run workflow）すると、その実行のページの Artifacts に `dreamscape-site`（`dist/` の中身のzip。14日で消える）が出ます。公開の番号（`DREAMSCAPE_RELEASE`）が入っているので、手元でビルドするよりこちらを使います（手で実行すると、GitHub Pages にも同じ版が公開されます）。
- 置き方：zipの中身を、サイトのフォルダ（例：`https://example.com/dreamscape/`）にそのまま置きます。どのフォルダでも、サイトの一番上でも動きます（アドレスはみな `index.html` からの相対。サイトの一番上から始まるアドレスがあると `dist:check` が止めます）。一番上に置くときは、サイトのほかのページが `assets/`・`journeys/` などゲームと同じ名前のファイル・フォルダを使っていないことを確かめます。サービスワーカーは、ゲームのファイル（`index.html` の隣と `assets/`・`journeys/` の下）にしか応えないので、サイトのほかのページを溜め込みません。
- 1つのサイト（ドメイン）に置くのは1つにします。セーブ・設定・端末に入れた旅行編は、ドメインごとに1つの置き場を使うため、同じドメインに2つ置くと混ざります。
- サイトの決まりで外の読み込みを制限している（Content-Security-Policy）ときは、フォント（`fonts.googleapis.com`・`fonts.gstatic.com`）と地図のタイル（`tile.openstreetmap.org`）を許します。
- ほかのページの中に枠（iframe）で出すこともできます。例：`<iframe src="https://example.com/dreamscape/" title="Dreamscape" allow="autoplay; fullscreen" style="width:100%;height:100dvh;border:0"></iframe>`。ほかのドメインのページの枠の中では、ブラウザが保存を別にするので、直接開いたときのセーブは見えません（ブラウザによっては消えやすくなります）。
- セーブの引き継ぎ：セーブはブラウザのアドレス（ドメイン）ごとに分かれるので、アドレスが変わると前のセーブは見えません。開発中のため引き継ぎの仕組みは作っていません（AGENTS.md「データ・セーブ・品質」）。
- 移した先で公開を続けるときは、公開のたびに `DREAMSCAPE_RELEASE` が前より大きい版を置きます（「オフラインで遊ぶ」の端末は番号の小さい版を受け取りません。上の「公開」）。新しいドメインでは端末の記録が空から始まるので、番号はいくつから始めても構いません。

## 公開（レンタルサーバー）

2026-12-04のユーザー判断で、サイトを GitHub Pages からレンタルサーバーへ移します（12月中旬を目処。[編パックとサイトの移行](15_JOURNEY_PACKS.md)の段階3）。移るまでは、GitHub Pages への公開（上の「公開（GitHub Pages）」）も続きます。`npm run site:publish` は、ゲームを作って、レンタルサーバーへ FTPS で上げる命令です。GitHub がなくても、手元の PC だけで動きます。

### はじめに1回だけ

1. サーバーの管理画面で、ゲームを置くアドレスを HTTPS にします（「常時SSL」など）。サービスワーカーと「オフラインで遊ぶ」は HTTPS でだけ動きます。
2. `site-publish.example.env` を同じ場所に `site-publish.env` という名前でコピーし、管理画面にある FTP の情報を書きます。`site-publish.env` は Git に入りません（`.gitignore`）。パスワードは、ほかのファイルやリポジトリに書かないでください。同じ名前の環境変数があれば、そちらが使われます。

| 設定 | 中身 |
| --- | --- |
| `SITE_FTP_HOST` | FTP サーバーのホスト名。証明書の名前と合うよう、管理画面にあるサーバーのホスト名（例：`sv0000.example.ne.jp`）を書きます。自分のドメインで証明書が合わないと止まります |
| `SITE_FTP_USER`・`SITE_FTP_PASSWORD` | FTP のユーザー名とパスワード |
| `SITE_FTP_DIR` | `index.html` を置くサーバーのフォルダ（`/` から。例：`/example.com/public_html/dreamscape`）。なければ作ります |
| `SITE_FTP_PORT` | 任意。ふつうは21（既定） |
| `SITE_FTP_TLS` | 任意。`explicit`（FTPS。既定）、`implicit`（990番などの FTPS）、`off`（暗号化しない FTP。パスワードがそのまま流れるので、サーバーが FTPS を使えないときだけにします。FTPS を使えないサーバーでは、命令がそう知らせます） |
| `SITE_URL` | 任意。ゲームのアドレス（`https://` から）。書くと、上げた後にサイトを確かめます（下） |
| `SITE_HTACCESS` | 任意。`off` にすると、サーバーの設定ファイル `.htaccess` を上げません |

### 公開する

`npm run site:publish` が、次の順に進めます。

1. サーバーにある一覧（`offline-files.json` と、旅行編の一覧 `journeys/index.json` が名指す各編の一覧。公開中の版のすべてのファイルと、その中身の印）を読みます。手元に記録は残しません。
2. 公開の番号（`DREAMSCAPE_RELEASE`）を、今の時刻（世界標準時の年月日時分。例：`202612151230`）で付けます。サーバーの版の番号以下になるときは、その次の番号にします。
3. `npm run build` で作ります（生成・型検査・本番ビルド・`dist:check`。GitHub の自動の確認と同じ検査）。止まったら、何も上げません。
4. 新しいファイルと変わったファイルだけを上げます。旅行編の一覧 `journeys/index.json`・ゲームのページ・`offline-files.json`・`sw.js` は、ほかのファイル（一覧が名指す旅行編のパックも）がそろってから最後に上げます。そのあと、新しい版にないファイルを消します。消すのは、サーバーの一覧に載っていたファイルだけで、サイトのほかのページには触れません。
5. `SITE_URL` があれば、ブラウザと同じようにサイトを開き、今上げた版が返ってくるかと、ファイルの種類（`.js`・`.webp`・`.mp3` など。間違っているとゲームが動かない）を確かめて、直すことを表示します。

- 途中で止まったとき（回線が切れたなど）：もう一度 `npm run site:publish` を実行します。`offline-files.json` は最後のほうに上げるので、サーバーは前の版のまま（先に上がった旅行編の一覧も読みます）、続きは前の版との違いから上げ直します。ビルドを待たずに今の `dist/` を上げ直すときは `-- --no-build` を付けます。途中で切れた接続は、1つのファイルごとに3回までつなぎ直します。
- `-- --dry-run`：サーバーの版と今の `dist/` を比べ、上げるファイル・消すファイルの数だけを表示します（何も変えません）。
- `-- --all`：サーバーのファイルを手で変えたときなどに、変わっていないファイルも全部上げ直します。
- サーバーの設定ファイル：ゲームのフォルダに `.htaccess`（[scripts/site.htaccess](../scripts/site.htaccess)）を上げます。中身は、ファイルの種類（`AddType`）と、ページ・旅行編の一覧・`offline-files.json`・`sw.js` を毎回確かめさせる設定です。フォルダにサイトの `.htaccess`（管理画面の HTTPS の転送など）が前からあれば、それは変えず、ゲームの設定は入れません。`.htaccess` でサイトが開けなくなるサーバーでは `SITE_HTACCESS=off` にし、サーバーの `.htaccess` を消します。
- 移る前の GitHub Pages とは、アドレス（ドメイン）が違うので、セーブ・設定・端末に入れた旅行編は引き継がれません（上の「別のサイトに置く」）。

旅行編を足したり直したりしただけなら、ゲームの本体のファイル（ページ・プログラム・共通のデータ）は1バイトも変わりません（[編パックとサイトの移行](15_JOURNEY_PACKS.md)の段階2e）。そのため `npm run site:publish` が上げるのは、その旅行編のファイルと、旅行編の一覧などの小さなファイルだけです。

### 1つの旅行編だけを公開する

ほかの旅行編や本体に、まだ公開しない変更があるときは、`npm run site:publish -- --journey <旅行編ID>` で、その旅行編だけを上げます。

1. その旅行編のパックを作って確かめます（`npm run journey:pack -- <旅行編ID>` と同じ）。
   - 準備中の旅行編は作りません。
   - IDの頭の印（`manifest.json` の `authoring.eventPrefix`）がない旅行編と、印のないIDがある旅行編も作りません。印のないIDは、`content:build` では注意だけですが、別々に上げるパックどうしでIDが重ならないよう、ここでは止めます。ミラノ編は印ができる前からあるので、印なしで作れます。
   - そのあと `npm run build` と、その旅行編の予算のテスト（いちばん安く回っても本筋を最後まで遊べるか）と探索テストをします。
2. ビルドしたゲームの本体が、サーバーの本体と1バイトも違わないことを確かめます。違うときは止まり、全体の公開（`npm run site:publish`）を案内します。パックは、作ったときと同じ本体の隣にだけ置けるからです。
3. その旅行編の、新しいファイルと変わったファイルを上げます。
4. 旅行編の一覧 `journeys/index.json` を上げます。サーバーの一覧の、その旅行編の行とファイルの名前だけを新しくし、公開の番号を付け直したものです。ほかの旅行編は、サーバーのままです。
5. その旅行編の、もう使わないファイルを消します。

`-- --dry-run`・`-- --no-build`・`-- --all` は、全体の公開と同じように使えます。

## 今の実装の範囲

- 遊べる旅行編：インド・ゴールデントライアングル編（デリー・アーグラ・ジャイプールの3都市）、ミラノ編（1都市）、エジプト編（カイロ・ギザとルクソールの2都市）。タイトルの一覧はこの順に並ぶ（manifest の `order`。2026-11-29のユーザー判断でインド編を先にした）。どの出来事も同じ1つの場面（[場面を1つにする](17_ONE_SCENE.md)）で、どの旅行編にも、観光地の場面（案内とクイズ）・都市フィナーレ・エピローグ・時点に置いた場面・デート・告白（受け入れ・保留・断り）・彼女の返事と、オープニングムービーがあります。
  - ミラノ編：写真の観察、推理クイズB（スカラ座）・C（ブレラ絵画館）、英語版。
  - インド編：都市ごとの告白、アーグラの日帰りツアー、ミニゲーム、旅の図鑑、アルバムの絵、ヒロインの台詞の声、旅行編のBGM、英語版。推理クイズは、デリーを発つ日のニューデリー駅の場面（`gt_delhi_depart_scam_quiz`。ロディ・ガーデンで聞いた話を覚えているときだけ）と、アーグラの都市フィナーレ（`gt_agra_finale_battle`）にあります。観光地の場面は観察を開きません（2026-11-11のユーザー判断で観察をなくした）。
  - エジプト編：2都市を夜行列車で行き来する旅（カイロに戻ってカイロをクリアすると旅の終わり）、写真の観察（1つの観光地で何枚もの写真）、観光地や駅・列車の場面の推理クイズ、カイロの日帰りツアー、ミニゲーム、旅の図鑑、旅行編のBGM。英語版と台詞の声はまだありません。
  - 共通の仕組み：効果音・BGM・環境音（[技術設計の「UX/スマホ」](02_TECH_ARCHITECTURE.md#uxスマホ)）、Debugモード（上の「Debugモード」）。
- 準備中の旅行編：ウズベキスタン編（4都市）、ルアンパパーン編（市街地）、スリランカ編（6都市）。どちらもシナリオとクイズは未制作で、本番では「公開をお待ちください」の画面だけです。写真は開発サーバーだけで配信し、公開版（本番ビルド）には入れません。登録してある内容は[旅行編の制作手順](../authoring/JOURNEY_AUTHORING.md#ウズベキスタン編の例)にあります（スリランカ編は同じ手順の「スリランカ編」）。
- 対象外：世界地図、3D、アカウント、オンラインの保存、恋人になった後の長い章。
- 絵：観察と手がかり帳は、利用条件を確かめた実物の写真です。画像を登録していない会話の背景と、専用の絵を登録していないクイズの相手は、簡単なSVGの絵か抽象的な表示です。文字は Noto Sans JP（Google Fonts、SIL OFL）を読み込めたときに使い、読み込めなくてもシステムの文字で動きます。ミニゲーム「手のひらの模様」のローマ字の名前の字 Fasol SP Demo（Sasha Pavljenko のデモ版。商用を含めて無料、再販売は禁止）は、配布のままのファイルをゲームと一緒に配ります（`src/minigames/mehndi_hidden_name/fonts/`、利用許諾の写し `LICENSE-FasolSP.txt` と一緒に）。英字と空白だけに使い、ほかの字は Noto Sans JP で描きます。
