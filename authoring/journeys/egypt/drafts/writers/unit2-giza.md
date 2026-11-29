# 単位2 ギザ の報告（2026-11-29）

受け持ち：`content/journeys/egypt/stories/places/eg_cairo_great_sphinx.ink`・`eg_cairo_giza_pyramids.ink`・`eg_cairo_sound_and_light.ink`。元のコミットは `a7d193a`。

## 書いた knot

| ファイル | knot | 種類 | 中身 |
| --- | --- | --- | --- |
| `eg_cairo_great_sphinx.ink` | `eg_cairo_great_sphinx_guide` | 観光案内（約20行） | 見物の台。イヤホンから漏れるダリアの早口（名前はまだ出ない）。彼女が絵はがきと石板を見比べ、割れた後半の余白が気になる |
| 同上 | `eg_cairo_main_great_sphinx_battle` | 本筋（3問） | 三分版を終えかけたダリアに、彼女が「割れた後半には…」と台本にない質問。1 団体が「取引じゃないか」／2 三分を超え、上司の無線が鳴る／3「分からない」。団体の客の「めでたしめでたしで」に、ダリアが一文だけ自分の言葉を足す。三分版は変わらない。最後に「宿に伝言を残してもいいですか」（フィナーレの前振り）。頭の `# on_done: clue eg_clue_cairo_stele_broken` |
| 同上 | `eg_cairo_sphinx_papyrus` | 寄り道（`visit cairo_great_sphinx`、+1） | 台地の下の町のパピルスの店のシャイマー。英語の3択のどれでも「一度絶えて1962年に取り戻された紙」と分かる（言い方が違う。3つ目は店主の声で笑いに）。続けてカルトゥーシュを買うかの日本語の選択（`cond("money >= 400")` で先に分ける。払えないときは買う選択肢を出さない） |
| `eg_cairo_giza_pyramids.ink` | `eg_cairo_finale_battle` | カイロのフィナーレ（5問） | ナビールが渡すダリアの伝言（`# letter: note`）。上司ファトヒの前で「三分ではない案内」。1 メレルの日誌／2 造った人の墓（団体の客の「奴隷が造った」をダリアが自分の言葉でほどく）／3 ピラミッドの戦い（彼女がカーターの日誌と本の違いを思い出す）／4 鼻（上司が「三分版に入れたら何秒だ」）／5 砂。上司は三分版を残し、火曜の午後だけ任せる。ダリアは発掘の季節雇いを自分で決めて、言わない（「来年ここで会えたら、分かります」）。彼女は代わりに決めない |
| 同上 | `eg_cairo_finale_invitation` | 会話（`finale cairo`、+1） | 「帰る前に、もう一度だけ、ここに来たい。……わたしから誘っても、いい？」。`# on_done: set eg_cairo_her_invitation` |
| 同上 | `eg_cairo_date_confession` | 告白のデート（ヒロインから） | 見物の台で、彼女が絵はがきの割れた後半に自分の言葉を書く。選択は2回（書いている間の3つ・言い終えた後の3つ）。`# profile:` なし、1回目にだけ `# rel:`（+1 を軸ごとに1つ）。返事は `confession_result`：成立＝書いた二行を見せて声でも言う「書いた言葉と、言う言葉。今日は、同じにしたかった」／保留＝書いたけれど読ませない「決めたら、自分で言うから」／断り＝二行は恋の言葉ではない「分からないまま、好きって言いたくない」。頭の `# on_done: set eg_cairo_wrote_stele`（どの返事でも立つ） |
| `eg_cairo_sound_and_light.ink` | `eg_cairo_date_sound_and_light` | 通常デート（3択×2） | 夜のショー。彼女がガイドブックで読んだ16世紀の旅人の話（伝説）と、頭の穴のふた（事実）を話し、「スフィンクスに語らせるの、ずるいね」→ 1回目。絵はがきを思い出して「わたしは、誰かに語らせたくないな」→ 2回目。段階4でフィナーレの前なら「明るいうちに、もう一度ここに来たい」 |

`cond(…)` で拾った所（どれも偽でも成り立つ）：スフィンクスの本筋で王家の谷を先に回っていれば谷の一言（`episode eg_luxor_main_valley_of_kings`）。フィナーレで GEM（クフ王の船）・イスラーム地区（化粧石を運んだと伝えられる話。「モスクに使ったとまで書いた記録を、わたしは知りません」）・サッカラ（映画の話）。告白のデートで、香油（`episode eg_cairo_main_khan_el_khalili` かつ `not flag eg_cairo_declined_perfume`）・スカーフ（`flag eg_cairo_scarf_self`）・カルナックで歩いた（`flag eg_luxor_scarab_walked`、成立の道だけ）。フィナーレはルクソールのクリアの後なので、王家の谷（カーターの日誌・職人の出勤簿）は `cond` なしで書いた。

## 設計から変えた所と理由

1. **告白のデートの `minRomanceStage` を 1 にした**（インド編は2）。夢の碑文の後半に彼女が書くのはこの旅の締めで、関係が育っていなくても見られるようにしたかったため（断りの道は「恋の言葉ではない二行」で、関係の浅い人にも合う）。`validationContexts` には段階1の断りも入れた。
2. **告白のデートに `# time day` を書かなかった**。地点の営業時間（8:00〜16:00）で昼に限られるため（`when` の昼は移動の注意 `date-condition-trip` の元にもなる）。
3. **本筋の彼女の最初の質問**を「割れた後半には、何て書いてあったか、分かってるんですか」にした（案内で、後半が割れていることをナビールから聞いたと言っているので）。
4. **ダリアが伝言を残す理由**：設計では宿に伝言が来るだけだったので、スフィンクスの本筋の最後に「また台地に来ることがあったら、宿に伝言を残してもいいですか。今度は、三分じゃない案内をしてみたいので」を足した。伝言のメモには時刻を書いていない（いつフィナーレに来るかは遊ぶ人しだいのため。設計の「明日の朝」は外した）。
5. **ファトヒ**は、スフィンクスでは無線の声だけ（`# unnamed`、呼び名「無線の声」）、フィナーレで顔を出して名乗る。彼女の「……あ。あの無線の声」でつないだ。
6. **発掘の季節雇い**の話は、フィナーレの最後にダリア自身が初めて言う（それまで画面に出していない。設計の「欲しいもの」の欄にだけあった）。
7. **カルトゥーシュの選択**：彼女が自分で頼む道（「どうしたい？」と聞く）を足した。断る道もある。どれも正解ではない。
8. **観察 `eg_obs_cairo_sphinx_stele`（石板）と `eg_obs_cairo_giza_khafre_casing`**は作っていない（データの報告のとおり、写真に石板が写らない。化粧石はスフィンクスの写真の `eg_obs_cairo_great_sphinx_khafre_casing` がある）。石板は「見物の台から、字までは読めない」とだけ書いた。
9. フィナーレで G6（マアムーンの金貨）とレプシウス隊のヒエログリフは使わなかった（場面が長くなるため）。

## 足したID（設計にない名前）

- 人物：`eg_cairo_tour_guest`（団体の客。スフィンクスとフィナーレの団体の一人）、`eg_cairo_papyrus_owner`（パピルスの店の店主。声だけ）。
- 会話の knot：`eg_cairo_finale_invitation`（フィナーレの後の誘い）。
- 思い出：`eg_cairo_date_sound_and_light_memory`。
- 選択肢の `# option:`：本文のとおり（`same_as_ancient`・`show_us`・`just_watch`・`buy_cartouche`・`ask_her_cartouche`・`no_cartouche`、告白 `ask_what`・`wait_quietly`・`write_too`・`me_too`・`reach_hand`・`keep_the_lines`・`will_wait`・`kind_of_know`・`your_call`・`glad_you_wrote`・`keep_traveling`・`good_lines`、音と光の6つ）。

## 共有のカタログで足した・直した項目

| ファイル | 項目 |
| --- | --- |
| `progression/story.json`（新しく作った） | 人物 `eg_dalia`・`eg_fathi`・`eg_shaimaa`・`eg_cairo_tour_guest`・`eg_cairo_papyrus_owner`。フラグ `eg_cairo_her_invitation`・`eg_cairo_wrote_stele`（自分の）と、**読むだけのほかの単位のフラグ** `eg_cairo_declined_perfume`・`eg_cairo_scarf_self`・`eg_luxor_scarab_walked`（宣言がないと `cond` がビルドで止まるため。ID と意味は設計 8章のとおり。合わせるとき、立てる単位の宣言の `noteJa` に寄せてよい） |
| `tourism/catalog.json` | 手がかり `eg_clue_cairo_stele_broken`（kind `document`、会話で聞く）。**`cairo_great_sphinx` の `clueIds` にも足した**（足さないとビルドが「Unlisted tourism clue」で止まる） |
| `encounters/catalog.json`（新しく作った） | 品物 `eg_cairo_cartouche`（カイロ、持ち歩く印なし） |
| `scenes/catalog.json`（新しく作った） | `eg_cairo_sphinx_papyrus` の出典（文化 S52 Papyrus・S55 Cartouche） |
| `romance/date_catalog.json` | `eg_cairo_date_sound_and_light` の説明。告白のデート `eg_cairo_date_confession` を足した（kind `confession`、`choiceCount` 2、`effectCount` 1、`repeatable` false、検証の文脈8つ） |
| `romance/presentation.json` | `memories` を足し、`eg_cairo_date_sound_and_light_memory` |
| `progression/journey.json` | `eg_cairo_main_great_sphinx`・`eg_cairo_finale` の `descriptionJa`・`clearDescriptionJa` |
| `battles/catalog.json` | `eg_cairo_main_great_sphinx_battle`・`eg_cairo_finale_battle` の説明・相手の肩書・紹介 |
| **`travel/cairo.json`（触らない決まりだったが、1件だけ足した）** | 告白のデートの地図の出来事 `eg_cairo_date_confession`（地点 `cairo_great_sphinx`、45分、入場料 1,400＝台地の券2人分、`startWindows` 14:00〜16:00）。**ないとビルドが「Missing travel event」で止まる**。値はどれも仮。データの担当が決め直してよい |

## `content:build` の結果

通る（2026-11-29）。注意は 9件で、作業の前と同じ（言語の注意7・ツアーの注意2。どれもこの単位の前からある）。この単位の変更で増えた注意はない。単体テストは、この単位に関わるもの（`tests/journeys/egypt/`）がまだないので流していない。

## 出典（台詞で言った事実の元）

- クイズの前後の会話の事実は、各問の `sources`（`quizzes/eg_cairo_main_great_sphinx_quiz.json`・`eg_cairo_finale_quiz.json`）と同じ。
- 案内：第18王朝にスフィンクスは地平線のホルスと見なされた（main S1 の観光・考古省の出典）。
- フィナーレの会話だけの事実：化粧石は1356年にスルタン・ハサンが運んだと伝えられる【伝説】（main G5、Wikipedia「Great Pyramid of Giza」。モスクに使ったとは言わせていない）、毎日牛21頭はハワースの推定【解釈】（main G2、AP）、クフ王の船は大ピラミッドの南の穴から1954年に（main M6、Wikipedia「Khufu ship」）、骨に重い仕事の跡（main G1）。バトルの knot は `scenes/catalog.json` に書けるか分からなかったので、この報告に書いた。
- 音と光：`romance/date_destinations.json` の `cairo_sound_and_light` の facts（L1・L2）。ショーの語りの文そのものは確かめていないので書いていない。
- 寄り道：`scenes/catalog.json`（S52・S55）。

## 残ったこと

- ヒロインの台詞の声・`# photo:`・`# term:`・`# local_word:` は付けていない（アルバムの絵・図鑑・旅のことばがまだないため）。`# photo:` の候補は設計 7章の 2（夢の碑文の石板）と 17（閉場の前の台地）。
- 台本の点検（編集者）はまだ。

## メインの会話へ

1. **【合わせたら有効にする】と書いたコメント**（`eg_cairo_giza_pyramids.ink` の告白のデート）を、ほかの単位を合わせた後に外す：
   - スカラベのお守り `cond("item eg_luxor_scarab_amulet held")`（単位7）で、彼女が主人公に預ける4行。設計では「贈る」だが、品物を動かすには選択肢と `# give:` が要るので、今は台詞だけにした（品物は動かない）。動かすなら `choiceCount` も変わる。
   - 絵はがき `# item_out: eg_cairo_postcard_dream_stele`（単位1）を、彼女が絵はがきを出す行に足す。
   - カルカデ `cond("seen eg_cairo_citadel_karkade")`（単位4）の「乾杯の色」の一言（成立の道）。
2. **告白のデートは、フィナーレの結果の画面で「エピローグへ」を選ぶと遊べない**（カイロのエピローグで旅が終わるため）。彼女の誘いの場面（`eg_cairo_finale_invitation`、+1）は結果の後に流れるが、それで足りるか決めてほしい。足りなければ、カイロに `then: epilogue` を書いてエピローグを始める時を作者が決める形（見本の編の `smp_mihon_city_end.ink`。受け皿の宿の朝が要る：単位1）にする。
3. 絵はがきの裏の英語の一節は単位1が決める。この単位は文を引かず「鉛筆の英語の一行の下の余白」とだけ書いた。告白のデートでは、その下に彼女が二行（成立「わたしの望みは、わたしが言う。／あなたと、この先も歩きたい。」、断り「行きたい所は、わたしが言う。／砂は、自分で払う。」）を書く。品物の行を足すなら「彼女の字で、続きが書いてある」の1つの言い方にとどめる（設計 6章）。
4. スフィンクスの本筋の王家の谷の一言は、谷の券売所の掲示に夢を見た王の墓の名がない（設計 3章、単位7）ことを前提にした。フィナーレの「職人の出勤簿」「カーターの日誌と本」も、王家の谷のクイズ（どの道でも遊ぶ）を前提にした。
5. 本筋の題「砂を払え」は、場所の写真の上に大きく出るので、第1問（神は何を頼んだか。答えは砂）の手がかりになる。第1問は easy なので、そのままにした。気になるなら題を変える。
6. 設計の手がかり `eg_obs_cairo_sphinx_stele` は作っていない（写真に石板がない）。ほかの単位がこの ID を読むなら、`eg_clue_cairo_stele_broken` か観察の `eg_obs_cairo_great_sphinx_*` に読み替える。
