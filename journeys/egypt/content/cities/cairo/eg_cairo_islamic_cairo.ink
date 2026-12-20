INCLUDE modules.ink
-> DONE

// イスラーム地区（スルタン・ハサン・モスク、アズハル・モスク）の場所のファイル。2026-12-20 に短く書き直した（差しこみ「ピラミッドの白い石」を消した）。
// 流れ：スカーフ → 観光案内（スルタン・ハサン・モスクの中）→ 本筋（門の前で学生アマルと、電話の向こうの祖母。門の向き・描きかけの飾り → 歩いてアズハルの床屋の門）→ 観察。
// 調べは research/egypt-myth-20261213/sites/cairo_citadel_islamic.md の2章と3章。

// 本筋の前。スルタン・ハサン・モスクの入口で、スカーフを借りるか、自分のを巻くか。自分のを巻くと eg_cairo_scarf_self（ギザで読む）。
=== eg_cairo_islamic_scarf ===
# scene
# at: scene eg_cairo_main_islamic_cairo_battle
# priority: -1
# background: eg_bg_cairo_islamic_cairo
# speaker: narrator
# photo: eg_album_c263 # photo_caption: 畳んだ灰色の布を抱えた係の人
# term: eg_term_sultan_hasan
# term: eg_term_shoes
スルタン・ハサン・モスクの門の前で、靴を脱いで預けた。脇では係の人が、髪を覆うための灰色の布を何枚も抱えている。
# speaker: heroine
# emotion: worried
# term: eg_term_scarf
わたしも、スカーフを鞄の底に入れてきたんだ。でも、巻き方がよく分からなくて。借りたほうが、ちゃんとして見えるのかな
* [「借りれば、迷わなくてすむよ」 # option: borrow]
    # speaker: heroine
    # emotion: smile
    うん、今日は借りる。……借り物って、なんだか背筋が伸びるね
* [「持ってきたのを、巻いてみたら」 # option: own_suggested]
    # set: eg_cairo_scarf_self
    # speaker: heroine
    ……変にならないかな。でも、せっかく持ってきたし。やってみる
    -> own
* [「君は、どうしたい？」 # option: ask_her]
    # set: eg_cairo_scarf_self
    # speaker: heroine
    # emotion: serious
    ……自分のスカーフを巻きたい。うまくできるかは、分からないけど
    -> own
-
-> inside

= own
# speaker: narrator
# photo: eg_album_c264 # photo_caption: 鞄から出した、薄い水色のスカーフ
鞄の底から出てきたのは、薄い水色のスカーフだった。彼女はそれで髪を覆い、端を首に二回巻きつけた。
# speaker: heroine
# reaction: heroine,exasperated,sweat
どう？　……あ、言わなくていい。たぶん、ちょっと曲がってる
-> inside

= inside
# speaker: narrator
二人は、門の下に立った。
-> END

::: observation cairo_islamic_cairo
name: イスラーム地区
description: 城塞のすぐ下に建つスルタン・ハサン・モスクと、千年続く学びの場、アズハル・モスク。斜めを向いた門の前で、学生が電話の向こうの祖母に、門の話をしている。
image_asset: eg_img_cairo_islamic_cairo
clues: eg_obs_cairo_islamic_cairo_minaret eg_obs_cairo_islamic_cairo_dome eg_obs_cairo_islamic_cairo_roofline
:::

::: clue eg_obs_cairo_islamic_cairo_minaret
observation: cairo_islamic_cairo
kind: hotspot
title: 高い方のミナレット
description: ミナレットは、もとは4本建てる計画だった。1361年、工事中の1本が倒れて、下の学校の子どもを含む約300人が亡くなり、残りは建てられなかった。今ある高い方のミナレットは、マムルーク朝の建物の中でいちばん高い。
:::

::: clue eg_obs_cairo_islamic_cairo_dome
observation: cairo_islamic_cairo
kind: hotspot
title: 霊廟のドーム
description: ドームの下は霊廟になっている。スルタン・ハサンはモスクが完成する前に殺され、遺体は見つからなかった。ここに眠っているのは、彼の幼い息子二人だ。
:::

::: clue eg_obs_cairo_islamic_cairo_roofline
observation: cairo_islamic_cairo
kind: hotspot
title: 屋上の縁
description: モスクは城塞のすぐ下にある。争いが起きるたびに、反乱を起こした者たちがモスクの屋上に上がり、城塞に向かって撃ちかけた。1391年には、入口の階段が壊され、扉がふさがれた。
:::

// ───── 旅の展示室の展示（2026-12-16）。写真は journey.data.json の assets、解説の出典は cairo.data.json の gallery/exhibits.json。
// 門の二つの展示は、クイズの答え（門は城塞のほうを向く・線は親方の下絵）を言わない。
// 囲む所（# exhibit_focus:）：二つの飾り 0.2 0.76 0.66 0.18、左の飾り 0.23 0.79 0.11 0.13、右の飾り 0.72 0.79 0.11 0.13。
// 頭が二つある塔 0.61 0.08 0.08 0.5。
// 写真（ベシャール、1875〜90年ごろ）は扉の右のくぼみで、線だけの飾りは左、彫り上がった飾りは右に写っている（メトロポリタン美術館のハマーシュミットの写真で、扉の右のくぼみだと確かめた）。
// 台詞とクイズは、もとは左のくぼみ（英語版Wikipediaの「左のくぼみでは左を彫り、右は彫らなかった」）の話で左右を書いていた。写真を見せるため、2026-12-16に、写真と同じ扉の右のくぼみの話にし、左右を写真に合わせた。

::: exhibit eg_exhibit_cairo_islamic_portal
name: スルタン・ハサン・モスクの門
place: スルタン・ハサン・モスク
description: スルタン・ハサン・モスクの入口の門です。高さは38メートルあり、モスクの門としては並外れて大きなものです。モスクは、1356年から1363年にかけて建てられました。
description: 門は、建物の壁の線から17度ほど外へ向けて、斜めに突き出すように造られています。
description: 門の形や飾りの並べ方は、アナトリア（今のトルコ）の学校の門、とくに1271年に建ったシヴァスの「青い学校」の門にならったものだと考えられています。
description: 入口には、もとは青銅で覆った扉がありました。のちにスルタン・ムアイヤドが、それを安い値で無理に買い取り、自分のモスクに付けてしまいました。
photo_note: Sailko さんが2015年に撮った写真です（Wikimedia Commons、CC BY 3.0）。左に続くのが建物の壁で、門はそこから斜めに突き出しています
image: eg_img_cairo_islamic_portal
:::

::: exhibit eg_exhibit_cairo_islamic_portal_medallions
name: 門のくぼみの、二つの飾り
place: スルタン・ハサン・モスク（入口の門）
description: 門の奥の扉の両脇には、石のベンチの後ろに、大理石のくぼみが一つずつあります。くぼみの中は、コーランの写本の飾りを思わせる幾何学模様で埋められ、上は浅い鍾乳石のような飾りで終わっています。
description: くぼみの足もとの左右には、しずくの形をした唐草模様の飾りが一つずつあります。見比べると、片方は彫り上がっていて、もう片方は、模様の線が石に細く引いてあるだけです。
photo_note: 1875〜90年ごろに、アンリ・ベシャールが撮った写真です（アムステルダム国立美術館）。扉の右のくぼみで、足もとの左右に二つの飾りが見えます
image: eg_img_cairo_islamic_portal_medallions
:::

::: exhibit eg_exhibit_cairo_islamic_azhar_minaret
name: 頭が二つある塔
place: アズハル・モスク
description: アズハル・モスクの正面には、建てられた時代の違うミナレットが並んでいます。てっぺんが二つに分かれた塔は、1509年に、スルタン・ガウリーが建てたものです。
description: 塔の上の段は二本に分かれ、それぞれのてっぺんに、玉ねぎのような形のふくらみを二つ重ねた飾りが載っています。塔の中ほどの段は、青い焼き物のタイルで飾られています。
description: アズハル・モスクそのものは970年に建て始められ、972年に最初の金曜の礼拝が行われました。
photo_note: Jorge Láscar さんが2012年に撮った写真です（Flickr、CC BY 2.0）。モスクの正面の通りから見ています。右寄りの、頭が二つある塔が、ガウリーの塔です
image: eg_img_cairo_islamic_azhar_minarets
:::


// 観光案内（スルタン・ハサン・モスクの中）。門の向きと、門の描きかけの飾りは本筋のクイズで問うので、ここでは言わない。
// 中では彼女が自分から少し距離をあける（# stand: apart）。
=== eg_cairo_islamic_cairo_guide ===
# background: eg_bg_cairo_islamic_cairo
# speaker: narrator
入口の門は、見上げると首が痛くなるほど高かった。三十八メートルあるという。
# speaker: heroine
# emotion: surprised
門だけで、ビルみたいな高さ……
# speaker: narrator
暗い通路を曲がって進むと、急に、四角い中庭の上に空が開けた。中庭の四方に一つずつ、大きなアーチの口を開けた広間がある。
# speaker: heroine
# stand: apart
中では、少し離れて歩くね。……そのほうが、一人でちゃんと見られる気がするの
# speaker: narrator
# term: eg_term_mosque_lamp
正面の広間の高い天井から、長い鎖が何十本も下がっていた。昔は鎖の一本一本に、絵付けをしたガラスのランプが吊られていたという。
# speaker: heroine
# emotion: surprised
全部のランプに灯りがともってたら、星空みたいだったのかな
# speaker: narrator
中庭の四隅の小さな扉をのぞくと、奥にまた小さな中庭があって、何階分もの小部屋の窓が並んでいた。学生たちが住んでいた部屋だ。
# speaker: heroine
モスクの中に、もう一つ町があるみたい
# speaker: narrator
外へ出ると、すぐ上の丘に、城塞の壁と、鉛筆のように細い二本の塔が見えた。目と鼻の先だ。
# speaker: heroine
# stand: near
お城、すぐそこだね。……あっちからも、こっちが丸見えなんだろうな
->->

// ───── 本筋。門の前の石段で、アズハル大学の学生アマルと、電話の向こうの村の祖母。祖母は「門の話を一日一つ」の約束を、門がいくつ出ても一つだと言い張る。
// 門の向き（第1問）→ 彼女が見つける描きかけの飾り（第2問）→ 歩いてアズハルへ、床屋の門（第3問）→ 柱の話は「明日の分」。
=== eg_cairo_main_islamic_cairo_battle ===
# scene
# title: 門の話は、一日一つ
# on_done: count cairo_stories
# person: eg_amal
# observe: cairo_islamic_cairo
-> eg_cairo_islamic_cairo_guide ->
# background: eg_bg_cairo_islamic_cairo
# speaker: narrator
門の前の石段の端で、リュックを抱えた若い女性が、携帯を耳に当てて門を見上げていた。
# speaker: eg_amal
# unnamed
……うん、おばあちゃん。今、門の前。……大きいよ。大きいとしか言えないくらい
# speaker: eg_amal
# unnamed
え？　向き？　……向きって、何の向き？
# speaker: narrator
女性はこちらに気づくと、背筋をぴんと伸ばした。
# speaker: eg_amal
# introduce: eg_amal
# term: eg_term_azhar
失礼しました。アズハル大学で学んでいる、アマルといいます
# speaker: eg_amal
毎晩、村の祖母に、カイロの話を一日一つ電話で聞かせているんです。今日は門の話。……ところが、祖母のほうが詳しくて
# speaker: eg_amal
# term: eg_term_scarf
あ、布の端をこちらへ回すと、落ちにくくなりますよ
# speaker: heroine
# emotion: smile
ほんとだ。……ありがとうございます
# speaker: narrator
アマルが画面を押すと、スピーカーから、年を取った女の人のゆっくりした声がした。
# speaker: eg_amal_grandmother
聞こえるかい、外国の人。……門は、両側の壁とまっすぐ並んでいるかい
# speaker: narrator
# exhibit: eg_exhibit_cairo_islamic_portal
少し離れて見ると、門は壁の線からはみ出して、斜めにぐいと顔を突き出していた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ほんとだ。門だけ、よそ見してるみたい
# speaker: eg_amal_grandmother
そうだろう。わたしの父さんも、そう言ってたよ。……どっちを見てるか、分かるかい

::: quiz eg_cairo_islamic_portal_angle
difficulty: easy
question: スルタン・ハサン・モスクの入口の門は、建物の壁の線から17度ほど外へ、斜めに向けて造られています。この「よそ見してる門」は、どちらを向いているでしょう？
answer: 祈る方角の、メッカのほう。
answer: すぐ上の丘の、城塞のほう。
answer: ナイル川の、船着き場のほう。
correct: 2
hint: スルタンは、ふだん、どこに住んでいた？　そこから、このモスクはどう見えた？
right: 門は、すぐ上の丘の城塞のほうを向いています。城塞の宮殿から見下ろすスルタンの目に立派に見えるように、という狙いがあったらしい、と学者は見ています。
wrong: 祈る方角や船着き場ではなく、すぐ上の城塞のほうです。城塞の宮殿から見下ろすスルタンの目に立派に見えるように、という狙いがあったらしい、と学者は見ています。
:::

# background: eg_bg_cairo_islamic_cairo
{ quiz_correct:
    # speaker: eg_amal
    # term: eg_term_sultan
    そう、お城のほうです。スルタンが上の宮殿から見下ろしたときに、見栄えがするように
- else:
    # speaker: eg_amal
    # term: eg_term_sultan
    正解は、お城のほうなんです。スルタンが上の宮殿から見下ろしたときに、見栄えがするように
}
# speaker: eg_amal_grandmother
ほらね。王さまっていうのは、自分の建てた物を、自分の窓から眺めたいのさ
# speaker: heroine
# emotion: teasing
門が、お城に向かって「どうですか」って胸を張ってるみたい
# speaker: eg_amal
……祖母に、今の言い方、そのまま伝えてもいいですか
# speaker: eg_amal_grandmother
もう聞こえたよ。いい言い方だね。父さんより、うまいよ
# speaker: narrator
# term: eg_term_arabesque
# exhibit: eg_exhibit_cairo_islamic_portal_medallions # exhibit_focus: 0.2 0.76 0.66 0.18
門の下へ戻ると、扉の右のくぼみの足もとに、丸い唐草模様の飾りが二つ並んでいた。
# speaker: heroine
# reaction: heroine,surprised,question
# exhibit: eg_exhibit_cairo_islamic_portal_medallions # exhibit_focus: 0.2 0.76 0.66 0.18
……ねえ、これ見て。右の飾りはちゃんと彫ってあるのに、左のは線が引いてあるだけ
# speaker: narrator
# exhibit: eg_exhibit_cairo_islamic_portal_medallions # exhibit_focus: 0.23 0.79 0.11 0.13
アマルが顔を近づけた。左の飾りは、模様の線が石に細く引いてあるだけで、彫られていない。
# speaker: eg_amal_grandmother
何だい。何を見つけたんだい
# speaker: eg_amal
おばあちゃん、門に、線を描いただけの飾りがあるの。……これは、わたしも知らなかった

::: quiz eg_cairo_islamic_unfinished_portal
difficulty: medium
question: 門のくぼみの二つの飾りのうち、右は彫り上がっているのに、左は石に細い線が引いてあるだけです。この線は、何だと考えられているでしょう？
answer: 親方が石に描いた下絵の線。弟子が後から彫り出すはずだった。
answer: のちの時代に、誰かが彫りの形をまねて描いた落書き。
answer: 雨と風で、彫りがすり減って消えかけた跡。
correct: 1
hint: 大きな工事では、模様を描く人と、石を彫る人は、別の人だった。
right: 親方が石に描いた下絵の線です。後で弟子が彫り出すはずでしたが、その作業がされないまま残りました。石を彫る手順が目で見られる、珍しい例です。
wrong: 落書きや、すり減った跡ではありません。親方が石に描いた下絵の線で、後で弟子が彫り出すはずだったと考えられています。
:::

# background: eg_bg_cairo_islamic_cairo
{ quiz_correct:
    # speaker: eg_amal
    下絵だったんだ……。親方が線を描いて、弟子が彫るはずだったのね
- else:
    # speaker: eg_amal
    下絵だったんです。親方が線を描いて、弟子が彫るはずだったんですね
}
# speaker: eg_amal
スルタンは、このモスクができ上がる前に亡くなって、工事もやがて止まったと習いました
# speaker: eg_amal_grandmother
じゃあ、その弟子は、明日彫るつもりで、のみを置いて帰ったんだね。……それから六百年あまり、ずっと「明日」のままなんだよ
# speaker: heroine
# emotion: smile
# exhibit: eg_exhibit_cairo_islamic_portal_medallions # exhibit_focus: 0.2 0.76 0.66 0.18
彫られなかったから、親方が描いた線が、そのまま見られるんだ。親方の手書きの字みたい
# speaker: eg_amal
親方の手書き……。それも、祖母に伝えていいですか
# speaker: eg_amal_grandmother
もう聞こえてるよ。……そっちの、黙っている人。あなたは、門の前で何を見てたんだい
* [「よそ見してる門を」 # option: watched_gate]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        「よそ見してる」って、わたしの言い方だよ。……使用料、取ろうかな
    - else:
        # speaker: heroine
        # reaction: heroine,smile,music
        「よそ見してる」って、わたしの言い方。……気に入ってくれたんだね
    }
* [「描きかけの線を」 # option: watched_lines]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        でも、あの線を見つけたのはわたしだからね。そこは、ゆずらないよ
    - else:
        # speaker: heroine
        # emotion: smile
        ……ちゃんと見てたんだね。見つけたのは、わたしだけど
    }
* [「門を見上げてる、君の横顔を」 # option: watched_her]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        門を見に来たんでしょ。……ちゃんと門を見て
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……おばあさま、今のは、聞かなかったことにしてください
        # speaker: eg_amal_grandmother
        もう聞こえたよ
    }
-
# speaker: eg_amal_grandmother
ふふ。……さあ、次はアズハルだよ。父さんが通った門を、まだ見せてもらってないからね
# speaker: eg_amal
今日の話は一つだけ、って約束でしょう
# speaker: eg_amal_grandmother
約束は「門の話」を一つだよ。門がいくつ出てきても、門の話は門の話だろう
# speaker: eg_amal
……すみません。アズハルまでは、歩いて二十分ちょっとです。よろしければ、ご一緒に
# speaker: narrator
# term: eg_term_minaret
# exhibit: eg_exhibit_cairo_islamic_azhar_minaret # exhibit_focus: 0.61 0.08 0.08 0.5
旧市街の細い道を抜けると、アズハル・モスクの正面に出た。門の上に突き出した塔の一本は、てっぺんが二つに分かれている。
# speaker: heroine
# reaction: heroine,surprised,exclamation
あの塔、頭が二つある
# speaker: eg_amal
# term: eg_term_ghuri
五百年ほど前に建った塔です。さっきのスルタン・ハサン・モスクにも、昔は頭が二つある塔があったそうです。倒れて建て直したので、今はふつうの形ですけど
# speaker: heroine
# emotion: surprised
向こうでなくなった形が、こっちの塔に引っ越してきたみたい
# speaker: eg_amal_grandmother
それで、床屋の門はどこだい
# speaker: eg_amal
……今から話すから、待って、おばあちゃん

::: quiz eg_cairo_islamic_barbers_gate
difficulty: easy
question: アズハル・モスクのこの門は「床屋の門」と呼ばれています。モスクの門に、なぜそんな名前が付いたのでしょう？
answer: 床屋だけが、その近くで祈ることを許されていた。
answer: 門を建てた人が、もとは床屋だった。
answer: 学生たちが、門の外で頭を剃ってもらった。
correct: 3
hint: 千年近くのあいだ、たくさんの学生がここで暮らしてきた。門の外には、どんな店が並んだだろう？
right: 学生たちが、この門の外で頭を剃ってもらったからです。アズハルには、学生に米のスープを配った「スープの門」もありました。門の名前から、学生たちの暮らしが見えてきます。
wrong: 建てた人の仕事や、礼拝の決まりから来た名前ではありません。学生たちが、この門の外で頭を剃ってもらったからです。
:::

# background: eg_bg_cairo_islamic_cairo
{ quiz_correct:
    # speaker: eg_amal
    そうです。学生たちが、この門の外で頭を剃ってもらったんです
- else:
    # speaker: eg_amal
    学生たちが、この門の外で頭を剃ってもらったから、床屋の門なんです
}
# speaker: heroine
# emotion: happy
床屋さんの門かあ。学校の門なのに、急に生活の匂いがしてきたね
# speaker: eg_amal_grandmother
父さんも、ここで頭を剃ってもらったんだよ。それから、スープの門で、学生に配る米のスープの列に並んだって
# speaker: eg_amal
……おばあちゃん、そのスープの話、初めて聞いたよ
# speaker: eg_amal_grandmother
聞かれなかったからね
# speaker: heroine
あの……そのスープ、おいしかったって言ってましたか
# speaker: eg_amal_grandmother
まずかった、ってさ。でも、毎朝並んだそうだよ。……列に、同じ村から来た顔なじみがいたからだって
# speaker: heroine
# emotion: smile
まずいのに、毎朝並んだんですね。……その気持ち、分かる気がします
# speaker: eg_amal
中の柱は、一本一本、太さも色も違うんです。ファラオやローマの時代の建物から運んできた柱で——
# speaker: eg_amal_grandmother
その話、今聞きたいね
# speaker: eg_amal
だめ。それは明日の分
# speaker: eg_amal_grandmother
柱一本分だけ。前借りでいいから
# speaker: eg_amal
前借りはなし。……一日一つって言ったのは、おばあちゃんでしょう
# speaker: heroine
# reaction: heroine,smile,music
ふふっ……
{
- quiz_score == 3:
    # speaker: eg_amal
    祖母には、外国の方が全問正解だったと伝えます。……少し、悔しいです
- quiz_score == 2:
    # speaker: eg_amal
    二問も正解ですね。祖母には、三問と伝えておきます。……冗談です
- else:
    # speaker: eg_amal
    大丈夫です。わたしも、入学したころは、門の名前ひとつ知りませんでした
}
# speaker: eg_amal_grandmother
じゃあ、また明日。……早めに電話しておいで。柱の話が待ってるからね
# speaker: eg_amal
……たぶん明日は、わたしがかけるより先に、祖母のほうからかかってきます
# speaker: narrator
# leave: enemy
アマルは深く頭を下げて、門の中へ入っていった。リュックが、背中で小さく揺れた。
# speaker: heroine
# emotion: teasing
アマルさん、今日のうちに柱を下見しておくんだね。……明日の話は、おばあさまより先に知っておかないと
-> observe ->
-> END
