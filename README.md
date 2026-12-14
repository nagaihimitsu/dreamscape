# Dreamscape

恋愛 × 世界観光 × クイズの、スマートフォン向けのブラウザゲームです。旅先の名所を訪ね、そこで出会った人とクイズをし、街歩きではヒロインとのデートを選びます（クイズは日本語。英語版では物語もクイズも英語で遊べます）。

今遊べるのは、デリー → アーグラ → ジャイプールを巡るインド・ゴールデントライアングル編と、エジプト編、ミラノ編です。ウズベキスタン編、ルアンパパーン編、スリランカ編は準備中です。

旅行編を端末に入れておくと、通信のない所でも同じように遊べます（「オフラインで遊ぶ」。選んだときだけ読み込みます。[遊び方](docs/11_HOW_TO_PLAY.md#オフラインで遊ぶ)）。

公開版：https://nagaihimitsu.github.io/dreamscape/

## 資料

遊ぶ人は「遊び方」を、開発する人は「開発の手引き」を、都市や旅行編を作る人は「新しい都市を1つ足す手引き」を最初に読みます。

### 遊ぶ人へ

- [遊び方](docs/11_HOW_TO_PLAY.md)：旅の進め方、クイズ、デート、操作、保存。

### 決まりと仕様

食い違うときは、[AGENTS.md](AGENTS.md) の「仕様の優先順位」に従います。

- [AGENTS.md](AGENTS.md)：開発の決まりと仕様の優先順位。いちばん上の決まり。
- [01 ゲーム企画](docs/01_GAME_DESIGN.md)：確定した企画と、遊びの流れ。
- [03 恋愛システム](docs/03_ROMANCE_SYSTEM.md)：関係の値、デート、告白、彼女の返事。
- [04 観光とクイズ](docs/04_TOURISM_QUIZ.md)：観光と観察、場面の中のクイズ、推理クイズ、英語版のクイズ。
- [02 技術設計](docs/02_TECH_ARCHITECTURE.md)：フォルダ構成、データの統合、生成時の検査、IDの付け方、場面の時点、画面の仕組み。
- [07 データ契約・検証・テスト](docs/07_DATA_AND_TESTS.md)：安定したID、保存の仕組み、セーブの版、受け入れテスト。
- [06 文章の規格](docs/06_WRITING_STANDARDS.md)：人物・恋愛の選択肢・場面の点検の決まり。
- [09 キャラクターバイブル](docs/09_HEROINE_CHARACTER_BIBLE.md)：ヒロインの人物像。ヒロインの台詞を書く前に読む。

### 開発する人へ

- [12 開発の手引き](docs/12_DEVELOPMENT.md)：開発の入口。起動、コマンドの一覧、生成と編集の流れ、公開、今の実装の範囲。
- [10 開発時の確認](docs/10_DEVELOPMENT_CHECKS.md)：変更ごとの確認、テストの組、E2E、探索テスト、Debug起動URL、CI。
- [13 ミニゲームの仕組み](docs/13_MINIGAMES.md)：ミニゲームの仕組みと、ゲームを足す人のチェックリスト。
- [14 デザインの決まり](docs/14_DESIGN_RULES.md)：見た目（形・色・字・数値）の決まりと、ユーザーの判断の記録。画面を変える前に読む。
- [15 編パックとサイトの移行](docs/15_JOURNEY_PACKS.md)：旅行編を1つのフォルダで足せるようにし、サイトをレンタルサーバーへ移す計画と進み具合。
- [16 台本の形](docs/16_SCENARIO_FORMAT.md)：都市ごとの台本と、数値と記録のデータファイルの今の書き方と、編パック計画の段階4で決めて作った経緯。
- [17 場面を1つにする](docs/17_ONE_SCENE.md)：デート・観光地・クイズ・道中交流などの場面の種類をなくし、どれも同じ1つの場面にした今の形と、決めたこと・作った順の記録。
- [08 公式資料](docs/08_REFERENCES.md)：使っている版と公式資料、史実の確かめ先。
- [UI_RULES.md](UI_RULES.md)：画面の作り方。
- [不具合を調べる手順](authoring/BUG_HUNT_GUIDE.md)：報告を受けたときと、CIだけで落ちるときに調べる順番。
- [計ってから速く・軽くする](authoring/MEASURE_FIRST_GUIDE.md)：読み込み・生成・画像を、同じ条件で計ってから直すやり方。
- [画面を作り直す進め方](authoring/UI_REDESIGN_GUIDE.md)：今の画面を一覧にして測り、小さな直しから入れて、実機で見るまでの順番。
- [没入感を上げる進め方](authoring/UI_IMMERSION_GUIDE.md)：見本の画面と iPhone の感想から、すりガラス・人物の寄せ方・名前札などを直す順番。デザインの決まりの使い方と、ほかの会話と同時に進めるときの GitHub の流れ。

### 作る人へ（[authoring/](authoring/)）

- [新しい都市を1つ足す手引き](authoring/NEW_CITY_GUIDE.md)：都市を1つ足す作業の順番と、同時に進められる作業。ここから始める。
- [コンテンツ制作ガイド](authoring/CONTENT_GUIDE.md)：会話・札・クイズ・観光・デート・条件・移動・音・人物の絵の書き方。
- [シナリオ改稿のポイント（編集者視点）](authoring/SCENARIO_EDITING_GUIDE.md)：書き上がったシナリオを、書いた人とは別の編集者が、初めて遊ぶ人の目で読み直して整える手引き。
- [ストーリーの確認点（編集者用）](authoring/STORY_REVIEW_POINTS.md)：分かりにくい所を見つける確認点と、インド編で直した例の一覧。編集者だけが使い、書く人は書くときに読まない。
- [発注マニュアル](authoring/ORDERING_MANUAL.md)：声（ヒロインとほかの人物）と、描いてもらう絵の頼み方・受け取り方。
- [アルバムの写真にする場面の選び方](authoring/ALBUM_SCENES_GUIDE.md)：インド編・エジプト編で、台本を全部読んで写真に残すべき場面の一覧を作ったやり方の記録（一覧の形・撮る行・番号・AI の担当に分けて読んだとき）。
- [Krea 2 で写真を作るやり方](authoring/KREA2_PHOTO_GUIDE.md)：アルバム・SNS の写真の Krea 2 用プロンプトの書き方（決まった画風の文と外見文、否定を書かない、画角、表情）と、依頼ファイルの形・点検。
- [ヒロインの着替えの作り方](authoring/COSTUME_GUIDE.md)：衣装の絵1枚から、12表情の静止画と動く立ち絵まで作る手順。
- [動く立ち絵の作り方](authoring/LIVE_PORTRAIT_GUIDE.md)：立ち絵を動かす（呼吸・まばたき・表情・口）仕組みと手順。
- [人物の声の作り方](authoring/CHARACTER_VOICE_GUIDE.md)：ヒロイン以外の人物の声の配役（10の特徴・モデルの選び方・権利・声の高さ）と、依頼書の作り方・受け取り方。
- [調べものの落とし穴集](authoring/RESEARCH_PITFALLS.md)：事実・出典・道のり・写真を調べるときに実際に引っかかった所と、防ぐ習慣。
- [書いた場面をDebugで確かめる](authoring/DEBUG_CHECK_GUIDE.md)：書いた場面を、ゲームの中ですぐ見る手順。
- [AIと決めごとを進める型](authoring/DECISION_GUIDE.md)：AIがユーザーに聞く・自分で決める・書き残すときの型。
- [AIに仕事を分けて頼む手引き](authoring/AI_DELEGATION_GUIDE.md)：AIの担当を分けて速く進め、取り込む前に確かめるやり方。
- [「調べて → 方法を決めて → 作る」の進め方](authoring/RESEARCH_TO_BUILD_GUIDE.md)：「調べて」「方法を考えて」「実装して」と頼まれたときの進め方。
- [表現の道具（札・機能）を足すときの考え方](authoring/EXPRESSION_TOOLS_GUIDE.md)：新しい札を作る前に見ること、作るときにそろえるもの、一律の決まりを制作者の条件に移す手順。
- [ミニゲームの手応えの作り方と確かめ方](authoring/MINIGAME_FEEL_GUIDE.md)：物語の中のミニゲームを気持ちよくする基準と、試遊・ボットでの確かめ方。
- [無料の素材の探し方](authoring/FREE_ASSETS_GUIDE.md)：曲・環境音・効果音の探し方とライセンスの読み方、写真で足りない所。
- [旅の数字の決め方](authoring/NUMBERS_GUIDE.md)：運賃・移動の時間・予算の出し方と、バランス調整で見ること。
- [旅行編の制作手順](authoring/JOURNEY_AUTHORING.md)：下書きのシナリオとクイズを旅行編へ取り込む道具。
- [都市の追加手順](authoring/FUTURE_CITIES.md)：都市のデータの登録と、都市の移り方・保存の決まり。
- [SNSの仕様](authoring/SNS_GUIDE.md)：旅の記録の「SNS」の欄（出会った人の投稿・コメントとヒロインの返事）の決めた形と、作ったもの。
- [見本の編](authoring/templates/sample_trip/README.md)：遊べる最小の旅行編（開発・テスト専用の架空の街）。
- [新しい旅行編のチェックリストの元](authoring/templates/journey-new-checklist.md)：`journey:new` が書く `CHECKLIST.md` の元。
- [旅行編のフォルダ](journeys/README.md)：1つの旅行編のファイル（ゲームが読むもの・下書き・調査記録・その編だけの道具とテスト）をまとめるフォルダの決まり。

### 記録（[docs/history/](docs/history/)）

役目を終えた計画・点検・試しの記録です。

- [05 ロードマップ](docs/history/05_ROADMAP.md)：最初の計画のフェーズと受け入れ条件。
- [UI監査記録](docs/history/UI_AUDIT_2026_10.md)：2026年10月の画面の点検の記録。
- [外の書き手とのやりとり](docs/history/WRITER_HANDOFF_GUIDE.md)：2026年11月に外の書き手へ説明書を渡したときの試し書きと、原稿の点検のしかた。
- [自動で回す作業の一覧](docs/history/AUTO_BACKLOG.md)：2026-11-29〜11-30 の、確認を挟まずに直し続けた試しの一覧と結果。
- [動く立ち絵の試作](docs/history/LIVE_PORTRAIT_TRIAL.md)：動く立ち絵の仕組みを決めるまでの検討と試作。
- [セーブの版ごとに変えたこと](docs/history/SAVE_VERSIONS.md)：セーブの版 v14〜v44 で変えたこと。
- [クリケットの直し R1〜R13](docs/history/MINIGAMES_CRICKET_REWORK.md)：ミニゲームの仕組みを作ったときの直しの計画（2026-11-13 に入れ終えた）。

## 起動

Node.js は 22（22.12 以上）・24・26 以上を使います（23 と 25 ではテストの道具 Vitest が動きません。`package.json` の `engines`）。CI は 24 です。

```sh
npm ci
npm run dev
```

表示されたURL（ふつうは `http://localhost:5173`）で遊べます。同じネットワークのスマートフォンからは、開発機のIPアドレスと表示されたポートで開きます。

```sh
npm run dev:sample   # 見本の編（開発・テスト専用の架空の旅行編）も入れて起動
npm run build        # 本番の出力を dist/ に作る
npm run preview      # 本番の出力を確かめる
```

`dist/` は静的なホスティングで配信できます。準備中の旅行編の写真などは `dist/` に入りません（開発サーバーでは見られます）。HTMLファイルを直接開かず、HTTPで開いてください。詳しくは[開発の手引き](docs/12_DEVELOPMENT.md#準備と起動)にあります。
