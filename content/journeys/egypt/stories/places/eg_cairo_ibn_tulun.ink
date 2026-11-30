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
// 「どっちでも」を2回置く（誰がのぞくか、先に井戸でいいか）。終わりの「で、結局どっちがのぞくの」で、彼女は三回目を言わずに自分でのぞく。
// ラナは場面の中で婚約者に電話する（いつも）。電話の後の選択肢で、フラグ eg_cairo_rana_called を立てる（SNS が読む）。
=== eg_cairo_special_c_ibn_tulun ===
# scene: battle
# when: episodes cairo >= 2
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
塔の足もとまで来たとき、電話を耳から下ろした女性と目が合った。
# speaker: narrator
左手の薬指に、真新しい指輪。こちらと{heroine_name}を、交互に見ている。
# speaker: enemy
# cutin: name
ねえ。あなたたち、恋人同士？
{ cond("couple"):
    # speaker: heroine
    # emotion: shy
    えっ。……はい
- else:
    # speaker: heroine
    # emotion: surprised
    えっ。い、いえ、一緒に旅をしてる……二人です
}
# speaker: enemy
まあいいわ。二人いれば足りる
# speaker: enemy
ラナです。お願い。隣の家の井戸を、のぞいてみてくれない？
# speaker: narrator
ラナが指さした先、モスクの壁に寄りかかるようにして、古い家が建っている。
# speaker: enemy
あの家の中庭に、井戸があるの。恋人がのぞくと、自分の顔じゃなくて、恋しい人の顔が映るっていう言い伝え
# speaker: enemy
さっき、のぞいた。婚約者の顔、見えなかった。……水しか見えなかった
# speaker: heroine
# emotion: worried
それは……
# speaker: enemy
だから、ほかの人で試したいの。見えたら、井戸は本物。見えなかったら、ただの井戸
# speaker: enemy
さっきも、通りがかりの新婚さんに頼んだの。奥さんは『見えた』って。旦那さんは……
# speaker: enemy
『妻の顔なら、横にあるけど』って。……役に立たない人
# speaker: heroine
# reaction: heroine,teasing,music
ふふ。……それ、いちばん確かなような
# speaker: enemy
で、どっちがのぞく？　あなた？　そっちの人？
# speaker: heroine
えっと……どっちでも
# speaker: narrator
ラナは返事の続きを待たずに、もう塔を見上げていた。話の速い人だ。
# speaker: heroine
あの、その前に、一つだけ。あの塔、どうして階段が外にあるんですか
# speaker: enemy
ああ、あれ。子どものころ、遠足のたびに聞かされた話があるの。当ててみて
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
……まあ、言い伝えだけどね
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
塔に上るのは後。先に井戸。いい？
# speaker: heroine
はい。わたしは、どっちでも
# speaker: narrator
ラナのあとについてモスクを出る。壁に沿って少し歩くと、古い家の入口があった。
# speaker: narrator
中に入ると、急に涼しい。木の格子の窓に囲まれて、石を敷いた小さな中庭がある。
# speaker: narrator
その隅に、低い縁の井戸があった。
# speaker: enemy
ここ。……のぞく前に、言っておく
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
    恋人のために掘った、なんて、どこにも言われてない。わたしが勝手に、そう思ってただけ
- else:
    # speaker: enemy
    ……違う。言い伝えの中じゃ、この井戸は、洪水の最後の水が引いた所。恋人のために掘った井戸、なんて話は、どこにもない
    # speaker: enemy
    恋人の顔の話は、そんな古い井戸について語られる話の一つ。わたしが勝手に、作られた理由にしてた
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
ラナは井戸の縁に手をついて、しばらく水面を見ていた。
# speaker: enemy
じゃあ、見えなかったのは、しるしでも何でもないってこと？
# speaker: enemy
……それはそれで、困るのよ
# speaker: heroine
困る？
# speaker: enemy
彼、アレクサンドリアで働いてるの。結婚したら、わたしが向こうへ行く。そういうことに、なってる
# speaker: enemy
見えたら、行こうと思ってた。見えなかったら……
# speaker: narrator
指輪を、親指で回す。言葉の続きは出てこなかった。代わりに、ラナはくるりとこちらを向いた。
# speaker: enemy
で、結局。どっちがのぞくの？　試すって言ったでしょ
# speaker: heroine
え、えっと、どっち——
# speaker: narrator
言いかけて、{heroine_name}は口を閉じた。
# speaker: narrator
返事の代わりに、彼女は井戸の縁へ二歩進み、両手を縁について、まっすぐ中をのぞきこんだ。
# speaker: narrator
暗い水の、ずっと下。丸い空の切れはしと、そこに乗った顔が一つ。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……わたしの顔でした。おでこに、汗
# speaker: enemy
自分の顔！
# speaker: narrator
ラナは噴き出した。中庭の格子窓に、笑い声が跳ね返った。
# speaker: enemy
最悪じゃない。しるしだったら、いちばん困るやつ
# speaker: heroine
# reaction: heroine,teasing,music
しるしじゃないって、さっき、ラナさんが言いました
# speaker: enemy
……言った。言ったわね
# speaker: narrator
ラナの笑いが、ゆっくり止まった。井戸をのぞきこむ{heroine_name}の横顔と、水の中の同じ顔を、見比べている。
# speaker: enemy
見せる井戸じゃないなら、顔は……本物を見るしかない、か
# speaker: enemy
あの旦那さん、役に立ってたわ
# speaker: narrator
ラナは電話を取り出した。画面を押す指は、今度は迷わなかった。
# speaker: enemy
もしもし。……うん、わたし。違うの、怒ってない
# speaker: enemy
週末、カイロに来て。顔、見せて。……電話じゃなくて、顔
# speaker: enemy
井戸？　井戸は関係ない。洪水の話だから。……あとで説明する、長いの
# speaker: enemy
行くかどうかは、それから決める。あなたの顔を見て、話してから。……うん。わたしが決める
# speaker: narrator
# leave: enemy
ラナは片手を挙げて、こちらに背を向けた。話し声が、家の階段の上へ遠ざかっていく。早口は、少しも直っていなかった。
# speaker: narrator
中庭に、二人と井戸だけが残った。{heroine_name}は、まだ井戸の縁に手をついている。
* [「何が映ったか、もう一回見せて」 # option: ask]
    # set: eg_cairo_rana_called
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,shy,sweat
    だめ。……汗、拭いてからにする
* [「ラナさん、走ってたね」 # option: soothe]
    # set: eg_cairo_rana_called
    # speaker: heroine
    # emotion: smile
    うん。電話しながら走ってた。顔を見に行く人の速さだね、あれ
* [「『どっちでも』、二回言ってたね」 # option: tease]
    # set: eg_cairo_rana_called
    # rel: spark +1
    # speaker: heroine
    # emotion: exasperated
    数えてたの？　……三回目は、言わなかったでしょ
-
# speaker: narrator
彼女は井戸の縁から手を離して、一歩さがった。それから、片足ずつ、そっと石から浮かせた。
# speaker: heroine
# reaction: heroine,teasing,music
……足の裏、まだ熱い。さっきの中庭の
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_ibn_tulun_claim ===
# background: eg_bg_cairo_ibn_tulun
# speaker: enemy
この井戸は、恋人どうしが顔を見るために作られたの。そういう井戸なのよ
# speaker: enemy
だから、彼の顔が見えなかったのは、しるし。……悪いほうの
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
