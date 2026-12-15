INCLUDE modules.ink
-> DONE

// ギザの台地のふもとの町、ナズレット・エル＝サンマンの場所のファイル（SCENE_PLAN 6章・7章、DESIGN 6章「エピローグ」・9章）。
// 町は実在。パン屋（看板「目の舟の、パン」、創業2011年）とサイードは架空。
// ここに置くのは、エピローグの前の推理クイズC「金は、どこへ行ったのか」（# at: scene eg_cairo_epilogue、-1）と、その観光地の記録と資料。
// 2026-12-14に場面を一から書き直した（資料と推理の正しい組、サイードの打ち明けの中身は、エピローグが受けるので変えていない）。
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
// 2026-12-14に一から書き直した（案Bの書く順の17番目）。
// 筋：サラーハは、看板を覚えていたのではなく、この店の開店の朝からの常連だった（毎朝、一枚目を買う）。
// サイードは、おかみさんとの約束（孫が自分で働き出すまで黙っている）を守って、金のことは話さない。「パンのことなら、話す」と、パンの問いだけを出す。
//   第1問：近くの砂の下のピラミッドの町で、四千五百年前のパンはどう焼いたか（土の型に詰めて燠火の中へ）。
//   第2問：古代の人の歯を削ったもの（石臼から削れた石の粒）。だから粉を三度ふるう。
// そのあと、サラーハの主張と、資料2枚をつなぐ推理（注文帳の2011年と、看板の創業2011年）。当たってから、サイードが自分で言う。
//   第3問：舳先とパンの目の名「ウジャト」（欠けのない目）。セトにえぐられ、トトが組み直し、ハトホルがガゼルの乳で満たした目。
//   ホルスはその目を父オシリスにささげたので、ささげ物はみな「ホルスの目」とされた。目のかけらが分数だという説（1911年）と、その疑い（2002年）。
// 推理が外れたときのサラーハの返しは、どの組でも通る言い方にした。
// 小話の出典は cairo.data.json（クイズは sources、会話は scenes/catalog.json のこの場面の sources）。
// 店の中の様子・三度ふるう粉・サラーハが開店の朝からの常連であることは、場面のための【仮定】。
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
次の朝。
# speaker: narrator
夜明け前のナズレット・エル＝サンマンは、まだ青かった。平たい屋根の向こうに、ピラミッドの影が、黒く、近く立っている。
# speaker: narrator
路地の角で、鉄の戸が半分だけ上がっていた。中から、火のはぜる音と、焼ける麦の匂い。
{ cond("seen eg_cairo_sphinx_bakery_sign"):
    # speaker: narrator
    看板の端の、舳先の目。スフィンクスの帰りに、{heroine_name}が写真に撮った店だった。
- else:
    # speaker: narrator
    看板の端に、舳先の目が描いてあった。
}
# speaker: eg_rashid
三時に出た。……タクシーは、高い
# speaker: eg_hazem
ぼくは、三時に寝ようとしてた
# speaker: heroine
# emotion: smile
同じ三時なのに、ずいぶん違う三時
# speaker: narrator
戸をくぐると、奥の窯の前で、サイードが長い木のへらを出し入れしていた。こちらを見ても、手は止めない。
# speaker: narrator
窯の手前の丸椅子に、先客がいた。膝に、分厚い帳面。手に、湯気の立つ紅茶のコップ。
# speaker: eg_salah
# introduce: eg_salah
おはようございます。サラーハです。……改めまして
# speaker: eg_hazem
# reaction: heroine,surprised,question
……なんで、もう中にいるんだよ
# speaker: eg_salah
一枚目を待っております。毎朝、ここの一枚目を買うことにしていますので
# speaker: eg_rashid
取り立てる者は、町じゅうの看板を覚えている……のではなかったのか
# speaker: eg_salah
看板は、存じません。味を、存じております
# speaker: eg_salah
舟の印だということは、昨日の紙で、初めて知りました
# speaker: narrator
サイードは、背中を向けたまま、窯の口にパンを一枚差しこんだ。常連にも、何も言わない。
# speaker: eg_hazem
サイードさん。……じいちゃんの舟の金、あんたが預かってるのか
# speaker: narrator
返事はなかった。窯の口で、パンが一枚ふくらんで、へらの上に乗った。
# speaker: eg_hazem
なあ
# speaker: eg_said_baker
……パンのことなら、話す
# speaker: eg_hazem
パンのことなんか、聞いてない
# speaker: heroine
# emotion: serious
ハーゼムさん。……たぶん、誰かと約束してる人の、言い方だよ
# speaker: heroine
話せることだけは、話してくれるって。……じゃあ、パンのこと、聞かせてください
# speaker: narrator
へらが、また窯の口に入った。それから、背中のまま、声だけがした。
# speaker: eg_said_baker
きのう話した、造った者たちの町。あそこにも、パン屋があった
# speaker: heroine
# emotion: surprised
あの、砂の下の町？
# speaker: eg_rashid
ピラミッドを造った者たちの町だ。砂の下から掘り出された。土地の者は、ヘイト・エル＝グラーブと呼ぶ。「鴉の壁」
# speaker: eg_rashid
町の端に、長さ二百メートル、高さ十メートルの石の壁が残っていてな
# speaker: eg_rashid
その内側に、細長い建物が何本も並んで、その東に、パン焼き場が続いていた
# speaker: eg_rashid
小さな台所を、何十も横に並べたような焼き場だ。まわりから、粉をひく石臼が、山ほど出た
# speaker: eg_said_baker
同業だ
# speaker: eg_said_baker
……どうやって焼いたと思う

::: quiz eg_cairo_bakery_pot_bread
difficulty: easy
question: 「どうやって焼いたと思う」とサイードは言います。ピラミッドが造られた古王国の時代、パンはどうやって焼かれたでしょう？
answer: 土で作った重い型に生地を詰めて、燠火の中に置いた。
answer: 筒の形の窯の内側の壁に、生地をたたきつけて貼った。
answer: 熱した鉄の板の上に、薄くのばした生地を広げた。
correct: 1
hint: 四千五百年前の焼き場に、いくらでもあったのは、土と火。
right: 古王国の時代には、土で作った重い型に生地を詰め、燠火の中に置いて焼きました。中王国の時代には、四角い炉の上で背の高い円錐の型を使い、筒の形の大きな土の窯の内側の壁に生地を貼りつけて焼く方法は、新王国の時代に現れます。ピラミッドを造った人たちの町の跡では、小さな台所を並べたようなパン焼き場が続き、そのまわりから、粉をひく石臼がたくさん見つかっています。
wrong: 窯の壁に生地を貼る焼き方は、ずっと後の新王国の時代のものです。鉄の板の上で焼いたのでもありません。古王国の時代には、土で作った重い型に生地を詰めて、燠火の中に置いて焼きました。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    そうだ。型ごと、火に埋めた
- else:
    # speaker: eg_said_baker
    壁に貼るのは、ずっと後だ。……昔は、型ごと、火に埋めた
}
# speaker: eg_said_baker
焼き方は、変わる。……朝が来るのは、変わらない
# speaker: narrator
サイードが、焼けたばかりの一枚の端をちぎって、{heroine_name}に差し出した。言葉は、なかった。
# speaker: heroine
# emotion: smile
……あつっ。……おいしい。宿で毎朝食べてたのと、同じ味
# speaker: eg_said_baker
おれが届けていた
# speaker: heroine
# emotion: smile
……そうでした
# speaker: eg_said_baker
砂の下の町の者は、パンで、歯をなくした
# speaker: heroine
# emotion: surprised
パンで？

::: quiz eg_cairo_bakery_sand_teeth
difficulty: medium
question: 「砂の下の町の者は、パンで歯をなくした」とサイードは言います。古代エジプトの人の歯は、年を取るとひどくすり減り、膿むことが多くありました。毎日のパンの何が、歯を削ったと考えられているでしょう？
answer: 粉をひく石臼から削れて、粉に混ざった石の粒。
answer: パンを甘くした、はちみつとナツメヤシ。
answer: 焼きすぎて固くなった、パンの皮。
correct: 1
hint: 砂の下のパン焼き場のまわりから、山ほど出た物は？
right: 粉は、平たい石の上で、もう一つの石を前後に動かしてひきました。臼の石が少しずつ削れて粉に混ざり、砂や小さな石の粒も入りました。それを毎日噛むうちに歯がすり減り、膿むことが多かったと考えられています。アメリカのメンフィス大学の研究所に残る4000年ほど前のパンの説明は、古代エジプトで歯を失った原因は虫歯ではなかった、と書いています。
wrong: 甘さでも、固い皮でもありません。石の臼でひいた粉に、臼から削れた石の粒や砂が混ざり、それを毎日噛むうちに歯がすり減ったと考えられています。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    石だ。粉の中の、石
- else:
    # speaker: eg_said_baker
    石だ。臼から削れて、粉に入る
}
# speaker: narrator
サイードは、ふるいを一度だけ揺らした。粉が、灯りの中に白く舞った。
# speaker: eg_said_baker
だから、うちの粉は、三度ふるう
# speaker: heroine
# emotion: smile
四千五百年ぶんの、歯の敵討ちだ
# speaker: eg_rashid
三度か。……ナビーラの工房でも、縄を三度、締め直していた
# speaker: narrator
ふるいが、一瞬だけ止まった。それから、また揺れはじめた。
# speaker: eg_salah
パンのお話は、よく分かりました。……では、わたしの番を
# speaker: narrator
サラーハは紅茶のコップを置き、帳面を開いた。
-> eg_cairo_special_c_bakery_claim ->
# speaker: eg_hazem
……サイードさん。ほんとに、あんたなのか
# speaker: narrator
サイードは答えない。へらが、窯の口を出入りする。
# speaker: heroine
# emotion: serious
……その金が、今も金の形をしてるなら、サラーハさんの言うとおりだと思う
# speaker: eg_salah
と、おっしゃいますと
# speaker: heroine
手がかり帳、見せて。……つながる気がするの
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_giza_pyramids
    # speaker: eg_salah
    それでは、金が、まだ金の形でどこかにある、という話と変わりません
    # speaker: heroine
    どこに、じゃなくて……いつ、の話かも。金が舟を出た年と、何かが始まった年
    -> stop
}
# background: eg_bg_cairo_giza_pyramids
# speaker: narrator
{heroine_name}は、二枚を並べた。
# speaker: heroine
工房の注文帳。二〇一一年、上り1の船体を、弟子が縫い直した
# speaker: heroine
この店の看板。創業、二〇一一年
# speaker: narrator
サラーハのペンが、帳面の上で止まった。
# speaker: heroine
十五年前に、弟子が上り1の腹を開けた。同じ年に、この窯ができた。舟と同じ目の印の、パン屋さん
# speaker: heroine
サラーハさん。この店の一枚目を買いはじめたのは、いつから？
# speaker: eg_salah
……開店の朝から、です
# speaker: heroine
舟の腹から出た金は、毎朝、窯の腹から。……手紙に書いてあったとおり
# speaker: heroine
金は、どこかに隠してあるんじゃない。……この窯になったんだよ
# speaker: narrator
窯の中で、火がはぜた。
# speaker: narrator
サイードの手が、初めて止まった。へらを窯の縁に立てかけて、こちらを振り向く。
# speaker: eg_said_baker
……おかみさんとの約束だった。孫が、自分で働き出すまで、黙っていろと
# speaker: eg_said_baker
十五年前、上り1の腹を縫い直していて、板の裏の金の腕輪を見つけた。おかみさんに、返した
# speaker: eg_said_baker
おかみさんは、受け取らなかった。遊び好きの孫に残すより、窯にしろ、と言った。条件は一つ。……毎朝、焼くこと
# speaker: narrator
ハーゼムは、何か言おうとして、口を開けた。何も出てこなかった。開けたまま、閉じた。
# speaker: eg_rashid
……ナビーラらしい。値引きはしないが、使い道には、うるさい
# speaker: eg_hazem
……じゃあ、サラーハ。あんた、十五年、毎朝、ばあちゃんの金を食べてたのか
# speaker: eg_salah
代金は、毎朝、払っております
# speaker: eg_salah
……ですが、帳面は、書き直さなければなりませんね
# speaker: heroine
サイードさん。もう一つだけ。……どうして、パンにも目を押すの
# speaker: narrator
サイードは、火の中から焼き印の鉄を上げた。先に、舳先と、目の形。
# speaker: eg_said_baker
師匠は、どの舟の舳先にも、この目を描いた。……この目の名を、知ってるか

::: quiz eg_cairo_bakery_wedjat
difficulty: hard
question: 「この目の名を、知ってるか」とサイードは言います。舳先の目は、ホルスの目。古代の人は、この目を「ウジャト」と呼びました。どういう意味でしょう？
answer: 「見張る目」。舟の行く手の、危ないものを見張る。
answer: 「欠けのない目」。無事な、満ちた目。
answer: 「夜明けの目」。朝ごとに開く、太陽の目。
correct: 2
hint: セトとの争いで、ホルスの目には何が起きた？　そのあと、どうなった？
right: ウジャトは「欠けのない」「満ちた」「無事な」目、という意味です。神話では、王の位を争ったセトが、ホルスの目を奪い、踏みつけ、食べたとも語られます。目は、トトが裂かれたかけらを組み直したとも、女神ハトホルがガゼルの乳で満たしたとも言われます。ただ、ウジャトの名が、元に戻った目のことか、セトが手を付けなかったもう片方の目のことかは、はっきりしません。この目は、舟の舳先にも描かれました。
wrong: 見張る目でも、夜明けの目でもありません。ウジャトは「欠けのない」「無事な」目。セトに奪われ、トトが組み直し、ハトホルがガゼルの乳で満たした、と語られる目です。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    欠けのない目だ
- else:
    # speaker: eg_said_baker
    欠けのない目、だ。……一度、欠けて、戻った
}
# speaker: eg_rashid
ピラミッドの中に刻まれた古い呪文では、目を取られたホルスと一緒に、セトのほうも、男の大事なものを二つなくしている
# speaker: eg_rashid
……どちらも、後で治った
# speaker: eg_hazem
……朝の四時前に聞く話じゃない
# speaker: eg_rashid
ホルスは、取り戻した目を、死んだ父のオシリスにささげた。それで、神や死者にささげる物は、みな「ホルスの目」とされた
# speaker: eg_rashid
パンもだ
# speaker: heroine
# emotion: surprised
……じゃあ、このパン、ささげ物なんだ
# speaker: heroine
えぐられて、元に戻った目。……上り1の腹も、一度開いて、縫い直されたんだね
# speaker: eg_said_baker
おかみさんへの、だ。……毎朝
# speaker: eg_rashid
もう一つ。わたしの持っているガーディナーの文法書には、目のかけらは分数だ、と書いてある
# speaker: eg_rashid
目頭が二分の一。瞳が四分の一。眉が八分の一。目尻が十六分の一。巻いた線が三十二分の一。頬の線が六十四分の一
# speaker: eg_rashid
穀物やパンを量る、ヘカトという升の分け方だ
# speaker: eg_rashid
裂かれて、また一つになった目だからだ、と
# speaker: narrator
サラーハのペンが、帳面の端で動いた。
# speaker: eg_salah
……足すと、六十四分の六十三。一つ、足りません
# speaker: heroine
残りの一つは？
# speaker: eg_rashid
……本には、書いてなかった
# speaker: narrator
{heroine_name}は、携帯で調べはじめた。眉が寄って、それから上がる。
# speaker: heroine
その説、1911年に、ドイツの学者が言い出したんだって
# speaker: heroine
2002年に、古い字ほど目の形から離れてる、って疑う研究が出てる。……でも、2014年の教科書にも、まだ載ってる
# speaker: eg_rashid
……わたしの本は、古かったか
# speaker: eg_salah
帳尻の合わない話は、帳面に書かないことにしております
# speaker: eg_said_baker
足りない一つは、明日の朝、焼けばいい
{
- quiz_score == 3:
    # speaker: eg_said_baker
    三つとも。……弟子にしてもいい
    # speaker: heroine
    # emotion: smile
    遠慮しておきます。食べるほうが、得意なので
- quiz_score == 2:
    # speaker: eg_said_baker
    二つ。パン屋の客には、十分だ
- else:
    # speaker: eg_said_baker
    パンのことは、知らなくていい。……金の行き先は、あんたが当てた
}
# speaker: narrator
窯の口から、焼きたての一枚が出てきた。表に、舳先の目。サイードは、それを台のいちばん手前に置いた。
# speaker: narrator
サラーハは帳面を閉じた。けれど、ペンは、まだしまわなかった。
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_bakery_claim ===
# background: eg_bg_cairo_giza_pyramids
# speaker: eg_salah
ハーゼム様の借りの約束は、今月の末まで。舟の腹の紙には、「確かに預かりました」とありました
# speaker: eg_salah
預かった、と書いた方がいる。ならば、預けた金は、その方のところにある。ハーゼム様の返済に、充てていただきます
->->
