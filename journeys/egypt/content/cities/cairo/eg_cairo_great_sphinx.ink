INCLUDE modules.ink
-> DONE

// 大スフィンクスの場所のファイル。2026-12-14 に一から書き直した（前の「鼻の大砲・扉の石」の筋はやめた）。
// 案内（ハーゼム）→ 本筋（ラシードが「スフィンクスに代わって」三つ問う）
// → 寄り道（台地の下の町のパピルスの店のシャイマー、+1）→ 入口の向かいのパン屋の看板（+2）。
// 筋の芯は「名前と太陽」：
// - 案内：ハーゼムは日本の客に、1864年にスフィンクスの前で撮られた日本の使節の写真を見せる（ひいひいじいちゃんが案内した、
//   でも写真の外にいた）。スフィンクスは台地の岩を彫り残したもの。頭は固い層、胴は柔らかい層。「なぞを出して食べる」はギリシアの話。
// - 第1問：夢の碑文。昼寝をした王子トトメスに、神が「王にしよう」と約束して頼んだこと（砂を払う）。神は四つの太陽の名で名乗る。
// - 第2問：地平線の字アケト。夏至の夕日はクフ王とカフラー王のピラミッドの間に沈み、字の形になる（わざとかは分かれる）。
// - 第3問：ナビーラのなぞ。ラシードは四十年「太陽」と答えて、「半分」と言われてきた。名前が違うのだと思い、太陽の名を集めた。
//   答えはアエーシ（パン。名前は「命」）。太陽は四つの言葉のうち二つが合う。ハーゼムが上エジプトの「太陽のパン」を思い出し、
//   ラシードは「答えは、毎年、半分ずつ、くれていた」と気づく（彼の受け取り方。ナビーラの考えは言い切らない）。
// - パピルスの店：字の読み方（輪を探す、顔の向きから読む、フクロウ m・口 r・パン t、母音は書かない）と、
//   イシスがラーの秘密の名を手に入れる話。ラーが並べた朝・昼・夕の名は、ラシードが集めた名と同じ「表の名前」。
// 手紙の三度目の読み（eg_cairo_hotel.ink）に、なぞの答え（# on_done: clue eg_clue_cairo_aish）と、なぞの最初の言葉「毎朝」が要る。
// 音と光（eg_cairo_sound_and_light.ink）は、ラシードがスフィンクスの代わりに「低く、遅く、短い」声で問うたことを受ける。
// ルクソール神殿（eg_luxor_temple.ink）は、ラシードに夢の碑文の王子のことを聞かれたことを受ける。
// 事実の元：Wikipedia「Great Sphinx of Giza」「Dream Stele」（Mallet の英訳）「Sphinx」「Akhet (hieroglyph)」「Great Pyramid of Giza」
//   「Nut (goddess)」「Eish shamsi」「Egyptian cuisine」「Egyptian hieroglyphs」「Egyptian uniliteral signs」「Cartouche」、
//   日本語版 Wikipedia「横浜鎖港談判使節団」、National Geographic（2018）と Archaeology（2020）の夏至・春分の夕日、
//   トリノ・エジプト博物館のパピルス Cat.1993 とバッジ『Legends of the Gods』（1912年）のラーとイシスの話。
// 架空【仮定】：ハーゼムのひいひいじいちゃんの話、ナビーラのなぞと「半分」、ラシードが橋の上でタクシーを降りたこと、
//   シャイマーの店、看板のパン屋（実在の町の中の架空の店）。

::: observation cairo_great_sphinx
name: 大スフィンクス
description: ギザの台地の東の端に横たわる、大きな像。顔は東を向いていて、毎朝だれよりも先に日の出を見る。
image_asset: eg_img_cairo_great_sphinx
clues: eg_obs_cairo_great_sphinx_nose eg_obs_cairo_great_sphinx_beard eg_obs_cairo_great_sphinx_erosion eg_obs_cairo_great_sphinx_khafre_casing eg_clue_cairo_aish
:::

::: clue eg_obs_cairo_great_sphinx_nose
observation: cairo_great_sphinx
kind: hotspot
title: 欠けた鼻
description: 顔には鼻がない。鼻の付け根と鼻の下に、棒かのみを打ち込んだ跡が残っていて、わざと壊されたらしい。ナポレオンの大砲で壊されたという話は俗説だ。ナポレオンが来る60年ほど前の、1737年に描かれた絵で、もう鼻はなくなっている。
:::

::: clue eg_obs_cairo_great_sphinx_erosion
observation: cairo_great_sphinx
kind: hotspot
title: 削れた首と胴
description: スフィンクスは、石を積んで作った像ではなく、台地の岩を彫り残して作ったもの。頭は固い岩の層から彫られたので形が残ったが、胴の中ほどは柔らかい層なので、風と砂で大きく削れた。
:::

::: clue eg_obs_cairo_great_sphinx_khafre_casing
observation: cairo_great_sphinx
kind: hotspot
title: 頂上の白い化粧石
description: スフィンクスの後ろに立つカフラー王のピラミッドには、上の三分の一ほどに、表面を覆っていた化粧石が残っている。下のほうの化粧石がいつ剥がされたのかは、分かっていない。
:::

::: clue eg_clue_cairo_aish
observation: cairo_great_sphinx
kind: document
title: 手紙の最後のなぞ
description: 「毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの」。答えはアエーシ。エジプトの言葉でパンのことで、「暮らし・命」と同じ根から来た言葉だ。大スフィンクスの前で、ラシードに出されたなぞ。四十年前に、ナビーラがラシードに出したなぞで、ラシードは毎年「太陽」と答えては、「半分」と言われてきた。
:::

::: clue eg_obs_cairo_great_sphinx_beard
observation: cairo_great_sphinx
kind: hotspot
title: ひげのないあご
description: あごの下には、もとはひげが付いていた。前脚の間で見つかったひげのかけらのうち一部は、今、ロンドンの大英博物館にある。
:::

// 観光案内。ハーゼムが「カイロ一の案内人」として、日本の客向けの持ちネタ（1864年の使節の写真）を出す。
// 事実：1864年、フランスへ向かう日本の使節（池田長発の一行）は、スエズから陸路でカイロへ向かう途中、ギザのピラミッドとスフィンクスを見た。
//   スフィンクスの前の一行の写真が残る（日本語版 Wikipedia「横浜鎖港談判使節団」、英語版「Great Sphinx of Giza」の写真の説明）。
//   写真の中身は、着物の男たちが並ぶ、までにした（撮った人は書かない）。
//   写真そのものは、旅の図鑑の札（eg_term_ikeda_mission）で見せる（2026-12-16のユーザー判断「なんとしても写真を見たい」）。
//   アケトの字は、旅のことば（eg_cairo_word_akhet）で字そのものを見せる（同じ日のユーザー判断「旅のことばで文字を見たい」）。
// 「なぞを出して食べる」はハーゼムの盛り。ラシードが「それは、ギリシアの話だ」で入ってきて、本筋へ。
=== eg_cairo_great_sphinx_guide ===
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
ギザの台地の東の端に来た。観光バスが何台も並んで止まっていて、乾いた風が細かい砂を巻き上げていた。
# speaker: narrator
# term: eg_term_khafre
柵の向こうに、スフィンクスが横たわっている。その後ろに、カフラー王のピラミッドがそびえていた。
# speaker: heroine
# emotion: surprised
……思ってたより、顔が近いね
# speaker: eg_hazem
近いだろ？　ここは、カイロ一の見物台だからね
# speaker: narrator
ハーゼムが、いつの間にか横に立っていた。
# speaker: narrator
また新しく作ったらしい名刺と、携帯を、同時に差し出している。
# speaker: eg_hazem
日本のお客さんには、まずこれを見せることにしてるんだ
# speaker: narrator
# term: eg_term_ikeda_mission
携帯の画面には、古い白黒の写真が映っていた。
# speaker: narrator
スフィンクスの前に着物の男たちが並んで、こちらを見ている。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
え、侍？　ここで？
# speaker: eg_hazem
百六十年くらい前の写真だよ
# speaker: eg_hazem
フランスへ行く日本の使節が、途中でカイロに寄って、ピラミッドとスフィンクスを見ていったんだ
# speaker: heroine
# emotion: happy
……みんな、すました顔してる。スフィンクスより、すましてるかも
# speaker: eg_hazem
ぼくのひいひいじいちゃんが、この人たちを案内したんだよ
# speaker: heroine
# emotion: teasing
ひいひいおじいさんも、写ってる？
# speaker: eg_hazem
……写真の外にいたんだ
# speaker: heroine
# reaction: heroine,teasing_big,music
写真の外って、便利な場所だね
# speaker: eg_hazem
カイロの案内人は、だいたいいつも写真の外にいるんだよ
# speaker: narrator
風がまた砂を運んできた。{heroine_name}は帽子を押さえて、スフィンクスの首のあたりを見た。
# speaker: heroine
顔はきれいなのに、首から下は、ずいぶん削れてるね
# speaker: eg_hazem
スフィンクスは、石を積んで作ったんじゃない。台地の岩を、そのまま彫り残して作ったんだ
# speaker: eg_hazem
この台地は、ピラミッドに使う石を切り出す場所でもあったんだ
# speaker: eg_hazem
頭のところは固い岩で、胴のところは柔らかい岩なんだ。だから、胴だけ風に削られちゃった
# speaker: heroine
# emotion: surprised
一つの岩なのに、場所によって固さが違うんだ
# speaker: eg_hazem
人間と同じだよ。頭だけ固いやつって、いるだろ？
# speaker: eg_hazem
顔は東を向いてる。毎朝、ナイルの向こうから昇る太陽を、だれよりも先に見るんだ
# speaker: eg_hazem
それから、スフィンクスは、通りかかった旅人になぞを出す。答えられないと――
# speaker: narrator
ハーゼムは両手を大きく広げて、ばくりと食べるまねをした。
# speaker: heroine
# reaction: heroine,surprised,question
……食べちゃうの？
# speaker: eg_rashid
それは、ギリシアの話だ
->->

// ───── 本筋。1本の流れ（「::: quiz」の欄でクイズ）。場面の中の順は 案内 → クイズ → 観察（-> observe -> は場面の終わり）。
// ギリシアのスフィンクスのなぞ（声は一つで、四本足にも二本足にも三本足にもなるもの。答えは人）は、Wikipedia「Sphinx」の形で言う。
// クイズの結果がどうでも話は進み、なぞの答えは手がかり帳に入る（頭の # on_done: clue）。主人公の3択はどれも正解にしない。
=== eg_cairo_main_great_sphinx_battle ===
# scene
# title: 半分の答え
# when: flag eg_letter_read_1
# on_done: count cairo_stories
# on_done: clue eg_clue_cairo_aish
# person: eg_rashid
# person: eg_hazem
# observe: cairo_great_sphinx
-> eg_cairo_great_sphinx_guide ->
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
振り返ると、見物台の階段の下に、白い口ひげの老人が立っていた。
{ cond("city luxor"):
    # speaker: narrator
    背広の肩に、うっすらと砂がかかっている。杖の先も、靴からズボンの膝まで、砂で白い。
    # speaker: narrator
    ルクソールでくじいた右の足首には、まだ白い布が巻いてあった。
- else:
    # speaker: narrator
    背広の肩に、うっすらと砂がかかっている。靴からズボンの膝まで、砂で白くなっていた。
}
# speaker: eg_hazem
ラシードさん。……また歩いて来たの？
# speaker: eg_rashid
# introduce: eg_rashid
タクシーが、橋の上で急に値段を上げた。だから、降りた
# speaker: heroine
# reaction: heroine,exasperated,sweat
橋の上から、ここまで歩いてきたんですか……
# speaker: eg_rashid
途中で値段を変える車に、乗る理由はない
{ cond("city luxor"):
    # speaker: eg_rashid
    足は少し文句を言っているが、聞かないことにした
}
# speaker: eg_rashid
ギリシアの話には、旅人になぞを出して、道を通さないスフィンクスがいた
# speaker: eg_rashid
「声は一つなのに、四本足にも、二本足にも、三本足にもなるものは何か」と問うたのだ
# speaker: eg_rashid
# term: eg_term_oedipus
答えられない者は、食われた。答えたのは、オイディプスという男だ
# speaker: eg_rashid
答えは、人。這う赤ん坊が四本足、歩く大人が二本足、杖をつく年寄りが三本足だ
# speaker: eg_rashid
負けたスフィンクスは、高い岩から身を投げた
# speaker: eg_hazem
ほら。スフィンクスは、やっぱりなぞを出すんだよ
# speaker: eg_rashid
それはギリシアのスフィンクスだ。ギザのこの方は、なぞなど出さない。本物は、黙っておられる
# speaker: narrator
ラシードはスフィンクスのほうへ向き直ってから、こちらを見て、声を落とした。
# speaker: eg_rashid
……だから、この方の代わりに、わたしが問う
# speaker: narrator
低くて、遅くて、短い声だった。どうやら、この人なりの儀式の声らしい。
# speaker: eg_rashid
問いは三つだ。最初の二つは、この方の話。最後の一つは、ナビーラのなぞだ
# speaker: eg_hazem
ばあちゃんのなぞは、最後なんだ
# speaker: eg_rashid
あの人のなぞは、いつも最後に出てきた。値段の話が終わったあとにな
# speaker: eg_rashid
# term: eg_term_dream_stele
一つ目。この方の前脚の間に、石板が立っている。「夢の碑文」と呼ばれるものだ
# speaker: narrator
たしかに、前脚の間に石板が一枚立っている。ここからでは、字までは読めない。
# speaker: narrator
ラシードは、その石板をまっすぐ指さした。
# speaker: eg_rashid
# term: eg_term_thutmose_iv
三千四百年ほど前、トトメスという王子が、この台地で狩りをしていた
# speaker: eg_rashid
戦車を走らせて、ライオンを追い、弓で的を射ていた
# speaker: eg_rashid
昼になり、日がいちばん高くなったころ、王子はこの方の影で休んだ。……そして、眠ってしまった
# speaker: heroine
# emotion: teasing
狩りの途中で、お昼寝しちゃったんだ
# speaker: eg_rashid
すると夢の中で、この方が王子に話しかけた。父親が息子に話すように
# speaker: eg_rashid
# term: eg_term_khepri
# term: eg_term_ra
「わたしは、おまえの父。ホルエムアケト＝ケプリ＝ラー＝アトゥム」
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_atum
名前、長い……
# speaker: eg_rashid
太陽の名前を、四つ重ねて名乗ったのだ
# speaker: eg_rashid
# term: eg_term_horus
地平線のホルス。朝の太陽ケプリ。昼の太陽ラー。夕方の太陽アトゥム
# speaker: eg_rashid
# term: eg_term_crowns
「おまえを、地上の王にしよう。白い冠と赤い冠をかぶせ、南と北の二つの国を、おまえのものにしよう」
# speaker: eg_rashid
……その代わりに、神は、ひとつ頼みごとをした

::: quiz eg_cairo_great_sphinx_dream
difficulty: easy
question: 夢の碑文によると、スフィンクスの神は、昼寝をした王子トトメスに「おまえを王にしよう」と約束し、その代わりに、ひとつ頼みごとをしました。何を頼んだのでしょう？
answer: 体に迫ってきた砂を、払いのけること
answer: 欠けた鼻を、元どおりに直すこと
answer: 自分の前に、新しい神殿を建てること
correct: 1
hint: 神は「手足のどこも痛む」とこぼしています。スフィンクスが横たわっているのは、砂漠の台地の上です。
right: 碑文の神は、こう言います。「わたしは手足のどこも痛む。わたしの横たわる聖なる場所の砂が、わたしに迫ってきた。わたしの望むことをしておくれ」。王子は目を覚まし、その言葉を胸にしまいました。王になったトトメス4世は、その最初の年に、この花崗岩の碑を立てました。前脚の間に小さな祠を造り、その奥の壁にしたのです。「本当は跡継ぎではなかった王子が、自分が王になったことを正しく見せるために、この夢の話を書いた」と考える学者もいます。ただ、神に選ばれて王になる話はこの時代によくある型なので、碑文だけでは王位の事情は決められない、とも言われます。
wrong: 鼻でも神殿でもなく、砂でした。碑文の神は「手足のどこも痛む。聖なる場所の砂が、わたしに迫ってきた」とこぼして、王子に、望みをかなえてほしいと頼みます。トトメス4世は王になった最初の年に、この花崗岩の碑を前脚の間に立てました。鼻が壊されたのは、それよりずっと後の時代です。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_rashid
    そう、砂だ。この方は、砂に埋もれるのが何よりつらいのだ
- else:
    # speaker: eg_rashid
    答えは、砂だ。この方は、砂に埋もれるのが何よりつらいのだ
}
# speaker: eg_rashid
碑文の文は、王子が目を覚まして町へ急ぐところで途切れている。砂を払った場面は、残っていない
# speaker: eg_rashid
……だが、王子は王になった
# speaker: eg_hazem
昼寝して王さまになれるのか。ぼくも昼寝しよう
# speaker: eg_rashid
砂を払う覚悟があるならな
# speaker: eg_rashid
ホルエムアケトは、地平線のホルスという意味だ。……アケトが、地平線だ
# speaker: narrator
ラシードは、足もとの砂に靴の先で字を描いた。なだらかな山が二つ並び、そのあいだに小さな丸が一つある。
# speaker: eg_rashid
# local_word: eg_cairo_word_akhet
これが、アケトという字だ。山が二つあって、そのあいだに太陽がある
# speaker: heroine
# emotion: smile
かわいい。……絵文字みたい
# speaker: eg_rashid
二つ目の問いだ。夏至のころの夕方に、ここから西を見るとする。太陽は、どこへ沈むか

::: quiz eg_cairo_great_sphinx_akhet
difficulty: medium
question: ラシードが砂に描いた「アケト（地平線）」の字は、二つの山の間に太陽が一つある形です。夏至のころの夕方、スフィンクスのあたりから西を見ると、太陽はどこに沈むでしょう？
answer: スフィンクスの頭の、ちょうど真上
answer: クフ王とカフラー王の、二つのピラミッドの間
answer: いちばん小さい、メンカウラー王のピラミッドの頂上
correct: 2
hint: 砂に描いた字を、もう一度見てみましょう。山が二つあります。太陽は、どこにありますか？
right: 夏至のころ、夕日はクフ王とカフラー王のピラミッドの間に沈み、二つの山の間に太陽がある「アケト」の字の形になる、と考古学者の河江肖剰さんは話しています。エジプトの観光・考古省も、夏至の夕日は二つのピラミッドの間に沈むと発表しました。春分と秋分には、スフィンクスの右の肩に沈むそうです。大ピラミッドの元の名前は「アケト・クフ（クフの地平線）」です。また、スフィンクスが造られて千年以上たってからの人々は、スフィンクスを「ホルエムアケト（地平線のホルス）」と呼びました。ただ、造った人がわざとそう並べたのかは、学者の間で意見が分かれています。
wrong: 夏至のころの夕日は、クフ王とカフラー王の、二つのピラミッドの間に沈みます。二つの山の間に太陽がある、「アケト（地平線）」の字の形です。大ピラミッドの元の名前は「アケト・クフ（クフの地平線）」です。造った人がわざとそう並べたのかは、学者の間で意見が分かれています。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_rashid
    そう。山と山のあいだに、日が沈む。字のとおりにな
- else:
    # speaker: eg_rashid
    二つのピラミッドのあいだだ。字のとおりに、山と山のあいだに日が沈む
}
# speaker: heroine
# emotion: surprised
じゃあ、「ホルエムアケト」っていう名前の中に、夏の夕日が沈む場所が書いてあるんだ
# speaker: eg_rashid
名前とは、そういうものだ。名前を呼べば、その物がやって来る
# speaker: eg_hazem
ぼくの名刺にも書いとこうかな。「名前を呼べば、すぐ来る」
# speaker: heroine
# emotion: teasing
それ、電話番号が書いてあるんだから、もう書いてあるのと同じじゃない？
# speaker: narrator
ラシードは、背広の内ポケットから、小さな紙を出した。何度も折りたたまれて、角が丸くなっている。
# speaker: eg_rashid
# term: eg_term_haggling
三つ目だ。……四十年前、わたしはナビーラの工房で、舟を一艘、値切ろうとした
# speaker: eg_rashid
# term: eg_term_pound
あの人は、一ポンドも引かなかった。代わりに、なぞを出した。「解けたら値引きしてあげる」と言ってな
# speaker: narrator
ラシードは紙を開いた。ナビーラの手紙の、にじんだ最後の行と同じ形の字が並んでいた。
# speaker: eg_rashid
毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの
# speaker: narrator
# item_out: eg_cairo_riddle_notes
{heroine_name}は手帳を出して、なぞを一字ずつ書き写した。
# speaker: heroine
# emotion: serious
……毎朝、生まれる
# speaker: eg_rashid
わたしは、その場で「太陽」と答えた
# speaker: eg_rashid
太陽は毎朝、東から生まれる。夕方には空の女神に飲み込まれ、夜のあいだ女神の体の中を通って、朝にまた生まれる
# speaker: eg_rashid
……毎朝、帰ってくる
# speaker: eg_rashid
あの人は笑って、「半分」と言った
# speaker: heroine
# reaction: heroine,surprised,question
半分？
# speaker: eg_rashid
次の年も、「太陽」と答えた。あの人の返事は、また「半分」。その次の年も同じだった
# speaker: eg_rashid
……四十年、ずっと「半分」だ
# speaker: eg_hazem
ばあちゃん、四十年、同じこと言ってたの？
# speaker: eg_rashid
ああ。毎年、同じ顔でな
# speaker: eg_rashid
だから、名前が違うのだと思った。なぞには「名を呼べば、命と答える」とある
# speaker: eg_rashid
……太陽の本当の名前を言わなければならないのだ、と
# speaker: eg_rashid
朝の太陽はケプリ。昼はラー。夕方はアトゥム。地平線のホルス
# speaker: eg_rashid
古い本も、壁の字も、ずいぶん読んだ。太陽の名前を、四十年かけて集めた
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # emotion: surprised
    王家の谷のお墓で、階段の天井に、太陽の別の名前が七十いくつも書いてあった……。わたし、十まで数えてやめちゃった
    # speaker: eg_rashid
    わたしは、その全部をあの人に言った
}
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: eg_hazem
    # term: eg_term_scarab
    ケプリなら、ぼくがカルナックで教えたよね。スカラベの姿をした、朝の太陽
    # speaker: eg_rashid
    教えるのが、四十年遅い
}
# speaker: eg_rashid
どの名前を言っても、あの人は「半分」と言った。……そして、答えを教えずに逝った
# speaker: narrator
# pause: 600
風が、紙の端を揺らした。ラシードは、それを指で押さえた。
# speaker: eg_rashid
では、この方の前で、君たちに問おう

::: quiz eg_cairo_great_sphinx_aish
difficulty: medium
question: ナビーラのなぞです。「毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの」。ラシードは四十年、「太陽」と答えては、「半分」と言われてきました。なぞの四つの言葉が全部合うのは、どれでしょう？
answer: 太陽。夕方に空の女神に飲み込まれ、朝にまた生まれる
answer: アエーシ。エジプトの、平たく丸いパン
answer: ナイルの水。毎朝くまれて、毎朝飲まれる
correct: 2
hint: 太陽が飲み込まれるのは、朝ではなく夕方です。毎朝焼かれて、毎朝食べられるものは？　エジプトの言葉で、「生きる」は「アーシュ」です。
right: エジプトでは、パンを「アエーシ」と言います。アラビア語の「生きる」と同じ根から来た言葉で、「暮らし・命」という意味もあります。パンが暮らしのまん中にあったから同じ言葉になった、と言い伝えられています。パンは毎朝焼かれて（生まれ）、毎朝食べられ、次の朝にはまた店に並びます（帰ってくる）。そして名前を呼べば、「命」です。太陽は、生まれるのも帰ってくるのも合いますが、空の女神ヌトに飲み込まれるのは夕方で、名前も「命」ではありません。四つのうち、合うのは二つ。だから「半分」だったのです。
wrong: 答えはアエーシ、エジプトのパンです。毎朝焼かれ、毎朝食べられ、次の朝にはまた店に並びます。アエーシという名前は、アラビア語の「生きる」と同じ根から来た言葉で、「暮らし・命」という意味もあります。太陽は、生まれるのと帰ってくるのは合いますが、飲み込まれるのは夕方で、名前も「命」ではありません。だから「半分」だったのです。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_rashid
    # local_word: eg_cairo_word_aish
    # term: eg_term_aish
    ……アエーシ
    # speaker: narrator
    ラシードはその言葉を、噛みしめるように、口の中でもう一度くり返した。
- else:
    # speaker: heroine
    # emotion: serious
    # local_word: eg_cairo_word_aish
    # term: eg_term_aish
    ……アエーシ。答えはパンなんだ。名前の意味が、「命」
    # speaker: narrator
    ラシードは、紙から目を上げなかった。
}
# speaker: eg_rashid
……パン、か
# speaker: eg_rashid
……わたしは四十年、毎朝その答えをちぎって、豆につけて食べていたわけだ
# speaker: narrator
口ひげの下から、短い笑い声が漏れた。一度、二度。三度目は、咳になった。
# speaker: eg_hazem
だいじょうぶ？
# speaker: eg_rashid
笑い慣れていないだけだ
# speaker: heroine
# emotion: smile
でも、ナビーラさんの「半分」って、意地悪じゃなかったのかも
# speaker: heroine
太陽は、毎朝生まれて、毎朝帰ってくる。……そこは、ちゃんと合ってたんです
# speaker: heroine
外れてたのは、食べられる時間と、名前だけ
# speaker: eg_rashid
……半分は合っていた、ということか
# speaker: eg_hazem
あ
# speaker: narrator
ハーゼムが、指を鳴らした。
# speaker: eg_hazem
# local_word: eg_cairo_word_aish_shamsi
エジプトの南のほうに、アエーシ・シャムシっていうパンがあるんだ
# speaker: eg_hazem
「太陽のパン」って意味だよ。生地を、お日さまに当てて膨らませるんだ
{ cond("seen eg_luxor_hotel_first_morning"):
    # speaker: heroine
    # reaction: heroine,surprised_big,sparkle
    ルクソールの宿の、あの太陽のパン！
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,sparkle
    太陽のパン！
}
# speaker: narrator
ラシードはしばらく黙っていた。それから、紙を元の折り目どおりにたたんだ。
# speaker: eg_rashid
# local_word: eg_cairo_word_shams
アエーシとシャムス。パンと太陽か。……わたしは毎年、答えの半分を当てていたのか
# speaker: eg_rashid
あの人は、一ポンドも引かなかった。……だが、答えは毎年、半分ずつくれていたのだな
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: serious
    パンといえば……宿で毎朝出てくるパンに、舟の舳先と目の焼き印が押してあるんです
    # speaker: eg_rashid
    目の印？
    # speaker: narrator
    ラシードの眉が、少し寄った。
    # speaker: eg_rashid
    ナビーラの工房の舟は、舳先に目を描く。舟が道を間違えないようにな。……それが、パンに？
    # speaker: narrator
    ラシードはそれ以上は言わず、たたんだ紙を内ポケットにしまった。
}
{
- quiz_score == 3:
    # speaker: eg_rashid
    三つとも当てたか。わたしが四十年かけても半分しか当てられなかったものを、ひと息で
- quiz_score == 2:
    # speaker: eg_rashid
    二つ当てたか。……わたしの四十年より、だいぶ上等だ
- else:
    # speaker: eg_rashid
    かまわん。わたしなど、四十年かけて半分だ
}
# speaker: eg_hazem
待って。じゃあ、ばあちゃんの手紙の最後の行は、パンのこと？　……パンが、どうしたっていうの？
# speaker: eg_rashid
わたしが知っているのは、なぞの答えまでだ。手紙の続きは、君たちが読みなさい
# speaker: narrator
ハーゼムは何か言いかけて、腕時計を見た。とたんに顔色が変わった。
# speaker: eg_hazem
いけない、バスの時間だ！　日本の団体さんを案内するんだった！
# speaker: eg_hazem
侍の写真を見せなきゃ
# speaker: narrator
ハーゼムは階段を二段ずつ駆け上がり、観光客の人ごみにまぎれて見えなくなった。
# speaker: heroine
# reaction: heroine,teasing,music
……ハーゼムさん、また写真の外に行っちゃった
# speaker: eg_rashid
では、わたしも帰る
# speaker: heroine
# emotion: worried
また、歩いて帰るんですか？
{ cond("city luxor"):
    # speaker: eg_rashid
    今日は杖があるから、三本足だ。……ギリシアのなぞでいえば、年寄りの足だな
- else:
    # speaker: eg_rashid
    歩いて帰れば、値段は行きと同じだ。橋の上で上がることもない
}
# speaker: narrator
# leave: enemy
ラシードは軽く帽子に手をやり、砂の上を、ゆっくり歩いていった。
# speaker: heroine
# emotion: smile
……ねえ。毎朝食べてるものが、なぞの答えだったね
* [「ラシードさん、ちゃんと半分は当たってたね」 # option: half_right]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    うん。四十年間、毎年半分ずつ答えをもらってたんだね。……ナビーラさん、上手な払い方をするね
    # speaker: heroine
    値引きはしないけど、代わりに答えを少しずつ払ってたんだ
* [「明日の朝、パンの名前を呼んでみよう」 # option: call_the_bread]
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    「アエーシ」って？　……「命」って答えてくれるかな
    # speaker: heroine
    # emotion: teasing
    パンが答えなかったら、代わりに答えてね。ラシードさんみたいに、低く、遅く、短い声で
* [黙って、二つのピラミッドの間の空を見る # option: look_west]
    # rel: spark +1
    # speaker: narrator
    日はまだ高い。二つのピラミッドの間には、白っぽい空があるだけだった。
    # speaker: narrator
    {heroine_name}も黙って、同じ所を見ていた。二人の肩は、触れそうで触れない距離のままだった。
    # speaker: heroine
    # emotion: shy
    ……夏至にここで見たら、アケトの字になるんだよね。山と、山と、太陽で
-
# speaker: narrator
{heroine_name}はバッグからあの小さな舟を出して、舳先の目を指でなぞった。
# speaker: heroine
# emotion: smile
# term: eg_term_papyrus
行こっか。……台地の下に、パピルスのお店がいっぱいあるんだって
-> observe ->
-> END

// ───── 寄り道（本筋の後、+1）。台地の下の町のパピルスの店。出典は scenes/catalog.json。
// シャイマーは、紙を売るより、字を読むのが好きな職人。店主には「古代と同じ紙だと言え」と言われていて、一回だけ早口で言う。
// 字の読み方：輪を探す → 顔の向きから読む（クイズ）→ フクロウ m・口 r・パン t → 母音は書かない。
// イシスとラーの秘密の名の話（トリノのパピルス Cat.1993。蛇とサソリよけの呪文の中の一話）。ラーが並べた朝・昼・夕の名は、
// ラシードが四十年集めた名と同じ。彼女は「自分の名を言う者は、生きる」と、なぞの「名を呼べば、命」を重ねる（ナビーラが知っていたかは言い切らない）。
// 名前の輪（eg_cairo_cartouche。エピローグで彼女が宿の部屋に飾る：単位1）を買うかは、その後の選択。
// 払えないときは、買う選択肢を出さずに話を閉じる（cond("money >= 400") で先に分ける）。値段 400 は【仮定】。
=== eg_cairo_sphinx_papyrus ===
# scene
# title: 秘密の名前
# at: scene eg_cairo_main_great_sphinx_battle
# priority: +1
# person: eg_shaimaa
# background: default_scene
# speaker: narrator
# term: eg_term_papyrus
台地を下りた通りに、パピルスの店が何軒も並んでいた。
# speaker: narrator
どの店先でも、古代エジプトの絵文字を描いたパピルスが、風に揺れている。
# speaker: narrator
一軒の奥で、若い女性が作業台に身をかがめていた。開いた古い本と、描きかけの紙を見比べながら、細い筆を動かしている。
# speaker: eg_shaimaa
# unnamed
# local_word: eg_cairo_word_m
# local_word: eg_cairo_word_r
フクロウの字は、m。口の字は、r。……この丸いのはパンの字で、t
# speaker: heroine
# reaction: heroine,surprised,exclamation
# local_word: eg_cairo_word_t
パン！
# speaker: narrator
女性が顔を上げた。こちらを見て、それから、自分の筆の先を見た。
# speaker: eg_shaimaa
# unnamed
……字の話、好き？
# speaker: heroine
# emotion: happy
今日は、パンにすごく縁がある日なんです
# speaker: eg_shaimaa
# cutin: name
わたしはシャイマー。パピルスの紙を作って、字を描いてるの。……ほんとは、字を読むほうが好きなんだけど
# speaker: eg_cairo_papyrus_owner
シャイマー！　字の話はいいから、紙を売れ。「古代と同じ紙だ」と言うんだぞ
# speaker: eg_shaimaa
古代と同じ紙です。……はい、言った
# speaker: heroine
# emotion: teasing
今の、すごく早口でした
# speaker: eg_shaimaa
一回言えばいいの。あとは、字の話の時間
# speaker: eg_shaimaa
壁や石に彫られた字を読むなら、最初にすることは二つだけ
# speaker: eg_shaimaa
# term: eg_term_cartouche
一つ目は、輪を探すこと。細長い輪の中に書いてあるのは、王さまの名前
# speaker: eg_shaimaa
輪を見つけたら、そこから読みはじめる
# speaker: eg_shaimaa
二つ目は、字の向きを見ること
# speaker: narrator
シャイマーは、描きかけの紙をこちらに向けた。
# speaker: narrator
横を向いたフクロウの字が一つ。その隣に、口の字と、丸いパンの字が並んでいる。

::: quiz eg_cairo_sphinx_papyrus_direction
difficulty: easy
question: シャイマーの紙に描かれた字の列では、フクロウも、ほかの鳥や人の字も、みんな左を向いています。この列は、どちらから読むのでしょう？
answer: 顔の向いている左から、右へ
answer: 顔の向きとは逆に、右から左へ
answer: 向きに関係なく、いちばん大きな字から
correct: 1
hint: 字の顔は、行の始まりのほうを向いています。読む人を迎えるように。
right: ヒエログリフは、右からも左からも、縦にも書けます。どちらから読むかを教えてくれるのは、人や動物の字の顔です。顔の向いている側が行の始まりなので、そちらから読みます。顔が左を向いていたら、左から右へ読みます。上下に並んでいるときは、上が先です。壁画の人物の横に添えた字は、その人物のほうを向いています。だから壁の前では、顔の向きを見れば、それが誰の言葉かを探せます。
wrong: 顔の向いている側から読みます。字の顔は、行の始まりのほうを向いています。顔が左を向いていたら、左から右へ読みます。上下に並んでいるときは、上が先です。
:::

{ quiz_correct:
    # speaker: eg_shaimaa
    そう。字は、読む人のほうを向いてるの。……迎えに来てくれてるみたいでしょ
- else:
    # speaker: eg_shaimaa
    顔が向いているほうから読むの。字は、読む人のほうを向いてる。……迎えに来てくれてるみたいにね
}
# speaker: heroine
# emotion: smile
じゃあ、これは……フクロウがm、口がr、パンがt
# speaker: eg_shaimaa
母音は書かないの。読む人が、自分で足して読むの
# speaker: heroine
# emotion: surprised
母音なし……。わたしの名前、すかすかになっちゃいそう
# speaker: eg_shaimaa
日本の名前は母音が多いからね。書くと、骨だけみたいになる。……でも、骨さえあれば、ちゃんと名前になるよ
# speaker: eg_shaimaa
名前は大事なの。古い話だと、名前を知られたら、相手に自分を握られちゃう
# speaker: heroine
# reaction: heroine,surprised,question
握られちゃう？
# speaker: eg_shaimaa
# term: eg_term_ra
太陽の神さま、ラーの話よ。……ラーは年をとって、口からよだれを垂らすようになったの
# speaker: heroine
# emotion: exasperated
神さまなのに……
# speaker: eg_shaimaa
# term: eg_term_isis
女神のイシスは、そのよだれを土と練って、蛇を作った。それを、ラーが毎日通る道に置いたの
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
神さまのよだれで、蛇……！　イシス、手段を選ばないね
# speaker: eg_shaimaa
蛇はラーを噛んだ。その毒は、誰にも消せなかった
# speaker: eg_shaimaa
イシスだけが言ったの。「名前を教えて。自分の名を言う者は、生きるのだから」
# speaker: narrator
シャイマーは、筆の尻で、紙の何も書いていない所をとんとたたいた。
# speaker: eg_shaimaa
# term: eg_term_khepri
# term: eg_term_atum
ラーは苦しみながら、自分の名前を並べた。朝はケプリ。昼はラー。夕方はアトゥム
# speaker: eg_shaimaa
でもイシスは首を振った。「その中に、あなたの本当の名前はない」
# speaker: heroine
# emotion: serious
……朝はケプリ、昼はラー、夕方はアトゥム
# speaker: heroine
ラシードさんが四十年かけて集めた名前と同じ……。全部、誰でも知ってる表の名前だったんだ
# speaker: eg_shaimaa
ラシードさんって、誰？
# speaker: heroine
# emotion: smile
四十年、なぞなぞに「太陽」って答え続けた人がいるんです。……答えは、パンだったんですけど
# speaker: narrator
シャイマーは、紙の上の丸いパンの字を見て、ふきだした。
# speaker: heroine
それで、ラーはどうなったんですか？
# speaker: eg_shaimaa
# term: eg_term_horus
最後には、本当の名前を明かしたの。イシスの息子のホルスにだけ伝える、っていう約束でね
# speaker: eg_shaimaa
名前は、ラーの体からイシスの体へ移って、毒は消えた。ラーは元気になったの
# speaker: eg_shaimaa
でも、秘密の名前そのものは、どこにも書いてないの。この話が書かれたパピルスにもね
# speaker: eg_shaimaa
# term: eg_term_scorpion
この話はね、蛇やサソリに噛まれた人を治すおまじないの中に書いてあったの
# speaker: eg_shaimaa
噛まれた人を、苦しむラーに見立てて、ラーと同じように治りますように、って
# speaker: heroine
# emotion: smile
自分の名前を言えば、生きる。……なぞの「名を呼べば、命と答える」と、似てる
# speaker: heroine
ナビーラさん、この話、知ってたのかな
# speaker: eg_shaimaa
王さまの名前を囲む輪も、名前を守るための輪だった、って言われてるの
# speaker: eg_shaimaa
# term: eg_term_shen
# local_word: eg_cairo_word_shen
あの輪のもとになったのは、シェンっていう、ひもを結んで閉じた輪の形。「いつまでも守る」っていう印なの
# speaker: eg_shaimaa
あなたたちも、名前を書いていかない？　一人ずつ、輪の中に
{ cond("money >= 400"):
    -> offer
- else:
    -> short
}

= offer
# speaker: heroine
# emotion: smile
守ってもらえる輪か。……ちょっと、書いてほしいな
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
    わたし？　……書いてもらいたい。これは、わたしが言い出したことだからね
    # speaker: heroine
    シャイマーさん。わたしたち二人の名前を、一つずつ書いてください
    -> written
* [「今日は、字を教わっただけで十分」 # option: no_cartouche]
    # speaker: heroine
    # emotion: smile
    うん。パンの字も覚えたしね
    -> farewell

= written
# speaker: narrator
# item_show: eg_cairo_cartouche
シャイマーは乾いたパピルスを一枚選んで、細い筆で、二人の名前を古代の字で書いた。
# speaker: narrator
片方に{player_name}、もう片方に{heroine_name}。
# speaker: eg_shaimaa
字の顔は、ちゃんと読む人のほうに向けておいたよ
# speaker: heroine
# emotion: happy
ふふ。……迎えに来てくれてるね
# speaker: eg_shaimaa
輪は、自分たちで描いて。守ってほしい名前のまわりを囲むの
# speaker: narrator
{heroine_name}がシャイマーから筆を借りて、先に{player_name}の名前のまわりに輪を描いた。
# speaker: narrator
迷いのない、ひと筆だった。
# speaker: heroine
# emotion: teasing
次は、そっちの番。わたしの名前が、輪からはみ出さないようにね
-> eg_cairo_sphinx_papyrus_ring ->
# speaker: eg_shaimaa
乾くまで折らないでね。……その輪が、名前をずっと守ってくれるから
-> END

= short
# speaker: heroine
# emotion: smile
名前を書いてもらうのも、いいね。……でも今日は、字の読み方を教わっただけで十分かな
-> farewell

= farewell
# speaker: eg_shaimaa
また来てね。今度は、壁の字を一緒に読もう。……店主がいない時にね
-> END

// ───── パピルスの店の、名前の輪。ミニゲーム「名前の輪」（# minigame: cartouche_ring）。
// 彼女が先に主人公の名前の輪を描き、次に主人公が、彼女の名前の輪を描く（紙の上の板に彼女の名前が書いてある）。
// 噛み合いの選択ではない（場面の中の遊び）。結果の選択肢に関係値は付けない。
// どの結果でも、輪が描かれて乾くのを待つ流れへ戻る（変わるのは数行だけ）。おまかせは closed_ring。
=== eg_cairo_sphinx_papyrus_ring ===
# speaker: eg_shaimaa
筆は細いから、力を入れないで。輪を広げたいほうへ、すっとなぞって
# speaker: narrator
# minigame: cartouche_ring auto closed_ring
乾いた紙の真ん中で、{heroine_name}の名前が、まだ輪に囲まれないまま待っている。
* [輪：名前のまわりに、余白をあけて輪が閉じた # option: closed_ring]
    # speaker: narrator
    名前の字が、輪の中にゆったり収まった。シャイマーが、筆の先で輪の端を少しだけ整えてくれた。
    # speaker: heroine
    # emotion: happy
    ……囲まれてるだけなのに、ちょっと守られてる気がする
* [輪：名前に輪がくっついて閉じた # option: wobbly_ring]
    # speaker: narrator
    輪は閉じた。ただ、名前の端が輪の線にくっつきそうで、ぎゅうぎゅうだ。
    # speaker: eg_shaimaa
    狭い輪でも、守ってくれるのは同じ。名前が、少し窮屈なだけ
    # speaker: heroine
    # emotion: smile
    窮屈でも、守られてるなら、いいかな
* [輪：名前が輪からはみ出した # option: open_ring]
    # speaker: narrator
    名前の端が、輪の外に出てしまった。シャイマーは笑って、筆でもうひと筆足して、輪を広げてくれた。
    # speaker: eg_shaimaa
    最初は、みんなそうなるの。足りなければ、足せばいいのよ
    # speaker: heroine
    # emotion: smile
    足してもらえてよかった。わたしの名前だけ、輪の外に置いていかれるところだった
-
->->

// ───── 入口の向かいの町のパン屋の看板（本筋の後、+2）。
// 台地の入口の向かいの町（ナズレット・エル＝サンマン）で、閉まりかけたパン屋の看板に、舳先の目の印と創業の年（2011）。
// 推理クイズCの資料 eg_clue_cairo_bakery_sign を # on_done: clue で渡す（eg_cairo_nazlet_el_samman.ink）。
// 創業の年は、北行きの寝台で見る工房の注文帳の「上り1の船体を弟子が修理」の年と同じにする（Cで二つを並べる）。
// 毎朝のパンを見ていれば、彼女は宿のパンの印と気づく。見ていなければ、自分の舟の舳先の目と気づく（どちらでも、言い切らない）。
// 町とパン屋は実在の町の中の架空の店。看板の字は、彼女が携帯の訳で読む。
=== eg_cairo_sphinx_bakery_sign ===
# scene
# at: scene eg_cairo_main_great_sphinx_battle
# priority: +2
# when: flag eg_letter_read_1
# on_done: clue eg_clue_cairo_bakery_sign
# sources: none
# background: eg_bg_cairo_great_sphinx
# speaker: narrator
# term: eg_term_papyrus
パピルスの店を出て、台地の入口の向かいの町まで戻った。
# speaker: narrator
# term: eg_term_camel
土産物の店やラクダ引きがいて、家の窓には洗濯物が干してある。
# speaker: narrator
角の小さな店が、ちょうど鉄の戸を半分下ろしたところだった。戸の上に、色のはげた看板がかかっている。
# speaker: heroine
# emotion: surprised
……あ
# speaker: narrator
# photo: eg_album_c062 # photo_caption: 看板の端の目
看板のいちばん端に、細い線で舟の舳先が描いてある。その先に、目が一つ。
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    宿で毎朝出てくるパンの、目の印と同じ……
- else:
    # speaker: heroine
    わたしの舟の、舳先の目と同じ……
}
# speaker: narrator
{heroine_name}は携帯をかざして、看板のアラビア語を翻訳した。画面に、ぎこちない日本語が並ぶ。
# speaker: heroine
# emotion: serious
「目の舟の、パン」だって。……それと、数字も。「創業、二〇一一」
# speaker: narrator
半分下りた戸の向こうから、まだ温かい窯の匂いがした。でも、中に人の気配はない。
# speaker: heroine
朝に焼いて、朝のうちに売り切れて……明日の朝、またパンが帰ってくるんだ
# speaker: heroine
# emotion: smile
なぞなぞの答えみたいなお店だね
# speaker: narrator
{heroine_name}は看板の写真を一枚撮って、携帯をしまった。SNSには載せなかった。
# speaker: heroine
# emotion: teasing
これは、まだ載せない。……わたしたちだけの、なぞにしとく
-> END
