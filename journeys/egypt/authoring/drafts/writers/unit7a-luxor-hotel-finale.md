# 単位7a ルクソールの宿・出発・フィナーレ（2026-11-29）

担当のファイル：`journeys/egypt/content/stories/places/eg_luxor_hotel.ink`・`eg_luxor_depart.ink`（新しい）・`eg_luxor_temple.ink`。仮の knot は消して書き直した。

## 書いた knot

| ファイル | knot | 時点・条件 | 中身 |
| --- | --- | --- | --- |
| `eg_luxor_hotel.ink` | `eg_luxor_arrival` | 到着（`cities/luxor.json` の `arrivalStoryId`）。初めて着いたときだけ | 御者ユースフ「馬の名前はカーター」。彼女が「歩きたい」と自分で言う。東は生きる人の岸・西は死者の岸、「谷へは渡し船で西へ」「入れる墓はその日の掲示しだい」。約15行 |
| 同 | `eg_luxor_arrive_again` | `# at: arrive luxor`・-1・`# when: seen eg_luxor_depart_first`（一度） | 行き来で2回目に着いた朝。ユースフが迎え、今度は彼女が先を歩く。ルクソールをクリアした後なら一言変わる |
| 同 | `eg_luxor_hotel_first_morning` | `# at: hotel luxor_hotel`・+1（一度） | 屋上から西の岸の山。「サバーフ・イル＝ヘール」の返事を主人公が選ぶ（効果なし）。王家の谷の後なら峰を探す（見えるかは未確認なので、見つけたとは言わせない） |
| 同 | `eg_luxor_epilogue` | エピローグ | 題「西へ沈む日」。ザイナブの家でお茶をごちそうになった帰り、西の岸の渡し場。祭りの日のこと（決まらない）、彼女の「どっちでもいい」とザイナブの「どっちでもいい」の違い、「決めてないのに、書くって言える人は、書くよ」。渡し船の上で、西へ沈む日。`romance_stage` で最後の一言を3つに書き分け（3以上は「カイロに戻ったら、行きたい所がある。……まだ内緒」）。約36行 |
| `eg_luxor_depart.ink` | `eg_luxor_depart_again` | `# at: depart luxor`・-3・`# when: seen eg_luxor_depart_first`・`# repeat: always` | 2回目からの出発（毎回）。運賃を選んで払う。短い |
| 同 | `eg_luxor_depart_first` | 同・-2（一度）・`# on_done: item eg_luxor_ticket_stub` | 初めての出発。夕方のルクソール駅のホーム。運賃4つ（寝台 Elite 2人1室 13,460／standard 2人1室 11,845／standard 1人1室ずつ 16,150／夜行の座席 8,080）。乗務員サミール（ノックは三回、遅れるのも予定のうち） |
| 同 | `eg_luxor_depart_edmund` | 同・-1・`# when: met eg_edmund`（一度） | 題「他人の話」。ホームのベンチでエドマンドが「君たちの絵はがきの話を書かせてくれ。題は『割れた碑文の続き』」。主人公の3択（設計どおり）でぶつかる・ぶつからない。今夜は仲直りしない（「明日の朝、ちゃんと話したい」）。ぶつからない道は彼女が先に眠る |
| `eg_luxor_temple.ink` | `eg_luxor_temple_walk` | `# at: finale luxor`・-1（一度） | 観光案内（ルクソール神殿は本筋の観光地ではないので、フィナーレの前の会話にした）。一本だけのオベリスク、古い名「南の聖所」、神殿の上のモスク。クイズの答えは言わず、問いの形で置くだけ。約20行 |
| 同 | `eg_luxor_finale_battle` | フィナーレ（5問）・`# on_done: item eg_luxor_boat_model`・`# on_done: set eg_luxor_yusuf_returned` | 題「神さまに姿を貸した王」。設計どおりの二重の約束・歩きながらの5問・第4問の後の彼女の見せ場（3択、`# rel:` 各+1）・ユースフが一時間たたずに戻る・「分からないから、見たんだよ」・船の模型・西の岸の家へのお茶の誘い（エピローグへつなぐ） |

運賃の払い方：`cond("money >= 8080")` で分け、払えるなら4つから選ぶ（足りない寝台は選べなくなる）。どれも払えないときだけ、払わずに乗る選択肢「その座席で帰ろう」が出る。物語の中の理由は「彼女が予約のたびに、念のため帰りの座席を一つ押さえていた」（2回目からは「今回も、押さえてあるよ」）。

## 設計から変えた所と理由

1. **祭りの船を「かつぐ」話をやめた。** 文化の調査 S13（Wikipedia「Abu Haggag Mosque」）に「子孫が担ぐ船」とあり、架空のユースフに担がせると、実在の聖者の子孫にしてしまう（設計 0章の6）。代わりに「来年の祭りの日、稼ぎどきに馬車を出すか、祖母の手を引いて祭りに行くか、まだ決めていない」にした。ザイナブの「次は、孫がかつぐ船を見においで」は「次は、祭りの日においで」に、模型は「わたしが作った祭りの船」にした。
2. **北行きのぶつかり合いを、ラウンジ車でなく乗る前のホームに置いた。** 座席の列車を選んだ人にはラウンジ車がなく、どの切符でも同じ場面にするため。
3. **ルクソールのエピローグの舞台**：フィナーレの最後にザイナブが「あとでうちへおいで。西の岸だよ。お茶を出す」と誘い、エピローグはその帰りの西の岸の渡し場から始まる（設計の「西岸から戻る夕方」に理由を付けた）。ザイナブは西の岸に住む、にした。
4. **フィナーレの時刻を言わない。** 地図の出来事の訪問枠は 7:00〜19:00 で、朝にも始められるので、「夕方」「20時の閉門の前」とは書かず、ユースフは「一時間には、まだ少し早い」うちに戻る形にした。観光案内の一行だけ `cond("time night")` で明るさを変えた。夕方に限りたいなら、下の「メインの会話へ」2。
5. **ザイナブの第4問の前の台詞に足した一行**：「書くなら、自分の字で書きな。人に書かせるんじゃないよ」。北行きのエドマンドの場面の前振り。
6. **到着の会話は約15行**（目安10行）。サバーフの挨拶と返事を入れたため。
7. 南行きの切符の種類のフラグ（`eg_cairo_train_class_*`。単位1）は読んでいない（この作業木に宣言がなく、読むとビルドが止まるため）。足すなら北行きの寝台の段の一言（下の4）。

## 足したID

- 背景（`romance/presentation.json`、写真なしの `neutral`）：`eg_bg_luxor_station`（ルクソール駅。到着・2回目の到着・出発）、`eg_bg_luxor_ferry`（ナイルの渡し船。エピローグ）。設計にない名前。
- 品物（`encounters/catalog.json`。ファイルがなかったので作った）：`eg_luxor_boat_model`（祭りの船の模型、`carry: journey`）、`eg_luxor_ticket_stub`（北行きの切符の控え、`carry: journey`）。
- フラグ（`progression/story.json`。ファイルがなかったので作った）：`eg_luxor_yusuf_returned`・`eg_luxor_let_edmund_write`・`eg_luxor_train_quarrel`。
- 人物（同）：`eg_yusuf`（呼び名 `callJa`「御者」）・`eg_zaynab`・`eg_samir`（`cityId: cairo`）・`eg_edmund`（`cityId: cairo`。単位1・3・7bも使う。場面で `# speaker:`・`met` を使うので登録した。名前・役どころは設計 2章のまま）。
- 交流の ID：`eg_luxor_arrive_again`・`eg_luxor_hotel_first_morning`・`eg_luxor_depart_first`・`eg_luxor_depart_again`・`eg_luxor_depart_edmund`・`eg_luxor_temple_walk`（設計の `eg_luxor_depart_edmund` 以外は設計にない名前）。

## 共有カタログで足した・直した項目

- `cities/luxor.json`：`arrivalStoryId: "places/eg_luxor_hotel.eg_luxor_arrival"` を足した（ないと到着の会話も `# at: arrive luxor` も流れない）。
- `scenes/catalog.json`（作った）：`eg_luxor_hotel_first_morning`・`eg_luxor_temple_walk`・`eg_luxor_depart_first`・`eg_luxor_depart_again`・`eg_luxor_depart_edmund` の出典（調査の観光・文化省・Egyptian Streets・Seat61・Arab Finance・グリフィス研究所の日誌）。`eg_luxor_arrive_again` は `# sources: none`。
- `battles/catalog.json`：`eg_luxor_finale_battle` の `descriptionJa`・`enemyTitleJa`「ユースフの祖母」・`enemyDescriptionJa`。
- `progression/journey.json`：`eg_luxor_finale` の `descriptionJa`・`clearDescriptionJa`。

## `content:build` の結果

通る。注意は12件（前からの10件に、この単位の2件）：
- `eg_luxor_depart_again` は `# repeat: always` で `# until:` がない（わざと。出発のたびに運賃を払う場面）。
- `# leave: eg_yusuf`・`# leave: eg_edmund`：絵（`characterId`）のない人なので舞台に立たない（絵が届いたときのために残した）。

クイズの文（`eg_luxor_finale_quiz.json`）は変えていない。

## 残ったこと

- 背景2つ（駅・渡し船）の写真がない（色の背景のまま）。
- 宿の「気球の前の夜の予約」（設計 3章の宿の場面）は書いていない。気球のデート（単位7b）の頭の札と合わせて書くとよい。
- 絵はがき（`eg_cairo_postcard_dream_stele`、単位1）を見せる行は地の文だけ。品物が登録されたら、到着とフィナーレ第4問の後の行に `# item_out: eg_cairo_postcard_dream_stele` を足せる。
- 声はまだない（`# voice:` なし）。

## メインの会話へ

1. **人物の重なり**：`eg_samir`・`eg_edmund` は単位1も登録するはず。`cityId`（ここでは両方 `cairo`）・`titleJa`・`descriptionJa` を合わせてほしい。
2. **ルクソールのフィナーレの時間**：設計は「夕方〜夜」。地図の出来事 `eg_luxor_finale`（`travel/luxor.json`）に `startWindows`（例：15:00〜19:00）を書けば、台本に「夕方」を書ける。今の訪問枠 7:00〜19:00 と `activityMinutes` 105 では、19:00 に着くと閉門（20:00）を過ぎる（データの担当へ）。
3. **カイロへ戻った朝の仲直り**（単位1、`# at: arrive cairo`）は `flag eg_luxor_train_quarrel` で一度だけ。彼女は前の夜に「明日の朝、ちゃんと話したい」と言っている。`eg_luxor_let_edmund_write` のときは、エドマンドが主人公の許しで題を手帳に書きとめた（推理クイズBの「消してください」につながる）。
4. 南行きの切符の種類のフラグ（`eg_cairo_train_class_*`）が宣言されたら、北行きの `eg_luxor_depart_first` の寝台の段の一言（「下の段、わたしでいい？」）を、南行きで上の段だったときに「今度は下」に変えられる。
5. カイロのエピローグ（単位1）が引き出しに置く船の模型は、ザイナブが自分で作った物（祭りの本物の船ではない）。北行きの控えの説明は「ルクソールから北へ乗った夜の列車の、切符の控え」。
