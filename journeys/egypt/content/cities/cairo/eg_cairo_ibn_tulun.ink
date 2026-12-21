INCLUDE modules.ink
-> DONE

// イブン・トゥールーン・モスク。行っても行かなくてもよい寄り道。
// ここは何か：9世紀にイブン・トゥールーンが建てたモスク。建てたころの形をよく残すモスクとしては、エジプトでいちばん古い。
// 見どころ（歩く順）：広い中庭と回廊 → 壁の上の透かし飾り → 外に階段の巻くらせんの塔（クイズ1：照れ隠しの言い伝え。本当はサーマッラーの塔をまねたと学者は見る）→
//   隣の「クレタの女の家」（今は博物館）の中庭の井戸（推理と第2問）→ 推理の後の場面で、らせんの塔に上る。
// コツ：モスクで靴を預かってくれた人には、小さなお礼（バクシーシ）。
// 案内役は、近所で育ったラナ（今日シドニーへ発つ幼なじみのモナを、見送りに行けずにいる）。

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


// 旅の展示室の展示。写真は journey.data.json の assets、解説の出典は cairo.data.json の gallery/exhibits.json。
// 塔の外の階段のわけ（第1問の答え）は書かない。囲む所：壁の上の飾りの列 0 0.7 1 0.28。

::: exhibit eg_exhibit_cairo_ibn_tulun_crenellations
name: 壁の上の透かし飾り
place: イブン・トゥールーン・モスク
description: モスクの壁のてっぺんに並ぶ、れんがを透かし彫りにした飾りです。その形は、人が手をつないで並ぶ姿を、どこか思わせます。モスクの中の飾りの模様から形を取ったのだろう、と考えられています。
description: モスクは876年から879年にかけて、アフマド・イブン・トゥールーンが建てました。ミナレットのほかは、ほとんどがれんがでできています。
photo_note: Mark Muehlhaeusler さんが2013年に撮った写真です（Flickr、CC BY 2.0）。奥に見えるのが、らせん階段の塔です
image: eg_img_cairo_ibn_tulun_crenellations
:::



// ───── 観光案内。靴を預けて小さなお礼（コツ）→ ここは何か → 今日見る三つ → 壁の上の飾り → らせんの塔。
// 塔の外の階段のわけ（第1問の答え）は先に言わない。彼女の問い「どうして外に」で止める。
=== eg_cairo_ibn_tulun_guide ===
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
# term: eg_term_shoes
入口で靴を脱ぐと、番のおじいさんが預かってくれた。{heroine_name}は、小さなお札を一枚、そっと手渡した。
# speaker: heroine
# emotion: smile
こういう小さな手伝いには、小さなお礼をするんだって。バクシーシっていうの
# speaker: narrator
アーチの回廊に囲まれた、広い中庭に出た。外のクラクションの音が、急に遠くなった。
# speaker: narrator
回廊の太い柱も、アーチも、壁も、石ではなく、れんがを積んで造ってある。
# speaker: heroine
# emotion: surprised
れんがなんだ……。それで千年以上もってるって、すごいね
# speaker: heroine
ここがイブン・トゥールーン・モスク。九世紀に、イブン・トゥールーンっていう人が建てたの。建てたころの形をよく残すモスクでは、エジプトでいちばん古いんだって
# speaker: heroine
# emotion: teasing
見たいのは三つ。壁の上の飾りと、らせんの塔。それから、隣の古いおうちの井戸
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
回廊の屋根の向こうに、塔が一本突き出している。その外側を、階段がぐるりと巻いて上っていた。
# speaker: heroine
# reaction: heroine,surprised,question
どうして、わざわざ外側に階段を巻きつけたんだろう。……雨が降らない国だから？
# speaker: narrator
自分の答えに首をかしげながら、{heroine_name}は塔のほうへ歩きだした。
->->

// ───── 推理クイズC（証拠連結）。塔の下で、近所で育ったラナが案内役になる。
// 塔の言い伝え（第1問）と、学者の見方（サーマッラーの塔）→ ラナの友だちモナが今日シドニーへ発つ →
// 隣の「クレタの女の家」（今は博物館）の中庭の井戸 → 主張と推理と第2問（井戸は水をためた所ではなく、洪水の水が出ていった口）→
// 恋しい人の顔が映る井戸の言い伝え → ラナがモナに電話する → 主人公の選択。
// 丘の方舟・中庭の井戸・恋人の顔の話は、どれも言い伝え。言い伝えとして話す。
// 終わりの選択肢で、フラグ eg_cairo_rana_called を立てる（SNS の下書きが読む。意味は「ラナが、発つ前の友だちに電話をかけた」）。
=== eg_cairo_special_c_ibn_tulun ===
# scene
# title: 水が出ていった井戸
# when: count cairo_stories >= 2
# person: eg_rana
# observe: cairo_ibn_tulun
-> eg_cairo_ibn_tulun_guide ->
-> observe ->
# background: eg_bg_cairo_ibn_tulun
# speaker: narrator
塔の足もとの日陰で、女性が一人、壁にもたれていた。携帯で空港の出発便の案内を開いては、親指で閉じている。
# speaker: eg_rana
# introduce: eg_rana
雨のせいじゃないわよ
# speaker: heroine
# reaction: heroine,surprised,question
え？
# speaker: eg_rana
階段が外にある理由のこと。かわいい答えだけど、違うわ
# speaker: eg_rana
わたしはラナ。この近所で育って、遠足のたびに、ここで同じ話を百回は聞かされたの
# speaker: eg_rana
この塔の形はね、言い伝えでは、えらい人の照れ隠しから生まれたの

::: quiz eg_cairo_ibn_tulun_parchment
difficulty: easy
question: 言い伝えでは、このモスクを建てたイブン・トゥールーンは、何をしているところを人に見られたのでしょう？
answer: 羊皮紙を、うっかり指にくるくると巻きつけていた。
answer: 自分のひげを、指でくるくるねじっていた。
answer: 塔の外側を、うっかりよじ登ろうとしていた。
correct: 1
hint: 塔の外を、階段がくるくると巻いている。手もとでくるくる巻けて、設計図にも使えそうな物は？
right: 言い伝えでは、イブン・トゥールーンはうっかり羊皮紙を指に巻きつけていました。何をしているのか聞かれて、照れ隠しに「ミナレット（塔）の設計だ」と答え、それがこのらせんの塔になったそうです。
wrong: 言い伝えでは、うっかり羊皮紙を指に巻きつけていたところを見られて、照れ隠しに「ミナレット（塔）の設計だ」と答えた、という話です。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    当たり。照れ隠しに言った一言で、塔が一本建っちゃったのよ
- else:
    # speaker: eg_rana
    正解は羊皮紙よ。指に巻いてるところを見られて、照れ隠しに「塔の設計だ」って言ったの
}
# speaker: eg_rana
でも、本当のところは、イラクのサーマッラーにあるらせんの塔をまねたんだろう、って学者は見てる。今の石の塔は、あとの時代に建て直したものなんだって
# speaker: heroine
# reaction: heroine,smile,music
わたしは、照れ隠しの話のほうが好きだな
# speaker: eg_rana
わたしも。遠足の子は、みんなそっちを覚えて帰るわ
# speaker: narrator
ラナの手の中で、携帯が短く震えた。ラナは画面をちらりと見て、すぐに伏せた。
# speaker: heroine
# emotion: teasing
……その携帯。空港の案内を、さっきから何回も開いたり閉じたりしてますよね
# speaker: eg_rana
……見てたのね。はっきり言うわね、あなた
# speaker: eg_rana
幼なじみのモナがね、今日の飛行機でシドニーに行くの。向こうで働くんだって
# speaker: eg_rana
先週「行ったほうがいいかな」って聞かれて、わたし、「行けば？　どっちでもいいでしょ」って言っちゃった。それから一度も話してないの
# speaker: eg_rana
空港へ見送りに行くかどうかも、まだ決められない。……ま、それはいいわ
# speaker: eg_rana
……隣の家の井戸、見に行く？　この近所の自慢なの
# speaker: narrator
# term: eg_term_mashrabiya
モスクの壁に寄りかかるように建つ古い家に入ると、木の格子窓に囲まれた、涼しい中庭があった。
# speaker: eg_rana
昔、クレタ島から来た女の人が住んでいたから、「クレタの女の家」って呼ばれてたの。今は博物館よ
# speaker: eg_rana
そのあと、イギリス人の収集家が住んで、この家の言い伝えを集めたの。それから、映画の『007』の撮影にも使われたのよ
# speaker: heroine
# emotion: surprised
え、スパイ映画の？　こんなに静かなおうちなのに
# speaker: narrator
中庭の隅に、縁の低い井戸がある。のぞきこんでも、ずっと下に暗い水がかすかに見えるだけだった。
# speaker: heroine
# emotion: surprised
深い……。底のほうに、少しだけ水が光ってる
# speaker: eg_rana
先に言っておくわ。わたしが空港に行かない理由を
-> eg_cairo_special_c_ibn_tulun_claim ->
# speaker: heroine
# emotion: serious
……水をためておく井戸、ですか。方舟がこの丘に着いて、そのあと、洪水の水はどうなったんだろう
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_ibn_tulun
    # speaker: eg_rana
    それは塔や、この家の話でしょ。わたしが言ってるのは、この井戸の水のことよ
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

::: quiz eg_cairo_ibn_tulun_well_legend
difficulty: hard
question: 「井戸の底には、今も大洪水の水がたまってるの」とラナは言っていました。二つの言い伝えを合わせると、この井戸は、言い伝えの中でどんな役目をした所でしょう？
answer: 方舟が流れ着いた丘で、洪水の最後の水が抜けていった所。
answer: 引かなかった洪水の水を、外へ出さないようにためておいた所。
answer: 方舟を造る前に、ノアが水を汲んだ所。
correct: 1
hint: 方舟が丘に着いても、まわりが水のままでは、誰も外へ出られない。洪水の最後の水は、どこへ行ったのだろう？
right: この丘には「方舟が流れ着いたのはこの丘だ」という言い伝えがあり、隣の家には「洪水の最後の水は中庭の井戸から引いていった」という言い伝えがあります。井戸は、水をためた所ではなく、水が出ていった口なのです。
wrong: 言い伝えの中で、この井戸は水をためておいた所ではありません。方舟が流れ着いた丘で、洪水の最後の水が抜けていった所として語られています。
:::

# background: eg_bg_cairo_ibn_tulun
{ quiz_correct:
    # speaker: eg_rana
    ……ためてなかった。水は、この井戸から出ていったのね
- else:
    # speaker: eg_rana
    ……違った。ためてなんかいない。洪水の最後の水は、この井戸から出ていったの
}
{
- quiz_score == 2:
    # speaker: eg_rana
    二問とも正解ね。……わたしより、ここに詳しいんじゃない？
- else:
    # speaker: eg_rana
    ……ほとんど、わたしがしゃべっちゃったわね。案内料、取ろうかしら
}
# speaker: eg_rana
水が引いて、やっとみんな方舟から出ていけた。……この井戸は、水を出ていかせた井戸なのね
# speaker: eg_rana
百回も聞いたのに。自分に都合のいいように覚えてたのね
# speaker: heroine
# emotion: smile
百一回目で、正しく覚えられましたね
# speaker: eg_rana
……本当に、はっきり言うわね。じゃあ、ついでにもう一つ教えてあげる
# speaker: eg_rana
この井戸、恋をしてる人がのぞくと、自分じゃなくて恋しい人の顔が映る、って言われてるの。のぞいてみて
# speaker: heroine
# reaction: heroine,surprised,blush
わ、わたしがですか
# speaker: narrator
{heroine_name}は、ちらりとこちらを見た。それから井戸の縁に両手をついて、そろそろと身を乗り出した。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……わたしの顔でした。思ったより、困った顔をしてました
# speaker: eg_rana
自分の顔だったの！　……隣にいる人の顔じゃなくて、残念ね
# speaker: heroine
# reaction: heroine,shy,anger
残念だなんて、言ってません
# speaker: narrator
ラナは笑ったまま、携帯を取り出した。今度は出発の案内を閉じずに、モナの名前を押した。
# speaker: eg_rana
モナ？　……うん、わたし。もう搭乗口？　待って、二十秒でいいから
# speaker: narrator
ラナは携帯を耳に当てたまま、井戸の縁に片手をついて、中をのぞきこんだ。
# speaker: eg_rana
モナ、聞いて。行ってほしいの。向こうで、うまくいってほしい。……でも、寂しいの。どっちでもよくなんか、なかった
# speaker: narrator
井戸の中で、最後の一言が小さく響いた。電話の向こうで短い返事があったらしく、ラナの耳が少し赤くなった。
# speaker: heroine
# emotion: smile
……ちゃんと、届いたみたい
# speaker: eg_rana
「声が響いてる。井戸の前にいるんでしょ」だって。……じゃあね。塔にも上っていきなさい。せっかく、外に階段があるんだから
# speaker: narrator
# leave: enemy
ラナは片手を挙げて、背を向けた。家の階段を、一段とばしで下りていく。
* [「電話、間に合ってよかったね」 # option: fingers]
    # set: eg_cairo_rana_called
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    うん。……井戸に背中を押してもらったみたい。言い伝えって、こういうときに効くんだね
* [「ラナさん、本当のことを言えたね」 # option: both]
    # set: eg_cairo_rana_called
    # rel: trust +1
    # speaker: heroine
    # emotion: shy
    うん。……大事なことは、短くても、ちゃんと言ったほうがいいんだね
* [「ラナさん、走っていったね」 # option: ran]
    # set: eg_cairo_rana_called
    # speaker: heroine
    # emotion: smile
    うん。もう空港には間に合わないのにね。……でも、走りたくなる気持ち、分かるな
-
# speaker: heroine
# emotion: teasing
……井戸に映ったのがわたしの顔だったことは、忘れてね
# speaker: heroine
# emotion: smile
モスクに戻ろうか。まだ、日が高いし
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_ibn_tulun_claim ===
# background: eg_bg_cairo_ibn_tulun
# speaker: eg_rana
方舟は、この丘に着いたの。洪水の残りの水は、みんなこの井戸に入って、今も底にたまってる
# speaker: eg_rana
井戸は、水をためておくものよ。出ていかせたりしない
# speaker: eg_rana
わたしも同じ。モナの顔を見たら、きっと「行かないで」って言っちゃう
# speaker: eg_rana
……だから、見送りには行かない。それでいいの
->->

// ───── 会話（推理クイズの場面の後に一度だけ）。彼女が自分から「上ってみたい」と言い、らせんの塔に上る。上からは、屋根の向こうにたくさんのミナレットと、下の広い中庭が見える。
// 帰りに井戸を二人でのぞく。何が見えたかは書かない。恋の段階で距離の書き方だけ変える。効果はない。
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
ねえ。わたし、あの塔に上ってみたい
# speaker: heroine
# emotion: smile
井戸の次は、塔だよ。……上から見たカイロ、見てみたいの
-> eg_cairo_ibn_tulun_minaret_climb ->
# speaker: narrator
# term: eg_term_minaret
一段上るごとに、街が下へ遠ざかっていく。屋根の向こうに、ミナレットがいくつも立っていた。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_ibn_tulun_minaret_003
わ……。上から見ると、カイロって、塔だらけなんだね
# speaker: heroine
# emotion: surprised
下の中庭も、上から見ると本当に広いね。さっき歩いた回廊が、ぐるっと四角く囲んでる
# speaker: heroine
# emotion: teasing
……さっきの井戸、わたしの顔しか映らなかったのが、ちょっと悔しいな。帰りに、もう一回のぞいていかない？　今度は二人で
* [「一緒にのぞこう」 # option: together]
    # speaker: heroine
    # emotion: smile
    うん。一緒にね
* [「先にのぞいていいよ」 # option: you_first]
    # speaker: heroine
    ううん。一人でのぞくのは、もうやったもの
-
{ cond("stage >= 3"):
    # speaker: narrator
    # stand: close
    帰りぎわ、井戸の縁に二人で並んで身をかがめた。肩と肩が、今にも触れそうなほど近い。水面で、二人の影が一つに重なる。
- else:
    # speaker: narrator
    帰りぎわ、井戸の縁に二人で並んで身をかがめた。肩と肩の間には、こぶし一つ分のすきま。水面に、二人の影が並んで映る。
}
# speaker: narrator
# quiet: line
何が見えたかを、{heroine_name}は言わなかった。こちらも、言わなかった。
# speaker: heroine
# emotion: teasing
……内緒だよ
-> END

// ───── らせん階段を上る所。ミニゲーム「らせん階段を上る」（# minigame: minaret_climb。おまかせは in_step）。
// 結果の選択肢に関係値は付けない。どの結果でも、呼んだ所へ戻る。
=== eg_cairo_ibn_tulun_minaret_climb ===
# speaker: narrator
手すりのない階段を、{heroine_name}が先に立って上る。こちらは一段うしろからついていく。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_ibn_tulun_minaret_climb_001
先に行くね。……足音、聞いててよ
# speaker: narrator
# minigame: minaret_climb auto in_step
石の段に、{heroine_name}の足が、とん、と着いた。
* [階段：彼女の足どりに合わせて、一段ずつ上った # option: in_step]
    # speaker: heroine
    # emotion: teasing
    今の、足音がそろってたね。……わたしも合わせようとしてたの、気づいた？
* [階段：強い風で足を止めて、少し遅れた # option: paused]
    # speaker: heroine
    # emotion: surprised
    風って、急に来るんだね。……手すりがないの、忘れてた
* [階段：遅れてしまい、彼女が上で待っていた # option: she_waited]
    # speaker: heroine
    # emotion: teasing
    ゆっくりでいいよ。……わたし、先に景色を見ちゃったけど
-
->->
