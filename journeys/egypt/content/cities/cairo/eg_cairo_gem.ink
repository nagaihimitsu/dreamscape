INCLUDE modules.ink
-> DONE

// 大エジプト博物館の場所のファイル（本筋「向かい合う番人」と、差しこみ「クフ王の船の縫い目」）。
// 2026-12-14 に、本筋の場面を、前の版（修復家ヤヒヤとハディール、1958年の糊）に縛られずに一から書き直した
//   （ユーザーの依頼「他の台本もお願いします」。考古学博物館の書き直しの次。AGENTS.md「文章と言語」の同じ日の判断）。前の版は git の履歴にある。
// 場面のID（eg_cairo_main_gem_battle）は前からの内部の名前のまま。差しこみ eg_cairo_gem_hull は本筋の舟の話なので、前のまま残した。
// 流れ：案内（外。浮かせて据えたオベリスクの下に、ラメセス2世の名前）→ 観察 → 大広間の石の王 → 大階段の上の、ツタンカーメンの宝の部屋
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
description: ギザのピラミッドの近くの大きな博物館。ツタンカーメンの宝の部屋に、前を向いたまま独り言を言う番の人が二人いる。
image_asset: eg_img_cairo_gem
clues: eg_obs_cairo_gem_triangle eg_obs_cairo_gem_alabaster eg_obs_cairo_gem_entrance
:::

::: clue eg_obs_cairo_gem_triangle
observation: cairo_gem
kind: hotspot
title: 大きな三角の屋根
description: 建物の形は角を落とした三角形。国際設計競技で選ばれたアイルランドの建築家ヘネガン・ペンの設計で、賞金は25万ドルだった。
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
description: 大エジプト博物館は2025年11月1日に全面開館し、11月4日から通常の公開を始めた。11月4日は、ツタンカーメン王の墓が見つかった日。
:::

// ───── 旅の展示室の展示（2026-12-14）。写真は journey.data.json の tourism/catalog.json の assets、解説の出典は cairo.data.json の gallery/exhibits.json。
// 囲む所（# exhibit_focus:）の数は、写真の幅と高さを1とした割合。左の番人の像 0.06 0.18 0.19 0.67、右の番人の像 0.72 0.23 0.15 0.62、
// 開けた通り口と奥の厨子 0.28 0.18 0.34 0.62。玉座の、香油を塗る手 0.38 0.42 0.12 0.11、太陽と光の手 0.40 0.07 0.2 0.33、
// 名前の輪の列 0.64 0.23 0.15 0.17、二人 0.17 0.19 0.56 0.64。アヌビス 0.50 0.42 0.27 0.58、舟の模型 0.05 0.3 0.24 0.3。

::: exhibit eg_exhibit_cairo_gem_guardians
name: 王の番人の像（二体）
place: 大エジプト博物館
description: ツタンカーメン王の墓の前室で、王の眠る玄室へ続く封じた扉の両脇に立っていた、等身大の王の像です。見つけたカーターは「番人のように向かい合って立つ」と書きました。
description: 体は黒く、頭巾・腰布・サンダルは金。手に杖と棍棒を持ち、額に守りのコブラを付けています。
description: エジプトの人は、毎年の増水が残す肥えた泥の土地を「黒い土地」と呼びました。黒い像は、永遠の命やよみがえりを指すために選ばれた、と学者は読みます。
photo_note: 1923年の発掘報告書の図版です（封じた扉を開けた後。奥に金の厨子が見えます）
image: eg_img_cairo_gem_guardians
:::

::: exhibit eg_exhibit_cairo_gem_throne
name: 黄金の玉座
place: 大エジプト博物館
description: 木を金で覆い、色ガラス・ファイアンス・石をはめこんだ椅子です。背もたれに、王妃アンケセナーメンが小さな壺の香油を王ツタンカーメンの肩に塗る場面があります。王は椅子の背に腕をかけて、くつろいでいます。
description: 上の太陽の円盤はアテン神。光の筋の先が、人の手になっています。
description: 王の名前は「トゥトアンクアテン」から「トゥトアンクアメン」に、王妃の名前は「アンケセンパアテン」から「アンケセナーメン」に変わりました。玉座の名前の輪には、アテンを削ってアメンに直した物と、アテンのままの物が混ざっています。
description: 見つけたカーターは、この背もたれを「これまでエジプトで見つかった中で、いちばん美しい物」と書きました。
photo_note: 1923年の発掘報告書の図版です（背もたれの板）
image: eg_img_cairo_gem_throne_back
:::

::: exhibit eg_exhibit_cairo_gem_anubis
name: アヌビスの厨子
place: 大エジプト博物館
description: 黒い山犬の姿の神アヌビスが、担ぎ棒の付いたそりの上の、金張りの厨子に伏せています。墓の奥の宝物庫の入口で、外（西）を向いて、玄室と宝物庫を見張っていました。
description: 見つかったとき、体には亜麻の服（アクエンアテン王の治世7年の年の入った物）が掛けられ、首には、青いハスとヤグルマギクの花輪を付けた長い布が結んでありました。目は金・方解石・黒曜石、足の爪は銀です。
description: 奥の宝物庫には、舳先をみな西に向けた舟の模型が、黒い箱の上に積まれていました。
description: ギリシアのプルタルコスは、アヌビスを、オシリスとネフティスの一夜に生まれ、イシスに育てられた子として書きました。エジプトの文には、セトとネフティスの子とするものもあります。
photo_note: 1920年代の写真です（宝物庫の入口。布を掛けたアヌビスと奥の厨子、左に舟の模型）
image: eg_img_cairo_gem_anubis_treasury
:::

// ───── 観光案内（頭の札のない普通の knot。場面が最初に呼ぶ）。外の広場の、浮かせたオベリスク。
=== eg_cairo_gem_guide ===
# background: eg_bg_cairo_gem
# speaker: narrator
ギザのピラミッドから2キロほど。砂色の土地に、巨大な建物が斜めに横たわっていた。
# speaker: narrator
大エジプト博物館。正面の壁一面に、三角の模様が細かく並んでいる。
# speaker: heroine
# emotion: surprised
わ……。ピラミッドの隣に、もう一つ大きいのを建てちゃったんだね
# speaker: narrator
# term: eg_term_obelisk
正門の前に、一本のオベリスクが立っていた。台の上に、少しだけ浮かせて据えてある。
# speaker: heroine
# reaction: heroine,surprised,question
……浮いてる？
# speaker: narrator
{heroine_name}は台の脇にしゃがみこみ、首をかしげて、オベリスクの下をのぞいた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
見て、底にも何か彫ってある。……楕円の輪っかの中に、字が並んでる
# speaker: heroine
# emotion: happy
ラメセス2世の名前なんだって。下から見えるように、わざと浮かせて据えたんだって、ガイドブックに書いてあった
# speaker: heroine
# emotion: teasing
三千年、地面に置かれて、誰にも見られなかった所なのに。……今は、みんなにのぞかれてる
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
入口をくぐると、ガラスの屋根から光の落ちる大広間に出た。
# speaker: narrator
# term: eg_term_ramesses_ii
真ん中に、石の王が立っている。さっきの名前の持ち主、ラメセス2世。見上げると、首の後ろが痛くなる高さだ。
# speaker: heroine
# emotion: smile
名前の次は、本人の顔だね。……思ってたより、やさしい顔
# speaker: narrator
王の背中の向こうから、広い階段が何層も上へ続いていた。上りきった先で、ツタンカーメンの宝の部屋が始まった。
# speaker: narrator
どの部屋にも、金色の物が、ため息が出るほど並んでいる。人の頭の向こうに、黄金のマスクの青い縞が、ちらりと見えた。
# speaker: heroine
# reaction: heroine,happy,sparkle
……これ全部、一つのお墓から出たんだよね。一人の、王さまの
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_guardians
奥の広い部屋の入口で、{heroine_name}の足が止まった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_guardians
通り口の両脇に、黒い王の像が二体、向かい合って立っている。背丈は人と同じくらい。金の頭巾に、金の腰布。手に杖。
# speaker: narrator
その像のそれぞれの隣に、制服の番の人が、一人ずつ立っていた。左に、口ひげの男。右に、髪を布で包んだ女。二人とも背筋を伸ばし、まっすぐ前を見ている。
# speaker: heroine
# emotion: teasing
……番人が、四人いる
# speaker: heroine
# exhibit: eg_exhibit_cairo_gem_guardians # exhibit_focus: 0.06 0.18 0.19 0.67
ねえ、この像、どうして肌が黒いんだろう。王さまって、こういう色だったのかな
# speaker: eg_hamdy
# unnamed
……なぜ、黒いのか
# speaker: narrator
低い声だった。{heroine_name}が振り向くと、左の番の男は、まっすぐ前を見たままだった。口だけが、かすかに動いている。
# speaker: eg_soha
# unnamed
……当ててごらんなさい
# speaker: narrator
今度は、右から。女の番の人も、前を見たまま。
# speaker: heroine
# reaction: heroine,surprised,question
……今の、わたしに？
# speaker: eg_hamdy
# unnamed
独り言です
# speaker: eg_soha
# unnamed
独り言です

::: quiz eg_cairo_gem_black_guardians
difficulty: easy
question: ツタンカーメン王の墓で、王の眠る部屋の封じた扉の両脇に、向かい合って立っていた等身大の王の像。肌が黒く塗られています。黒が選ばれたわけとして、学者が挙げるのはどれでしょう？
answer: 墓の暗がりで、盗みに入った者を驚かせるため
answer: ナイルの増水が残す肥えた泥の色で、よみがえりを表すから
answer: 金の飾りを、いちばん明るく見せるため
correct: 2
hint: エジプトの人は、自分たちの国を、ある色の土地と呼びました。麦の育つ、土の色です。
right: エジプトの人は、毎年の増水が残す肥えた泥の土地を「黒い土地」と呼びました。その泥から作物が育つので、黒い石や黒く塗った像は、永遠の命やよみがえりを指すために選ばれた、と学者は読みます。この二体は、黒い体に、金の頭巾・腰布・サンダル。見つけたカーターは「番人のように向かい合って立つ」と書きました。
wrong: 黒は、毎年の増水が残す肥えた泥の色です。エジプトの人は、自分の国を「黒い土地」と呼びました。黒い像は、永遠の命やよみがえりを指すために選ばれた、と学者は読みます。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_hamdy
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    ……黒は、ナイルの泥の色
    # speaker: eg_soha
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    ……麦の育つ、土の色。……当たり、ですって。独り言ですけど
- else:
    # speaker: eg_hamdy
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    ……黒は、ナイルの泥の色
    # speaker: eg_soha
    # unnamed
    # exhibit: eg_exhibit_cairo_gem_guardians
    ……毎年の増水が置いていく、肥えた泥。麦の育つ、土の色
}
# speaker: narrator
{heroine_name}は、二人の顔を交互に見た。二人とも、目だけは決してこちらへ向けない。
# speaker: heroine
# emotion: teasing
# exhibit: eg_exhibit_cairo_gem_guardians # exhibit_focus: 0.28 0.18 0.34 0.62
……この像、ここで何を守ってたのかなあ。独り言だけど
# speaker: eg_hamdy
# unnamed
# exhibit: eg_exhibit_cairo_gem_guardians # exhibit_focus: 0.28 0.18 0.34 0.62
……封じた扉を。三千年
# speaker: eg_soha
# unnamed
# exhibit: eg_exhibit_cairo_gem_guardians # exhibit_focus: 0.28 0.18 0.34 0.62
……その奥で、王が眠っていた
# speaker: eg_hamdy
# unnamed
# exhibit: eg_exhibit_cairo_gem_guardians
……見つけた男は、こう書いた。「番人のように、向かい合って立つ」
# speaker: heroine
# reaction: heroine,teasing,music
……やっぱり。独り言なら、答えてくれるんだ
# speaker: narrator
{heroine_name}は、そっと二人の胸の名札を見比べた。
# speaker: eg_hamdy
# introduce: eg_hamdy
……名札は、ハムディ。番の者です。案内の者では、ありません
# speaker: eg_soha
# introduce: eg_soha
……ソーハ。同じく。番の者は、持ち場で、お客さまとおしゃべりをいたしません
# speaker: eg_hamdy
……ですから、独り言
# speaker: narrator
この広い部屋が、二人の持ち場らしかった。ハムディは左の壁ぞいを、ソーハは右の壁ぞいを、同じ速さで、ゆっくりと奥へ歩きだした。
# speaker: narrator
{heroine_name}が、こちらの袖を軽く引いて、小声になった。
# speaker: heroine
# emotion: teasing
……ねえ。気づいた？　あの二人、一回も、お互いの顔を見ない
# speaker: heroine
なのに、片方が言いかけたことを、もう片方が、ちゃんと続けるの
# speaker: heroine
# reaction: heroine,teasing_big,music
これは……何かある
* [「何かって？」と聞く # option: gem_what_thing]
    # speaker: heroine
    # emotion: teasing
    決まってるでしょ。好き同士なのに、言えないの。……持ち場だから
* [「考えすぎだよ」と言う # option: gem_overthinking]
    # speaker: heroine
    # emotion: teasing
    考えすぎじゃないよ。……見てて。たぶん、わたしが正しい
* [二人の横顔を、見比べる # option: gem_compare]
    # speaker: narrator
    見比べた。左と右で、二人は、同じ角度で、同じ所を見ていた。
    # speaker: heroine
    # reaction: heroine,teasing,music
    でしょ？
-
# speaker: heroine
# emotion: happy
決めた。わたし、真ん中を歩く。わたしが独り言を言えば、二人とも答えるでしょ。……それって、二人で話してるのと、同じだよね
// ── 白い箱（第2問）
# speaker: narrator
部屋の中ほどに、黒い木の枠に白い板をはめた箱が置いてあった。{heroine_name}は、ちょうど二人の真ん中で立ち止まった。
# speaker: heroine
ツタンカーメンって、自分のこと、何か書き残してないのかなあ。日記とか。……独り言だけど
# speaker: eg_hamdy
……見つけた人たちも、そう願った
# speaker: eg_soha
……最初の日。ろうそくの明かりで、この箱をのぞいた
# speaker: eg_hamdy
……中に、巻物が見えた
# speaker: eg_soha
……何だったと思う？

::: quiz eg_cairo_gem_linen_rolls
difficulty: medium
question: 1922年、ろうそくの明かりで初めて前室をのぞいたとき、カーターたちは、ある箱の中に巻いた物を見て「パピルスの巻物だ」と思いました。強い電灯で見直すと、何だったでしょう？
answer: 墓を造った職人たちの、日当の帳面
answer: 王が子どものころに、字を練習した板
answer: 王の腰布（下着）を、小さくきちんと巻いた包み
correct: 3
hint: 電灯の下で見ても、まだ少し巻物に似ていました。王が毎日、身に着ける物です。
right: カーターの報告書の前書きによると、ろうそくの明かりでは巻物に見えた物は、電灯の下で、巻いた亜麻の布だと分かりました。箱はもともと王の下着の箱で、腰布などの衣が、小さくきちんと巻いて入っていました。王の記録が出ると思った人たちは、がっかりした、とカーターは書いています。
wrong: 巻物に見えたのは、王の腰布（下着）を小さくきちんと巻いた亜麻の包みでした。電灯の下で見ても、まだ少し巻物に似ていた、とカーターは書いています。王の記録を期待した人たちは、がっかりしました。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    下着……！　当たっちゃった。当たりたくなかったけど
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    下着……！？　王さまの、パンツ？
}
# speaker: eg_hamdy
……腰布を、小さく、きちんと巻いて
# speaker: eg_soha
……見つけた人たちは、がっかりしたそうです。王の記録が出ると思ったのに
# speaker: eg_hamdy
……この墓から、王が何をしたかを書いた巻物は、出ていない
# speaker: heroine
# emotion: smile
でも、きちんと巻いてあったんだ。……誰かが、王さまの下着を、一枚ずつ丁寧に
# speaker: heroine
# emotion: teasing
日記より、そっちのほうが、ちょっと王さまのこと分かる気がする
# speaker: narrator
ハムディの口ひげが、ほんの少し動いた。笑ったのかもしれない。右の壁ぞいで、ソーハが、同じ所で、同じように口もとを押さえていた。
# speaker: heroine
# emotion: teasing
……ほらね
// ── 黄金の玉座（第3問）
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_throne
次のガラスの箱に、金の椅子が一脚、置いてあった。脚はライオンの脚。肘掛けに、翼を広げた蛇。
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.17 0.19 0.56 0.64
背もたれに、二人の人がいた。椅子に腰かけた若い王と、その前に立つ王妃。
# speaker: heroine
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.38 0.42 0.12 0.11
王妃さま、王さまの肩に、何してるのかなあ
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.38 0.42 0.12 0.11
……香油を。小さな壺から、肩に
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.17 0.19 0.56 0.64
……王は、椅子の背に腕をかけて、くつろいでいる
# speaker: eg_soha
……見つけた男は、この背もたれを、これまでエジプトで見つかった中で、いちばん美しい物、と書いた
# speaker: heroine
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.40 0.07 0.2 0.33
上の、光がいっぱい伸びてるお日さまは？　……光の先に、手みたいなのが付いてる
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.40 0.07 0.2 0.33
……アテン。光の先が、人の手になっている。二人に、光を届けている
# speaker: eg_soha
……足もとも、ご覧なさい。二人とも、サンダルを、片方ずつ
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
片方ずつ……！　一足を、二人で？
# speaker: eg_hamdy
……そう読む人も、いる
# speaker: narrator
{heroine_name}は、ガラスに顔を寄せたまま、横目でこちらを見た。
# speaker: heroine
# emotion: teasing
……わたしたちなら、何を片方ずつにする？
* [「イヤホン」と答える # option: gem_earphone]
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……ベタ。でも、嫌いじゃない
* [「傘」と答える # option: gem_umbrella]
    # speaker: heroine
    # emotion: teasing
    エジプトで？　雨、降らないよ。……日傘なら、半分入れてあげる
* [黙って、自分の靴を見下ろす # option: gem_shoes]
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    脱がなくていいから！　……ふふ。今の、ちょっと本気で考えたでしょ
-
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.64 0.23 0.15 0.17
……名前の輪を。二人の名前が、彫ってある
# speaker: eg_soha
……二人とも、途中で名前を変えた
# speaker: eg_hamdy
……王は、トゥトアンクアテン。アテンの、生きた似姿
# speaker: eg_soha
……それが、トゥトアンクアメン。アメンの、生きた似姿
# speaker: eg_hamdy
……王妃も。アンケセンパアテンから、アンケセナーメンへ
# speaker: heroine
# reaction: heroine,surprised,sparkle
信じる神さまがアテンからアメンに戻って、二人いっしょに、名前を変えたんだ
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.64 0.23 0.15 0.17
……では、この椅子の名前は、どうなっている

::: quiz eg_cairo_gem_throne_names
difficulty: medium
question: 黄金の玉座。王の名前は「トゥトアンクアテン」から「トゥトアンクアメン」に変わりました。玉座に彫られた名前の輪は、どうなっているでしょう？
answer: 全部「アメン」に直してあり、古い名前はどこにも残っていない
answer: 「アテン」を削って「アメン」に直した輪と、「アテン」のままの輪が混ざっている
answer: 名前の輪は、全部削られて、空っぽになっている
correct: 2
hint: お気に入りの椅子は、作り直しても、全部はやり直さなかったようです。
right: カーターは「名前の輪は、妙に混ざっている」と書きました。アテンの部分を削ってアメンに直した輪がある一方で、アテンのままの輪も残っています。光の手を伸ばす太陽アテンの絵も、そのままです。古い名前の残る所には、亜麻の布で包んだ跡があった、ともカーターは書いています。
wrong: 名前の輪は、全部は直していません。アテンを削ってアメンに直した輪と、アテンのままの輪が混ざっている、とカーターは書きました。光の手を伸ばす太陽アテンの絵も、そのままです。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_hamdy
    # exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.64 0.23 0.15 0.17
    ……直した名前と、直さない名前が、並んでいる
- else:
    # speaker: eg_hamdy
    # exhibit: eg_exhibit_cairo_gem_throne # exhibit_focus: 0.64 0.23 0.15 0.17
    ……直した名前と、直さない名前が、並んでいる。全部は、直さなかった
}
# speaker: eg_soha
……古い名前の残った所には、布を巻いた跡があったそうです
# speaker: eg_hamdy
……隠したのか
# speaker: eg_soha
……大事にしたのか
# speaker: narrator
二人の独り言が、珍しく、そこで止まった。左と右で、どちらも前を見たまま、黙っている。
# speaker: heroine
# emotion: smile
……どっちも、かな。隠したいくらい、大事だったんだよ。お気に入りの椅子
# speaker: heroine
# reaction: heroine,teasing,music
古い名前を呼び合ってた頃の椅子。……捨てられないよね
// ── アヌビス（第4問）
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_anubis
部屋のいちばん奥に、黒い山犬が伏せていた。担ぎ棒の付いた金の台の上で、耳をぴんと立て、前足をそろえて、こちらを見ている。
# speaker: heroine
# reaction: heroine,happy,sparkle
# exhibit: eg_exhibit_cairo_gem_anubis # exhibit_focus: 0.50 0.42 0.27 0.58
わ、黒いわんちゃん……じゃなくて、アヌビス。お墓の神さま、だよね
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_anubis
……宝物庫の入口で、外を向いて伏せていた。王の部屋と、宝物庫の、両方を見張って
# speaker: heroine
アヌビスって、誰の子どもなのかなあ。……独り言だけど
# speaker: narrator
右の壁ぞいで、ソーハの背筋が、ほんの少し伸びた。
# speaker: eg_soha
……それは、長い話
# speaker: eg_soha
……オシリスという神がいた。妻はイシス。イシスには、妹がいた。ネフティス
# speaker: eg_soha
……ある夜、オシリスは、ネフティスを、イシスだと思いこんで。……一夜を
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
えっ
# speaker: eg_soha
……ネフティスには、夫がいた。オシリスの弟の、セト。こわい人。だからネフティスは、生まれた子を、すぐに捨ててしまった
# speaker: eg_hamdy
……ごほん
# speaker: narrator
左の壁ぞいで、ハムディが咳払いをした。
# speaker: eg_hamdy
……それは、ギリシアの人が書いた話。エジプトの文には、セトとネフティスの子と、書いたものもある
# speaker: eg_soha
……浮気の話のほうが、皆さま、よく聞いてくださる
# speaker: eg_hamdy
……ごほん
# speaker: heroine
# reaction: heroine,exasperated,sweat
……三千年前の、昼ドラだ
# speaker: eg_soha
……イシスは、夫の一夜を、ある物で知った。……何で知ったと思う？

::: quiz eg_cairo_gem_anubis_garland
difficulty: medium
question: ギリシアのプルタルコスが書いた話では、オシリスは、妻イシスの妹ネフティスをイシスと思いこんで、一夜を共にしました。イシスは、それを何で知ったのでしょう？
answer: ネフティスがはめていた、オシリスの指輪
answer: オシリスがネフティスのもとに置いていった、香りのある草の花輪
answer: 寝床に残っていた、ハヤブサの羽
correct: 2
hint: 置いていった物は、身に着けるもの。しおれる前は、いい香りがしました。
right: プルタルコスは、イシスが、オシリスがネフティスのもとに置いていったメリロート（シナガワハギ。香りのある草）の花輪で知った、と書きます。ネフティスは夫セトを恐れて生まれた子を捨て、イシスは犬たちに導かれてその子を探し出し、育てました。その子がアヌビスで、イシスの守り役になった、と。エジプトの文には、アヌビスをセトとネフティスの子とするものもあります。
wrong: 手がかりは、オシリスがネフティスのもとに置いていった、香りのある草（メリロート）の花輪でした。捨てられた子を、イシスは犬たちに導かれて見つけて育て、その子アヌビスはイシスの守り役になった、とプルタルコスは書きます。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_soha
    ……花輪。香りの草の
- else:
    # speaker: eg_soha
    ……花輪です。香りの草の。置いていったの
}
# speaker: eg_soha
……イシスは、犬たちに導かれて、捨てられた子を探し出して、育てた。その子が、アヌビス。のちに、イシスの守り役になった
# speaker: heroine
# emotion: surprised
自分の夫の、浮気の子を……
# speaker: eg_soha
……ええ。だから、わたしは、この方の話がいちばん好き
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_anubis
……見つかったとき、この方には、亜麻の服が掛けてあった。前の王、アクエンアテンの時代の、年の入った服
# speaker: eg_soha
# exhibit: eg_exhibit_cairo_gem_anubis
……首には、長い布。青いハスと、ヤグルマギクの、花輪を付けて
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
花輪……！
# speaker: heroine
自分が生まれるきっかけになったのも、花輪で。……それを、首に結んでもらってたんだ
# speaker: eg_hamdy
……そう読んだ人は、聞いたことがない
# speaker: eg_soha
……悪くない
# speaker: eg_hamdy
……ごほん
# speaker: eg_hamdy
# exhibit: eg_exhibit_cairo_gem_anubis # exhibit_focus: 0.05 0.3 0.24 0.3
……奥の宝物庫には、舟の模型が積んであった。舳先を、みな、西に向けて
{ cond("item eg_cairo_up_boat held"):
    # speaker: narrator
    {heroine_name}は、思わず鞄の上から、白い帆の舟をそっと押さえた。
    # speaker: heroine
    # emotion: smile
    ……うちの子は、今、どっちを向いてるんだろう
- else:
    # speaker: heroine
    # emotion: smile
    舟で、西へ。……アヌビスが、出航の見張りもしてたんだね
}
// ── 真ん中の独り言
# speaker: narrator
部屋の出口が近づいた。ハムディとソーハは、左右の壁ぞいで、同時に足を止めた。
# speaker: narrator
{heroine_name}は、ちょうど二人の真ん中に立った。それから、こちらに小さく親指を立てて、大きく息を吸った。
# speaker: heroine
# emotion: teasing
……ハムディさんは、ソーハさんのこと、どう思ってるのかなあ。独り言だけど
# speaker: narrator
ハムディの肩が、ぴくりと動いた。ソーハの眉が、片方だけ上がった。
# speaker: eg_hamdy
……毎朝、同じことを聞かれる
# speaker: eg_soha
……毎朝、同じことを答える
# speaker: heroine
# reaction: heroine,surprised,question
……え？
# speaker: narrator
ソーハが、初めて首をめぐらせた。まっすぐ、ハムディの顔を見た。
# speaker: eg_soha
二十六年。夫です
# speaker: eg_hamdy
……こちらが、妻です
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
ええええ！？
# speaker: eg_soha
タハリールの古い館にいたころ、一度、持ち場で夫婦げんかをいたしまして
# speaker: eg_hamdy
ツタンカーメンさまの前で
# speaker: eg_soha
団体のお客さまに、拍手をされました
# speaker: eg_hamdy
それから、持ち場では、他人です
# speaker: eg_soha
独り言だけは、許すことにして
# speaker: heroine
# reaction: heroine,shy,sweat
わたし、てっきり……両思いなのに、言えない二人だって……
# speaker: eg_soha
両思いですよ。言わないのは、持ち場だから
# speaker: eg_hamdy
……あなたが真ん中を歩きだしてから、二人で、ずっと話していたようなものです。持ち場で。久しぶりに
# speaker: narrator
ソーハは、また前を向いた。そして、口だけを動かした。
# speaker: eg_soha
……そちらのお二人は？　独り言ですけど
* [「旅の仲間です」と答える # option: gem_travel_mates]
    # speaker: eg_soha
    ……旅の仲間。いい言葉。わたしたちも、最初はそれでした
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……「最初は」って、言った？　今
* [「まだ、片方ずつまでは」と答える # option: gem_not_yet]
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……「まだ」って、言った？　今
    # speaker: eg_hamdy
    ……ごほん
* [彼女のほうを見る # option: gem_look_at_her]
    # speaker: heroine
    # reaction: heroine,shy,sweat
    ……なんで、こっち見るの。答えるの、そっちでしょ
    # speaker: eg_soha
    ……答えは、出たようなもの
-
{
- quiz_score == 4:
    # speaker: eg_hamdy
    ……持ち場の独り言に、四つとも答えた人は、はじめてです
    # speaker: eg_soha
    ……今月は
- quiz_score == 3:
    # speaker: eg_soha
    ……三つ。独り言の聞き取りが、お上手
- quiz_score == 2:
    # speaker: eg_hamdy
    ……二つ。残りは、また独り言を聞きに来てください
- else:
    # speaker: eg_soha
    ……独り言は、聞き取りにくいもの。主人の声が、低いから
    # speaker: eg_hamdy
    ……ごほん
}
# speaker: narrator
二人は、もう一度、黒い像の隣へ戻っていった。ハムディは左、ソーハは右。背筋を伸ばし、まっすぐ前を見る。
# speaker: narrator
# exhibit: eg_exhibit_cairo_gem_guardians
通り口の両脇で、黒い王の像が二体と、番の人が二人。四人とも、向かい合っているのか、いないのか、分からない顔で立っていた。
// ── 終わり：一階のカフェ
# speaker: narrator
大階段を下りて、館のカフェで一休みした。
# speaker: narrator
しばらくして、隣のテーブルに、制服の二人が座った。休憩らしい。
# speaker: narrator
ハムディとソーハだった。向かい合って、紅茶のグラスを置くなり、二人は猛烈な早口のアラビア語で話しはじめた。ソーハが笑い、ハムディが手を振り回し、ソーハがまた笑う。
# speaker: heroine
# reaction: heroine,teasing_big,music
……持ち場の外だと、あんなにしゃべるんだ
# speaker: heroine
# emotion: smile
朝からの独り言のぶん、全部、まとめて話してるんだね
# speaker: narrator
ソーハが、こちらに気づいて、グラスを軽く持ち上げた。ハムディは、口ひげの下で、今度ははっきり笑った。
# speaker: narrator
{heroine_name}は、窓のほうへ顔を向けた。前を見たまま、口だけを動かす。
# speaker: heroine
# emotion: teasing
……今日、一緒に来てよかったな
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
帰る前に、二人は、クフ王の船の展示室に寄った。
# speaker: narrator
薄暗い大きな部屋に、細長い木の船が、まるごと一艘、浮かぶように置いてあった。端から端まで、四十メートルを超える。
# speaker: narrator
大ピラミッドの脇の穴から、千二百を超える部品にばらされて見つかり、何年もかけて組み直された船だという。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_gem_hull_001
これが、千二百の部品だった船……。ばらばらだったのに、ちゃんと、舟の顔してる
# speaker: narrator
船の板は、草をよった縄で、縫うように綴じ合わせてあったという。
# speaker: heroine
# voice: eg_cairo_gem_hull_002
板を、縄で縫ってたんだ。……舟って、縫えるんだね
# speaker: narrator
{heroine_name}は、胸のバッグから白い帆の舟を出して、手のひらの上で、そっと裏返した。
# speaker: narrator
# photo: eg_album_c088 # photo_caption: 舟のおなかの縫い目
舟の腹の真ん中を、舳先から艫まで、細い線が一本走っている。目をこらすと、それは線ではなかった。髪の毛ほどの縄が、小さな縫い目を並べていた。
# speaker: narrator
ハーゼムの祖母の手紙に、にじまずに残っていた字。「金は」「舟の腹」。
{ cond("done eg_luxor_special_b_train"):
    # speaker: narrator
    北行きのホームで見た、工房の注文帳の一行。「2011年。上り1、船体の修理。縫い直し。弟子」
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_gem_hull_012
    ……お弟子さんの縫い目。こうして見ると、ほんとに細かい
    # speaker: heroine
    # voice: eg_cairo_gem_hull_013
    振ったときは、何の音もしなかったのに。……この縫い目をほどけば、開くんだよね
- else:
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_gem_hull_003
    ……縫い目。この舟、おなかが縫ってある
    # speaker: heroine
    # voice: eg_cairo_gem_hull_004
    振ったときは、何の音もしなかったのに。……じゃあ、この縫い目をほどけば、開くのかな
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
    でしょ。……見て、端の結び目。帆の綱の結び目と、同じ結び方
    # speaker: heroine
    # voice: eg_cairo_gem_hull_008
    一目ずつ、ぜんぶ同じ幅。……急いで縫った人の縫い目じゃない
* [黙って、縫い目を数える # option: count_stitch]
    # speaker: narrator
    二人で、小さな縫い目を一つずつ数えた。三十を過ぎたあたりで、彼女が先に笑い出した。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_gem_hull_009
    数えても、何も分からないね。……でも、数えたくなる
-
# speaker: narrator
# photo: eg_album_c092 # photo_caption: 急がなくていいよね
彼女は舟を表に返し、帆の綱を、指先でそっと直した。
# speaker: heroine
# voice: eg_cairo_gem_hull_010
四千五百年前の舟だって、ばらばらのまま穴の中で眠って、それから縫い直されて、ここまで来たんだもん
# speaker: heroine
# emotion: smile
# voice: eg_cairo_gem_hull_011
この子の縫い目も、急がなくていいよね
-> END
