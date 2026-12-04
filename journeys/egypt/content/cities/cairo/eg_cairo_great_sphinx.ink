INCLUDE modules.ink
-> DONE

// 大スフィンクスの場所のファイル（設計 3章「大スフィンクス（本筋）」、拡張の設計 1章「スフィンクスとのなぞなぞ対決」）。
// 案内 → 本筋（ダリアの三分の説明の後、壁の陰でまどろむと、像の声が三つのなぞを出す）→ 寄り道（台地の下の町のパピルスの店のシャイマー）。
// 物語の芯：夢の碑文の後半は割れて読めない（会話の手がかり eg_clue_cairo_stele_broken）。像も「続きは、わたしのものではない」と言う
// （ギザの最後で彼女が自分の続きを書く伏線。ここでは書かせない）。
// ダリアは案内では名前のない「ガイド」（# unnamed）、本筋の冒頭で名乗る脇役（# speaker: eg_dalia）。上司ファトヒは無線の声だけ。
// スフィンクスの足もとまで近づけるかは未確認（カイロ README）なので、見物の台から石板が見える、までにした。

::: landmark cairo_great_sphinx
name: 大スフィンクス
description: （仮）大スフィンクスを訪ねる。
image_asset: eg_img_cairo_great_sphinx
battle: eg_cairo_main_great_sphinx_battle
clues: eg_obs_cairo_great_sphinx_nose eg_obs_cairo_great_sphinx_beard eg_obs_cairo_great_sphinx_erosion eg_obs_cairo_great_sphinx_khafre_casing eg_clue_cairo_stele_broken
order: guide battle observe
:::

::: clue eg_obs_cairo_great_sphinx_nose
landmark: cairo_great_sphinx
kind: hotspot
title: 欠けた鼻
description: スフィンクスの顔には鼻がない。鼻の付け根と鼻の下に、棒かのみを打ち込んだ跡が残る。わざと壊されたらしい。
:::

::: clue eg_obs_cairo_great_sphinx_erosion
landmark: cairo_great_sphinx
kind: hotspot
title: 削れた首と胴
description: 頭は固い石の層から彫られて形が残ったが、胴の中ほどはまわりより柔らかい石なので、風と砂で大きく削れた。同じ一つの岩でも、層ごとに傷み方が違う。
:::

::: clue eg_obs_cairo_great_sphinx_khafre_casing
landmark: cairo_great_sphinx
kind: hotspot
title: 頂上の白い化粧石
description: 後ろのカフラー王のピラミッドは、上の三分の一ほどに、表面を覆っていた化粧石が残る。下の化粧石がいつ剥がされたかは分かっていない。
:::

::: clue eg_clue_cairo_stele_broken
landmark: cairo_great_sphinx
kind: document
title: 割れた後半
description: スフィンクスの前脚の間に立つ夢の碑文は、後半が割れて失われている。読めるのは、王子の夢に現れた神の言葉の途中まで。――見物の台で、ガイドのダリアに聞いた。
:::

::: clue eg_obs_cairo_great_sphinx_beard
landmark: cairo_great_sphinx
kind: hotspot
title: ひげのないあご
description: あごの下には、もとはひげが付いていた。前脚の間で見つかったひげのかけらの一部は、いまロンドンの大英博物館にある。
:::

::: episode eg_cairo_main_great_sphinx
kind: episode
landmark: cairo_great_sphinx
battle: eg_cairo_main_great_sphinx_battle
title: 砂を払え
description: 見物の台で、ガイドが団体に三分の説明をしている。前脚の間の石板には、王子が見た夢が彫ってあるという。
clear_title: 続きは、わたしのものではない
clear_description: 夢の碑文の後半は、割れて読めない。日陰でまどろんだとき、像は三つのなぞを出し、続きは自分のものではないと言った。
:::

// 観光案内。
// 事実：第18王朝にスフィンクスは地平線のホルス（ホルエムアケト）と見なされた（観光・考古省）。頭と胴の傷み方の違いは観察（eg_obs_cairo_great_sphinx_erosion）に任せ、
// ここでは彼女の目に入ったこととして言うだけにした。なぞなぞ（神の頼み・石板の前の仕事・誰にも確かめられないこと）の答えは言わない。
=== eg_cairo_great_sphinx_guide ===
# scene: guide
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
ギザの台地の東の端。観光バスが何台も並び、乾いた風が、砂を細かく巻き上げていた。
# speaker: narrator
柵の向こうに、スフィンクスが横たわっている。後ろには、カフラー王のピラミッドがそびえていた。
# speaker: heroine
# emotion: surprised
わ……。顔、こっちを見てるみたい
# speaker: narrator
見物の台は、色とりどりの帽子でいっぱいだった。どの団体も、首から無線の受信機を下げている。
# speaker: narrator
近くの客のイヤホンから、女性の声が漏れてきた。驚くほど速い。
# speaker: eg_dalia
# unnamed
# term: eg_term_horus
……第十八王朝のころ、スフィンクスは太陽の神、地平線のホルスと見なされました。では、次へ
# speaker: heroine
# emotion: teasing
今の、一息で何百年も進まなかった？
# speaker: narrator
{heroine_name}は鞄から、宿でもらった絵はがきを取り出した。表には、この顔が写っている。
# speaker: heroine
ほら、前脚の間。板みたいな石があるでしょ。あれが、この絵はがきの裏の言葉の石なんだって
# speaker: narrator
スフィンクスの前脚の間に、石板が一枚立っていた。ここからでは、字までは読めない。
# speaker: heroine
# emotion: serious
後半は割れて、読めないって。……ナビールさんは、そう言ってた
# speaker: narrator
彼女は絵はがきを裏返した。鉛筆の英語の一行の下は、何も書いていない余白だった。
# speaker: heroine
読めない所って、どうしてこんなに気になるんだろう
# speaker: narrator
風がまた砂を運んできて、{heroine_name}は帽子を押さえた。
# speaker: narrator
スフィンクスの首から胴のあたりは、顔よりもずっと荒れて見える。
# speaker: heroine
# emotion: smile
顔だけ、きれいに残ってるね。……ねえ、あの前の団体。ちょっとだけ、説明を聞いてみない？
-> END

::: battle eg_cairo_main_great_sphinx_battle
title: 砂を払え
description: 見物の台の壁の陰でまどろむと、声が三つのなぞを出す。
landmark: cairo_great_sphinx
enemy_name: スフィンクス
enemy_title: ギザの台地に横たわる像
enemy_description: 夢の中で、三つのなぞを出す。前脚の間の石の後半に何が書いてあったかは、自分も覚えていない。
enemy_quote: 「問おう。三つだけ」
quiz: eg_cairo_main_great_sphinx_quiz
background: eg_bg_cairo_great_sphinx
portrait: abstract
:::

// ───── 本筋。1本の流れ（「::: quiz」の欄でクイズ）。
// 1 冒頭（ダリア、脇役）：彼女が「割れた後半には何て書いてあったんですか」と台本にない質問をする。後の場面が頼る3つだけを残す：
//   上司ファトヒの無線「次の場所まで、あと何分だ」（フィナーレの「あ。あの無線の声」）、
//   「続きを想像するなら、王家の谷へ」（王家の谷の「ダリアさんが言ってた谷だ」。谷を先に回っていれば、墓が開いていなかった一言）、
//   「宿に伝言を残してもいいですか」（フィナーレの冒頭のメモ）。ダリアは、なぞなぞの答えになる話（王子の昼寝の夢の中身・石の出どころ）を言わない。
// 2 まどろみ：団体が去り、見物の台の壁の陰に座る。石板は遠いまま、声だけが近い（足もとへは入らない）。
// 3 声（相手。# speaker: enemy）：像は神を名乗らず、お告げも褒美も与えない。低く、遅く、短い。「問おう」「答えよ」は一度ずつ。冗談を言わない。彼女の名前を呼ばない。
//   石板の中身は「前脚の間の石は言う」と、石が語る形で言わせる（碑文の内容：main S1・文化 S01）。「地平線のホルスと呼んだ時代がある」は観光・考古省（main S1）。
//   ギリシャのスフィンクスのなぞなぞ（足の数を問うた）は、ギリシャの話だと像が言う形で一度だけ【伝説：ギリシャの話】。
//   出典：Wikipedia「Sphinx」（https://en.wikipedia.org/wiki/Sphinx、2026-11-30 に確認。テーバイのスフィンクスが
//   「一つの声を持ち、四つ足にも二本足にも三つ足にもなるものは」と問い、オイディプスが「人」と答えた。アポロドーロス『ビブリオテーケー』3.5.8 による）。クイズには使わない。
//   問いごとに声が近づく：1「砂は、今日も来る」と風が強くなる／2「扉だったものに、夢を書いた」／3 反転：像も、夢を見せたのが自分だったか分からない。
//   彼女が問う側に回る（「あなたの望みは」）。像が聞き返す（「おまえの望みは」→「まだ、分からない」。段階1）。
// 4 目覚め：バスはもういない。絵はがきの砂を指で払う（「砂は自分で払う」は告白の断りの道の言葉なので、ここで言葉にしない）。
//   主人公の日本語の3択はどれも正解にしない。# rel: は別々の軸に1つずつ。二人が同じ夢を見たかは、どの道でも決めない。
=== eg_cairo_main_great_sphinx_battle ===
# scene: battle
# on_done: clue eg_clue_cairo_stele_broken
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
見物の台のいちばん前で、三十人ほどの団体が、一人のガイドを囲んでいた。
# speaker: narrator
四十代くらいの女性。小さなマイクを持ち、腰には無線機。手元の紙に、時間が赤で書き込んである。
# speaker: eg_dalia
# unnamed
# term: eg_term_dream_stele
前脚の間に立つのが、夢の碑文。王子が見た夢を、王になってから彫らせた石です
# speaker: eg_dalia
# unnamed
以上が、この場所の三分です。では、次はバスで——
# speaker: heroine
# emotion: surprised
あの、すみません。割れた後半には、何て書いてあったか、分かってるんですか
# speaker: narrator
団体の何人かが振り返った。ガイドの女性の口が、次の言葉の形のまま止まる。
# speaker: eg_dalia
# unnamed
……後半、ですか
# speaker: narrator
ガイドの女性は手元の紙を見た。答えは、そこには書いていないらしい。
# speaker: eg_dalia
# unnamed
後半は、割れてなくなっています。読めるのは、神さまの言葉の途中までです
# speaker: narrator
腰の無線機が、短く鳴った。
# speaker: eg_fathi
# unnamed
次の場所まで、あと何分だ
# speaker: narrator
女性は無線機を見下ろして、小さく息をついた。それから、{heroine_name}の方へ向き直った。
# speaker: eg_dalia
# cutin: name
ダリアです。ごめんなさい。その質問に答えるには、三分じゃ足りなくて
{ cond("episode eg_luxor_main_valley_of_kings"):
    # speaker: heroine
    夢を見た王さまのお墓、王家の谷で探したんです。その日は、開いてなかったけど
    # speaker: eg_dalia
    それなら、続きはまだ、どこにもないってことですね
- else:
    # speaker: eg_dalia
    続きを想像するなら、王家の谷へ。夢を見た王の墓も、谷にあります
}
# speaker: eg_dalia
宿に、伝言を残してもいいですか。今度は、三分じゃない案内をしてみたいので
# speaker: narrator
{heroine_name}が宿の名前を言うと、ダリアはそれを手の甲に書きとめた。
# speaker: eg_dalia
# local_word: eg_cairo_word_yalla
ヤッラ、皆さん。バスへ
# speaker: narrator
団体はダリアの後について、階段を下りていった。腰の無線機が、また鳴っていた。
# speaker: narrator
人がいなくなると、見物の台は急に広くなった。
# speaker: narrator
二人は台の端の、石の壁の陰に腰を下ろした。日ざしが強い。壁に当てた背中だけが、ひんやりしている。
# speaker: heroine
王子さまも、こんなふうに眠ったのかな。狩りの途中で、この像の陰で
# speaker: heroine
# emotion: teasing
ちょっとだけ、目を閉じてもいい？ 寝ないから。たぶん
# speaker: narrator
そう言ったきり、彼女の返事は途切れた。こちらのまぶたも、いつのまにか重くなっていた。
# bgm: eg_ritual
# speaker: narrator
バスの音が遠くなる。人の声も遠くなる。風が砂を運ぶ音だけが、耳の近くに残った。
# speaker: narrator
石板は、柵の向こうの遠い所に立ったままだった。声だけが、すぐ近くでした。
# speaker: enemy
# cutin: name
問おう。三つだけ
# speaker: heroine
# emotion: surprised
……え？
# speaker: enemy
写真を撮って去る者は、多い。問いに答えていく者は、少ない
# speaker: enemy
北の海の向こうに、わたしと同じ名の者がいたという。旅人に、足の数を問うたそうだ
# speaker: enemy
それは、ギリシャの話だ。わたしは、ここのことだけを問う
# speaker: heroine
ここのこと……。この台地の？
# speaker: enemy
前脚の間の石の、話を

::: quiz eg_cairo_great_sphinx_dream_request
difficulty: easy
question: 昔、一人の王子が、真昼にわたしの影で眠った。わたしの前脚の間の石は言う。夢の中で神が王子のもとへ来て、王国を約束し、見返りに一つだけ頼みごとをした、と。その頼みごととは何か。
answer: 遠い南から金の冠を持ってきて、わたしの頭にのせること。
answer: わたしの体を、後ろのピラミッドより高くすること。
answer: 聖域に迫っていた砂を、取りのけること。
correct: 3
hint: 王国と引きかえにしては、小さな頼み。見物の台で、帽子を押さえたのはなぜだった？
right: 前脚の間の石（夢の碑文）で、王子の夢に現れた神は「わたしが身を置く聖域の砂が、わたしに迫っている。わたしの望むことをしに、こちらを向け」と語り、地上の王国を約束しました。王位と引き換えに、迫る砂を払ってほしいという頼みだと読まれています。
wrong: 冠でも、ピラミッドより高い体でもありません。石が語る神の頼みは、聖域に迫る砂のことでした。「わたしの望むことをしに、こちらを向け」。砂を払えば王国を与える、という頼みだと読まれています。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: enemy
    そうだ。砂だ
    # speaker: narrator
    風が強くなった。閉じたまぶたの上を、細かい砂が打っていく。
- else:
    # speaker: enemy
    前脚の間の石は言う。聖域の砂が迫っている、望みを叶えてほしい、と
    # speaker: narrator
    風が強くなった。閉じたまぶたの上を、細かい砂が打っていく。
}
# speaker: enemy
砂は、今日も来る
# speaker: heroine
王国をくれるのに、頼みごとは砂なんだ
# speaker: enemy
埋もれる者には、釣り合う
# speaker: narrator
声は、さっきより近かった。
# speaker: enemy
次を問う。わたしの前に立つ石の、昔を

::: quiz eg_cairo_great_sphinx_stele_reused
difficulty: medium
question: わたしの前に立つ石は、夢を語っている。だが、それよりずっと前、あの石には別の仕事があった。人はその下を歩き、石の裏には、かつて何かが回っていた穴がある。あの石は何だったか。
answer: 近くにあるカフラー王の神殿の、扉の上の石。
answer: ピラミッドで働く人たちが食事をした広間の、屋根の石。
answer: 道ばたに立ち、旅人に道を示した背の高い石。
correct: 1
hint: 裏の穴の中で回っていたのは、何だろう。人がその下をくぐった、という話と合わせて考える。
right: 石板の裏の、扉の軸を受ける穴が、カフラー王の葬祭殿の入口の敷居の穴と合います。もとはその神殿の入口のまぐさ石（扉の上に渡す石）でした。夢のお告げは、千年以上前の王の神殿の扉の石に彫られたのです。
wrong: 屋根の石でも、道しるべでもありません。裏の扉の軸受けの穴がカフラー王の葬祭殿の敷居の穴と合うので、その神殿の入口のまぐさ石（扉の上に渡す石）を使い回したものと分かりました。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: enemy
    そう。扉の上の石だった
    # speaker: heroine
    # emotion: surprised
    借りてきた石に、夢を書いたんだ
- else:
    # speaker: enemy
    扉の上の石だった。裏の穴が、古い王の神殿の敷居の穴と合う
    # speaker: heroine
    # emotion: surprised
    じゃあ、借りてきた石に、夢を書いたの？
}
# speaker: enemy
扉だったものに、夢を書いた
# speaker: enemy
人はわたしを、地平線のホルスと呼んだ時代がある。その時代の王が、あの石を選んだ
# speaker: heroine
そう呼ばれて、どう思ったの
# speaker: enemy
呼ばれた。それだけだ
# speaker: narrator
声は、もう耳のすぐそばにあった。砂の音が、その後ろで低く続いている。
# speaker: enemy
三つめだ。答えよ

::: quiz eg_cairo_great_sphinx_true_heir
difficulty: hard
question: 王子は眠った。王はそれを彫らせた。この話のすべての中で、一つだけ、誰にも確かめられないことがある。わたしにさえも。それは何か。
answer: わたしの前脚の間の石が、かつて神殿の一部だったかどうか。
answer: 王子が本当にその夢を見たかどうか。
answer: 今日も砂がわたしに吹きつけているかどうか。
correct: 2
hint: 穴を見れば分かること。風に当たれば分かること。そして、もう一つは――。
right: 石の昔は裏の軸受けの穴が語り、砂は今も台地を渡ってきます。けれど王子が本当にその夢を見たのかは、王になった本人が彫らせた言葉しか残っていません。兄たちがスフィンクスに供え物をする別の石板（今は失われた）では兄たちの名が丁寧に削られていて、そこから「兄たちを押しのけて王になり、夢で正しさを飾った」という説も生まれました。ただ、神が王を選ぶ話は第18王朝の王たちがよく使った型で、碑文を王位の正しさの証拠には使えず、簒奪の証拠とまでも言えません。確かなのは、王になった人がこの夢を彫らせた、ということだけです。
wrong: 石の出どころは裏の穴で分かり、砂は今も台地を渡ってきます。確かめようがないのは、王子が本当に夢を見たかどうか。残っているのは、王になった本人が彫らせた言葉だけです。兄たちの名が削られた別の石板から簒奪の説も出ましたが、神に選ばれる話は当時よくある型で、どちらとも言い切れません。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: enemy
    そうだ。誰にも分からない
- else:
    # speaker: enemy
    石の昔は、裏の穴が語る。砂は、今も来る。分からないのは、夢だけだ
}
# speaker: enemy
王子が、本当に夢を見たのか。見せたのが、わたしだったのか
# speaker: enemy
わたしにも、分からない
# speaker: heroine
# emotion: surprised
あなたにも？
# speaker: enemy
前脚の間の石の後半は、割れた。わたしが何を望んだのかも、そこに書いてあったのだろう
# speaker: heroine
# emotion: serious
あなたの望みは、何だったの
# speaker: enemy
# quiet: line
割れた。……続きは、わたしのものではない
# speaker: narrator
しばらく、風の音だけが続いた。
# speaker: enemy
おまえの望みは
# speaker: heroine
わたしの？
# speaker: heroine
# emotion: serious
……まだ、分からない
# speaker: enemy
おまえのは、まだ割れていない
# speaker: narrator
声が遠のいていく。砂の音も、それを追うように小さくなった。
# bgm: default
# speaker: narrator
目を開けると、壁の影が少し伸びていた。ダリアの団体のバスは、もう見えなかった。
# speaker: narrator
{heroine_name}の膝の上の絵はがきに、砂がうっすら積もっていた。彼女は指先で、それを払った。
# speaker: heroine
# emotion: surprised
ねえ。今、何か聞こえなかった？
* [「聞こえた」 # option: heard_it]
    # rel: trust +1
    # speaker: heroine
    ほんとに？ 何て……
    # speaker: narrator
    言いかけて、{heroine_name}は首を横に振った。
    # speaker: heroine
    # emotion: smile
    やっぱり、聞かない。答え合わせしたら、なくなっちゃいそうだから
* [「夢を見ていたみたい」 # option: was_dreaming]
    # rel: affection +1
    # speaker: heroine
    # emotion: teasing
    寝ちゃったの、わたしだけじゃなかったんだ
    # speaker: heroine
    わたしも、たぶん夢。なぞなぞを出されたの。三つも
    # speaker: heroine
    # emotion: smile
    寝言、言ってなかった？ 言ってたら、忘れてね
* [黙って石板を見る # option: look_at_stele]
    # rel: spark +1
    # speaker: narrator
    柵の向こうの石板は、さっきと同じ所に立っていた。後半は、割れたままだ。
    # speaker: narrator
    {heroine_name}も何も言わずに、同じ所を見た。肩が触れそうで、触れない距離のまま。
    # speaker: heroine
    割れたままの所、さっきより、ちょっとだけ近くに見える
-
# speaker: narrator
柵の向こうで、スフィンクスは、さっきと同じ顔をしていた。
# speaker: heroine
行こっか。でも、あの石、帰る前にもう一回ちゃんと見たい
-> END

// ───── 寄り道（本筋の後、+1）。台地の下の町のパピルスの店。設計 6章 eg_cairo_sphinx_papyrus。出典は scenes/catalog.json（文化 S52・S55）。
// シャイマーは店主に「古代と同じ紙」と言わされている。英語の3択のどれでも、一度絶えて1962年に作り直された紙だと分かる（言い方と、分かり方が違う）。
// 正誤はない。名前のカルトゥーシュ（eg_cairo_cartouche。エピローグで彼女が宿の部屋に飾る：単位1）を買うかは、その後の日本語の選択。
// 払えないときは、買う選択肢を出さずに話を閉じる（cond("money >= 400") で先に分ける）。値段 400 は【仮定】（設計 6章）。
=== eg_cairo_sphinx_papyrus ===
# scene: encounter
# title: 取り戻された紙
# at: visit cairo_great_sphinx
# priority: +1
# person: eg_shaimaa
# background: default_scene
# speaker: narrator
台地を下りた町の通りに、パピルスの店が何軒も並んでいた。
# speaker: narrator
一軒の店先で、若い女性が作業台に向かっている。緑の茎を、刃物で薄く切り分けていた。
# speaker: eg_shaimaa
# unnamed
いらっしゃい。見ていって。……古代と同じ紙です
# speaker: narrator
言い終わるとき、女性は一度だけ、店の奥をちらりと見た。
* [古代の紙と、同じなんですか。 # option: same_as_ancient]
    # rel: trust +1
    # speaker: narrator
    女性の手が止まった。刃物を置いて、声を落とす。
    # speaker: eg_shaimaa
    # cutin: name
    シャイマーです。……作り方は同じ。でも、ずっと続いてきたわけじゃないの
    # speaker: eg_shaimaa
    安い紙に押されて、エジプトでは一度、作る人がいなくなった。二百年以上前にね
    # speaker: eg_shaimaa
    それを1962年に、ハッサン・ラガブっていう技師が作り直したの。フランスに渡っていた株を使って
    # speaker: eg_shaimaa
    だから、これはね、取り戻された紙なの
    # speaker: heroine
    # emotion: surprised
    取り戻された……。受け継がれた、じゃなくて
    # speaker: eg_shaimaa
    そう。わたしは、そっちのほうが好き。……店主には、内緒ね
* [作り方を見せてもらえますか。 # option: show_us]
    # rel: affection +1
    # speaker: eg_shaimaa
    # cutin: name
    もちろん。シャイマーです。ほら、手を出して
    # speaker: narrator
    薄く切った芯を縦に並べ、その上に、横向きにもう一層。
    # speaker: narrator
    シャイマーは{heroine_name}の手を取って、重ねた芯の上を、軽く叩かせた。
    # speaker: eg_shaimaa
    湿っているうちに叩くと、一枚になるの。あとは押して、乾かして、磨くだけ
    # speaker: heroine
    # emotion: happy
    わ、本当に一枚になってく。……これ、ずっとこうやって作ってきたんですか
    # speaker: narrator
    シャイマーの手が止まった。声が、少し低くなる。
    # speaker: eg_shaimaa
    ずっと、じゃないの。エジプトでは一度、作る人がいなくなった。1962年に、一人の技師が作り直したの
    # speaker: eg_shaimaa
    だから、これは取り戻された紙。……店主には、古代と同じって言えって言われてるけど
* [見ているだけにします。 # option: just_watch]
    # speaker: narrator
    女性は肩の力を抜いて、作業に戻った。売り込みの言葉は、もう出てこなかった。
    # speaker: narrator
    しばらくして、店の奥から男の声がした。
    # speaker: eg_cairo_papyrus_owner
    シャイマー！ 古代と同じ紙だと、ちゃんと言ったか
    # speaker: eg_shaimaa
    # cutin: name
    言ったよ！ ……さっき、一回
    # speaker: heroine
    # emotion: teasing
    一回は、言ってましたね
    # speaker: eg_shaimaa
    一回でいいの。本当のことは、見ててくれる人にだけ言うことにしてる
    # speaker: eg_shaimaa
    これはね、一度なくなって、1962年に取り戻された紙。……見ててくれた、お礼
-
# speaker: eg_shaimaa
名前、書いていかない？ カルトゥーシュ。王さまの名前を囲む輪
# speaker: eg_shaimaa
悪いものから名前を守る輪だった、って言われてる
# speaker: eg_shaimaa
カルトゥーシュって呼んだのは、フランスの兵隊。鉄砲の弾の紙の包みに、形が似てたからって
# speaker: heroine
# emotion: surprised
守りの輪なのに、弾の包みの名前……。ちょっと、ひどくない？
# speaker: eg_shaimaa
ひどいでしょ。でも、その名前のまま、世界中に通じちゃった
{ cond("money >= 400"):
    -> offer
- else:
    -> short
}

= offer
# speaker: heroine
# emotion: smile
名前を、守ってもらう輪か。……ちょっと、いいね
* [「二人分、お願いしよう」 # option: buy_cartouche]
    # money: -400
    # item: eg_cairo_cartouche
    -> written
* [「どうしたい？」と彼女に聞く # option: ask_her_cartouche]
    # money: -400
    # item: eg_cairo_cartouche
    # rel: trust +1
    # speaker: heroine
    # emotion: shy
    わたし？ ……書いてもらいたい。頼むのは、わたしからね
    # speaker: heroine
    シャイマーさん。二人の名前、一つずつ、お願いします
    -> written
* [「今日は、見せてもらうだけにしよう」 # option: no_cartouche]
    # speaker: heroine
    うん。いい話、聞けたしね
    -> farewell

= written
# speaker: narrator
# item_show: eg_cairo_cartouche
シャイマーは乾いた一枚に、細い筆で字を二つ置いた。片方に{player_name}、もう片方に{heroine_name}。
# speaker: eg_shaimaa
音を一つずつ、絵の字に置きかえただけ。日本の名前は初めて。……読める人が見たら、笑うかもね
# speaker: heroine
# emotion: happy
ふふ。読めないのに、ちゃんと自分の名前に見える
# speaker: eg_shaimaa
輪は、自分で描くといい。守ってほしい名前を、囲むの
# speaker: narrator
{heroine_name}がシャイマーから筆を借りて、{player_name}の名前のまわりに、先に輪を描いた。
# speaker: narrator
迷いのない、ひと筆だった。
# speaker: heroine
# emotion: teasing
次はそっちの番。わたしの名前、はみ出さないようにね
-> eg_cairo_sphinx_papyrus_ring ->
# speaker: eg_shaimaa
輪は、ちゃんと守るから。……乾くまで、折らないでね
-> END

= short
# speaker: heroine
# emotion: smile
書いてもらうのも、いいね。……でも今日は、見せてもらえただけで十分
-> farewell

= farewell
# speaker: eg_shaimaa
また台地に来たら、寄って。手が止まってたら、本気の話をしてあげる
-> END

// ───── パピルスの店の、名前の輪（2026-11-30）。ミニゲーム「名前の輪」（# minigame: cartouche_ring）。
// シャイマーが細い筆を渡し、彼女が先に主人公の名前の輪を描く。次に主人公が、彼女の名前の輪を描く（紙の上の板に彼女の名前が書いてある）。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、輪が描かれて乾くのを待つ流れへ戻る（変わるのは数行だけ）。おまかせは closed_ring。
=== eg_cairo_sphinx_papyrus_ring ===
# speaker: eg_shaimaa
筆は細いから、力を入れないで。広げたいほうへ、すっとなぞって
# speaker: narrator
# minigame: cartouche_ring auto closed_ring
{heroine_name}の名前は、輪のないまま、乾いた紙の真ん中で待っている。
* [輪：名前のまわりに、余白をあけて輪が閉じた # option: closed_ring]
    # speaker: narrator
    名前の四つの角が、輪の中にゆったり収まった。シャイマーが、筆の先で輪の端を少しだけ揃える。
    # speaker: heroine
    # emotion: happy
    ……名前が、囲まれてるだけなのに、ちょっと守られてる気がする
* [輪：名前に輪がくっついて閉じた # option: wobbly_ring]
    # speaker: narrator
    輪は閉じた。ただ、名前の端が、輪の線にぎゅっと寄っている。
    # speaker: eg_shaimaa
    狭い輪も、守りは守り。名前のほうが、少し窮屈なだけ
    # speaker: heroine
    # emotion: smile
    窮屈でも、守られてるなら、いいかな
* [輪：名前が輪からはみ出した # option: open_ring]
    # speaker: narrator
    名前の端が、輪の外に出てしまった。シャイマーは笑って、筆の先でもうひと筆、輪を足した。
    # speaker: eg_shaimaa
    最初はみんなそう。足りなければ、足せばいいの
    # speaker: heroine
    # emotion: smile
    足してもらえてよかった。名前だけ置いていかれるところだった
-
->->
