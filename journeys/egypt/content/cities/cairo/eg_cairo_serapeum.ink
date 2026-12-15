INCLUDE modules.ink
-> DONE

// サッカラのセラペウム（聖なる牛アピスの地下の墓）の場所のファイル。観光案内・推理クイズC（証拠連結。相手ペトラ）。
// 2026-12-14 に一から書き直した（REDESIGN_20261213.md 2章の7・3-5。前の「返却本の予定表とアイーダ」の筋はやめた）。
// 観察はない（回廊の写真がないので、場面の頭に # observe: を書かない。下の ::: observation の欄は手がかりをまとめるだけ）。
// 筋：
// - ペトラ（元図書館員）は、ヘロドトスの『歴史』を案内書にして旅をしている。書いてある所へ行って確かめ、違えば黄色、
//   合えば緑の付箋を貼る。黄色が十一枚、緑はまだない。口癖「その話、どこに書いてあるの？」。
// - アピスの印（第1問）。ペトラのしおりの写真の小像の額に、三角がある。初めての緑の付箋（貼る人を選ぶ。効果なし）。
// - ヘロドトスの、カンビュセスが子牛のアピスを刺した話と、王が同じ腿を自分の剣で傷つけて死ぬ話。「話が、うますぎる」。
// - 大回廊のもとの入口をふさぐ、カンビュセスの棺のふた（第2問）。王はアピスを「父」と呼んで棺を贈っている。
// - ペトラの主張：棺は前の年寄りのアピスのもの。刺されたのは新しい子牛で、隠れて葬られたので記録がない。
//   彼女が口癖を言い返して、推理（証拠連結）。正解：棺のふた（メスティウラー＝カンビュセス）＋ダレイオスの4年の碑
//   （メスティウラー王の5年に生まれ、8年3か月5日生きた）。サッカラのジェセル＝ネチェリケトを思い出す。
// - ペトラ「典拠ファイル」（同じ人の別の名をつなぐ図書館の仕事）。第3問：その名を誰が作ったか（ウジャホルレスネト）。
// - ヘロドトスは「聞いたとおりに書く」と書いていた（2巻99章）。うそつき扱いにしない。反対の説も残すので、はがせる糊。
//   見つけた人の署名（二人の名が並ぶ）。マリエットの本の、指の跡と足跡の一節。緑の付箋をもらって、入場券に「今日の、当たり」。
// 事実の元：ヘロドトス『歴史』2巻35章・99章、3巻27〜30章・64章（Macaulay 訳、Project Gutenberg。3巻28章の額の印は
//   Perseus のギリシア語原文で τρίγωνον＝三角）、Wikipedia「Serapeum of Saqqara」「Cambyses II」「Apis (deity)」「Udjahorresnet」
//   「Herodotus」、マリエット『Choix de monuments… du Sérapéum de Memphis』（1856年）9頁と図版VI。
// 架空【仮定】：ペトラ、その本と付箋と紙挟み、図書館の貸出の記録、今朝の市場、入口の看板の文、写真を刷ってくれた同僚。

::: observation cairo_serapeum
name: セラペウム
description: サッカラの砂の下の、聖なる牛アピスの墓の回廊。付箋だらけの古い本を手に、石の棺を見上げている人がいる。
image_asset: eg_img_cairo_serapeum_mariette_plate
clues: eg_clue_cairo_serapeum_lid eg_clue_cairo_serapeum_darius_stela eg_clue_cairo_serapeum_herodotus eg_clue_cairo_serapeum_marks eg_clue_cairo_serapeum_scratched
:::

::: clue eg_clue_cairo_serapeum_lid
observation: cairo_serapeum
kind: document
title: カンビュセスの棺のふた
description: 大回廊のもとの入口をふさぐ、灰色の花崗岩の棺。ふたに「上下エジプトの王メスティウラー、ラーの息子カンビュセスが、父アピス・オシリスのために、記念として花崗岩の大きな棺を作った」と刻まれている。
:::

::: clue eg_clue_cairo_serapeum_darius_stela
observation: cairo_serapeum
kind: document
title: ダレイオスの4年の碑
description: ダレイオス王の4年に死んだアピスの碑。「このアピスは、メスティウラー王の5年に生まれ、プタハの神殿に迎えられた。生きた年月は、8年3か月と5日」。王の名の所は欠けていて、学者が補って読んでいる。――ペトラの紙挟みの訳から。
:::

::: clue eg_clue_cairo_serapeum_herodotus
observation: cairo_serapeum
kind: document
title: ヘロドトス『歴史』3巻
description: ペルシアの王カンビュセスは、現れたばかりの子牛のアピスの腿を、短剣で刺した。子牛はその傷で死に、神官たちは王に知られないように葬った。のちに王も、自分の剣で同じ腿を傷つけて死んだ――と書いてある。
:::

::: clue eg_clue_cairo_serapeum_marks
observation: cairo_serapeum
kind: document
title: アピスの印
description: ヘロドトスによれば、アピスは体が黒く、額に白い三角、背に鷲のような形、尾の毛が二重、舌の下に甲虫の形がある。母牛は天から降りた光で身ごもり、その後は子を産まない。アピスは、いつも一頭だけ。
:::

::: clue eg_clue_cairo_serapeum_scratched
observation: cairo_serapeum
kind: document
title: 削られた名前
description: この回廊が荒らされはじめたのは、まだヒエログリフが読めた時代だった。多くの碑から、牛の名前が削り取られている。棺のふたの上には、石が壁のように積まれていた。
:::

::: exhibit eg_exhibit_cairo_serapeum_apis_bronze
name: アピスの青銅の小像
place: ニューヨークのメトロポリタン美術館
description: 聖なる牛アピスをかたどった、青銅の小さな像です。末期王朝からプトレマイオス朝の時代（前664〜前30年）のもの。高さ10.8センチ、長さ12.6センチ。
description: 角のあいだに、太陽の円盤と、鎌首をもたげたコブラをのせています。額には三角の形が刻まれ、背中には、四角い掛け布のような線が残っています。
description: ヘロドトスは、アピスの印として、黒い体と、額の白い三角を挙げました。
photo_note: メトロポリタン美術館が公開している写真です（04.2.486）
image: eg_img_cairo_serapeum_apis_bronze
:::

::: exhibit eg_exhibit_cairo_serapeum_mariette_plate
name: アピスの墓の部屋（1856年の挿し絵）
place: サッカラのセラペウム（マリエットの本の図版）
description: この回廊を掘ったマリエットが、1856年に出した本の図版です。アピスの墓の、脇の部屋の一つを描いています。
description: まん中に、磨いた花崗岩の大きな棺。マリエットは、こうした棺がアマシス王の時代から墓のあちこちにあり、部屋は六十四あると書きました。
description: 棺のふたの上に、石が壁のように積み上げられています。マリエットは、墓が荒らされたとき、中の牛を壊したあとに、さげすみの印として積んだのだろう、と書いています。
photo_note: Internet Archive が公開している、マリエット『セラペウムの発掘で見つけた記念物と素描の選集』（1856年）の図版です
image: eg_img_cairo_serapeum_mariette_plate
:::

// ───── 観光案内（頭の札のない普通の knot。場面が最初に呼ぶ）。坂、入口の脇のふた、回廊と部屋の棺。
// クイズの答え（アピスの選び方・ふたの字・王の名）は言わない。彼女の問い「どんな牛だったら」で止める。
=== eg_cairo_serapeum_guide ===
# background: eg_bg_cairo_serapeum
# speaker: narrator
砂の台地に、地面の下へ下りていく坂が、切れこみのように口を開けていた。
# speaker: narrator
坂の底の岩に、四角い入口。その脇に、大人の背丈ほどもある石の板が、横に寝かせて置いてあった。
# speaker: narrator
表に、字の列がうっすら残っている。
# speaker: heroine
# emotion: surprised
これ、何かのふた……？　ふただけ、外に出てる
# speaker: narrator
入口をくぐると、空気が変わった。日の熱が、背中のほうに置いていかれる。
# speaker: narrator
天井の高い通路が、まっすぐ奥へ延びていた。
# speaker: narrator
左右に、ところどころ四角い部屋が口を開け、電灯の光の中に、黒っぽい石の箱が一つずつ沈んでいる。
# speaker: heroine
一つ、二つ、三つ……。部屋ごとに、一つずつ
# speaker: narrator
部屋の床は、通路よりずっと低い。石の箱は、その床にはめこむように据えてあった。どれも、人が何人も入れそうなほど大きい。
# speaker: heroine
# emotion: serious
聖なる牛の、お墓なんだって。アピスっていう牛
# speaker: heroine
牛一頭のために、この箱。……どんな牛だったら、ここまでしてもらえるんだろう
->->

// ───── 推理クイズC（証拠連結）。
// 地図に出る条件は頭の # when:（同じ台地のサッカラの本筋を先に終えた後）。地図から行く場面（地図の出来事と同じID）。
// 第1問は三つ目の部屋の前、第2問は奥のカンビュセスの棺の前。主張と推理と第3問も、その棺の前。
// 途中の選択（緑の付箋を誰が貼るか）は効果なし。最後の選択は、どれか1つが得にならないよう別々の軸にした。
=== eg_cairo_special_c_serapeum ===
# scene
# title: いちばん古い案内書
# when: done eg_cairo_main_saqqara_battle
# person: eg_petra
-> eg_cairo_serapeum_guide ->
# background: eg_bg_cairo_serapeum
# ambience: stop
# speaker: narrator
三つ目の部屋の前で、ぱらり、と紙をめくる音がした。
# speaker: narrator
白い髪の女の人が、石の箱を見上げながら、分厚い本を開いている。本の上から、黄色い付箋が何枚も飛び出していた。
# speaker: eg_petra
# unnamed
……schwarz. Auf der Stirn, ein weißes Dreieck……
# speaker: narrator
知らない言葉で、本を小さく読み上げている。ひとこと読むたびに顔を上げて、石の箱を見た。
# speaker: narrator
{heroine_name}が、こちらに顔を寄せて、ささやいた。
# speaker: heroine
# reaction: heroine,surprised,question
あの本、付箋だらけ……
# speaker: eg_petra
# unnamed
十一枚よ
# speaker: heroine
# reaction: heroine,surprised_big,sweat
えっ。……聞こえてました？
# speaker: eg_petra
# introduce: eg_petra
地下は、声がよく通るの。……ペトラです。ドイツから。四十年、町の図書館で、本の番をしていたわ
# speaker: eg_petra
この付箋は、間違いを見つけた数。この本の、ね
# speaker: narrator
ペトラは本の表紙をこちらに向けた。古い布の表紙で、金の字がすり減っている。
# speaker: eg_petra
# term: eg_term_herodotus
ヘロドトスの『歴史』。二千四百年ほど前に、ギリシアの人が、エジプトまで旅をして書いた本
# speaker: eg_petra
わたしの、案内書
# speaker: heroine
# reaction: heroine,surprised,exclamation
二千四百年前の、案内書……！
# speaker: eg_petra
いちばん古くて、いちばん面白い案内書よ。ただ、ときどき、ひどく間違っている
# speaker: eg_petra
だから、書いてある場所へ行って、確かめるの。違っていたら、黄色い付箋。合っていたら、緑
# speaker: heroine
緑は……
# speaker: eg_petra
まだ、一枚もないわ
# speaker: eg_petra
今朝も、市場で二枚、増えたところ
# speaker: eg_petra
ヘロドトスによると、エジプトでは、市場で商いをするのは女の人で、男の人は家で機を織っているの
# speaker: eg_petra
それから、荷物は、男は頭にのせて、女は肩にかついで運ぶ
# speaker: heroine
# emotion: teasing
今朝の市場は？
# speaker: eg_petra
売っていたのは、ほとんど男の人。頭にパンの板をのせて、自転車で走っていく人もいたわ。……それも、男の人
# speaker: heroine
# reaction: heroine,happy,music
頭のほうは、当たってる
# speaker: eg_petra
半分の当たりは、当たりに数えないの。わたしの決まり
# speaker: narrator
ペトラは、すまして言った。目じりだけが、笑っている。
# speaker: eg_petra
この本ね、図書館でいちばん長く、誰にも借りられなかった本なの。最後に借りられたのは、1974年
# speaker: eg_petra
勤めの最後の日に、わたしが借りたわ。返すのは、旅から帰ってから
# speaker: heroine
# emotion: smile
ずいぶん久しぶりの、お客さんだ
# speaker: eg_petra
五十二年ぶり。……数字は、正確に
# speaker: heroine
アピスって、神さまの牛なんですよね。生きてる神さま
# speaker: eg_petra
その話、どこに書いてあるの？
# speaker: heroine
# reaction: heroine,surprised,sweat
えっ。……入口の、看板に
# speaker: eg_petra
看板。いい出典ね
# speaker: narrator
ペトラは、うれしそうにうなずいた。どうやら、本気でほめている。
# speaker: eg_petra
# term: eg_term_apis
そう。アピスは、メンフィスの神プタハの、生きた姿。神殿で暮らす、本物の牛。……そして、いつも一頭だけ
# speaker: eg_petra
じゃあ、問題。一頭だけの神さまが死んだら、次の一頭は、どうやって見つける？　ヘロドトスは、書いているわ

::: quiz eg_cairo_serapeum_apis_marks
difficulty: easy
question: 「アピスは、いつも一頭だけ。前のアピスが死んだら、次の一頭はどうやって見つけたと思う？」と、女の人が本の頁を押さえて聞きます。神官たちは、次のアピスをどうやって見つけたのでしょう？
answer: 神殿で育てている子牛の中から、くじで選んだ。
answer: 決まった印のある子牛を、探して見つけた。
answer: 前のアピスの子どもの牛が、そのまま跡を継いだ。
correct: 2
hint: 「一頭だけ」の神さまには、ほかの牛と見分けるための何かがあった。体を見れば、分かるもの。
right: 神官たちは、決まった印のある子牛を探しました。ヘロドトスは、その印をこう書いています。体は黒く、額に白い三角、背に鷲のような形、尾の毛は二重、舌の下に甲虫（スカラベ）の形。母牛は天から降りた光で身ごもり、その後は子を産まない、とも書いています。見つかった子牛は、メンフィスのプタハの神殿に迎えられ、神として暮らしました。
wrong: くじでも、跡継ぎでもありません。神官たちは、決まった印のある子牛を探しました。ヘロドトスによれば、体は黒く、額に白い三角、背に鷲のような形、尾の毛は二重、舌の下に甲虫（スカラベ）の形。母牛は天から降りた光で身ごもる、とも書いています。
:::

# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: eg_petra
    そう。印で探したの。くじでも、親子でもなく
- else:
    # speaker: eg_petra
    印よ。決まった印のある子牛を、探して見つけたの
}
# speaker: eg_petra
黒い体。額に、白い三角。背中に、鷲の形。尾の毛が、二重。舌の下に、甲虫の形
# speaker: heroine
# reaction: heroine,surprised,question
舌の下まで、見るんだ……
# speaker: eg_petra
見つかった子牛は、神殿で、お嫁さんの牝牛たちまで、そろえてもらったそうよ
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
お嫁さん、たち！？
# speaker: eg_petra
神さまですもの。……母牛は、空から降りた光で身ごもるんですって。そこは確かめようがないから、付箋は貼らない
# speaker: heroine
# emotion: happy
ふふ。光は、見逃してあげるんだ
# speaker: eg_petra
貼れない所には、貼らない。それも、決まり
# speaker: narrator
ペトラは、本に挟んでいたカードを抜いた。しおり代わりにしていたらしい。
# speaker: narrator
# exhibit: eg_exhibit_cairo_serapeum_apis_bronze
緑青をふいた、小さな青銅の牛の写真。角のあいだに、丸い円盤をのせている。
# speaker: eg_petra
ニューヨークの美術館が公開している写真。昔、図書館の同僚が、葉書の大きさに刷ってくれたの。……ここで、確かめたくて
# speaker: narrator
# exhibit: eg_exhibit_cairo_serapeum_apis_bronze # exhibit_focus: 0.32 0.28 0.1 0.12
牛の額に、三角の形が、くっきりと刻まれていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
三角……！　ヘロドトス、当たってる！
# speaker: eg_petra
……当たってるわね
# speaker: narrator
ペトラは、しばらく写真を見つめていた。それから上着のポケットから、まだ一枚も減っていない、緑の付箋の束を出した。
# speaker: eg_petra
一枚目。……誰が貼る？
* [彼女に貼ってもらう # option: heroine_sticks]
    # speaker: narrator
    {heroine_name}は、両手で付箋を受け取って、本の三巻の頁に貼った。少し、斜めになった。
    # speaker: heroine
    # reaction: heroine,shy,sweat
    ……曲がっちゃった
    # speaker: eg_petra
    初めての緑は、曲がっているくらいで、ちょうどいいの
* [自分で貼る # option: player_sticks]
    # speaker: narrator
    付箋を受け取って、三巻の頁に、まっすぐ貼った。
    # speaker: heroine
    # emotion: teasing
    まっすぐ。……几帳面
    # speaker: eg_petra
    図書館に向いている手ね
* [ペトラさんに貼ってもらう # option: petra_sticks]
    # speaker: eg_petra
    では、わたしが。四十年ぶんの手つきで
    # speaker: narrator
    ペトラは、頁の端から少しも狂わない所に、すっと貼った。{heroine_name}が、小さく拍手した。
-
# speaker: eg_petra
黄色が十一枚、緑が一枚。……今日のヘロドトスは、冴えているわ
# speaker: narrator
ペトラは本を抱え直して、回廊の奥へ歩き出した。
# speaker: eg_petra
次は、三巻の二十七章。……この回廊で、いちばん読みたかった所
# speaker: eg_petra
# term: eg_term_cambyses
カンビュセス。ペルシアの王。エジプトを攻め取って、エジプトの王にもなった人
# speaker: eg_petra
ヘロドトスによると、王が遠征でたくさんの兵を失って、メンフィスに戻ってきたとき、町じゅうがお祭りだったの
# speaker: eg_petra
新しいアピスが、現れたのよ
# speaker: eg_petra
王は、自分の負けを喜んでいるのだと思って、怒った。子牛を連れてこさせて、短剣を抜いて、お腹を狙って……腿を刺した
# speaker: eg_petra
そして、笑ったの。『血と肉があって、鉄で傷つく神か。エジプト人には、ちょうどいい神だ』
# speaker: heroine
# reaction: heroine,worried,sweat
……ひどい
# speaker: eg_petra
子牛は、その傷で死んだ。神官たちは、王に知られないように、こっそり葬った。……と、書いてある
# speaker: eg_petra
続きもあるわ。そのあと王は、馬に飛び乗ったはずみに、鞘の先が外れて、自分の剣で腿を刺すの。アピスを刺したのと、同じ所
# speaker: heroine
# reaction: heroine,surprised,exclamation
ばちが、当たった……
# speaker: eg_petra
そう書いてある。……話が、うますぎるのよ
# speaker: eg_petra
四十年、本の番をして覚えたの。うますぎる話は、たいてい、あとで誰かが形を整えた話
# speaker: heroine
じゃあ、黄色？
# speaker: eg_petra
……どうかしら。今日のヘロドトスは、三角を当てたもの
# speaker: narrator
ペトラは、本を胸に当てた。ひいきの選手をかばうような手つきだった。
# speaker: narrator
通路の途中で、ペトラが足を止めた。
# speaker: narrator
灰色の花崗岩の棺が一つ、昔の入口だった所を、ふさぐように据えてある。そのふたに、字の列が刻まれていた。
# speaker: eg_petra
ここ。……この棺のふたに、その王の名前があるの
# speaker: heroine
# reaction: heroine,surprised,question
刺した王さまの名前が、牛のお墓に？

::: quiz eg_cairo_serapeum_cambyses_lid
difficulty: medium
question: 灰色の花崗岩の棺のふたに、字の列が刻まれています。「刺した王の名前が、ここにあるの」と、女の人がささやきます。ペルシアの王カンビュセスの名とともに、このふたには何と刻まれているでしょう？
answer: 王が、父アピス・オシリスのために、花崗岩の大きな棺を作った。
answer: 王の剣で死んだ子牛を、神官たちがここに葬った。
answer: この棺を開ける者には、アピスの怒りが下る。
correct: 1
hint: 王が、自分の名前をわざわざ石に刻ませるのは、どんなことをしたとき？
right: ふたには、カンビュセスが「父アピス・オシリスのために、記念として花崗岩の大きな棺を作った」と刻まれています。王の名は二つ並びます。「上下エジプトの王メスティウラー、ラーの息子カンビュセス」。王は神アピスを「父」と呼び、子として棺を贈りました。前524年に葬られたアピスの墓碑にも、王がアピスの前にひざまずく姿が彫られています。この棺は、のちに大回廊のもとの入口をふさいでしまい、次の王ダレイオスの時代には、すぐ近くに新しい入口が掘られました。
wrong: 怒りの言葉でも、ひそかな埋葬の記録でもありません。ふたには、カンビュセスが「父アピス・オシリスのために、記念として花崗岩の大きな棺を作った」と刻まれています。王の名は「上下エジプトの王メスティウラー、ラーの息子カンビュセス」。この棺はのちに大回廊のもとの入口をふさぎ、次の王ダレイオスの時代に、すぐ近くへ新しい入口が掘られました。
:::

# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: eg_petra
    ……父のために、大きな棺を。そう、刻んである
- else:
    # speaker: eg_petra
    王が、父アピス・オシリスのために、大きな棺を作った。……そう、刻んであるの
}
# speaker: heroine
# reaction: heroine,surprised,question
父って……牛が、王さまの、お父さん？
# speaker: eg_petra
エジプトの王は、神の子なの。アピスは死ぬと、オシリスと一つになる。だから、『父アピス・オシリス』
# speaker: heroine
入口、ふさいじゃってるのは……
# speaker: eg_petra
棺が大きすぎたのね。次の王は、横に新しい入口を掘ったそうよ
# speaker: heroine
# reaction: heroine,happy,sweat
刺した牛を、お父さんって呼んで、入口がふさがるくらいの棺を……？
# speaker: narrator
ペトラは、しばらく、ふたの字を見ていた。それから、ゆっくり首を振った。
# speaker: eg_petra
いいえ。……待って。ヘロドトスが書いたのは、『現れたばかりの子牛』よ
-> eg_cairo_special_c_serapeum_claim ->
# speaker: narrator
ペトラは、肩に掛けた布の袋から、厚い紙挟みを出した。
# speaker: eg_petra
図書館で、写してきたの。ここから出た碑の訳と、ここを掘った人の本
# speaker: narrator
# exhibit: eg_exhibit_cairo_serapeum_mariette_plate
いちばん上は、古い本の挿し絵の写しだった。アーチの下の部屋に、大きな棺。そのふたの上に、石が、壁のように積み上げてある。
# speaker: eg_petra
1856年。この回廊を掘ったマリエットの本
# speaker: eg_petra
ふたの上の石は、墓を荒らした人たちが、さげすみの印に積んだんだろうって、彼は書いている
# speaker: eg_petra
牛の名前を削った碑も、たくさん出たの。字がまだ読めた時代に、わざわざ削ってる
# speaker: heroine
# reaction: heroine,worried,sweat
……名前まで
# speaker: eg_petra
その下に、碑の訳が何十枚。ダレイオスの碑も、あるわ。でも、ダレイオスは、カンビュセスの次の王。関係ないわね
# speaker: heroine
……ペトラさん。その紙挟み、見せてもらっていいですか
# speaker: heroine
# emotion: teasing
今度は、わたしが聞きます。……その話、どこに書いてあるんですか？
# speaker: narrator
ペトラは目を丸くした。それから、声を立てて笑った。笑い声が石の壁に跳ね返って、二重、三重になった。
# speaker: eg_petra
いい質問。……四十年、わたしが言う側だったのに
# speaker: eg_petra
どうぞ。出典は、全部ここにあるわ
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_serapeum
    # speaker: eg_petra
    その紙は、子牛がそのあとどうなったかを、教えてくれないわ
    # speaker: heroine
    子牛が、生まれて、それから……。生まれた年と、死んだ年が、書いてある紙
    -> stop
}
# background: eg_bg_cairo_serapeum
# speaker: narrator
{heroine_name}は、紙挟みから一枚を抜いて、棺のふたの横に並べた。
# speaker: heroine
ダレイオスの碑のアピス。生まれたのは、『メスティウラー王の5年』って書いてあります
# speaker: heroine
それで、このふた。『上下エジプトの王メスティウラー、ラーの息子カンビュセス』
# speaker: eg_petra
……メスティウラー
# speaker: heroine
# emotion: serious
サッカラの王さまも、名前が二つあったんです。ジェセルと、ネチェリケト。だから、もしかしたらって
# speaker: heroine
# emotion: smile
メスティウラーは、カンビュセスの、エジプトでの名前。……同じ人なんです
# speaker: heroine
カンビュセスの5年に生まれた子牛は、8年3か月と5日生きて、ダレイオスの4年に死んでる
# speaker: heroine
刺されて死んだんじゃなくて、大人になるまで、生きてたんです
# speaker: eg_petra
アピスは、いつも一頭だけ。前のアピスが死んで、次に見つかったのが、カンビュセスの年に生まれた子牛……
# speaker: eg_petra
ヘロドトスの子牛は、八年、生きていた
# speaker: narrator
ペトラは紙を受け取ると、眼鏡を額に押し上げて、字に顔を近づけた。長いこと、そうしていた。
# speaker: eg_petra
名前の所は、欠けた字を補った読み。……でも、補ったのは、ちゃんとした学者よ。出典もある
# speaker: eg_petra
……Ach
# speaker: eg_petra
典拠ファイル。図書館ではね、同じ人の、ちがう名前を、一枚のカードでつなぐの。『メスティウラー　→カンビュセスを見よ』って
# speaker: eg_petra
四十年、毎日そのカードを引いてきたのに。……ヘロドトスをひいきして、引くのを忘れたわ
# speaker: heroine
# reaction: heroine,happy,music
ペトラさんでも、忘れるんだ
# speaker: eg_petra
ひいきは、目録の大敵よ。……覚えておきなさい
# speaker: eg_petra
なら、今度はわたしが聞く番。ペルシアから来た王が、どうして、エジプトの名前を持っているの？

::: quiz eg_cairo_serapeum_mesutire
difficulty: hard
question: 「ペルシアから来た王が、どうしてエジプトの名前を持っているの？」と、女の人が首をかしげます。カンビュセスに「メスティウラー」というエジプトの王の名を付けたのは、誰だったのでしょう？
answer: 王が自分で、ペルシアの言葉の名前を、エジプトの字に写させた。
answer: エジプトの神官で医者だった男が、王のために、エジプトの名前を作った。
answer: ギリシアのヘロドトスが、本の中で、王をそう呼んだ。
correct: 2
hint: エジプトの王には、エジプトの言葉の名前が要った。その名前の作り方を知っていたのは、誰？
right: 名前を作ったのは、ウジャホルレスネトというエジプトの人です。サイスの女神ネイトの神官で、医者で、前の王たちの時代には船団を率いていました。彼は自分の像に、カンビュセスの王の名を作ったと刻ませています。「メスティウラー」は「ラーの子孫」という意味。ほかに、「二つの国を一つにする者」というホルスの名も作りました。異国の王は、エジプトの人の手で、エジプトの王の名前をもらったのです。その像は今、ヴァチカン美術館にあります。
wrong: 王が自分で付けたのでも、ヘロドトスが付けたのでもありません。サイスの女神ネイトの神官で、医者だったエジプトの人、ウジャホルレスネトが、自分の像に、カンビュセスの王の名を作ったと刻ませています。「メスティウラー」は「ラーの子孫」という意味です。
:::

# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: eg_petra
    エジプトの人が、名前を作ったのね。……異国の王のために
- else:
    # speaker: eg_petra
    名前を作ったのは、エジプトの神官で、お医者さん。ウジャホルレスネトという人
}
# speaker: eg_petra
ラーの子孫。……ペルシアから来た王が、エジプトの言葉で、太陽の神の子孫と呼ばれた
# speaker: heroine
その名前で、牛を『お父さん』って呼んだんだ
# speaker: eg_petra
そう思って読むと、ふたの字が、少しちがって見えるわね
{
- quiz_score == 3:
    # speaker: eg_petra
    三つとも。……あなた、図書館の、相談の窓口に座らない？
- quiz_score == 2:
    # speaker: eg_petra
    二つ。いい読み手ね。一つ外すくらいの人のほうが、人の質問に、やさしいの
- else:
    # speaker: eg_petra
    ……いいのよ。わたしだって今日、カードを一枚、引き忘れた
}
# speaker: narrator
ペトラはポケットから黄色い付箋の束を出して、新しい一枚をはがし、紙挟みを下敷きにして、何か書きはじめた。
# speaker: narrator
# letter: card
三巻二十九章　子牛は、八年生きた（ダレイオスの碑）。メスティウラー　→カンビュセスを見よ（棺のふた）
# speaker: eg_petra
でもね。ヘロドトスは、うそをついたんじゃないと思うの
# speaker: narrator
ペトラは本を、ずっと前の頁まで戻した。
# speaker: eg_petra
二巻の、ここ。『ここまでは、わたしが自分で見て、考えて、調べたこと。ここからは、聞いたとおりに書く』
# speaker: eg_petra
王が狂った話にも、『エジプトの人たちが言うには』って、書き添えてある。……聞いた話だって、ちゃんと書いてるのよ
# speaker: eg_petra
話した人の側にも、わけがあったのかもしれない
# speaker: eg_petra
カンビュセスは神殿に入るお金を減らした、と、エジプトの古い年代記にあるの。王を悪く言いたい人は、いたでしょうね
# speaker: heroine
# emotion: smile
階段ピラミッドで会った、ガイドのマルワさん。そのお父さんも、そうでした
# speaker: heroine
# emotion: smile
十七年、口で案内してきたけど、自分の目で見たことは一度もなかったって。……ちゃんと、言ってた
# speaker: eg_petra
正直な案内人ね。ヘロドトスと、気が合いそう
{ cond("flag eg_letter_read_1"):
    # speaker: heroine
    # emotion: serious
    ナビーラさんの手紙も、そうだった。読めた所と、にじんでて推した所が、あって
    # speaker: eg_petra
    推した所には、印を。あとで、自分が助かるわ
}
# speaker: eg_petra
それに、ヘロドトスの味方をする学者も、まだいるの。三十年ほど前にも、子牛は本当に刺された、という論文が出ている
# speaker: eg_petra
だから、この付箋は、はがせる糊。……さあ、署名を
# speaker: heroine
# reaction: heroine,surprised,question
署名？
# speaker: eg_petra
見つけた人の名前を、付箋に残すの。わたしの決まり。……今、決めたけど
# speaker: narrator
{heroine_name}はペンを受け取って、付箋の端に、自分の名前を小さく書いた。そのすぐ横に、ペトラが細い字で、名前を並べた。
# speaker: eg_petra
共著ね
# speaker: heroine
# reaction: heroine,happy,sparkle
共著……！
# speaker: narrator
付箋を三巻の頁に貼ると、ペトラは、紙挟みのいちばん下の一枚を抜いた。
# speaker: eg_petra
最後に、ここだけ読ませて。マリエットの本の、九ページ。この旅で、いちばん読みたかった所
# speaker: eg_petra
ラムセス2世の時代に壁でふさいだ部屋が一つ、荒らされずに残っていたの。マリエットは、それを、そのまま見つけた
# speaker: eg_petra
戸口をふさいだ壁の、最後の石。それを閉めたエジプト人の指の跡が、まだ漆喰に残っていた。部屋の隅の砂には、はだしの足跡
# speaker: heroine
# emotion: surprised
……足跡
# speaker: eg_petra
『砂漠でひとり、四年も暮らすなんて、とこわがる旅の人もいるだろう』
# speaker: eg_petra
『でも、こういう発見は、ほかのすべてが消えてしまうほどの気持ちを残す』
# speaker: eg_petra
『そして人は、それを、いつまでも、もう一度味わいたくなる』
# speaker: eg_petra
彼の言葉よ。……出典つきの
# speaker: narrator
誰も、しゃべらなかった。回廊のどこかで、ほかの客の足音が、ゆっくり遠ざかっていった。
# speaker: heroine
最後に石を閉めた人の、指……。その人の名前は、どこにも書いてないんですね
# speaker: eg_petra
ええ。でも、指の跡は、ちゃんと出典になったわ
# speaker: eg_petra
……ところで。あなたたち二人の話は、どこかに書いてあるの？
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy_deep,blush
    ……今、書いてる途中です
    # speaker: eg_petra
    なら、完結を待つわ。図書館は、気が長いの
- else:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    えっ。……どこにも、書いてないです
    # speaker: eg_petra
    出典のない話ね。いちばん、自由な種類よ
}
# speaker: narrator
ペトラは、緑の付箋を一枚はがして、{heroine_name}の手のひらにのせた。
# speaker: eg_petra
旅のあいだに、当たりを一つ見つけたら、貼りなさい。……出典は、自分で
# speaker: narrator
# leave: enemy
ペトラは本を抱え直し、回廊の奥へ歩いていった。次の部屋の前で、また、ぱらり、と頁をめくる音がした。
# speaker: heroine
# emotion: smile
……ばちが当たる話、ちょっと好きだったけどな
# speaker: narrator
{heroine_name}は、手のひらの緑の付箋を見ていた。それから、こちらの手から入場券を抜き取って、その端に、ぺたりと貼った。
# speaker: heroine
# emotion: teasing
今日の、当たり
* [「何が当たりだったの？」 # option: ask_hit]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing_big
    出典は、まだ内緒
* [「ヘロドトスにも、もう一枚あげたかったね」 # option: herodotus]
    # rel: affection +1
    # speaker: heroine
    # emotion: happy
    ね。三角、当てたもんね。……緑が一枚だけじゃ、さみしいよ
* [付箋がはがれないように、入場券を財布の内側にしまう # option: keep_ticket]
    # rel: trust +1
    # speaker: narrator
    入場券を、財布の内側に、そっとしまった。{heroine_name}はそれを見て、少しだけ目をそらした。
    # speaker: heroine
    # emotion: shy
    ……はがさないんだ
-
# speaker: narrator
# ambience: default
坂を上ると、砂の照り返しが目にしみた。回廊の口から、まだかすかに、頁をめくる音が聞こえる気がした。
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_serapeum_claim ===
# background: eg_bg_cairo_serapeum
# speaker: eg_petra
この棺は、その前の、年をとったアピスのため。カンビュセスが刺したのは、そのあとに現れた、新しい子牛
# speaker: eg_petra
子牛は傷で死んで、王に隠れて葬られた。だから、カンビュセスの時代に生まれたアピスの記録は、どこにも残っていない
# speaker: eg_petra
……ヘロドトスは、まだ負けていないわ
->->
