INCLUDE modules.ink
-> DONE

// 大スフィンクスの場所のファイル。2026-12-21 に、観光の案内を中心に書き直した。
// ここは何か：人の頭とライオンの体の、大きな像。台地の岩を彫り残して造った。顔は日の昇る東を向く。
// 見どころ（歩く順）：見物台から顔と欠けた鼻（ナポレオンの大砲は作り話）・削れた胴 → 前脚の間の夢の碑文（クイズ dream）
//   → 後ろの二つのピラミッドと「地平線」の字（クイズ akhet）。そのあと、ラシードがナビーラのなぞなぞを出す（クイズ aish）。
// 旅のコツ：ギザ台地の入場は夕方の四時まで（彼女の一言）。
// 案内はハーゼム（1864年の日本の使節の写真。鼻の話をまちがえて、彼女が正す）と、ラシード（夢の碑文・地平線の字）。
// なぞなぞの答えは手がかり帳に入り（頭の # on_done: clue eg_clue_cairo_aish）、宿の「捜査会議」（eg_cairo_hotel.ink）が読む。
// この場面は、ルクソールへ行く前にも後にも遊べる。だから、舟の底の字（窯）には触れない。
// 事実の元：Wikipedia「Great Sphinx of Giza」「Dream Stele」「Sphinx」「Akhet (hieroglyph)」「Great Pyramid of Giza」
//   「Egyptian cuisine」、日本語版 Wikipedia「横浜鎖港談判使節団」、エジプト観光・考古省の「The Great Sphinx」「Giza Plateau」、
//   National Geographic（2018）と Archaeology（2020）の夏至・春分の夕日。
// 架空【仮定】：ナビーラのなぞなぞと「半分」、ラシードが橋の上でタクシーを降りたこと。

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
description: 「毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの」。答えはアエーシ。エジプトの言葉でパンのことで、「暮らし・命」という意味もある。四十年前にナビーラがラシードに出したなぞなぞで、ラシードは毎年「太陽」と答えては、「半分」と言われてきた。
:::

::: clue eg_obs_cairo_great_sphinx_beard
observation: cairo_great_sphinx
kind: hotspot
title: ひげのないあご
description: あごの下には、もとはひげが付いていた。前脚の間で見つかったひげのかけらのうち一部は、今、ロンドンの大英博物館にある。
:::

// 観光案内（本筋の場面が最初に呼ぶ）。見物台から、像の正体・顔と鼻・削れた胴。
// ハーゼムは日本の客向けの持ちネタ（1864年の使節の写真）を出し、鼻はナポレオンの大砲だとまちがえて、彼女に正される。
// 写真そのものは、旅の図鑑の札（eg_term_ikeda_mission）で見せる（2026-12-16のユーザー判断「なんとしても写真を見たい」）。
// 「なぞなぞを出して食べる」はハーゼムの盛り。ラシードが「それは、ギリシアの話だ」で入ってきて、本筋へ。
=== eg_cairo_great_sphinx_guide ===
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
ギザの台地の東の端の、見物台に上った。乾いた風が、細かい砂を巻き上げている。
# speaker: narrator
# term: eg_term_khafre
柵の下に、スフィンクスが横たわっていた。その後ろに、カフラー王のピラミッドがそびえている。
# speaker: heroine
# emotion: surprised
……思ってたより、顔が近いね。人の頭に、ライオンの体
# speaker: heroine
顔は、日の昇る東を向いてるの。毎朝、だれよりも先に日の出を見るんだって
# speaker: eg_hazem
近いだろ？　ここは、カイロ一の見物台だからね
# speaker: narrator
ハーゼムが、いつの間にか横に立っていた。携帯の画面を、こちらへ差し出している。
# speaker: eg_hazem
日本のお客さんには、まずこれを見せることにしてるんだ
# speaker: narrator
# term: eg_term_ikeda_mission
画面には、古い白黒の写真が映っていた。スフィンクスの前に着物の男たちが並んで、こちらを見ている。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
え、侍？　ここで？
# speaker: eg_hazem
百六十年くらい前の写真だよ。フランスへ行く日本の使節が、途中でカイロに寄って、スフィンクスを見ていったんだ
# speaker: heroine
# emotion: happy
みんな、すました顔してる。スフィンクスより、すましてるかも
# speaker: heroine
# emotion: smile
……この写真でも、もう鼻がないね
# speaker: eg_hazem
鼻はね、ナポレオンの兵隊が大砲で撃ち落としたんだ。有名な話だよ
# speaker: heroine
# emotion: teasing
それ、作り話だって本に書いてあったよ。ナポレオンが来る六十年くらい前の絵で、もう鼻がないんだって
# speaker: heroine
ほら、鼻の付け根と鼻の下に、のみを打ち込んだ跡があるでしょ。だれかが、わざと削り取ったの
# speaker: eg_hazem
……カイロ一の案内人も、ときどき、まちがえる
# speaker: narrator
風がまた砂を運んできた。{heroine_name}は帽子を押さえて、スフィンクスの首のあたりを見た。
# speaker: heroine
顔はきれいなのに、首から下は、ずいぶん削れてるね
# speaker: eg_hazem
スフィンクスは、石を積んで作ったんじゃない。台地の岩を、そのまま彫り残して作ったんだ
# speaker: eg_hazem
頭のところは固い岩で、胴のところは柔らかい岩なんだ。だから、胴だけ風に削られちゃった
# speaker: eg_hazem
それから、スフィンクスは、通りかかった旅人になぞなぞを出す。答えられないと――
# speaker: narrator
ハーゼムは両手を大きく広げて、ばくりと食べるまねをした。
# speaker: heroine
# reaction: heroine,surprised,question
……食べちゃうの？
# speaker: narrator
後ろから、低い声がした。
# speaker: eg_rashid
それは、ギリシアの話だ
->->

// ───── 本筋。ラシードが「スフィンクスの代わりに」三つ問う。前脚の間の夢の碑文 → 後ろの二つのピラミッドと地平線の字 → ナビーラのなぞなぞ。
// 場面の中の順は 案内 → クイズ → 観察（-> observe -> は場面の終わり）。
// クイズの結果がどうでも話は進み、なぞなぞの答えは手がかり帳に入る（頭の # on_done: clue）。主人公の3択はどれも正解にしない。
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
振り返ると、見物台の階段の下に、白い口ひげの老人が立っていた。靴からズボンの膝まで、砂で白くなっている。
# speaker: eg_hazem
ラシードさん。……また歩いて来たの？
# speaker: eg_rashid
# introduce: eg_rashid
タクシーが、橋の上で急に値段を上げた。だから、降りた
# speaker: heroine
# reaction: heroine,exasperated,sweat
橋の上から、歩いてきたんですか……。台地の入場は夕方の四時までなのに、よく間に合いましたね
# speaker: eg_rashid
四時に閉まるなら、三時に着けばいい。途中で値段を変える車に、乗る理由はない
{ cond("seen eg_luxor_depart_rashid"):
    # speaker: eg_rashid
    足のことなら、心配いらん。あれとは、ルクソールで話がついた
}
# speaker: eg_rashid
# term: eg_term_oedipus
旅人になぞなぞを出して食ったのは、ギリシアの話のスフィンクスだ。ギザのこの方は、なぞなぞなど出さない。黙っておられる
# speaker: eg_rashid
……だから、この方の代わりに、わたしが問う。問いは三つ。最後の一つが、ナビーラのなぞなぞだ
# speaker: narrator
ラシードは見物台を下りて、スフィンクスの正面へ回った。前脚の間に、人の背の倍ほどもある石板が立っている。
# speaker: eg_rashid
# term: eg_term_dream_stele
一つ目。これが「夢の碑文」だ。ここに、この方が見せた夢の話が刻んである
# speaker: eg_rashid
# term: eg_term_thutmose_iv
三千四百年ほど前、トトメスという王子が、狩りの途中に、この方の影で昼寝をした
# speaker: heroine
# emotion: teasing
狩りの途中で、お昼寝しちゃったんだ
# speaker: eg_rashid
すると夢の中で、この方が「おまえを王にしよう」と言った。……その代わりに、ひとつ頼みごとをした

::: quiz eg_cairo_great_sphinx_dream
difficulty: easy
question: 夢の碑文によると、スフィンクスの神は、昼寝をした王子トトメスに「おまえを王にしよう」と約束して、その代わりに、ひとつ頼みごとをしました。何を頼んだのでしょう？
answer: 体に迫ってきた砂を、払いのけること
answer: 欠けた鼻を、元どおりに直すこと
answer: 自分の前に、新しい神殿を建てること
correct: 1
hint: スフィンクスが横たわっているのは、砂漠の台地の上です。
right: 碑文の神は「聖なる場所の砂が、わたしに迫ってきた。わたしの望むことをしておくれ」と頼みます。王になったトトメス4世は、その最初の年に、この碑を前脚の間に立てました。
wrong: 答えは砂です。碑文の神は「聖なる場所の砂が、わたしに迫ってきた」とこぼして、王子に助けを求めます。鼻が壊されたのは、それよりずっと後の時代です。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_rashid
    そう、砂だ。この方は、砂に埋もれるのが何よりつらいのだ
- else:
    # speaker: eg_rashid
    答えは、砂だ。この方は、砂に埋もれるのが何よりつらいのだ
}
# speaker: eg_hazem
昼寝して王さまになれるのか。ぼくも昼寝しよう
# speaker: eg_rashid
砂を払う覚悟があるならな
# speaker: heroine
# emotion: smile
王さまになってから、この石板を立てたんだよね。夢の話を、ちゃんと石に残したんだ
# speaker: narrator
ラシードは、スフィンクスの後ろに並ぶ二つのピラミッドを見上げた。それから、足もとの砂に靴の先で字を描いた。山が二つ並び、そのあいだに小さな丸が一つある。
# speaker: eg_rashid
# local_word: eg_cairo_word_akhet
二つ目だ。これは、昔のエジプトの「地平線」という字だ。山が二つあって、そのあいだに太陽がある
# speaker: heroine
# emotion: smile
かわいい。……絵文字みたい
# speaker: eg_rashid
# term: eg_term_horus
のちの時代の人々は、この方を「地平線のホルス」と呼んで、太陽の神として拝んだ
# speaker: eg_rashid
夏至のころの夕方に、ここから西を見るとする。太陽は、どこへ沈むか

::: quiz eg_cairo_great_sphinx_akhet
difficulty: medium
question: ラシードが砂に描いた「地平線」の字は、二つの山の間に太陽がある形です。夏至のころの夕方、スフィンクスのあたりから西を見ると、太陽はどこに沈むでしょう？
answer: スフィンクスの頭の、ちょうど真上
answer: クフ王とカフラー王の、二つのピラミッドの間
answer: いちばん小さい、メンカウラー王のピラミッドの頂上
correct: 2
hint: 砂に描いた字を、もう一度見てみましょう。太陽は、どこにありますか？
right: 夏至のころの夕日は、クフ王とカフラー王のピラミッドの間に沈み、「地平線」の字と同じ形になります。ただ、造った人がわざとそう並べたのかは、学者の間で意見が分かれています。
wrong: 夏至のころの夕日は、クフ王とカフラー王の、二つのピラミッドの間に沈みます。二つの山の間に太陽がある、「地平線」の字と同じ形です。わざとそう並べたのかは、学者の間で意見が分かれています。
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
ピラミッドが二つで、字の山も二つ。……景色がそのまま、字になるんだ
# speaker: narrator
ラシードは、背広の内ポケットから、小さな紙を出した。何度も折りたたまれて、角が丸くなっている。
# speaker: eg_rashid
# term: eg_term_haggling
三つ目だ。四十年前、わたしはナビーラの工房で、一度だけ値切ろうとした
# speaker: eg_rashid
あの人は、一ポンドも引かなかった。代わりに、なぞなぞを出した。「解けたら値引きしてあげる」と言ってな
# speaker: eg_rashid
毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの
# speaker: narrator
{heroine_name}は手帳を出して、なぞなぞを一字ずつ書き写した。
# speaker: eg_rashid
わたしは「太陽」と答えた。あの人は笑って、「半分」と言った。次の年も、その次の年もだ
# speaker: eg_hazem
ばあちゃん、四十年、同じこと言ってたの？
# speaker: eg_rashid
ああ。毎年、同じ顔でな。……そして、答えを教えずに逝った。では、この方の前で、君たちに問おう

::: quiz eg_cairo_great_sphinx_aish
difficulty: medium
question: ナビーラのなぞなぞです。「毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの」。ラシードは四十年、「太陽」と答えては、「半分」と言われてきました。答えは、どれでしょう？
answer: 太陽。夕方に空の女神に飲み込まれ、朝にまた生まれる
answer: アエーシ。エジプトの、平たく丸いパン
answer: ナイルの水。毎朝くまれて、毎朝飲まれる
correct: 2
hint: 毎朝焼かれて、毎朝食べられるものは？　エジプトの言葉で、「生きる」は「アーシュ」です。
right: エジプトでは、パンを「アエーシ」と言います。「生きる」と同じ根から来た言葉で、「暮らし・命」という意味もあります。パンは毎朝焼かれ、毎朝食べられ、次の朝にはまた店に並びます。太陽は「生まれる」と「帰ってくる」しか合いません。だから「半分」でした。
wrong: 答えはアエーシ、エジプトのパンです。毎朝焼かれ、毎朝食べられ、次の朝にはまた店に並びます。名前は「生きる」と同じ根から来た言葉で、「暮らし・命」という意味もあります。太陽は「生まれる」と「帰ってくる」しか合わないので、「半分」でした。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_rashid
    # local_word: eg_cairo_word_aish
    # term: eg_term_aish
    ……アエーシ
    # speaker: narrator
    ラシードはその言葉を、口の中でもう一度くり返した。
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
……わたしは四十年、毎朝その答えをちぎって、豆につけて食べていたわけだ
# speaker: narrator
口ひげの下から、短い笑い声が漏れた。一度、二度。三度目は、咳になった。
# speaker: heroine
# emotion: smile
でも、「半分」って、意地悪じゃなかったのかも。太陽は、毎朝生まれて、毎朝帰ってくる。そこは、ちゃんと合ってたんです
# speaker: eg_rashid
あの人は、一ポンドも引かなかった。……だが、答えは毎年、半分ずつくれていたのだな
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
待って。じゃあ、ばあちゃんの手紙の最後の行は、パンのこと？　……金の話の最後に、なんでパン？
# speaker: eg_rashid
わたしが知っているのは、なぞなぞの答えまでだ。手紙の続きは、君たちが読みなさい
# speaker: narrator
{heroine_name}は、手帳の「二、スフィンクスの前で、なぞなぞを聞く。」の行に線を引いて、その横に「答えは、パン」と書いた。
# speaker: narrator
ハーゼムは腕時計を見て、「バスの時間だ！」と叫ぶと、階段を二段ずつ駆け上がっていった。
# speaker: eg_rashid
では、わたしも帰る。歩いて帰れば、値段は行きと同じだ
# speaker: narrator
# leave: enemy
ラシードは軽く帽子に手をやり、砂の上を、ゆっくり歩いていった。
# speaker: heroine
# emotion: smile
……ねえ。毎朝食べてるものが、なぞなぞの答えだったね
* [「ラシードさん、ちゃんと半分は当たってたね」 # option: half_right]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    うん。値引きはしないけど、代わりに答えを毎年半分ずつ払ってたんだね。……ナビーラさん、上手な払い方をするね
* [「明日の朝、パンの名前を呼んでみよう」 # option: call_the_bread]
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    「アエーシ」って？　……「命」って答えてくれるかな
    # speaker: heroine
    # emotion: teasing
    パンが答えなかったら、代わりに答えてね。ラシードさんみたいに、低く、遅い声で
* [黙って、二つのピラミッドの間の空を見る # option: look_west]
    # rel: spark +1
    # speaker: narrator
    日はまだ高い。二つのピラミッドの間には、白っぽい空があるだけだった。{heroine_name}も黙って、同じ所を見ていた。
    # speaker: heroine
    # emotion: shy
    ……夏至にここで見たら、あの字になるんだよね。山と、山と、太陽で
-
# speaker: heroine
# emotion: smile
行こっか。……明日の朝のパン、ちょっと楽しみになってきた
-> observe ->
-> END
