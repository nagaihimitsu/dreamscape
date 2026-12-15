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
description: ギザの台地の東の端に横たわる像。顔は東を向き、毎朝いちばんに日の出を見る。
image_asset: eg_img_cairo_great_sphinx
clues: eg_obs_cairo_great_sphinx_nose eg_obs_cairo_great_sphinx_beard eg_obs_cairo_great_sphinx_erosion eg_obs_cairo_great_sphinx_khafre_casing eg_clue_cairo_aish
:::

::: clue eg_obs_cairo_great_sphinx_nose
observation: cairo_great_sphinx
kind: hotspot
title: 欠けた鼻
description: 顔には鼻がない。鼻の付け根と鼻の下に、棒かのみを打ち込んだ跡が残り、わざと壊されたらしい。ナポレオンの大砲で、という話は俗説で、ナポレオンが来る60年ほど前、1737年の絵に、もう鼻はない。
:::

::: clue eg_obs_cairo_great_sphinx_erosion
observation: cairo_great_sphinx
kind: hotspot
title: 削れた首と胴
description: スフィンクスは石を積んだ像ではなく、台地の岩を彫り残したもの。頭は固い層から彫られて形が残ったが、胴の中ほどは柔らかい層なので、風と砂で大きく削れた。
:::

::: clue eg_obs_cairo_great_sphinx_khafre_casing
observation: cairo_great_sphinx
kind: hotspot
title: 頂上の白い化粧石
description: 後ろのカフラー王のピラミッドは、上の三分の一ほどに、表面を覆っていた化粧石が残る。下の化粧石がいつ剥がされたかは分かっていない。
:::

::: clue eg_clue_cairo_aish
observation: cairo_great_sphinx
kind: document
title: 手紙の最後のなぞ
description: 「毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの」。答えは、アエーシ。エジプトでパンのこと。「暮らし・命」と同じ根の言葉。――大スフィンクスの前で、ラシードに問われた。ナビーラが四十年前に彼に出したなぞ。彼は毎年「太陽」と答えて、「半分」と言われてきた。
:::

::: clue eg_obs_cairo_great_sphinx_beard
observation: cairo_great_sphinx
kind: hotspot
title: ひげのないあご
description: あごの下には、もとはひげが付いていた。前脚の間で見つかったひげのかけらの一部は、いまロンドンの大英博物館にある。
:::

// 観光案内。ハーゼムが「カイロ一の案内人」として、日本の客向けの持ちネタ（1864年の使節の写真）を出す。
// 事実：1864年、フランスへ向かう日本の使節（池田長発の一行）は、スエズから陸路でカイロへ向かう途中、ギザのピラミッドとスフィンクスを見た。
//   スフィンクスの前の一行の写真が残る（日本語版 Wikipedia「横浜鎖港談判使節団」、英語版「Great Sphinx of Giza」の写真の説明）。
//   写真の中身は、着物の男たちが並ぶ、までにした（撮った人は書かない）。
// 「なぞを出して食べる」はハーゼムの盛り。ラシードが「それは、ギリシアの話だ」で入ってきて、本筋へ。
=== eg_cairo_great_sphinx_guide ===
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
ギザの台地の東の端。観光バスが列になって止まり、乾いた風が、細かい砂を巻き上げていた。
# speaker: narrator
柵の向こうに、スフィンクスが横たわっている。その後ろに、カフラー王のピラミッドがそびえていた。
# speaker: heroine
# emotion: surprised
……思ってたより、顔が近い
# speaker: eg_hazem
近いだろ？　ここは、カイロ一の見物の台だから
# speaker: narrator
ハーゼムは、いつの間にか横に立っていた。今日の名刺と、携帯を、同時に差し出している。
# speaker: eg_hazem
日本のお客さんには、まず、これを見せることにしてる
# speaker: narrator
携帯の画面に、古い白黒の写真。スフィンクスの前に、着物の男たちが並んで、こちらを見ていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
え、侍？　ここで？
# speaker: eg_hazem
百六十年くらい前。フランスへ行く日本の使節が、途中でカイロに寄って、ピラミッドとスフィンクスを見ていったんだ
# speaker: heroine
# emotion: happy
……みんな、すましてる。スフィンクスより、すましてる
# speaker: eg_hazem
ぼくのひいひいじいちゃんが、この人たちを案内した
# speaker: heroine
# emotion: teasing
写ってる？
# speaker: eg_hazem
……写真の、外にいた
# speaker: heroine
# reaction: heroine,teasing_big,music
便利な所だね、写真の外って
# speaker: eg_hazem
カイロの案内人は、だいたい、そこにいるんだよ
# speaker: narrator
風が、また砂を運んできた。{heroine_name}は帽子を押さえて、スフィンクスの首のあたりを見た。
# speaker: heroine
顔はきれいなのに、首から下は、ずいぶん削れてるね
# speaker: eg_hazem
この方は、石を積んで作ったんじゃない。台地の岩を、そのまま彫り残したんだ
# speaker: eg_hazem
この台地は、ピラミッドの石を切り出す場所でもあった
# speaker: eg_hazem
……頭のところは固い岩で、胴のところは柔らかい岩。だから、胴だけ風に負けた
# speaker: heroine
# emotion: surprised
一つの岩なのに、場所で強さが違うんだ
# speaker: eg_hazem
人間と同じ。頭だけ、固い
# speaker: eg_hazem
顔は東。毎朝、ナイルの向こうから上る太陽を、いちばんに見る
# speaker: eg_hazem
それから、この方は、通る旅人になぞを出す。答えられないと――
# speaker: narrator
ハーゼムは両手を広げて、ばくり、と食べる形をした。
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
振り返ると、見物の台の階段の下に、白い口ひげの老人が立っていた。
{ cond("city luxor"):
    # speaker: narrator
    背広の肩に、うっすら砂。杖の先も、靴も、膝まで白い。右の足首には、まだ白い布が巻いてあった。
- else:
    # speaker: narrator
    背広の肩に、うっすら砂。靴は、膝まで白い。
}
# speaker: eg_hazem
ラシードさん。……また、歩いて来たの？
# speaker: eg_rashid
# introduce: eg_rashid
タクシーが、橋の上で値段を変えた。だから、降りた
# speaker: heroine
# reaction: heroine,exasperated,sweat
橋の上から……ここまで、ですか
# speaker: eg_rashid
値段を変える車に、乗る道理はない
{ cond("city luxor"):
    # speaker: eg_rashid
    足は、少し文句を言っている。聞かないことにした
}
# speaker: eg_rashid
ギリシアには、旅人を問いで通せんぼするスフィンクスがいた
# speaker: eg_rashid
声は一つなのに、四本足にも、二本足にも、三本足にもなるものは何か、と
# speaker: eg_rashid
答えられない者は、食われた。答えたのは、オイディプスという男だ。答えは、人。這う赤ん坊と、歩く大人と、杖をつく年寄り
# speaker: eg_rashid
負けたスフィンクスは、高い岩から身を投げた
# speaker: eg_hazem
ほら。なぞは、出すんだよ
# speaker: eg_rashid
ギリシアのは、な。ギザのこの方は、なぞなど出さない。本物は、黙っておられる
# speaker: narrator
ラシードは、スフィンクスのほうへ向き直った。それから、こちらに向けて、声を落とした。
# speaker: eg_rashid
……だから、代わりに、わたしが問う
# speaker: narrator
低くて、遅くて、短い声だった。この人なりの、儀式の声らしかった。
# speaker: eg_rashid
三つ、問う。最初の二つは、この方の話。最後の一つは、ナビーラのなぞだ
# speaker: eg_hazem
ばあちゃんのなぞは、最後なんだ
# speaker: eg_rashid
あの人の問いは、いつも最後に来た。値段の話が、終わったあとに
# speaker: eg_rashid
# term: eg_term_dream_stele
一つ目。この方の前脚の間に、石板が立っている。夢の碑文と呼ばれる
# speaker: narrator
前脚の間に、石板が一枚立っているのが見える。ここからでは、字までは読めない。ラシードは、その石板を、まっすぐ指さした。
# speaker: eg_rashid
# term: eg_term_thutmose_iv
三千四百年ほど前。トトメスという王子が、この台地で狩りをしていた。戦車を走らせ、ライオンを追い、的を射て
# speaker: eg_rashid
昼だ。日がいちばん高い時に、王子は、この方の影で休んだ。……そして、眠った
# speaker: heroine
# emotion: teasing
狩りの途中で、お昼寝
# speaker: eg_rashid
夢の中で、この方が口をきいた。父が息子に話すように
# speaker: eg_rashid
「わたしは、おまえの父。ホルエムアケト＝ケプリ＝ラー＝アトゥム」
# speaker: heroine
# reaction: heroine,surprised,question
名前、長い……
# speaker: eg_rashid
太陽の名前を、四つ重ねて名乗った。地平線のホルス。朝の太陽、ケプリ。昼の太陽、ラー。夕べの太陽、アトゥム
# speaker: eg_rashid
「おまえを、地上の王にしよう。白い冠と赤い冠をかぶせ、二つの国を、おまえのものにしよう」
# speaker: eg_rashid
……その代わりに、神は、ひとつ頼みごとをした

::: quiz eg_cairo_great_sphinx_dream
difficulty: easy
question: 夢の碑文によると、スフィンクスの神は、昼寝をした王子トトメスに「おまえを王にしよう」と約束し、その代わりに、ひとつ頼みごとをしました。何を頼んだのでしょう？
answer: 体に迫ってきた砂を、払いのけること
answer: 欠けた鼻を、元どおりに直すこと
answer: 前に、自分のための新しい神殿を建てること
correct: 1
hint: 神は「手足のどこもかしこも痛む」とこぼしている。この方が横たわっているのは、砂漠の台地の上。
right: 碑文の神は言います。「わたしは手足のどこも痛む。わたしの横たわる聖なる場所の砂が、わたしに迫ってきた。わたしの望むことをしておくれ」。王子は目を覚まし、その言葉を胸にしまいました。トトメス4世は王になった最初の年に、この花崗岩の碑を、前脚の間に造った小さな祠の奥の壁として立てます。「本当は跡継ぎではなかった王子が、王になったことを正しく見せるために夢を書いた」と読む学者もいます。ただ、神に選ばれて王になる話はこの時代によくある型で、碑文だけでは王位の事情は決められない、とも言われます。
wrong: 鼻でも神殿でもなく、砂でした。碑文の神は「手足のどこも痛む。聖なる場所の砂が、わたしに迫ってきた」とこぼして、王子に望みをかなえてくれと頼みます。トトメス4世は王になった最初の年に、この花崗岩の碑を前脚の間に立てました。鼻が壊されたのは、それよりずっと後の時代です。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_rashid
    そう。砂だ。この方は、砂に埋もれるのが、何よりつらい
- else:
    # speaker: eg_rashid
    砂だ。この方は、砂に埋もれるのが、何よりつらい
}
# speaker: eg_rashid
碑文の訳は、王子が目を覚まして、町へ急ぐ所で切れている。砂を払った場面は、残っていない
# speaker: eg_rashid
……だが、王になった
# speaker: eg_hazem
昼寝で、王さまか。ぼくも、昼寝しよう
# speaker: eg_rashid
砂を払う覚悟があるならな
# speaker: eg_rashid
# term: eg_term_horus
ホルエムアケト。地平線の、ホルス。……アケトが、地平線だ
# speaker: narrator
ラシードは足もとの砂に、靴の先で、字を描いた。なだらかな山が二つ。そのあいだに、小さな丸が一つ。
# speaker: eg_rashid
# term: eg_term_akhet
これが、アケト。山が二つ。そのあいだに、太陽
# speaker: heroine
# emotion: smile
かわいい。……絵文字みたい
# speaker: eg_rashid
二つ目。夏至のころの夕方、ここから西を見るとする。太陽は、どこへ沈む

::: quiz eg_cairo_great_sphinx_akhet
difficulty: medium
question: ラシードが砂に描いた「アケト（地平線）」の字は、二つの山の間に太陽が一つ。夏至のころの夕方、スフィンクスのあたりから西を見ると、太陽はどこに沈むでしょう？
answer: スフィンクスの頭の、ちょうど真上
answer: クフ王とカフラー王の、二つのピラミッドの間
answer: いちばん小さい、メンカウラー王のピラミッドの頂上
correct: 2
hint: 砂の字を、もう一度見る。山が二つ。太陽は、どこにある？
right: 夏至のころ、夕日はクフ王とカフラー王のピラミッドの間に沈み、二つの山の間に太陽がある「アケト」の字の形になる、と考古学者の河江肖剰さんは話しています。エジプトの観光・考古省も、夏至の夕日は二つのピラミッドの間に沈むと発表しました。春分と秋分には、スフィンクスの右の肩に沈むそうです。大ピラミッドの元の名は「アケト・クフ（クフの地平線）」。千年以上あとの人々は、スフィンクスを「ホルエムアケト（地平線のホルス）」と呼びました。ただ、造った人がわざとそう並べたのかは、学者の間で意見が分かれています。
wrong: 夏至のころの夕日は、クフ王とカフラー王の、二つのピラミッドの間に沈みます。二つの山の間に太陽がある、「アケト（地平線）」の字の形です。大ピラミッドの元の名は「アケト・クフ（クフの地平線）」。造った人がわざとそう並べたのかは、学者の間で意見が分かれています。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_rashid
    そう。山と山のあいだに、日が入る。字のとおりに
- else:
    # speaker: eg_rashid
    二つの山のあいだだ。字のとおりに、日が入る
}
# speaker: heroine
# emotion: surprised
じゃあ、この方の名前の中に、夏の夕日の沈む場所が書いてあるんだ
# speaker: eg_rashid
名前とは、そういうものだ。呼べば、その物が来る
# speaker: eg_hazem
ぼくの名刺にも書いとこうかな。「呼べば、来る」
# speaker: heroine
# emotion: teasing
それ、もう、だいたい書いてあるのと同じじゃない？
# speaker: narrator
ラシードは、背広の内ポケットから、小さな紙を出した。何度も折りたたまれて、角が丸くなっている。
# speaker: eg_rashid
三つ目。……四十年前、あの人の工房で、わたしが舟を一艘、値切ろうとした
# speaker: eg_rashid
あの人は、一ポンドも引かなかった。代わりに、なぞを出した。解けたら引いてあげる、と
# speaker: narrator
ラシードは紙を開いた。手紙のにじんだ最後の行と、同じ形の字が並んでいた。
# speaker: eg_rashid
毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの
# speaker: narrator
# item_out: eg_cairo_riddle_notes
{heroine_name}は手帳を出して、なぞを一字ずつ書き写した。
# speaker: heroine
# emotion: serious
……毎朝、生まれる
# speaker: eg_rashid
わたしは、その場で答えた。太陽、と
# speaker: eg_rashid
毎朝、東から生まれる。夕べには空の女神に飲み込まれ、夜のあいだ女神の体の中を通って、朝にまた生まれる。……帰ってくる
# speaker: eg_rashid
あの人は、笑って言った。「半分」
# speaker: heroine
# reaction: heroine,surprised,question
半分？
# speaker: eg_rashid
次の年も、太陽と答えた。「半分」。その次の年も。……四十年、半分だ
# speaker: eg_hazem
ばあちゃん、四十年、同じこと言ってたの？
# speaker: eg_rashid
同じ顔でな
# speaker: eg_rashid
だから、名前が違うのだと思った。名を呼べば、命と答える。……太陽の、本当の名前がいるのだと
# speaker: eg_rashid
朝のケプリ。昼のラー。夕べのアトゥム。地平線のホルス
# speaker: eg_rashid
古い本も、壁の字も、ずいぶん読んだ。太陽の名前を、四十年かけて集めた
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # emotion: surprised
    王家の谷の、階段の天井……。太陽の別の名前が、七十いくつ。わたし、十で数えるのやめちゃった
    # speaker: eg_rashid
    わたしは、全部、言った
}
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: eg_hazem
    ケプリなら、ぼくがカルナックで教えたよ。スカラベの、朝の太陽
    # speaker: eg_rashid
    四十年、遅い
}
# speaker: eg_rashid
どの名前を言っても、あの人は「半分」と言った。……そして、答えを教えずに逝った
# speaker: narrator
# pause: 600
風が、紙の端を揺らした。ラシードは、それを指で押さえた。
# speaker: eg_rashid
君たちに、問う。この方の前で

::: quiz eg_cairo_great_sphinx_aish
difficulty: medium
question: ナビーラのなぞ。「毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの」。ラシードは四十年、「太陽」と答えて、「半分」と言われてきました。四つの言葉が全部合うのは、どれでしょう？
answer: 太陽。夕べに空の女神に飲み込まれ、朝にまた生まれる
answer: アエーシ。エジプトの、平たく丸いパン
answer: ナイルの水。毎朝くまれて、毎朝飲まれる
correct: 2
hint: 太陽が飲み込まれるのは、朝ではなく夕方。毎朝焼かれて、毎朝食べられるものは？　エジプトの言葉で「生きる」は「アーシュ」。
right: エジプトでパンは「アエーシ」。アラビア語の「生きる」と同じ根から来た言葉で、「暮らし・命」の意味も持ちます。パンが暮らしのまん中にあったから同じ言葉になった、と言い伝えられています。毎朝焼かれて（生まれ）、毎朝食べられ、次の朝また店に並ぶ（帰ってくる）。名を呼べば、命。太陽は、生まれるのも帰ってくるのも合いますが、空の女神ヌトに飲み込まれるのは夕方で、名前も「命」ではありません。四つのうち、二つ。だから「半分」でした。
wrong: 答えはアエーシ、エジプトのパンです。毎朝焼かれ、毎朝食べられ、次の朝また並ぶ。名前は、アラビア語の「生きる」と同じ根の言葉で、「暮らし・命」の意味も持ちます。太陽は、生まれるのと帰ってくるのは合いますが、飲み込まれるのは夕方で、名前も「命」ではありません。だから「半分」でした。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_rashid
    ……アエーシ
    # speaker: narrator
    ラシードは、その言葉を、口の中でもう一度言った。噛むように。
- else:
    # speaker: heroine
    # emotion: serious
    ……アエーシ。パンなんだ。名前が、命
    # speaker: narrator
    ラシードは、紙から目を上げなかった。
}
# speaker: eg_rashid
パン
# speaker: eg_rashid
……四十年、毎朝、答えをちぎって、豆につけて食べていた
# speaker: narrator
口ひげの下から、短い笑いが漏れた。一度。二度。三度目は、咳になった。
# speaker: eg_hazem
だいじょうぶ？
# speaker: eg_rashid
笑い慣れていないだけだ
# speaker: heroine
# emotion: smile
でも、ナビーラさんの「半分」って、意地悪じゃなかったのかも
# speaker: heroine
太陽は、毎朝生まれる。毎朝帰ってくる。……そこは、ちゃんと合ってたんです。外れてたのは、食べられる時間と、名前だけ
# speaker: eg_rashid
……半分は、合っていた、と
# speaker: eg_hazem
あ
# speaker: narrator
ハーゼムが、指を鳴らした。
# speaker: eg_hazem
上エジプトのパン。アエーシ・シャムシ。……太陽のパン、って意味。生地を、お日さまに当てて膨らませるんだ
{ cond("seen eg_luxor_hotel_first_morning"):
    # speaker: heroine
    # reaction: heroine,surprised_big,sparkle
    ルクソールの宿の、あの太陽のパン！
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,sparkle
    太陽の、パン！
}
# speaker: narrator
ラシードは、しばらく黙っていた。それから、紙を、元の折り目どおりにたたんだ。
# speaker: eg_rashid
アエーシと、シャムス。パンと、太陽。……わたしは毎年、半分を当てていたのか
# speaker: eg_rashid
あの人は、一ポンドも引かなかった。……だが、答えは、毎年、半分ずつ、くれていたのだな
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: serious
    パンといえば……宿の朝のパン、舳先に、目の印が押してあるんです
    # speaker: eg_rashid
    目の印？
    # speaker: narrator
    ラシードの眉が、少し寄った。
    # speaker: eg_rashid
    ナビーラの工房の舟は、舳先に目を入れる。道を間違えないように。……それを、パンに？
    # speaker: narrator
    ラシードはそれ以上は言わず、たたんだ紙を、内ポケットにしまった。
}
{
- quiz_score == 3:
    # speaker: eg_rashid
    三つとも。わたしが四十年かけて半分だったものを、ひと息で
- quiz_score == 2:
    # speaker: eg_rashid
    二つ。……わたしの四十年より、だいぶ上等だ
- else:
    # speaker: eg_rashid
    かまわん。わたしは、四十年で、半分だ
}
# speaker: eg_hazem
待って。じゃあ、ばあちゃんの手紙の最後の行は、パン？　……パンが、どうしたの？
# speaker: eg_rashid
なぞの答えは、答えだ。手紙の続きは、君たちが読みなさい
# speaker: narrator
ハーゼムは何か言いかけて、腕時計を見た。顔色が変わる。
# speaker: eg_hazem
バスの時間！　日本の団体！
# speaker: eg_hazem
侍の写真、見せなきゃ
# speaker: narrator
ハーゼムは階段を二段ずつ駆け上がり、観光客の帽子の波にまぎれて、見えなくなった。
# speaker: heroine
# reaction: heroine,teasing,music
……写真の外に、行っちゃった
# speaker: eg_rashid
では、わたしも帰る
# speaker: heroine
# emotion: worried
また、歩いて……ですか
{ cond("city luxor"):
    # speaker: eg_rashid
    杖があるから、今日は三本足だ。……ギリシアのなぞの、最後の足だな
- else:
    # speaker: eg_rashid
    帰りの道の値段は、行きと同じだ。払える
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
    うん。四十年、毎年、半分ずつ。……ナビーラさん、払い方が上手
    # speaker: heroine
    値引きはしないけど、ちゃんと、くれてる
* [「明日の朝、パンの名前を呼んでみよう」 # option: call_the_bread]
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    アエーシ、って？　……命、って答えてくれるかな
    # speaker: heroine
    # emotion: teasing
    答えなかったら、そっちが代わりに答えてね。低く、遅く、短く
* [黙って、二つのピラミッドの間の空を見る # option: look_west]
    # rel: spark +1
    # speaker: narrator
    日はまだ高い。二つのピラミッドの間には、白っぽい空があるだけだった。
    # speaker: narrator
    {heroine_name}も黙って、同じ所を見た。肩が触れそうで、触れない距離のまま。
    # speaker: heroine
    # emotion: shy
    ……夏至に、ここで見たら、字になるんだよね。山と、山と、太陽
-
# speaker: narrator
{heroine_name}は、バッグから舟を出して、舳先の目を指でなぞった。
# speaker: heroine
# emotion: smile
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
台地を下りた通りに、パピルスの店が何軒も並んでいた。どの店先でも、絵の字を描いた紙が、風に揺れている。
# speaker: narrator
一軒の奥で、若い女性が作業台に身をかがめていた。開いた古い本と、描きかけの紙を見比べながら、細い筆を動かしている。
# speaker: eg_shaimaa
# unnamed
フクロウは、m。口は、r。……この丸いのは、パン。パンは、t
# speaker: heroine
# reaction: heroine,surprised,exclamation
パン！
# speaker: narrator
女性が顔を上げた。こちらを見て、それから、自分の筆の先を見た。
# speaker: eg_shaimaa
# unnamed
……字の話、好き？
# speaker: heroine
# emotion: happy
今日は、パンにすごく縁があって
# speaker: eg_shaimaa
# cutin: name
シャイマー。紙を作って、字を描いてる。……ほんとは、字を読むほうが好き
# speaker: eg_cairo_papyrus_owner
シャイマー！　字の話はいい。紙を売れ。古代と同じ紙だ、と言え
# speaker: eg_shaimaa
古代と同じ紙です。……はい、言った
# speaker: heroine
# emotion: teasing
今の、すごく早口でした
# speaker: eg_shaimaa
一回言えば、いいの。あとは、字の時間
# speaker: eg_shaimaa
壁や石の字を読むなら、最初にすることは、二つだけ
# speaker: eg_shaimaa
# term: eg_term_cartouche
一つ。輪を探す。細長い輪の中は、王さまの名前。輪を見つけたら、そこから読みはじめる
# speaker: eg_shaimaa
二つ。向きを見る
# speaker: narrator
シャイマーは、描きかけの紙をこちらに向けた。フクロウが一羽、横を向いている。その隣に、口と、丸いパン。

::: quiz eg_cairo_sphinx_papyrus_direction
difficulty: easy
question: シャイマーの紙の字の列。フクロウも、ほかの鳥や人の字も、みんな左を向いています。この列は、どちらから読むのでしょう？
answer: 顔の向いている左から、右へ
answer: 顔の向きとは逆に、右から左へ
answer: 向きに関係なく、いちばん大きな字から
correct: 1
hint: 字の顔は、行の始まりを向いている。読む人を、迎えるように。
right: ヒエログリフは、右からも左からも、縦にも書けます。どちらから読むかを教えるのは、人や動物の字の顔。顔の向いている側が行の始まりで、そちらから読みます。顔が左を向いていたら、左から右へ。上と下では、上が先です。絵の横に添えた字は、その人物のほうを向くので、壁の前では、まず誰の言葉かを顔の向きで探せます。
wrong: 顔の向いている側から読みます。字の顔は、行の始まりを向いています。顔が左を向いていたら、左から右へ。上と下では、上が先です。
:::

{ quiz_correct:
    # speaker: eg_shaimaa
    そう。字は、読む人のほうを向いてる。……迎えに来てくれてるの
- else:
    # speaker: eg_shaimaa
    顔のほうから。字は、読む人のほうを向いてるの。……迎えに来てくれてるみたいに
}
# speaker: heroine
# emotion: smile
じゃあ、これは……フクロウで、m。口で、r。パンで、t
# speaker: eg_shaimaa
母音は、書かない。読む人が、足すの
# speaker: heroine
# emotion: surprised
母音なし……。わたしの名前、すかすかになっちゃいそう
# speaker: eg_shaimaa
日本の名前は、母音がいっぱいあるからね。書くと、骨だけになる。……でも、骨があれば、名前は立つ
# speaker: eg_shaimaa
名前は、大事なの。古い話だと、名前を知られたら、握られる
# speaker: heroine
# reaction: heroine,surprised,question
握られる？
# speaker: eg_shaimaa
太陽の神さま、ラーの話。……ラーは年をとって、口から、よだれを垂らすようになった
# speaker: heroine
# emotion: exasperated
神さまなのに
# speaker: eg_shaimaa
女神のイシスは、そのよだれを、土と練った。蛇を作って、ラーが毎日通る道に置いたの
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
神さまのよだれで、蛇……！　イシス、手段を選ばないね
# speaker: eg_shaimaa
蛇はラーを噛んだ。毒は、誰にも消せない。イシスだけが言った。「名前を教えて。自分の名を言う者は、生きるのだから」
# speaker: narrator
シャイマーは、筆の尻で、紙の上の何も書いていない所を、とん、とたたいた。
# speaker: eg_shaimaa
ラーは、苦しみながら、名前を並べた。朝はケプリ。昼はラー。夕べはアトゥム
# speaker: eg_shaimaa
イシスは首を振った。「その中に、あなたの名前はない」
# speaker: heroine
# emotion: serious
……朝はケプリ、昼はラー、夕べはアトゥム
# speaker: heroine
ラシードさんが四十年かけて集めた名前……全部、表の名前だったんだ
# speaker: eg_shaimaa
誰？
# speaker: heroine
# emotion: smile
四十年、なぞなぞに「太陽」って答え続けた人がいるんです。……答えは、パンだったんですけど
# speaker: narrator
シャイマーは、紙の上の丸いパンの字を見て、ふきだした。
# speaker: heroine
それで、ラーは？
# speaker: eg_shaimaa
最後には、明かした。息子のホルスにだけ伝えること、っていう約束で
# speaker: eg_shaimaa
名前は、ラーの体から、イシスの体へ移った。毒は消えて、ラーは元気になった
# speaker: eg_shaimaa
秘密の名前そのものは、どこにも書いてない。その話のパピルスにも
# speaker: eg_shaimaa
この話はね、蛇やサソリに噛まれた人を治すおまじないの中に書いてあったの
# speaker: eg_shaimaa
病気の人を、苦しむラーに見立てて、同じように治りますように、って
# speaker: heroine
# emotion: smile
自分の名前を言えば、生きる。……名を呼べば、命と答える
# speaker: heroine
ナビーラさん、この話、知ってたのかな
# speaker: eg_shaimaa
王さまの名前の輪も、名前を守る輪だった、って言われてる
# speaker: eg_shaimaa
輪のもとは、ひもを結んで閉じた輪、シェン。いつまでも守る、っていう印
# speaker: eg_shaimaa
名前、書いていかない？　輪の中に、一つずつ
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
    わたし？　……書いてもらいたい。言い出したの、わたしね
    # speaker: heroine
    シャイマーさん。二人の名前を、一つずつ、お願いします
    -> written
* [「今日は、字を教わっただけで十分」 # option: no_cartouche]
    # speaker: heroine
    # emotion: smile
    うん。パンの字、覚えたしね
    -> farewell

= written
# speaker: narrator
# item_show: eg_cairo_cartouche
シャイマーは乾いた一枚を選んで、細い筆で、名前を二つ、絵の字で描いた。片方に{player_name}、もう片方に{heroine_name}。
# speaker: eg_shaimaa
顔は、ちゃんと、読む人のほうに向けておいた
# speaker: heroine
# emotion: happy
ふふ。……迎えに来てくれてる
# speaker: eg_shaimaa
輪は、自分たちで描いて。守ってほしい名前を、囲むの
# speaker: narrator
{heroine_name}がシャイマーから筆を借りて、{player_name}の名前のまわりに、先に輪を描いた。迷いのない、ひと筆だった。
# speaker: heroine
# emotion: teasing
次は、そっちの番。わたしの名前、はみ出さないようにね
-> eg_cairo_sphinx_papyrus_ring ->
# speaker: eg_shaimaa
乾くまで、折らないで。……輪は、名前を、ずっと守るから
-> END

= short
# speaker: heroine
# emotion: smile
書いてもらうのも、いいね。……でも今日は、字の読み方を教わっただけで十分
-> farewell

= farewell
# speaker: eg_shaimaa
また来て。今度は、壁の字を一緒に読もう。……店主のいない時に
-> END

// ───── パピルスの店の、名前の輪。ミニゲーム「名前の輪」（# minigame: cartouche_ring）。
// 彼女が先に主人公の名前の輪を描き、次に主人公が、彼女の名前の輪を描く（紙の上の板に彼女の名前が書いてある）。
// 噛み合いの選択ではない（場面の中の遊び）。結果の選択肢に関係値は付けない。
// どの結果でも、輪が描かれて乾くのを待つ流れへ戻る（変わるのは数行だけ）。おまかせは closed_ring。
=== eg_cairo_sphinx_papyrus_ring ===
# speaker: eg_shaimaa
筆は細いから、力を入れないで。広げたいほうへ、すっとなぞって
# speaker: narrator
# minigame: cartouche_ring auto closed_ring
{heroine_name}の名前は、輪のないまま、乾いた紙の真ん中で待っている。
* [輪：名前のまわりに、余白をあけて輪が閉じた # option: closed_ring]
    # speaker: narrator
    名前の字が、輪の中にゆったり収まった。シャイマーが、筆の先で輪の端を少しだけ揃える。
    # speaker: heroine
    # emotion: happy
    ……囲まれてるだけなのに、ちょっと守られてる気がする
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
    最初は、みんなそう。足りなければ、足せばいいの
    # speaker: heroine
    # emotion: smile
    足してもらえてよかった。名前だけ、置いていかれるところだった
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
パピルスの店を出て、台地の入口の向かいまで戻った。土産物の店、ラクダ引き、窓に干した洗濯物。
# speaker: narrator
角の小さな店が、ちょうど鉄の戸を半分下ろしたところだった。戸の上に、色のはげた看板がかかっている。
# speaker: heroine
# emotion: surprised
……あ
# speaker: narrator
看板のいちばん端に、細い線で描いた、舟の舳先。その先に、目が一つ。
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    宿の朝のパンの、目の印と同じ……
- else:
    # speaker: heroine
    わたしの舟の、舳先の目と同じ……
}
# speaker: narrator
{heroine_name}は携帯をかざして、看板のアラビア語を訳させた。画面に、ぎこちない日本語が並ぶ。
# speaker: heroine
# emotion: serious
「目の舟の、パン」。……それと、数字。創業、二〇一一
# speaker: narrator
半分下りた戸の向こうから、まだ温かい窯の匂いがした。中に、人の気配はない。
# speaker: heroine
朝に焼いて、朝に売り切れて……明日の朝、また帰ってくるんだ
# speaker: heroine
# emotion: smile
なぞの答えの、お店みたい
# speaker: narrator
{heroine_name}は、看板を一枚、写真に撮った。それから、携帯をしまった。どこにも載せなかった。
# speaker: heroine
# emotion: teasing
これは、まだ載せない。……わたしたちだけの、なぞにしとく
-> END
