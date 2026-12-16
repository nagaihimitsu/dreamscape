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
description: ギザの台地のふもとにある町。大スフィンクスの入口の向かいから、家や店や路地が続いている。平らな屋根の向こうに、ピラミッドが近くに見える。
image_asset: eg_img_cairo_giza_pyramids
clues: eg_clue_cairo_bread_mark eg_clue_cairo_workshop_mark eg_clue_cairo_said_scar eg_clue_cairo_bakery_sign eg_clue_cairo_workshop_ledger eg_clue_cairo_third_reading eg_clue_cairo_receipt
:::

::: clue eg_clue_cairo_bread_mark
observation: cairo_nazlet_el_samman
kind: document
title: 毎朝のパンの印
description: カイロの宿に毎朝届く、平たく丸いパン（アエーシ）に押された焼き印。細い線で描いた舟の舳先と、目が一つ。白い帆の舟の舳先に描かれた目と、同じ形をしている。
:::

::: clue eg_clue_cairo_workshop_mark
observation: cairo_nazlet_el_samman
kind: document
title: 閉じた工房の看板
description: オールド・カイロの路地にある、ナビーラの舟の模型の工房の看板。字は日に焼けて読めないが、端の絵だけが残っている。舟の舳先と、目が一つ。ハーゼムが言った。「じいちゃんの印だよ。十二艘の舳先にも、全部描いてある」。
:::

::: clue eg_clue_cairo_said_scar
observation: cairo_nazlet_el_samman
kind: document
title: サイードの手の傷
description: 宿にパンを届けに来るサイードの手には、親指の付け根から手首まで、白い古い傷がある。「昔のだ」「パンを焼いてて？」「いや。……木を削っていた」。
:::

::: clue eg_clue_cairo_bakery_sign
observation: cairo_nazlet_el_samman
kind: document
title: ふもとの町のパン屋の看板
description: 大スフィンクスの入口の向かいにある町の、角のパン屋の看板。字を携帯で訳すと「目の舟の、パン」。端に舟の舳先と目の印があり、その下に「創業2011年」と書いてある。
:::

::: clue eg_clue_cairo_workshop_ledger
observation: cairo_nazlet_el_samman
kind: document
title: 工房の注文帳の一行
description: ナビーラの工房の、四十年分の注文帳。ルクソールの駅の、北行きの夜のホームで、ハーゼムが開いた頁を、彼女が写真に撮った。「2011年。上り1、船体の修理。縫い直し。弟子」。
:::

::: clue eg_clue_cairo_third_reading
observation: cairo_nazlet_el_samman
kind: document
title: 三度目に読めた、手紙の一行
description: ナビーラの手紙の、真ん中の行。竜骨の写しにあった「フルン（窯）」の字と、なぞなぞの「毎朝」の字の形を手がかりに、読むことができた。「舟の腹から出た金は／毎朝／窯の腹から」。金が舟に「入っている」ではなく、「出た」と書いてある。
:::

::: clue eg_clue_cairo_receipt
observation: cairo_nazlet_el_samman
kind: document
title: 上り1の舟の腹にあった書き付け
description: 白い帆の舟（上り1）の、縫いつけてあった腹の板の下に、四つにたたんで入っていた紙。「確かに預かりました。毎朝、お返しします」。署名の代わりに、舟の舳先と目の絵が描いてある。日付はない。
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
ギザの台地で舟の腹を開けた、次の朝。
# speaker: narrator
夜明け前で、ナズレット・エル＝サンマンの町は、まだ青っぽい暗さに包まれていた。
# speaker: narrator
平たい屋根の向こうに、ピラミッドの黒い影が、すぐ近くに見える。
# speaker: narrator
路地の角の店で、鉄のシャッターが半分だけ上がっていた。中から、火のはぜる音と、麦の焼けるいい匂いがする。
{ cond("seen eg_cairo_sphinx_bakery_sign"):
    # speaker: narrator
    # recall: eg_album_c062
    看板の端に、舟の舳先と目の印が描いてある。スフィンクスの帰りに、{heroine_name}が写真に撮ったパン屋だった。
- else:
    # speaker: narrator
    看板の端に、舟の舳先と目の印が描いてあった。
}
# speaker: eg_rashid
わたしは三時に家を出た。……タクシーは高いからな
# speaker: eg_hazem
ぼくは、三時にやっと寝ようとしてたところだよ
# speaker: heroine
# emotion: smile
同じ三時でも、ずいぶん違う三時だね
# speaker: narrator
シャッターをくぐると、奥の窯の前で、サイードが長い木のへらを窯に出し入れしていた。こちらを見ても、手を止めない。
# speaker: narrator
# term: eg_term_tea
窯の手前の丸椅子に、先客がいた。膝に分厚い帳面をのせ、湯気の立つ紅茶のコップを手にしている。
# speaker: eg_salah
# introduce: eg_salah
おはようございます。改めまして、サラーハです
# speaker: eg_hazem
# reaction: heroine,surprised,question
……なんで、もう店の中にいるんだよ
# speaker: eg_salah
最初に焼けるパンを待っております。毎朝、ここで一枚目を買うことにしておりますので
# speaker: eg_rashid
借金を取り立てる者は、町じゅうの看板を覚えているものだ……と、わたしは思っていたのだが
# speaker: eg_salah
看板を覚えていたのではございません。ここのパンの味を、覚えていたのです
# speaker: eg_salah
看板の印が舟の印だということは、昨日送っていただいた紙の写真で、初めて知りました
# speaker: narrator
サイードは背中を向けたまま、窯の口にパンを一枚差しこんだ。常連のサラーハにも、何も言わない。
# speaker: eg_hazem
サイードさん。……じいちゃんの舟の金、あんたが預かってるのか？
# speaker: narrator
返事はなかった。窯の中でパンが一枚ふくらんで、へらの上にのった。
# speaker: eg_hazem
なあ、答えてくれよ
# speaker: eg_said_baker
……パンのことなら、話してもいい
# speaker: eg_hazem
パンのことなんか、聞いてない
# speaker: heroine
# emotion: serious
ハーゼムさん。……たぶん、誰かと何か約束してる人の言い方だよ、あれ
# speaker: heroine
話せることだけは、話してくれるってことだよ。……じゃあ、サイードさん。パンのこと、聞かせてください
# speaker: narrator
へらが、また窯の口に入った。サイードは背中を向けたまま、話しはじめた。
# speaker: eg_said_baker
きのう台地で話した、ピラミッドを造った者たちの町。あそこにも、パン屋があった
# speaker: heroine
# emotion: surprised
あの、砂の下から出てきた町ですか？
# speaker: eg_rashid
そうだ。砂の下から掘り出された、ピラミッドを造った者たちの町だ
# speaker: eg_rashid
# local_word: eg_cairo_word_heit_el_ghurab
土地の者は、ヘイト・エル＝グラーブと呼ぶ。「鴉の壁」という意味だ
# speaker: eg_rashid
町の端に、長さ二百メートル、高さ十メートルの石の壁が残っていてな
# speaker: eg_rashid
壁の内側には細長い建物が何本も並んでいて、その東側に、パン焼き場が続いていた
# speaker: eg_rashid
# term: eg_term_quern
小さな台所を何十も横に並べたような焼き場だ。そのまわりから、粉をひく石臼が山ほど出てきた
# speaker: eg_said_baker
おれの同業者だ
# speaker: eg_said_baker
……その町の者たちは、どうやってパンを焼いたと思う

::: quiz eg_cairo_bakery_pot_bread
difficulty: easy
question: ピラミッドが造られた古王国の時代、パンはどうやって焼かれていたでしょう？
answer: 土で作った重い型に生地を詰めて、燠火（おきび）の中に置いた。
answer: 筒の形の窯の内側の壁に、生地をたたきつけて貼った。
answer: 熱した鉄の板の上に、薄くのばした生地を広げた。
correct: 1
hint: 四千五百年前の焼き場に、いくらでもあった物は、土と火です。
right: 古王国の時代には、土で作った重い型に生地を詰め、燠火（おきび）の中に置いて焼きました。中王国の時代には、四角い炉の上で、背の高い円錐の型を使いました。筒の形の大きな土の窯の内側の壁に生地を貼りつけて焼く方法が現れるのは、新王国の時代です。ピラミッドを造った人たちの町の跡では、小さな台所を並べたようなパン焼き場が続き、そのまわりから、粉をひく石臼がたくさん見つかっています。
wrong: 窯の壁に生地を貼る焼き方は、ずっと後の新王国の時代のものです。鉄の板の上で焼いたのでもありません。古王国の時代には、土で作った重い型に生地を詰めて、燠火（おきび）の中に置いて焼きました。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    そうだ。型ごと、火の中に埋めた
- else:
    # speaker: eg_said_baker
    窯の壁に貼るのは、ずっと後の時代だ。……そのころは、型ごと火の中に埋めた
}
# speaker: eg_said_baker
焼き方は変わる。……だが、朝が来るのは、昔も今も変わらない
# speaker: narrator
サイードは、焼けたばかりのパンの端をちぎって、黙って{heroine_name}に差し出した。
# speaker: heroine
# emotion: smile
あつっ……。……おいしい。宿で毎朝食べてたパンと、同じ味だ
# speaker: eg_said_baker
おれが届けていたからな
# speaker: heroine
# emotion: smile
……そうでしたね
# speaker: eg_said_baker
砂の下の町の者たちは、パンのせいで歯をなくした
# speaker: heroine
# emotion: surprised
パンのせいで？

::: quiz eg_cairo_bakery_sand_teeth
difficulty: medium
question: サイードは「砂の下の町の者たちは、パンのせいで歯をなくした」と言います。古代エジプトの人の歯は、年を取るとひどくすり減り、膿むことが多くありました。毎日食べるパンの何が、歯を削ったと考えられているでしょう？
answer: 粉をひく石臼から削れて、粉に混ざった石の粒。
answer: パンを甘くした、はちみつとナツメヤシ。
answer: 焼きすぎて固くなった、パンの皮。
correct: 1
hint: 砂の下のパン焼き場のまわりから、山ほど出てきた物は何でしたか？
right: 粉は、平たい石の上で、もう一つの石を前後に動かしてひきました。臼の石が少しずつ削れて粉に混ざり、砂や小さな石の粒も入りました。それを毎日噛むうちに歯がすり減り、膿むことが多かったと考えられています。アメリカのメンフィス大学の研究所には、4000年ほど前のパンが残っています。その説明には、古代エジプトの人が歯を失った原因は虫歯ではなかった、と書かれています。
wrong: 甘さでも、固い皮でもありません。石の臼でひいた粉に、臼から削れた石の粒や砂が混ざり、それを毎日噛むうちに歯がすり減ったと考えられています。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    石だ。粉の中に混じった、石だ
- else:
    # speaker: eg_said_baker
    石だ。臼から削れた石の粒が、粉に入る
}
# speaker: narrator
サイードは、粉の入ったふるいを一度だけ揺らした。粉が、灯りの中に白く舞った。
# speaker: eg_said_baker
だから、うちでは粉を三度ふるう
# speaker: heroine
# emotion: smile
四千五百年前の人たちの、歯のかたきうちだね
# speaker: eg_rashid
三度か。……ナビーラの工房でも、舟の縄を三度締め直していた
# speaker: narrator
サイードの手の中で、ふるいが一瞬だけ止まった。それから、また揺れはじめた。
# speaker: eg_salah
パンのお話は、よく分かりました。……では、次はわたしのお話をさせていただきます
# speaker: narrator
サラーハは紅茶のコップを置き、帳面を開いた。
-> eg_cairo_special_c_bakery_claim ->
# speaker: eg_hazem
……サイードさん。舟の金を預かってるのは、ほんとにあんたなのか
# speaker: narrator
サイードは答えない。へらだけが、窯の口を出たり入ったりしている。
# speaker: heroine
# emotion: serious
……その金が、今も金のままどこかにあるなら、サラーハさんの言うとおりだと思う
# speaker: eg_salah
と、おっしゃいますと？
# speaker: heroine
手がかり帳を見せて。……何かがつながる気がするの
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_giza_pyramids
    # speaker: eg_salah
    それでは、金がまだ金のままどこかにある、という話と変わりません
    # speaker: heroine
    「どこに」じゃなくて……「いつ」の話かも。金が舟から出た年と、何かが始まった年を探せばいいんだ
    -> stop
}
# background: eg_bg_cairo_giza_pyramids
# speaker: narrator
{heroine_name}は、手がかり帳の二つの記録を並べて見せた。
# speaker: heroine
一つは、工房の注文帳。二〇一一年に、上り1の舟を、弟子が縫い直してる
# speaker: heroine
もう一つは、この店の看板。創業は、二〇一一年
# speaker: narrator
サラーハのペンが、帳面の上で止まった。
# speaker: heroine
十五年前に、弟子が上り1の腹を開けた。その同じ年に、このパン屋さんができた
# speaker: heroine
看板には、舟と同じ目の印がついてる
# speaker: heroine
サラーハさん。この店で毎朝一枚目を買うようになったのは、いつからですか？
# speaker: eg_salah
……この店が開いた、最初の朝からです
# speaker: heroine
「舟の腹から出た金は、毎朝、窯の腹から」。……ナビーラさんの手紙に書いてあったとおりだよ
# speaker: heroine
金は、どこかに隠してあるんじゃない。……金は、この窯になったんだよ
# speaker: narrator
窯の中で、火がはぜた。
# speaker: narrator
サイードの手が、初めて止まった。へらを窯の縁に立てかけて、こちらを振り向いた。
# speaker: eg_said_baker
……おかみさん、ナビーラさんとの約束だった。孫が自分で働き出すまで、黙っていろと言われた
# speaker: eg_said_baker
十五年前、上り1の腹を縫い直していて、板の裏に隠してあった金の腕輪を見つけた
# speaker: eg_said_baker
おれは、それをおかみさんに返した
# speaker: eg_said_baker
おかみさんは、受け取らなかった。遊び好きの孫に残すより、窯にしろ、と言った
# speaker: eg_said_baker
条件は一つだけだった。……毎朝、パンを焼くこと
# speaker: narrator
ハーゼムは何か言おうとして、口を開けた。けれど言葉は出てこず、そのまま口を閉じた。
# speaker: eg_rashid
……ナビーラらしい。値引きはしないが、金の使い道にはうるさい人だった
# speaker: eg_hazem
……じゃあ、サラーハ。あんたは十五年間、毎朝、ばあちゃんの金を食べてたってことか
# speaker: eg_salah
パンの代金は、毎朝きちんと払っております
# speaker: eg_salah
……ですが、わたしの帳面は、書き直さなければなりませんね
# speaker: heroine
サイードさん、もう一つだけ。……どうして、パンにも目の印を押すんですか？
# speaker: narrator
サイードは、火の中から焼き印の鉄を取り出した。先に、舟の舳先と目の形がついている。
# speaker: eg_said_baker
師匠は、どの舟の舳先にも、この目を描いた。……この目の名前を、知ってるか

::: quiz eg_cairo_bakery_wedjat
difficulty: hard
question: サイードが「この目の名前を、知ってるか」と聞きます。舳先に描かれた目は、ホルスの目です。古代の人は、この目を「ウジャト」と呼びました。どういう意味でしょう？
answer: 「見張る目」。舟の行く手の、危ないものを見張る。
answer: 「欠けのない目」。無事な、満ちた目。
answer: 「夜明けの目」。毎朝開く、太陽の目。
correct: 2
hint: セトとの争いで、ホルスの目には何が起きたでしょう？　そして、そのあとどうなったでしょう？
right: ウジャトは「欠けのない」「満ちた」「無事な」目、という意味です。神話では、王の位を争ったセトが、ホルスの目を奪い、踏みつけ、食べたとも語られます。目は、トトが裂かれたかけらを組み直して治したとも、女神ハトホルがガゼルの乳で満たして治したとも言われます。ただ、ウジャトの名が、元に戻った目のことか、セトが手を付けなかったもう片方の目のことかは、はっきりしません。この目は、舟の舳先にも描かれました。
wrong: 見張る目でも、夜明けの目でもありません。ウジャトは「欠けのない」「無事な」目。セトに奪われ、トトが組み直し、ハトホルがガゼルの乳で満たした、と語られる目です。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    # local_word: eg_cairo_word_wedjat
    欠けのない目だ
- else:
    # speaker: eg_said_baker
    # local_word: eg_cairo_word_wedjat
    欠けのない目、だ。……一度欠けて、元に戻った目だ
}
# speaker: eg_rashid
# term: eg_term_horus
# term: eg_term_set
ピラミッドの中に刻まれた古い呪文では、ホルスは目を取られたが、セトのほうも、男の大事なものを二つなくしている
# speaker: eg_rashid
……どちらも、後で元どおりに治った
# speaker: eg_hazem
……朝の四時前に聞く話じゃないだろ
# speaker: eg_rashid
# term: eg_term_osiris
ホルスは、取り戻した目を、死んだ父のオシリスにささげた
# speaker: eg_rashid
# term: eg_term_wedjat
それで、神や死者にささげる物は、みな「ホルスの目」と呼ばれるようになった
# speaker: eg_rashid
パンも、そうだ
# speaker: heroine
# emotion: surprised
……じゃあ、このパンも、ささげ物なんだ
# speaker: heroine
ホルスの目は、えぐられて、元に戻った。……上り1の腹も、一度開いて、また縫い直されたんだね
# speaker: eg_said_baker
このパンは、おかみさんへのささげ物だ。……毎朝な
# speaker: eg_rashid
もう一つある。わたしの持っているガーディナーの文法書には、この目のかけらは分数を表す、と書いてある
# speaker: eg_rashid
# local_word: eg_cairo_word_wedjat_pieces
目頭が二分の一。瞳が四分の一。眉が八分の一。目尻が十六分の一。巻いた線が三十二分の一。頬の線が六十四分の一
# speaker: eg_rashid
穀物やパンを量る、ヘカトという升の分け方だそうだ
# speaker: eg_rashid
裂かれて、また一つに戻った目だから分数なのだ、と書いてある
# speaker: narrator
サラーハが、帳面の端にペンで何か書きつけた。
# speaker: eg_salah
……全部足すと、六十四分の六十三です。六十四分の一だけ、足りません
# speaker: heroine
残りの六十四分の一は？
# speaker: eg_rashid
……本には、書いてなかった
# speaker: narrator
{heroine_name}は携帯で調べはじめた。眉を寄せて読んでいたが、やがて、その眉が上がった。
# speaker: heroine
その説は、1911年にドイツの学者が言い出したんだって
# speaker: heroine
でも2002年に、その説を疑う研究が出てる。古い時代の字ほど、目の形から離れてるんだって
# speaker: heroine
……それでも、2014年の教科書には、まだ載ってるみたい
# speaker: eg_rashid
……わたしの本は、古かったか
# speaker: eg_salah
帳尻の合わない話は、帳面に書かないことにしております
# speaker: eg_said_baker
足りない分は、明日の朝、また焼けばいい
{
- quiz_score == 3:
    # speaker: eg_said_baker
    三問とも当てたか。……弟子にしてやってもいい
    # speaker: heroine
    # emotion: smile
    遠慮しておきます。わたし、食べるほうが得意なので
- quiz_score == 2:
    # speaker: eg_said_baker
    二問か。パン屋の客としては、十分だ
- else:
    # speaker: eg_said_baker
    パンのことは、知らなくていい。……金の行き先は、あんたが当てたんだからな
}
# speaker: narrator
窯の口から、焼きたてのパンが一枚出てきた。表に、舳先の目の印が押してある。
# speaker: narrator
サイードは、それを台のいちばん手前に置いた。
# speaker: narrator
サラーハは帳面を閉じた。けれど、ペンはまだしまわなかった。
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_bakery_claim ===
# background: eg_bg_cairo_giza_pyramids
# speaker: eg_salah
ハーゼム様が借金を返す期限は、今月の末まででございます。舟の腹から出た紙には、「確かに預かりました」とありました
# speaker: eg_salah
「預かった」と書いた方がいるなら、預けた金はその方のところにあります。それをハーゼム様の返済に充てていただきます
->->
