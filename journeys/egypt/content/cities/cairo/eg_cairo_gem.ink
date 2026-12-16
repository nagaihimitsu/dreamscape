INCLUDE modules.ink
-> DONE

// 大エジプト博物館の場所のファイル（本筋「向かい合う番人」と、差しこみ「クフ王の船の縫い目」）。
// 2026-12-14 に、本筋の場面を、前の版（修復家ヤヒヤとハディール、1958年の糊）に縛られずに一から書き直した
//   （ユーザーの依頼「他の台本もお願いします」。考古学博物館の書き直しの次。AGENTS.md「文章と言語」の同じ日の判断）。前の版は git の履歴にある。
// 場面のID（eg_cairo_main_gem_battle）は前からの内部の名前のまま。差しこみ eg_cairo_gem_hull は本筋の舟の話なので、前のまま残した。
// 流れ：案内（外。浮かせて据えたオベリスクの下に、ラムセス2世の名前）→ 観察 → 大広間の石の王 → 大階段の上の、ツタンカーメンの宝の部屋
//   → 番人の像の前で、番の人ハムディとソーハ（架空）が、前を向いたまま「独り言」で答える（第1問：像の黒）
//   → 二人の持ち場の広い部屋を、彼女が真ん中を歩き、二人は左右の壁ぞいを歩く。彼女の独り言に、二人が独り言で答える。
//     白い箱（第2問：巻物だと思ったら、王の腰布）→ 黄金の玉座（第3問：直した名前と直さない名前）→ アヌビス（第4問：花輪）
//   → 彼女は、二人が一度も顔を見合わせないのに、言いかけたことを続け合うので、言えない両思いだと決めて、真ん中で独り言の仲人をする
//   → 二人は、二十六年の夫婦だった（持ち場で夫婦げんかをして団体に拍手されてから、持ち場では他人。独り言だけは許した）。
// 場面の意図：
// - 彼女が自分から動く回。独り言の仕組みに最初に気づくのも、真ん中を歩くのも、仲人を思いつくのも彼女。外れるが、誰にも叱られない。
// - 重ね（台詞で言い切らない）：封じた扉の両脇で、向かい合って三千年立っていた黒い番人の像と、持ち場で向かい合わない夫婦。
//   玉座の、片方ずつのサンダルと、二人いっしょに変えた名前。アヌビスの首の花輪（イシスが夫の一夜を知った手がかりも、花輪）。
// - 不倫の話（プルタルコスのアヌビスの生まれ）は、ソーハが楽しそうに話し、ハムディが咳払いをしてエジプトの文の別の書き方を言い足す。
// - 展示が今もこの館にあるかを確かめていない物がある。ユーザーの判断（2026-12-13「展示されているものとして扱う。」）で、あるものとして書く。
// - 玉座の「片方ずつのサンダル」は河江さんの説明（調べの GEM3）。写真では見分けられないので、囲む所にしない。
// 事実の元：クイズの出典（cairo.data.json の sources）、展示の出典（同じファイルの gallery/exhibits.json）、
//   カーターの報告書（第1巻の前書き・147〜148頁・168〜170頁、第3巻の33・41頁）、
//   調べ authoring/research/egypt-myth-20261213/（sites/cairo_museums_and_reading.md の GEM3・GEM6・GEM12、myths.md の M20、
//   sex-and-adultery.md の S02、glyphs-and-walls.md の G05）。
// ハムディとソーハ、二人の持ち場のきまり、タハリールの館での夫婦げんかは、ゲームの架空【仮定】。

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

// ───── 本筋の場面。ツタンカーメンの宝の部屋の、独り言で答える二人の番人。クイズは4つ。
// ハムディとソーハは、名札を読むまで呼び名（# unnamed）。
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
入口をくぐると、ガラスの屋根から光が差しこむ大広間に出た。
# speaker: narrator
# term: eg_term_ramesses_ii
# exhibit: eg_exhibit_cairo_gem_ramesses_colossus
真ん中に、大きな石の王の像が立っている。さっきの名前の持ち主、ラムセス2世の像だ。
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_ramesses_colossus
見上げていると、首の後ろが痛くなるほど高い。
# speaker: heroine
# emotion: smile
# exhibit: eg_exhibit_cairo_gem_ramesses_colossus # exhibit_focus: 0.45 0.14 0.17 0.2
さっきは名前で、今度は本人の顔だね。思ってたより、やさしい顔をしてる
# speaker: narrator
# term: eg_term_tutankhamun
王の像の後ろから、広い大階段が何階分も上へ続いていた。上りきった所から、ツタンカーメンの宝の部屋が始まる。
# speaker: narrator
# term: eg_term_gold_mask
どの部屋にも、ため息が出るほどたくさんの金色の品が並んでいる。人だかりの向こうに、黄金のマスクの青い縞がちらりと見えた。
# speaker: heroine
# reaction: heroine,happy,sparkle
これ全部、たった一人の王さまのお墓から出てきたんだよね
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_guardians
奥の広い部屋の入口で、{heroine_name}の足が止まった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_guardians
入口の両脇に、黒い王の像が二体、向かい合って立っている。
# speaker: narrator
# term: eg_term_nemes
背丈は人と同じくらいで、金の頭巾をかぶり、金の腰布を着け、手には杖を持っている。
# speaker: narrator
それぞれの像の隣には、制服を着た番の人が一人ずつ立っていた。
# speaker: narrator
左は口ひげの男の人、右は髪を布で包んだ女の人だ。二人とも背筋を伸ばして、まっすぐ前を見ている。
# speaker: heroine
# emotion: teasing
ふふ。像も入れたら、番人が四人だね
# speaker: heroine
# exhibit: eg_exhibit_cairo_gem_guardians # exhibit_focus: 0.06 0.18 0.19 0.67
ねえ、この像、どうして肌が黒いんだろう。王さまって、こういう色だったのかな
# speaker: eg_hamdy
# unnamed
……なぜ黒いのか
# speaker: narrator
低い声がした。{heroine_name}が振り向いても、左の番の男はまっすぐ前を見たままだ。口だけが、かすかに動いている。
# speaker: eg_soha
# unnamed
当ててごらんなさい
# speaker: narrator
今度は右から聞こえた。女の番の人も、前を見たままだ。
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
question: ツタンカーメン王の墓で、王の眠る部屋へ続く封をした扉の両脇に、王の等身大の像が二体、向かい合って立っていました。像の肌は黒く塗られています。学者は、黒が選ばれた理由を何だと考えているでしょう？
answer: 暗い墓の中で、盗みに入った者を驚かせるため
answer: ナイル川の増水が残す、肥えた泥の色で、よみがえりを表すから
answer: 金の飾りを、いちばん明るく見せるため
correct: 2
hint: エジプトの人は、自分たちの国を「ある色の土地」と呼びました。麦が育つ土の色です。
right: エジプトの人は、ナイル川の毎年の増水が残す肥えた泥の土地を「黒い土地」と呼びました。その泥から作物が育つので、黒い石や黒く塗った像は、永遠の命やよみがえりを表すために選ばれた、と学者は考えています。この二体の像も、体は黒く、頭巾と腰布とサンダルは金色です。墓を見つけたカーターは「番人のように向かい合って立つ」と書きました。
wrong: 黒は、ナイル川の毎年の増水が残す、肥えた泥の色です。エジプトの人は、自分たちの国を「黒い土地」と呼びました。黒い像は、永遠の命やよみがえりを表すために選ばれた、と学者は考えています。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_hamdy
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    黒は、ナイル川の泥の色だ
    # speaker: eg_soha
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    麦が育つ、土の色よ。……正解ですって。独り言ですけど
- else:
    # speaker: eg_hamdy
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    黒は、ナイル川の泥の色だ
    # speaker: eg_soha
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    # term: eg_term_inundation
    毎年、川の増水が置いていく、肥えた泥の色よ。麦が育つ土の色
}
# speaker: narrator
{heroine_name}は二人の顔を交互に見た。でも二人とも、決してこちらに目を向けない。
# speaker: heroine
# emotion: teasing
# exhibit: eg_exhibit_cairo_gem_guardians # exhibit_focus: 0.28 0.18 0.34 0.62
この像、ここで何を守ってたのかなあ。……独り言だけど
# speaker: eg_hamdy
# unnamed
# exhibit: eg_exhibit_cairo_gem_guardians # exhibit_focus: 0.28 0.18 0.34 0.62
封をした扉を守っていた。三千年のあいだ
# speaker: eg_soha
# unnamed
# exhibit: eg_exhibit_cairo_gem_guardians # exhibit_focus: 0.28 0.18 0.34 0.62
扉の奥では、王が眠っていたのよ
# speaker: eg_hamdy
# unnamed
# exhibit: eg_exhibit_cairo_gem_guardians
墓を見つけた男は、こう書いた。「番人のように、向かい合って立つ」と
# speaker: heroine
# reaction: heroine,teasing,music
やっぱり。独り言なら、答えてくれるんだね
# speaker: narrator
{heroine_name}は、二人の胸の名札をそっと見比べた。
# speaker: eg_hamdy
# introduce: eg_hamdy
名札のとおり、ハムディです。部屋の番をする者で、案内係ではありません
# speaker: eg_soha
# introduce: eg_soha
わたしはソーハ。同じく番の者です。番の者は、持ち場ではお客さまとおしゃべりをいたしません
# speaker: eg_hamdy
ですから、これは独り言です
# speaker: narrator
この広い部屋が、二人の持ち場らしかった。
# speaker: narrator
ハムディは左の壁ぞいを、ソーハは右の壁ぞいを、同じ速さでゆっくり奥へ歩きだした。
# speaker: narrator
{heroine_name}がこちらの袖を軽く引いて、小声で言った。
# speaker: heroine
# emotion: teasing
ねえ、気づいた？　あの二人、一回もお互いの顔を見ないの
# speaker: heroine
なのに、片方が言いかけたことを、もう片方がちゃんと続けるんだよ
# speaker: heroine
# reaction: heroine,teasing_big,music
これは……絶対に何かあるよ
* [「何かって？」と聞く # option: gem_what_thing]
    # speaker: heroine
    # emotion: teasing
    決まってるでしょ。あの二人、好き同士なんだよ。でも、持ち場では言えないの
* [「考えすぎだよ」と言う # option: gem_overthinking]
    # speaker: heroine
    # emotion: teasing
    考えすぎじゃないよ。見てて。たぶん、わたしの言うとおりだから
* [二人の横顔を見比べる # option: gem_compare]
    # speaker: narrator
    二人の横顔を見比べてみた。左右に離れていても、二人は同じ角度で、同じ所を見ていた。
    # speaker: heroine
    # reaction: heroine,teasing,music
    でしょ？
-
# speaker: heroine
# emotion: happy
決めた。わたし、真ん中を歩く。わたしが独り言を言えば、二人とも答えてくれるでしょ
# speaker: heroine
# emotion: happy
そうしたら、二人で話してるのと同じだよね
// ── 白い箱（第2問）
# speaker: narrator
部屋の中ほどに、黒い木の枠に白い板をはめた箱が置いてあった。
# speaker: narrator
{heroine_name}はその前で、ちょうど二人の真ん中に立ち止まった。
# speaker: heroine
ツタンカーメンって、自分のことを何か書き残してないのかなあ。日記とか。……独り言だけど
# speaker: eg_hamdy
墓を見つけた人たちも、それを願っていた
# speaker: eg_soha
最初の日に、ろうそくの明かりで、この箱の中をのぞいたの
# speaker: eg_hamdy
すると、中に巻物が見えた
# speaker: eg_soha
本当は何だったと思う？

::: quiz eg_cairo_gem_linen_rolls
difficulty: medium
question: 1922年、ろうそくの明かりで初めて墓の前室をのぞいたとき、カーターたちは、ある箱の中の巻いた物を見て「パピルスの巻物だ」と思いました。あとで明るい電灯で見直すと、それは何だったでしょう？
answer: 墓を造った職人たちの日当をつけた帳面
answer: 王が子どものころに、字を練習した板
answer: 王の腰布（下着）を、小さくきちんと巻いた包み
correct: 3
hint: 電灯の下で見ても、まだ少し巻物に似ていました。王が毎日身に着ける物です。
right: カーターの報告書の前書きによると、ろうそくの明かりでは巻物に見えた物は、電灯の下で見ると、巻いた亜麻の布でした。箱はもともと王の下着を入れる箱で、腰布などの衣が、小さくきちんと巻いて入れてありました。王の記録が出てくると思っていた人たちはがっかりした、とカーターは書いています。
wrong: 巻物に見えたのは、王の腰布（下着）を小さくきちんと巻いた、亜麻の包みでした。電灯の下で見ても、まだ少し巻物に似ていた、とカーターは書いています。王の記録が出てくると期待していた人たちは、がっかりしました。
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
腰布を、小さくきちんと巻いてあった
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_linen_chest
見つけた人たちは、がっかりしたそうです。王の記録が出てくると思っていたのに
# speaker: eg_hamdy
この墓からは、王が何をしたかを書いた巻物は、一つも出ていない
# speaker: heroine
# emotion: smile
# exhibit: eg_exhibit_cairo_gem_linen_chest
でも、きちんと巻いてあったんだね。誰かが王さまの下着を、一枚ずつ丁寧に巻いたんだ
# speaker: heroine
# emotion: teasing
日記より、そっちのほうが、王さまのことがちょっと分かる気がする
# speaker: narrator
ハムディの口ひげが、ほんの少し動いた。笑ったのかもしれない。
# speaker: narrator
右の壁ぞいでは、ソーハも同じところで笑ったらしく、口もとを押さえていた。
# speaker: heroine
# emotion: teasing
ほらね。笑うところまで一緒
// ── 黄金の玉座（第3問）
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_throne
次のガラスケースには、金の椅子が一脚置いてあった。脚はライオンの脚の形で、肘掛けには翼を広げた蛇が付いている。
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.17 0.19 0.56 0.64
背もたれには、二人の人が描かれていた。椅子に腰かけた若い王と、その前に立つ王妃だ。
# speaker: heroine
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.38 0.42 0.12 0.11
王妃さまは、王さまの肩に何をしてるのかなあ
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.38 0.42 0.12 0.11
小さな壺の香油を、肩に塗ってあげているの
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.17 0.19 0.56 0.64
王は椅子の背に腕をかけて、くつろいでいる
# speaker: eg_soha
墓を見つけた男は、この背もたれを「これまでエジプトで見つかった中で、いちばん美しい物」と書いたのよ
# speaker: heroine
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.40 0.07 0.2 0.33
上の、光がいっぱい伸びてるお日さまは何？　光の先が、小さな手になってるよ
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.40 0.07 0.2 0.33
# term: eg_term_aten
あれはアテンという太陽の神だ。光の先の手で、二人に光を届けている
# speaker: eg_soha
足もとも見てごらんなさい。二人とも、サンダルを片方ずつしか履いていないの
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
片方ずつ……！　一足のサンダルを、二人で分けてるの？
# speaker: eg_hamdy
そう読む人もいる
# speaker: narrator
{heroine_name}は、ガラスに顔を寄せたまま、横目でこちらを見た。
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
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.64 0.23 0.15 0.17
# term: eg_term_cartouche
楕円の名前の輪が並んでいる。中に、二人の名前が彫ってある
# speaker: eg_soha
二人とも、途中で名前を変えたのよ
# speaker: eg_hamdy
# local_word: eg_cairo_word_aten
王の最初の名前は、トゥトアンクアテン。「アテンの生きた似姿」という意味だ
# speaker: eg_soha
# term: eg_term_amun
# local_word: eg_cairo_word_amun
それが、トゥトアンクアメンになったの。「アメンの生きた似姿」に
# speaker: eg_hamdy
# term: eg_term_ankhesenamun
王妃も、アンケセンパアテンから、アンケセナーメンに名前を変えた
# speaker: heroine
# reaction: heroine,surprised,sparkle
信じる神さまがアテンからアメンに戻ったから、二人いっしょに名前を変えたんだね
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.64 0.23 0.15 0.17
では、この椅子に彫った名前は、どうなっていると思う？

::: quiz eg_cairo_gem_throne_names
difficulty: medium
question: 黄金の玉座の持ち主の王は、名前を「トゥトアンクアテン」から「トゥトアンクアメン」に変えました。玉座に彫られた名前の輪は、どうなっているでしょう？
answer: 全部「アメン」に直してあり、古い名前はどこにも残っていない
answer: 「アテン」を削って「アメン」に直した輪と、「アテン」のままの輪が混ざっている
answer: 名前の輪は全部削られて、空っぽになっている
correct: 2
hint: お気に入りの椅子は、名前を直すときも、全部は直さなかったようです。
right: カーターは「名前の輪は、妙に混ざっている」と書きました。アテンの部分を削ってアメンに直した輪がある一方で、アテンのままの輪も残っています。手の形の光を伸ばす太陽アテンの絵も、そのまま残っています。古い名前が残っている所には、亜麻の布で包んだ跡があった、ともカーターは書いています。
wrong: 名前の輪は、全部は直していません。アテンを削ってアメンに直した輪と、アテンのままの輪が混ざっている、とカーターは書きました。手の形の光を伸ばす太陽アテンの絵も、そのまま残っています。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_hamdy
    # exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.64 0.23 0.15 0.17
    直した名前と、直さなかった名前が並んでいる
- else:
    # speaker: eg_hamdy
    # exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.64 0.23 0.15 0.17
    直した名前と、直さなかった名前が並んでいる。全部は直さなかったのだ
}
# speaker: eg_soha
古い名前が残った所には、布を巻いた跡があったそうです
# speaker: eg_hamdy
隠すためだったのか
# speaker: eg_soha
大事にするためだったのか
# speaker: narrator
二人の独り言が、珍しくそこで止まった。左右に分かれたまま、どちらも前を見て黙っている。
# speaker: heroine
# emotion: smile
どっちもじゃないかな。隠したくなるくらい、大事な椅子だったんだよ
# speaker: heroine
# reaction: heroine,teasing,music
古い名前で呼び合ってた頃の椅子だもん。……捨てられないよね
// ── アヌビス（第4問）
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_anubis
部屋のいちばん奥で、黒い山犬の像が伏せていた。
# speaker: narrator
担ぎ棒の付いた金の台の上で、耳をぴんと立て、前足をそろえてこちらを見ている。
# speaker: heroine
# reaction: heroine,happy,sparkle
# exhibit: eg_exhibit_cairo_gem_anubis # exhibit_focus: 0.50 0.42 0.27 0.58
# term: eg_term_anubis
わ、黒いわんちゃん……じゃなくて、アヌビスだ。お墓の神さまだよね
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_anubis
墓では、宝物庫の入口で外を向いて伏せていたの。王の眠る部屋と宝物庫を、両方見張っていたのよ
# speaker: heroine
アヌビスって、誰の子どもなのかなあ。……独り言だけど
# speaker: narrator
右の壁ぞいで、ソーハの背筋がほんの少し伸びた。
# speaker: eg_soha
それは、長い話になるわ
# speaker: eg_soha
# term: eg_term_osiris
# term: eg_term_isis
オシリスという神がいたの。妻はイシス。イシスには、ネフティスという妹がいた
# speaker: eg_soha
# term: eg_term_nephthys
ある夜、オシリスは、ネフティスを妻のイシスだと思いこんで……一夜を共にしたの
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
えっ
# speaker: eg_soha
# term: eg_term_set
ネフティスにも夫がいたの。オシリスの弟の、セトという、こわい神さま
# speaker: eg_soha
セトがこわくて、ネフティスは生まれた子を、すぐに捨ててしまった
# speaker: eg_hamdy
……ごほん
# speaker: narrator
左の壁ぞいで、ハムディが咳払いをした。
# speaker: eg_hamdy
それは、ギリシアの人が書いた話だ。エジプトの文書には、セトとネフティスの子だと書いたものもある
# speaker: eg_soha
でも、浮気の話のほうが、皆さまよく聞いてくださるのよ
# speaker: eg_hamdy
……ごほん
# speaker: heroine
# reaction: heroine,exasperated,sweat
まるで、三千年前の昼ドラだね
# speaker: eg_soha
イシスは、夫がネフティスと一夜を過ごしたことを、ある物で知ったの。何だと思う？

::: quiz eg_cairo_gem_anubis_garland
difficulty: medium
question: ギリシアのプルタルコスが書いた話では、オシリスは、妻イシスの妹ネフティスをイシスだと思いこんで、一夜を共にしました。イシスは、そのことを何で知ったのでしょう？
answer: ネフティスがはめていた、オシリスの指輪
answer: オシリスがネフティスのもとに置いていった、香りのある草の花輪
answer: 寝床に残っていた、ハヤブサの羽
correct: 2
hint: オシリスが置いていった物は、身に着けるものです。しおれる前は、いい香りがしました。
right: プルタルコスによると、イシスは、オシリスがネフティスのもとに置いていったメリロート（シナガワハギ。香りのある草）の花輪で、そのことを知りました。ネフティスは夫セトを恐れて、生まれた子を捨てました。イシスは犬たちに導かれてその子を探し出し、育てました。その子がアヌビスで、のちにイシスの守り役になった、とプルタルコスは書いています。エジプトの文書には、アヌビスをセトとネフティスの子とするものもあります。
wrong: 手がかりは、オシリスがネフティスのもとに置いていった、香りのある草（メリロート）の花輪でした。ネフティスが捨てた子を、イシスは犬たちに導かれて見つけ出し、育てました。その子アヌビスは、のちにイシスの守り役になった、とプルタルコスは書いています。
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
イシスは犬たちに導かれて、捨てられた子を探し出して、育てたの
# speaker: eg_soha
その子がアヌビス。大きくなって、イシスの守り役になったのよ
# speaker: heroine
# emotion: surprised
自分の夫が浮気してできた子を、育てたんだ……
# speaker: eg_soha
ええ。だからわたしは、この方の話がいちばん好きなの
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_anubis
見つかったとき、この方には亜麻の服が掛けてあった
# speaker: eg_hamdy
# term: eg_term_akhenaten
前の王アクエンアテンの時代の年が、書き入れてある服だ
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_anubis
# term: eg_term_lotus
# term: eg_term_cornflower
首には長い布が結んであったの。青いハスとヤグルマギクの花輪が付いた布よ
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
花輪……！
# speaker: heroine
アヌビスの生まれた話にも、花輪が出てきたよね。……それで、首に花輪を結んでもらってたんだ
# speaker: eg_hamdy
そんなふうに読んだ人の話は、聞いたことがない
# speaker: eg_soha
悪くない読み方ね
# speaker: eg_hamdy
……ごほん
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_anubis # exhibit_focus: 0.05 0.3 0.24 0.3
奥の宝物庫には、舟の模型が積んであった。どの舟も、舳先を西に向けていた
{ cond("item eg_cairo_up_boat held"):
    # speaker: narrator
    {heroine_name}は思わず、胸のバッグの上から、白い帆の舟をそっと押さえた。
    # speaker: heroine
    # emotion: smile
    うちの子は、今どっちを向いてるんだろう
- else:
    # speaker: heroine
    # emotion: smile
    舟に乗って、西へ行くんだね。アヌビスは、舟が出ていくのも見張ってたんだ
}
// ── 真ん中の独り言
# speaker: narrator
部屋の出口が近づいてきた。ハムディとソーハは、左右の壁ぞいで同時に足を止めた。
# speaker: narrator
{heroine_name}は、ちょうど二人の真ん中に立った。こちらに小さく親指を立ててみせてから、大きく息を吸う。
# speaker: heroine
# emotion: teasing
ハムディさんは、ソーハさんのことをどう思ってるのかなあ。……独り言だけど
# speaker: narrator
ハムディの肩が、ぴくりと動いた。ソーハの眉が、片方だけ上がった。
# speaker: eg_hamdy
その質問なら、毎朝されている
# speaker: eg_soha
そして毎朝、同じ答えが返ってくるの
# speaker: heroine
# reaction: heroine,surprised,question
え？
# speaker: narrator
ソーハが初めて顔を横に向けて、まっすぐハムディの顔を見た。
# speaker: eg_soha
この人は、わたしの夫です。結婚して二十六年になります
# speaker: eg_hamdy
……こちらが、妻です
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
ええええ！？
# speaker: eg_soha
タハリールの古い博物館にいたころ、一度、持ち場で夫婦げんかをいたしまして
# speaker: eg_hamdy
ツタンカーメンさまの前で
# speaker: eg_soha
団体のお客さまに、拍手をされました
# speaker: eg_hamdy
それからは、持ち場では他人どうしです
# speaker: eg_soha
独り言だけは、許すことにしたんです
# speaker: heroine
# reaction: heroine,shy,sweat
わたし、てっきり……両思いなのに、好きって言えない二人なんだと思ってた……
# speaker: eg_soha
両思いですよ。持ち場だから言わないだけ
# speaker: eg_hamdy
あなたが真ん中を歩きだしてから、わたしたちは、ずっと二人で話していたようなものです
# speaker: eg_hamdy
持ち場で話したのは、久しぶりでした
# speaker: narrator
ソーハはまた前を向いて、口だけを動かした。
# speaker: eg_soha
それで、そちらのお二人は？　……独り言ですけど
* [「旅の仲間です」と答える # option: gem_travel_mates]
    # speaker: eg_soha
    旅の仲間。いい言葉ね。わたしたちも、最初はそうでした
    # speaker: heroine
    # reaction: heroine,shy,blush
    今、「最初は」って言った？
* [「まだ、片方ずつ分け合う仲じゃないです」と答える # option: gem_not_yet]
    # speaker: heroine
    # reaction: heroine,shy,blush
    今、「まだ」って言った？
    # speaker: eg_hamdy
    ……ごほん
* [彼女のほうを見る # option: gem_look_at_her]
    # speaker: heroine
    # reaction: heroine,shy,sweat
    なんでこっちを見るの。答えるのは、そっちでしょ
    # speaker: eg_soha
    答えは、もう出たようなものね
-
{
- quiz_score == 4:
    # speaker: eg_hamdy
    持ち場の独り言に四つとも答えた人は、はじめてです
    # speaker: eg_soha
    ……今月では、ですけど
- quiz_score == 3:
    # speaker: eg_soha
    三つ正解。独り言を聞き取るのが、お上手ね
- quiz_score == 2:
    # speaker: eg_hamdy
    二つ正解。残りの答えは、また独り言を聞きに来てください
- else:
    # speaker: eg_soha
    独り言は聞き取りにくいものよ。とくに主人は、声が低いから
    # speaker: eg_hamdy
    ……ごほん
}
# speaker: narrator
二人は、黒い像の隣の持ち場へ戻っていった。ハムディは左、ソーハは右に立ち、背筋を伸ばしてまっすぐ前を見る。
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_guardians
入口の両脇に、黒い王の像が二体と、番の人が二人。
# speaker: narrator
四人とも、向かい合っているのかいないのか、分からない顔で立っていた。
// ── 終わり：一階のカフェ
# speaker: narrator
大階段を下りて、博物館のカフェで一休みした。
# speaker: narrator
しばらくすると、隣のテーブルに制服の二人が座った。休憩の時間らしい。
# speaker: narrator
# term: eg_term_tea
ハムディとソーハだった。二人は向かい合って座り、紅茶のグラスを置くなり、ものすごい早口のアラビア語で話しはじめた。
# speaker: narrator
ソーハが笑い、ハムディが手を振り回し、ソーハがまた笑う。
# speaker: heroine
# reaction: heroine,teasing_big,music
持ち場の外だと、あんなにしゃべるんだね
# speaker: heroine
# emotion: smile
朝から独り言で我慢してた分を、まとめて話してるんだね
# speaker: narrator
ソーハがこちらに気づいて、グラスを軽く持ち上げた。ハムディも、口ひげの下で今度ははっきりと笑った。
# speaker: narrator
{heroine_name}は窓のほうへ顔を向けた。そして、番の二人のように、前を見たまま口だけを動かした。
# speaker: heroine
# emotion: teasing
今日、一緒に来てよかったな
# speaker: heroine
# reaction: heroine,shy,blush
……今の、独り言だからね
-> END

// ───── 【差しこみ・訪問の後】クフ王の船の縫い目（SCENE_PLAN 7章。読み1の後、ギザのフィナーレの前だけ。2026-12-07）。
// 舟の腹は、ほどけば開く造りだと分かる。開けるかどうかは、ここでは決めない（ギザのフィナーレで、彼女が自分で決めて開ける。
// パン5のサイードの「ほどくときは、自分で決めてからにしろ」）。縫い目の結び目が、帆の綱の結び目と同じ（ギザで読む種）。
// ルクソールから戻って初めて来た道（北行きのBの後）では、ハーゼムから縫い目を聞いた後の言い方にする（cond。2026-12-07の点検 G2-02）。
// 事実：クフ王の船の板は、草の縄で綴じ合わせてあった。1,224の部品から何年もかけて組み直した（2026-12-14 に本筋の場面を書き直して、組み直しのクイズがなくなったので、ここで地の文で言う）。
// 出典は scenes/catalog.json（Wikipedia「Khufu ship」）。船の長さは「四十メートルを超える」とだけ書く。
=== eg_cairo_gem_hull ===
# scene
# at: scene eg_cairo_main_gem_battle
# priority: +1
# when: flag eg_letter_read_1
# until: done eg_cairo_finale_battle
# background: eg_bg_cairo_gem
# speaker: narrator
# term: eg_term_khufu_boat
帰る前に、二人はクフ王の船の展示室に寄った。
# speaker: narrator
薄暗い大きな部屋に、細長い木の船が一艘、まるごと浮かぶように置いてあった。長さは、端から端まで四十メートルを超える。
# speaker: narrator
大ピラミッドの脇の穴から、千二百を超える部品にばらされた状態で見つかり、何年もかけて組み直された船だという。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_gem_hull_001
これが、千二百もの部品に分かれてた船なんだ……。ばらばらだったのに、ちゃんと一艘の舟に戻ってる
# speaker: narrator
船の板は、草をよって作った縄で、縫うように綴じ合わせてあったという。
# speaker: heroine
# voice: eg_cairo_gem_hull_002
板と板を、縄で縫い合わせてたんだ。舟って、縫って作れるんだね
# speaker: narrator
{heroine_name}は胸のバッグから白い帆の舟を出して、手のひらの上でそっと裏返した。
# speaker: narrator
舟の腹の真ん中に、舳先から船尾まで、細い線が一本通っている。
# speaker: narrator
# photo: eg_album_c088 # photo_caption: 舟のおなかの縫い目
目をこらすと、それはただの線ではなかった。髪の毛ほどの細い縄で、小さな縫い目がいくつも並んでいる。
# speaker: narrator
ハーゼムの祖母の手紙には、にじまずに読めた言葉があった。「金は」「舟の腹」。
{ cond("done eg_luxor_special_b_train"):
    # speaker: narrator
    北行きのホームで見た、工房の注文帳の一行も思い出した。「2011年。上り1、船体の修理。縫い直し。弟子」
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_gem_hull_012
    これが、お弟子さんが縫い直した縫い目なんだ。こうして見ると、ほんとに細かいね
    # speaker: heroine
    # voice: eg_cairo_gem_hull_013
    前に振ったときは、何の音もしなかったけど……この縫い目をほどけば、おなかが開くんだよね
- else:
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_gem_hull_003
    縫い目だ……。この舟、おなかが縫い合わせてある
    # speaker: heroine
    # voice: eg_cairo_gem_hull_004
    前に振ったときは、何の音もしなかったけど……この縫い目をほどけば、おなかが開くのかな
}
* [「ほどいてみる？」 # option: untie_now]
    # speaker: heroine
    # emotion: serious
    # photo: eg_album_c089 # photo_caption: 今は、ほどかない
    # voice: eg_cairo_gem_hull_005
    ……ううん。今は、ほどかない
    # speaker: heroine
    # voice: eg_cairo_gem_hull_006
    開けたら、もう、ただの舟には戻れない気がするの。中に何があっても、なくても
* [「きれいな縫い目だね」 # option: neat_stitch]
    # speaker: heroine
    # emotion: smile
    # photo: eg_album_c090 # photo_caption: 帆の綱と同じ結び目
    # voice: eg_cairo_gem_hull_007
    でしょ。見て、端の結び目。帆の綱の結び目と、同じ結び方になってる
    # speaker: heroine
    # voice: eg_cairo_gem_hull_008
    一目ずつ、ぜんぶ同じ幅だよ。急いで縫った人の縫い目じゃないね
* [黙って、縫い目を数える # option: count_stitch]
    # speaker: narrator
    二人で、小さな縫い目を一つずつ数えた。三十を過ぎたあたりで、彼女が先に笑い出した。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_gem_hull_009
    数えても、何も分からないね。……でも、なんだか数えたくなる
-
# speaker: narrator
# photo: eg_album_c092 # photo_caption: 急がなくていいよね
彼女は舟を表に返して、帆の綱を指先でそっと直した。
# speaker: heroine
# voice: eg_cairo_gem_hull_010
四千五百年前の舟だって、ばらばらのまま穴の中で長いあいだ眠って、それから縫い直されて、ここまで来たんだもん
# speaker: heroine
# emotion: smile
# voice: eg_cairo_gem_hull_011
この子の縫い目も、ほどくのは急がなくていいよね
-> END
