# 見本の旅（sample_trip）

開発・テスト専用の、最初から最後まで遊べる最小の旅行編です。架空の「見本の街」（都市ID `mihon`）で、時計塔の観光地の場面（案内・観察・クイズ3問）→ デート → 都市フィナーレの場面（クイズ5問）→ エピローグ（都市クリア）を一通り遊べます（告白と彼女の返事の場面もあります）。どの出来事も、同じ1つの「場面」（Inkの knot 1つ。頭に `# scene`）で書いています（[場面を1つにする](../../../docs/17_ONE_SCENE.md)）。新しい旅行編を作るときの最小の例として、各ファイルの書き方を示します。

- 置き場所は `authoring/templates/sample_trip/` で、`journeys/` には置きません。そのため `npm run dev`・`npm run build`（本番）・公開サイトには含まれません。本番ビルドの検査（`npm run dist:check`）は `sample_trip` の文字列が `dist/` に入るとビルドを失敗にします。
- 読み込むのは、明示したときだけです。
  - `npm run dev:sample`：見本を含めて生成し、開発サーバーを起動します（タイトル画面に「見本の旅」が並びます）。`npm run dev` に戻すと見本は消えます。
  - `npm run content:build -- --with-sample`：見本を含めて生成します。`src/content/generated/build-info.json` に読み込んだフォルダが記録されます。単体テスト（`npm test`・`npm run test:quick`）と `npm run verify` の最初の生成はこの形です。
  - テストの一時コピー（`prepareContentFixture`）には入りません。見本を使うテストは、このフォルダを自分で複製します。
- 生成物（`src/content/generated/`）は1つなので、`npm run dev` を起動したまま単体テスト（`npm run test:quick`・`npm test`）を実行すると、テストの前の生成で見本が加わり、開いている開発サーバーのタイトル画面にも「見本の旅」が出ます。次に見本なしで生成する（`npm run content:build`、`npm run dev` の起動し直し、`npm run build`。`npm run verify` は最後に行う）まで残ります。
- 旅行編ID `sample_trip`、ID の接頭辞 `smp_`（`manifest.json` の `authoring.eventPrefix`）、都市ID `mihon`、並び順 `order: 9000` は見本のために予約されています。

## 架空であること

見本の街・人物・言い伝え・出典・画像はすべて架空です。開発・テスト専用の見本に限り、AGENTS.md の「実在する著名な観光地を主舞台にする」「出典を捏造しない」の例外として認められています。どこを見ても架空と分かるように、次のとおりにしています。

- 出典はすべて `https://example.com/dreamscape-sample`、発行者は「Dreamscape 見本の旅（架空）」、`claimJa` は「見本用の架空の…」で始まります。クイズの出典の区分は `legend`、地点・徒歩時間は `hypothesis` です。
- 画像は図形だけで描いた自作のPNG（240×160、CC0）です。アルバムの絵（`cities/mihon/photos/album/`）は、同じ絵を1200×800のWebPに広げたものです（アルバムの絵は作者が描いた絵なので、登録も出典もありません）。地点の座標は海上の 0,0 付近です。
- リリの立ち絵（`photos/characters/smp_mihon_lili/neutral.webp`）は、図形と「見本」「リリ（架空）」「仮の立ち絵」の字だけで描いた自作の仮の絵です（SNS の画面のテストで、コメントといいねを確かめるため。2026-11-27）。`presentation/own-artwork.json` に自作の絵として載せています。
- 本番の旅行編にこの文章・出典・画像を残さないでください。複製して使うときは、実在の観光地、確認した出典、権利を確認した画像に置き換えます。

## 必須の13項目

どれか1つを外すと `content:build` が止まります（`tests/sample_trip/sample-journey.test.ts` が、任意の部分を外した最小の構成から1つずつ外して確かめます）。項目はファイルか、データファイルの欄です。`<ファイル>#<欄>` はデータファイルの欄で、`journey.data.json#tourism/catalog.json` のように `/` を含む欄は、`catalogs` の中のその種類のカタログです（[台本の形](../../../docs/16_SCENARIO_FORMAT.md)）。エラーの「…」は省いた部分で、パソコンごとに違う絶対パスを含みます。

| ファイル | 役割 | 外したときのエラー |
| --- | --- | --- |
| `manifest.json` | 旅行編の登録。ID・並び順・状態・都市・通貨・開始資金・`cityPlan`・`authoring.eventPrefix` | `Missing journey manifest` |
| `cities/mihon/mihon.data.json#city` | 都市。制作の状態 `productionStatus`（見本は `"complete"`）、予定の観光地 | `都市 mihon のデータファイル …mihon.data.json に "city"（都市）がありません` |
| `cities/mihon/mihon.data.json#travel` | 地点（宿・時計塔）、全地点間の経路、地図のイベント、夜の画面の彼女の一言と、時計塔の写真札を選んだときの彼女のひと言（どちらも任意の項目） | `都市 mihon のデータファイル …mihon.data.json に "travel"（地点・経路・地図のイベント）がありません` |
| `cities/mihon/mihon.data.json#travelSettings` | 宿の地点・宿泊費・再挑戦の間隔 | `都市 mihon のデータファイル …mihon.data.json に "travelSettings"（宿の地点・宿泊費・再挑戦の間隔）がありません` |
| `cities/mihon/mihon.data.json#sources` | クイズの問題の出典（問題IDごと）。問題そのものは、時計塔の場所のファイルの観光地の場面とフィナーレの場面に、クイズの欄（`::: quiz <問題ID>`）で書く：観光地の場面の3択3問と都市フィナーレの3択5問。問題は日本語だけ | `問題 smp_mihon_… の出典がありません` |
| `journey.data.json#romance/presentation.json` | 背景（宿は画像なしの `neutral`、時計塔は画像つき） | `Unknown background: smp_bg_mihon_clock_tower` |
| `journey.data.json#tourism/catalog.json` | 画像台帳（写真の出典と権利。旅行編全体のもの） | `assets: Too small: expected array to have >=1 items` |
| `cities/mihon/mihon.data.json#tourism/catalog.json` | 観光地の英語の名前と、観察ポイント（hotspot）の位置・出典（`nameEn`・`region`・`sources` など。名前や説明は場所のファイルの欄 `::: observation`・`::: clue`） | `landmarks[0].nameEn: Invalid input: expected string, received undefined` |
| `cities/mihon/smp_mihon_clock_tower.ink` | 時計塔の場所のファイル：案内（頭の札のない knot）・観光地の場面（同じIDの地図の出来事 `smp_mihon_main_clock_tower_battle` から行く。案内を `-> smp_mihon_clock_tower_guide ->` で呼び、`-> observe ->` で観察を出してからクイズ3問。2026-12-09、段階3b）・都市フィナーレの場面（同じIDの地図の出来事 `smp_mihon_finale_battle` から行く。クイズ5問。会場が時計塔なので、ここに書く）・デートの場面（地図から行く場面。頭の `# on_done: count dates` で終えたデートとして数え、`# profile:` の噛み合いの選択がある。2026-12-09、段階4a）・告白の場面（頭の `# confession`）と彼女の返事の場面（`# confession: answer`）・時計塔の時点に置く場面（任意の部分）。クイズの欄の出典は `mihon.data.json` の `sources`。観光地の場面とフィナーレの場面の頭に、題 `# title:` と都市の話の数 `# on_done: count mihon_stories` を、フィナーレには地図に出る条件 `# when:` も書く（2026-12-09、段階3c-1で `::: episode` の欄はなくした）。観察と手がかりの登録の欄（`::: <種類> <ID>`）も、それぞれの場面の knot のすぐ上に書く | `"sources" の smp_mihon_… に当たるクイズの問題` |
| `cities/mihon/mihon.ink` | 都市の登録の欄のうち、場面の近くに置かないもの：話し手の人物（観光地の場面の、名乗る前の「青年」と、フィナーレの最後のトーマの `# speaker:`）。任意の部分の品物・人物・その国の言葉・用語・展示・フラグの欄もここ | `Undeclared person in # speaker: of the knot smp_mihon_main_clock_tower_battle …: smp_mihon_clock_keeper` |
| `cities/mihon/smp_mihon_hotel.ink` | 宿の場所のファイル：都市エピローグの場面（`# scene` と頭の `# on_done: clear`。終えると都市クリア）と、それを開くフィナーレの次の朝の場面（宿の `+2`、`# then: smp_mihon_epilogue`。見本の街のフィナーレの場面は頭に `then:` を書かないので、エピローグを始める必須の道）。到着の会話は、都市に着いた時点の場面 `# at: arrive <都市>` として、どの場所のファイルに書いてもよい | `No way to clear city mihon: no scene clears it` |
| `cities/mihon/photos/tourism/sample_trip/mihon_clock_tower.png` | 時計塔の自作画像（観察・背景。サイトでは `assets/tourism/sample_trip/mihon_clock_tower.png`） | `Missing public file: assets/tourism/sample_trip/mihon_clock_tower.png（authoring/templates/sample_trip/photos/tourism/sample_trip/mihon_clock_tower.png、その都市だけの写真なら…` |
| `cities/mihon/photos/album/smp_album_clock_tower.webp` | 時計塔のアルバムの絵（デートの最後の行の写真の札 `# photo:` と、エピローグの `# recall:`。ファイル名がID） | `アルバムの絵がありません：…smp_album_clock_tower` |

観察・手がかり・人物・品物などの項目は、台本の登録の欄（`::: <種類> <ID>` から `:::` まで）に書いています（[台本の形](../../../docs/16_SCENARIO_FORMAT.md)の 4c-2）。場面のある項目は、その場面の knot のすぐ上に、場面のない項目（人物・品物・言葉など）は `cities/mihon/mihon.ink` に置いています。欄に書けない項目（英語の名前・出典・位置・推理クイズの資料の組みなど）は、データファイルの `catalogs` に、カタログの種類の名前で入っていて、同じIDの欄と合わせて1つの項目になります。都市の項目は都市のデータファイル `cities/mihon/mihon.data.json` に、どの都市にも属さないもの（画像台帳・背景・名前付きの条件・絵など）は旅行編のデータファイル `journey.data.json` にあります（4c-1）。この文書でカタログの名前（`tourism/catalog.json`・`progression/journey.json` など）を書いた所は、そのカタログの項目のことで、欄に書いたものも含みます。都市（`city`）・地点と経路（`travel`）・宿の設定（`travelSettings`）・交通判断台帳（`transit`）・クイズの問題の出典（`sources`）は、都市のデータファイル `cities/mihon/mihon.data.json` の欄です。

画像は、旅行編全体のもの（リリの立ち絵）を `photos/` に、見本の街のもの（観光写真・アルバムの絵）を `cities/mihon/photos/` に置いています。サイトでのアドレスは、`assets/` の後に `photos/` の中と同じ道筋が続きます（`cities/mihon/photos/album/smp_album_market.webp` → `assets/album/smp_album_market.webp`。[台本の形](../../../docs/16_SCENARIO_FORMAT.md)の 4c-4）。音・声・動画は `public/assets/` に置きます。見本には、朝市の案内の彼女の台詞1行の声（`public/assets/voice/smp_mihon_market_guide_001.mp3`。下の「推理クイズB」）だけがあります。

各Inkの冒頭の `//` コメントに、その種類の脚本の規則を書いています。場所のファイル（都市のフォルダ `cities/mihon/` の台本）は、1つの場所の場面を knot ごとに1本にまとめる形です（knot の名前が場面のIDで、knot の頭の札で、時点・順番・地図に出る条件・題・後の行き先・終えたときの効果を決める）。場面の始まり方は3つで、地図の出来事から行く（出来事と同じIDの場面）、時点（`# at:`）に置く、ほかの場面の `# then: <場面>` で続く、のどれかです。観光地を訪ねると観光地の場面が始まり、案内（頭の札のない knot）はその場面から `-> <knot> ->` で呼び、観察は `-> observe ->` で開きます。案内・観察・クイズの順は、その書く順です（2026-12-09、[場面を1つにする](../../../docs/17_ONE_SCENE.md)の段階3b）。見本の Ink は、登録の欄だけを書いた `cities/mihon/mihon.ink` のほかは、どれも場所のファイルです。

クイズは、どの場面にも置ける部品です。場面は上から流れ、クイズの欄（`::: quiz <問題ID>` から `:::` まで。問題・3つの答え・正解の番号・ヒント・解説）を置いた所でクイズの画面を出し、推理クイズは `-> reasoning ->` で資料を選ぶ画面に止まります（主張は手伝いの knot `<場面>_claim`、追及は `<場面>_press`。追及と違う資料の後は `-> stop` で止まる所へ戻る形）。クイズの結果の画面はなく、答えると `quiz_correct`（その問いの正誤）と `quiz_score`（そこまでの正解数）が読め、点数で変わる反応は台詞で書きます。書き方は [制作ガイド](../../CONTENT_GUIDE.md#場面の中のクイズと推理クイズ2026-12-08)。

## 任意の部分

ゲームの仕組みを一通り試せるように、次の部分も入っています。なくても旅行編として成立し、外した最小の構成もビルドが通ります（`tests/sample_trip/sample-journey.test.ts` が確かめます）。外すときは、下の「ファイル」を消し、必須のファイルから下の「項目のID」の項目を消します（そのIDを値に持つ配列の要素、そのIDの文字列、そのIDのキー。例：経路は出発地か到着地が消す地点の要素。台本では、そのIDの登録の欄と、1つのIDの名前（`observation:` など）にそのIDを書いた欄を丸ごと消し、IDを並べた名前（`clues:` など）からはそのIDだけを消す）。

- 任意の部分の項目だけの欄：`cities/mihon/mihon.data.json#scenes/catalog.json`（推理クイズB・推理クイズC・停留所の推理クイズの資料の組み `reasoning` と、推理クイズCの部分の図書室の後の場面の出典と推理クイズの資料の組み。それぞれの部分が自分の項目を消し、全部を外して空になったら欄ごと消す）

### 推理クイズB（矛盾追及）

朝市の観光地の場面で、パン屋のサラの「誰も時間を守らない」という断言に、資料を1枚示します（クイズ3問の、第1問の後）。朝市の地点には、写真札を選んだときの彼女のひと言（`heroineLinesJa`）も書いています。

案内の彼女の台詞「わ、三時パンのいい匂い。……」には、台詞の声の札 `# voice: smp_mihon_market_guide_001` を付けています。声のファイル `public/assets/voice/smp_mihon_market_guide_001.mp3` は録音ではなく、見本のために作った約0.3秒の小さな音（440Hzの音、48kHz・モノラル・32kbpsのMP3、約1.5KB。`ffmpeg -f lavfi -i "sine=frequency=440:sample_rate=48000:duration=0.3" -af "volume=0.1,afade=t=in:d=0.03,afade=t=out:st=0.25:d=0.05" -ac 1 -c:a libmp3lame -b:a 32k -map_metadata -1 -fflags +bitexact -flags:a +bitexact -id3v2_version 0 -write_id3v1 0` で作った）です。「オフラインで遊ぶ」のE2E（`tests/e2e/offline.spec.ts`）が、通信のないときにこの声のファイルにサービスワーカーが応えることを確かめます（インド編を使わないため。2026-12-12）。

- ファイル：`cities/mihon/smp_mihon_market.ink`、`cities/mihon/photos/tourism/sample_trip/mihon_market.png`、`cities/mihon/photos/album/smp_album_market.webp`、`public/assets/voice/smp_mihon_market_guide_001.mp3`
- 項目のID：`smp_mihon_special_b_market`、`mihon_market`、`smp_bg_mihon_market`、`smp_img_mihon_market`、`smp_obs_mihon_market_rain`、`smp_obs_mihon_market_timer`、`smp_obs_mihon_market_rows`、`smp_mihon_market_b_q1`、`smp_mihon_market_b_q2`、`smp_mihon_market_b_q3`

### 推理クイズC（証拠連結）

図書室の観光地の場面で、司書のイオに資料を2枚組み合わせて示します（クイズ3問の、第2問の後）。

図書室の場面の後（`# at: scene smp_mihon_special_c_library`、`# priority: +1`）には、時点に置いた場面の中のクイズと推理クイズの例もあります（docs/17 段階2）。時計番のトーマが、クイズの欄（`::: quiz`）で2問を出し、その間で「時計は何度も直された」という主張に資料を1枚示します（`-> reasoning ->`。資料と正解は `mihon.data.json` の `scenes/catalog.json` の `reasoning`）。相手の紹介の札（`# introduce:`）は書いておらず、場面は最後の行で終わります。

- ファイル：`cities/mihon/smp_mihon_library.ink`、`cities/mihon/photos/tourism/sample_trip/mihon_library.png`、`cities/mihon/photos/album/smp_album_library.webp`
- 項目のID：`smp_mihon_special_c_library`、`mihon_library`、`smp_bg_mihon_library`、`smp_img_mihon_library`、`smp_obs_mihon_library_diary`、`smp_obs_mihon_library_letters`、`smp_obs_mihon_library_weather`、`smp_obs_mihon_library_hours`、`smp_mihon_library_c_q1`、`smp_mihon_library_c_q2`、`smp_mihon_library_c_q3`、`smp_mihon_library_records`、`smp_mihon_library_records_q1`、`smp_mihon_library_records_q2`

### 地図から行く場面

時計塔の地点に、地図から何度でも行ける場面「広場のひと回り」があります（docs/17 段階2b）。`# at:` を書かない場面（`# scene` だけ）は、データファイルの `travel` の `events` に同じIDの出来事を書くと、地図から始まります（地点・時間・入場料は出来事に書きます）。行くたびに `# on_done: count smp_mihon_square_walks` で数が1つ増え、3度目からは台詞が変わります（`cond("count smp_mihon_square_walks >= 2")`）。「鐘が鳴るまで、待ってみよう」を選ぶと、`# then: smp_mihon_square_bell` で、地図に出ない場面「ベンチで待つ鐘」へ続き、その後に `# at: scene smp_mihon_square_bell`（`# priority: +1`）の場面が流れます。題（`# title:`）があるので「話」になり、初めて行くときは題名の札、初めて終えたときは「完」の判が出ます。「ベンチで待つ鐘」は、場面の中で観光地の観察を開く例でもあります（段階3a）。頭の `# observe: mihon_clock_tower` と本文の `-> observe ->` で、時計塔の観察が場面の中に出ます（写真を調べ、資料を読めます）。「進む」を押すと、`# at: observe mihon_clock_tower` の場面（近道の会話）が待っていれば先にそれが流れ、終わると観察に戻ります。なければ場面の続きを読みます。時計塔の場面を始めた後だけ開きます（`cond("started smp_mihon_main_clock_tower_battle")`。2026-12-09 の段階3c-2 で、条件 `visited <観光地>` はなくしました）。

- ファイル：`cities/mihon/smp_mihon_square.ink`
- 項目のID：`smp_mihon_square_walk`

### 時点の場面と品物

時計塔に着くとすぐ（観光地の場面の前。`# at: place mihon_clock_tower`）、子どもから「三時のしおり」を受け取り（入手）、観光地の場面の後の場面でヒロインに渡せます（贈与。その最初の行では、ポケットのしおりを行の札 `# item_out:` で取り出して紙の札で見せます。見せるだけで、品物は動きません）。受け取る場面と渡す場面の2件で1組です（使い道が要るのは、次の都市がある都市の、持ち歩く印のない品物だけです。見本の街は旅の最後の都市ですが、使い道のある形を手本にしています）。観察の後の会話（近道を教わる）と、観光地の場面の後の鐘の会話（鐘楼に上がると、ときめきが上がる）、デートの中でしおりを渡すかの「場面の中の選択」もあります。どれも時計塔の場所のファイルの knot で、起きる時と順番は knot の頭の札（`# at:`・`# priority:`・`# when:`）で決めています（`-1` はその時点の場面の前、`+1`・`+2` は後。観察の後の会話は `at: observe mihon_clock_tower` と `priority: +1` で、観察で「進む」を押すと始まり、終わると観察に戻ります）。品物・人物・フラグは `cities/mihon/mihon.ink` の登録の欄（`::: item`・`::: person`・`::: flag`）に、名前付きの条件は `journey.data.json` の `progression/story.json` に宣言します（人物の紹介 `description:` は、出会った後に旅の記録の「出会った人」に出ます。リリの SNS の自己紹介 `sns` は、欄に書けないので `mihon.data.json` の `progression/story.json`）。リリには仮の立ち絵があり（`presentation/characters.json`。人物の `characterId`）、SNS の投稿にコメントといいねをします（下の「SNS」）。

- ファイル：`cities/mihon/mihon.data.json#progression/story.json`（リリの SNS の自己紹介）、`journey.data.json#progression/story.json`（名前付きの条件）、`journey.data.json#presentation/characters.json`、`journey.data.json#presentation/own-artwork.json`、`photos/characters/smp_mihon_lili/neutral.webp`
- 項目のID：`smp_mihon_bookmark_stall`、`smp_mihon_bookmark_gift`、`smp_mihon_clock_gears`、`smp_mihon_clock_bell`、`smp_mihon_date_bookmark_aside`、`smp_mihon_three_bookmark`、`smp_mihon_lili`、`smp_mihon_lili_told_why`、`smp_mihon_bookmark_to_heroine`、`smp_mihon_bookmark_kept`、`smp_mihon_lili_heard`、`smp_mihon_bookmark_before_leaving`、`smp_mihon_lili_seeoff`（場所のファイルからは、その knot と、その ID を書いた行を消し、投稿のファイルからは、リリの人物IDを名前にしたコメント（stitch）と、その ID を書いた行（`# likes:`）を消し、`cities/mihon/mihon.ink` からはリリと品物と3つのフラグの欄を、`journey.data.json` からは名前付きの条件を消す。最後の2つは下の「ほかの時点の場面と都市の終わり」で説明するエピローグの前の場面で、ここで宣言するリリとフラグを使うので、この部分と一緒に外す）

### ほかの時点の場面と都市の終わり

地点や観光地の場面のほかの時点（デート・フィナーレ・エピローグの前後、移動、宿）に置いた場面の例です。

- デートの前（`# at: scene smp_mihon_date_tower_square` の `-1`、昼だけ）：ベンチを塗る男の人（3択。手伝うと少しお金を得る）。露店（`# at: place`）は「また今度」の後、デートやフィナーレの前にもう一度出ます。
- 移動（`# at: trip rental_bicycle from mihon_hotel`）：宿から初めて貸し自転車で出るとき、宿を出る前に（借りた後、先にほかの場所から乗ったときは、もう出ない）。
- 宿（`# at: hotel mihon_hotel`）：鐘を聞いた日の眠る前（`-1`）と、時計塔へまだ行っていない朝（`+1`）。
- エピローグの前（`# at: scene smp_mihon_epilogue`）：デートで「もう少し持っていたい」と答えたしおりを、街を出る前に渡すか（`-2`。持っている品物を、都市を出る前に使う例）と、露店のリリの見送り（`-1`）。
- 都市の終わり（`cities/mihon/smp_mihon_city_end.ink`）：フィナーレの前の砂糖菓子（`# on_done: money -20`）と、フィナーレの後の広場（「今日は、ここまでにしよう」の `# then: smp_mihon_epilogue`）。見本の街のフィナーレの場面は頭に `# then:` を書かないので、フィナーレの後は街歩きに戻り、エピローグはこの広場の `# then:` と、必須の宿の場所のファイルの翌朝の場面（宿の `+2`、`# then: smp_mihon_epilogue`。「もう少し、歩こう」を選んだ人の受け皿）から開きます。この部分を外すと、翌朝の場面だけから開きます（ほかの旅行編は、フィナーレの場面の頭の `# then:` ですぐに開きます。2026-12-09）。

- ファイル：`cities/mihon/smp_mihon_city_end.ink`
- 項目のID：`smp_mihon_date_bench_painter`、`smp_mihon_hotel_bell_night`、`smp_mihon_hotel_morning`（場所のファイルからは、その knot と、その ID を書いた行を消す。エピローグの前の2つの場面は「時点の場面と品物」の、移動の場面は「乗り物（貸し自転車）」の項目のIDにあり、それぞれの部分と一緒に外れる）

### 会話の手がかりと時点の推理クイズ

会話で聞いたことを手がかり帳に記録し、街を出る前の時点（エピローグの時点）に置いたクイズの場面の、推理の証拠にする例です（2026-11-18。2026-12-08 の docs/17 段階2c-1 から、クイズは場面（`# scene`）の中に書きます）。時計塔の鐘の会話で「下から見上げておく」を選ぶと、トーマが乗合馬車の合図を話し、選択肢の札 `# clue:` で手がかり「夕方の鐘の合図」が手がかり帳に入ります（画面の上に「手がかり帳に…を記録しました」と短く出ます）。その手がかりを持っていると、エピローグの前（`# at: scene smp_mihon_epilogue`、`# priority: -3`、`# when: clue …`）に、時計塔の下の架空の停留所で、切符売りのヨナ（`# person: smp_mihon_yona`、最初の台詞の `# introduce:` で名札が紹介になる）とのクイズの場面が始まります。場面の中で問題（`::: quiz`）に答え、推理クイズ（`-> reasoning ->`。資料は `scenes/catalog.json` の `reasoning`）で証拠を選び、場面が終わると、エピローグの前の次の場面へ続きます。停留所（観察の欄 `::: observation mihon_coach_stop`）は推理の手がかりを持つだけの観察で、地図の出来事も、案内・クイズも、`# observe:` で開く場面もありません。手がかりを拾わずに進む人には、この場面は流れません。

- ファイル：`cities/mihon/smp_mihon_coach_stop.ink`
- 項目のID：`smp_mihon_special_b_coach`、`mihon_coach_stop`、`smp_obs_mihon_coach_bell`、`smp_obs_mihon_coach_timetable`、`smp_obs_mihon_coach_trough`、`smp_mihon_coach_b_q1`、`smp_mihon_coach_b_q2`、`smp_mihon_coach_b_q3`（場所のファイルからは、その ID を書いた行（時計塔の鐘の会話の `# clue:` の札）を消す。鐘の会話は「時点の場面と品物」の部分にあり、それだけを外すと手がかりを渡す場面がなくなり、この場面は決して流れないと `content:build` の注意に出ます（止まりません））

### 乗り物（貸し自転車）

徒歩のほかに、宿で借りる貸し自転車で街を回れます。借りるまでは自転車の経路に乗れず、借りなくてもどこへでも歩いて行けて、宿に帰れます。宿で一度払うと、見本の街にいるあいだ乗れます（次の都市へ出発すると返したことになります）。乗り物の宣言（`manifest.json` の `transportModes`、`"rental": true`）、自転車の経路、宿の貸し出し（`mihon.data.json` の `travelSettings` の `rentals`）、都市ごとの交通判断台帳（`mihon.data.json` の `transit`）の書き方を示します。宿から初めて乗るときの会話（移動の時点の場面）は、上の「ほかの時点の場面と都市の終わり」で説明しています。

- ファイル：`cities/mihon/mihon.data.json#transit`
- 項目のID：`rental_bicycle`、`smp_mihon_first_bicycle`（場所のファイルからは、その knot と、その ID を書いた行を消す）

### その国の言葉

訪ねた国の言葉を、台詞の行の札で覚える例です（2026-11-11）。時計塔の観光案内で扉の文字の行が出ると、架空の言葉「Trisól（トリソル）」を覚え、その言葉のカード（「旅のことば」）が台詞と一緒に会話の窓の下に出て、ノートの「旅のことば」に並びます。語は `cities/mihon/mihon.ink` の欄 `::: word`（出典は `mihon.data.json` の `learning/local-words.json`）、覚える行は場所のファイルの札 # local_word: です。

- ファイル：`cities/mihon/mihon.data.json#learning/local-words.json`
- 項目のID：`smp_mihon_word_trisol`（場所のファイルからは、その ID を書いた行（札とその説明のコメント）を消す）

### 旅の図鑑

日本の旅行者がすぐには思い浮かべられない言葉に、初めて出会った行で、会話の窓の下に写真と1行の説明のカードを出す例です（2026-11-13）。朝市の観光案内の2行目で架空のパン「三時パン」が出ると、その台詞の下にカードが出て、⚙設定の「旅の図鑑」に入ります（同じセーブでは二度と出ません）。言葉は `cities/mihon/mihon.ink` の欄 `::: term`、写真は `tourism/catalog.json` の `assets` に出典つきで登録した自作の絵、カードを出す行は場所のファイルの札 # term: です。朝市の観光案内は推理クイズBの部分にあるので、推理クイズBだけを外すと、札のない言葉として `content:build` の注意に出ます（止まりません）。

- ファイル：`cities/mihon/photos/tourism/sample_trip/mihon_sanji_pan.png`
- 項目のID：`smp_term_mihon_sanji_pan`、`smp_img_mihon_sanji_pan`（場所のファイルからは、その ID を書いた行（札）を消す）

### 旅の展示室

展示されている物を、写真を大きく見せて深く解説する例です（2026-12-13）。時計塔の観光案内で扉の上の石の行が出ると、架空の「時計塔の扉石」の絵が、すりガラスの額に入って会話の窓の上に大きく出ます。同じ札の行が2行続くあいだ出たままで、1行目は時計の印を、2行目は彫られた文字を囲んで示します（札 # exhibit_focus:）。額をタップすると、大きくして細部を見られ、名前・場所・解説を読めます。出会った展示は、ノートの「旅の展示室」に並びます。展示は `cities/mihon/mihon.ink` の欄 `::: exhibit`（解説の出典 `sources` は `mihon.data.json` の `gallery/exhibits.json` の同じIDの項目）、絵は `tourism/catalog.json` の `assets` に出典つきで登録した自作の絵、出す行は場所のファイルの札 # exhibit: です。

- ファイル：`cities/mihon/photos/tourism/sample_trip/mihon_door_stone.png`、`cities/mihon/mihon.data.json#gallery/exhibits.json`
- 項目のID：`smp_exhibit_mihon_door_stone`、`smp_img_mihon_door_stone`（場所のファイルからは、その ID を書いた行（札とその説明のコメント）を消す）

### 観察の写真を何枚も

1つの観光地で、写真を何枚も見て観察する例です（2026-11-30）。時計塔の観察は、時計塔の絵（観光地の `imageAssetId`）の次に、文字盤と歯車を近くで描いた2枚目（観光地の `observationImageAssetIds`）を見られ、2枚目の上に観察ポイント「歯の欠けた歯車」（手がかりの `imageAssetId` で2枚目を指す）があります。どの問題にも結び付かない観察だけの手がかりです。書き方は [制作ガイド](../../CONTENT_GUIDE.md#観光データの項目)。

- ファイル：`cities/mihon/photos/tourism/sample_trip/mihon_clock_tower_face.png`
- 項目のID：`smp_img_mihon_clock_tower_face`、`smp_obs_mihon_clock_tower_gear`

### SNS（旅の記録の「SNS」）

旅の記録の「SNS」に届く投稿の例です（2026-11-26。[SNS の仕様](../../SNS_PLAN.md)）。デート「三時までの席」を遊ぶと、その最後の行で時計塔の写真がアルバムに入り、その夜（21時の夜の画面か、ホテルで休んだとき）に、ヒロインの投稿が届きます。投稿は都市のフォルダのファイル `cities/<都市ID>/posts.ink` の knot に書き、場面としては流れません。投稿には、リリのいいね（`# likes:`）と、リリのコメントとヒロインの返事があります。SNS に出られるのは立ち絵のある人だけなので（立ち絵のない人の投稿・コメント・いいねはビルドが止めます）、見本の街では仮の立ち絵のあるリリだけが書きます。リリは「時点の場面と品物」の人なので、その部分を外すと、リリのコメントといいねも消えます。

- ファイル：`cities/mihon/posts.ink`
- 項目のID：`smp_post_mihon_three_seats`

## 遊び方の流れ

1. 宿から時計塔へ移動し、話「止まった針の理由」を選ぶ。観光地の場面で案内を読み、観察ポイントを見て、時計番のトーマのクイズ（3問）に答える。
2. 話を1つ終えると（デートの場面の頭の `# when: count mihon_stories >= 1`）、デート「三時までの席」を始められる。デートを終えると、時計塔で告白の場面「止まった針の下で」を始められる（返事は、場面を始めたときの関係の値で、成立・保留・断りのどれかに決まる。保留のときは、彼女の返事の場面「三時の返事」が地図に出る）。
3. （任意）時計塔に着いたとき（観光地の場面の前）と、観光地の場面の後に、時点に置いた場面が起きる（観察で「進む」を押したときの会話と、観光地の場面の後の鐘の会話もある）。朝市・図書室も、訪ねると観光地の場面で案内と観察のあとに推理クイズ（B・C）が始まる。見本のフィナーレは、地図に出る条件（時計塔の場所のファイルのフィナーレの場面 `smp_mihon_finale_battle` の頭の `# when:`）に、時計塔・朝市・図書室の3つの場面を `done <場面>` で全部書いているので、3つを終えると地図に出る（任意の部分を外すと、その場面の条件の行も消える）。
4. 時計塔で都市フィナーレの場面「時計を動かす日」（クイズ5問）。見本の街のフィナーレは頭に `# then:` を書かないので、終わると街歩きに戻る。
5. フィナーレの後の広場で「今日は、ここまでにしよう」を選ぶか（任意の部分）、宿で休んだ次の朝に、エピローグへ続く。エピローグを終えると都市をクリアし（`# on_done: clear`）、旅が終わる（2都市目はない）。

`tests/sample_trip/route.test.ts` が、この流れを実際のゲームの関数で進め、手順ごとに保存と復元を確かめます。

## IDの付け方

- 地点・観光地：都市IDで始める（`mihon_clock_tower`）。観光地の地点IDは観光地IDと同じにする。
- それ以外のID（場面・問題・背景・画像・観察ポイント・品物・人物・フラグ）と台本のファイル名：接頭辞 `smp_` で始める（場所のファイルは `cities/mihon/smp_mihon_<場所>.ink`、ストーリーIDは `places/smp_mihon_<場所>`）。
- 地図の出来事のIDは、それが始める場面（観光地の場面・フィナーレ・デート・告白など）のIDと同じにする（2026-12-09、段階3c-1・4a）。
- 乗り物のID：旅行編の中だけで使うので、接頭辞 `smp_` を付けない（`rental_bicycle`）。`walk` は使えない（徒歩は最初からある）。セーブデータ（借りた乗り物）に入るので、公開したあとは変えない。見本では、任意の部分を外すときにIDと同じ文字列を消すので、絵の種類の名前（`kind` の `bicycle`）と違うIDにしている。

場面と問題の名前は、すべての旅行編で「頭 ＋ 役割 ＋ 場所・話題」の形にします（[技術設計の「IDの付け方」](../../../docs/02_TECH_ARCHITECTURE.md#idの付け方) と同じ決まり）。頭は `<接頭辞>_<都市ID>` で、見本では `smp_mihon` です。場面に種類はありませんが、名前の役割の語は、場面で起きることで選びます。

| 場面で起きること | 場面のID（knot の名前。全旅行編で1つずつ） | 見本の例 |
| --- | --- | --- |
| 観光地の案内・観察・クイズ | `<頭>_main_<観光地>_battle`（観光地の場所のファイル `<頭>_<観光地>.ink` の knot。同じIDの地図の出来事から行く。`journey:scaffold` はこの名前を本筋の観光地の場面として読む） | `smp_mihon_main_clock_tower_battle` |
| 推理クイズ（B・C）のある観光地 | `<頭>_special_b_<観光地>`、Cは `special_c`（同じIDの地図の出来事から行く。手伝いの knot は `<場面>_claim`・`_press`） | `smp_mihon_special_b_market`、`smp_mihon_special_c_library` |
| 都市フィナーレ | `<頭>_finale_battle`（会場の地点の場所のファイルの knot。同じIDの地図の出来事から行く。`journey:scaffold` はこの名前を読む） | `smp_mihon_finale_battle` |
| 観光地の案内 | `<頭>_<観光地>_guide`（観光地の場面が `-> <knot> ->` で呼ぶ、頭の札のない knot） | `smp_mihon_market_guide` |
| デート・告白・返事 | `<頭>_date_<場所・出来事>`（デートの地点の場所のファイルの knot。同じIDの地図の出来事から行く） | `smp_mihon_date_tower_square`、告白 `smp_mihon_date_confession`、彼女の返事 `smp_mihon_date_answer` |
| 時点に置く場面・続く場面 | `<頭>_<出来事>` | `smp_mihon_bookmark_stall`、`smp_mihon_square_bell` |
| 到着・エピローグ | `<頭>_arrival`（到着の時点の場面）・`<頭>_epilogue`（宿の場所のファイルの knot） | `smp_mihon_epilogue` |
| 場所のファイル（その場所の場面をまとめる） | ファイル名 `<頭>_<場所>.ink`、ストーリーID `places/<頭>_<場所>`（場所は観光地・地図の地点のIDから都市名を除いた名前。一つの場所の場面は、`_<内容>` を付けた別のファイルに分けてもよい。場面のIDは変わらない） | `smp_mihon_clock_tower.ink`（`places/smp_mihon_clock_tower`） |

- 使う文字は英小文字・数字・`_` だけ。英語のレベル（`B1`）や連番（`_01`）は名前に入れない。番号で区別せず、違いを表す語を選ぶ。
- 会話の名前の「観光地」は、観光地IDから都市名を除いた名前（`mihon_clock_tower` → `clock_tower`）。デートの「場所・出来事」は、デートで過ごす場所の短い名前（時計塔の広場 → `tower_square`）。2つのデートが同じ場所を使うときは、出来事を表す語にする。
- 終わりの `_battle` は、クイズの場面を種類で分けていたころの名前の名残（場面のIDは保存と声の住所に入るので変えていない。[場面を1つにする](../../../docs/17_ONE_SCENE.md)）。新しい場面に付ける必要はないが、`journey:scaffold` は観光地の場面とフィナーレを上の名前で探す。
- クイズは、その場面の knot の中のクイズの欄から、ビルドが作る（クイズのIDはなく、場面のIDで呼ぶ）。

問題ID ＝ `<頭>_<観光地>_<要点>`。クイズの欄に使う。

- 問題IDの「観光地」は、もっと短くしてよい。観光地IDの中の続いた語を使う（例：`agra_fort` → `fort`、`taj_mahal` → `taj`、`city_palace` → `palace`）。1つの場面の中では同じ名前を使う。都市フィナーレは `finale`。
- 推理クイズ（B・C）のある場面の問題は、観光地のあとに `b`・`c` を付ける（例：`mi_milano_la_scala_b_q2`、`smp_mihon_market_b_q1`）。同じ観光地にクイズのある場面が3つあっても分けられる。
- 要点は短い英語（1〜3語。数字も使える。例：`gt_delhi_qutb_iron_pillar_fence` の `iron_pillar_fence`、`gt_delhi_humayun_1857_arrest` の `1857_arrest`）か、`q1`〜`q5`。
- 問題IDは、すべての旅行編を通して重ならないようにする（本番のクイズの問題は `content:build` が調べる）。問題IDの形そのものは検査しない。

`npm run journey:new` で複製すると、接頭辞 `smp` と都市ID `mihon` が置き換わるので、複製した旅行編の名前もこの決まりに合います（例：`--prefix ky --city kyoto` なら、観光地の場面 `ky_kyoto_main_clock_tower_battle`、問題 `ky_kyoto_clock_tower_q1`）。

## 新しい旅行編の元にする

`npm run journey:new -- <旅行編ID> --name <旅行編の日本語名> --city <都市ID> --city-name <都市の日本語名> [--prefix <接頭辞>] [--with-optional]` で、この見本を `journeys/<旅行編ID>/content/` に複製します。旅行編ID `sample_trip`・接頭辞 `smp`・都市ID `mihon`（IDの一部・ファイル名・画像のフォルダ名を含む）を置き換え、準備中（`status: "preparing"`、都市は `productionStatus: "prototype"`、画像は `isPlaceholder: true`）にして、この `README.md` の代わりに置き換えるものの一覧 `CHECKLIST.md` を置きます。任意の部分は `--with-optional` を付けたときだけ複製します（外し方は上の「任意の部分」と同じで、`scripts/sample-journey.ts` が README のこの一覧から行います）。架空の文章・出典・画像が残っているうちは `npm run journey:readiness` が「見本の…が残っています」と示し、`npm run journey:release` は公開を止めます。手順全体は [新しい編を追加する手順](../../../docs/02_TECH_ARCHITECTURE.md#新しい編を追加する手順) を参照してください。

この README の必須ファイルの表と「任意の部分」の一覧は、`journey:new` とテストが読みます。表の行（ファイル・役割・エラーの3列）、`### ` で始まる部分の名前、`- ファイル：` と `- 項目のID：` で始まる行の形を保って編集してください。
