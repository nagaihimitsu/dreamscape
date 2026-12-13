INCLUDE modules.ink
-> DONE

// ギザの台地のふもとの町、ナズレット・エル＝サンマンの場所のファイル（SCENE_PLAN 6章・7章、DESIGN 6章「エピローグ」・9章）。
// 町は実在。パン屋（看板「目の舟の、パン」、創業2011年）とサイードは架空。
// ここに置くのは、エピローグの前の推理クイズC「金は、どこへ行ったのか」（# at: scene eg_cairo_epilogue、-1）と、その観光地の記録と資料。
// 観光地の記録は地図の出来事を持たない（北行きのホームの luxor_station と同じ形）。画像は、町の上に立つピラミッドの写真を借りる
// （パン屋の背景の絵は、段4の依頼書で頼む）。
// 資料は、旅のあちこちの会話で手に入る（どれも # on_done: clue）：
//   パンの印（宿のパン1）・工房の看板（コプト地区の差しこみ）・サイードの手の傷（宿のパン3）・パン屋の看板（大スフィンクスの差しこみ）・
//   工房の注文帳（北行きのホームの推理クイズB）・手紙の三度目の読み（宿の夜）・書き付け（ギザのフィナーレの後）。
// 推理の資料（caseClueIds）は、はじめの5つ。正しい組は、注文帳の年（2011年、上り1の船体を弟子が縫い直した）と、パン屋の看板の創業の年（2011年）。
// 書き付けと三度目の読みは、資料に入れない（5つまで）。どちらも、Cの前に答えの向きを指すので、手がかり帳で読めれば足りる。

::: observation cairo_nazlet_el_samman
name: ナズレット・エル＝サンマン
description: ギザの台地のふもとの町。大スフィンクスの入口の向かいから、家と店と路地が続く。平らな屋根の上に、ピラミッドが近く見える。
image_asset: eg_img_cairo_giza_pyramids
clues: eg_clue_cairo_bread_mark eg_clue_cairo_workshop_mark eg_clue_cairo_said_scar eg_clue_cairo_bakery_sign eg_clue_cairo_workshop_ledger eg_clue_cairo_third_reading eg_clue_cairo_receipt
:::

::: clue eg_clue_cairo_bread_mark
observation: cairo_nazlet_el_samman
kind: document
title: 毎朝のパンの印
description: カイロの宿に毎朝届く、平たく丸いパン（アエーシ）の焼き印。細い線で描いた舟の舳先と、目が一つ。白い帆の舟の舳先の目と、同じ形。
:::

::: clue eg_clue_cairo_workshop_mark
observation: cairo_nazlet_el_samman
kind: document
title: 閉じた工房の看板
description: オールド・カイロの路地の、ナビーラの舟の模型の工房。字は日に焼けて読めないが、端の絵だけが残る。舟の舳先と、目が一つ。ハーゼム「じいちゃんの印だよ。十二艘の舳先にも、全部描いてある」。
:::

::: clue eg_clue_cairo_said_scar
observation: cairo_nazlet_el_samman
kind: document
title: サイードの手の傷
description: パンを届けに来るサイードの、親指の付け根から手首へ走る、白い古い傷。「昔のだ」「パンを焼いてて？」「いや。……木を削っていた」。
:::

::: clue eg_clue_cairo_bakery_sign
observation: cairo_nazlet_el_samman
kind: document
title: ふもとの町のパン屋の看板
description: 大スフィンクスの入口の向かいの町の、角のパン屋。看板の字は、携帯の訳で「目の舟の、パン」。端に、舟の舳先と目の印。その下に、創業、2011年。
:::

::: clue eg_clue_cairo_workshop_ledger
observation: cairo_nazlet_el_samman
kind: document
title: 工房の注文帳の一行
description: ナビーラの工房の、四十年ぶんの注文帳。北行きの夜のホームで、ハーゼムが開いた頁を、彼女が写真に撮った。「2011年。上り1、船体の修理。縫い直し。弟子」。
:::

::: clue eg_clue_cairo_third_reading
observation: cairo_nazlet_el_samman
kind: document
title: 手紙の三度目の読み
description: 竜骨の写しの「フルン（窯）」と、なぞなぞの「毎朝」の字の形から読めた、ナビーラの手紙の真ん中の行。「舟の腹から出た金は／毎朝／窯の腹から」。入っている、ではなく、出た、と書いてある。
:::

::: clue eg_clue_cairo_receipt
observation: cairo_nazlet_el_samman
kind: document
title: 上り1の腹の書き付け
description: 白い帆の舟の、縫いつけた腹の板の下に、四つにたたんで入っていた紙。「確かに預かりました。毎朝、お返しします」。署名の代わりに、舟の舳先と目の絵。日付はない。
:::

// ───── 推理クイズC（証拠連結）。エピローグの前（# at: scene eg_cairo_epilogue、-1）。ギザのフィナーレの次の朝、夜明け前。
// 相手はサラーハ。クイズを出す理由：取り立ての前に、相手の商いを知る（彼の帳面の決まり）。パン屋の商いなので、パンのことから問う。
// 第1問・第2問の後に、主張（「預かった人が、金を持っている。返済に充てていただく」）と、資料2枚をつなぐ推理。第3問は舳先の目。
// サイードは、おかみさんとの約束（孫が自分で働き出すまで黙っている）を守って、推理が当たるまで話さない。当たった後に、自分で言う。
// 推理が外れたときのサラーハの返しは、どの組でも通る言い方にした（「まだ金の形で、どこかにある、という話と変わらない」）。
// 問題の小話の出典は cairo.data.json の sources（調べ：authoring/research/egypt-remake-quizzes-20261207 の C3・C1・C5）。
// C5 は「エジプトの舟の模型にも目は描かれた」と「地中海の目がそこから来たかは決まっていない」を分けて書く（確かでないことを確かと言わない）。
// 店の中の様子・三度ふるう粉・サラーハの「パンの代金は取り立てない」決まりは、場面のための【仮定】。
=== eg_cairo_special_c_bakery ===
# scene
# title: 金は、どこへ行ったのか
# at: scene eg_cairo_epilogue
# priority: -1
# person: eg_salah
# person: eg_said_baker
# person: eg_hazem
# person: eg_rashid
# background: eg_bg_cairo_giza_pyramids
# tint: off
# speaker: narrator
夜明け前のナズレット・エル＝サンマンは、まだ青かった。路地の屋根の向こうに、ピラミッドの影が、黒く大きく立っている。
# speaker: narrator
角のパン屋の鉄の戸が、半分だけ上がっていた。中から、火のはぜる音と、焼ける麦の匂い。
{ cond("seen eg_cairo_sphinx_bakery_sign"):
    # speaker: narrator
    看板の端の、舳先の目。スフィンクスの帰りに、{heroine_name}が写真に撮った店だった。
- else:
    # speaker: narrator
    看板の端に、舳先の目が描いてあった。
}
# speaker: narrator
# photo: eg_album_c573 # photo_caption: 窯の前の長い木のへら
奥の窯の前で、サイードが、長い木のへらでパンを出し入れしていた。こちらを見ても、手は止めない。
# speaker: narrator
# photo: eg_album_c574 # photo_caption: 三時に出た人と、三時に寝ようとしてた人
戸の外には、もう人が来ていた。帳面を抱えたサラーハ。その後ろに、眠そうなハーゼムと、杖をついたラシード。
# speaker: eg_rashid
歩いてきた。三時に出た
# speaker: eg_hazem
ぼくは、三時に寝ようとしてた
# speaker: eg_salah
# introduce: eg_salah
おはようございます。サラーハです。……改めまして
# speaker: eg_salah
ハーゼム様の借りの約束は、今月の末まで。帳面には、そう書いてあります
# speaker: eg_salah
舟の腹から出た紙には、「確かに預かりました」とありました
# speaker: eg_salah
預かった、と書いた方がいる。ならば、預けたものは、その方のところにある
# speaker: narrator
サラーハは、窯の前の背中を見た。サイードは、へらを動かし続けている。
# speaker: eg_hazem
サイードさん。……じいちゃんの舟の金、あんたが持ってるのか
# speaker: narrator
# photo: eg_album_c575 # photo_caption: 約束してる人の、背中
返事はなかった。窯の口で、パンが一枚ふくらんで、へらの上に乗った。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_c_bakery_001
……サイードさんは、言わないんだと思う。誰かと約束してる人の、背中
# speaker: eg_salah
では、話の分かる方に、うかがいましょう。わたしは、取り立ての前に、相手の商いを知ることにしています
# speaker: eg_salah
ここは、パン屋の商いです。パンのことから

::: quiz eg_cairo_bakery_sand_teeth
difficulty: medium
question: 「古いパンのことから、うかがいます」と帳面の男は言います。古代エジプトの人々は、年を取ると歯がひどくすり減り、膿むことが多くありました。毎日のパンの、何が歯を傷めたと考えられているでしょう？
answer: パンに混ざった、砂や小さな石の粒。
answer: パンに練りこんだ、蜂蜜とナツメヤシの甘さ。
answer: パンと一緒に飲んだビールの、強い酸。
correct: 1
hint: 粉は、石の臼でひいた。窓の外は、砂漠。
right: 石臼で粉をひくとき、また砂漠の風で、粉に砂や小さな石の粒が混ざりました。毎日それを噛むうちに歯がすり減り、膿むことが多かったと考えられています。アメリカのメンフィス大学のエジプト美術考古学研究所には、4000年ほど前の三角形のパンが残っていて、その説明は、古代エジプトで歯を失った原因は虫歯ではなかった、と書いています。
wrong: 甘さやビールの酸ではありません。石臼でひいた粉に、砂や小さな石の粒が混ざり、それを毎日噛むうちに歯がすり減って、膿むことが多かったと考えられています。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_salah
    砂です。パンは、四千年、人の歯を削ってきた
- else:
    # speaker: eg_salah
    甘さでも、酸でもありません。砂です。石の臼と、砂漠の風
}
# speaker: narrator
# photo: eg_album_c576 # photo_caption: 灯りの中に舞う粉
窯の前で、サイードが、ふるいを一度だけ揺らした。粉が、灯りの中に白く舞った。
# speaker: eg_said_baker
うちの粉は、三度ふるう
# speaker: heroine
# emotion: smile
# voice: eg_cairo_special_c_bakery_002
だから、毎朝のパン、じゃりってしないんだ
# speaker: eg_rashid
四千年かけて、ふるい方を覚えたわけだ
# speaker: eg_salah
次は、今のパンのことを

::: quiz eg_cairo_bakery_bread_riots
difficulty: medium
question: 「パンの値段は、帳面の上では、ほかのどの数字より重い」と帳面の男は言います。1977年1月、エジプトの大統領が、パンなどの値段を下げていた補助金を減らすと決めました。その後、何が起きたでしょう？
answer: 人々は黙って受け入れ、パンは高いままになった。
answer: パン屋が一斉に店を閉めたが、大統領は決定を変えなかった。
answer: 各地で人々が抗議に立ち、大統領は決定を取り消した。
correct: 3
hint: パンの値段は、暮らしの値段。黙っていられた人は、どのくらいいただろう？
right: 1977年1月18日と19日、エジプト各地で人々が抗議に立ちました。人々はそれを「パンの蜂起」と呼び、サダト大統領は「泥棒どもの蜂起」と呼びました。19日、大統領は補助金を減らす決定を取り消すと発表しましたが、それまでに、およそ80人が亡くなったとされます。パンの値段は、国と人々との約束のように扱われてきた、と言われます。
wrong: 人々は黙らず、店が閉まって終わったのでもありません。18日と19日、各地で人々が抗議に立ち、19日に大統領は決定を取り消しました。人々はそれを「パンの蜂起」と呼びました。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_salah
    取り消しました。二日で
- else:
    # speaker: eg_salah
    人々は、黙りませんでした。大統領は、二日で取り消した
}
# speaker: eg_salah
パンの値段は、国より重い。……わたしの帳面でも、パンの代金だけは、取り立てたことがありません
# speaker: eg_hazem
# reaction: heroine,surprised,question
え。そうなの
# speaker: eg_salah
決まりです。わたしの
# speaker: narrator
サラーハは帳面をめくった。それから、窯の前の背中に、もう一度向き直った。
# speaker: eg_salah
ですが、金は、別です
-> eg_cairo_special_c_bakery_claim ->
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_c_bakery_003
……その金が、まだ金の形をしてるなら、ですよね
# speaker: eg_salah
と、おっしゃいますと
# speaker: heroine
# voice: eg_cairo_special_c_bakery_004
手がかり帳、見せて。……つながる気がするの
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_giza_pyramids
    # speaker: eg_salah
    それでは、金がまだ金の形で、どこかにある、という話と変わりません
    # speaker: heroine
    # voice: eg_cairo_special_c_bakery_005
    どこに、じゃなくて……いつ、の話かも。金が舟を出た年と、何かが始まった年
    -> stop
}
# background: eg_bg_cairo_giza_pyramids
# speaker: narrator
# photo: eg_album_c577 # photo_caption: 二〇一一年と、二〇一一年
{heroine_name}は、二枚を並べた。
# speaker: heroine
# voice: eg_cairo_special_c_bakery_006
工房の注文帳。二〇一一年、上り1の船体を、弟子が縫い直した
# speaker: heroine
# voice: eg_cairo_special_c_bakery_007
この店の看板。創業、二〇一一年
# speaker: narrator
サラーハのペンが、帳面の上で止まった。
# speaker: heroine
# voice: eg_cairo_special_c_bakery_008
十五年前に、弟子が上り1の腹を開けた。同じ年に、この窯ができた。舟と同じ目の印の、パン屋さん
# speaker: heroine
# voice: eg_cairo_special_c_bakery_009
舟の腹から出た金は、毎朝、窯の腹から。……手紙に書いてあったとおりなの
# speaker: heroine
# voice: eg_cairo_special_c_bakery_010
金は、どこかに隠してあるんじゃない。……この窯になったんだよ
# speaker: narrator
窯の中で、火がはぜた。
# speaker: narrator
# photo: eg_album_c578 # photo_caption: へらを窯の縁に立てかけて
サイードの手が、初めて止まった。へらを窯の縁に立てかけて、こちらを振り向く。
# speaker: eg_said_baker
……おかみさんとの約束だった。孫が、自分で働き出すまで、黙っていろと
# speaker: eg_said_baker
十五年前、上り1の腹を縫い直していて、板の裏の金の腕輪を見つけた。おかみさんに、返した
# speaker: eg_said_baker
おかみさんは、受け取らなかった。遊び好きの孫に残すより、窯にしろ、と言った。条件は一つ。……毎朝、焼くこと
# speaker: narrator
# photo: eg_album_c579 # photo_caption: 開けて、閉じた口
ハーゼムは、何か言おうとして、口を開けた。何も出てこなかった。開けたまま、閉じた。
# speaker: eg_rashid
……ナビーラらしい。値引きはしないが、使い道には、うるさい
# speaker: eg_salah
帳面を、書き直さなければなりませんね
# speaker: eg_salah
最後に、一つだけ。……舳先の目のことを、うかがっても

::: quiz eg_cairo_bakery_boat_eyes
difficulty: hard
question: 「舳先の目のことを、うかがいます」と帳面の男は言います。地中海の国々では、今も漁船の舳先に目を描くことがあります。古代エジプトの舟の目について、分かっていることはどれでしょう？
answer: エジプトの舟に目は描かれなかった。目は、地中海だけの習わし。
answer: エジプトの舟の模型にも目が描かれた。地中海の目がそこから来たのかは、決まっていない。
answer: エジプトの舟の目が地中海へ伝わったことは、はっきり証明されている。
correct: 2
hint: 「描かれた」ことと「伝わった」ことは、別の話。確かな物が残っているのは、どちら？
right: 古代エジプトの舟の模型には、目が描かれたものがあります。ロードアイランド・スクール・オブ・デザイン美術館の、4000年ほど前の葬送の舟の模型では、船体に描いたウジャトの目は、あの世への危ない旅で舟を導くためのものだったと説明されています。地中海の舳先の目がエジプトから来た「かもしれない」と書く人はいますが、決まってはいません。目の印は、あちこちで別々に生まれたのかもしれません。
wrong: 目がなかったのでも、伝わったと証明されたのでもありません。エジプトの舟の模型にも目は描かれましたが、地中海の目がそこから来たのかは、「かもしれない」にとどまっています。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_salah
    描かれた。……伝わったかどうかは、分からない
- else:
    # speaker: eg_salah
    描かれたことは、確かです。伝わったかどうかは、分からない
}
# speaker: eg_said_baker
師匠は、どの舟にも目を描いた。道を間違えないように、と
# speaker: eg_said_baker
だから、パンにも押す。窯から、口まで
{ cond("seen eg_cairo_bread_4"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_special_c_bakery_011
    パンにも道がある、って。……あれ、冗談じゃなかったんだ
}
{
- quiz_score == 3:
    # speaker: eg_salah
    三つとも。……帳面に、そう書いておきます
- quiz_score == 2:
    # speaker: eg_salah
    二つ。取り立ての前に知るには、十分な数です
- else:
    # speaker: eg_salah
    数は、少ないです。……それでも、金の行き先は、あなたが言い当てた
}
# speaker: narrator
# photo: eg_album_c580 # photo_caption: 窯の口から
窯の口から、焼きたての一枚が出てきた。表に、舳先の目。
# speaker: narrator
# photo: eg_album_c581 # photo_caption: 閉じた帳面、しまわないペン
サラーハは帳面を閉じた。けれど、ペンは、まだしまわなかった。
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_bakery_claim ===
# background: eg_bg_cairo_giza_pyramids
# speaker: eg_salah
預かった、と書いた方がいる。ならば、預けた金は、その方のところにある
# speaker: eg_salah
ハーゼム様の返済に、充てていただきます。金は、どこかに、必ずあるはずです
->->
