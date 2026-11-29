# 開発時の確認

変更の影響範囲に合わせて確認を選ぶ。ファイルの拡張子だけで判断せず、Ink・JSONが生成データや画面に渡る経路、共通コンポーネントや保存への影響も確認する。

| 変更 | 主な確認 |
| --- | --- |
| 文書（Markdown）の追加・移動・リンク | `npx vitest run scripts/docs-links.test.ts`（生成不要。Git管理下の全Markdownの相対リンク先が存在するかを検査する。新しいファイルは `git add` 後に対象になる） |
| 誤字・会話文 | Ink・JSONの変更は `npm run content:check` と必要な会話経路の実表示。型やUIコードにも影響する場合は型検査や対象テストを追加 |
| 画像・背景 | `npm run content:check`、対象画面の実表示と必要な画像失敗時の表示。画像の配置・パスを変えた場合はE2E一式（`npm run test:e2e`）も実行 |
| CSS・UIの小変更 | 対象操作とスマートフォン幅の実画面（押す部品の大きさは[タップ領域](#タップ領域)）。共通UIや型・操作への影響に応じて `npm run typecheck` やE2E一式を追加 |
| ゲームルール | 該当ドメインテストと必要な画面操作。型・共通進行への影響があれば型検査と関連テストを追加 |
| 画面が出す操作（ボタン・選択肢の出し方や押せる条件）・行動の一覧（`src/domain/player-action.ts` の `listPlayerActions`） | 画面の判定は関数に置き、画面と `listPlayerActions` の両方がそれを呼ぶ（[探索テスト](#探索テスト)）。`npx vitest run src/domain/player-action.test.ts` と `npm run test:walk`（関数の層のランダムウォーク、約22秒。先に `content:build -- --with-sample` を自動で実行）、変えた画面の操作 |
| 旅行編フォルダの追加・削除、統合規則・生成処理の変更 | `npm run content:build`、`npx vitest run scripts/journey-folders.test.ts scripts/content-sources.test.ts scripts/catalog-merge.test.ts scripts/content-ownership.test.ts scripts/content-validation.test.ts scripts/content-report.test.ts scripts/content-boundary.test.ts tests/journeys/sample_trip/`（先に `npm run content:build -- --with-sample`）、旅行編を外す・改名するときはその旅行編の `tests/journeys/<旅行編ID>/`（[旅行編ごとのテスト](#旅行編ごとのテスト)）、E2E一式（`boot.spec.ts` が登録済みの全旅行編の開始画面を開く） |
| 見本の編（`authoring/templates/sample_trip/`）・データの書式（スキーマ）の変更 | `npx vitest run tests/journeys/sample_trip/`（先に `npm run content:build -- --with-sample`）。必須項目が増えたときは、まず見本のテストが失敗して知らせる。見本の README の一覧と必須ファイルのエラーも直す。`npm run dev:sample` で実際に遊べる。画面で最後まで遊べることは見本の編の段（`npm run test:e2e:sample`。[E2Eの段](#e2eの段)）で確かめる。見本を変えたら、見本を複製する `journey:new` と見本の内容の残りの検査も確かめる：`npx vitest run scripts/journey-new.test.ts scripts/sample-leftovers.test.ts` |
| ひな形作成 `journey:new`・見本の内容の残りの検査（`scripts/journey-new.ts`・`scripts/sample-journey.ts`・`scripts/journey-readiness.ts`・`scripts/promote-journey.ts`） | `npx vitest run scripts/journey-new.test.ts scripts/sample-leftovers.test.ts tests/journeys/sample_trip/sample-journey.test.ts`（一時コピーで作成・生成・readiness・`journey:release --check`、`city:bundle` の書き出しと確認、観察資料・交通判断台帳がないときの `journey:scaffold`・`journey:transit` の案内まで行う。名前と並び順は一時コピーの旅行編と重ならないものを選ぶので、`journey:new` で作った旅行編がリポジトリにあっても通る。約13秒）。作った旅行編が画面で準備中として開くことは、CIの見本の編の段が確かめる（[E2Eの段](#e2eの段)）。readiness と release を変えたら `scripts/journey-authoring.test.ts`・`scripts/journey-release.test.ts`・`scripts/journey-release-pipeline.test.ts` も実行する。`journey:readiness`・`journey:scaffold`・`journey:release`・`journey:scenario`・`journey:transit`・`city:bundle`・`content:inspect` の引数・表示・エラーの出し方を変えたら `npx vitest run scripts/journey-cli.test.ts`（生成不要。速い組。エラーは説明と、その原因（例：壊れた JSON の行と列）だけを出し、スタックトレースを出さずに終了コード1になることを、コマンドを実際に起動して確かめる。`scripts/cli-error.ts`） |
| 保存・進行 | 同一バージョン内の保存・再開、読めないデータの保護、明示消去、別タブ、報酬重複防止の関連テスト（`src/persistence/` は `npm run test:saves`）とE2E一式、必要な実画面。型・共通基盤の影響に応じて型検査と検証範囲を広げる |
| CI・Playwrightの設定、E2Eの共通部品、本番ビルドの検査（`.github/workflows/`・`playwright*.config.ts`・`tests/e2e/helpers.ts`・`tests/e2e/dist-server.ts`・`scripts/dist-guard.ts`・`scripts/withheld-files.ts`） | `npm run build`（`dist/` の検査を含む）、`npx vitest run scripts/dist-guard.test.ts scripts/withheld-files.test.ts scripts/e2e-specs.test.ts scripts/story-validation-cache.test.ts`、E2Eの全段（`npm run test:e2e`、`npm run test:e2e:prod`、`npm run test:e2e:sample`。続けて1つずつ実行する）。ワークフローの変更はPRで実際の実行結果を確認する |
| 読み込み（旅行編ごとのデータの読み込み `src/content/index.ts`・`src/content/journey-part-files*.ts`・`src/app/JourneyContentGate.tsx`・`scripts/journey-parts-build.ts`、後から読み込む部品、サービスワーカー `src/sw/`・`src/app/service-worker.ts`・`scripts/service-worker-build.ts`、`index.html`。サービスワーカーを変えたら下の「オフラインで遊ぶ」の行も） | `npm run build`（`dist/` の検査を含む）、`npx vitest run scripts/dist-guard.test.ts scripts/journey-parts-build.test.ts src/sw/ scripts/service-worker-build.test.ts src/domain/one-journey-content.test.ts`（最後の1つは、1つの旅行編の部分だけを読み込んだページで最初の街歩きから出発できるか。先に `npm run content:build -- --with-sample`）、`npx playwright test -c playwright.prod.config.ts`（本番ビルドの段）。読み込みの時間は[技術設計の「読み込みを速くする工夫」](02_TECH_ARCHITECTURE.md#読み込みを速くする工夫)の計り方で前後を比べる |
| 「オフラインで遊ぶ」（端末に入れる仕組み `src/offline/`・`src/sw/offline-rules.ts`・`src/sw/service-worker.ts`、画面 `src/app/OfflinePlayDialog.tsx`・`src/app/offline-rows.ts`・`src/app/offline-summary.ts`、ビルドの一覧 `scripts/offline-list-build.ts`・`scripts/journey-files.ts`・`scripts/content-outputs.ts`、公開の番号 `.github/workflows/pages.yml`） | `npx vitest run src/offline/ src/sw/ src/app/offline-rows.test.ts src/app/worker-takeover.test.ts src/app/last-journey.test.ts scripts/journey-parts-build.test.ts scripts/offline-list-build.test.ts scripts/service-worker-build.test.ts scripts/dist-guard.test.ts scripts/withheld-files.test.ts scripts/e2e-specs.test.ts`（先に `npm run content:build`：`scripts/withheld-files.test.ts` と `scripts/dist-guard.test.ts` の一部が生成物の旅行編の一覧を読む。ほかは生成不要の速い組）、`npm run build`（`dist/` の検査が一覧をビルドと突き合わせ、端末に入れる大きさを出す）、`npx playwright test -c playwright.prod.config.ts tests/e2e/offline.spec.ts`（本番ビルドの段。先に `npm run build` をする設定なので、ほかの段と同時に実行しない）。タイトルの入口を変えたら `npx playwright test --project=gate tests/e2e/short-screen.spec.ts`。タイトルが開く旅行編の決まり（`src/app/last-journey.ts`。通信がないときに入っている旅行編を選ぶ）を変えたら、`index.html` の先頭のスクリプトとの突き合わせ（`scripts/journey-parts-build.test.ts`）と `npx playwright test --project=gate tests/e2e/save-load.spec.ts`（端末ごとの好みのキー）も。画面の変更は320・360・390px幅と320×568・320×480の実画面（本番ビルドを `vite preview` で開く。開発サーバーでは入れられない）。サービスワーカーが応えるメディア（BGM・声・ムービー）や置き場の形を変えたら、[実機確認](#オフラインで遊ぶの実機確認)もする。仕組みは[技術設計の「オフラインで遊ぶ」](02_TECH_ARCHITECTURE.md#オフラインで遊ぶ) |
| 画面一覧（`npm run screens`・`scripts/dev/screen-gallery.ts`・`tests/screens/`） | `npx vitest run scripts/dev/screen-gallery.test.ts`、`npm run screens` で一覧ができること |
| JSON の入力補助（`npm run schemas:build`・`scripts/json-schemas.ts`）と、制作ツールが書く JSON の書き方（`scripts/json-text.ts`） | データの書式（zod のスキーマ）・登録ファイルの種類・`manifest.json` の項目を変えたら `npm run schemas:build` を実行して、`authoring/schemas/` と `.vscode/settings.json` もコミットする。`npx vitest run scripts/json-schemas.test.ts scripts/json-text.test.ts`（生成不要。速い組。入力補助のファイルが最新か、作者が書くどの JSON にもちょうど1つのスキーマが当たるか、旅行編の `manifest.json`（見本の編と `journey:new` の写しも）の項目の順、変わらないファイルは書き直さず、変わったファイルもそのファイルの項目の順で書くこと）。`city:bundle` の書き込みを変えたら、`scripts/city-bundle.test.ts` も実行する（ミラノの経路を1件直すと、差分がその2行だけになること） |
| 保存のたびの自動生成 `content:watch`・`dev:watch`（`scripts/content-watch.ts`） | `npx vitest run scripts/content-watch.test.ts`（生成不要。速い組。監視しないファイル、まとめて1回の生成、生成中の保存は終わった後に1回、失敗の後も続けること、一時フォルダの実際のファイルで、その場の保存・一時ファイルからの置き換え（`city:bundle`・`journey:release` の書き方、`sed -i`、エディタの安全な保存）を繰り返しても毎回知らせること、後から加わった・作り直したフォルダの中の保存も知らせること）。生成と開発サーバーを動かす部分は合否判定の段がないので、変えたら `npm run dev:watch` を起動し、JSON を保存して生成し直すこと、同じファイルを一時ファイルから置き換えた後にその場で保存しても生成し直すこと、壊れた JSON で失敗を表示して監視を続けること、最初の生成が失敗したときは直して成功してから開発サーバーが起動すること、Ctrl+C で開発サーバーも止まることを確かめる |
| 単体テストの設定・テストの組・テスト用フィクスチャ（`vite.config.ts` の `test`・`scripts/test-sets.ts`・`scripts/test-image-guard.ts`・`src/content/test-fixtures.ts`） | `npx vitest run scripts/test-sets.test.ts scripts/test-image-guard.test.ts src/content/test-fixtures.test.ts`（先に `content:build`）、`npm test`（両方の組） |
| ミニゲーム（`src/minigames/`：登録・札・枠・エンジンと皮、5つの会話の画面の `ChoicePoint`・`MiniGameSlot`、`src/domain/minigame.ts`、`scripts/scene-walk.ts` のミニゲームの検査、Debugの「ミニゲームの見本」） | `npx vitest run src/minigames/ scripts/scene-walk-minigame.test.ts scripts/scene-walk.test.ts src/domain/player-action.test.ts tests/journeys/golden_triangle/mehtab-bagh-cricket.test.ts scripts/dist-guard.test.ts`（先に `npm run content:build -- --with-sample`。`src/minigames/minigame-uses.test.ts` が全ての使い所を全ての結果で遊ぶ）、`npx playwright test tests/e2e/minigames.spec.ts`（Debugの部屋で全てのゲーム）、使い所の場面の実画面（スマートフォン幅、自分で・おまかせ・動きを減らす）。ゲームを1つ足したときは [13 ミニゲームの仕組み](13_MINIGAMES.md#7-ゲームを足す手順作る人へ) の手順 |
| Debug・場面の組み立て部品・Debug起動URL（`src/dev/`）、Debugモード（`src/app/debug-mode.ts`・`src/app/DebugModeSetting.tsx`・`src/main.tsx`）、関係の変化の表示（`src/domain/relationship-change.ts`・`src/components/RelationshipChangeNote.tsx`） | `npx vitest run src/dev/ src/app/debug-mode.test.ts src/app/DebugModeSetting.test.ts src/components/RelationshipChangeNote.test.ts src/domain/relationship-change.test.ts src/domain/relationship-change-play.test.ts scripts/dist-guard.test.ts scripts/e2e-specs.test.ts`（先に `npm run content:build -- --with-sample`）、`npm run build`（`dist/` の検査）、`npx playwright test --project=debug`（`debug-scenes.spec.ts`・`debug-tools.spec.ts`・`relationship-change.spec.ts`・`debug-mode-dev.spec.ts`）と `npm run test:e2e:prod`（`debug-mode.spec.ts`。Debugモードは本番ビルドでだけ意味が変わる）。部品・仮の場面（`test-cities.ts`・`fixture-template.ts`）を変えたら、それを使う単体テスト（`npm run test:quick`。`src/domain` と `tests/journeys/` の試験用の都市を使うテストを含む）と `inter-city.spec.ts` も実行する。Debug画面・設定のDebugモードの欄・関係の変化の表示の変更は320・360・390px幅の実画面（[Debug起動URL](#debug起動url)） |
| 会話の全分岐検査とそのキャッシュ（`scripts/ink-validation.ts`・`scripts/story-validation-cache.ts`） | `npx vitest run scripts/story-validation-cache.test.ts scripts/story-validation-cache-content.test.ts`（先に `content:build`）、`npm run content:build -- --no-cache` と通常の `npm run content:build` が同じ結果になること。検査コードを変えると指紋が変わり、次の生成はすべて検査する（[キャッシュ](#会話の全分岐検査のキャッシュ)） |
| お金・AP・関係値のまとめ `balance:report`（`scripts/journey-balance.ts`・`scripts/inspect-journey-balance.ts`） | `npx vitest run scripts/journey-balance.test.ts`（生成不要。速い組）。`npm run content:build` の後に `npm run balance:report -- --journey <旅行編ID>` が表を出すこと（[お金・AP・関係値のまとめ](#お金ap関係値のまとめ)） |
| 旅行の予算・運賃・入場料・ツアーの料金・本筋の場面の支払い（`initialBudget`・`travel/`・`tours/`・`# on_done: money`） | `npx vitest run scripts/journey-budget.test.ts`（先に `content:build`。速い組）。公開中の全旅行編（見本を含めて生成したときは見本も）で、いちばん安く回れば本筋を最後まで遊べること（各都市のフィナーレに要る本筋の、いちばん安い運賃・入場料・ツアーの料金・`# on_done: money` の合計が予算以下）を確かめる。いちばん高く遊ぶと足りなくなるのは遊びの結果で、検査しない（[お金・AP・関係値のまとめ](#お金ap関係値のまとめ)で見る） |
| 大きな変更・公開前 | `npm run verify`、E2E一式（`npm run test:e2e`）、本番ビルドの段（`npm run test:e2e:prod`）と見本の編の段（`npm run test:e2e:sample`）、影響範囲に応じた実画面確認（`npm run screens` の画面一覧を含む）、[想定する遊び手での確認](#想定する遊び手での確認) |

`npm run content:check` は差分検証ではなく全コンテンツを検証・生成する。対象テストを絞る場合、例えば `npm test -- src/domain/encounter.test.ts` は通常どおり `pretest` でコンテンツを生成してから、そのテストだけを実行する。Playwrightの `webServer` は、開発サーバーの段では `npm run dev` を実行してその `predev` がコンテンツを生成し、本番ビルドの段では `npm run build` の後に `vite preview` を起動し、見本の編の段では `npm run dev:sample`（見本を含めた生成と開発サーバー）を別のポートで起動する。既に起動したサーバーを再利用する場合は、対象の変更が反映され、生成物が最新であることを確認する。自動テストの通過だけを写真の切れ方や操作性の目視確認の代わりにはしない。

小変更のたびに全単体テストや全E2Eを手元で実行する必要はない。日常の単体テストは `npm run test:quick`（速い組。[単体テストの組](#単体テストの組と所要時間)）とし、全件（`npm test`）は、公開前・大きな変更の `npm run verify` と、手動で動かすCIで実行する。GitHub Actionsは、PRでは本番ビルドだけを、`main` へのpushでは本番ビルドと公開を自動で実行し、単体テスト・E2E・探索は手動でだけ動かす（[CI](#cigithub-actions)）。上の表でE2E一式を挙げた変更は、PRを出す前に手元で実行する。開発中は、現在の版より前の旧開発版セーブを更新後に再開できることは保証せず、旧互換テストを新機能ごとに増やす必要はない。現在のゲームの保存・再開や読めないデータの保護は維持する。

`npm test`・`npm run test:quick` と `npm run build` はそれぞれ実行前にコンテンツを生成する。単体テストの前の生成は見本の編を含め（`npm run content:build -- --with-sample`。[見本の編](02_TECH_ARCHITECTURE.md#見本の編)）、`npm run build` と `npm run dev` の前の生成は含めない。`npm run verify` は、見本を含めた生成、全ユニットテスト、`npm run build`（見本なしの生成、型検査、製品ビルド、`dist/` の検査）を順に行う一括用コマンドで、生成は2回行う。最初の生成は会話の全分岐検査のキャッシュを使わずにすべて検査する（`content:build -- --no-cache --with-sample`。[キャッシュ](#会話の全分岐検査のキャッシュ)）。この中の `npm run test --ignore-scripts` は直前の生成を利用して `pretest` のみ省略している。個別に `--ignore-scripts` を付ける、または `npx vitest run` を直接呼ぶ場合は自動生成されないため、Ink・JSON等を変更した後は事前に `npm run content:build -- --with-sample` を実行する。見本の編を前提とするテスト（`tests/journeys/sample_trip/route.test.ts` など）は、見本なしで生成した後に実行すると、このコマンドを案内して失敗する。見本を含めた生成、テスト、見本なしでの生成し直しを1回で行うには `npm run test:with-sample -- <vitest の引数>` を使う（テストが失敗しても、途中で止めても、見本なしに戻す）。生成物は1つなので、`npm run dev` を起動したまま単体テスト（`npm run test:quick`・`npm test`）を実行すると、テストの前の生成で見本の編が加わり、その開発サーバーにも「見本の旅」が出る。次に見本なしで生成する（`npm run content:build`、`npm run dev` の起動し直し、`npm run build`。`npm run verify` は最後に行う）まで残る。逆に `npm run dev:sample` の起動中に見本なしで生成すると、見本は消える。E2Eの見本の編の段も見本を含めて生成し、終わると見本なしで生成し直す（[E2Eの段](#e2eの段)）。生成物の鮮度が分からない場合も再生成する。

ゲームと、データを参照するだけの単体テストは `content/` のJSONを直接読まず、`npm run content:build` が検証・統合して書き出す `src/content/generated/content/`（生成物。手動編集しない）を読む。JSONを編集した後も `npm run content:build` を実行する。一方、原本を一時フィクスチャへ写して書き換え、生成を検証するテスト（`src/content/*-content.test.ts` など）と制作ツールは `content/`（旅行編フォルダを含む）の原本を読む。画像も同様に、`npm run content:build` が直下の `public/` と各旅行編の `public/` を `src/content/generated/public/` にまとめ、開発サーバー・`vite build`・Playwrightはこのフォルダを配信する（`npm run dev` / `build` / `test` は先に `content:build` を実行する）。`vite`（`npx vite`・`vite build`・`vite preview`）を直接起動する場合は、先に `npm run content:build` を実行する。このフォルダがないと、画像なしで起動・ビルドされる（警告は出ない）。

`scripts/journey-folders.test.ts` は、原本の一時コピーで旅行編フォルダの改名・追加（見本の編 `authoring/templates/sample_trip/` を写す）・各旅行編フォルダの除外を行い、そのたびに `content:build` 相当の生成と検証を実行する（約1分、旅行編が増えるほど長くなる）。特定の旅行編・都市の内容を確かめる単体テストは、全旅行編の合計件数や一覧ではなく、その旅行編・都市の範囲に絞って数える。単体テストの生成物には見本の編（公開中、都市 `mihon`）が加わるため、リポジトリの生成物と一時コピーの生成結果を比べるテストは、一時コピー自身の生成結果（`buildContent` の戻り値や一時コピーの生成物）どうしを比べる。

`src/content/index.ts` は都市・移動のファイルを `import.meta.glob` で集める。Vitestは変換したモジュールをディスクに保存して次回も使う（`node_modules/.vitest-cache`）が、本文に `import.meta.glob(` を含むモジュールだけは保存しない。型引数を付けた `import.meta.glob<T>(` はこの判定をすり抜け、生成で都市が増減しても古い一覧が使われる（見本の編を含めた生成の後に `Unknown city: mihon` になる）ため、型引数は付けない（`src/content/city-registry.test.ts` が検査する）。古い変換結果が疑わしいときは `npx vitest --clearCache` で消せる。

テストは簡潔な dot レポーターを使い、成功したテスト内のログを省略する。失敗したテストのログ、失敗箇所、終了コードは保持する。内容を詳しく追う場合は、生成後に `npx vitest run --reporter=verbose <対象>` とする。通常のコンテンツ生成は、旧会話注釈の警告と内容の警告（旅行編フォルダの読み込まれないファイル、参照されない配信ファイル、`npm run images:optimize` で軽くできる観光写真と立ち絵、接頭辞のないID、経路に使われない乗り物。[技術設計](02_TECH_ARCHITECTURE.md#生成時の検査と報告)）を件数で示し、個々の警告は `npm run content:build -- --verbose` で確認できる。警告は生成・単体テスト・CI・`verify`・公開のいずれも止めない（旅行編フォルダに置いたままのメモやエディタの控えファイルがあっても `test:quick` は通る）。成功時の最後には旅行編ごとに1行、そのフォルダが持つ都市・ストーリー・クイズ・配信ファイルと各カタログの項目の数が出る。どの英文にも使われない語の意味があれば、その数も出る（一覧は `--verbose`）。生成に失敗した場合は旧会話注釈の警告の詳細と原因を表示し、失敗のまま終了する。

検証の絞り込みと成功ログの抑制は、テストを削除したことや実行時間・トークンの削減量を意味しない。今回確認したコマンドと、実施できなかった確認は作業報告に記載する。

## 単体テストの組と所要時間

単体テストは2つの組に分かれる（`vite.config.ts` の `test.projects`）。

| 組 | 内容 | 実行 |
| --- | --- | --- |
| `quick` | ゲームルール、保存、画面部品、生成物を読むだけのテスト、制作ツールの純粋関数など | `npm run test:quick`（生成してから、この組だけ）。日常の確認用 |
| `content` | コンテンツ全体の生成と検証（`buildContent`）や一時コピーの準備（`prepareContentFixture`）を使うテストと、それらを使う制作ツール（`city-bundle`・`promote-journey`・`inspect-content` など）を読み込むテスト。長い探索（`tests/explore/`。[探索テスト](#探索テスト)） | `npx vitest run --project content`（先に `content:build`） |

`npm test` と `npm run verify`、手動で動かすCIの単体テストは両方の組を実行する。どちらの組に入るかは一覧で管理せず、`scripts/test-sets.ts` がテストファイルの `import` から自動で決める。テストファイル自身の相対 `import` を何段でもたどり、`scripts/content-pipeline.ts`（`buildContent`）か `src/content/test-fixtures.ts`（`prepareContentFixture`）に届くファイルが `content`、それ以外が `quick` になる（型だけの `import type` は数えない）。`tests/explore/` のファイルは、読み込むものに関係なく `content` に入る（全旅行編を種付きで長く歩く探索で、数十秒かかる。`scripts/test-sets.ts` の `longTestFolders`）。新しいテストもこの規則で自動的にどちらかに入り、どちらにも入らないテストはない（`scripts/test-sets.test.ts` が確認する）。ファイルを指定した `npx vitest run <ファイル>` は組に関係なく実行できる。

判定はモジュール単位で、関数の呼び出しまでは追わない。そのため `scripts/content-pipeline.ts` は `buildContent` だけを公開し、テストが単独で使う検査関数は軽いモジュールに置く（Inkのコンパイルと会話の検査は `scripts/ink-validation.ts`、クイズ1件の検査は `scripts/quiz-validation.ts`、都市のつながりは `scripts/city-links.ts`、読み込んだ内容全体の検証は `scripts/content-validation.ts` の `validateContent`）。テストはこれらを直接 `import` すれば `quick` に入る。`validateContent` は、メモリ上に作った小さな内容（`contentTreeFromFiles`）で拒否を確かめるテストに使う。リポジトリ全体の内容を検証すると生成と同じだけ時間がかかるため、そうしたテストは `buildContent` を使う（`content` に入る）。一方、`buildContent` を読み込む制作ツールのモジュールから純粋な関数だけを使うテストも `content` に入る（2026年11月時点で `src/content/inspect-content.test.ts`、`scripts/journey-authoring.test.ts`、`scripts/journey-release.test.ts`。3ファイル合わせて約1秒）。これらは日常の `test:quick` では実行されないが、`npm test`・`npm run verify`・CIでは実行される。モジュール単位の判定は、読み込むだけで使わない場合も `content` に数える。

`import` の読み取りは正規表現による簡易なもので、たどれるのは行頭の `import`・`export … from`（複数行も可）、`import "…"`、文字列を直接書いた `import("…")` で、行き先は `.` で始まる相対パスの `.ts`・`.tsx`・`.mts`（`index` を含む）だけである。次の書き方はたどらない：行の途中から始まる `import`、`require()`、変数やテンプレート文字列で指定した `import()`、子プロセスで実行する生成、パスの別名、拡張子を `.js` と書いたTypeScriptファイルの指定（`./x.js` → `x.ts`）。逆に、テンプレート文字列の中で行頭にある `import` 文は読み込みとして数える。2026年11月時点のテストと読み込み先には、これらの書き方はない。たどれなかった先が生成に届くテストは `quick` に入り、日常の `test:quick` が遅くなる（`npm test`・`verify`・CIは両方の組を実行するので、実行されないテストは出ない）。そうした書き方は使わない。また、組は設定を読み込んだときに一度だけ決まる。監視モード（`npx vitest`）の実行中に追加したテストファイルはどちらの組にも入らず実行されず、`import` を変えたテストの組も変わらないため、Vitestを起動し直す。

`prepareContentFixture` は `content/` と `public/` を一時フォルダへ写すが、各旅行編の画像（`content/journeys/<journeyId>/public/` のファイル。リポジトリの大半の容量）は写さず、フォルダだけを作って各ファイルへのシンボリックリンクを置く（リンクを作れない環境、たとえばリンク作成の権限がないWindowsでは、ファイルをコピーする。遅くなるが結果は同じ）。テストはそこへファイルを追加・削除してよいが、リンクされたファイルへ上書きするとリポジトリの画像が変わるため、差し替えは `replaceFixtureFile` を使う。単体テストの実行の前後で各旅行編の画像の大きさと更新時刻を比べ、変わっていれば実行全体を失敗にする（`scripts/test-image-guard.ts`）。失敗の表示には、変わったファイルと、最後にコミットした版へ戻すコマンド（`git checkout -- <ファイル>`）が出る。テストが追加したファイルは削除する。まだコミットしていない画像や、コミット後に編集した画像はgitから戻せないため、画像を追加・編集したら単体テストの前にコミットしておく。

### 旅行編ごとのテスト

単体テストは、確かめる対象で置き場所を分ける。

| 置き場所 | 置くテスト | その旅行編を外すとき |
| --- | --- | --- |
| 共通のコードの隣（`src/**/*.test.ts`・`scripts/**/*.test.ts`） | 共通の規則・関数・制作ツールのテスト。旅行編の内容（多くはミラノ編）を例として使ってよい | 例に使っていれば、残る旅行編向けに書き直す |
| `tests/journeys/<旅行編ID>/` | 1つの旅行編の内容・経路・その旅行編だけの制作ツール（`scripts/journeys/<旅行編ID>/`）を確かめるテストと、その補助（例：インド編の三都市を仮の都市で作る `tests/journeys/golden_triangle/test-journey.ts`） | フォルダごと消す |

- 新しい旅行編のテストは、`tests/journeys/<旅行編ID>/` を作って `*.test.ts` を置くだけで `npm test` に加わる。`quick`・`content` のどちらの組かも `import` から自動で決まり（`scripts/test-sets.ts` の `testFilePatterns`）、共通のテストや設定は変えない。フォルダ名は旅行編ID（見本の編は `sample_trip`）にし、ファイル名には旅行編IDを繰り返さない（例：`tests/journeys/milano/full-route.test.ts`）。
- 共通のコード・制作ツール・テスト（`src/`・`scripts/`・`tests/e2e/` など）は `tests/journeys/` と `scripts/journeys/` を読み込まない。1つの旅行編のフォルダ（`scripts/journeys/<旅行編ID>/`・`tests/journeys/<旅行編ID>/`）は、同じ旅行編のフォルダは読み込んでよいが、ほかの旅行編のフォルダは読み込まない（その旅行編を外すと、読み込んだ側のテストまで壊れるため）。旅行編を外した後に残ったフォルダ（同じIDの旅行編フォルダがないもの）とあわせて `scripts/content-boundary.test.ts` が検査する。読み込みとして数えるのは `from "…"`（型だけの `import type`、`export … from` を含む）、`import "…"`、`import("…")` の相対パスで、`vi.mock("…")`・`vi.importActual("…")` のパスは数えない（2026年11月時点で、共通のテストにそうした指定はない）。この検査自身は旅行編を名指ししない（例は架空の旅行編）ので、どの旅行編を外しても直す必要はない。旅行編のテストの補助には本番ビルドの検査の目印も付けない（[本番ビルドの検査](#本番ビルドの検査)）。
- 判断の目安：その旅行編を外したら消すテスト（確かめる対象がなくなる）は旅行編のフォルダ、別の旅行編で書き直すテスト（共通の規則が残る）は共通の場所に置く。1つのファイルが両方を含む場合は共通の場所に残す（例：`src/content/date-tourism-experience.test.ts` は全旅行編の通常デートの検査とミラノ編の台詞の検査を持つ）。
- 旅行編のフォルダのテストだけが確かめていた共通の規則があれば、フォルダを消す前に共通のテストへ移す（例：`tests/journeys/golden_triangle/auto-travel.test.ts` は、都市のエピローグの最後の一歩と次の都市への出発が1回の保存になることも確かめている）。
- E2E（`tests/e2e/`）は段ごとの設定で動くので、ここには置かない（旅行編を名指しするE2Eは[技術設計](02_TECH_ARCHITECTURE.md#新しい編を追加する手順)の「旅行編をやめる場合」）。

所要時間（4コアの開発環境で計測、2026年11月。[会話の全分岐検査のキャッシュ](#会話の全分岐検査のキャッシュ)の導入前、キャッシュが空のとき、保存済みのとき）：

| 確認 | 導入前 | キャッシュが空 | 保存済み |
| --- | --- | --- | --- |
| `npm run content:build` | 約15.7秒 | 約15.4〜16.0秒（`--no-cache` も同じ） | 約3.4秒 |
| `npm run test:quick`（生成を含む） | 約44秒（110ファイル） | 約46秒（111ファイル） | 約30秒 |
| 全単体テスト（`npx vitest run`、生成を除く） | 約400秒（全ワーカーの作業時間 約1,530秒分） | 約190秒（約690秒分） | 約150秒（約530秒分） |
| `npm run verify`（生成はキャッシュなし。単体テストはキャッシュを使う） | 約416秒 | 約200秒 | 約165秒 |

- キャッシュが空でも全単体テストが速いのは、同じ内容の生成を繰り返すテストが、同じ実行の中で先に計算された結果を使うため（1回の実行で約2,700項目・約14MBが保存される）。2回目以降は、テストが一時コピーで作る内容の変化も保存済みになる。単体テストの組を分ける前（ワーカー数の調整も前）は約610秒だった。
- 時間の長いファイル（保存済みのキャッシュで）は `content` の組にある：`scripts/city-bundle*.test.ts` のうち3ファイル（各約45〜60秒。全9都市の書き出し・反映を繰り返す）、`src/content/content.test.ts`（約50秒）、`scripts/story-validation-cache-content.test.ts`（約42秒。比較のためキャッシュなしの生成を含む）。`quick` の組で最も長いのは `tests/journeys/milano/sightseeing-order.test.ts`（約10秒。`scripts/journey-scenario-validation.test.ts` は約14秒から約2秒になった）。
- 1回の生成（約15秒）のうち約12秒はデートの会話の全分岐の検査（`validateStory`。1回の生成で212回）で、キャッシュはこの部分を省く。残りの約3.4秒は、Inkのコンパイル（約1秒）、画像の中身の検査（約1.3秒）、ほかの検証、起動など。キャッシュ導入前の単体テスト一式では `validateStory` が約18,000回呼ばれ、全ワーカーの作業時間の約7割を占めていた。
- ワーカーはCPUのコア数だけ使う（`vite.config.ts` の `maxWorkers`）。1つのファイルの中のテストは順に実行されるため、極端に長いファイルは分けて、別々のワーカーで並列に動くようにする（`scripts/city-bundle*.test.ts` は1つのファイルだったときに約610秒かかり、全体の待ち時間を決めていたため4つに分けた）。
- 計測は `npx vitest run --reporter=dot --reporter=json --outputFile.json=<出力先>.json`（先に `content:build`）で、JSONの各ファイルの `startTime`・`endTime` を比べる。
- 制作ツール（`city:bundle`・`journey:release`）は、検証中に入力が変わっていないことを確かめるため、`content/` と `public/` の全ファイルの指紋（`journeyInputFingerprint`）を取る。1回約80〜110ミリ秒（約73MBを読む）で、ツールの実行時間に比べて小さい。生成と検証は全旅行編を統合した結果に対して行うため、指紋を対象の旅行編だけに絞ると、別の旅行編での同時編集（IDの重複など）を見逃す。このため絞り込みは行わない（2026年11月に判断）。画像を内容ではなくパス・大きさ・更新時刻で比べて読む量を減らす案は、制作ツールの手直しの際に検討する。

### 会話の全分岐検査のキャッシュ

デートの会話の全分岐検査（`validateStory`）は生成時間の大半を占めるため、成功した結果をディスクに保存し、同じ入力と同じ検査コードの組み合わせでは検査をやり直さずに結果を使う（`scripts/story-validation-cache.ts`）。`npm run content:build`、単体テストと制作ツールの中の生成（一時コピーを含む）のすべてが同じ場所を使う。

- 保存場所はGit管理外の `node_modules/.cache/dreamscape/ink-validation/`（1回の生成分で約200項目・約1MB）。フォルダはいつ消してもよく、消すと次の生成ですべて検査し直す。`npm ci` でも空になる。検査コードの指紋ごとにフォルダを分け、新しい方から3つだけを残す（ブランチの行き来で残す分）。
- 項目は内容を変えるたびに増える。鍵には全体のID（効果・背景・表情）・効果の定義・思い出の一覧が入るため、どこか1か所のデータを変えると、ほぼすべてのデートが新しい項目になる（生成1回で約1MB、全単体テストで約14MB。古い項目は残る）。このため1つの指紋のフォルダには最近使った10,000項目（約50MB）までを残し、それを超えた分は、キャッシュを開くとき（生成のたび）に最後に使った日時の古いものから消す。使った項目は使うたびに更新日時を新しくする。
- 鍵（項目の名前）は、検査が読む入力のすべて（コンパイル済みのInk、タグとして許すID〔効果・背景・表情〕、デートの選択の数・効果の数・種類、Inkへ渡す変数、効果の定義、思い出、偶然の反応と関係トーンの指定）と、検査コードの指紋から作る。指紋は `scripts/ink-validation.ts` と `scripts/story-validation-cache.ts`、そこから読み込むすべてのモジュール（何段でもたどる。2026年11月時点で `src/content/tags.ts`・`src/story/memory.ts`・`src/domain/romance-tone.ts` など8ファイル）の中身、使うパッケージ（`inkjs`・`zod`）の版、Node.jsの版から作る。どれか1つでも変われば別の項目になり、検査を実行する。読み込み先が見つからないなど指紋を作れない場合は、キャッシュを使わない。
- 保存するのは成功した結果（経路の数と、検査が通った台詞・効果の一覧）だけ。失敗は保存しないため、エラーの文言は常にその場で検査した結果になる。保存した結果を使うときは、台詞と効果を一度ずつ（最初に通った順に）検査の受け手へ渡し直す。受け手（会話注釈の「古い注釈」警告、効果を使うデートの集計）は集合として数えるので、結果は検査し直した場合と同じになる。読めない・壊れた・鍵の合わない項目は、無いものとして検査する。
- `npm run content:build` は「`Ink validation cache: 212 reused, 0 run`」のように再利用と実行の件数を表示する。キャッシュを使わずにすべて検査するには `npm run content:build -- --no-cache`（`journey:scenario` も同じ）、または環境変数 `DREAMSCAPE_INK_CACHE=off` を使う（`off`・`0`・`false`・`no`）。結果に疑いがあるとき、検査コードの外（例えば `node_modules` の中身を手で書き換えた場合）を変えたときは、これで確かめる。
- `npm run verify`（手元の公開前の確認と、`pages.yml` の公開前の確認）：最初の生成は `--no-cache` で、キャッシュを読まず書かずにすべて検査する。続く単体テストはキャッシュを使う（手元では、同じ検査コードで以前に保存した結果も使う）。
- CI：キャッシュは持ち越さない。各ジョブは `npm ci` で `node_modules` を作り直し、ワークフローの `actions/cache` はPlaywrightのブラウザ（`~/.cache/ms-playwright`）だけを持ち越す（`setup-node` が保存するのは `~/.npm` だけ）。このため、使われる結果はすべて同じジョブの中で同じコードが計算したもの。そのうえで公式の内容検査（`ci.yml` の「Content, types and production build」）は `DREAMSCAPE_INK_CACHE=off` で、キャッシュなしにすべて検査する。単体テストの各ジョブ（3つに分けたもの）は、空のキャッシュで始まる最初の生成ですべて検査し、そのジョブの以降のテストがその結果を再利用する。`pages.yml` は `ci.yml` と同じ `npm run build`（`DREAMSCAPE_INK_CACHE=off`）。`scripts/story-validation-cache.test.ts` がワークフローと `verify` のこの条件も確かめる。
- 正しさの確認：`scripts/story-validation-cache.test.ts`（`quick`）は、指紋が読み込み先をすべて含むこと（読み込みの解析とは別の広い検索でも確かめる）、指紋に入るモジュールが実行中にファイル・環境変数・時刻・乱数などを読まないこと、検査コード・Inkの本文・タグのID・変数などの入力のどれを変えても検査し直すこと、保存した結果で経路数・台詞（同じ文を別の話者が話す場合を含む）・効果・会話注釈の警告が同じになること、失敗を保存しないこと、壊れた項目を無視すること、項目数の上限で最近使ったものを残すことを確かめる。テストは環境変数 `DREAMSCAPE_INK_CACHE` に関係なく自分の一時フォルダのキャッシュを開くため、`off` を付けて `npm test` などを実行しても失敗しない。`scripts/story-validation-cache-content.test.ts`（`content`）は、実際のコンテンツでキャッシュなし・空のキャッシュ・保存済みのキャッシュの生成結果と警告が一致し、壊したデートのエラーが同じ文言になることを確かめる。
- `validateStory` に引数を足す場合は、`StoryValidationInput` にも加える（キャッシュ付きの呼び出しは、この入力だけを `validateStory` に渡す）。検査が使うデータは必ずこの入力から渡し、検査コード（指紋に入るモジュール）の中でファイル・`import.meta.glob`・環境変数・時刻・乱数などから読まない。そうしたデータは指紋にも鍵にも入らず、変わっても古い結果が使われる（上のテストが検出する）。

## E2Eテスト

`tests/e2e/` のE2Eは、利用者と同じ操作で主要な流れが最後まで通ることと、重大な不具合（起動できない、進行が止まる、保存が失われる、致命的なJSエラー、Debugモードがオフの本番でDebugが開く・タイトル画面でDebugのファイルを読み込む）がないことを確かめる。個々の観光地・シナリオ・選択肢・デート・品物の網羅や、細かな見た目・位置は対象にしない。ルールは単体・統合テストで、見た目は[人が画面を確かめる](#人が画面を確かめる)と [UIレビュー](../UI_REVIEW_CHECKLIST.md) で確認する。少数の重要な流れに、過去に起きた・起きやすい失敗を狙う確認（エラー推測）を数手ずつ足す形をとり、状態の移り変わりの網羅は画面ではなく単体テストの層で行う。

### E2Eの段

テストは段（tier）に分け、CIでは段ごとに別のジョブとして並列に実行する（[CI](#cigithub-actions)）。どの段で動くかは各テストのタグで決める（`tests/e2e/helpers.ts` の `tier`。`test("…", { tag: [tier.gate, tier.prod] }, …)`）。タグのないテストはどの段でも実行されないため、`scripts/e2e-specs.test.ts`（単体テストの `quick`）が失敗にする。

| 段 | タグ | 起動するもの | 内容 | 件数と所要時間（4コアの開発環境、2026年11月） |
| --- | --- | --- | --- | --- |
| 合否判定 | `@gate` | 開発サーバー（`npm run dev`） | `boot`・`play`・`save-load`・`inter-city`・`travel-select`・`credits`・`tour`・`dialog-backdrop`・`free-time`・`name-reading`・`short-screen`（タイトルの「オフラインで遊ぶ」の入口） の `@gate` のテスト（Debugモードの切り替えの `debug-mode` と「オフラインで遊ぶ」の `offline` は本番ビルドの段だけ） | 50件。うち `travel-select` の13件は前の街歩きの画面（`MapListFreeTime`）を確かめるもので、今の写真札の画面（B案）を出している間はファイルの頭の `test.skip` で全部飛ばすので、実際に動くのは37件（2026-11-18に数えた。前の画面に戻すときはその行を消す）。（「オフラインで遊ぶ」で `short-screen` の1件、WP20bで `credits` の1件、UI 段階1.6で `travel-select` の13件、ツアーの段階2aで `tour` の1件、主人公の名前の読み（2026-11-17）で `name-reading` の5件、オープニングムービーの点検（2026-11-17）で `boot` の1件、クイズの始まりの「Quiz」（2026-11-18）で `save-load` の1件が加わった。2026-11-09、37件のとき3ワーカーで約2分。2026-11-10、`gate` と `debug` の60件を2ワーカーで約4分20秒（サーバーの起動込み））。23件のときは2ワーカーで約1分35秒〜2分（2026-11-08、ほかの作業のほとんどない4コア（始めの負荷 約1）で、サーバーの起動込み約1分35秒。ほかの作業と並行した負荷の高い4コア（負荷 約6）では約1分50秒〜2分。予算: 約20件・2ワーカーで2分以内。23件の扱いは[不安定さと時間の決まり](#不安定さと時間の決まり)） |
| Debug起動台 | `@debug` | 開発サーバー | `debug-scenes`（下の道3）、`short-screen`（道2。Debugでは確かめられない画面の確認）、`relationship-change`（道2。Debugモードの関係の変化の表示）、`debug-mode-dev`（Debugモードがオンでも、Debugを開くまで開発サーバーが `/src/dev/` を読み込まない）、`tour`（ツアーの予約中の場面の起動URL）、ミニゲーム（`minigames`・`minigame-cue-tap`・`minigame-nahargarh_hide_seek`・`minigame-say_together`・`minigame-mehndi_hidden_name`。Debugの「ミニゲームの見本」と場面）、`read-aloud`（道2。英語の自動の読み上げ）、`item-out`（Debugの「音と演出の見本」で品物を取り出す札）、`debug-tools`（Debugのフラグ・街歩きの日時・恋の段階） | 37件（2026-11-18に数えた。`debug-scenes` 17件・`short-screen` 1件・`relationship-change` 2件・`debug-mode-dev` 1件・`tour` 1件・ミニゲームの5ファイル 9件・`read-aloud` 1件・`item-out` 1件・`debug-tools` 4件）。時間は21件のときの測定：2ワーカーで約1分35秒〜2分（2026-11-08にこの段だけを実行。21件では、直前の実行の負荷が残る4コア（負荷 約4）でサーバーの起動込み約1分50秒、CPUを6倍遅くしCIと同じフォントで4ワーカーでは約2分10秒。20件では、負荷の高い4コア（負荷 約20）で約2分35秒。18件のときはほかの作業のない4コアでは約1分35秒（手元のフォントでもCIと同じフォントでも）、ほかの作業と並行した負荷の高い4コアでは約1分40秒〜2分） |
| 本番ビルド | `@prod` | `npm run build` の後に `vite preview`（`playwright.prod.config.ts`） | 起動と全旅行編の開始画面、ミラノの開始からバトル結果・デートまで（`play`）、Debugモードの切り替えと本番のDebug（`debug-mode`）、出典・権利の一覧のライブラリのライセンス（`credits`）、本番での確認（下表）、「オフラインで遊ぶ」（`offline`。自分のサーバーを別に立てる：下の説明） | 24件（2026-11-17に数えた。`boot` 4件・`credits` 1件・`debug-mode` 2件・`play` 1件・`offline` 16件）。ビルド込みで約3分15秒（2026-11-17、22件、ほかの作業と並行した4コアで2ワーカー、1回の実行で3分14秒。19件のときは3回の実行で2分26秒・2分38秒・2分39秒、`offline` の11件だけなら、ビルドなしで2ワーカー約1分25秒。「オフラインで遊ぶ」の前の8件は、ビルド込みで約1分25秒だった） |
| 見本の編の通しプレイ | `@sample` | 見本の編を含めて生成した専用の開発サーバー（`npm run dev:sample`、4175番。`playwright.sample.config.ts`） | 見本の編を新しい旅から旅の終わりまで近道なしで遊ぶ（`sample-journey`）、起動と全旅行編の開始画面（`boot`。見本の編を含み、CIでは `journey:new` で作ったばかりの旅行編も含む）、見本の架空の言葉で旅の図鑑の小窓と図鑑（`glossary`。Debugで場面を開く道3）、会話で聞く手がかりの知らせと時点の推理クイズの場所の札（`sample-clue-moment`。道2） | 5件、サーバーの起動と終わりの生成込みで約1分半（通しプレイは約1分20秒） |
| WebKit（手動。合否判定にしない） | `@smoke` | 開発サーバー（`playwright.webkit.config.ts`、iPhone 13 の WebKit） | `boot`・`play`・`dialog-backdrop` の `@smoke` のテストを、Safariと同じ描画エンジン（Linux版のWebKit。実機のiPhoneとは同じではないので、公開前の実機確認は残す）で実行する。WebKitを使うのはこの設定だけで、手元の標準の実行とPRの確認はWebKitを必要としない | 3件（2026-11-17に数えた）。手元ではChromiumで同じ3件を確かめる（`npx playwright test --grep @smoke`） |
| 探索（手動。合否判定にしない） | `@explore` | 開発サーバー（`playwright.explore.config.ts`） | モンキー（`explore/monkey.spec.ts`）。[探索テスト](#探索テスト) | 3件（開始地点ごと）。`MONKEY_SECONDS` 秒ずつ（手元の既定40秒、CIでは55秒） |

| 実行 | コマンド |
| --- | --- |
| 開発サーバーの2つの段（手元の標準） | `npm run test:e2e`（1つの開発サーバーで `gate` と `debug` の87件を実行。2026-11-18に数えた件数（`gate` 50件・`debug` 37件）で、うち `travel-select` の13件は飛ばす。時間は44件のときの測定で、サーバーの起動込みで約3分〜3分半。2026-11-08、44件で、ほかの作業のほとんどない4コアで約3分20秒。ほかの作業と並行した負荷の高い4コアでは38件のときに3分〜3分50秒） |
| 1つの段 | `npx playwright test --project=gate`、`npx playwright test --project=debug` |
| 本番ビルドの段 | `npm run test:e2e:prod`（先に `npm run build` を実行して生成物を書き直すため、開発サーバーのE2Eと同時に実行しない。「オフラインで遊ぶ」のテストは、その `dist/` を配る自分のサーバーをテストごとに空いたポートで立てる） |
| 見本の編の段 | `npm run test:e2e:sample`（見本を含めて生成物を書き直し、終わると見本なしで生成し直すため、ほかの段と同時に実行しない） |
| 探索（モンキー） | `npm run test:e2e:explore`（種は `MONKEY_SEED`、開始地点ごとの秒数は `MONKEY_SECONDS`。[探索テスト](#探索テスト)） |
| WebKitでの `@smoke` | `npm run test:e2e:webkit`（WebKitを入れた環境だけ。`npx playwright install webkit` が必要） |
| 1ファイル・1件 | `npx playwright test tests/e2e/play.spec.ts`、`npx playwright test -g "読めないセーブ"` |
| 新規・変更したテスト | `npx playwright test <ファイル> --repeat-each=3` |
| 別の版のChromiumで実行 | `DREAMSCAPE_CHROMIUM=<Chromiumの実行ファイルの絶対パス> npx playwright test`（入れてあるブラウザが別のPlaywrightの版のものの手元用。クラウドの作業環境（Claude Code on the web）では、入っているブラウザの版が合わず、付けないとE2Eが1件も起動しないので、`DREAMSCAPE_CHROMIUM=/opt/pw-browsers/chromium` を付ける。設定すると、Chromiumを使う設定（`playwright.config.ts` とそれを使う本番ビルド・見本の編・探索の設定、`playwright.screens.config.ts`）がそのファイルで起動する。WebKitの設定は使わない。CIでは設定せず、Playwrightが入れたブラウザを使う） |

見本の編の段は、見本を含めて生成した開発サーバーを専用のポート（4175番）で毎回起動し、起動済みのサーバーは使い回さない（見本のないサーバーで動いて失敗することがない）。`npm run dev` とほかの段のサーバーは見本を含めない。ただし生成物（`src/content/generated/`）は1つなので、この段の実行中は、起動している `npm run dev` にも見本が出る。段が終わると `tests/e2e/sample-teardown.ts` が見本なしで生成し直す（約4秒）。

「オフラインで遊ぶ」のテスト（`offline.spec.ts`）は、本番ビルドの段のサーバー（4174番、サイトの根）を使わず、テストごとに自分のサーバーを立てる（`tests/e2e/dist-server.ts`。ビルド済みの `dist/` を `vite preview` で、GitHub Pagesと同じサブパス `/dreamscape/` に配る。ポートはシステムが空いているものを選ぶので、並列のワーカーや同時に動くほかの実行とぶつからない。使えるポートが決まっている機械では、環境変数 `DREAMSCAPE_DIST_PORTS=4320-4329` のように範囲を渡すと、その中から選ぶ）。

- 「通信がない」は、このサーバーを止めること（ゲームのアドレスに何も応えなくなる）と、ブラウザのオフラインの切り替え（ページが `navigator.onLine` で知るため）の両方で作る。Playwrightがサービスワーカー自身の求めを止めたり書き換えたりできるかには頼らない。
- サーバーは受けた求めをすべて記録するので、「一覧もファイルも求めていない」「変わったファイルだけを求めた」「ページを求めていない（置き場から開いた）」を、その記録で確かめる。ファイルを別の中身で応えさせること（公開、壊れたファイル）と、入れるファイルの応えを遅らせること（読み込みの途中で止める・別のタブを開くため）ができる。
- 大きさ・ファイル・ハッシュは `dist/offline-files.json` から読み、テストに数字を書かない。置き場の中身は `readOfflineStore`（`helpers.ts`）がブラウザの Cache Storage から読む。
- わざと通信を切るテストは、ブラウザが出す失敗の文を先に名指しする（`expectError("net::ERR_INTERNET_DISCONNECTED")`）。それ以外のコンソールのエラーと、届かなかったゲームのファイルは、ほかのテストと同じくテストを失敗にする（サーバーを止めて遊ぶテストは名指しをしないので、置き場にないファイルが1つでもあれば失敗する）。
- インド編を入れるテストは約170MBを読む（手元で30〜40秒）。CIの遅いランナーのために、このテストだけ8分まで待つ。

| ファイル | 確認する流れ（根拠はテストの注記） | 段 |
| --- | --- | --- |
| `boot.spec.ts` | 起動とタイトル、登録済みの全旅行編の開始画面（生成されたカタログから読み、旅行編を名指ししない。見出しは各旅行編の最初の都市名、準備中の旅行編は `manifest.json` の `initialState` があれば名前を保存する欄、なければ `journey:new` で作ったばかりの旅行編のように公開待ちの案内だけ、タイトルの絵）と、再読み込みで最後に開いた公開中の旅行編が開くこと（準備中の旅行編は覚えない）。見本の編の段でも実行し、見本の編と、CIでは直前に `journey:new` で作った旅行編（`journey:new` の受け入れの確認）も開く。本番だけ: Debugモードがオフ（新しいブラウザ）なら `?debug`・`?character-preview` を付けても通常のタイトルが出て、Debugの読み取り口がなく、読み込んだスクリプト・スタイルシート（`index.html` がすぐ読み込むファイルと、開いた旅行編のデータ）はどれもDebug専用のファイルでなく、中身にDebugの目印がないこと（`helpers.ts` の `expectNoDebugCode`。Debugの別のファイルは名前によらず読み込まない）、旅行編のデータは最初に開く旅行編の分だけを読み込むこと、アイコンが画像として配信されること、公開中でない旅行編の配信ファイル（`withheld-files.json` の全ファイル）は配信されず、公開中の旅行編の写真は配信されること（2026-11-16のユーザー判断）、タイトル画面までの読み込み量の報告（合否にしない）。開発サーバーだけ: オープニングムービーのある最初の公開中の旅行編を始めると、ムービーの箱が縦の電話（iPhone 13 の 390×664）でも横向き（844×390）でも画面にちょうど収まる（2026-11-17の点検。9:16 より横に広い画面で、題名のある下の部分が画面の外に出ていた） | gate・prod・sample |
| `play.spec.ts` | ミラノの新しい旅で移動、観光ガイド、クイズ（結果の見出しは英語の表示のまま、読み上げの名前が日本語の「全問正解」「クリア」「ナイストライ」）、報酬、デート（AP消費）を経て街歩きへ戻る。記号入りの名前を文字として表示（旅の記録の見出し）。既定の文字送り（1回目のタップは書きかけの行を最後まで表示し保存は変わらない、2回目で次の行へ）。会話枠の上の絵のタップも同じく1回で1歩（表示し終える→次の行）、会話ログ（会話枠の操作）と英語ノート（上の帯の操作。「閉じる」の二重タップの2回目は案内の場面に当たる）の開閉では進まず書きかけの行もそのまま。上の帯の≡メニューの一覧を開いている間は書きかけの行が書き進まず、絵のタップでは一覧が閉じるだけでフォーカスは≡メニューに戻り、台詞は進まない。閉じた直後の台詞のタップも進まない。ゲームの設定で自動送りにすると、≡メニューの一覧を開いている間は最も長い待ち時間（7秒）を過ぎても進まず、一覧を閉じると1行進む（ページの時計を止めて進める）。行き先を1回押して選び、押せるようになった行の二重タップではデートが1回だけ始まり、最初の台詞は飛ばない（2回目は移動の演出に当たり、場面が始まった直後はタップを受け付けない）。移動の演出が出ている間は、台詞のタップも演出の中央の絵のタップも進まない（演出がタップを受ける。UI 段階1.6から。それまでは台詞のタップで1行進んだ）。観光案内の上の帯には現在地が出て、予算とAPは出ない（選ぶときだけ。2026-11-11）。バトルの会話で上の帯の現在地のタップでは進まない（場面の外）。デートの訪問先の写真の説明のタップでも進まず、デートの見出し（読み上げ用）は行き先を示し、上の通知（「セーブ」の後）の「閉じる」の直後の絵のタップでも進まない（場面の外の操作の直後も同じ）。手動セーブで「セーブ」の後に1行読み、「ロード」の確認の「ロードする」を二重タップしても、戻ったデートの台詞は飛ばない（ロードの直後はタップを受け付けない）。デートで、隠した会話ウィンドウは絵の二重タップでも戻るだけで進まず、選択肢が出ている間の絵のタップは選ばず進まない。返答の二重タップは返答だけが記録され、2回目のタップは反応の台詞を飛ばさない（Debugモードはオフなので、関係の変化の表示は出ない）。最後の行で絵を二重タップするとデートが終わるだけで、直後に街歩きの行き先を押しても何も起きない（どれもページの時計を止めて二重タップの間隔に収める）。回答ボタンの二重タップ（回答は1件だけ記録され、2回目のタップは、判定と解説が現れて動いた画面のどのボタンに当たっても働かない。`src/components/double-tap.ts`）。旅行編が宣言した乗り物（路面電車16番で「最後の晩餐」へ：行の中の移動手段の選択肢に名前と路線が出て、料金と時間が経路のとおりに保存され、移動中の演出が乗り物の文字と絵になる。gateだけ）。公開中の各旅行編で、旅の始めの行き先のうち、徒歩と乗り物の両方で行けて（都市の移動データ）今乗れる最初の場所へ乗り物で行き、行の中の移動手段の選択肢に `manifest.json` の名前（`nameJa`）、移動中の演出に乗り物の文字（`movingJa`）・ID・絵の種類が出る（gateだけ） | gate・prod |
| `save-load.spec.ts` | 名前を空欄のまま始めた旅と、名前を空欄のまま保存した準備中の旅行編（`initialState` のあるもの）の旅の準備は、既定の名前で保存される。自動保存と再読み込み: バトルの問題の途中（同じ問題から再開し、報酬とAPは受領記録のとおり1回だけ）、結果画面、観光後、デートの途中（APを再び使わない）。クイズの始まりの「Quiz」のカットイン（会話から第1問へ進むと出て答えの上を覆い、その下のバトルは押せない。最初の答えの位置のタップはカットインに当たって消すだけで、答えは記録されず保存も変わらず、フォーカスはバトルの見出しにある。その問題で再読み込みすると出ない。Esc・ページが裏に回るときは `debug-scenes`）。英語ノートの記録・復習の登録と文字送りの設定が再読み込み後も残る。上の帯の≡メニュー（キーボードでは開くと「セーブ」にフォーカスし、矢印で項目を移り、Escで閉じて≡メニューに戻り、Tabで一覧の外へ出ると閉じる。「ゲームの設定」を閉じるとフォーカスは≡メニューに戻る。一覧の外のタップでは閉じるだけで、下の行き先は押されず保存も変わらず、フォーカスは≡メニューに戻る）。手動セーブ（観光案内の上で≡メニューの「セーブ」を素早く2回押すと、場面は保存され、一覧が消えて指の下に出た案内の絵（押すと台詞が進む）は2回目でも押されず、台詞は進まない。保存していない進行があると、旅行編の切り替え・「ロード」・再読み込みの前に尋ね、戻れば場面はそのまま、離れれば手動セーブの場面に戻る。「ロード」の確認の「やめる」ではフォーカスが≡メニューに戻る）。別タブ（案内を開くと旅行編名の見出しにフォーカスがある。最初のタブを閉じた後の「再試行」で同じ旅が続き、フォーカスは消えた「再試行」から新しい画面の本文へ移る）。旅行編の切り替えの「切り替える」と別タブの後の「再試行」の二重タップでは、指の下に出た保存済みの観光案内の最初の台詞が飛ばない（作り直した画面の直後はタップを受け付けない。案内のセーブはシナリオ用の関数で置く）。読めないセーブ（「消去せず戻る」で変わらず、「元のデータを退避して新しく始める」で元のバイト列が同じ旅行編のバックアップのキーに残る。手動セーブなら「元のデータを残して新しく始める」では何も書かず、最初の「セーブ」で退避する。表示の後に別タブが書き換えたら「別の画面でセーブが更新されています。…」で開始を断り、書き換えも退避もしない）。タイトルの開始と消去（ほかの旅行編のセーブには名前の欄・開始・消去を出さず、保存領域を読み取れないときは開始と消去を押せない）。新しい版のセーブ（壊れたデータとは別の案内、消去はその旅行編のセーブと英語ノートだけで、バックアップと他の旅行編は残る。タイトルの「保存データを消去する」を素早く2回押し、2回目が確認の「保存データを消去する」に当たっても消えない）。古い保存データの整理（ブラウザにある本物のキーが一覧に出て、使っているセーブ・英語ノート・表示設定・最後に開いた旅行編の記録・ほかのアプリのキーは出ない。「消去せず戻る」では何も変わらず、別のタブでその旅行編を開いている間は何も消さず、閉じた後は選んだキーだけが消え、遊んでいる旅は続く。インド編から開くと、インド編のバックアップは排他を取らずに消え、ミラノ編の旧版のセーブはほかの旅行編のものとして出る。「選んだデータを消去する」を素早く2回押し、2回目が確認の「消去する」に当たっても何も消えない（「消去せず戻る」の後にもう一度開いたときも同じ）。同じ位置をゆっくり（600ミリ秒後）もう一度押すと「消去せず戻る」に当たって一覧に戻り、何も消えない（390×844と320×568）。「消去する」を押した200ミリ秒後に同じ位置を押しても、そこにある結果の一覧の「閉じる」はまだ押せず、結果の行が見えたまま（同じ2つの大きさ）。「消去する」への2回の押下が1つのタスクで届いても消すのは1回で、結果の表示は変わらない）。保存の書き込みの失敗（セーブのキーだけを失敗させる。案内が出て操作でき、再読み込みで最後に成功した保存から続く） | gate |
| `travel-select.spec.ts` | 街歩きの行き先の2段階の選び方（UI 段階1.6。どの手順の後もウィンドウが開かないことを確かめる）：行き方が1つの行は1回目で選ぶだけ（行と印に `data-selected`、印が地図の中央、読み上げの欄に「もう一度押すと出発します」、保存は変わらない）で、押せるようになった後の2回目で出発する。選んでいない行の二重タップは選ぶだけ。移動の直後のタップは移動の演出に当たり、始まった場面を読み進めない。移動手段が複数の行（インド）と出来事が複数の行（ガッレリア）は選択肢が行の中に出て、名前の2回目では出発しない。行けない場所は選べても出発しない。印をキーボードで選ぶと行が選ばれて名前にフォーカスが移り（Spaceを押し続けても出発しない）、Enterで出発し、新しい場面の見出し（読み上げ用の場面の見出し）にフォーカスと2色の枠の指定が移る（UI 段階1.7）。Escで外れる。320×568で、印の押下は地図を動かさず、街歩きの画面はページの一番上から開く。指の下でページが動かない（複数の移動手段の行）。「休む」で帰り方が下の帯に出て、地図の枠と出典の表示に重ならず（320×568と320×460）、「待機」を開くと「休む」の選択が外れる。大きな地図の「選んだ行き先」と「地点を名前で探す」でも同じに選べる | gate |
| `dialog-backdrop.spec.ts` | 見るためのダイアログ（旅の記録・地図）は周りの暗い地のタップで閉じ（指を離したときに閉じる。iPhoneのSafariがクリックを送らないことがあるため、2026-11-15）、閉じたあとのタップの保留が解ける。名前の欄のあるゲームの設定は閉じない。`@smoke` も付けてあり、WebKit（`playwright.webkit.config.ts`、iPhoneのタッチ）でも確かめる | gate |
| `free-time.spec.ts` | 今の街歩きの画面（B案、2026-11-14のUI点検。道1）：「待機」の待ち方はチップで、押すと選ぶだけ（時刻は進まない）、選んでいるものをもう一度押すと写真札の矢印が動く（`data-nudge`）。宿の帰り方1つは文の1行。休んで次の朝になると、列は最初の場所の札に戻る（「ホテルに戻る」のままにならない）。320×568で大きな地図が選んでいる場所と現在地を枠に入れて開き、下の帯の「行く」が画面内にあり、名前で選び直すと帯が変わり、題の帯の「閉じる」で閉じると列がその札へ回る。帯の「行く」でドゥオモの案内へ進む。夜の画面の「ホテルで休む」の後、「ホテルで休みました。」の間は上の帯が夜の時刻（1日目 21:00）のままで、タップすると朝（2日目）になる（2026-11-15） | gate |
| `name-reading.spec.ts` | 主人公の名前の読み（2026-11-17のユーザー判断「入力欄は隠す」「jquery.autoKana.jsで取得する」）。IMEの変換は Chromium の DevTools プロトコル（`Input.imeSetComposition` でかなを1字ずつ組み立て、`Input.insertText` で漢字に確定）で打つ。タイトルの名前の欄で「太一」（たいち）と打つと、読み「たいち」が名前と一緒に保存され、名前の欄の周りに読み・ローマ字・ふりがなを示す欄も言葉もない。「一」をBackspaceで消して「いち」で打ち直すと読みは保存されない（消した字のかなと区別できないため）。全体を選んで「次郎」と打ち直すと「じろう」だけ。「ゲームの設定」（読みつきの旅を道2で置く）で「太一」に「郎」を足すと「たいちろう」、全体を選んで「次郎」と打ち直すと「じろう」、既定の名前「たいち」を選んで「太一」と打ち直すと「たいち」（`src/domain/name-romaji.ts` の `nameFieldEdit`） | gate |
| `inter-city.spec.ts` | 都市を2つ以上持ち、エピローグの後に次の都市へ進む最初の公開中の旅行編（カタログから選ぶ）で、最初の都市のフィナーレ結果（道2で作る）からエピローグ、次の都市の到着と地図・行き先、引き継ぐ値、再読み込み（最後に開いた旅行編として選び直さずに開く） | gate |
| `tour.spec.ts` | インド編のアーグラの始め（道2で置く）から、ファテープル・シークリーの日帰りツアー（ツアーの段階2a）を画面で遊ぶ：「ツアーを見る」のカードに行程と宿のフロント・Web予約の2人分の料金、宿のフロントで予約して確認すると「明日の予定：…」の行と代金を1回だけ払った保存、「休む」で「次の日」（時計を止めて確かめる）の後に宿の朝の場面（札に「ツアー」、9:00）、行きの区間の語りと車の中の交流（ツアーの段階2b・3）、ファテープル・シークリーの観光案内（場面の見出しに「ツアー・見学」）、案内の途中の再読み込みで同じ台詞・同じ保存（二重に払わない）、対決・結果の「ツアーを続ける」の後の場面（観光地に観察はない）、帰りの区間、宿に着いた後の場面（14:00）、宿での街歩きの画面に「ツアーが終わりました。」（予約の行なし、ツアーを終えた記録）。Debugの起動URLで予約中の行と「予約を取り消す」が出る | gate・debug |
| `sample-journey.spec.ts` | 見本の編（`authoring/templates/sample_trip/`）を、タイトルから利用者と同じ操作で最後まで遊ぶ（道1。Debugも近道も使わず、操作ごとに保存のリビジョンを待つ）：新しい旅、借りる乗り物（貸し自転車は借りるまで選べず理由が出る、宿で借りると1回だけ払う、借りた後は自転車で移動し移動中の演出が自転車になる、再読み込み後も借りたまま。見本の任意の部分）、移動、観光ガイドと観察、道中交流（品物を受け取って渡す。渡す場面の最初の行で品物を取り出す札 `# item_out:` の札が説明つきで出て、読み上げの欄に一度入り、選択の後の次の行で消える）、通常戦と報酬（APは結果の受領記録の分だけ、1回）、デート（開始時にAPを1回だけ使い、地図に戻る）、特殊戦BとC（手がかり帳で証拠を選んで提出）、都市フィナーレ（都市クリア）、エピローグ、旅の終わり（次の都市がなく街歩きに残る）、再読み込みで同じ状態から再開。経路とIDは生成されたデータから読む（`tests/journeys/sample_trip/route.test.ts` がゲーム関数で通す経路と同じ）。ミラノでは近道でしか通らない都市フィナーレからエピローグ・旅の終わりまでを、新しい旅行編の元になる見本で画面から確かめる。道中交流と特殊戦B・Cは見本の任意の部分だが、合わせても約30秒に収まるため含める | sample |
| `sample-clue-moment.spec.ts` | 見本の任意の部分「会話の手がかりと時点の推理クイズ」（2026-11-18）を、組み立て関数で置いた通常の保存から（道2）：時計塔の鐘の会話で「下から見上げておく」を選ぶと、上の帯の下に「手がかり帳に「夕方の鐘の合図」を記録しました。」が出て、約3.5秒後もまだあり、5秒で消える（ページの時計を止めて測る）。手がかりを持って都市をクリアし、エピローグの時点を開くと最初の手番が停留所の推理クイズで、上の帯の場所の札は地図の居場所（滞在先のホテル）ではなく「見本の停留所」になる | sample |
| `glossary.spec.ts` | 旅の図鑑（2026-11-13）：Debugで見本の朝市の観光案内を開き（道3）、1行目の写真が会話の窓の上に台詞と一緒に出て、架空の言葉「三時パン」の札のある2行目で、その台詞と一緒に会話の窓の下にカードが出る（名前・読み・説明、写真の代わりの文、読み上げの状態の領域、押す所はない）。カードはボタン。読み進めるとカードは行と一緒に消え、次の行で「三時パン」の名前だけの札が出る。ノートの確かめの後、札を押すと図鑑の説明が開き、閉じると同じ行に戻る。旅のことば：時計塔の案内で、語のカードが台詞と一緒に窓の下に出て、押すと語の説明が開く。≡メニューの「ノート」に新しい点、ノートが旅の図鑑のページで開き「1 / 1」とその言葉の「NEW」、押すと大きな写真と出典。閉じると点が消える。見本は見本の編の段のサーバーにだけあるので、この段で動く | sample |
| `explore/monkey.spec.ts` | モンキー（[探索テスト](#探索テスト)）。新しい旅・都市の途中の通常セーブ（道2）・Debugの場面（道3）から、押せる部品を種付きの乱数で押し続ける | explore |
| `debug-scenes.spec.ts` | 特殊戦B（矛盾追及）と特殊戦C（証拠連結）: 正しい証拠を手がかり帳で選び、開き直しても選択が保たれ、提出して結果まで進み、「場面の選択へ戻る」で場面の確認へ戻る（対象の戦いと証拠のIDは開発サーバーの内容から選ぶ）。品物をくれる道中交流（英語の3択に答えて品物を得る）。成功寄り（抽選値0）と失敗寄り（9999）のデートを最後まで（最初の返答の後、場面の上の関係の変化の表示が、読み取り口で読んだ前後の状態の差と一致する）。起動URLの再表示と誤ったURLの案内（「場面の確認へ」で戻る）。どこを押しても進む会話（play.spec.ts の観光案内とデート以外の場面: 道中交流・エピローグ（到着も同じ画面）・バトルの会話。対象は既定の都市の内容から選ぶ）: 絵（バトルは舞台）のタップで1歩進み、会話枠の道具の並びの隙間のクリックと会話ログの「閉じる」の二重タップでは進まない。特殊戦の資料を選ぶ画面の前の最後の行の二重タップでは、現れたカットインの「スキップ」を直後に押しても効かない（場面の終わりの直後はタップを受け付けない）。バトルの「相手の反応を見る」の二重タップでは相手の反応の会話が始まるだけで最初の台詞は飛ばない（場面の始まりも同じ）。バトルの第1問の前の「Quiz」のカットイン（2026-11-18）は、Escで消えてフォーカスがバトルの見出しへ移り、出ている間に上の帯の「手がかり帳」を開くと、Esc 1回で手がかり帳だけが閉じてカットインは残り（フォーカスは「手がかり帳」に戻る）、ページが裏に回るとすぐ消える。どれも対決の状態は変わらない。バトルで誤答した後の長い解説（読む領域より長い）は、始めの「正しい答え：…」がバトルの帯（正誤）の下に隠れず、帯のすぐ下から見え、読む領域を最後までスクロールすると「相手の反応を見る」が切れずに見えて押せる。道中交流で得た品物は、観察に戻った後の上の帯の所持アイテムの詳細に出る（会話の間は選ぶときだけ所持アイテムを出すため。2026-11-11）。広い画面（1280px幅）での観光案内の横の余白（`<main>`）のクリックで1歩進む。観光地の対決の問題で、≡メニューの「画面の出典」が背景画像とその出典を開く。思い出の行（`# remembered`、2026-11-16）：アーグラのフィナーレ（タージ・マハル）で、カムラの言葉が聞こえる行まで進むと、名札が「カムラ（回想）」で会話の窓が思い出の色になり、会話ログにも「カムラ（回想）」が残り、カムラの立ち絵は出ず相手（アンワル）は立ったまま。次の行では名札の「回想」も窓の色も消える  | debug |
| `debug-tools.spec.ts` | Debugのフラグと街歩きの日時（2026-11-15）と恋の段階（2026-11-16）（道3。`debug-scenes.spec.ts` と同じく、通常のセーブを置いて始め、終わりに `localStorage`・`sessionStorage` が始めと同じことを確かめる）: 場面の確認でミラノの「街歩き（地図）」を選び、夜（19:00）を押してフラグを1つチェックすると「この場面のURL」に `time=19:00&flags=…` が出て、開いた街歩きは19:00でフラグを持ち、ナヴィリオの夜だけのデートの「行く」が押せる。上の帯の「フラグ・時刻・段階・人」で朝を押すと9:00になり、その「行く」は押せない。デリーの旅の開始時の街歩きで、帯の「フラグ・時刻・段階・人」から `gt_delhi_golgappa_sick` をチェックして休むと、翌朝の宿の場面（`# when: flag gt_delhi_golgappa_sick`）が始まり、その場面の間は「フラグ・時刻・段階・人」が理由を出して何も変えさせない。場面の確認でアーグラのタージ・マハルのクイズに恋の段階2を選ぶと、URLに `stage=2` が出て、開いたゲームは段階2。クイズを結果まで遊んで街歩きに戻り、帯で夜（19:00）にすると、宿の屋上の告白（`gt_agra_date_confession`。アーグラのエピソード1つ・恋人でない・夜・段階2から。デリーには告白がない：2026-11-20）が宿の札に出て「行く」が押せる。帯で段階1にすると宿の札ごと消え（関係の値・時刻は変わらない）、2に戻すとまた出る | debug |
| `offline.spec.ts` | 「オフラインで遊ぶ」（2026-11-17。[技術設計](02_TECH_ARCHITECTURE.md#オフラインで遊ぶ)、受け入れ条件22）。どのテストも自分のサーバー（`dist-server.ts`）で動く（上の説明）。(1) 頼むまで何も読まない：ミラノを最初の観光案内まで遊び、ゲームの設定を開いても、一覧もファイルも求めず、置き場もダイアログのファイルもない。(2) タイトルからミラノを入れる：確認の大きさが一覧の合計と同じ、「やめる」は何も読まない、入れ終えると全ファイルがハッシュ付きのキーで置き場にあり、ワーカーのキャッシュに写しがなく、フォントも入る。サーバーを止めて読み込み直すと、ページが置き場から開き、最初の観光案内とクイズの問題まで絵が全部出て、曲の一部（`Range`）に206、アルバムと出典・権利の一覧（ライブラリのライセンス）が開く。(3) ゲームの設定からインド編を入れる：サーバーを止めて読み込み直すとセーブから続き、声のファイルにワーカーが200で応える。保存データを消しても入れたファイルは残り、新しい旅のオープニングのムービーにワーカーが206で応える（このブラウザはムービーの形式を再生できないので、応えを確かめる）。通信を戻してミラノを足すと、ミラノだけのファイルを読む。インド編を消すと共通のファイルは残り、サーバーを止めてもミラノを遊べる。(4) 「止める」で途中になり、ページを開き直しても自分では続けず（タイトルの入口が「（途中まで）」と言う）、その間に公開があると次の起動で読み込み先が新しい版に移って、ページに古い版のファイルで応えなくなり、「続きを入れる」は残りだけを読む。(5) 通信が切れると知らせを出して止まり、戻ると同じページで自分で続ける。(6) 一覧と違う中身のファイルは置かず、「ファイルを正しく読み込めませんでした。」で止まり、正しい中身が届けば入れ終える。(7) 公開の後：次の起動は前の版を置き場から開き（ページの応えがワーカーからで、サイトの新しいページの印がない）、変わった2ファイルだけを読んで切り替え、その次の起動で新しい版のページとファイルになる。(8) 「端末から消す」：確認が大きさと「保存データ…は消えません。」を言い、置き場がなくなり、`localStorage` はバイト単位で同じ。(9) 2つのタブ：片方が入れている間、もう片方は「別のタブで入れています。」でボタンがなく、終わると入っていると出る。(10) 素早い2度押し：「この端末に入れる」「入れる」「端末から消す」のどれも、2回目が次の確認を押さない。(11) 空きが足りない：ブラウザの見積もりで足りなければ何も書かずに要る空きと今の空きを示して断り（タイトルの入口が「（止まりました）」と言う）、見積もりに出ない不足は途中で止まって残りを示す。(12) この仕組みより前のワーカー（`tests/e2e/fixtures/sw-before-offline.js`。コミット1605939のワーカーのビルド）が受け持つページ：「入れる」で自分の版のワーカーに入れ替わってから読み、古いワーカーのキャッシュに写しを作らず、サーバーを止めて遊べる。(13) サイトに一覧がなくなる（404）：2回確かめてから固定を外し、次の起動はサイトのページ、通信がなければ入れた版を開き、一覧が戻ると固定に戻る。後の形の状態（`schemaVersion: 2`）には何も書かず何も消さず、「端末から消す」（全部）だけを出す。(14) 強制の再読み込み（新しい版が出ていて、まだ入れていない端末）：サイトの新しいページが届いてもすぐ読み込み直して入れた版に戻り、印を残さない。その古い版のページで全部を消すと、確認と結果が「ページを読み込み直してください」と言い、ボタンで新しい版になる。(15) 通信がない起動のタイトル：インド編を開いた（覚えた旅行編）後にミラノ編だけを入れると、`localStorage` の控えがミラノ編を言う。通信がある読み込みはインド編を開き、サーバーを止めた読み込みはミラノ編を選び（`index.html` の先頭のスクリプトもミラノ編の部分を読み込み始め、インド編の部分は読まない）、「入っていない」の注意を出さず、ゲームのファイルが全部届き、覚えた旅行編はインド編のまま。通信を戻すとインド編を開く。(16) 新しいワーカーへの引き継ぎ（ワーカーの版も変わる公開）：6つの端末（ブラウザの文脈）で順に、新しいページの2回目の起動を、引き継ぎの最中に10ミリ秒ごとに絵を求めるタイトルにして（引き継ぎが待ったままになりやすい形）、20秒以内に新しいワーカーが受け持ち、その後の読み込み直しが止まらずに新しいページを開く（2026-11-17：使い捨てのワーカーを出さない形にすると、4回とも6つの端末のどれかで引き継ぎが待ったままになり、このテストが失敗した。直した形では5回とも通った） | prod |
| `credits.spec.ts` | 「出典・権利の一覧」: タイトルの入口と≡メニューの「画面の出典」の入口をキーボードで開き、閉じるとフォーカスが入口へ戻る（画面の出典からは、その上に重なって開き、Escでも周りの暗い地のタップでも、画面の出典とその入口に戻る）。開発サーバーではライブラリの一覧は公開版に出ると表示し、準備中の旅行編の写真も載る。本番ビルドでは、ミラノ編のドゥオモの写真の元の画像（Commonsのファイル名）・地図の出典と、`dist/third-party-licenses.json` の react の名前・版・識別子と本文を見つけ、配信しない準備中の旅行編の写真は載らない | `@gate`、`@prod` |
| `debug-mode.spec.ts` | Debugモード（2026-11-08のユーザー判断）を本番ビルドで: 新しい旅の≡メニューの「ゲームの設定」で、空のパスワードでは「オンにする」を押せず、違うパスワードは「パスワードが違います。」でフォーカスが欄に残り何も保存しない、「やめる」で戻る。ここまで（オフの間）のゲームの設定には台詞の声の速さがなく、読み込んだファイル（タイトル画面がすぐ読み込むファイルと、ミラノのデータ・地図など後から読み込むファイル）はどれもDebug専用のファイルでなく、中身にDebugの目印がない（`expectNoDebugCode`）。スマートフォンで打ったような `Adminmode `（先頭の大文字・後ろの空白）でオンになり、保存されるのは `dreamscape.debug-mode.v1` だけ、再読み込みしてもオンで、ゲームの設定に台詞の声の速さが出る。Debugを開くまで、Debug専用のファイルは、Debugモードの間にゲームの設定が出す導入の計測の言葉（`IntroTimingNote.tsx` の別のファイル）と台詞の声の速さ（`DebugVoiceRate.tsx` の別のファイルとその見た目）のほかは読み込まず、ほかのファイルの中身にDebugの目印がない。「場面の確認を開く」でDebugを開き、起動URLのデートで返答すると関係の変化が出る。Debugの中の「ゲームの設定」には切り替えの欄がなく「Debug用の一時データの消去」と出る（本番でも `isDebug`）。「通常プレイに戻る」の後、`localStorage` と `sessionStorage` はDebugを開く前と同じ。「オフにする」はパスワードなしで、キーが消え台詞の声の速さが消え、「オンにする」にフォーカスが戻る。オフの後の `?debug` は通常の画面を開く。もう1件は、Debugモードをオンにした端末で、公開中でない旅行編の最初の都市を、地図と経路の確認（`scene=map`）と仮の場面（`data=fixture` の観光）で開き、写真を読み込み終えても配信しないファイルを読まない（共通の見張りが、読み込めない画像で失敗にする。2026-11-16）。道1ではない（Debugに入る） | prod |
| `debug-mode-dev.spec.ts` | 開発サーバーでのDebugモード: 新しい旅の≡メニューの「ゲームの設定」でオンにして再読み込みしても、「場面の確認を開く」を押すまで `/src/dev/` のスクリプトを読み込まず（`src/main.tsx` の遅延読み込みだけがDebugへの入口）、押すとDebugが開いて `/src/dev/DebugMode.tsx` を読み込む（読み込みを見張れていることの確かめ）。ゲームの設定の欄とリンクだけを使い、読み取り口・開発サーバーのモジュールをページに読み込まない | debug |
| `relationship-change.spec.ts` | 道2（`placeDateSave`：ミラノをクリアした状態で、Debugの既定の都市の最初のデートを抽選値0で開いたセーブ）。Debugモードを≡メニューの「ゲームの設定」でオンにすると、返答の後に場面の上へ、保存の前後の状態から `describeRelationshipChange` で求めた行がそのまま出る（抽選値0では少なくとも1つの値が変わる）。表示は場面に重なる上の帯のすぐ下にあって隠れず（中心の点にあるのが表示自身）、場面の中身は表示の下から始まる。会話ログにはその行も、前後の値・「反応：」・「Debug」も入らない。同じデートに戻る「ロード」の後は出ない。次の返答で次の変化が出て、Debugモードをオフにするとすぐ消え、デートの終わりと街歩きの画面にも出ない。もう1件では、オフの間に値の変わる返答をしてから同じデートの中でオンにしても、その変化は出ない（`GameApp` はオフの間の操作を覚えない）。表示の `role="status"` の枠はオンにした時点で空のまま置かれ、次の返答の変化はその同じ枠に入る（読み上げが伝えるため）。オフの通常プレイで出ないことは `play.spec.ts` が確かめる | debug |
| `minigames.spec.ts` | Debugの「ミニゲームの見本」で、登録の全てのゲームを（部屋の一覧から読む）: 開始で層にフォーカスが入る、「中断する」とEscで何も選ばずに開始のボタンへ戻る（どちらも開始から0.45秒の後に押す。直後の押しは開始の2回目として捨てる）、おまかせで各結果まで（層を押すとすぐ結果へ。層の `data-outcome`、結果カードと読み上げの文、カードの押しを捨てる0.45秒の後の「次へ」で結果が選ばれる。部屋のカードは「もう一回」も出すので自分では進まない）、練習のあるゲームで枠の流れ全体（枠の 3・2・1 があるゲームと無いゲームの1つずつ。練習・数える間の押しが届かない・練習がひとりでに終わって結果カード無しの「次は本番！」・ひとりでに本番・次へ。ページの時計で）、「次は本番！」の間の「中断する」で本番が始まらないこと、その間にページが裏に回ると本番を始めず、戻ってから始めること、時間で進むゲームはページが裏に回ると一時停止し「続ける」で進む（ページの時計 `page.clock` で、どのゲームの長さ（最長約30秒）より長く進めても一時停止の間は終わらず、「続ける」の後に同じだけ進めると終わって結果が選ばれる）。コンソールのエラーが無い（共通の見張り）。ゲームを足してもこのファイルは直さない（そのゲームの本当の操作のE2Eは、作る人が任意で `minigame-<ゲームID>.spec.ts` を足す）。`@debug` |
| `item-out.spec.ts` | 品物を取り出す札 `# item_out:`（2026-11-15）を、Debugの「音と演出の見本」で（生成したカタログで2行以上書かれた最初の品物を、その都市の始めで。品物も行も名指ししない）：取り出すと札に品物の名前と、所持品の詳細と同じ行（条件つきの行はまだ出ない）が出て、印の付いた行はなく、読み上げの欄に「（品物名）を取り出した。」と行が一度入る。札は会話の窓より上にあり、フォーカスを取らない。次の行で2行目を読むと、同じ札のまま（出直さない）2行目だけに印が付き、読み上げはその行。札のない行では札がすぐ消え（スマートフォンの動きを減らす設定。所持品へ戻る写しも出ない）、読み上げの欄が空になる。本当の場面での出方は `sample-journey.spec.ts` が見本のしおりで確かめる | debug |
| `short-screen.spec.ts` | 縦の高さが500px未満のスマートフォン（320×480）で、通常のセーブで開いたバトル（既定のDebugの都市の最初の通常戦。都市クリア後の状態を道2で置き、ページを開き直すと保存した場面から再開する）に誤答した後、ページがスクロールしても上の帯（旅の状態と、英語ノート・≡メニューなど）がバトルの帯（正誤）と長い解説（読める高さより長いことを確かめる）の始めの「正しい答え：…」に重ならない。ページの先頭へ戻すと上の帯の≡メニューが見えて「ゲームの設定」を開ける。上の帯が画面の上に残る場合も（そのスタイルをテストで足す。UI段階1.2の前の `:has()` のないブラウザのとき）、「ロード」直後のタップを受け付けない間に戻った解説の始めの行は上の帯のすぐ下から見える。ページの終わりまでスクロールすると「相手の反応を見る」が切れずに見えて押せる。Debugの画面ではゲームの高さが抑えられ、長い解説が出るころには上の帯がゲームの枠とともに流れ去っていて重なりを確かめられないため、ここは通常の遊びで確かめる。もう1件（合否判定の段、320×568、開発サーバー）は、タイトルの「オフラインで遊ぶ」の入口：見出し「旅行編」と同じ行の右にあり、高さ44px以上で、ほかの押せるものと重ならず、ページが横にスクロールしない。入口を隠した同じタイトルと比べて「旅をはじめる」の位置が変わらない（入口は画面の高さを使わない。「旅をはじめる」の下端そのものは、その環境のフォントで前文が何行になるかで変わるので、合否にせず注記に記録する）。キーボードで開くとダイアログの見出しにフォーカスが入り、「開発用のサーバーでは使えません。公開版（本番ビルド）で使えます。」と出て押せるものがなく、Escで閉じるとフォーカスが入口へ戻り、何も置き場に入っていない | debug、gate |
| `read-aloud.spec.ts` | 英語の自動の読み上げ（2026-11-14のユーザー判断）：ブラウザの読み上げを偽物に替え（話した文を記録し、すぐ読み始めて取り消されるまで読み続け、空の発話はすぐ終える）、`short-screen.spec.ts` と同じく既定のDebugの都市の最初の通常戦（3問以上）を道2で置く。台詞を送って最初の問題が出ると、最初のタップで空の音量0の発話が1つ出て、問題文だけがen-USで一度読まれる（読み上げのボタンは出ない）。答えると読み上げが止まり、次の問題も読まれる。その問題で読み込み直すと、タップの前は何も読まず、キーを押すと空の発話だけが出て、その問題を後から読むことはない。≡メニューの「ゲームの設定」で「問題が出たら英語を自動で読み上げる」をオフにすると表示設定に残り、次の問題は読まれない | debug |

### テストの3つの道

状態の作り方と数え方は、次の3つの道に分ける。

| 道 | 内容 | 確認として数えるもの |
| --- | --- | --- |
| 1. 通常の操作 | タイトルから利用者と同じ操作で進める。`play.spec.ts`・`save-load.spec.ts`・`sample-journey.spec.ts` はDebugも近道も使わない（`scripts/e2e-specs.test.ts` が確かめる） | 遊び方・保存・再読み込みからの再開・別タブ・読めないデータの保護 |
| 2. 本物の関数で作った状態を通常セーブとして置く | 実際の操作では数分かかる前段だけを、`src/dev/scenario-builders.ts`（本物のゲーム関数だけで状態を作り、最後に `validateGameState` を通す部品）で作り、ゲーム自身の `saveGame` で通常のセーブとして置く（`helpers.ts` の `placeSave`。最初の都市の観光案内を開いたセーブは `placeGuideSave`）。その後は画面で操作する（例：`inter-city.spec.ts`、`save-load.spec.ts` の切り替えと「再試行」の二重タップ、`short-screen.spec.ts`、`relationship-change.spec.ts`（デートを開いたセーブは `placeDateSave`））。ページ内で開発サーバーの `/src/...` を読み込むので、本番ビルドの段では使えない（`place…Save` の名前の補助はすべて、`scripts/e2e-specs.test.ts` が本番の段のあるspecで拒む） | 置いた後の画面操作と、その後の保存・再開 |
| 3. Debugを場面の起動台にする | [Debug起動URL](#debug起動url)で場面へ直接入り、その場面を最後まで操作して離れられることだけを確かめる（`debug-scenes.spec.ts`）。各テストは通常のセーブを置いた状態から始まり、終わりに `localStorage` と `sessionStorage` の全体が始めと同じであることを自動で確かめる。Debugの状態は開発用の読み取り口 `window.__dreamscapeDebug` から読む | 場面の確認だけ。保存・再開・別タブ・英語ノートの保存の確認には数えない（AGENTS.mdの「Debugを通常の保存・再開確認の代わりにしない」） |

- Debugの一時データはメモリの中だけにあり、再読み込みで消える。Debugから通常セーブを作る機能はなく、作らない。道2のセーブはテストのコードが作る。手書きの正常なセーブJSONは使わず、意図的に壊したデータ（読めないセーブ、未知の新しい版）は保護の確認にだけ使う。
- Debugは別タブの排他と英語ノートの保存を通らないため、それらの確認は道1で行う。Debugの「場面の確認」の細部はE2Eにしない。
- `debug-mode.spec.ts` は道1ではない（Debugに入る）。ゲームの設定（上の帯の≡メニューから開く）のDebugモードの欄は利用者と同じ操作で切り替え、Debugにはその欄のリンクと、Node側で組み立てた起動URLから入る。読み取り口・開発サーバーのモジュールを使わないので本番ビルドで動き、本番ビルドの段だけで実行する（合否判定の段の時間の予算のため。[不安定さと時間の決まり](#不安定さと時間の決まり)）。開発サーバーでの確認は `debug-mode-dev.spec.ts`（Debug起動台の段。同じくゲームの設定の欄とそのリンクだけを使う）。
- 単体テストも同じ部品を使う。「バトルを結果まで解く」「都市をクリアする」処理を各テストに書かず、`playBattleToResult`・`readGuide`・`finishEpisode`・`playCityToFinaleResult`・`clearCity`・`cityStart`・`cityFinaleResult`・`completedCity` などを使う。回答の選び方（既定は全問正解。`wrongAnswer`・`firstCorrect(n)`・独自の関数）と、操作ごとの確認や保存・復元（`after`）を渡せる。各操作は状態を必ず変え（変わらなければその場で止まって理由を示す）、地図から始めた予定はゲーム画面と同じく結果の時点で精算する。1手ごとに独自の確認をするテスト（全選択肢の採点、回答の二重送信、手がかりの選び直し）は自前の繰り返しのままでよい。
- 部品は、場面を開く処理（地点への配置、AP・関係値の設定、保存した抽選値でのデートと交流）も持ち、Debugもこれを使う。交流は、遊びと同じように、その交流の時点で始める（観察の後の交流は、その観光地の観察を開いて始め、終わると観察に戻る。本筋の前・後の交流は、その観光地への出発・バトルの結果から始める）。`src/dev/scenario-builders.test.ts` が、公開中の全旅行編の全都市（見本の編を含む）で開始・フィナーレ結果・クリア・エピローグを作れることを確かめる。

### 共通の部品と書き方

- `tests/e2e/helpers.ts` の `test` を使う。自動で次を行う: 他のオリジンへの通信（地図タイル・Webフォント）を遮断する（ネットの状態に左右されず、外部がなくても遊べることも確かめる）。どのタブでもコンソールエラー・未処理の例外・ゲームの画像等の欠落があれば失敗にする（遮断した外部の取得失敗は除く）。失敗したテストには、各タブのURLと `dreamscape.` で始まる `localStorage` の内容を `storage.json` として添付する。
- 画面の操作は `ops`（旅を始める（旅行編の選択と名前の入力、始めた直後の場面を待たない `beginJourney` を含む）、タイトルの開始ボタン（`startButton`。文言によらず、読めないセーブの上の「元のデータを…新しく始める」も同じボタン。ふだんのタイトルでの文言「旅をはじめる」は `startLabel` にあり、`beginJourney` と起動・本番・削除後のタイトルの確認がこの文言を確かめる）、上の帯の≡メニュー（ボタンは `settingsButton`、一覧を開く `openMenu`、一覧の項目を押す `menuItem`）とその中の「ゲームの設定」（`openSettings`。開いた直後のダイアログは少しの間押せないので、押せるようになってから返す。「ロード」の確認を返す `askToLoad` も同じ）、文字送り、自動保存、手動セーブ（`manualSave`。≡メニュー→「セーブ」）、上の通知の「閉じる」（`noticeClose`）、「ロード」（`loadSaved`。≡メニュー→「ロード」。保存していない進みがなければ保存した場面がすぐ戻る）とその確認（`askToLoad`。保存していない進みがあるとき）、旅の記録（上の帯の進み具合で開く `openRecords`。ふたりの名前はその見出しから読む `readTravelers`）、所持アイテム（ボタンは `heldItemsButton`。品物が1つならその品物のボタン、2つ以上なら「所持品」。詳細を開く `openHeldItems`）、街歩きへ、エピローグへ、英語ノート、ガイドを閉じて対決へ、Debugの場面を開く・Debugへ移った後に最初に出るものを待つ（`debugShown`。Debugはページの読み込みが終わってから開発サーバーから少しずつ読み込まれるので、起動用のURLやDebugへのリンクで開いた後は、ページの読み込みと同じく最大30秒待つ。場面を開く操作もこれで待つ）・場面の選択へ戻る（`backToDebugSettings`）、行き先（UI 段階1.6からの2段階：名前のボタン `destination`（「ほかの行き先を見る」を必要なら開く）、1回目の押下だけの `selectDestination`（選んだ行を返す）、出発まで行う `goTo`（行き方が1つなら `data-armed` を待ってもう一度名前を押し、ほかは行の中の出来事 `eventId` と移動手段 `mode`（既定は徒歩）を押す。求めた選択肢がなければ、出せる選択肢を挙げて失敗する。ページの時計は最後の押下の後まで止めない）、大きな地図で印をキーボードのEnterで選び、ダイアログの「選んだ行き先」で同じに行う `goToFromMap`、「休む」の2段階の `sleep`（帰り方が1つなら「休む」をもう一度、ほかは `mode`・`viaPlaceId` の帰り方））、要素の中央の点（`centerOf`。一部しか見えていない要素は、先にスクロールして画面に入れる）、会話の場面の絵の上の点（`sceneBackgroundPoint`。絵の上に重なる上の帯より下で、操作でないことを確かめる。始まったばかりの場面ではタップを受け付けるのを待つ）、その点のタップで会話が進むか（`readsOnAt`。場面の絵か台詞の上で、操作や `data-no-advance` の欄でない）、会話枠の道具の並びの隙間（`dialogueToolsGap`）、場面の読み上げ用の見出し（`sceneHeading`。観光地・バトルの場所・デートの行き先・道中交流の場所）、点への指のタップ（`tapAt`。受け付ける状態を待ってから）と二重タップ（`doubleTap`。ページの時計を止めて使う）、ページの時計を止める（`holdClock`。ページの時刻を読み、その1秒先で止める。遅い機械で読んだ時刻を時計が先に過ぎていたら読み直す。`page.clock.pauseAt` を直接使わない）、ページを裏に回す・戻す（`setHidden`。別のタブへ移ったときと同じに `document.hidden` を変えて `visibilitychange` を送る）、要素の中央への待たないタップ（`tap`。押せる状態も止まるのも待たず、素早い2回目が指の下に動いてきたものに当たるのを確かめる）、会話ログ、会話ウィンドウを隠す（「隠す」）、タップを受け付ける状態を待つ（`settled`））にまとめ、ボタン名などの日本語の文言を各specに散らさない。文言が変わったら `ops` を直す。「オフラインで遊ぶ」は `openOfflinePlay`（タイトルかゲームの設定から開く）・`offlineRow`（旅行編の行。状態は `data-kind`）・`pressOffline`（押せるようになってから押す。行の状態が変わった直後と確認の開閉の直後は押せない）・`keepJourney`（「この端末に入れる」→確認の「入れる」）・`waitKept`（入れ終えた行）、置き場の中身は `readOfflineStore`。`startJourney` はゲームのフォルダ（`./`）を開くので、サイトの根で配るサーバーでもサブパスで配るサーバーでも使える。
- 要素は役割（role）とアクセシブルな名前・ラベル、または `data-testid` で探し、CSSのクラス名には頼らない。`data-testid` はゲームの見た目・分岐を変えずに足してよい。
- 待つときは保存のリビジョン（`playUntil`。通常セーブまたはDebugの読み取り口を `source` で選び、3択の選び方を `pick` で渡せる）か画面の状態を使う。回答の直後はバトル画面が二重タップの2回目を受け付けない（`data-answer-settling` が付いている間）。会話の場面が出ている間にページの操作を押した直後（場面の上に開いたものを閉じるタップの直後も）は場面が読み進めるタップを受け付けず（`data-tap-settling`）、会話の場面が始まった直後と終わった直後、ロードの直後、旅行編の切り替えと「再試行」の直後はページがタップを受け付けない（ルート要素の `data-tap-hold`）。移動で始まった場面では、移動の演出（`travel-transition`）が出ている間のタップは演出が受け、場面を読み進めない。21時の一日の終わりの演出（`night-rest`、夜の画面の「ホテルで休みました。」の `night-leaving`、朝への `night-fade`）は、タップで終わる（`night-rest` と `night-leaving` はタップまで閉じない）。`playUntil` と `ops.tapAt` はこれらが外れ、演出が消えるのを待ってから押す（`ops.settled`。`night-rest` と `night-leaving` は、タップを受け付けるようになってから1回タップして閉じる。`playUntil` は返す前にも待つ）。`waitForTimeout` と `networkidle` は使わない。
- すべての段は `prefers-reduced-motion: reduce` で動き、台詞は1行ずつ一度に表示され、装飾の演出は短い。文字送りそのものを確かめるテストだけが `page.emulateMedia` で切り替え、`page.clock` でページの時計を止めて確かめる。
- 各テストは自分のブラウザコンテキスト（保存領域・タブ）を持ち、同じファイルのテストも別のワーカーで並列に実行する（`fullyParallel`）。前のテストの終わりの状態を次のテストが使う書き方はしない。
- 状態や名前は生成されたカタログ（`helpers.ts` の `journeyCatalog`・`generated`）か開発サーバーの内容から選び、旅行編・都市の一覧を固定しない。ミラノの流れを確かめるテスト（`play`・`save-load`）は、ミラノのIDと画面で確かめてよい。コンテンツファイルのパスには依存しない。

### 期待値の決め方と直し方

- 合否の基準は仕様（[docs/07](07_DATA_AND_TESTS.md) の受け入れテスト、AGENTS.md）から決め、各テストにその根拠を注記する。観察した数値を書き写さず、関係で確かめる（例：「APは受領記録の合計だけ増えた」「デートを始めた時点から減らない」）。
- テストが落ちたら、まず仕様と照らす。直してよいのは「どこを操作するか」（`ops` の文言、`data-testid`、待つ対象）で、合否の基準を実装に合わせて書き換えない。仕様が変わる場合は、先に仕様の文書を直し、同じ変更でテストを直す。AIに直させるときも同じ。
- 仕様どおりに動かないことが分かったら、ゲームを直し、規則の単体テストを足す（E2Eの期待値を緩めない）。

### 不安定さと時間の決まり

- 再試行しない（`retries: 0`）。たまたま通ったテストを合格にしない。不安定なテストは原因を直すか削除する。
- 新規・変更したテストは `--repeat-each=3` で3回通してから入れる。
- 1件30秒以内を目安にする（長い流れは理由を注記して `test.setTimeout(120_000)` まで）。Debugの段のうち5つのファイル（`debug-scenes.spec.ts`・`short-screen.spec.ts`・`relationship-change.spec.ts`・`minigames.spec.ts`・`read-aloud.spec.ts`）は、全件が開発サーバーでアプリを読み込んで場面やゲームを何度も遊ぶ長い流れなので、どれもファイル全体を120秒にしている（`minigames.spec.ts` は登録のゲームごとに開始・中断・おまかせの各結果を遊び、時間で進むゲームの一時停止では3秒待ち、遊びの長さは時計を進めて待たない）（`debug-scenes.spec.ts` はCIでは1件6〜22秒。2026-11-08にいつもの約4倍遅いランナーで、このファイルの当時の15件中9件が30秒を超えて失敗した。うち1件では、そのとき途中だった `page.clock.pauseAt` も「Cannot fast-forward to the past」で失敗した。その後、起動URLのテストを2つに分け、誤答の後の長い解説のテストを足して今は17件。`short-screen.spec.ts` は1件で、2回の読み込みの後にバトルを遊んで「ロード」もする。手元で約7秒、CPUを6倍遅くして4ワーカーで動かすと約15〜21秒）。合否判定の段は約20件・2ワーカーで2分以内、各段のCIのジョブはブラウザの導入を含めて8分以内を目安にし、超えたら件数や前段の作り方を見直す。合否判定の段は、二重タップや準備中の旅行編などの確認を足して19件になったため、2026年11月に件数の目安を約15件から約20件に上げた（時間は2分以内のまま）。2026-11-08に古い保存データの整理の確認（ゆっくりの2回目のタップと「消去する」の素早い2回目を、それぞれ390×844と320×568で）を足して23件になった。目安の約20件は超えるが、時間は2ワーカーで2分以内（負荷の高い4コアで約1分50秒〜2分）に収まるため、件数の目安は上げずに受け入れる。次に合否判定の段へ確認を足すときは、先に件数や前段の作り方を見直す。2026-11-08のDebugモード（ユーザーの判断）では、これに従って見直し、関係の変化の表示の確認（`relationship-change.spec.ts`。開発サーバーの部品でデートを置く道2）はDebug起動台の段に置き、合否判定の段には本番ビルドの段と同じ1件の `debug-mode.spec.ts`（設定のパスワードでの切り替え）だけを足して24件にしたが、負荷の高い4コア（負荷 約6）でサーバーの起動込み約2分10秒と、2分を超えた。そこで同じ日に見直し、`debug-mode.spec.ts` を本番ビルドの段だけで動かして、合否判定の段を23件に戻した。この確認の要（`?debug` を開く式 `import.meta.env.DEV || …` と、タイトル画面がすぐ読み込むファイル）は本番ビルドでだけ意味を持ち（開発サーバーでは `?debug` は常に開く）、本番ビルドの段もPRごとに合否判定の段と並列に動くので、合否判定から外れることはない。開発サーバーでだけの確認（Debugモードがオンでも、「場面の確認を開く」を押すまで `/src/dev/` を読み込まない）は、Debug起動台の段の `debug-mode-dev.spec.ts` に移した。合否判定の段へ確認を足すときは、今後も先に件数や前段の作り方を見直す。`debug-mode.spec.ts` は5回のページの読み込みとDebugの遅延読み込みを含む長い流れなので120秒にしている（本番ビルドで約8〜9秒）。`debug-mode-dev.spec.ts` も3回のページの読み込みと開発サーバーでのDebugの読み込みを含むので120秒にしている（手元で約6〜9秒、CPUを6倍遅くして4ワーカーで約24秒）。
- 小さな変更のたびに全段を手元で実行しない。関係するspecだけを実行し、全体はCIに任せる（上の表でE2E一式を挙げた変更は、PRの前に手元でも `npm run test:e2e` を実行する）。

### E2Eテストを追加する際の判断基準

1. まず単体・統合テストで確認できないか考える。ゲームルール、AP・報酬、分岐・解放条件、保存形式・別タブ競合・破損データの保護、コンテンツ参照は `src/**/*.test.ts`・`scripts/**/*.test.ts` に書く。画面の中にしかない判定は、先に純粋関数へ移せないか検討する。
2. E2Eに残すのは、ブラウザで組み合わせて初めて起きる重大な失敗（画面の遷移、ReactとInkの実行、ブラウザの保存領域・再読み込み・別タブ、画像やスクリプトの読み込み、本番ビルド）を、利用者と同じ操作で確かめる場合に限る。
3. 新しいファイルやテストを増やす前に、既存の流れへ1〜2個の確認を足せないか検討する。足したテストには段のタグを付ける。
4. 全観光地・全シナリオ・全選択肢・全デート・全品物の網羅、台詞や文言の一致、要素の位置・幅・余白、画面幅ごとの繰り返し、Debug画面の細部はE2Eにしない（見た目は[人が画面を確かめる](#人が画面を確かめる)）。
5. 状態の近道は、実際の操作では数分かかる場合だけ道2を使う。通常の流れで確かめていない場面の表示・操作だけを確かめる場合は道3を使ってよい。どちらも理由をコメントに残す。テストのためにゲーム側の設計・分岐・設定を変えない。
6. 追加・変更したら上の「不安定さと時間の決まり」に従う。

### 画面の保護を担う関数

保存と別タブの保護の判定は、画面（`App`・`GameApp`・`useGameSession`・`useJourneyLock`）ではなく次の関数が持ち、画面はそれを呼ぶだけにする。判定を変えるときは単体テストを先に直す。E2Eは画面からその関数まで通じていることを代表の流れで確かめる。

| 保護 | 関数（単体テスト） | E2E |
| --- | --- | --- |
| 別タブ：同じ旅行編を開いている間は待つ画面と「再試行」。前のページが閉じる間は少し待ち、同じページの前の画面の解放を待ってから取る。画面が消える・ページが隠れると手放し、応答を待つ間に画面が消えた要求は、あとから応答や拒否が来ても取らず、何も表示しない | `holdJourneyLock`（`src/persistence/journey-lock.ts`。偽のLockManagerで `journey-lock.test.ts`） | `save-load.spec.ts` の別タブ。ページが隠れたとき・戻る操作でキャッシュから戻ったときの `useJourneyLock` の処理（`pagehide`・`pageshow`）はE2Eで確かめられない（PlaywrightのChromiumは戻る操作でページを読み込み直す） |
| Web Locksのない・要求を拒むブラウザでは旅行編を開かず、「再試行」も出さない（要求が拒否の約束を返す場合も、その場で例外を出す場合も同じ。Debugと、保存のない準備中の案内は除く） | `holdJourneyLock`・`journeyLockNotice`・`needsJourneyLock`（同上） | なし（Chromiumは対応） |
| 手動セーブで保存していない進行は、旅行編の切り替え・「ロード」・ページを閉じる前に確かめる（自動保存ならページを閉じても尋ねない） | `hasUnsavedProgress`・`leaveStep`（`src/app/unsaved-progress.ts`、`unsaved-progress.test.ts`） | `save-load.spec.ts` の手動セーブ（「旅行編を切り替える」「保存した場面を読み込みますか？」と、再読み込みでブラウザが尋ねること） |
| 読めないセーブから新しく始める：手動セーブなら最初の「セーブ」まで元のまま残し、そのとき元のバイト列を退避する。自動保存なら先に退避する。表示の後に別タブが変えたデータと、ほかの旅行編のセーブは置き換えない。タイトルは、ほかの旅行編のセーブには開始と消去を出さず、保存領域を読み取れないときは両方を押せなくする | `titleSaveActions`・`writeNewGame`・`writeExplicitSave`（`src/app/save-recovery.ts`、`save-recovery.test.ts`） | `save-load.spec.ts` の読めないセーブ（自動保存で先に退避／手動セーブで最初の「セーブ」時に退避／表示の後に別タブが書き換えると開始を断り、何も開かない）と、タイトルの開始・消去（ほかの旅行編のセーブ／保存領域を読み取れない） |
| 保存データの消去：確認の前後で保存が変わっていれば消さない。この枠にあるほかの旅行編のセーブは、どの画面から頼まれても消さない | `checkDeleteRequest`（`src/app/save-deletion.ts`、`save-deletion.test.ts`）、`deleteSaveData` | `save-load.spec.ts` の新しい版のセーブ |
| 確認の画面の取り消せない操作（古い保存データの整理の「消去する」、保存データの消去の「保存データを消去する」）は、確認の画面が出てから0.5秒は押せない（その間もTabでたどれ、押せない状態として読み上げる）。前の画面のボタンを素早く2回押したとき、2回目が入れ替わった操作に当たって消えないようにする。古い保存データの整理は、一覧と確認で画面の大きさとボタンの位置を変えず、左の「選んだデータを消去する」の位置に「消去せず戻る」、右の選んでいる件数の行の位置に「消去する」を出す（ゆっくりの2回目も「消去する」に当たらない。2026-11-08 のユーザー判断。左右に並べたのは2026-11-14）。結果が出た後の一覧の「選んだデータを消去する」も0.5秒は押せない（「消去する」の素早い2回目は押せない行に当たり、結果を見ないまま閉じない）。上の帯の≡メニューの一覧から開くダイアログ（ゲームの設定、「ロード」の確認）も、開いてから0.5秒はどこも押せない（スマートフォンの幅では「ゲームの設定」の位置にゲームの設定の「文字と演出」の項目があり、素早い2回目で設定が変わらないように） | `ConfirmActionButton`（`src/components/ConfirmActionButton.tsx`）、`OldDataCleanup`（`src/app/OldDataCleanup.tsx` と `styles.css` の `dialog.old-data`。画面の部品のため単体テストはない）、`Modal` の `settlePresses`（`src/components/Modal.tsx`） | `save-load.spec.ts` の手動セーブ（ページの時計を止め、「ゲームの設定」の素早い2回目のタップがゲームの設定の上に当たっても、どの設定も変わらない。0.5秒後は同じ位置のタップがダイアログに届く）、`save-load.spec.ts` の新しい版のセーブと、ほかの旅行編からの古い保存データの整理（ページの時計を止め、1回目の300ミリ秒後の2回目のタップを確認の操作に当てる）、ゆっくりの2回目のタップ（390×844と320×568。同じ位置を600ミリ秒後に押すと「消去せず戻る」に当たり、何も消えない）、「消去する」の素早い2回目（同じ2つの大きさ。200ミリ秒後の同じ位置は押せない件数の行で、結果の行が残る） |
| 古い保存データの整理：旧版・バックアップ・以前のミラノ編・この版にない旅行編のキーだけを一覧し、今の版で読み込めるセーブ・開いている旅行編のセーブ・この版にある旅行編の英語ノート・表示設定・最後に開いた旅行編の記録・ほかのサイトのキーは出さない。一覧の後に変わったキーがあれば何も消さない。選んだ旅行編を別のタブで開いている間は待たずに断る | `listOldData`・`removeOldData`・`removeChosenOldData`（選んだ項目の排他だけを取る。`src/persistence/old-data.ts`、`old-data.test.ts`）、`runWithSlotLocks`（`journey-lock.ts`。偽のLockManagerで `journey-lock.test.ts`） | `save-load.spec.ts` の古い保存データの整理 |
| 英語ノート：壊れた記録・古いタブからの上書きを拒む | `loadLearning`・`commitLearning`（`src/features/learning/learning-storage.ts`） | なし |

## 探索テスト

決まった流れのテストとは別に、種（シード）で決まる乱数で遊び方を変えながら、起きてはならないこと（安全性）と、進めなくなること（活性）を探す。関数の層のランダムウォーク（固定の種）は単体テストの一部なので、`npm test`・公開前の `npm run verify`・手動で動かすCIの単体テストで合否に入る。モンキーとWebKitは手動で動かし、合否にも公開にも関わらない。

ここでいう活性は、毎手では「旅の終わりの前に、押せる操作が1つ以上ある」ことを指す（モンキーも同じ）。押せる操作は残るのに先へ進めない詰み（例：対決の結果に「街歩きへ」がなく、手がかり帳から観光に戻っても同じ結果に戻るだけ）は毎手の確認では見つからないため、ランダムウォークは固定の歩み全体で、どの開始地点についても、そこから歩いた回が1回以上その都市を出る（次の都市へ出発する。最後の都市なら旅の終わりに届く）ことと、公開中の全旅行編の全都市をクリアしてそのエピローグを読むことを確かめる（どこかの都市から先へ進めなければ失敗）。対決の結果の出口は、全旅行編の全対決（観光地の対決・特殊戦・都市フィナーレ）について `src/domain/player-action.test.ts` が確かめる（フィナーレ以外は都市の移り方によらず「街歩きへ」がある）。それでも、ほかの道でその都市を出られる詰み（例：特殊戦の証拠をどうしても提出できず、待機・休むだけが続く場面が一部の進み方にだけある）や、`listPlayerActions` が画面の操作を書き漏らしたこと（その操作は試されないだけで、失敗にならない）は、どちらの探索でも見つからない。決まった進行はシナリオのテスト（E2Eの `debug-scenes`・`sample-journey`・`inter-city`、単体の都市の通しテスト `tests/journeys/milano/full-route.test.ts`・`sightseeing-order.test.ts`）で確かめる。細かい進み具合の判定（例：何泊しても新しい内容がない）と、画面と一覧の自動の突き合わせは今後の課題。

| 種類 | 置き場所と実行 | 頻度と所要時間（4コアの開発環境、2026年11月） |
| --- | --- | --- |
| 関数の層のランダムウォーク | `tests/explore/journey-walk.test.ts`。`npm run test:walk`（到達の要約を表示）、`npm test`・`npm run verify`・CIの単体テスト（`content` の組。合否に入る） | 毎回：開始地点ごとに種1つ（2026年11月は5つ）×1,200手、約22秒（開始地点が1つ増えるごとに約4秒長くなる。`npm test` の中では他のテストと並列に動く）。長い実行（手動）：種12個×4,000手 |
| モンキー | `tests/e2e/explore/monkey.spec.ts`（`@explore`、`playwright.explore.config.ts`）。`npm run test:e2e:explore` | 手動：種3つ×開始地点3つ、各約55秒（手元の既定は40秒） |
| WebKit | `@smoke` のテスト（`playwright.webkit.config.ts`）。`npm run test:e2e:webkit` | 手動：3件 |

### 関数の層のランダムウォーク

- `listPlayerActions(state)`（`src/domain/player-action.ts`）が、今の状態で画面が出す操作（押せるボタン・選択肢）を返す。画面が使うのと同じ判定の関数だけで作る。画面に残っていた判定（対決の結果の出口、エピローグ・出発・待機の可否、証拠の数と選び直し、観察画像の手がかりと手がかり帳で読める資料、道中交流の終わり方）は関数に移し、画面もそれを呼ぶ。画面に操作を足す・押せる条件を変えるときは、判定を関数に置いて `listPlayerActions` にも足す（ずれると、探索が画面にない操作を試すか、画面にある操作を試さない。最初の実行で、手がかり帳の「3枚目の証拠は選べない」の判定が画面にしかないことが分かり、関数へ移した）。
- `playerActionChange(action, roll)` が、その操作を GameApp と同じ関数で状態の変化にし、`applyPlayerAction` で反映する。次の操作は種で決まる乱数で選ぶ（物語を進める操作を多めに、正答を約6割、観察へ戻る・待機などは少なめ）。
- 開始地点：公開中の各旅行編（単体テストの生成物にある見本の編を含む）のタイトル（`createGame` と到着の会話）と、2都市目以降の都市の始め（`cityStart`）。開始地点は種と回数で順に回る（種 s の r 回目は、開始地点の一覧で (s + r) を開始地点の数で割った余りの位置。0から数える）。固定の種は開始地点の数だけある（1から開始地点の数まで。`FIXED_SEEDS`）ので、どの開始地点も固定の種のどれか1つの最初の回になる。旅行編を公開する・都市を足すと開始地点とともに固定の種（歩み）が増え、ほかの開始地点の歩みが減ることはない。旅の終わり（`isJourneyComplete`：最後の都市をクリアし、そのエピローグを読み、次の都市がない）では多くの場合（8割）次の開始地点へ移り、残りはまだ始められるデートのために留まる。1,200手でも次へ移る。
- 毎手の確認：
  - 安全性：提示した操作は必ず状態を変える。ゲームの `saveGame`（`validateGameState` を含み、リビジョンが増えない保存を拒む）で保存でき、`loadGame` で読み戻すと同じ状態になる。APが0以上にある。一度記録した報酬IDは消えず、APは新しく記録した報酬IDの分だけ増え、その手で始めたデートの分だけ減り、場面の札の分だけ増減する（選択肢の `# ap:` と場面の `# on_done: ap`。対決の会話の選択肢と頭の `# on_done: ap` は、その対決の最初の遊びの分だけ。2026-11-18）（二重受給・二重消費・記録のない加算はここで見つかる）。
  - 活性：旅の終わりの前に、できる操作が0にならない（0なら詰み）。
  - 進行：まだクリアしていない都市のフィナーレにもう届かない状態（都市をクリアできなくなった状態）に入らないことを確かめる。`content:build` の進行の検査（`scripts/progression-check.ts`）と同じ関数を、今の状態からかける（失敗の理由は「the city can no longer be cleared」）。今のお金やAPでは、その都市のフィナーレにまだ要る本筋やデートを回れなくなった種は、到達の要約に都市ごとに出すだけで、合否にはしない（予算とAPはシナリオを書き終えた後のバランス調整で決めるため）。
- 歩み全体の確認（固定の種で、`DREAMSCAPE_WALK_SEEDS` を指定しないときだけ）：すべての種が最後の手まで歩く。どの開始地点も、そこから始めた回のどれかが開始地点の都市を出る（次の都市への出発。最後の都市なら旅の終わり）。歩みがその手で行ったことだけを数えて、公開中の全旅行編の全都市をクリアし、そのエピローグを読む（どれかの都市で先へ進む操作が欠けると、その都市から始めた回が都市を出られず失敗する。旅の終わりには、各旅行編の最後の都市から始めた回が届く）。乱数は種で決まるので、同じコードと生成物なら結果も同じになる（2026-11-09、インド編の交通を徒歩・オートリキシャ・地下鉄に切り替えた後の計測：どの最初の回も510手以内で開始地点の都市を出る（最も長いのはゴールデン・トライアングルのタイトルからの504手。見本の編は約150手）。旅の終わりにはミラノ3回、ゴールデン・トライアングル2回、見本の編2回届く。見本の編のない生成物（種4つ）ではミラノ2回、ゴールデン・トライアングル2回）。失敗すると、都市を出なかった開始地点か、クリア・エピローグに届かなかった都市を挙げる。`npm run test:walk` の要約でどこまで進んだかを見て、先へ進む操作が欠けていないかを調べる。旅行編が大きくなって1回（1,200手）では都市を出られなくなったときは、手数（`FIXED_STEPS`・`RESTART_STEPS`）を増やす。この確認はファイル内の先の歩みの結果を使う。`-t` で一部の歩み（テスト名は「seed <種> (from 「<開始地点>」)」）だけを選ぶと、名前の合わないこの確認は実行されず、名前が合えば「最後まで歩いていない種」として失敗する。
- 失敗の表示（確認の失敗も、開始地点の組み立て・操作の一覧・操作の適用・APの計算・保存領域の用意・保存と読み込みなどの関数が例外を出した場合も同じ）：理由、種、手数、開始地点、直前の25手、歩いた旅行編と、同じ歩みを繰り返すコマンド（`DREAMSCAPE_WALK_SEEDS=<種> DREAMSCAPE_WALK_STEPS=<手数> npm run test:walk`）。同じ種・同じコード・同じ生成物なら同じ歩みになる。開始地点の一覧は生成物にある旅行編で決まるので、`npm run test:walk`（先に見本の編を含めて生成する）で繰り返す。`npm run dev` の後（見本の編のない生成物）に `npx vitest` で直接動かすと、同じ種でも別の歩みになる。
- 到達の要約：歩みが自分で到達した内容を旅行編ごとに数え（到達した都市、クリアした都市、読んだエピローグ、終えた観光地、始めた対決・デート、始めた時点のクイズ（`moment quizzes started`。時点のクイズのある旅行編だけ。2026-11-18）、出会った道中交流、借りた乗り物、乗った乗り物（都市と乗り物ごと。保存された乗った回数 `travel.rideCounts` が増えた手））、一度も届かなかったIDを「never」として並べる（`artifacts/explore/journey-walk-coverage.txt` にも書く）。合否にはしない。乱数と手数で変わる目安で、ある回に届かなかったことは不具合を意味しない。種を変えても「never」に残り続けるものは、通常の遊び方では届かない内容の候補になる。2026-11-13 のミラノ編の改稿で、ミラノの道中交流はどれも、どの順に観光地を回っても起こる時点に置き直した（観察の後・本筋の後・同じ場所のデートの後・フィナーレの前）。`milano_darsena_tino` だけは、城を先にまわってティノにピックなしで会い、後でノラのピックをもらったときに起こるので、歩みの回によっては「never」に出る（不具合ではない）。各交流がいつ起こるかは、観光地の場所のファイル（`content/journeys/milano/stories/places/`）のその交流の knot の前のコメントに書いてある（JSONにはコメントを書けないため、カタログと入場ルールには書かない）。都市のクリア（都市フィナーレを終えること）・エピローグ・旅の終わりは、上の歩み全体の確認で合否に入る。それ以外の行（観光地・対決・デート・道中交流）は合否の条件ではない。`npm test` は成功したテストの出力を省くので、要約は `npm run test:walk`（`--silent=false` で出力を表示する）か長い実行の成果物で見る。
- 長い実行（手動）：`DREAMSCAPE_WALK_SEEDS`（コンマ区切りの種）と `DREAMSCAPE_WALK_STEPS`（種ごとの手数）で広げる（CIは実行番号から12個の種、4,000手）。

### モンキー

- 画面の押せる部品（`#main` の中。街歩きの待機・休むを含む。ダイアログが開いていればその中）から、種付きの乱数で1つを選んで押し続ける。写真札の列の、読み上げ・キー用の見えない「行く」「待つ」「休む」（指では札を上へはじく）も選び、Enterで押す。誤検出と取り返しのつかない操作を避けるため、次は押さない（`monkey.spec.ts` の除外）：「消去」を含む部品、Debugを離れる「通常プレイに戻る」「場面の選択へ戻る」、旅行編の選択欄、リンク（外部の出典）、文字の入力欄。ほかの部品に覆われて押しても届かない部品（中心の位置で別の要素に当たるもの。例：会話ウィンドウを隠している間の、全画面の「会話を表示」の下）も選ばない。画面上部の≡メニュー（セーブ・ロード・ノート・ゲームの設定など）は範囲の外にある。
- 開始地点（テスト3件）：新しい旅（タイトルから。旅行編は種で選ぶ）、都市の途中の通常セーブ（`cityMidway` で作り `placeSave` で置く。道2）、Debugの場面（[URLの例](#urlの例)のうち、ゲームの状態を持つ場面を開くもの（`debugSessionExampleUrls`）から種で選ぶ。道3。終わりに通常の保存領域が始めと同じことも確かめる）。制作中の都市の地図・交通の確認（`scene=map`）は、Debugの場面（`debug-session`）も読み取り口の状態も持たず、押す前に失敗するので除く。モンキーの開始地点がちょうど「場面を開く例」であることは `src/dev/debug-state.test.ts` が毎回確かめる。
- 確認：共通のエラー検出（コンソールエラー・未処理の例外・画像の欠落。未処理の例外はその場で止める）。押すたびに、通常のセーブ（`localStorage`）かDebugの読み取り口の状態が `validateGameState` を通り、APが0以上で、リビジョンが戻らないこと。5秒待っても押せる部品がなければ詰み（旅の終わりは除く）。40回ごとに再読み込みし、通常のセーブが変わらないこと（読み込み直した後は、遊び手と同じくタイトルで旅行編を選んで再開する）。200回ごとに開始地点からやり直す。
- 恋愛の抽選（`crypto.getRandomValues`）は、テスト側の `addInitScript` で種付きの値に差し替える（ゲームのコードは変えない）。押す部品と抽選が種で決まるので同じ流れをたどりやすいが、描画の速さで押せる部品の一覧が変わることがあり、再現は完全ではない。
- 失敗したら（開始地点が開けない・再読み込みの後に戻らない・押した後に落ち着かない・終わりの保存領域の確認の場合も同じ形で失敗する。共通のエラー検出の失敗にも同じコマンドが付く）：表示された `MONKEY_SEED`・`MONKEY_SECONDS` と開始地点の名前で `MONKEY_SEED=<種> MONKEY_SECONDS=<秒数> npm run test:e2e:explore -- -g "<開始地点の名前>"` を実行する（CIは開始地点ごとに55秒、手元の既定は40秒なので、秒数を合わせないとCIで後半に見つかった失敗まで届かない）。Playwright のテストの時間切れ（秒数＋120秒）はこの形の失敗にならないので、テストの初めに出力される行（`monkey from <開始地点の名前>: MONKEY_SEED=… (start point …), MONKEY_SECONDS=…`）か注釈 `reproduce` の種と秒数で、同じコマンドを実行する。直前30回の押下が `monkey-trace.txt` として添付され、トレースとスクリーンショットも残る（CIでは成果物 `e2e-explore-monkey-<番号>`）。
- 誤検出の扱い：ゲームとして正しい動き（意図した確認ダイアログ、長い演出など）を失敗と判定した場合は、ゲームを変えずに除外の一覧か待ち方（`ops.settled` の印（`data-answer-settling`・`data-tap-settling`・`data-tap-hold`・`travel-transition`）が消えるのを待つ）を直し、理由を注記する。合否の基準は緩めない。本当の不具合はゲームを直す（最初の実行で、地図の拡大・縮小ボタンの直後に行き先を選ぶと Leaflet が未処理の例外を出すことが分かり、`PlaceMap` を直した）。

### WebKit

- `playwright.webkit.config.ts` の `mobile-webkit`（`devices["iPhone 13"]` の WebKit）が `@smoke` のテスト（`boot`・`play`・`dialog-backdrop`）だけを開発サーバーで実行する。Web Locks・CSS の `:has()`・Leaflet など、ブラウザによって差が出やすい機能の確認にあたる。Linux の WebKit は実機の Safari と同じではないため、公開前の実機確認は残す。
- WebKit を使うのはこの設定だけで、`npm run test:e2e`・ほかの段・PRの確認は WebKit を必要としない。CI では `e2e-explore.yml` だけが WebKit を入れる。手元に WebKit がない場合は、同じ3件を Chromium で確かめる（`npx playwright test --grep @smoke`）。

## Debug起動URL

`npm run dev` で開いたページのURLに `?debug` だけを付けると、Debugの「場面の確認」（場面を選ぶ画面）が開く。項目を足すと、場面の確認を通らずにその場面を直接開く。公開版（本番ビルド）でも、旅を始めた後の上の帯の≡メニュー→「ゲームの設定」→「Debugモード」でパスワード `adminmode` を入れてDebugモードをオンにした端末では、同じURLとゲームの設定の「場面の確認を開く」で開ける（オフの間は通常のタイトルが開く。開発サーバーでは常に開く）。**このパスワードは秘密ではない**（ユーザーの判断。見られても構わず、誤ってオンにしないための確認にすぎない。[docs/02](02_TECH_ARCHITECTURE.md) の「Debugモード」）。見本の編の場面は `npm run dev:sample` で開く。URLの形式は開発用で、変えるときに互換は保証しない。読み取りとURLの組み立ては `src/dev/debug-query.ts`（ゲームのデータを読まない純粋な関数。PlaywrightなどNodeからも使える）、データとの照合は `src/dev/debug-state.ts` の `resolveDebugLaunch` が行う。

| 項目 | 値 | 省略したとき |
| --- | --- | --- |
| `city` | 都市ID | 既定の旅行編の最初の都市（ミラノ） |
| `scene` | `tourism`（観光・場所）、`battle`（クイズ。通常のクイズ・推理クイズB/C・都市フィナーレ）、`encounter`（人物との交流）、`date`（デート）、`epilogue`（都市のエピローグ）、`tour`（ツアー。都市の始めに予約した状態。`step` で見学の途中）、`free`（街歩き。地図の画面を、地点・日・時刻を決めて開く）、`hotel`（宿の場面。`# at: hotel` の場面を「休む」で開く）、`map`（制作中の都市の地図・交通） | 省略できない（`?debug` だけなら場面の確認） |
| `target` | 対象のID。場面の確認の「対象」の括弧内のID（エピローグは都市フィナーレのエピソードID。`scene=free` は街歩きを始める地点のID。`scene=hotel` は場面のID） | その場面の一覧の最初（`scene=free` は宿） |
| `progress` | `completed`（都市クリア後）、`initial`（旅の開始時） | `completed`（`scene=tour` は `initial`。ツアーは都市クリアの前に予約するので、`completed` は断る） |
| `step` | `scene=tour` だけ。ツアーの見学の行程のID（例：`visit`）。予約した翌朝からその行程の訪問が開くところまで本物の関数で進める（その前の区間の場面と語りは最初の選択肢で流す） | 予約しただけの状態 |
| `without` | `scene=date` だけ。品物IDを `,` で区切る。Debugの状態で持っている品物を、持たずにデートを始める（物語が `cond("item <ID> held")` で分かれる所の、持っていない側。Debugの「ミニゲームの見本」の「Debugで開く」が、その側でしか届かない使い所に付ける。持っていない品物を書くと断る） | Debugの状態のまま（都市クリア後は、その都市までに手に入る品物を持つ） |
| `before` | `scene=date` だけ。その都市のエピソードID（フィナーレを除く）。そのエピソードを終える前にデートを開く：都市の始めから、ほかのエピソードを順に1つずつ終え、デートが始められる所で始める（`progress` は読まない。物語が `cond("episode <ID>")` で分かれる所の、まだ終えていない側。「ミニゲームの見本」の「Debugで開く」が、その側でしか届かない使い所に付ける） | 都市クリア後なら全てのエピソードを終えた状態 |
| `ap` | 0〜12の整数 | 12 |
| `affection`・`trust`・`spark` | -20〜20の整数（親しさ・信頼・恋愛の意識） | 0 |
| `stage` | どの場面でも（`map` を除く）。恋の段階（`romanceStage`）1〜4の整数。場面を始める前の状態をその段階にする（低くもできる。関係の値は変えない）。例：`stage=2` でインド編の屋上の告白（段階2から）を選べるようにする | 旅の進行のまま（Debugの状態はふつう1） |
| `roll` | `positive`（成功寄り、抽選値0）、`negative`（失敗寄り、抽選値9999）。デートと交流の反応に使う | `positive` |
| `time` | どの場面でも（`map` を除く）。時刻 `09:00`〜`21:00`（例：`19:00`。夜は18:00から）。`scene=free` は街歩きの時刻（`21:00` は一日の終わりで、遊びと同じく夜の画面か宿で休むに進む）。ほかの場面は、宿でその時刻にしてから場面を開く（場面の中の `cond("time night")` の夜の側を見る。2026-11-16）。`scene=hotel` は休む時刻（夜にすると、その夜の場面が先に流れる） | 旅の進行のまま（多くは9:00） |
| `day` | どの場面でも（`map` を除く）。その都市の滞在の何日目か（1〜30）。旅行編の暦（曜日）も一緒に動く | 旅の進行のまま |
| `episodes` | どの場面でも（`map` を除く）。旅の進行が「旅の開始時」（`progress=initial`）のときだけ（`before` と一緒なら進行は読まない）。その都市のエピソードID（フィナーレとツアー専用の地点のものを除く）を `,` で区切る。場面を始める前に、そのエピソードを都市の順に、遊びと同じ決まり（案内は飛ばし、クイズは正解、選択肢は最初に選べるもの、後の場面も流す）で終える（2026-11-25のユーザーの依頼「〇〇のエピソードを終えた状態を得る」）。エピソードで得るフラグ・品物・時刻の進みは残り、AP・関係の値・`flags`・`clues`・時刻・段階はその後に入る。例：`city=delhi&scene=date&target=gt_delhi_date_india_gate&progress=initial&episodes=gt_delhi_main_red_fort` で、`# when: episodes delhi >= 1` のデートを旅の始めに近い状態で開く。フィナーレ（「都市クリア後」で開く）、ほかの都市のエピソード、都市クリア後の進行は理由を出して断る | なし |
| `flags` | どの場面でも（`map` を除く）。その旅行編のフラグIDを `,` で区切る。場面を始める前の状態で得たことにする（旅の進行で得ているフラグは残る）。ほかの旅行編のフラグや登録のないIDは断る | 旅の進行のまま |
| `clues` | どの場面でも（`map` を除く）。その旅行編の、場面が `# clue:`・`# on_done: clue` で渡す手がかりのIDを `,` で区切る。場面を始める前の状態で手がかり帳に記録したことにする（会話で聞いたことにする。2026-11-18）。観察で見つける手がかり（「場面が渡す手がかりではありません。観察で見つけてください」）、ほかの旅行編の手がかり、登録のないIDは理由を出して断る。例：`scene=epilogue&clues=…` で、手がかりを `# when:` に読む時点のクイズを流す | 旅の進行のまま |
| `met` | どの場面でも（`map` を除く）。その旅行編の人のIDを `,` で区切る（旅行編の都市の `progression/story.json` の `people` のID。場面の `# person:` にまだ名前のない人も選べる。名前のある人物のいないクイズの相手は `quiz:<クイズのID>`。2026-11-27）。場面を始める前の状態で出会ったことにする（旅の記録・SNSの「出会った人」と条件の `met` に入る。会った日と場所は場面を始める日時・場所、街歩きはその地点）。ほかの旅行編の人と登録のないIDは理由を出して断る | 旅の進行のまま |
| `shot` | どの場面でも（`map` を除く）。`1` だけ。撮影の形（下の「撮影の形」）でそのページを開く。端末には保存しない | この端末の撮影の形の設定のまま（ふつうはオフ） |
| `data` | `fixture`（仮の場面） | 都市データ |

- 場面は本物のゲーム関数で作る（[テストの3つの道](#テストの3つの道)の部品）。「都市クリア後」は、その都市までの都市を実際の規則でクリアし、旅行編の進み方どおりに出発した状態（エピローグの後に次の都市へ進む旅行編は、エピローグも読んだ状態）。そのうえで場面の地点に移り、AP・関係値をURLの値にする。都市のエピローグはそのまま読み進められ、次の都市がある旅行編では到着まで続く。
- `data=fixture`（仮の場面）は、準備中の旅行編の都市に、実在する1都市を役割ごとに複製した試験データを入れる。元にする都市は `npm run dev` ではミラノ、`npm run dev:sample` では見本の街（データから自動で選ぶ。[docs/02](02_TECH_ARCHITECTURE.md) の「Debugの「仮の場面」」）。元の都市にない場面（例：ミラノ編がない構成での特殊戦B・C、道中交流）は作られず、場面の確認に注記され、場面の一覧では「（この都市にはありません）」と表示される。そのURLは「…には「人物との交流」の場面がありません。」のように表示する。
- 人物との交流（`scene=encounter`）は、遊びと同じ時点で始める。観察の後の交流は、その観光地の観察を開いて（初めての訪問なら観光案内を最初の選択肢で読む）始め、終わるとその観察の画面に戻る（同じ観察で出会える交流が続くこともある）。本筋の前・後の交流は、その観光地への出発・バトルの結果から始め、終わると次の画面（案内・観察・街歩きなど）へ進む。
- Debugの場面は、その都市までを、到着・バトル・フィナーレ（エピローグの後に次の都市へ進む旅行編はエピローグも。観光の案内は最初の選択肢で読む）に沿って本物の関数で遊んだ状態から始まる（`cityStart`）。到着・バトルなどがくれる品物（例：インド編のデリーの到着でもらう「カムラの段ボールのメモ」）は持っているが、デート・差し込み・観光の案内・道中交流でしかもらえない品物は持たないことがある（Debugは場面の前に交流やデートを進めず、前の都市の案内も読まない）。観察の後の交流は、同じ観察でその前に流れる場面を最初の選択肢で流してから始まり（ミラノの「券を一枚」は「回らない願掛け」の後）、本筋の後の交流は、その前の場面と本筋を流してから始まる（条件を観察の場面が満たすときは観察の場面も。ミラノの「リナの紋章室」。開く時刻の遅い場所では、開くまで待つ）。それでも手に入らない品物がどの選択肢にも要る、観察の後の道中交流は、対象の一覧で選べず「（品物「…」が必要なため開けません）」のように理由を表示し、そのURLも同じ理由で開かない（`src/dev/debug-state.ts` の `debugTargets`。`debug-state.test.ts` が、一覧で選べる対象はすべて開き、選べない対象はゲームの規則でも始まらないことを確かめる）。「観光地の時点」（`scene=occasion`、場面から始める）の `prep=` は同じ都市の場面だけを流す。`from=` の場面が前の都市の、本筋の外でしかもらえない品物を要るときは、始まらなかった理由に「デリーの品物 gt_delhi_family_photo を持っていることが要ります」（デートの後の差し込みでもらう写真）のように出して止まり、`prep=` にほかの都市の場面を書いたときも、その都市の名前を出して止まる（`tests/journeys/sample_trip/occasion.test.ts`）。
- ツアー専用の地点（インド編のファテープル・シークリー）の観光・バトル・交流・時点は、場面の確認で「ツアーの場面（scene=tour）から開けます」と灰色になり、URLでも同じ理由で断る。ツアー（`scene=tour`）は都市の始めにその都市のツアーを最初に予約できる販売（宿の窓口が先）で予約した状態を開き、`step=<見学の行程>` ではその翌朝、行程の見学の訪問が開いたところ（初めての訪問なら観光案内）を開く。
- 誤った項目名・値、データにない都市・対象、その進行では開けない場面（例：旅の開始時のデート、品物が必要な交流）は、理由（`role="alert"`）と場面の確認へのリンク（「場面の確認へ」）を表示する。選んだ進行で交流の入場の条件（`when`）やデートの条件（`when`・`until`）が満たされないときは、その理由に満たしていない部品も並ぶ（例：「入場の条件を満たしていません：エピソード「無人の広場、一名追加」を終えた」。`src/dev/condition-explain.ts`。Debugだけの説明で、ゲームの画面は条件の理由を出さない）。
- フラグと街歩きの日時（2026-11-15のユーザーの依頼「デバッグモードで、〜〜のフラグを得たことにするボタンの追加・自由時間を指定する」）と恋の段階（2026-11-16のユーザーの判断：Debugから始めた状態は段階2に届かず、インド編の屋上の告白（段階2から）が夜でも選べないため）。規則は `src/dev/debug-edits.ts`、画面は `src/dev/DebugStateTools.tsx`、単体テストは `debug-edits.test.ts`、E2Eは `debug-tools.spec.ts`：
  - 場面の確認の「フラグを得たことにする」（たたんだ欄。選んでいる数が見出しに出る）に、都市の旅行編のフラグ（`progression/story.json` の `flags`）が、その説明（`noteJa`）とIDで、フラグを立てる・読む場面のある都市ごとに旅行編の都市の順に並ぶ（どの場面も使っていないフラグは、どの旅行編でも最後の「どの場面も使っていないフラグ」に並ぶ）。チェックしたフラグは場面を始める前の状態に入り、URLの `flags=` になる。旅の進行ですでに得ているフラグはここでは外せない（開いた後に上の帯の「フラグ・時刻・段階・人」で外す）。
  - 場面の確認の場面「街歩き（地図）」（`scene=free`）は、選んだ地点（既定は宿）で、選んだ旅の進行の街歩きを開く。「街歩きの日時」で朝（9:00）・昼（12:00）・夕方（17:00）・夜（19:00）を押すか、時刻と日を入れる（空欄は旅の進行のまま）。
  - 場面の確認の「恋の段階」（関係の値の下）で、どの場面も、始める前の状態を段階1〜4にできる（既定は「旅の進行のまま」。選ぶとURLの `stage=` になる）。プレイヤーには見せない値で、Debugだけの操作。
  - 場面の確認の「エピソードを終えたことにする」（たたんだ欄。フラグの欄の上。旅の進行が「旅の開始時」のときだけ出る。2026-11-25）に、その都市のエピソード（フィナーレとツアー専用の地点のものを除く）が観光地の名前とIDで並ぶ。チェックしたエピソードは場面を始める前に遊びと同じ決まりで終え、URLの `episodes=` になる（`src/dev/debug-edits.ts` の `debugEpisodes`・`withDebugEpisodes`）。都市を変える・進行を「都市クリア後」にすると選択は外れる。上の帯の「フラグ・時刻・段階・人」では変えない。
  - 場面の確認の「手がかりを得たことにする」（たたんだ欄。フラグの欄の下。2026-11-18）に、都市の旅行編の手がかりのうち、場面が会話で渡すもの（`# clue:`・`# on_done: clue`）が、手がかり帳の題とIDで、渡す場面のある都市ごとに並ぶ（そうした手がかりのない旅行編では欄が出ない）。チェックした手がかりは場面を始める前の状態に入り、URLの `clues=` になる。判定は保存の検査と同じ `clueRecordAllowed`（`src/dev/debug-edits.ts` の `debugClueGroups`・`checkDebugClues`）。上の帯の「フラグ・時刻・段階・人」では変えない。
  - 場面の確認の「出会ったことにする」（たたんだ欄。手がかりの欄の下。2026-11-27のユーザーの依頼「デバッグモードで、出会った人を設定したい」）に、都市の旅行編の人（旅行編の都市の `people` の全員（場面の `# person:` にまだ名前がなく、遊びでは出会わない人も）と、クイズの相手。`met-people.ts` の `meetableEntries`）が、名前とIDで都市ごとに並ぶ。チェックした人は場面を始める前の状態で出会ったことになり、URLの `met=` になる。上の帯の「フラグ・時刻・段階・人」でも、チェックで付け外しできる（遊びで出会った人は「（遊びで出会った）」と付いて外せない）。Debugが出会ったことにした人はセーブの `debugMetIds`（Debugだけが書く）に入り、旅の記録・SNSの「出会った人」（`metPeople`）と条件の `met` がそれも読む。会った日と場所（`metTimes`）は、そのときの日時・場所で残し、外すと消える（規則は `src/dev/debug-edits.ts` の `debugPersonGroups`・`withDebugMet`・`setDebugMet`）。
  - 場面を開いている間、上の帯の「フラグ・時刻・段階・人」で、Debugのゲーム（メモリの中だけ）のフラグと出会った人をチェックで付け外しし、街歩きの時刻を朝・昼・夕方・夜か日と時刻（「この日時にする」）で、恋の段階を1〜4のボタンで変えられる。どれもすぐにゲームに入り（≡メニューの「移動画面に戻る（Debug）」の戻しと同じく、版を次の値にして保存する。上の帯の音や手応えは出ない）、次の操作からその状態で進む。**場面が開いていない間（街歩き・一日の終わり）だけ変えられる**：会話・クイズ・デート・宿の場面・ツアーの間は、保存している場面の位置・場面の条件・時間枠と食い違うため、理由（「場面の途中なので変えられません。…」）を出して欄を押せなくする（フラグと恋の段階の今の状態は見える）。
  - 恋の段階の決まり：選んだ段階をそのまま入れ、ほかは何も変えない（関係の値も変えない。遊びでは段階は下がらないが、Debugでは下げられる）。遊びの規則（`evaluateProgression`）も変えないので、関係の値と終えたデートの数がもっと上の段階に届いていると、次に関係の値が動いたとき（選択・場面の終わりの関係の札）か、デートを終えたときに、遊びと同じくその段階まで上がる。そのことは段階の欄の下に短い注で出す（どちらの画面でも。場面の確認では段階を選んでいる間だけ）。一度地図に出たデート（告白など）は出たことが記録に残るが、始められるかは今の段階で決まる（遊びと同じ）。
  - 時刻の決まり：9:00〜21:00（21:00は一日の終わりで、遊びと同じく夜の画面か宿で休むに進む）。前の時刻にも戻せる。帰りの交通費の確保（`returnReserve`）は、今いる地点からその時刻に間に合う一番安い帰り方にし直し（待つと同じ）、間に合う帰り方がない・予算が足りないときは理由を出して断る（宿では断らない）。日を変えると旅行編の暦（曜日）も動き、今日の行き先と見出し（夜の地図とあらすじ）は空から始まる。ツアーを予約している間は日を変えない（翌朝に出発するため。時刻は変えられる）。ツアーの最中は場面が開いているので変えられない。結果は保存の検査（`validateGameState`）を通した状態だけ。
  - 上の帯は高さ56pxのまま、スマートフォンでは「フラグ・時刻・段階・人」（「フラグ・時刻・」「段階・人」）と「場面の選択へ戻る」が2行の44pxのボタンになる。
- 告白・宿の場面・撮影の形（2026-11-16。画面を撮るためにDebugのコードを一時的に書き換えたことが5回あったため。規則は `src/dev/scenario-builders.ts` の `startDateScene`・`startHotelInsertScene`、単体テストは `debug-state.test.ts`）：
  - 告白のデート：`scene=date` の対象に、都市の告白のデートも「（告白）」を付けて並ぶ。開くときは、告白に要るものをDebugが記録する：恋の段階をその告白の `minRomanceStage` まで上げ、告白が数える通常のデート（`minCompletedDates`）が足りなければ、その都市の通常のデートを、告白の物語が `cond("date …")` で読まないものから順に遊んだことにし（返事を待つ場面を開くときと同じ扱い。2026-11-16 のユーザー判断でこのまま）、`when` のうちDebugが満たせる部品（夜）を満たす。返事は関係の値だけで決まる（乱数は使わない）：`affection=8&trust=4&spark=4` で受け入れ、`affection=4&trust=2` で保留、既定の0で断る。
  - 宿の場面（`scene=hotel`）：その都市の `# at: hotel` の場面（休む前の夜・翌朝）を、場面の `when` のうちDebugが満たせる部品（フラグ・デート・夜など）を満たしてから「休む」で開く（その前に流れる場面は最初の選択肢で流す）。`time=19:00` で夜に休むと、遊びと同じく、その夜の場面が先に流れる（例：`flags=gt_delhi_player_sick&time=19:00` でデリーの翌朝を開くと、夜中の廊下の場面を見た後の朝になる）。満たせない部品（エピソードの数など）は、理由を出して断る。初めて出るときの形だけを開く（2回目からの分かれ道は遊んで進める）。
  - 撮影の形：Debugモードの間、ゲームの設定の「制作者向け」と場面の確認の「撮影の形（Debug）」で「Debugの表示を隠す」をオンにすると、遊びの画面にDebugの表示（関係の変化と場面の条件、鍵のかかった札、ミニゲームの「結果を選ぶ」、≡メニューの「移動画面に戻る（Debug）」、旅の図鑑の「未入手」、Debugのページの上の帯と「この時点の候補」）を出さず、通常の遊びと同じ見た目で撮れる。オフにすると、すぐにまた出る（関係の変化は、その場面の最後の変化が見える）。端末ごとの好みとして `dreamscape.debug-shot.v1`（オンは `on`、オフはキーなし。`src/app/debug-mode.ts`）に置き、セーブ・英語ノート・表示設定・Debugのメモリ上の保存とは別。Debugモードがオフの間は働かない。URLの `shot=1` はそのページだけオンにし（保存しない）、オンの間は、場面を開いているときのアドレス欄と「この場面のURL」に `&shot=1` が付く。上の帯も隠れるので、場面の選択へ戻るときはオフにする。画面は遅れて読み込む `src/app/DebugShotSetting.tsx`（タイトル画面で読み込むファイルには入らない。`scripts/dist-guard.ts` の目印）、E2Eは `debug-tools.spec.ts`。[URLの例](#urlの例)の「撮影の形」の行は、`npm run screens` の画面一覧にも帯なしで入る。
- 場面の確認では、AP・関係状態・恋の段階・旅の進行・デートの抽選値を決めて、成功寄りと失敗寄りの反応を出せる。背景・衣装・表情は、画面の中の「背景・人物・表情を確認」から素材のプレビューで切り替える。Debugの進行・学習の記録・設定はメモリの中だけにあり、通常の保存領域に触れない。「場面の選択へ戻る」・再読み込み・終了で一時の状態は捨てる。通常のゲームに戻るには「通常プレイに戻る」を選ぶ。
- 場面の確認の下の「この場面のURL」欄に、選んでいる設定のURLが出る。「この場面のURLをコピー」で写せる。自動でコピーできない環境（スマートフォンからPCの開発サーバーを `http://<IPアドレス>` で開いた場合など）では、欄のURLが選択されるので長押しなどで写す。場面を開いている間はアドレス欄も同じURLになり、再読み込みするとその場面を最初から開き直す（Debugの進行は残らない）。「場面の選択へ戻る」でアドレス欄は `?debug` に戻る。
- 場面の確認の「音と演出の見本を開く」で、すべての効果音・BGM（下げ方つき）・環境音・声を一つずつ鳴らし、天気・揺れ・時刻の色・品物の札・上の帯の手応え・「完」の判・写真の札・移動の演出・振動を、遊ばずにスマートフォンで確かめられる（[docs/02](02_TECH_ARCHITECTURE.md) の「Debugの「音と演出の見本」」。音の設定はその部屋だけのもの。iPhoneはWebから振動しない）。
- 場面の確認の「ミニゲームの見本を開く」（[13 ミニゲームの仕組み](13_MINIGAMES.md) 6.6）で、登録の全てのミニゲームの遊び方・結果（`# option:` のID）・札の引数・絵の枠・使っている場面（「Debugで開く」でその場面を開く）を一覧し、物語なしに、引数の例で、自分で・おまかせの各結果で・動きを減らして遊べる。保存・設定・英語ノートには書かない（部屋の中だけ）。Debugモードの間は、場面のミニゲームの開始のボタンの下に結果ごとのボタンも出る。
- 台詞の声の速さ：Debugモードの間（Debugのページでは常に）、≡メニュー→ゲームの設定と「音と演出の見本」の「声」で、声を0.75〜1.5倍にして合う速さを確かめられる（高さは変わらず、鳴っている声にもすぐ効き、自動送りは速さに応じて短く・長く待つ）。値はこの端末に残り（セーブ・英語ノート・表示設定とは別）、Debugモードがオフの間は1.00倍で鳴る（[docs/02](02_TECH_ARCHITECTURE.md) の「台詞の声の速さ」）。
- 開発用の読み取り口：開発サーバーでDebugの画面を開いている間だけ `window.__dreamscapeDebug` があり、`getState()`（Debugのゲームの最後に保存された状態）と `getScene()`（開いた場面の設定・URL・開始地点）を返す。どちらも複製を返し、Debugやゲームを変えられない。場面の確認では `null`。E2EがDebugの状態を確かめるために使う。本番ビルドには入らない（`DebugMode.tsx` が `import.meta.env.DEV` のときだけ付ける）。
- 本番では：Debug（場面の確認・起動URL・場面の組み立て部品・仮の場面）と素材のプレビューは、`src/main.tsx` の `React.lazy` から開いたときにだけ読み込む別のファイルとして入る。`?debug` は開発サーバーでは常に、本番ではDebugモードがオンの端末だけで開く（その式を `scripts/dist-guard.test.ts` が固定し、`boot.spec.ts` の本番の段が新しいブラウザで確かめる）。テスト用の読み取り口・テスト用の仮データ・見本の編は入らない。`npm run build` の `dist/` の検査は、本番に入れないものの目印をどのファイルにも、Debugの目印をタイトル画面ですぐ読み込むファイルに許さない（[本番ビルドの検査](#本番ビルドの検査)）。`scripts/dist-guard.test.ts` は、本番のコードが `src/dev/` を `src/main.tsx` の2つの動的な `import` からしか読み込まないこと、`src/dev/` の本番に入るファイルが `tests/`・テスト用の仮データを読み込まないことも確かめる。Debugでの遊びは本番でも、通常のセーブ・英語ノート・表示設定を変えない（メモリの中だけ）。
- Debugモードがオンの間（Debugのページでは常に）、デートや道中交流で関係の値が変わる返答をすると、場面の上に「Debug」の印付きで各軸の増減と前後の値、反応と噛み合う確率（道中交流では反応だけ。今の道中交流には値の変わる返答がないので、交流では出ない）が出る（[docs/02](02_TECH_ARCHITECTURE.md) の「Debugモード」）。

### URLの例

開発サーバーのアドレス（例：`http://localhost:5173`）の後ろに付ける。下の一覧は `src/dev/debug-state.test.ts` が、どれも開けることを確かめている。

| 場面 | URL |
| --- | --- |
| ミラノの観光案内 | `/?debug&city=milano&scene=tourism&target=duomo_milano` |
| ミラノの通常戦 | `/?debug&city=milano&scene=battle&target=milano_duomo_01` |
| ミラノの特殊戦B（矛盾追及） | `/?debug&city=milano&scene=battle&target=milano_la_scala_b01` |
| ミラノの特殊戦C（証拠連結） | `/?debug&city=milano&scene=battle&target=milano_brera_c01` |
| ミラノの都市フィナーレ | `/?debug&city=milano&scene=battle&target=milano_city_boss_01` |
| ミラノの道中交流 | `/?debug&city=milano&scene=encounter&target=galleria_fortune` |
| デート（成功寄り） | `/?debug&city=milano&scene=date&target=milano_brera_date_01&roll=positive` |
| デート（失敗寄り・AP2） | `/?debug&city=milano&scene=date&target=milano_brera_date_01&ap=2&roll=negative` |
| ミラノのエピローグ | `/?debug&city=milano&scene=epilogue&target=milano_finale` |
| デリー：旅の開始時の通常戦 | `/?debug&city=delhi&scene=battle&target=gt_delhi_main_red_fort_battle&progress=initial` |
| デリーのエピローグからアーグラの到着へ | `/?debug&city=delhi&scene=epilogue&target=gt_delhi_finale` |
| ジャイプルのデート | `/?debug&city=jaipur&scene=date&target=gt_jaipur_date_jal_mahal&roll=negative` |
| ミラノの夜の街歩き（夜だけのデートが始められる） | `/?debug&city=milano&scene=free&time=19:00` |
| デリーの街歩き（フラグを得た状態。休むと翌朝の宿の場面） | `/?debug&city=delhi&scene=free&progress=initial&flags=gt_delhi_golgappa_sick` |
| 制作中の都市の地図・交通 | `/?debug&city=samarkand&scene=map` |
| 制作中の都市の地図・交通（借りる乗り物） | `/?debug&city=luang_prabang&scene=map` |
| 仮の場面（準備中の旅行編の都市） | `/?debug&data=fixture&city=tashkent&scene=battle&target=tashkent_special_b` |
| アーグラのツアー（予約中） | `/?debug&city=agra&scene=tour&target=gt_agra_tour_fatehpur_sikri` |
| アーグラのツアー（見学の途中） | `/?debug&city=agra&scene=tour&target=gt_agra_tour_fatehpur_sikri&step=visit` |
| アーグラの告白のデート（受け入れられる値。撮影の形） | `/?debug&city=agra&scene=date&target=gt_agra_date_confession&affection=8&trust=4&spark=4&shot=1` |
| デリーの夜のデート（時刻で分かれる書き出し。撮影の形） | `/?debug&city=delhi&scene=date&target=gt_delhi_date_chandni_chowk&time=19:00&shot=1` |
| デリーの宿の翌朝（お腹を壊した朝。撮影の形） | `/?debug&city=delhi&scene=hotel&target=gt_delhi_hotel_sick_morning&shot=1` |
| 見本の編の特殊戦B（`npm run dev:sample`） | `/?debug&city=mihon&scene=battle&target=smp_mihon_special_b_market` |
| 見本の編の特殊戦C（`npm run dev:sample`） | `/?debug&city=mihon&scene=battle&target=smp_mihon_special_c_library` |
| 見本の編の道中交流（`npm run dev:sample`） | `/?debug&city=mihon&scene=encounter&target=smp_mihon_bookmark_stall&progress=initial` |

### 人が画面を確かめるときの使い方

- UIを変えたら、変えた画面に当たる場面を上の一覧から選ぶか、場面の確認で選んで「この場面のURLをコピー」で写し、ブラウザの端末表示やスマートフォンで開く。`npm run dev` は同じネットワークの端末からも開ける（`http://<PCのIPアドレス>:<表示されたポート>/?debug&…`）。320・360・390px程度の幅で、[UIレビュー](../UI_REVIEW_CHECKLIST.md) に沿って確かめる。
- 成功寄りと失敗寄りの反応、AP不足など、値だけを変えたURLを並べて比べられる。
- 確かめたURLを作業報告やPRに書くと、レビューする人が同じ場面をすぐ開ける。
- Debug起動での確認は、場面の見た目と操作の確認に限る。保存・再読み込みからの再開や別タブの確認は、通常の操作（道1）で行う。
- 主要な画面をまとめて見るときは `npm run screens` の画面一覧を使う（[人が画面を確かめる](#人が画面を確かめる)）。

## 人が画面を確かめる

見た目・操作感・実機での確認は、CIの合否とは別に人が並行して行う。CIの合否を待つ必要はなく、CIの通過は目視確認の代わりにならない（逆に、目視の結果でE2Eの期待値を決めない）。

- `npm run screens`：主要な画面を320pxと390pxの幅で撮り、画面一覧 `artifacts/screens/index.html`（Git管理外）にまとめる。撮るのは、タイトルから通常の操作で開く画面（タイトル、旅の始まりの行き先、移動手段の選択（路面電車の路線つき）、≡メニューを開いた状態、ゲームの設定、ゲームの設定のDebugモード（違うパスワードを入れた後）、古い保存データの整理（旧版のセーブ・バックアップ・以前のミラノ編の英語ノートを置いて開く）とその確認（ミラノ編のバックアップを選ぶ）、観光案内、バトルの会話、会話の窓を隠した状態、クイズの問題・回答後の解説・結果と報酬、デート（行き先と訪問先の写真）、英語ノート。`tests/screens/screens.spec.ts`）と、[URLの例](#urlの例)のDebug起動URL（見本の編の行を除く）で開く画面、Debugのデートで返答した後の関係の変化の表示。E2Eと同じく外部通信を遮断し、演出を短くして撮る（地図のタイルとWebフォントは写らない）。約2分50秒（4コア・2ワーカー、64枚。2026-11-09）。開発サーバー（4173番）が起動していれば使い、なければ起動する。借りる乗り物の画面（「乗り物を借りる」の確認と「…を借りています」の行）は撮らない。公開中の旅行編に借りる乗り物がなく、借りる乗り物のある見本の編は開発サーバーの生成物に入らない（見本を含めて生成すると、同じ生成物を使う開発サーバーの内容が変わる）ため。操作と表示は見本の編の段のE2E（`sample-journey.spec.ts`）が確かめ、制作中のルアンパパーン編の貸し自転車は上のDebug起動URL（地図・交通の試作）で見られる。
- 前の一覧と比べる：前回の `artifacts/screens/` を別の場所へ写しておき、`npm run screens -- --previous <そのフォルダ>` とする。場面と幅ごとに「新規」「変更あり（変わった点の割合）」「ごく小さな差（0.1%未満。点線の位置などの描画の揺れ）」「変更なし」（画像のバイト列が同じ）を付け、変わった場面を一覧の最初に挙げる。合否の判定ではなく、見る場面を絞るための目印。
- CI：`e2e.yml` を手動で実行すると、「Screens for review (320 and 390 px)」が同じ一覧を作り、成果物 `screens` として14日間残す（失敗してもチェックを失敗にしない）。ダウンロードして展開し、`index.html` を開く。前の実行と比べるときは、その成果物を展開したフォルダを `--previous` に渡して手元で作り直す。
- 撮る画面を足すときは、通常の操作なら `tests/screens/screens.spec.ts`、Debugで開く場面なら[URLの例](#urlの例)の表に足す（`src/dev/debug-state.test.ts` が表のURLがどれも開けることを確かめる）。Playwrightの設定は `playwright.screens.config.ts`（`npm run screens -- --config <ファイル>` で差し替えられる）。
- これまでに、会話・選択肢・クイズの画面を、PlaywrightのChromiumで360×780、430×932、1280×800、横向き780×360の大きさで確かめた（今の自動のE2Eは主な機能の動作に絞り、画面の幅ごとの表示は実画面で確かめる）。長い英文や対訳は縦にスクロールして読める。実機のSafariではまだ確かめていない。
- 撮った一覧で見るのは配置・切れ・重なりまで。フォーカスの移動、ダイアログの復帰、文字送り、長押し、実機のSafariでの表示は実画面で試す（[Debug起動URL](#人が画面を確かめるときの使い方)で場面へ直接入れる）。

### 場面ごとの確認

一覧の各場面は、[UIレビュー](../UI_REVIEW_CHECKLIST.md)の共通の項目（目的・状態・主操作・無効な操作の理由・スマートフォン幅）に加えて、次の点を見る。320pxでは一覧・本文の最後まで、390pxでは配置の釣り合いを見る。

| 場面 | 主に見るところ |
| --- | --- |
| タイトル画面 | 旅行編の名前が切れずに読めるか、タイトルの絵と見出しの重なり、「旅をはじめる」が主操作として分かるか、準備中の旅行編の案内 |
| 旅の始まりの行き先（写真札の画面） | 現在地・日時・予算・APが読めるか、写真札の列（左端の「待機」、場所ごとの札、ツアーのある街では「ツアー」、右端の「ホテルに戻る」）の名前と印（現在地・おすすめ・訪問済み）が切れずに読めるか、選んだ札の下のカード（紹介・できること・AP・時間と入場料・行き方）を最後まで読めるか。新しい行き先が加わったときに分かるか。320×568で札の列とカードの主な操作に届くか |
| 移動手段の選択 | 選んだ札の下のカードで行き方のボタンが押しやすく、行けない行き方は灰色で理由が1行出るか。札を上へはじく合図が見え、上へはじいたときだけ出発し、横に送ったときは出発しないか。大きな地図の印を1回押すと選ぶだけで出発しないか |
| ≡メニューを開いた状態 | 「セーブ・ロード」「旅の記録」「ノート」「画面の出典」「ゲームの設定」が≡メニューのすぐ下に並び、上の帯や行き先と重ならず押しやすいか |
| ゲームの設定 | 各設定の意味と現在の値、「日本語のみ」の間の英語の1行、閉じる操作の位置 |
| セーブ・ロード | 枠の名前と状態、自動保存、保存データの消去が何を消すかの説明、オフライン・古い保存データ・旅行編の入口 |
| ゲームの設定のDebugモード（パスワード） | 何が変わるかの説明、空の欄では「オンにする」を押せないこと、違うパスワードの知らせ（色だけに頼らない文）とフォーカス、画面のキーボードが出ても欄と「オンにする」に届くか、オンのときの「場面の確認を開く」と「オフにする」の区別、どの操作も44px以上か |
| 観光案内 | 台詞と立ち絵・背景の重なり、話し手の名前、送りと「閉じる」の区別、上の帯が現在地と時刻・≡メニューだけで、選択肢のときに予算とAP・所持アイテム・「手がかり帳」が出ても台詞と選択肢が動かないか |
| バトルの会話 | 上の帯（会話の間は現在地と時刻・≡メニューだけ。選択肢・問題・推理では予算とAP・所持アイテム、会話の選択肢では「手がかり帳」も）、会話の窓の頭（名前札と「隠す」「ログ」「高速送り」。長い名前は操作の手前で折り返す）、▼の位置 |
| 会話の窓を隠した状態 | 会話を表示する目の印が押せる形で下に見え、上の帯が残るか |
| デート（行き先と訪問先の写真） | 訪問先の写真の説明とリンクが上の帯の下で立ち絵の顔と会話の窓を隠さないか |
| クイズの問題・回答後の解説 | 会話の窓の問いと、窓の上の選択肢と訳の切り替えが読めるか、選択肢の行の押しやすさと誤タップのしにくさ、選択肢の正誤の印・正しい答え・窓の解説の示し方、長い解説でも印の付いた選択肢が見えたままか |
| バトルの結果と報酬 | 結果（何問正解・獲得AP・所持AP）、次の操作（街歩きへ・次の観光地・振り返り）の優先度 |
| 英語ノート | 回答した問題の選び方、訳の開閉、復習の登録の状態が分かるか |
| 特殊戦B・C（Debug） | 主張・選んだ証拠の枚数・提出できるかが分かるか、手がかり帳との行き来 |
| 道中交流（Debug） | 英語の3択と訳、品物を受け取ったことが分かるか、終わった後に次の画面（観察・案内・街歩きなど）へ正しく進むか |
| 本筋の場面で品物を受け取ったとき（到着・バトル・エピローグの `# on_done: item`。例：インド編のデリーの到着の「カムラの段ボールのメモ」） | 場面が終わった後、上の帯の所持品のアイコンと数が増えて、品物を受け取ったことが分かるか。前の都市から持ち歩く品物（`"carry": "journey"`）は次の都市でも所持品にあり（どの都市から持ってきたかは出さない）、品物と品物の間に薄い区切り線があって、説明の続きか次の品物かが分かり、320pxと390pxで切れずに収まるか |
| デート（Debug、成功寄り・失敗寄り） | 選択肢の押しやすさ、反応の違いが会話で伝わるか、APの表示 |
| Debugの関係の変化（デートの返答の後） | 「Debug」の印で物語の文と見分けられるか、320pxで2〜3行に折り返して切れないか、上の帯の下にあり、会話枠・選択肢・訪問先の写真の説明を隠さないか、次に押す台詞の位置が動かないか（320×568。縦が500px未満の画面ではページが動き、表示は場面の上へ流れる） |
| エピローグ・次の都市への到着（Debug） | 読み進める操作、到着後の地図と行き先への切り替わり |
| 制作中の都市の地図・交通、仮の場面（Debug） | 開発用の画面として、選択欄と結果が読めれば足りる |

### タップ領域

指で押す部品は、主な操作も常用の操作も、押せる領域を44×44px以上にする（WCAG 2.2 の達成基準2.5.5と同じ大きさ。最低限の2.5.8は24px）。見た目の文字や枠が小さくても、ボタン自体の領域が44pxあればよい。隣り合う操作は、領域を重ねず、間違えて押しても取り返せる並びにする。

- 確かめ方：ブラウザの端末表示（320・360・390px）で開発者ツールの要素の選択を使い、ボタンの幅×高さを見る。スクロールや開閉で重なる部品は、重なった状態で押して、上に来たものが働くか試す（例：前の街歩きの画面（`MapListFreeTime`。今は写真札の画面）では、行き先の一覧を、上に残る地図の下と下の帯の下までスクロールする。下に入った行は押せない）。中身で大きさが変わる部品は、小さくなる場合も確かめる（例：1行だけの台詞、短い名前の選択肢）。
- 44px未満でよいもの：文の中で押す部品（英文の単語、本文中のリンク、地図の出典の表示）、Debugの「場面の確認」の中の開発用の操作（ゲームの設定のDebugモードの欄は遊び手の画面なので、ほかの設定と同じく44px以上）。
- いま44px未満で残しているもの（理由つき）：地図の印は32px、選んだ印は40px（地図の印は選ぶだけで出発しない。行き先は写真札の列からも選べる）。変えるときはこの一覧も直す。UI 段階1で44px以上にしたもの：前の街歩きの画面の「待機」「休む」（以前は44×32px。その画面では下の帯。今の写真札の画面では「待機」「ホテルに戻る」の札）、場面の「出典」（以前の「画像の出典」は高さ32px。今は場面の名前の札の行がなく、≡メニューの「画像の出典」）、上の帯の所持アイテム（以前は40px）。

### 演出の待ち時間

演出が遊び手を待たせる長さの一覧（2026-11-13のユーザー判断で棚卸し）。遊び手を止めるもの（画面のタップを受ける・場面が進まない）は、どれもタップかキーで飛ばせ、「演出を短縮する」（と端末の動きを減らす設定）で短くなる。止めないもの（タップは下へ通る）は、そのまま止めない。秒数を変えたらこの表も直す。

| 演出 | 長さ（演出を短縮する） | 遊び手を | 飛ばし方 |
| --- | --- | --- | --- |
| 移動の演出（乗り物の絵と地図の札） | 1.8秒（0.45秒） | 止める（画面のタップを受ける） | タップ・Enter・Space・Esc（2026-11-13から。出始めと終わりの0.35秒はタップを受けない） |
| 「次の日」 | 2.8秒（0.9秒） | 止める | タップ・Enter・Space・Esc（同上） |
| 21時の休みの夜の札（今日のまとめつき） | タップまで（同じ。2026-11-15から） | 止める | 画面のどこかをタップ・Enter・Space・Esc（「タップして次へ」と出す） |
| 夜の画面の「ホテルで休みました。」（今日の一語を含む） | タップまで（同じ。2026-11-15から） | 止める | 画面のどこかをタップ・Enter・Space・Esc（「タップして次へ」と出す） |
| 朝への色の移り | 0.7秒（なし） | 止める | タップ・Enter・Space・Esc |
| 話の始まりの題名の札 | 2.4秒（1.8秒） | 止める（場面は待つ） | タップ・Enter・Space・Esc |
| 荷造り | 4.2秒（3.6秒） | 止める | タップ・Enter・Space・Esc |
| 到着の題字 | 1.8秒（0.2秒） | 止める | 題字のどこかをタップ（2026-11-13から） |
| 推理クイズへの切り替え | 2.2秒（0.9秒） | 止める | 「演出をスキップ」・Esc・どこかをタップ（2026-11-13から。最初の0.35秒のタップは受けない） |
| クイズの始まりの「Quiz」 | 0.9秒（0.5秒） | 止める | どこかをタップ・Esc（2026-11-18から。最初の0.35秒のタップは受けない） |
| オープニングムービー | 動画の長さ | 止める | 「スキップ」（0.6秒後から）・Esc |
| 行の `# pause:` | 0.1〜3秒（同じ） | 字を待たせる | タップで行が全部出る |
| 正解のためと決め | 0.15秒（なし） | 二度押しを無視する0.35秒の内側 | なし（タップは遅れない） |
| 正誤の判（○正解！・全問正解） | 0.9秒・1.3秒（出さない） | 止めない | タップ・キーで消える |
| 解説へのフォーカス移動 | 0.42秒（すぐ） | 止めない | 押すとフォーカスはその場 |
| 「完」の判 | 1.6秒（動かずに現れて消える） | 止めない（タップは下へ通る） | — |
| 名札（`# cutin: name`） | 2.4秒 | 止めない | タップ・キー・次の行 |
| 新しい行き先の札が加わる | 約1.4秒（動かずに浮かぶ） | 止めない | — |
| アルバムの写真の札 | 4秒、最初の1枚は6秒 | 止めない | — |
| 旅の図鑑・旅のことばのカードがメニューへ収まる | 0.56秒（動きを減らす設定ではすぐ） | 止めない（台詞は収まりはじめると始まる） | — |
| 品物の札が上の帯へ飛ぶ・「…を手に入れました」 | 0.65秒＋約0.9秒・2.5秒 | 止めない | — |
| 出発の確認の品物の一覧・夜の今日の一語 | 待ちなし（画面の中の一覧と1行） | — | — |
| タップを受けない一瞬（場面の始まり・ロード・旅行編の切り替え） | 0.35秒 | 止める（わざと） | 待つだけ。その間のタップには淡い輪が出る（2026-11-13から） |

### 想定する遊び手での確認

公開前と、主な流れの画面を変えたときに、想定する遊び手になりきって目標まで遊び、使いにくさを見つける（ペルソナによる確認。CIの合否にはしない）。目標までは通常の操作（[道1](#テストの3つの道)）で遊び、手数を数える。Debug起動URLは、気になった場面を開き直して確かめるときだけ使う。始める前に `npm run screens` の画面一覧で、通る画面を320pxと390pxで見ておく。

| 遊び手 | 遊び方 | 目標 | 主に記録すること |
| --- | --- | --- | --- |
| 通勤中に片手で遊ぶ人 | スマートフォン（実機か端末表示の320〜390px）を親指だけで操作。主人公とヒロインに上限いっぱいの長い名前を付け、文字送りを最速（「一括表示」）にする。途中でほかのアプリへ移り、戻って続ける | 新しい旅を始め、最初の観光とクイズバトルを終え、デートを1回して街歩きへ戻る | 親指の届きにくい操作、誤タップ（隣の操作を押した、二度押し）、[タップ領域](#タップ領域)の不足、読み終えるまでのスクロール、離れて戻ったときに続きが分かるか、長い名前で上の旅の操作や会話の名前欄が切れたり操作と重なったりしないか、一括表示で台詞を読み飛ばさないか |
| キーボードや読み上げで操作する人 | PCのキーボードだけ（Tab・Shift+Tab・Enter・Space・Esc）。読み上げはVoiceOver（iPhone・Mac）、TalkBack（Android）、NVDA（Windows）のどれか | タイトルで旅行編を切り替えてから旅を始め、設定で文字送りを変え、最初のバトルで1問答え、英語ノートを開いて閉じる。別のタブで開いている旅を「再試行」で開く | フォーカスの位置が見えるか、フォーカスがページ全体へ外れる場面（画面が変わった後は新しい画面の見出し（読み上げ用の場面の見出し・会話の窓の見出し・「{都市}の行き先」・別のタブの案内の旅行編名）へ移り、キーボードでは2色の枠が見える。旅行編の切り替えと「再試行」の後は選択欄か本文）、ダイアログを閉じた後の戻り先、読み上げる名前と操作の一致、押せない操作の理由が読まれるか |
| 日本語で遊び、英語が苦手な人 | 英文はほとんど読まず、日本語の訳・単語の意味・解説を頼りに遊ぶ | クイズバトルを1回終え、間違えた問題の根拠を解説で理解し、英語ノートで振り返る | 訳や意味の出し方が分かるか、日本語だけで次の操作が分かるか、画面に訳のない英語（操作名・案内）が残っていないか、誤答の後に納得できるか |

記録は、作業報告やPRに次の形で書く（目標に届かなかった場合も書く）。気づいた問題は直すか、直さない理由と一緒に作業報告に残す。

| 遊び手 | 目標に届いたか | 手数 | 迷った・誤って押した箇所 | 気づいた点 | 確かめた環境（実機・端末表示、幅、ブラウザ、読み上げ） |
| --- | --- | --- | --- | --- | --- |

### オフラインで遊ぶの実機確認

「オフラインで遊ぶ」（[技術設計](02_TECH_ARCHITECTURE.md#オフラインで遊ぶ)）の自動のテストはChromiumだけで動く（`tests/e2e/offline.spec.ts`。ムービーの形式は再生できず、応えだけを確かめる）。次は人が実機で確かめる。公開前と、サービスワーカー・置き場の形・メディアの読み方を変えたとき。2026-11-17の時点では、iPhoneのSafari（WebKit）でもAndroidのChromeでも、まだ実機で確かめていない。

- iPhone の Safari：Wi-Fiでインド編を入れる（「オフラインで遊ぶ」→「この端末に入れる」→「入れる」）。入れ終えたら機内モードにしてページを読み込み直す。
  - タイトルが開き、セーブから続きを遊べる。オープニングのムービーが音つきで流れる（新しい旅で）。
  - BGMが切れ目なく繰り返し、場面で入れ替わる。環境音と声が鳴る。効果音が鳴る。
  - 絵が全部出る（背景・立ち絵・写真札・アルバム）。ミニゲーム「手のひらの模様」の名前がその書体で出る。文字が Noto Sans JP のWebフォントで出る（「文字の形（フォント）は入れられませんでした。」が出ていなければ）。
  - 旅の記録・旅の図鑑・旅の音楽室・ミニゲーム集（旅を終えたセーブで）・出典・権利の一覧が開く（「開けませんでした」が出ない）。
  - 地図は背景（道や地形）が出ず、行き先は写真の札から選べる。英語の読み上げは端末の声で鳴るか、鳴らないだけで止まらない。
  - 入れている途中で画面を消す・ほかのアプリへ移る。戻ると続きを読む（止まっていたら「続きを入れる」で続けられる）。
  - 空きが足りない端末で、大きさを示して断る。「この端末に入れたファイル」の大きさが出る。Safariが7日間開かないサイトのデータを消すことがある点は、入れたファイルにもセーブにも当たる（前からある制約）。
- Android の Chrome：同じ確認に加えて、入れている間にタブを裏にしても進むか、戻ると続くか。データセーバーをオンにすると、新しい版の分を自分では読まず「新しい版の分があります」と出る。
- パソコンのブラウザ：旅行編を入れ、新しい版が出ている（まだ入れていない）状態で、強制の再読み込み（Shift を押しながら再読み込み）をする。一瞬サイトの版が出ても、すぐ入れた版に戻る（Chromiumでは自動のテストが確かめる。Firefox と Safari は人が確かめる）。
- 公開の後、旅行編を入れた端末で新しい版に切り替わった直後に、ページを続けて読み込み直す：読み込み直しが止まらず、数秒のうちに新しい版のワーカーが受け持つ（パソコンのChromeなら、DevToolsの「Application」→「Service workers」で待っているワーカーが残っていないこと）。前は、タイトルが出る時の絵やフォントの求めがブラウザの切り替えと重なると、引き継ぎが待ったままになった（ブラウザ側の競り合い。今はページが頼み直す。[技術設計](02_TECH_ARCHITECTURE.md#オフラインで遊ぶ)のサービスワーカーの項）。スマートフォンではそのときも読み込み直しは止まらず、引き継ぎが約30秒遅れるだけだった。読み込み直しが止まったのは、DevToolsがワーカーにつながっているとき（自動のテストも）。自動のテストは `tests/e2e/offline.spec.ts` の引き継ぎのテスト（本番の段）。
- 公開の後（実際の公開で1回）：旅行編を入れた端末で通信ありで1回開く（前の版が開き、変わった分を読む。約30MBより大きければ「新しい版の分を入れる」を押す）。もう1回開くと新しい版になる。そのあと機内モードで開いて遊べる。入れていない端末は、今までどおりすぐ新しい版になる。
- この仕組みより前の版を開いたことのある端末（古いサービスワーカーが残っている）で、初めて「この端末に入れる」を押す：数秒待ってから読み込みが始まり、入れ終えた後に機内モードで開ける。

## お金・AP・関係値のまとめ

`npm run balance:report -- --journey <旅行編ID> --out <ファイル>` は、旅行編のお金・AP・関係値の出入りを、都市ごとに Markdown の表にする。数値のバランスを決めるときの資料で、何も検査しない。

- 先に `npm run content:build` を実行する。表は生成物（`src/content/generated/`）から作る。見本の編は `npm run content:build -- --with-sample` の後に読める。
- `--journey` を省くと、全部の旅行編を出す。`--out` を省くと、画面に出す。
- お金：開始時の予算、入場料、宿からの往復の運賃（いちばん安い経路といちばん高い経路）、ツアーの料金、場面の `# money:` と `# on_done: money`、品物を得る場面、貸し出しの料金。宿泊費・都市間の移動・2回目の入場は数えない。
- AP：報酬（`progression/journey.json` と場面の札）、デートのAP、場面の `# ap:`。
- 関係値：選択肢の `# rel:`・`# profile:` と場面の終わりの増減。場面ごとに、一つの道を通ったときの幅を出す。噛み合いは、はじめの確率で数えた期待値も出す。段階と告白のしきい値に、どの都市で届きうるかも出す。
- どの選択肢を一緒に選べるかは、会話（Ink）の道をたどって調べる。効果の値は content:build の表（`scenes.json`）をそのまま使う。
- 関係値はプレイヤーに見せない値なので、表はゲームにも公開ビルドにも入れない（`scripts/` の道具で、`src/` から読まない）。

## CI（GitHub Actions）

GitHub Actionsは次のワークフローを実行する。同じイベントで動くジョブはすべて並列に動き、互いの完了を待たない（単体テストの結果をまとめる「Unit tests」だけは、分けた3つのジョブの終わりを待つ）。

| きっかけ | ワークフローとジョブ | 内容 |
| --- | --- | --- |
| PR（作成・push） | `ci.yml`「Content, types and production build」 | `npm run build`（コンテンツの検証・生成、型検査、本番ビルド、`dist/` の検査）。PRで動くのはこれだけ。会話の全分岐検査はキャッシュを使わずにすべて行う（`DREAMSCAPE_INK_CACHE=off`。[キャッシュ](#会話の全分岐検査のキャッシュ)） |
| `main` へのpush | `pages.yml` | `npm run build` の後にGitHub Pagesへ公開する。ビルドに公開の番号（`DREAMSCAPE_RELEASE`＝ワークフローの実行番号）を渡す：「オフラインで遊ぶ」で旅行編を入れた端末は番号の小さい版を使わないので、前の版へ戻すときは新しい実行で公開する（古い実行のやり直しは番号が変わらず、その端末に届かない。`pages.yml` の名前を変えたり作り直したりすると実行番号が1に戻るので、しない。[技術設計](02_TECH_ARCHITECTURE.md#オフラインで遊ぶ)。`scripts/offline-list-build.test.ts` がこの設定を確かめる） |
| 手動だけ（workflow_dispatch） | `ci.yml`「Unit tests (1/3)」〜「Unit tests」、`e2e.yml`（E2Eの4つの段と画面一覧）、`e2e-explore.yml`（モンキー・WebKit・ランダムウォークの長い実行） | 単体テスト・E2E・探索は、確認したいときにActionsから手で動かす（2026-11-10 のユーザー判断。費用を抑えるため、自動では動かさない。週1回の実行もしない） |
| 手動（Actions画面の「Run workflow」） | 4つのワークフロー | それぞれ上と同じ内容 |

- 単体テストを3つに分けたのは待ち時間のため。2026年11月の計測（2コアのランナー）で、1つのジョブでは `npm test` が約408秒（ジョブ全体で約7分20秒）かかり、PRの確認で最も遅かった。手元の2ワーカー・空のキャッシュでの計測（全体で約402秒とCIに近い）では、3つに分けると各ジョブはコンテンツの生成を含めて約114〜184秒になる（インド編の全面改稿を取り込んだ後の再計測。取り込み前は約117〜186秒）。どのファイルをどのジョブが実行するかは Vitest がファイルのパスのハッシュで決め、ファイルの数をそろえるだけで時間はそろえない（長いファイルが同じジョブに集まるとそのジョブが遅くなる）。各ジョブは自分で `npm ci` とコンテンツの生成を行い、会話の全分岐検査のキャッシュもそのジョブの中だけで使う。手元の `npm test`・`npm run verify` は分けずに1回で全件を実行する。失敗したテストは、そのファイルを指定して手元で確かめる（`npx vitest run <ファイル>`。同じジョブの組み合わせで動かすなら `npm test -- --shard=<番号>/3`）。分ける数を変えるときは `ci.yml` の `matrix.shard` の一覧（1から順に）だけを変える。ジョブ名と `--shard` の分母はその数（`strategy.job-total`）に従う。
- PRでは、新しいpushが来ると同じPRの実行中のビルドを取り消して最新のコミットだけを確かめる。`main` へのpushと手動実行は取り消さず、最後まで実行する。
- 画面の見た目・操作感・実機の確認は人が並行して行う（[人が画面を確かめる](#人が画面を確かめる)）。CIの合否を待つ必要はなく、CIの通過は目視確認の代わりにならない。
- E2Eはマトリクスの段（tier）ごとに別のジョブになり、並列に動く：`gate`（`npx playwright test --project=gate`）、`debug`（`--project=debug`）、`prod`（`-c playwright.prod.config.ts`。ジョブの中で `npm run build` から行う）、`sample`（`-c playwright.sample.config.ts`）。`sample` のジョブは、段の前の手順（`matrix.prepare`）で `npm run journey:new -- ci_new_trip --name 新しい旅 --city ci_new_town --city-name 新しい街` を実行して旅行編を1つ作る。ジョブのチェックアウトは終わると捨てられる使い捨てのコピーなので、リポジトリには残らない。段の `boot` が、作った旅行編も生成でき、タイトル画面で準備中（公開待ちの案内だけ）として開くことを確かめ、これを `journey:new` の受け入れの確認とする（作成と生成は単体テストの `scripts/journey-new.test.ts` でも確かめる）。`scripts/e2e-specs.test.ts` が、合否判定に使う段ごとにジョブがあることと、この手順を確かめる。段を足すときや、長い段を `--shard=1/2`・`--shard=2/2` で分けるときは、`e2e.yml` の `matrix.include` に項目を足す。各ジョブは自分でコンテンツを生成する（並列なので待ち時間は増えない。別のジョブの生成物を受け渡すと、受け渡しを待つ分だけ遅くなる）。
- Playwrightのブラウザ（`~/.cache/ms-playwright`）は、固定した `@playwright/test` の版をキーに `actions/cache` で実行の間に持ち越し、見つかったときはダウンロードを省いてシステムのライブラリだけを入れる。`node_modules` とその中の会話の検査キャッシュは持ち越さない（`scripts/story-validation-cache.test.ts` が、ワークフローの `actions/cache` がこのフォルダだけを対象にすることを確かめる）。
- 本番ビルドの段は、タイトル画面までに読み込む量を実行結果ページ（Summary）に表として出し、HTMLレポートにも添付する（報告のみ。上限は設けない）。
- `e2e-explore.yml` はPRでは自分のファイル（このワークフロー、`playwright.explore.config.ts`・`playwright.webkit.config.ts`、`tests/e2e/explore/`・`tests/explore/`）と、モンキーがゲームを操作するのに使うテスト用のコード（E2Eの共通部品 `tests/e2e/helpers.ts`、Debug起動URLを読む `scripts/dev/screen-gallery.ts`・`src/dev/debug-query.ts`）を変えたときだけ動き、その変更で探索がまだ動くことを確かめる。ゲームのコード、[URLの例](#urlの例)の一覧、組み立て部品（`cityMidway` など）を変えたPRでは動かない（URLの一覧がモンキーの開始地点に使えることは単体テストが毎回確かめる。モンキーで確かめたいときは手動で実行する）。モンキーの種は実行番号から毎回変わり、ログの「Print the seed」に出る。失敗したら成果物（`e2e-explore-monkey-<番号>`・`e2e-webkit`）を14日残す。`scripts/e2e-specs.test.ts` が、このワークフローの起動条件と、ほかのワークフローが WebKit も探索も使わないことを確かめる。
- Playwrightの設定（`playwright.config.ts`。本番ビルドの段の `playwright.prod.config.ts`、見本の編の段の `playwright.sample.config.ts`、画面一覧の `playwright.screens.config.ts`、探索の `playwright.explore.config.ts`・`playwright.webkit.config.ts` は共通の部分をここから読む）：失敗したテストは再試行しない（不安定なテストは再試行で隠さず原因を直す）。失敗したテストだけ、スクリーンショットとトレースを `test-results/` に保存する。CI（環境変数 `CI` がある場合）では、さらに `test.only` が残っていれば失敗にし、2ワーカーで実行し、失敗の注釈・HTMLレポート（`playwright-report/`）・一覧を出力する。CIの実行は12分で打ち切り（`globalTimeout`）、打ち切った場合もレポートと、そこまでに失敗したテストのトレースを残す。`e2e.yml` はテストの手順に16分、ジョブに25分の上限を置き、手順が時間切れになった場合も成果物（下記）を保存する（ジョブ全体の時間切れでは保存の手順が実行されないため）。手元では一覧だけを出力し、ワーカー数はPlaywrightの既定（CPUの半数）。

### 失敗したときの見方

1. PRの「Checks」タブ、またはコミットの赤い×から失敗したジョブを開く。単体テスト（3つに分けたジョブのうち失敗したもの）・ビルドはジョブのログの末尾に、失敗したテストと理由が出る。
2. E2Eは、失敗したテストの行が注釈として実行結果ページ（Summary）の「Annotations」に出る。そのファイルがPRの差分に含まれる場合は、差分（Files changed）の該当行にも出る。ジョブのログには各テストの成否と失敗箇所が出る。
3. E2Eが失敗した実行（時間切れを含む）では、実行結果ページ（Summary）の「Artifacts」に `e2e-<段の名前>` が14日間残る。失敗したテストには、各タブのURLと `localStorage`（`dreamscape.` で始まるキー）を記録した `storage.json` も添付される。ダウンロードして展開し、`npx playwright show-report playwright-report` でHTMLレポートを開く。レポートから各テストのスクリーンショットとトレース（操作ごとの画面・DOM・コンソール・通信）を見られる。トレースだけを見る場合は `npx playwright show-trace test-results/<テスト名>/trace.zip`。`test-results/<テスト名>/error-context.md` には失敗時のページの構造が残る。
4. 手元で同じテストを実行して再現する（`npx playwright test tests/e2e/<ファイル> --repeat-each=3` など）。CIでだけ失敗する場合は、待ち時間ではなく画面の状態・保存のリビジョンで待っているかを確かめる。

### 本番ビルドの検査

`npm run build` と `npm run verify` は、`vite build` の後に `npm run dist:check`（`scripts/check-dist.ts`）で `dist/` を検査する。Debug（場面の確認・起動URL・場面の組み立て部品・仮の場面）と人物素材のプレビュー（`src/dev/`）は、Debugモード（[Debug起動URL](#debug起動url)）のために本番にも入るが、タイトル画面で読み込まない別のファイルに限る。検査は目印の文字列の2つの一覧で行う。本番に入れないもの（`devOnlyMarkers`：テスト用の読み取り口 `__dreamscapeDebug`、開発・テスト専用の見本の編 `sample_trip`（画像のフォルダ名にも使う）、テスト用の仮データ `src/content/test-fixtures.ts`、開発・テスト用のファイルのパス `src/dev/`・`tests/fixtures/`・`tests/journeys/`。ソースマップや開発用のJSX変換が書き込む）が、公開されるファイルの名前か内容に1つでもあれば失敗にする。Debug・プレビュー・場面の組み立て部品・仮の場面に固有の文字列（`lazyDebugMarkers`）は、`index.html` と、それがすぐ読み込むファイル（`<script type="module" src>`・`<link rel="modulepreload">`・`<link rel="stylesheet">`。`eagerFiles`）にあれば失敗にする（遅れて読み込む別のファイルにあるのはよい）。どちらもファイル名・文字列・その由来を表示する。どの一覧でどのファイルを調べるかは `scripts/dist-guard.ts` の `checkDist` が決め、`scripts/check-dist.ts` はフォルダの全ファイルを渡して結果を表示するだけにする（`scripts/dist-guard.test.ts` が `checkDist` を小さなビルドで確かめ、`scripts/check-dist.ts` 自身も一時フォルダの小さなビルドで実行して、問題のないビルドで成功し、遅れて読み込むファイルの読み取り口・見本の編と、タイトル画面のファイルのDebugのコードと、`index.html` が読み込むのにビルドにないファイルで、それぞれの理由を表示して失敗することを確かめる。この小さなビルドには `package.json` の `dependencies` を載せたライセンス一覧があり、失敗がライセンスの検査によるものでないことを区別する。一覧を除くとライセンスの検査で失敗することも確かめる）。公開中でない旅行編の配信ファイル（写真・絵・音など。`content:build` が `src/content/generated/withheld-files.json` に並べ、本番ビルドは `withheldFilesPlugin` がそれを除いて写す。[技術設計](02_TECH_ARCHITECTURE.md#共通データと旅行編フォルダ)の「準備中の旅行編のファイルは本番ビルドに入れない」）が `dist/` に1つでもあれば、ファイルと旅行編を並べて失敗にする。この一覧がないか、一覧の旅行編が生成した旅行編の一覧（`src/content/generated/content/journeys/catalog.json`）の公開中でない旅行編と違うときも、`npm run content:build` で生成し直すよう案内して失敗にする（`checkDist` の `withheld`。単体テストは `scripts/dist-guard.test.ts` と `scripts/withheld-files.test.ts`。後者は決まり・一覧の作り方・写し方と、生成物の一覧が準備中の旅行編の `public/` の全ファイルと縮小版だけを持つことを確かめる）。あわせて、`vite.config.ts` の `build.license` が書き出すライブラリのライセンス一覧 `dist/third-party-licenses.json` が、読めるJSONの配列で、各項目に名前・版・識別子・本文があり、`package.json` の `dependencies` のすべてを載せていることを確かめ、足りなければ日本語の理由を表示して失敗にする（`checkThirdPartyLicenses`。単体テストは `scripts/dist-guard.test.ts`）。

- 検査は「オフラインで遊ぶ」の一覧（`dist/offline-files.json`）もビルドのファイルと突き合わせる（`scripts/dist-guard.ts` の `checkOfflineList`：どのファイルも1回だけ載り、大きさとハッシュが合い、最初のスクリプトが `index.html` のもので、旅行編の組が遊べる旅行編と同じで、公開しない旅行編と見本の編のファイルがない）。通ると「端末に入れるファイルの一覧（offline-files.json）は、ビルドのファイルと合っています。」の後に、端末に入れる大きさ（共通、旅行編ごと、最初の旅行編なら共通と合わせた大きさ）を出す。一覧がない・合わないで失敗した場合は、`vite.config.ts` の `plugins` に `serviceWorkerPlugin` があるか、`vite build` の前に `npm run content:build` を実行したか（旅行編ごとのファイルの一覧 `journey-files.json` を作る）を確かめる。`dist/` のファイルを後から手で足したり書き換えたりすると合わなくなる。
- 準備中の旅行編のファイルで失敗した場合は、`vite.config.ts` の `plugins` に `withheldFilesPlugin` があるか、`vite build` の前に `npm run content:build` を実行したかを確かめる。
- 失敗した場合は、ゲームのコードから `src/dev/` のモジュールを静的な `import` で読み込んでいないか（Debugは `src/main.tsx` の `React.lazy` からだけ）、読み取り口を `import.meta.env.DEV` の分岐の外で付けていないか、生成物（`src/content/generated/`）に見本の編が入っていないか（`src/content/generated/build-info.json` の `extraJourneyFolders`。単体テストや `npm run dev:sample` の後に `vite build` を直接実行した場合など）を確かめる。生成物が原因なら `npm run content:build` で生成し直してからビルドする。
- 検出に使う文字列と由来のファイルは `scripts/dist-guard.ts` にある。由来のファイルを改名・改稿して文字列が消えると `scripts/dist-guard.test.ts` が失敗するので、そのファイルに固有の別の文字列へ差し替える。本番のコードやコンテンツが同じ文字列を使うとビルドが失敗するため、目印には開発用のファイルにしかない文字列を選ぶ。
- 目印による確認なので、目印を持たない開発用のコード（目印を登録していない新しいファイルなど）が入っても失敗しないことがある。`src/dev/`・テスト用の仮データに新しいファイルを足したら、そのファイルに固有の文字列を、本番に入れないものか遅れて読み込むものかに分けて目印に加える。ただし旅行編ごとのテストのフォルダ（`tests/journeys/<旅行編ID>/`）の補助には加えない。旅行編を外すときにフォルダを消すだけで済むようにするためで、パスには `tests/journeys/` の目印が出て、本番のコードとDebugのファイルからの読み込みは次の確認が見つける。
- 目印を補うため、`scripts/dist-guard.test.ts` は本番のコード（`src/` のうち `src/dev/`・テスト・仮データ以外）を読み、`src/dev/`・`tests/`・`src/content/test-fixtures.ts` を読み込んでいるのが `src/main.tsx` の2つの動的な `import`（`React.lazy`。Debugとプレビュー）だけであること、`?debug` を開く式（開発サーバーか、Debugモードがオンの端末）、読み取り口を `import.meta.env.DEV` のときだけ付けることを確かめる。`src/dev/` のうち本番に入るファイル（単体テスト以外。下のフォルダのファイルも含む）が `tests/`・テスト用の仮データを読み込まないことも確かめる（`tests/` のパスの目印はソースマップにしか出ないため）。Debug起動URLの読み取り（`src/dev/debug-query.ts`）、場面の組み立て部品（`src/dev/scenario-builders.ts`）などには遅れて読み込むものの目印がある。
