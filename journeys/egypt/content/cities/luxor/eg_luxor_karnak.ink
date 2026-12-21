INCLUDE modules.ink
-> DONE

// カルナック神殿の場所のファイル。観光案内（案内するのはハーゼム）。ここが何か・見たい三つ・コツ（朝6時から開く・広いのでしぼる）を先に言い、
// 歩く順に、スフィンクスの道 → 第1塔門 → ラムセス2世の巨像 → 大列柱室 → アメンの舟の浮き彫り → 女王のオベリスク → 女王の部屋 → 帰り道の聖なる池とスカラベ。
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

// 観光案内：ここが何か（神さまアメンの家。王たちが何百年もかけて建て足した）→ 見たい三つ → 羊の頭のスフィンクスの道 → 作りかけの第1塔門。
=== eg_luxor_karnak_guide ===
# background: eg_bg_luxor_karnak
# speaker: heroine
# term: eg_term_amun
ここがカルナック神殿。神さまアメンの家だよ。昔の王さまたちが、何百年もかけて、門や広間を次々に建て足していったんだって
# speaker: heroine
# emotion: teasing
広いから、全部は見ないで三つにしぼろう。大きな王さまの像と、石の柱の森と、名前を削られた女王さまの部屋
# speaker: eg_hazem
任せて。三つとも、名刺の裏に書いてある
# speaker: narrator
# term: eg_term_ram_sphinx
入口へ続く道の両側に、羊の頭のスフィンクスが、前足をそろえてずらりと並んでいた。
# speaker: heroine
# emotion: smile
みんな、お行儀よく前足をそろえてるね
# speaker: eg_hazem
羊は、アメンの聖なる動物なんだ。だから、アメンの家の前には羊が並んでる
# speaker: eg_hazem
この羊の列は、もとはナイルの船着き場から奥の門まで続いてた。今の大きな門を建てたときに、脇へ寄せられたんだ
# speaker: narrator
道の先に、大きな門が空をふさぐように立っていた。左右の塔の上のほうは、石の面がでこぼこのままだ。
# speaker: eg_hazem
# term: eg_term_pylon
これが第1塔門。実は作りかけなんだ。内側には、石を運び上げた泥れんがの坂の跡が、まだ残ってる
# speaker: heroine
# emotion: smile
作りかけだから、どうやって作ったかが見えるんだね
->->

// ───── 本筋の観光地「カルナック神殿」。案内するのはハーゼム（夜行の座席でガイドブックを読み、昨日までの名刺の裏に写してきた）。
// コツ：朝6時から開く。広いので、見る所をしぼって涼しいうちに。
// 見どころ（歩く順）：ラムセス2世の巨像（クイズ：のちの大神官パネジェムの名前）→ 柱の森の大列柱室（彼女が袖をつかむ）
// → アメンの舟の浮き彫り（クイズ：金は「神々の肉」）→ 女王のオベリスク → 女王の部屋（クイズ：削られなかった太陽の丸。名刺の裏の一行がまちがっていて、その場で正す）。
=== eg_luxor_main_karnak_battle ===
# scene
# title: 自称、ルクソール一
# on_done: count luxor_stories
# person: eg_hazem
# observe: luxor_karnak
# background: eg_bg_luxor_karnak
# speaker: narrator
朝の六時を少し過ぎたころ、カルナック神殿の券売所に着いた。日ざしは、もう強くなりはじめている。
# speaker: heroine
ここ、朝の六時から開いてるの。昼になると石が焼けて暑くなるから、涼しいうちに回ろう
# speaker: narrator
券売所の横で、見覚えのある青年が手を振っていた。ハーゼムだ。
# speaker: eg_hazem
# introduce: eg_hazem
おはよう！　ルクソールでも、案内はぼくに任せて
# speaker: narrator
差し出された名刺の、手書きの「カイロ一の」に線が引いてある。その上に、小さく「ルクソール一の」。
# speaker: heroine
# emotion: teasing
書き換えてある。……ハーゼムさん、カルナックは何回目？
# speaker: eg_hazem
今日が初めて。でも、ゆうべ夜行の座席でガイドブックを読んで、昨日までの名刺の裏に写してきた。準備は完ぺきだよ
-> eg_luxor_karnak_guide ->
-> observe ->
# background: eg_bg_luxor_karnak
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_colossus # exhibit_focus: 0.16 0.07 0.24 0.88
塔門をくぐった中庭の奥、二つ目の門の前に、見上げるほど大きな王の立像が立っていた。足もとに、ずっと小さな女の人の像が寄りそっている。
# speaker: eg_hazem
# term: eg_term_ramesses_ii
# term: eg_term_bentanat
# exhibit: eg_exhibit_luxor_karnak_colossus # exhibit_focus: 0.21 0.47 0.09 0.38
ラムセス2世の像。足もとにいるのは、娘のベントアナトだよ。小さいのは本当の背丈じゃなくて、王さまのほうが偉いからなんだ
# speaker: heroine
# emotion: teasing
じゃあ、名刺の「ルクソール一」も、本当の背丈じゃないんだ
# speaker: eg_hazem
……名刺は、背伸びして書くものなの。では、一つ目の問題

::: quiz eg_luxor_karnak_pinedjem_colossus
difficulty: easy
question: 第2塔門の前に立つ、ラムセス2世の巨像。今この像に彫られている名前は、誰のものでしょう？
answer: ラムセス2世の名前だけ。誰にも手をつけられなかった
answer: のちの時代の大神官パネジェムの名前。ほかの王の名前も入れられた
answer: 誰の名前もない。名前を囲んだ輪ごと、削り取られた
correct: 2
hint: ここの王たちは、前の人の物に、自分の名前を彫り直すことがよくありました。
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
書き換えたのを、また書き換えたんだ。ここでは、前の人の名前を自分の名前にするのが、当たり前だったんだね
# speaker: narrator
二つ目の門をくぐると、空が急にせまくなった。何人も手をつながないと囲めないほど太い石の柱が、林のように立っている。
# speaker: eg_hazem
大列柱室。柱は全部で百三十四本。昔は石の屋根がのっていて、中は薄暗かったんだ
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_capitals # exhibit_focus: 0.22 0.12 0.66 0.43
見上げると、まん中の通りの柱だけ、てっぺんが開いた花のように広がっていた。高い所の石の格子の窓から、光が斜めに差しこんでくる。
# speaker: eg_hazem
# exhibit: eg_exhibit_luxor_karnak_capitals
柱は、川辺に茂るパピルスの形。まん中の十二本は花が開いていて、まわりの柱はつぼみなんだ。上のほうには、三千年前の色が残ってる所もあるよ
# speaker: heroine
# emotion: smile
薄暗い中に、色を塗った柱がずっと並んで、上から光が差してたんだ。……見てみたかったな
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
# exhibit: eg_exhibit_luxor_karnak_ram_head
アメンの舟だよ。羊の頭が、アメンの舟の印。祭りの日には、神さまの像がこの舟のまん中の箱に乗って、神官たちに担がれて出かけたんだ
# speaker: eg_hazem
# term: eg_term_opet
行き先は、南のルクソール神殿。二つの神殿は、スフィンクスの並ぶ道でつながってたんだよ
# speaker: heroine
# reaction: heroine,surprised,question
箱の中の神さまの像って、何でできてたの？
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
# speaker: heroine
# emotion: surprised
こんなに小さいんだ。……金の神さまの像は、ほとんど残ってないんだって
# speaker: narrator
# term: eg_term_obelisk
奥へ進むと、柱の向こうに、先のとがった細い石の柱がそびえていた。根もとのまわりは、あとから積まれた石の壁に囲まれている。
# speaker: eg_hazem
# term: eg_term_hatshepsut
ハトシェプスト女王が建てたオベリスク。高さはおよそ三十メートルで、これ全部で一つの石なんだ。……でも、女王の名前がどうなったかは、次の部屋で分かる
# speaker: narrator
小さな部屋が並んでいた。壁の浮き彫りの王の姿のまわりに、削った跡が残っている。一度削った上から、別の王の姿に彫り直してあるのだ。
# speaker: eg_hazem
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
ハーゼムは名刺の裏の一行に線を引いて、その横に、今見たとおりのことを小さく書き直した。
# speaker: heroine
# emotion: teasing
あ、書き換えた
# speaker: eg_hazem
書き直したんだよ。人の名前を取るのが書き換え。自分のまちがいを直すのは、書き直し
# speaker: narrator
# term: eg_term_scarab
帰り道、神殿の南に、四角い大きな池があった。聖なる池だ。ほとりの台の上の大きな石のスカラベのまわりを、何人もの人が同じ向きにゆっくり歩いている。
# speaker: eg_hazem
神官たちは、神殿に入る前に、この池で体を清めたんだ。今は、あのスカラベのまわりを七回まわって、願いごとをするんだって
# speaker: heroine
# reaction: heroine,surprised,question
それも、昔からの習わし？
# speaker: eg_hazem
……名刺の裏によると、新しい習わし。でも、スカラベの像は本物で、三千年以上前の物だよ
# speaker: heroine
# emotion: teasing
じゃあ、古い像に、新しい願いごとをしてもいいよね
# speaker: narrator
彼女は指を折って数えながら、スカラベのまわりを歩きだした。何を願ったのかは、聞いても教えてくれなかった。
# speaker: narrator
神殿を出ると、日ざしはもう真上に近かった。ハーゼムが、今日の名刺を一枚、差し出した。
# speaker: eg_hazem
はい、今日の名刺。……案内は、これでおしまい
# speaker: heroine
# emotion: teasing
「ルクソール一の」のうしろ、ちょっと空いてるね
* [「（自称）も、書いておいたら？」 # option: copy_too]
    # rel: spark +1
    # speaker: eg_hazem
    ……ばあちゃんと同じことを言うんだね
    # speaker: narrator
    ハーゼムは笑って、「ルクソール一の」のうしろに、小さく「（自称）」と書き足した。
* [「本のまちがいを、その場で直したのがよかった」 # option: like_sun_disk]
    # rel: affection +1
    # speaker: heroine
    # emotion: happy
    うん。あそこ、いちばん案内人っぽかったよ
    # speaker: eg_hazem
    ……そういうのは、名刺に書けないんだよなあ
* [「今日の案内は、自称じゃなくて本当にルクソール一だったよ」 # option: not_self_claimed]
    # rel: trust +1
    # speaker: eg_hazem
    ほめられると、背伸びしなくてもよくなるみたいだ
-
{
- quiz_score >= 3:
    # speaker: eg_hazem
    三つとも知ってた客に案内するのは、ちょっと恥ずかしかったけどね
- quiz_score >= 2:
    # speaker: eg_hazem
    半分より多く知ってたね。……ルクソール一のお客さんだよ。これは、自称じゃなくて本当に
- else:
    # speaker: eg_hazem
    知らなかったのは、案内人のせい。今朝のぼくは、本を写してきただけだったから
}
# speaker: narrator
{heroine_name}は名刺を胸のバッグにしまって、もう一度、門のほうをふり返った。
# speaker: heroine
# emotion: smile
柱の森、もう一回見に来たいな。次は、夕方の光のときに
-> END
