INCLUDE modules.ink
-> DONE

// イスラーム地区（スルタン・ハサン・モスク、アズハル・モスク）の場所のファイル（2026-11-29）。
// 本筋の前のスカーフ（eg_cairo_islamic_scarf）→ 観光案内（スルタン・ハサン・モスクの中）→ 観察 → クイズ（アズハルの門の前でアマルと電話の祖母）。
// 宗教を笑いや小道具にしない（文化 A9）。礼拝の場面、礼拝する人を背景に使う描写は書かない。曜日に触れない。
// スカーフは決まりを言い切らない（要るかは未確認：文化 A1）。モスクの服装の決まり（手首から足首まで）は、
// カイロの服のお店で一度だけ言い、ここではくり返さない（設計 7章）。
// ミナレットの倒壊（main I1）は重い話として。I6（ピラミッドの石？）は「分からない」のまま言い切らない。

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
description: 城塞の真下のスルタン・ハサン・モスクと、千年の学びの場アズハル・モスク。門の前で、学生の電話の祖母と話す。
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

// 観光案内。
// 中では彼女が自分から少し距離をあける（# stand: apart。設計 3章）。棺の主・ミナレットの話はクイズで問うので、ここでは言わない。
=== eg_cairo_islamic_cairo_guide ===
# background: eg_bg_cairo_islamic_cairo
// 写真は、自分の水色の布の道（eg_album_c265・c267）と借りた灰色の布の道（eg_album_c265b・c267b）で分ける。行の文は同じ。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    # photo: eg_album_c265 # photo_caption: 三十八メートルの門
    入口の門は、高さが三十八メートルあるという。ガイドブックの数字を読むより、見上げたほうが早かった。
- else:
    # speaker: narrator
    # photo: eg_album_c265b # photo_caption: 三十八メートルの門
    入口の門は、高さが三十八メートルあるという。ガイドブックの数字を読むより、見上げたほうが早かった。
}
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_islamic_cairo_guide_001
門だけで、ビルみたい……
# speaker: narrator
暗い通路を折れて進むと、外の車の音が、すっと遠のいた。
# speaker: heroine
# stand: apart
# voice: eg_cairo_islamic_cairo_guide_002
中では、少し離れて歩くね。……そのほうが、ちゃんと見られる気がする
// 写真は、借りた灰色の布の道だけ（eg_album_c266）。行の文は同じ。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    石の床がひんやりしている。彼女は数歩先を、ゆっくり歩いていった。
- else:
    # speaker: narrator
    # photo: eg_album_c266 # photo_caption: 数歩先を、ゆっくり
    石の床がひんやりしている。彼女は数歩先を、ゆっくり歩いていった。
}
# speaker: narrator
奥の大きな丸屋根の下に、木の柵で囲まれた棺があった。そばには、大人の背丈ほどもある木の書見台。
# speaker: heroine
# voice: eg_cairo_islamic_cairo_guide_003
この棺の人のために、こんなに大きな建物を……？
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    # photo: eg_album_c267 # photo_caption: 丸屋根の下の棺
    彼女は柵の前で足を止め、しばらく、何も言わずに丸屋根を見上げていた。
- else:
    # speaker: narrator
    # photo: eg_album_c267b # photo_caption: 丸屋根の下の棺
    彼女は柵の前で足を止め、しばらく、何も言わずに丸屋根を見上げていた。
}
# speaker: narrator
# term: eg_term_sultan_hasan
建て始めたのは1356年。このモスクを建てさせたスルタンの名を取って、スルタン・ハサン・モスクと呼ばれている。
# speaker: narrator
外へ出ると、すぐ上の丘に、城塞の壁が見えた。目と鼻の先だ。
# speaker: heroine
# stand: near
# voice: eg_cairo_islamic_cairo_guide_004
お城、すぐそこだね。こんなに近いと、落ち着かなさそう
# speaker: narrator
その落ち着かなさは、本当に起きたことだった。
# speaker: narrator
争いが起きるたび、反乱を起こした人たちがこの屋上に上がり、城塞へ撃ちかけたという。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_islamic_cairo_guide_005
祈る場所の屋上から、お城を……
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    # photo: eg_album_c269 # photo_caption: またずれた水色の布
    水色の布の端が、また少しずれていた。彼女はそれを押さえながら、道の先を見た。
}
# speaker: narrator
道の先、アズハル・モスクのほうへ歩き出すと、彼女はまた、隣に並んだ。
->->

// ───── クイズ（本筋）。
// 出会い方：電話。アズハル・モスクの「床屋の門」の前の石段。アマルは名乗るまで呼び名「学生」（# unnamed）。
// アマルは外の人には硬い丁寧語、電話の祖母にはやわらかい口調（なまりのまねはしない）。祖母は声だけ（電話のスピーカー）。
// 反転：教えるつもりが、教わっていた（祖母の父が昔アズハルで学んだ、という架空の家の話。実在の人とつながない）。
// 結末：祖母は孫の心細さを見抜いていて、「今日はよく話したね」とだけ言う。アマルは盛っている話を白状しない（祖母の「分かってるよ」で足りる）。
=== eg_cairo_main_islamic_cairo_battle ===
# scene
# title: スープの門
# on_done: count cairo_stories
# person: eg_amal
# observe: cairo_islamic_cairo
-> eg_cairo_islamic_cairo_guide ->
# background: eg_bg_cairo_islamic_cairo
# speaker: narrator
アズハル・モスクの正面の門の前に、低い石の段がある。
# speaker: narrator
# photo: eg_album_c271 # photo_caption: 段の端で電話する学生
段の端に、リュックを抱えた若い女性が座って、携帯を耳に当てていた。
# speaker: eg_amal
# unnamed
うん、おばあちゃん。今日は暑くないよ。……うん、ちゃんと食べた。お昼は、豆
# speaker: narrator
電話の向こうの誰かに話すときだけの、やわらかい声だった。
# speaker: narrator
若い女性はこちらに気づくと、背筋を伸ばした。声が、急に硬くなる。
# speaker: eg_amal
# introduce: eg_amal
失礼いたしました。アズハル大学で学んでおります、アマルと申します
# speaker: eg_amal
突然で恐縮ですが……祖母が、外国の方にこの門がどう見えるか、うかがってほしいと申しておりまして
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_islamic_cairo_battle_001
おばあさまが？
# speaker: eg_amal
はい。毎晩、村の祖母に、カイロの話を一つずつ電話で聞かせているんです。今日の分が、まだで
// 写真（eg_album_c272）は借りた灰色の布の絵なので、借りた道だけに付ける。行の文は両方同じ。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    アマルが携帯を耳から離し、画面を押した。小さなスピーカーから、ゆっくりした声がした。
- else:
    # speaker: narrator
    # photo: eg_album_c272 # photo_caption: スピーカーの声
    アマルが携帯を耳から離し、画面を押した。小さなスピーカーから、ゆっくりした声がした。
}
# speaker: eg_amal_grandmother
聞こえるかい、外国の人。……孫が、ちゃんと話せているか、見ておくれ
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_islamic_cairo_battle_002
はい。すごく、ちゃんとしてます
# speaker: narrator
アマルが、{heroine_name}の頭の布にちらりと目をやった。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: eg_amal
    失礼ですが、布が少し……。端を、ここで一度折ると、落ちにくくなります
    # speaker: narrator
    # photo: eg_album_c273 # photo_caption: 一度だけ折り返した布の端
    アマルの指が、水色の布の端を一度だけ折り返した。そこから先は、彼女の手に任せた。
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_main_islamic_cairo_battle_003
    わたし、変じゃない？
    # speaker: narrator
    聞いてから、彼女は自分の手で布の端を押さえ、少し考えた。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_main_islamic_cairo_battle_004
    ……ううん。これでいい
- else:
    # speaker: eg_amal
    # photo: eg_album_c273b # photo_caption: 一度だけ折り返した布の端
    入口でお借りになった布ですね。端を、こちらへ回すと落ちにくいです
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_main_islamic_cairo_battle_005
    わたし、変じゃない？
    # speaker: eg_amal
    いいえ。少しも
}
# speaker: eg_amal_grandmother
それで、門の名前は言ったのかい
# speaker: eg_amal
……まだ。いま言うから、おばあちゃん
# speaker: narrator
アマルは携帯を胸の前に持ち直し、門を見上げた。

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
// 写真は、自分の水色の布の道（eg_album_c274・c275）と借りた灰色の布の道（eg_album_c274b・c275b）で分ける。行の文は同じ。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: heroine
    # emotion: happy
    # photo: eg_album_c274 # photo_caption: 床屋の門
    # voice: eg_cairo_main_islamic_cairo_battle_006
    床屋さんの門。学校の門なのに、急に暮らしの匂いがするね
- else:
    # speaker: heroine
    # emotion: happy
    # photo: eg_album_c274b # photo_caption: 床屋の門
    # voice: eg_cairo_main_islamic_cairo_battle_006
    床屋さんの門。学校の門なのに、急に暮らしの匂いがするね
}
# speaker: eg_amal
ほかにも、スープの門というのがあって——
# speaker: eg_amal_grandmother
スープの門なら、米のスープだよ。学生にふるまったんだ
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    # photo: eg_album_c275 # photo_caption: 開いたまま止まった口
    アマルの口が、開いたまま止まった。
- else:
    # speaker: narrator
    # photo: eg_album_c275b # photo_caption: 開いたまま止まった口
    アマルの口が、開いたまま止まった。
}
# speaker: eg_amal
……おばあちゃん、なんで知ってるの
# speaker: eg_amal_grandmother
わたしの父さんが、若いころそこで学んだのさ。床屋の門の外で頭を剃って、スープの門で並んだって。何度も聞いたよ
# speaker: eg_amal_grandmother
同じ村の若い衆と、同じ部屋で寝起きしたそうだ。冬は、みんなで一つの毛布だったって
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_islamic_cairo_battle_007
アマルさんの、ひいおじいさんも、ここに……
# speaker: eg_amal
初めて聞きました。……十年、一緒に住んでいたのに
# speaker: eg_amal_grandmother
聞かれなかったからね
# speaker: narrator
アマルは小さく笑って、首を振った。
// 2026-11-30（4回目の直し）：彼女が自分から祖母に一つ聞く拍を足した（筋は変えない。スープの味は祖母の言い分）。
// 写真（eg_album_c276）は借りた灰色の布の絵なので、借りた道だけに付ける。行の文は両方同じ。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    {heroine_name}が、アマルの携帯のほうへ、半歩近づいた。
- else:
    # speaker: narrator
    # photo: eg_album_c276 # photo_caption: 半歩、携帯のほうへ
    {heroine_name}が、アマルの携帯のほうへ、半歩近づいた。
}
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_islamic_cairo_battle_012
あの……わたしからも、おばあさまに一つ聞いていいですか
# speaker: narrator
アマルが目を丸くして、それから、携帯をこちらへ向けてくれた。
# speaker: heroine
# voice: eg_cairo_main_islamic_cairo_battle_013
ひいおじいさんは、スープの門のスープ、おいしかったって言ってましたか
# speaker: eg_amal_grandmother
……まずかった、ってさ。米がやわらかすぎて。でも、毎朝、並んだって
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_islamic_cairo_battle_014
毎朝……。まずいのに
# speaker: eg_amal_grandmother
並ぶと、同じ村の顔がいたからだよ。……そんなこと、孫には聞かれなかったね
# speaker: narrator
# photo: eg_album_c277 # photo_caption: 少しだけ悔しそうな顔
アマルが、携帯を胸の前で持ち直した。少しだけ、悔しそうな顔だった。
# speaker: eg_amal_grandmother
あなたたち、スルタン・ハサンのモスクは見てきたのかい
# speaker: heroine
# voice: eg_cairo_main_islamic_cairo_battle_008
はい、さっき。大きな丸屋根の下に、棺がありました
# speaker: eg_amal_grandmother
あの棺だね。……あれに眠っているのは、スルタン本人かい

::: quiz eg_cairo_islamic_empty_tomb
difficulty: medium
question: スルタン・ハサンのモスクの大きなドームの下に、棺があります。「スルタンご本人が、ここで眠っているのかい？」と、祖母が電話で尋ねます。答えはどれでしょう？
answer: いいえ。遺体は見つからなかった。ここに眠るのは、幼い二人の息子。
answer: はい。モスクが完成したその日に、ここに葬られた。
answer: いいえ。メッカに葬られることを望んだので、棺は空っぽだ。
correct: 1
hint: スルタン・ハサンは、モスクが出来上がる前に、思いがけない最期を迎えた。
right: スルタン・ハサンは、モスクの完成前に自分の軍の司令官に殺され、遺体は見つかりませんでした。霊廟に眠るのは、彼の幼い二人の息子です。自分のために造らせた墓は、主を待ったままです。
wrong: 棺の主はスルタン本人ではありません。スルタン・ハサンは殺されて遺体が見つからず、ここに葬られませんでした。霊廟に眠るのは、幼い二人の息子です。
:::

# background: eg_bg_cairo_islamic_cairo
{ quiz_correct:
    # speaker: eg_amal
    ……はい。スルタンは殺されて、見つからなかった。眠っているのは、幼い息子さんが二人
- else:
    # speaker: eg_amal
    スルタン本人ではないんです。殺されて、見つからなかった。眠っているのは、幼い息子さんが二人
}
# speaker: eg_amal
主のいない墓なんだって、おばあちゃん
// 写真（eg_album_c278）は借りた灰色の布の絵なので、借りた道だけに付ける。行の文は両方同じ。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    スピーカーの向こうが、しばらく静かになった。
- else:
    # speaker: narrator
    # photo: eg_album_c278 # photo_caption: 待っている墓
    スピーカーの向こうが、しばらく静かになった。
}
# speaker: eg_amal_grandmother
……待っている墓だね
# speaker: eg_amal_grandmother
昔、あのモスクはピラミッドの石でできている、と聞いたよ。本当かい
# speaker: eg_amal
それは……分からないの
# speaker: eg_amal
そう書いた本は、まだ見たことがない、って先生は言います
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_islamic_cairo_battle_015
じゃあ、ほんとかもしれないまま、見上げていいんだ
# speaker: eg_amal
# term: eg_term_minaret
スルタン・ハサンのモスクは、ミナレットが四本の計画だったそうです。でも、今は二本しかありません

::: quiz eg_cairo_islamic_two_minarets
difficulty: medium
question: 「最初の計画では、ミナレットは4本でした」と学生は言います。「でも、2本しかありません」。建てる人たちは、なぜやめたのでしょう？
answer: スルタンが、空を背に2本の方が美しく見えると決めた。
answer: 1361年に1本が倒れ、子どもを含む約300人が亡くなった。
answer: 新しい法で、カイロのどのモスクも2本より多くは持てなくなった。
correct: 2
hint: 工事の途中で、取り返しのつかない出来事があった。
right: 1361年、工事中のミナレットの1本が倒れ、下にあった子どもの学校の子らを含む約300人が亡くなりました。その後、残りのミナレットは造られませんでした。いま残る2本のうち南の1本は、マムルーク朝の建築でいちばん高いミナレットです。
wrong: 好みや決まりで2本にしたのではありません。1361年にミナレットの1本が倒れ、子どもを含む約300人が亡くなり、残りは造られませんでした。
:::

# background: eg_bg_cairo_islamic_cairo
{ quiz_correct:
    # speaker: eg_amal
    ……はい。下の学校の、子どもたちも
- else:
    # speaker: eg_amal
    倒れたんです。1361年に。下の学校の子どもたちを含めて、三百人ほどが亡くなりました
}
# speaker: narrator
アマルは、それ以上言わなかった。電話の向こうも、何も言わなかった。
// 写真（eg_album_c279）は借りた灰色の布の絵なので、借りた道だけに付ける。行の文は両方同じ。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    {heroine_name}も、両手を重ねたまま、黙っていた。
- else:
    # speaker: narrator
    # photo: eg_album_c279 # photo_caption: 両手を重ねて、黙る
    {heroine_name}も、両手を重ねたまま、黙っていた。
}
# speaker: eg_amal_grandmother
……今日は、よく話したね
# speaker: narrator
それだけだった。アマルは携帯を口もとへ寄せた。声が、またやわらかくなる。
# speaker: eg_amal
……うん。おばあちゃん、あのね。カイロは——
# speaker: narrator
言いかけて、アマルは口をつぐんだ。
# speaker: eg_amal_grandmother
分かってるよ。また明日、かけておいで
// 写真（eg_album_c280）は借りた灰色の布の絵なので、借りた道だけに付ける。行の文は両方同じ。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    電話が切れた。アマルはしばらく、暗くなった画面を見ていた。
- else:
    # speaker: narrator
    # photo: eg_album_c280 # photo_caption: 暗くなった画面
    電話が切れた。アマルはしばらく、暗くなった画面を見ていた。
}
# speaker: eg_amal
祖母に、カイロを教えているつもりでした。……教わっていたのは、わたしのほうでした
# speaker: heroine
# voice: eg_cairo_main_islamic_cairo_battle_010
明日は、何の話をするんですか
# speaker: eg_amal
まだ決めていません。……床屋の門の外に、今も床屋があるのか、見てこようかな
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
// 写真は、自分の水色の布の道（eg_album_c281）と借りた灰色の布の道（eg_album_c281b）で分ける。行の文は同じ。
{ cond("flag eg_cairo_scarf_self"):
    # speaker: narrator
    # leave: enemy
    # photo: eg_album_c281 # photo_caption: 背中で揺れるリュック
    アマルは深く頭を下げて、門の中へ入っていった。リュックが、背中で小さく揺れた。
- else:
    # speaker: narrator
    # leave: enemy
    # photo: eg_album_c281b # photo_caption: 背中で揺れるリュック
    アマルは深く頭を下げて、門の中へ入っていった。リュックが、背中で小さく揺れた。
}
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_islamic_cairo_battle_011
おばあさまの「分かってるよ」、すごく短かったね。……でも、たぶん全部入ってた
-> observe ->
-> END

// ───── 【差しこみ・訪問の後】ピラミッドの白い石（SCENE_PLAN 7章。読み1の後、ギザのフィナーレの前だけ。2026-12-07）。
// 問いの入口だけを置く。白い化粧石がどこへ行ったか（main I6・G5）は、ギザのフィナーレのサイードの問題の種明かしなので、ここでは答えない。
// 1356年・スルタン・ハサンの名・「運ばれたと伝えられる」も、ここでは言わない。
// 同じ訪問のクイズで、アマルの祖母が「あのモスクはピラミッドの石でできている、と聞いた」と言い、アマルは「そう書いた本は見たことがない」とだけ返す。ここはそれを受けて始める。
// 宝は、なくなったのではなく、形を変えて町のどこかにあるのかもしれない、という予告（推理クイズC の「金は窯になった」の種）。
// 事実：ピラミッドは、もとは白くなめらかな化粧石に覆われていた。出典は scenes/catalog.json（Wikipedia「Great Pyramid of Giza」）。
=== eg_cairo_islamic_casing ===
# scene
# at: scene eg_cairo_main_islamic_cairo_battle
# priority: +1
# when: flag eg_letter_read_1
# until: done eg_cairo_finale_battle
# background: eg_bg_cairo_islamic_cairo
# speaker: narrator
帰り道、二人はもう一度、スルタン・ハサン・モスクの高い壁の下を通った。
# speaker: narrator
日ざしの加減で、石の壁が、少しだけ白っぽく見えた。
# speaker: heroine
# voice: eg_cairo_islamic_casing_001
アマルさんのおばあちゃん、この壁はピラミッドの石でできてる、って聞いたんだよね
# speaker: narrator
{heroine_name}は、胸のバッグの舟に手を当てたまま、壁を見上げた。
# speaker: heroine
# term: eg_term_casing_stone
# voice: eg_cairo_islamic_casing_002
ねえ。ピラミッドって、昔は、白くてつるつるの石で、全部覆われてたんでしょ
# speaker: heroine
# emotion: serious
# voice: eg_cairo_islamic_casing_003
今は、段々のでこぼこ。……じゃあ、あの白い石は、どこへ行っちゃったんだろう
* [「どこだと思う？」 # option: her_guess]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_islamic_casing_004
    わたしに聞く？　……うーん。誰かのおうちの、台所の床、とか
    # speaker: heroine
    # voice: eg_cairo_islamic_casing_005
    毎朝、知らない人に踏まれてるピラミッド。……ちょっと、いいね
* [「ギザで、聞いてみよう」 # option: ask_at_giza]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_islamic_casing_006
    うん。答えは、ギザに取っておく。……先に調べたら、ずるい気がするし
* [「この壁だったりして」 # option: this_wall]
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_islamic_casing_007
    ……おばあちゃんと、同じこと言ってる
    # speaker: narrator
    # photo: eg_album_c283 # photo_caption: 伸ばしかけて、引っこめた手
    彼女は思わず、壁に一歩近づいた。それから、手を伸ばしかけて、引っこめた。
    # speaker: heroine
    # voice: eg_cairo_islamic_casing_008
    分からないのに、そうだったらいいなって思っちゃった。……だめだね、すぐ信じたくなる
-
# speaker: narrator
# photo: eg_album_c284 # photo_caption: 手のひらの舟
彼女はバッグから舟を出して、手のひらにのせた。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_islamic_casing_009
なくなったんじゃなくて、どこかで、別の物になってるのかも。……金も、そうだったりして
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_islamic_casing_010
……なんてね。言ってみただけ
-> END
