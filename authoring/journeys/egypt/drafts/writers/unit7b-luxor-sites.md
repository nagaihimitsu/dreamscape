# 単位7b ルクソールの本筋とデート（2026-11-29）

書いた人：単位7b の担当。元のコミット `a7d193a`（作業木は `0dffa1f` から早送りした）。

## 書いた knot

| ファイル | knot | 種類 | 中身 |
| --- | --- | --- | --- |
| `eg_luxor_karnak.ink` | `eg_luxor_karnak_guide` | 観光案内 | 羊の頭のスフィンクス、イペト・スウト（いちばん選ばれた場所）、聖なる池（神官の身清め）、スカラベのまわりを歩く人たち |
| 〃 | `eg_luxor_main_karnak_battle` | 本筋（相手アブドゥ） | クイズ3問の前後。心づけの選択（EGP 50／言葉だけ）、彼女が歩くかを自分で決める選択（歩けば `eg_luxor_scarab_walked`） |
| 〃 | `eg_luxor_karnak_scarab_stall` | 寄り道（本筋の後 `+1`） | 心臓のスカラベの屋台。英語3択。買えば `eg_luxor_scarab_amulet`（EGP 150） |
| `eg_luxor_valley_of_kings.ink` | `eg_luxor_valley_edmund` | 寄り道（本筋の前 `-1`） | エドマンドがハサンに呪いの話をせがむ。英語3択。`# person: eg_edmund`（`met eg_edmund` が付く）。カイロで会っていれば「またお会いしましたな」 |
| 〃 | `eg_luxor_valley_of_kings_guide` | 観光案内 | 掲示にトトメス4世の墓の名がない。ツタンカーメン王墓の別の券の選択（EGP 1,400 を払えば `eg_luxor_tut_tomb_entered` と墓の中の小話 A3-3）。谷の上の峰 |
| 〃 | `eg_luxor_main_valley_of_kings_battle` | 本筋（相手ハサン） | クイズ3問の前後。エドマンドの「それは使える」とハサンの「使える、で書くなよ」。結びは「墓は逃げない。逃げるのは、人の時間だ」→ 彼女「……じゃあ、どこにあるんだろう」。頭の `# on_done: clue eg_clue_luxor_carter_diary` |
| `eg_luxor_hatshepsut.ink` | `eg_luxor_date_hatshepsut` | デート | プントの壁・本当の父はアメン・付けひげ・2025年の研究。段階3以上で彼女の「付けひげ」（「どこでもいいよ」）の告白 |
| `eg_luxor_memnon.ink` | `eg_luxor_date_memnon` | デート | ストラボンの疑い、二人で石に耳をすます、バルビッラの詩、直したら黙った石。段階3以上で「この旅が終わるの、少しさびしい」 |
| `eg_luxor_balloon.ink` | `eg_luxor_date_balloon` | デート（`time night`） | 前の夜の宿から書き出し、暗い原っぱ → 夜明けを地の文で。マナールの「一、燃料。二、風。三、あなたたちの顔色」「……五、全員、無事」。事故の歴史は彼女が数える理由の一言だけ |
| `authoring/…/writers/unit7b-eg_luxor_cloth_shop.ink`（下書き） | `eg_luxor_cloth_shop_intro`・`eg_luxor_cloth_shop_haggle` | お店（話して買う） | 布屋の主人は値段より先に重さを言う。女の人はたいてい色を選ぶが、彼女は白を自分で選ぶ。交渉は言い値900／値切り700／彼女に決めさせる800／また今度 |

## 設計から変えた所と理由

- **お店を本番の場所に置いていない。** 白いガラベーヤの衣装の絵（`characters.json` のヒロインの衣装）がまだなく、衣装のない服は `shop/catalog.json` に書けない（`content:build` が止める）。店がないと `# at: shop` も止まる。台本と登録の中身は下書きとして `drafts/writers/unit7b-eg_luxor_cloth_shop.ink`・`unit7b-shop-catalog.json` に置いた（衣装を `kurta_01` に仮に替えて置いた状態で `content:build` が通ることは確かめ、元に戻した）。
- **観察の手がかり `eg_obs_luxor_karnak_scarab`・`eg_obs_luxor_valley_peak` は作っていない。** 写真に写らない（DATA_REPORT のとおり）。スカラベと峰は案内と本筋の地の文で見せた。
- **ツタンカーメン王墓の選択は観光案内に置いた**（券売所の掲示の場面と一緒にするため）。案内の選択の効果は読み直しで当たらない。
- **サッカラの将軍の墓の一言の条件**を `clue eg_clue_cairo_horemheb` ではなく `episode eg_cairo_main_saqqara` にした（その手がかりがこの作業木に登録されていないため。登録された後に替えてよい）。
- **絵はがきは品物の札で出していない**（`eg_cairo_postcard_dream_stele` がこの作業木にないため）。地の文で「鞄の中の絵はがき」と書いた。品物が入ったら、王家の谷の案内の「鞄の中の絵はがきに、彼女はそっと手を当てた。」と本筋の終わりの「鞄の上から、絵はがきのあたりを押さえた。」の行に `# item_out:` を足せる。
- カルナックの寄り道の相手（屋台の人）に、設計にない人物 ID を足した（下）。
- ハサンの名は、寄り道でエドマンドが先に呼ぶ形にした（名乗る前の呼び名を使わずに済むように）。本筋の最初の台詞に `# cutin: name`。
- 気球のデートの頭は `# when: episodes luxor >= 1` と `# when: time night`。始めは宿の背景（`eg_bg_luxor_hotel`）、原っぱから気球の背景（夜明けの写真なので `# tint: off`）。

## 足したID（設計にないもの）

- 人物 `eg_luxor_scarab_seller`（屋台の女。カルナックの寄り道）。
- 思い出 `eg_luxor_date_hatshepsut_memory`・`eg_luxor_date_memnon_memory`・`eg_luxor_date_balloon_memory`。
- 下書きだけ：背景 `eg_bg_luxor_cloth_shop`（未登録）、衣装 `galabeya_white_01`（未作成）、図鑑の言葉 `eg_term_galabeya`（未登録）。

## 共有カタログで足した・直した項目

- `progression/story.json`（新しく作った）：フラグ `eg_luxor_scarab_walked`・`eg_luxor_tut_tomb_entered`。人物 `eg_edmund`（`cityId: cairo`、`nameJa` は「エドマンド」。単位1と合わせる）・`eg_abdu`・`eg_hasan`・`eg_manar`・`eg_luxor_scarab_seller`・`eg_luxor_cloth_seller`（お店は下書きだが、人物は登録した）。
- `encounters/catalog.json`（新しく作った）：品物 `eg_luxor_scarab_amulet`（`carry: journey`、ルクソール）。
- `scenes/catalog.json`（新しく作った）：`eg_luxor_valley_edmund`（Wikipedia Howard Carter・グリフィス研究所の日誌の翻字）、`eg_luxor_karnak_scarab_stall`（Wikipedia Heart scarab＝文化 S56）。
- `tourism/catalog.json`：手がかり `eg_clue_luxor_carter_diary`（`document`、王家の谷の `clueIds` に足した。出典はグリフィス研究所の日誌の翻字と本）。カルナックと王家の谷の観光地の `descriptionJa`（「（仮）」を書き直した）。
- `battles/catalog.json`：`eg_luxor_main_karnak_battle`・`eg_luxor_main_valley_of_kings_battle` の `descriptionJa`・`enemyTitleJa`・`enemyDescriptionJa`。
- `progression/journey.json`：`eg_luxor_main_karnak`・`eg_luxor_main_valley_of_kings` の `descriptionJa`・`clearTitleJa`・`clearDescriptionJa`。
- `romance/date_catalog.json`：ルクソールのデート3つの `descriptionJa`、`clearTitleJa`・`clearDescriptionJa`（足した）。
- `romance/presentation.json`：`memories`（新しい鍵）に3つ。
- `romance/date_destinations.json`：事実を足した。ハトシェプスト（省の「本当の父はアメン」・Wikipedia の付けひげ）、メムノン（修復の言い伝え＝legend、音が止んだ理由＝hypothesis）、気球（事故の歴史）。

## 使った事実の元

ルクソール A1-1・A1-2・A1-3・A1-4・A3-1・A3-2・A3-3・A3-4・A3 観察3・A4-1・A4-2・A5-1・A5-2・A6-1・A6-2・入場料の表（ツタンカーメン王墓 2人 EGP 1,400）、文化 S16・S51・S56・S03。カルナックの「イペト・スウト」と聖なる池は省のページ（A1 冒頭・A1-2）。7回まわって何がかなうかは未確認なので書いていない。ゲーム用の仮の額：心づけ EGP 50、スカラベ EGP 150、白いガラベーヤ EGP 900（交渉で 700・800）。

## content:build の結果

通る（2026-11-29）。注意は9件で、作業の前と同じ数・同じ中身（どれもカイロのクイズと単語。この単位の場面からの新しい注意はない）。単体テストは、変えたファイルに関わるもの（エジプト編のテスト）がまだないので流していない。

## 残ったこと

- お店：衣装の絵、背景 `eg_bg_luxor_cloth_shop`、図鑑の言葉 `eg_term_galabeya` を作ってから、下書きを本番へ移す。
- 図鑑の言葉・旅のことばの札は置いていない（エジプト編の `glossary/terms.json`・`learning/local-words.json` がまだない）。候補：バクシーシ（カルナックの本筋の心づけの行）、スカラベ・心臓のスカラベ（屋台）、ガラベーヤ（アブドゥの服・お店）、シュクラン（心づけの選択肢の後）。
- 声：新しい台詞には `# voice:` を書いていない。
- SNS（マナールの空の写真、ハサンの峰の写真など）は単位8。

## メインの会話へ

1. **観察の手がかり `eg_obs_luxor_valley_of_kings_cliffs` の説明が、王家の谷のクイズ2の答えを先に言っている**（「ピラミッドが盗まれたことを知っていた王たちは…」）。観察は本筋の前なので、遊ぶ人はクイズの前に答えを読める。説明を答えに触れない文にするか、写真の種明かしに回すのがよいと思う（`tourism/catalog.json` はデータの担当の項目なので触っていない）。
2. **お店の衣装がない**（上）。カイロのお店（単位4）も同じはず。服の衣装の絵を誰が用意するか決めてほしい。
3. `eg_edmund` の `nameJa`（「エドマンド」か「エドマンド・ヘイル」か）と `cityId` は単位1と合わせてほしい。寄り道では「エドマンド・ヘイル」と名乗る。
4. 推理クイズB（単位3）向け：王家の谷で、エドマンドは呪いを信じていないことも職人の本のことも明かしていない。ほのめかしは「職人は売れんよ。知っているさ」と、最後の「最終章が、まだ書けなくてね。今の話は、預かっておく」だけ。ハサンの「刺されて、痛かった、で書け」を最終章の手がかりに使える。
5. ルクソールのフィナーレ（単位7a）向け：王家の谷の本筋は、彼女の「……じゃあ、どこにあるんだろう」（割れた後半の続きは谷にはなかった）で終わる。カルナックで歩いたかはフラグ `eg_luxor_scarab_walked`。
6. ギザの告白のデート（単位2）向け：スカラベのお守りは彼女が「わたしが選んだの、これ」と自分で選ぶ道と、主人公が先に買う道がある（どちらも灰色の石）。歩いたときの願いは、彼女は「内緒」と言っている。
