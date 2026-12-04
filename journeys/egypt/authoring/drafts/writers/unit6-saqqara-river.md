# 単位6 カイロの外と川（サッカラ・ツアー・ファルーカ・カイロタワー）の報告（2026-11-29）

作業木のブランチ `worktree-agent-af4e7f580b45e4413`（元のコミット a7d193a。作業木が古い main にいたので、始める前に a7d193a へそろえた）。

## 書いた knot

| ファイル | knot | 種類・時点 | 中身 |
| --- | --- | --- | --- |
| `stories/places/eg_cairo_saqqara.ink` | `eg_cairo_trip_saqqara_taxi` | 寄り道（`# at: trip taxi to cairo_saqqara`、-1。一度きり） | 運転手アシュラフの昼のターメイヤ（英語の3択）と、運転手になりたい息子の話 |
| 同 | `eg_cairo_saqqara_guide` | 観光案内 | 十四の彫られた扉と一つの本当の入口、葦と丸太の形の石の柱廊、六段のピラミッド、セルダブののぞき穴（中は写し）。クイズの答えは言わない |
| 同 | `eg_cairo_main_saqqara_battle` | クイズ（3問） | 写真を止められる → 名乗る → 「イムホテプの墓はどこ」（撮影はモロッコ）→ 問1 → 入れない礼拝堂 → 問2（読むのは三人の論文）→ 本物の呪いの文 → 問3 →「掃除当番への張り紙」→ ハムナプトラがきっかけだったと白状 → 光に間に合わない → （ターメイヤを持っていれば渡せる）→ ホルエムヘブの使われなかった墓 |
| `stories/places/eg_cairo_tour_dahshur.ink`（新） | `eg_cairo_tour_dahshur_morning` | ツアー out の前（-1） | 宿の前のターレクと42枚のカード（販売で書き分け） |
| 同 | `eg_cairo_tour_dahshur_out_leg` | 区間の語り | カードの声と素の声。上エジプトは南（川上） |
| 同 | `eg_cairo_tour_dahshur_memphis` | out の後（+1） | 横たわるラムセス2世（相棒はGEM。大英博物館に断られた）、アラバスターのスフィンクス（トトメス4世の時代かもしれない）、カード十二番の言い間違い |
| 同 | `eg_cairo_tour_dahshur_to_leg` | 区間の語り | 1996年まで軍の土地。ターレクが十二番を見返す |
| 同 | `eg_cairo_tour_dahshur_bent` | to_dahshur の後（+1） | 屈折ピラミッド、赤い（コウモリの）ピラミッド、サッカラと競った王、急すぎて盗まれなかった化粧石。言い間違いを本人にだけ伝えるか（主人公が／彼女に任せる／言わない） |
| 同 | `eg_cairo_tour_dahshur_back_leg` | 区間の語り | ターレクが自分の口で言い直す（どの道でも）。メンフィスの名はペピ1世のピラミッドの名、エジプトの名はプタハの神殿の名 |
| 同 | `eg_cairo_tour_dahshur_back_car` | 車の中の交流（after leg） | How was my tour?（英語の3択）。評価の星は分からないまま |
| `stories/places/eg_cairo_nile_felucca.ink` | `eg_cairo_date_nile_felucca` | デート（2回×3択） | 船頭アッバース。風で上り流れで下る。三通りの「ヤッラ」。船を売るかもしれない、と川の上でだけ言う（決めない） |
| `stories/places/eg_cairo_tower.ink` | `eg_cairo_date_tower` | デート（夜。2回×3択） | 突き返された金の塔（彼女が「将軍の文書の話だから分からない」と言い分ける）、ハスの花の形、アフリカ一は1年だけ |

推敲：全部を一度読み返し、長い行を分け、時刻と年の上下の言い方（「年下に見えた」）、意味の通らない受け答えなどを直した。

## 設計から変えた所と理由

1. **ツアーにクイズを置かないため、見学の中身を区間の後の場面に書いた**（指示どおり `eg_cairo_tour_dahshur_quiz` は作っていない）。今の仕組みでは、ツアーの見学の行程は「ツアー専用の地点のエピソードか特殊戦」でなければならず、どちらもクイズが要る。そこで見学の行程の地図の出来事 `eg_cairo_tour_memphis_visit`・`eg_cairo_tour_dahshur_visit` を **制作中の印（`"contentStatus": "pending_content"`）** で `travel/cairo.json` に足した。ビルドは通るが、**制作中の出来事を含むツアーは街歩きに出ない（遊べない）**。下の「メインの会話へ」1。
2. 制作中の出来事は、地点が都市の `landmarkIdsPlanned` にないとビルドが止まるので、**`cities/cairo.json` の `landmarkIdsPlanned` に `cairo_memphis`・`cairo_dahshur` を足した**（私のファイルの外。データの担当が `cairo_ibn_tulun`・`cairo_egyptian_museum` を同じように足しているのに合わせた）。
3. 行程に **メンフィスの見学も足した**（宿 → メンフィス → ダハシュール → 宿。メンフィスの地点にも出来事がないと「ツアーのないツアー専用の地点」の注意が出るため）。
4. ターレクの言い間違いの気づき方：彼女がカードの文字を見て気づく（カードの十二番の最初の語は Egypt、読んだのは Memphis）。Web 予約では客の手元にも同じカードがある。主人公の伝え方の選択は、設計どおり3つ。帰りの車で、彼はどの道でも自分で言い直す。二人だけの車なので「客全員に」は「お二人に」にした。
5. **サッカラの訪問の順を `["guide","battle","observe"]` にした**（`tourism/catalog.json` の `order`）。会話の手がかり（`kind: "document"`）は観光地の `clueIds` に載せる決まりで、載せると観察の間に「資料を読む」で読めてしまい、クイズの前に問3の答えが見える。クイズの後に観察を置けば、手がかりはクイズの `# on_done:` で先に記録される。案内の終わり（「あの扉の写真を撮っておきたいな」）がクイズの始まりにつながる順でもある。
6. ターメイヤ `eg_cairo_taameya`：設計は「その場で食べる」品物だったが、置いていく品物には使い道が要るので、**アシュラフが「後で食べな」ともう一つ包んでくれ、サッカラのクイズの後に、昼ごはんが乾いたパンのハーテムへ渡せる**（`# give:`）ようにした（設計の「暮らしの手触り：大学院生の安い昼食」）。渡さない選択肢もある。
7. ツアーのクイズの相手だったターレクは、ふつうの人物（`eg_tarek`）として登録した。
8. ファルーカの代金（Wikivoyage の「乗った後に払う」）は、ゲームが着いたときに入場料として払うので、台詞にしなかった。

## 足した ID（設計にないもの。どれも `eg_` で始まる）

- フラグ：`eg_cairo_tarek_told_player`（主人公がターレクに伝えた）・`eg_cairo_tarek_told_her`（彼女が伝えた）。帰りの区間の語りで読む。
- 地図の出来事：`eg_cairo_tour_memphis_visit`・`eg_cairo_tour_dahshur_visit`（制作中の印）。
- 品物：`eg_cairo_taameya`（設計の名のまま。中身を上の6のとおり変えた）。
- 手がかりの factId：`eg_fact_cairo_saqqara_curse_priests`・`eg_fact_cairo_horemheb_tomb`。
- 思い出：`eg_cairo_date_nile_felucca_memory`・`eg_cairo_date_tower_memory`。

## 共有カタログで足した・直した項目

- `progression/story.json`（新しく作った）：人物 `eg_hatem`（呼び名「青年」）・`eg_ashraf`（呼び名「運転手」）・`eg_tarek`・`eg_abbas`（呼び名「船頭」）、フラグ2つ。絵（`characterId`）はない。
- `encounters/catalog.json`（新しく作った）：品物 `eg_cairo_taameya`。
- `scenes/catalog.json`（新しく作った）：`eg_cairo_trip_saqqara_taxi`、ツアーの `out_leg`・`memphis`・`to_leg`・`bent`・`back_leg` の出典。ほかの場面は `# sources: none` か、案内・クイズ・デート（観光地・クイズ・行き先の出典）。
- `tourism/catalog.json`：会話の手がかり `eg_clue_cairo_saqqara_curse`・`eg_clue_cairo_horemheb`（観光地 `cairo_saqqara`。その `clueIds` にも足した）、サッカラの `descriptionJa` と `order`。
- `battles/catalog.json`：`eg_cairo_main_saqqara_battle` の紹介・肩書・相手の紹介。
- `progression/journey.json`：`eg_cairo_main_saqqara` の紹介と終えた後の題・文。
- `romance/date_catalog.json`：2つのデートの紹介と終えた後の題・文。
- `romance/presentation.json`：`memories` に2つ。
- `travel/cairo.json`：`events` に制作中の出来事2つ。
- `cities/cairo.json`：`landmarkIdsPlanned` に2つ（上の2）。
- `tours/eg_cairo_tour_dahshur.json`（新）：行程5（out 60分・memphis・to_dahshur 30分・dahshur・back 80分。9:00発、14:05ごろ帰着）、販売2（宿の受付 `hotel_desk` EGP 4,000、予約サイト `web` EGP 3,600。どちらも2人分・入場料込み、ゲームの値）。

## 出典について

- この作業で開き直して確かめたもの（2026-11-29）：Wikipedia「Memphis, Egypt」「Bent Pyramid」「Red Pyramid」「Pyramid of Djoser」「Dream Stele」「Great Sphinx of Giza」「Cairo Tower」（いずれも記事の元の文）、Wikivoyage「Dahshur」「Memphis (Egypt)」「Cairo」（元の文）、観光・考古省の「Dahshur」「The Bent Pyramid」のページ、FOSSGIS の OSRM（区間の道路の距離）。
- 調査の資料から写したもの：Falafel（文化 S40）、Curse of the pharaohs（文化 S02）、サッカラのホルエムヘブ（観光・考古省、main Q5）、ハムナプトラの撮影地（文化 S37。クイズの場面の台詞だけ）、ファルーカ（sub F1・F2。行き先の facts にある）。
- ミト・ラヒーナの券 EGP 200 は、都市データの担当の出典（egymonuments.com）をそのまま引いた。私は開いていない。

## `content:build` の結果

通る。注意は7件で、どれも前からあるクイズ・単語の「日本語の欄に日本語がない」。始める前の注意にあったツアーの注意2件（ツアーのないツアー専用の地点）は消えた。単体テストは流していない（変えたのはコンテンツだけ）。

## 残ったこと

- SNS（ハーテム・アッバースの投稿）は単位8。
- アルバムの写真（`# photo:`）は、エジプト編に絵がまだないので書いていない。
- 声の札はない。

## メインの会話へ

1. **ツアーは今、遊べない。** 見学の行程の出来事が制作中の印なので、`tourListed` がツアーを出さない。次のどちらかが要る：
   - (a) 仕組み（`scripts/tour-validation.ts`・`src/domain/tour.ts`・`occasion.ts`）で、**クイズのない見学**（ツアー専用の地点の、案内や場面だけの出来事）を開けるようにする。中身はもう区間の後の場面（+1）に書いてあるので、見学そのものは空でもよい。できたら、`travel/cairo.json` の2つの出来事から `contentStatus` を外し、その形に合わせる。
   - (b) やはりダハシュールに3問のクイズを置く（設計の4章の表がある）。
   どちらにするか決まるまで、`cities/cairo.json` に足した2つの `landmarkIdsPlanned` も、仮の置き場として残る。
2. サッカラの訪問の順を、観察が最後になるように変えた（上の5）。会話の手がかりを、観察のある観光地に載せると観察の間に読めてしまう仕組みなので、ほかの単位（王家の谷の `eg_clue_luxor_carter_diary` など）も同じ注意が要る。
3. ルクソールの王家の谷の担当は、`cond("clue eg_clue_cairo_horemheb")` で読める（サッカラのクイズを終えると記録される）。推理クイズB の担当には、設計どおり別の ID（`eg_clue_cairo_museum_saqqara_curse`）で資料を作ってもらう（`eg_clue_cairo_saqqara_curse` はサッカラの観光地の手がかり）。
4. 他の単位の物を前提にした台詞：ツアーの朝の地の文に受付の「ナビール」の名（台詞はない）、サッカラのクイズとツアーで「宿でもらった絵はがき」（カイロ到着で必ず受け取る設計）。到着の場面が変わったら、ここも合わせる。
5. ツアーの値段（4,000・3,600）と、ターメイヤの扱いは、最後のバランス調整で見直してよい。
