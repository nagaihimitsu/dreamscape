INCLUDE modules.ink
-> DONE

// 大エジプト博物館の場所のファイル（本筋「向かい合う番人」）。2026-12-20 に短く書き直した（クイズ4→3、差しこみ「クフ王の船の縫い目」を消した）。
// 事実の元：クイズの出典（cairo.data.json の sources）、展示の出典（gallery/exhibits.json）、カーターの報告書、調べ authoring/research/egypt-myth-20261213/。


::: observation cairo_gem
name: 大エジプト博物館
description: ギザのピラミッドの近くにある、大きな博物館。ツタンカーメンの宝の部屋には、前を向いたまま独り言を言う番の人が二人いる。
image_asset: eg_img_cairo_gem
clues: eg_obs_cairo_gem_triangle eg_obs_cairo_gem_alabaster eg_obs_cairo_gem_entrance
:::

::: clue eg_obs_cairo_gem_triangle
observation: cairo_gem
kind: hotspot
title: 大きな三角の屋根
description: 建物は、角を落とした三角形をしている。国際設計競技で選ばれた、アイルランドの建築事務所ヘネガン・ペンの設計で、競技の賞金は25万ドルだった。
:::

::: clue eg_obs_cairo_gem_alabaster
observation: cairo_gem
kind: hotspot
title: 透ける石の壁
description: 正面の壁は、光を通すアラバスターの石でできている。博物館の前の広場には、ナツメヤシが植えられている。
:::

::: clue eg_obs_cairo_gem_entrance
observation: cairo_gem
kind: hotspot
title: 入口の屋根
description: 大エジプト博物館は、2025年11月1日に全面開館し、11月4日から通常の公開を始めた。11月4日は、ツタンカーメン王の墓が見つかった日でもある。
:::

// ───── 旅の展示室の展示（2026-12-14）。写真は journey.data.json の tourism/catalog.json の assets、解説の出典は cairo.data.json の gallery/exhibits.json。
// 囲む所（# exhibit_focus:）の数は、写真の幅と高さを1とした割合。左の番人の像 0.06 0.18 0.19 0.67、右の番人の像 0.72 0.23 0.15 0.62、
// 開けた通り口と奥の厨子 0.28 0.18 0.34 0.62。玉座の、香油を塗る手 0.38 0.42 0.12 0.11、太陽と光の手 0.40 0.07 0.2 0.33、
// 名前の輪の列 0.64 0.23 0.15 0.17、二人 0.17 0.19 0.56 0.64。アヌビス 0.50 0.42 0.27 0.58、舟の模型 0.05 0.3 0.24 0.3。

::: exhibit eg_exhibit_cairo_gem_guardians
name: 王の番人の像（二体）
place: 大エジプト博物館
description: ツタンカーメン王の墓の前室で、王の眠る玄室へ続く、封をした扉の両脇に立っていた等身大の王の像です。墓を見つけたカーターは「番人のように向かい合って立つ」と書きました。
description: 体は黒く、頭巾と腰布とサンダルは金色です。手に杖と棍棒を持ち、額には王を守るコブラを付けています。
photo_note: 1923年の発掘報告書の図版です（扉の封を開けた後で、奥に金の厨子が見えます）
image: eg_img_cairo_gem_guardians
:::

::: exhibit eg_exhibit_cairo_gem_throne
name: 黄金の玉座
place: 大エジプト博物館
description: 木を金で覆い、色ガラスやファイアンス、石をはめこんだ椅子です。背もたれには、王妃アンケセナーメンが小さな壺の香油を、王ツタンカーメンの肩に塗っている場面が描かれています。王は椅子の背に腕をかけて、くつろいでいます。
description: 上にある太陽の円盤は、アテン神です。太陽から伸びる光の筋の先が、人の手になっています。
description: 王の名前は「トゥトアンクアテン」から「トゥトアンクアメン」に、王妃の名前は「アンケセンパアテン」から「アンケセナーメン」に変わりました。
description: 墓を見つけたカーターは、この背もたれを「これまでエジプトで見つかった中で、いちばん美しい物」と書きました。
photo_note: 1923年の発掘報告書の図版です（背もたれの板）
image: eg_img_cairo_gem_throne_back
:::

::: exhibit eg_exhibit_cairo_gem_anubis
name: アヌビスの厨子
place: 大エジプト博物館
description: 黒い山犬の姿をした神アヌビスが、金張りの厨子の上に伏せています。厨子は、担ぎ棒の付いたそりに載っています。アヌビスは墓の奥の宝物庫の入口に置かれ、外（西）を向いて、玄室と宝物庫を見張っていました。
description: 見つかったとき、体には亜麻の服が掛けてありました。アクエンアテン王の治世7年と書き入れてある服です。首には長い布が結んであり、その布に、青いハスとヤグルマギクの花輪が付いていました。目は金と方解石と黒曜石で、足の爪は銀でできています。
description: 奥の宝物庫には、舳先をみな西に向けた舟の模型が、黒い箱の上に積まれていました。
description: ギリシアの著述家プルタルコスは、アヌビスを、オシリスとネフティスが一夜を共にして生まれ、イシスに育てられた子として書きました。エジプトの文書には、セトとネフティスの子とするものもあります。
photo_note: 1920年代の写真です（宝物庫の入口。布を掛けたアヌビスと、奥の厨子が見えます。左にあるのは舟の模型です）
image: eg_img_cairo_gem_anubis_treasury
:::

// （2026-12-16）浮かせたオベリスクの底、ラムセス2世の巨像、王の下着の箱。囲む所：底の二つの名前の輪 0.21 0.17 0.46 0.58。
// 巨像の展示は出発の場面（eg_cairo_depart.ink、ラムセス駅）でも出す。駅のクイズの答え（広場の名前・像を傷めたもの・鉄の門）と、引っ越しの理由は書かない。
// 下着の箱の展示は、第2問の答え（王の腰布）を言うので、答えの後の行だけで出す。

::: exhibit eg_exhibit_cairo_gem_obelisk_bottom
name: 浮かせたオベリスクの底
place: 大エジプト博物館（正門の前）
description: ラムセス2世のオベリスクです。ナイル川の三角州の東、サーン・エル＝ハガル（古代のタニス）で、二つに折れ、台から離れた姿で見つかりました。赤みがかった花崗岩でできていて、高さは約16メートル、重さは約87トンあります。
description: 底の面には、ラムセス2世の二つの名前が、楕円の輪に囲まれて彫られています。生まれたときの名前と、王になってからの名前で、側面に彫られた名前と同じものです。
description: 底の名前は、本当なら台との間に隠れて、誰にも見えません。後の時代の王が側面の名前を自分の名前に彫り直しても、底の名前までは変えられないように彫ったのだろう、と考えられています。
description: この名前を見せるために、オベリスクは鉄の枠で台の上に浮かせて立てられました。修復した人たちの論文は、「世界で初めて、浮かせて立てたオベリスク」と書いています。
photo_note: 修復の論文（2023年、CC BY 4.0）に載った、修復の前の底の面の写真です。青と赤の点線は、論文の著者が二つの名前を囲んだ印です
image: eg_img_cairo_gem_obelisk_bottom
:::

::: exhibit eg_exhibit_cairo_gem_ramesses_colossus
name: ラムセス2世の巨像
place: 大エジプト博物館（入口の大広間）
description: ラムセス2世の立ち姿の像です。赤い花崗岩でできていて、高さは約11メートル、重さは約83トンあります。およそ3200年前に造られました。
description: 1820年に、古都メンフィスの跡に近いミト・ラヒーナで、六つに割れた姿で見つかりました。
description: 1955年から、カイロの中央駅の前に立っていました。2006年にギザの台地の仮の置き場へ運ばれ、2018年に、この大広間に据えられました。
photo_note: Richard Mortel さんが2025年に撮った写真です（Flickr、CC BY 2.0）。後ろの右に、上の階へ続く大階段が見えます
image: eg_img_cairo_gem_ramesses_colossus
:::

::: exhibit eg_exhibit_cairo_gem_linen_chest
name: 王の下着の箱
place: 大エジプト博物館
description: 黒檀の枠に、白く塗った板をはめた箱です。ふたは丸く盛り上がっています。前の面には、ツタンカーメン王と王妃アンケセナーメンの名前が書かれています。
description: 墓の前室で見つかり、カーターは101番の番号を付けました。もとは王の下着を入れる箱で、中には、腰布などの衣が、小さくきちんと巻いて入っていました。
description: カーターは報告書の前書きに、ろうそくの明かりでのぞいたときは、この巻いた布をパピルスの巻物だと思った、と書いています。
photo_note: 1923年の発掘報告書の図版です
image: eg_img_cairo_gem_linen_chest
:::

// ───── 観光案内（頭の札のない普通の knot。場面が最初に呼ぶ）。外の広場の、浮かせたオベリスク。
=== eg_cairo_gem_guide ===
# background: eg_bg_cairo_gem
# speaker: narrator
ギザのピラミッドから2キロほど離れた砂色の土地に、巨大な建物が斜めに横たわっていた。
# speaker: narrator
大エジプト博物館だ。正面の壁には一面に、細かい三角の模様が並んでいる。
# speaker: heroine
# emotion: surprised
わ……。ピラミッドの隣に、大きい建物をもう一つ建てちゃったんだね
# speaker: narrator
# term: eg_term_obelisk
正門の前には、オベリスクが一本立っていた。よく見ると、台の上に少しだけ浮かせて置いてある。
# speaker: heroine
# reaction: heroine,surprised,question
えっ、浮いてる？
# speaker: narrator
{heroine_name}は台の脇にしゃがみこんで、首をかしげながら、オベリスクの下をのぞいた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_gem_obelisk_bottom # exhibit_focus: 0.21 0.17 0.46 0.58
見て、底にも何か彫ってある。楕円の輪っかの中に、字が並んでるよ
# speaker: heroine
# emotion: happy
# term: eg_term_ramesses_ii
# exhibit: eg_exhibit_cairo_gem_obelisk_bottom # exhibit_focus: 0.21 0.17 0.46 0.58
これ、ラムセス2世の名前なんだって。底の名前が下から見えるように、わざと浮かせてあるの。ガイドブックに書いてあった
# speaker: heroine
# emotion: teasing
# exhibit: eg_exhibit_cairo_gem_obelisk_bottom
この底って、三千年も地面についてて、誰にも見えなかったんだよね。今は、みんなにのぞかれてる
->->

// ───── 本筋の場面。ツタンカーメンの宝の部屋で、前を向いたまま「独り言」で答える番の二人（ハムディとソーハ）。
// 彼女が真ん中を歩いて、独り言で仲人をしようとするが、二人は二十六年の夫婦だった。クイズは3つ（像の黒・下着の箱・アヌビスの花輪）。
// ハムディとソーハは、名札を読むまで呼び名（# unnamed）。二人と持ち場のきまりは、ゲームの架空【仮定】。
=== eg_cairo_main_gem_battle ===
# scene
# title: 向かい合う番人
# on_done: count cairo_stories
# person: eg_hamdy
# observe: cairo_gem
-> eg_cairo_gem_guide ->
-> observe ->
# background: eg_bg_cairo_gem
# speaker: narrator
# term: eg_term_ramesses_ii
# exhibit: eg_exhibit_cairo_gem_ramesses_colossus
入口をくぐると、ガラスの屋根の大広間に、さっきの名前の持ち主、ラムセス2世の大きな石の像が立っていた。
# speaker: narrator
# term: eg_term_tutankhamun
# term: eg_term_gold_mask
像の後ろの大階段を上りきると、ツタンカーメン王の宝の部屋だ。人だかりの向こうに、黄金のマスクの青い縞がちらりと見えた。
# speaker: heroine
# reaction: heroine,happy,sparkle
これ全部、たった一人の王さまのお墓から出てきたんだよね
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_guardians
# term: eg_term_nemes
奥の広い部屋の入口の両脇に、黒い王の像が二体、向かい合って立っていた。人と同じくらいの背丈で、金の頭巾と金の腰布を着けている。
# speaker: narrator
像の隣には、制服の番の人が一人ずつ。左は口ひげの男の人、右は髪を布で包んだ女の人だ。二人とも、まっすぐ前を見ている。
# speaker: heroine
# exhibit: eg_exhibit_cairo_gem_guardians # exhibit_focus: 0.06 0.18 0.19 0.67
ねえ、この像、どうして肌が黒いんだろう
# speaker: eg_hamdy
# unnamed
……なぜ黒いのか
# speaker: narrator
低い声がした。振り向いても、左の番の男は前を見たままだ。口だけが、かすかに動いている。
# speaker: eg_soha
# unnamed
当ててごらんなさい
# speaker: heroine
# reaction: heroine,surprised,question
今の、わたしに言ったの？
# speaker: eg_hamdy
# unnamed
独り言です
# speaker: eg_soha
# unnamed
独り言です

::: quiz eg_cairo_gem_black_guardians
difficulty: easy
question: ツタンカーメン王の墓で、王の眠る部屋の扉の両脇に立っていた二体の王の像は、肌が黒く塗られています。黒が選ばれた理由を、学者は何だと考えているでしょう？
answer: 暗い墓の中で、盗みに入った者を驚かせるため
answer: ナイル川の増水が残す、肥えた泥の色で、よみがえりを表すから
answer: 金の飾りを、いちばん明るく見せるため
correct: 2
hint: エジプトの人は、自分たちの国を「ある色の土地」と呼びました。麦が育つ土の色です。
right: エジプトの人は、ナイル川の増水が残す肥えた泥の土地を「黒い土地」と呼びました。作物が育つ泥の色なので、黒い像はよみがえりを表すために選ばれた、と学者は考えています。
wrong: 黒は、ナイル川の増水が残す肥えた泥の色です。エジプトの人は自分の国を「黒い土地」と呼び、黒でよみがえりを表した、と学者は考えています。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_hamdy
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    黒は、ナイル川の泥の色だ
    # speaker: eg_soha
    # unnamed
    麦が育つ、土の色よ。……正解ですって。独り言ですけど
- else:
    # speaker: eg_hamdy
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    黒は、ナイル川の泥の色だ
    # speaker: eg_soha
    # unnamed
    # term: eg_term_inundation
    毎年、川の増水が置いていく泥の色よ。麦が育つ土の色
}
# speaker: eg_hamdy
# introduce: eg_hamdy
名札のとおり、ハムディです。この部屋の番をする者です
# speaker: eg_soha
# introduce: eg_soha
ソーハです。番の者は、持ち場ではお客さまとおしゃべりをいたしません
# speaker: eg_hamdy
ですから、これは独り言です
# speaker: narrator
二人は左右の壁ぞいに分かれて、同じ速さで、ゆっくり奥へ歩きだした。
# speaker: heroine
# emotion: teasing
ねえ、気づいた？　あの二人、一回もお互いの顔を見ないの。なのに、片方が言いかけたことを、もう片方がちゃんと続けるんだよ
# speaker: heroine
# reaction: heroine,teasing_big,music
好き同士なのに、持ち場では言えないんだよ、きっと。……決めた。わたし、二人の真ん中を歩く。わたしが独り言を言えば、二人で話してるのと同じでしょ
// ── 白い箱（第2問）
# speaker: narrator
部屋の中ほどに、黒い木の枠に白い板をはめた箱があった。{heroine_name}は、ちょうど二人の真ん中で立ち止まった。
# speaker: heroine
ツタンカーメンって、日記とか書き残してないのかなあ。……独り言だけど
# speaker: eg_hamdy
墓を見つけた人たちも、そう願った。最初の日に、ろうそくの明かりでこの箱をのぞいたのだ
# speaker: eg_soha
中に、巻いた物が見えたの。巻物だ、って喜んだそうよ。本当は何だったと思う？

::: quiz eg_cairo_gem_linen_rolls
difficulty: medium
question: 墓を見つけたカーターたちは、ろうそくの明かりで、ある箱の中の巻いた物を見て「パピルスの巻物だ」と思いました。電灯で見直すと、それは何だったでしょう？
answer: 墓を造った職人たちの日当をつけた帳面
answer: 王が子どものころに、字を練習した板
answer: 王の腰布（下着）を、小さくきちんと巻いた包み
correct: 3
hint: 電灯の下で見ても、まだ少し巻物に似ていました。王が毎日身に着ける物です。
right: 巻物に見えたのは、王の腰布などの下着を、小さくきちんと巻いた亜麻の布でした。王の記録が出てくると思っていた人たちはがっかりした、とカーターは書いています。
wrong: 巻物に見えたのは、王の腰布（下着）を小さく巻いた、亜麻の包みでした。王の記録を期待していた人たちはがっかりした、とカーターは書いています。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    下着……！　当たっちゃった。あんまり当たりたくなかったけど
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    下着……！？　王さまのパンツってこと？
}
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_linen_chest
腰布を、小さくきちんと巻いてあった。見つけた人たちは、がっかりしたそうだ
# speaker: heroine
# emotion: smile
# exhibit: eg_exhibit_cairo_gem_linen_chest
でも、誰かが王さまの下着を、一枚ずつ丁寧に巻いたんだね。日記より、そっちのほうが王さまのことが分かる気がする
# speaker: narrator
ハムディの口ひげが、ほんの少し動いた。右の壁ぞいでは、ソーハも同じところで口もとを押さえている。
# speaker: heroine
# emotion: teasing
ほらね。笑うところまで一緒
// ── 黄金の玉座（クイズなし。片方ずつのサンダル）
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.17 0.19 0.56 0.64
次のケースには、金の椅子があった。背もたれに、椅子でくつろぐ若い王と、その肩に香油を塗る王妃が描いてある。
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.17 0.19 0.56 0.64
足もとを見てごらんなさい。二人とも、サンダルを片方ずつしか履いていないの
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
片方ずつ……！　一足のサンダルを、二人で分けてるの？
# speaker: heroine
# emotion: teasing
わたしたちなら、何を片方ずつにする？
* [「イヤホン」と答える # option: gem_earphone]
    # speaker: heroine
    # reaction: heroine,shy,blush
    ベタだね。……でも、嫌いじゃない
* [「傘」と答える # option: gem_umbrella]
    # speaker: heroine
    # emotion: teasing
    エジプトで？　雨なんて降らないよ。……日傘なら、半分入れてあげる
* [黙って、自分の靴を見下ろす # option: gem_shoes]
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    脱がなくていいから！　ふふ、今ちょっと本気で考えたでしょ
-
// ── アヌビス（第3問）
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_anubis
部屋のいちばん奥で、黒い山犬の像が、金の台の上に耳をぴんと立てて伏せていた。
# speaker: heroine
# reaction: heroine,happy,sparkle
# exhibit: eg_exhibit_cairo_gem_anubis # exhibit_focus: 0.50 0.42 0.27 0.58
# term: eg_term_anubis
アヌビスだ。お墓の神さまだよね。……この神さま、誰の子どもなのかなあ。独り言だけど
# speaker: eg_soha
# term: eg_term_osiris
# term: eg_term_isis
# term: eg_term_nephthys
それは長い話よ。オシリスという神さまの妻がイシス。イシスには、ネフティスという妹がいたの
# speaker: eg_soha
ある夜、オシリスは、妹のネフティスを妻だと思いこんで……一夜を共にしたの
# speaker: eg_soha
# term: eg_term_set
生まれたのが、この方。ネフティスは、自分の夫のセトという神さまがこわくて、その子を捨ててしまったの
# speaker: eg_hamdy
……ごほん。それはギリシアの人が書いた話だ。エジプトの文書には、セトとネフティスの子だと書いたものもある
# speaker: eg_soha
でも、浮気の話のほうが、皆さまよく聞いてくださるのよ
# speaker: heroine
# reaction: heroine,exasperated,sweat
三千年前の昼ドラだね……
# speaker: eg_soha
イシスは、夫の浮気を、ある物で知ったの。何だと思う？

::: quiz eg_cairo_gem_anubis_garland
difficulty: medium
question: ギリシアのプルタルコスが書いた話で、イシスは、夫オシリスが妹ネフティスと一夜を共にしたことを、何で知ったでしょう？
answer: ネフティスがはめていた、オシリスの指輪
answer: オシリスがネフティスのもとに置いていった、香りのある草の花輪
answer: 寝床に残っていた、ハヤブサの羽
correct: 2
hint: オシリスが置いていった物は、身に着けるものです。しおれる前は、いい香りがしました。
right: オシリスが置いていった、香りのある草（メリロート）の花輪で知りました。イシスはネフティスが捨てた子を探し出して育て、その子がアヌビスだ、とプルタルコスは書いています。
wrong: 手がかりは、オシリスが置いていった香りのある草（メリロート）の花輪でした。イシスは捨てられた子アヌビスを探し出して育てた、とプルタルコスは書いています。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_soha
    そう、香りのいい草の花輪よ
- else:
    # speaker: eg_soha
    花輪よ。オシリスが、香りのいい草の花輪を置いていったの
}
# speaker: eg_soha
イシスは、捨てられたこの子を探し出して、育てたの。だから、わたしはこの方の話がいちばん好き
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_anubis
# term: eg_term_lotus
# term: eg_term_cornflower
見つかったとき、この方の首には、青いハスとヤグルマギクの花輪が結んであった
# speaker: heroine
# reaction: heroine,surprised,sparkle
花輪……！　生まれた話にも、花輪が出てきたね
# speaker: eg_soha
悪くない読み方ね
# speaker: eg_hamdy
……ごほん
// ── 真ん中の独り言
# speaker: narrator
部屋の出口の手前で、二人は左右の壁ぞいで同時に足を止めた。{heroine_name}は真ん中に立ち、こちらに小さく親指を立ててから、息を吸った。
# speaker: heroine
# emotion: teasing
ハムディさんは、ソーハさんのことをどう思ってるのかなあ。……独り言だけど
# speaker: eg_hamdy
その質問なら、毎朝されている
# speaker: eg_soha
そして毎朝、同じ答えが返ってくるの
# speaker: narrator
ソーハが初めて顔を横に向けて、まっすぐハムディを見た。
# speaker: eg_soha
この人は、わたしの夫です。結婚して二十六年になります
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
ええええ！？
# speaker: eg_soha
前の博物館にいたころ、持ち場で夫婦げんかをしたら、団体のお客さまに拍手をされまして
# speaker: eg_hamdy
それからは、持ち場では他人どうしです。独り言だけは、許すことにした
# speaker: heroine
# reaction: heroine,shy,sweat
わたし、てっきり……好きって言えない二人なんだと思ってた……
# speaker: eg_soha
好き同士ですよ。持ち場だから言わないだけ
# speaker: eg_hamdy
でも、あなたが真ん中を歩いてくれたので、久しぶりに持ち場で話せました
# speaker: eg_soha
それで、そちらのお二人は？　……独り言ですけど
* [「旅の仲間です」と答える # option: gem_travel_mates]
    # speaker: eg_soha
    旅の仲間。いい言葉ね。わたしたちも、最初はそうでした
* [「まだ、片方ずつ分け合う仲じゃないです」と答える # option: gem_not_yet]
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……今、「まだ」って言った？
* [彼女のほうを見る # option: gem_look_at_her]
    # speaker: heroine
    # reaction: heroine,shy,sweat
    なんでこっちを見るの。答えるのは、そっちでしょ
-
{
- quiz_score == 3:
    # speaker: eg_hamdy
    持ち場の独り言に三つとも答えた人は、はじめてです
- quiz_score == 2:
    # speaker: eg_soha
    二つ正解。独り言を聞き取るのが、お上手ね
- else:
    # speaker: eg_soha
    独り言は聞き取りにくいものよ。とくに主人は、声が低いから
}
// ── 終わり：一階のカフェ
# speaker: narrator
# term: eg_term_tea
帰りに寄ったカフェで、休憩中の二人を見かけた。向かい合って座り、紅茶のグラスを置くなり、ものすごい早口のアラビア語で話しはじめる。
# speaker: heroine
# reaction: heroine,teasing_big,music
朝から独り言で我慢してた分を、まとめて話してるんだね
# speaker: narrator
{heroine_name}は窓のほうを向いた。そして、番の二人のように、前を見たまま口だけを動かした。
# speaker: heroine
# emotion: teasing
今日、一緒に来てよかったな
# speaker: heroine
# reaction: heroine,shy,blush
……今の、独り言だからね
-> END
