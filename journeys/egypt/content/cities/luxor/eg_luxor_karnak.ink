INCLUDE modules.ink
-> DONE

// カルナック神殿の場所のファイル。観光案内と本筋「自称、ルクソール一」（案内するのはハーゼム）。
// 芯は「書き換え」。ハーゼムの名刺の「カイロ一の」は線で消して「ルクソール一の」に書き換えてあり、神殿では王たちが人の名前を自分の名前に彫り直してきた。
// 声とアルバムの写真の札は付けない。
// 囲む所（# exhibit_focus:）：柱の頭＝まん中の開いた花 0.22 0.12 0.66 0.43／巨像＝像の全体 0.16 0.07 0.24 0.88、娘 0.21 0.47 0.09 0.38、うしろの第2塔門 0.71 0 0.29 0.52。

::: exhibit eg_exhibit_luxor_karnak_capitals
name: 開いた花の柱の頭
place: カルナック神殿（大列柱室）
description: 大列柱室のまん中の通りに並ぶ、太い柱の頭（てっぺんの部分）です。パピルスの花が大きく開いた形をしています。この形の柱は、まん中の通りの12本だけで、高さはおよそ20メートルあります。
description: 柱の頭の上には、屋根を支えた石の梁がのっています。梁の向こうに見えるのが、まわりの低い柱です。
photo_note: 1851〜52年に、フェリックス・トゥナールが撮った写真です
image: eg_img_luxor_karnak_capitals
:::

::: exhibit eg_exhibit_luxor_karnak_gold_amun
name: 金のアメンの小像
place: メトロポリタン美術館（ニューヨーク）
description: 金でできた、アメン神の小さな立像です。高さ17.5センチ、重さは0.9キロ。紀元前945〜721年ごろ、第22王朝の物です。
description: 片手を胸に当てて曲がった刀を持ち、もう片方の手を下ろしています。冠のてっぺんは、欠けています。
description: 神の体は金でできている、と考えられていました。神殿の奥の厨子に納められた神の像は、金で作られたり、金で覆われたりしましたが、ほとんど残っていません。
photo_note: メトロポリタン美術館が公開している写真です
image: eg_img_luxor_karnak_gold_amun
:::

::: exhibit eg_exhibit_luxor_karnak_ram_head
name: 神の舟の、羊の頭
place: メトロポリタン美術館（ニューヨーク）
description: 神の舟の前と後ろの端（舳先と艫）に取りつけるために作られた、羊の頭です。青銅でできていて、表面には貴金属の箔が張ってありました。紀元前1080〜664年ごろの物です。
description: 羊は、アメン神の聖なる動物です。羊の頭がついた舟は、アメンの舟の印でした。
photo_note: メトロポリタン美術館が公開している写真です
image: eg_img_luxor_karnak_ram_head
:::

::: exhibit eg_exhibit_luxor_karnak_colossus
name: ラムセス2世と娘の巨像
place: カルナック神殿（第2塔門の前）
description: 第2塔門の前に立つ、王の大きな立像です。腕を胸の前で交差させて、王のしるしの杖とむちを握っています。
description: 王の足のあいだに立つ小さな像は、娘のベントアナトです。娘が小さいのは、本当の背丈ではなく、王と王女の身分のちがいを表しているからです。
description: 右に写っている崩れかけた壁が、第2塔門です。
image: eg_img_luxor_karnak_colossus
:::

::: exhibit eg_exhibit_luxor_karnak_pinedjem_colossus
name: パネジェムの巨像
place: カルナック神殿（第2塔門の前）
description: この像には、のちの第21王朝の大神官パネジェムが、自分の名前を彫りこみました。ラムセス6世の名前も入れられています。それで今は「パネジェムの巨像」とも呼ばれます。
description: ラムセス2世も、前の時代の王たちの像や浮き彫りを、たくさん自分の名前に彫り直した王でした。うしろの第2塔門の浮き彫りも、もとはホルエムヘブ王の物で、ラムセス1世が自分の名前に彫り直し、そのあと孫のラムセス2世が、もう一度彫り直しました。
image: eg_img_luxor_karnak_colossus
:::

::: observation luxor_karnak
name: カルナック神殿
description: ナイルの東岸にある、アメン神の大神殿。古代の名前はイペト・スウト（「いちばん選ばれた場所」）。奥には聖なる池がある。
image_asset: eg_img_luxor_karnak
clues: eg_obs_luxor_karnak_rams eg_obs_luxor_karnak_pylon eg_obs_luxor_karnak_axis
:::

::: clue eg_obs_luxor_karnak_rams
observation: luxor_karnak
kind: hotspot
title: 羊の頭のスフィンクス
description: 入口の両側に並ぶ羊の頭のスフィンクスは、もとは船着き場から第2塔門へ続く道に並んでいた。今の第1塔門を建てたときに、脇へ移された。
:::

::: clue eg_obs_luxor_karnak_pylon
observation: luxor_karnak
kind: hotspot
title: 未完成の塔門
description: 今の第1塔門は、第30王朝に建て始めたが、最後まで完成しなかった。幅113m、厚さ15m。内側に積まれた日干しれんがが、どうやって建てたかを知る手がかりになっている。
:::

::: clue eg_obs_luxor_karnak_axis
observation: luxor_karnak
kind: hotspot
title: 門の奥へ続く道
description: アメン大神殿の建物は、東西にのびる一本の軸に沿って並んでいる。けれどめずらしいことに、南北にのびる軸もある。
:::

// 観光案内。羊の頭のスフィンクスの道 → 作りかけの第1塔門。ハーゼムは歩きながら名刺を裏返して読み、彼女はそれに気づく。
=== eg_luxor_karnak_guide ===
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_ram_sphinx
羊の頭のスフィンクスの列のあいだを、ハーゼムが先に立って歩いた。歩きながら、手の中の名刺を一枚、くるりと裏返している。
# speaker: eg_hazem
# term: eg_term_amun
羊は、神さまアメンの聖なる動物なんだ。ここはアメンの家だから、門の前に羊が並んでる
# speaker: narrator
{heroine_name}が、こちらにだけ聞こえる声で言った。
# speaker: heroine
# emotion: teasing
……今、名刺の裏を見たよね
# speaker: narrator
道の先に、大きな門が空をふさぐように立っていた。左右の塔の上のほうは、石の面がでこぼこのままだ。
# speaker: eg_hazem
# term: eg_term_pylon
これが第1塔門。実は作りかけなんだ。内側には、石を運び上げた泥れんがの坂の跡が、まだ残ってる
# speaker: heroine
# emotion: smile
作りかけだから、どうやって作ったかが見えるんだね
# speaker: eg_hazem
……それ、ぼくの名刺の裏に書いてあることと同じだ
# speaker: heroine
# emotion: teasing
見せて
# speaker: eg_hazem
見せない
->->

// ───── 本筋「自称、ルクソール一」。ハーゼムが、名刺の裏に写したガイドブックを見ながら案内する。
// クイズ1：ラムセス2世の巨像に彫られた、のちの大神官パネジェムの名前／2：金は「神々の肉」／3：女王の名前の輪で、削られなかった太陽の丸。
// 名刺の裏の「アメンの字だけ残した」は石とちがい、ハーゼムは裏を書き直す。終わりに、祖母ナビーラの字の最初の名刺「カイロ一の（自称）」が出てくる。
=== eg_luxor_main_karnak_battle ===
# scene
# title: 自称、ルクソール一
# on_done: count luxor_stories
# person: eg_hazem
# observe: luxor_karnak
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_ram_sphinx
カルナック神殿の入口へ続く道の両側に、羊の頭のスフィンクスが、行儀よく前足をそろえて並んでいた。
# speaker: narrator
その列のまん中あたり、スフィンクスとスフィンクスのあいだの台に、人間が一人、同じ向きで座っていた。
# speaker: heroine
# reaction: heroine,surprised,question
……スフィンクスの中に、一人だけ人がまじってる
# speaker: narrator
腕を組んで、目を閉じている。膝の上には、輪ゴムでくくった名刺の束。ハーゼムだ。
# speaker: eg_hazem
……あ、来た？　カルナックには、誰でも一度は来るからね。ここで待ってれば会えると思って
# speaker: narrator
ハーゼムは台から下りて、胸のポケットから名刺を一枚出した。
# speaker: eg_hazem
# introduce: eg_hazem
今日の名刺だよ。……今は見せるだけ。渡すのは、案内が終わってからね
# speaker: narrator
印刷した「ハーゼム観光　代表」の上に、手書きの「カイロ一の」。そこに線が一本引いてあって、上に小さく「ルクソール一の」と書いてある。
# speaker: heroine
# emotion: teasing
「カイロ一」の上から、書き換えてある
# speaker: eg_hazem
書き換えはね、この神殿の伝統なんだよ。今日は、それをたっぷり見せてあげる
# speaker: heroine
その束は？
# speaker: eg_hazem
昨日までの名刺。裏に、ガイドブックを写してきたんだ。夜行の座席で、一晩じゅう。……さあ、行こう
-> eg_luxor_karnak_guide ->
-> observe ->
# background: eg_bg_luxor_karnak
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_colossus # exhibit_focus: 0.16 0.07 0.24 0.88
中庭の奥の二つ目の門の前に、見上げるほど大きな王の立像が立っていた。足もとに、ずっと小さな女の人の像が寄りそっている。
# speaker: eg_hazem
# term: eg_term_ramesses_ii
# term: eg_term_bentanat
# exhibit: eg_exhibit_luxor_karnak_colossus # exhibit_focus: 0.21 0.47 0.09 0.38
ラムセス2世の像。足もとにいるのは、娘のベントアナトだよ。王のほうが偉いから大きく、娘は小さく彫るんだ
# speaker: heroine
# emotion: teasing
じゃあ、名刺の「ルクソール一」も、本当の背丈じゃないんだ
# speaker: eg_hazem
……名刺っていうのは、背伸びして書くものなの。では、一つ目の問題

::: quiz eg_luxor_karnak_pinedjem_colossus
difficulty: easy
question: 第2塔門の前に立つ、ラムセス2世の巨像。今この像に彫られている名前は、誰のものでしょう？
answer: ラムセス2世の名前だけ。誰にも手をつけられなかった
answer: のちの時代の大神官パネジェムの名前。ほかの王の名前も入れられた
answer: 誰の名前もない。名前を囲んだ輪ごと、削り取られた
correct: 2
hint: 書き換えはこの神殿の伝統だ、とハーゼムは言っていた。
right: この像には、のちの第21王朝の大神官パネジェムが、自分の名前を彫りこみました。ラムセス6世の名前も入れられ、今は「パネジェムの巨像」とも呼ばれます。
wrong: この像には、のちの大神官パネジェムの名前が彫りこまれ、ラムセス6世の名前も入れられています。今は「パネジェムの巨像」とも呼ばれます。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    # term: eg_term_pinedjem
    # exhibit: eg_exhibit_luxor_karnak_pinedjem_colossus
    パネジェムさんでしょ。あとの時代の人が、自分の名前を彫ったんだよね
    # speaker: eg_hazem
    # reaction: enemy,surprised
    知ってたの？　ぼくは、ゆうべ列車の中で知ったのに
- else:
    # speaker: eg_hazem
    # term: eg_term_pinedjem
    # exhibit: eg_exhibit_luxor_karnak_pinedjem_colossus
    パネジェムだよ。ずっとあとの時代の、アメンの大神官。王さまの像に、自分の名前を彫ったんだ
}
# speaker: eg_hazem
# term: eg_term_horemheb
# term: eg_term_ramesses1
# exhibit: eg_exhibit_luxor_karnak_pinedjem_colossus # exhibit_focus: 0.71 0 0.29 0.52
うしろの門の浮き彫りも見て。もとはホルエムヘブ王の物を、次のラムセス1世が自分の名前に彫り直して、孫のラムセス2世が、もう一回彫り直したんだ
# speaker: heroine
# emotion: surprised
書き換えたのを、また書き換えたんだ。……ハーゼムさんの名刺みたい
# speaker: eg_hazem
ぼくは自分の名刺を書き換えてるだけ。人の名前は取らないよ。……そこは、ちゃんと言っておくからね
# speaker: narrator
二つ目の門をくぐると、空が急にせまくなった。何人も手をつながないと囲めないほど太い石の柱が、林のように立っている。
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_capitals # exhibit_focus: 0.22 0.12 0.66 0.43
見上げると、柱のてっぺんが、開いた花のように広がっていた。高い所の石の格子の窓から、光が斜めに差しこんでくる。
# speaker: heroine
# emotion: surprised
…………石の森みたい
# speaker: narrator
{heroine_name}は上を見たまま歩きだして、柱の根もとの石につま先を引っかけた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わっ
# speaker: narrator
彼女はとっさに、こちらの袖をつかんだ。つかんだまま、まだ上を見ている。
# speaker: heroine
ごめん。……でも、上から目が離せなくて
* [「上を見てていいよ。足もとは、こっちで見てるから」 # option: watch_feet]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        うん。……でも、大丈夫。足もとは、ちゃんと自分で見るね
    - else:
        # speaker: heroine
        # emotion: happy
        じゃあ、このまま歩くね。……こうしてれば、迷子にならない
    }
* [袖をつかんでいる彼女の手を外して、その手を握る # option: take_hand]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        ……ここ、人が多いから
    - else:
        # speaker: narrator
        彼女は一瞬こちらを見てから、また上を見た。手は、つないだままだった。
    }
* [「石の森で、迷子にならないでね」と笑う # option: swamp_joke]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        ……笑いごとじゃないよ。本当に転ぶところだったんだから
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        迷子になったら、ちゃんと探しに来てね。……ふふ。今、うまいこと言ったって顔してるでしょ
    }
-
# speaker: narrator
ハーゼムは少し先の柱の陰で、名刺の裏を読むふりをして、こちらを見ないようにしていた。
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_ram_head
広間の壁に、神官たちが肩にかついで運ぶ舟が彫ってあった。舟の前と後ろの両端に、羊の頭がついている。
# speaker: eg_hazem
アメンの舟だよ。祭りの日には、神さまの像がこの舟のまん中の箱に乗って、町へ出かけたんだ
# speaker: heroine
# reaction: heroine,surprised,question
その像って、何でできてたの？
# speaker: eg_hazem
じゃあ、二つ目の問題

::: quiz eg_luxor_karnak_gold_flesh
difficulty: medium
question: 祭りの日、神の像は、舟の形をした輿のまん中の厨子に納められて運ばれました。神の像は、金で作られたり、金で覆われたりしました。なぜ金だったのでしょう？
answer: 金は「神々の肉」と呼ばれ、神の体は金でできていると考えられたから
answer: 金はさびないので、神官が毎朝磨く手間が省けたから
answer: 金は重いので、行列の途中で舟から落ちなかったから
correct: 1
hint: 神さまの体を作るとしたら、何で作るでしょう。
right: 古代エジプトでは、金は「神々の肉」とも呼ばれ、神の体は金でできていると考えられました。だから神の像は、金で作られたり、覆われたりしました。金の神像は、ほとんど残っていません。
wrong: 金は「神々の肉」とも呼ばれ、神の体は金でできていると考えられていました。だから神の像は、金で作られたり、覆われたりしました。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    神さまの体は、金でできてる。……だから、像も金なんだね
- else:
    # speaker: eg_hazem
    金は「神々の肉」なんだ。神さまの体は金でできてるって、昔の人は考えたんだよ
}
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_gold_amun
ハーゼムが、携帯の写真を見せてくれた。ニューヨークの美術館にある、片手で持てるほどの金のアメンの像だ。
# speaker: narrator
それから、ハーゼムの目が、{heroine_name}の胸のバッグへすっと動いた。中には、彼女がカイロの露店で買った舟が入っている。
# speaker: eg_hazem
……舟のまん中に、金。その舟の腹にも、金が入ってたりして。ちょっとだけ、開けてみない？
# speaker: heroine
# emotion: teasing
開けません。……今の顔、ルクソール一の案内人の顔じゃなかったよ
# speaker: eg_hazem
案内人にだって、借金はあるんだよ
# speaker: narrator
奥へ進むと、小さな部屋が並んでいた。壁の浮き彫りの王の姿のまわりに、削った跡が残っている。一度削った上から、別の王の姿に彫り直してあるのだ。
# speaker: eg_hazem
# term: eg_term_hatshepsut
# term: eg_term_thutmose2
ここはハトシェプスト女王の部屋。女王の姿と名前は、あとから削られて、トトメス2世に彫り直されたんだ
# speaker: eg_hazem
# term: eg_term_cartouche
# local_word: eg_cairo_word_amun
名前を囲んだ輪の中も削られた。でも、神さまの名前の「アメン」の字だけは、怖くて削れなかったんだ。……と、名刺の裏に書いてある
# speaker: eg_hazem
じゃあ、三つ目の問題

::: quiz eg_luxor_karnak_sun_disk
difficulty: hard
question: ハトシェプスト女王の名前の輪は、のちにトトメス2世の名前に彫り直されました。そのとき、女王の名前の中で、ただ一つ、一度も削られずに残ったものは何でしょう？
answer: 神の名「アメン」の字
answer: 太陽の丸（太陽の神ラーを書く字）
answer: 女王を表す、女の人の姿の字
correct: 2
hint: トトメス2世の名前にも女王の名前にも入っている字は、どれでしょう。
right: 一度も削られなかったのは、女王の名前の太陽の丸でした。太陽の神ラーを書く字です。アメンの字は削られて、今はうっすらと跡が見えるだけです。
wrong: 削られずに残ったのは、太陽の丸（ラーを書く字）でした。アメンの字は削られて、跡だけが見えます。
:::

# background: eg_bg_luxor_karnak
# speaker: narrator
# local_word: eg_luxor_word_ra
三人で名前の輪に顔を近づけた。アメンの字は削られて、跡がうっすら見えるだけ。削った跡がないのは、丸い字が一つだけだった。
# speaker: eg_hazem
……本が、まちがってた
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    わたし、丸のほうを選んだの。……ごめんね、名刺の裏を信じなくて
    # speaker: eg_hazem
    信じなくて、正解だったよ
- else:
    # speaker: eg_hazem
    ぼくの名刺の裏を信じてくれたなら……ごめん
}
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_ra
ねえ。トトメス2世の名前にも、ラーの丸い字って入ってる？
# speaker: eg_hazem
アア・ケペル・エン・ラー……。入ってる。いちばん最後に「ラー」が
# speaker: heroine
# reaction: heroine,happy,sparkle
じゃあ、丸い字は削らなくても、そのまま使えたんだ。怖くて残したんじゃなくて、使い回しただけなのかも。……かも、だけどね
# speaker: narrator
ハーゼムは壁にもたれて、名刺の裏の一行に線を引き、その上に小さく書き足した。
# speaker: heroine
# emotion: teasing
あ、書き換えた
# speaker: eg_hazem
書き直したんだよ。書き換えは、人の名前を取ること。書き直しは、自分のまちがいを直すこと。……って、今、思いついた
# speaker: heroine
# reaction: heroine,teasing,music
ルクソール一の案内人の、名言だ
# speaker: narrator
部屋を出たとき、名刺の束の輪ゴムが、ぱちんと切れた。名刺が足もとに散らばる。
# speaker: narrator
三人でしゃがんで拾い集めた。どの名刺の表にも、手書きの「一」がある。「ギザ一の」「ナイル一の」「エジプト一の」。
# speaker: narrator
こちらの靴のそばに、一枚だけ、黄ばんだ名刺が残っていた。手書きの字が、ハーゼムの字より太くて、勢いがある。
# speaker: narrator
# letter: note
カイロ一の（自称）
# speaker: eg_hazem
……ばあちゃんの字だ
# speaker: eg_hazem
最初の名刺に、ばあちゃんが書いたんだ。ぼくが（自称）を取って刷ったら、赤ペンで直された。それからは毎朝、ばあちゃんの字をまねて、「カイロ一の」だけ手で書いてる
# speaker: heroine
# reaction: heroine,happy,music
ふふっ。……（自称）だけは、写さなかったんだ
* [「（自称）も、写せばよかったのに」 # option: copy_too]
    # rel: spark +1
    # speaker: eg_hazem
    ……ばあちゃんと同じことを言うんだね
    # speaker: narrator
    ハーゼムは笑って、今日の名刺の「ルクソール一の」のうしろに、小さく「（自称）」と書き足した。
* [「女王さまの名前の丸みたいに、（自称）を残して使えばいい」 # option: like_sun_disk]
    # rel: affection +1
    # speaker: heroine
    # emotion: happy
    ……それ、いいね
    # speaker: narrator
    ハーゼムは少し考えて、今日の名刺に小さく「（自称）」と書き足した。そこだけは、祖母の字によく似ていた。
* [「今日の案内は、自称じゃなくて本当にルクソール一だったよ」 # option: not_self_claimed]
    # rel: trust +1
    # speaker: narrator
    ハーゼムは少し黙ってから、今日の名刺に小さく「（自称）」と書き足した。
    # speaker: eg_hazem
    ほめられると、背伸びしなくてもよくなるみたいだ
-
# speaker: eg_hazem
はい、今日の名刺。……案内は、これでおしまい
{
- quiz_score >= 3:
    # speaker: eg_hazem
    三つとも知ってた客に、（自称）の名刺を渡すのは、ちょっと恥ずかしいけど
- quiz_score >= 2:
    # speaker: eg_hazem
    半分より多く知ってたね。……ルクソール一のお客さんだよ。これは、自称じゃなくて本当に
- else:
    # speaker: eg_hazem
    知らなかったのは、案内人のせい。今朝のぼくは、本を写してきただけだったから
}
# speaker: narrator
{heroine_name}は名刺を裏返した。裏は、まっ白だった。
# speaker: eg_hazem
今日の名刺の裏には、まだ何も書いてないんだ。……裏は、好きに使って
# speaker: narrator
彼女はその名刺を、胸のバッグの舟のとなりにしまった。
# speaker: heroine
# emotion: smile
わたしなら、名刺に何て書くんだろう。「何々一の」って書けるもの、まだないや
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……（自称）でいいから、一つ、書いてみたいな。何がいいと思う？　……やっぱり、言わなくていい
- else:
    # speaker: heroine
    # emotion: teasing
    白いままのほうが、これから何でも書けるか
}
-> END
