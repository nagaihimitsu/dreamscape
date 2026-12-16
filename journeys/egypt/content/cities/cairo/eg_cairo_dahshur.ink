INCLUDE modules.ink
-> DONE

// ダハシュールの場所のファイル。メンフィスとダハシュールの日帰りツアー（cairo.data.json の tours の eg_cairo_tour_dahshur）の見学の行程 dahshur で開く。
// 観光地 cairo_dahshur の場面 eg_cairo_main_dahshur_battle（地図の出来事も同じID）。場面の中の順は 案内 → クイズ → 観察（-> observe -> は場面の終わり）。
// 相手は運転手のターレク（人物 eg_tarek。クイズの間は相手 enemy）。ツアーの行程の場面は eg_cairo_tour_dahshur.ink。
// 2026-12-14 に一から書き直した（前の「カード二十一番〜二十三番」の筋はやめた）。
// 筋：
// - ターレクは、客のあくびを数取器で数える運転手。行きの車で、ウェストカー・パピルスの三つ目の話（スネフェル王の話）は
//   「お父さんの家」で話す、と約束した。問題を出しているあいだは、誰もあくびをしない（彼のやり方）。
// - 案内：途中で気が変わったような形。残った化粧石（1857年の写真の、はがされたピラミッドと比べる）。北の入口の木の階段。
// - 第1問：入口は、もう一つ（西の面の高い所）。北は沈まない星、西は日の沈む方、という見方（河江さん）。
// - 中：低く長い下りの通路。持ち送りの天井。第2問：部屋の木の梁は、海の向こうから船で運んだ杉。
//   パレルモ石の「杉を満たした船40艘」。上の部屋の石に王の名前がある（ターレクはまだ見つけていない）。
// - 外の影で、三つ目の話：退屈した王、二十人の漕ぎ手と網、トルコ石の魚の飾り。第3問：「代わりより、わたしのがいい」。
//   神官は湖の水を半分に重ねて拾った（12キュビトが24キュビトに）。彼女は胸のバッグの舟に触れる。
// - 砂に描いた名前の輪：スネフェル（s・nfr・w）。メンフィスで覚えた「ネフェル」（心臓と気管）が入っている。
//   完全になるまでピラミッドを三つ造った王。北の赤いピラミッドは、次の試し。でも、きれいに残ったのは、気の変わった方。
// 事実の元：Wikipedia「Bent Pyramid」「Red Pyramid」「Sneferu」「Westcar Papyrus」「Cartouche」「Nefer」、
//   観光・考古省（egymonuments.gov.eg）、Wikivoyage「Dahshur」、ブレステッド『Ancient Records of Egypt』1巻（1906年。パレルモ石）、
//   ペトリ『Egyptian Tales』（1895年）と Nederhof のウェストカー・パピルスの英訳、河江肖剰さんの動画（二つの入口の見方）。
// 架空【仮定】：ターレク、数取器、砂に描いた名前の輪、ターレクがまだ王の名前の石を見つけていないこと。

::: observation cairo_dahshur
name: ダハシュールの屈折ピラミッド
description: 砂の台地に立つ、途中で斜面の角度が変わったピラミッド。ふもとを、小さく見える人の列が歩いている。
image_asset: eg_img_cairo_dahshur
clues: eg_obs_cairo_dahshur_bend eg_obs_cairo_dahshur_casing eg_obs_cairo_dahshur_visitors
:::

::: clue eg_obs_cairo_dahshur_bend
observation: cairo_dahshur
kind: hotspot
title: 斜面の折れ目
description: 斜面の途中で、角度がゆるくなっている。下は約54度、上は43度。急な角度で積んだら不安定になったので上をゆるくした、という見方が多い。ほかに、王の死が近くて工事を急いだ、メイドゥムのピラミッドが崩れたのを見て用心した、などの説もある。上の部分は、石を水平に積んでいる。
:::

::: clue eg_obs_cairo_dahshur_casing
observation: cairo_dahshur
kind: hotspot
title: 今も残る化粧石
description: 下の方の面に、磨いた白い石灰岩の化粧石が広く残っている。ほかのピラミッドでは、ほとんどはがされてしまった石だ。斜面がとても急なので、石を取りに登るのが危なかったから、と言われるが、本当の理由ははっきりしない。
:::

::: clue eg_obs_cairo_dahshur_visitors
observation: cairo_dahshur
kind: hotspot
title: 小さな人の列
description: ふもとを歩く人が、豆粒のように小さく見える。ピラミッドの高さは105メートルもあるが、訪れる人はギザやサッカラよりずっと少ない。ダハシュールは1996年まで軍の土地で、旅行者は入れなかった。
:::

::: exhibit eg_exhibit_cairo_dahshur_brick_pyramid_1857
name: 化粧石をはがされたピラミッド（1857年ごろの写真）
place: ニューヨークのメトロポリタン美術館
description: イギリスの写真家フランシス・フリスが、1857年ごろにダハシュールで撮った写真です。
description: 外を覆っていた化粧石がはがされて、中の芯がむき出しになり、砂の山のように崩れています。美術館の記録の題は「ダハシュールのピラミッド」で、どのピラミッドかは書かれていません。
description: 屈折ピラミッドの面がなめらかに見えるのは、この写真ではがされている化粧石が、今も広く残っているからです。
photo_note: メトロポリタン美術館が公開している写真です（1973.608.2.1）
image: eg_img_cairo_dahshur_brick_pyramid_1857
:::

::: exhibit eg_exhibit_cairo_dahshur_nefer_amulet
name: ネフェルのお守り
place: ニューヨークのメトロポリタン美術館
description: 「よい」「美しい」を表す字「ネフェル」の形をした、小さなお守りです。ファイアンスという焼き物で作られていて、高さは2.2センチ。新王国の第18王朝、アメンヘテプ3世の時代（前1386〜前1347年ごろ）の物です。
description: 下のふくらみは心臓、上にのびる管は気管と考えられています。昔は、弦楽器のリュートの形だと説明されたこともありました。
description: この字は、町の名前「メン・ネフェル（メンフィス）」にも、王の名前「スネフェル」にも入っています。このお守りは、ルクソールの王家の谷の西の谷にあるアメンヘテプ3世の墓で、1915年にカーナーヴォン卿とカーターが発掘したときに見つかりました。
photo_note: メトロポリタン美術館が公開している写真です（26.7.1095）
image: eg_img_cairo_dahshur_nefer_amulet
:::

::: exhibit eg_exhibit_cairo_dahshur_corbel_ceiling
name: 屈折ピラミッドの中の、持ち送りの天井
place: ダハシュール（屈折ピラミッドの中の部屋）
description: 北の入口から長い下りの通路を降りた先の部屋は、天井がとても高く、「持ち送り」という積み方で閉じてあります。壁の石を、上へいくほど一段ずつ内側へずらして積み、いちばん上で天井を閉じる積み方です。
description: 最初の部屋の高さは12.6メートル。その奥の、王を葬るための部屋の天井は、高さが17.2メートルあります。写真は、部屋の中から天井を見上げたところで、石の段が上へいくほど内側へせり出して、四角い枠がだんだん小さくなっていくのが見えます。
description: ギザの大ピラミッドの大回廊の壁も、石を一段ごとに6〜10センチずつ内側へずらして積んでいます。
photo_note: Djehouty さんが2019年に撮った写真です（Wikimedia Commons、CC BY-SA 4.0）
image: eg_img_cairo_dahshur_corbel_ceiling
:::

// 【観光案内】頭の札のない普通の knot。場面が最初に呼ぶ。
// クイズの答え（二つ目の入口・梁の木・漕ぎ手の返事）は言わない。
=== eg_cairo_dahshur_guide ===
# background: eg_bg_cairo_dahshur
# speaker: narrator
車を降りると、風の音しか聞こえなかった。砂の上に、変わった形のピラミッドが一つ立っている。
# speaker: narrator
下の方は急な斜面なのに、途中から、角度がふっとゆるくなっている。
# speaker: heroine
# reaction: heroine,surprised,question
なんだか、途中で気が変わったみたい
# speaker: eg_tarek
# term: eg_term_sneferu
本当に、気が変わったんです。スネフェル王の、屈折ピラミッドです
# speaker: eg_tarek
下は五十四度くらいの角度で積み始めて、途中から四十三度に変えました
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # emotion: smile
    サッカラのピラミッドは階段だったけど、こっちは段がなくなって、坂になってるね
    # speaker: eg_tarek
    はい。階段から坂へ変わる、そのあいだで迷った跡です
}
# speaker: narrator
近づくと、下の方の面は思ったよりなめらかだった。白っぽい石の面が、日の光を照り返している。
# speaker: eg_tarek
# term: eg_term_casing_stone
これは、外側を覆っていた化粧石です。ほかのピラミッドでは、ほとんどはがされてしまいました
# speaker: narrator
ターレクは携帯電話を出して、写真を一枚こちらに見せた。色の褪せた、古い写真だった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_dahshur_brick_pyramid_1857
砂の中に、崩れかけた山のようなものが立っている。
# speaker: eg_tarek
百七十年くらい前に撮った、このあたりのピラミッドです。化粧石をはがされると、こうなります
# speaker: heroine
# reaction: heroine,surprised_big,sweat
服をはがされちゃったんだ……
# speaker: heroine
じゃあ、どうしてこっちは、はがされなかったんですか？
# speaker: eg_tarek
角度が急すぎて、石を取りに登るのが危なかったから、と言う人がいます。でも、本当のところはよく分かっていません
# speaker: narrator
見回しても、ほかの旅行者は数えるほどしかいない。土産物売りの呼び声も、ここでは聞こえなかった。
# speaker: narrator
北の面の低い所に、木の階段が架けてあった。その上に、四角く黒い入口が開いている。
# speaker: eg_tarek
入口は、あそこです。北の面にあります
# speaker: heroine
# emotion: teasing
# term: eg_term_khufu
ねえ、ターレクさん。クフ王のお父さん、スネフェル王の家に着きましたよ。約束の三つ目の話は？
# speaker: eg_tarek
……中を見てからです
->->

// 【クイズ】1本の流れ（「::: quiz」の欄でクイズ）。ターレクのやり方：問題を出しているあいだは、誰もあくびをしない。
=== eg_cairo_main_dahshur_battle ===
# scene
# title: 退屈な王さま
# on_done: count cairo_stories
# person: eg_tarek
# observe: cairo_dahshur
-> eg_cairo_dahshur_guide ->
# background: eg_bg_cairo_dahshur
# speaker: eg_tarek
ここからは、問題を出しながら行きます
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ……運転手の、ひとり言の問題です
}
# speaker: heroine
# reaction: heroine,surprised,question
問題？
# speaker: eg_tarek
問題を出しているあいだに、あくびをしたお客さまは、まだ一人もいません
# speaker: heroine
# reaction: heroine,happy,music
あ、それも、あくびを出させない作戦なんだ
# speaker: eg_tarek
父が考えた作戦です。……では、一つ目
# speaker: narrator
ターレクは、木の階段の上の黒い入口を指さした。

::: quiz eg_cairo_dahshur_west_door
difficulty: easy
question: 屈折ピラミッドの入口の一つは、北の面の低い所にあります。でも、入口はもう一つあります。どこにあるでしょう？
answer: 東の面の、低い所
answer: 西の面の、高い所
answer: 南の面の、てっぺん近く
correct: 2
hint: 北は、夜になっても沈まない星がある方角です。もう一つの入口は、毎日太陽が沈んでいく方角にあります。
right: 二つ目の入口は、西の面の、地面から33メートルほどの高い所にあります。北の入口は下の部屋へ、西の入口は上の部屋へ通じ、二つは中の細い通路でつながっています。ピラミッドの入口がふつう北にあるのは、王が北の空の沈まない星へ向かうため、と考えられています。西は、日の沈む方角。太陽の信仰が強くなったこの時代に、西にも入口を造ったのだろう、という見方があります（入口が二つある理由は、はっきりとは分かっていません）。
wrong: 二つ目の入口は、西の面の、地面から33メートルほどの高い所にあります。北の入口は下の部屋へ、西の入口は上の部屋へ通じ、中でつながっています。北は王が向かう沈まない星の方角、西は日の沈む方角、という見方があります。
:::

# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: eg_tarek
    西です。北の入口は、王が星へ帰る道。西の入口は、太陽が沈む道。……そう考える人がいます
- else:
    # speaker: eg_tarek
    西の面の、高い所です。北の入口は、王が星へ帰る道。西の入口は、太陽が沈む道。……そう考える人がいます
}
# speaker: heroine
# emotion: smile
星の道と、夕日の道。玄関が二つもある家なんだね
# speaker: eg_tarek
わたしたちは、星の道の方から入ります
# speaker: narrator
木の階段を上がって、入口をくぐった。そこから、細い通路がまっすぐ下へのびている。
# speaker: narrator
背中を丸め、手すりにつかまって降りていく。前を行く{heroine_name}の髪が、天井の石に触れそうだった。
# speaker: heroine
# reaction: heroine,surprised,sweat
ひ、低い……。これ、どこまで続くの？
# speaker: eg_tarek
八十メートルくらいです
# speaker: heroine
# reaction: heroine,exasperated,sweat
八十メートル……！
# speaker: narrator
空気がだんだんひんやりしてきた。最後の段を降りると、急に頭の上が高く開けた。
# speaker: narrator
# exhibit: eg_exhibit_cairo_dahshur_corbel_ceiling
石の壁は、上へいくほど一段ずつ内側へせり出している。見上げても暗くて、天井がどこまで高いのか分からない。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_dahshur_corbel_ceiling
天井が……階段を逆さにしたみたい
# speaker: eg_tarek
# exhibit: eg_exhibit_cairo_dahshur_corbel_ceiling
石を少しずつ内側へずらして積んで、天井を閉じています
# speaker: eg_tarek
# exhibit: eg_exhibit_cairo_dahshur_corbel_ceiling
ギザのいちばん大きなピラミッドの中にある、大回廊と同じ作り方です
# speaker: narrator
奥の部屋には、黒っぽい木の梁が、壁から壁へ何本も渡してあった。石ばかりの部屋の中で、そこだけが木の色をしている。
# speaker: eg_tarek
二つ目の問題です。あの木は、四千六百年前に造られたときのままの木です

::: quiz eg_cairo_dahshur_cedar
difficulty: medium
question: 屈折ピラミッドの部屋には、造られた当時のままの木の梁が渡してあります。四千六百年前のこの木は、どこから来たのでしょう？
answer: ナイルの岸に生えていた、ナツメヤシの幹
answer: 海の向こうから、船で運んできた杉
answer: 砂漠の下から掘り出した、もっと古い時代の木
correct: 2
hint: この王の時代の記録に、「ある木を満たした船がたくさんやって来た」と書いてあります。
right: 部屋の梁は、杉の木です。この王スネフェルの時代を記した年代記（パレルモ石）には、「杉の木を満たした船40艘を運んだ」と書かれ、杉で長さ100キュビトの船を造ったこと、王宮の扉を杉で作ったことも記されています。杉は、海の向こうのレバノンのあたりから運ばれたと考えられています。梁が何のために渡されたのかは、ひびの入った部屋を支えるため、という見方と、葬りの支度のための木組みだった、という見方に分かれています。
wrong: 梁は、海の向こうから船で運んだ杉の木です。この王の時代の年代記（パレルモ石）には、「杉の木を満たした船40艘を運んだ」と書かれています。杉は、レバノンのあたりから来たと考えられています。
:::

# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: eg_tarek
    # term: eg_term_cedar
    杉です。海の向こうから、船で運ばれてきた木です
- else:
    # speaker: eg_tarek
    # term: eg_term_cedar
    杉です。エジプトの木ではありません。海の向こうから、船で運ばれてきました
}
# speaker: eg_tarek
この王の時代の記録に、「杉を満たした船、四十艘」と書いてあります
# speaker: heroine
# reaction: heroine,surprised,exclamation
四十艘……。木を運ぶための、船の行列だね
# speaker: eg_tarek
王はその杉で、長さ五十メートルを超える船も造らせました。王宮の扉も、杉で作らせています
# speaker: narrator
{heroine_name}は、胸のバッグの上から、中の舟にそっと触れた。
# speaker: heroine
わたしの舟は、何の木でできてるんだろう。考えたこともなかった
# speaker: eg_tarek
それは、彫った人に聞くしかありません
# speaker: narrator
ターレクは懐中電灯で、天井近くの石を端から順に照らしていった。
# speaker: eg_tarek
本によると、上の部屋の石の一つに、王の名前が書いてあるそうです
# speaker: eg_tarek
# term: eg_term_sneferu
それで、これがスネフェル王のピラミッドだと分かりました
# speaker: heroine
どれですか？
# speaker: eg_tarek
……わたしは、まだ見つけられていません
# speaker: heroine
# reaction: heroine,happy,music
ふふ。じゃあ、ターレクさんの次の宿題ですね
# speaker: narrator
長い通路を、今度は上って戻った。外へ出ると、日の光が白くまぶしかった。
# speaker: narrator
ピラミッドの東側に、細い影ができていた。三人でその影の中に腰を下ろした。
# speaker: eg_tarek
# term: eg_term_khufu
クフ王のお父さんの家に着きました。約束どおり、三つ目の話をします
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ……ひとり言です
}
# speaker: eg_tarek
ある日、スネフェル王は退屈していました
# speaker: eg_tarek
王宮の部屋を一つ残らず歩き回って楽しいことを探しましたが、何も見つかりませんでした
# speaker: eg_tarek
王は、神官のかしらのジャジャエムアンクを呼びました。巻物を読む役の神官です
# speaker: eg_tarek
神官は言いました。「王宮の湖で、舟遊びをなさいませ」
# speaker: eg_tarek
「王宮のいちばん美しい娘たちに舟を漕がせて、湖を行ったり来たりするのをご覧なさいませ」
# speaker: eg_tarek
「岸の野原や鳥の巣を眺めれば、お心が晴れます」
# speaker: eg_tarek
すると、王は言いました
# speaker: eg_tarek
「金で飾った黒檀の櫂を二十本。子を産んだことのない、髪を編んだ美しい娘を二十人。それから、網を二十枚持ってこい」
# speaker: eg_tarek
「娘たちの服を脱がせて、その網を着せよ」
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
……網？　服の代わりに？
# speaker: eg_tarek
# term: eg_term_papyrus
……パピルスに書いてあるとおりに、言っただけです
# speaker: heroine
# emotion: teasing
王さまの退屈しのぎって、そういうことなんだ……
# speaker: narrator
彼女はちらりとこちらを見た。目が、笑いをこらえている。
# speaker: heroine
# emotion: teasing_big
今、想像した？
* [「……してない」 # option: didnt]
    # speaker: heroine
    # emotion: teasing
    うそ。目が泳いでるよ
* [「ちょっとだけ」 # option: a_little]
    # speaker: heroine
    # reaction: heroine,shy,sweat
    正直だね……。聞いたわたしのほうが、困っちゃうやつだ
* [黙って、ターレクに続きをうながす # option: go_on]
    # speaker: heroine
    # emotion: teasing
    あ、逃げた
-
# speaker: eg_tarek
……続けます
# speaker: eg_tarek
娘たちは、湖を行ったり来たりして舟を漕ぎました。王の心は晴れました
# speaker: eg_tarek
ところが、先頭で拍子をとっていた漕ぎ手の娘の、編んだ髪がもつれて、髪飾りが一つ、水に落ちてしまいました
# speaker: eg_tarek
# term: eg_term_turquoise
トルコ石でできた、新しい魚の形の飾りです
# speaker: eg_tarek
その娘は黙って、漕ぐのをやめました。すると、同じ側に並んだ娘たちも、みんな漕ぐのをやめてしまいました
# speaker: eg_tarek
王は聞きました。「なぜ漕がない」。娘は答えました。「魚の飾りが、水に落ちてしまいました」
# speaker: eg_tarek
王は言いました。「漕げ。代わりの飾りは、わたしがやろう」
# speaker: eg_tarek
三つ目の問題です。……娘は、何と答えたでしょう

::: quiz eg_cairo_dahshur_my_own
difficulty: medium
question: 湖でトルコ石の魚の飾りを水に落とし、漕ぐのをやめた漕ぎ手がいました。スネフェル王が「漕げ。代わりをやろう」と言うと、漕ぎ手は何と答えたでしょう？
answer: 「では、二つください」
answer: 「代わりより、わたしのがいいのです」
answer: 「では、王さまが漕いでください」
correct: 2
hint: 新しい飾りをもらっても、それは落としたあの飾りではありません。
right: 漕ぎ手は「代わりより、わたしのがいいのです」と答え、漕ぐのをやめたままでした。王は神官ジャジャエムアンクを呼び、神官は呪文で、湖の水の半分を、もう半分の上に重ねました。底の土器のかけらの上に落ちていた魚の飾りを拾って、持ち主に返します。まん中で12キュビト（6メートルほど）だった水の深さは、重ねたあと24キュビトになった、と書かれています。ウェストカー・パピルスで、クフ王の息子のバウエフラーが、父に語る話です。
wrong: 漕ぎ手は、二つ欲しいとも、王に漕げとも言いませんでした。「代わりより、わたしのがいいのです」。王は神官を呼び、神官は湖の水の半分を、もう半分の上に重ねて、底の飾りを拾って返しました。
:::

# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: eg_tarek
    そうです。「代わりより、わたしのがいい」。娘は王さまに、そう言いました
- else:
    # speaker: eg_tarek
    「代わりより、わたしのがいい」。娘は王さまに、そう言いました
}
# speaker: eg_tarek
それで、王は神官を呼びました。神官は呪文を唱えて、湖の水の半分を、もう半分の上に重ねました
# speaker: eg_tarek
すると湖の底が見えて、土器のかけらの上に、魚の飾りが落ちていました
# speaker: eg_tarek
神官はそれを拾って娘に返し、それから水を元に戻しました
# speaker: heroine
# reaction: heroine,surprised,question
湖を、半分に折りたたんだんだ……
# speaker: eg_tarek
まん中で六メートルくらいだった深さが、重ねたら十二メートルになった、と書いてあります
# speaker: eg_tarek
書いた人は、そこをちゃんと計算しているんです
# speaker: eg_tarek
王はその日、王宮のみんなと楽しく過ごしました。おしまいです
# speaker: narrator
{heroine_name}は膝を抱えたまま、しばらく黙っていた。それから、胸のバッグから白い帆の舟を出した。
# speaker: heroine
その娘さんの気持ち、わかるな
# speaker: heroine
この舟にも、似た舟がほかにあるんだって。でも、わたしはこれがいい。わたしが自分で選んだ、この舟が
# speaker: eg_tarek
……あの漕ぎ手の娘と、同じですね
# speaker: heroine
# emotion: smile
それに、王さまも怒らなかったんだね。漕ぐのをやめられちゃったのに
# speaker: eg_tarek
怒るかわりに、湖を半分に折りたたみました
# speaker: eg_tarek
この話の中で、王は神官のことを「兄弟」と呼んでいます。気さくな王さまとして書かれているんです
# speaker: narrator
ターレクは指で、砂の上に細長い輪を描いた。その輪の中に、小さな字を三つ並べて描く。
# speaker: narrator
一つ目は、たたんだ布のような形。二つ目は、ふくらんだ形から、横木のついた棒が上へのびている。
# speaker: narrator
三つ目は、ひよこのような鳥だった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# term: eg_term_memphis
あっ、真ん中の字！　メンフィスで見た、心臓とのどの字だ……
# speaker: eg_tarek
# local_word: eg_cairo_word_snefru
ネフェルです。ス・ネフェル・ウ。スネフェル王の名前です
# speaker: eg_tarek
意味は、「わたしを完全にしてくれた」。……その名前のとおり、完全なピラミッドができるまで、三つも造った王です
# speaker: eg_tarek
王の名前をこういう輪で囲むようになったのも、この王の時代からです
# speaker: narrator
ターレクは北を指さした。砂の向こうに、赤みがかった、低くて幅の広いピラミッドが見える。
# speaker: eg_tarek
# term: eg_term_red_pyramid
あれが赤いピラミッドです。王の、次の挑戦です。初めから、ゆるい角度で積みました
# speaker: eg_tarek
斜面がまっすぐなピラミッドが初めてうまくできたのは、あちらのほうです
# speaker: heroine
でも、外側の石がきれいに残ってるのは、こっちなんですよね。途中で気が変わったほうのピラミッド
# speaker: eg_tarek
……そういう見方は、どの本にも書いてありません
{
- quiz_score == 3:
    # speaker: eg_tarek
    三問とも正解です。問題のあいだ、あくびはゼロでした
- quiz_score == 2:
    # speaker: eg_tarek
    二問正解。いい数です。全部当たると、次が退屈になりますから
- else:
    # speaker: eg_tarek
    外れた問題の話のほうが、よく覚えられます。……わたしは、そうでした
}
# speaker: narrator
ターレクはポケットから数取器を出して、窓の数字を見た。0002のままだ。
# speaker: eg_tarek
あくびは、まだ二回のままです。記録が続いています
# speaker: eg_tarek
少し、このあたりを歩いてきてください。車を日陰に回しておきます
-> observe ->
-> END
