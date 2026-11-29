# 単位1 カイロの宿と駅（2026-11-29）

担当のファイル：`content/journeys/egypt/stories/places/eg_cairo_hotel.ink`（書き直し）と、新しい `eg_cairo_depart.ink`。
元のコミットは `a7d193a`（作業木の枝は最初 `0dffa1f` だったので、`claude/lucid-goldberg-u4fxm2` の `a7d193a` にそろえてから書いた）。

## 書いた knot

### `eg_cairo_hotel.ink`

| knot | 種類・時点 | 中身 |
| --- | --- | --- |
| `eg_cairo_arrival` | 到着（`cities/cairo.json` の `arrivalStoryId`） | 夜の宿。ナビールの紙の台帳、忘れ物の引き出し、夢の碑文の絵はがき（`# on_done: item`）。裏の英文は Wikipedia「Dream Stele」の訳文のまま（`# letter: note` と訳）。後半は割れて読めない・夢を見た王子の墓は王家の谷・夜の寝台列車で行き来できる、をナビールが渡す。彼女は「どこから回ってもいいよ」と言いながら余白をなぞる（段階1） |
| `eg_cairo_hotel_bar` | 道中交流・宿の眠る前（-1）。`time night`・`not met eg_edmund`・`until: seen eg_cairo_depart_first` | バーの作家エドマンド。英語3択（Is it a ghost story? ／ It's a dream, not a curse. ／ Who wrote this?）。正誤なし。`# person:` で `met eg_edmund` |
| `eg_cairo_hotel_morning_greeting`〜`_last` | 会話・宿の起きた後（+6〜+2） | ナビールの朝の一言を毎朝ひとつずつ5回（光の朝を・ダハシュールの車・片方の手袋・盛った昔話・最後の日に引き出しを空にする）。ひと朝に一つだけ流れるよう、後の回ほど番を先にし、前の回を見たことを条件にした（knot の前のコメント） |
| `eg_cairo_hotel_morning_after_deferral` | 会話・宿の起きた後（+1） | 保留の後の最初の朝。シャイのグラス二つと彼女のメモ。`# on_done: set eg_cairo_slept_after_deferral` |
| `eg_cairo_epilogue` | エピローグ（既存の住所のまま） | ナビールの最後の勤め。絵はがきを持って帰る（ギザで書いていなければ、受付の台でここで書く）。船の模型→北行きの半券→何もなし、の順で引き出しに置く（`# use:`）。終わり方は交際（「マブルーク」）・断られた・保留のまま・告白なし（台で書いた）・どれでもない、で分けた。支払いなし |
| `eg_cairo_date_answer` | 彼女の返事（`kind: answer`、`needsDeferred`）。`flag eg_cairo_slept_after_deferral`・`time day` | 宿の屋上の朝。「サバーフ・イル＝ヘール」。ギザで書いた文は読まず、今朝足した一行だけを読む（成立）／足せなかった（断り）。選択1回、成立の道で思い出 |

### `eg_cairo_depart.ink`（新しいファイル。インド編の `gt_delhi_inserts.ink` と同じ差し込みのファイル）

| knot | 時点 | 中身 |
| --- | --- | --- |
| `eg_cairo_depart_first` | `depart cairo`（-1）。初めての出発 | 宿で席を選ぶ → 上エジプト駅のホームで元駅員ムスタファ（3択。彼女が自分から「放送してもらえませんか」と頼む道もある）→ 厚紙の古い切符をもらう（`# on_done: item eg_cairo_ticket_stub`）→ 列車の夜（寝台：サミールのノックと夕食、2人で1室なら上の段を彼女が決める／1人1室ずつなら壁のノック／座席なら「ここでは、やめとく」）。境界はどれも彼女が示し、段階3以上で一言変わる。ファヌースを持っていれば灯す |
| `eg_cairo_depart_again` | `depart cairo`（-2）。`seen eg_cairo_depart_first`・`repeat: always`・`until: epilogue_started cairo` | 2回目からの短い場面。席の選び方は同じ。2回目だけホームの端にムスタファらしい背中の一行 |
| `eg_cairo_return_makeup` | `arrive cairo`（-2）。`flag eg_luxor_train_quarrel`・一度だけ | 北行きの列車で言い合いになった後の朝、駅を出たところ。仲直りは彼女から（シャイを二つ）。「言ったことは取り消さない」。`eg_luxor_let_edmund_write` の有無で、何が嫌だったかを書き分けた。主人公の3択に正誤なし。最後に「今日の行き先、わたしが決めてもいい？」 |
| `eg_cairo_return_morning` | `arrive cairo`（-1）。`seen eg_cairo_depart_first`・`not flag eg_luxor_train_quarrel`・一度だけ | 言い合いのなかったときの、初めて戻った朝。ナビールの「お帰りなさいませ」。谷に続きはあったかを、ルクソールのフィナーレ・王家の谷を終えたかで書き分けた |

### 運賃の選び方（2人分、EGP。調査 B3 の Seat61 の値を 53.84 で換えた）

| 選択肢 | お金 | フラグ |
| --- | --- | --- |
| 寝台、新しく直した車両。二人で一部屋 | -13,460 | `eg_cairo_train_class_elite` |
| 寝台の車両。二人で一部屋 | -11,845 | `eg_cairo_train_class_standard` |
| 寝台の車両。一人ずつ一部屋 | -16,150 | `eg_cairo_train_class_single` |
| 夜行の座席の列車 | -8,080 | `eg_cairo_train_class_seat` |
| （`cond("money >= 8080")` が偽のときだけ）ナビールが宿の名前で押さえておいた座席 | 0 | `eg_cairo_train_class_seat`・`eg_cairo_nabil_seats` |

- 払える額に足りない選択肢はゲームが灰色にする。いちばん安い座席は cond で分けた道では必ず選べる（全分岐の歩き A10 が通る）。
- 払わずに乗れる道の理由：ナビールが「昔、財布をすられたお客さまがいらしてから」毎晩二席を宿の名前で押さえ、宿の積み立てで払う。お返しは「いつか、どなたかの忘れ物を届けて」（引き出しの主題に合わせた）。
- フラグは行き来するたびに立つので、2回目からは前の回の席も残る。北行きの列車の担当は「今回の席」を読むのではなく「一度でもその席にした」と読むことになる。

## 設計から変えた所と理由

1. **「カイロへ戻った朝」を `eg_cairo_depart.ink` に置いた**（設計は `eg_luxor_depart.ink`）。今回の指示でカイロの単位が書くことになったため。仲直りのほかに、言い合いがなかったときの短い場面 `eg_cairo_return_morning` も足した。
2. **南行きの切符の半券 `eg_cairo_ticket_stub` を「厚紙の古い切符」にした**。今の寝台の切符はメールで受け取る電子の切符（Seat61）で、半券ができないため。ムスタファが記念に持っていた昔の切符を、古い鋏で穴をあけてくれる形にした。ID は設計のまま。
3. **切符の買い方を台詞で言わない**。寝台（電子の切符）と座席の列車（外国人は紙の切符、窓口で2日前まで：Seat61）で違い、「電話で取る」が座席の道で事実に合わないため。設計の「ヒロインが電話で予約する」はやめた。
4. **夜行の座席の列車も上エジプト駅に停まる**ことを Seat61（Egypt.htm、Talgo の2030列車はラムセス発・上エジプト駅とギザに停まる）で確かめ、駅の場面を座席の道と共通にした。出典を `scenes/catalog.json` に足した。
5. **エピローグで、告白のデートで書いていなければ受付の台で書く**道を足した（設計の「告白しない遊び方でもギザの最後は『自分で砂を払う』話として締まる」に合わせ、絵はがきの「彼女の字で続きが書いてある」の行が旅の終わりにいつも出るように）。このとき `eg_cairo_wrote_stele` も立てる（ギザの担当のフラグを、ここでも立てる）。告白と区別するため新しいフラグ `eg_cairo_wrote_at_desk` も立てる。
6. **保留の後の朝の条件**は、告白のデートの ID を読まず `flag eg_cairo_wrote_stele`・`not flag eg_cairo_wrote_at_desk`・`not couple`・`not rejected` で書いた（設計 5章のとおり告白のデートは返事にかかわらず `eg_cairo_wrote_stele` を立てる前提）。
7. **カルトゥーシュはエピローグで「部屋の鏡に飾ってある」一行だけ**にし、`# use:` は付けていない（エピローグの選択を増やさないため）。ファヌースも、寝台の夜で灯す行だけで `# use:` なし。持ち主の担当が「使う」記録が要るなら、どちらも選択肢の `# use:` に直せる。
8. 宿の朝の一言は、設計の「毎朝（短い一言を順に）」を5回にした。ダハシュールのツアーは2回目の朝で紹介する（ツアーのIDは読んでいない）。

## 足した ID

- 人物（`progression/story.json` の `people`）：`eg_nabil`・`eg_edmund`（`callJa`「白髪まじりの男」）・`eg_mustafa`（`callJa`「制服の老人」）・`eg_samir`。どれも絵（`characterId`）はまだない。エドマンドの `nameJa` は「エドマンド」（名乗りの台詞では「エドマンド・ヘイル」）。博物館の担当の推理クイズBの `enemyNameJa` を「エドマンド」にそろえると、出会った人の帳面で同じ人になる。
- フラグ（自分の場面で立てる）：`eg_cairo_train_class_elite`・`_standard`・`_single`・`_seat`、`eg_cairo_slept_after_deferral`、**新しい** `eg_cairo_nabil_seats`（払わずに乗った）・`eg_cairo_wrote_at_desk`（エピローグの台で書いた）。
- フラグ（ほかの担当が立て、ここで読む。宣言だけ足した）：`eg_cairo_wrote_stele`（ギザ。ここでも立てる）、`eg_luxor_train_quarrel`・`eg_luxor_let_edmund_write`（ルクソール）。
- 品物（`encounters/catalog.json`、新しく作った）：`eg_cairo_postcard_dream_stele`（`carry: journey`、`linesJa` に裏の英文・訳・余白・`eg_cairo_wrote_stele` の後の行）、`eg_cairo_ticket_stub`（`carry: journey`）。
- 背景（`romance/presentation.json`、写真なしの `neutral`）：`eg_bg_cairo_hotel_bar`・`eg_bg_cairo_hotel_rooftop`・`eg_bg_cairo_station`・`eg_bg_cairo_night_train`。思い出：`eg_cairo_date_answer_memory`。
- デート（`romance/date_catalog.json`）：`eg_cairo_date_answer`（`kind: answer`、`needsDeferred: true`、`choiceCount: 1`、`effectCount: 1`、検証の文脈はインド編の返事と同じ5つ）。
- 都市（`cities/cairo.json`）：`arrivalStoryId: "places/eg_cairo_hotel.eg_cairo_arrival"`（共有のカタログの一覧にないファイルだが、到着の会話に要るので1行だけ足した）。
- 出典（`scenes/catalog.json`、新しく作った）：`eg_cairo_hotel_bar`（Wikipedia Dream Stele／Curse of the pharaohs を legend で）、`eg_cairo_hotel_morning_greeting`（Wiktionary صباح الخير）、`eg_cairo_depart_first`・`eg_cairo_depart_again`（Seat61 の寝台の頁と Egypt.htm）。ほかの差し込みは `# sources: none`。

## `content:build` の結果

- **この作業木だけでは止まる**：ほかの担当の ID を読むため。止まる理由は順に、品物 `eg_luxor_boat_model`・`eg_luxor_ticket_stub`（ルクソール）、`eg_cairo_fanous`（古いカイロ）、`eg_cairo_cartouche`（ギザ）がない／告白のデート `eg_cairo_date_confession`（ギザ）がない（返事のデートには告白のデートが要る）／travel の出来事 `eg_cairo_date_answer` がない。
- これらを**仮に登録した状態（コミットしていない）では通る**：仮の品物4つとそれをくれる仮の場面、仮の告白のデート（カタログ・knot・travel の出来事）、返事の travel の出来事を足して `npm run content:build` が通り、私の場面に関わる注意は0件（残った注意は、前からある7件・ツアーの2件と、仮の場面のものだけ）。全分岐の歩き（A10 を含む）も通った。
- 単体テストは、変えたファイルに直接関わるものがないので流していない。

## 残ったこと

- 声の札（`# voice:`）・写真の札（`# photo:`）・図鑑の言葉・その国の言葉の札は付けていない（アハラン・ワ・サハラン／サバーフ・イル＝ヘール／マブルーク／シャイは本文にだけある）。
- ムスタファ・サミール・ナビール・エドマンドの立ち絵、新しい背景4つの写真。
- 運賃は最後のバランス調整で決め直す（いちばん安い座席の往復 16,160 と、払えないときのナビールの座席で、旅を続けられなくなる道はない）。

## メインの会話へ

1. **travel/cairo.json に返事のデートの出来事を足してほしい**：`{ "id": "eg_cairo_date_answer", "cityId": "cairo", "placeId": "cairo_hotel", "category": "date", "titleJa": "光の朝を", "activityMinutes": 30, "admissionCost": 0, "endWindows": [{ "start": 0, "end": 1080 }] }`（`time day` が崩れないよう、インド編の返事と同じ `endWindows`）。告白のデート `eg_cairo_date_confession` の出来事も（ギザの担当と）。
2. **ルクソールにも `arrivalStoryId` が要る**：仮の確認で「`# at: arrive luxor` never runs (the city has no arrival)」の注意が出た。到着の会話のない都市では `arrive` の時点が開かないので、ルクソールの到着（7a）を `cities/luxor.json` の `arrivalStoryId` に書くこと。カイロは今回書いたので、戻った朝の `arrive cairo` は開く。
3. **ルクソールの担当（7a）とそろえること**：北行きの列車の言い合いのフラグ名（`eg_luxor_train_quarrel`・`eg_luxor_let_edmund_write`）、席のフラグを「一度でもその席にした」と読むこと、エピローグで船の模型を「祭りを見に行けない人のための船」と彼女が言う（ザイナブの渡す言葉と合うか）、北行きの半券 `eg_luxor_ticket_stub` を `carry: journey` にすること。
4. **ギザの担当とそろえること**：告白のデートで返事にかかわらず `eg_cairo_wrote_stele` を立てること、保留の道で書いた文を読まないこと（返事のデートは「今朝足した一行」だけを読む）。告白しない選択肢（`# withhold`）を置くなら、保留の後の朝の条件を見直す。
5. エドマンドの `nameJa` を「エドマンド」にした（博物館・ルクソールの担当の台詞の名札・推理クイズの `enemyNameJa` とそろえる）。
