# コンテンツ制作ガイド

Dreamscapeの正式データは `content/` です（全旅行編で共有する共通データは `content/` 直下、各旅行編のデータは `journeys/<旅行編ID>/content/`）。文章はInk、クイズ・設定はJSON、画像は旅行編の `journeys/<旅行編ID>/content/public/assets/`（全旅行編で共有する画像は `public/assets/`）に置きます。テキストエディタで直接編集できます。VS Code では、JSON の項目の候補・型・書き間違いが出ます（`authoring/schemas/` のスキーマを `.vscode/settings.json` で結び付けています。データの書式を変えたら `npm run schemas:build`。検査は `npm run content:build`）。人間の原稿も、どのAIの出力も、同じファイル形式・同じ検証を使います。AIや外部APIは不要です。任意の作業途中原稿は `journeys/<旅行編ID>/authoring/drafts/` などに置けますが、必須ではありません。Gitの差分とレビューで採用を決めます。

画面での呼び方（2026-11-11のユーザー判断）：遊ぶ人に見せる文では、バトルを「クイズ」（B・Cは「推理クイズ」）、敵を「相手」と呼び、勝ち負けの言葉を使いません。このガイドの「バトル」「対戦相手」と、`battles/`・`# speaker: enemy` などのファイル・札の名前は、内部の名前としてそのまま使います。

## 編集するファイル

会話の編集元は、各旅行編フォルダの都市のフォルダ `journeys/<旅行編ID>/content/cities/<都市>/` の `.ink` ファイルです（都市を名指さない場面は、旅行編の台本 `content/journey.ink` に書けます。旅行編のどの都市でも、その時点が来れば起きます。`# then:` と品物を渡すことは書けず、贈る・使う品物は旅の間持ち歩く品物だけです。[シナリオの書き方の「4a-2 で作ったもの」](../docs/16_SCENARIO_FORMAT.md#4a-2-で作ったもの2026-12-04)）。場所のファイルのストーリーIDは `places/<ファイル名>` です（都市のフォルダ名は入りません）。場面のID（カタログや欄が場面を指す名前）は、その knot の名前です。knot の名前は全旅行編で1つずつにします（同じ名前の knot が2つあると、`content:build` が両方のファイルを示して止めます。[台本の形の「4c-3 で作ったもの」](../docs/16_SCENARIO_FORMAT.md#4c-3-で作ったもの2026-12-04)）。札が名指す都市と違うフォルダに書いた場面は、`content:build` が注意（`scene-placement`）で知らせます。旅行編の `stories/` の下に `.ink` を置くと、`content:build` が止めます（1つの場面だけのファイル `stories/<種類>/<名前>.ink` の形は、[台本の形](../docs/16_SCENARIO_FORMAT.md#4c-5-で作ったもの2026-12-04)の4c-5 でなくしました）。台詞と選択肢は React に埋め込まず、Ink に置きます。たとえばミラノのデートは [`cities/milano/milano_roastery.ink`](../journeys/milano/content/cities/milano/milano_roastery.ink) の knot `milano_cafe_01` にあります（告白のデートは [`cities/milano/milano_darsena.ink`](../journeys/milano/content/cities/milano/milano_darsena.ink) の knot `milano_confession_01`）。インド編の置き場所は[制作記録の編集元一覧](../journeys/golden_triangle/authoring/drafts/scenario/README.md#編集元)にあります。

下の表の `<旅行編>` は `journeys/<旅行編ID>/content/`（例：`journeys/milano/content/`）、`<共通>` は `content/` 直下の共通データです。`<旅行編>/romance/date_catalog.json` のように書いたカタログは、ファイルではなく、データファイルの `catalogs` の中に、この名前をキーにして書きます（中身の形は同じ）。観光地・クイズの相手・デート・エピソード・人物・品物・旅のことばなど、下の「[登録の欄](#登録の欄2026-12-04)」の種類の項目は、台本の `::: <種類> <ID>` の欄に書きます（出典・英語の名前など欄に書けない項目だけ、データファイルの `catalogs` の同じIDの項目に）。データファイルに書く項目のうち、1つの都市の項目はその都市のデータファイル `cities/<都市ID>/<都市ID>.data.json` に、どの都市にも属さない項目（人物の絵・写真の台帳・背景・音・名前の付いた条件など）は旅行編の `journey.data.json` に書きます（2026-12-04、[台本の形](../docs/16_SCENARIO_FORMAT.md)の「4c-1 で作ったもの」。どちらに書いても読めます）。都市のデータ（都市・地点と移動・ツアー・クイズの出典）は、都市のフォルダの `cities/<都市ID>/<都市ID>.data.json` に書きます（欄の決まりは[台本の形](../docs/16_SCENARIO_FORMAT.md)の「4a で作ったもの」）。どのファイルを共通データと旅行編のどちらに置けるか、どう統合するかは[技術設計の「統合の規則」](../docs/02_TECH_ARCHITECTURE.md#統合の規則)にあります。

| 編集するファイル | 内容 |
| --- | --- |
| `<旅行編>/cities/<都市>/*.ink` | 場所のファイル：その場所の場面（観光案内・バトルの相手の台詞と正誤の反応と結末・デート・道中交流と会話（都市に着いた時点の到着の会話も）・エピローグ（宿のファイル）・ツアー）を knot ごとに書く。会話・選択肢・リアクション・札 |
| デートの knot のすぐ上の `::: date` の欄（検証の文脈 `validationContexts` だけはデータファイルの `romance/date_catalog.json`） | 種別、表示文、開く条件・履歴、選択の回数・検証の文脈 |
| `<旅行編>/romance/effect_catalog.json` | 関係の値の差分、思い出ID、告白の結果（accepted/deferred）。共通のデート効果は `<共通>`。Inkの `# effect:` が使う（ミラノ編・インド編は持たず、デートを選択肢の札で書く） |
| `<共通>/romance/progression.json` | 4段階の閾値・必要な履歴・敬称、告白が成立する条件（思い出の引用は `<旅行編>`） |
| `<旅行編>/romance/presentation.json` | 背景（思い出は `::: memory` の欄）。表情・エンディングの文章と既定背景は `<共通>` |
| `<共通>/romance/balance.json` | 名前の既定値・名前の長さ・難易度の段階（`difficulty`） |
| `::: episode` の欄 | 観光が開く条件・都市フィナーレ・エピソードの題と、終えたときの題と短い文（`clear_title`・`clear_description`）。特殊戦（推理クイズB・C）が地図に出る条件は、観光地の欄の `scene:` が指す場面の `# when:`（2026-12-08） |
| `<旅行編>/cities/<都市ID>/<都市ID>.data.json` の `city` | 都市名・予定の観光地 |
| 都市フィナーレの knot のすぐ上の `::: battle` の欄（推理クイズの資料 `reasoning` はデータファイルの `battles/catalog.json`） | 都市フィナーレのA/B/Cの形式、相手、クイズの参照、推理の問い、ケース資料・正解の証拠（観光地の話のクイズと特殊戦は、観光地の欄の `scene:` が指す場面に書く。2026-12-08、下の「[場面の中のクイズと推理クイズ](#場面の中のクイズと推理クイズ2026-12-08)」） |
| 対決の knot のクイズの欄（`::: quiz <問題ID>`）と、データファイルの `sources` | 通常3問・都市フィナーレ5問の問題・3つの答え・正解の番号・ヒント・正誤の解説・難易度（下の「クイズの欄」）。出典は問題IDごとにデータファイルの `sources` |
| 案内の knot のすぐ上の `::: landmark`・`::: clue` の欄と、データファイルの `tourism/catalog.json` | 観光地・観察の手がかりの名前と説明（欄）。画像の出典と権利（`assets`）、英語の名前、発見の範囲・史実とクイズの参照・出典（データファイル） |
| `<旅行編>/photos/`・`<旅行編>/cities/<都市>/photos/` | 画像（観光写真・アルバムと SNS の絵・ミニゲームの絵・立ち絵・品物のアイコンなど）。その都市だけで使う画像は都市の `photos/`、そのほかは旅行編の `photos/`。`photos/<x>` は配信時に `assets/<x>` になる（`photos/tourism/india/delhi.webp` → データには `assets/tourism/india/delhi.webp` と書く。[台本の形](../docs/16_SCENARIO_FORMAT.md)の4c-4）。外部サイトの画像へ直接リンクしない |
| `<旅行編>/public/assets/` | 音・声・動画（画像は置かない） |
| `::: destination` の欄と、データファイルの `romance/date_destinations.json` | デートの行き先（欄）と、英語の名前・その場所の事実と出典 `facts`（データファイル。下の「デートで訪れる観光地」） |
| 同じデータファイルの `travel`・`travelSettings` | 地点・経路・地図の出来事（`events`）、宿・予算・借りる乗り物（下の「都市内の移動（乗り物）」） |
| `<旅行編>/scenes/catalog.json` | 差し込みの場面（道中交流・会話・ツアーの語り）の出典。場面のIDごと |
| `::: flag`・`::: person` の欄と、データファイルの `progression/story.json` | 物語のフラグ・名前で話す人（欄）、名前付きの条件 `conditions`・人物の SNS `sns`（データファイル） |
| 都市の台本の `::: item` の欄（条件つきの行 `linesJa` はデータファイルの `encounters/catalog.json`） | 品物（`encounters/catalog.json` は品物だけ。道中交流は場所のファイルの knot に書く。クイズとくじのある道中交流のカタログの形は、2026-12-07に[場面を1つにする](../docs/17_ONE_SCENE.md)の段階1でなくした） |
| 都市の台本の `::: word` の欄（出典 `sources` はデータファイルの `learning/local-words.json`） | その国の言葉（下の「その国の言葉」） |
| `journey.ink` の `::: term` の欄 | 旅の図鑑の言葉（任意。下の「旅の図鑑の言葉」） |
| `<旅行編>/presentation/` | 人物の絵（`characters.json`）、BGM・環境音・効果音（`music.json`・`ambience.json`・`sounds.json`。共通の分は `<共通>/presentation/`）、自作の絵の一覧（`own-artwork.json`） |
| 同じデータファイルの `tours` | 日帰りツアー（任意。下の「ツアー」） |
| 店の台本の `::: shop`・`::: outfit` の欄 | 街歩きのお店と、そこで売るヒロインの服（任意。下の「お店と服」） |

## 登録の欄（2026-12-04）

観光地・クイズの相手・デート・人物・品物などの登録（カタログの項目）は、台本の中に `::: <種類> <ID>` の欄で書きます（[台本の形](../docs/16_SCENARIO_FORMAT.md)の段階4c-2）。欄は `:::` だけの行で閉じ、中は1行に1つ「名前: 値」。ビルドが欄を取り出してカタログの項目にし、Ink としては読みません（クイズの欄 `::: quiz` と同じ）。

```
::: landmark cairo_citadel
name: シタデルとムハンマド・アリー・モスク
description: 丘の上の城塞と、オスマン朝風のモスク。
image_asset: eg_img_cairo_citadel
scene: eg_cairo_main_citadel_battle
clues: eg_obs_cairo_citadel_clock eg_obs_cairo_citadel_minarets
order: guide scene observe
:::

=== eg_cairo_citadel_guide ===
# scene: guide
…
```

- **置く所**：その場面の knot のすぐ上（観光地は案内の knot、クイズの相手とデートはその knot）。場面のない登録（人物・品物・現地の言葉など）は、都市の台本 `cities/<都市>/<都市>.ink` に、どの都市にも属さない登録（旅のことば・フラグなど）は `journey.ink` に書きます（都市の台本に書いてもよい）。欄とコメントだけの台本は、場所のファイルの最初の2行（`INCLUDE modules.ink`・`-> DONE`）を書きません。
- **名前**：JSON の項目名から `Ja` と `Id` を落とし（`Ids` は `s`）、小文字と `_` にしたもの（`enemyNameJa` → `enemy_name`、`requiredEpisodeIds` → `required_episodes`）。
- **値**：文は1行。文の並び（`lines`・`mentions`）は1行ずつ同じ名前をくり返す（名前だけの1行は空の並び）。IDの並び（`clues`・`order`・`required_episodes` など）は空白で区切って1行（名前だけなら空の並び）。数、`true`・`false`。条件（`when`・`until`）は `# when:` と同じ書き方で1行ずつ（`when` はすべて、`until` はどれか）。
- **書かなくてよいもの**：都市のフォルダの台本の欄の都市（`city`、デートの `chapter`）と、すぐ下の knot の場面（間は空の行・コメント・ほかの欄だけ）：観光地の案内（`guide_story`。`# scene: guide`）、クイズの相手（`story`。`# scene: battle`）、デート（`story`。`# scene: date`）。
- **データファイルに書くもの**：欄に書けない項目（下の表の右の列：出典・写真の上の範囲・英語の名前・推理クイズの資料など）は、データファイルの `catalogs` の同じIDの項目に書きます。2つで1つの項目になり、同じ項目を両方に書くと `content:build` が止まります。条件つきの行（`linesJa` の `{ "textJa", "when" }`）や、条件の `any` のように欄で書けない値も、データファイルに書きます。
- **並び**：項目は、データファイルの項目、続いて台本に書いた順（都市ごと、ファイル名の順）に並びます。データファイルにもある項目は、データファイルの場所です。

| 欄 | カタログ | 欄に書ける名前 | 書かなくてよいもの | データファイルに書く項目 |
| --- | --- | --- | --- | --- |
| `landmark` | `tourism/catalog.json` の `landmarks` | `city`・`name`・`description`・`image_asset`・`guide_story`・`scene`・`clues`・`order`・`observation` | city（都市のフォルダから）、guide_story（すぐ下の # scene: guide の knot から） | `nameEn`・`observationImageAssetIds` |
| `clue` | `tourism/catalog.json` の `clues` | `landmark`・`kind`・`image_asset`・`title`・`description` | — | `factId`・`relatedQuestionIds`・`region`・`sources` |
| `battle`（都市フィナーレだけ） | `battles/catalog.json` の `battles` | `title`・`description`・`landmark`・`scope`・`city`・`enemy_name`・`enemy_title`・`enemy_description`・`enemy_quote`・`story`・`quiz`・`format`・`background`・`portrait` | story（すぐ下の # scene: battle の knot から） | `reasoning` |
| `episode` | `progression/journey.json` の `episodes` | `kind`・`city`・`landmark`・`required_episodes`・`when`・`epilogue_story`・`battle`・`title`・`description`・`clear_title`・`clear_description` | city（都市のフォルダから） | — |
| `person` | `progression/story.json` の `people` | `city`・`name`・`character`・`call`・`title`・`description`・`quote` | city（都市のフォルダから） | `sns` |
| `flag` | `progression/story.json` の `flags` | `note` | — | — |
| `date` | `romance/date_catalog.json` の `dates` | `kind`・`chapter`・`title`・`description`・`clear_title`・`clear_description`・`min_romance_stage`・`story`・`when`・`until`・`hint`・`destination`・`reward_only_once`・`background`・`min_affection`・`repeatable`・`recovery`・`needs_deferred`・`choice_count`・`effect_count`・`allow_after_ending` | chapter（都市のフォルダから）、story（すぐ下の # scene: date の knot から） | `validationContexts` |
| `destination` | `romance/date_destinations.json` の `destinations` | `city`・`name`・`description`・`background` | city（都市のフォルダから） | `nameEn`・`facts` |
| `memory` | `romance/presentation.json` の `memories` | `title`・`description` | — | — |
| `item` | `encounters/catalog.json` の `items` | `city`・`name`・`description`・`icon_path`・`lines`・`carry` | city（都市のフォルダから） | — |
| `shop` | `shop/catalog.json` の `shops` | `city`・`name`・`description`・`heroine_line`・`outfits`・`photo_asset` | city（都市のフォルダから） | — |
| `outfit` | `shop/catalog.json` の `outfits` | `costume`・`name`・`description`・`price`・`bought_line`・`terms` | — | — |
| `word` | `learning/local-words.json` の `words` | `city`・`mentions`・`word`・`reading`・`meaning`・`note` | city（都市のフォルダから） | `sources` |
| `term` | `glossary/terms.json` の `terms` | `name`・`reading`・`alias`・`category`・`line`・`photo_note`・`image`・`mentions` | — | — |

## Inkで会話と演出を作る

新しい会話の本文、選択肢、話者、背景、表情、漫符はInkに書きます。既存の外部表情・リアクションJSONに指定された現行会話はその設定も参照しますが、新しい行の登録には不要です。`reaction` はその一行だけに適用され、話者とは別の人物にも指定できます。

```ink
# speaker: enemy
# reaction: heroine,exasperated,sigh
これは絶対に本物です
# speaker: heroine
# emotion: serious
# reaction: enemy,sweat
根拠を見せてください
```

`# reaction: heroine,sigh` のように漫符だけ、`# reaction: heroine,smile` のように表情だけも指定できます。対象は現在の表示に対応する `heroine` または `enemy` です。両者に指定する場合は別々のタグにします。明示したInkの表情・リアクションが旧外部指定より優先されます。人物が画面に表示されない場面では、その人物の漫符は表示されません。

話し手（`# speaker:`）は、`narrator`（地の文）・`heroine`・`player`・`enemy`（バトルの対戦相手、場面の `# person:` で絵の立つ人）のほかに、人物の欄（`::: person <人物ID>`。上の「登録の欄」）で登録した人物のIDも書けます（`# speaker: <人物ID>`。2026-11-11）。その行はその人の台詞になり、名札にその人の名前（欄の `name`）が出ます（その人に絵（欄の `character`）があれば、その台詞からヒロインの向かいに立ちます。絵のない人は舞台に立たず、その行では誰も暗くなりません。[章・都市と進行](#章都市と進行)）。名前のない役（店主・運転手など）も、役名を `name` にして登録できます。登録していないIDは、`content:build` がファイル・knot・行とIDを示して止めます。対戦相手と、場面の `# person:` で絵が立つ人は、今までどおり `enemy` で書きます。例は見本の編の `cities/mihon/smp_mihon_clock_tower.ink` のリリの見送り（`smp_mihon_lili_seeoff`）。

台詞は「」で囲まずに書きます（名札が話し手を示します。2026-11-11のユーザー判断。インド編・ミラノ編・見本の編はこの書き方。ミラノ編と見本の編は2026-11-13に「」を外した。主人公が言う言葉の選択肢は、行動の選択肢と分けるため「」で囲む）。台詞の中の引用（『』、看板・題名・前に聞いた言葉の「」）はそのまま書けます。地の文の中の台詞は、地の文の行と、話す人の行（`# speaker:`）に分けて書きます（「〜と言った」のように地の文が伝える言葉は、地の文のままでかまいません）。

行の見せ方も、その行の札で決められます（どれも任意で、書いた行だけに効きます。書かなければ今までどおり）。どの会話の場面（観光案内・バトル・デート・道中交流と会話・到着とエピローグ）でも使えます。例は見本の編の `cities/mihon/smp_mihon_clock_tower.ink`（バトルの `# pause:`、鐘の会話の `# shake:` と `# size:`）。

```ink
# speaker: heroine
# pause: 600
……え？
# shake: window
# size: large
そんなの、聞いてない！
```

- `# pause: 600`：その行の字が出る前に、書いたミリ秒だけ間を置きます（100〜3000。0.6秒なら `600`）。間の途中でタップすると、すぐに行が全部出ます。文字送りの「一括表示」と「高速送り」では間を置きません。自動送りは、間の後に行を読み終えてから進みます。
- `# shake: window`：その行の字が出始めるときに、会話の窓が1回だけ小さく横に揺れます。動きを減らす設定（端末の設定と「演出を短縮する」）では揺れません。
- `# shake`（2026-11-13）：その行の字が出始めるときに、場面そのもの（背景の絵・天気・人物。会話の窓は揺れません）が1回だけ揺れ（0.3〜0.45秒）、端末が短く震えます（設定「振動する」がオンで、震えられる端末だけ）。弱くは `# shake: small`、強くは `# shake: large`。ドアを叩く音・物が落ちる・地面が揺れるなど、ここぞという行だけに書きます。動きを減らす設定では揺れず、振動だけです。高速送りの間と、ロードで戻った行では揺れません。`# shake: window` と同じ行に書けます（例：見本の編の鐘が鳴る行）。
- `# size: large`：その行の字を大きく出します。
- `# em: <語>`（2026-11-13）：その行の字の中の最初の<語>を、太字と強調の色で見せます（字が出るとき小さく弾みます）。`# em_shake: <語>`：最初の<語>を1字ずつ小さく震わせます。1つの行に `# em:` と `# em_shake:` を1つずつ（別の語で）書けます。語は行の字に書いたとおりに書きます（名前は `{heroine_name}` のまま）。動きを減らす設定・高速送り・ロードで戻った行では動かず、太字だけです。会話ログにも太字で残ります。ここぞという1語だけに書きます（例：見本の編の時計塔の案内の「三時？」と「止まってる」）。語が空・その行の字にない・同じ札が1つの行に2つ・2つの語が同じ字に重なる・選択肢に書いたときは、`content:build` が止めます。
- `# voice: <ID>`：その行の字が出始めるときに、その旅行編の `public/assets/voice/<ID>.mp3`（ID は英小文字・数字・`_`。登録はいりません）を流します。その場面を終えると、読んだ行が旅の音楽室（旅を終えた後、「旅の記録」から）にその行の字と一緒に並びます（選ばなかった枝の行は並びません。`# bgm:` の曲は終えた場面のものが並びます。2026-11-13）。高速送りと、設定「台詞の声を出す」がオフのときは流さず、自動送りは声が終わってから進みます。声の作り方（音声合成のモデルなど）は、その旅行編の `manifest.json` の `voiceCredits` に書くと「出典・権利の一覧」の「声」に出ます（ゴールデントライアングル編は Irodori-TTS v4.1-Small）。ファイルのない ID と、`{player_name}`・`{player_name_latin}`・`{player_address}`・`{heroine_name}` のある行の `# voice:`（主人公とヒロインの名前は遊ぶ人が決めるので、録音した声では言えません。主人公の名前のローマ字と呼び名も名前から作ります）は `content:build` が止め（名前の手前まで録った声だけは通ります。[発注マニュアルの 3.7](ORDERING_MANUAL.md#37-ヒロイン以外の人物の声配役と依頼書)）、どの行も使わないファイルは注意（使われていないファイル）に出ます。
- `# se: <ID>`：その行の字が出始めるときに効果音を1回鳴らします（声と重なってかまいません。高速送りと、設定「効果音を出す」がオフのときは鳴らしません。自動送りは待ちません）。使える音は、共通の `public/assets/se/<ID>.mp3` と、その旅行編の `public/assets/se/<ID>.mp3`（ID は旅行編の頭文字で始めます）です。
- 音のファイルは、置いた層の `presentation/sounds.json`（共通は `content/presentation/sounds.json`）の `sounds` に、使い道（`useJa`）・もとの作品（`sources` の ID）・作り方（`fromJa`）と一緒に登録し、作品の題・作者・ライセンス・確認日（自作 `own` でなければ `url` も）を `sources` に書きます。「出典・権利の一覧」に出ます。一覧にないファイル、ファイルのない音、出典のない音、ほかの旅行編の音は `content:build` が止めます。
- 範囲の外の数や小数（`0.6`・`600ms`）、`# shake:` の `window`・`small`・`large` 以外の値と `# size:` の `large` 以外の値、1つの行に同じ札を2つ（`# shake: window` と `# shake` の組は書けます）書いたときは、`content:build` が止めます。

写真の札（任意、2026-11-11）：行に `# photo: <絵のID>` を書くと、通常の遊びでその行が画面に出たときに、その絵が1枚アルバム（≡メニューの「旅の記録」の「写真」。2026-11-19に旅の記録と1つにした）に入ります。アルバムに入るのは、作者が Dreamscape のために描いた絵だけです。

- 置き場所：その都市の `journeys/<旅行編ID>/content/cities/<都市>/photos/album/<ID>.webp` に置きます（どの都市とも決めない絵は旅行編の `photos/album/`。拡張子は `webp`・`png`・`jpg`・`jpeg` のどれか。WebP がおすすめです）。
- ID はファイル名から拡張子を除いたものです（英小文字・数字・`_` だけ。例 `smp_album_clock_tower.webp` の ID は `smp_album_clock_tower`）。同じ ID の絵は、すべての旅行編で1つだけにします。
- 登録はいりません。`tourism/catalog.json` にも `presentation/own-artwork.json` にも書かず、出典も書きません。アルバムにも「出典・権利の一覧」にも出典は出ません。
- 絵は横長の 3:2 で作ります（例 1536×1024 か 1600×1067）。アルバムでは 3:2 の枠に合わせて表示し、違う比率の絵は真ん中を残して切り取ります。押すと全体が見えます。大事なもの（顔など）は真ん中に寄せます。字や名前は絵に入れません。

アルバムには、その絵と、都市、「n日目 hh:mm」、場所の名前が出ます。絵の下に出す短い説明は、同じ行に `# photo_caption: <説明>` と書きます（任意。`#` は書けません。説明は絵の代わりの文にもなり、ないときは「思い出の絵」です）。同じ絵は一度だけ入り、読み直し・観光案内の読み直し・セーブからの再開では増えません。どの会話の場面でも書けます。セーブから再開したときの「前回までのあらすじ」は、最後に終えたエピソードの観光案内・バトル（フィナーレはバトルとエピローグ）で入った絵を出し、なければその場所の観光写真を出典つきで出します（道中交流や、ほかの場面の絵は、同じ場所でも出しません）。最後のエピソードの後に行き先のある通常デートを終えていれば、そのデートの終えた後の題と文（デートの欄の任意の `clear_title`・`clear_description`。観光の回のエピソードの欄の `clear_title`・`clear_description` と同じ書き方で、`{player_name}`・`{heroine_name}` も書ける。なければ題 `title` と紹介 `description`）、デートで入った絵（なければ行き先の場所の観光写真）を出します（2026-11-19のユーザー判断）。終えた後の文は分岐のどれを選んでも合うように書きます。例はインド編のデート。例は見本の編のデート（`cities/mihon/smp_mihon_clock_tower.ink` の `= ending`、説明つき）と、朝市・図書室の観光案内の最初の行（絵は見本の `public/assets/album/`）。

```ink
# speaker: narrator
# photo: smp_album_clock_tower # photo_caption: 三時までの席。お茶のあとも、針は三時のまま
お茶を飲み終えても、針は三時のままだった。
```

旅を終えると、旅の記録の「写真」に、まだ撮っていない写真も灰色で並びます（クリア後のご褒美。2026-11-20のユーザー判断）。並ぶのは `# photo:` を書いた絵だけで（`# recall:` だけの絵は出ません）、撮った写真の後ろに、旅の都市の順、同じ都市の中では絵の ID の順（数字は数の大きさで比べます。`gt_album_d9` は `gt_album_d10` の前）に並びます。ID に物語の順の番号を付けておくと（インド編のデリーの `gt_album_d006`〜`d133` など）、その順に並びます。数え方の違う番号の絵が混ざると、その絵は物語の順からずれます。都市と説明は、その絵を撮る最初の行（物語のファイルの順と行の順）のものです。灰色は同じ絵から画面で作るので、灰色の絵を別に用意する必要はありません。

写真は、その行の台詞と一緒に、会話の窓のすぐ上に白い縁のプリントで出ます（2026-11-28から窓の上。2026-11-29から、高さは前と同じ画面の4割まで、窓の上の空きに収まる大きさ。人物と場所は暗くならず、そのまま見えます。話し手がいる行でも同じ大きさです）。台詞はいつもどおり流れ、タップで読み進めます。写真の下の余白には、説明が右に「場所 · n日目 hh:mm」が出ます。撮った瞬間は、画面が一瞬光って音が鳴り、色が浮かび上がります。行が進んで写真が消えるとき、撮ったばかりの写真は ≡メニューへ飛んで入り、≡メニューに新しい写真の点が付きます（旅で最初の1枚だけは、上の帯の下に「写真に残しました」と、アルバムの場所の案内が出ます）。場面に見せるのは、その行を読むたびです（アルバムに入るのは一度だけ。光と音は撮ったときだけ）。

写真が続く所や、読む流れを止めたくない行は、同じ行に `# photo_show: small` と書くと、大きく見せずに、上の帯の下に絵の小さな写しと「写真に残しました」・説明を数秒出すだけにできます（押せず、そのまま読み進められます）。`# photo_show: large` と書いても、書かないときと同じです。

写真を大きく見せる行と、品物の札（`# item_show:`・`# item_out:`）は重ねません（2026-11-25）。同じ行に両方を書くと、その行は写真だけが出て、品物の札は出ません（取り出していた札は、その行で所持品へ戻ります）。続く行にも札を書けば、写真の次の行で札が出ます。札も見せたいときは、写真の行と札の行を分けてください。旅の図鑑のカード（`# term:`）と同じ行では、カードを閉じてから写真が出ます。

```ink
# photo: gt_album_a008 # photo_caption: 門のアーチからはみ出していく白
一歩進むごとに、白がアーチからはみ出していく。最後の一歩で、全体が現れた。

# photo: gt_album_a021 # photo_caption: ボトルを狙う猿 # photo_show: small
猿が一匹、誰かのペットボトルをじっと見ている。
```

- 次のときは `content:build` が止めます：その旅行編の `photos/album/`（都市の `photos/album/` も）にない ID（ほかの旅行編の絵も書けません）、ID にならないファイル名（大文字・`-`・ほかの拡張子・下のフォルダ）、同じ ID の絵が2つ（`x.webp` と `x.png`、2つの旅行編）、`# photo:` と一緒に読まれない `# photo_caption:` や `# photo_show:`、`large`・`small` 以外の `# photo_show:`、1つの行に2つの `# photo:` や説明。札を書かなければ、何も記録されません。どの札も書いていない絵は、`content:build` の注意（使われていないファイル）に出ます。

### 場面の演出の札（任意、2026-11-11）

場面を演出する8つの行の札です。どれも任意で、書かなければ今までどおりに見えます。どの会話の場面（観光案内・バトルの会話・デート・道中交流と会話・到着とエピローグ）でも使えます。見せ方だけの札で、物語・関係値・保存の進み方は変わりません。タップで読み進める・既読スキップ・自動送り・ログ・「隠す」は、どの札の行でも今までどおりです。主人公とヒロインの名前は、行の中では `{player_name}`・`{heroine_name}` のまま書きます。

- **思い出の呼び戻し `# recall: <絵のID>`**：その行のあいだだけ、場面の背景の写真が少しずつ薄くなって消え、グレーの地になり、その中にその絵が浮かびます（人物と会話の窓の下で、顔と字にはかかりません。背景の写真と絵が重なって見づらくならないためです）。回想が終わると、背景の写真はゆっくり元に戻ります。絵の ID は `# photo:` と同じく、その旅行編の `public/assets/album/` に置いた絵のファイル名です。アルバムには入りません。出典はないので、≡メニューの「画像の出典」には出ません。続く行にも同じ絵を書くと、絵は出たままで、思い出の音は最初の行だけで鳴ります（地の文から、思い出した人の言葉まで絵を残すときなど）。
- **スマホのメッセージ `# phone: received` / `# phone: sent`**：その行を、スマホの画面の吹き出しで見せます。`received` は左で、`# speaker:` の人の名前が上に出ます（ヒロインと主人公。`# speaker: <人物ID>` ならその人の名前。バトルとエピローグでは `enemy` の相手の名前も。地の文の `narrator` と、道中交流・会話の `enemy` は名前なし。同じ人の続くメッセージでは名前を繰り返しません）。`sent` は右で、主人公が送ったメッセージです。`# phone:` の行を続けて書くと同じ画面に積み重なり（新しいものが下。画面の中でスクロールできます）、`# phone:` のない行で終わります。あいだに選択肢があっても続きます。話し手の札（窓の左上の名前）は出ません。
- **手紙・メモ `# letter: letter` / `note` / `card`**：その行を会話の窓の中のガラスの面に書いて見せます（2026-11-28から紙の質感はなく、`letter` と `note` は行の間隔を広めに、`card` は中央揃え）。字は大きめ（ほかの字と同じ Noto Sans JP）で、話し手の札は出ません。同じ種類の `# letter:` の行を続けると1枚の紙に1行ずつ積み重なるので、5行のメモは5つの行にそれぞれ `# letter: note` を書きます（長い紙は紙の中でスクロールします）。種類が変わるか、`# letter:` のない行で次の紙になります。英文を紙に書くときは、同じ行に `# translation: <日本語の訳>` も書くと、英文の下に訳が小さめの字で出ます（会話ログにも両方が残ります）。訳を書けるのは選択肢と `# letter:` の行だけで、ほかの行に書くと `content:build` が止めます。
- **静かな場面 `# quiet: scene` / `# quiet: line`**：上の帯（場所・時刻と≡メニュー）を隠し、字を少しゆっくり出し、背景を少し暗く落ち着かせます。`scene` はその行から場面の終わりまで、`line` はその行だけです。場面の頭（knot の行のすぐ下）に `# quiet: scene` を1行で書くと、場面全体が静かになります。選択肢が出ている間は、上の帯はいつもどおり出ます（お金を見て選べるように）。会話の窓・その操作・「会話を表示」・キーボードは隠れません。
- **立ち位置 `# stand: apart` / `near` / `close`**：ヒロインの立ち絵の位置を変えます（`apart` は少し離れて小さめに横へ、`near` は札のないときと同じいつもの位置、`close` はすぐそばで大きめ）。ゆっくり移り（動きを減らす設定ではすぐ）、次の `# stand:` か場面の終わりまで続きます。関係値からは決まりません。書いた人が場面ごとに決めます。
- **向かいに2人か3人 `# together: <人物ID> <人物ID>`**（2026-11-15。3人は 2026-11-20 から `# together: <人物ID> <人物ID> <人物ID>`）：その行から、ヒロインの向かいに、書いた人を並べて立たせます（場面の相手は `enemy` と書きます。書いた順に、ヒロインに近い方から立ちます）。誰が話しても全員残り、話す人が少し前に出ます。`# leave:` で誰でも下ろせ、下ろした人は次の自分の台詞でまた並びます。全員下ろすと、いつもの1人ずつに戻ります。並べられるのは札に書いた人数までで、その人数が立っている間にほかの絵のある人が出ると、立っている人のうちいちばん前に話した人と入れ替わります（1人下りて空きがあれば、その空きに入ります。自分の行に `# leave:` がある人は舞台の外から話し、誰とも入れ替わりません）。並ぶ人が多いほど、絵は少し小さくなります（ヒロインと2人で3人並ぶと2人のときより少し、4人並ぶとさらに少し）。クイズの後も並んだままです（クイズの間は相手だけ）。場面の途中で読み込み直すと、その先は1人ずつに戻ります。並べたいところだけに書きます（例：インド編のグル・カ・タールの父と息子、ジャーマー・マスジドのハミードとゾヘブ。3人は、ハワー・マハルの都市フィナーレのカムラ・プージャー・花嫁の祖母）。
- **名札のカットイン `# cutin: name`**：その行の話し手の名札（役どころと名前）を、少しのあいだ会話の窓のすぐ上に出します（タップ・キー・次の行で消え、操作は止めません）。名前が初めて名札に出る行に書きます。同じ行に `# speaker: enemy`（バトルの対戦相手は対決の欄の `enemy_title` と `enemy_name`、任意の `enemy_quote` の一言も。ほかの場面は `# person:` の人、到着とエピローグで `# person:` がなければその都市のフィナーレの相手）か `# speaker: <人物ID>`（人物の欄の `name` と、任意の役どころ `title`）を書きます。名乗る前の台詞は、呼び名（「青年」など）の人物IDで話させます（絵があれば両方の人物の欄に同じ `character`。バトルの相手の呼び名に、相手の絵（`presentation/characters.json` の `battleCharacters`）と同じ `character` を付けると、その行も相手の行として絵・表情・反応が出ます。例：インド編の `gt_delhi_jama_old_man`）。地の文・ヒロイン・主人公の行、携帯と手紙の行には書けません。札は書いた行だけです（読み直しやロードでその行に戻ると、もう一度出ます）。
- **思い出の言葉 `# remembered`**（2026-11-16）：前に誰かが言った言葉が、頭の中でもう一度聞こえる行に書きます。値は書かず、`# remembered` だけを1行に書きます。同じ行の `# speaker:` には、その言葉を言った人（`<人物ID>`、場面の相手の `enemy`、自分の言葉を思い出すヒロインの `heroine`）を書きます。名札はその人の名前のままで、横に小さく「回想」と出て（読み上げは「カムラ（回想）」のように）、会話の窓が少し色あせた思い出の色になり、会話ログにも「カムラ（回想）」と残ります。その人はその場にいないので、立ち絵は出ません（舞台に立っている人はそのままで、誰も暗くなりません。ヒロインの行でも、それだけでは彼女を舞台に出しません）。タップ・自動送り・高速送り・`# voice:` などは、いつもの行と同じです。言った人の絵を後ろに出したいときは、同じ行に `# recall: <絵のID>` も書きます（背景がグレーに沈み、その中に絵が浮かびます）。札は書いた行だけです。デートと観光案内の `enemy` は名前が出ないので、「回想」も出ません（例：インド編のアーグラのフィナーレで、デリーでカムラが言った言葉。`gt_agra_taj_mahal.ink`）。
- **名乗る前の呼び名 `# unnamed`**（2026-11-27）：まだ名乗っていない人の行に書きます。値は書かず、`# unnamed` だけを1行に、その人の `# speaker: <人物ID>` と同じ行に書きます。名札（と会話ログ）には、名前の代わりに、その人の呼び名（人物の欄の `call`。「老人」「宿の娘」など）が出ます。次の `# speaker:` まで続きます。名乗った後の行は、札を付けずに `# speaker:` だけを書きます（名乗りの行の `# cutin: name` で名前が出ます）。1人の人は、名乗る前も後も1つの人物IDで書き、呼び名のために別の人物を登録しません（2026-11-27。名乗りがクイズの相手の `enemy` の行でも、別の場面でも同じです）。

```ink
# speaker: heroine
# phone: received
起きてる？　窓の外、見て。
# speaker: player
# phone: sent
起きてるよ。今、カーテンを開ける。
# speaker: narrator
# letter: note
つぎに　くるときは
# letter: note
リリより
# speaker: heroine
# recall: smp_album_clock_tower
# quiet: line
# stand: close
短い滞在だったね。でも、あの針を見るたびに思い出しそう
# speaker: enemy
# remembered
旅の人に『時間にいいかげんな街』と言われるのは、もう嫌なの
```

- 決まった値のほか（`# phone: left`、`# stand: far` など）、空の札、1つの行に同じ札を2つ、アルバムの絵にない ID の `# recall:`、1つの行に `# phone:` と `# letter:` の両方を書いたときは、`content:build` が止めます。
- `# remembered` は、地の文の行（名札に出す名前がないので、思い出す言葉は地の文の中に『』で書きます）、主人公の行（主人公は話しません）、同じ行に `# speaker:` のない行、携帯（`# phone:`）と手紙（`# letter:`）の行（名札が出ません）、1つの行に2つ、値を書いた `# remembered: …` のときに、`content:build` が止めます。
- `# unnamed` は、同じ行に `# speaker: <人物ID>` のない行（`heroine`・`enemy`・地の文・主人公の行も）、呼び名（人物の欄の `call`）のない人、`# cutin: name` と同じ行、1つの行に2つ、値を書いた `# unnamed: …` のときに、`content:build` が止めます。
- `# together:` は、2人か3人でないとき、登録のない人や `heroine`・`narrator`・`player`、同じ人を2回書いたとき、絵（人物の欄の `character`）のない人、その場面で絵のない `enemy`（デートと観光案内、頭の `# person:` に絵のある人がいない場面）、同じ絵の2人を書いたときに、`content:build` が場所を示して止めます。
- バトルでクイズ（クイズの欄）から戻った後の最初の行は、場面の始まりと同じです（話し手と背景を書き直すのと同じく、`# quiet: scene` と `# stand:` も、続けたいときはもう一度書きます）。
- 例は見本の編：時計塔のバトルとフィナーレの相手、リリの見送りの `# cutin: name`、デートの `# stand:`（`cities/mihon/smp_mihon_clock_tower.ink`）、エピローグの `# recall:` と `# quiet: line` とフィナーレの相手の `# remembered`（`cities/mihon/smp_mihon_hotel.ink`）、宿の夜の会話の頭の `# quiet: scene`、宿の朝の `# phone:`、リリの見送りの `# letter: note`（どれも場所のファイル）。

### 品物を見せる札と場面の空気（任意、2026-11-13）

品物を大きく見せる札、品物を取り出して書かれた行を見せる札（2026-11-15）と、場面の空気（天気・時刻の色）を変える札です。どれも見せ方だけで、品物・関係値・物語・保存の進み方は変わりません。どの会話の場面（観光案内・バトルの会話・デート・道中交流と会話・到着とエピローグ）でも使えます。街歩きの画面（2026-11-16 までの資料では「自由時間」）・夜の画面・タイトルには出ません。

- **品物を見せる `# item_show: <品物のID>`**：その行のあいだ、品物の絵と名前の札を画面の真ん中（人物の上、会話の窓の下）に見せ、短い効果音（`item_get`）が鳴ります。品物の ID は品物の欄（`::: item <品物ID>`）の ID で、その旅行編の品物だけ書けます。札は見せるだけで、品物は手に入りません（入手は今までどおり選択肢の `# item:` や、場面の頭の `# on_done: item …`）。次の行へ進んだとき、その品物を持っていて上の帯に所持品が出ていれば、札は小さくなって所持品の所へ飛んでいき、それから「…を手に入れました」が出ます（持っていないときや帯の所持品が隠れているときは、その場で消えます）。読み直しやロードでその行に戻ると、もう一度出ます（効果音はロードの直後と高速送りの間、静かな行では鳴りません）。続く行にも同じ ID を書くと、札は出たままです。
- **品物を取り出す `# item_out: <品物のID>` / `# item_out: <品物のID> <行の番号>`**（2026-11-15）：もらった品物を取り出して、もう一度見る行に書きます（メモに書かれた5行を確かめる場面など）。その行のあいだ、上の帯と会話の窓のあいだの空いた所にガラスの札がそっと出て、品物の小さな絵と名前と、品物に書かれた行（品物の欄の `lines`、条件つきの行のある品物はデータファイルの `linesJa`。所持品の詳細と同じく、条件つきの行は条件を満たしているときだけ）を番号付きで見せます。書かれた行のない品物は、説明（`description`）を見せます。持っている品物なら、札は上の帯の所持品の所から出てきます。効果音は札が出るときに1回だけ、ページをめくる小さな音（`ui_page`。静かな行・ロードの直後・高速送りの間は鳴りません）で、「…を手に入れました」は出ません。
  - 行の番号を書くと（`# item_out: <品物のID> 2`）、今出ている行のその行目（1から。札の番号と同じ）に印（濃い太字と、蛍光ペンのような帯）が付き、ほかの行は少し淡くなります。「二行目」「三行目を読み上げた」のような行に使います。条件つきの行がまだ出ていないため、その行目がないときは、印は付きません。
  - 続く行にも同じ品物の ID を書くと、札は出たままです（番号を変えると、印だけが動きます）。札のない行に進むと、札は所持品へ戻るか（持っていて上の帯に所持品が出ているとき）、その場で消えます。
  - 見せるだけで、品物は渡しも使いもせず、動きません（手に入れる・渡す・使うは今までどおり `# give:`・`# use:`・`# on_done:`）。札を押しても、場面のほかの所と同じく読み進みます。読み上げでは「（品物名）を取り出した。」と、印の行（印がなければ書かれた行か説明）が一度読まれます。動きを減らす設定と「演出を短縮する」では、動かずに出て消えます。
  - 長い行は札の中でスクロールします。小さな画面で選択肢が会話の窓を画面いっぱいに広げるときは、札は窓の下で待ちます（「隠す」で窓を隠すと見えます。次の行で窓が縮むと出ます）。大事な行は、選択肢の前の行で見せると確実です。
- **天気 `# weather: rain` / `dust` / `colors` / `petals`**：その行から場面の終わりまで、背景の絵の上（人物と会話の窓の下）に、雨（`rain`）・舞う砂ぼこりと霞（`dust`）・ホーリーの色粉（`colors`）・散る花びら（`petals`）を重ねます。`# weather: stop` でその行から止め、別の値で変えます。場面の頭（`# background:` のすぐ下など）に書けば最初からです。バトルでは、クイズの間もクイズの後の会話も続きます。動きを減らす設定では、動かない薄い形（雨と砂ぼこりは淡い色、色粉はやわらかな色、花びらは数枚が止まったまま）になります。
- **時刻の色 `# tint: off` / `# tint: on`**：会話の場面の背景の絵には、ゲームの時刻に合わせた淡い色（夕方は琥珀、夜は青。街歩きの画面より弱い）がかかります（人物と会話の窓にはかかりません）。夜景の写真など、絵そのものが夕方や夜のときは、場面の頭に `# tint: off` を書くと、その行から場面の終わりまで色をかけません。`# tint: on` で戻します。
- 人物の立ち絵は、どの場面でもゆっくり小さく呼吸するように上下します（札はいりません。動きを減らす設定では止まります）。

```ink
# background: smp_bg_mihon_clock_tower
# weather: petals
# speaker: narrator
時計塔の広場では、ベンチがどれも塔の方を向いている。
# speaker: narrator
# item_show: smp_mihon_three_bookmark
リリはいちばん針のまっすぐな一枚を選んで、こちらの手のひらにのせた。
```

夜景の写真の場面なら、頭に `# tint: off` を1行足します。

書かれた行のある品物（ここでは5行のメモ）を取り出し、2行目を読んでからしまう形です。札は3行のあいだ出たままで、2行目の印は2つ目の行から付きます。

```ink
# speaker: narrator
# item_out: <メモの品物のID>
鞄から、あのメモを取り出した。
# speaker: narrator
# item_out: <メモの品物のID> 2
二行目を、指でなぞる。
# speaker: heroine
# item_out: <メモの品物のID> 2
ここ、どういう意味だろう。
# speaker: narrator
メモをたたんで、鞄にしまった。
```

- 次のときは `content:build` が止めます：値のない `# item_show`・`# item_out`、どの旅行編にもない品物・ほかの旅行編の品物の `# item_show:`・`# item_out:`、`# item_out:` の品物のIDと行の番号のほかの語（`# item_out: <ID> 2 3` など）、1から始まる整数でない行の番号（`0`・`-1`・`1.5`・`02`・`二` など）、品物に書かれた行の数（`linesJa`。条件つきの行も数えます）を超える番号と、書かれた行のない品物の番号、`rain`・`dust`・`colors`・`petals`・`stop` 以外の `# weather:`、`off`・`on` 以外の `# tint:`、1つの行に同じ札を2つ、1つの行に `# item_show:` と `# item_out:` の両方（札を台詞の上の別の行に書いても、同じ台詞の行なら同じです）。
- 例は見本の編：しおりを受け取る行の `# item_show:`（`smp_mihon_bookmark_stall`）、しおりを渡す場面の最初の行の `# item_out:`（`smp_mihon_bookmark_gift`。このしおりには書かれた行がないので、説明が出ます）、時計塔広場のデートの頭の `# weather: petals`（どれも `cities/mihon/smp_mihon_clock_tower.ink`）。

### 音楽（BGM、2026-11-12）

曲は、文章の後ろで小さく流れる脇役です。画面ごとのいつもの曲は一覧で決め、場面の曲は台本の札で変えられます。

- 曲のファイルは、置いた層の `public/assets/bgm/<ID>.mp3` に置きます（共通はリポジトリ直下の `public/assets/bgm/`、旅行編はその旅行編の `public/assets/bgm/`。旅行編の曲の ID は旅行編の頭文字で始めます。例 `gt_jalandhar`）。同じ層の `presentation/music.json` の `tracks` に、効果音と同じ書き方（`useJa`・`sources`・`fromJa`、任意の `volume`）で登録し、作品を `sources` に書きます。「出典・権利の一覧」の「音楽」に出ます。`stop` と `default` は曲の ID にできません。
- 一覧の `play` で、画面ごとのいつもの曲を決めます。共通の一覧（`content/presentation/music.json`）には、次の鍵をすべて書きます：`title`（タイトル画面）、`freeTime`（街歩き。`morning` 5:00〜11:59、`day` 12:00〜17:59、`night` 18:00〜4:59 の3曲）、`night`（夜の画面）、`place`（観光地の場面・クイズ・デート・道中交流）、`arrival`（都市に着いた時点 `# at: arrive <都市>` の場面）、`epilogue`（都市のエピローグ）、`endRoll`（エンドロール）。
- 旅行編の一覧の `play` には、変えたい鍵だけを書きます（書いた鍵が共通の曲に代わります。`freeTime` は3つまとめて書きます）。`places` に地点ごとの曲を書くと、その地点の場面で流れます（地点 ID は、その旅行編の都市のデータファイルの `travel` の `places` の `id`）。書いていない地点は `place` の曲です。旅行編の一覧には、共通の曲とその旅行編の曲を書けます（共通の一覧には共通の曲だけ）。

```json
"play": { "place": "gt_jalandhar", "places": { "delhi_red_fort": "gt_hidden_wonders", "delhi_hotel_hub": "late_night_radio" } }
```

- 台本の札 `# bgm: <曲のID>` を書くと、その行から場面の曲が変わります。`# bgm: stop` はその行から無音、`# bgm: default` はいつもの曲に戻します。場面が終わると、いつもの曲に戻ります。場面の頭（`# background:` のすぐ下など、最初の行の前）に書けば、場面の最初から流れます。バトルでは、クイズの間も、クイズの後の会話も同じ曲のままです。

```ink
# background: gt_bg_hotel_rooftop_night
# bgm: immersed
# speaker: narrator
宿の屋上には、黒い貯水タンクと、物干しの綱があった。
```

- 同じ曲のまま画面が変わると、曲は頭に戻らず流れ続けます。曲が変わるときは1.5秒で重ねて入れ替え、最近流した曲は、止めた所の続きから流れます。
- クイズの問題・判定・結果の間は、流れている曲を小さく、こもった音にします（曲は変えません。バトルの会話の間は元の大きさです。札で選んだ曲でも同じです）。`# quiet:` の行、移動の演出、台詞の声の間も、曲を少し小さくします。
- 曲で関係の値を知らせません。親しさや信頼で曲は変わりません。告白の場面の曲は、書いた人が札で選んだ曲のままで、結果では変わりません。
- 次のときは `content:build` が止めます：ファイルのない曲、一覧にない曲のファイル、出典のない曲、`stop`・`default` という ID、共通の `play` の鍵が足りない・`places` がある、ない曲やほかの旅行編の曲を書いた `play` と `# bgm:`、ない地点を書いた `places`、1つの行に2つの `# bgm:`。どの `play` にも `# bgm:` にもない曲は注意に出ます。
- 遊ぶ人は、≡メニューの「ゲームの設定」の「BGMを流す」「BGMの大きさ」で止めたり小さくしたりできます。ブラウザの決まりで、最初のタップの後から流れます。

### 環境音（2026-11-13）

雨・市場のざわめき・鳥の声など、場所の音を BGM の下で小さくくり返し流します。会話の場面（観光案内と観察・バトル・デート・道中交流と会話・到着とエピローグ）だけで流れ、街歩き・夜の画面・タイトル・エンドロール・移動の演出では流れません。

- 音のファイルは、置いた層の `public/assets/ambience/<ID>.mp3` に置きます（共通はリポジトリ直下の `public/assets/ambience/`、旅行編はその旅行編の `public/assets/ambience/`。旅行編の ID は旅行編の頭文字で始めます。例 `gt_amb_bazaar`）。同じ層の `presentation/ambience.json` の `tracks` に、BGM と同じ書き方（`useJa`・`sources`・`fromJa`、任意の `volume`）で登録し、録音を `sources` に書きます（自作 `own` でなければ `url` と `author`）。「出典・権利の一覧」の「環境音」に出ます。`stop` と `default` は ID にできません。継ぎ目なくくり返せるように切り出した音にします。
- 地点ごとの環境音は、旅行編の一覧の `play.places` に書きます（地点 ID は、その旅行編の都市のデータファイルの `travel` の `places` の `id`。共通の環境音とその旅行編の環境音を書けます。共通の一覧には書けません）。その地点の会話の場面で流れます。書いていない地点では流れません。

```json
"play": { "places": { "delhi_chandni_chowk": "gt_amb_bazaar", "delhi_lodhi_garden": "amb_birds_park" } }
```

- 台本の札 `# ambience: <ID>` を書くと、その行から場面の終わりまで、その環境音に変わります（地点の音より優先します）。`# ambience: stop` はその行から無音、`# ambience: default` は地点の音に戻します。場面の頭に書けば最初からです。バトルでは、クイズの間も、クイズの後の会話も同じ音のままです。変わるときは1.5秒で重ねて入れ替えます。
- 大きさは BGM の半分で、クイズの問題・判定・結果の間と `# quiet:` の行、台詞の声の間は、BGM と同じように小さくなります。関係の値では変わりません。
- 次のときは `content:build` が止めます：ファイルのない環境音、一覧にない環境音のファイル、出典のない環境音、`stop`・`default` という ID、共通の一覧の `play`、ない地点やほかの旅行編の環境音を書いた `play.places` と `# ambience:`、1つの行に2つの `# ambience:`。旅行編の環境音で、どの `play.places` にも `# ambience:` にもないものは注意に出ます。
- 遊ぶ人は、≡メニューの「ゲームの設定」の「環境音を流す」で止められます（大きさは「BGMの大きさ」の半分）。例は見本の編の宿の夜の会話（`smp_mihon_hotel_bell_night`）の頭の `# ambience: amb_night_insects`。

### 台詞の声の台本と、台詞が変わったときの確認（2026-11-13）

声を作る人には、ヒロインの台詞を1行＝1回の収録＝1ファイル（ファイル名は台本の [ID]）にした台本を渡します。届いた声は、その行の前の `# voice: <ID>` で鳴ります（上の「行の見せ方」）。台本を渡した後や録音した後に台詞の文を直すと、その声は作り直しが要るので、次の流れで記録と照らし合わせます。記録は `journeys/<旅行編ID>/authoring/voice/` に置きます（渡した台本は日付のフォルダ、届いた声が言っている文は `recorded.json`。ゲームは読み込みません。インド編は [journeys/golden_triangle/authoring/voice/](../journeys/golden_triangle/authoring/voice/README.md)）。

1. 台本を作る：`npm run voice:script -- --journey <旅行編ID>`。今の `content/` のInkから、台詞（2026-11-17 から、地の文と主人公を除く全員の行）を都市ごと・ファイルごとに抜き出し、`artifacts/voice/<旅行編ID>/` に `heroine_lines.txt`（ヒロインの全部の台詞。[ID]ごとに前の行・場面の分かれ道・表情・演出と台詞。ヒロインの声を作る人には、これを元に1行ずつ演技と入力を書いた台本を渡す。[発注マニュアルの 3.4・3.5](ORDERING_MANUAL.md#34-発注のファイル)）と `entries.json`（全員の台詞のデータ。行ごとに誰の声か `voice` が付く）を書きます（`--out <フォルダ>` で置き場所を変えられます）。ヒロイン以外の人物の配役（`journeys/<旅行編ID>/authoring/voice/cast.json`）があると、依頼先ごとの依頼書 `Aibishub.txt`・`voicevox.txt` も書きます（[発注マニュアルの 3.7](ORDERING_MANUAL.md#37-ヒロイン以外の人物の声配役と依頼書)）。メッセージと手紙・メモの行（`# phone:`・`# letter:`）は入れません。主人公とヒロインの名前は【主人公の呼び名】のように出し、「★名前を含む」の印を付けます（その行には声を付けられません。ヒロイン以外の人物の行は、名前の手前まで録ることもできます）。
   - ID は変わりません：`# voice:` のある行はその ID、前に渡した台本と同じ文の行は、その文を最後に渡したときの ID のままです（行を足したり消したり、バトルを場所のファイルへ移したりしても、ずれません）。新しい行と文を直した行は、どの台本・声でも使ったことのない新しい ID（「knot の名前_番号」。その knot で使った番号の続き）になるので、1つの ID が2つの文を指すことはありません。
2. 渡す：渡したら、渡した日付のフォルダ（例 `2026-11-12/`）を `journeys/<旅行編ID>/authoring/voice/` に作り、渡したファイル（台本・`entries.json`・説明書）をそのまま置いてコミットします。
3. 届いたら：声を MP3 にして、その旅行編の `public/assets/voice/<ID>.mp3` に置きます（変換は手作業。インド編の声は MP3・48kHz・モノラル・80kbps）。それから `npm run voice:tag -- --journey <旅行編ID> --from <届いたファイルのフォルダ>` を実行します。届いたファイル（`<ID>.mp3`・`<ID>.wav`）ごとに、その ID の行の前に `# voice: <ID>` を書き、`recorded.json` にその声が言っている文（その ID を最後に渡した台本の文と日付）を記録します。今の文が台本の文と違う声、今の台詞にない ID・台本にない ID、`public/assets/voice/` にまだ MP3 のない声は付けずに、理由を出します（ほかの声は付けます）。`--from` には届いたファイルだけのフォルダを指します（前からある声まで記録し直さないように）。
4. 変わったら：`npm run voice:changes -- --journey <旅行編ID>` で、録音した行は `recorded.json` の文と、まだ録音していない行はいちばん新しい台本と比べ、録り直しが要る行（先に出ます）、使われなくなった声、まだ録音していない行の変わった・なくなった・新しい台詞を、ID・場面の題・ファイルと前後の文で出します（同じ文の行は同じ台詞と数え、残りは同じ都市で文の近いものどうしを直した台詞と数えます）。ファイルは変えません。`content:build` も、`# voice:` のある行の文が `recorded.json` の文と違うと、注意「録音した台詞が変わりました：<ID>（録り直しが必要）」を、録音した文と今の文と一緒に出します（`recorded.json` にない `# voice:` も注意。止めません。件数が出て、`-- --verbose` で一覧）。
5. 録り直す：`voice:script` で台本を作り直して渡し（2.）、作り直した声が届いたら `voice:tag` で付けます（3.）。注意と一覧は、新しい台本を渡しただけでは消えず、作り直した声を `voice:tag` で記録すると消えます。

### 英語版の訳（2026-11-29）

英語版は日本語版を元にした翻訳です（[AGENTS.md の「英語版」](../AGENTS.md)、仕組みは [技術設計の「英語版」](../docs/02_TECH_ARCHITECTURE.md#英語版)）。英語版を作る旅行編は `manifest.json` に `"english": "preparing"` を書き（遊ぶ人に出すときは `"available"`）、次の流れで訳します（2026-12-04、[台本の形](../docs/16_SCENARIO_FORMAT.md)の4d から）。

1. 写す：訳すファイルを、同じフォルダに、名前の拡張子の前に `.en` を足した名前で写します（台本 `cities/delhi/gt_delhi_red_fort.ink` → `gt_delhi_red_fort.en.ink`、旅行編の台本 `journey.ink` → `journey.en.ink`、SNS の投稿 `posts.ink` → `posts.en.ink`、データファイル `delhi.data.json` → `delhi.data.en.json`、`journey.data.json` → `journey.data.en.json`、`manifest.json` → `manifest.en.json`、共通データ `content/romance/progression.json` → `progression.en.json`）。
2. 訳す：写しの言葉だけを英語に書き換えます。台詞・地の文・選択肢の文、文の札（`# title:`・`# hint:`・`# photo_caption:`・`# past:`・`# where:`・`# em:`・`# em_shake:`）の文、欄（`::: <種類> <ID>`・`::: quiz <問題ID>`）の文、データファイルの文です。`#` の札の名前と、ほかの札の値・条件・ID・数値・欄の名前・JSON のキー・行の数と順は、そのまま残します（頼み方は「台本を写して、`#` で始まる札と記号はそのまま、言葉だけ英語に」）。日本語のままの文は日本語で出るので、少しずつ訳せます。英語で何も出さない文（読みのかな・呼び方の「さん」など）は、写しで空にします（欄なら `reading:` のように名前だけ、データなら `""`）。声の札 `# voice:` と手紙の訳の札 `# translation:` は日本語の台本だけのものなので、写しになくても、日本語の台本に後から足しても（`voice:tag`）かまいません。
3. 確かめる：`npm run content:build` が、元の日本語の文と写しの同じ所の英語を対にし（台本は knot ごと・欄ごとに行の順で、データファイルは同じ場所で。一覧の項目は `id` で）、物語の英語をコンパイルし直して、選択肢・行き先・条件が日本語と同じかを確かめ、訳した数を出します（`English golden_triangle (preparing): stories …/…`）。言葉のほかも違う knot・欄・項目（行を足した・消した、札や数値を変えたなど）は英語版で日本語のまま出し、「英語の写しが、日本語と言葉のほかも違う所があります」として挙げます（止めません）。元の日本語の台本を直したら、写しの同じ所も直します（行を足したら写しにも足して訳す。挙げられた knot は、日本語の knot を写し直して訳します）。

訳し方の決まり：
- 英語は簡単に（A2程度。短い文と身近な言葉）。ただし台詞は人物の声のまま訳し、説明に置き換えない。ヒロインの台詞は [キャラクターバイブル](../docs/09_HEROINE_CHARACTER_BIBLE.md) を読んでから訳す（柔らかく、親しみやすく、打ち解けるほど茶目っ気が出る）。
- 地の文の「こちら」（主人公）は “you” にする（例：「やがて、こちらの番が来た」→ “Then it was your turn.”）。主人公とヒロインの名前は `{player_name}`・`{heroine_name}` のまま残す（名前を書かない）。
- 行の中の `{…}`（名前など）は日本語と同じものを同じ数だけ書く（違うと、その knot は日本語で出ます）。`#`・`[`・`]`・`->`・`|`・`*` などの Ink の記号を英語の文に入れない（その行が日本語と違う形になるか、コンパイルできずに `content:build` が止まります）。
- 日本語の言葉遊びや、日本語でしか通じない言い回しは、場面の意味（何が分かり、誰がどう感じるか）を保ったまま、英語で通じる形に書き直してよい。日本の人が見て思うこと（「キツネ」の手の形など）は、日本から来た二人の目として残してよい。
- `# em:` の強調する語は、その行の英語の中の語にする（ない語の強調は外れて、注意が出ます）。
- 人物・場所の名前は英語でよく使われる綴り（Red Fort・Qutb Minar・Chandni Chowk など）にし、同じ物は同じ名前で訳す（同じ日本語に別の英語を書くと注意が出ます）。
- 出典の題や著者名など、元の言語のままの固有名詞は訳さない。出典の主張（`claimJa`）・画像の説明（`altJa`）・加工の説明（`modificationJa`）は訳す。
- 「日本語訳あり」で台詞を裏返したときの日本語は、`content:build` が元の行から付ける（訳す人の作業はない）。
- クイズも、日本語の問題（問題文・選択肢・ヒント・解説・種明かし）をやさしい英語（A2）に訳す（2026-12-04 から。インド編・ミラノ編は前の A2 の英文を移した）。正解の根拠を足したり減らしたりしない。

## 簡単な道中交流を追加する

道中交流は、その場所の場所のファイル（`<旅行編>/cities/<都市>/` の `.ink`）に knot を1つ足して書きます。knot の名前が場面のIDです（名前は [IDの付け方](../docs/02_TECH_ARCHITECTURE.md#idの付け方) の `<頭>_<交流>`。保存に入るので、公開した後は変えません）。カタログ（`encounters/catalog.json` の `encounters`）には足しません。例は、ミラノのドゥオモの場所のファイル `journeys/milano/content/cities/milano/milano_duomo.ink` に足す場合です。

```ink
=== milano_duomo_new_event ===
# scene
# title: ドゥオモの新しい出会い
# at: visit duomo_milano
# priority: +1
# sources: none
# background: milano_duomo
# speaker: narrator
広場で声をかけられた。
* [近くで見てみる。 # option: look]
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,smile,sparkle
    一緒に見てみよう
    -> END
* [質問する。 # option: ask]
    # speaker: heroine
    何を聞くの？
    -> END
* [また今度にします。 # option: later]
    # later
    -> END
```

- 頭の札：`# scene`（種類を書かない1つの場面。2026-12-08 までの `# scene: talk`・`# scene: encounter` は、この1つになりました。[場面を1つにする](../docs/17_ONE_SCENE.md)）、`# at:`（いつ起きるか。`visit <観光地>`・`place <場所>` など）、`# priority:`（本筋の前の負の数・`after guide`・`after observe`・`after battle`（観光地のクイズの場面の後。2026-12-08）・本筋の後の正の数）は必須です。`# title:`（日本語の題）は任意で、Debug の場面の一覧に出ます（書かなければ観光地の名前）。出会える条件は `# when:`・`# until:`、繰り返しは `# repeat:` で書きます（[場面の時点と順番](../docs/02_TECH_ARCHITECTURE.md#場面の時点と順番)、下の「[道中の交流](#道中の交流)」）。
- 出典：本当の土地の事実を言う場面は、場面のIDで `<旅行編>/scenes/catalog.json` の `scenes` に出典を書きます。事実を言わない場面だけ、頭に `# sources: none` を書きます。
- 返答の選択（ふつうは3択。数は自由）には正誤を付けません。選択肢は日本語で書きます（2026-12-04の台本の形の4b-3から。選択肢に `# translation:` は書けず、`content:build` が止めます）。英語版の英語は、ほかの台詞と同じく英語の台本（`<ファイル名>.en.ink`。上の「英語版の訳」）に書きます。
- 効果は、選択肢のすぐ次の行の札（品物を渡す・使う `# give:`・`# use:`、品物をもらう `# item: <品物ID>`（2026-11-27）、お金の `# money: -300`、関係値の `# rel:`、フラグの `# set:`、手がかりの `# clue: <手がかりID>`、服の `# outfit: <服ID>`（2026-11-26。下の「お店と服」）、「また今度」の `# later`、告白のデートで告白しない `# withhold` など）と、頭の `# on_done:`（`# on_done: clue <手がかりID>` も）に書きます。`# item:` は、その選択肢を選んだときに品物を手に入れます（場面の `# on_done: item` と同じく、その場面の都市の品物だけ。もう手に入れたことのある品物は、そのままです。「…を手に入れました」が出ます。手渡される行に `# item_show:` を書くと、品物の札も見せられます。例：インド編のデリーの布の店で、言い値で払うとゴーヴィンドの名刺をもらう `gt_delhi_cloth_shop.ink`）。手がかりの札は、会話で聞いたことを手がかり帳に記録します（観察で見つけた手がかりと同じ記録。推理クイズの証拠になり、条件 `clue <手がかりID>` で読めます。手がかり帳では「会話で聞いた」と出て、記録したときは短い知らせが出ます。2026-11-18）。手がかりは `::: clue` の欄で登録します（出典などはデータファイルの `tourism/catalog.json` の同じIDの項目。知らないIDやほかの旅行編の手がかりは止まります）。効果のある選択肢には、角括弧の中に `# option: <ID>` が要ります（保存に入るので、公開した後は変えません）。
- 品物は都市の台本 `cities/<都市>/<都市>.ink` の `::: item` の欄で登録し、くれる場面（`# on_done: item <品物>` など）を書きます。手本は見本の編のしおりの露店と、しおりを渡す場面（`cities/mihon/smp_mihon_clock_tower.ink` の `smp_mihon_bookmark_stall`・`smp_mihon_bookmark_gift`）です。
- クイズとくじのある道中交流のカタログの形（`encounters/catalog.json` の `encounters` の項目）は、[台本の形](../docs/16_SCENARIO_FORMAT.md#4c-5-で作ったもの2026-12-04)の4c-5 で書けなくなり、2026-12-07に[場面を1つにする](../docs/17_ONE_SCENE.md)の段階1で、読むコードごとなくしました（どの旅行編も使っていませんでした）。2026-12-08 の段階1-2a で、ゲームは場面の表を直接読むようになり、`encounters/catalog.json` の `encounters` の欄と `encounters/entry-rules.json` のファイルもなくなりました（書くと `content:build` が知らない欄・ファイルとして止めます）。

## 簡単な通常デートを追加する

デートの会話は、デートで行く場所の場所のファイルに knot を1つ足して書きます。knot の名前はデートID（`<頭>_date_<行き先・出来事>`）です。例は、見本の編の時計塔広場のデート（`cities/mihon/smp_mihon_clock_tower.ink` の `smp_mihon_date_tower_square`）を短くしたものです。

```ink
::: date smp_mihon_date_tower_square
kind: normal
title: 三時までの席
description: 時計塔の広場で、塔を向いたベンチに並んで座る。
destination: mihon_tower_square
background: smp_bg_mihon_clock_tower
choice_count: 2
effect_count: 2
:::

=== smp_mihon_date_tower_square ===
# scene: date
# when: episodes mihon >= 1
# background: smp_bg_mihon_clock_tower
# speaker: heroine
ここ、空いてます。三時までの席だけど、いい？
* [「三時になるまで、ここで待とう」 # option: first_wait]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        あの時計、ずっと三時だよ。……待つなら、何か話して
    - else:
        # speaker: heroine
        # emotion: smile
        うん。急がなくていい待ち合わせって、ちょっといいね
    }
    -> tea
* [「もう三時は過ぎてるって、言ってもいい？」 # option: first_tease]
    # profile: playful
    （同じように、噛み合ったときと、噛み合わなかったときの返事）
    -> tea
= tea
（2回目の選択も同じ形。最後の行で、思い出を残すなら # memory: <思い出ID>）
-> END
```

- 登録：knot のすぐ上の `::: date <デートID>` の欄（上の「登録の欄」。都市と場面は書かない）。
- 頭の札：`# scene: date`。地図に出る条件は頭の `# when:` か、デートの欄の `when:` のどちらか一方に書きます（両方に書くと止まります）。任意で `# hint:`（Debugモードで、鍵のかかった札に出す一言）。
- 選択：デートの欄の `choice_count` の回数（ふつう2回）、選択肢（ふつう3つ。数は自由）を書きます。噛み合いの選択には `# option:` と `# profile:`（`content/romance/response_profiles.json` の `attentive`・`playful`・`honest`・`bold`・`provocative`）を付け、返事を `romance_result` の `positive`・`negative` で書き分けます。決まった増減は `# rel:` です。書き方は下の「[恋愛とInk](#恋愛とink)」にあります。
- 登録するもの：
  - デートの欄（上の例）：`kind: normal`、`title`、`description`、`destination`、`background`、`choice_count`・`effect_count`（[通常デートのデータ](#通常デートのデータ)）。ID は knot の名前と同じにします。
  - 都市のデータファイルの `travel` の `events`：同じIDで、`placeId`（行く地点）、`category: "date"`、`titleJa`、`activityMinutes`。
  - 行き先（`::: destination` の欄と、データファイルの `romance/date_destinations.json` の英語の名前と事実）と、背景 `<旅行編>/journey.data.json` の `romance/presentation.json`・思い出（`::: memory` の欄）（[デートで訪れる観光地](#デートで訪れる観光地)）。
- 実在の旅行編の例：ミラノ編の `cities/milano/milano_roastery.ink` の `milano_cafe_01`、インド編の `cities/delhi/gt_delhi_lodhi_garden.ink`。

公開済みInkを編集・差し替えると途中セーブの指紋が変わり、過去のセーブや途中の会話が再開できなくなる場合があります。開発中は誤字修正や改稿のたびに旧セーブ再開用の旧稿を保存する必要はありません。現在のゲームが使っている脚本・データは誤って削除しないでください。安全に読めないデータは勝手に消さず、利用者が案内に従って消去し、最初から始められます。古い外部演出の行や脚本がなくなった場合は警告されます。`npm run content:check` は差分だけでなく全コンテンツの参照と分岐を検証し、ゲーム用データを生成します。

## 見本の編（雛形）

ファイルの書き方の手本は、架空の「見本の街」を舞台にした遊べる最小の旅行編 [見本の編](templates/sample_trip/README.md)（`templates/sample_trip/`、開発・テスト専用）です。観光案内・観光地のクイズの場面・デート・都市フィナーレ・エピローグの必須の19ファイルと、任意の特殊戦B（矛盾追及）・特殊戦C（証拠連結）の場面・品物つきの道中交流があり、各Inkの冒頭のコメントにその種類の脚本の規則を書いています。新しい旅行編は `npm run journey:new` で見本から作れます（[新しい編を追加する手順](../docs/02_TECH_ARCHITECTURE.md#新しい編を追加する手順)）。既存の旅行編に項目を足すときも、見本の同じ種類の欄・項目を写してIDと内容を置き換えます。見本の文章・出典（`https://example.com/dreamscape-sample`）・画像は架空なので、写したら実在の観光地、実際に確認した出典、権利を確認した画像に置き換えます（残っていると `npm run journey:readiness` が示し、`npm run journey:release` は公開を止めます）。データファイルのカタログは、既存の配列に項目を追加します。例でカタログ全体を上書きしないでください。

配置先の `<旅行編>` は `journeys/<旅行編ID>/content/`（ミラノ編なら `journeys/milano/content/`）です。見本の中も同じ相対配置です。

| 作るもの                       | 見本の例（`templates/sample_trip/` の中）                                                        | 正式な配置先                                              |
| ------------------------------ | ------------------------------------------------------------------------------------------------ | --------------------------------------------------------- |
| 観光地・画像・発見・資料       | `cities/mihon/smp_mihon_clock_tower.ink` の `::: landmark`・`::: clue` の欄（案内の knot のすぐ上）, `cities/mihon/mihon.data.json` の `tourism/catalog.json`（英語の名前・発見の範囲と出典）, `journey.data.json` の `tourism/catalog.json`（画像） | 場面の knot のすぐ上の欄と、`<旅行編>/cities/<都市>/<都市>.data.json` の `tourism/catalog.json`（欄に書けない項目）、`<旅行編>/journey.data.json` の `assets` |
| 3択（観光地のクイズ3問・フィナーレ5問。日本語だけ） | `cities/mihon/smp_mihon_clock_tower.ink` の観光地のクイズの場面 `smp_mihon_main_clock_tower_battle` のクイズの欄（`::: quiz smp_mihon_clock_tower_q1` など）と、`cities/mihon/mihon.data.json` の `sources` | クイズの場面かフィナーレの knot のクイズの欄と、`<旅行編>/cities/<都市>/<都市>.data.json`（か `journey.data.json`）の `sources`（問題IDごと） |
| 相手と観光地のクイズ、矛盾追及、証拠連結 | 観光地の欄の `scene:` が指す場面（相手は `# person:`。特殊戦は `smp_mihon_market.ink`・`smp_mihon_library.ink` の場面）と、都市フィナーレの knot のすぐ上の `::: battle` の欄, `cities/mihon/mihon.data.json` の `scenes/catalog.json`（場面の推理クイズの資料 `reasoning`）・`battles/catalog.json`（フィナーレの `reasoning`） | 場面と、フィナーレの knot のすぐ上の欄と、`<旅行編>/cities/<都市>/<都市>.data.json` の `scenes/catalog.json`・`battles/catalog.json`（`reasoning`） |
| 敵の会話                       | `cities/mihon/smp_mihon_clock_tower.ink` の `smp_mihon_main_clock_tower_battle`（観光地のクイズの場面）・`smp_mihon_finale_battle`, `cities/mihon/smp_mihon_market.ink` の `smp_mihon_special_b_market`, `cities/mihon/smp_mihon_library.ink` の `smp_mihon_special_c_library`（場所のファイルの knot） | `<旅行編>/cities/<都市>/` |
| デート、行き先、背景           | `cities/mihon/smp_mihon_clock_tower.ink` の `::: destination`・`::: date` の欄（デートの knot のすぐ上）, `cities/mihon/mihon.data.json` の `romance/date_destinations.json`（英語の名前と事実）, `journey.data.json` の `romance/presentation.json`（背景） | デートの knot のすぐ上の欄と、`<旅行編>/cities/<都市>/<都市>.data.json`（行き先の `nameEn`・`facts`）、`<旅行編>/journey.data.json` の `romance/presentation.json`（背景） |
| デートの会話                   | `cities/mihon/smp_mihon_clock_tower.ink` の `smp_mihon_date_tower_square`（場所のファイルの knot） | `<旅行編>/cities/<都市>/` |
| 観光案内                       | `cities/mihon/smp_mihon_clock_tower.ink` の `smp_mihon_clock_tower_guide`、`cities/mihon/smp_mihon_market.ink` の `smp_mihon_market_guide` | `<旅行編>/cities/<都市>/` |
| 都市・順路                     | `cities/mihon/mihon.data.json` の `city`, 観光地の欄の隣の `::: episode` | `<旅行編>/cities/<都市>/<都市>.data.json` の `city` と、台本の `::: episode` の欄 |
| 道中交流と品物                 | `cities/mihon/mihon.ink` の `::: item`・`::: person`・`::: word` の欄, `cities/mihon/smp_mihon_clock_tower.ink` の `smp_mihon_bookmark_stall` | 都市の台本 `<旅行編>/cities/<都市>/<都市>.ink` の欄, `<旅行編>/cities/<都市>/` |

デート専用の効果と思い出（`romance/effect_catalog.json` の固有effect、思い出の欄 `::: memory`）は見本にありません。効果の項目は共通の `content/romance/effect_catalog.json` を参考にします。選択肢の札（`# profile:`・`# memory:`）で書くデートは、インド編の場所のファイル（例：`cities/delhi/gt_delhi_lodhi_garden.ink`。思い出の欄は `# memory:` を書いた knot のすぐ上）を参考にします（インド編に `effect_catalog.json` はありません）。

JSONにはコメントを入れず、カンマ、引用符、配列の括弧を保ちます。`schemaVersion` はデータ形式の版で、個々のコンテンツIDとは別です。編集前に対象ファイルを複製し、既存内容を消さずに追加してください。表示名は変更できますが、公開済みIDはセーブ・他データの参照に使うため変更しないでください。新しいIDは英小文字で始め、英小文字・数字・`_` を使います。IDはすべての旅行編で共有する一つの名前空間にあるため、新しい旅行編では `manifest.json` の `authoring.eventPrefix` と同じ接頭辞（例：`gt_`、`uz_`）を付けます（地点IDは都市IDを接頭辞にします。付け忘れは `content:build` が警告し、1つの旅行編だけを公開するパックを作る `npm run journey:pack` は止めます）。場面のID（カタログの `storyId` など。欄では、すぐ下の knot なら書かなくてよい）は knot の名前（例：`gt_delhi_red_fort_guide`）で、knot の名前は全旅行編で1つずつにします。台本のファイルのID（ストーリーID）は `places/<ファイル名>`（都市のフォルダ名も旅行編フォルダ名も入りません）なので、ファイル名にも接頭辞を付けて重ならないようにします（同じ名前の台本ファイルが旅行編の中に2つあると止まります）。会話・クイズ・問題の名前（「頭 ＋ 役割 ＋ 場所・話題」）は [技術設計の「IDの付け方」](../docs/02_TECH_ARCHITECTURE.md#idの付け方) にあります。共通データ（`content/` 直下）には都市・移動・Ink・クイズや旅行編専用のカタログを置けません。

## 題材を選ぶ

問題にする前に「話の入口」「問い」「種明かし」を書き、クイズにしなくても人に話したくなる小話かを確認します。人の願い・失敗・信仰や権力、土地の伝説や文化の接点、絵の人物や表現から見える物語を優先します。材料・運搬・寸法・年号や名前だけの暗記は原則避けますが、人の選択・事件・意外な結末に不可欠なら候補になります。史実・解釈・仮説・伝説を分け、資料の主張を支える箇所を確認します。閲覧できなければ未確認と記録します。

英語版の訳は問題文と全選択肢を公平に、元の問題にない正解の根拠を加えずに書きます。観光問題の成績から英語力を推定しません。

## 新しい観光地を準備する

1. 事実・解釈・伝説を区別し、各項目の出典と日付を記録します。写真の作者、ライセンス、加工内容と利用条件も確認します。
2. 見本を見ながら、画像を `journey.data.json` の `tourism/catalog.json` の `assets` に登録し、場所を `::: landmark`、その発見を `::: clue` の欄で、案内の knot（案内のない場所は対決の knot）のすぐ上に書きます（見本の `cities/mihon/smp_mihon_clock_tower.ink`）。欄に書けない項目（場所の英語の名前 `nameEn`・2枚目からの観察の写真 `observationImageAssetIds`、発見の `factId`・`relatedQuestionIds`・`region`・`sources`）は、都市のデータファイルの `tourism/catalog.json` の同じIDの項目に書きます（見本の `cities/mihon/mihon.data.json`）。画像はその都市の `journeys/<旅行編ID>/content/cities/<都市>/photos/` 以下（どの都市とも決めない画像は旅行編の `photos/`）に配置し、`path` に `assets/` の後に `photos/` の中のパスを続けたもの（配信時のパス）を書きます。
3. 3問のクイズ（見本の `cities/mihon/smp_mihon_clock_tower.ink` の観光地のクイズの場面 `smp_mihon_main_clock_tower_battle` のクイズの欄と、`mihon.data.json` の `sources`）と、要る場所なら観光案内（その場所の場所のファイルの knot。見本の `cities/mihon/smp_mihon_market.ink` の `smp_mihon_market_guide`）を作り、対応するIDをそろえます。
4. 見本の場所のファイルの knot `cities/mihon/smp_mihon_clock_tower.ink` の `smp_mihon_main_clock_tower_battle`（観光地の欄の `scene:` が指すクイズの場面。相手は `# person:`）を参考に、相手・会話と問題を結びます（特殊戦は `cities/mihon/smp_mihon_market.ink` の `smp_mihon_special_b_market`。推理クイズの資料 `reasoning` は `mihon.data.json` の `scenes/catalog.json`。下の「場面の中のクイズと推理クイズ」）。演出背景は `<旅行編>/journey.data.json` の `romance/presentation.json` に登録します。
5. 順路は、観光地の欄の隣に `::: episode` の欄で書き、参照関係を確認します。新都市の追加には後述の現行制約があります。
6. 後述の検証と編集者レビューを済ませてからGitで採用します。

### 観光データの項目

下の項目の名前は、まとめた後のカタログ（JSON）の名前です。観光地と発見は `::: landmark`・`::: clue` の欄に、`Ja` と `Id` を落として小文字と `_` にした名前（`nameJa` → `name`、`imageAssetId` → `image_asset`、`clueIds` → `clues`）で書き、欄に書けない項目（観光地の `nameEn`・`observationImageAssetIds`、発見の `factId`・`relatedQuestionIds`・`region`・`sources`）と `assets` は、データファイルの `tourism/catalog.json` に書きます（上の「登録の欄」の表）。

- `assets`：`id` は画像の安定ID、`path` は画像ファイル、`width` / `height` は実際のピクセル寸法、`altJa` は画像を見られない人向けの日本語説明、`isPlaceholder` は仮画像かどうか。`sourceUrl`、`licenseName`、`licenseUrl`、`creditJa`、`modificationJa`、`checkedAt` に元画像の所在・権利・作者・加工・確認日を記録します。仮画像を実物の細部の根拠にしません。配信する写真は WebP（品質80）にします。JPEG・PNG の写真は置いた後に `npm run images:optimize -- --journey <旅行編ID> --write` で変換します（`--write` を付けなければ確認だけ）。観察で拡大する写真（観光地の `imageAssetId`・`observationImageAssetIds` と観察資料の画像）は同じ大きさのまま、ほかは幅1600px・高さ1800pxの枠に収まるよう縮小し、色のプロファイルは残します。このとき `path`・`width`・`height` と観察資料の `path`・`sha256` を書き換え、`modificationJa` の最後に変換の一文（例「さらに同じ寸法のままWebP形式（品質80）に変換。」）を足し、CC BY-SA の写真には変換の一文の後に「変換版もCC BY-SA 4.0で提供。」のように足します（それより前の「この縮小版も…で提供します。」などは、変換する前の版についての記載です）。変換できる写真が残っていると `npm run content:build` が警告で知らせます（生成は止めません）。仮画像（`isPlaceholder: true`）と見本の編の画像は変換しません。
- `landmarks`：`id` / `cityId` は場所と都市のID、`nameJa` / `nameEn` は表示名、`descriptionJa` は短い案内。`imageAssetId`、`guideStoryId`、`sceneId` はそれぞれ画像、案内Ink、その観光地のクイズの場面のID（欄の `scene:`。2026-12-08）、`clueIds` はその場所の発見ID一覧です。案内の要らない場所では `guideStoryId` を書きません。観察の要らない場所では `observation: false` を書きます（書かなければ観察あり）。どちらもない場所では、着いてすぐクイズの場面が始まります。観察でも会話の札（`# clue:`・`# on_done: clue`）でも拾えず、推理クイズのケース資料でもない手がかりがあると、`content:build` が注意します（生成は止めません）。観察のない場所の手がかりも、場面が渡すか、推理クイズのケース資料なら注意しません（推理の間は、見つけていなくても並び、選べます）。観察で写真を何枚も見せたいときは、`observationImageAssetIds` に2枚目からの写真のIDを、見せる順に書きます（2026-11-30。例 `"observationImageAssetIds": ["eg_img_karnak_hall", "eg_img_karnak_obelisk"]`。1枚目はいつも `imageAssetId`）。どれも `assets` に登録した同じ旅行編の写真で、`imageAssetId` を重ねて書かず、観察のない場所（`observation: false`）には書きません（どれも `content:build` が止めます）。遊ぶ人は「‹」「›」・写真の下の点・横に払う操作で写真を切り替えます。観察で拡大するので、`images:optimize` はこの写真も元の大きさのまま変換します。
- `clues`：`id`、`landmarkId`、`titleJa`、`descriptionJa`、`factId`、`relatedQuestionIds`、`sources` は発見と参照、説明、根拠です。`relatedQuestionIds` には、同じ観光地のクイズの問題のうち、問題文・正解・解説がその手がかりの内容を必要とする問題のIDだけを書きます（ゲームの表示と判定には使わず、`content:build` が同じ観光地のクイズの問題であることを確かめます。都市フィナーレの問題は、その都市の観光地の手がかりから書けます）。同じ場所の話題というだけでは書きません。どの問題にも結び付かない手がかりは `[]` とし、これを「観察だけの手がかり」として正式に認めます。見え方を変える観察・資料として手がかり帳に残り、表示も同じです。旅行編ごとの数は `content:build` の行（`observation-only clues`）に出ます。場面が渡す手がかり（`# clue:`・`# on_done: clue`）と、観察のない場所の手がかり（推理クイズのケース資料など）は、問題IDが空でもこの数に入りません。会話で渡す手がかりの数は、同じ行の `conversation clues` に出ます（0件なら省略）。公開中の旅行編の観察だけの手がかりを問題へ付け直すのはシナリオ改修のときの作業で、改修する問題と1件ずつ文を照らして決めます。特殊戦の証拠の手がかりを変えるとその特殊戦の途中のセーブは再開できなくなります（[データ契約](../docs/07_DATA_AND_TESTS.md#観察だけの手がかり)）。`kind: "hotspot"` は写真で見える場所、`kind: "document"` は画像だけでは判断できない資料。後者の `region` は `null` です。hotspotの `region` は画像全体を1とする左上の `x` / `y` と `width` / `height`（各0〜1）で、画像の外には出せません。画像差し替えで構図が変われば座標も見直します。任意の `imageAssetId` は、その手がかりがある写真です（2026-11-30）。観光地の `imageAssetId` か `observationImageAssetIds` のどれかを書き、hotspot の印はその写真に出て、`region` はその写真の中の範囲です。手がかり帳・推理クイズのケース資料も、この写真で出します。書かなければ観光地の `imageAssetId`。観光地の観察の写真でない写真は `content:build` が止めます。
- `sources` の `publisher` / `title` / `url` / `checkedAt` / `claimType` / `claimJa` は発行者、資料名、URL、確認日、根拠の区分、その資料が裏付ける主張。`claimType` は `documented_fact`、`interpretation`、`legend` を区別します。

### その国の言葉（任意）

訪ねた国の言葉（あいさつ・料理の名前など）を、台詞の行の札で覚えられます（2026-11-11のユーザー判断）。語は都市の台本 `journeys/<旅行編ID>/content/cities/<都市ID>/<都市ID>.ink` に `::: word <語のID>` の欄で書き、出典 `sources` だけを、その都市のデータファイル `cities/<都市ID>/<都市ID>.data.json` の `learning/local-words.json`（`catalogs` の中）の同じIDの項目に書きます（上の「登録の欄」）。この種類も札もなければ、何も変わりません。例は見本の編の `cities/mihon/mihon.ink` の `::: word` の欄と `cities/mihon/mihon.data.json` の `learning/local-words.json`、時計塔の観光案内（`cities/mihon/smp_mihon_clock_tower.ink` の扉の文字の行）です。

- 欄のIDは全旅行編で重ならないIDにします（接頭辞を付けます。例：`smp_mihon_word_trisol`）。欄には `word`（その国の文字で書いた語。例：नमस्ते）、`reading`（カタカナの読み。例：ナマステ）、`meaning`（意味）、`note`（任意の補足）を書きます。都市（≡メニューの「ノート」の「旅のことば」でその語を並べる都市）は、都市の台本に書けばその都市になります（書かなくてよい）。どの都市にも並べない語は `journey.ink` に書き、「この旅の言葉」にまとめます。データファイルの `sources` は1件以上（観光データの `sources` と同じ書き方）。実在の言葉は、辞書や公的資料で確かめた出典を書きます。
- 覚えさせたい行に `# local_word: <語のID>` を書きます。どの会話の場面（観光案内・バトルの会話・デート・道中交流と会話・到着とエピローグ）でも使えます。
- 覚えた語の読みが、その後の行の文に出ると、旅の図鑑と同じく名前だけの札が出ます（2026-11-28）。読みがふつうの日本語と同じになる語（「バス」など）は、語の欄に `mentions`（探す文字列。1行に1つ）を書いて変えるか、名前だけの `mentions:` の1行（空の並び）で札を出さないようにします。行ごとに止めるときは `# mention: off`。

```ink
# speaker: narrator
# local_word: smp_mihon_word_trisol
扉の上の石に「Trisól（トリソル）」と彫ってある。
```

- その行が出たとき、その語を覚えます。画面の上に「ことばを覚えた：Trisól（トリソル）」と少しのあいだ出て（読み上げにも伝わり、操作は止めません）、≡メニューの「ノート」の「旅のことば」（2026-11-20まで英語ノートの「その国の言葉」）に都市ごと・覚えた順に並びます。もう覚えた語では何も起きません。点数や習熟度はありません。
- 覚えた語はこの端末に旅行編ごとに残り、ゲームのセーブには入りません（≡メニューの「セーブ・ロード」の「保存データの消去」では、クイズの英語の記録と一緒に消えます。セーブの枠が複数ある旅行編では、枠で共有するので、1つの枠の消去では消えません）。Debugでの遊びは、通常の記録を読み書きしません。
- 1つの行に札を2つ書けば2語を覚えます。一覧にないID、形の正しくない札（`# local_word:` だけ、大文字や空白のあるID）、1つの行に同じ語の札を2つ、IDの重複、ない `cityId`、出典のない語は、`content:build` が止めます。

### 旅の図鑑の言葉（任意、2026-11-13）

ゴルガッパ（チャンドニー・チョーク）やブラックバック（アクバル廟）のように、日本の旅行者がすぐには思い浮かべられない言葉が初めて物語に出た行で、画面を切り替えずに、その台詞の下に写真と1行の説明の小さなカードを出せます。出した言葉は、≡メニューの「ノート」の「旅の図鑑」で後から見返せます。言葉の一覧と札がなければ、何も変わりません（言葉のない旅行編には「旅の図鑑」も出ません）。例は見本の編の `cities/mihon/mihon.ink` の `::: term` の欄と、朝市の観光案内の2行目（`cities/mihon/smp_mihon_market.ink`）です。

言葉を1つ足す手順：

1. 写真を、その旅行編の `photos/tourism/<旅行編の画像フォルダ>/` に置き（配信時は `assets/tourism/…`）、`journey.data.json` の `tourism/catalog.json` の `assets` に出典つきで登録します（ほかの観光写真と同じ欄：`id`・`path`・`width`・`height`・`altJa`・`isPlaceholder`・`sourceUrl`・`licenseName`・`licenseUrl`・`creditJa`・`modificationJa`・`checkedAt`）。作者が描いた絵を使うときも、ここに登録し、`creditJa` に自作の旨を書きます（アルバムの絵 `photos/album/` は使えません）。`altJa` は小窓と図鑑の写真の代わりの文になるので、何が写っているかを書きます。出典は「出典・権利の一覧」に出ます（図鑑の大きな表示には出しません。2026-11-15）。小窓は写真をその形のまま（縦長は縦長に）出し、図鑑の一覧は中央を正方形に切り抜くので、主題が真ん中に来るよう切り抜いておきます。長い辺1200pxほどの WebP（品質80）で足ります。人の顔・ナンバープレート・店の看板などは、ほかの観光写真と同じく切り落とすかぼかし、そのことを `modificationJa` に書きます（例はインド編の `gt_img_term_…`。調べた記録は `journeys/golden_triangle/authoring/research/golden-triangle-glossary-20261113/`）。
2. その旅行編の台本 `journeys/<旅行編ID>/content/journey.ink` に、`::: term <言葉のID>` の欄で言葉を足します（上の「登録の欄」。都市の台本に書いてもかまいません。`journey.ink` は欄とコメントだけなら、最初の2行 `INCLUDE modules.ink`・`-> DONE` は要りません）。
3. 言葉が初めて出る台詞・地の文の行のすぐ上に `# term: <言葉のID>` を書きます（行の後ろに `# term: …` と続けてもかまいません）。
4. `npm run content:build` を実行し、エラーと注意（`--verbose`）を確かめます。

```
::: term gt_term_golgappa
name: ゴルガッパ
alias: パーニー・プーリー
category: food
line: 薄く揚げた空洞の玉に、酸っぱく辛い香草水を注いで一口で食べる屋台の軽食。
image: gt_img_term_golgappa
:::
```

- 欄のID（`::: term` の後）：全旅行編で重ならないID（英小文字・数字・`_`）。旅行編の接頭辞から始め、`<接頭辞>_term_<言葉>` にします（例 `gt_term_golgappa`、`gt_term_blackbuck`）。セーブに入るので、公開したあとは変えません。
- `name`：カードと図鑑の見出しになる名前。
- `reading`：漢字の名前の読み（任意。カタカナの名前なら書きません）。`alias`：ほかの呼び名（任意）。カードでは名前の横に「読み　別名：…」と出ます。
- `category`：図鑑の分け方。`food`（食べ物）・`creature`（生き物）・`thing`（もの）・`design`（意匠と工芸：模様・工芸・建物の飾り）・`clothing`（衣装）・`building`（建物）・`place`（町と場所：町・地区・市場）・`custom`（ならわし）・`music`（音楽と踊り：歌・楽器・踊り・手のしぐさ）・`legend`（神話と言い伝え：神々・伝説・言い伝え）・`person`（人）・`transport`（乗り物）のどれか。図鑑はこの順に分け、分けた中では書いた順に並べます。意匠と工芸・町と場所・音楽と踊り・神話と言い伝えは 2026-11-25 に足しました（ユーザーの判断）。
- `line`：その場で思い浮かべられるようにする1行の説明。目安は40字まで（40字を超えると注意）、60字を超えると止まります。物語の先を明かさず、事実・解釈・伝説を混ぜないように書きます（出典は写真の出典とは別に、観光の小話と同じ基準で確かめます）。
- `image`：手順1で登録した `assets` の `id`。同じ旅行編の写真だけを使えます。
- `photo_note`：写真の注記（任意。2026-11-21）。言葉そのものの写真がなく、ほかの写真で代わりにするとき（肖像の残っていない人物など）に、何の写真かを書きます。小窓と図鑑の大きな表示で、写真のすぐ下に（　）で囲んで小さく出ます。例：「画像は彼の名を冠したヴィディヤーダル庭園の回廊の写真」。言葉そのものの写真なら省きます。
- 写真が見つからないとき：英語だけで探さず、その土地の言葉でも探します。それでもなければ、同じ物の別の場所の写真 → ゆかりのある写真 → 自作の図の順で決め、`photo_note` に何の写真・図かを書きます（[無料の素材の探し方 7.7〜7.9](FREE_ASSETS_GUIDE.md#77-その土地の言葉でも探す)。2026-11-25）。
- クイズの答えそのものになる言葉（例：インド編の「女性車両」は、デリーのフィナーレの問いの答え）は、その問いに答えた後の行にだけ札を置きます。前の場面に同じ言葉が出ても、そこには置きません（2026-11-25）。

```ink
# speaker: heroine
# term: gt_term_golgappa
ねえ、あの屋台のゴルガッパ、食べてみない？
```

- カードが出るのは、そのセーブでその言葉に初めて出会った1回だけです。もう図鑑にある言葉の札は、何もしません。そのため、道順によって最初に出る場面が変わる言葉は、最初に出うる場所のすべてに札を置いてかまいません（同じ場面の分かれ道のそれぞれに置くと注意が出ますが、そのままで構いません）。
- 同じ行に `# local_word:` も書けます（例：料理の名前を、その国の言葉としても覚える行）。語はその行で覚え、図鑑のカードの後に旅のことばのカードが並びます。
- 1つの行に別の言葉の札を2つ書くと、1枚目のカードが数秒出てから2枚目と入れ替わり、1枚目は右下に名前だけの札で残ります（会話の窓は動きません。遊ぶ人はカードを上下か左右に払って入れ替えることもできます）。出せるのは、旅のことばと合わせて2枚までです（3つ目からは図鑑・ノートに入るだけで、`content:build` が注意を出します。見せたい札は前後の行に分けてください）。選択肢の文には置かず、その言葉が出る台詞か地の文の行の前に置きます（選択肢に書くと、選んだ後の行で出ます。注意が出ます）。
- カードは、その行の台詞と一緒に会話の窓の下に小さく出て、行が進むと消えます（2026-11-28から）。カードを押すと、その言葉の図鑑の説明が大きく開き、閉じると同じ行に戻ります。カード以外を押せば台詞が進みます。
- 一度出会った言葉の名前（と別名）が、その後の行の文に出ると、画面の右下に名前だけの小さな札が出て、押すと同じ説明が開きます（2026-11-28。札は書かなくても自動で出ます）。長いカタカナ語の一部（「サリーム」の中の「サリー」）、漢字の後（「水牛」の「牛」）、別の言葉の長い名前の中（「カーリー・バーオリー」の中の「バーオリー」）には出ません。
  - 名前が別のものを指していて札を出したくない行には、`# mention: off` を書きます（その行だけ）。
  - 言葉ごと探す文字列を変えたいときは、その言葉の欄に `mentions`（探す文字列。1行に1つ）を書きます。名前だけの `mentions:` の1行（空の並び）なら札を出しません。写真は左に小さく切り抜いて出し、`photo_note` は説明の下に出ます。高速送りがその行を通り過ぎるときはカードを出さず、図鑑にだけ入れます。
- 次のときは `content:build` が止めます：その旅行編の言葉の欄（まとめた `glossary/terms.json`）にない言葉やほかの旅行編の言葉の札、`assets` にない写真やほかの旅行編の写真、60字を超える `line`、同じIDの言葉が2つ、決まった分類のほかの `category`、1つの行に同じ言葉の札を2つ。
- 服からも言葉を入れられます：お店の服の欄の `terms` に書いた言葉（いくつでも）は、その服を買ったときに、書いた順に図鑑に入ります（下の「お店と服」）。行の札は要りません。
- 次のときは注意（止めない）：40字を超える `line`、どの行にも札がなく服の `terms` にもない言葉（出会えないまま図鑑の空のカードになる）、同じ場面の同じ道で前の札を必ず通る位置にある2つ目の札（後の札は要らない）、選択肢の札。
  - 札の重なりは、ビルドが分かれ道を見分けて数えます（2026-11-25のユーザー判断）。条件（`{ quiz_correct:` … `- else:` … `}` など）の道や、選択肢の道のそれぞれに置いた札は数えません。ある道で先に出会う言葉に、分かれ道の後でもう一度置いた札（ほかの道ではそこで初めて出会う）も数えません。説明書きを書く必要はありません。
  - 行き先の knot や stitch を変える分かれ方（`-> 場面`）と、1行の中の条件は追いません。
- Debugモードがオンの間は、図鑑にまだ出会っていない言葉も「未入手」の印を付けて出します（写真と説明の確かめ用）。

#### 言葉の選び方と書き方（2026-11-21のユーザー判断）

インド編で、台本を全部洗って言葉を足したときのやり方です（記録は `journeys/golden_triangle/authoring/research/golden-triangle-glossary-20261113/README.md`）。ほかの旅行編でも、台本を足したり直したりした後に同じ手順で見直します。

1. **台本を全部読む**：その旅行編の `cities/<都市>/*.ink` の地の文・台詞を全部見ます（コメント行と札の行は除く）。カタカナの語を数えて一覧にすると、拾い漏れが減ります。前に調べた後で足した台本だけを見直すときは、`git log` で調べた日より後に変わった `.ink` の、足された行を読みます。
2. **言葉を選ぶ**（2026-11-25 に広げた。下の「どこまで入れるか」が優先）：日本の旅行者がすぐには思い浮かべられない言葉を入れます。外すのは、多くの日本人が知っている言葉と、場面の背景写真がそのまま見せる名所です。台本の行がその場で意味を言い切っている現地の言葉（「ダヒーは、ヨーグルトのこと」）は、図鑑ではなく「旅のことば」（`learning/local-words.json`、上の節）に入れます。出典は辞書にします。
3. **人物も入れる**：台本に名前の出る人物は、分類 `person`（人）に入れます。実在の人物だけでなく、神々や言い伝えの人物も入れられます。神々は説明の頭に「ヒンドゥー教の神（神話の存在）」、言い伝えの人物は「言い伝えの人物」と書き、史実の人物と区別します。物語のために作った人物（ヒロイン・クイズの相手・道中の人）は入れません。
4. **クイズの答えに当たる部分は書かない**：先に、その旅行編のクイズ（対決の knot のクイズの欄）の問い・正解の選択肢・正解の解説を一覧にします。`line` には、どの問いの答えになることも、正解の選択肢を見分ける手がかりになることも書きません。図鑑は後から何度でも見返せ、観光の順番も自由なので、札の行がクイズより後に来る場合も同じにします。
   - 答えそのものの人物も入れられます。答えと関係のない事実だけで書きます。例：ジャイプールを設計した人が答えのヴィディヤーダルは、「ベンガル出身のバラモン。アンベール王国の会計役で、ジャイ・シング2世に仕えた。」とします。
   - ほかの言葉の説明が別のクイズの答えを教えないかも確かめます。例：アフザル・ハーンの説明には、弟が書家アマーナト・ハーンだとは書きません。アーグラのフィナーレで、タージの銘文の署名の主を問うためです。
5. **写真を選ぶ**：言葉そのものの写真を、自由に使える利用条件（パブリックドメイン・CC0・CC BY・CC BY-SA）で選びます。人物は、パブリックドメインの肖像画・細密画を選びます。
   - 肖像が残っていない人物は、ゆかりの場所の写真で代わりにします（本人が建てた・眠る場所、名を冠した場所）。そのときは `photo_note` に何の写真かを書きます（例「画像は彼の名を冠したヴィディヤーダル庭園の回廊の写真」）。
   - 後の時代に想像・理想化して描かれた肖像を使うときも、`photo_note` にそう書きます（例「画像は後の時代に想像で描かれた肖像」）。
   - 写真そのものがクイズの答えを示すもの（設計した人の答えに対する町並みの写真など）と、場面の背景写真と同じ見え方のものは避けます。
   - 一覧は真ん中を正方形に切り抜くので、顔や主題が真ん中に来るよう切り抜き、その範囲を `modificationJa` に書きます。
   - Wikimedia Commons の API や画像サーバーが 429（要求が多すぎる）を返すときは、記事のページにある縮小版の画像を取ります。
6. **札を置く**：その言葉が初めて出うる行のすべてに `# term:` を置きます。道順で最初の場面が変わる言葉は、その場面ごとに置きます。クイズの正解・不正解の両方の分かれ道に出る名前は、両方に置きます。
   - 札は、その台詞・地の文の行のすぐ上に、行と同じ字下げで置きます。
   - 置いた後は、足したのが札の行だけかを `git diff` で確かめます（行の途中に札が入ると台詞の文が変わります）。声のある台本では `npm run voice:changes -- --journey <旅行編ID>` で、録り直しが増えていないかも確かめます。
7. **記録を残す**：入れた言葉・外した言葉とその理由・事実の出典・写真の加工を、その旅行編の調査の記録（`journeys/<旅行編ID>/authoring/research/`）に書きます。後から見直す人が、同じ判断をくり返さずに済みます。

#### どこまで入れるか（2026-11-25のユーザー判断。上の2を広げる）

ユーザーの言葉（2026-11-25）：

> 日本の旅行者にもわかるものもアリ！　インドらしい説明を感じればそれでいいのです。例えば牛は○○教で神聖な生き物とされている。そのため、マクドナルドではチキンがメインの肉食材だ。とか、へー！となるようなインドのテキストがあればいいですよね
>
> 台本や背景が説明していても、それをあとで見返せるのが、ノートの役割では？
>
> お店のクルタの説明で木版プリントという言葉があれば、クルタを買ったときに、クルタと木版プリントの両方が登録されればいい

- **入れる**：
  - 日本の人も知っている物（牛・猿・孔雀・チャイ・クリケット・値切りなど）も、その土地ならではの「へー！」となる説明が書けるなら入れます。
  - 台本・背景の写真・旅のことばが説明していても入れます。図鑑は、後で見返すノートだからです。
  - 拾う範囲は、食べ物や物だけでなく、デザイン（模様・工芸・建物の飾りや部分）、音楽・踊り・手のしぐさ、町と場所、神話と言い伝え、ならわし・しぐさ、人の仕事までです。分類は上の `category` の12です（2026-11-25 に、意匠と工芸・町と場所・音楽と踊り・神話と言い伝えを足しました）。
- **入れない**：
  - 主な観光地そのもの（タージ・マハル・レッド・フォートなど）。旅の記録で見返せるためです。門や広間など、観光地の中の部分は入れます。
  - 台本に行がなく、札を置けない言葉。お店の服の説明に出る言葉は、服の欄の `terms` から入れます。それ以外の言葉を入れるには、書く人が台本にその語を出します。
  - 見せる写真も代わりの写真もなく、図にもできないもの。
  - 出典で確かめられない話しか書けないもの。
- **説明の一行**：その土地ならではの事実を一つ書きます。例は「牛：ヒンドゥー教で神聖とされ、インドのマクドナルドには牛肉のハンバーガーがない」です。事実は出典で確かめ、言い伝えや信仰は「〜とされる」「言い伝え」と書きます。
- **クイズの答えになる言葉**：その問いに答えた後の行にだけ札を置きます（例：鏡の間・シティ・パレスの四つの門・最後のムガル皇帝）。説明は、もう答えた問いの範囲にとどめ、別の問いの答えは書きません（例：光と音のショーには、始まった年を書きません。次の問いの答えだからです）。
- **服の説明の言葉**：服を買ったときに入れます。例は、木版プリントのクルタ → クルタと木版プリント、翡翠色のアナルカリ → アナルカリ・チュリダール・ドゥパッター（服の欄の `terms`）です。

#### 全部洗い直すときの進め方（2026-11-25）

インド編で、台本とデータを全部読み直して、85語を足したときのやり方です（2026-11-25）。記録は `journeys/golden_triangle/authoring/research/golden-triangle-glossary-20261113/` にあります。

- `candidates-20261125.md`：候補の一覧
- `briefs/`：担当への頼み文
- `README.md`：入れた言葉と出典

1. **全部読む**：担当（AI）4つに分けて同時に読ませます。分け方は、台本の都市ごとに3つと、台本以外のデータ（クイズの問い・選択肢・解説、観光地と手がかりの説明、行き先の説明、デート、お店、品物、ツアー、ミニゲームの日本語）に1つです。頼み文は `briefs/comb-brief.md` で、次のものを書いて頼みます。
   - 今の図鑑と旅のことばの一覧
   - 拾う範囲（上の「入れる」）
   - 候補ごとに答えてもらうこと：最初に出うる行、台本が説明しているか、クイズとの関係（答えなら、答えた後の最初の行）、写真の見込み、優先度
2. **まとめて確かめる**：重なりをまとめて一覧にします。上位の候補は、クイズの答え・札の行・背景の写真を、自分で読み直して確かめます。
3. **写真と出典**：担当4つに約20語ずつ頼みます。頼み文は `briefs/research-brief.md` と言葉の一覧 `briefs/research-batch-*.md` で、次のものを書きます。
   - 言葉ごとの「へー！」の切り口と、書いてはいけないこと（クイズの答え）
   - 探す語：その土地の言葉の語も（[無料の素材の探し方 7.7](FREE_ASSETS_GUIDE.md#77-その土地の言葉でも探す)）
   - 担当にしてもらうこと：画像を作業用のフォルダに保存すること、結果を決まった形の JSON（言葉・説明の案・画像の出典とライセンス・顔や看板の位置・事実の引用）で書くこと
4. **自分で確かめる**：
   - 届いた画像を一覧の画像（コンタクトシート）にして全部見る
   - 顔・看板・番号札・日時の文字を切り抜くか、ぼかす
   - ライセンスはウィキテキストかページで読む
   - 説明の案を出典の引用と照らし、40字に収め、クイズの答えに触れていないか見る
5. **入れる**：写真の台帳（`journey.data.json` の `tourism/catalog.json` の `assets`）、`images:optimize`、言葉（`::: term` の欄）、札（`# term:`）、服の欄の `terms` の順に入れます。`content:build` の注意と、図鑑のテストを確かめます。
6. **記録する**：入れた言葉と外した言葉、出典、写真の加工を、調査の記録に書きます。

#### 入れるときに気をつけること（2026-11-25、85語を入れて分かったこと）

- **答えの後の行でも、次の問いの答えを書かない**：同じクイズの中で、後の問いの答えを先に言っていないか確かめます。例：ブルハーンプルは1問目の答え（ムムターズが亡くなった町）ですが、説明の「庭に半年ほど葬られた」は2問目の答えです。そのため、札は2問目の後の行に置きました。
- **分かれ道ごとに置く**：同じ文が二つの knot や条件の分かれ道にあるときは、両方に札を置きます（ヴリンダーヴァンの猿・クミンの水）。ビルドは分かれ道を見分けるので、分かれ道ごとの札にも、ある道で先に出会う言葉の分かれ道の後の札にも、注意は出ません（ヌール・ジャハーンは、不正解の道では先の行、正解の道では後の行で初めて出るので、両方に置いています）。
- **場面と言葉を合わせる**：札の行で、実際に何が起きているかを読みます。例：「両手をお椀の形にして差し出した」の行は、ランガルでローティーを受け取る場面でした。そのため、言葉を「カラー・プラサード」ではなく「両手で受け取る」にし、説明でカラー・プラサードに触れました。
- **言葉そのものを説明する**：説明の案が、場所の説明になっていないか見ます。例：「赤い砂岩」の案は塔の説明だったので、石の説明に直しました。「バハイ信仰」の案は礼拝堂の説明だったので、宗教の説明に直しました。
- **名前の読み違い**：カタカナの名前が、日本語の別の言葉に読めないか見ます。例：頭を覆う布の「パトカー（patka）」は、車のパトカーに読めます。そのため、貸し出しの布の呼び名「ルマール」を別名にしました。
- **確かでない話は書かない**：
  - 出典どうしで数字（高さ・年・割合）が食い違うときは、数字を書きません。
  - 出典が百科事典だけで、ほかの資料と食い違う話は、確かな部分だけを書きます。例：孔雀の羽の扱いは、議会の答弁と食い違うので書かず、「国鳥で、法律で守られる」までにしました。
  - 出典が見つからない話は、その言葉を入れません。ただし、見送る前に、その土地の言葉と土地の呼び名でも探します（[無料の素材の探し方 7.7](FREE_ASSETS_GUIDE.md#77-その土地の言葉でも探す)と同じ）。例：「屋上に突き出た鉄筋（後で階を足す備え）」は、英語では中米やアフリカの例と掲示板の書き込みしか出ませんでした。ヒンディー語の「छत पर सरिया」（屋上の鉄筋）で探すと、インドの大手ニュースの解説記事が見つかり、入れられました。
  - 論文は、出版社のページが読めないとき、元になった学位論文を大学の保管庫で探します（同じ例で、デリーの家を調べた修士論文を読みました）。
- **写真を使い回す**：同じ物の写真がもう図鑑にあれば、言葉の欄の `image` を同じにして使い回します。例：「鉄の柱を抱く願掛け」には、デリーの鉄柱の写真を使いました。
- **人と文字は切り抜いて外す**：顔は、ぼかすより先に、切り抜いて外せないか考えます。例：座り込みの写真は、人々を外して横断幕だけにしました。写真に入れた文字や撮影日時（水牛の「agra」、ベンチの日時）も、切り抜いて外します。
- **縮小版の大きさ**：Commons の縮小版が、元画像より大きく（拡大されて）配られることがあります。元の寸法に戻して使い、`modificationJa` には元の寸法を書きます。元の寸法が分からない縮小版は、「幅1280pxの縮小版」とだけ書きます。
- **写真がないとき**：代わりの写真（同じ物の別の場所・関係する物。言葉の欄の `photo_note` に書く）か、自作の図で入れます。自作の図は CC0 の SVG で描き、制作資料に置きます（例：首を揺らすしぐさ・シャグン・頭を覆う布・頭に手を置く祝福・バクシーシ・屋上に突き出た鉄筋）。代わりの写真が、場面と違う土地の人を見下ろすように描いた古い挿絵しかないときも、図にします（バクシーシ）。

### クイズの欄

クイズは、対決の knot か場面（`# scene`）の knot の中の、問題を出す所に「クイズの欄」で書きます（2026-12-04 の台本の形の 4b-2。前は都市のデータファイルの `quizzes`。場面の中のクイズは2026-12-08から。下の「場面の中のクイズと推理クイズ」）。欄は `::: quiz <問題ID>` の行で始め、`:::` だけの行で終えます。中は1行に1つ「名前: 中身」です。欄を置いた所でゲームがクイズの画面を出し、答えると欄の次の行から続きます（`quiz_correct` と `battle_score` が入ります）。

```ink
# speaker: enemy
エジプトは、お返しに何を渡したと思う

::: quiz eg_cairo_citadel_clock_exchange
difficulty: easy
question: 老人は鉄の時計塔を見上げます。「この時計は、フランス王からの贈り物だ」と言います。エジプトは、お返しにフランスへ何を贈ったと言われているでしょう？
answer: フランス軍のための、200頭のアラブ馬。
answer: 城塞の金の玉座。いまはパリの博物館にある。
answer: ルクソール神殿のオベリスク。いまはパリに立っている。
correct: 3
hint: エジプトは、時計よりずっと古い時代の物を差し出した。
right: 時計は1846年ごろ、フランス王ルイ・フィリップから贈られました。…
wrong: エジプトが渡したのは馬でも玉座でもなく、ルクソール神殿のオベリスクでした。…
:::

{ quiz_correct:
    …
}
```

| 名前 | 中身 | 要るか |
| --- | --- | --- |
| `difficulty` | 難しさ `easy` / `medium` / `hard` | 要る |
| `question` | 問題文 | 要る |
| `answer` | 答え。出す順に3つ書く（1つ目・2つ目・3つ目） | 要る（3つ） |
| `correct` | 正しい答えの番号（`answer:` を書いた順の 1・2・3） | 要る |
| `hint` | ヒント | 要る |
| `heroine_hint` | ヒントを彼女の言葉で書いたもの（下） | 任意 |
| `right` | 正解の解説 | 要る |
| `heroine_right` | 正解したときの彼女の一言（下） | 任意 |
| `wrong` | 不正解の解説 | 要る |
| `reveal` | 写真の種明かしの範囲「x y 幅 高さ」（下） | 任意 |
| `reveal_photo` | 種明かしに使う写真（下） | 任意 |
| `reveal_caption` | 種明かしの写真の下の1行（下） | 任意 |

- 問題IDは `<頭>_<観光地>_<要点>`（下の「IDの付け方」）。どの旅行編でも1つずつにします。
- 出典は、旅行編か都市のデータファイルの `sources` に、問題IDごとに書きます（`"sources": { "<問題ID>": [ { "publisher", "title", "url", "checkedAt", "claimType", "claimJa" } ] }`。1つ以上。`claimType` は `documented_fact` / `interpretation` / `legend`）。出典のない問題、どの問題にも当たらない出典、同じ問題の出典を2か所に書くことは、`content:build` が止めます。
- 欄は、都市フィナーレの knot（すぐ上に `::: battle` の欄を置いた `# scene: battle` の knot）か、種類のない場面（`# scene`。観光地のクイズの場面と特殊戦もこれ）の knot の中に書けます（ほかの種類の knot、手伝いの knot `<バトル>_claim`・`<バトル>_press`・`<場面>_claim` などには書けません）。場面の中の欄は、下の「場面の中のクイズと推理クイズ」。knot の中の欄が、書いた順に1問目・2問目…になり、その相手のクイズ（ID は相手の欄の `quiz`、観光地・都市フィナーレかどうかは相手の欄の `landmark`・`scope` のとおり）になります。通常戦は3つ、都市フィナーレは5つ書きます。どの道でも欄を順に1回ずつ通るように書きます（枝の中に欄を置いて、通らない道があると `content:build` が止めます）。
- `-> quiz(1) ->` は書けません（ビルドが欄から作ります）。欄は Ink としては読まれず、行番号はそのまま（エラーの行は台本の行）です。
- クイズは日本語だけで書きます（2026-12-04のユーザー判断。英語の段階・語の意味はなくした。英語版の英文は、その英語の台本のクイズの欄に書く：上の「英語版の訳」）。解答前の会話で正解を明かさないようにします。
- 正解の位置（1・2・3）が偏らないようにします。

クイズは会話の続きの形で出ます（2026-11-28）。問いは相手の台詞として会話の窓に、3つの答えは会話の選択肢と同じく窓の上に並び、答えた後は正しい選択肢と（不正解なら）選んだ選択肢だけが残って「○ 正解！」などの印が付き、解説（`right` / `wrong`）は地の文として窓に出ます。解説は、答えの選択肢が見えたまま読まれる前提で、正しい答えを繰り返さずに書いてかまいません。ヒントは、ヒロインの小さな顔と吹き出しで、答えの選択肢の上にいつも出ます（開くボタンはありません。顔で分かるので、吹き出しに名前や「耳打ち」の見出しは出しません。2026-11-19のユーザー判断）。`hint` は地の文のままでかまいません（彼女の言葉としてかぎかっこで囲んだりはしません）。問いごとに、次の2つを任意で書けます（書かなければ今までどおり）。例は見本の編の `cities/mihon/smp_mihon_clock_tower.ink` の通常戦のクイズの欄。

- `heroine_hint`：ヒントを彼女の言葉で書いたもの。書くと、`hint` の代わりにこれが吹き出しに出ます（`hint` も必須のまま書きます）。
- `heroine_right`：正解したとき、ヒントと同じ所（選択肢の上）に、彼女の顔と名前つきの吹き出しで出る短い一言（不正解では出ません）。得点や関係の値は出しません。答えた後の会話（クイズの欄の後の行）とは別で、そちらは「相手の反応を見る」の後に流れます。

どちらも彼女の台詞なので、[キャラクターバイブル](../docs/09_HEROINE_CHARACTER_BIBLE.md)に照らして1〜2文で書きます。吹き出しで彼女の言葉と分かるので、かぎかっこは要りません（書いたとおりに出ます）。名前はベタ書きしません。ヒントで正解そのものを言わないようにします。

答えの後に、対決の観光地の写真で「どこを見れば見え方が変わるか」を示せます（写真の種明かし。2026-11-11、任意）。問いに次の2つを書くと、会話の窓の解説の下に、その対決の観光地の写真（観光地の欄の `image_asset`。対決の背景と同じ写真）が小さな枠で出て、書いた範囲へゆっくり寄り、範囲を枠で囲みます（動きを減らす設定では寄らずに、すぐ囲みます）。写真の下に出典は出しません。対決の背景と同じ写真なので、上の帯の≡メニューの「画像の出典」で確かめられます（2026-11-15）。正解でも不正解でも出ます。書かなければ今までどおりです。例は見本の編の `cities/mihon/smp_mihon_clock_tower.ink` の通常戦の第1問。

- `reveal`：写真の中の範囲。観察の手がかりの `region` と同じく写真全体を1とする、左上の x・y と幅・高さを、空白で区切って4つ書きます（例 `reveal: 0.41 0.23 0.18 0.26`）。写真の外にはみ出す範囲と、幅・高さが0の範囲は `content:build` が止めます。都市フィナーレの問い（観光地の写真がない）と、観光地の写真が `tourism/catalog.json` にない問いにも書けません（止まります）。範囲が写真の7割より大きいときは寄らずに囲むだけ、小さいときも2.4倍より寄りません。
- `reveal_photo`（任意、2026-11-30）：種明かしに使う写真。対決の観光地の観察の写真（欄の `image_asset` か、データファイルの `observationImageAssetIds`）のどれかを書きます（例：大列柱室の写真の柱を囲む）。書かなければ観光地の `image_asset`。`reveal` なしには書けず、観光地の観察の写真でない写真は止まります。範囲はこの写真の中の範囲です。
- `reveal_caption`：写真の下の短い1行の説明（例「見本の時計塔の針は、今も三時を指したまま（架空の見本）。」）。`reveal` がなければ出ません。解説を写さず、写真のどこを見ればよいかを書きます。

範囲は、解説の内容が写真のその場所で確かめられる所にします（史実・解釈・伝説の区別は解説と出典のとおり）。写真を差し替えて構図が変わったら、範囲も見直します。クイズのほかの項目と同じく、書き足したり直したりすると、その対決の途中のセーブは再開できなくなります。

### 敵・バトルの項目

クイズの相手は、対決の knot のすぐ上の `::: battle <対決ID>` の欄に書きます（上の「登録の欄」。まとめた後のカタログでは `battles/catalog.json` の `battles`）。欄の ID と `title`、`description`、`enemy_name`、`enemy_title`、`enemy_description` は対決と人物の識別・表示。相手の名札（`enemy_title` の役どころと `enemy_name` の名前）は、相手の名前が初めて出る `# speaker: enemy` の行に `# cutin: name` を書くと、少しのあいだ出ます（「場面の演出の札」）。任意の `enemy_quote` を書くと、名札に相手の一言が1行添えられます（書いたとおりに出るので、台詞ならかぎかっこも書きます。例は見本の編の `cities/mihon/smp_mihon_clock_tower.ink` の `::: battle` の欄）。`landmark`、`background` は観光地・登録済み背景への参照、`quiz` はその対決のクイズのIDです（クイズの問題は、すぐ下の knot のクイズの欄。場面の `story` は、すぐ下の knot なら書きません）。対決の会話は1本の流れ（下）で書きます。`format` はAでは省略可能、B/Cは明示。任意の `portrait` は既存で定義済みの表示種別に限られます。新規の立ち絵種類には実装作業が別途必要です。

B/Cの `reasoning`（欄に書けないので、都市のデータファイルの `battles/catalog.json` の、対決のIDの項目に書く）には `kind`（Bは `contradiction`、Cは `connection`）、0から数える `roundIndex`（何問目の前で資料を選ぶか）、候補 `caseClueIds`、正解 `correctClueIds` を記入します。正解証拠はBが1つ、Cは異なる2つを順不同で組み合わせます。証拠は未発見でもケース資料として開けるよう候補に含めます。3択の正解はクイズの欄で別に指定します。主張・追及・資料の後の台詞は、対決のInkに書きます（下）。

`format` を省くとA（ふつうのクイズ）です。Bは欄に `format: B` と、データファイルに `reasoning.kind: "contradiction"`、Cは `format: C` と `reasoning.kind: "connection"` を書きます。`caseClueIds` は観光の `clues` を使い回す証拠のID（3〜5枚）で、Cの正解の2枚は順不同で判定します。推理の結論は、その次のクイズの欄の `correct:` で決めます。証拠の選択と3択の採点は別で、証拠だけで3択に答えることはしません。台詞はInk、証拠と条件はJSON、判定と保存はTypeScript、入力と描画はReactが持ちます。ビルドは、形式と推理の種類、証拠の枚数・重なり・正解が候補に入っているか、証拠IDと観光地が合うか、問いの位置の範囲、主張の knot と止まる所を確かめます。正しい証拠と結論が理屈のうえで1つに決まるかは、出典と脚本でも照らし合わせてください。

推理クイズを特殊戦として本編に置くには、観光地の欄に `scene: <場面>` を書き、その場面（推理クイズのある `# scene`）と同じIDの地図の出来事を置きます（2026-12-08、[場面を1つにする](../docs/17_ONE_SCENE.md)の段階2c-2。前の `::: story_battle` の欄はなくなりました）。地図に出る条件は、その場面の頭の `# when:` です。都市フィナーレを特殊戦の後にしたいときは、フィナーレの `when:` に `done <場面>` を書きます（`when:` のないフィナーレは、特殊戦を待ちません）。

新しい通常のクイズは、3つのクイズの欄を書いた場面（`# scene`）を用意し、観光地の欄の `scene:` でその場面を指して、出典を `sources` に書くだけで遊べます（画面を直す必要はありません）。今の数は、ミラノが7セット（観光地4、推理クイズB・C各1、都市フィナーレ1）、インドが都市ごとに5セット（観光地4、都市フィナーレ1）です。正解の位置（A・B・C）が偏らないようにします。日本語の導入や、証拠を示せたときの台詞が、続く問題の答えを直接教えていないか、史実が正しいかは、脚本のレビューでも確かめます。

### 対決の会話を1本の流れで書く（段階5）

対決の会話は、上から下へ1本に流れるInkに書きます。見本の編の4本（`cities/mihon/smp_mihon_clock_tower.ink` の `smp_mihon_main_clock_tower`・`smp_mihon_finale_battle`、`cities/mihon/smp_mihon_market.ink` の `smp_mihon_special_b_market`、`cities/mihon/smp_mihon_library.ink` の `smp_mihon_special_c_library`）が手本です。

- 置き場所は、その場所の場所のファイルの knot（頭の札は `# scene: battle`）です。場所のファイルは、1行目が `INCLUDE modules.ink` で、`VAR` を書きません（ゲームが用意する呼び口と変数。Inkyで見るときは `src/story/modules.ink` の写しを隣に置く）。
- クイズの欄（上の「クイズの欄」）を置いた所で、ゲームがクイズの画面（ヒント・答え・正誤と解説）を出します。正誤の画面から進むと、`quiz_correct`（その問いの正誤）と `battle_score`（そこまでの正解数）が入って続きます。欄は書いた順に第1問・第2問…で、どの道でも順に1回ずつ通ります（通常戦は3問、都市フィナーレは5問。通らない欄のある道は `content:build` が止めます）。最後の `-> END` の後に結果の画面が出ます。
- 呼び口の後の最初の行は、場面の始まりと同じく、話し手と背景（`# speaker:`・`# background:`）を書き直します（書かないと地の文になります）。
- クイズ・正誤の画面・資料を選ぶ画面・結果の画面の絵は、呼び口（結果なら `-> END`）の前の行の背景のままです（上の帯の場所の札も同じ。2026-11-13）。話が宿の路地や市場へ移ってからクイズを出すと、クイズもその場所で出ます。対決の背景（対決の欄の `background`）に戻したいときは、呼び口の前の行でその背景を書きます。観光地の写真がある対決は、今までどおりどの画面も観光地の写真です。
- 正解の余韻（2026-11-13）：クイズの欄の後、正解の枝（`{ quiz_correct: … }`）には、次へ進む前に少なくとも1行、相手かヒロインの反応か、その場所の見え方が変わる一言を置きます（正解をすぐ次の話題で流さない）。
- 特殊戦B・Cでは、`-> reasoning ->` が資料を選ぶ画面です。`reasoning.roundIndex` のとおり、`roundIndex` 番目のクイズの欄の後・次の欄の前に置きます（`roundIndex: 1` なら第1問の後）。
  - 主張は手伝いの knot `<バトル>_claim` に書き（`=== smp_mihon_special_b_market_claim ===` … `->->`）、止まる所の前に `-> <バトル>_claim ->` で流します。手がかり帳の「主張」は、ゲームがこの knot の相手の台詞を読んで出します。`<バトル>` は対決の knot の名前です。ゲームは手がかり帳のためにこの knot（と下の `<バトル>_press`）だけを読むので、その中（そこから呼ぶ knot の中も）には選択肢もクイズ・推理の呼び口も書けません（届くと `content:build` が knot の名前を出して止めます）。主張の文の名前（`{player_name}` など）は、流れと同じく設定した名前で出ます。
  - 主張の後に、反論の前置き（ヒロインの「待って」など）をそのまま続けて書けます。ほかの台詞と同じく1行ごとに保存されます。
  - 止まる所は `- (stop)` の次の行に `-> reasoning ->` と書きます。戻ると `reasoning_action` が `"press"`（Bの追及）か `"evidence"`（資料）で、資料なら `evidence_result` が `"success"` か `"failure"` です。追及や違う資料の文の後に `-> stop` と書くと、止まる所へ戻って選び直せます。書かなければ次の問いへ進みます（どちらにするかは作者が決めます。見本は戻る形）。正しい資料の後は `-> stop` を書かずに進みます（戻ってばかりで終わりに届かない流れは `content:build` が止めます）。資料は得点を変えません。
  - 追及の文を手伝いの knot `<バトル>_press` に書いて `-> <バトル>_press ->` で流すと、手がかり帳の「追及で聞いたこと」にもその文が出ます。追及の文を流れの中（`{ reasoning_action == "press": … }` の中）にそのまま書いても遊べますが、そのときは「追及で聞いたこと」に出ません。
  - 画面では、主張の前の最後の行と、反論の前の主張の最後の行に「次へ進む」が出て（自動送りもそこで止まる）、主張と反論の間、手がかり帳の問題は資料で答える問題を出し、反論の行の間は上の帯の手がかり帳を出しません（ゲームが、行が主張の knot から来たかを見て決める）。

```ink
::: quiz smp_mihon_market_b_q1
（第1問の欄）
:::
# speaker: enemy
{ quiz_correct: ……そう、三時はただの時刻じゃない|三時は三時よ }
-> smp_mihon_special_b_market_claim ->
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> smp_mihon_special_b_market_press ->
    -> stop
}
{ evidence_result == "failure":
    # speaker: enemy
    それは今年の帳面よ。昔の話をしているの
    -> stop
}
# speaker: enemy
三時の欄……。昔の人も、好きな時間に買いに来てたのね
::: quiz smp_mihon_market_b_q2
（第2問の欄）
:::
```

- 会話の中に日本語の選択肢を書けます（`* [「…」 # option: <ID>]` と、そのすぐ次の行の札。書き方は道中交流・会話と同じ「選択肢の札」）。札（関係値・お金・フラグ・品物・噛み合いの `# profile:` など）は、その対決を初めて遊ぶときだけ、1回の対決の中で選択肢ごとに1回だけ当たります（同じ止まる所へ戻ってもう一度選んでも、遊び直しても当たりません）。`# later` は書けません。どの選択の場にも、何も要らない選択肢か、頭の札などで保証された選択肢を1つは置きます（`content:build` が確かめます）。

### 場面の中のクイズと推理クイズ（2026-12-08）

種類のない場面（`# scene`）の中にも、クイズの欄と推理クイズを書けます（[場面を1つにする](../docs/17_ONE_SCENE.md)の段階2a）。見本の編の `cities/mihon/smp_mihon_library.ink` の `smp_mihon_library_records`（図書室の訪問の後の場面）が手本です。

- クイズの欄（上の「クイズの欄」）を置いた所で、会話の窓の中にクイズ（問い・ヒント・3つの答え・正誤と解説）が出ます。答えの後の「次へ」で、欄の次の行から続きます。欄は knot の中に書いた順に1問目・2問目…で、どの道でも順に1回ずつ通るように書きます（通らない欄のある道は `content:build` が止めます）。数は自由です（1つでもよい）。
- 戻ると `quiz_correct`（その問いの正誤）と `quiz_score`（その場面でここまでに正解した数）が入ります。点数で変わる反応は `{ quiz_score == 2: … }` のように台詞で書きます。
- 問いを出すのは、場面の人物（`# person:`）です（名札にその人の名前と「Quiz」の印が出ます。対決と同じ）。人物のない場面では、欄の前の行の話し手の名前が出ます。
- 結果の画面はありません。場面は最後の行で終わります。場面の中のクイズは、クイズの記録（クイズの相手の成績）には入りません。相手の紹介は、相手の最初の台詞に `# introduce: <人物ID>` を書きます（すぐ下）。
- **相手の紹介 `# introduce: <人物ID>`**（2026-12-08、docs/17 段階2c-1）：その行で、名札のカットインが、人物の欄の役どころ（`title`）・名前（`name`）・ひとこと（任意の `quote`。書いたとおりに出るので、台詞ならかぎかっこも書きます）の紹介になります（前の対決の欄の `enemy_title`・`enemy_name`・`enemy_quote` の名札と同じ見た目）。ふつうは相手が初めて話す行に、`# speaker:` と一緒に書きます。名札を兼ねるので `# cutin: name` と同じ行には書けず、携帯（`# phone:`）・手紙（`# letter:`）の行にも書けません。登録していない人物ID・`heroine` などの決まった話し手は `content:build` が止めます。人物の説明（`description`）は、紹介ではなく旅の記録の「出会った人」に出ます。
- 問題の出典は、対決の問題と同じく、データファイルの `sources` に問題IDで書きます。クイズの欄か推理クイズのある場面には、場面そのものの出典（`# sources: none` か、データファイルの `scenes/catalog.json` の `sources`）は要りません（2026-12-08、docs/17 段階2c-1。対決と同じく、問題と手がかりの出典が事実を支えます）。書いてもかまいません。
- 写真の種明かし（`reveal`）は、観光地のクイズの場面（下）では、`reveal_photo` を書かなければその観光地の `image_asset` です。ほかの場面には観光地の写真がないので、`reveal_photo` に観光地の観察の写真を書いたときだけ使えます（書かないと止まります）。
- **観光地のクイズの場面**（2026-12-08、[場面を1つにする](../docs/17_ONE_SCENE.md)の段階2c-2）：観光地の欄に `scene: <場面>` を書くと、その場面がその観光地のクイズになります（前の `battle:` と `::: battle` の欄の通常戦・特殊戦は、この形になりました）。同じ都市の、`# at:` のない種類のない場面（`# scene`）を指し、1つの場面は1つの観光地のクイズです。場面のIDは、話（`::: episode`）のIDと別にします（話のIDは地図の出来事のID）。訪問の順 `order` の `scene` の所で始まります（`order: guide scene observe`。書かなければ案内・観察・クイズの順）。相手は場面の頭の `# person:` で、名札の紹介は `# introduce:`（上）です。話の観光地なら、場面を初めて終えたときに話を終えます。話のない観光地の場面は特殊戦（推理クイズB・C）で、場面と同じIDの地図の出来事を置き、地図に出る条件は場面の `# when:` です。訪問の `# priority: after battle` の場面は、このクイズの場面の後に流れます（札の書き方は今のまま）。
- 推理クイズ（B・C）は、資料を示す所に `-> reasoning ->` を書きます（場面の knot に1回。止まる所 `- (stop)` と `-> stop` の書き方は、上の「対決の会話を1本の流れで書く」と同じ）。資料と正解は、データファイルの `scenes/catalog.json` の、その場面のIDの項目に `reasoning` として書きます（`kind`：`contradiction` か `connection`、`caseClueIds`：候補3〜5枚、`correctClueIds`：Bは1枚・Cは2枚）。何問目の後かは書きません（その前に置いたクイズの欄の数で決まります）。

```json
"scenes/catalog.json": {
  "schemaVersion": 1,
  "scenes": [
    { "id": "smp_mihon_library_records", "sources": [ … ],
      "reasoning": { "kind": "contradiction",
        "caseClueIds": ["smp_obs_mihon_clock_tower_hands", "smp_obs_mihon_library_weather", "smp_obs_mihon_library_diary"],
        "correctClueIds": ["smp_obs_mihon_library_diary"] } }
  ]
}
```

- 主張は手伝いの knot `<場面>_claim` に書きます（`<場面>` は場面の knot の名前。手がかり帳の「主張」には、人物の台詞（`# speaker: <人物ID>`）だけが出ます）。追及（Bだけ）は `<場面>_press`。どちらにも選択肢・クイズの欄・推理の呼び口は書けません。戻ると `reasoning_action`（`"press"` か `"evidence"`）と `evidence_result`（`"success"` か `"failure"`）が入ります。資料は得点を変えません。
- 資料は、場面の都市の観光地の手がかり（`::: clue`）から選びます。見つけていなくても、推理の間は手がかり帳で読めて選べます。

### 地図から行く場面・続く場面・数・都市クリア（2026-12-08）

[場面を1つにする](../docs/17_ONE_SCENE.md)の段階2b で作った書き方です。見本の編の `cities/mihon/smp_mihon_square.ink`（広場のひと回り）が手本です。

- **地図から行く場面**：種類のない場面（`# scene`）で `# at:` を書かないものは、データファイル（`<都市>.data.json`）の `travel` の `events` に、場面と同じIDの出来事を書くと、地図から行けます。地点・時間・入場料・時間窓は、出来事に今どおり書きます（`category` は段階5まで `main` と書きます）。地図に出る条件は場面の頭の `# when:`・`# until:`、繰り返しは `# repeat:` です。`# repeat: always` の場面は、終えた後も地図に残ります。
- **話**：地図から行く場面に題（`# title:`）を書くと、その場面は「話」になります。場面が始まるとき題名の札（題と地点の名前・写真）が出て、初めて終えたとき「完」の判が押され、セーブから再開したときの前回までのあらすじにも題と写真が出ます（あらすじの文はありません）。2回目からは札も判も出ません。題のない場面と、`# then:` で続く場面は話になりません。
- **続く場面**：場面の頭か選択肢の札に `# then: <場面>` を書くと、その場面を終えたすぐ後に、その場面へ続きます（同じ都市の、`# at:` のない場面。続く先の `# when:`・`# repeat:` は読みません）。続く先の `# on_done:` の支払いと帰りの交通費が足りないときは、その選択肢は選べません。ツアーの途中では書けません。地図から行かない場面は、どこかの `# then:` から続く必要があります（どちらからも届かない場面は `content:build` が止めます）。
- **場面の前後**：`# at: scene <場面>` で、`# at:` のない場面の前（`# priority:` が負）と後（正）に場面を置けます。地図から行く場面には、今どおり `# at: place <地点>` の場面も合います。
- **数**：`# on_done: count <名前>` は、場面を終えるたびに、その名前の数を1つ足します（「また今度」の選択肢で終えたときは足しません）。条件 `count <名前> >= N`・`count <名前> <= N` で読みます（足したことのない数は0）。場面の中の `cond("count … >= 2")` は、今の場面の分をまだ足していない数を読みます。数の名前は宣言しません（どこかの `# on_done: count` に書いた名前だけを条件に書けます）。
- **都市クリア**：`# on_done: clear`、または選択肢の札 `# clear` は、その場面の都市をクリアにします（クリアした都市からは出発できます）。今の旅行編の都市は、都市フィナーレのクイズでクリアになります（段階2c で、エピローグの場面の札へ移します）。

## 恋愛とInk

### デートで訪れる観光地

観光・発見・バトルを持つメイン観光地と、デート中に訪れる行き先は別のデータです。デート先のために敵・クイズ・観光エピソードを作る必要はありません。将来、メイン観光地と同じ場所をデートで再訪する場合も、同じ場所を指すデート先を登録できます。

1. 行き先を `::: destination <行き先ID>` の欄（安定したID、日本語の名称 `name`、短い `description`、`background`。デートの欄の隣に。デートのない行き先は都市の台本 `cities/<都市>/<都市>.ink` に）で登録し、英語の名称 `nameEn` と事実 `facts` を、その都市のデータファイル `cities/<都市ID>/<都市ID>.data.json` の `romance/date_destinations.json` の同じIDの項目に書きます（上の「登録の欄」）。事実ごとに `publisher`・`title`・`url`・`checkedAt`・`claimType`・`claimJa` を記録し、実際に資料の該当箇所を確認してください。事実・解釈・仮説・伝説は既存の観光資料と同じ区分を使います。
2. 権利を確認した写真を `journeys/<旅行編ID>/content/cities/<都市>/photos/tourism/`（どの都市とも決めない写真は旅行編の `photos/tourism/`）に置き、`journeys/<旅行編ID>/content/journey.data.json` の `tourism/catalog.json` の `assets` に実寸・作者・出典URL・ライセンス・加工内容を登録します。同じ旅行編の `romance/presentation.json` の背景から `imageAssetId` で参照し、必要なら `imagePosition` の x / y を0〜100で指定します。写真家の権利だけでなく被写体の権利も確認してください。近隣の風景を使う場合は実際の場所を代替テキスト・クレジットに明記します。確認できる画像がない場合は `fallback: "neutral"` を使います。出典は会話中の操作メニューから確認できます。出典のある写真ではなく Dreamscape のために作った絵（品物のアイコン、タイトルの絵など）は `tourism/catalog.json` に登録せず、その旅行編の `presentation/own-artwork.json` に配信時のパスを1行ずつ書きます（共通の `public/` に置く絵は `content/presentation/own-artwork.json`）。配信するどの画像も、どちらか一方に登録されていないと `npm run content:build` が「出典のない画像」で止まります（アルバムの絵 `photos/album/` だけは登録しません。上の「写真の札」。[技術設計](../docs/02_TECH_ARCHITECTURE.md#画像の出典と自作の絵)）。
3. 通常デートの欄（`::: date`）に `destination` と開く条件 `when`（か knot の頭の `# when:`。どちらか一方）を書きます。デートの都市と行き先の都市（どちらも欄を置いた都市のフォルダで決まります）、双方の背景IDを一致させます。訪問後に開放する通常デートでは、`when` にそのエピソードだけを書けます（例：`when: episode milano_galleria_episode`）。交際後も同じ短編を遊べる場合は `allow_after_ending: true` を書きます。
4. Inkには、その場所で見られるものや出典を確認した小話を、ヒロインの関心や会話に自然につなげて書きます。選択にかかわらず観光を楽しめるようにします。選択をデートの欄の `choice_count` の回数（ふつう2回）書き（選択肢はふつう3つ。数は自由）、選択肢には `# option:` と、噛み合いの `# profile:` を付けます。思い出を残すときは `# memory:` を書き、その思い出を `::: memory <思い出ID>` の欄（`title`・`description`。`# memory:` を書いた knot のすぐ上）で登録します。必要な表情は `# emotion:`、無言の反応は `# reaction:` で指定します。既存の恋愛進行に新イベントを必須条件として追加するかは、別途慎重に検討してください。
5. `npm run content:check` でIDの重複、都市・エピソード・背景の参照、出典形式、全分岐と効果を確認し、スマートフォンの画面と脚本をレビューします。

### 関係の空気を会話へ反映する

新しい確率リアクション付き恋愛Inkは `relationship_tone`、`relationship_tone_before`、`relationship_tone_after` を文字列変数として宣言します。使用できる値は `reserved`、`strained`、`comfortable`、`guarded_attraction`、`warm`、`romantic_tension` です。冒頭では `relationship_tone`、選択の反応では `romance_result` と `relationship_tone_after` を使えます。数値や閾値をInkに書かず、共通本文を中心に少数の違いを作ります。内容検証で分岐とIDを確認し、文章と人物らしさは人間がレビューしてください。

### 通常デートのデータ

デートは、デートの knot のすぐ上の `::: date <デートID>` の欄に書きます（上の「登録の欄」。まとめた後のカタログでは `romance/date_catalog.json` の `dates`）。欄のIDと `title`、`description`、`background` はイベント、表示文、背景です（章 `chapter` と脚本 `story` は、欄を置いた都市のフォルダとすぐ下の knot で決まるので書きません）。`kind` は通常なら `normal`。`min_romance_stage`、`min_affection` と開く条件 `when` は開始条件で、`destination` と閉じる条件 `until` は必要な場合のみ（`when`・`until` は `# when:` と同じ書き方で1行ずつ。部品は[条件の書き方](#条件の書き方)）。通常デートも、ほかのデートを遊んだことを開く条件（`when`）にできます。条件を書かない通常デートは順不同で、最初に選んでも成立させます。期間限定イベントには `until` で終了条件を指定できます（例：`until: episode milano_last_supper_episode`。一度地図に出た特別な出来事も、`until` が真になると閉じます）。`repeatable` は同じデートをもう一度遊べるかで、制作者がデートごとに決めます。通常デートは `false`、関係修復のデート（`recovery`）はふつう `true` です（下の「関係修復のデート」）。告白も、ほかのデートと同じく返事にかかわらず1回で思い出になるのが基本で、`false` にします（2026-11-13。ミラノ編・インド編の告白はどれも `false`。インド編は都市ごとに告白のデートがあるので、保留・拒否の後は後の都市の告白で告白し直せます）。`true` にした告白は、保留の後も拒否の後も、そのデートの条件がそろえばもう一度選べます。拒否の後に、新しい通常デートか再交流を終えるまで告白を待たせるかは、制作者がデートごとに決めます（2026-11-15）。待たせる告白には、開く条件に部品 `date_since_rejection`（JSON は `{ "dateSinceRejection": true }`。[条件の書き方](#条件の書き方)）を書きます。後の都市の告白も、繰り返せる告白も同じです（例：インド編のアーグラとジャイプールの告白の頭の `# when: date_since_rejection`。インド編のデリーには告白のデートを置きません。2026-11-20）。書かない告白は、断られた直後でも、ほかの条件がそろえば選べます。`reward_only_once` は効果の重複防止、`needs_deferred` は告白保留後の条件、`choice_count` / `effect_count` は各経路の選択・効果回数です。検証の文脈 `validationContexts` だけは欄に書けないので、都市のデータファイルの `romance/date_catalog.json` の同じIDの項目に書きます。

関係修復のデート（`recovery: true`、2026-11-15）：悪い結果が重なっても関係を築き直せる短い場面です。置くかは旅行編ごとに決めます（ミラノ編の `milano_recovery_01`。インド編にはありません）。**いつ地図に出るかも、ほかのデートと同じく `when`・`until` に書きます**（2026-11-15のユーザー判断。ゲームは決まりをかけず、条件を書かなければ、ほかの条件がそろう間いつでも出ます）。ミラノ編は、告白を断られた後にデートを1回終えたら出るように、次のように書いています（2026-11-29のユーザー判断。前は「通常デートを今始められない」ときに出していたが、APがなくなって通常デートを全部遊び終えるまで出なくなったため改めた）。

```
when: episodes milano >= 1
when: rejected
when: date_since_rejection
```

上から、ミラノのエピソードを1つ終えた・最後の告白で断られた・断られた後に新しい通常デートか再交流を終えた、です（部品は[条件の書き方](#条件の書き方)）。`when: not normal_date_available` の1行を足すと、通常デートを選べる間の理由の文は「今は別のひとときを選べます。」になります。関係修復のデートは、一度地図に出ても「出た」と記録しないので、`when` が偽になると地図から消えます。終えた回は3回までデートの数（恋の段階と告白の条件）に数え、断られた後に終えると `date_since_rejection` が真になります。通常デート（`kind` が `normal`）には付けられません（1回の完了が通常デートと再交流の2回に数えられるので、`content:build` が止めます）。選択の数・効果は自由です。繰り返さない（`repeatable` が `false`）か、2回目から選択の効果を当てない（`reward_only_once` が `true`）と、関係を築き直せないままになることがあるので、`content:build` が注意に出します（止めません）。

彼女の返事（`kind: answer`、2026-11-13）：保留の後に告白し直す場面がない所（最後の都市や1都市の旅行編）に、彼女から返事をする場面を置けます。主人公はもう一度告白せず、彼女が誘って先に話します。デートの欄に `needs_deferred: true` が要り（保留中にだけ出ます）、いつ出るかは `when`（knot の頭の `# when:` でも）に書きます。保留の後に一緒の時間を置いてください（例：インド編の `cities/jaipur/gt_jaipur_hotel_hub_dates.ink` の `gt_jaipur_date_answer` は、夜にしか出ない告白の後の `# when: time day` で次の日以降の昼。ミラノ編の `cities/milano/milano_darsena.ink` の `milano_answer_01` は、夜にだけ出る「今日は返事をしない日」を遊んだ後の昼）。返事は、場面を始めたときの関係の状態から、告白が成立する条件を満たせば `accepted`、満たさなければ `rejected` で、Inkには告白と同じ `confession_result` で渡します（`deferred` にはなりません）。告白と同じく、`# profile:` とミニゲームは書けず、knot の中の選択の回数が `choice_count` です。`validationContexts` は `confessionResult` に `accepted` と `rejected` の両方を書き（`deferred` は書けません）、`confessionReady` は `accepted` のときだけ `true` にします。成立すると、告白の成立と同じく「交際開始」の画面と交際エンディングになります（思い出は、その道の選択肢の `# memory:` で残します）。返事が出ると、「待って」の後のデートと彼女の返事は地図から消えます。`content:build` は、`needs_deferred` がない、旅行編に告白のデートがない、検証の文脈が合わないときに止めます。Debugの「デート」からも開けます（保留を記録した状態から始まり、Debugの関係値が返事を決めます）。

新しい通常デートは、Inkとデートの欄、都市のデータファイルの `travel` の `events`・効果を足すだけで、行き先の一覧と会話の画面に出ます。行き先に出る地点名・イベント名・説明もJSONにあり、Reactにイベントごとの文言を足す必要はありません。`kind` は `normal` / `special` / `confession` / `reassurance` / `answer` です。通常は `choice_count: 2`、無料のイベントは必要に応じて0〜2回の選択にできます。`effect_count` は各経路で期待する効果の数です。`validationContexts` には、関係の段階、告白の結果、引用する `memoryId`、交際の状態を書き、その文脈ごとに全分岐を検証します。告白は成立・保留・拒否の文脈をすべて書きます。通常デートは文脈ごとに9経路（3択×2回）、選択の機会が1回のイベントは文脈ごとに3経路です。

次の目標の札（任意、2026-11-13）：デートの knot の頭（場所のファイル）に `# hint: <一言>` を書くと、Debugモードがオンの間だけ、そのデートの開く条件（`# when:` か `when`）がかなうまで、街歩きの札の列の行き先の後ろに、鍵のかかった灰色の札としてその一言が出ます（制作者の確認用。選んでも出発できず、新しい札の演出もしません。読み上げは「まだ行けません：<一言>」）。**遊ぶ人には出ません**（2026-11-13のユーザー判断）：まだ行けない行き先は列に並ばず、開いたときに新しい札として加わります。出るのは書いた一言だけで、いつ・なぜ開くかはゲームが足しません。札を書かなくても、遊ぶ人に見えるものは同じです。例は見本の編の時計塔の広場のデート（`# hint: 時計塔の番人と話したあとで`）。一言が空のとき、デートでない場面に書いたとき、デートの欄の `hint` と両方に書いたときは `content:build` が止めます。開く条件のないデート・関係修復のデートの札（出ません）と、関係の値でも開くデートの札（開かずに消えることがあります）は注意に出ます。

`effect_catalog.json` の各 `id` と任意の `memoryId` はInkの `# effect:` に対応します。新しい台本では、選択肢の札（`# profile:`・`# memory:`・`# rel:`）で同じことを直接書けます（ビルドが選択肢ごとの表にします。ミラノ編・インド編のデートは場所のファイル（`cities/<都市>/` の `.ink`）の札で書いています。例：`cities/delhi/gt_delhi_lodhi_garden.ink`、告白は `cities/milano/milano_darsena.ink` の `milano_confession_01`）。告白を除く恋愛選択には `responseProfileId` を指定し、`content/romance/response_profiles.json` のリスク特性から選びます。`responseProfileId` を指定した選択の関係値は確率判定で決まり、固定の `affectionDelta`・`trustDelta`・`sparkDelta` は使われません。`affectionDelta` は `0` とし、`trustDelta`・`sparkDelta` は書きません。台詞と選択の性格に合うプロフィールを選び、全段階をレビューしてください。思い出は `::: memory <思い出ID>` の欄に `title`・`description` を書いて登録します（`# memory:` を書いた knot のすぐ上）。Stage・告白条件は `progression.json` で管理し、特定デートIDを条件にしません。

Inkの `VAR player_name` / `heroine_name` / `player_address` は設定名を受け取ります（`player_address` は関係の段階に応じた敬称つきの呼び方）。`player_name_latin` は主人公の名前のローマ字です（2026-11-16。ひらがな・カタカナの名前はヘボン式で、長音は書かず、「ん」はいつも n（たいち→Taichi、ゆうき→Yuki、じゅんぺい→Junpei）。ローマ字で入れた名前はそのまま。漢字の名前は、タイトルや「ゲームの設定」で名前を入れたときに打ったかなの読みから作ります（2026-11-17。読みの欄は画面に出さず、入力中にかなを拾います。読みが名前に合わない・拾えなかった（貼り付け・予測変換、変換した字を消して打ち直したときなど）ときは空の文字列）。旅先で名前を英語の文字で書く場面に使い、空のときの書き方も分かれ道で書きます（`{ player_name_latin != "": … - else: … }`。例：インド編の `cities/jaipur/gt_jaipur_inserts.ink` の `found`）。録音した声の行には書けません。恋愛の場面では、`romance_stage`、過去の思い出を引く `memory_callback`、告白が成立する状態かを示す `confession_ready` も使えます。段階・告白の条件の計算はTypeScriptが行い、Inkには結果だけを渡します。`# speaker: narrator` / `heroine` / `player` / `enemy` / 登録した人物のID（[Inkで会話と演出を作る](#inkで会話と演出を作る)）、`# background: 登録済みID`、`# emotion: 登録済みID` を使い、本文はふつう日本語で書きます（英語の台詞や選択肢も書けます。ビルドは止めません）。デートの `* [選択肢]` と各分岐直後の札（`# option:` と `# profile:`）、`->` の合流例は見本の場所のファイル `cities/mihon/smp_mihon_clock_tower.ink` のデート `smp_mihon_date_tower_square` を参照。通常デートは3択を2回、各選択肢のすぐ次の行に `# profile:` を1つ置き、`romance_result` の positive と negative それぞれで異なる人物らしい反応を書きます（`romance_result` と `affection_delta`・`trust_delta`・`spark_delta` は `modules.ink` が宣言します）。確率計算と乱数はInkに書きません（デートのファイルの `RANDOM`・`SEED_RANDOM`・`LIST_RANDOM` とかき混ぜ `{~…}` は `content:build` が止めます。順に出す `{…|…}`・`{&…|…}`・`{!…}` は書けます）。告白は確定的な別契約です（場所のファイルの告白は `# profile:` も結果の `# effect:` も書かず、始めたときにゲームが関係状態から決めた `confession_result` で返事を分けます。デートの knot の中の選択の回数が `choice_count` です。例：インド編の `cities/agra/gt_agra_hotel_hub_dates.ink`）。告白のデートの knot の選択肢には、告白しない選択肢を置けます（選択肢のすぐ次の行に `# withhold`。2026-11-20）。選ぶと返事は決まらず、告白の記録はデートの前のままで、デートは遊んだことになります（繰り返さない告白なら、その都市ではもう告白できません）。告白のデートの knot の選択肢にだけ書け、ほかに書くと `content:build` が止めます。告白したかを後で読むときは、告白する選択肢に `# set:` でフラグを立てます（例：インド編の `gt_agra_confessed`）。彼女から先に告白する場面も、告白のデートとして書けます（例：`cities/jaipur/gt_jaipur_hotel_hub_dates.ink` の `gt_jaipur_date_her_confession`）。案内とバトルには恋愛effectを置きません。バトルの会話は1本の流れで書きます（[対決の会話を1本の流れで書く](#対決の会話を1本の流れで書く段階5)。クイズの欄でクイズを出し、戻ると `quiz_correct`・`battle_score` で分岐する）。場所のファイル（`cities/<都市>/`）では、変数はゲームが用意する `modules.ink` が宣言するので、`VAR` を書きません。案内にも選択肢と効果の札を書けます（読み直しでは当てない）。特殊戦の主張（`<バトル>_claim`）・追及（`<バトル>_press`）・証拠成功／失敗（`evidence_result` の分かれ道）の例は見本の `cities/mihon/smp_mihon_market.ink`（B）と `cities/mihon/smp_mihon_library.ink`（C）にあります。

会話中の無言リアクションは、通常はInkの `# reaction:` で指定します。脚本を変えずに演出を付けるときは、各旅行編の `presentation/dialogue-reactions.json` に外から指定することもできます（今はどの旅行編も使っていません）。外部指定では固定台詞の完全一致が必要で、変数を含む行には指定できません。脚本を更新した場合、参照先の消えた旧指定は検証時に警告されます。

漫符IDは `question`、`exclamation`、`interrobang`、`anger`、`sweat`、`blush`、`gloom`、`dizzy`、`music`、`heart`、`sparkle`、`sleep`、`sigh` です。`exasperated` は呆れの表情で、画像が未登録の衣装では同じ衣装の `neutral` を使います。演出は対象人物が表示されている間だけ現れ、ゲームの進行や保存には影響しません。台詞ごとに機械的に付けず、必要な瞬間を選んでください。

順不同のデートで過去の出来事を参照する場合、Inkで `EXTERNAL has_memory(memory_id)` を宣言し、`has_memory("登録済みmemoryId")` を使います。引数は固定の登録済みIDだけで、任意コードを実行せず状態も変更しません。基本本文は思い出がなくても成立させ、`validationContexts` の `memoryIds` で思い出あり・なしの両方を検証します。`romance_stage` と `ending_reached` に応じた反応、告白の `confession_result` も各文脈を登録してください。

### ミニゲーム（任意、2026-11-13）

選択肢の組の代わりに、遊ぶ人が短いミニゲームを遊び、その結果で選択肢が決まるようにできます。Ink の選択肢の組が出る所なら、どの場面でも書けます（場所のファイルのデート・道中交流と差し込みの場面・観光案内・到着・エピローグ・ツアーの区間・バトルとフィナーレの会話。その knot から呼ぶ手伝いの knot の中も同じ）。選択肢のすぐ前の行に `# minigame: <ゲーム>` を書き、すぐ後にゲームの結果ごとに1つずつ選択肢を書きます。選択肢の `# option:` は結果のIDにします。画面には選択肢の代わりにゲームの「構える」などのボタンが出て、遊び終えると、結果のIDの選択肢を押したのと同じに選びます。その後はふつうの選択肢と同じです（効果の札、デートの `# profile:` の噛み合い、セーブ、ログ）。選択肢の文は画面に出ませんが、何が起きたかが分かる文にします（例「最後の一球：まっすぐ打ち返した」）。

ゲームの一覧・遊び方・結果のID・札の引数・絵の名前・使っている場面は、Debug の「ミニゲームの見本」（`?debug` の場面の確認の下）に出ます。そこで、物語なしに自分で・おまかせの各結果で・動きを減らして遊べます。ゲームの一覧の元は `src/minigames/registry-list.ts`（1ゲーム1行）で、どのゲームをどの場面で使っているかは、`content:build` が書く `src/content/generated/minigame-uses.json` と、[13 ミニゲームの仕組み](../docs/13_MINIGAMES.md#22-エンジンと皮) の「作ったもの」の表にあります（下の例はクリケットの打席 `cricket_batting`。結果 `six`・`over_wall`・`edge`・`bowled`・`no_swing`、おまかせの既定 `six`）。

旅行編の物語に書いたゲームは、旅を終えた後の「ミニゲーム集」（旅の音楽室の隣）にも、1ゲーム1行で自動で並びます（2026-11-20）。そこでは、その場面の最初のゲーム（`prefix` の無い札）の絵と引数で、ゲームが始まるときに向かいに立っている人と一緒に遊びます。書く人が足すものはありません。

```ink
# speaker: heroine
# emotion: serious
# minigame: cricket_batting auto over_wall
本気で投げるから。本気で打ってね
* [最後の一球：まっすぐ打ち返した # option: six]
    # profile: bold
    -> gt_agra_mehtab_bagh_ball_six ->
* [最後の一球：横へ高く打ち上げた # option: over_wall]
    # profile: honest
    -> gt_agra_mehtab_bagh_ball_over_wall ->
（edge・bowled・no_swing も同じように1つずつ）
```

札の形は1つです：`# minigame: <ゲーム> [auto <結果>] [prefix <語>] [bg <背景>] [art.<名前> <絵>] [retry yes] [<キー> <値>]…`（順は自由、同じキーは1回）。

- `auto <結果>`：≡メニューの「ゲームの設定」の「旅」にある「ミニゲームをおまかせにする」がオンのとき、ゲームは押さずに進み（画面を押すとすぐ結果へ）、この結果になります。書かなければゲームの既定。今の文の流れに合う結果を書きます。
- `prefix <語>`：同じ場面で同じゲームをもう一度遊ばせるとき（`# option:` は場面の中で1つずつなので）、そちらの選択肢の `# option:` を `<語>_<結果>`（`prefix again` なら `again_six` など）にします。
- `bg <背景>`：遊ぶ間の背景の絵。`# background:` に書ける背景のIDです（その旅行編の `romance/presentation.json` の `backgrounds`）。書かなければ、その場面の今の背景のまま。
- `art.<名前> <絵>`：ゲームが用意した絵の枠（例：クリケットの `art.pitch` は打者の目から見た空き地、`art.bowler` は投げるヒロインの全身）に、旅行編の絵を入れます。絵は旅行編か都市の `photos/minigames/<絵のID>.webp`（png・jpg・jpeg も可。人物や物の枠は背景が透明な webp か png）に置き、その旅行編の `presentation/own-artwork.json` に載せます。背景の枠（Debug の部屋で「背景」と出る枠）には、その旅行編の `tourism/catalog.json` の `assets` に出典つきで登録した写真のIDも書けます（出典・権利の一覧に、ほかの写真と同じく出ます。人物や物の枠には書けません）。書かなければ、ゲームの絵（CSS で描いたもの）のまま。
- `retry yes`：遊び終えた後の結果のカードに「もう一回」を出します。物語の本番は、書かなければ1回きりです（練習のあるゲームは、本番の前に「練習する」で、本番より短く簡単な練習を1回遊べます。練習が終わると、そのまま本番が始まります）。選ばれるのは「次へ」を押したときの結果だけです。
- そのほかのキーは、ゲームごとの引数です（ゲームが決めます。キーと説明は Debug の部屋とエラーの文に出ます）。クリケットにはありません。
- 状態で変えたいときは、`cond()` の分かれ道に札を書き分けます。札は選択肢の組の前の最後の行に付いていれば、どの分かれ道からでもかまいません。
- 結果の数はゲームごとに決まっていて、使い所で減らせません。分けたくない結果は、選択肢を同じ所へ合流させます。

結果と効果の決まり：

- 結果は遊び方（押した時刻など）だけで決まり、乱数は使いません。点数や値段などの数は物語に渡しません。値段の交渉のような場面は、値段の段を結果にして（例：`buy_map`・`fair_map`・`decline_map`）、選択肢ごとに `# money:` を書きます。
- 結果の選択肢には、その場で選べることが保証される札なら何でも書けます。ゲームは持ち物に関係なく結果を選ぶので、`# requires:`・品物を渡す・使う・`# money:` の支払いは、場面の頭の `# when:` か、そこへ来る道の上で真と読んだ `cond("…")` で保証します（その道で先に払った・渡した分は引かれます）。`# then: move` は保証されません。
- ただし、ゲームが「代わりの結果」を持つ結果は、保証しなくても書けます。その結果の選択肢を今選べないとき（お金が足りないなど）、遊びは代わりの結果を取ります（それも選べなければ、その代わりへ。おまかせも Debug の結果のボタンも同じ）。例：ラージューの地図の値段 `raju_haggle`（`cities/jaipur/gt_jaipur_jaigarh_fort.ink`）は、決めた値段を払います（`buy_map` ₹50・`fair_map` ₹40・`haggle_map` ₹30、`decline_map` は払わない）。払えない値段は次に安い値段に、どれも払えなければ「買わない」になります。どの結果が代わりを持つかは、Debug の部屋の「選べないことにする」に出ます。代わりの結果をたどって、いつも選べる結果に届かないときは `content:build` が止めます。
- 関係値はゲームが動かしません。動かすのは、作者が結果の選択肢に書いた札（`# profile:`・`# rel:`）だけです。デートの knot の選択肢の組の代わりなら、どれにも `# profile:` が要ります（噛み合い。`choice_count` に数えます）。結果は腕前でなく「どう遊んだか」という態度にすると公平です。場面の中のゲーム（手伝いの knot・差し込み・案内・バトル）には、ふつう `# rel:` を書きません（書くなら結果ごとに別の軸にし、どれか1つが得にならないようにします。ビルドでは止めず、台本の点検で見ます）。失敗の結果も、面白いか意味のある場面にします。
- 「また今度」（`# later`）を書ける場面なら、結果の選択肢にも書けます。おまかせの結果を `# later` の選択肢にすると、おまかせではその場面がいつまでも終わらないので、`content:build` が注意を出します。
- 遊び方は、ゲームが決めた流れで全てのゲームが同じです：説明のカード（題・何をどうするか・手の絵・長さ）→（練習 →「次は本番！」）→ 3・2・1・スタート → 遊び → 「そこまで！」→ 結果のカード（★はゲームによって出ます。表示だけで、物語には渡りません）→「次へ」（何もしなければ2.5秒で進みます）で結果の選択肢を選びます。結果のカードのヒロインの一言は、ゲームの定義に書いてあり、すぐ後の物語の台詞と重ならない短い一言です（どの分かれ道とも食い違わないように）。
- セーブに新しいものは増えません（選択肢の所で保存され、ゲームの途中で読み込み直すと、ゲームを最初から遊びます）。遊んでいる間に別のタブへ移ると、時間で進むゲームは止まり、戻ると「続ける」が出ます。「中断する」（Esc）で、何も選ばずに開始のボタンへ戻れます。Debugモードがオンの間は、開始のボタンの下に結果ごとのボタンが出ます。

書けない所：告白のデート（その knot と手伝いの knot。気持ちの答えが腕前や運で決まったように見えないように。告白の前後の差し込みの場面 `# at: date <告白>` には書けます）、クイズの問い・推理の資料を選ぶ所とその呼び口（クイズの欄・`-> reasoning ->` のすぐ前）、カタログの道中交流（テストだけが使う形）、特殊戦の主張・追及の手伝いの knot。

次のときは `content:build` が止めます：ないゲーム（ゲームの一覧を出します）、結果に無い `auto`、`prefix` の形の誤り、知らないキー・同じキーが2回・値の無いキー・ゲームの引数に合わない値（そのキーの説明を出します）、無い背景や絵・その旅行編のものでない絵・人物の枠に jpg、選択肢に `# minigame:` を書いた、行の後に別の行が続いたり場面が終わったりして選択肢がすぐ来ない、選択肢が結果と1つずつ合わない（足りない・余分・`# option:` のない選択肢）、結果の選択肢が選べないことがあり、ゲームの代わりの結果をたどっても、いつも選べる結果に届かない、書けない所に書いた（告白のデートは理由を言います）、おまかせの結果をたどると、ほかの選択肢の組を通らずに同じゲームへ戻る（おまかせで進めなくなります）。

例：インド編のメヘターブ・バーグのデート（`cities/agra/gt_agra_mehtab_bagh.ink`）。最後の一球の結果がデートの2回目の噛み合いで、振らなかったとき（`no_swing`）は、ソニアの「もう一球」の後、手伝いの knot `gt_agra_mehtab_bagh_another_ball`（`prefix again`、場面の中の選択）でもう一度だけ打ちます。噛み合いは1回の打席で1回だけです。新しいゲームを作る人の手順は [13 ミニゲームの仕組み](../docs/13_MINIGAMES.md#7-ゲームを足す手順作る人へ) にあります。

## 条件の書き方

デートの開く条件 `when`・閉じる条件 `until`（デートの欄）と、道中交流の頭の札 `# when:`・`# until:` は、共通条件管理システムの同じ部品で書きます。ゲームは条件を1つの関数（`src/domain/conditions.ts` の `meets`）で判定し、条件が真になっても何も記録しません。条件を書かなければ「条件なし」です。下の表の部品は、どれも使えます。地図に出る条件（エピソード・特殊戦の欄の `when`）と、場面のInkの頭の札 `# when:`・`# until:`・`# requires:` も同じ部品です。登録の欄と頭の札では、部品を文字で1行に1つ書きます（例：`when: episode milano_galleria_episode`。欄の `when` はすべて、`until` はどれか。書ける文字は下の「場面の中の分岐」）。JSON（データファイル）では下の表の形で書きます。場面のInkの中では、同じ部品を文字で書いた `cond("…")` で分岐できます（下の「場面の中の分岐」）。

条件は、キーが1つだけのオブジェクトです。組み合わせは入れ子にできます。

| 組み合わせ | 書き方 | 真になるとき |
|---|---|---|
| すべて | `{ "all": [条件, 条件, …] }` | 全部が真（空にはできない） |
| どれか | `{ "any": [条件, 条件, …] }` | どれかが真（空にはできない） |
| ではない | `{ "not": 条件 }` | 中の条件が偽 |
| いくつ以上 | `{ "atLeast": { "count": 2, "of": [条件, 条件, 条件] } }` | `count` 個以上が真（`count` は1〜`of` の数） |

| 部品 | 書き方 | 読む記録 |
|---|---|---|
| エピソードを終えた | `{ "episodeCompleted": "<エピソードID>" }` | 終えたエピソード |
| 都市のエピソードをいくつ終えた | `{ "episodesCompleted": { "city": "<都市ID>", "atLeast": 1 } }` | その都市のエピソード（フィナーレを含む）の数。`atLeast: 1` がデートの標準（旧「章」） |
| 都市をクリアした | `{ "cityCompleted": "<都市ID>" }` | クリアした都市 |
| バトルを遊んだ | `{ "battlePlayed": "<バトルID>" }` | 一度でも戦ったバトル（勝ち負けは問わない） |
| 観光地を訪れた | `{ "landmarkVisited": "<観光地ID>" }` | 訪れた観光地 |
| 案内を読んだ | `{ "guideRead": "<観光地ID>" }` | 最後まで読んだ観光案内 |
| 場面を終えた | `{ "sceneDone": "<場面ID>" }` | 「また今度」以外で終えた場面（`# scene`） |
| 場面を見た | `{ "sceneSeen": "<場面ID>" }` | どの選択肢でも最後まで見た場面（「また今度」も） |
| デートを遊んだ | `{ "datePlayed": "<デートID>" }` | 遊んだデート |
| エピローグを読んだ | `{ "epilogueViewed": "<都市ID>" }` | 読んだ都市のエピローグ |
| エピローグが始まった | `{ "epilogueStarted": "<都市ID>" }` | その都市のエピローグを読んでいる間と、読んだ後（2026-11-15。エピローグの中で書き足す品物の行などに。例：カムラのメモの6行目） |
| 品物 | `{ "item": { "id": "<品物ID>", "is": "held" } }` | 品物の状態（下の表） |
| 時間帯 | `{ "time": "day" }`・`{ "time": "night" }` | `day` は9:00〜18:00、`night` は18:00から眠るまで（21:00の一日の終わりに休むときの、宿へ向かう移動と宿の「眠る前」の場面も夜） |
| この都市の何日目 | `{ "cityDay": { "atLeast": 2, "atMost": 3 } }` | 都市に着いた日が1日目。`atLeast`・`atMost` の片方だけでもよい |
| 旅の何日目 | `{ "journeyDay": { "atLeast": 5 } }` | 旅の暦（旅行編の `startWeekday`）がある旅だけ。暦のない旅ではいつも偽 |
| 曜日 | `{ "weekday": [5, 6] }` | 月曜が0。暦のある旅だけ |
| 乗った回数 | `{ "rides": { "mode": "<乗り物ID>", "atLeast": 2 } }` | この都市で、これまでにその乗り物に乗った回数（徒歩は数えない） |
| 借りた | `{ "rented": "<乗り物ID>" }` | この都市で借りた乗り物 |
| （なくした：都市のバトルをいくつ遊んだ） | `battlesPlayed` は2026-12-08（段階2c-2）でなくした。観光地のクイズは場面なので、`{ "sceneDone": "<場面ID>" }` か `episodesCompleted` で書く | その都市の地図に出るバトル（フィナーレを除く。勝ち負けは問わない）を遊んだ数。場面の中のクイズは数えない（`seen`・`done` で読む） |
| 関係の値 | `{ "relationship": { "axis": "affection", "atLeast": 3 } }` | 親しさ `affection`・信頼 `trust`・恋愛の意識 `spark` の今の値（`atMost` も。負の数も書ける）。プレイヤーには、値も、条件が満たされたかも見せない |
| 使えるお金 | `{ "money": { "atLeast": 300 } }` | 旅行予算から帰りの交通費の取り置きを引いた額（`atMost` も） |
| 恋の段階 | `{ "romanceStage": { "atLeast": 2 } }` | 今の段階（1〜4。`atMost` も） |
| 交際している | `{ "couple": true }` | 告白が成立した |
| 断られた後にデートをした | `{ "dateSinceRejection": true }` | 告白を断られてから、新しい通常デートか再交流を終えた。断られていないとき（最後の返事が断りでないとき）も真。関係値は読まない（2026-11-15。拒否の後に待たせる告白に書く） |
| 断られた | `{ "rejected": true }` | 最後の告白の返事が断りだった（2026-11-29）。告白し直して保留・成立になれば、成り立たなくなる |
| 終えたデートの数 | `{ "datesCompleted": { "atLeast": 1 } }` | 旅全体で終えた通常デートと、再交流（3回まで）の数。恋の段階と告白が数えるのと同じ数（`atMost` も。0 も書ける）。関係値は読まない（2026-11-15） |
| 今告白すれば受け入れられる | `{ "confessionReady": true }` | 関係の値（親しさ・信頼・恋愛の意識）と終えたデートの数が、`romance/progression.json` の告白の条件を満たす。**隠れた関係値を読む**部品で、プレイヤーには値も、条件が満たされたかも見せない（2026-11-15。関係修復のデートなどに） |
| 通常デートを今始められる | `{ "normalDateAvailable": true }` | この都市の通常デート（`kind` が `normal`）のどれかを今始められる：条件がそろい、まだ遊んでいない（移動・営業時間は数えない。ほかの場面の途中は偽）。通常デートの条件には書けない（自分を読み続けるので、`content:build` が止める）（2026-11-15。関係修復のデートなどに） |
| フラグ | `{ "flag": "<フラグID>" }` | 場面の `set:`・`on_done: set` で立てたフラグ（`::: flag` の欄で宣言する。どの都市でも読める） |
| 会った | `{ "met": "<人物ID>" }` | 頭の `# person:` にその人の名前がある場面を見た（人物の欄 `::: person`） |
| 名前付きの条件 | `{ "condition": "<名前>" }` | `progression/story.json` の `conditions` に名前を付けて書いた条件 |
| 手がかりを持っている | `{ "clue": "<手がかりID>" }` | 手がかり帳に記録した手がかり（観察で見つけた・会話で聞いた。2026-11-18）。地図の条件に書くと、`content:build` の詰みの判定が、渡す場面・見つける観察が届くかを見ます |
| ツアーをその販売で予約した | `{ "tourOffer": { "tour": "<ツアーID>", "offer": "<販売ID>" } }` | そのツアーを、その販売（`tours` の `offers` の `id`）で予約している間と、参加している間（2026-11-26。買い方で行程の場面を書き分ける）。ツアーが終わると偽なので、後の場面で読むときは、ツアーの場面で `# set:` のフラグを立てます |
| 数 | `{ "count": { "name": "<名前>", "atLeast": 2 } }` | 場面の `# on_done: count <名前>` が足した数（`atMost` も。足したことのない数は0。2026-12-08） |
| 服を持っている | `{ "outfit": "<服ID>" }` | お店で買った服と、場面の `# outfit:` で手に入れた服（服の欄 `::: outfit`。2026-11-26） |

品物の `is` は5つです。

| `is` | 真になるとき | 読める場所 |
|---|---|---|
| `obtained` | 一度でも手に入れた（今の状態は問わない） | どこでも |
| `held` | 今持っている | その品物の都市の条件だけ。旅の間持ち歩く品物（`"carry": "journey"`）は、同じ旅の後の都市の条件でも読める（ほかの場所では持てないので、ビルドが止める） |
| `gifted` | 渡した | どこでも |
| `used` | 使った | どこでも |
| `left_behind` | 都市を出るときに置いてきた | 同じ旅の、品物の都市より後の都市の条件だけ（品物の都市の中では決して真にならないので、ビルドが止める）。持ち歩く品物は置いていかないので、どこでもビルドが止める |

例（期間限定の特別な出来事。ガッレリアを終えてから、最後の晩餐を終えるまで）。デートの欄では：

```
when: episodes milano >= 1
when: episode milano_galleria_episode
until: episode milano_last_supper_episode
```

同じ条件を JSON で書くと：

```json
"when": { "all": [ { "episodesCompleted": { "city": "milano", "atLeast": 1 } }, { "episodeCompleted": "milano_galleria_episode" } ] },
"until": { "episodeCompleted": "milano_last_supper_episode" }
```

- デートは `when` が真で、`until` が偽で、恋愛の欄（`min_romance_stage`・`min_affection`・`needs_deferred`）を満たすときに開きます。一度地図に出た特別な出来事も、`until` が真になると閉じます（`needsDeferred` のデートは、保留が終わると閉じます）。始めた後のデートは、セーブを読み込み直しても条件を調べ直しません。
- デートが開かない理由の文は今のままの順です（`when` のすぐ下の部品で、都市のクリア → エピソード → `until` → 断られた後の待ち（`dateSinceRejection`。「新しいひとときを過ごしてから、もう一度話せます。」） → 通常デートを選べる（`not normalDateAvailable`。「今は別のひとときを選べます。」） → そのほか）。ゲームは条件の中身や関係値を理由に出しません。Debugだけが、満たしていない部品を表示します。
- 道中交流を置く時点は、Inkの頭の札 `# at:`・`# priority:` で書きます（[場面の時点と順番](../docs/02_TECH_ARCHITECTURE.md#場面の時点と順番)）。
- `npm run content:build` が止めるのは、形の誤り、存在しないID、旅行編が宣言していない乗り物（徒歩も数えない）、読める場所でない品物の `held`・`left_behind`、入手元のない品物、通常デートの条件（名前付きの条件の中も）の `normalDateAvailable`、互いを読み合って輪になる名前付きの条件（判定が終わらなくなる）です。止めずに注意として知らせるのは、決して満たされない条件（`never-offered`：観察だけで調べる交流が自分の観光地のエピソードやバトルを条件にしている、同じ旅の後の都市の進行を前の都市で読む、暦のない旅の `journeyDay`・`weekday`、互いを待つデート）と、行き先へ向かう移動で崩れうるデートの条件（`date-condition-trip`：地図は出かける前の状態で読み、着いた後は読み直さずに始まるので、着く頃には条件が成り立っていないことがある。例：昼だけのデートに夕方に出ると、夜に始まる。移動は時計を進め、乗った回数を足し、お金を減らすだけなので、`when` の昼（`time: day`）・お金の下限（`money` の `atLeast`）と、`until` の夜・乗った回数・お金の上限だけを知らせる。夜は眠るまで続くので、`when` の夜は知らせない（2026-11-29）。出来事の `endWindows` がどれも18:00までに終わるデートの時間帯も知らせない。時間や曜日で限るデートは、出来事の時間窓 `startWindows`・`endWindows` と、行き先の `openingWindows`・`closedWeekdays` で書けます。例：ジャイプールの返事のデート `gt_jaipur_date_answer` の `endWindows`（18:00までに終わる））です。

### 場面の中の分岐

場面（案内・到着・エピローグ・対決の会話・道中交流・デート）のInkの中では、`cond("…")` で、条件が今満たされているかを読んで分岐できます（統一イベント設計の段階2a）。文字は、道中交流の頭の札 `# when:` と同じ書き方で、部品を1つ書きます（前に `not` を付けられます）。`cond` は真か偽だけを返し、数はInkに渡りません。読むだけで、何も変えません。

```ink
{ cond("rel affection >= 3"): 「また来ようね。」 | 「次は、どこへ行く？」 }
* {cond("money >= 300")} [Let me buy you a coffee.]
  # speaker: heroine
  「じゃあ、窓ぎわの席で。」
* [Let's just walk.]
  # speaker: heroine
  「うん、川のほうまで。」
- -> END
```

- `cond` の宣言（`EXTERNAL cond(text)`）と、Inkyで下書きを見るための代わりの関数（いつも偽）は、場所のファイルの1行目の `INCLUDE modules.ink`（`src/story/modules.ink`）にあるので、場面には書きません。代わりの関数はInkyだけが使い、ゲームは本当の値を渡します（宣言を自分で書いた1つの場面だけのファイルの形は、[台本の形](../docs/16_SCENARIO_FORMAT.md#4c-5-で作ったもの2026-12-04)の4c-5 でなくしました）。
- 書ける文字：`item <品物> held`（`obtained`・`gifted`・`used`・`left_behind`）、`seen <交流>`・`done <交流>`、`visited <観光地>`・`guide <観光地>`、`battle <バトル>`・`episode <エピソード>`・`city <都市>`、`episodes <都市> >= 1`、`date <デート>`・`epilogue <都市>`・`epilogue_started <都市>`、`time day`・`time night`、`day >= 2`（`<=` も）、`journey_day >= 5`、`weekday 5,6`、`rides <乗り物> >= 1`・`rented <乗り物>`、`rel affection >= 3`（`trust`・`spark`、`<=` も）、`money >= 300`（`<=` も）、`stage >= 2`（`<=` も）、`couple`、`date_since_rejection`、`rejected`、`dates >= 1`（`<=` も）、`confession_ready`、`normal_date_available`、`flag <フラグ>`、`met <人物>`、`condition <名前>`、`clue <手がかり>`、`tour <ツアー> by <販売>`、`outfit <服>`、`count <名前> >= 2`（`<=` も）、`comment <投稿>.<コメント>`（SNS のコメントが届いた）・`liked <投稿>`（主人公が SNS の投稿にいいねしている。[SNS の仕様](SNS_PLAN.md)）。それぞれ上の表の部品と同じ意味です。
- 引数は、引用符で囲んだ文字だけです（変数や式は書けません）。
- `npm run content:build` は、`cond` の文字を頭の札と同じ読み方で条件にし、ほかの条件と同じ検査（形・存在しない名前・品物の都市など）をして、誤りがあれば止めます。そのうえで、代表の組み合わせ（全部偽・全部真・1つだけ真）で、全部の道が最後まで進むかを確かめます。全部の組み合わせは確かめません。
- 選択肢を選んだ直後の行の `cond` は、その選択肢の効果（品物を渡した・関係の値が変わった など）の後の状態を読みます。
- 「払えるなら払う、払えなければ払わない」は、`cond("money >= N")` で先に分けて書きます（2026-11-18）。

```ink
{ cond("money >= 500"):
    -> deposit
- else:
    -> short_of_money
}
= deposit
* [手付金を払う # option: pay_deposit]
    # money: -500
    （払う行）
- -> leave
= short_of_money
（払えずに話が流れる行。お金は動かない）
-> leave
```

  `# requires: money <= 499` の選択肢を `# money: -500` の選択肢と並べると、どちらの選択肢もその道で選べると保証されないので、`content:build` の全分岐の歩きが止めます（A10）。`cond("money >= 500")` で分ければ、その道では使えるお金500が保証されます（`money` の条件と選択肢が選べるかは、同じ使えるお金を読みます）。差し込みの場面の頭の `# on_done: money -500` は、払えないと場面ごと出なくなるので、この形には使いません。
- 関係の値の条件は制作者が書くものです。プレイヤーには、条件が満たされたかも見せません。Debugモードがオンの間だけ、場面の上に、今の場面の `cond` の文字ごとの真偽を出します。
- 特殊戦の反論（段階5から）では使えません。ビルドが止めます。

## 章・都市と進行

都市エピローグの `# speaker: enemy` は、そのエピソードの欄の `battle` が参照する対戦相手の名前で表示します。ほかの登場人物の言葉は、その人を人物の欄（`::: person <人物ID>`）で登録して `# speaker: <人物ID>` で書きます（[Inkで会話と演出を作る](#inkで会話と演出を作る)）。到着会話でも、主人公（`player`）と対戦相手（`enemy`。その都市のフィナーレの対戦相手の名前で表示）を話者にできます。到着・エピローグ・会話・寄り道の場面の頭に `# person: <人物ID>` を書き、その人物を人物の欄に絵（`character`：`presentation/characters.json` の人物ID）付きで登録しておくと、その人が最初に話したとき（または `# reaction: enemy,…` を付けたとき）から場面の終わりまで、ヒロインの向かいにその絵が立ち、`# speaker: enemy` の行にはその人の名前（欄の `name`）が出ます。絵のある人物を2人以上書いたときは、先に書いた人です（例：インド編の `cities/delhi/gt_delhi_hotel_hub.ink` のエピローグ。2026-11-11のユーザー判断）。また、`# speaker: <人物ID>` で話す人に絵（`character`）があれば、デートやバトルを含むどの場面でも、その台詞からヒロインの向かいに立ちます。ほかの絵のある人が話すまで残り、`# speaker: enemy` で場面の相手に戻ります（バトルでは相手の絵と入れ替わります）。携帯と手紙の行では出ません。ヒロインは、デート・観光案内・到着とエピローグ・バトルの会話では最初から立ち、会話と寄り道では、自分が話す最初の行（表情の札がなければ、ふだんの顔で）か、`# reaction: heroine`・地の文の表情の札から場面の終わりまで立ちます。携帯と手紙の行はその場で話す行ではないので、それだけでは彼女を立たせません（彼女がまだその場にいない場面は、こう書けます）。途中で舞台から下ろすときは、その行に `# leave: <人物ID>` を書きます（`# leave: heroine` と `# leave: enemy` も書けます。2026-11-13のユーザー判断）。その行から絵が下がり、上の決まりでまた出るまで戻りません（ヒロインは自分の行か `# reaction: heroine` などの合図、人物はその人の台詞、`enemy` はその台詞か `# reaction: enemy`、バトルの相手はクイズでも。最初から立つ場面でも、下ろした後は自分から出るまで戻りません）。その人自身の台詞に書くと、去りながら舞台の外から言ったことになります（舞台にいなかった人の台詞に書くと、その人の絵は出ず、舞台の外の声になります。ただし1人ずつ立つので、それまで向かいにいた人も下がり、向かいは空きます）。2人とも下ろすときは、1人ずつ2つ書きます。どの場面の画面でも同じです（デート・観光案内・到着とエピローグ・ツアーの移動・バトルの会話・会話と寄り道）。ヒロインが下りて1人だけ立つときは、その人が真ん中に立ちます（バトルの会話では、それぞれ自分の場所に立ったままです）。バトルで相手を下ろすと、相手の場所は、相手か絵のある人が出るまで空きます（例：場面の最初の行に `# leave: enemy` を書くと、地の文で場所を見せてから、相手の最初の台詞で相手が出ます）。クイズ（問題・答え・解説）の間は、これまでどおり相手が立ちます。見せ方だけの札で、文も声の台本も変わりません。登録していない人物ID（`narrator`・`player` も）は `content:build` が止め、その行で舞台にいない人（まだ出ていない・もう下りた・絵のない人）を書くと注意が出ます（例：インド編の `cities/delhi/gt_delhi_hotel_hub.ink` のエピローグの「アマンが帰ったあと」、`cities/delhi/gt_delhi_inserts.ink` の駅の検札係、`cities/agra/gt_agra_agra_fort.ink` の観光案内のツアーの客）。舞台に立つ人が話す行では、その人が少し前に出て、もう1人は少し暗くなります。地の文・主人公・絵のない人・携帯と手紙の行では、誰も暗くなりません（2026-11-13のユーザー判断）。名前を名乗る前の呼び名（「老人」など）を別の人物IDにしているときは、両方の欄に同じ `character` を書きます（例：インド編の `gt_delhi_bangla_old_man` と `gt_harbans`）。人物の任意の `title`（役どころ）は、`# cutin: name` の名札に名前と一緒に出ます。向かいに2人を並べて立たせたいところは、[場面の演出の札](#場面の演出の札任意2026-11-11)の `# together:` を書きます。

### 道中の交流

現在の小さなミラノの寄り道は、観光地の場所のファイル（`journeys/milano/content/cities/milano/`）の knot に書き（出典は `scenes/catalog.json`）、品物は都市の台本 `journeys/milano/content/cities/milano/milano.ink` の `::: item` の欄で登録します（ガッレリアの願掛けも2026-11-13に場所のファイルへ移し、カタログの `encounters` は空です）。交流・選択肢・品物のIDは安定したものにし、土地の事実を言う場面の出典は `scenes/catalog.json` に書きます。選択肢は日本語で書きます（英語版の英語は英語の台本 `.en.ink`）。品物は欄を置いた都市のフォルダの都市のものになり、入手・所持条件・贈与・使用・Inkからの参照を同じ都市の場面に限ります。旅の間持ち歩く品物（欄の `carry: journey`）だけは、入手はその都市のまま、所持条件（`item … held`。`# when:`・`# requires:`・`cond("…")` のどれでも）・贈与・使用を旅の後の都市でも書けます（Inkの `has_item_status` は、今どおりその都市の品物だけ）。入手都市のクリア後も使える機会を設けてください。メモや手紙のように文字が書かれた品物は、品物の欄に任意の `lines`（1行に1つ、同じ名前をくり返す）で書かれている行を書くと、持ち物を開いたときに説明の下へ順に出ます。物語の途中で書き足される行は、欄でなくデータファイルの `encounters/catalog.json` の同じIDの項目の `linesJa` に、`{ "textJa": "…", "when": 条件 }` と書くと、条件を満たした後だけ出ます（2026-11-11のユーザー判断。`linesJa` を書く品物は、欄に `lines` を書きません）。価格や展示・人物はゲーム内の設定です。旅の予算と品物は別に扱います。メイン観光・都市フィナーレ・デートが地図に出る条件に品物やお金を書くかは制作者が決め、書いたときは、どの都市もクリアできる道が残るようにします（`content:build` と探索テストが確かめます）。条件を書かない都市やデートは、購入しなくても続けられます。

道中交流は、観光地の時点で始まります。交流のInkの頭に札（`at: visit <観光地>`・`priority:`・`when:`・`until:`・`repeat:`）を書くと、本筋の前（`-1` など）・観察の後（`after observe`）・本筋の後（`+1` など）に置けます（見本の編では、時計塔の場面を場所のファイル `cities/mihon/smp_mihon_clock_tower.ink` の knot に書いている。ミラノ編のガッレリアの願掛けのほかの交流も、観光地の場所のファイルの knot に `at: visit <観光地>`・`priority: after observe`・`when:` を書いている）。

場所のファイルの場面（`# scene`）は、観光地のほかの時点にも置けます（段階4）。`# at:` に書けるのは次のとおりです。

| 書き方 | 時点 | 負の数（前） | 途中 | 正の数（後） |
|---|---|---|---|---|
| `date <デート>` | デート | デートの前 | `after date`：デートの後、「交際開始」の画面の前 | 画面の後（画面がなければデートの後） |
| `finale <都市>` | フィナーレ | バトルの前 | `after battle`：結果の後 | 結果の後 |
| `epilogue <都市>` | エピローグ | エピローグの前 | — | エピローグの後 |
| `depart <都市>` | 都市の出発（次の都市があるときだけ） | 品物を置いていく前（まだ渡せる・使える） | — | なし（次の都市の `arrive` の負の数に書く） |
| `arrive <都市>` | 到着（最初の都市ではオープニング） | 都市の名前の絵（ロゴ）の前 | — | ロゴの後。到着の会話は `# priority: +1` に書き、その後の場面は `+2` から（2026-12-08、[場面を1つにする](../docs/17_ONE_SCENE.md)の段階1-3。都市に初めて着いたときだけロゴが出ます） |
| `trip <乗り物>`（`walk` も。`from <場所>`・`to <場所>` で絞れる） | 移動 | 出発する場所で、動く前 | — | なし（行き先の時点の負の数に書く） |
| `ticket <場所>` | 窓口（入場料のある行き先だけ） | 入場料を払った後、入る前 | — | なし |
| `hotel`・`hotel <場所>` | 宿（「休む」） | 眠る前（宿に着いた時刻で読む） | — | 起きた後 |
| `tour <ツアー> <行程>` | 参加中のツアーの行程（下の「ツアー」） | 区間：出発の前（語り・車の中の交流もここに番号の順で書く）／見学：訪問の前 | — | 区間：着いた後／見学：結果の「ツアーを続ける」の後 |
| `scene <場面>` | `# at:` のない場面（地図から行く場面と、`# then: <場面>` で続く場面。2026-12-08） | その場面の前 | — | その場面の後 |
| `shop <店>` | 街歩きのお店の「店に入る」（下の「お店と服」。2026-11-26） | 本筋はなく、負の数・正の数の小さい順に流れる | — | （同じ） |

- `place <場所>` は、その場所の観光地・デート・フィナーレのどの時点にも合います（「また今度」の場面を、同じ場所のデートの前でもう一度出したいとき）。
- 「休む」は、宿へ向かう移動の場面（「休む」を押した時刻）→ 宿に着く（21時を過ぎることもある）→ 眠る前の場面 → 眠る（次の日の9時）→ 起きた後の場面、の順です。`time night` は18時から眠って次の朝になるまで真なので、21時に休むときの眠る前の場面も夜です。昼に休んでも眠る前の場面は流れるので、夜だけにしたいときは `# when: time night` を書きます。
- 乗車回数（`rides`）は動いたときに増えるので、移動の場面は「初めて乗る」を `# when: not rides <乗り物> >= 1` で書けます（「休む」で宿へ帰る道は、今までどおり乗車回数に数えません）。
- エピローグの会話にも、頭の札・選択肢の札の `then:` を書けます（到着の会話は到着の時点の場面なので、ほかの場面と同じく書けます）。
- `then: move <場所>` は、`by <乗り物>` を書かなければ徒歩で動きます（徒歩の道がなければいちばん安い道）。地図の出発と同じく時刻を確かめるので、夕方や遠い場所へ徒歩で動くと、動いた先の本筋が間に合わず本筋のない訪問になったり、帰り道が間に合わずその選択肢が選べなくなったりします。速い乗り物で動かしたいときは `by <乗り物>` を書いてください。
- 例は見本の編の `cities/mihon/smp_mihon_clock_tower.ink`（デートの前のベンチを塗る人・初めての貸し自転車・宿の眠る前と起きた後・エピローグの前のしおりとリリの見送り）と `cities/mihon/smp_mihon_city_end.ink`（フィナーレの前後と、エピローグを始める時。統一イベント設計 3.9 の (d)）です。時点の並びは `npm run journey:readthrough -- --journey <旅行編>` で読めます。街歩きから始める道はありません（札を書かない交流のカタログの形は、2026-12-07に[場面を1つにする](../docs/17_ONE_SCENE.md)の段階1でなくしました）。ミラノの道中交流は、2026-11-13の改稿で、どの順に観光地を回っても起こる時点に置き直しました：観察の後（ガッレリアの願掛けと券、ブレラの学生）、本筋の後（`# priority: +1`。ドゥオモのノラ・城のティノ・ガッレリアのリナ・スカラ座の喉飴・最後の晩餐の兄妹）、フィナーレの前（ダルセナの一音。城を先に回ってティノにピックなしで会ったときだけ）。「また今度」は、同じ場所に後の時点（デート）がある交流にだけ残し、`# at: place <地点>` でその場所のデートの後にもう一度出します。各交流がいつ起こるかは、場所のファイルのその knot の前のコメントに書いています。起こる時を変えたら、そのコメントも直してください。既存の会話や賞品を差し替える際は、現在のゲームの参照と獲得・使用の整合性を確認してください。

#### クイズの場面を時点に置く

クイズ（問題と推理クイズ B・C）は、観光地の訪問のほか、出発やエピローグなど、どの時点にも置けます（例：街を出る前の駅前。2026-11-18。2026-12-08 の[場面を1つにする](../docs/17_ONE_SCENE.md)の段階2c-1 から、時点に置くクイズは `# scene: battle` ではなく、ふつうの場面 `# scene` に書きます）。場面の頭に、相手の `# person:` と、ほかの場面と同じ `# at:`・`# priority:` を書き、任意で `# title:`・`# when:`・`# until:`・`# repeat:`・`# then:` を書きます。問題は `::: quiz` の欄、推理クイズは `-> reasoning ->`（主張は手伝いの knot `<場面>_claim`、追及は `<場面>_press`）で、書き方は[場面の中のクイズと推理クイズ](#場面の中のクイズと推理クイズ2026-12-08)と同じです。

```ink
=== smp_mihon_special_b_coach ===
# scene
# title: 三時に出た馬車
# at: epilogue mihon
# priority: -3
# when: clue smp_obs_mihon_coach_bell
# person: smp_mihon_yona
（会話。相手の最初の台詞に # introduce: smp_mihon_yona、::: quiz の欄、-> smp_mihon_special_b_coach_claim ->、- (stop)、-> reasoning ->）
-> END
```

- 推理の資料（どの手がかりを出すか `caseClueIds`・正しい手がかり `correctClueIds`・形式 `kind`）は、データファイルの `scenes/catalog.json` に場面のIDで書きます（`{"id": "<場面>", "reasoning": {...}}`）。手がかりは観光地に登録します。地図の出来事を持たず、手がかりを持つだけの観光地にもできます（`observation: false` で、`battle:` を書かない）。
- `# when:` は、ほかの差し込みの場面と同じく、番が来たときの条件です。満たさなければ、その場面は流れず、次の場面へ進みます。`# repeat:` を書かなければ一度きりです。
- 会話の選択肢の札と頭の `# on_done:` は、ほかの場面と同じく書いたとおりに1回当たります。お金を減らす札も書けます。場面が終わると、時点の次の場面へ続きます。
- 本番の旅行編でも、クイズのある場面には `# sources:` が要りません（問題の出典と手がかりの出典が、事実を支えます）。
- `# scene: battle` の knot に `# at:` を書くと、`content:build` が止めます（時点に置くクイズは場面に書きます）。
- 例は見本の編の `cities/mihon/smp_mihon_coach_stop.ink`（任意の部分「会話の手がかりと時点のクイズの場面」）です。仕組みは[技術設計の「時点に置くクイズの場面」](../docs/02_TECH_ARCHITECTURE.md#場面の時点と順番)。

旅行予算は都市別に初期化しない共通残高です（APはありません。2026-11-29のユーザー判断）。次の都市へ出発すると、その都市でまだ持っている品物は「置いてきた」になり、持ち越せません。旅の間持ち歩く品物（`"carry": "journey"`）だけは、持ったまま次の都市へ行きます。置いていくことのある品物（持ち歩く印がなく、次の都市がある都市の品物）には、その都市での使い道が要ります。入手・贈与・使用の履歴、交流の履歴、思い出・関係値は残ります。

ゲームは、交流を最後まで終えるたびに「見た」記録を残し（「また今度」で終えた場合も）、品物を渡した・使ったときは、その交流と選んだ選択肢のIDを品物の状態と一緒に保存します（共通条件管理システムの記録。[データ契約](../docs/07_DATA_AND_TESTS.md#共通条件管理システムの記録)）。そのため、公開した後は交流のIDと、品物を渡す・使う選択肢の `# option:` のIDを変えないでください。変えるとセーブが読み込めなくなります。

交流の選択（選択肢の数は自由。ふつうは3つ）は日本語で書き、費用や品物の受け渡しは、選択肢の札（安定した `# option:` のIDと `# money:`・`# give:` など）と頭の `# on_done:` に書きます（上の「[簡単な道中交流を追加する](#簡単な道中交流を追加する)」）。選択後の会話はどの枝も完走させます。返答に正誤を付けません（クイズとくじのある交流のカタログの形は、2026-12-07になくしました）。事実・伝承・創作を混同せず、出典の該当箇所を確認してください。

交流Inkから以前の品物を参照する場合は `EXTERNAL has_item_status(id, status)` を宣言し、例えば `has_item_status("blue_pick", "gifted")` のように登録済みIDと `held`・`gifted`・`used` の固定文字列を使います。状態の変更はゲーム側だけが行います。この参照は現時点では道中交流のInkで使用できます。`npm run content:check` は重複ID、参照、選択肢と分岐、出典の形式、アイテム参照を検証します。既存の戦闘・デートInkを改稿した場合、過去の途中セーブを再開できなくなることがあります。

都市（都市のデータファイル `cities/<都市ID>/<都市ID>.data.json` の `city`）の `id`、`countryCode`、`nameJa`、`themeJa`、`landmarkIdsPlanned`、`productionStatus` は都市と場所の識別、表示、予定と状態。エピソード（`::: episode <エピソードID>` の欄。まとめた後のカタログでは `progression/journey.json` の `episodes`）は順路（各都市の最初のエピソードは前提なし）です。各エピソードの欄のIDと `kind`、`landmark`、`battle`、`required_episodes`、`title` / `description` / `clear_title` / `clear_description` は識別・参照・順序・表示文（都市 `city` は、都市のフォルダの台本に書けば書かなくてよい）。`title` は、そのエピソードを初めて始めたときに場所の写真の上に大きく出る題名の札にもなり、`clear_title` と `clear_description` は、対決の結果のほか、セーブから再開したときの「前回までのあらすじ」（最後に終えたエピソード。その後にデートを終えていればデート）、夜の「今日の見出し」（その日に終えたエピソードの `clear_title`）にも出ます（2026-11-11。`{player_name}`・`{heroine_name}` は名前に変わります。旅の終わりのエンドロールには、2026-11-20から題も出会った人も出さず、都市ごとの写真だけを並べます）。都市フィナーレは `kind: city_finale` と `epilogue_story` を書き、`landmark` は書きません。

エピソードを終えたときの題と短い地の文（`clear_title`・`clear_description`）はエピソードの欄、人物の台詞はInkに置きます。

エピソードが地図に出る条件：`when` を書かないときは、`required_episodes` のエピソードをすべて終えたときです（2026-12-08から特殊戦は待ちません。ミラノのフィナーレは `when:` に4観光地と2つの特殊戦の場面 `done <場面>` を書いている。インドは各都市の4観光地）。エピソード・フィナーレには `when`（全部・どれか・いくつ以上。お金・品物・恋愛の値など。特殊戦は場面の `# when:`。[条件の書き方](#条件の書き方)）も書けます。`when` を書くときは `required_episodes` を書きません。バトル・デートの knot の頭に `# when:` を書くと、ビルドが同じ `when` に変えます（欄の `when:` と両方に書くと止まります）。実在しない5番目の観光地は作りません。

フィナーレのエピソードの欄の `epilogue_story:` は都市ごとに書きます（ミラノはダルセナの場所のファイルの knot の名前 `milano_epilogue`）。エピローグのInkには、名前・呼び方・`romance_stage`・`ending_reached` を渡します。デートの恋愛の効果（`# effect:`）は使いませんが、日本語の選択肢と効果の札（関係の値・お金など）は書けます（ゲームが自分で始めるエピローグでは、お金を減らす `on_done:` は書けません）。デートの間に決まった順序はなく、実際に遊んだものだけを思い出として引きます。都市クリアと交際の状態は別々に記録します。

都市は旅行編の `manifest.json` の `cities` に登録し、都市のフォルダ `cities/<都市ID>/` に、都市・移動のデータファイルと、台本（登録の欄を含む）を置きます。都市の追加手順と制約は [都市の追加手順](FUTURE_CITIES.md)、旅行編そのものを追加する手順は [技術設計](../docs/02_TECH_ARCHITECTURE.md#新しい編を追加する手順) を参照してください。

### 地点の紹介文

街歩きで行き先を選ぶと、下のカードに地点の紹介文が出ます。都市のデータファイルの `travel` の `places[]` に `descriptionJa`（日本語の短い文章。任意）として書きます。どんな場所か、いつ頃からあるか、何が見られ何ができるかといった一般的な観光案内にし、年号・数などの事実は出典で確かめられるものだけを書きます。そこで起きる物語やデートの出来事・人物は書きません（筋を先に明かさないため。出来事の一行の `descriptionJa` はこのカードに出ません）。書かない地点は紹介文の行が出ないだけで、`content:build` の注意にもなりません。街歩きの札の写真は、その場所の最初の観光地の写真か背景の写真です。別の写真にしたいとき（宿など）は、同じ地点に `photoAssetId`（同じ旅行編の `tourism/catalog.json` の観光画像のID。任意）を書きます。宿の札はこの欄の写真だけを出し、書かなければ色の札のままです。「待機」と「ツアー」の札の写真は 都市のデータファイルの `travelSettings` の `waitPhotoAssetId`・`tourPhotoAssetId`、店の札の写真はその店の欄（`::: shop`）の `photo_asset` に、同じく観光画像のIDを書きます（どれも任意。書かなければ印の札）。

### 街歩きの背景

街歩きの画面の後ろには、都市ごとに1枚の背景を敷けます（任意。なければ地図風の模様）。出典のある写真なら都市のデータファイル `cities/<都市ID>/<都市ID>.data.json` の `city` の `backdropAssetId` に `tourism/catalog.json` の画像のIDを、作者が描いた絵なら `backdropImagePath` に配信時のパス（例 `assets/backdrops/delhi-free-time.webp`）を書きます（どちらか一方）。絵はその都市の写真の置き場に（`cities/<都市ID>/photos/backdrops/delhi-free-time.webp` のように。配信時は `assets/backdrops/…`）置き、同じ旅行編の `presentation/own-artwork.json` に1枚ずつ登録します（自作の絵は出典の一覧に載りません）。画面は縦長なので、縦長の絵を1080×1920pxの枠に収めたWebPにすると軽く、画面いっぱいに切り抜いて少し暗くして表示します（[技術設計](../docs/02_TECH_ARCHITECTURE.md#画像の出典と自作の絵)）。

作者の絵を動かした動画（音なしのMP4。つなぎ目なく繰り返せるもの）があれば、`backdropVideoPath` に配信時のパス（例 `assets/backdrops/delhi-free-time.mp4`）を書くと、絵の上で繰り返し流れます（2026-11-25）。`backdropImagePath` の絵は、動画の最初のコマと同じ絵にします（読み込むまでと、動きを減らす設定のときに出るため）。作り方の例は `journeys/golden_triangle/authoring/backdrops/README.md` にあります。

### 都市内の移動（乗り物）

- 乗り物は旅行編の `manifest.json` の `transportModes` に、徒歩のほかに2つまで宣言します（名前・移動中の文字・絵の種類。[技術設計](../docs/02_TECH_ARCHITECTURE.md#乗り物と交通判断台帳)）。経路の `mode` には宣言したIDを書きます。
- 経路の `transferNote` は、乗り物の名前の後に（ ）で出る短い補足です。路線の番号や、乗る・降りる場所を書きます（例「16番」「24番・ミッソーリから乗る」「近くの車道から乗る」）。40文字以内を目安にし、時刻表や料金の説明は書きません。
- 乗り物の経路には、ゲーム用の推定の印（`"estimation": "game_model"`）と、事実の出典（`documented_fact`。路線があること、料金の決まりなど）を付けます。所要時間や料金の計算式など、推定の根拠は `hypothesis` の出典として残します。推定の印は記録のためのもので、遊ぶ人の画面には出ません（街歩きの画面に「（ゲーム内の推定）」を出さない。docs/02「街歩きの画面」）。その事実がその移動に届いているか（例：市内のオートの運賃は、約40km先へのオートの根拠にならない）は点検で見ます。届く資料がないときは、ほかの資料を事実として付けず、仮説の出典だけにします。事実の出典がない経路は `content:build` の注意に出ます。台帳の理由に、資料がないこと・仮の値であることを書きます。
- 台帳のある都市で徒歩の経路がない向きのうち、その向きにどの経路もないものと、逆向きにだけ徒歩の経路があるものは `content:build` の注意に出ます（生成は止めません）。何時間も歩く遠い地点など、乗り物が両向きに走り、誰も歩かない組は注意に出ません（2026-11-29）。台帳の理由で徒歩と比べる組（「歩いて◯分で着く」）には、徒歩の経路を置きます。
- 都市ごとの交通判断台帳（都市のデータファイルの `transit`）に、地点の組と乗り物ごとに、使う（`available`）・使わない（`not_suitable`）・走っていない（`not_applicable`）・特定できず（`inconclusive`）を、確かめた日と日本語の理由とともに書きます。使わない判断は、その乗り物が現実にないという意味ではありません。理由にそう書き分けます。
- 借りる乗り物（`"rental": true`。例：貸し自転車）は、借りる場所と料金を、都市のデータファイルの `travelSettings` の `rentals` に書きます。料金は滞在中の分の目安で、実際の1日あたりの料金と違うときは、出典の `claimJa` にゲーム用の値であることを書きます。借りなくても、すべての地点へ徒歩などで行けるようにします。
- 作者や制作者が現地で確かめたことを出典にするときは、`journeys/<旅行編ID>/authoring/research/` に確認メモ（確かめた人・時期・確かめたこと・確かめていないこと・ゲームでの扱い）を置き、そのメモを `documented_fact` として引きます。日付を記録していなければ月までを書き、日付を作りません。`checkedAt` はメモを書いた日にします（例：[ルアンパパーンの確認メモ](../journeys/luang_prabang/authoring/research/field-check-2026-07/README.md)）。

### ツアー（決まった行程の日帰り）

- ツアーは都市のデータファイルの `tours` に1件ずつ書きます（ツアーの段階2a。IDは `<頭>_tour_<場所>`、ファイル名も同じ。形と決まりは[技術設計](../docs/02_TECH_ARCHITECTURE.md#ツアー)）。例：インド編のアーグラの `cities/agra/agra.data.json` の `tours` の `gt_agra_tour_fatehpur_sikri`。
- 行程（`steps`）は宿の9:00から順に進みます。移動（`kind: "leg"`）には、行き先の地点・分・演出の絵（`vehicle.kind`、例 `car`）と移動中の文字、ゲーム用の推定の印 `"estimation": "game_model"` と出典（移動時間の事実 `documented_fact` と、ゲームの値にした理由 `hypothesis`）を書きます。見学（`kind: "event"`）には、その都市の地図の出来事のID（ツアー専用の地点の観光地のエピソードか特殊戦）を書きます。最後は宿か、宿へ歩いて帰れる地点への移動で終えます。21:00より前に終わるときは、21:00までに宿へ歩いて帰れる地点で終えます（着いてから歩くと21:00を過ぎると、帰りの運賃を取り置けず先へ進めなくなるので、`content:build` が止めます）。
- 販売（`offers`）は、Web予約（`web`）・窓口（`desk`。`placeIds` に売る地点）・紹介（`introduced`。`when` に、会った場面を書きます）ごとに書けます。販売ごとに中身が違うとき（ガイドつき・乗り合いなど）は、任意の `summaryJa` にその販売で何が付くかを1文で書くと、予約の札でその販売のボタンの下に出ます（2026-11-26）。行程の場面は、条件 `tour <ツアーID> by <販売ID>`（頭の `# when:` か `cond("…")`）で販売ごとに書き分けられます（例：インド編のファテープル・シークリー日帰りツアー）。**値段（`price`）はパーティ全員分で、入場料を含みます**（ツアーの見学では入場料を払いません）。出典には値段の元になった事実と、ゲームの値であることを書いた `hypothesis` を付けます。開けなかったページ・検索結果に出ただけの数字は出典にしません。公開中の旅行編に `<要調査>` などの仮の値を残すと `content:build` が止まります。
- ツアーでだけ行く地点には `"access": "tour"` を付け、同じ地点の徒歩（0分）のほかに経路を書きません（交通判断台帳にもその地点の判断を書きません）。地図の行き先には出ず、ツアーが連れて行きます。
- 行程の場面（ツアーの段階2b・3）は、ツアーIDの名前の場所のファイル（`cities/<都市>/<ツアーID>.ink`）に knot で書きます（例：インド編の `cities/agra/gt_agra_tour_fatehpur_sikri.ink`）。頭の札の `# at: tour <ツアーID> <行程ID>` で行程を指します。
  - 区間の語りと車の中の交流（`# scene`、`# priority:` の負の数）：区間の出発の前の場面として、数の小さい順に流れます（例：語りを `-2`、車の中の交流を `-1`）。ほかの場面と同じく、選択肢と選択肢の札、`# when:`・`# on_done:` などを書けます（例：販売ごとに1つずつ `# when: tour <ツアー> by <販売>`）。2026-12-08に[場面を1つにする](../docs/17_ONE_SCENE.md)の段階1-3で、語りの `# scene: tour_leg` と `# priority: after leg` をなくしました（書くと `content:build` が止まり、書き方を知らせます）。
  - 行程の前後の会話・交流（`# scene`、`# priority: -N`・`+N`）：区間なら出発の前（宿・前の見学地にいる）と着いた後、見学の行程なら訪問の前（観光地の訪問の負の数の場面より前）と後（結果の「ツアーを続ける」の後、訪問の正の数の場面より後）。
  - 流れる順：区間の負の数（語り・車の中の交流を含む）→ 動く（運賃なし。演出の車の絵）→ 区間の正の数 → 見学の行程の負の数 → 訪問 → 見学の行程の正の数 → 次の区間……。ツアーは一度しか遊べないので、行程の場面も一度きりです。土地の事実を言う場面は、ほかの場面と同じく `scenes/catalog.json` に出典を書きます（言わないなら `# sources: none`）。
  - 背景は `# background:` に登録済みの背景を書きます。車の中や道の絵がなければ、共通の既定背景 `default_scene`（色だけの「旅の余白」）を書けます。
  - 自由散策（ツアーの段階2b の残り）はまだありません。
- `# then:` は、予約したツアーの朝の宿の場面（`# at: hotel` の起きた後、`# priority:` +N）では動かず、ツアーの見学の間（その訪問の場面・案内・対決の頭）と行程の場面（`# at: tour …`）では断られます（ツアーが続きます）。`content:build` はこれらを注意に出します。
- 時間枠の外に着く行程、21:00を過ぎる帰り、行けない窓口、出典の組み合わせは注意に出ます（生成は止めません）。値段は最後のバランス調整で旅の予算と合わせて決め直します（`journeys/golden_triangle/tests/budget.test.ts` が、旅の予算で都市の本筋に必要な額をまかなえるかを確かめます）。

### 夜の一言（任意）

夜の画面と一日の終わりの札には、その日に移った地点を点線でつないだ小さな地図（ゲームが出します）の下に、彼女の短い一言を出せます（2026-11-11）。都市のデータファイルの `travel` の最上位に `nightLinesJa`（日本語の文の配列）として書きます。その都市の1日目に1つ目、2日目に2つ目…と順に出し、最後の次は1つ目に戻ります。書かなければ一言は出ません。名前は `{player_name}`・`{heroine_name}` と書くと設定した名前になります（名前をそのまま書かない）。引用符（「」）は書いたとおりに出ます。関係の段階にかかわらず出るので、どの段階でも自然な一言にし、書く前に [キャラクターバイブル](../docs/09_HEROINE_CHARACTER_BIBLE.md) を読みます。例は見本の編の `cities/mihon/mihon.data.json` の `travel`（架空）。

```json
"nightLinesJa": ["今日はたくさん歩いたね。足はくたくたなのに、まだ眠くないや"]
```

### 写真札を選んだときの彼女のひと言（任意）

街歩きで場所の写真札を選ぶと、下のカードの紹介文の下に、彼女の小さな顔と吹き出しで短いひと言を出せます（2026-11-11のユーザー判断。吹き出しに名前は出しません。2026-11-19）。都市のデータファイルの `travel` の `places[]` に `heroineLinesJa`（配列）として書きます。上から順に見て、今出せる最初の1つだけを出します。文字だけの行はいつでも、`{ "textJa": "…", "when": 条件 }` の行は条件を満たす間だけ出せます（書き方は[条件の書き方](#条件の書き方)）。そのため、条件つきの行を先に、いつでも出す行を最後に書きます。書かない場所や、どの行も出せない場所には何も出ません。名前は `{player_name}`・`{heroine_name}` と書きます。`content:build` は形と、条件が名前を挙げる物（観光地・デートなど）があるかを確かめ、ない物を挙げると止めます。夜の一言と同じく関係の段階にかかわらず出るので、どの段階でも自然な一言にし、書く前に [キャラクターバイブル](../docs/09_HEROINE_CHARACTER_BIBLE.md) を読みます。例は見本の編の `cities/mihon/mihon.data.json` の `travel`（時計塔と朝市。架空）。

```json
"heroineLinesJa": [
  { "textJa": "針は三時のままなのに、理由を聞いたら、ちょっと違って見えるね", "when": { "landmarkVisited": "mihon_clock_tower" } },
  "ねえ、あの時計、ずっと三時で止まってるんだって。どうしてだろう？"
]
```

### 前回までのあらすじの、彼女のひと言（任意）

セーブから再開したときの「前回までのあらすじ」の札の下に、彼女の小さな顔と吹き出しで、最後に終えた場所をふり返るひと言を出せます（2026-11-19のユーザー判断。吹き出しに名前は出しません）。都市のデータファイルの `travel` の `places[]` に `recapLinesJa`（形は `heroineLinesJa` と同じ。上から見て、今出せる最初の1つ）として書きます。どの場所のひと言を出すかはゲームが決めます：あらすじが出す回（最後に終えた観光の回（エピソード）、その後に行き先のある通常デートを終えていればそのデート。デートの読み直しは数えません）の場所です。写真札の `heroineLinesJa` は行く前のひと言、`recapLinesJa` は終えた後のひと言として書き分けます。書かない場所では何も出ません。例はインド編の `cities/delhi/delhi.data.json` の `travel`。

```json
"heroineLinesJa": ["ビルの間に、昔の階段井戸があるんだって。こんな都会の真ん中に？"],
"recapLinesJa": ["百八段も上ったのに、冷たいものが飲みたいのは変わらなかったな"]
```

### 出会った人の帳面（任意）

出会った人を数えて、旅の数字の「出会った人」に出します（2026-11-11のユーザー判断。2026-11-27までは旅の記録の「体験」に都市ごとに並べていました。今の旅の記録では、SNSの「出会った人」が、SNSに出せる人（立ち絵のある人）を顔と自己紹介で並べます。[SNS の仕様](SNS_PLAN.md)）。人物は都市の台本 `cities/<都市>/<都市>.ink` の人物の欄（`::: person <人物ID>`。都市は置いたフォルダから決まります）に `name` と、任意の `description`（名前の下に出る日本語の短い紹介。なければ `title`）、任意の `call`（名乗るまでの呼び名。上の `# unnamed`。帳面にはいつも名前で出ます）で宣言し、その人が出る場面の頭に `# person: <ID>` を書きます。道中交流・会話（`# scene`）は最後まで見る（「また今度」で終えても）と（条件の `met` と同じ）、到着は過ぎると、案内・デート・エピローグは終えると、帳面に載ります。クイズの相手も、そのクイズを遊ぶと載ります（2026-11-13のユーザー判断）。名前はいつもクイズで名乗る名前（クイズの相手の欄の `enemy_name`）です（2026-11-25のユーザー判断）：同じ都市に同じ名前で宣言した人がいればその人として、いなければ立ち絵（`presentation/characters.json` の `battleCharacters`）が同じ人の紹介を借りて、それもいなければ同じ旅行編のほかの都市に同じ名前で宣言した人が1人だけならその人として（筋について別の都市へ来た人。例：カイロで宣言したハーゼムが、ルクソールのクイズの相手になる。2026-12-07）、どれもいなければクイズの相手の欄の `enemy_title` で。声の台本（`voice:script`）も、同じ決め方でクイズの相手の声を決めます。同じ都市の同じ名前は1人です。関係の値は出しません。会える人もクイズもない旅行編には、この欄は出ません。ゲームの条件の `met` は、今までどおり道中交流・会話だけを見ます。紹介は出会った後に読まれるので、その時点で分かることだけを書き、先の筋を明かさないようにします。名前は `{player_name}`・`{heroine_name}` と書けます。例は見本の編の `cities/mihon/mihon.ink` の人物の欄（リリとトーマ。架空）。

#### 名乗る前の呼び名と本名（2026-11-25）

台詞の名札は、名前を知る前は「老人」「青年」のような呼び名、名乗った後は本名にしたいことがあります。帳面には本名で載せたいので、次のように書きます（例：デリーのジャーマー・マスジドのハミード）。

1. 名乗る前の台詞用に、呼び名の人を人物の欄で宣言する（`name: 老人` と、本人の立ち絵の `character`）。名乗る前の行は `# speaker: <その呼び名のID>` にする。
2. 名乗る行から後は、クイズの相手なら `# speaker: enemy`（名札はクイズの相手の欄の `enemy_name`）、クイズの相手でない人なら本名で宣言した人のID（`# speaker: gt_zoheb` など）にする。名乗る行に `# cutin: name` を付けると、名前の札が出ます。
3. 帳面への載り方：クイズの相手は、遊んだ後にクイズの相手の欄の `enemy_name`（本名）で載ります。呼び名の人の宣言は立ち絵の照合に使われても、名前は帳面に出ません（紹介は、呼び名の人に `description`・`title` がなければクイズの `enemy_title`）。クイズの相手でない人を帳面に載せるときは、場面の頭の `# person:` に**本名で宣言した人のID**を書きます（呼び名のIDを書くと、呼び名のまま載ります）。

本名の登録は、クイズの相手には要りません（クイズの相手の欄の `enemy_name` が本名です）。クイズの相手でない人は、呼び名とは別に本名の人を宣言します（例：「若い男」`gt_delhi_jama_young_man` と「ゾヘブ」`gt_zoheb`）。

```
::: person smp_mihon_lili
name: リリ
title: 見本の時計番の妹
description: 時計塔の下で、針が三時を指す手描きのしおりを並べていた女の子。トーマの妹。
character: smp_mihon_lili
:::
```

## 人物の絵と会話の背景

人物の絵は [`content/presentation/characters.json`](../content/presentation/characters.json) で登録します。人物ID `heroine` は、遊ぶ人が決める名前とは関係ありません。地域に属さない基本の衣装 `default_01` に、12の表情の透過画像を登録しています。旅行編の人物の絵は、その旅行編の `presentation/characters.json` に登録します（[旅行編の制作手順](JOURNEY_AUTHORING.md)）。

### 基本の衣装・表情の画像を足す

1. 背景を透過した全身の絵を、可逆のPNGで用意します。白背景の参照画像は正式な立ち絵とは別に管理し、拡張子だけを変えて登録しないでください。ヒロインの `standing_01` は **2048×3072px** を共通のキャンバスにしています（2026-11-29。動く立ち絵の骨組みは 1024×1536px のままで、その2倍。1024×1536px で描いてもらった絵は、[`upscale-2x.py`](characters/heroine/default_01/mesh_avatar/upscale-2x.py) の `--originals` でアニメ絵向けのAI超解像にかけて2倍にします。普通の拡大は細かさが増えないので使いません。[動く立ち絵の作り方の 1.](LIVE_PORTRAIT_GUIDE.md#1-仕組み)）。同じ衣装・ポーズの差分は、人物の位置とキャンバスをそろえ、画像ごとに切り抜きません。この元の絵は配信しない制作資料に、配信のパスの `assets/` より下と同じ場所で置きます（例 `authoring/characters/heroine/default_01/standing_01/neutral.png`。今の12表情の元の絵もここにあります）。
2. 配信するパス `public/assets/characters/heroine/default_01/standing_01/neutral.webp` を、`characters.json` の `heroine` → `costumes` → `default_01` → `poses` → `standing_01` の `expressions` に `"neutral": "assets/characters/heroine/default_01/standing_01/neutral.webp"` と登録します。パスは `public/` からの相対パスで、配信するのは WebP です。Dreamscape のために作った絵なので、同じパスを [`content/presentation/own-artwork.json`](../content/presentation/own-artwork.json) の立ち絵の `paths` にも1行足します（足さないと `npm run content:check` が「出典のない画像」で止まります。自作の絵は出典の一覧に載せません。[技術設計](../docs/02_TECH_ARCHITECTURE.md#画像の出典と自作の絵)）。
3. `npm run images:optimize -- --write` を実行すると、元の絵から配信用の軽い版（非可逆の WebP 品質85。透明度は元の絵のまま）を `public/assets/…` に作ります。2026-11-13のユーザー判断「軽い版を配る」：可逆の WebP より約8割小さく、遅い回線でも最初の場面の立ち絵が早く出て、スマートフォンの大きさでは違いが見えません。元の絵を描き直したときも同じコマンドで作り直します（変わった絵だけ書き換えます）。可逆の WebP を直接置いたときは、コマンドがそれを元の絵として制作資料にPNGで残してから軽い版にします。可逆の WebP や PNG のまま配信していると、`content:build` が注意で知らせます。
4. 表情IDは `neutral`、`smile`、`happy`、`shy`、`shy_deep`、`surprised`、`surprised_big`、`worried`、`serious`、`teasing`、`teasing_big`、`exasperated` です。差分が届いたら `expressions` に1枚ずつ足し、届いていないファイルは登録しません。**動く立ち絵のある衣装・ポーズ（`avatar`）に表情を足すときは、動く立ち絵の顔 `face_<表情ID>.png` も必ず足します**（足さないと、動く立ち絵ではその表情が出ず、元の顔のまま話します。手順は [動く立ち絵の作り方](LIVE_PORTRAIT_GUIDE.md#2-表情を足すとき)）。`neutral` だけでもその衣装が使われ、登録のない表情は同じ衣装・ポーズの `neutral` が出ます。表情の指定には Ink の `# emotion:` を使います。
5. `npm run content:check` を実行します。登録したファイルがあること、実際の形式・寸法・透過の画素、表情や衣装の参照を確かめます。背景がきれいに切り抜けているか、透過の縁の質までは確かめないので、下のプレビューで目で確かめてください。衣装が届いていないときは基本の素材を使い、画像を読み込めなくても会話は続きます。

### 動く立ち絵

衣装・ポーズに動く立ち絵（mesh-avatar のフォルダ）があると、その衣装のときは立ち絵が呼吸・まばたきし、髪や身体がわずかに揺れ、`# emotion:` の表情に変わり、声のある台詞を話す間は声に合わせて口が動きます（2026-11-19のユーザー判断。今は基本の衣装 `default_01` の `standing_01` だけ）。`characters.json` の同じポーズに、衣装ごとのフォルダ `"avatar": "assets/characters/heroine/default_01/standing_01/avatar/"` と、全衣装で共通の顔のフォルダ `"avatarFace": "assets/characters/heroine/face/standing_01/"` を、`public/` からのパス（最後に `/`）で書きます。表情ごとの顔は、共通の顔のフォルダの `face_<表情ID>.png` です（`neutral` は元の顔）。頭（顔・髪・帽子）を同じに描いた衣装は、この顔を共通に使えるので、衣装の絵1枚から動く立ち絵と12表情の静止画を作れます（2026-11-20のユーザー判断。[動く立ち絵の作り方の「衣装を足すとき」](LIVE_PORTRAIT_GUIDE.md#3-衣装を足すとき顔は共通)）。**表情を足すときは `face_<表情ID>.png` も必ず足します**。顔のない表情は、動く立ち絵では元の顔のまま話し、表情の静止画には切り替わりません。

- 上の `expressions` の絵は、そのまま必要です。動く立ち絵が使えないとき（「演出を短縮する」・端末の「視差効果を減らす」、WebGL が使えない、読み込めない）と、読み込みが終わるまでは、今までどおり表情の絵が出ます。
- 衣装のフォルダ（`avatar.json`・`rig.json`・`built/` の絵）と共通の顔のフォルダのファイルがそろっているか、顔の名前が表情IDかを `content:check` が確かめます。フォルダの絵も1枚ずつ `own-artwork.json` に書きます。描く絵は静止画と同じく軽い WebP で配信し、劣化のない元の絵（PNG）は `authoring/` の同じ場所に置きます（2026-11-29。`npm run images:optimize` が WebP を作る。[動く立ち絵の作り方の 1.](LIVE_PORTRAIT_GUIDE.md#1-仕組み)）。
- 衣装を足すときは [着替えの作り方](COSTUME_GUIDE.md)（衣装の絵1枚から、1つのコマンドで静止画と動く立ち絵まで作る）。仕組みは [動く立ち絵の作り方](LIVE_PORTRAIT_GUIDE.md)、試したこと・やめたことは [動く立ち絵の試作](LIVE_PORTRAIT_TRIAL.md) にあります。動かす部品は mesh-avatar 0.8.0 を Dreamscape 用に少し直したもので、`vendor/` に置いています。

### 配置・衣装・表情の指定

- 人物の配置は人物ごとの `placement`、衣装・ポーズごとの補正は同じポーズの `placement` で書きます。`x`・`bottom`・`width`・`height`・`scale`・`originX`・`originY` を差分の間で共有し、画像をゆがめずに出します。`imagePath`、`variants`、相手の `battleCharacters` の設定も使えます。観察用の画像と座標は別に管理します。
- ヒロインの衣装を足して着替えさせる手順は [着替えの作り方](COSTUME_GUIDE.md) にまとめています。
- ヒロインでない人物の服を場面で替えるときは（2026-12-02）、その人の `variants` に衣装の名前を付けた絵（`{ "costume": "jaipur_wedding", "imagePath": "assets/characters/gt_kamla/jaipur.webp" }`）を足し、`sceneCostumes` に場面のIDとその衣装（`{ "gt_jaipur_finale_battle": "jaipur_wedding", "gt_jaipur_finale": "jaipur_wedding" }`）を書きます。書いた場面でだけその絵になり、ほかの場面は今までの絵のままです。キーはヒロインの `wardrobe.scenes` と同じで、デートID・バトルID・観光地ID・寄り道の場面ID・都市エピローグ（到着・差し込みを含む）のエピソードIDです（2026-12-03 からどの画面でも効きます。向かいに立つ絵、ミニゲームの場の絵、ミニゲーム集の舞台も同じ服）。場面の途中で着替えさせる札はないので、着替える前の姿を見せたくない場面では、着替えた後に初めて出すように書きます（ジャイプールのフィナーレのカムラは、最初の `# leave: enemy` で下がっていて、「桃色のサリーが跳ねた」の次の台詞で初めて出ます）。衣装の名前は `variants` のどれかと同じでないと `content:build` が止めます。
- `heroine` の `defaultCostume` と `defaultPose` が、地域に属さない基本の衣装とポーズです。`wardrobe` の `cities`・`countries`・`regions` で、都市・国・地域ごとの標準の衣装を指定できます。今の `milano` → `IT` → `south_europe` → `south_europe_01` の設定は残していますが、南欧の衣装は届いていないので、今は基本の衣装を出します。優先の順は、`scenes`、都市、国、地域の標準の衣装、基本の衣装、仮の素材です。`scenes` のキーにはデートID・バトルID・観光地ID・都市エピローグのエピソードIDを使い、たとえば `"milano_cafe_01": { "costume": "south_europe_01", "pose": "standing_01" }` と書きます。届いていない衣装から、表情だけが別の衣装に切り替わることはありません。
- すでにある台詞に表情を付けるときは、各旅行編の `presentation/dialogue-expressions.json`（今はどの旅行編も使っていません）に `storyId`・`speaker`・`text`・`emotion` を書けます。名前などの変数を含まない Ink の原文の1行を、完全に一致させて登録します。台詞に `emotion` の札があればそちらを使い、同じ行に重ねて指定しません。`npm run content:check` は、登録した検証の文脈の分岐で、話者と台詞があるか、表情IDと札がぶつからないかを確かめます。脚本を変えたときは、検証していない分岐も含めて、表情と札の対応を編集者が確かめてください。表情の指定は見た目だけで、保存した会話の位置や関係の値は変えません。Ink そのものを書き直すと、途中のセーブの指紋が変わる点に気をつけてください。

### お店と服

ヒロインの服は、街歩きのお店で買って、上の帯の「服」で着替えます（2026-11-20）。服を足す手順：

1. 衣装の絵を `characters.json` の `heroine` の `costumes` に登録します（上の「基本の衣装・表情の画像を足す」と[動く立ち絵の作り方](LIVE_PORTRAIT_GUIDE.md)。`neutral` の絵が要ります）。
2. 服の欄 `::: outfit <服ID>`（衣装 `costume`・名前 `name`・説明 `description`・値段 `price`・買ったときの彼女の一言 `bought_line`）を、それを売る店の欄の隣に書きます（上の「登録の欄」）。値段は旅行編の通貨の整数です。
   - 伝統衣装や地域の衣装なら、任意の `terms` に旅の図鑑の言葉の ID を空白で区切って並べます（2026-11-21。2026-11-25 から複数）。服そのものの言葉と、服の説明 `description` に出てくる言葉（例：木版プリントのクルタ → クルタと木版プリント、翡翠色のアナルカリ → アナルカリ・チュリダール・ドゥパッター）を書きます（ユーザーの言葉：「クルタを買ったときに、クルタと木版プリントの両方が登録されればいい」）。買ったときに、まだ図鑑にない言葉だけが書いた順に入り、言葉の小窓が続けて出ます（もう図鑑にあれば何もしません）。言葉は上の「旅の図鑑の言葉」の手順で、同じ旅行編の言葉の欄（`::: term`）に分類 `clothing`（衣装）で足し、写真はゲームの絵ではなく、出典つきの実写の写真にします。例はインド編の青いサリー（`gt_term_saree`）・紺のサルワール・カミーズ（`gt_term_salwar_kameez`）・翡翠色のアナルカリ（`gt_term_anarkali`）。物語の行の札で入る言葉を服にもつないでよい（クルタ・ドゥパッター。先に物語で出会っていれば、買っても何もしない）。
3. お店の欄 `::: shop <店ID>`（札の名前 `name`・紹介 `description`・彼女の一言 `heroine_line`（任意）・売る服 `outfits`・札の写真 `photo_asset`（任意））を、店の台本の最初の knot のすぐ上に書きます（場面のない店は都市の台本 `cities/<都市>/<都市>.ink` に。都市は置いたフォルダから決まります）。1都市に1軒までで、お店の札は街歩きの写真札の列の右端に出ます。同じ服を何都市で売ってもかまいません（買えるのは1回）。
4. `npm run content:check` で確かめます（知らない衣装・絵のない衣装・都市、1都市に2軒、旅の図鑑にない言葉の ID などで止まります）。

**店主と話して買うお店（任意、2026-11-26）**：お店の場面を書くと、そのお店は「話して買う店」になります。

- 場面は場所のファイル（`cities/<都市>/<店ID>.ink`）の knot に書き、頭に `# scene`、`# at: shop <店ID>`、`# priority:`（負の数・正の数。本筋はないので、小さい順に流れるだけです）を書きます。`# when:`・`# until:`・`# repeat: always`（何度でも入れる）・`# person:` などは、ほかの差し込みの場面と同じです。初めて入ったときだけの場面と、何度でも入れる交渉の場面に分けるのが書きやすい形です。`# then:` は書けません（お店を出ると街歩きに戻ります）。
- 街歩きのお店の札に「店に入る」が出て（今流れる場面があるときだけ）、押すとその店の場面が流れます。ゲームの時間は進みません。札の服には「買う」が出ず、`price` は「店の言い値」として出ます。
- 服は場面の選択肢で手に入れます：選択肢の札 `# outfit: <服ID>` と、払う額 `# money: -N`（交渉で決まった値段。書かなければ贈り物）。その服をもう持っていれば、その選択肢は出ません。予算が足りなければ、ほかのお金の選択肢と同じく灰色で選べません。買わずに出る選択肢（`# later` か、ふつうの選択肢）も書いてください（服の選択肢だけの選択の場は、どの服も先に買われていると何も選べず先へ進めなくなるので、`content:build` が止めます。2026-11-30）。`# outfit:` の服は、その旅行編のどれかのお店が売る服にします（ほかは `content:build` が止めます）。服の図鑑の言葉（服の欄の `terms`）は、買ったときと同じく入ります。
- 条件 `outfit <服ID>` で、その服を持っているかを読めます（`cond("outfit gt_saree_blue")`、`# requires: not outfit gt_saree_blue` など）。
- 例はインド編の3都市の布の店（`cities/delhi/gt_delhi_cloth_shop.ink` など）。

例は [インド編のデリーの布の店](../journeys/golden_triangle/content/cities/delhi/gt_delhi_cloth_shop.ink) の `::: shop`・`::: outfit` の欄（青いサリー）。着ている服は、場面ごとに決めた服（`wardrobe.scenes`）より下、都市・国・地域の服より上です。くわしい決まりは[技術設計の「お店と服」](../docs/02_TECH_ARCHITECTURE.md#お店と服)。

### プレビュー

`npm run dev` を起動し、表示されたURLに `?character-preview` を付けて開きます。衣装・ポーズ・表情、明るい背景と暗い背景、台詞の枠を切り替え、基準線と見比べながら、差分の顔や足元、透過の縁を確かめられます。「全体を確認」と「ゲーム中の配置」を切り替えて、表示の範囲も確かめられます。まだ作っていない差分と、画像の読み込みの失敗は区別して出します。プレビューはゲームのセーブに触れません。公開版では、Debugモードをオンにした端末でだけ開けます。

### 会話の背景・タイトルの絵・会話の窓

- 会話の背景の画像は、各旅行編の `romance/presentation.json`（例：[ミラノ編](../journeys/milano/content/journey.data.json) の `romance/presentation.json`。共通の既定背景 `default_scene`「旅の余白」は [`content/romance/presentation.json`](../content/romance/presentation.json)）の各背景に、任意の `imagePath`（配信時の `assets/` 以下のパス）を足して差し替えます。画像の置き場所は[技術設計の「共通データと旅行編フォルダ」](../docs/02_TECH_ARCHITECTURE.md#共通データと旅行編フォルダ)にあります。登録がないときと読み込めないときは今の仮の背景を出し、観察用の画像には影響しません。
- **背景がどこか（任意、2026-11-13）**：`romance/presentation.json` の背景には、その絵の場所を書けます。地図の地点なら `placeId`（その旅行編の都市のデータファイルの `travel` の `places` の ID。宿なら、ほかの画面と同じく「滞在先のホテル」と出ます）、地図にない場所なら `placeJa`（例：`"placeJa": "ニューデリー駅"`）で、書くのはどちらか1つです。会話の場面がその背景を出している間、上の帯の場所の札は、今いる地点ではなくその場所を出します。場面が駅や宿の前の路地へ移るとき、フィナーレの途中で宿や別の地点へ行くときに、札が場面について行きます。書かない背景では、今までどおり今いる地点です。ツアーの車の中では区間の名前のまま、観光地の写真を出す場面（観光案内・観光地のクイズと道中交流）ではその観光地のままです。
  - 同じ写真を別の場所の代わりに使うときは、背景をもう1つ登録します（同じ `imageAssetId` に、その場所の `nameJa`・`captionJa` と場所）。
  - 到着の場面も、ほかの場面と同じく、その旅行編のどの背景でも書けます（地図の地点の背景でなくてもかまいません）。
  - どの地図にもない地点・ほかの旅行編の地点の `placeId`、`placeId` と `placeJa` の両方を書いた背景は、`content:build` が止めます。
- タイトル画面の絵は、旅行編ごとに `manifest.json` の任意の `titleArt`（画像・説明・切り抜く位置）で指定します。ない旅行編は既定背景の色だけの場面を出します。勧める大きさ（1760×560px）と安全域は[技術設計の「既定背景とタイトルの絵」](../docs/02_TECH_ARCHITECTURE.md#既定背景とタイトルの絵)にあります。
- 会話の窓の色・透明度・角丸・余白・文字の大きさなどは、[`conversation.css`](../src/features/conversation/conversation.css) の最初にある `--vn-*` でまとめて調整できます。
- 背景・人物・テーマ・窓の表示は、進行中の Ink やクイズの指紋を変えません。

## 確認と公開前レビュー

`npm ci` の後、1ファイルを編集中に確認する例です（見本のファイルで試せます）。都市や旅行編のデータファイル（`*.data.json`）も1つずつ確かめられます。形式の推測が難しい雛形や下書きは `--type` を指定します。

```sh
npm run content:inspect -- authoring/templates/sample_trip/cities/mihon/mihon.data.json
npm run content:inspect -- authoring/templates/sample_trip/cities/mihon/smp_mihon_hotel.ink
```

単体検証はJSONの構文・指定形式とInkのコンパイルを調べます。参照先、Inkタグ、分岐の全文脈は単体では検証しません。正式データの変更後に `npm run content:check` を実行すると、全コンテンツの構造・参照を検証し、ゲーム用のデータを生成します。生成ファイルを書き換えずに全体を確認したい場合は、代わりに `npm run content:inspect -- --all` を利用できます。`npm run test:saves` はコンテンツ生成後に保存関連の単体テスト（`src/persistence/`）を実行します。過去のセーブの更新後の再開を保証するものではありません。

普段は変更内容と影響範囲に応じて、必要な型検査・対象テスト・実画面確認を選びます。全単体テストと全E2Eを毎回実行する必要はありません。公開前や大きな変更時の全体確認は [開発時の確認](../docs/10_DEVELOPMENT_CHECKS.md) を参照してください。失敗したらエラーで示されたファイル、ID、フィールドを直して再実行します。Inkやクイズの途中再開は内容の指紋を使うため、改稿で読めなくなったデータを勝手に削除しないでください。

自動検証に加え、編集者が次を確認します。

- 事実と解釈・伝説が混ざっていないか、出典URLを実際に確認したか。
- 写真のライセンス・改変条件・クレジットが対象画像に合っているか。
- 問題文が自然で、選択肢に唯一の正解があり、正解の長さや事前会話で答えが露見しないか。
- 敵の価値観が会話を通じて動き、ヒロインに自分の意思があるか。短く読みやすいか。
- スマートフォンで文章・画像・操作が読みやすいか。観察なしでも進めるか。
- 現在のゲームが使用するID・Ink・クイズ参照を壊していないか。過去の途中セーブが再開できなくなる場合は、読めないデータを安全に保護できるか。

検証は構造や参照の誤りを見つけますが、面白さ・史実・自然な英語・画像の権利を保証するものではありません。人間が書いた場合もAIが補助した場合も、同じ確認を行います。
