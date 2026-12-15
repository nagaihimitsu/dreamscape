INCLUDE modules.ink
-> DONE

// カルナック神殿の場所のファイル（2026-12-14 に一から書き直した。前の版「ルクソール一の案内人」の筋・声・写真・ミニゲームには合わせていない）。
// 本筋の題「自称、ルクソール一」。クイズは5問。案内するのはハーゼム。夜行の座席で一晩じゅうガイドブックを読み、昨日までの名刺の裏に写してきた。
// 主題は「上から書く」。人の名前を自分の名前にする（書き換え）、名前を消す（削る）、自分のまちがいを直す（書き直し）。
//   第2塔門の前の巨像：ラムセス2世の像に、のちの大神官パネジェムの名前。うしろの門の浮き彫りも、ホルエムヘブ → ラムセス1世 → ラムセス2世と彫り直された。
//   大列柱室：134本。まん中の12本は開いた花、まわりの122本はつぼみ。世界の始まりの丘のふちの沼に茂るパピルス。屋根があったころは昼でも薄暗い。
//     セティ1世が自分の名前を入れて名づけ、神の舟の「休み所」と書いた広間を、息子のラムセス2世が自分の名前に彫り直した。
//   神の舟の浮き彫り：舳先と艫の羊の頭はアメンの舟の印。まん中の厨子に金の神像。金は「神々の肉」。
//   女王のオベリスク：台座の文「わたしの名が、この神殿に、いつまでも残るように」。先に張った金銀を、麦の袋のように升で量った。足もとは、あとの門の石に包まれた。
//   女王の部屋：女王の姿は削られ、名前はトトメス2世の名前に彫り直された。太陽の丸だけ、一度も削られなかった（アメンの字は削られた跡）。
//     ハーゼムの名刺の裏（ガイドブックの写し）は「アメンだけ怖くて残した」と書いていて、石とちがう。ハーゼムは、裏の一行を書き直す。
//     丸が残ったわけ（どちらの名前にもラーの丸が入るので、使えた）は、彼女の「かも」の思いつきとして言う。出典は言わない。
//   聖なる池のスカラベ：この虫の字は「ケペル」、「なる」「生まれる」。
// 本筋とのつながり：
//   - ハーゼムの鞄には、上り6が古い布にくるんで隠してある（北行きのホームの推理クイズBで分かる）。ここでは、名刺の束を押しこむとき、布で包んだ手のひらほどの物が見えるだけ。彼女は「今は聞かない」。
//   - 金の話（舟のまん中の金、升で量った金）で、ハーゼムの手が鞄の紐へ行く。彼女は探偵ごっこのように、こちらにだけ小声で言う。
//   - 祖母ナビーラの字の、最初の名刺「カイロ一の（自称）」。ハーゼムは毎朝「カイロ一の」を祖母の字をまねて書き、「（自称）」だけは写さなかった。
// 選択は2回：大列柱室で、上ばかり見て転びかけた彼女が袖をつかむ（噛み合い）。終わりに、祖母の名刺のことをハーゼムに何と言うか（3択、正誤なし）。
// ミニゲーム karnak_seven（七回を数える）は、この版では使わない。フラグ eg_luxor_scarab_eight も消した（北行きの窓口のラシードの一言と、気球の一言を直した）。
// 声とアルバムの写真の札は付けない。
// 展示は4つ（1851〜52年のトゥナールの写真2枚、メトロポリタン美術館の金のアメン像と、神の舟の羊の頭）。
// 囲む所（# exhibit_focus:）：柱の頭＝まん中の開いた花 0.22 0.12 0.66 0.43、左の開いた花 0.06 0.33 0.33 0.21／窓＝格子の窓 0.62 0.18 0.17 0.13、名前の輪の列 0.02 0.37 0.3 0.12、つぼみの柱の頭 0.02 0 0.33 0.25。

::: exhibit eg_exhibit_luxor_karnak_capitals
name: 開いた花の柱の頭
place: カルナック神殿（大列柱室）
description: 大列柱室のまん中の通りに並ぶ、太い柱の頭です。パピルスの花が、大きく開いた形をしています。この形の柱は、まん中の通りの12本だけ。高さはおよそ20メートルあります。
description: 柱の頭の上には、屋根を支えた石の梁がのっています。梁の向こうに見えるのが、まわりの低い柱です。
photo_note: 1851〜52年に、フェリックス・トゥナールが撮った写真です
image: eg_img_luxor_karnak_capitals
:::

::: exhibit eg_exhibit_luxor_karnak_window
name: 石の格子の窓
place: カルナック神殿（大列柱室）
description: 大列柱室の、高い所に残る窓です。石を格子に刻んであります。屋根が残っていたころ、広間に入る光は、ほとんどこの窓からだけでした。
description: 手前の柱は、まわりに並ぶ122本の低い柱の一本で、頭がつぼみの形をしています。柱の胴には、名前の輪や神々の姿が、上から下まで彫られています。
photo_note: 1851〜52年に、フェリックス・トゥナールが撮った写真です
image: eg_img_luxor_karnak_window
:::

::: exhibit eg_exhibit_luxor_karnak_gold_amun
name: 金のアメンの小像
place: メトロポリタン美術館（ニューヨーク）
description: 金でできた、アメン神の小さな立像です。高さ17.5センチ、重さは0.9キロ。紀元前945〜721年ごろ、第22王朝の物です。
description: 片手を胸に当てて曲がった刀を持ち、もう片方の手を下ろしています。冠のてっぺんは、欠けています。
description: 神の体は金でできている、と考えられていました。神殿の奥の厨子に収まった神の像は、金で作られたり、金で覆われたりしましたが、ほとんど残っていません。
photo_note: メトロポリタン美術館が公開している写真です
image: eg_img_luxor_karnak_gold_amun
:::

::: exhibit eg_exhibit_luxor_karnak_ram_head
name: 神の舟の、羊の頭
place: メトロポリタン美術館（ニューヨーク）
description: 神の舟の舳先や艫に取りつけるために作られた、羊の頭です。青銅で、表面には貴金属の箔が張ってありました。紀元前1080〜664年ごろの物です。
description: 羊は、アメン神の聖なる動物です。羊の頭のついた舟は、アメンの舟の印でした。
photo_note: メトロポリタン美術館が公開している写真です
image: eg_img_luxor_karnak_ram_head
:::

::: observation luxor_karnak
name: カルナック神殿
description: ナイルの東岸の、アメン神の大神殿。古代の名はイペト・スウト（いちばん選ばれた場所）。奥に聖なる池がある。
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
description: 今の第1塔門は第30王朝に建て始めたが、最後まで完成しなかった。幅113m、厚さ15m。内側に積まれた日干しれんがが、どう建てたかの手がかりになっている。
:::

::: clue eg_obs_luxor_karnak_axis
observation: luxor_karnak
kind: hotspot
title: 門の奥へ続く道
description: アメン大神殿は、東西の軸に沿って建つ。けれど例外的に、南北の軸も持っている。
:::

// 観光案内。羊の頭のスフィンクスの道 → 第1塔門（作りかけ）→ 第1中庭のタハルカの柱。
// ハーゼムは、歩きながら名刺を一枚ずつ裏返して読む。彼女はそれに気づいて、こちらにだけ言う。
=== eg_luxor_karnak_guide ===
# background: eg_bg_luxor_karnak
# speaker: narrator
羊の頭の列のあいだを、ハーゼムが先に立って歩いた。歩きながら、手の中の名刺を一枚、くるりと裏返す。
# speaker: eg_hazem
羊は、アメンの聖なる動物。だから、アメンの家の前には、羊の頭のスフィンクスが並ぶ
# speaker: narrator
{heroine_name}が、こちらにだけ聞こえる声で言った。
# speaker: heroine
# emotion: teasing
……今、裏を見た
# speaker: narrator
道の先に、大きな門が、空をふさぐように立っていた。左右の塔の上のほうは、石の面がでこぼこのままだ。
# speaker: eg_hazem
第1塔門。……作りかけ
# speaker: heroine
# emotion: surprised
作りかけ？　こんなに大きいのに
# speaker: eg_hazem
最後まで、仕上がらなかったんだ。中に入って振り返ると、石を運び上げた泥れんがの坂の跡が、まだ残ってる
# speaker: heroine
# emotion: smile
作りかけだから、作り方が見えるんだ
# speaker: eg_hazem
……それ、ぼくの名刺の裏に書いてあることと、同じだ
# speaker: heroine
# emotion: teasing
見せて
# speaker: eg_hazem
見せない
# speaker: narrator
門をくぐると、広い中庭に出た。まん中に、太い柱が一本だけ、ぽつんと立っている。てっぺんは、開いた花の形をしていた。
# speaker: narrator
ハーゼムが、また一枚、裏返した。
# speaker: eg_hazem
十本あったうちの、一本。ヌビアから来た王さま、タハルカが建てた柱だ。残りの九本は、倒れた
# speaker: heroine
一本だけ……
# speaker: heroine
# emotion: smile
でも、一本あれば、十本あったって分かるんだね
# speaker: eg_hazem
十本あった、って書いてある本があれば、だけどね
->->

// ───── 本筋。
// クイズ1：パネジェムの巨像／2：パピルスの林／3：金は神々の肉／4：金銀を升で量った／5：削られなかった太陽の丸。
// 名刺は、案内が終わってから渡す（「渡すのは、案内のあと」）。最後に渡す今日の名刺の裏は白い。
=== eg_luxor_main_karnak_battle ===
# scene
# title: 自称、ルクソール一
# on_done: count luxor_stories
# person: eg_hazem
# observe: luxor_karnak
# background: eg_bg_luxor_karnak
# speaker: narrator
カルナックの入口の前は、観光の人でいっぱいだった。
# speaker: narrator
# term: eg_term_ram_sphinx
門までの道の両側に、羊の頭のスフィンクスが並んでいる。どれも道のほうを向いて、行儀よく前足をそろえている。
# speaker: narrator
その列の、まん中あたり。スフィンクスとスフィンクスのあいだの台に、人間が一人、同じ向きで座っていた。
# speaker: heroine
# reaction: heroine,surprised,question
……一頭だけ、人がまじってる
# speaker: narrator
人間は、腕を組んで、目を閉じていた。膝の上に、輪ゴムでくくった紙の束がのっている。
# speaker: heroine
ハーゼムさん？
// ルクソールの宿で初めて眠る前（初めて着いた日）だけ「着いたばかり」。
{ cond("not seen eg_luxor_hotel_first_morning"):
    # speaker: eg_hazem
    ……着いた？　着いてる。うん。九時間半、座ったまま来て、座ったまま寝た
    # speaker: eg_hazem
    ……まだ、座ってる
- else:
    # speaker: eg_hazem
    ……来た！　毎朝、ここで待ってたんだ。カルナックには、誰でも一度は来るから
}
# speaker: narrator
ハーゼムは台から下りて、膝をのばした。それから、胸のポケットから一枚、名刺を出した。
# speaker: eg_hazem
# introduce: eg_hazem
今日の名刺だ。……見せるだけ。渡すのは、案内が終わってから
# speaker: narrator
印刷の「ハーゼム観光　代表」。その上の、手書きの「カイロ一の」に、線が一本、まっすぐ引いてある。
# speaker: narrator
線の上に、小さく「ルクソール一の」。
# speaker: heroine
# emotion: teasing
上から、書いてある
# speaker: eg_hazem
書き換えはね、この神殿の伝統なんだ。今日、たっぷり見せてあげる
# speaker: heroine
その束は？
# speaker: eg_hazem
昨日までの名刺。……捨てられないんだ。紙は、高いから
# speaker: narrator
束のいちばん上の一枚の、裏が見えた。細かい字が、すきまなく並んでいる。
# speaker: heroine
# reaction: heroine,surprised,question
裏に、何か書いてある
# speaker: eg_hazem
列車の中で、ちょっとね。……さあ、行こう。ルクソール一の案内の、はじまりだ
-> eg_luxor_karnak_guide ->
-> observe ->
# background: eg_bg_luxor_karnak
# speaker: narrator
中庭の奥に、二つ目の門があった。その前に、見上げるほど大きな王の立像が、一体だけ立っている。
# speaker: narrator
腕を胸の前で組んで、杖と殻竿を握っている。その足もとに、ずっと小さな女の人の像が、寄りそうように立っていた。
# speaker: narrator
ハーゼムが、名刺を裏返した。
# speaker: eg_hazem
# term: eg_term_ramesses_ii
ラムセス2世と、娘のベントアナト
# speaker: heroine
娘さん、ずいぶん小さい
# speaker: eg_hazem
本当の背丈じゃないよ。王のほうが偉いから、大きく彫る。娘は、小さく彫る
# speaker: heroine
# emotion: teasing
じゃあ、名刺の「一」も、本当の背丈じゃないんだ
# speaker: eg_hazem
……名刺は、背伸びして書くものなの
# speaker: eg_hazem
では、一つ目の問題。ルクソール一の案内人の、問題だよ

::: quiz eg_luxor_karnak_pinedjem_colossus
difficulty: easy
question: 第2塔門の前の巨像は、ラムセス2世と、足もとに立つ娘のベントアナトを彫ったものです。では今、この像に彫られている名前は、誰のものでしょう？
answer: ラムセス2世の名前だけ。誰にも手を出されなかった
answer: のちの時代の大神官パネジェムの名前。ほかの王の名前も入れられた
answer: 誰の名前もない。名前の輪ごと、削り取られた
correct: 2
hint: 書き換えはこの神殿の伝統だ、とハーゼムは言っていた。
right: この像には、のちの第21王朝の大神官パネジェムが、自分の名前を彫りこみました。ラムセス6世の名前も入れられています。それで今は「パネジェムの巨像」とも呼ばれます。うしろの第2塔門の浮き彫りも、もとはホルエムヘブ王の物で、ラムセス1世が自分の名前に彫り直し、そのあと孫のラムセス2世が、もう一度彫り直しました。ラムセス2世は、ほかの王の像や浮き彫りを自分の名前に彫り直すことの多い王でした。その王の像が、あとから別の人の名前にされたのです。
wrong: この像には、のちの大神官パネジェムの名前が彫りこまれ、ラムセス6世の名前も入れられています。今は「パネジェムの巨像」とも呼ばれます。ラムセス2世自身も、ほかの王の像や浮き彫りを、たくさん自分の名前に彫り直した王でした。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    パネジェムさん。……あとから来た人が、自分の名前を彫ったんだよね
    # speaker: eg_hazem
    # reaction: enemy,surprised
    知ってたの？　ぼくは、ゆうべ、列車の中で知った
- else:
    # speaker: eg_hazem
    パネジェム。ずっとあとの時代の、アメンの大神官。ラムセス2世の像に、自分の名前を彫った
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    王さまの像に、勝手に？
    # speaker: eg_hazem
    勝手に。……でも、ラムセス2世も、人のことは言えないんだ
}
# speaker: narrator
ハーゼムは、像のうしろの門を指さした。崩れかけた壁に、人と神々の浮き彫りが残っている。
# speaker: eg_hazem
あの門の壁。最初は、ホルエムヘブ王の浮き彫り。次のラムセス1世が、自分の名前に彫り直した
# speaker: eg_hazem
そのあと、孫のラムセス2世が、もう一回、自分の名前に
# speaker: heroine
# emotion: surprised
書き換えの、書き換え
# speaker: eg_hazem
書き換えの名人の門の前で、名人の像が、書き換えられた
# speaker: heroine
# reaction: heroine,teasing,music
ハーゼムさんの名刺みたい
# speaker: eg_hazem
ぼくのは、ぼくが、ぼくのを書き換えてるだけ。人のは取らない。……そこは、ちゃんと言っておく
# speaker: narrator
二つ目の門をくぐったとたん、空が、せまくなった。
# speaker: narrator
柱。柱。柱。どっちを向いても、太い石の柱が、林みたいに立っている。一本一本が、何人も手をつながないと囲めないほど太い。
# speaker: narrator
{heroine_name}が、立ち止まった。口が少し開いたまま、閉じない。
# speaker: narrator
ハーゼムも、立ち止まった。名刺を裏返すのを、忘れている。
# speaker: heroine
# emotion: surprised
…………森だ
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_capitals # exhibit_focus: 0.22 0.12 0.66 0.43
見上げると、まん中の通りの柱だけが、ひときわ高い。てっぺんが、開いた花のように広がっている。
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_window # exhibit_focus: 0.02 0 0.33 0.25
まわりの柱は少し低くて、てっぺんが、すぼまったつぼみの形だった。
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_window # exhibit_focus: 0.62 0.18 0.17 0.13
高い所に、石を格子に刻んだ大きな窓が残っていた。光は、そこから斜めに落ちてくる。
# speaker: narrator
しばらくして、ハーゼムが、思い出したように名刺を裏返した。
# speaker: eg_hazem
……柱は、百三十四本。まん中の十二本が、開いた花。まわりの百二十二本が、つぼみ
# speaker: heroine
数えたの？
# speaker: eg_hazem
本が数えた。ぼくは、写した
# speaker: eg_hazem
二つ目の問題。この柱の林は、何を写したものか

::: quiz eg_luxor_karnak_papyrus_thicket
difficulty: medium
question: 大列柱室の134本の柱は、パピルスの形をしています。まん中の12本は開いた花、まわりの122本はつぼみです。この柱の林は、何を写したものと考えられているでしょう？
answer: 世界が始まったとき、水の中から現れた丘の、まわりの沼に茂るパピルス
answer: 刈り入れの前の、ナイルの岸の麦畑
answer: 王の軍隊が、行進のときに立てて並べた旗ざお
correct: 1
hint: 神殿は、神さまの家であると同時に、ある「始まりの時」の場所を写したもの。
right: エジプトの神殿は、世界が始まったときの姿を写したものと考えられています。何もない水の中から、最初の丘が現れました。奥の至聖所がその丘で、列柱室は、丘のふちの沼に茂るパピルスの林です。奥へ進むほど床は高く、天井は低く、暗くなっていきます。屋根が残っていたころは、昼でも薄暗く、光は高い所の格子の窓から入るだけでした。今、明るいのは、天井の石がほとんど落ちたからです。
wrong: この柱の林は、世界の始まりの丘のまわりの沼に茂る、パピルスの林を写したものと考えられています。奥の至聖所が、その丘です。屋根があったころは、昼でも薄暗く、光は格子の窓からだけ入りました。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    # emotion: serious
    沼の中を、歩いてるんだね。世界の、いちばん最初の
- else:
    # speaker: eg_hazem
    沼だよ。世界のいちばん最初の、丘のまわりの沼。この柱は、そこに生えたパピルス
    # speaker: heroine
    # emotion: surprised
    沼……。じゃあ、わたしたち、今、沼の中を歩いてるんだ
}
# speaker: eg_hazem
ここを建てたセティ1世は、この広間を「休み所」と書いた。祭りの日にアメンが舟に乗って出かけるとき、ここで一休みする
# speaker: heroine
# reaction: heroine,surprised,question
家を出てすぐ、一休み？
# speaker: eg_hazem
神さまは、急がない。……ぼくも、急がない主義
# speaker: heroine
# emotion: teasing
夜行の座席で、急いで追いかけてきたのに
# speaker: narrator
{heroine_name}は、上を見たまま歩きだした。柱の頭を、一本ずつ目でたどっている。
# speaker: narrator
柱の根もとの石に、つま先が引っかかった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わっ
# speaker: narrator
彼女の手が、こちらの袖をつかんだ。つかんだまま、まだ上を見ている。
# speaker: heroine
ごめん。……でも、上から目が離せなくて
* [「上を見てていいよ。足もとは、こっちが見る」 # option: watch_feet]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        うん。……でも、大丈夫。ちゃんと自分で見る
        # speaker: narrator
        彼女は袖から手を放して、足もとを一度たしかめてから、また上を見た。一人で見上げたいときも、あるらしい。
    - else:
        # speaker: narrator
        彼女は袖をつかんだまま、本当に上ばかり見て歩いた。段差のたびに、こちらが袖を軽く引く。そのたびに、彼女は小さく笑った。
        # speaker: heroine
        # emotion: happy
        沼の、歩き方。……迷子にならないやつ
    }
* [袖から手を外して、その手を取る # option: take_hand]
    # profile: bold
    { romance_result == "negative":
        # speaker: narrator
        彼女は、びくっとして手を引っこめた。
        # speaker: heroine
        # reaction: heroine,shy,sweat
        ……ここ、人が多いから
    - else:
        # speaker: narrator
        彼女は一瞬こちらを見て、それから、また上を見た。手は、そのままだった。
        # speaker: heroine
        # emotion: shy
        ……沼だからね。足を取られないように
    }
* [「沼に、足を取られたね」と笑う # option: swamp_joke]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        ……笑いごとじゃないよ。本当に転ぶところだったんだから
        # speaker: narrator
        彼女は袖を放して、少しだけ早足になった。
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        三千年前の沼は、深いんだよ。……ふふ。今、うまいこと言ったって顔してる
    }
-
# speaker: narrator
ハーゼムは少し先の柱の陰で、名刺の裏を読むふりをして、こちらを見ないようにしていた。
# speaker: eg_hazem
……この広間の名前、知ってる？　「アメンの家で役に立つ、アメンに愛されたセティ」
# speaker: heroine
# emotion: teasing
長い
# speaker: eg_hazem
セティ1世が、自分の名前を入れて付けた
# speaker: eg_hazem
……なのに、息子のラムセス2世が、父さんの浮き彫りを、あとから自分の名前に彫り直した
# speaker: heroine
# emotion: surprised
お父さんの名前を？
# speaker: eg_hazem
父さんが死んで、広間の仕上げをしたとき。それから二十年あまりたって、もう一回
# speaker: eg_hazem
……本には、父さんを消したかったんじゃなくて、自分が仕上げた所をそろえたかったのかも、と書いてある
# speaker: heroine
そろえたかった……
# speaker: eg_hazem
自分で仕上げた広間だから、ぜんぶ自分の字にしたかった。……分かる気がする
# speaker: heroine
# emotion: teasing
名刺の人の、気持ち？
# speaker: eg_hazem
名刺の人の、気持ち
# speaker: narrator
広間の壁に、舟の絵が彫ってあった。舟といっても、水には浮かんでいない。たくさんの神官が、長い棒で、舟を肩にかついでいる。
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_ram_head
舟の舳先と艫に、羊の頭がついていた。
# speaker: eg_hazem
# term: eg_term_amun
アメンの舟。羊の頭がついてるのが、アメンの舟の印。ムトの舟なら女の人の頭、コンスの舟なら、ハヤブサの頭
# speaker: narrator
舟のまん中に、小さな家のような箱がのっている。扉の閉じた、厨子だ。
# speaker: heroine
# reaction: heroine,surprised,question
まん中の箱には、何が入ってたの？
# speaker: eg_hazem
神さま。……の、像。三つ目の問題

::: quiz eg_luxor_karnak_gold_flesh
difficulty: medium
question: 祭りの日、神の像は、舟の形の輿のまん中の厨子に乗って運ばれました。舟は金の箔で覆われ、神の像も、金で作られたり、金で覆われたりしました。なぜ金だったのでしょう？
answer: 金は「神々の肉」と呼ばれ、神の体は金でできていると考えられたから
answer: 金はさびないので、神官が毎朝磨く手間が省けたから
answer: 金は重いので、行列の途中で舟から落ちなかったから
correct: 1
hint: 神さまの体を作るなら、何で作るか。
right: 古代エジプトでは、金は「神々の肉」とも呼ばれました。神の体は金でできている、と考えられたのです。ですから神の像は、金で作られたり、金で覆われたりしました。神が乗る舟の形の輿も、金の箔で覆われ、ラピスラズリやトルコ石、紅玉髄がはめこまれていました。けれど、金の神像は、ほとんど残っていません。ニューヨークのメトロポリタン美術館には、高さ17.5センチ、重さ0.9キロの、金のアメンの小像があります。
wrong: 金は「神々の肉」とも呼ばれ、神の体は金でできていると考えられていました。ですから神の像は、金で作られたり、金で覆われたりしました。金の神像は、ほとんど残っていません。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    神さまの体は、金。……だから、金で作ったんだ
- else:
    # speaker: eg_hazem
    金は、神々の肉。神さまの体は、金でできてると考えた。だから、像も金
}
# speaker: narrator
# exhibit: eg_exhibit_luxor_karnak_gold_amun
ハーゼムが、携帯の写真を見せてくれた。金色の、小さな神さまの立像。胸の前で、曲がった刀を握っている。
# speaker: eg_hazem
ニューヨークにある、金のアメン。片手で持てるくらいの大きさ。……こういうのが、あの舟のまん中に乗ってた
# speaker: heroine
# emotion: serious
舟の、まん中に、金
# speaker: narrator
{heroine_name}が、ゆっくり言った。
# speaker: narrator
あの手紙の、にじまずに読めた字。「金は」「舟の腹」。
# speaker: narrator
ハーゼムの手が、肩の鞄の紐へ行った。紐を握って、離して、また握った。
# speaker: narrator
{heroine_name}が、こちらにだけ聞こえる声で言った。
# speaker: heroine
# emotion: teasing
……今、鞄、押さえた
# speaker: eg_hazem
暑いからね。鞄も、汗をかく
# speaker: heroine
# reaction: heroine,teasing,music
鞄が？
# speaker: eg_hazem
ぼくの鞄は、繊細なんだ
# speaker: heroine
金の神さまって、ほとんど残ってないんだよね
# speaker: eg_hazem
金は、溶かせば何にでもなるから。……だから、残らない。たぶん
# speaker: heroine
石は、溶かせないもんね。だから、名前を石に彫るんだ
# speaker: eg_hazem
石に彫っても、書き換えられるけどね
# speaker: narrator
広間を抜けて、門をいくつかくぐると、また空が高くなった。
# speaker: narrator
# term: eg_term_obelisk
先のとがった石の柱が一本、空を刺すように立っていた。足もとのまわりには、あとから積まれた石の壁が残っている。
# speaker: eg_hazem
ハトシェプスト女王のオベリスク。高さは、およそ三十メートル。一本の石
# speaker: eg_hazem
台座に、女王の言葉が彫ってある。……ここが、いちばん好きな所なんだ。列車の中で、三回写した
# speaker: narrator
ハーゼムは、名刺を三枚まとめて裏返した。少し胸を張って、読みはじめる。
# speaker: eg_hazem
「わたしの名が、この神殿に、いつまでも、いつまでも残るように」
# speaker: eg_hazem
「この二本のオベリスクは、どちらも一つの石。つなぎ目も、継ぎ足しもない」
# speaker: heroine
# emotion: teasing
自慢してる
# speaker: eg_hazem
自慢してる。女王は、自慢がうまい。……四つ目の問題。自慢の中でも、いちばんの所

::: quiz eg_luxor_karnak_electrum_heqat
difficulty: medium
question: ハトシェプスト女王は、オベリスクの先に、金と銀の合わさった金属（エレクトラム）を張りました。台座の文で女王は、その金銀をどう量ったと自慢しているでしょう？
answer: 麦の袋のように、穀物を量る升で量った
answer: 一粒ずつ、神官が天秤で量った
answer: 量らなかった。王宮にあった分を、全部使った
correct: 1
hint: 量るのに使ったのは、ふだん倉や台所で使う物。
right: 台座の文には「わたしは最上のエレクトラムを与えた。麦の袋のように、ヘケトで量って」とあります。ヘケトは穀物を量る升で、5リットル足らず。女王の家臣トゥティも、金銀を升で量ったと書き残しています。先が金銀で光るオベリスクは、日がのぼると、その光で二つの国を照らす、と台座は言います。そして「これを見る人よ、なぜこんな物を作ったのか知らない、とは言うな」とも書いています。
wrong: 女王は、金銀を「麦の袋のように」、穀物を量る升（ヘケト）で量った、と書いています。ヘケトは5リットル足らずの升です。それほどたくさん使った、という自慢です。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: eg_hazem
    # reaction: enemy,surprised
    そう、麦の袋で！　金を！　……ああ、ぼくも一度、言ってみたい。「金を、升で量ってくれ」って
- else:
    # speaker: eg_hazem
    麦の袋のように、升で量った。……金を、だよ。升で。ああ、ぼくも一度、言ってみたい
}
# speaker: heroine
# reaction: heroine,teasing,music
ハーゼムさん、目が光ってる
# speaker: narrator
ハーゼムの手が、また鞄の紐へ行きかけて、途中で止まった。
# speaker: heroine
でも、「いつまでも残るように」って書いたのに、足もとは石で包まれちゃったんだね
# speaker: eg_hazem
あとの王が、ここに門を建てたとき、オベリスクの足もとを、門の柱の石で包んだ。倒さずに
# speaker: eg_hazem
見えてる上のほうには、自分の言葉を書き足した
# speaker: heroine
# reaction: heroine,surprised,question
隠したかったの？
# speaker: eg_hazem
本には、なぜかは分からない、って書いてある。……女王が自分で囲ったのかもしれない、っていう新しい説もあるんだって
# speaker: heroine
# emotion: smile
包まれたから、倒されずにすんだのかもね
# speaker: eg_hazem
オベリスクは、ね。……名前のほうは、次で見せる
# speaker: narrator
奥へ進むと、小さな部屋がいくつも並んでいた。神の舟を納めた、赤い花崗岩の祠のすぐ南。
# speaker: narrator
壁の浮き彫りに、王の姿があった。けれど、よく見ると、輪郭のまわりに、削った跡が残っている。
# speaker: narrator
一度削った上から、別の王の姿に彫り直してあるのだ。
# speaker: eg_hazem
ハトシェプスト女王の部屋。女王の姿と名前は、あとから消されて、別の王に彫り直された
# speaker: heroine
# emotion: serious
……顔が、二つ重なってるみたい
# speaker: narrator
彫り直された姿のそばに、名前の輪が二つ並んでいた。中の字も、上から彫り直したように見える。
# speaker: narrator
ハーゼムは名刺を裏返すと、さっきより自信のある声で言った。
# speaker: eg_hazem
ここは、すごいんだ。名前の輪も、削られた。でも、削った人たちも、神さまの名前の「アメン」だけは、怖くて削れなかった
# speaker: eg_hazem
だから、アメンだけ残ってる。……と、ぼくの名刺の裏にある
# speaker: eg_hazem
五つ目の問題。削った人たちが、名前の輪の中で、削らずに残したものは？

::: quiz eg_luxor_karnak_sun_disk
difficulty: hard
question: ハトシェプスト女王の部屋の壁。女王の名前の輪は、のちにトトメス2世の名前に彫り直されました。そのとき、女王の名前の中で、ただ一つ、一度も削られずに残ったものは何でしょう？
answer: 神の名「アメン」の字
answer: 太陽の丸（太陽の神ラーを書く字）
answer: 女王を表す、女の人の姿の字
correct: 2
hint: トトメス2世の名前と女王の名前に、どちらにも入っている字はどれだろう。
right: 一度も削られなかったのは、女王の名前の太陽の丸でした。太陽の神ラーを書く字です。アメンの字は削られて、今はうっすらと跡が見えるだけ。女王の名前は、トトメス2世の名前に彫り直されました。女王の名前「マアト・カー・ラー」にも、トトメス2世の名前「アア・ケペル・エン・ラー」にも、ラーの丸が入っています。女王の名前を消しはじめたのは、トトメス3世が一人で国を治めるようになって、20年ほどたってからでした。
wrong: 削られずに残ったのは、太陽の丸（ラーを書く字）でした。アメンの字は削られて、跡だけが見えます。女王の名前は、トトメス2世の名前に彫り直されました。どちらの名前にも、ラーの丸が入っています。
:::

# background: eg_bg_luxor_karnak
# speaker: narrator
三人で、名前の輪に顔を近づけた。
# speaker: narrator
左の輪のてっぺんに、削られた字の跡が、うっすら残っていた。
# speaker: narrator
右の輪のいちばん上には、丸い字が一つ。そこだけ、削った跡がない。
# speaker: heroine
# emotion: surprised
……アメンさん、消えてる
# speaker: heroine
残ってるの、丸だけだ
# speaker: narrator
ハーゼムは、名刺の裏と壁を、三回見比べた。
# speaker: eg_hazem
……本が、まちがえた
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    わたし、丸のほうにしたの。……ごめんね、ハーゼムさんの名刺の裏を、信じなくて
    # speaker: eg_hazem
    信じなくて、正解
- else:
    # speaker: eg_hazem
    ぼくの名刺の裏を、信じてくれたなら……ごめん。裏が、まちがえた
}
# speaker: narrator
{heroine_name}は、もう一度、名前の輪をのぞきこんだ。
# speaker: heroine
ねえ。この名前、トトメス2世の名前に彫り直してあるんでしょ
# speaker: heroine
# reaction: heroine,surprised,question
トトメス2世の名前にも、ラーの丸、入ってる？
# speaker: narrator
ハーゼムが、名刺の束をめくった。
# speaker: eg_hazem
アア・ケペル・エン・ラー……。入ってる。いちばん最後に
# speaker: heroine
# reaction: heroine,happy,sparkle
じゃあ、丸は、削らなくてよかったんだ。そのまま、次の名前に使えたから
# speaker: heroine
# emotion: smile
怖くて残したんじゃなくて、……使い回した、のかも
# speaker: eg_hazem
……かも
# speaker: heroine
# emotion: teasing
かも、だけどね
# speaker: eg_hazem
本の続き。……これは、まちがってないといいけど
# speaker: eg_hazem
女王の名前を消しはじめたのは、トトメス3世が一人で国を治めるようになって、二十年くらいたってから
# speaker: heroine
# emotion: serious
二十年
# speaker: heroine
二十年のあいだ、この名前、ここにあったんだね。それから、消されたんだ
# speaker: narrator
{heroine_name}は、彫り直された姿の前にしばらく立っていた。それから、二つ重なった顔のあたりに、そっと手をかざした。触らずに。
# speaker: narrator
ハーゼムは壁にもたれて、名刺の裏の一行に、ボールペンで線を引いた。その上に、小さく書き足す。
# speaker: heroine
# emotion: teasing
書き換えた
# speaker: eg_hazem
書き直した。……書き換えとは、ちがう
# speaker: heroine
# reaction: heroine,surprised,question
どう、ちがうの？
# speaker: eg_hazem
書き換えは、人のを取る。書き直しは、自分のまちがいを直す。……と、今、思いついた
# speaker: heroine
# reaction: heroine,teasing,music
ルクソール一の案内人の、名言だ
# speaker: eg_hazem
名刺の裏に、書いとく
# speaker: narrator
部屋を出て南へ歩くと、急に空が広くなった。四角い池が、平らに水をたたえている。聖なる池だ。
# speaker: narrator
# term: eg_term_scarab
池のほとりの台に、石の大きなスカラベがのっていた。そのまわりを、何人もの人が、同じ向きにゆっくり歩いている。
# speaker: eg_hazem
最後の一枚。……スカラベ。ヒエログリフでは、この虫の字で「ケペル」と書く。意味は、「なる」。「生まれる」
# speaker: heroine
# reaction: heroine,surprised,question
なる？
# speaker: eg_hazem
フンコロガシは、ふんの玉に卵を産む。玉の中から、子どもが出てくる。昔の人には、何もない所から生まれてくるように見えた
# speaker: eg_hazem
だから、毎朝生まれ直す朝の太陽を、スカラベの神さま、ケプリと呼んだ
# speaker: heroine
# emotion: smile
毎朝、生まれ直す……
# speaker: heroine
# reaction: heroine,surprised,exclamation
あ。さっきの名前にも、ケペルって入ってた。アア・ケペル・エン・ラー
# speaker: eg_hazem
……ほんとだ。名刺の裏の、別々の所に書いてた
# speaker: narrator
ハーゼムが最後の一枚を束に戻そうとしたとき、輪ゴムが切れた。
# speaker: narrator
ぱちん、と音がして、名刺が、足もとにばらばらに散った。
# speaker: eg_hazem
あっ
# speaker: narrator
三人でしゃがんで拾った。どの名刺の表にも、手書きの「一」があった。
# speaker: narrator
「カイロ一の」「ギザ一の」「ハーン・ハリーリ一の」「エジプト一の」「ナイル一の」。
# speaker: heroine
# emotion: smile
……毎日、ちがう「一」
# speaker: narrator
ハーゼムは拾った名刺を、鞄の口を大きく開けて押しこんだ。
# speaker: narrator
鞄の中に、古い布で包んだ、手のひらほどの物が見えた。ハーゼムは、すぐに口を閉じた。
# speaker: narrator
{heroine_name}が、こちらを見た。目だけで、見た？　と言っている。
# speaker: narrator
それから、小さく首を振った。……今は、聞かない。そういう顔だった。
# speaker: narrator
こちらの靴のそばに、一枚だけ残っていた。ほかのより、紙が黄ばんでいる。表の印刷は同じ「ハーゼム観光　代表」。
# speaker: narrator
その上の手書きの字だけが、ちがった。ハーゼムの字より太くて、勢いがある。
# speaker: narrator
# letter: note
カイロ一の（自称）
# speaker: heroine
# reaction: heroine,surprised,question
……（自称）？
# speaker: narrator
ハーゼムが、それを見て、ふき出した。
# speaker: eg_hazem
ばあちゃんの字だ
# speaker: narrator
亡くなった祖母の字。{heroine_name}が預かっている、あの手紙と同じ字だった。
# speaker: eg_hazem
最初の名刺を刷った日に、ばあちゃんが勝手に書いたんだ。「カイロ一の」。で、うしろに「（自称）」
# speaker: heroine
# reaction: heroine,happy,music
ふふっ。……お祖母さま、正直
# speaker: eg_hazem
口が悪いんだ。字も、怒ってる時の字だろ。……怒ってなくても、いつもこうだったけど
# speaker: heroine
# reaction: heroine,surprised,question
あれ？　でも、刷った「カイロ一」には、赤ペンで二重線を引いてたって
# speaker: eg_hazem
（自称）を取って、「カイロ一」だけ刷ったからだよ。……ばあちゃん、そこは許さなかった
# speaker: eg_hazem
だから、それからは毎朝、新しい名刺に、ぼくが手で「カイロ一の」って書いた。ばあちゃんの字を、まねして
# speaker: heroine
（自称）は？
# speaker: eg_hazem
写さなかった。……毎朝、そこだけ、写さないことにしてた
# speaker: narrator
池のほうで、スカラベのまわりを歩く人が、また一人増えた。
* [「（自称）も、写せばよかったのに」 # option: copy_too]
    # rel: spark +1
    # speaker: eg_hazem
    ……ばあちゃんと、同じこと言う
    # speaker: narrator
    ハーゼムは笑って、胸のポケットから今日の名刺を出した。ボールペンで、「ルクソール一の」のうしろに、小さく書き足す。
    # speaker: narrator
    「（自称）」。ばあちゃんの字に、少しだけ似せてあった。
* [「女王さまの丸みたいに、そこだけ残せばいい」 # option: like_sun_disk]
    # rel: affection +1
    # speaker: narrator
    {heroine_name}が、ぱっとこちらを見た。
    # speaker: heroine
    # emotion: happy
    ……それ、いい
    # speaker: eg_hazem
    削らないで、使い回す。……ぼくの名刺で？
    # speaker: narrator
    ハーゼムは少し考えて、胸のポケットから今日の名刺を出した。ボールペンで、「ルクソール一の」のうしろに、小さく書き足す。
    # speaker: narrator
    「（自称）」。そこだけ、ばあちゃんの字に、よく似ていた。
* [「今日の案内は、自称じゃなかったよ」 # option: not_self_claimed]
    # rel: trust +1
    # speaker: eg_hazem
    ……まちがいが、一つあったのに？
    # speaker: heroine
    # emotion: smile
    まちがいを、ちゃんと書き直したから
    # speaker: narrator
    ハーゼムは、しばらく黙っていた。
    # speaker: narrator
    それから、胸のポケットから今日の名刺を出して、ボールペンで、「ルクソール一の」のうしろに、小さく書き足した。
    # speaker: narrator
    「（自称）」。
    # speaker: eg_hazem
    今日は、こう書きたい気分なんだ。……ほめられると、背伸びしなくてよくなる
-
# speaker: narrator
ハーゼムは、ばあちゃんの名刺を胸のポケットにしまった。束には戻さなかった。
# speaker: eg_hazem
はい、今日の名刺。……案内は、これで終わり
# speaker: heroine
# reaction: heroine,happy,sparkle
もらっていいの？
# speaker: eg_hazem
案内が終わったら渡す、って言ったろ
{
- quiz_score >= 5:
    # speaker: eg_hazem
    五つとも知ってた客に、（自称）の名刺を渡すのは、ちょっと恥ずかしいけど
- quiz_score >= 3:
    # speaker: eg_hazem
    半分より多く、知ってたね。……ルクソール一の客だ。これは、自称じゃなく
- else:
    # speaker: eg_hazem
    知らなかったのは、案内人のせい。今朝のぼくは、本を写しただけだったから。……明日は、もっとうまくやる
}
# speaker: narrator
{heroine_name}は、名刺を裏返した。裏は、まっ白だった。
# speaker: eg_hazem
今日のは、まだ何も書いてない。……裏は、そっちで使って
# speaker: narrator
彼女はそれを、胸のバッグにしまった。舟と、手紙のとなりに。
# speaker: heroine
# emotion: smile
ケペル、か。……なる
# speaker: heroine
わたしなら、名刺に何て書くんだろう。「一」って書けるもの、まだないや
{ cond("stage >= 3"):
    # speaker: narrator
    彼女は、こちらを見た。
    # speaker: heroine
    # emotion: shy
    ……（自称）でいいから、一つ、書いてみたいな。何がいいと思う？
    # speaker: narrator
    答える前に、彼女は「やっぱり、言わなくていい」と笑って、池のほうへ歩きだした。
- else:
    # speaker: heroine
    # emotion: teasing
    白いままのほうが、何でも書けるか
}
# speaker: narrator
スカラベのまわりを、知らない人が、黙って歩いていた。
# speaker: narrator
ハーゼムは池のふちに腰を下ろして、名刺の束を数え直していた。声に出して。
-> END
