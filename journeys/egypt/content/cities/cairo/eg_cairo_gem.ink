INCLUDE modules.ink
-> DONE

// 大エジプト博物館の場所のファイル（2026-11-30 に作り直した。REWRITE_20261130 4章：型 8「言い過ぎて嫌われる」。4回目の直しで、審判の枠と、クイズを言い合いの武器にする形をやめた）。
// 流れ：案内（外の広場から入口まで）→ 観察（正面の壁・入口の屋根）→ クイズ（大階段の像の前で、修復家ヤヒヤと若い同僚ハディール）。
// 場面の意図：
// - 入り方（2回目の直し）：判事・審判の枠はやめた（インド編のシティ・パレスなどと重なるため）。言い合う二人の紙挟みが落ち、
//   彼女が受け止めて「一本なら、貸せますよ」と手を貸す。明かりと紙挟みを持たされているうちに、気づけば口を出している。見物の拍手は置かない。
// - 驚かせたい所は二つ。①明かりを持つだけの彼女が、指の跡に心を持っていかれて、聞かれてもいないのに「消しゴムみたい」と言い過ぎる所
//   （それがハディールのここでのあだ名だった）。②像の裏に、六十年前の修理の人の鉛筆の字「仮に留めた。外してくれ。耳を落とすな」が出る所。
// - 結論は二人のどちらの案でもない。ヤヒヤの「残す」は、跡の本人が外せと書いていたので外れる。ハディールの「ただの古い糊」も、
//   次の人を待っていた仕事だったので外れる。答えは二人の外（六十年前の人）から来る。ヤヒヤが「怖いまま、やります」と外すと決める。
//   書類に書き足す形・仕事に戻る背中の形では締めない。彼女がガラスに映った自分の顔を見て終える。
// - 彼女の代償：謝るが、許されない。ハディールは返事をせず、最後に鏡を持とうとする申し出も断る。
//   結末は、彼女が一人で言った言葉を抱えて階段を上る形（ほかの3本の「つれなくして半分許す」とは違う形にした）。
//   仲直りを贈り物で済ませない（バイブル 10）。最後の「お菓子を渡すのは違うよね」で、それを彼女自身が言う。
// - 謎として残すもの：「M」が誰だったか。名前は出さない。
// - 【仮定】1958年の修理の糊と、耳の裏の鉛筆の書き込み「仮に留めた……M」は、この場面のための作り話（像も架空）。
//   実在の修理の記録や、GEM の展示品の来歴として書かない。
// - クイズは言い合いの武器にしない。1（ラムセス2世は六つに割れて見つかった）は、糊を測るあいだ手の空いたヤヒヤが彼女にする話で、
//   彼の手帳（手の絵）の訳を見せる。2（隕石の鉄）は、ハディールが「手より中身」と言う自分の好みの話。
//   3（クフ王の船は、昔の造り方を学んでから組み直した）で、二人とも裏を見ていなかったと気づく。
// - 「息をかけないで」はコプト地区の場面にだけ置く（こちらでは言わせない）。体に残る跡（袖の粉）も置かない。
// - ヤヒヤの「動かした人の手も、像の一部です」は、文明博物館のデートが呼び返す（残す）。案内の「運んだ人たち」も同じ。
// - ヤヒヤ・ハディール・名前の欠けた役人の像・「M」は架空。実在の修復家とつながない。修復室の中は描かない（展示の前で話す）。
//   呪いの話はここでは出さない（タハリールの推理クイズB）。
// 事実の元：クイズの出典（main M1・M5・M6、Statue of Ramesses II の「2006年に汚染と振動を避けて移した」）と、
//   Wikipedia「Grand Egyptian Museum」（ガラスの屋根の大広間、大階段に60を超える展示、大階段の上からピラミッドが見える、正門の吊り下げオベリスク）。

::: observation cairo_gem
name: 大エジプト博物館
description: ギザのピラミッドの近くの大きな博物館。大階段で、古い修理の跡をめぐって言い合う修復家二人に、手を一本貸す。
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

// ───── 観光案内（頭の札のない普通の knot。観光地の場面が最初に呼ぶ。段階3b）。外の広場。
=== eg_cairo_gem_guide ===
# background: eg_bg_cairo_gem
# speaker: narrator
ギザのピラミッドから2キロほど。砂色の土地に、巨大な建物が斜めに横たわっていた。
# speaker: narrator
大エジプト博物館。正面の壁一面に、三角の模様が細かく並んでいる。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_gem_guide_001
わ……。ピラミッドの隣に、もう一つ大きいのを建てちゃったんだね
# speaker: narrator
# term: eg_term_obelisk
正門の前には、一本のオベリスクが、台の上に少し浮かせて据えてあった。
# speaker: narrator
# photo: eg_album_c066 # photo_caption: 三千年ぶんの石の、おなか
{heroine_name}は台の脇にしゃがみこみ、首をかしげて、下をのぞいた。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_gem_guide_005
やっぱり、のぞける。……三千年ぶんの石の、おなか
# speaker: narrator
入口の長い屋根の下を、人の列がゆっくり進んでいく。団体の小旗、制服の子どもたち、ベビーカー。
# speaker: heroine
# voice: eg_cairo_gem_guide_003
ここにある物って、みんな、どこかから運ばれてきたんだよね。古い博物館とか、遠くの遺跡の倉とか
# speaker: narrator
# photo: eg_album_c067 # photo_caption: 光を通す石の壁を見上げる
彼女は立ち上がって、膝の砂を払った。列の先の、光を通す石の壁を見上げる。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_gem_guide_004
運んだ人たち、大変だったろうな。……中、早く見たい
->->

// ───── クイズ（本筋。battles/catalog.json の eg_cairo_main_gem_battle の storyId）。1本の流れ。
// ハディールは名乗るまで呼び名（# unnamed）。ヤヒヤが彼女の名を呼んでからは eg_hadeel。
=== eg_cairo_main_gem_battle ===
# scene
# title: 明かりを持つ人
# on_done: count cairo_stories
# person: eg_yahya
# observe: cairo_gem
-> eg_cairo_gem_guide ->
-> observe ->
# background: eg_bg_cairo_gem
# speaker: narrator
# leave: enemy
入口の大広間は、ガラスの屋根から光が落ちて、外と変わらないほど明るかった。
# speaker: narrator
# term: eg_term_ramesses_ii
# photo: eg_album_c068 # photo_caption: 三階建てほどの王
その真ん中に、石の王が立っている。ラムセス2世。見上げると、首の後ろが痛くなる高さだ。
# speaker: heroine
# emotion: surprised_big
# voice: eg_cairo_main_gem_battle_001
大きい……。三階建ての家くらい、ありそう
# speaker: narrator
王の背中の向こうから、広い階段が何層も上へ続いていた。段の脇に、像や石の棺が、上る人を見送るように並んでいる。
# speaker: narrator
階段の中ほどで、一体の像のまわりにだけ、低い綱が張ってあった。腰かけた役人の像だ。名前を彫った所が、欠けている。
# speaker: narrator
綱の内側で、白衣の二人が像の頭のあたりをのぞきこんでいた。小声のアラビア語が、だんだん早口になっていく。
# speaker: narrator
# photo: eg_album_c069 # photo_caption: 綱の内側の白衣の二人
年上の男は、細い明かりを像の耳に当てたまま、ゆっくり首を振っている。若い女性は、片手に拡大鏡、片手に紙挟み、脇に携帯を挟んで、何かを言い返していた。
# speaker: narrator
# se: paper_drop
紙挟みが、若い女性の手から滑った。
# speaker: narrator
# photo: eg_album_c070 # photo_caption: セーフ
{heroine_name}は思わず手すりから身を乗り出して、綱の外で、それを受け止めた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_cairo_main_gem_battle_019
わっ……と。セーフ
# speaker: eg_hadeel
# unnamed
……ありがとう。手が、三本あればいいのに
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_gem_battle_020
一本なら、貸せますよ
# speaker: narrator
言ってから、{heroine_name}は自分で少し驚いた顔をした。若い女性は、彼女の顔と、自分の両手を見比べた。
# speaker: eg_hadeel
# unnamed
じゃあ、それを持っていてください。綱の外から。落とさないで
# speaker: eg_yahya
# reaction: enemy,sigh
ハディール。お客さまの手を、借りない
# speaker: eg_hadeel
借ります。三週間、二人の手で足りなかったんですから
# speaker: narrator
年上の男は、困った顔でこちらに頭を下げた。まくった袖の下の腕に、細かい傷が白く残っている。
# speaker: eg_yahya
# introduce: eg_yahya
ヤヒヤといいます。ここで、古い物の修理をしています。彼女はハディール。三か月前に来ました
# speaker: eg_hadeel
三か月と、四日です
# speaker: narrator
# photo: eg_album_c071 # photo_caption: 白い四角が二つ
紙挟みには、書類が一枚。四角が二つ。「外す」と「残す」。どちらにも、まだ印はない。
# speaker: eg_hadeel
明日の朝、この像を修復室へ運ぶ。その前に、どちらかに印を付けないといけない
# speaker: narrator
ハディールが、拡大鏡で像の左の耳を示した。耳のつけ根に、茶色い筋が一本、ぐるりと走っている。筋のまわりの石だけが、白く粉を吹いていた。
# speaker: eg_hadeel
六十年くらい前の、ただの古い糊です。硬くなって、まわりの石を引っぱっている。このままだと、十年で耳が落ちます
# speaker: eg_yahya
外す前に、よく見てください。糊の中を
# speaker: narrator
# photo: eg_album_c072 # photo_caption: 親指の跡
ヤヒヤが、明かりの向きを少し変えた。{heroine_name}は紙挟みを胸に抱えたまま、つま先で伸び上がって、茶色い筋をのぞいた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_cairo_main_gem_battle_021
……指の跡。親指、かな。途中で、すべってる
# speaker: eg_yahya
誰かが、糊が固まるまで、この耳を押さえていた。すべったのは、たぶん、腕がしびれたからです
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_gem_battle_022
どれくらい、押さえてたんだろう
# speaker: eg_yahya
分かりません。名前も、どこにも書いていない
# speaker: eg_hadeel
明かりを持っていて。わたしは、糊の厚さを測るので
# speaker: narrator
# photo: eg_album_c073 # photo_caption: 手が二本とも、ふさがる
ヤヒヤの明かりが、{heroine_name}の手に移った。気がつくと、紙挟みは脇に、明かりは右手に。彼女の手は二本とも、ふさがっていた。
# speaker: narrator
ハディールが糊を測るあいだ、ヤヒヤは手が空いた。手すりにもたれて、下の広間の、石の王を見下ろす。
# speaker: eg_yahya
待つあいだ、一つ聞いてもいいですか。……あの王は、最初、どこで、どんな姿で見つかったと思いますか

::: quiz eg_cairo_gem_ramesses_moves
difficulty: easy
question: 「この王は、三度引っ越しました」と、修復家がラムセス2世を見上げて言います。この像は、最初はどこで見つかったのでしょう？
answer: 王家の谷の墓の中で、暗がりに立っていた。
answer: ここより南の古い都メンフィスで、6つに割れていた。
answer: ナイルの島の上で、半分水に沈んでいた。
correct: 2
hint: 王家の谷は、王を葬る谷。この像が最初に眠っていたのは、人が暮らし、神殿の建っていた町のほう。
right: 1820年、古都メンフィス（いまのミト・ラヒーナ）で6つに割れて見つかりました。1955年にカイロの中央駅の前の広場へ立てられ、排気と振動を避けて2006年にギザへ、2018年に大エジプト博物館の大広間へ。三千年の王は、この70年ほどで三度引っ越しました。
wrong: 像は王家の谷でもナイルの島でもなく、古都メンフィス（いまのミト・ラヒーナ）で6つに割れて見つかりました。その後、カイロの駅前広場、ギザの仮置き場、いまの大広間と、三度引っ越しています。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_yahya
    そうです。古い都の、メンフィスで。六つに割れて、土の中にいました
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_main_gem_battle_023
    # photo: eg_album_c074 # photo_caption: 割れていた王を見下ろす
    割れてたんですか。あんなに、まっすぐ立ってるのに
- else:
    # speaker: eg_yahya
    古い都の、メンフィスです。六つに割れて、土の中にいました
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_main_gem_battle_024
    # photo: eg_album_c074 # photo_caption: 割れていた王を見下ろす
    六つに……。あんなに、まっすぐ立ってるのに
}
# speaker: eg_yahya
割れた石をつないだ人がいる。立たせた人がいる。ここまで運んだ人がいる
# speaker: eg_yahya
動かした人の手も、像の一部です。わたしが手帳に描いているのは、それです
# speaker: narrator
# photo: eg_album_c075 # photo_caption: 手の絵ばかりの手帳
ヤヒヤが手帳を開いて見せた。頁には、手の絵ばかりが並んでいる。筆を持つ指。継ぎ目を押さえる親指。顔は、一つもない。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_gem_battle_025
全部、手……。顔は、描かないんですか
# speaker: eg_yahya
顔は、描けません。手は、正直なので
# speaker: eg_hadeel
明かり、下がってます
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_main_gem_battle_026
あっ、ごめんなさい
# speaker: narrator
ハディールは糊に細い針を当てたまま、目を上げずに言った。
# speaker: eg_hadeel
わたしは、手より中身です。何でできているか、のほう
# speaker: eg_hadeel
……この館の、ツタンカーメンの展示室に、金の柄の短剣が一本あります。あの王の時代、鉄はとても珍しかった
# speaker: eg_hadeel
その刃の鉄は、どこから来たと思いますか

::: quiz eg_cairo_gem_meteorite_dagger
difficulty: easy
question: 「この館に、ツタンカーメンの墓から出た小さな短剣があります」と若い修復家が言います。「彼の時代、鉄は珍しかった」。その鉄はどこから来たのでしょう？
answer: 隕石から。空から落ちてきた鉄。
answer: 神官だけが知っていた、砂漠の秘密の鉱山から。
answer: ピラミッドを造った働き手たちの、鉄の道具から。
correct: 1
hint: この時代の人は、地面の下の石から鉄を取り出すやり方を、まだよく知らなかった。
right: 2016年の分析で、刃は鉄にニッケルが約11%、コバルトが0.6%混じり、隕石の鉄と同じ成分だと分かりました。空から落ちた鉄を、人が鍛えた刃です。短剣は大エジプト博物館に展示されています。
wrong: 鉄は砂漠の鉱山や道具から来たのではありません。刃にはニッケル約11%・コバルト0.6%が混じり、隕石の鉄と同じ成分でした。空から落ちた鉄を鍛えた刃です。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_hadeel
    はい。空からです。落ちてきた石の鉄を、誰かが叩いて、刃にした
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_main_gem_battle_027
    空から来た物で、刃を……。作った人、どきどきしただろうな
- else:
    # speaker: eg_hadeel
    空からです。隕石の鉄。落ちてきた石を、誰かが叩いて、刃にした
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_main_gem_battle_009
    空から……。作った人、何を考えながら叩いたんだろう
}
# speaker: eg_hadeel
ニッケルが、たくさん混じっていたんです。中身を調べたら、来た所が分かった
# speaker: eg_hadeel
……この糊も、中身は分かっています。もう、もたない
# speaker: narrator
ヤヒヤは何も言わずに、手帳の親指の絵を指でなぞった。
# speaker: narrator
{heroine_name}は明かりを、もう一度、耳のつけ根へ向けた。すべった親指の跡が、光の輪の中に浮かんだ。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_gem_battle_028
……わたしなら、残します
# speaker: narrator
二人が、同時にこちらを見た。誰も、彼女に聞いてはいなかった。
# speaker: heroine
# voice: eg_cairo_main_gem_battle_029
だって、この人、腕がしびれるまで耳を押さえてたんですよ
# speaker: heroine
# voice: eg_cairo_main_gem_battle_030
それを、新しく来た人が、きれいにしたいからって外しちゃうのは……消しゴムみたいで、悲しいです
# speaker: narrator
# pause: 800
階段を上っていく人たちの足音だけが、しばらく続いた。
# speaker: narrator
# photo: eg_album_c077 # photo_caption: 手袋を、片方ずつ
ヤヒヤが、目を閉じた。ハディールは手袋を、片方ずつ、ゆっくり外した。
# speaker: eg_hadeel
……消しゴム
# speaker: eg_hadeel
その呼び方、ここの廊下で聞くのは五回目です。三か月で。外の人からは、初めて
# speaker: eg_hadeel
明かりを、ありがとうございました。もう、いいです
# speaker: narrator
ハディールは{heroine_name}の手から紙挟みを抜き取ると、綱をくぐって、階段の大きな窓のほうへ歩いていった。
* [「……今のは」と、小さく言う # option: gem_say_too_much]
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_main_gem_battle_031
    うん。……言ってから、気づいた
* [彼女の手から、明かりをそっと取る # option: gem_take_brush]
    # speaker: narrator
    明かりを受け取ると、彼女の指先が冷たかった。
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_main_gem_battle_032
    ありがとう。……持ってるだけのつもりだったのに、口まで出しちゃった
* [何も言わずに、待つ # option: gem_wait]
    # speaker: narrator
    彼女はしばらく、窓のほうの背中を見ていた。それから、手すりを離れた。
-
# speaker: narrator
一段、二段。階段を上りかけて、足がもつれた。{heroine_name}は手すりにつかまって、そのままハディールの背中まで歩いた。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_gem_battle_033
ハディールさん。さっきのは、意見じゃなくて、ただの悪口でした。ごめんなさい
# speaker: heroine
# voice: eg_cairo_main_gem_battle_034
ハディールさんがどんな人か、知らないのに。新しい人だから、って決めつけました
# speaker: narrator
# photo: eg_album_c079 # photo_caption: 返事は、来なかった
ハディールは振り向かなかった。ガラスの向こうの、砂色の地平を見ていた。
# speaker: narrator
# pause: 800
返事は、来なかった。
# speaker: narrator
ハディールが抱えた紙挟みの四角は、二つとも白いままだった。
# speaker: eg_yahya
ハディール。書類は、残っています
# speaker: narrator
ハディールが、ようやく振り返った。目は{heroine_name}ではなく、ヤヒヤの手帳を見ていた。
# speaker: eg_hadeel
……明かりの人も、答えたければ、どうぞ
# speaker: eg_hadeel
この館に、千二百二十四の部品で見つかった船があります
# speaker: eg_hadeel
組み立て方は、どこにも残っていなかった。修復長は、どうやって組み直したと思いますか

::: quiz eg_cairo_gem_boat_rebuilt
difficulty: medium
question: 「この館に、1,224の部品で見つかった船があります」と彼女は言います。修復長は、どうやってそれを元どおりに組み立てたのでしょう？
answer: もともとの造り手たち自身の指示書を、パピルスの上に見つけた。
answer: 部品のつなぎ方として考えられるすべてを、計算機に試させた。
answer: 壁の絵と模型の船から、昔の造船を学んだ。
correct: 3
hint: 組み立ての手順を書いた物は、どこにも残っていなかった。手がかりは、古代の人が残した別の物の中にあった。
right: 1954年に大ピラミッドの南の穴から見つかった船は、1,224の部品にばらされていました。組み直したのは考古局の修復長アフメド・ユーセフ・ムスタファ。壁画や木の船の模型を調べ、古代の船の造り方を一から学んでから手をつけました。船は2021年に大エジプト博物館へ移されています。
wrong: 組み立ての指示書が見つかったわけでも、計算機に試させたわけでもありません。修復長は、壁画や木の船の模型から古代の造船を学び、そのうえで1,224の部品を組み直しました。
:::

# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_hadeel
    そう。壁の絵と、昔の船の模型を見て、造り方を一から学んだ。手をつけたのは、それから
- else:
    # speaker: eg_hadeel
    壁の絵と、昔の船の模型です。造り方を一から学んで、手をつけたのは、それから
}
# speaker: narrator
言ってから、ハディールは少し黙った。
# speaker: eg_hadeel
わたしたち、三週間、言い合ってましたよね。外すか、残すか
# speaker: eg_hadeel
でも、この糊を付けた人が、どうやって付けたのか。ちゃんと見ていない。……裏を
# speaker: eg_yahya
裏は、壁に近すぎます。わたしの肩は入らない
# speaker: eg_hadeel
わたしの頭も、入りません
# speaker: narrator
二人の目が、同時に{heroine_name}を見た。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_main_gem_battle_035
……わたし？
# speaker: narrator
ハディールが白衣のポケットから、柄の長い小さな鏡と、ペンの形の明かりを出した。
# speaker: eg_hadeel
歯医者さんの鏡です。像には、絶対に触らないで
# speaker: narrator
綱の内側へ招き入れられた{heroine_name}は、像と壁の隙間に、横向きに肩を差しこんだ。
# speaker: narrator
# photo: eg_album_c080 # photo_caption: 歯医者さんの鏡で、耳の裏
鏡を傾ける。小さな光の輪が、耳の裏の、茶色い糊の上をゆっくり動いた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_gem_battle_036
何か、書いてある。鉛筆の字……。数字と、くねくねした字
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_main_gem_battle_037
# photo: eg_album_c081 # photo_caption: 出られないかもしれません
それと、あの……出られないかもしれません
# speaker: eg_hadeel
出られます。来たときと、同じ角度で
# speaker: narrator
出てきた{heroine_name}から、ハディールが鏡を受け取り、柄だけを隙間に差しこんで、映った字に顔を寄せた。
# speaker: narrator
長いあいだ、黙っていた。
# speaker: eg_hadeel
……千九百五十八年。それから
# speaker: narrator
ハディールは、一語ずつ、ゆっくり読んだ。
# speaker: eg_hadeel
# photo: eg_album_c082 # photo_caption: 耳を落とすな
『仮に留めた。もっといい糊ができたら、外してくれ。耳を落とすな。M』
# speaker: narrator
# pause: 800
階段の上のほうで、子どもの笑い声がした。
# speaker: eg_yahya
……耳を、落とすな
# speaker: narrator
ヤヒヤが、先に笑った。声を出さない笑い方だった。ハディールは笑わなかった。けれど、紙挟みを持つ指から、力が抜けた。
# speaker: eg_hadeel
外せ、って。本人が
# speaker: eg_yahya
残せ、とは、書いていませんね
# speaker: eg_hadeel
ただの古い糊じゃ、なかった。……仮、って書いてある。次の誰かが来るのを、待ってたんだ
# speaker: narrator
# photo: eg_album_c083 # photo_caption: 「外す」を一度だけ叩く
ヤヒヤは、像の耳を長いあいだ見ていた。それから、紙挟みの「外す」の四角を、指で一度だけ叩いた。
# speaker: eg_yahya
外しましょう。……本人の頼みです
# speaker: eg_yahya
外すのは、やはり怖い。……怖いまま、やります
{
- quiz_score == 3:
    # speaker: eg_yahya
    明かりの人は、問いは三つとも当てました。口を出した所だけ、外れた
- quiz_score == 2:
    # speaker: eg_yahya
    問いを二つ当てて、口を出して外れた。わたしたちと、だいたい同じです
- else:
    # speaker: eg_yahya
    問いは、外れのほうが多かった。でも、裏をのぞいたのは、あなたです
}
# speaker: narrator
# photo: eg_album_c084 # photo_caption: 震える腕で、自分で
ハディールが、字の写真を撮るために、片手で鏡を、片手で携帯を構えた。腕が、少し震えている。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_gem_battle_038
鏡、持ちましょうか
# speaker: eg_hadeel
いいえ。自分で持てます
# speaker: narrator
ハディールは、もう{heroine_name}のほうを見なかった。
# speaker: narrator
{heroine_name}は、もう一度だけ像の耳を見てから、綱の外へ出た。一段上ってから、振り返らずに、もう一段上った。
# speaker: narrator
# photo: eg_album_c085 # photo_caption: 階段のてっぺんの窓
階段を上りきると、大きなガラスの向こうに、ギザのピラミッドが並んで見えた。
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_main_gem_battle_039
    スフィンクスのいた台地。ここから見ると、近いね
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_main_gem_battle_040
    ピラミッド。ここまで上ると、ちゃんと見えるんだ
}
# speaker: narrator
# photo: eg_album_c086 # photo_caption: ガラスに映った自分の顔
彼女は、ガラスに映った自分の顔を、しばらく見ていた。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_gem_battle_041
……消しゴム、って言っちゃった。ハディールさん、今夜も思い出すよね、きっと
# speaker: heroine
# voice: eg_cairo_main_gem_battle_042
帰りに、売店のお菓子を渡す……のは、違うよね。それで済ませたら、わたしが楽になるだけ
# speaker: narrator
ガラスの向こうで、ピラミッドの肩が、白く光っていた。
# speaker: heroine
# voice: eg_cairo_main_gem_battle_043
あの耳、落ちないといいね
-> END

// ───── 【差しこみ・訪問の後】クフ王の船の縫い目（SCENE_PLAN 7章。読み1の後、ギザのフィナーレの前だけ。2026-12-07）。
// 舟の腹は、ほどけば開く造りだと分かる。開けるかどうかは、ここでは決めない（ギザのフィナーレで、彼女が自分で決めて開ける。
// パン5のサイードの「ほどくときは、自分で決めてからにしろ」）。縫い目の結び目が、帆の綱の結び目と同じ（ギザで読む種）。
// ルクソールから戻って初めて来た道（北行きのBの後）では、ハーゼムから縫い目を聞いた後の言い方にする（cond。2026-12-07の点検 G2-02）。
// 事実：クフ王の船の板は、草の縄で綴じ合わせてあった。1,224の部品から何年もかけて組み直した（クイズ3で言った組み直しの話はくり返さない）。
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
{ cond("done eg_luxor_special_b_train"):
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
