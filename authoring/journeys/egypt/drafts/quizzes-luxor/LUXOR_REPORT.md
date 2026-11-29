# ルクソールのクイズの下書き（2026-11-29）

ルクソールのクイズ担当の報告です。設計は [STORY_DESIGN.md](../STORY_DESIGN.md) の4章、事実と出典は [ルクソールの調査](../../research/egypt-luxor-transport-20261129/README.md)（A1〜A3）と、1か所だけ[文化の調査](../../research/egypt-culture-story-20261129/README.md)の S01 から取りました。

## 作ったファイル（このフォルダ。本番と同じ形。`content/` には書いていない）

| ファイル | 中身 |
| --- | --- |
| `eg_luxor_main_karnak_quiz.json` | カルナック（`landmarkId: luxor_karnak`、相手アブドゥ）3問 |
| `eg_luxor_main_valley_of_kings_quiz.json` | 王家の谷（`landmarkId: luxor_valley_of_kings`、相手ハサン）3問 |
| `eg_luxor_finale_quiz.json` | フィナーレ（`scope: city_finale`・`cityId: luxor`・`landmarkId: null`、会場ルクソール神殿、相手ザイナブ）5問 |
| `translations.json` | 全11問 × B1・`@A2`・`@B2` の33件。`source` は問いの写し |
| `word-meanings.json` | 共通の辞書（`content/learning/word-meanings.json`）にない語 318語。人名・地名・王の名（Abdu・Hasan・Zaynab・Thutmose・III など）も含む |

- どれも `englishLevel: "B1"`。各問に `levels.A2`・`levels.B2`（問い・選択肢・単語）。
- 確かめたこと：本物のスキーマ（`quizSchema`・`learningCatalogSchema`）で読み、`validateLearning` で和訳の `source` が一致することと、全段階の英文の語が共通の辞書かこの `word-meanings.json` にあることを確かめた（`content:build` は流していない）。
- 正解の位置：A 4・B 4・C 3。難しさ：easy 3・medium 6・hard 2。

### 移すときの注意（メインの会話へ）

- `word-meanings.json` は、カイロの担当の分と1つの `content/journeys/egypt/learning/word-meanings.json` にまとめる。同じ語が両方にあれば意味の書き方をそろえる（`temple`＝神殿、`lord`＝卿 などは、この問題に合わせて書いた）。
- 任意の `hintHeroineJa`・`heroineCorrectJa`・`revealRegion` は書いていない（彼女の言葉はキャラクターバイブルを読んで場面と一緒に書く方がよいため。写真もまだない）。
- 問いの英文には相手の名前（Abdu・Hasan・Zaynab）を入れた。主人公とヒロインの名前は使っていない（遊ぶ人は "you"）。

## 問いの一覧

| 問題ID | 正解 | 問い（要旨） | 出典 |
| --- | --- | --- | --- |
| `eg_luxor_karnak_scarab_walk` | B | スカラベを7回まわる習わしは像と同じくらい古いか → 習わしは新しく、像はアメンヘテプ3世の時代の本物 | exploreluxor.org・Digital Karnak（A1-1） |
| `eg_luxor_karnak_hatshepsut_obelisk` | A | 女王を消そうとした王がいたのに、なぜオベリスクは立っているか → 倒されず、足もとは後の門の石に包まれ、トトメス3世が文を足した | Digital Karnak（A1-3。事実と仮説の2件） |
| `eg_luxor_karnak_cachette` | C | 何もない中庭の下から1903年に何が → 石像700体あまり・青銅1万7千 | IFAO（A1-4） |
| `eg_luxor_valley_of_kings_carter_diary` | C | その日の日誌の答え → 「Yes, it is wonderful」（「wonderful things」は後の本） | グリフィス研究所の日誌の翻字・本（A3-1） |
| `eg_luxor_valley_of_kings_hidden_tombs` | B | なぜピラミッドでなく谷か → 盗掘を知っていて岩に隠した（イネニの言葉、峰の話は解説で） | 観光・文化省（A3-2。言葉は事実、理由は解釈） |
| `eg_luxor_valley_of_kings_scorpion_sting` | A | 職人の出勤簿に書かれていること → 休みの理由（サソリ・目の病など、日々の暮らしの理由） | ハンブルク大学・Open Culture（A3-4） |
| `eg_luxor_temple_mosque_door` | B | モスクの扉はなぜ高いか → 埋もれた神殿の上に建ち、19世紀に神殿が掘り出された | Egyptian Streets（A2-1） |
| `eg_luxor_temple_obelisk_owner` | C | ここに残ったオベリスクの1981年までの正式な持ち主 → フランス（1981年に大統領が放棄） | 観光・文化省・Wikipedia（A2-3） |
| `eg_luxor_temple_roman_emperors` | A | 奥の部屋になぜローマ皇帝の絵 → 3世紀の終わり、砦を作って部屋を聖所にした | 観光・文化省（A2-4） |
| `eg_luxor_temple_divine_birth` | B | 浮彫が語る王の本当の父 → 父トトメス4世の姿をとったアメン・ラー神（誤りの選択肢に「夢でスフィンクスが選んだ」） | 観光・文化省（A2-5）・Wikipedia Dream Stele（文化 S01） |
| `eg_luxor_temple_opet_axis` | A | カルナックに南北の軸があるのはなぜ → この神殿を向く。オペト祭で神像が運ばれた | 観光・文化省（A1-5） |

本筋の6問とフィナーレの5問は、同じ事実を問わない（A1-5 はカルナックの本筋では問わず、フィナーレだけにした。設計のとおり）。

## 設計書から変えた所と理由

1. **フィナーレ第2問（オベリスク）の問いを変えた**。設計は「もう1本はどこへ行ったか（パリ）＋お返しの時計」。カイロのシタデルのクイズ第1問（`eg_cairo_main_citadel_quiz`）が「時計は何と交換されたか → ルクソールのオベリスク」を問うので、旅の中で同じ事実を2回問うことになる。そこで、パリの話はザイナブの問いかけの台詞（「もう1本は1836年からパリに立っている」）に入れ、問いは「**ここに残った1本**の、1981年までの正式な持ち主は？ → フランス」にした。目の前の1本も長いあいだ外国の物だった、という種明かし。お返しの時計とシタデルの話は正解の解説に残した（異論があることも書いた）。シタデルを見たかどうかで変わる一言は、設計どおり場面の `cond` で書ける。元の案に戻すなら、カイロ側とどちらで問うかを決める。
2. **王家の谷第1問**：設計の「翌年の本」を「後に出した本」にした。本の刊行年（1923）は、調査で本の扉を確かめていないため。
3. **カルナック第2問**：正解の選択肢に「誰が囲ったか」を書かず、「足もとは後の門の石の中に収まることになり、トトメス3世が文を足した」にした。女王自身が囲ったという仮説があり（Digital Karnak）、囲った人を言い切ると正解が揺れるため。解説では両方を書いた。
4. **王家の谷第3問**：設計の「休んだ理由は？」を、「名簿に何が書かれているか → 日々の暮らしの理由が書いてある」にした。名簿の理由を全部は確かめていないので、「暑さ」「祭り」など具体的な理由を誤りの選択肢にすると、実は名簿にあるかもしれないため。誤りは「全部が呪いの恐れ」「理由が書いていない」にした。
5. **フィナーレ第4問**：解説で、トトメス4世が夢の碑文を立てた王であることを書くために、出典に文化の調査の S01（Wikipedia Dream Stele）を足した。誤りの選択肢「夢でスフィンクスが選んだ」は、カイロを回った人ほど迷う形にした（夢を見たのは父の方）。
6. カルナック第3問で埋めた理由を、フィナーレ第1問でモスクの建った時代を、どちらも言わない（設計の注意のとおり）。

## 確かめられなかったこと・出典の弱い所

- **7回まわる習わしが新しいこと**（カルナック第1問の正解の芯）は、観光案内のサイト exploreluxor.org だけが根拠（公的な資料ではない。調査は要約で読んだ）。設計も【事実：観光案内のサイト】としている。正解を支える出典をもう1つ見つけられるとよい。
- **1981年にフランスが残りの1本の所有を放棄したこと**（フィナーレ第2問の正解）は、Wikipedia「Luxor Obelisks」だけ（要約で読んだ。元の資料は開いていない。文化の調査の S21 も同じページ）。変更1を採るなら、公的な資料か報道で確かめ直すのがよい。
- 「お返しの時計」は異論ありとして `interpretation` にした。「ほとんど動かなかった」は使っていない。
- 職人の休みの理由のうち「ビールを造る」は紹介の記事（Open Culture）の話で、大英博物館のページは開いていない。解説では「紹介の記事は〜も挙げています」と書いた。
- 「wonderful things」の本の刊行年、Egyptian Streets・IFAO・Digital Karnak・ハンブルク大学のページは、調査で要約で読んだもの（元の文で確かめたのは、観光・文化省のページとグリフィス研究所の日誌）。
- スキーマの `claimType` には仮説（`hypothesis`）がないので、調査で `hypothesis` とされた所（女王自身が囲った説）は `interpretation` にした。伝説（`legend`）を根拠にした問いはない。

## 移すときに見つけたこと

- `content/journeys/egypt/quizzes/` には、すでに同じファイル名の仮のクイズ（問題ID `eg_luxor_karnak_q1`〜、`eg_luxor_finale_q1`〜）がある。この下書きで置き換えるときは、`content/journeys/egypt/learning/translations.json` の古い問題IDの和訳も消す（残すと `Unknown translation question` で止まる）。
