INCLUDE modules.ink
-> DONE

// イブン・トゥールーン・モスクの場所のファイル（単位5、2026-11-29）。
// 観光案内・推理クイズC（証拠連結。相手ラナ）・らせんの塔の会話。
// 設計：journeys/egypt/authoring/drafts/STORY_DESIGN.md 3章「イブン・トゥールーン・モスク」・4章「推理クイズ C」・6章。
// 推理の資料と問いの順は journeys/egypt/authoring/drafts/quizzes/special-notes.md（第2問の後に2枚をつなぐ）。
// 2026-11-30 の書き直し（REWRITE_20261130.md 4章「保つ」）：第3問の論理を直した。前は「ほかの言い伝えもある、だから恋の井戸ではない」で、
//   一段の推理になっていなかった。今は、ラナの主張「恋人が顔を見るために作られた井戸」と、2枚の言い伝え（方舟はこの丘に着いた・
//   洪水の最後の水はこの井戸から引いた）を比べる：家の言い伝えの中で、この井戸は洪水の終わりのときにもうある。いちばん古い話は恋ではない。
//   恋人のために掘ったとは、どの言い伝えも言っていない（Wikipedia「Gayer-Anderson Museum」の伝説の節を 2026-11-30 に開いて確かめた）。
//   言い伝えの中の筋どうしの比べで、方舟や洪水が本当にあったとは言わない。使い回しの文（「もう一度、並べてみます」・点数の一言）も替えた。
// - 丘の方舟・中庭の井戸・恋人の顔の話は、どれも言い伝え（家の伝説は Wikipedia で要出典の印）。言い伝えとして話す。
// - 『007』の撮影はこの場面では言わない。モスクの中で人前の触れ合いはしない。
// - 2回目の書き直し（2026-11-30、点検で B）：推理と決心をつなぎ、彼女の弱点を台詞ではなく行為で見せ、笑いを足した。
//   * 案内で、彼女は日陰の回廊を回らず、焼けた石の中庭をまっすぐ突っ切る（誰にも聞かずに選ぶ。足の裏が熱くて跳ねる）。
//   * ラナの早口に押されると、また「どっちでも」が二回出る。5回目の書き直しで、ラナがそれを突く場面を戻し、突かれた後の彼女の行為
//     （主人公に言い直す・自分で井戸をのぞく）まで書いた。
//   * 推理で分かること：言い伝えの中で、この井戸は洪水の最後の水が引いた所で、恋人のために作られた井戸ではない。
//     5回目の書き直しで、ラナは、今夜シドニーへ発つ友だちに「どっちでもいいでしょ」と言ってしまった人にした（推理クイズの knot の頭のコメント）。
//   * 突かれた後、彼女は自分で井戸をのぞく。映ったのは自分の顔（笑い）。それを見て、ラナは友だちに電話をかける。
//   * らせんの塔の会話で、彼女が自分で「上ってみたい」と言い、帰りに今度は二人で井戸をのぞく。

::: observation cairo_ibn_tulun
name: イブン・トゥールーン・モスク
description: らせんの塔の下で、空港の出発の案内をにらんでいる女性が、隣の家の井戸の言い伝えにこだわっている。
image_asset: eg_img_cairo_ibn_tulun
clues: eg_obs_cairo_ibn_tulun_spiral eg_clue_cairo_ibn_tulun_ark_hill eg_clue_cairo_ibn_tulun_flood_well eg_clue_cairo_ibn_tulun_samarra eg_clue_cairo_ibn_tulun_cretan_house
:::

::: clue eg_obs_cairo_ibn_tulun_spiral
observation: cairo_ibn_tulun
kind: hotspot
title: 外の螺旋の階段
description: ミナレットの外側を、階段が螺旋に巻いて上っていく。
:::

::: clue eg_clue_cairo_ibn_tulun_ark_hill
observation: cairo_ibn_tulun
kind: document
title: 感謝の丘の言い伝え
description: モスクは「感謝の丘（ゲベル・ヤシュクル）」に建つ。ノアの方舟が流れ着いたのはアララト山ではなく、この丘だと言い伝えられる。
:::

::: clue eg_clue_cairo_ibn_tulun_flood_well
observation: cairo_ibn_tulun
kind: document
title: 中庭の井戸の言い伝え
description: 隣の家の伝説では、洪水の最後の水は、この家の中庭の井戸から引いていったとされる。
:::

::: clue eg_clue_cairo_ibn_tulun_samarra
observation: cairo_ibn_tulun
kind: document
title: サーマッラーの塔
description: 元のミナレットの外の階段は、イラクのサーマッラーの螺旋のミナレットに倣ったと学者は見る。今の石の塔は、のちの時代の建て直しと考えられている。
:::

::: clue eg_clue_cairo_ibn_tulun_cretan_house
observation: cairo_ibn_tulun
kind: document
title: クレタの女の家
description: 隣の家は1545年と1631年の二つの家からなり、クレタ出身の女性の持ち物になって「クレタの女の家」と呼ばれた。イギリス人の収集家ガイヤー・アンダーソンが1935年から住んだ。
:::

// ───── 観光案内。
// クイズ1の答え（羊皮紙を指に巻いた言い伝え）を先に言わない。彼女の問い「どうしてこういう形に」で止める。
=== eg_cairo_ibn_tulun_guide ===
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
入口で靴を脱ぎ、手に提げて中へ入った。
# speaker: narrator
足の裏に、日を吸った石の温かさが来る。
# speaker: narrator
四方をアーチの回廊が囲む、広い中庭。真ん中に、丸い屋根の建物が一つだけ立っている。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_ibn_tulun_guide_001
広い……。街の真ん中なのに、外の音が遠いね
# speaker: narrator
クラクションの音は、壁の向こうに置いてきたらしい。聞こえるのは、誰かの足が石を踏む音くらいだ。
# speaker: heroine
# voice: eg_cairo_ibn_tulun_guide_002
あ、見て。あの塔
# speaker: narrator
回廊の屋根の向こうに、塔が一本立っている。その外側を、階段がぐるりと巻いて上っていた。
# speaker: narrator
塔は、中庭の向こう側だった。日陰の回廊をぐるりと回るか、日なたの中庭をまっすぐ渡るか。
# speaker: narrator
こちらが何か言うより先に、{heroine_name}はもう、日なたへ一歩出ていた。
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: eg_cairo_ibn_tulun_guide_005
……あつっ
# speaker: narrator
# photo: eg_album_c359 # photo_caption: 焼けた石を、跳ねて渡る
日を吸った石は、入口のあたりより、ずっと熱かったらしい。それでも彼女は引き返さず、爪先立ちで、跳ねるように中庭を渡っていく。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_ibn_tulun_guide_006
近いほうが、いいでしょ。……あつ、あつっ
# speaker: narrator
# photo: eg_album_c360 # photo_caption: 柱に手をついて、片足ずつ
向こうの日陰に着くと、{heroine_name}は柱に手をついて、片足ずつ石から浮かせた。回廊を歩いてきた家族連れの子どもが、それを見て同じように跳ねた。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_ibn_tulun_guide_003
階段が、外にある。……内側に作り忘れたのかな
# speaker: narrator
自分で言って、{heroine_name}は小さく笑った。
# speaker: heroine
# voice: eg_cairo_ibn_tulun_guide_004
冗談。でも、どうしてこういう形にしたんだろう。気になる
->->

// ───── 推理クイズC（証拠連結）。
// 地図に出る条件は頭の # when:（カイロの本筋を2つ終えた後。設計 8章）。地図から行く場面（地図の出来事と同じID。地図から行くと始まり、頭の # observe: で観察の欄を開く）。
// 第1問・第2問はモスクの塔の下、第2問の後に隣の家（ガイヤー・アンダーソン博物館）の中庭の井戸へ移って、主張と資料と第3問。
// 5回目の書き直し（2026-11-30）：婚約（インド編アーグラと重なる）も、動画（インド編デリーの階段井戸と重なる）もやめた。
// - ラナ（26）の賭け金【仮定】：子どものころからの友だちモナが、今夜の飛行機でシドニーへ働きに出る。先週、「行くの？」と聞かれて、
//   ラナは「行けば？　どっちでもいいでしょ」と言ってしまい、それきり口をきいていない。見送りに空港へ行くか、決められない。
// - ラナの主張は、言い訳としての「恋人の井戸」：井戸は恋人のために作られた。だから自分がのぞいても何も映らない。友だちのことは、
//   井戸にも分からない——だから行かない理由になる。推理（言い伝えの中で、この井戸のいちばん古い話は洪水の水が引いたこと。
//   恋人のために作られたとは、どの言い伝えも言っていない）で、「恋人の井戸だから」という逃げ道がなくなる。
// - 痛い所：ラナは、モナに言った「どっちでもいいでしょ」を話した後、彼女が二回言った「どっちでも」に気づく。
//   「言われたほうは、どっちでもよくないのよ」。彼女は言い返せない。突かれた後の行為：彼女は主人公のほうを向き、
//   さっき本当はどちらがよかったかを自分で言い直し、それから自分で井戸をのぞく（映ったのは自分の顔。笑い）。
// - 結末（型9「時間切れ」）：ラナは電話をかける。モナはもう搭乗口で、話せるのは二十秒ほど。言えたのは一言。返事は、飛行機の後。
//   「自分で決める」で締めない。電話の早口の言い直しと、「どっちでもよくない！」の締めで笑いを残す。
// 終わりの選択肢で、フラグ eg_cairo_rana_called を立てる（SNS の下書きが読む。意味は「ラナが、発つ前の友だちに電話をかけた」）。
=== eg_cairo_special_c_ibn_tulun ===
# scene
# title: 井戸に映らなかった顔
# when: count cairo_stories >= 2
# person: eg_rana
# observe: cairo_ibn_tulun
-> eg_cairo_ibn_tulun_guide ->
-> observe ->
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
塔の足もとの日陰に、携帯の画面をにらんでいる女性がいた。
# speaker: narrator
画面には、空港の出発の案内が開いている。指で閉じて、また開く。それを三回、くり返した。
# speaker: eg_rana
# introduce: eg_rana
……ねえ。あなたたち、隣の家の井戸、のぞいた？
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_c_ibn_tulun_018
井戸、ですか？　まだです
# speaker: eg_rana
のぞかなくていい。わたしは、さっきのぞいた。何も映らなかった。水だけ
# speaker: eg_rana
ラナです。……ごめんなさい、いきなり。誰かに言いたかったの。知らない人のほうが、言いやすい
# speaker: eg_rana
あれは、恋人がのぞくと、恋しい人の顔が映るっていう井戸。わたしは恋人じゃないから、映らなくて当然よね
# speaker: eg_rana
で、塔の話と井戸の話、どっちから聞きたい？　この辺の話なら、子どものころから聞かされてるの
# speaker: heroine
# voice: eg_cairo_special_c_ibn_tulun_004
えっと……どっちでも
# speaker: narrator
# photo: eg_album_c362 # photo_caption: 一度目の「どっちでも」
ラナの眉が、ほんの少しだけ動いた。けれど何も言わずに、塔を見上げた。
# speaker: eg_rana
じゃあ、塔。階段が外にあるでしょう。遠足のたびに聞かされた話があるの。当ててみて

::: quiz eg_cairo_ibn_tulun_parchment
difficulty: easy
question: 「この塔は、うっかりから生まれたんだって」と、若い女性が螺旋のミナレットを見上げて言います。言い伝えでは、どんな話でしょう？
answer: 建てた人が図面を読み違えて、階段を外側に付けた。
answer: 地震が、まっすぐな塔をねじって螺旋の形にした。
answer: 支配者が羊皮紙を指に巻きつけ、それを設計図だと言った。
correct: 3
hint: 塔の外を、階段がくるくると巻いている。手もとで、何かを巻いていたとしたら？
right: 言い伝えでは、イブン・トゥールーンが役人たちと座っているとき、うっかり羊皮紙を指に巻きつけていました。何をしているのかと聞かれ、照れて「ミナレットの設計だ」と答えた。それがこの螺旋の形になった、と語られます。
wrong: 言い伝えで語られるのは、設計の読み違いや地震ではありません。羊皮紙を指に巻いていたイブン・トゥールーンが、照れて「ミナレットの設計だ」と答えた、という話です。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    当たり。照れ隠しの言い訳が、そのまま塔になったの。えらい人も、言い訳が下手よね
- else:
    # speaker: eg_rana
    答えは、照れ隠し。指に羊皮紙を巻いてて、何してるのって聞かれたのよ
}
# speaker: heroine
# emotion: happy
# voice: eg_cairo_special_c_ibn_tulun_006
# photo: eg_album_c363 # photo_caption: 言い訳から、こんな大きな塔が
ふふ。言い訳から、こんな大きな塔が
# speaker: eg_rana
……まあ、言い伝えだけどね

::: quiz eg_cairo_ibn_tulun_samarra
difficulty: medium
question: 「でも、偶然で塔を建てる人はいないよね」と彼女は認めます。学者は、このミナレットの形をどう考えているでしょう？
answer: イラクのサーマッラーの螺旋のミナレットに倣い、のちに建て直された。
answer: イブン・トゥールーンの一族の古い印である、カタツムリの殻の形にされた。
answer: 町じゅうから見える大時計を載せるために造られた。
correct: 1
hint: このモスクは、当時のアッバース朝の都の建物によく似ている。その都は、エジプトの外にあった。
right: 学者は、9世紀の元のミナレットの外の階段が、イラクのサーマッラーにある螺旋のミナレット（マルウィーヤ）に倣ったものだと見ています。今の石の塔は、上の部分の様式などから、のちの時代に建て直されたものと考えられています。
wrong: カタツムリや時計のための形ではありません。学者は、元のミナレットの外の階段がイラクのサーマッラーの螺旋のミナレットに倣ったもので、今の石の塔はのちに建て直されたと見ています。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    そう。遠くの都の塔をまねて、今のは後で建て直したもの。言い伝えより、ずっとつまらない
- else:
    # speaker: eg_rana
    本当は、遠くの都の塔をまねたの。今のは後で建て直した塔。言い伝えより、ずっとつまらない
}
# speaker: eg_rana
でも、つまらなくても、本当のほうがいい。わたしは、はっきりしてるほうが好き。……人には、はっきり言えないくせにね
# speaker: narrator
# photo: eg_album_c364 # photo_caption: 鳴りやむのを待つ電話
ラナの携帯が鳴った。画面を見て、出ないまま、鳴りやむのを待つ。
# speaker: eg_rana
……友だち。モナ。今夜の飛行機で、シドニーへ行くの。向こうで働くって
# speaker: eg_rana
先週、「行くの？」って聞かれて、わたし、「行けば？　どっちでもいいでしょ」って言ったの
# speaker: eg_rana
……あの子、黙って帰った。それきり
# speaker: eg_rana
見送りに行くか、決められない。だから、井戸に聞いたの。映ったら行こうって。……映るわけ、なかったのに
# speaker: eg_rana
井戸まで、一緒に来る？　来ない？
# speaker: heroine
# voice: eg_cairo_special_c_ibn_tulun_019
わたしは、どっちでも
# speaker: narrator
# photo: eg_album_c365 # photo_caption: 二度目の「どっちでも」
ラナは、今度ははっきり、{heroine_name}の顔を見た。それから、黙って歩きだした。
# speaker: narrator
ラナのあとについてモスクを出る。壁に沿って少し歩くと、古い家の入口があった。
# speaker: narrator
中に入ると、急に涼しい。木の格子の窓に囲まれて、石を敷いた小さな中庭がある。
# speaker: narrator
その隅に、低い縁の井戸があった。
# speaker: eg_rana
ここ。……わたしが行かない理由を、ちゃんと言っておく
-> eg_cairo_special_c_ibn_tulun_claim ->
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_c_ibn_tulun_020
待ってください。『作られた』って……この井戸、いちばん最初は、どんな話の中に出てくるんだろう
# speaker: heroine
# voice: eg_cairo_special_c_ibn_tulun_021
恋の話より前から、ここにあるなら……
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_ibn_tulun
    # speaker: eg_rana
    それは塔の話。家の話。わたしが聞いてるのは、この井戸のこと
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_special_c_ibn_tulun_022
    井戸と、この丘の話……。いちばん古い話は、どれだろう
    -> stop
}
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
# photo: eg_album_c367 # photo_caption: 井戸の縁に、ぱん、ぱん
ラナは二枚をひったくるように取って、井戸の縁に、ぱん、ぱん、と並べた。
# speaker: eg_rana
方舟は、この丘に着いた。……で、最後の洪水の水は、この井戸から引いていった
# speaker: narrator
読み上げながら、ラナの声が、だんだん遅くなった。井戸の中を、ちらりとのぞく。
# speaker: eg_rana
……洪水のときに、もうあるじゃない、この井戸
# speaker: eg_rana
で？　それと恋人の顔と、何の関係があるの

::: quiz eg_cairo_ibn_tulun_well_legend
difficulty: hard
question: 「この井戸は、恋人たちがお互いの顔を見られるように作られたの」と彼女は言い張ります。二つの話を合わせてみましょう。それは井戸について何を語っているでしょう？
answer: 若い恋人たちのために掘られた。それが、この井戸のいちばん古い話。
answer: 家の言い伝えの中で、この井戸は、大洪水が終わるときにもうここにあった。
answer: ノアの方舟が本当にここに着いたので、井戸には本物の力があるに違いない。
correct: 2
hint: 二枚の話を、時の順に並べてみる。この井戸が、言い伝えの中で最初に出てくるのは、どの場面？
right: 二つの資料を合わせると、言い伝えの中のこの井戸の姿が見えます。モスクの建つ丘には「ノアの方舟が流れ着いたのはアララト山ではなく、ここ」という言い伝えがあり、隣の家の伝説では、その洪水の最後の水が中庭の井戸から引いていったとされます。言い伝えの中で、この井戸は洪水が終わるときに、もうあるのです。「恋人の顔が映る」も同じ家の伝説の一つですが、井戸が恋人のために掘られたとは語られていません。これらの伝説は、1935年からこの家に住んだイギリス人の収集家ガイヤー・アンダーソンが集めて本にしました。家は、クレタ出身の女性の持ち物になって「クレタの女の家」と呼ばれた家です。どれも言い伝えで、方舟や洪水が本当にここであったという話ではありません。
wrong: 言い伝えの中で、この井戸は、方舟が着いた丘の洪水の、最後の水が引いていった所として語られます。恋人のために掘ったという話はありません。恋人の顔が映る話は、その古い井戸について語られる家の伝説の一つです。言い伝えなので、方舟が本当に着いた証拠にもなりません。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    ……言い伝えの中で、この井戸は、世界の洪水が引いた所。恋人の顔の話は、そんな古い井戸について語られる話の一つ
    # speaker: eg_rana
    恋人のために掘った、なんて、どこにも言われてない。わたしが勝手に、そう決めてただけ
- else:
    # speaker: eg_rana
    ……違う。言い伝えの中じゃ、この井戸は、洪水の最後の水が引いた所。恋人のために掘った井戸、なんて話は、どこにもない
    # speaker: eg_rana
    恋人の顔の話は、そんな古い井戸について語られる話の一つ。わたしが勝手に、作られた理由にしてた
}
{
- quiz_score == 3:
    # speaker: eg_rana
    全問。……この家の、前の住人だったりする？
- quiz_score == 2:
    # speaker: eg_rana
    二つ。わたしより、よっぽどちゃんと見てる
- else:
    # speaker: eg_rana
    ……ほとんど、わたしが答えちゃったじゃない。早口も、たまには役に立つのね
}
# speaker: eg_rana
見せる井戸じゃなくて、水を流した井戸。……恋人の井戸だから、って言い訳、流されちゃった
# speaker: narrator
# photo: eg_album_c368 # photo_caption: 水を流した井戸
ラナは井戸の縁に手をついて、しばらく水面を見ていた。
# speaker: eg_rana
じゃあ、映らなかったのは、何でもないってこと。行かない理由にも、行く理由にもならない
# speaker: eg_rana
……それはそれで、困るのよ
# speaker: narrator
ラナは顔を上げて、{heroine_name}を見た。
# speaker: eg_rana
# photo: eg_album_c369 # photo_caption: 「二回言ったわね。どっちでも、って」
あなた、さっきから二回言ったわね。どっちでも、って
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_special_c_ibn_tulun_023
え……
# speaker: eg_rana
わたしがモナに言ったのと、同じ言葉。……言われたほうは、どっちでもよくないのよ。あの子の顔を見て、やっと分かった
# speaker: narrator
責める声ではなかった。自分に言っているような声だった。そのぶん、まっすぐ届いた。
# speaker: narrator
# photo: eg_album_c370 # photo_caption: 鞄の紐を握る指
{heroine_name}は何か言いかけて、口を閉じた。指先が、鞄の紐をきつく握っている。
# speaker: narrator
それから彼女は、ラナではなく、こちらのほうへ向き直った。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_c_ibn_tulun_024
……塔の話、ほんとは先に聞きたかった。井戸にも、ほんとは来たかった
# speaker: heroine
# voice: eg_cairo_special_c_ibn_tulun_025
どっちでも、じゃなかったの。……今さらだけど
# speaker: narrator
言い終えると、{heroine_name}は井戸の縁へ二歩進み、両手を縁について、まっすぐ中をのぞきこんだ。
# speaker: narrator
# photo: eg_album_c372 # photo_caption: 井戸の底に、困った顔
暗い水の、ずっと下。丸い空の切れはしと、そこに乗った顔が一つ。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_special_c_ibn_tulun_026
……わたしの顔でした。思ったより、困った顔
# speaker: eg_rana
自分の顔！
# speaker: narrator
# photo: eg_album_c373 # photo_caption: ラナ、噴き出す
ラナは噴き出した。中庭の格子窓に、笑い声が跳ね返った。笑いながら、携帯を取り出していた。
# speaker: eg_rana
……わたしがのぞいても、たぶん、同じ顔が映るわね。困った顔
# speaker: narrator
# photo: eg_album_c374 # photo_caption: 今度は迷わない指
画面を押す指は、今度は迷わなかった。呼び出しの音が、二回、三回。
# speaker: eg_rana
モナ？　……うん、わたし。今どこ。……搭乗口？　もう？
# speaker: eg_rana
待って、切らないで、二十秒でいいから。……あのね、先週の、あれ。どっちでもよくなかった。全然、よくなかった
# speaker: eg_rana
行かないでって意味じゃないの。行ってほしいの。でも、どっちでもよくないの
# speaker: eg_rana
……分かる？　分からないわよね、わたしも今分かったんだから
# speaker: narrator
電話の向こうで、何か放送が鳴ったらしい。ラナは早口のまま、もう一度、頭から言い直した。三回目は、さすがに短かった。
# speaker: eg_rana
# photo: eg_album_c375 # photo_caption: 「どっちでもよくない！　以上！」
……どっちでもよくない！　以上！
# speaker: narrator
電話が切れた。ラナは画面を見つめて、それから空を見上げた。返事は、たぶん、飛行機が着いてから。
# speaker: eg_rana
二十秒で、三回。……あの子、きっと笑ってる
# speaker: narrator
# leave: enemy
# photo: eg_album_c376 # photo_caption: 一段とばしで、去っていく
ラナは片手を挙げて、こちらに背を向けた。家の階段を、一段とばしで下りていく。早口は、少しも直っていなかった。
# speaker: narrator
中庭に、二人と井戸だけが残った。{heroine_name}は、まだ井戸の縁に手をついている。
* [「さっきの、言ってくれてよかった」 # option: ask]
    # set: eg_cairo_rana_called
    # rel: trust +1
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_special_c_ibn_tulun_027
    ……うん。言ったら、思ったより、すっきりした。ちょっと恥ずかしいけど
* [「ラナさん、走ってたね」 # option: soothe]
    # set: eg_cairo_rana_called
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_special_c_ibn_tulun_028
    うん。空港には、もう間に合わないのにね。……でも、走りたくなるの、分かる
* [「次は、先に聞くよ」 # option: tease]
    # set: eg_cairo_rana_called
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_special_c_ibn_tulun_029
    聞かなくていい。……今度は、聞かれる前に言うから
-
# speaker: narrator
# photo: eg_album_c378 # photo_caption: 足の裏、まだ熱い
彼女は井戸の縁から手を離して、一歩さがった。それから、片足ずつ、そっと石から浮かせた。
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_special_c_ibn_tulun_030
……足の裏、まだ熱い。さっきの中庭の
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_ibn_tulun_claim ===
# background: eg_bg_cairo_ibn_tulun
# speaker: eg_rana
この井戸は、恋人どうしが顔を見るために作られたの。そういう井戸なのよ
# speaker: eg_rana
だから、恋人でもないわたしがのぞいても、何も映らない
# speaker: eg_rana
友だちのことなんて、井戸にも分からない。……行かない理由は、それで十分
->->

// ───── 会話（時点：イブン・トゥールーンの訪問の後。設計 6章の eg_cairo_ibn_tulun_minaret）。
// 推理クイズの後に一度だけ。彼女が自分から「上ってみたい」と言う（推理クイズの「どっちでも」を受ける）。
// らせんの塔に上り、帰りに隣の家の井戸を二人でのぞく。何が見えたかは書かない。恋の段階で距離の書き方だけ変える。
// 土地の事実を言わないので # sources: none。効果はない。
=== eg_cairo_ibn_tulun_minaret ===
# scene
# title: らせんの塔と、井戸
# at: scene eg_cairo_special_c_ibn_tulun
# priority: +1
# when: done eg_cairo_special_c_ibn_tulun
# sources: none
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
モスクの中庭へ戻ると、塔の外の階段に、まだ日が当たっていた。
# speaker: heroine
# voice: eg_cairo_ibn_tulun_minaret_001
ねえ。あの塔、上ってみたい
# speaker: narrator
# emotion: surprised
こちらが誘うより先に、{heroine_name}が言った。言ってから、自分で少し驚いた顔をする。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_ibn_tulun_minaret_002
……今の、『どっちでも』じゃなかったよね
# speaker: narrator
階段は、塔の外を回りながら上へ細くなっていく。
-> eg_cairo_ibn_tulun_minaret_climb ->
# speaker: narrator
# term: eg_term_minaret
一段ごとに、街が低くなった。屋根と屋根の向こうに、ミナレットがいくつも立っている。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_ibn_tulun_minaret_003
わ……。上から見ると、カイロって、塔だらけなんだね
# speaker: narrator
# photo: eg_album_c383 # photo_caption: 袖を押さえて
上のほうは、風が強い。{heroine_name}は袖を押さえて、しばらく黙って街を見ていた。
# speaker: heroine
# voice: eg_cairo_ibn_tulun_minaret_010
モナさん、もう飛んだかな
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_ibn_tulun_minaret_011
……さっきの井戸。わたしの顔しか映らなかったの、ちょっと悔しい
# speaker: heroine
# voice: eg_cairo_ibn_tulun_minaret_012
だから、帰りに、もう一回のぞいていかない？　今度は、一人じゃなくて
* [「一緒にのぞこう」 # option: together]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_ibn_tulun_minaret_007
    うん。一緒に
* [「先にのぞいていいよ」 # option: you_first]
    # speaker: heroine
    # voice: eg_cairo_ibn_tulun_minaret_013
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
# voice: eg_cairo_ibn_tulun_minaret_009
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
# voice: eg_cairo_ibn_tulun_minaret_climb_001
先に行くね。……足音、聞いててよ
# speaker: narrator
# minigame: minaret_climb auto in_step
石の段に、{heroine_name}の足が、とん、と着いた。
* [階段：彼女の足どりに合わせて、一段ずつ上った # option: in_step]
    # speaker: narrator
    彼女の足が着くのと同じ拍で、こちらの足も段を踏んだ。二人分の足音が、塔の壁で一つになって返ってくる。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_ibn_tulun_minaret_climb_002
    今の、そろってたね。……そろえようとしたの、気づいた？
* [階段：風に足を止められて、遅れた # option: paused]
    # speaker: narrator
    途中で、強い風が壁をなでていった。{heroine_name}は壁に手をつき、こちらも足を止める。
    # speaker: narrator
    風が過ぎるのを待って、二人はまた段に足をかけた。
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_ibn_tulun_minaret_climb_003
    急に来るんだね、風。……手すり、なかったの、忘れてた
* [階段：遅れて、彼女が先に上で待っていた # option: she_waited]
    # speaker: narrator
    風と角で足が遅れた。気づくと、{heroine_name}は上の段で壁にもたれて、こちらを見下ろしていた。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_ibn_tulun_minaret_climb_004
    ゆっくりでいいよ。……わたし、先に景色を見ちゃった
-
->->
