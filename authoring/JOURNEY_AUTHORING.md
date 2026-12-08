# 旅行編へシナリオとクイズを取り込む

都市の地点・旅行データ・背景・観察資料が用意された旅行編に、脚本とクイズを追加する手順です。旅行編フォルダそのものは `npm run journey:new` で見本の編から作れます（[技術設計](../docs/02_TECH_ARCHITECTURE.md#新しい編を追加する手順)）。作った旅行編は `authoring`（`eventPrefix` など）を持つので、`journey:readiness`・`journey:release` はすぐに使えます。`journey:scaffold` は、観察資料（`authoring.observationFile`。`journey:new` はパスだけを決め、ファイルは作りません）に仮でない JPEG（`.jpg`）または WebP（`.webp`）の観光画像ごとの記録と出典を確かめた観察ポイントを置き、背景の画像を差し替えてから使います（見本の画像は PNG で仮の扱い）。`journey:transit` は、`manifest.json` の `transportModes` に乗り物を宣言したら、都市のデータファイルの `transit`（交通判断台帳）を書いて使います（乗り物を宣言しないうちは徒歩だけで、台帳は要りません。下の「編集するもの」）。見本の出典・画像・文章が残っているうちは `journey:readiness` が「見本の…が残っています」と示し、`journey:release` は止まります。インド編、ウズベキスタン編、ルアンパパーン編、スリランカ編は同じ生成・検査・反映処理を使います。都市数や都市の順序は各旅行編の `journeys/<旅行編ID>/content/manifest.json` に従います。

インド3都市は、本筋の場面58（どれも場所のファイルの knot：観光案内12・バトル15（都市フィナーレ3を含む）・デート25（宿の屋上の告白と「待って」の後の6件と、ジャイプールの彼女の返事を含む）・到着3・エピローグ3）、差し込みの場面21（会話17・道中交流2・ツアーの語り2）、クイズ51問（15本）を登録済みです（2026-11-14）。脚本の設計は[インド編改稿の設計](../journeys/golden_triangle/authoring/drafts/SCENARIO_REWRITE.md)（2026-11-07 の全面改稿の記録）、旧稿の脚本・出典・検証の方法は[完成版の構成と制作記録](../journeys/golden_triangle/authoring/drafts/scenario/README.md)にあります。登録済みInkは `journeys/golden_triangle/content/cities/<都市>/` のみを編集し、クイズは対決の knot の中の `::: quiz` の欄（出典はデータファイルの `sources`）、メタデータは台本の登録の欄（`::: <種類> <ID>`。欄に書けない項目はデータファイルの同じIDの項目）を更新します。制作時の `narrative.json` は初期登録入力として残し、更新内容を自動同期する正本にはしません。以下の新規登録手順は、未制作のウズベキスタン編などにも利用できます。

都市を1つ足すときの作業の順番と、同時に進められる作業は [新しい都市を1つ足す手引き](NEW_CITY_GUIDE.md) にあります。

## 編集するもの

- 都市の施設・営業時間のゲーム設定・料金・交通・写真・出典：都市のデータファイル `cities/<都市ID>/<都市ID>.data.json` を直接編集（`npm run content:inspect -- <データファイル>` で確かめる）。
- 旅行編全体の通貨・開始予算・都市順：`journeys/<旅行編ID>/content/manifest.json`。
- 制作ツールの設定（イベントIDの接頭辞、観察資料のファイル、画像フォルダ）：同じ `manifest.json` の `authoring`。`authoring` がない旅行編（ミラノ編）は、この生成・検査・反映ツールの対象外です。観察資料のパスは、`/` 区切りのリポジトリからの相対パスで、その旅行編の `journeys/<旅行編ID>/authoring/` の中に置きます（`..` や絶対パス、他の旅行編のフォルダは `content:build` がエラーにします）。`eventPrefix` を設定した旅行編では、接頭辞のないIDを `content:build` が警告します（[IDの名前空間](../docs/02_TECH_ARCHITECTURE.md#ストーリーidとidの名前空間)）。1つの旅行編だけを公開するパックを作る `npm run journey:pack` は、`eventPrefix` のない旅行編（ミラノ編を除く）と、接頭辞のないIDのある旅行編を止めます。
- 乗り物：`manifest.json` の `transportModes`（徒歩のほかに2つまで）と、都市ごとの交通判断台帳（都市のデータファイルの `transit`。[技術設計](../docs/02_TECH_ARCHITECTURE.md#乗り物と交通判断台帳)）。
- 写真に対応する観察ポイント：各旅行編の `journeys/<旅行編ID>/authoring/drafts/observation-cards.json`。画像変更時には実画像を確認し、領域とSHA-256を更新。
- シナリオ：Ink、紹介・クリア文・登場人物・思い出のメタデータJSON。
- クイズ：対決の knot の中の `::: quiz` の欄（日本語だけ）と、データファイルの `sources`（問題IDごとの出典）。

機械的なエピソード・対決・デート条件・反応ID・思い出IDの登録は生成器が行います。人物、質問、解答、根拠となる新しい事実を自動で創作するものではありません。

新しい対戦人物の専用立ち絵がない間は `portrait: "abstract"` を生成し、既存の抽象人物表示を使います。別人のミラノ用イラストは流用しません。専用画像を用意したら、その旅行編フォルダの `journeys/<旅行編ID>/content/journey.data.json` の `presentation/characters.json` に人物登録（`characters`）と `battleCharacters` の割り当てを追加し、画像は同じフォルダの `photos/`（例 `photos/characters/<人物ID>/neutral.webp`。配信時は `assets/characters/…`）に置きます。共通の `content/presentation/characters.json` には旅行編の人物を登録しません。人物の背の高さや姿勢（前かがみ・座っているなど）で絵が大きく見えるときは、その人物に `"figureScale": 0.88` のように書くと、足の位置はそのままで絵が小さくなります（0.5〜1.2。1より大きくすると大きくなる。書かなければ1。例：インド編の `gt_mehr`）。会話の窓の名前札は、どの人物も同じ灰色です（2026-11-29。人物ごとの色は書きません）。

## ウズベキスタン編の例

`uzbekistan` 旅行編（準備中）には、タシュケント・サマルカンド・ブハラ・ヒヴァの4都市を登録しています。各都市に、主な観光地4件とデート6件の場所・画像・観察の素材・市内の移動・料金と出典を用意しました。シナリオとクイズはまだ作っていないので、本番では「公開をお待ちください」の画面だけです。

移動は徒歩・地下鉄（タシュケント）・タクシーです。タクシーの料金は、配車アプリの料金表の式から計算したゲーム用の見積もりです（料金表の有効期限は[データ契約の「セーブの版」](../docs/07_DATA_AND_TESTS.md#セーブの版)の、料金の出典の有効期限の項。2026年11月10日までで、もう切れています。公開の前に確かめ直します）。初めの予算800万スム（2026-12-03 に、日本円で10万円ほどに上げた）と無料の宿泊は、ゲーム用の仮の値です。各都市のエピローグの後に、次の公開済みの都市へ進みます。都市の間の地図の移動はありません。調べた結果と制限は[4都市の制作資料](../journeys/uzbekistan/authoring/research/uzbekistan-20261104/README.md)にあります。

都市の間は列車で移ります（`manifest.json` の `intercityModes` は `train`。2026-12-07）。高速列車アフラシャブ号・マングベルディ号と、安くて遅い列車・寝台列車の時刻・運賃（公式の切符サイトの値）、駅の場所、ゲームの「次の朝 9:00 に宿から」との合わせ方、旅行予算との関係は、[都市間の列車の調査](../journeys/uzbekistan/authoring/research/uzbekistan-intercity-train-20261207/README.md)にあります。列車を出発・到着の場面に書くか、運賃を払わせるかは、シナリオを書くときに決めます（払わせるなら、エジプト編のカイロの出発の場面のように、払えないときの道も書く）。

```sh
# 固定ID、Inkの置き場所、入力メタデータの雛形を表示（--requirements は省略できます）
npm run journey:scaffold -- --requirements --journey uzbekistan

# タシュケントだけを制作する場合
npm run journey:scaffold -- --requirements --journey uzbekistan --city tashkent

# 不足している実ファイルと参照を確認（未制作時は未完了を報告）
npm run journey:readiness -- --journey uzbekistan

# 都市ごと・乗り物ごとの交通判断の件数と、徒歩の経路がない向き・出典のない経路（注意）を確認（「特定できず」が残ると終了コード1）
npm run journey:transit -- --journey uzbekistan

# 物語・クイズを用意した後、一時領域で実際の統合を検証
npm run journey:release -- --check --journey uzbekistan --through tashkent --narrative path/to/narrative.json
```

`requirements` の `narrativeTemplate` 部分を別のJSONへ保存し、各 `null` を実際の脚本メタデータに置き換えます。Inkは旅行編フォルダの `journeys/<旅行編ID>/content/cities/<都市ID>/` に、クイズの問題は対決の knot の中の `::: quiz <問題ID>` の欄に、その出典はデータファイルの `sources` に問題IDで、指定のIDで追加します。Inkの場面は場所のファイル（`cities/<都市ID>/<接頭辞>_<地点>.ink`）の knot です：`requirements` の場面のID（`guideStoryId`・`battleStoryId`・`storyId`・`epilogueStoryId`）が knot の名前です。観光案内と通常戦はその観光地の、デートはその地点の、都市フィナーレは会場（`narrative.json` のフィナーレの `placeId`）の、エピローグは宿の場所のファイルに書きます（フィナーレの `battleStoryId` は、会場を `narrative.json` に書くか地図に登録するまで `null`）。knot の頭の札は `# scene: guide`・`battle`・`date`・`epilogue` です（書き方は [CONTENT_GUIDE](CONTENT_GUIDE.md) と見本の編）。脚本の命名・タグ・クイズの内容規約は [CONTENT_GUIDE](CONTENT_GUIDE.md) に従ってください。

通常対決は3問、都市フィナーレは5問です。対決の脚本は1本の流れ（段階5）で書きます：1行目を `INCLUDE modules.ink` にして `VAR` を書かず、問題を出す所にクイズの欄（`::: quiz <問題ID>` … `:::`）を3つ（フィナーレは5つ）、出す順に書きます（書き方は [CONTENT_GUIDE](CONTENT_GUIDE.md#対決の会話を1本の流れで書く段階5)）。通常デートはふつう2回の選択（選択肢はふつう3つ）を使います（選択の回数は、デートの欄（`::: date`）の `choice_count` に書き、Inkの噛み合いの選択の数と合わせます。選択肢の数は自由です）。噛み合いの選択肢には `# profile:` を書き、思い出は `# memory:`（`requirements` の `memoryId`）で残します（場所のファイルのデートに `# effect:` は書けません）。観察の根拠と `factId` は各旅行編の `observation-cards.json`、場所・画像・出典は都市の編集用JSONから確認できます。観察資料の観察ポイントは問題より先に書くので `relatedQuestionIds: []` のままにします（問題IDを書いた観察ポイントがあると、`journey:scaffold` はその観察ポイントとファイルを示して止まります）。登録した観察ポイントは、問題と結び付かない観察だけの手がかりとして始まります。都市を公開（下の `--apply`）した後、データファイルの `tourism/catalog.json` の手がかりの項目（`relatedQuestionIds` は欄に書けません）で、問題文・正解・解説が本当にその内容を使う観察ポイントにだけ問題IDを書きます。公開済みの旅行編の付け直しは、シナリオ改修のときに行います（[データ契約](../docs/07_DATA_AND_TESTS.md#観察だけの手がかり)）。問題や恋愛の台詞はこれらの資料を参考に制作し、検証用の仮文を本番の脚本に混ぜないでください。

`--check` の成功後に `--apply` で関連カタログへ反映できます。反映先は旅行編の `manifest.json` と、その旅行編フォルダ `journeys/<旅行編ID>/content/` のカタログだけで、その層にまだないカタログや、既存のカタログにないキー（例：`memories`）は、追加する項目があるときだけ作られます。反映した項目は `journey.data.json` の `catalogs` に JSON のまま入ります（台本の登録の欄に書き直すのは制作者です。[台本の形](../docs/16_SCENARIO_FORMAT.md#4c-1-で作ったもの2026-12-04)の4c-1）。他の層にある同じIDの定義は内容が一致すれば再登録せず、異なれば反映を拒否します。`--check` は `--apply` で書き込むファイルを、`--apply` は書き込んだファイルを一覧で示します。内容が変わらないファイル（公開済みの都市など）は書き直さず、元の書式のまま残します（検証に使ったファイルが検証の途中で編集されていれば、書き直さないファイルでも反映を拒否します）。これはGitへのコミット・プッシュやサイトのデプロイではありません。後続都市を先に公開することはできず、既公開都市を保持して次都市まで順番に反映します。未制作脚本、クイズの欠落、都市所属不一致、画像差替え、途中の編集競合がある場合は反映を拒否します。

通常観光は順不同で訪問できます（APはありません。2026-11-29のユーザー判断）。フィナーレが地図に出る条件は、そのエピソードの欄（`::: episode <ID>`）の `when:` に書け、書かなければ同じ都市の主観光（欄の `required_episodes`）と特殊戦をすべて終えると出ます。特殊戦B/Cの場所・証拠・対戦人物は脚本とクイズの制作時に決め、見本の編の特殊戦B・C（[見本の編](templates/sample_trip/README.md) の「任意の部分」）やミラノ編と同じ形式で追加してください。

インド編には `--journey golden_triangle` を指定します。`india:scaffold`、`india:readiness`、`india:release` は `--journey golden_triangle` を付けた同じコマンドの別名です。インド編だけの調査・下書きのツール（`india:draft`）は `journeys/golden_triangle/scripts/` にあります。インド編の交通は、ほかの旅行編と同じく都市ごとの交通判断台帳（都市のデータファイルの `transit`）で、`journey:transit` で確かめます。

## クイズより先に脚本を制作する場合

未登録のInkを `journeys/<旅行編ID>/content/cities/<都市ID>/` へ入れると、公開用の検証契約がないためビルドは失敗します。脚本だけを先に仕上げるときは `journeys/<旅行編ID>/authoring/drafts/scenario/<都市ID>/` に、本番の都市のフォルダ（`content/cities/<都市ID>/`）と同じ名前で場所のファイルを保存します（`<接頭辞>_<地点>.ink`。その場所の knot をまとめて書く。knot の名前は requirements の場面のID）。各都市に `narrative.json`、scenario直下に各都市を結合した `narrative.json` を置きます。


この検査は、場所のファイルを `content:build` と同じく読み、計画の knot を場面として通しで歩きます。ファイルと knot の対応、頭の札、都市内の背景、デートの `# profile:` と思い出、3択の全経路、関係段階と反応、対決のクイズの全部の正誤（クイズを第1問から順に1回ずつ呼ぶか）を確認します。場所のファイルが `INCLUDE modules.ink` と `-> DONE` で始まらないときは止まります。計画にない knot（差し込みの場面など）は、この検査では歩きません（移した後に `content:build` が確かめます）。デートの選択肢でのみ返答する脚本を想定し、主人公の直接台詞（`# speaker: player`）があると注意を出します（止めません）。仮クイズや公開カタログは作りません。成功は脚本の契約検証であり、公開準備完了を意味しません。

クイズを用意したら、各都市の下書きの場所のファイルを `journeys/<旅行編ID>/content/cities/<都市ID>/` へ**移動**し、既存の `journey:release --check` で実コンテンツ全体を検証します。以後のInkの正本は旅行編フォルダの `cities/<都市ID>/` だけです。同じ場面を下書きと本番の両方に置かないでください（下書きを確かめる道具は2026-11-29になくしたので、二重管理は自動では見つかりません）。本番の場所のファイル（`cities/<都市ID>/`）の場面は、`content:build` が通しで確かめます。初期登録入力として残す `narrative.json` は公開後の自動同期元ではありません。公開後の定義変更は台本の登録の欄と、データファイル（都市のデータファイル・`journey.data.json`）を編集します。旅の公開可否は引き続き既存の統合検証で判定します。

## 都市に到着したときの会話

都市の欄（`journeys/<旅行編ID>/content/cities/<city>/<city>.data.json` の `city`）の任意項目 `arrivalStoryId` に、宿の場所のファイルの knot の名前（例：`cities/delhi/gt_delhi_hotel_hub.ink` の `gt_delhi_arrival`。頭の札は `# scene: arrival`）を指定します。登録された都市フィナーレと、その都市の背景が必要です。

会話として検証します（話者は、ヒロインとナレーションのほか、主人公と、その都市のフィナーレの対戦相手（`enemy`）と、人物の欄（`::: person`）で宣言した人も使えます。日本語の選択肢と効果の札も書けます。お金を減らす `on_done:` は書けません。会話の後の行き先 `then:` も書けます）。旅行編の開始時と次都市への出発時に、都市名のロゴから会話へ進みます。通常のロードで再開以外の新規会話は始めません。既存の都市会話の保存処理を使い、札を書かないかぎり、関係値、予算を変えません。時刻と思い出は変えません。

## ルアンパパーン編

`luang_prabang` 旅行編（準備中）には、市街地の主な観光地4件、デートの候補6件、写真・観察の素材と、都市の中の移動のデータを登録しています。本文とクイズはまだ作っていないので、本番では「公開をお待ちください」の画面だけです。クァンシーの滝は登録していません。

移動は徒歩・トゥクトゥク・自転車です。自転車は滞在先のホテルで借りると、ルアンパパーンにいる間乗れます。自転車の経路は、作者の2026年7月の現地での確認を出典にしています。貸し出しの場所と料金は仮の値です。歩き・トゥクトゥク・自転車の時間、トゥクトゥクの料金、初めの予算1500万キープ、無料の宿泊は、ゲーム用の見積もりと仮の値です。

`--journey luang_prabang` で同じ生成・検査コマンドを使えます。市街地の準備状況、交通規制・公共交通の調査結果と未確認の点、交通・画像の根拠は[調査記録](../journeys/luang_prabang/authoring/research/luang-prabang-20261104/README.md)を参照してください。

## スリランカ編

`sri_lanka` 旅行編（準備中、IDの接頭辞 `lk`）には、アヌラーダプラ・シーギリヤ・キャンディ・エラ・ティッサマハーラーマ・ゴールの6都市を登録しています。8つの世界遺産、ヤーラ国立公園のジープ・サファリ、紅茶畑の高原、海辺の要塞都市ゴールを、北の古都から南の海へ回る順です。各都市に、宿・主な観光地4件・デート6件の地点、写真60枚（権利と出典つき）、観察の素材、市内の移動、入場料と出典を用意しました。遠い4か所（ポロンナルワ・ホートン・プレインズ・ヤーラ・シンハラジャ）はツアー専用の地点です。シナリオとクイズはまだ作っていないので、本番では「公開をお待ちください」の画面だけです。

移動は徒歩・トゥクトゥク・貸し自転車（アヌラーダプラとシーギリヤだけ。宿で借りる）です。時間と運賃は、FOSSGIS の経路計算と西部州の2026年3月のトゥクトゥクの運賃から出したゲーム用の見積もりです。初めの予算 Rs 600,000（2026-12-08。日本円で約29万円。遺跡の入場料がドル建てで高いため、10万円より多い）と無料の宿泊は、ゲーム用の仮の値です。都市の間は列車と車（`intercityModes` は `train`・`car`）で、キャンディ → エラの山の列車が目玉です。2025年の台風ディトワで山の線が壊れ、今の運行は確かめられていません。

`--journey sri_lanka` で同じ生成・検査コマンドを使えます。都市と地点の選び方・数の出し方は[設計メモ](../journeys/sri_lanka/authoring/drafts/README.md)、調べた結果・組み立ての道具・未確認の点は[調査記録](../journeys/sri_lanka/authoring/research/sri-lanka-20261208/README.md)、列車と車の時刻・運賃は[都市間の移動の調査](../journeys/sri_lanka/authoring/research/sri-lanka-intercity-20261208/README.md)にあります。
