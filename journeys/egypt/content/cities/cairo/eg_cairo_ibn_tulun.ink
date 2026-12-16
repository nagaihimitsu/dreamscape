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
description: らせんの塔の下の日陰で、女性が一人、携帯の画面を何度も閉じたり開いたりしている。
image_asset: eg_img_cairo_ibn_tulun
clues: eg_obs_cairo_ibn_tulun_spiral eg_clue_cairo_ibn_tulun_ark_hill eg_clue_cairo_ibn_tulun_flood_well eg_clue_cairo_ibn_tulun_samarra eg_clue_cairo_ibn_tulun_cretan_house
:::

::: clue eg_obs_cairo_ibn_tulun_spiral
observation: cairo_ibn_tulun
kind: hotspot
title: 塔の外を巻く、らせん階段
description: ミナレットの外側を、らせん階段がぐるりと巻きながら上っている。
:::

::: clue eg_clue_cairo_ibn_tulun_ark_hill
observation: cairo_ibn_tulun
kind: document
title: 感謝の丘の言い伝え
description: モスクは「感謝の丘（ゲベル・ヤシュクル）」という丘の上に建っている。ノアの方舟が流れ着いたのは、アララト山ではなくこの丘だという言い伝えがある。
:::

::: clue eg_clue_cairo_ibn_tulun_flood_well
observation: cairo_ibn_tulun
kind: document
title: 中庭の井戸の言い伝え
description: モスクの隣の家に伝わる話では、ノアの洪水の最後の水は、この家の中庭の井戸から引いていったという。
:::

::: clue eg_clue_cairo_ibn_tulun_samarra
observation: cairo_ibn_tulun
kind: document
title: サーマッラーの塔
description: 学者は、元のミナレットの外の階段は、イラクのサーマッラーにあるらせん状のミナレットをまねたものだと見ている。今の石の塔は、のちの時代に建て直されたものと考えられている。
:::

::: clue eg_clue_cairo_ibn_tulun_cretan_house
observation: cairo_ibn_tulun
kind: document
title: クレタの女の家
description: モスクの隣の家は、1545年と1631年に建った二つの家をつないだもの。クレタ島出身の女性が持ち主だったことから、「クレタの女の家」と呼ばれた。1935年からは、イギリス人の収集家ガイヤー・アンダーソンが住んだ。
:::

// 旅の展示室の展示（2026-12-16）。写真は journey.data.json の assets、解説の出典は cairo.data.json の gallery/exhibits.json。
// 塔の外の階段のわけ（クイズ1の答え）は書かない。囲む所：壁の上の飾りの列 0 0.7 1 0.28。

::: exhibit eg_exhibit_cairo_ibn_tulun_crenellations
name: 壁の上の透かし飾り
place: イブン・トゥールーン・モスク
description: モスクの壁のてっぺんに並ぶ、れんがを透かし彫りにした飾りです。その形は、人が手をつないで並ぶ姿を、どこか思わせます。モスクの中の飾りの模様から形を取ったのだろう、と考えられています。
description: モスクは876年から879年にかけて、アフマド・イブン・トゥールーンが建てました。ミナレットのほかは、ほとんどがれんがでできています。
photo_note: Mark Muehlhaeusler さんが2013年に撮った写真です（Flickr、CC BY 2.0）。奥に見えるのが、らせん階段の塔です
image: eg_img_cairo_ibn_tulun_crenellations
:::


// ───── 観光案内。
// クイズ1の答え（羊皮紙を指に巻いた言い伝え）を先に言わない。彼女の問い「どうして外に」で止める。
=== eg_cairo_ibn_tulun_guide ===
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
# term: eg_term_shoes
入口で靴を脱いで、手に持った。日に温められた石の温かさが、足の裏に伝わってくる。
# speaker: narrator
中に入ると、広い中庭があった。四方を、アーチの並ぶ回廊が囲んでいる。
# speaker: narrator
このモスクは、九世紀の終わりに建てられた。
# speaker: narrator
建てられたころの形をよく残すモスクとしては、エジプトでいちばん古い。
# speaker: heroine
# emotion: surprised
……静かだね。外では、あんなにクラクションが鳴ってたのに
# speaker: narrator
{heroine_name}は回廊の柱の間から中庭を見渡してから、ずっと上の方を見上げた。
# speaker: narrator
# exhibit: eg_exhibit_cairo_ibn_tulun_crenellations # exhibit_focus: 0 0.7 1 0.28
壁のてっぺんには、れんがで作った透かし模様の飾りが、端から端まで並んでいる。
# speaker: heroine
# reaction: heroine,smile,music
# exhibit: eg_exhibit_cairo_ibn_tulun_crenellations # exhibit_focus: 0 0.7 1 0.28
見て、壁の上の飾り。人が手をつないで、ずらっと並んでるみたい
# speaker: heroine
# emotion: teasing
# exhibit: eg_exhibit_cairo_ibn_tulun_crenellations # exhibit_focus: 0 0.7 1 0.28
千年以上も、ずっと手をつないだままなんだね。……腕、疲れないのかな
# speaker: narrator
中庭の真ん中に、丸い屋根の小さな建物が一つ建っている。
# speaker: narrator
その向こうでは、回廊の屋根の上に、塔が一本突き出していた。
# speaker: narrator
塔の外側を、階段がぐるりと巻いて上っていた。
# speaker: heroine
# reaction: heroine,surprised,question
あの塔、階段が外についてる
# speaker: heroine
どうして、わざわざ外側に階段を巻きつけたんだろう。……雨が降らない国だから？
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
塔の足もとの日陰で、女性が一人、壁にもたれて立っていた。
# speaker: narrator
手に持った携帯の画面には、空港の出発便の案内が開いている。
# speaker: narrator
その女性は、親指で画面を閉じては、また開いていた。
# speaker: eg_rana
# introduce: eg_rana
雨のせいじゃないわよ
# speaker: heroine
# reaction: heroine,surprised,question
え？
# speaker: eg_rana
階段が外にある理由のこと。さっき、雨が降らない国だからって言ってたでしょ
# speaker: eg_rana
かわいい答えだけど、違うわ
# speaker: eg_rana
わたしはラナ。この近所で育ったの
# speaker: eg_rana
遠足のたびにここへ連れてこられて、同じ話を百回は聞いたわ
# speaker: eg_rana
塔の話と、隣の家にある井戸の話。どっちから聞きたい？
# speaker: heroine
えっと……どっちでもいいです
# speaker: narrator
ラナは何も言わずに、人さし指を一本立てた。
# speaker: eg_rana
一回目ね
# speaker: heroine
# reaction: heroine,surprised,question
……一回目って？
# speaker: eg_rana
気にしないで。じゃあ、塔の話からね
# speaker: eg_rana
この塔の形は、えらい人の照れ隠しから生まれたの

::: quiz eg_cairo_ibn_tulun_parchment
difficulty: easy
question: 「この塔の形は、えらい人の照れ隠しから生まれたの」とラナは言います。言い伝えによると、このモスクを建てたイブン・トゥールーンは、何をしているところを人に見られたのでしょう？
answer: 羊皮紙を、うっかり指にくるくると巻きつけていた。
answer: 自分のひげを、指でくるくるねじっていた。
answer: 塔の外側を、うっかりよじ登ろうとしていた。
correct: 1
hint: 塔の外を、階段がくるくると巻いている。手もとでくるくる巻けて、設計図にも使えそうな物は？
right: 言い伝えでは、役人たちと座っていたイブン・トゥールーンが、うっかり羊皮紙を指に巻きつけていました。何をしているのかと聞かれた彼は、照れ隠しに「ミナレットの設計だ」と答えました。それが、このらせんの塔になったと語られています。
wrong: 言い伝えでは、イブン・トゥールーンは、うっかり羊皮紙を指に巻きつけていました。何をしているのかと聞かれて、照れ隠しに「ミナレットの設計だ」と答えた、という話です。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    当たり。照れ隠しに言った一言で、塔が一本建っちゃったのよ
- else:
    # speaker: eg_rana
    正解は羊皮紙よ。指に巻きつけてるところを見られて、照れ隠しに「塔の設計だ」って言ったの
}
# speaker: heroine
# reaction: heroine,smile,music
照れ隠しのために、塔を一本建てちゃったんですね
# speaker: eg_rana
言い訳は、大きいほうが通るものなのよ
# speaker: eg_rana
# term: eg_term_samarra
もっとも学者に言わせると、この形は、イラクのサーマッラーにあるらせんの塔をまねたものらしいけど
# speaker: eg_rana
それに、今の石の塔は、何度も直されたあとのものなの
# speaker: eg_rana
# term: eg_term_camel
昔の本には、元の塔の階段は、ラクダが二頭並んで上れるくらい広かった、なんて書いてあるのよ
# speaker: heroine
# reaction: heroine,surprised,exclamation
ラクダが二頭も並んで？
# speaker: eg_rana
話を盛ってると思うけどね
# speaker: eg_rana
遠足のとき、友だちのモナと二人でラクダの真似をして上ろうとして、怒られたっけ
# speaker: narrator
ラナの手の中で、携帯が短く震えた。ラナは画面をちらりと見て、すぐに伏せた。
# speaker: eg_rana
……それでね、この塔には、もう一つ話があるの
# speaker: eg_rana
昔の塔の跡に、一年も隠れてた人がいるのよ

::: quiz eg_cairo_ibn_tulun_lajin_vow
difficulty: medium
question: 13世紀の終わり、スルタンの暗殺に加わったラージーンという男が、荒れはてていたこのモスクに逃げこみ、元のミナレットの跡に一年隠れていました。マムルーク朝の歴史家によれば、彼は隠れている間に、何を誓ったでしょう？
answer: 生きのびてスルタンになれたら、このモスクを直す。
answer: 外へ出られたら、二度と塔には上らない。
answer: 助かったら、外の階段を内側に作り直す。
correct: 1
hint: 中庭の真ん中にある丸屋根の泉の建物と、木の説教壇は、彼の時代に作られたもの。
right: マムルーク朝の歴史家によれば、スルタン・アシュラフ・ハリールの暗殺に加わったラージーンは、荒れはてていたこのモスクの、元のミナレットの跡に隠れて、みじめな一年を過ごしました。そして、「神がわたしを救い、スルタンにしてくださるなら、このモスクを直します」と誓ったといいます。本当にスルタンになった彼は、1296年に大がかりな修復を始めました。中庭の真ん中にある丸屋根の泉の建物と、木の説教壇は、そのときのものです。
wrong: 塔に上らない誓いでも、階段を作り直す誓いでもありません。マムルーク朝の歴史家によれば、ラージーンは隠れている間に、「スルタンになれたら、このモスクを直します」と誓いました。そして本当にスルタンになって、1296年に修復を始めます。中庭の真ん中にある丸屋根の泉の建物は、そのときのものです。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    # term: eg_term_sultan
    そう。誓ったとおり、本当にスルタンになって、本当にモスクを直したの
- else:
    # speaker: eg_rana
    誓ったのは、このモスクを直すこと
    # speaker: eg_rana
    # term: eg_term_sultan
    それで、本当にスルタンになって、本当に直したのよ
}
# speaker: narrator
ラナは、中庭の真ん中の丸屋根を、あごで指した。
# speaker: eg_rana
あれが、そのときに直した所。ちゃんと約束を守ったのよ
# speaker: eg_rana
人殺しの片棒をかついで、ここに逃げこんで、誓って、王さまになって、約束だけはきっちり守った
# speaker: eg_rana
……ややこしい人よね
# speaker: heroine
# emotion: teasing
……ここって、隠れるのにいい場所なんですね
# speaker: eg_rana
……何が言いたいの？
# speaker: heroine
# reaction: heroine,teasing,music
その携帯の画面です。空港の案内を、さっきから三回閉じて、三回開いてますよね
# speaker: narrator
ラナは自分の携帯を見下ろしてから、ゆっくり{heroine_name}の方を見た。
# speaker: eg_rana
……見てたのね。はっきり言うわね、あなた
# speaker: eg_rana
友だちのモナがね、今日の飛行機でシドニーに行くの。向こうで働くんだって
# speaker: eg_rana
先週、モナに「わたし、行ったほうがいいかな」って聞かれたの
# speaker: eg_rana
そしたらわたし、「行けば？　どっちでもいいでしょ」って言っちゃった
# speaker: eg_rana
それから一度も話してないの。空港へ見送りに行くかどうかも、まだ決められない
# speaker: eg_rana
# term: eg_term_lajin
だから、遠足で来たこの場所に隠れてるの。……ラージーンみたいにね。一年もいる気はないけど
# speaker: eg_rana
それで、隣の家の井戸を見に行く？　それとも、塔に上る？
# speaker: heroine
わたしは、どっちでも……
# speaker: narrator
言い終わる前に、ラナの指が二本立っていた。
# speaker: eg_rana
二回目よ
# speaker: heroine
# reaction: heroine,exasperated,sweat
だから、それ、何を数えてるんですか
# speaker: eg_rana
子どものころ、モナと作った決まりよ。「どっちでも」を三回言ったら、罰があるの
# speaker: eg_rana
罰は、井戸をのぞいて、水に映った自分の顔に本音を言うこと
# speaker: eg_rana
隣の家の言い伝えから作ったのよ
# speaker: eg_rana
昔、隣の家に泥棒が三人入ったとき、床の下に眠る聖者さまが、三人とも目を見えなくしたんだって
# speaker: eg_rana
泥棒たちは三日三晩、家の中をうろうろさまよったそうよ
# speaker: eg_rana
……だから、三回目で罰なの
# speaker: heroine
# reaction: heroine,surprised,sweat
泥棒と「どっちでも」が、同じ扱いなんですか……
# speaker: eg_rana
九歳の子どもが決めたことだもの。で？　井戸？　塔？
# speaker: narrator
ラナの薬指が、今にも立ちそうに、ぴくりと動いた。
# speaker: heroine
# emotion: teasing
……じゃあ、両方で
# speaker: eg_rana
両方！
# speaker: heroine
# emotion: smile
井戸を見て、それから塔に上ります。両方です
# speaker: narrator
ラナは噴き出しかけたが、途中でふっと黙った。立てていた二本の指を、ゆっくり下ろす。
# speaker: eg_rana
……ずるい。そういう答え方もあったのね
# speaker: eg_rana
行きましょ。井戸が先ね
# speaker: narrator
モスクを出て、外の壁に沿って少し歩いた。
# speaker: narrator
モスクの壁に寄りかかるように、古い家が建っている。ラナは慣れた足取りで、その戸口をくぐった。
# speaker: narrator
# term: eg_term_mashrabiya
家の中は、急に涼しくなった。木の格子窓に囲まれて、石を敷いた中庭がある。
# speaker: eg_rana
# term: eg_term_gayer_anderson
ここは「クレタの女の家」。十六世紀の家と十七世紀の家を、二つつないだものなの
# speaker: eg_rana
『007』の映画にも出たのよ。英国のスパイが、この家の中を歩いたの
# speaker: heroine
# reaction: heroine,surprised,exclamation
スパイ映画にまで出てたんですか
# speaker: eg_rana
この辺は、隠れる話ばっかりね
# speaker: narrator
中庭の隅に、縁の低い井戸があった。「コウモリの井戸」と呼ばれていて、深さは十五メートルほどあるという。
# speaker: narrator
のぞきこんでも、ずっと下の方に、暗い水がかすかに見えるだけだった。
# speaker: eg_rana
先に言っておくわ。わたしが空港に行かない理由を
-> eg_cairo_special_c_ibn_tulun_claim ->
# speaker: heroine
# emotion: serious
……水をためておく井戸、ですか
# speaker: heroine
方舟がこの丘に着いて、そのあと、洪水の水はどうなったんだろう
# speaker: heroine
……言い伝えを並べてみたら、分かるかも
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_ibn_tulun
    # speaker: eg_rana
    それは塔や、この家の話でしょ。わたしが言ってるのは、この井戸の水のことよ
    # speaker: eg_rana
    ……罰は、まだ一回分残ってるわよ
    # speaker: heroine
    # emotion: worried
    方舟が着いた丘と、この井戸。……洪水の水は、どこへ行ったんだろう
    -> stop
}
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
{heroine_name}が手帳に二つの言い伝えを並べて書くと、ラナがそれをのぞきこんだ。
# speaker: eg_rana
方舟は、この丘に着いた。……それで、洪水の最後の水は、この井戸から……
# speaker: narrator
読み上げる声が、そこで止まった。

::: quiz eg_cairo_ibn_tulun_well_legend
difficulty: hard
question: 「井戸の底には、今も大洪水の水がたまってるの」とラナは言い張っていました。二つの言い伝えを合わせて考えると、この井戸は、言い伝えの中でどんな役目をした所でしょう？
answer: 方舟が流れ着いた丘で、洪水の最後の水が抜けていった所。
answer: 引かなかった洪水の水を、外へ出さないようにためておいた所。
answer: 方舟を造る前に、ノアが水を汲んだ所。
correct: 1
hint: 方舟が丘に着いても、まわりが水のままでは、誰も外へ出られない。洪水の最後の水は、どこへ行ったのだろう？
right: モスクの建つ丘には、「ノアの方舟が流れ着いたのはアララト山ではなく、この丘だ」という言い伝えがあります。そして隣の家の伝説では、その洪水の最後の水が、中庭の井戸から引いていったとされます。つまり言い伝えの中で、この井戸は水をためておいた所ではなく、水が出ていった出口なのです。家の伝説は、1935年からこの家に住んだイギリス人の収集家ガイヤー・アンダーソンが集めて、本にまとめました。どれも言い伝えで、方舟や洪水が本当にここであったという話ではありません。
wrong: 言い伝えの中で、この井戸は洪水の水をためておいた所ではありません。方舟が流れ着いた丘で、洪水の最後の水が抜けていった所として語られています。言い伝えなので、方舟や洪水が本当にここであった証拠にはなりません。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    ……ためてなかった。水は、この井戸から出ていったのね
- else:
    # speaker: eg_rana
    ……違った。ためてなんかいない。洪水の最後の水は、この井戸から出ていったの
    # speaker: eg_rana
    そういう話だった
}
{
- quiz_score == 3:
    # speaker: eg_rana
    全問正解ね。……ここに遠足で何回来たの？　わたしより多いんじゃない？
- quiz_score == 2:
    # speaker: eg_rana
    二問正解。罰は、見逃してあげる
- else:
    # speaker: eg_rana
    ……ほとんど、わたしがしゃべっちゃったわね。案内料、取ろうかしら
}
# speaker: eg_rana
方舟が丘に着いても、まわりが水のままじゃ、誰も外に出られない
# speaker: eg_rana
水が引いて、やっとみんな方舟から出ていけたのね
# speaker: eg_rana
この井戸は、水を出ていかせた井戸なのね。ためておく井戸じゃなくて
# speaker: narrator
ラナは井戸の縁に両手をついて、しばらく黙っていた。
# speaker: eg_rana
百回も聞いたのに。自分に都合のいいように覚えてたのね
# speaker: heroine
# emotion: smile
百一回目で、正しく覚えられましたね
# speaker: eg_rana
……本当に、はっきり言うわね
# speaker: eg_rana
じゃあ、ついでに教えてあげる。この井戸には、もう一つ言い伝えがあるの
# speaker: eg_rana
恋をしてる人がのぞくと、自分の顔じゃなくて、恋しい人の顔が映るんだって
# speaker: eg_rana
のぞいてみて
# speaker: heroine
# reaction: heroine,surprised,blush
わ、わたしがですか
# speaker: eg_rana
二回も「どっちでも」って言った人に、断る権利はないの
# speaker: narrator
{heroine_name}は、ちらりとこちらを見た。それから井戸の縁に両手をついて、そろそろと身を乗り出した。
# speaker: narrator
ずっと下の暗い水面に、丸く切り取られた空と、顔が一つ映っていた。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……わたしの顔でした。思ったより、困った顔をしてました
# speaker: eg_rana
自分の顔だったの！
# speaker: narrator
ラナが噴き出した。笑い声が、格子の窓に響く。
# speaker: eg_rana
隣にいる人の顔じゃなくて、残念ね
# speaker: heroine
# reaction: heroine,shy,anger
残念だなんて、言ってません
# speaker: eg_rana
わたしがのぞいても、きっと同じ顔が映るわ。困った顔がね
# speaker: narrator
ラナは、笑いの残った顔のまま携帯を取り出した。
# speaker: narrator
今度は、出発の案内を閉じなかった。そのまま電話の画面を開いて、モナの名前を押した。
# speaker: narrator
呼び出し音が、二回、三回と鳴る。
# speaker: eg_rana
モナ？　……うん、わたし。今どこにいるの？　……搭乗口？　もう？
# speaker: eg_rana
待って、切らないで。二十秒でいいから
# speaker: eg_rana
……あのね、先週のことだけど。あれは、べつに、どっちでも——
# speaker: narrator
{heroine_name}が、黙って指を三本立てた。
# speaker: narrator
ラナは{heroine_name}の指をにらんだ。にらんだまま、口の端が少しずつ上がっていく。
# speaker: eg_rana
……三回目ね。分かったわよ。罰でしょ
# speaker: narrator
ラナは携帯を耳に当てたまま、井戸の縁に片手をついて、中をのぞきこんだ。
# speaker: eg_rana
モナ、聞いて。行ってほしいの。向こうで、うまくいってほしい。……でも、寂しいの
# speaker: eg_rana
どっちでもよくなんかなかった。全然よくなかった
# speaker: eg_rana
行ってほしいのも、寂しいのも、本当なの
# speaker: eg_rana
……両方！　以上！
# speaker: narrator
井戸の中で、最後の一言が小さく響いた。
# speaker: narrator
電話の向こうで、何か短い返事があったらしい。ラナの耳が、少し赤くなった。
# speaker: eg_rana
……「声が響いてる。井戸の前にいるんでしょ」だって。「罰を払ったのね」って
# speaker: narrator
搭乗の案内が流れたのか、電話はそこで切れた。ラナは画面を見つめてから、格子の向こうの空を見上げた。
# speaker: eg_rana
返事は、向こうに着いてから送るって。……着くまで、一日近くかかるの
# speaker: eg_rana
それまでに、もうちょっとましな言い方を考えておかなきゃ
# speaker: eg_rana
あなたの「両方」、借りたわよ。返さないけど
# speaker: narrator
# leave: enemy
ラナは片手を挙げて、背を向けた。家の階段を、一段とばしで下りていく。
# speaker: narrator
下の方から、言い方を練習しているらしい早口が、まだ聞こえていた。
# speaker: narrator
中庭には、二人と井戸だけが残った。
* [「三本目の指、よく間に合ったね」 # option: fingers]
    # set: eg_cairo_rana_called
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    ずっと数えてたもの。……数えられてばっかりじゃ、くやしいから
* [「『両方』って、いい答えだったね」 # option: both]
    # set: eg_cairo_rana_called
    # rel: trust +1
    # speaker: heroine
    # emotion: shy
    とっさに出ただけだよ。……でも、言えてよかった。ラナさんの役にも立ったみたいだし
* [「ラナさん、走っていったね」 # option: ran]
    # set: eg_cairo_rana_called
    # speaker: heroine
    # emotion: smile
    うん。もう空港には間に合わないのにね。……でも、走りたくなる気持ち、分かるな
-
# speaker: heroine
# emotion: teasing
……わたしも、罰を半分だけ払っておくね
# speaker: heroine
さっきの「どっちでも」の本音
# speaker: heroine
一回目は、ほんとは塔の話から聞きたかったの。二回目は、井戸を見たかった
# speaker: heroine
# reaction: heroine,smile,music
だから「両方」って言えて、ちょっと得した
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_ibn_tulun_claim ===
# background: eg_bg_cairo_ibn_tulun
# speaker: eg_rana
方舟は、この丘に着いたの。洪水の残りの水は、みんなこの井戸に入った
# speaker: eg_rana
だから井戸の底には、今も大洪水の水がたまってるの
# speaker: eg_rana
井戸は、水をためておくものよ。出ていかせたりしない
# speaker: eg_rana
わたしも同じよ。モナの顔を見たら、きっと「行かないで」って言っちゃう
# speaker: eg_rana
……だから、見送りには行かない。それでいいの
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
ねえ。わたし、あの塔に上ってみたい
# speaker: narrator
# emotion: surprised
こちらが誘うより先に、{heroine_name}が言った。言ってから、自分で少し驚いた顔をする。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_ibn_tulun_minaret_002
……今の、「どっちでも」じゃなかったよね
# speaker: narrator
階段は塔の外側を回りながら、上へ行くほど細くなっていく。
-> eg_cairo_ibn_tulun_minaret_climb ->
# speaker: narrator
# term: eg_term_minaret
一段上るごとに、街が下へ遠ざかっていく。屋根の向こうに、ミナレットがいくつも立っていた。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_ibn_tulun_minaret_003
わ……。上から見ると、カイロって、塔だらけなんだね
# speaker: narrator
# photo: eg_album_c383 # photo_caption: 塔の上で、風に袖を押さえる
上の方は風が強い。{heroine_name}は袖を押さえながら、しばらく黙って街を見ていた。
# speaker: heroine
# voice: eg_cairo_ibn_tulun_minaret_010
モナさんの飛行機、もう飛んだかな
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_ibn_tulun_minaret_011
……さっきの井戸、わたしの顔しか映らなかったのが、ちょっと悔しいな
# speaker: heroine
# voice: eg_cairo_ibn_tulun_minaret_012
だから帰りに、もう一回のぞいていかない？　今度は一人じゃなくて、二人で
* [「一緒にのぞこう」 # option: together]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_ibn_tulun_minaret_007
    うん。一緒にね
* [「先にのぞいていいよ」 # option: you_first]
    # speaker: heroine
    # voice: eg_cairo_ibn_tulun_minaret_013
    ううん。一人でのぞくのは、もうやったもの
-
# speaker: narrator
帰りぎわ、隣の家の中庭に寄った。井戸の縁に、二人で並んで身をかがめる。
{ cond("stage >= 3"):
    # speaker: narrator
    # stand: close
    肩と肩が、今にも触れそうなほど近かった。水面が揺れて、二人の影が一つに重なる。
- else:
    # speaker: narrator
    肩と肩の間には、こぶし一つ分のすきまがあった。水面に、二人の影が並んで映る。
}
# speaker: narrator
# quiet: line
何が見えたかを、{heroine_name}は言わなかった。こちらも、言わなかった。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_ibn_tulun_minaret_009
……内緒だよ
-> END

// ───── らせん階段を上る所（2026-11-30）。ミニゲーム「らせん階段を上る」（# minigame: minaret_climb）。
// 彼女が先に立ち、主人公は一段うしろ。彼女の足どりに合わせて上る。風が来て彼女が壁に手をつくとき、角で止まるときは押さない。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、「一段ごとに、街が低くなった」へ戻る（変わるのは、その前の数行だけ）。おまかせは in_step。
=== eg_cairo_ibn_tulun_minaret_climb ===
# speaker: narrator
{heroine_name}が先に立ち、こちらは一段うしろからついていく。
# speaker: narrator
階段には手すりがなく、片側は塔の壁だけだった。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_ibn_tulun_minaret_climb_001
先に行くね。……足音、聞いててよ
# speaker: narrator
# minigame: minaret_climb auto in_step
石の段に、{heroine_name}の足が、とん、と着いた。
* [階段：彼女の足どりに合わせて、一段ずつ上った # option: in_step]
    # speaker: narrator
    彼女の足が段に着くのと同時に、こちらの足も段を踏んだ。
    # speaker: narrator
    二人分の足音が、塔の壁に一つになって響く。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_ibn_tulun_minaret_climb_002
    今の、足音がそろってたね。……わたしも合わせようとしてたの、気づいた？
* [階段：強い風で足を止めて、少し遅れた # option: paused]
    # speaker: narrator
    途中で、強い風が塔の壁に沿って吹きつけてきた。{heroine_name}は壁に手をつき、こちらも足を止める。
    # speaker: narrator
    風が過ぎるのを待って、二人はまた段に足をかけた。
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_ibn_tulun_minaret_climb_003
    風って、急に来るんだね。……手すりがないの、忘れてた
* [階段：遅れてしまい、彼女が上で待っていた # option: she_waited]
    # speaker: narrator
    風が吹いたり角を曲がったりするたびに、足が遅れた。
    # speaker: narrator
    気づくと、{heroine_name}は上の段で壁にもたれて、こちらを見下ろしていた。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_ibn_tulun_minaret_climb_004
    ゆっくりでいいよ。……わたし、先に景色を見ちゃったけど
-
->->
