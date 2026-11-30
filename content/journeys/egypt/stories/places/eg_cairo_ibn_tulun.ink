INCLUDE modules.ink
-> DONE

// イブン・トゥールーン・モスクの場所のファイル（単位5、2026-11-29）。
// 観光案内・推理クイズC（証拠連結。相手ラナ）・らせんの塔の会話。
// 設計：authoring/journeys/egypt/drafts/STORY_DESIGN.md 3章「イブン・トゥールーン・モスク」・4章「推理クイズ C」・6章。
// 推理の資料と問いの順は authoring/journeys/egypt/drafts/quizzes/special-notes.md（第2問の後に2枚をつなぐ）。
// 2026-11-30 の書き直し（REWRITE_20261130.md 4章「保つ」）：第3問の論理を直した。前は「ほかの言い伝えもある、だから恋の井戸ではない」で、
//   一段の推理になっていなかった。今は、ラナの主張「恋人が顔を見るために作られた井戸」と、2枚の言い伝え（方舟はこの丘に着いた・
//   洪水の最後の水はこの井戸から引いた）を比べる：家の言い伝えの中で、この井戸は洪水の終わりのときにもうある。いちばん古い話は恋ではない。
//   恋人のために掘ったとは、どの言い伝えも言っていない（Wikipedia「Gayer-Anderson Museum」の伝説の節を 2026-11-30 に開いて確かめた）。
//   言い伝えの中の筋どうしの比べで、方舟や洪水が本当にあったとは言わない。使い回しの文（「もう一度、並べてみます」・点数の一言）も替えた。
// - 丘の方舟・中庭の井戸・恋人の顔の話は、どれも言い伝え（家の伝説は Wikipedia で要出典の印）。言い伝えとして話す。
// - 『007』の撮影はこの場面では言わない。モスクの中で人前の触れ合いはしない。
// - 2回目の書き直し（2026-11-30、点検で B）：推理と決心をつなぎ、彼女の弱点を台詞ではなく行為で見せ、笑いを足した。
//   * 案内で、彼女は日陰の回廊を回らず、焼けた石の中庭をまっすぐ突っ切る（誰にも聞かずに選ぶ。足の裏が熱くて跳ねる）。
//   * ラナの早口に押されると、また「どっちでも」が二回出る。ラナはそれを指摘しない（「あなたもでしょ」はやめた）。
//   * 推理で分かること：言い伝えの中で、この井戸は洪水の最後の水が引いた所で、恋人のために作られた井戸ではない。
//     だから、顔が映らなかったのは「しるし」にならない。顔を見せる井戸がないなら、顔は本物を見るしかない——
//     前振りは、ラナが先に試させた新婚の夫の「妻の顔なら、横にあるけど」。ラナは婚約者に「週末、顔を見せに来て」と電話し、
//     行くかどうかは、会って話してから決める（決め方が、しるしから人へ移る）。
//   * 「で、結局どっちがのぞくの」に、彼女は返事をせずに自分で井戸をのぞく。映ったのは自分の顔（笑い）。
//   * らせんの塔の会話で、彼女が自分で「上ってみたい」と言い、帰りに今度は二人で井戸をのぞく。

// ───── 観光案内。tourism/catalog.json の guideStoryId がこの knot を指す。
// クイズ1の答え（羊皮紙を指に巻いた言い伝え）を先に言わない。彼女の問い「どうしてこういう形に」で止める。
=== eg_cairo_ibn_tulun_guide ===
# scene: guide
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
入口で靴を脱ぎ、手に提げて中へ入った。
# speaker: narrator
足の裏に、日を吸った石の温かさが来る。
# speaker: narrator
四方をアーチの回廊が囲む、広い中庭。真ん中に、丸い屋根の建物が一つだけ立っている。
# speaker: heroine
# emotion: surprised
広い……。街の真ん中なのに、外の音が遠いね
# speaker: narrator
クラクションの音は、壁の向こうに置いてきたらしい。聞こえるのは、誰かの足が石を踏む音くらいだ。
# speaker: heroine
あ、見て。あの塔
# speaker: narrator
回廊の屋根の向こうに、塔が一本立っている。その外側を、階段がぐるりと巻いて上っていた。
# speaker: narrator
塔は、中庭の向こう側だった。日陰の回廊をぐるりと回るか、日なたの中庭をまっすぐ渡るか。
# speaker: narrator
こちらが何か言うより先に、{heroine_name}はもう、日なたへ一歩出ていた。
# speaker: heroine
# reaction: heroine,surprised,sweat
……あつっ
# speaker: narrator
日を吸った石は、入口のあたりより、ずっと熱かったらしい。それでも彼女は引き返さず、爪先立ちで、跳ねるように中庭を渡っていく。
# speaker: heroine
# reaction: heroine,exasperated,sweat
近いほうが、いいでしょ。……あつ、あつっ
# speaker: narrator
向こうの日陰に着くと、{heroine_name}は柱に手をついて、片足ずつ石から浮かせた。回廊を歩いてきた家族連れの子どもが、それを見て同じように跳ねた。
# speaker: heroine
# emotion: teasing
階段が、外にある。……内側に作り忘れたのかな
# speaker: narrator
自分で言って、{heroine_name}は小さく笑った。
# speaker: heroine
冗談。でも、どうしてこういう形にしたんだろう。気になる
-> END

// ───── 推理クイズC（証拠連結）。battles/catalog.json の eg_cairo_special_c_ibn_tulun の storyId がこの knot を指す。
// 地図に出る条件は頭の # when:（カイロの本筋を2つ終えた後。設計 8章）。progression/journey.json の storyBattles に登録。
// 第1問・第2問はモスクの塔の下、第2問の後に隣の家（ガイヤー・アンダーソン博物館）の中庭の井戸へ移って、主張と資料と第3問。
// 4回目の書き直し（2026-11-30）：インド編アーグラ（婚約中の女性が二人を恋人の見本に使い、最後は「自分で決める」）と重ならないよう、
//   ラナを、街の言い伝えを短い動画にして上げている学生にした【仮定】。ゆうべ上げた「恋人の井戸」の動画が広まり、今日は井戸の前に
//   恋人たちの列ができている。撮る係のいとこが来ず、彼女に携帯を持たせる（二人を恋人の見本には使わない）。
//   彼女は「縦？横？」「寄る？引く？」に「どっちでも」を二回言う。最後は、返事をせずに自分で井戸をのぞき、映ったのは自分の顔。
//   推理で、井戸の言い伝えのいちばん古い話は洪水の終わりで、恋人のために作られたのではないと分かる→ラナは訂正の動画を撮る。
//   結末（型10「計画が成功しすぎて困る」）：訂正を聞いた列は減らず、今度は「洪水の水が引いた井戸」を見に人が増える。家の番の人に、列の整理を任される。
// 終わりの選択肢で、フラグ eg_cairo_rana_called を立てる（ID は SNS の下書きが読むので変えない。意味は「ラナが訂正の動画を撮った」に変えた）。
// モスクの中では撮らない（塔の下では、ラナは前置きを声に出して練習するだけ）。宗教の話を動画の小道具にしない。
=== eg_cairo_special_c_ibn_tulun ===
# scene: battle
# when: episodes cairo >= 2
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
塔の足もとまで来たとき、携帯の画面を見ながら、ひとりで何かつぶやいている女性と目が合った。
# speaker: narrator
画面には、短い動画の再生の数が出ているらしい。指で更新するたびに、数字が増え、そのたびに彼女の眉が寄る。
# speaker: enemy
# cutin: name
……増えてる。また増えてる
# speaker: enemy
あ、ごめんなさい。ラナです。街の言い伝えを、短い動画にして上げてるの。学校の課題のついでに
# speaker: enemy
ゆうべ上げた『恋人の井戸』が、思ったより回っちゃって。……ねえ、携帯、持つの得意？
# speaker: heroine
# reaction: heroine,surprised,question
え、携帯ですか
# speaker: enemy
撮る係のいとこが、来ないの。続きを撮りたいのに。お願い、持ってて
# speaker: narrator
ラナは返事を待たずに、携帯を{heroine_name}の手に押しこんだ。
# speaker: enemy
縦で撮る？　横で撮る？
# speaker: heroine
えっと……どっちでも
# speaker: enemy
じゃあ縦。先に、塔の前置きを練習させて。あなたたち、見る人の役ね
# speaker: enemy
『この塔の階段は、どうして外にあるのでしょう』。……ここで、答えを当ててもらうの。はい、当てて
-> quiz(1) ->
# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: enemy
    当たり。照れ隠しの言い訳が、そのまま塔になったの。えらい人も、言い訳が下手よね
- else:
    # speaker: enemy
    答えは、照れ隠し。指に羊皮紙を巻いてて、何してるのって聞かれたのよ
}
# speaker: heroine
# emotion: happy
ふふ。言い訳から、こんな大きな塔が
# speaker: enemy
……まあ、言い伝えだけどね。動画では、そこを言い忘れないようにしてる
-> quiz(2) ->
# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: enemy
    そう。遠くの都の塔をまねて、今のは後で建て直したもの。言い伝えより、ずっとつまらない
- else:
    # speaker: enemy
    本当は、遠くの都の塔をまねたの。今のは後で建て直した塔。言い伝えより、ずっとつまらない
}
# speaker: enemy
でも、つまらなくても、本当のほうがいい。わたしは、はっきりしてるほうが好き
# speaker: enemy
塔のは、それで撮れる。本番は井戸。……寄って撮る？　引いて撮る？
# speaker: heroine
わたしは、どっちでも
# speaker: narrator
ラナのあとについてモスクを出る。壁に沿って少し歩くと、古い家の入口があった。
# speaker: narrator
入口から中庭まで、人が並んでいた。手をつないだ二人組が、ずらりと。先頭の二人が、井戸の縁に並んで身をかがめている。
# speaker: narrator
列の横で、家の番の年配の男が、腕を組んで天井を見上げていた。
# speaker: enemy
# reaction: enemy,surprised
……これ、全部、わたしの動画の人たち
# speaker: heroine
# reaction: heroine,surprised,sweat
回りすぎ、ですね
# speaker: narrator
木の格子の窓に囲まれた、石を敷いた小さな中庭。その隅の、低い縁の井戸を、先頭の二人が出ていくまで、三人で待った。
# speaker: enemy
……のぞく前に、動画で言ったことを、もう一回言っておく
-> eg_cairo_special_c_ibn_tulun_claim ->
# speaker: heroine
# emotion: serious
待ってください。『作られた』って……この井戸、いちばん最初は、どんな話の中に出てくるんだろう
# speaker: heroine
恋の話より前から、ここにあるなら……
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_ibn_tulun
    # speaker: enemy
    それは塔の話。家の話。わたしが聞いてるのは、この井戸のこと
    # speaker: heroine
    # emotion: worried
    井戸と、この丘の話……。いちばん古い話は、どれだろう
    -> stop
}
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
ラナは二枚をひったくるように取って、井戸の縁に、ぱん、ぱん、と並べた。
# speaker: enemy
方舟は、この丘に着いた。……で、最後の洪水の水は、この井戸から引いていった
# speaker: narrator
読み上げながら、ラナの声が、だんだん遅くなった。井戸の中を、ちらりとのぞく。
# speaker: enemy
……洪水のときに、もうあるじゃない、この井戸
# speaker: enemy
で？　それと恋人の顔と、何の関係があるの
-> quiz(3) ->
# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: enemy
    ……言い伝えの中で、この井戸は、世界の洪水が引いた所。恋人の顔の話は、そんな古い井戸について語られる話の一つ
    # speaker: enemy
    恋人のために掘った、なんて、どこにも言われてない。わたしが動画で、勝手に足しちゃった
- else:
    # speaker: enemy
    ……違う。言い伝えの中じゃ、この井戸は、洪水の最後の水が引いた所。恋人のために掘った井戸、なんて話は、どこにもない
    # speaker: enemy
    恋人の顔の話は、そんな古い井戸について語られる話の一つ。わたしが動画で、作られた理由にしちゃってた
}
{
- battle_score == 3:
    # speaker: enemy
    全問。……この家の、前の住人だったりする？
- battle_score == 2:
    # speaker: enemy
    二つ。わたしより、よっぽどちゃんと見てる
- else:
    # speaker: enemy
    ……ほとんど、わたしが答えちゃったじゃない。早口も、たまには役に立つのね
}
# speaker: enemy
見せる井戸じゃなくて、水を流した井戸。……こっちのほうが、ずっと働き者ね
# speaker: narrator
ラナは、入口まで続く列を振り返った。手をつないだ二人組が、こちらの番が終わるのを待っている。
# speaker: enemy
……訂正、撮らなきゃ。でも、何を映せばいいの。言い伝えが違いました、だけじゃ、誰も最後まで見ない
# speaker: enemy
で、どうする。のぞくところ、撮る？　撮らない？　誰がのぞく？
# speaker: heroine
え、えっと、どっち——
# speaker: narrator
言いかけて、{heroine_name}は口を閉じた。
# speaker: narrator
返事の代わりに、彼女はラナの携帯をこちらに渡し、井戸の縁へ二歩進み、両手を縁について、まっすぐ中をのぞきこんだ。
# speaker: narrator
暗い水の、ずっと下。丸い空の切れはしと、そこに乗った顔が一つ。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……わたしの顔でした。おでこに、汗
# speaker: enemy
自分の顔！
# speaker: narrator
ラナは噴き出し、それから、はっとして、こちらの手の携帯を指さした。
# speaker: enemy
今の、撮れてる？　撮れてるわね。……それ。それが、訂正
# speaker: enemy
顔、出していい？
# speaker: heroine
# reaction: heroine,shy,sweat
おでこのところは、切ってください
# speaker: narrator
ラナは携帯を受け取ると、井戸を背にして、画面に向かって話しはじめた。今度は練習なしで、一度で。
# speaker: enemy
訂正です。この井戸は、恋人のために作られた井戸じゃありません。言い伝えでは、ノアの洪水の最後の水が、ここから引いていきました
# speaker: enemy
のぞいて顔が見えなくても、心配しないで。この井戸の本業は、水を流すこと。……映るのは、たいてい自分の顔です
# speaker: narrator
列の先頭の二人が、顔を見合わせた。後ろの二人に、何か耳打ちする。耳打ちは、列の後ろへ、波のように伝わっていった。
# speaker: narrator
列は、短くならなかった。入口の外に、新しい人が並びはじめた。
# speaker: enemy
# reaction: enemy,sigh
……洪水の井戸、見たいって
# speaker: narrator
家の番の男が、組んでいた腕をほどいて、まっすぐラナの方へ歩いてきた。そして、黙って入口の方を指さした。
# speaker: enemy
……わたしが、列の整理？
# speaker: narrator
男は、うなずいた。
# speaker: enemy
次の動画、『恋人の井戸、二日目。列』……
# speaker: narrator
# leave: enemy
ラナは携帯を胸に抱えて、入口のほうへ駆けていった。並ぶ人たちに、早口で何か言っている。早口は、少しも直っていなかった。
# speaker: narrator
中庭に、二人と井戸と、長い列だけが残った。{heroine_name}は、まだ井戸の縁に手をついている。
* [「動画、上がったら見たい」 # option: ask]
    # set: eg_cairo_rana_called
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,shy,sweat
    だめ。……おでこ、ほんとに切ってくれたか、先に確かめる
* [「列、増えたね」 # option: soothe]
    # set: eg_cairo_rana_called
    # speaker: heroine
    # emotion: smile
    うん。恋の井戸より、洪水の井戸のほうが、人気みたい
* [「『どっちでも』、二回言ってたね」 # option: tease]
    # set: eg_cairo_rana_called
    # rel: spark +1
    # speaker: heroine
    # emotion: exasperated
    数えてたの？　……三回目は、言わなかったでしょ
-
# speaker: narrator
彼女は井戸の縁から手を離して、次の二人組に場所をゆずった。それから、片足ずつ、そっと石から浮かせた。
# speaker: heroine
# reaction: heroine,teasing,music
……足の裏、まだ熱い。さっきの中庭の
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_ibn_tulun_claim ===
# background: eg_bg_cairo_ibn_tulun
# speaker: enemy
この井戸は、恋人どうしが顔を見るために作られたの。動画でも、そう言った
# speaker: enemy
だから、恋人がのぞけば、相手の顔が映る。……並んでる人たち、みんな、それを見に来てる
->->

// ───── 会話（時点：イブン・トゥールーンの訪問の後。設計 6章の eg_cairo_ibn_tulun_minaret）。
// 推理クイズの後に一度だけ。彼女が自分から「上ってみたい」と言う（推理クイズの「どっちでも」を受ける）。
// らせんの塔に上り、帰りに隣の家の井戸を二人でのぞく。何が見えたかは書かない。恋の段階で距離の書き方だけ変える。
// 土地の事実を言わないので # sources: none。効果はない。
=== eg_cairo_ibn_tulun_minaret ===
# scene: talk
# title: らせんの塔と、井戸
# at: visit cairo_ibn_tulun
# priority: +1
# sources: none
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
モスクの中庭へ戻ると、塔の外の階段に、まだ日が当たっていた。
# speaker: heroine
ねえ。あの塔、上ってみたい
# speaker: narrator
# emotion: surprised
こちらが誘うより先に、{heroine_name}が言った。言ってから、自分で少し驚いた顔をする。
# speaker: heroine
# emotion: smile
……今の、『どっちでも』じゃなかったよね
# speaker: narrator
階段は、塔の外を回りながら上へ細くなっていく。
-> eg_cairo_ibn_tulun_minaret_climb ->
# speaker: narrator
# term: eg_term_minaret
一段ごとに、街が低くなった。屋根と屋根の向こうに、ミナレットがいくつも立っている。
# speaker: heroine
# emotion: happy
わ……。上から見ると、カイロって、塔だらけなんだね
# speaker: narrator
上のほうは、風が強い。{heroine_name}は袖を押さえて、しばらく黙って街を見ていた。
# speaker: heroine
ラナさん、ちゃんと話せたかな
# speaker: heroine
# emotion: teasing
……さっきの井戸。わたしの顔しか映らなかったの、ちょっと悔しい
# speaker: heroine
だから、帰りに、もう一回のぞいていかない？　今度は、一人じゃなくて
* [「一緒にのぞこう」 # option: together]
    # speaker: heroine
    # emotion: smile
    うん。一緒に
* [「先にのぞいていいよ」 # option: you_first]
    # speaker: heroine
    ううん。一人でのぞくのは、もうやったから
-
# speaker: narrator
帰りぎわ、隣の家の中庭に寄った。井戸の縁に、二人で並んで身をかがめる。
{ cond("stage >= 3"):
    # speaker: narrator
    # stand: close
    肩が、もう少しで触れそうな近さだった。水面が揺れて、二つの影が一つに重なる。
- else:
    # speaker: narrator
    肩と肩のあいだに、こぶし一つ分のすきま。水面に、二つの影が並んだ。
}
# speaker: narrator
# quiet: line
何が見えたかを、{heroine_name}は言わなかった。こちらも、言わなかった。
# speaker: heroine
# emotion: teasing
……内緒
-> END

// ───── らせん階段を上る所（2026-11-30）。ミニゲーム「らせん階段を上る」（# minigame: minaret_climb）。
// 彼女が先に立ち、主人公は一段うしろ。彼女の足どりに合わせて上る。風が来て彼女が壁に手をつくとき、角で止まるときは押さない。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、「一段ごとに、街が低くなった」へ戻る（変わるのは、その前の数行だけ）。おまかせは in_step。
=== eg_cairo_ibn_tulun_minaret_climb ===
# speaker: narrator
{heroine_name}が先に立ち、こちらは一段うしろ。階段の内側は、手すりのない壁だった。
# speaker: heroine
# emotion: smile
先に行くね。……足音、聞いててよ
# speaker: narrator
# minigame: minaret_climb auto in_step
石の段に、{heroine_name}の足が、とん、と着いた。
* [階段：彼女の足どりに合わせて、一段ずつ上った # option: in_step]
    # speaker: narrator
    彼女の足が着くのと同じ拍で、こちらの足も段を踏んだ。二人分の足音が、塔の壁で一つになって返ってくる。
    # speaker: heroine
    # emotion: teasing
    今の、そろってたね。……そろえようとしたの、気づいた？
* [階段：風に足を止められて、遅れた # option: paused]
    # speaker: narrator
    途中で、強い風が壁をなでていった。{heroine_name}は壁に手をつき、こちらも足を止める。
    # speaker: narrator
    風が過ぎるのを待って、二人はまた段に足をかけた。
    # speaker: heroine
    # emotion: surprised
    急に来るんだね、風。……手すり、なかったの、忘れてた
* [階段：遅れて、彼女が先に上で待っていた # option: she_waited]
    # speaker: narrator
    風と角で足が遅れた。気づくと、{heroine_name}は上の段で壁にもたれて、こちらを見下ろしていた。
    # speaker: heroine
    # emotion: teasing
    ゆっくりでいいよ。……わたし、先に景色を見ちゃった
-
->->
