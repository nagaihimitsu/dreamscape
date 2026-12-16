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
description: サッカラの砂の下にある、聖なる牛アピスの墓の回廊。付箋だらけの古い本を手にして、石の棺を見上げている人がいる。
image_asset: eg_img_cairo_serapeum_mariette_plate
clues: eg_clue_cairo_serapeum_lid eg_clue_cairo_serapeum_darius_stela eg_clue_cairo_serapeum_herodotus eg_clue_cairo_serapeum_marks eg_clue_cairo_serapeum_scratched
:::

::: clue eg_clue_cairo_serapeum_lid
observation: cairo_serapeum
kind: document
title: カンビュセスの棺のふた
description: 大回廊のもとの入口をふさいでいる、灰色の花崗岩の棺。ふたには「上下エジプトの王メスティウラー、ラーの息子カンビュセスが、父アピス・オシリスのために、記念として花崗岩の大きな棺を作った」と刻まれている。
:::

::: clue eg_clue_cairo_serapeum_darius_stela
observation: cairo_serapeum
kind: document
title: ダレイオスの4年の碑
description: ダレイオス王の治世の4年目に死んだアピスの碑。「このアピスは、メスティウラー王の5年に生まれ、プタハの神殿に迎えられた。生きた年月は、8年3か月と5日」と書いてある。王の名前の所は欠けていて、学者が字を補って読んでいる。（ペトラの紙挟みにあった訳から）
:::

::: clue eg_clue_cairo_serapeum_herodotus
observation: cairo_serapeum
kind: document
title: ヘロドトス『歴史』3巻
description: ペルシアの王カンビュセスは、現れたばかりの子牛のアピスの腿を、短剣で刺した。子牛はその傷がもとで死に、神官たちは王に知られないように葬った。のちに王も、自分の剣で同じ腿を傷つけて死んだ。ヘロドトスは、そう書いている。
:::

::: clue eg_clue_cairo_serapeum_marks
observation: cairo_serapeum
kind: document
title: アピスの印
description: ヘロドトスによれば、アピスは体が黒く、額に白い三角があり、背中に鷲のような形、尾の毛は二重で、舌の下に甲虫の形がある。母牛は天から降りた光で身ごもり、その後は子を産まない。アピスは、いつも一頭だけだった。
:::

::: clue eg_clue_cairo_serapeum_scratched
observation: cairo_serapeum
kind: document
title: 削られた名前
description: この回廊が荒らされはじめたのは、まだヒエログリフを読める人がいた時代だった。多くの碑から、牛の名前が削り取られている。棺のふたの上には、石が壁のように積み上げられていた。
:::

::: exhibit eg_exhibit_cairo_serapeum_apis_bronze
name: アピスの青銅の小像
place: ニューヨークのメトロポリタン美術館
description: 聖なる牛アピスをかたどった、青銅の小さな像です。末期王朝からプトレマイオス朝の時代（前664〜前30年）に作られました。高さ10.8センチ、長さ12.6センチです。
description: 角のあいだに、太陽の円盤と、鎌首をもたげたコブラをのせています。額には三角の形が刻まれ、背中には四角い掛け布のような線が残っています。
description: ヘロドトスは、アピスの印として、黒い体と額の白い三角を挙げています。
photo_note: メトロポリタン美術館が公開している写真です（04.2.486）
image: eg_img_cairo_serapeum_apis_bronze
:::

::: exhibit eg_exhibit_cairo_serapeum_mariette_plate
name: アピスの墓の部屋（1856年の挿し絵）
place: サッカラのセラペウム（マリエットの本の図版）
description: この回廊を発掘したマリエットが、1856年に出した本の図版です。アピスの墓の、脇にある部屋の一つを描いています。
description: まん中に、磨いた花崗岩の大きな棺があります。マリエットは、こうした棺がアマシス王の時代から墓のあちこちに置かれていて、部屋は全部で六十四あると書きました。
description: 棺のふたの上には、石が壁のように積み上げられています。マリエットは、墓を荒らした人たちが中の牛を壊したあと、さげすみの印として積んだのだろう、と書いています。
photo_note: Internet Archive が公開している、マリエット『セラペウムの発掘で見つけた記念物と素描の選集』（1856年）の図版です
image: eg_img_cairo_serapeum_mariette_plate
:::

// ───── 観光案内（頭の札のない普通の knot。場面が最初に呼ぶ）。坂、入口の脇のふた、回廊と部屋の棺。
// クイズの答え（アピスの選び方・ふたの字・王の名）は言わない。彼女の問い「どんな牛だったら」で止める。
=== eg_cairo_serapeum_guide ===
# background: eg_bg_cairo_serapeum
# speaker: narrator
砂の台地の一か所が、深く切りこまれていた。そこから、地面の下へ下りていく坂道が続いている。
# speaker: narrator
坂を下りきった所の岩に、四角い入口があった。その脇に、大人の背丈ほどもある石の板が、横に寝かせて置いてある。
# speaker: narrator
石の板の表には、字の列がうっすらと残っていた。
# speaker: heroine
# emotion: surprised
これ、何かのふたかな？　ふただけが、外に置いてあるね
# speaker: narrator
入口をくぐると、急に空気がひんやりした。外の日差しの熱さが、背中のうしろに遠ざかっていく。
# speaker: narrator
天井の高い通路が、まっすぐ奥へ延びていた。
# speaker: narrator
通路の左右には、ところどころに四角い部屋が口を開けていた。
# speaker: narrator
どの部屋にも、黒っぽい石の箱が一つずつ、電灯に照らされて置いてある。
# speaker: heroine
一つ、二つ、三つ……。どの部屋にも、一つずつあるね
# speaker: narrator
部屋の床は、通路よりずっと低い所にある。石の箱は、その床にはめこむように据えてあった。
# speaker: narrator
どれも、人が何人も入れそうなほど大きい。
# speaker: heroine
# emotion: serious
# term: eg_term_apis
ここは、聖なる牛のお墓なんだって。アピスっていう名前の牛
# speaker: heroine
牛一頭のために、こんなに大きな箱を作ったんだ。……どんな牛だったら、ここまでしてもらえるんだろう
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
三つ目の部屋の前まで来たとき、ぱらりと紙をめくる音がした。
# speaker: narrator
白い髪の女の人が、石の箱を見上げながら、分厚い本を開いていた。本の頁のあいだから、黄色い付箋が何枚も飛び出している。
# speaker: eg_petra
# unnamed
……schwarz. Auf der Stirn, ein weißes Dreieck……
# speaker: narrator
女の人は、知らない言葉で、本を小さな声で読み上げていた。ひとこと読むたびに顔を上げて、石の箱を見ている。
# speaker: narrator
{heroine_name}がこちらに顔を寄せて、小声で言った。
# speaker: heroine
# reaction: heroine,surprised,question
見て、あの本。付箋だらけだね……
# speaker: eg_petra
# unnamed
付箋は、十一枚よ
# speaker: heroine
# reaction: heroine,surprised_big,sweat
えっ。……聞こえてました？
# speaker: eg_petra
# introduce: eg_petra
地下は、声がよく響くのよ。ペトラです。ドイツから来たの。四十年間、町の図書館で本の番をしていたわ
# speaker: eg_petra
この付箋はね、この本の間違いを見つけた数なの
# speaker: narrator
ペトラは本の表紙をこちらに向けた。古い布張りの表紙で、金の字がすり減っている。
# speaker: eg_petra
# term: eg_term_herodotus
ヘロドトスの『歴史』よ。二千四百年ほど前に、ギリシアの人がエジプトまで旅をして書いた本
# speaker: eg_petra
これが、わたしの旅の案内書
# speaker: heroine
# reaction: heroine,surprised,exclamation
二千四百年前の案内書……！
# speaker: eg_petra
いちばん古くて、いちばん面白い案内書よ。ただ、ときどき、ひどく間違っているの
# speaker: eg_petra
だから、書いてある場所へ行って確かめるの。違っていたら、黄色い付箋。合っていたら、緑の付箋
# speaker: heroine
じゃあ、緑の付箋は……？
# speaker: eg_petra
まだ、一枚もないわ
# speaker: eg_petra
黄色は、今朝も市場で二枚増えたところ
# speaker: eg_petra
ヘロドトスによると、エジプトでは市場で物を売るのは女の人で、男の人は家で布を織っているんですって
# speaker: eg_petra
それから、荷物を運ぶときは、男の人は頭にのせて、女の人は肩にかつぐ、って
# speaker: heroine
# emotion: teasing
それで、今朝の市場はどうでした？
# speaker: eg_petra
# term: eg_term_bread_bicycle
売っていたのは、ほとんど男の人だったわ。パンを並べた板を頭にのせて、自転車で走っていく人もいた。……それも、男の人
# speaker: heroine
# reaction: heroine,happy,music
頭にのせるほうは、当たってますね
# speaker: eg_petra
半分だけ当たっているのは、当たりに数えないの。わたしの決まりよ
# speaker: narrator
ペトラはすました顔で言った。でも、目じりだけは笑っている。
# speaker: eg_petra
この本ね、図書館でいちばん長いあいだ、誰にも借りられなかった本なの
# speaker: eg_petra
1974年に貸し出されたのを最後に、ずっと棚にあったのよ
# speaker: eg_petra
仕事の最後の日に、わたしが借りたの。返すのは、旅から帰ってからよ
# speaker: heroine
# emotion: smile
本にとっては、ずいぶん久しぶりのお客さんですね
# speaker: eg_petra
五十二年ぶりよ。……数字は、正確にね
# speaker: heroine
# term: eg_term_apis
アピスって、神さまの牛なんですよね。生きている神さまだって
# speaker: eg_petra
その話、どこに書いてあるの？
# speaker: heroine
# reaction: heroine,surprised,sweat
えっ。……入口の看板に、書いてありました
# speaker: eg_petra
看板ね。いい出典だわ
# speaker: narrator
ペトラはうれしそうにうなずいた。どうやら、本気でほめているらしい。
# speaker: eg_petra
# term: eg_term_ptah
# term: eg_term_memphis
そう。アピスは、メンフィスの神プタハが、生きた牛の姿になったもの。神殿で暮らしていた、本物の牛よ
# speaker: eg_petra
……そして、アピスはいつも一頭だけ
# speaker: eg_petra
じゃあ、問題。一頭しかいない神さまが死んだら、次の一頭はどうやって見つける？　ヘロドトスは、そのことも書いているわ

::: quiz eg_cairo_serapeum_apis_marks
difficulty: easy
question: 「アピスは、いつも一頭だけ。前のアピスが死んだら、次の一頭はどうやって見つけたと思う？」と、ペトラが本の頁を押さえて聞きます。神官たちは、次のアピスをどうやって見つけたのでしょう？
answer: 神殿で育てている子牛の中から、くじで選んだ。
answer: 決まった印のある子牛を、探して見つけた。
answer: 前のアピスの子どもが、そのまま跡を継いだ。
correct: 2
hint: 「一頭だけ」の神さまなら、ほかの牛と見分ける方法があったはず。体を見れば分かるもの。
right: 神官たちは、決まった印のある子牛を探しました。ヘロドトスは、その印をこう書いています。体は黒く、額に白い三角があり、背中に鷲のような形、尾の毛は二重で、舌の下に甲虫（スカラベ）の形がある。母牛は天から降りた光で身ごもり、その後は子を産まない、とも書いています。見つかった子牛は、メンフィスのプタハの神殿に迎えられ、神として暮らしました。
wrong: くじでも、跡継ぎでもありません。神官たちは、決まった印のある子牛を探しました。ヘロドトスによれば、体は黒く、額に白い三角があり、背中に鷲のような形、尾の毛は二重で、舌の下に甲虫（スカラベ）の形がある。母牛は天から降りた光で身ごもる、とも書いています。
:::

# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: eg_petra
    そう。印で探したの。くじでも、親から子へ継ぐのでもなくて
- else:
    # speaker: eg_petra
    印よ。決まった印のある子牛を、探して見つけたの
}
# speaker: eg_petra
体が黒くて、額に白い三角。背中に鷲の形があって、尾の毛は二重。舌の下には、甲虫の形
# speaker: heroine
# reaction: heroine,surprised,question
舌の下まで調べるんだ……
# speaker: eg_petra
見つかった子牛は神殿に迎えられて、お嫁さんの牝牛を何頭もそろえてもらったそうよ
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
お嫁さんが、何頭も！？
# speaker: eg_petra
神さまですもの。……それから、母牛は空から降りた光で身ごもるんですって
# speaker: eg_petra
そこは確かめようがないから、付箋は貼らないの
# speaker: heroine
# emotion: happy
ふふ。光の話は、見逃してあげるんだ
# speaker: eg_petra
確かめられない所には、貼らない。それも、わたしの決まりよ
# speaker: narrator
ペトラは、本に挟んでいたカードを抜き出した。しおりの代わりにしていたらしい。
# speaker: narrator
# exhibit: eg_exhibit_cairo_serapeum_apis_bronze
それは、小さな青銅の牛の像の写真だった。青銅は緑色にさびていて、牛は角のあいだに丸い円盤をのせている。
# speaker: eg_petra
ニューヨークの美術館が公開している写真よ。昔、図書館の同僚が、葉書の大きさに印刷してくれたの
# speaker: eg_petra
……この場所で、本と見比べたくて
# speaker: narrator
# exhibit: eg_exhibit_cairo_serapeum_apis_bronze # exhibit_focus: 0.32 0.28 0.1 0.12
牛の額には、三角の形がくっきりと刻まれていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
三角……！　ヘロドトス、当たってる！
# speaker: eg_petra
……当たってるわね
# speaker: narrator
ペトラは、しばらく写真を見つめていた。それから、上着のポケットから緑の付箋の束を出した。まだ一枚も使っていない束だった。
# speaker: eg_petra
緑の、一枚目よ。……誰が貼る？
* [彼女に貼ってもらう # option: heroine_sticks]
    # speaker: narrator
    {heroine_name}は両手で付箋を受け取って、本の三巻の頁に貼った。付箋は少し斜めになった。
    # speaker: heroine
    # reaction: heroine,shy,sweat
    ……曲がっちゃった
    # speaker: eg_petra
    初めての緑だもの。少し曲がっているくらいが、ちょうどいいの
* [自分で貼る # option: player_sticks]
    # speaker: narrator
    付箋を受け取って、三巻の頁にまっすぐ貼った。
    # speaker: heroine
    # emotion: teasing
    まっすぐだ。……几帳面だね
    # speaker: eg_petra
    図書館の仕事に向いている手ね
* [ペトラさんに貼ってもらう # option: petra_sticks]
    # speaker: eg_petra
    では、わたしが貼るわ。四十年分の、慣れた手つきでね
    # speaker: narrator
    ペトラは、頁の端にぴったりそろえて、すっと貼った。{heroine_name}が、小さく拍手した。
-
# speaker: eg_petra
これで、黄色が十一枚、緑が一枚。……今日のヘロドトスは、冴えているわね
# speaker: narrator
ペトラは本を抱え直して、回廊の奥へ歩き出した。
# speaker: eg_petra
次は、三巻の二十七章。この回廊で、いちばん読みたかった所よ
# speaker: eg_petra
# term: eg_term_cambyses
# term: eg_term_persia
カンビュセスという、ペルシアの王の話。エジプトを攻め取って、エジプトの王にもなった人よ
# speaker: eg_petra
ヘロドトスによると、王が遠征でたくさんの兵を失ってメンフィスに戻ってくると、町じゅうがお祭りをしていたの
# speaker: eg_petra
新しいアピスが現れたからよ
# speaker: eg_petra
王は、町の人たちが自分の負けを喜んでいるのだと思って、怒ったの
# speaker: eg_petra
子牛を連れてこさせて、短剣を抜いた。お腹を狙って……刺したのは、腿だった
# speaker: eg_petra
そして、王は笑ったの。『血も肉もあって、刃物で傷がつく神か。エジプト人には、ちょうどいい神だな』
# speaker: heroine
# reaction: heroine,worried,sweat
……ひどい
# speaker: eg_petra
子牛は、その傷がもとで死んだ。神官たちは、王に知られないように、こっそり葬った。……と、書いてあるわ
# speaker: eg_petra
続きもあるわ。そのあと王は、馬に飛び乗ったはずみに、剣の鞘の先が外れて、自分の剣で腿を刺してしまうの
# speaker: eg_petra
アピスを刺したのと、同じ所をね
# speaker: heroine
# reaction: heroine,surprised,exclamation
ばちが当たったんだ……
# speaker: eg_petra
そう書いてあるわ。……でも、話がうますぎるのよ
# speaker: eg_petra
四十年、本の番をしていて覚えたことがあるの。うますぎる話は、たいてい、あとから誰かが手を加えた話よ
# speaker: heroine
じゃあ、黄色の付箋ですか？
# speaker: eg_petra
……どうかしら。今日のヘロドトスは、額の三角を当てたもの
# speaker: narrator
ペトラは本を胸に抱いた。ひいきの選手をかばうような手つきだった。
# speaker: narrator
通路の途中で、ペトラが足を止めた。
# speaker: narrator
# term: eg_term_granite
そこには、灰色の花崗岩の棺が一つ、昔の入口だった所をふさぐように置かれていた。そのふたに、字の列が刻まれている。
# speaker: eg_petra
ここよ。この棺のふたに、その王の名前が刻まれているの
# speaker: heroine
# reaction: heroine,surprised,question
牛を刺した王さまの名前が、牛のお墓にあるんですか？

::: quiz eg_cairo_serapeum_cambyses_lid
difficulty: medium
question: 灰色の花崗岩の棺のふたに、字の列が刻まれています。「牛を刺した王の名前が、ここに刻まれているの」と、ペトラがささやきます。ペルシアの王カンビュセスの名前といっしょに、このふたには何と刻まれているでしょう？
answer: 王が、父アピス・オシリスのために、花崗岩の大きな棺を作った。
answer: 王の剣で死んだ子牛を、神官たちがここに葬った。
answer: この棺を開ける者には、アピスの怒りが下る。
correct: 1
hint: 王が、自分の名前をわざわざ石に刻ませるのは、どんなことをしたとき？
right: ふたには、カンビュセスが「父アピス・オシリスのために、記念として花崗岩の大きな棺を作った」と刻まれています。王の名前は二つ並んでいます。「上下エジプトの王メスティウラー、ラーの息子カンビュセス」。王は神アピスを「父」と呼び、子として棺を贈ったのです。前524年に葬られたアピスの墓碑にも、王がアピスの前にひざまずく姿が彫られています。この棺は、のちに大回廊のもとの入口をふさいでしまい、次の王ダレイオスの時代に、すぐ近くへ新しい入口が掘られました。
wrong: 怒りの言葉でも、こっそり葬った記録でもありません。ふたには、カンビュセスが「父アピス・オシリスのために、記念として花崗岩の大きな棺を作った」と刻まれています。王の名前は「上下エジプトの王メスティウラー、ラーの息子カンビュセス」。この棺はのちに大回廊のもとの入口をふさいでしまい、次の王ダレイオスの時代に、すぐ近くへ新しい入口が掘られました。
:::

# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: eg_petra
    ……父のために、大きな棺を作った。そう刻んであるわね
- else:
    # speaker: eg_petra
    # term: eg_term_osiris
    王が、父アピス・オシリスのために、大きな棺を作った。……そう刻んであるの
}
# speaker: heroine
# reaction: heroine,surprised,question
父って……牛が、王さまのお父さんなんですか？
# speaker: eg_petra
# term: eg_term_osiris
エジプトの王は、神の子とされていたの。アピスは死ぬと、オシリスの神と一つになる。だから『父アピス・オシリス』と呼んだのよ
# speaker: heroine
この棺が入口をふさいじゃってるのは……？
# speaker: eg_petra
棺が大きすぎたのね。次の王は、すぐ横に新しい入口を掘ったそうよ
# speaker: heroine
# reaction: heroine,happy,sweat
自分が刺した牛を『お父さん』って呼んで、入口がふさがるくらい大きな棺を贈ったの……？
# speaker: narrator
ペトラはしばらく、ふたの字を見ていた。それから、ゆっくり首を横に振った。
# speaker: eg_petra
いいえ、待って。ヘロドトスが書いたのは、『現れたばかりの子牛』よ
-> eg_cairo_special_c_serapeum_claim ->
# speaker: narrator
ペトラは、肩に掛けた布の袋から、厚い紙挟みを出した。
# speaker: eg_petra
図書館で写してきたの。ここで見つかった碑の訳と、ここを発掘した人の本よ
# speaker: narrator
# exhibit: eg_exhibit_cairo_serapeum_mariette_plate
いちばん上は、古い本の挿し絵の写しだった。アーチの下の部屋に、大きな棺が描かれている。
# speaker: narrator
そのふたの上には、石が壁のように積み上げてあった。
# speaker: eg_petra
# term: eg_term_mariette
1856年に出た、マリエットの本よ。この回廊を発掘した人
# speaker: eg_petra
ふたの上の石は、墓を荒らした人たちが、さげすみの印として積んだんだろうって、彼は書いているわ
# speaker: eg_petra
# term: eg_term_hieroglyph
牛の名前を削り取った碑も、たくさん見つかったの。まだヒエログリフを読める人がいた時代に、わざわざ削ってあるのよ
# speaker: heroine
# reaction: heroine,worried,sweat
……名前まで削ったんだ
# speaker: eg_petra
# term: eg_term_darius
その下に、碑の訳が何十枚もあるわ。ダレイオスの碑もある
# speaker: eg_petra
でも、ダレイオスはカンビュセスの次の王だから、関係ないわね
# speaker: heroine
……ペトラさん。その紙挟み、見せてもらっていいですか
# speaker: heroine
# emotion: teasing
今度は、わたしが聞きます。……その話、どこに書いてあるんですか？
# speaker: narrator
ペトラは目を丸くした。それから、声を立てて笑った。笑い声が石の壁に跳ね返って、何重にも響いた。
# speaker: eg_petra
いい質問ね。……四十年間、それを言うのはわたしのほうだったのに
# speaker: eg_petra
どうぞ。出典は、全部ここにあるわ
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_serapeum
    # speaker: eg_petra
    その紙は、子牛がそのあとどうなったかを、教えてくれないわ
    # speaker: heroine
    子牛が生まれて、それから……。生まれた年と死んだ年が書いてある紙を、探せばいいんだ
    -> stop
}
# background: eg_bg_cairo_serapeum
# speaker: narrator
{heroine_name}は紙挟みから一枚を抜き出して、棺のふたの横に並べた。
# speaker: heroine
このダレイオスの碑のアピスは、『メスティウラー王の5年』に生まれたって書いてあります
# speaker: heroine
# term: eg_term_ra
それから、このふたには『上下エジプトの王メスティウラー、ラーの息子カンビュセス』って刻んであります
# speaker: eg_petra
……メスティウラー
# speaker: heroine
# emotion: serious
# term: eg_term_djoser
サッカラの階段ピラミッドの王さまも、名前が二つあったんです。ジェセルとネチェリケト。だから、もしかしたらって思って
# speaker: heroine
# emotion: smile
メスティウラーは、カンビュセスのエジプトでの名前。……二つとも、同じ王さまの名前なんです
# speaker: heroine
カンビュセスが王になって5年目に生まれた子牛は、8年3か月と5日生きて、ダレイオス王の4年目に死んでるんです
# speaker: heroine
刺されて死んだんじゃなくて、大人になるまでちゃんと生きてたんです
# speaker: eg_petra
アピスは、いつも一頭だけ。前のアピスが死んで、次に見つかったのが、カンビュセスの時代に生まれたこの子牛……
# speaker: eg_petra
ヘロドトスの話の子牛は、八年も生きていた
# speaker: narrator
ペトラは紙を受け取ると、眼鏡を額に押し上げて、字に顔を近づけた。そのまま、長いこと読んでいた。
# speaker: eg_petra
王の名前の所は、欠けた字を補って読んだものね。……でも、補ったのはちゃんとした学者よ。出典もある
# speaker: eg_petra
……Ach
# speaker: eg_petra
典拠ファイルよ。図書館ではね、同じ人のちがう名前を、一枚のカードでつなぐの
# speaker: eg_petra
『メスティウラー　→カンビュセスを見よ』って
# speaker: eg_petra
四十年、毎日そのカードを引いてきたのに。……ヘロドトスをひいきして、今日は引くのを忘れたわ
# speaker: heroine
# reaction: heroine,happy,music
ペトラさんでも、忘れるんだ
# speaker: eg_petra
ひいきは、目録づくりの大敵よ。……覚えておきなさい
# speaker: eg_petra
それなら、今度はわたしが聞く番ね。ペルシアから来た王が、どうしてエジプトの名前を持っているの？

::: quiz eg_cairo_serapeum_mesutire
difficulty: hard
question: 「ペルシアから来た王が、どうしてエジプトの名前を持っているの？」と、ペトラが首をかしげます。カンビュセスに「メスティウラー」というエジプトの王としての名前を付けたのは、誰だったのでしょう？
answer: 王が自分で、ペルシアの言葉の名前を、エジプトの字に写させた。
answer: エジプトの神官で医者だった男が、王のために、エジプトの名前を作った。
answer: ギリシアのヘロドトスが、本の中で、王をそう呼んだ。
correct: 2
hint: エジプトの王には、エジプトの言葉の名前が要った。その名前の作り方を知っていたのは、誰？
right: 名前を作ったのは、ウジャホルレスネトというエジプトの人です。サイスの町の女神ネイトに仕える神官で、医者でもあり、前の王たちの時代には船団を率いていました。彼は自分の像に、カンビュセスの王としての名前を自分が作った、と刻ませています。「メスティウラー」は「ラーの子孫」という意味です。ほかに、「二つの国を一つにする者」という名前（ホルス名）も作りました。異国の王は、エジプトの人の手で、エジプトの王の名前をもらったのです。その像は今、ヴァチカン美術館にあります。
wrong: 王が自分で付けたのでも、ヘロドトスが付けたのでもありません。サイスの町の女神ネイトに仕える神官で、医者でもあったエジプトの人、ウジャホルレスネトが、カンビュセスの王としての名前を自分が作った、と自分の像に刻ませています。「メスティウラー」は「ラーの子孫」という意味です。
:::

# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: eg_petra
    エジプトの人が、異国の王のために名前を作ったのね
- else:
    # speaker: eg_petra
    # term: eg_term_udjahorresnet
    名前を作ったのは、エジプトの神官で、お医者さんでもあった人。ウジャホルレスネトという人よ
}
# speaker: eg_petra
メスティウラーは『ラーの子孫』という意味。……ペルシアから来た王が、エジプトの言葉で『太陽の神の子孫』と呼ばれたのね
# speaker: heroine
その名前の王さまが、牛を『お父さん』って呼んだんだ
# speaker: eg_petra
そう思って読むと、ふたの字が、少しちがって見えるわね
{
- quiz_score == 3:
    # speaker: eg_petra
    三問とも正解ね。……あなた、図書館の相談の窓口で働かない？
- quiz_score == 2:
    # speaker: eg_petra
    二問正解。いい読み手ね。一つ外すくらいの人のほうが、人の質問にやさしく答えられるの
- else:
    # speaker: eg_petra
    ……いいのよ。わたしだって今日は、カードを一枚引き忘れたもの
}
# speaker: narrator
ペトラはポケットから黄色い付箋の束を出して、新しい一枚をはがした。紙挟みを下敷きにして、何か書きはじめる。
# speaker: narrator
# letter: card
三巻二十九章　子牛は、八年生きた（ダレイオスの碑）。メスティウラー　→カンビュセスを見よ（棺のふた）
# speaker: eg_petra
でもね。ヘロドトスは、うそをついたんじゃないと思うの
# speaker: narrator
ペトラは、本をずっと前の頁までめくり戻した。
# speaker: eg_petra
二巻のここを見て。『ここまでは、わたしが自分で見て、考えて、調べたこと。ここからは、聞いたとおりに書く』
# speaker: eg_petra
アピスを刺した王が狂った、という話にも、『エジプトの人たちが言うには』って書き添えてあるの
# speaker: eg_petra
人から聞いた話だって、ちゃんと書いているのよ
# speaker: eg_petra
その話をした人たちにも、わけがあったのかもしれないわ
# speaker: eg_petra
エジプトの古い年代記には、カンビュセスが神殿へのお金を減らした、と書いてあるの
# speaker: eg_petra
王を悪く言いたい人は、いたでしょうね
# speaker: heroine
# emotion: smile
階段ピラミッドで、ガイドのマルワさんに会ったんです。そのお父さんも、同じでした
# speaker: heroine
# emotion: smile
地下の青い部屋のことを十七年案内してきたけど、自分の目で見たことは一度もないって。……ちゃんと、そう言ってました
# speaker: eg_petra
正直な案内人ね。ヘロドトスと気が合いそうだわ
{ cond("flag eg_letter_read_1"):
    # speaker: heroine
    # emotion: serious
    ナビーラさんの手紙を読んだときも、そうでした。読めた字と、にじんでいて想像で補った字があって
    # speaker: eg_petra
    想像で補った所には、印をつけておきなさい。あとで自分が助かるわ
}
# speaker: eg_petra
それに、ヘロドトスの味方をする学者も、まだいるの
# speaker: eg_petra
三十年ほど前にも、子牛は本当に刺された、という論文が出ているわ
# speaker: eg_petra
だから、付箋に書いておくの。間違っていたら、はがせばいいでしょう？　……さあ、署名をして
# speaker: heroine
# reaction: heroine,surprised,question
署名？
# speaker: eg_petra
見つけた人の名前を、付箋に書いておくの。わたしの決まりよ。……今、決めたんだけど
# speaker: narrator
{heroine_name}はペンを受け取って、付箋の端に自分の名前を小さく書いた。そのすぐ横に、ペトラが細い字で自分の名前を並べた。
# speaker: eg_petra
これで、共著ね
# speaker: heroine
# reaction: heroine,happy,sparkle
共著……！
# speaker: narrator
ペトラは付箋を三巻の頁に貼ると、紙挟みのいちばん下から一枚を抜き出した。
# speaker: eg_petra
最後に、ここだけ読ませて。マリエットの本の九ページ。この旅で、いちばん読みたかった所なの
# speaker: eg_petra
# term: eg_term_ramesses_ii
ラムセス2世の時代に、入口を壁でふさいだ部屋が一つ、荒らされずに残っていたの
# speaker: eg_petra
マリエットは、それを閉じられたままの姿で見つけたのよ
# speaker: eg_petra
戸口をふさいだ壁の、最後の石。そのまわりの漆喰に、その石をはめたエジプト人の指の跡が残っていた
# speaker: eg_petra
部屋の隅の砂には、はだしの足跡もあったの
# speaker: heroine
# emotion: surprised
……足跡まで
# speaker: eg_petra
『砂漠でひとりきり、四年も暮らすと聞いたら、怖がる旅の人もいるだろう』
# speaker: eg_petra
『でも、こういう発見をすると、ほかのことが全部かすんでしまうほどの気持ちになる』
# speaker: eg_petra
『そして、その気持ちを、何度でも味わいたくなるのだ』
# speaker: eg_petra
マリエットの言葉よ。……ちゃんと出典つきのね
# speaker: narrator
しばらく、誰もしゃべらなかった。回廊のどこかで、ほかの客の足音がゆっくり遠ざかっていった。
# speaker: heroine
最後に石をはめた人の、指の跡……。その人の名前は、どこにも書いてないんですね
# speaker: eg_petra
ええ。でも、指の跡は、ちゃんと出典になったわ
# speaker: eg_petra
……ところで。あなたたち二人の話は、どこかに書いてあるの？
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy_deep,blush
    ……今、書いてる途中です
    # speaker: eg_petra
    それなら、完結を待つわ。図書館は気が長いのよ
- else:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    えっ。……どこにも、書いてないです
    # speaker: eg_petra
    出典のない話ね。それは、いちばん自由な種類の話よ
}
# speaker: narrator
ペトラは、緑の付箋を一枚はがして、{heroine_name}の手のひらにのせた。
# speaker: eg_petra
旅のあいだに『当たり』を一つ見つけたら、これを貼りなさい。……出典は、自分で書くのよ
# speaker: narrator
# leave: enemy
ペトラは本を抱え直して、回廊の奥へ歩いていった。次の部屋の前で、また、ぱらりと頁をめくる音がした。
# speaker: heroine
# emotion: smile
……王さまにばちが当たる話、ちょっと好きだったんだけどな
# speaker: narrator
{heroine_name}は、手のひらの緑の付箋を見ていた。それから、こちらの手から入場券を抜き取って、その端にぺたりと付箋を貼った。
# speaker: heroine
# emotion: teasing
これが、今日の当たり
* [「何が当たりだったの？」 # option: ask_hit]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing_big
    どこに書いてあるかは、まだ内緒
* [「ヘロドトスにも、もう一枚あげたかったね」 # option: herodotus]
    # rel: affection +1
    # speaker: heroine
    # emotion: happy
    ね。額の三角を当てたもんね。……緑が一枚だけじゃ、さみしいよ
* [付箋がはがれないように、入場券を財布の内側にしまう # option: keep_ticket]
    # rel: trust +1
    # speaker: narrator
    入場券を、財布の内側にそっとしまった。{heroine_name}はそれを見て、少しだけ目をそらした。
    # speaker: heroine
    # emotion: shy
    ……付箋、はがさないんだ
-
# speaker: narrator
# ambience: default
坂を上ると、砂の照り返しが目にしみた。回廊の入口から、まだかすかに、頁をめくる音が聞こえる気がした。
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_serapeum_claim ===
# background: eg_bg_cairo_serapeum
# speaker: eg_petra
# term: eg_term_apis
# term: eg_term_cambyses
この棺は、その前にいた、年をとったアピスのためのもの。カンビュセスが刺したのは、そのあとに現れた新しい子牛よ
# speaker: eg_petra
子牛は傷がもとで死んで、王に隠れて葬られた
# speaker: eg_petra
だから、カンビュセスの時代に生まれたアピスの記録は、どこにも残っていないの
# speaker: eg_petra
# term: eg_term_herodotus
……ヘロドトスは、まだ負けていないわ
->->
