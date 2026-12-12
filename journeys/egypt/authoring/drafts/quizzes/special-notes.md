# カイロの推理クイズB・Cの資料と手がかりの案（2026-11-29）

クイズのJSONは同じフォルダの `eg_cairo_special_b_egyptian_museum_quiz.json`・`eg_cairo_special_c_ibn_tulun_quiz.json`。ここは、`battles/catalog.json` の `reasoning` と、`tourism/catalog.json` の手がかり（`clues`）に登録する案。手がかりのIDは [STORY_DESIGN.md](../STORY_DESIGN.md) 4章・8章のまま。確認日はすべて 2026-11-29。

`roundIndex` は「推理がつながる先の問い」の番号（0から数える。見本の `smp_mihon_special_b_market` は第2問、`smp_mihon_special_c_library` は第3問がその問い）。推理の場面の後に出す問いが、選んだ資料から答えの出る問いになるよう、設計書から問いの順を変えた（下の「設計書から変えた所」）。

---

## 推理クイズB：呪いの最終章（`eg_cairo_special_b_egyptian_museum`）

- 観光地：`cairo_egyptian_museum`（タハリールのエジプト考古学博物館）。相手：エドマンド・ヘイル。
- 流れ：第1問（コレッリの手紙）→ **主張と資料** → 第2問（カーターは呪いを何と呼んだか。資料から答えが出る）→ 第3問（58人のうち8人）。

```json
"format": "B",
"reasoning": {
  "kind": "contradiction",
  "roundIndex": 1,
  "caseClueIds": [
    "eg_clue_cairo_museum_no_curse_text",
    "eg_clue_cairo_museum_corelli_letter",
    "eg_clue_cairo_museum_canary",
    "eg_clue_cairo_museum_saqqara_curse",
    "eg_obs_cairo_museum_mariette_grave"
  ],
  "correctClueIds": ["eg_clue_cairo_museum_no_curse_text"]
}
```

### 主張（Ink の `eg_cairo_special_b_egyptian_museum_claim` に書く台詞の芯）

- 「最終章の要はこれだ。墓の扉には、王の眠りを妨げる者への呪いの言葉が刻まれていた」
- **主張は「刻まれていた」の一点にする。**「だから次々に死んだ」まで主張に入れると、第3問の事実（58人のうち8人）も矛盾になり、正しい資料が1枚に決まらない。「次々に死んだ」は第3問の前のエドマンドの台詞で言わせる。
- 追及（`_press`）で聞けること（設計書のとおり）：「新聞は売れた」「死んだのは1923年4月、カイロで」。**死因は言わない**（資料ごとに書き方が違う）。

### 資料（手がかり）

| ID | 種類 | 題（`titleJa`） | 説明（`descriptionJa`）の案 | 区分・出典 | `relatedQuestionIds` |
| --- | --- | --- | --- | --- | --- |
| `eg_clue_cairo_museum_no_curse_text` ← 正解 | document | 墓を掘った人の言葉 | ツタンカーメンの墓の中に、呪いの文は彫られていなかった。墓を掘ったカーターは、呪いの話を「たわごと（tommy-rot）」と呼び、エジプト学者の気持ちは恐れではなく、敬意と畏れだと言った。 | 【事実】Wikipedia「Curse of the pharaohs」（「no curse was found inscribed in the Pharaoh's tomb」）・Wikipedia「Howard Carter」（tommy-rot と respect and awe） | `eg_cairo_egyptian_museum_tommy_rot` |
| `eg_clue_cairo_museum_corelli_letter` | document | 雑誌の切り抜き | 卿が亡くなる2週間前、作家マリー・コレッリが、封じられた墓に入る者には「恐ろしい罰」があるとする古い本を引いた手紙を、ニューヨークの雑誌に載せた。 | 【事実】Wikipedia「Curse of the pharaohs」 | `eg_cairo_egyptian_museum_corelli_letter` |
| `eg_clue_cairo_museum_canary` | document | カナリアの噂 | カーターの家の鳥かごで、カナリアがコブラにやられた。王の額の飾りと同じコブラだと噂になった（1922年12月22日のニューヨーク・タイムズが伝えた）。 | 【伝説】Wikipedia「Curse of the pharaohs」（ブレステッドの話） | `[]` |
| `eg_clue_cairo_museum_saqqara_curse` | document | 古い墓の呪いの文 | 本物の墓の呪いの文はごくまれで、古王国時代の私人の墓（サッカラのケンティカ・イケヒの墓など）にある。墓を守る神官に向けたものらしい。 | 【事実】＋【解釈】Wikipedia「Curse of the pharaohs」。サッカラの `eg_clue_cairo_saqqara_curse` と同じ内容を、この観光地の資料としても登録する | `[]` |
| `eg_obs_cairo_museum_mariette_grave` | hotspot | 前庭の墓 | 博物館の前庭に、博物館を作ったフランス人マリエットの墓がある。集めた品々のそばに葬られることを望んだ。 | 【事実】Wikipedia「Egyptian Museum」（sub E1）。写真の範囲（`region`）は写真が決まってから | `[]` |

- 正しい資料が1枚に決まる理由：主張は「扉に呪いが刻まれていた」。これを打ち消すのは「呪いの文は彫られていなかった」だけ。コレッリの手紙・カナリアは噂の出どころ（主張を支えも崩しもしない）、サッカラの呪いの文は「よその墓には本物がある」話で、ツタンカーメンの墓の扉については何も言わない。マリエットの墓は無関係。
- 違う資料を選んだとき（設計書のとおり）：エドマンド「それは別の話だ」で選び直し。サッカラの資料なら「ほう、本物の呪いはサッカラにあるのか。それは使える」と手帳に書き、選び直させる、のような一言が場面に合う。

---

## 推理クイズC：井戸に映らなかった顔（`eg_cairo_special_c_ibn_tulun`）

- 観光地：`cairo_ibn_tulun`（イブン・トゥールーン・モスクと隣のガイヤー・アンダーソン博物館）。相手：ラナ。
- 流れ：第1問（指に巻いた羊皮紙の言い伝え）→ 第2問（学者の見方：サーマッラー）→ **2枚をつなぐ** → 第3問（二つの話を合わせると、井戸について何が分かるか）。

```json
"format": "C",
"reasoning": {
  "kind": "connection",
  "roundIndex": 2,
  "caseClueIds": [
    "eg_clue_cairo_ibn_tulun_ark_hill",
    "eg_clue_cairo_ibn_tulun_flood_well",
    "eg_obs_cairo_ibn_tulun_spiral",
    "eg_clue_cairo_ibn_tulun_samarra",
    "eg_clue_cairo_ibn_tulun_cretan_house"
  ],
  "correctClueIds": ["eg_clue_cairo_ibn_tulun_ark_hill", "eg_clue_cairo_ibn_tulun_flood_well"]
}
```

### 主張と問いかけ（Ink の台詞の芯）

- ラナの主張：「この井戸は、恋人の顔を映すための恋占いの井戸として作られた。だから見えなかったのは、悪いしるし」。
- つなぐときの問いかけ：「この井戸は、どんな話の中で語られてきた？ 二枚でつないで」。**「どんな話の中で」と聞く**ことで、丘の方舟と、その水が引いた井戸の2枚に決まる（家の名や塔の形の資料は、井戸がどんな話の中にあるかを語らない）。

### 資料（手がかり）

| ID | 種類 | 題 | 説明の案 | 区分・出典 | `relatedQuestionIds` |
| --- | --- | --- | --- | --- | --- |
| `eg_clue_cairo_ibn_tulun_ark_hill` ← 正解 | document | 感謝の丘の言い伝え | モスクは「感謝の丘（ゲベル・ヤシュクル）」に建つ。ノアの方舟が流れ着いたのはアララト山ではなく、この丘だと言い伝えられる。 | 【伝説】Wikipedia「Mosque of Ibn Tulun」 | `eg_cairo_ibn_tulun_well_legend` |
| `eg_clue_cairo_ibn_tulun_flood_well` ← 正解 | document | 中庭の井戸の言い伝え | 隣の家の伝説では、洪水の最後の水は、この家の中庭の井戸から引いていったとされる。 | 【伝説】Wikipedia「Gayer-Anderson Museum」（「the last of the floodwater was drained through the well in the courtyard of the house」。この節に要出典の印、本は開いていない） | `eg_cairo_ibn_tulun_well_legend` |
| `eg_obs_cairo_ibn_tulun_spiral` | hotspot | 外の螺旋の階段 | ミナレットの外側を、階段が螺旋に巻いて上っていく。 | 観察（写真の範囲は写真が決まってから） | `[]` |
| `eg_clue_cairo_ibn_tulun_samarra` | document | サーマッラーの塔 | 元のミナレットの外の階段は、イラクのサーマッラーの螺旋のミナレットに倣ったと学者は見る。今の石の塔は、のちの時代の建て直しと考えられている。 | 【解釈】Wikipedia「Mosque of Ibn Tulun」 | `eg_cairo_ibn_tulun_samarra` |
| `eg_clue_cairo_ibn_tulun_cretan_house` | document | クレタの女の家 | 隣の家は1545年と1631年の二つの家からなり、クレタ出身の女性の持ち物になって「クレタの女の家」と呼ばれた。イギリス人の収集家ガイヤー・アンダーソンが1935年から住んだ。 | 【事実】エジプト観光・考古省「Gayer Anderson Museum」 | `[]` |

- 「恋人の顔が映る」言い伝えそのもの（Wikipedia「Gayer-Anderson Museum」。要出典の印）は資料にせず、ラナの台詞で出す（場面の前提）。
- 2枚が決まる理由：方舟の丘（丘＝洪水の話の場所）と、洪水の水が引いた井戸（同じ井戸が洪水の話の続きにある）を合わせると、井戸は「方舟と洪水の話」の中で語られてきたと分かる。恋人の顔の話も、その同じ井戸に重ねられた家の伝説の一つで、井戸が恋占いのために作られたというしるしではない（第3問の答え）。
- 第3問の解説に、伝説を集めて本（『Legends of the House of the Cretan Woman』）にしたのがガイヤー・アンダーソンだったことを入れた（Wikipedia の文。要出典の印あり）。

---

## 設計書から変えた所（推理クイズ）

1. **B：第2問と第3問を入れ替えた。** 設計書は「第1問 → 資料 → 第2問（58人のうち8人）→ 第3問（tommy-rot）」。`roundIndex: 1` の問い（第2問）は、選んだ資料から答えが出る問いにする（見本の形）。「呪いの文はなかった」の資料からは「58人のうち8人」は出ないので、資料（カーターの言葉の写し）から答えの出る「tommy-rot」を第2問にし、「58人のうち8人」を締めの第3問にした。`roundIndex` は 1 のまま。
2. **C：第3問を「誰が伝説を集めたか（ガイヤー・アンダーソン）」から「二つの話を合わせると井戸について何が分かるか」に変えた。** 同じ理由で、`roundIndex: 2` の問いを、2枚をつないだ結論にした。ガイヤー・アンダーソンとクレタの女性の家の話は、第3問の解説と資料 `eg_clue_cairo_ibn_tulun_cretan_house` に移した。
3. **B の主張を「扉に呪いが刻まれていた」の一点に絞る**よう、台本の担当へ申し送り（上の「主張」）。
