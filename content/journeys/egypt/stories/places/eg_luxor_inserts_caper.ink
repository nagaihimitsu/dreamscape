INCLUDE modules.ink
-> DONE

// 「呪いの猫」の通し線のルクソールの側（2026-11-30。REWRITE_20261130 8章）。人物と猫の決まりは eg_cairo_inserts_caper.ink の頭のコメント。
//
// ハリソン・オコーネル（eg_harrison、39）：冒険家を名乗る。本業は、よその国の小さな町の測量士。初めての長い休みで、冒険家の格好をして来た。
// - 冒険映画へのオマージュ：名前は二つの冒険映画の、役者と役の名前のもじり。つば広の帽子、腰に巻いた革の上着（暑いので着ない）、
//   鞭の代わりの鉄の巻き尺、罠を疑って道の石を叩く、絵の蛇が怖い、転がってくる物から一直線に逃げる、帽子を落とすと必ず飛びついて拾う。
// - 欲しいもの：一度でいいから、測る前に飛びこむ冒険。弱さ：どうしても先に測ってしまう（声に出して数字を言う）。絵の蛇が怖い（本物は平気）。
// - 声：大きな冒険の語りと、測量の細かい数字が、同じ文に入る。「止まれ。罠だ。……排水の溝だ。幅十四センチ」
// - 本気の場面：オットーが猫を墓に「返そう」とするのを、蛇の絵の前で、足を震わせたまま止める。古い物のある所に、自分たちが足していい物は何もない、と。
//   本物の墓の中には入らない。縄を越えない。古い物に触らない（盗掘の害を笑いにしない。8章）。

// 【寄り道3】王家の谷（本筋の後。谷を下りる道）
// 意図：ハリソンの初めての顔と、オットー。オットーは「呪いの物は、出てきた所へ返すもの」と本で読んで、猫を墓に置きに来た（書いてある物を信じる）。
// 笑い：罠を疑う／水の大きなボトルが坂を転がって、ハリソンが一直線に逃げる。彼女が足の裏で止める（彼女が体を動かす見せ場）／絵の蛇。
// 選択：オットーをどう止めるか（言葉を札にする／底を見せさせる／帽子が飛ぶ）。どれでも、オットーは墓に入らず、猫を抱いて帰っていく。
// どの順でも：地下鉄で猫を預かっていれば「同じ猫がかばんにもいる」、タクシーでマーガレットに会っていれば、オットーが彼女の請求書の心配をする。
=== eg_luxor_caper_valley ===
# scene: encounter
# title: 罠と、ボトルと、蛇の絵
# at: visit luxor_valley_of_kings
# priority: +2
# person: eg_harrison
# person: eg_otto
# sources: none
# background: eg_bg_luxor_valley_of_kings
# bgm: eg_expeditionary
# speaker: narrator
谷の道を下りはじめたとき、前のほうで、誰かが地面にしゃがみこんでいた。
# speaker: narrator
つば広の帽子。腰に巻いた、革の上着。ベルトには、鉄の巻き尺。テントの支柱のような細い棒で、道の石を一つずつ叩いている。
# speaker: eg_harrison
# unnamed
止まれ
# speaker: narrator
{heroine_name}が、片足を上げたまま固まった。
# speaker: eg_harrison
# unnamed
罠だ。……その石の向こうに、すき間がある
# speaker: narrator
男は棒の先で石をそっとどけ、のぞきこみ、巻き尺を引き出して当てた。
# speaker: eg_harrison
# unnamed
……排水の溝だ。幅十四センチ、深さ六センチ。罠じゃない。よかった。足を下ろしていい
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
彼は棒の先で、坂の下を指した。
# speaker: eg_harrison
あの人を追っている。灰色のカーディガン。カイロから、ずっとだ
# speaker: narrator
坂の下を、膝をかばう早歩きで、老人が一人、墓の入口のほうへ向かっていた。両手で、黒い猫の像を抱いている。片目に、小さな拡大鏡。
{ cond("seen eg_cairo_caper_metro"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    あっ、地下鉄の……！　あの人、また猫を抱いてる
}
# speaker: eg_harrison
ベルクさん！　止まってくれ！
# speaker: narrator
声に驚いた老人が、道ばたの日よけにぶつかった。日よけの下に積んであった、水の大きな青いボトルが、一本、台から落ちた。
# se: impact_thud
# speaker: narrator
ボトルは坂で一度はずみ、横になって、こちらへ転がりはじめた。
# speaker: eg_harrison
来た……！
# speaker: narrator
ハリソンは帽子を押さえて、坂を駆け下りるのではなく、駆け上がりはじめた。ボトルと同じ道の上を、一直線に。
# se: footsteps_run
# speaker: eg_harrison
転がる物からは、横に逃げるな！　まっすぐだ！　昔から、そう決まってる！
# speaker: heroine
# reaction: heroine,surprised_big,sweat
横に逃げたほうが、早いですよ！
# speaker: narrator
ボトルはごとごとと、ハリソンの後を追って坂を上ってくる。……ように見えたが、実際は、上ってくるハリソンのほうへ、ゆっくり転がっているだけだった。
# speaker: narrator
{heroine_name}は道の真ん中に一歩出て、足の裏を、ボトルの腹に当てた。
# speaker: narrator
ぽす、と音がして、ボトルは止まった。
# speaker: heroine
# emotion: teasing
……止まりましたよ
# speaker: narrator
坂の上のほうで、ハリソンがふり返り、それから巻き尺を引き出して、彼女との間をはかった。
# speaker: eg_harrison
二十一メートル。……ぼくは、二十一メートル、水から逃げたのか
# speaker: narrator
日よけの下から、売り子の青年が出てきて、ボトルを抱えて台に戻した。こちらに軽く手を上げて、また日陰に引っこんだ。
# speaker: narrator
その間に、老人は墓の入口の手前まで来ていた。猫を胸に抱き直し、入口の暗がりを見上げている。
# speaker: eg_otto
# cutin: name
これはこれは。オットー・ベルクと申します。怪盗紳士を、しております
# speaker: eg_otto
本に、書いてございました。呪いの物は、出てきた所へ返すものだと。ですので、この子を、谷へお返しに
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
ハリソンが、ようやく坂を下りてきた。墓の入口へ向かいかけて、そこで、ぴたりと止まった。
# speaker: narrator
入口の奥の壁に、色の残る絵が見えた。長い胴をくねらせた、一匹の蛇。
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
    # speaker: eg_otto
    底でございますか。……はい。「GENUINE CURSE」。本物、と書いてございます
    # speaker: heroine
    # emotion: serious
    書いてあるからって、本物とは限らないです。それに、本物でも、ここには置いちゃだめです
    # speaker: narrator
    オットーは猫の底と、{heroine_name}の顔を、何度か見比べた。
    # speaker: eg_otto
    ……お客さまの「だめ」は、書いてありませんが、聞こえました。では、別のお返し先を探しましょう
* [Harrison, your hat! # option: hat_falls # translation: ハリソンさん、帽子！]
    # speaker: narrator
    谷を下りてきた風が、ハリソンの帽子を、ふわりと持ち上げた。
    # speaker: narrator
    ハリソンは蛇のことを忘れたように身を投げ出し、地面すれすれで、帽子のつばをつかんだ。砂の上を、一回転して。
    # speaker: eg_harrison
    ……取った
    # speaker: narrator
    その勢いに驚いたオットーが、三歩、入口から後ろへ下がった。墓の入口と猫の間に、ちょうど、ハリソンが寝転がっている。
    # speaker: eg_otto
    これは……入れませんね。お客さまが、通路をふさいでおいでです
    # speaker: heroine
    # emotion: happy
    帽子のおかげ、ってことにしておきます
-
# speaker: narrator
オットーは猫を胸に抱き直し、来た道を、膝をかばう早歩きで戻っていった。
# speaker: heroine
追いかけないんですか？
# speaker: narrator
ハリソンは立ち上がって砂をはらい、巻き尺を引き出して、遠ざかる背中に向けた。目盛りは届かない。
# speaker: eg_harrison
三十二メートル先。あの速さなら、駐車場まで九分。……水を飲んでから追う
# speaker: narrator
彼は日よけの下の売り子から、水を一杯買った。さっき転がった、あの青いボトルの水だった。
# speaker: heroine
# emotion: teasing
今度転がってきても、止めてあげませんからね
# speaker: eg_harrison
次は、横に逃げる。……たぶん
-> END
