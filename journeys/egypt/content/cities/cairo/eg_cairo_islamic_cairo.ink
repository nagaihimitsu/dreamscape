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
スルタン・ハサン・モスクの門の前で、靴を脱いで預ける。
# speaker: narrator
# photo: eg_album_c263 # photo_caption: 畳んだ灰色の布を抱えた係の人
門の脇で、係の人が、畳んだ灰色の布を何枚か抱えていた。
# speaker: heroine
# voice: eg_cairo_islamic_scarf_001
あ……。スカーフ、わたしも持ってきたんだ。鞄の底に
# speaker: heroine
# emotion: worried
# voice: eg_cairo_islamic_scarf_002
でも、巻き方がよく分からなくて。借りたほうが、ちゃんとして見えるのかな
* [「借りれば、迷わなくてすむよ」 # option: borrow]
    # speaker: heroine
    # voice: eg_cairo_islamic_scarf_003
    うん……そうだね。今日は、借りる
    # speaker: narrator
    # photo: eg_album_c264b # photo_caption: 洗いざらしの灰色の布
    係の人の布は、洗いざらしの灰色だった。彼女はそれを頭にかけ、端を肩へ回した。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_islamic_scarf_004
    借り物って、なんだか背筋が伸びるね
* [「持ってきたの、巻いてみたら」 # option: own_suggested]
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
    ……自分のを、巻きたい。うまくできるかは、別だけど
    -> own
-
-> inside

= own
# speaker: narrator
# photo: eg_album_c264 # photo_caption: 薄い水色の布
鞄の底から出てきたのは、薄い水色の布だった。彼女は髪を覆い、端を首に回して、もう一度回した。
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
description: 城塞の真下のスルタン・ハサン・モスクと、千年の学びの場アズハル・モスク。斜めを向いた門の前で、学生が電話の祖母に門の話をしている。
image_asset: eg_img_cairo_islamic_cairo
clues: eg_obs_cairo_islamic_cairo_minaret eg_obs_cairo_islamic_cairo_dome eg_obs_cairo_islamic_cairo_roofline
:::

::: clue eg_obs_cairo_islamic_cairo_minaret
observation: cairo_islamic_cairo
kind: hotspot
title: 高い方のミナレット
description: ミナレットは4本の計画だった。1361年、工事中の1本が倒れ、下の学校の子どもを含む約300人が亡くなり、残りは建てられなかった。今ある高い方は、マムルーク建築でいちばん高い。
:::

::: clue eg_obs_cairo_islamic_cairo_dome
observation: cairo_islamic_cairo
kind: hotspot
title: 霊廟のドーム
description: ドームの下は霊廟。スルタン・ハサンはモスクの完成前に殺され、遺体は見つからなかった。ここに眠るのは、幼い二人の息子。
:::

::: clue eg_obs_cairo_islamic_cairo_roofline
observation: cairo_islamic_cairo
kind: hotspot
title: 屋上の縁
description: モスクは城塞の真下にある。争いが起きるたび、反乱者は屋上に上がって城塞へ撃ちかけた。1391年には入口の階段が壊され、扉がふさがれた。
:::

// 観光案内（スルタン・ハサン・モスクの中）。門の向きと、門の描きかけの飾りは本筋のクイズで問うので、ここでは言わない。
// 中では彼女が自分から少し距離をあける（# stand: apart）。
=== eg_cairo_islamic_cairo_guide ===
# background: eg_bg_cairo_islamic_cairo
# speaker: narrator
入口の門は、見上げると首が痛くなる高さだった。三十八メートルあるという。
# speaker: heroine
# emotion: surprised
門だけで、ビルみたい……
# speaker: narrator
門をくぐると、小さな丸屋根の前室。そこから暗い通路を折れて進むと、急に、四角い空が開けた。
# speaker: narrator
中庭の四方に、口を大きく開けた丸天井の間が一つずつ。正面の一つが、ずば抜けて大きい。
# speaker: heroine
# stand: apart
中では、少し離れて歩くね。……そのほうが、ちゃんと見られる気がする
# speaker: narrator
大きな間の高い天井から、長い鎖が何十本も下りていた。先に吊られているのは、新しい灯りだ。
# speaker: narrator
昔は、鎖の一本一本に、絵付けをしたガラスのランプが下がっていたという。
# speaker: narrator
十九世紀の終わりには、そのうちの三十四個が、町の博物館に移されていた。
# speaker: heroine
# emotion: surprised
鎖だけ、残ってるんだ。……全部に灯りが入ってたら、星空みたいだったのかな
# speaker: narrator
中庭の四隅には、小さな扉があった。のぞくと、奥にまた小さな中庭があって、何階分もの小部屋の窓が並んでいる。
# speaker: heroine
モスクの中に、もう一つ、町があるみたい
# speaker: narrator
正面の間の、祈る向きを示すくぼみの脇の扉を入ると、丸屋根の下の部屋に出た。
# speaker: narrator
柵に囲まれた棺と、象牙を嵌めた、大きな木の書見台。
# speaker: narrator
# term: eg_term_sultan_hasan
建て始めたのは1356年。建てさせたスルタンの名を取って、スルタン・ハサン・モスクと呼ばれている。
# speaker: narrator
外へ出ると、すぐ上の丘に、城塞の壁と、鉛筆のような二本の塔が見えた。目と鼻の先だ。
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
……うん、おばあちゃん。いま、門の前。……大きいよ。大きいとしか言えないくらい
# speaker: eg_amal
# unnamed
え？　向き？　……向きって、何の
# speaker: narrator
若い女性は首をかしげて、それから、こちらに気づいた。背筋が伸びて、声が急に硬くなる。
# speaker: eg_amal
# introduce: eg_amal
失礼いたしました。アズハル大学で学んでおります、アマルと申します
# speaker: eg_amal
毎晩、村の祖母に、カイロの話を一つずつ電話で聞かせているんです
# speaker: eg_amal
今日は門の話を、とせがまれまして。……ところが、祖母のほうが詳しくて
# speaker: narrator
アマルが、{heroine_name}の頭の布にちらりと目をやった。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: eg_amal
    失礼ですが、布が少し……。端を、ここで一度折ると、落ちにくくなります
    # speaker: narrator
    アマルの指が、水色の布の端を一度だけ折り返した。そこから先は、{heroine_name}が自分の手で押さえた。
    # speaker: heroine
    # emotion: smile
    ……これでいい。ありがとうございます
- else:
    # speaker: eg_amal
    入口でお借りになった布ですね。端を、こちらへ回すと落ちにくいです
    # speaker: heroine
    # emotion: smile
    ほんとだ。……ありがとうございます
}
# speaker: narrator
アマルが携帯を耳から離し、画面を押した。小さなスピーカーから、ゆっくりした声がした。
# speaker: eg_amal_grandmother
聞こえるかい、外国の人。……そこに立ったら、門をよく見ておくれ。両側の壁と、まっすぐ並んでいるかい
# speaker: narrator
言われて、三人で石段を下り、少し離れて門を見た。
# speaker: narrator
門の面は、両側の壁と同じ線に並んでいなかった。壁から少しはみ出して、斜めに、ぐいと顔を出している。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ほんとだ。門だけ、よそ見してる
# speaker: eg_amal_grandmother
そうだろう。父さんが言ってたよ。あの門は、よそ見してるんだって。……どっちを見てるか、分かるかい

::: quiz eg_cairo_islamic_portal_angle
difficulty: easy
question: スルタン・ハサン・モスクの入口の門は、建物の壁の線から外へ、17度ほど斜めにふって造られています。電話の祖母の言う「よそ見してる門」は、どちらへ顔を向けているのでしょう？
answer: 祈る向きの、メッカのほう。
answer: すぐ上の丘の、城塞のほう。
answer: ナイル川の、船着き場のほう。
correct: 2
hint: スルタンは、ふだん、どこに住んでいた？　そこから、このモスクはどう見えた？
right: 門は、壁の線から外へ17度ほどふって造られ、城塞から見えるようにしてあります。この場所に大きな建物を建てたこと自体、城塞の宮殿から見下ろすスルタンの目に映えるように、という狙いもあったらしい、と学者は見ています。
wrong: 祈る向きや船着き場ではありません。門は壁の線から外へ17度ほどふって造られ、すぐ上の城塞から見えるようにしてあります。城の宮殿から見下ろすスルタンの目に映えるように、と学者は見ています。
:::

# background: eg_bg_cairo_islamic_cairo
{ quiz_correct:
    # speaker: eg_amal
    お城のほう。……スルタンが、上の宮殿から見下ろしたときに、見栄えがするように
- else:
    # speaker: eg_amal
    お城のほう、なんです。スルタンが上の宮殿から見下ろしたとき、見栄えがするように
}
# speaker: eg_amal_grandmother
ほらね。王さまっていうのは、自分の建てた物を、自分の窓から眺めたいのさ
# speaker: heroine
# emotion: teasing
門が、お城に向かって、どうですか、って胸を張ってるみたい
# speaker: eg_amal
……祖母に、今の言い方、そのまま伝えてもいいですか
# speaker: eg_amal_grandmother
もう聞こえたよ。いい言い方だね。父さんより、うまい
# speaker: narrator
門の下へ戻ると、左の壁に深いくぼみがあった。その下の石の面に、丸い唐草の飾りが二つ並んでいる。
# speaker: narrator
{heroine_name}が、左と右を見比べて、首をかしげた。
# speaker: heroine
# reaction: heroine,surprised,question
……ねえ、これ。左のは、ちゃんと彫ってあるのに、右のは、線だけ
# speaker: eg_amal
え？
# speaker: narrator
アマルが顔を寄せた。右の丸い飾りは、模様の線が、石の表に細く引いてあるだけだった。彫り出されてはいない。
# speaker: eg_amal_grandmother
何だい。何を見つけたんだい
# speaker: eg_amal
おばあちゃん、門に、描いただけの飾りがあるの。……これは、わたしも知らなかった

::: quiz eg_cairo_islamic_unfinished_portal
difficulty: medium
question: 門のくぼみに並ぶ、二つの丸い唐草の飾り。左は彫り上がっているのに、右は、石の表に細い線が引いてあるだけです。この線は、何だと考えられているでしょう？
answer: 親方が石に描いた下絵の線。弟子が後から彫り出すはずだった。
answer: のちの時代に、誰かが彫りの形をなぞった落書き。
answer: 雨と風で、彫りがすり減って消えかけた跡。
correct: 1
hint: 大きな工事では、模様を描く人と、石を彫る人が、別だった。
right: 門の飾りは、仕上がらないまま残りました。親方が石に模様の線を描き、後で弟子が彫り出す。その二つ目の手順が来なかったのが右の飾りだ、と考えられています。石彫りの段取りが目で見られる、珍しい例です。描きかけの模様の中には、同じ時代の工芸品にはあっても、マムルーク朝の建物ではほかに見られない、中国風の花の模様もあります。
wrong: 落書きや、すり減った跡ではありません。親方が石に描いた下絵の線で、後で弟子が彫り出すはずだった、と考えられています。門の飾りは仕上がらないまま残り、石彫りの段取りを今に見せています。
:::

# background: eg_bg_cairo_islamic_cairo
{ quiz_correct:
    # speaker: eg_amal
    下絵、なんだ。……親方が描いて、弟子が彫るはずだった
- else:
    # speaker: eg_amal
    下絵だったんです。親方が描いて、弟子が彫るはずだった
}
# speaker: eg_amal
スルタンは、このモスクができ上がる前に亡くなっています。工事はしばらく続いて、それから止まった、と習いました
# speaker: eg_amal_grandmother
じゃあ、その弟子は、明日彫るつもりで、のみを置いて帰ったんだね。……六百年あまり、明日のまま
# speaker: heroine
# emotion: smile
明日のまま……。そう言われると、ちょっと楽しそう
# speaker: heroine
彫られなかったから、親方の線が、そのまま見られるんだ。親方の手書き、みたいなもの？
# speaker: eg_amal
親方の手書き。……それも、祖母に言っていいですか
# speaker: eg_amal_grandmother
もう聞こえてるよ
# speaker: eg_amal_grandmother
父さんはね、中の大きな間は、ペルシアの王さまの宮殿のアーチより大きいんだ、って自慢してたよ
# speaker: eg_amal
それは……昔の歴史家も、そう書いています。でも、本当は、ペルシアのほうが大きいそうです
# speaker: eg_amal_grandmother
父さんの自慢は、たいてい、ひと回り大きいんだよ
# speaker: eg_amal
中庭の四隅の扉の奥は、四つの法学派の学院です。寄進の書きつけでは、それぞれに先生が一人と、学生が百人
# speaker: eg_amal
学生の部屋の窓は、大きな中庭には向いていないんです。町の人が祈る中庭から、学生の静けさを守ったのだろう、と
# speaker: heroine
# emotion: teasing
アマルさんの寮より、ちゃんとしてる？
# speaker: eg_amal
……わたしの部屋の窓は、隣の家の洗濯物に向いています
# speaker: eg_amal_grandmother
それとね。あのモスクはピラミッドの石でできている、と聞いたよ。本当かい
# speaker: eg_amal
そういう話は、あるの。でも、どの石がそうなのか、確かめた話は聞いたことがない、って先生は言います
# speaker: heroine
# emotion: smile
じゃあ、ほんとかもしれないまま、見上げていいんだ
# speaker: eg_amal_grandmother
そっちの、黙っている人。……あなたは、門の前で、何を見てたんだい
* [「よそ見してる門を」 # option: watched_gate]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        それ、わたしの言い方。……使用料、取ろうかな
    - else:
        # speaker: heroine
        # reaction: heroine,smile,music
        それ、わたしの言い方。……気に入ってくれたんだ
    }
* [「描きかけの線を」 # option: watched_lines]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        見つけたのは、わたしだからね。そこは、ゆずらない
    - else:
        # speaker: heroine
        # emotion: smile
        ……ちゃんと見てたんだ。見つけたの、わたしだけど
    }
* [「見上げてる横顔を」 # option: watched_her]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        門を見に来たんでしょ。……門を見て
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……おばあさま、今のは、聞かなかったことにしてください
        # speaker: eg_amal_grandmother
        もう聞こえたよ
    }
-
# speaker: eg_amal_grandmother
ふふ。……さあ、次はアズハルだよ。父さんが通った門を、まだ見せてもらってない
# speaker: eg_amal
今日の話は、一つの約束でしょう
# speaker: eg_amal_grandmother
門の話を一つ。……門は、いくつあってもいいだろう
# speaker: narrator
アマルは困った顔で、こちらを見た。
# speaker: eg_amal
……すみません。アズハルまで、歩いて二十分あまりです。よろしければ
# speaker: narrator
旧市街の細い道を抜けると、アズハル・モスクの正面に出た。門の上に、形の違うミナレットが何本か突き出している。
# speaker: narrator
いちばん目立つ一本は、てっぺんが二つに分かれて、玉ねぎのような頭が二つ並んでいた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
頭が、二つ
# speaker: eg_amal
十六世紀のはじめに、スルタン・ガウリーが建てた塔です
# speaker: eg_amal
……さっきのスルタン・ハサンにも、昔、頭が二つの塔があったそうです。倒れて、建て直されて、今はふつうの形ですけど
# speaker: heroine
# emotion: surprised
なくなった形が、こっちの塔に来てるんだ
# speaker: eg_amal_grandmother
それで、床屋の門は
# speaker: eg_amal
……今、言うから、おばあちゃん
# speaker: narrator
アマルは携帯を胸の前に持ち直し、正面の門を見上げた。

::: quiz eg_cairo_islamic_barbers_gate
difficulty: easy
question: 「アズハルのこの門は、床屋の門と呼ばれています」と、学生が電話を手に言います。モスクの門に、なぜそんな名前が付いているのでしょう？
answer: 床屋だけが、その近くで祈ることを許されていた。
answer: それを建てた人が、床屋として働いていた。
answer: 学生たちが、その外で頭を剃ってもらった。
correct: 3
hint: 千年近く、たくさんの学生がここで暮らしてきた。門の外に、どんな店が並んだ？
right: 学生たちが、この門の外で頭を剃ってもらったからです。アズハルには、学生に米のスープを配った「スープの門」もありました。学生は出身の国や地方ごとの寄宿の組（リワーク）に分かれて住み、1735年には目の見えない学生の組もできました。学びの場の暮らしの匂いがする名前です。
wrong: 門の名は、建てた人の仕事や、礼拝の決まりから来たのではありません。学生たちがこの門の外で頭を剃ってもらったからです。米のスープを配った「スープの門」もあります。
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
床屋さんの門。学校の門なのに、急に暮らしの匂いがするね
# speaker: eg_amal_grandmother
父さんも、ここで剃ったんだよ。それから、スープの門で米のスープに並んだって
# speaker: eg_amal
……おばあちゃん、そのスープの話、初めて聞いた。十年、一緒に住んでたのに
# speaker: eg_amal_grandmother
聞かれなかったからね
# speaker: heroine
# emotion: serious
あの……わたしからも、一つ聞いていいですか。そのスープ、おいしかったって言ってましたか
# speaker: eg_amal_grandmother
まずかった、ってさ。米がやわらかすぎて。でも、毎朝、並んだって。……並ぶと、同じ村の顔がいたからだよ
# speaker: heroine
# emotion: smile
まずいのに、毎朝。……分かる気がします
# speaker: narrator
アマルが、携帯を胸の前で持ち直した。少しだけ、悔しそうな顔だった。それから、門の奥をのぞいた。
# speaker: eg_amal
中の祈りの間の柱は、一本一本、太さも色も違うんです
# speaker: eg_amal
ファラオの時代、ローマの時代、コプトの時代の建物から運んできた柱で、高さの違いは、台の厚さで合わせてあって——
# speaker: eg_amal_grandmother
その話、今、聞きたいね
# speaker: eg_amal
だめ。それは、明日の分
# speaker: eg_amal_grandmother
一本だけ。前借りで
# speaker: eg_amal
前借りは、なし。……おばあちゃん、一日一つって言ったの、おばあちゃんでしょう
# speaker: heroine
# reaction: heroine,smile,music
ふふっ……
{
- quiz_score == 3:
    # speaker: eg_amal
    祖母には、外国の方が全部ご存じだったと伝えます。……少し、悔しいです
- quiz_score == 2:
    # speaker: eg_amal
    二つも。祖母には、三つと伝えておきます。……冗談です
- else:
    # speaker: eg_amal
    大丈夫です。わたしも、入学したころは、門の名前ひとつ知りませんでした
}
# speaker: eg_amal_grandmother
じゃあ、明日。……早めに、かけておいで。柱が待ってるから
# speaker: narrator
電話が切れた。アマルは画面を見て、小さく笑った。
# speaker: eg_amal
明日は、何時にかかってくるか分かりません。……たぶん、わたしより先に
# speaker: narrator
# leave: enemy
アマルは深く頭を下げて、門の中へ入っていった。柱を見に行くのだろう。リュックが、背中で小さく揺れた。
# speaker: heroine
# emotion: teasing
今夜のうちに、下見しておくんだね。……明日の話、おばあさまより先に知っておかないと
-> observe ->
-> END

// ───── 【差しこみ・訪問の後】ピラミッドの白い石（読み1の後、ギザのフィナーレの前だけ）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 問いの入口だけを置く。白い化粧石がどこへ行ったか（ギザのフィナーレのサイードの第4問の種明かし）は、ここでは答えない。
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
帰り道、スルタン・ハサン・モスクの高い壁の下を、もう一度通った。
# speaker: narrator
壁の根もとに、さとうきびの屋台が出ていた。古い機械が、緑の茎をぎしぎし噛んで、薄い黄緑の汁を絞り出している。
# speaker: heroine
# reaction: heroine,surprised,question
……あれ、飲み物？
# speaker: narrator
聞いたときには、彼女はもう、二人分を頼んでいた。
# speaker: narrator
グラスが置かれた台は、古い白い石の板だった。角が丸く減って、表がつるつるに光っている。
# speaker: heroine
# emotion: surprised
この台、すべすべ。……ねえ、この石、どこから来たんですか
# speaker: narrator
店の主人は、手を止めずに答えた。祖父の代からある石で、どこから来たかは知らない。
# speaker: narrator
ただ、ピラミッドの石だと言うと、客がよく買ってくれる。
# speaker: heroine
# reaction: heroine,teasing_big,music
正直……！
# speaker: narrator
甘い汁を一口飲んで、{heroine_name}は壁を見上げた。日ざしの加減で、石の壁が、少しだけ白っぽく見える。
# speaker: heroine
# term: eg_term_casing_stone
ピラミッドって、昔は、白くてつるつるの石で、全部覆われてたんだよね。今は、段々のでこぼこ
# speaker: heroine
# emotion: serious
あの白い石、どこへ行っちゃったんだろう。……アマルさんのおばあちゃんは、この壁だって聞いたんだよね
* [「この台だったりして」 # option: this_counter]
    # speaker: heroine
    # reaction: heroine,teasing,music
    ……言うと思った。わたしも、今、そう思ってた
    # speaker: narrator
    彼女は空いた指で、台の白い石を、そっとなでた。
    # speaker: heroine
    # emotion: smile
    違っててもいいの。毎日、ジュースのグラスを置かれてるピラミッド。……そう思って飲むと、ちょっと甘い
* [「この壁だったりして」 # option: this_wall]
    # speaker: heroine
    # emotion: smile
    おばあちゃんと、同じこと言ってる
    # speaker: narrator
    彼女は、壁に一歩近づいて、手のひらを当てた。日なたの石は、思ったより温かかった。
    # speaker: heroine
    # reaction: heroine,teasing,music
    すぐ信じたくなっちゃう。……でも、信じたままにしとく。違うって分かる日まで
* [「ギザで、聞いてみよう」 # option: ask_at_giza]
    # speaker: heroine
    # emotion: teasing
    うん。答えは、ギザに取っておく。……先に調べたら、ずるい気がするし
    # speaker: heroine
    # reaction: heroine,teasing,music
    ピラミッドに、直接聞こう。「あなたの白い服、どこへやったの」って
-
# speaker: narrator
彼女はグラスを台に置いて、胸のバッグから白い帆の舟を出し、手のひらにのせた。
# speaker: heroine
# emotion: serious
なくなったんじゃなくて、どこかの壁になってるのかも。台とか、床とか。……形が変わって、町のどこかに
# speaker: narrator
ハーゼムの祖母の手紙には、「金は」「舟の腹」とあった。なのに、この舟は、振っても音がしない。
# speaker: heroine
……金も、そうだったりして
# speaker: narrator
屋台の機械が、また、ぎしぎしと茎を噛みはじめた。
# speaker: heroine
# emotion: teasing
なんてね。……おかわり、頼もうか。ピラミッドかもしれない台で
-> END
