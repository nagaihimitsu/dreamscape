INCLUDE modules.ink
-> DONE

// イスラーム地区（スルタン・ハサン・モスク、アズハル・モスク）の場所のファイル（2026-11-29）。
// 本筋の前のスカーフ（eg_cairo_islamic_scarf）→ 観光案内（スルタン・ハサン・モスクの中）→ 本筋（門の前でアマルと電話の祖母。歩いてアズハルへ）→ 観察。
// 2026-12-14：観光案内と本筋を一から書き直した（REDESIGN_20261213.md 6章の5のユーザーの答え：アズハル・モスクとスルタン・ハサン・モスクの観光を主に。
//   スルタン・ハサン・モスクは、当時の常識を超えた意匠を主にし、ミナレットの倒壊は主にしない）。調べは
//   research/egypt-myth-20261213/sites/cairo_citadel_islamic.md の2章（SH1・SH2・SH4・SH7・SH8・SH10）と3章（AZ3・AZ5・AZ7）。声と写真は付けていない。
// - 出会いは、スルタン・ハサン・モスクの門の前の石段。アマルは、村の祖母に「今日は門の話」とせがまれて見に来た。
//   祖母は、若いころアズハルで学んだ父の話を覚えていて、教えるつもりの孫に、先に言いたがる。
// - 第1問は門の向き（城塞のほうへ17度）、第2問は、彼女が自分で見つける描きかけの飾り（親方の下絵の線）。
//   祖母の「門は、いくつあってもいいだろう」で、歩いてアズハルへ。頭が二つのガウリーのミナレット（スルタン・ハサンのなくなった北の塔の形）。第3問は床屋の門。
// - 終わり（REDESIGN 2-7）：祖母は柱の話を今すぐ聞きたがり、アマルが「明日の分」と守る。
// - 祖母の「あのモスクはピラミッドの石でできている、と聞いた」は残した（帰り道の差しこみ eg_cairo_islamic_casing が受ける）。

// 本筋の前。スルタン・ハサン・モスクの入口で、スカーフを借りるか、自分のを巻くか。
// 自分のを巻くと決めた道で eg_cairo_scarf_self（クイズの会話とギザで読む）。
=== eg_cairo_islamic_scarf ===
# scene
# at: scene eg_cairo_main_islamic_cairo_battle
# priority: -1
# background: eg_bg_cairo_islamic_cairo
# speaker: narrator
# term: eg_term_sultan_hasan
# term: eg_term_sultan
スルタン・ハサン・モスクの門の前で、靴を脱いで預けた。
# speaker: narrator
# photo: eg_album_c263 # photo_caption: 畳んだ灰色の布を抱えた係の人
# term: eg_term_shoes
門の脇では、係の人が、畳んだ灰色の布を何枚も抱えていた。髪を覆うために貸してくれる布らしい。
# speaker: heroine
# voice: eg_cairo_islamic_scarf_001
# term: eg_term_scarf
あ……。わたしも、スカーフを持ってきてるんだ。鞄の底に入れてある
# speaker: heroine
# emotion: worried
# voice: eg_cairo_islamic_scarf_002
でも、巻き方がよく分からなくて。借りたほうが、ちゃんとして見えるのかな
* [「借りれば、迷わなくてすむよ」 # option: borrow]
    # speaker: heroine
    # voice: eg_cairo_islamic_scarf_003
    うん……そうだね。今日は借りることにする
    # speaker: narrator
    # photo: eg_album_c264b # photo_caption: 借りた、洗いざらしの灰色の布
    係の人から借りた布は、洗いざらしの灰色だった。彼女はそれを頭にかけて、端を肩へ回した。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_islamic_scarf_004
    借り物って、なんだか背筋が伸びるね
* [「持ってきたのを、巻いてみたら」 # option: own_suggested]
    # set: eg_cairo_scarf_self
    # speaker: heroine
    # voice: eg_cairo_islamic_scarf_005
    ……変にならないかな。でも、せっかく持ってきたし。やってみる
    -> own
* [「君は、どうしたい？」 # option: ask_her]
    # set: eg_cairo_scarf_self
    # speaker: narrator
    彼女は、係の人の布と、自分の鞄を見比べた。
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_islamic_scarf_006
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
# voice: eg_cairo_islamic_scarf_007
どう？　……あ、言わなくていい。たぶん、ちょっと曲がってる
# speaker: narrator
係の人が、それでいい、というふうに小さくうなずいた。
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
入口の門は、見上げると首が痛くなるほど高かった。高さは三十八メートルあるという。
# speaker: heroine
# emotion: surprised
門だけで、ビルみたいな高さ……
# speaker: narrator
門をくぐると、丸屋根のついた小さな部屋に出た。
# speaker: narrator
そこから暗い通路を曲がって進むと、急に、四角い中庭の上に空が開けた。
# speaker: narrator
中庭の四方に一つずつ、大きなアーチの口を開けた丸天井の広間がある。正面の広間が、ずば抜けて大きい。
# speaker: heroine
# stand: apart
中では、少し離れて歩くね。……そのほうが、一人でちゃんと見られる気がするの
# speaker: narrator
正面の広間の高い天井から、長い鎖が何十本も下がっていた。鎖の先に吊られているのは、新しい電灯だ。
# speaker: narrator
# term: eg_term_mosque_lamp
昔は、鎖の一本一本に、絵付けをしたガラスのランプが下がっていたという。
# speaker: narrator
十九世紀の終わりには、そのランプのうち三十四個が、もう町の博物館に移されていたそうだ。
# speaker: heroine
# emotion: surprised
鎖だけが残ってるんだ。……全部のランプに灯りがともってたら、星空みたいだったのかな
# speaker: narrator
中庭の四隅には、小さな扉があった。
# speaker: narrator
のぞくと、奥にまた小さな中庭があって、何階分もの小部屋の窓が並んでいる。
# speaker: heroine
モスクの中に、もう一つ町があるみたい
# speaker: narrator
正面の広間には、祈る方角を示すくぼみがある。
# speaker: narrator
その脇の扉を入ると、大きな丸屋根の下の部屋に出た。
# speaker: narrator
# term: eg_term_kursi
部屋には、柵に囲まれた棺と、象牙をはめこんだ大きな木の書見台が置かれていた。
# speaker: narrator
# term: eg_term_sultan_hasan
# term: eg_term_sultan
このモスクが建て始められたのは1356年。建てさせたスルタンの名前を取って、スルタン・ハサン・モスクと呼ばれている。
# speaker: narrator
外へ出ると、すぐ上の丘に、城塞の壁と、鉛筆のように細い二本の塔が見えた。目と鼻の先だ。
# speaker: heroine
# stand: near
お城、すぐそこだね。……あっちからも、こっちが丸見えなんだろうな
->->

// ───── 本筋。
=== eg_cairo_main_islamic_cairo_battle ===
# scene
# title: 門の話は、一日一つ
# on_done: count cairo_stories
# person: eg_amal
# observe: cairo_islamic_cairo
-> eg_cairo_islamic_cairo_guide ->
# background: eg_bg_cairo_islamic_cairo
# speaker: narrator
門の前の石段の端に、リュックを抱えた若い女性が座っていた。携帯を耳に当てて、門を見上げている。
# speaker: eg_amal
# unnamed
……うん、おばあちゃん。今、門の前にいるよ。……大きいよ。大きいとしか言えないくらい
# speaker: eg_amal
# unnamed
え？　向き？　……向きって、何の向き？
# speaker: narrator
若い女性は首をかしげてから、こちらに気づいた。背筋がぴんと伸びて、声が急に硬くなる。
# speaker: eg_amal
# introduce: eg_amal
# term: eg_term_azhar
失礼いたしました。アズハル大学で学んでおります、アマルと申します
# speaker: eg_amal
毎晩、村の祖母に、カイロの話を一つずつ電話で聞かせているんです
# speaker: eg_amal
今日は門の話をしてほしい、とせがまれまして。……ところが、祖母のほうが詳しいんです
# speaker: narrator
アマルが、{heroine_name}が頭に巻いた布に、ちらりと目をやった。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: eg_amal
    失礼ですが、布が少しずれています。端をここで一度折ると、落ちにくくなりますよ
    # speaker: narrator
    # term: eg_term_scarf
    アマルは、水色のスカーフの端を一度だけ折り返した。そこから先は、{heroine_name}が自分の手で押さえて整えた。
    # speaker: heroine
    # emotion: smile
    ……これで大丈夫ですね。ありがとうございます
- else:
    # speaker: eg_amal
    入口でお借りになった布ですね。端をこちらへ回すと、落ちにくくなりますよ
    # speaker: heroine
    # emotion: smile
    ほんとだ、落ちにくい。……ありがとうございます
}
# speaker: narrator
アマルが携帯を耳から離して、画面を押した。
# speaker: narrator
スピーカーから、年を取った女の人のゆっくりした声がした。
# speaker: eg_amal_grandmother
聞こえるかい、外国の人。……門の前に立ったら、門をよく見ておくれ
# speaker: eg_amal_grandmother
門は、両側の壁とまっすぐ並んでいるかい
# speaker: narrator
言われたとおり、三人で石段を下りて、少し離れたところから門を見た。
# speaker: narrator
# exhibit: eg_exhibit_cairo_islamic_portal
門の正面は、両側の壁と一直線に並んでいなかった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_islamic_portal
壁の線から少しはみ出して、斜めにぐいと顔を突き出している。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ほんとだ。門だけ、よそ見してるみたい
# speaker: eg_amal_grandmother
そうだろう。わたしの父さんが言ってたよ。あの門は、よそ見してるんだって
# speaker: eg_amal_grandmother
……どっちを見てるか、分かるかい

::: quiz eg_cairo_islamic_portal_angle
difficulty: easy
question: スルタン・ハサン・モスクの入口の門は、建物の壁の線から、17度ほど外へ斜めに向けて造られています。電話の向こうの祖母が言う「よそ見してる門」は、どちらを向いているのでしょう？
answer: 祈る方角の、メッカのほう。
answer: すぐ上の丘の、城塞のほう。
answer: ナイル川の、船着き場のほう。
correct: 2
hint: スルタンは、ふだん、どこに住んでいた？　そこから、このモスクはどう見えた？
right: 門は、壁の線から17度ほど外へ向けて造られていて、すぐ上の城塞から見えるようになっています。学者たちは、そもそもこの場所に大きなモスクを建てたこと自体に、城塞の宮殿から見下ろすスルタンの目に立派に見えるように、という狙いもあったらしいと見ています。
wrong: 祈る方角や、船着き場のほうではありません。門は壁の線から17度ほど外へ向けて造られていて、すぐ上の城塞から見えるようになっています。城塞の宮殿から見下ろすスルタンの目に立派に見えるように、という狙いがあったと学者は見ています。
:::

# background: eg_bg_cairo_islamic_cairo
{ quiz_correct:
    # speaker: eg_amal
    そう、お城のほうです
    # speaker: eg_amal
    # term: eg_term_sultan
    ……スルタンが上の宮殿から見下ろしたときに、見栄えがするように
- else:
    # speaker: eg_amal
    正解は、お城のほうなんです
    # speaker: eg_amal
    # term: eg_term_sultan
    スルタンが上の宮殿から見下ろしたときに、見栄えがするように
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
# exhibit: eg_exhibit_cairo_islamic_portal_medallions
門の下へ戻ると、扉の右の壁に深いくぼみがあった。
# speaker: narrator
# term: eg_term_arabesque
# exhibit: eg_exhibit_cairo_islamic_portal_medallions # exhibit_focus: 0.2 0.76 0.66 0.18
その下の石の面に、丸い唐草模様の飾りが二つ並んでいる。
# speaker: narrator
{heroine_name}が、左右の飾りを見比べて、首をかしげた。
# speaker: heroine
# reaction: heroine,surprised,question
# exhibit: eg_exhibit_cairo_islamic_portal_medallions # exhibit_focus: 0.2 0.76 0.66 0.18
……ねえ、これ見て。右の飾りはちゃんと彫ってあるのに、左のは線が引いてあるだけ
# speaker: eg_amal
え？
# speaker: narrator
アマルが顔を近づけた。
# speaker: narrator
# exhibit: eg_exhibit_cairo_islamic_portal_medallions # exhibit_focus: 0.23 0.79 0.11 0.13
左の丸い飾りは、模様の線が石の表面に細く引いてあるだけで、彫られてはいなかった。
# speaker: eg_amal_grandmother
何だい。何を見つけたんだい
# speaker: eg_amal
おばあちゃん、門に、線を描いただけの飾りがあるの。……これは、わたしも知らなかった

::: quiz eg_cairo_islamic_unfinished_portal
difficulty: medium
question: 門のくぼみには、丸い唐草模様の飾りが二つ並んでいます。右の飾りは彫り上がっているのに、左の飾りは、石の表面に細い線が引いてあるだけです。この線は、何だと考えられているでしょう？
answer: 親方が石に描いた下絵の線。弟子が後から彫り出すはずだった。
answer: のちの時代に、誰かが彫りの形をまねて描いた落書き。
answer: 雨と風で、彫りがすり減って消えかけた跡。
correct: 1
hint: 大きな工事では、模様を描く人と、石を彫る人は、別の人だった。
right: 門の飾りは、仕上がらないまま残りました。まず親方が石に模様の線を描き、後で弟子がそれを彫り出します。左の飾りは、その二つ目の作業が行われないまま残ったものだと考えられています。石彫りの手順が目で見られる、珍しい例です。描きかけの模様の中には、同じ時代の工芸品には見られても、マムルーク朝の建物ではほかに例のない、中国風の花の模様もあります。
wrong: 落書きや、すり減った跡ではありません。親方が石に描いた下絵の線で、後で弟子が彫り出すはずだったと考えられています。門の飾りは仕上がらないまま残り、石彫りの手順を今に伝えています。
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
スルタンは、このモスクができ上がる前に亡くなっています
# speaker: eg_amal
そのあとも工事はしばらく続いて、やがて止まった、と習いました
# speaker: eg_amal_grandmother
じゃあ、その弟子は、明日彫るつもりで、のみを置いて帰ったんだね
# speaker: eg_amal_grandmother
……それから六百年あまり、ずっと「明日」のままなんだよ
# speaker: heroine
# emotion: smile
ずっと「明日」のまま……。そう聞くと、なんだか楽しくなるね
# speaker: heroine
# exhibit: eg_exhibit_cairo_islamic_portal_medallions # exhibit_focus: 0.2 0.76 0.66 0.18
彫られなかったから、親方が描いた線が、そのまま見られるんだ。親方の手書きの字みたいなものかな
# speaker: eg_amal
親方の手書き……。それも、祖母に伝えていいですか
# speaker: eg_amal_grandmother
もう聞こえてるよ
# speaker: eg_amal_grandmother
# term: eg_term_persia
父さんはね、中の大きな広間のアーチは、ペルシアの王さまの宮殿のアーチより大きいんだって、自慢してたよ
# speaker: eg_amal
それは……昔の歴史家も、そう書いています。でも本当は、ペルシアのほうが大きいそうです
# speaker: eg_amal_grandmother
父さんの自慢は、たいてい、ひと回り大きいんだよ
# speaker: eg_amal
中庭の四隅の扉の奥は、イスラーム法の四つの学派の学校なんです
# speaker: eg_amal
モスクを建てたときの寄進の文書には、学校ごとに先生が一人、学生が百人と書かれています
# speaker: eg_amal
学生の部屋の窓は、大きな中庭のほうには向いていないんです
# speaker: eg_amal
町の人が祈る中庭の騒がしさから、学生の静けさを守ったのだろう、と言われています
# speaker: heroine
# emotion: teasing
アマルさんの寮より、ちゃんとしてるんですか？
# speaker: eg_amal
……わたしの部屋の窓は、隣の家の洗濯物に向いています
# speaker: eg_amal_grandmother
それとね。あのモスクはピラミッドの石でできている、と聞いたよ。本当かい
# speaker: eg_amal
そういう話はあるよ
# speaker: eg_amal
でも、どの石がそうなのか確かめたって話は聞いたことがない、って先生は言ってた
# speaker: heroine
# emotion: smile
じゃあ、本当かもしれないって思いながら、見上げていいんだね
# speaker: eg_amal_grandmother
そっちの、黙っている人。……あなたは、門の前で何を見てたんだい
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
約束は「門の話」を一つだよ。……門がいくつ出てきても、門の話は門の話だろう
# speaker: narrator
アマルは困った顔で、こちらを見た。
# speaker: eg_amal
……すみません。アズハルまでは、歩いて二十分ちょっとです。よろしければ、ご一緒に
# speaker: narrator
# term: eg_term_minaret
# exhibit: eg_exhibit_cairo_islamic_azhar_minaret
旧市街の細い道を抜けると、アズハル・モスクの正面に出た。門の上に、形の違うミナレットが何本か突き出している。
# speaker: narrator
# exhibit: eg_exhibit_cairo_islamic_azhar_minaret # exhibit_focus: 0.61 0.08 0.08 0.5
いちばん目立つ一本は、てっぺんが二つに分かれて、玉ねぎのような頭が二つ並んでいた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# exhibit: eg_exhibit_cairo_islamic_azhar_minaret # exhibit_focus: 0.61 0.08 0.08 0.5
あの塔、頭が二つある
# speaker: eg_amal
# term: eg_term_ghuri
十六世紀のはじめに、スルタン・ガウリーが建てた塔です
# speaker: eg_amal
# term: eg_term_sultan_hasan
……さっきのスルタン・ハサン・モスクにも、昔は頭が二つある塔があったそうです
# speaker: eg_amal
その塔は倒れて建て直されたので、今はふつうの形ですけど
# speaker: heroine
# emotion: surprised
向こうでなくなった形が、こっちの塔に引っ越してきたみたい
# speaker: eg_amal_grandmother
それで、床屋の門はどこだい
# speaker: eg_amal
……今から話すから、待って、おばあちゃん
# speaker: narrator
アマルは携帯を胸の前に持ち直し、正面の門を見上げた。

::: quiz eg_cairo_islamic_barbers_gate
difficulty: easy
question: 「アズハルのこの門は、『床屋の門』と呼ばれています」と、アマルが電話を手に言います。モスクの門に、なぜそんな名前が付いているのでしょう？
answer: 床屋だけが、その近くで祈ることを許されていた。
answer: 門を建てた人が、もとは床屋だった。
answer: 学生たちが、門の外で頭を剃ってもらった。
correct: 3
hint: 千年近くのあいだ、たくさんの学生がここで暮らしてきた。門の外には、どんな店が並んだだろう？
right: 学生たちが、この門の外で頭を剃ってもらったからです。アズハルには、学生に米のスープを配った「スープの門」もありました。学生たちは、出身の国や地方ごとの寄宿舎（リワーク）に分かれて住み、1735年には目の見えない学生のための寄宿舎もできました。どちらの門の名前からも、学生たちの暮らしが見えてきます。
wrong: 門の名前は、建てた人の仕事や、礼拝の決まりから来たのではありません。学生たちが、この門の外で頭を剃ってもらったからです。学生に米のスープを配った「スープの門」もあります。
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
父さんも、ここで頭を剃ってもらったんだよ
# speaker: eg_amal_grandmother
それから、スープの門で、米のスープをもらう列に並んだって
# speaker: eg_amal
……おばあちゃん、そのスープの話、初めて聞いたよ。十年も一緒に住んでたのに
# speaker: eg_amal_grandmother
聞かれなかったからね
# speaker: heroine
# emotion: serious
あの……わたしからも、一つ聞いていいですか。そのスープ、おいしかったって言ってましたか
# speaker: eg_amal_grandmother
まずかった、ってさ。米がやわらかすぎて。でも、毎朝並んだそうだよ
# speaker: eg_amal_grandmother
……列に並ぶと、同じ村から来た顔なじみがいたからだって
# speaker: heroine
# emotion: smile
まずいのに、毎朝並んだんですね。……その気持ち、分かる気がします
# speaker: narrator
アマルは携帯を胸の前で持ち直した。少しだけ、悔しそうな顔をしている。それから、門の奥をのぞいた。
# speaker: eg_amal
中の礼拝の間の柱は、一本一本、太さも色も違うんです
# speaker: eg_amal
ファラオの時代や、ローマの時代、コプトの時代の建物から運んできた柱なんです
# speaker: eg_amal
高さがばらばらなので、柱の台の厚さを変えてそろえてあって——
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
# speaker: narrator
電話が切れた。アマルは画面を見て、小さく笑った。
# speaker: eg_amal
明日は、祖母から何時に電話がかかってくるか分かりません
# speaker: eg_amal
……たぶん、わたしがかけるより先にかかってきます
# speaker: narrator
# leave: enemy
アマルは深く頭を下げて、門の中へ入っていった。柱を見に行くのだろう。リュックが、背中で小さく揺れた。
# speaker: heroine
# emotion: teasing
アマルさん、今日のうちに柱を下見しておくんだね
# speaker: heroine
# emotion: teasing
……明日の話は、おばあさまより先に知っておかないと
-> observe ->
-> END

// ───── 【差しこみ・訪問の後】ピラミッドの白い石（読み1の後、ギザのフィナーレの前だけ）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 問いの入口だけを置く。白い化粧石がどこへ行ったか（ギザのフィナーレで、サイードが足もとの白い石を指さして話す。2026-12-16 にクイズから会話にした）は、ここでは答えない。
// 1356年・スルタン・ハサンの名・「運ばれたと伝えられる」も、ここでは言わない。
// 同じ訪問の本筋で、アマルの祖母が「あのモスクはピラミッドの石でできている、と聞いた」と言い、アマルは「確かめた話は聞いたことがない、って先生は言います」と返した。ここはそれを受ける。
// 帰り道、モスクの壁の根もとの、さとうきびジュースの屋台。グラスを置く台が、角の減った白い石の板。店の主人の答えは地の文で書く
// （祖父の代からある石で、どこから来たかは知らない。ピラミッドの石だと言うと、客がよく買ってくれる）。屋台と主人は架空。
// 前の版の「だめだね、すぐ信じたくなる」（REDESIGN 2-3 の自己否定）は、「信じたままにしとく。違うって分かる日まで」に替えた。
// 宝は、なくなったのではなく、形を変えて町のどこかにあるのかもしれない、という予告（推理クイズCの「金は窯になった」の種。
// ギザのフィナーレの彼女の「なくなったんじゃなくて、どこかの壁になってるのかも」が受ける）。
// 事実：ピラミッドは、もとは白くなめらかな化粧石に覆われていた。出典は scenes/catalog.json（Wikipedia「Great Pyramid of Giza」）。
=== eg_cairo_islamic_casing ===
# scene
# at: scene eg_cairo_main_islamic_cairo_battle
# priority: +1
# when: flag eg_letter_read_1
# until: done eg_cairo_finale_battle
# background: eg_bg_cairo_islamic_cairo
# speaker: narrator
# term: eg_term_sultan_hasan
# term: eg_term_sultan
帰り道、スルタン・ハサン・モスクの高い壁の下を、もう一度通った。
# speaker: narrator
# term: eg_term_sugarcane
壁の根もとに、さとうきびジュースの屋台が出ていた。
# speaker: narrator
古い機械が緑の茎をぎしぎしと噛んで、薄い黄緑の汁を絞り出している。
# speaker: heroine
# reaction: heroine,surprised,question
……あれ、飲み物？
# speaker: narrator
そう聞いたときには、彼女はもう二人分を頼んでいた。
# speaker: narrator
グラスを置いた台は、古い白い石の板だった。角がすり減って丸くなり、表面がつるつるに光っている。
# speaker: heroine
# emotion: surprised
この台、すべすべだね。……あの、この石、どこから来たんですか
# speaker: narrator
店の主人は、手を止めずに答えた。祖父の代からある石で、どこから来たのかは知らないという。
# speaker: narrator
ただ、「ピラミッドの石だよ」と言うと、客がよく買ってくれるのだそうだ。
# speaker: heroine
# reaction: heroine,teasing_big,music
正直すぎる……！
# speaker: narrator
甘い汁を一口飲んで、{heroine_name}は壁を見上げた。日ざしの加減で、モスクの石の壁が少しだけ白っぽく見える。
# speaker: heroine
# term: eg_term_casing_stone
ピラミッドって、昔は全体が、白くてつるつるの石で覆われてたんだよね。今は段々で、でこぼこだけど
# speaker: heroine
# emotion: serious
あの白い石、どこへ行っちゃったんだろう
# speaker: heroine
# emotion: serious
……アマルさんのおばあちゃんは、このモスクの壁がそうだって聞いたんだよね
* [「この台が、そうだったりして」 # option: this_counter]
    # speaker: heroine
    # reaction: heroine,teasing,music
    ……言うと思った。わたしも、今、そう思ってた
    # speaker: narrator
    彼女はグラスを持っていない方の手で、台の白い石をそっとなでた。
    # speaker: heroine
    # emotion: smile
    違っててもいいの。毎日ジュースのグラスを置かれてる、ピラミッドの石
    # speaker: heroine
    # emotion: smile
    ……そう思って飲むと、ちょっと甘く感じるな
* [「この壁が、そうだったりして」 # option: this_wall]
    # speaker: heroine
    # emotion: smile
    アマルさんのおばあちゃんと、同じこと言ってる
    # speaker: narrator
    彼女は、壁に一歩近づいて、手のひらを当てた。日なたの石は、思ったより温かかった。
    # speaker: heroine
    # reaction: heroine,teasing,music
    すぐ信じたくなっちゃうな。……でも、違うって分かる日までは、信じたままにしておく
* [「ギザで、聞いてみよう」 # option: ask_at_giza]
    # speaker: heroine
    # emotion: teasing
    うん。答えは、ギザまで取っておく。……先に調べちゃうのは、ずるい気がするし
    # speaker: heroine
    # reaction: heroine,teasing,music
    ピラミッドに、直接聞こう。「あなたの白い服、どこへやったの」って
-
# speaker: narrator
彼女はグラスを台に置いて、胸のバッグから白い帆の舟を出し、手のひらにのせた。
# speaker: heroine
# emotion: serious
なくなったんじゃなくて、どこかの壁になってるのかも。台とか、床とか
# speaker: heroine
# emotion: serious
……形を変えて、町のどこかに残ってるのかもしれない
# speaker: narrator
ハーゼムの祖母の手紙で、にじまずに読めた字は「金は」「舟の腹」だった。
# speaker: narrator
なのに、この舟は、振っても音がしない。
# speaker: heroine
……金も、形を変えて、どこかにあったりして
# speaker: narrator
屋台の機械が、また、ぎしぎしと茎を噛みはじめた。
# speaker: heroine
# emotion: teasing
なんてね。……おかわり、頼もうか。ピラミッドの石かもしれない台で
-> END
