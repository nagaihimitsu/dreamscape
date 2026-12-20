INCLUDE modules.ink
-> DONE

// ギザの台地のふもとの町、ナズレット・エル＝サンマンの場所のファイル。2026-12-20 に短くした。
// 町は実在。パン屋とサイードは架空。
// ここに置くのは、エピローグの前の推理クイズ「金は、どこへ行ったのか」（# at: scene eg_cairo_epilogue、-1）と、その観光地の記録と資料。
// 観光地の記録は地図の出来事を持たない。画像は、町の上に立つピラミッドの写真を借りる。
// 推理の資料（caseClueIds）は3つ：書き付け（ギザのフィナーレの後）・毎朝のパンの印（宿のパンの朝）・サイードの手の傷（宿のパンの朝）。
// 正しい組は、書き付け（「毎朝、お返しします」と舳先の目の絵）と、毎朝のパンの印（同じ目）。毎朝返していたのは、パン。金は、窯になった。

::: observation cairo_nazlet_el_samman
name: ナズレット・エル＝サンマン
description: ギザの台地のふもとにある町。大スフィンクスの入口の向かいから、家や店や路地が続いている。平らな屋根の向こうに、ピラミッドが近くに見える。
image_asset: eg_img_cairo_giza_pyramids
clues: eg_clue_cairo_bread_mark eg_clue_cairo_said_scar eg_clue_cairo_receipt
:::

::: clue eg_clue_cairo_bread_mark
observation: cairo_nazlet_el_samman
kind: document
title: 毎朝のパンの印
description: カイロの宿に毎朝届く、平たく丸いパン（アエーシ）に押された焼き印。細い線で描いた舟の舳先と、目が一つ。白い帆の舟の舳先に描かれた目と、同じ形をしている。
:::

::: clue eg_clue_cairo_said_scar
observation: cairo_nazlet_el_samman
kind: document
title: サイードの手の傷
description: 宿にパンを届けに来るサイードの手には、親指の付け根から手首まで、白い古い傷がある。「昔の傷だ。……木を削っていた」。
:::

::: clue eg_clue_cairo_receipt
observation: cairo_nazlet_el_samman
kind: document
title: 舟の腹にあった書き付け
description: 白い帆の舟の、縫いつけてあった腹の板の下に、四つにたたんで入っていた紙。「確かに預かりました。毎朝、お返しします」。署名の代わりに、舟の舳先と目の絵が描いてある。
:::

// ───── 推理クイズ（証拠連結）。エピローグの前（# at: scene eg_cairo_epilogue、-1）。ギザのフィナーレの次の朝、夜明け前。
// 筋：サイードは、ナビーラとの約束（孫が自分の足で来るまで黙っている）を守って、まずパンの話をする（クイズ1問：パンを食べた人の歯を削ったもの）。
// ハーゼムの主張「預かったのなら、金は今も金のまま、この店のどこかにある」に、資料2つをつないで答える（毎朝返していたのは、パン）。
// 当たってから、サイードが自分で言う：十五年前、師匠（ハーゼムの祖父）が死んで工房を出る日、ナビーラが金の腕輪を持たせた。
//   「あげるんじゃない。預けるんだよ。毎朝パンを焼いて、町に返しなさい」。書き付けと舟の底の字は、ナビーラの言いつけでサイードが作った。
// 小話の出典は cairo.data.json（クイズは sources、会話は scenes/catalog.json のこの場面の sources）。
// 店の中の様子・三度ふるう粉・腕輪の話は、場面のための【仮定】。
=== eg_cairo_special_c_bakery ===
# scene
# title: 金は、どこへ行ったのか
# at: scene eg_cairo_epilogue
# priority: -1
# person: eg_said_baker
# person: eg_hazem
# person: eg_rashid
# background: eg_bg_cairo_giza_pyramids
# tint: off
# speaker: narrator
ギザの台地で舟の腹を開けた、次の朝。夜明け前で、ふもとの町は、まだ青っぽい暗さに包まれていた。
# speaker: narrator
路地の角の店で、鉄のシャッターが半分だけ上がっていた。中から、火のはぜる音と、麦の焼けるいい匂いがする。看板の端には、舟の舳先と目の印が描いてあった。
# speaker: eg_rashid
わたしは三時に家を出た。……タクシーは高いからな
# speaker: eg_hazem
ぼくは、三時にやっと寝ようとしてたところだよ
# speaker: heroine
# emotion: smile
同じ三時でも、ずいぶん違う三時だね
# speaker: narrator
シャッターをくぐると、奥の窯の前で、サイードが長い木のへらを窯に出し入れしていた。こちらを見ても、手を止めない。
# speaker: eg_hazem
サイードさん。……ばあちゃんの金、あんたが預かってるんだろ？
# speaker: eg_said_baker
……先に、パンの話をする
# speaker: eg_hazem
パンのことなんか、聞いてないよ
# speaker: eg_said_baker
パンの話が分からなければ、金の話も分からない
# speaker: narrator
サイードは、焼けたばかりのパンの端をちぎって、黙って{heroine_name}に差し出した。
# speaker: heroine
# emotion: smile
あつっ……。おいしい。宿で毎朝食べてたパンと、同じ味だ
# speaker: eg_said_baker
おれが届けていたからな
# speaker: eg_said_baker
きのう台地で話した、ピラミッドを造った者たちの町。あの町の者たちは、パンのせいで歯をなくした
# speaker: heroine
# emotion: surprised
パンのせいで？

::: quiz eg_cairo_bakery_sand_teeth
difficulty: medium
question: サイードは「あの町の者たちは、パンのせいで歯をなくした」と言います。ピラミッドが造られたころのパンを毎日食べた人たちの歯は、年を取ると、ひどくすり減っていました。パンの何が、歯を削ったと考えられているでしょう？
answer: 粉をひく石臼から削れて、粉に混ざった石の粒。
answer: パンを甘くした、はちみつとナツメヤシ。
answer: 焼きすぎて固くなった、パンの皮。
correct: 1
hint: パンの粉は、石の道具でひいていました。
right: 粉は、平たい石の上で、もう一つの石を動かしてひきました。臼の石が少しずつ削れて、砂と一緒に粉に混ざります。それを毎日噛むうちに、歯がすり減ったと考えられています。
wrong: 甘さでも、固い皮でもありません。石の臼でひいた粉に、臼から削れた石の粒や砂が混ざり、それを毎日噛むうちに歯がすり減ったと考えられています。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    # term: eg_term_quern
    石だ。粉の中に混じった、石だ
- else:
    # speaker: eg_said_baker
    # term: eg_term_quern
    石だ。臼から削れた石の粒が、粉に入る
}
# speaker: narrator
サイードは、粉の入ったふるいを揺らした。粉が、灯りの中に白く舞った。
# speaker: eg_said_baker
だから、うちでは粉を三度ふるう。手を抜いたパンは、食べた者の歯に出る
# speaker: heroine
# emotion: smile
四千五百年前の人たちの、歯のかたきうちだね
# speaker: eg_hazem
パンの話は、分かったよ。……次は、金の話だ
-> eg_cairo_special_c_bakery_claim ->
# speaker: narrator
サイードは答えない。へらだけが、窯の口を出たり入ったりしている。
# speaker: heroine
# emotion: serious
……ハーゼムさん。書き付けには、もう一行あったよね。「毎朝、お返しします」
# speaker: heroine
預かった人が、毎朝返してるものがあるはずなの。……手がかり帳を見せて。二つ、つながる気がする
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_giza_pyramids
    # speaker: eg_hazem
    それじゃ、金がどこにあるのか、分からないよ
    # speaker: heroine
    「どこにあるか」じゃなくて……「何を返してるか」かも。毎朝、わたしたちの所に届いてたものが、あったはず
    -> stop
}
# background: eg_bg_cairo_giza_pyramids
# speaker: narrator
{heroine_name}は、手がかり帳の二つの記録を並べて見せた。
# speaker: heroine
一つは、舟の腹の書き付け。「毎朝、お返しします」。署名の代わりに、舳先の目の絵
# speaker: heroine
もう一つは、宿に毎朝届くパン。同じ目の印が、一枚ずつ押してある
# speaker: heroine
サイードさんが毎朝返してたのは、パンなんだよ。なぞなぞの答えと同じ。毎朝生まれて、毎朝食べられて、毎朝帰ってくるもの
# speaker: eg_hazem
でも、預かったのは金だろ。金がパンになるわけ――
# speaker: narrator
ハーゼムの目が、奥の窯で止まった。
# speaker: heroine
# emotion: serious
舟の底の字は、「窯」。……金は、どこかに隠してあるんじゃない。この窯になったんだよ
# speaker: narrator
窯の中で、火がはぜた。サイードの手が、初めて止まった。へらを窯の縁に立てかけて、こちらを振り向いた。
# speaker: eg_said_baker
……ナビーラさんとの約束だった。孫が自分の足でここへ来るまで、黙っていろと言われた
# speaker: eg_said_baker
十五年前、師匠が死んだ。模型の舟では、もう食べていけなかった。おれが工房を出る日、ナビーラさんは、自分の金の腕輪を外して、おれに持たせた
# speaker: eg_said_baker
「これで窯を買いなさい。あげるんじゃない。預けるんだよ。毎朝パンを焼いて、町に返しなさい」とな
# speaker: eg_said_baker
書き付けは、おれが書いた。師匠の最後の舟の腹に縫いこんで、底には「窯」と彫った。……どれも、ナビーラさんの言いつけだ
# speaker: eg_rashid
……ナビーラらしい。値引きはしないが、金の使い道にはうるさい人だった
# speaker: eg_hazem
……じゃあ、ばあちゃんの金は、もうないのか
# speaker: eg_said_baker
ある。毎朝、ここから出ていく
# speaker: narrator
ハーゼムは何か言おうとして、口を開けた。けれど言葉は出てこず、そのまま口を閉じた。
# speaker: heroine
サイードさん、もう一つだけ。……どうして、パンにも目の印を押すんですか？
# speaker: narrator
サイードは、火の中から焼き印の鉄を取り出した。先に、舟の舳先と目の形がついている。
# speaker: eg_said_baker
師匠は、どの舟の舳先にも、この目を描いた。舟が、道を間違えないようにな
# speaker: eg_said_baker
パンも同じだ。……届け先を、間違えないように
# speaker: narrator
窯の口から、焼きたてのパンが一枚出てきた。表に、舳先の目の印が押してある。サイードは、それを台のいちばん手前に置いた。
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_bakery_claim ===
# background: eg_bg_cairo_giza_pyramids
# speaker: eg_hazem
舟の腹から出た紙には、「確かに預かりました」って書いてあった。印は、この店の印だ
# speaker: eg_hazem
預かったんなら、ばあちゃんの金は、今も金のまま、この店のどこかにしまってあるはずだ。それを返してもらえば、ぼくの借金は片がつく
->->
