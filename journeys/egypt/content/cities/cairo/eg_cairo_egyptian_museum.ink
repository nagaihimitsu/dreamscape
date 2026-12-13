INCLUDE modules.ink
-> DONE

// タハリールのエジプト考古学博物館の場所のファイル（単位3「博物館」。物語の設計 3章「呪いの最終章」・4章の推理クイズB）。
// 2026-11-30 に作り直した（REWRITE_20261130.md 4章。反転の型 17「予定外の当事者が現れる：本当に決める人は別にいた」）。
// 流れ：案内（前庭のマリエットの墓。掃除係のイドリース）→ 推理クイズB・矛盾追及（相手エドマンド。第1問の後に資料を選ぶ。観察はない）。
// 地図に出るのはカイロの観光を二つ終えた後（頭の # when:。ルクソールの前でも後でもよい。結末の直前に寄らないように 2026-12-07 に緩めた）。
// エドマンドとは、この前庭で初めて会う（2026-12-07 の作り直しの段2で、王家の谷・北行きの列車の場面をやめた）。
// イドリースの片づけは「毎朝」と言わない（本筋の書き付け「毎朝、お返しします」と言葉を重ねない）。
// 場面の意図：
// - エドマンドは、三十年で初めて、本気で呪いを怖がっている。谷の後、小さな不運が続き、前庭に置いた最終章の原稿が三日続けて消えた。
//   扉に呪いがあったなら自分は呪われている、なかったならただの不運——どちらかを確かめてほしい。作家としては前者、本人としては後者を望む。
//   「知っていた」「本当は職人の本を書きたかった」の白状はしない（2章の決まり）。
// - 推理の一段：主張は「扉に呪いの言葉が刻まれ、開けた日にカーターたちが読んだ」。正しい資料は、エドマンド自身の第一章の年表で、
//   答え（呪いの文はなかった・カーターの「たわごと」）は書いていない。墓が開いた日（1922年11月29日）と、「呪いが見つかった」と書く新聞が
//   出た時（翌春、小説家の手紙の後）を比べると、開けた日に読まれた言葉が四か月だれにも書かれなかったことになる、で主張が崩れる。
// - 反転：原稿を消していたのは、マリエットの墓を片づける掃除係のイドリース（架空。墓の上の紙はごみ）。最終章は、ひまわりの種の包み紙になっていた。
//   本当に決める人は別にいた：イドリースが「呪いの本に名前は載せない」と言い、エドマンドは謝辞のために題を消す。「全部は書き直さない」の結末にしない。
// - 彼女のしくじり：怖がるエドマンドを笑ってしまい、彼の手帳の「不運」の欄に、サソリ・インク・原稿に続く四つ目として書かれる（謝る拍にはしない：
//   2回目の書き直しで、謝る代償は GEM・コプト・ルクソール神殿・メムノンだけにした）。種の袋の場面で、彼女は「五つ目」になりたくなくて笑わない。
// - 掃除係は架空のイドリース（スフィンクスの場面の実在の技師ハッサン・ラガブと名が重ならないように、2回目で替えた）。
// - 彼女の見せ場は、自分の口で頼むこと（段階4）。ハサンの話はハサンに読んでもらって、と頼む。
//   エドマンドも王家の谷へ行き、墓の番のハサンに職人の話を聞いている（谷で二人とは行き違い）。彼女が谷でハサンに会っていれば、名でつなぐ。
// - 最後の章は、墓を守る人（谷の職人の出勤簿・ハサン・イドリース）の話になる。
// - カーナーヴォン卿の死因は言わない（資料で書き方が違う）。「1923年4月、カイロで」まで。
// 事実の元：クイズの出典（文化 S02・S03）、Wikipedia「Curse of the pharaohs」（2026-11-30 に開いた：墓が開いた 1922年11月29日、
//   玄室 1923年2月16日、卿の死 1923年4月5日、コレッリの手紙は死の2週間前、その後「呪いが見つかった」という報道が出たが事実でなかった、
//   58人のうち8人）、sub E1 と Wikipedia「Egyptian Museum」（マリエットの墓、2021年の王のミイラの移送）、ルクソール調査の小話4（出勤簿）。
// イドリース・ひまわりの種・原稿が消えた件は、ゲームの架空【仮定】。

::: observation cairo_egyptian_museum
name: エジプト考古学博物館
description: タハリール広場の赤い博物館。前庭のマリエットの墓の前で、呪いの本を書く作家が、青い顔で最終章を広げている。
image_asset: eg_img_cairo_egyptian_museum
clues: eg_clue_cairo_museum_no_curse_text eg_clue_cairo_museum_corelli_letter eg_clue_cairo_museum_canary eg_clue_cairo_museum_saqqara_curse eg_clue_cairo_museum_mariette_grave eg_obs_cairo_museum_facade eg_obs_cairo_museum_moved_out
:::

::: clue eg_clue_cairo_museum_no_curse_text
observation: cairo_egyptian_museum
kind: document
title: 第一章の年表
description: エドマンドの原稿の束のいちばん下の一枚。1922年11月29日、ツタンカーメンの墓が開かれる。1923年2月16日、カーターが王の眠る部屋を開ける。卿が亡くなる2週間前、小説家コレッリの手紙が雑誌に載る。その後、「王の墓で呪いが見つかった」と書く新聞が出はじめる。1923年4月5日、卿が亡くなる。
:::

::: clue eg_clue_cairo_museum_corelli_letter
observation: cairo_egyptian_museum
kind: document
title: 雑誌の切り抜き
description: 卿が亡くなる2週間前、作家マリー・コレッリが、封じられた墓に入る者には「恐ろしい罰」があるとする古い本を引いた手紙を、ニューヨークの雑誌に載せた。
:::

::: clue eg_clue_cairo_museum_canary
observation: cairo_egyptian_museum
kind: document
title: カナリアの噂
description: カーターの家の鳥かごで、カナリアがコブラにやられた。王の額の飾りと同じコブラだと噂になった（1922年12月22日のニューヨーク・タイムズが伝えた話）。
:::

::: clue eg_clue_cairo_museum_saqqara_curse
observation: cairo_egyptian_museum
kind: document
title: 古い墓の呪いの文
description: 本物の墓の呪いの文は、ごくまれにある。古王国時代の私人の墓（サッカラのケンティカ・イケヒの墓など）にあり、墓を守る神官に向けたものらしい。
:::

::: clue eg_clue_cairo_museum_mariette_grave
observation: cairo_egyptian_museum
kind: document
title: 前庭の墓
description: 博物館の前庭に、博物館のもとを作ったフランス人マリエットの墓がある。生涯をかけて集めた品々のそばに葬られることを望み、1902年に博物館が今の場所へ移ったとき、墓も庭へ移された。
:::

::: clue eg_obs_cairo_museum_facade
observation: cairo_egyptian_museum
kind: hotspot
title: 赤い壁と入口のアーチ
description: 1895年の国際設計競技で、フランスの建築家マルセル・ドゥルニョンの案が選ばれた。館はアッバース・ヒルミー2世のもとで、1902年に開いた。
:::

::: clue eg_obs_cairo_museum_moved_out
observation: cairo_egyptian_museum
kind: hotspot
title: 王たちが出ていった扉
description: 2021年4月3日の夜、王18人と女王4人のミイラが、この館から文明博物館へ移った。金色の車22台が、王の治めた順に並んで、約5kmを走った。
:::

// ───── 観光案内（頭の札のない普通の knot。観光地の場面が最初に呼ぶ。段階3b）。前庭。
// 携帯の読み上げはしない。墓のことは、墓を掃除しているイドリースの口から出す（後の反転の前振り：「墓の上の物は、わたしが片づける」）。
=== eg_cairo_egyptian_museum_guide ===
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
タハリール広場の車の音を背に、赤い壁の建物の前に出た。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_egyptian_museum_guide_001
赤い博物館……。入口のアーチ、すごく細かい飾りだね
# speaker: narrator
# photo: eg_album_c198 # photo_caption: 胸像に囲まれた墓
前庭には細長い池があり、その脇の庭に、学者たちの胸像がずらりと並んでいた。胸像に囲まれて、墓がひとつ据えられている。
# speaker: narrator
# photo: eg_album_c199 # photo_caption: 墓の縁を掃くほうき
墓の石の縁を、ほうきを持った年配の男が、端から端まで掃いていた。飴の包み紙を一枚つまみ上げ、腰の袋に入れる。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_egyptian_museum_guide_008
博物館の庭に、お墓……？
# speaker: eg_cairo_museum_gardener
# unnamed
# term: eg_term_mariette
マリエットさん。この館の、いちばん最初の人だ
# speaker: eg_cairo_museum_gardener
# unnamed
集めた物のそばで眠りたい、と言った。だから、館が引っ越したとき、墓も一緒に引っ越してきた
# speaker: heroine
# emotion: worried
# term: eg_term_tutankhamun
# voice: eg_cairo_egyptian_museum_guide_009
でも、王さまたちのミイラは、もう別の博物館に行っちゃったんですよね。ツタンカーメンの宝も、ギザへ
# speaker: eg_cairo_museum_gardener
# unnamed
だから、わたしが番をする
# speaker: narrator
男はほうきの柄で、墓の縁をこつんと叩いた。
# speaker: eg_cairo_museum_gardener
# unnamed
墓の上に、物を置いていく人がいる。わたしが片づける。何度でもだ
# speaker: narrator
男の目が、墓の向こう側へ動いた。
# speaker: narrator
# photo: eg_album_c200 # photo_caption: 手帳とボールペンで押さえた原稿
低い石の縁に、紙の束が広げてある。風で飛ばないよう、紙の端を手帳とボールペンで押さえて、その前に男が一人、背中を丸めて座っていた。
# speaker: narrator
掃除係の男は小さく舌を鳴らし、ほうきを担いで、庭の奥へ歩いていった。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_egyptian_museum_guide_010
あの人、大丈夫かな……
->->

// ───── 推理クイズB・矛盾追及（battles/catalog.json の format: "B"、reasoning.roundIndex: 1）。knot の名前＝バトルID。
// 第1問（コレッリの手紙）→ 主張と資料（第一章の年表）→ 第2問（カーターは呪いを何と呼んだか。資料には書いていない）→ 第3問（58人のうち8人）
// → 反転（イドリースと、ひまわりの種の袋）→ 題を消す → 彼女の頼み。
=== eg_cairo_special_b_egyptian_museum ===
# scene
# title: 呪いの最終章
# when: count cairo_stories >= 2
# person: eg_edmund
# observe: cairo_egyptian_museum
-> eg_cairo_egyptian_museum_guide ->
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
# photo: eg_album_c201 # photo_caption: ボールペンを剣のように
声をかけると、男は跳ねるように振り向いた。手にしたボールペンを、短い剣のように構えている。
# speaker: eg_edmund
# introduce: eg_edmund
……なんだ、観光客か。脅かさないでくれたまえ。エドマンド。イギリスの、作家だ
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: eg_cairo_special_b_egyptian_museum_018
脅かしてないです。……あの、顔色が
# speaker: eg_edmund
寝ていない。三晩だ
# speaker: narrator
ツイードの上着が、ひと回り大きく見えた。中身のほうが縮んだらしい。
# speaker: eg_edmund
王家の谷を出た晩、靴の中にサソリがいた。……死んでいたがね。干からびて
# speaker: eg_edmund
宿では、ペンのインクが漏れた。原稿の、よりによって「扉」の字の上にだ
# speaker: eg_edmund
そして、この庭だ。ここに置いた最終章が、三日続けて消えた。茶を買いに立った、ほんの少しの間に。一枚残らず
# speaker: heroine
# emotion: worried
# voice: eg_cairo_special_b_egyptian_museum_019
風で、飛んだとか……
# speaker: eg_edmund
手帳で押さえていた。手帳は残って、原稿だけが消えた
# speaker: eg_edmund
三十年、呪いを書いてきた。一度も信じたことはない。……その報いが、今になって来ている気がするのだよ
# speaker: narrator
{heroine_name}の口もとが、ふっとゆるんだ。
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_special_b_egyptian_museum_020
ふふ。……呪いの本の作家さんが、呪いを怖がって——
# speaker: narrator
# photo: eg_album_c202 # photo_caption: 四つ目の不運
言い終わる前に、エドマンドは手帳を開いていた。ボールペンが、迷わず走る。
# speaker: eg_edmund
四つ。……通りすがりの二人に、笑われた
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_b_egyptian_museum_021
えっ。今の、不運に数えたんですか
# speaker: eg_edmund
数えるとも。サソリ、インク、原稿、そして君だ。呪いの本の作家は、根に持つ生き物でね
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_special_b_egyptian_museum_022
サソリと同じ欄は、ちょっと……
# speaker: eg_edmund
それで、だ。確かめてほしい。扉に呪いの言葉が本当にあったなら、わたしは呪われている
# speaker: eg_edmund
なかったなら……ただの、ついていない男だ
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_023
どっちだったら、いいんですか
# speaker: eg_edmund
分からん。作家としては前者だ。わたし個人としては、断然、後者だ
# speaker: eg_edmund
原稿は、今日中にロンドンへ送る約束でね。呪いがあったにせよ、なかったにせよ
{ cond("flag eg_luxor_tut_tomb_entered"):
    # speaker: heroine
    # voice: eg_cairo_special_b_egyptian_museum_024
    わたし、王家の谷で、ツタンカーメンのお墓に入りました
    # speaker: eg_edmund
    ……その後、何も起きていないか。靴の中は
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_special_b_egyptian_museum_025
    暑かったです。それと、帰りにマンゴーのジュースを飲みました。おいしかった
    # speaker: eg_edmund
    それは、呪いの逆だ
- else:
    # speaker: eg_edmund
    君たちは、王の墓には入らんことだ。……賢明な人間は、入らん
}
# speaker: eg_edmund
わたしの本の第一章は、一通の手紙から始まる。カーナーヴォン卿が死ぬ二週間前に、ニューヨークで載った手紙だ
# speaker: eg_edmund
誰が、何を書いたか。君たちに分かるかね

::: quiz eg_cairo_egyptian_museum_corelli_letter
difficulty: medium
question: 「わたしの本の第一章は、手紙から始まる」と作家は言います。1923年にカーナーヴォン卿が亡くなる2週間前、ニューヨークで何が掲載されたのでしょう？
answer: 読者みんなに、王の墓へ近づかないよう求めるカーターの手紙。
answer: すぐ下に呪いの言葉が書かれた、王の金の仮面の写真。
answer: 封じられた墓に入ると「恐ろしい罰」がある、と警告する小説家の手紙。
correct: 3
hint: 騒ぎを始めたのは、墓を掘った人ではなく、墓に行ったこともない書き手だった。
right: 卿が亡くなる2週間前、作家マリー・コレッリが、「封じられた墓に入る者には恐ろしい罰がある」とする古い本を引いた手紙を、ニューヨークの雑誌に載せました。これをきっかけに騒ぎが広がり、「王の墓で呪いが見つかった」という報道まで出ました。これは事実ではありませんでした。卿は1923年4月、カイロで亡くなりました。
wrong: 載ったのはカーターの手紙や写真ではなく、作家マリー・コレッリの手紙でした。「封じられた墓に入る者には恐ろしい罰がある」とする古い本を引いたもので、ここから騒ぎが広がりました。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_edmund
    そのとおり。墓に行ったこともない小説家だ。封じた墓に入る者には、恐ろしい罰がある、とね。わたしの同業者だよ
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_special_b_egyptian_museum_026
    掘った人じゃなくて、書く人から始まったんですね
- else:
    # speaker: eg_edmund
    小説家の手紙だよ。マリー・コレッリ。封じた墓に入る者には、恐ろしい罰がある、と書いた
    # speaker: eg_edmund
    墓に行ったこともない、わたしの同業者だ
}
# speaker: eg_edmund
だが、手紙は手紙だ。最終章の要は、扉にある
-> eg_cairo_special_b_egyptian_museum_claim ->
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_b_egyptian_museum_027
開けたその日に、読んだ……？
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_cairo_special_b_egyptian_museum_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_cairo_egyptian_museum
    # speaker: eg_edmund
    それは扉の字の話ではない。わたしが聞いているのは、開けたその日に、何が読まれたか、だ
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_special_b_egyptian_museum_028
    その日に……。日付の順に追える紙は、なかったかな
    -> stop
}
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
{heroine_name}が差し出したのは、原稿の束のいちばん下にあった一枚だった。端が茶色く、何度も書き足した跡がある。
# speaker: eg_edmund
……わたしの年表じゃないか。第一章の下書きの
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_029
はい。墓が開いたのが、11月の終わり。王の墓で呪いが見つかったって新聞が書くのは、次の年の春。小説家の手紙の後です
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_030
扉に書いてあって、開けた日に読んだなら……四か月も、誰も書かないかな
# speaker: narrator
# photo: eg_album_c203 # photo_caption: 一度も引き算をしなかった年表
エドマンドは年表の上で、指を一行目から下へ滑らせた。それから、もう一度、上から滑らせた。
# speaker: eg_edmund
四か月。……本を出すたびにこの年表を書き写してきて、一度も引き算をしなかった
# speaker: eg_edmund
だが、掘った本人は。カーターは、呪いを恐れていたはずだ。そうだろう？　ほかの誰よりも

::: quiz eg_cairo_egyptian_museum_tommy_rot
difficulty: easy
question: 作家は、あなたが見せた紙を見て顔をしかめます。「墓を開けた男は、さすがに呪いを恐れたはずだろう？」。ハワード・カーターは、呪いを何と呼んだのでしょう？
answer: 「本物の警告」。彼は二度と墓に戻らなかった。
answer: 「たわごと」、つまりばかげたこと。彼が感じたのは恐れではなく敬意だった。
answer: 「個人的なこと」。彼はそれについて話すのを拒んだ。
correct: 2
hint: 年表を思い出す。呪いの話を言い出したのは、墓の中にいた人だったか、墓に行ったこともない人だったか。
right: カーターは呪いの話をまったく信じず、「たわごと（tommy-rot）」と呼びました。そして「エジプト学者の気持ちは恐れではなく、敬意と畏れだ」と言っています。墓の中に呪いの文は彫られていませんでした。扉の呪いの言葉は、新聞の騒ぎの中で作られた話でした。
wrong: カーターは呪いを恐れて黙っていたのではありません。「たわごと（tommy-rot）」と呼び、エジプト学者の気持ちは恐れではなく敬意と畏れだ、と言いました。墓に呪いの文はありませんでした。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_edmund
    「たわごと」、か。……カーターが言うと、上品な悪口に聞こえるな
    # speaker: narrator
    # photo: eg_album_c204 # photo_caption: 何も書かずに下ろしたペン
    エドマンドは手帳を開いてボールペンを構え、それから、何も書かずに下ろした。
    # speaker: eg_edmund
    恐れではなく、敬意と畏れ。……わたしの本には、一度も出てこない言葉だ
- else:
    # speaker: eg_edmund
    「たわごと」。カーターは、そう呼んだそうだ。恐れではなく、敬意と畏れだ、と
    # speaker: narrator
    # photo: eg_album_c204 # photo_caption: 何も書かずに下ろしたペン
    エドマンドは手帳を開いてボールペンを構え、それから、何も書かずに下ろした。
}
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # voice: eg_cairo_special_b_egyptian_museum_031
    本物の呪いの文なら、サッカラで聞きました。もっと古い、役人さんたちのお墓に。墓を守る神官に向けて書いてあるって
    # speaker: eg_edmund
    ほう。それは使え——
    # speaker: narrator
    # photo: eg_album_c205 # photo_caption: 自分の口を押さえる
    言いかけて、エドマンドは自分の口を押さえた。人の墓の前で言う言葉ではない、と思い直したらしい。
}
# speaker: eg_edmund
よろしい。扉の字は、なかった。わたしの年表がそう言うなら、仕方がない
# speaker: eg_edmund
だが、人は死んだ。墓に入った者が、次々に。そこは動かんぞ

::: quiz eg_cairo_egyptian_museum_eight_of_58
difficulty: medium
question: 「いいだろう」と作家はため息をつきます。「だが、彼らは次々に死んだ。そうだろう？」。墓と石棺が開けられたときにいた58人のうち、12年以内に亡くなったのは何人でしょう？
answer: 8人。ほかの50人は、まだ生きていた。
answer: 40人。その多くが奇妙な事故で死んだ。
answer: 29人。ちょうど半分。
correct: 1
hint: 「次々に」と言えるかどうか。墓を開けた場にいた人を、亡くなった人だけでなく、全員で数えてみる。
right: ある研究によれば、墓と石棺を開けた場にいた58人のうち、12年以内に亡くなったのは8人だけで、ほかの人は皆、まだ生きていました。カーターは1939年に64歳で亡くなり、最初に墓に入った一人、卿の娘イヴリンは1980年まで生きました。「次々に死んだ」は、数えてみると成り立たない話でした。
wrong: 58人のうち、12年以内に亡くなったのは8人だけでした。ほかの50人はまだ生きていて、卿の娘イヴリンは1980年まで生きています。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_edmund
    五十八人のうち、八人。……残りの五十人は、まだ生きていた
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_special_b_egyptian_museum_007
    次々に、とは言えないですね
- else:
    # speaker: eg_edmund
    五十八人のうち、八人だ。残りの五十人は、まだ生きていた
}
# speaker: eg_edmund
最初に墓に入った一人、卿の娘は、1980年まで生きた。わたしの本では、二行で済ませた人だ
# speaker: narrator
# photo: eg_album_c206 # photo_caption: 上着の肩が元に戻る
エドマンドは、長い息を吐いた。上着の肩が、少しだけ元の大きさに戻った。
# speaker: eg_edmund
では、わたしは、ただの、ついていない男か
# speaker: heroine
# emotion: smile
# voice: eg_cairo_special_b_egyptian_museum_032
……はい。たぶん
{
- quiz_score == 3:
    # speaker: eg_edmund
    三つとも、か。わたしの半生が、昼前に片づいてしまったな
- quiz_score == 2:
    # speaker: eg_edmund
    二つ。残りの一つは、わたしが長年かけて間違えてきた分だと思っておこう
- else:
    # speaker: eg_edmund
    君たちも、呪いの話はさほど詳しくないらしい。……わたしと同じだ。少し安心した
}
# speaker: eg_edmund
ありがたい。……いや、待て。ありがたくない。では、原稿はどこへ消えた
# speaker: narrator
エドマンドは立ち上がり、原稿の束を手帳とボールペンで押さえ直した。
# speaker: eg_edmund
落ち着かん。茶を買ってくる。君たちの分もだ。……原稿を、見張っていてくれたまえ
# speaker: narrator
# leave: enemy
エドマンドが門の脇の売店へ歩いていくと、入れ違いに、庭の奥から、ほうきを担いだ男が戻ってきた。
# speaker: narrator
男はまっすぐ墓の縁へ来て、手帳をどけ、紙の束を、慣れた手つきでつかんだ。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_special_b_egyptian_museum_033
あっ、だめです！　それ……！
# speaker: narrator
# photo: eg_album_c207 # photo_caption: ぴんと張った最終章
{heroine_name}は思わず、束の反対の端をつかんだ。原稿が、二人の間でぴんと張った。
# speaker: eg_cairo_museum_gardener
# unnamed
墓の上の物は、わたしの係だ
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_special_b_egyptian_museum_034
ごみじゃないんです、本の、最後の章で……！
# speaker: eg_cairo_museum_gardener
# unnamed
置いていくたびに、わたしが片づける。今日で四日目だ
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_b_egyptian_museum_035
……四日？
# speaker: narrator
年配の男の腕は、細いのに、びくともしなかった。三千年分の墓の掃除をしてきたような腕だった。
# speaker: narrator
# photo: eg_album_c208 # photo_caption: 湯気のグラスを三つ
そこへ、エドマンドが戻ってきた。両手に、湯気の立つ小さなグラスを三つ。
# speaker: eg_edmund
……何を、している
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_special_b_egyptian_museum_036
呪いの……正体、かもしれません
# speaker: eg_cairo_museum_gardener
# unnamed
ここは、マリエットさんの墓だ。机じゃない
# speaker: eg_edmund
わ、わたしの最終章は。前の三日分は
# speaker: narrator
掃除係の男は、黙って上着のポケットに手を入れ、紙を丸めた三角の小袋を一つ出した。
# speaker: narrator
# photo: eg_album_c209 # photo_caption: ひまわりの種の三角の小袋
中には、殻つきのひまわりの種が詰まっている。袋の外側に、見覚えのある太い字が、斜めに読めた。
# speaker: narrator
# letter: note
最終章　扉の言葉
# speaker: narrator
エドマンドは、グラスを三つ持ったまま、長いことその袋を見ていた。
# speaker: narrator
# photo: eg_album_c210 # photo_caption: 口もとを押さえてこらえる
{heroine_name}は口もとを手で押さえて、こらえていた。目じりに、少し涙がにじんでいる。
# speaker: eg_edmund
……笑っていいぞ。今度は
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_b_egyptian_museum_037
笑いません。……五つ目に、数えられたくないので
# speaker: narrator
エドマンドが、ぷっと噴き出した。
# speaker: narrator
# photo: eg_album_c211 # photo_caption: 腰を折って笑う作家
一度噴き出すと止まらなくなったらしい。グラスの茶をこぼさないよう、腰を折って、声を上げて笑った。掃除係の男は、わけが分からないという顔で、それを見ていた。
# speaker: eg_edmund
わたしの書いた中で、いちばん役に立った頁だ。少なくとも、種がこぼれない
* [「すみません。もう、ここには置かせません」 # option: museum_apologize_gardener]
    # speaker: eg_cairo_museum_gardener
    # unnamed
    それなら、いい
* [ひまわりの種を、一粒もらう # option: museum_take_seed]
    # speaker: narrator
    手のひらを出すと、男は袋を傾けて、三粒落としてくれた。塩がきいていた。
    # speaker: eg_cairo_museum_gardener
    # unnamed
    殻は、墓の上に捨てるなよ
* [エドマンドに、茶のグラスを受け取りに行く # option: museum_take_tea]
    # speaker: eg_edmund
    すまん。手がふさがっているのを、忘れて笑っていた
    # speaker: narrator
    受け取ったグラスは、まだ熱かった。エドマンドの指先が、少し赤くなっていた。
-
# speaker: narrator
掃除係の男は、張っていた原稿の端から、やっと手を離した。{heroine_name}の手のひらに、紙の跡が赤く残っていた。
# speaker: eg_edmund
あなた、お名前は。……本の謝辞に書かせてほしい。三日続けて、わたしの呪いを片づけてくれた人として
# speaker: eg_cairo_museum_gardener
# unnamed
本の名前は
# speaker: eg_edmund
『ツタンカーメンの呪い』
# speaker: eg_cairo_museum_gardener
# unnamed
載せない。マリエットさんの墓の番が、呪いの本に、名前を
# speaker: narrator
男は首を横に振り、ほうきを持ち直した。もう話は済んだ、という背中だった。
# speaker: eg_edmund
……では、呪いの本でなければ？
# speaker: narrator
男は、振り返った。
# speaker: eg_cairo_museum_gardener
イドリース。……綴りは、こう
# speaker: narrator
# photo: eg_album_c214 # photo_caption: 二つの文字で書いた名前
イドリースは、エドマンドの手帳を取って、自分で名前を書いた。アラビア文字と、ぎこちないローマ字と、両方で。
# speaker: narrator
# photo: eg_album_c215 # photo_caption: 題に二本の線
エドマンドは原稿のいちばん上の一枚を抜き、表題の『ツタンカーメンの呪い』に、ボールペンで二本の線を引いた。下に、小さく「題、未定」と書く。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_b_egyptian_museum_038
題、変えちゃうんですか？　出版社の人は……
# speaker: eg_edmund
泣くだろうな。だが、謝辞に載る人が、呪いの本は嫌だと言うのだから、仕方がない
# speaker: eg_edmund
最後の章は、墓の番をする人の話にする
# speaker: eg_edmund
サソリに刺されて休んだ三千年前の職人と、それを教えてくれた谷の墓の番と、この庭のイドリースだ
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: eg_cairo_special_b_egyptian_museum_039
    谷の墓の番って……ハサンさん、ですか
    # speaker: eg_edmund
    知っているのか。……そう、ハサンだ。わたしの質問に、三つに一つしか答えん男だ
}
{ cond("done eg_luxor_special_b_deir_el_medina"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_special_b_egyptian_museum_040
    職人さんの話なら、もう一つあります。西岸の村の跡で、村の劇団の人たちが、劇の稽古をしてて
    # speaker: heroine
    # voice: eg_cairo_special_b_egyptian_museum_041
    穀物が届かなくて、職人さんたちが「私たちは飢えている」って叫んだ記録。役者さんたち、声をそろえて言ってました
    # speaker: eg_edmund
    ……書記が残した、あの座り込みか。名前しか、知らなかった
    # speaker: narrator
    # photo: eg_album_c216 # photo_caption: 今度は、ペンを下ろさずに
    エドマンドは手帳を開いた。今度は、ボールペンを下ろさずに書いた。
}
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_b_egyptian_museum_010
エドマンドさん。一つ、お願いしてもいいですか
# speaker: eg_edmund
聞こう
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_042
谷の墓の番の人の話を書くなら、送る前に、その人に読んでもらってください。あの人の話だから
# speaker: eg_edmund
今日中に送る約束なんだがね
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_012
はい。それでも、お願いします
# speaker: narrator
# photo: eg_album_c217 # photo_caption: 二つの名前に二重の丸
エドマンドは長いこと彼女を見て、それから、イドリースの名前の下に、谷の墓の番の名前を書いた。二つの名前に、二重の丸がついた。
# speaker: eg_edmund
ハサンに読ませる。イドリースにもだ。……イドリースは英語が読めんそうだから、わたしが読んで聞かせる。一章、まるごと
# speaker: eg_edmund
締め切りは、呪いより怖いが……まあ、遅れるのも予定のうちだ。寝台車の乗務員が、そう言っていた
# speaker: narrator
# leave: enemy
# photo: eg_album_c218 # photo_caption: 墓に帽子を持ち上げて
エドマンドは原稿を小脇に抱え直し、マリエットの墓に、帽子を持ち上げる仕草だけして、門の方へ歩いていった。
# speaker: narrator
墓の縁には、もう一枚の紙も残っていなかった。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_special_b_egyptian_museum_043
題、何になるんだろう。……決まったら、読んでみたいな
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_special_b_egyptian_museum_044
あ、手帳の不運の欄。わたし、まだサソリの隣だ
-> observe ->
-> END

=== eg_cairo_special_b_egyptian_museum_claim ===
# background: eg_bg_cairo_egyptian_museum
# speaker: eg_edmund
最終章の要は、これだ。墓の扉には、王の眠りを妨げる者への、呪いの言葉が刻まれていた
# speaker: eg_edmund
開けたその日に、カーターたちは、それを読んだのだ。だから、わたしの靴にサソリが入る
->->

=== eg_cairo_special_b_egyptian_museum_press ===
# background: eg_bg_cairo_egyptian_museum
# speaker: eg_edmund
読んだからこそ、新聞が書いたのだ。王の墓で呪いが見つかった、とね。新聞は、飛ぶように売れた
# speaker: eg_edmund
卿が死んだのは1923年4月、ここカイロでだ。扉の言葉がなければ、話がつながらん
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_press_002
その新聞が書いたのは……いつ、だったんだろう
->->
