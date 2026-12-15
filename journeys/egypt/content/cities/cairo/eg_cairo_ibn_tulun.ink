INCLUDE modules.ink
-> DONE

// イブン・トゥールーン・モスクの場所のファイル（単位5、2026-11-29）。
// 観光案内・推理クイズC（証拠連結。相手ラナ）・らせんの塔の会話。
// 2026-12-14：観光案内と推理クイズCを一から書き直した（REDESIGN_20261213.md 2-1 の4。ラナは責めずに、からかう）。声と写真は付けていない。
// - ラナ（26）は、この近所で育った。今夜シドニーへ働きに出る幼なじみのモナに、先週「行けば？　どっちでもいいでしょ」と言い、
//   見送りに行くか決められずに、遠足で二人が来たモスクで時間をつぶしている。
// - 子どものころの二人の決まり（作り話の決まり。この土地の習わしではない）：「どっちでも」を三回言ったら罰。井戸をのぞいて、
//   映った自分の顔に本音を言う。隣の家の言い伝え（泥棒が三人、三日三晩）から、九歳の二人が作った。
//   ラナは彼女の「どっちでも」を指で数える（一回目・二回目よ）。三回目を避けて、彼女が「じゃあ、両方」と言い返す。
// - 彼女は、空港の案内を三回閉じて三回開いたラナを見ていて、「ここ、隠れるのにいい場所なんですね」とからかい返す
//   （第2問のラージーンが、塔の跡に一年隠れた話を受ける）。
// - ラナの主張：方舟が着いた後、洪水の残りの水はこの井戸に入り、今も底にたまっている。井戸はためておくもの。
//   わたしも、顔を見たら引き止めてしまうから、見送りに行かない。
//   推理（方舟はこの丘に着いた・洪水の最後の水はこの井戸から引いていった）：言い伝えの中のこの井戸は、水をためた所ではなく、
//   水が出ていった口。水が引いて、方舟の人たちは外へ出られた。ラナは百回聞いた話を、自分に都合よく覚えていた。
// - 笑い：恋をしている人がのぞくと恋しい人の顔が映る、という井戸を、ラナに言われて彼女がのぞく。映ったのは自分の困った顔。
//   電話でラナが自分で三回目の「どっちでも」を言いかけ、彼女が黙って指を三本立てる。ラナは罰として井戸をのぞきながら本音を言う
//   （「両方！　以上！」。彼女の「両方」を借りる）。電話の向こうのモナは、声の響きで井戸の前だと分かる。
// - 丘の方舟・中庭の井戸・恋人の顔・泥棒の話は、どれも家の言い伝え（Wikipedia では要出典の印）。言い伝えとして話す。
// 終わりの選択肢で、フラグ eg_cairo_rana_called を立てる（SNS の下書きが読む。意味は「ラナが、発つ前の友だちに電話をかけた」）。

::: observation cairo_ibn_tulun
name: イブン・トゥールーン・モスク
description: らせんの塔の下の日陰で、女性が一人、携帯の画面を閉じたり開いたりしている。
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
// クイズ1の答え（羊皮紙を指に巻いた言い伝え）を先に言わない。彼女の問い「どうして外に」で止める。
=== eg_cairo_ibn_tulun_guide ===
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
入口で靴を脱いで、手に提げた。足の裏に、日を吸った石の温かさが来る。
# speaker: narrator
中は、四方をアーチの回廊に囲まれた、広い中庭だった。
# speaker: narrator
九世紀の終わりに建ち、元の形をよく残すモスクとしては、エジプトでいちばん古い。
# speaker: heroine
# emotion: surprised
……静か。外は、あんなにクラクションが鳴ってたのに
# speaker: narrator
{heroine_name}は回廊の柱のあいだから中庭を見渡して、それから、ずっと上を見た。
# speaker: narrator
壁のてっぺんに、れんがの透かし飾りが、端から端まで並んでいる。
# speaker: heroine
# reaction: heroine,smile,music
見て、壁の上。人が手をつないで、ずらっと並んでるみたい
# speaker: heroine
# emotion: teasing
千年以上、手をつないだまま。……腕、疲れないのかな
# speaker: narrator
中庭の真ん中に、丸い屋根の小さな建物が一つ。その向こう、回廊の屋根の上に、塔が一本突き出している。
# speaker: narrator
塔の外側を、階段がぐるりと巻いて上っていた。
# speaker: heroine
# reaction: heroine,surprised,question
階段が、外にある
# speaker: heroine
どうして、わざわざ外に巻いたんだろう。……雨が降らない国だから？
# speaker: narrator
自分の答えに首をかしげながら、{heroine_name}は塔のほうへ歩きだした。
->->

// ───── 推理クイズC（証拠連結）。
// 地図に出る条件は頭の # when:（カイロの本筋を2つ終えた後）。地図から行く場面（地図の出来事と同じID。頭の # observe: で観察の欄を開く）。
// 第1問・第2問はモスクの塔の下。第2問の後に隣の家（ガイヤー・アンダーソン博物館）の中庭の井戸へ移って、主張と資料と第3問。
=== eg_cairo_special_c_ibn_tulun ===
# scene
# title: 三回目は罰
# when: count cairo_stories >= 2
# person: eg_rana
# observe: cairo_ibn_tulun
-> eg_cairo_ibn_tulun_guide ->
-> observe ->
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
塔の足もとの日陰に、女性が一人、壁にもたれていた。
# speaker: narrator
手の中の携帯に、空港の出発の案内が開いている。親指で閉じて、また開く。
# speaker: eg_rana
# introduce: eg_rana
雨じゃないわよ
# speaker: heroine
# reaction: heroine,surprised,question
え？
# speaker: eg_rana
階段が外にある理由。さっき、言ってたでしょ。雨が降らない国だから、って。……かわいい答えだけど、違う
# speaker: eg_rana
ラナ。この近所で育ったの。遠足のたびにここへ連れてこられて、同じ話を百回聞いた
# speaker: eg_rana
塔の話と、隣の家の井戸の話。どっちから聞きたい？
# speaker: heroine
えっと……どっちでも
# speaker: narrator
ラナは何も言わずに、人さし指を一本立てた。
# speaker: eg_rana
一回目
# speaker: heroine
# reaction: heroine,surprised,question
……一回目？
# speaker: eg_rana
気にしないで。じゃあ、塔から。この形はね、えらい人の照れ隠しから生まれたの

::: quiz eg_cairo_ibn_tulun_parchment
difficulty: easy
question: 「この塔の形は、えらい人の照れ隠しから生まれたの」とラナは言います。言い伝えでは、モスクを建てたイブン・トゥールーンは、何をしているところを見られたのでしょう？
answer: 羊皮紙を、うっかり指にくるくる巻きつけていた。
answer: 自分のひげを、指でくるくるねじっていた。
answer: 階段を、うっかり外側から上ろうとしていた。
correct: 1
hint: 塔の外を、階段がくるくると巻いている。手もとで巻けて、設計にも使えそうな物は？
right: 言い伝えでは、役人たちと座っていたイブン・トゥールーンが、うっかり羊皮紙を指に巻きつけていました。何をしているのかと聞かれて、照れながら「ミナレットの設計だ」と答えた。それが、この螺旋の塔になったと語られます。
wrong: 言い伝えでは、イブン・トゥールーンは、うっかり羊皮紙を指に巻きつけていました。何をしているのかと聞かれて、照れながら「ミナレットの設計だ」と答えた、という話です。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    当たり。照れ隠しの一言で、塔が一本、建っちゃったの
- else:
    # speaker: eg_rana
    正解は、羊皮紙。指に巻いてるところを見られて、照れ隠しに「塔の設計だ」って言ったのよ
}
# speaker: heroine
# reaction: heroine,smile,music
照れ隠しで、塔一本
# speaker: eg_rana
言い訳は、大きいほうが通るの。……ちなみに学者に言わせると、イラクのサーマッラーにある螺旋の塔をまねた形
# speaker: eg_rana
今の石の塔は、何度も直された後のもの
# speaker: eg_rana
昔の本には、元の塔の階段は、ラクダが二頭並んで上れるくらい広かった、なんて書いてあるのよ
# speaker: heroine
# reaction: heroine,surprised,exclamation
ラクダが、二頭
# speaker: eg_rana
盛ってると思う。遠足のとき、モナと二人で、ラクダの真似して上ろうとして怒られた
# speaker: narrator
ラナの手の中で、携帯が短く震えた。彼女は画面を見て、伏せた。
# speaker: eg_rana
……でね。この塔には、もう一つ話があるの。この塔の、元の姿の中に、一年隠れてた人がいる

::: quiz eg_cairo_ibn_tulun_lajin_vow
difficulty: medium
question: 13世紀の終わり、スルタン殺しに加わったラージーンが、荒れはてたこのモスクに逃げこみ、元のミナレットの跡に隠れて一年を過ごしました。マムルーク朝の書き手によれば、彼は隠れながら何を誓ったでしょう？
answer: 生きのびてスルタンになれたら、このモスクを直す。
answer: 外へ出られたら、二度と塔には上らない。
answer: 助かったら、外の階段を内側に作り直す。
correct: 1
hint: 中庭の真ん中の丸屋根の泉の建物と、木の説教壇は、彼の時代のもの。
right: マムルーク朝の書き手によれば、スルタン・アシュラフ・ハリールの暗殺に加わったラージーンは、荒れはてていたこのモスクの元のミナレットの跡に隠れて、みじめな一年を過ごしました。そして、神が救い、スルタンにしてくださるなら、このモスクを直す、と誓ったといいます。本当にスルタンになった彼は、1296年に大きな修復を始めました。中庭の真ん中の泉と丸屋根の建物、木の説教壇は、そのときのものです。
wrong: 塔に上らない誓いでも、階段を作り直す誓いでもありません。マムルーク朝の書き手によれば、ラージーンは隠れながら、スルタンになれたらこのモスクを直す、と誓いました。本当にスルタンになって、1296年に修復を始めます。中庭の真ん中の泉の建物は、そのときのものです。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    そう。誓ったら、ほんとにスルタンになって、ほんとに直したの
- else:
    # speaker: eg_rana
    誓ったのは、このモスクを直すこと。で、ほんとにスルタンになって、ほんとに直したの
}
# speaker: narrator
ラナは、中庭の真ん中の丸屋根を、あごで指した。
# speaker: eg_rana
あれが、約束を守った分
# speaker: eg_rana
人殺しの片棒をかついで、逃げこんで、誓って、王さまになって、約束だけはきっちり守る。……ややこしい人
# speaker: heroine
# emotion: teasing
……ここ、隠れるのに、いい場所なんですね
# speaker: eg_rana
何が言いたいの
# speaker: heroine
# reaction: heroine,teasing,music
その画面。空港の案内、さっきから三回閉じて、三回開いてます
# speaker: narrator
ラナは自分の携帯を見下ろし、それから、ゆっくり{heroine_name}を見た。
# speaker: eg_rana
……見てたの。言うわね、あなた
# speaker: eg_rana
友だち。モナ。今日の飛行機で、シドニーへ行くの。向こうで働くって
# speaker: eg_rana
先週、「行くの？」って聞かれて、わたし、「行けば？　どっちでもいいでしょ」って言ったの
# speaker: eg_rana
それきり話してない。見送りに行くか、決められない
# speaker: eg_rana
だから、遠足の場所で隠れてるの。……ラージーンみたいに。一年はいないけど
# speaker: eg_rana
で、隣の家の井戸を見に行く？　それとも、塔に上る？
# speaker: heroine
わたしは、どっちでも……
# speaker: narrator
言い終わる前に、ラナの指が二本立っていた。
# speaker: eg_rana
二回目よ
# speaker: heroine
# reaction: heroine,exasperated,sweat
だから、それ、何の数ですか
# speaker: eg_rana
モナと作った、子どものころの決まり。「どっちでも」を三回言ったら、罰。井戸をのぞいて、映った自分の顔に、本音を言うの
# speaker: eg_rana
隣の家の言い伝えから作ったのよ
# speaker: eg_rana
泥棒が三人入ったとき、床の下に眠る聖者さまが三人とも目を見えなくして、三日三晩、家の中をうろうろさせた
# speaker: eg_rana
……だから、三回目は罰
# speaker: heroine
# reaction: heroine,surprised,sweat
泥棒と「どっちでも」が、同じ扱い……
# speaker: eg_rana
九歳が決めたのよ。で？　井戸？　塔？
# speaker: narrator
ラナの薬指が、立つ準備をして、ぴくりと動いた。
# speaker: heroine
# emotion: teasing
……じゃあ、両方
# speaker: eg_rana
両方！
# speaker: heroine
# emotion: smile
井戸を見て、それから塔。両方です
# speaker: narrator
ラナは噴き出しかけて、途中で、ふっと黙った。立てた二本の指を、ゆっくり下ろす。
# speaker: eg_rana
……ずるい。そういう答え、あったのね
# speaker: eg_rana
行きましょ。井戸が先
# speaker: narrator
モスクを出て、外の壁に沿って少し歩く。壁に寄りかかるように建った古い家の戸口を、ラナは慣れた足取りでくぐった。
# speaker: narrator
中は、急に涼しい。木の格子の窓に囲まれて、石を敷いた中庭がある。
# speaker: eg_rana
クレタの女の家。十六世紀と十七世紀の家を、二つつないだの。『007』の映画にも出たのよ。英国のスパイが、この家を歩いたの
# speaker: heroine
# reaction: heroine,surprised,exclamation
スパイ映画まで
# speaker: eg_rana
隠れる話ばっかりね、この辺
# speaker: narrator
中庭の隅に、低い縁の井戸があった。コウモリの井戸と呼ばれ、深さは十五メートルほどあるという。
# speaker: narrator
のぞきこむと、ずっと下に、暗い水の気配だけがあった。
# speaker: eg_rana
先に言っておく。わたしが空港に行かない理由
-> eg_cairo_special_c_ibn_tulun_claim ->
# speaker: heroine
# emotion: serious
……ためておく井戸、ですか
# speaker: heroine
方舟がこの丘に着いて、それから、水はどうなったんだろう。……話を並べてみたら、分かるかも
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_ibn_tulun
    # speaker: eg_rana
    それは塔の話。家の話。わたしが言ってるのは、この井戸の水のこと
    # speaker: eg_rana
    ……罰は、まだ一回分、残ってるわよ
    # speaker: heroine
    # emotion: worried
    方舟の丘と、この井戸。……水は、どっちへ行ったんだろう
    -> stop
}
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
{heroine_name}が手帳に二つの言い伝えを並べて書くと、ラナがそれをのぞきこんだ。
# speaker: eg_rana
方舟は、この丘に着いた。……で、洪水の最後の水は、この井戸から……
# speaker: narrator
読み上げる声が、そこで止まった。

::: quiz eg_cairo_ibn_tulun_well_legend
difficulty: hard
question: 「底には、今も大洪水の水がたまってるの」とラナは言い張っていました。二つの言い伝えを合わせると、言い伝えの中で、この井戸は何をした所でしょう？
answer: 方舟が流れ着いた丘で、洪水の最後の水が抜けていった所。
answer: 引かなかった洪水の水を、外へ出さないようにためておいた所。
answer: 方舟を造る前に、ノアが水を汲んだ所。
correct: 1
hint: 方舟が丘に着いても、まわりが水のままでは、誰も外へ出られない。最後の水は、どこへ行った？
right: モスクの建つ丘には、ノアの方舟が流れ着いたのはアララト山ではなくここ、という言い伝えがあり、隣の家の伝説では、その洪水の最後の水が、中庭の井戸から引いていったとされます。言い伝えの中で、この井戸は水をためた所ではなく、水が出ていった口なのです。家の伝説は、1935年からこの家に住んだイギリス人の収集家ガイヤー・アンダーソンが集めて、本にしました。どれも言い伝えで、方舟や洪水が本当にここであったという話ではありません。
wrong: 言い伝えの中で、この井戸は洪水の水をためた所ではありません。方舟が着いた丘で、洪水の最後の水が抜けていった所として語られます。言い伝えなので、方舟や洪水が本当にここであった証拠にはなりません。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    ……ためてない。出ていったのね、水。この井戸から
- else:
    # speaker: eg_rana
    ……違う。ためてないの。最後の水は、この井戸から出ていった。そういう話だった
}
{
- quiz_score == 3:
    # speaker: eg_rana
    全問。……遠足、何回来たの？　わたしより多いでしょ
- quiz_score == 2:
    # speaker: eg_rana
    二つ。罰は、見逃してあげる
- else:
    # speaker: eg_rana
    ……ほとんど、わたしがしゃべっちゃった。案内料、取ろうかしら
}
# speaker: eg_rana
方舟が着いても、まわりが水のままじゃ、誰も外に出られない。水が引いて、やっと、みんな出ていけた
# speaker: eg_rana
出ていかせた井戸なのね、これ。ためておく井戸じゃなくて
# speaker: narrator
ラナは井戸の縁に両手をついて、しばらく黙っていた。
# speaker: eg_rana
百回聞いたのに。自分に都合のいいほうで、覚えてた
# speaker: heroine
# emotion: smile
百一回目で、合いましたね
# speaker: eg_rana
……言うわね、本当に
# speaker: eg_rana
じゃあ、ついでに。この井戸、もう一つ言い伝えがあるの
# speaker: eg_rana
恋をしてる人がのぞくと、自分の顔じゃなくて、恋しい人の顔が映るんだって
# speaker: eg_rana
のぞいてみて
# speaker: heroine
# reaction: heroine,surprised,blush
わ、わたしですか
# speaker: eg_rana
二回も「どっちでも」って言った人に、断る権利はないの
# speaker: narrator
{heroine_name}は、ちらりとこちらを見た。それから井戸の縁に両手をついて、そろそろと身を乗り出した。
# speaker: narrator
暗い水の、ずっと下。丸い空の切れはしと、そこに乗った顔が一つ。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……わたしの顔でした。思ったより、困った顔
# speaker: eg_rana
自分の顔！
# speaker: narrator
ラナが噴き出した。格子の窓に、笑い声が跳ね返る。
# speaker: eg_rana
隣の人の顔じゃなくて、残念ね
# speaker: heroine
# reaction: heroine,shy,anger
残念とか、言ってません
# speaker: eg_rana
わたしがのぞいても、同じ顔よ、きっと。困った顔
# speaker: narrator
ラナは笑いの残った顔のまま、携帯を取り出した。今度は、出発の案内を閉じなかった。その上から、名前を押した。
# speaker: narrator
呼び出しの音が、二回、三回。
# speaker: eg_rana
モナ？　……うん、わたし。今どこ。……搭乗口？　もう？
# speaker: eg_rana
待って、切らないで、二十秒でいいから。……あのね、先週の。あれは、べつに、どっちでも——
# speaker: narrator
{heroine_name}が、黙って指を三本立てた。
# speaker: narrator
ラナは{heroine_name}の指をにらんだ。にらんだまま、口の端が持ち上がっていく。
# speaker: eg_rana
……三回目。分かったわよ。罰でしょ
# speaker: narrator
ラナは携帯を耳に当てたまま、井戸の縁に片手をついて、中をのぞきこんだ。
# speaker: eg_rana
モナ、聞いて。行ってほしいの。向こうで、うまくいってほしいの。……でも、寂しいの
# speaker: eg_rana
どっちでもよくなかった。全然、よくなかった。行ってほしいのも、寂しいのも、ほんと
# speaker: eg_rana
……両方！　以上！
# speaker: narrator
井戸の中で、最後の一言が小さく響いた。
# speaker: narrator
電話の向こうで、何か短い返事があったらしい。ラナの耳が、少し赤くなった。
# speaker: eg_rana
……「声が響いてる。井戸の前でしょ」だって。「罰、払ったのね」って
# speaker: narrator
搭乗の案内が鳴ったのか、電話はそこで切れた。ラナは画面を見つめて、それから、格子の向こうの空を見上げた。
# speaker: eg_rana
返事は、着いてから送るって。……着くまで、一日近くある。それまでに、もうちょっとましな言い方、考えとかなきゃ
# speaker: eg_rana
あなたの「両方」、借りたわ。返さないけど
# speaker: narrator
# leave: enemy
ラナは片手を挙げて、背を向けた。家の階段を、一段とばしで下りていく。言い直しの練習らしい早口が、下からまだ聞こえていた。
# speaker: narrator
中庭に、二人と井戸だけが残った。
* [「三本目の指、よく間に合ったね」 # option: fingers]
    # set: eg_cairo_rana_called
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    ずっと数えてたもの。……数えられっぱなしは、くやしいから
* [「『両方』、いい答えだった」 # option: both]
    # set: eg_cairo_rana_called
    # rel: trust +1
    # speaker: heroine
    # emotion: shy
    とっさに出ただけ。……でも、出てよかった。ラナさんの分まで
* [「ラナさん、走っていったね」 # option: ran]
    # set: eg_cairo_rana_called
    # speaker: heroine
    # emotion: smile
    うん。もう、どこにも間に合わないのにね。……でも、走りたくなるの、分かる
-
# speaker: heroine
# emotion: teasing
……わたしも、罰、半分払っておく
# speaker: heroine
さっきの「どっちでも」。ほんとは、塔の話から聞きたかったの。二回目のは、井戸
# speaker: heroine
# reaction: heroine,smile,music
だから「両方」って言えて、ちょっと得した
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_ibn_tulun_claim ===
# background: eg_bg_cairo_ibn_tulun
# speaker: eg_rana
方舟は、この丘に着いた。洪水の残りの水は、みんな、この井戸に入ったの。だから底には、今も大洪水の水がたまってる
# speaker: eg_rana
井戸は、ためておくもの。出ていかせない
# speaker: eg_rana
わたしも、そう。モナの顔を見たら、きっと「行かないで」って言っちゃう。……だから、見送りには行かない。それでいいの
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
