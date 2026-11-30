INCLUDE modules.ink
-> DONE

// 「呪いの猫」の通し線のルクソールの側（2026-11-30。REWRITE_20261130 8章）。人物と猫の決まりは eg_cairo_inserts_caper.ink の頭のコメント。
//
// ハリソン・オコーネル（eg_harrison、39）：冒険家を名乗る。本業は、よその国の小さな町の測量士。初めての長い休みで、冒険家の格好をして来た。
// - 冒険映画へのオマージュ：名前は二つの冒険映画の、役者と役の名前のもじり。つば広の帽子、腰に巻いた革の上着（暑いので着ない）、
//   鞭の代わりの鉄の巻き尺、罠を疑って石の継ぎ目を叩く、絵の蛇が怖い、転がってくる物から一直線に逃げる、帽子を落とすと必ず飛びついて拾う。
// - 欲しいもの：一度でいいから、測る前に飛びこむ冒険。弱さ：どうしても先に測ってしまう（声に出して数字を言う）。絵の蛇が怖い（本物は平気）。
// - 声：大きな冒険の語りと、測量の細かい数字が、同じ文に入る。「止まれ。罠だ。……排水の溝だ。幅十四センチ」
// - 本気の場面：オットーが猫を神殿の奥の部屋に「返そう」とするのを、蛇の絵の前で、足を震わせたまま止める。古い物のある所に、自分たちが足していい物は何もない、と。
//   縄を越えない。古い物に触らない（盗掘の害を笑いにしない。8章）。

// 【寄り道3】ハトシェプスト女王葬祭殿（本筋の推理クイズの後。長い坂の途中）
// 時点：はじめは王家の谷の本筋の後に置いたが、谷ではエドマンドの場面（-1）と同じ訪問になり、アクの強い人物が続くので、ここへ移した（2026-11-30）。
// ここの前は、ワーエルとヌールの親子（普通の人）の推理クイズ。後に続く突飛な人物の場面はない。
// 意図：ハリソンの初めての顔と、オットー。オットーは「呪いの物は、古い所へ返すもの」と本で読んで、猫を神殿のいちばん奥へ置きに来た（書いてある物を信じる）。
// 笑い：石の継ぎ目を罠だと疑う／オットーが落とした手のひらほどの猫が長い坂を転がってきて、ハリソンが坂を一直線に駆け下りて逃げる。
// 彼女が足の裏で止める（彼女が体を動かす見せ場）／上の段の入口の、絵の蛇。
// 選択：オットーをどう止めるか（言葉を札にする／底を見せる／帽子が飛ぶ）。どれでも、オットーは奥へ入らず、猫を抱いて帰っていく。
// どの順でも：地下鉄で猫を預かっていれば「同じ猫がかばんにもいる」、タクシーでマーガレットに会っていれば、オットーが彼女の請求書の心配をする。
// 土地の事実は言わない（# sources: none）。蛇の絵は、どの部屋のどの絵とも言わない。
=== eg_luxor_caper_terrace ===
# scene: encounter
# title: 罠と、転がる猫と、蛇の絵
# at: visit luxor_hatshepsut
# priority: +2
# when: battle eg_luxor_special_c_hatshepsut
# person: eg_harrison
# person: eg_otto
# sources: none
# background: eg_bg_luxor_hatshepsut
# bgm: eg_expeditionary
# speaker: narrator
ヌールの最後の問いを、二人ともまだ口の中で転がしていた。
# speaker: narrator
長い坂を下りはじめたとき、坂の真ん中で、誰かがしゃがみこんでいた。
# speaker: narrator
つば広の帽子。腰に巻いた、革の上着。ベルトには、鉄の巻き尺。テントの支柱のような細い棒で、坂の敷石の継ぎ目を、一つずつ叩いている。
# speaker: eg_harrison
# unnamed
止まれ
# speaker: narrator
{heroine_name}が、片足を上げたまま固まった。
# speaker: eg_harrison
# unnamed
罠だ。……その石だけ、すき間が広い
# speaker: narrator
男は棒の先ですき間をなぞり、巻き尺を引き出して当てた。
# speaker: eg_harrison
# unnamed
……ただの継ぎ目だ。幅二センチ。罠じゃない。よかった。足を下ろしていい
# speaker: heroine
# reaction: heroine,exasperated,sweat
下ろします……。片足で、ずっと待ってました
# speaker: eg_harrison
# cutin: name
おっと、名乗ってなかった。ハリソン・オコーネル。冒険家だ
# speaker: heroine
# reaction: heroine,surprised,question
ハリソン……オコーネル。……どこかで、聞いたような
# speaker: eg_harrison
よく言われる。誰に似てるのかは、誰も最後まで言わない
# speaker: eg_harrison
上着は、暑いので巻いてる。帽子は、日よけだ。巻き尺は……本業が測量なんだ。冒険は、休みの間だけ
# speaker: narrator
彼は棒の先で、坂の上を指した。
# speaker: eg_harrison
あの人を追っている。灰色のカーディガン。カイロから、ずっとだ
# speaker: narrator
坂の上の段を、膝をかばう早歩きで、老人が一人、奥の入口のほうへ向かっていた。両手で、黒い猫の像を抱いている。片目に、小さな拡大鏡。
{ cond("seen eg_cairo_caper_metro"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    あっ、地下鉄の……！　あの人、また猫を抱いてる
}
# speaker: eg_harrison
ベルクさん！　止まってくれ！
# speaker: narrator
声に驚いた老人の手から、猫が、つるりと抜けた。
# se: impact_thud
# speaker: narrator
猫は上の段の端で一度はずみ、横になって、長い坂をこちらへ転がりはじめた。手のひらほどの、石膏の猫が。
# speaker: eg_harrison
来た……！　呪いが、転がってくる！
# speaker: narrator
ハリソンは帽子を押さえて、くるりと向きを変え、坂を駆け下りはじめた。猫と同じ道の上を、一直線に。
# se: footsteps_run
# speaker: eg_harrison
転がる物からは、横に逃げるな！　まっすぐだ！　昔から、そう決まってる！
# speaker: heroine
# reaction: heroine,surprised_big,sweat
横に一歩で、よけられますよ！　猫ですよ！
# speaker: narrator
猫はころころと、ハリソンの背中を追って坂を下りていく。その間に、{heroine_name}は坂の真ん中へ一歩出て、足の裏をそっと差し出した。
# speaker: narrator
こつん、と小さな音がして、猫は彼女の靴の前で止まった。割れていない。ずれた黄色い目が、空を見ている。
# speaker: heroine
# emotion: teasing
……止まりましたよ。呪い
# speaker: narrator
坂のずっと下のほうで、ハリソンがふり返り、それから巻き尺を引き出して、彼女との間をはかった。
# speaker: eg_harrison
二十一メートル。……ぼくは、二十一メートル、猫から逃げたのか
# speaker: narrator
{heroine_name}は猫を拾い上げて、両手で包んだ。中が空っぽの、軽い猫だった。
# speaker: narrator
老人が、坂を早歩きで下りてきた。息を整えて、深々と頭を下げる。
# speaker: eg_otto
# cutin: name
これはこれは。お拾いいただいて。オットー・ベルクと申します。怪盗紳士を、しております
# speaker: eg_otto
本に、書いてございました。呪いの物は、古い所へ返すものだと。ですので、この子を、いちばん奥の、いちばん古そうなお部屋へ
{ cond("flag eg_caper_cat_in_bag"):
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    あの……同じ猫、わたしのかばんにもいるんですけど。地下鉄で、預かった子
    # speaker: eg_otto
    それはカイロでお預けした方の。……では、こちらは、二匹目の呪い
    # speaker: eg_harrison
    呪いが増えた
}
{ cond("seen eg_cairo_caper_taxi"):
    # speaker: eg_otto
    ところで、ドーズさまは、お元気でいらっしゃいますか。この三日、請求書が届かないのです。……少し、心配で
    # speaker: heroine
    # emotion: teasing
    請求書が来ないと、心配なんですね
    # speaker: eg_otto
    期日のない毎日というのは、落ち着かないものでございます
}
# speaker: narrator
四人で、坂を上の段まで上った。オットーが目指していた、奥の入口の前に着く。
# speaker: narrator
ハリソンが、そこで、ぴたりと止まった。入口の奥の壁に、色の残る絵が見えた。長い胴をくねらせた、一匹の蛇。
# speaker: eg_harrison
蛇だ
# speaker: eg_harrison
……どうして、いつも蛇なんだ
# speaker: heroine
# emotion: teasing
絵ですよ
# speaker: eg_harrison
絵の蛇が、いちばん怖い。動かないから、いつ動くのか分からない
# speaker: narrator
それでもハリソンは、足を震わせながら一歩ずつ進んで、入口の前の、オットーとの間に立った。棒も巻き尺も、下ろしている。
# speaker: eg_harrison
# emotion: serious
ベルクさん。そこから先は、持ちこむのも、なしだ
# speaker: eg_harrison
ぼくの仕事は、地面に杭を一本打つのにも、許可がいる。ここは、その何千倍も、順番どおりに並んでる。……ぼくらが足していい物は、何もない。猫一匹でも
# speaker: narrator
声は、さっき罠だと言ったときより、ずっと小さかった。
# speaker: eg_otto
……しかし、札がございません。「持ちこみ禁止」の
* [He just said it. That's your sign. # option: words_are_sign # translation: 今、この人が言いました。それが札です。]
    # rel: trust +1
    # speaker: eg_otto
    口でおっしゃったことも、札でございますか
    # speaker: eg_harrison
    今は、ぼくが札だ
    # speaker: narrator
    オットーはハリソンの顔を、拡大鏡ごしに、値札を読むように長いあいだ見た。それから、深く頭を下げた。
    # speaker: eg_otto
    では、従います。札には、従う主義でございますので
* [Mr. Berg, look at the bottom. It's a souvenir. # option: look_bottom # translation: ベルクさん、底を見て。お土産ですよ。]
    # speaker: narrator
    {heroine_name}は、手の中の猫をひっくり返して、オットーに底を見せた。
    # speaker: eg_otto
    はい。「GENUINE」と書いてございます
    # speaker: heroine
    # emotion: serious
    書いてあるからって、そうとは限らないです。それに、もし本当でも、ここには置いちゃだめです
    # speaker: narrator
    オットーは猫の底と、{heroine_name}の顔を、何度か見比べた。
    # speaker: eg_otto
    ……お客さまの「だめ」は、書いてありませんが、聞こえました。では、別のお返し先を探しましょう
* [Harrison, your hat! # option: hat_falls # translation: ハリソンさん、帽子！]
    # speaker: narrator
    崖から下りてきた風が、ハリソンの帽子を、ふわりと持ち上げた。
    # speaker: narrator
    ハリソンは蛇のことを忘れたように身を投げ出し、敷石すれすれで、帽子のつばをつかんだ。一回転して。
    # speaker: eg_harrison
    ……取った
    # speaker: narrator
    その勢いに驚いたオットーが、三歩、入口から後ろへ下がった。入口と老人の間に、ちょうど、ハリソンが寝転がっている。
    # speaker: eg_otto
    これは……入れませんね。お客さまが、通り道をふさいでおいでです
    # speaker: heroine
    # emotion: happy
    帽子のおかげ、ってことにしておきます
-
# speaker: narrator
{heroine_name}が猫を返すと、オットーはそれを胸に抱き直し、来た坂を、膝をかばう早歩きで下りていった。
# speaker: heroine
追いかけないんですか？
# speaker: narrator
ハリソンは立ち上がって砂をはらい、巻き尺を引き出して、遠ざかる背中に向けた。目盛りは届かない。
# speaker: eg_harrison
三十二メートル先。あの速さなら、坂の下まで四分。……水を飲んでから追う
# speaker: narrator
彼は水筒の水を一口飲み、帽子をかぶり直し、それから、坂をゆっくり下りはじめた。猫が転がったのと、まったく同じ線の上を。
# speaker: heroine
# emotion: teasing
……今度また転がってきても、止めてあげませんからね
# speaker: eg_harrison
次は、横に逃げる。……たぶん
-> END
