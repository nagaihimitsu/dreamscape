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
description: 砂の台地に立つ、途中で角度の変わったピラミッド。ふもとを、小さな人の列が歩いている。
image_asset: eg_img_cairo_dahshur
clues: eg_obs_cairo_dahshur_bend eg_obs_cairo_dahshur_casing eg_obs_cairo_dahshur_visitors
:::

::: clue eg_obs_cairo_dahshur_bend
observation: cairo_dahshur
kind: hotspot
title: 折れ目
description: 斜面の途中で、角度がゆるくなる。下は約54度、上は43度。急な角度で積んで不安定になったので上を緩めた、という見方が多いが、王の死が近くて急いだ、メイドゥムのピラミッドが崩れたのを見て用心した、などの説もある。上の部分は、石を水平に積んでいる。
:::

::: clue eg_obs_cairo_dahshur_casing
observation: cairo_dahshur
kind: hotspot
title: 残った化粧石
description: 下の方の面に、磨いた白い石灰岩の化粧石が広く残る。ほかのピラミッドでは、ほとんどはがされた石。いちばん急な古典的なピラミッドなので、石を取りに登るのが危なかったから、と言われるが、本当の理由ははっきりしない。
:::

::: clue eg_obs_cairo_dahshur_visitors
observation: cairo_dahshur
kind: hotspot
title: 小さな人の列
description: ふもとを歩く人が、豆粒のように小さい。ピラミッドの高さは105メートル。それでも、ギザやサッカラより、訪れる人はずっと少ない。ダハシュールは、1996年まで軍の土地で、旅行者は入れなかった。
:::

::: exhibit eg_exhibit_cairo_dahshur_brick_pyramid_1857
name: 化粧石をはがされたピラミッド（1857年ごろの写真）
place: ニューヨークのメトロポリタン美術館
description: イギリスの写真家フランシス・フリスが、1857年ごろにダハシュールで撮った写真です。
description: 外を覆っていた化粧石がはがされ、中の芯がむき出しになって、砂の山のように崩れています。美術館の記録の題は「ダハシュールのピラミッド」で、どのピラミッドかは書かれていません。
description: 屈折ピラミッドの面がなめらかに見えるのは、この化粧石が、今も広く残っているからです。
photo_note: メトロポリタン美術館が公開している写真です（1973.608.2.1）
image: eg_img_cairo_dahshur_brick_pyramid_1857
:::

::: exhibit eg_exhibit_cairo_dahshur_nefer_amulet
name: ネフェルのお守り
place: ニューヨークのメトロポリタン美術館
description: 「よい」「美しい」を表す字「ネフェル」の形をした、小さなお守りです。焼き物の一種のファイアンスで、高さは2.2センチ。新王国・第18王朝、アメンヘテプ3世の時代（前1386〜前1347年ごろ）のもの。
description: 下のふくらみは心臓、上にのびる管は気管と考えられています。昔は、弦楽器のリュートの形だと説明されたこともありました。
description: この字は、町の名前「メン・ネフェル（メンフィス）」にも、王の名前「スネフェル」にも入っています。ルクソールの王家の谷の西の谷にある、アメンヘテプ3世の墓で、1915年のカーナーヴォン卿とカーターの発掘で見つかった物です。
photo_note: メトロポリタン美術館が公開している写真です（26.7.1095）
image: eg_img_cairo_dahshur_nefer_amulet
:::

// 【観光案内】頭の札のない普通の knot。場面が最初に呼ぶ。
// クイズの答え（二つ目の入口・梁の木・漕ぎ手の返事）は言わない。
=== eg_cairo_dahshur_guide ===
# background: eg_bg_cairo_dahshur
# speaker: narrator
車を降りると、風の音しかしなかった。砂の上に、形の変わったピラミッドが一つ、立っている。
# speaker: narrator
下の方は、急な坂。途中から、角度がふっとゆるくなる。
# speaker: heroine
# reaction: heroine,surprised,question
……途中で、気が変わったみたい
# speaker: eg_tarek
# term: eg_term_sneferu
気が、変わったんです。スネフェル王の、屈折ピラミッド。下は五十四度くらいで積み始めて、途中から、四十三度
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # emotion: smile
    サッカラの階段のピラミッドから、段がなくなって、坂になってる
    # speaker: eg_tarek
    はい。階段から、坂へ。そのあいだの、迷った跡です
}
# speaker: narrator
近づくと、下の方の面は、思ったよりなめらかだった。白っぽい石が、日の光を平らに返している。
# speaker: eg_tarek
# term: eg_term_casing_stone
外を覆っていた化粧石です。ほかのピラミッドでは、ほとんど、はがされてしまった
# speaker: narrator
ターレクは、携帯電話の写真を一枚、こちらに向けた。色の褪せた、古い写真だった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_dahshur_brick_pyramid_1857
砂の中に、崩れかけた山のようなものが立っている。
# speaker: eg_tarek
百七十年くらい前の、このあたりのピラミッドです。化粧石をはがされると、こうなる
# speaker: heroine
# reaction: heroine,surprised_big,sweat
服を、はがされちゃったんだ……
# speaker: heroine
じゃあ、どうしてこっちは、はがされなかったんですか？
# speaker: eg_tarek
角度が急すぎて、石を取りに登るのが危なかった、と言う人がいます。……でも、本当は、よく分かっていません
# speaker: narrator
見回すと、ほかの旅行者は、数えるほどだった。土産物の呼び声も、ここにはない。
# speaker: narrator
北の面の、低い所に、木の階段が架かっていた。その上に、四角い黒い口が開いている。
# speaker: eg_tarek
入口は、あそこです。北
# speaker: heroine
# emotion: teasing
ねえ、ターレクさん。クフ王のお父さんの家に、着きましたよ。三つ目の話は？
# speaker: eg_tarek
……中を、見てからです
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
問題を出しているあいだに、あくびをしたお客さまは、まだ、いません
# speaker: heroine
# reaction: heroine,happy,music
作戦なんだ
# speaker: eg_tarek
父の作戦です。……一つ目
# speaker: narrator
ターレクは、木の階段の上の、黒い口を指さした。

::: quiz eg_cairo_dahshur_west_door
difficulty: easy
question: 屈折ピラミッドの入口の一つは、この北の面の、低い所にあります。でも、入口はもう一つあります。どこにあるでしょう？
answer: 東の面の、低い所
answer: 西の面の、高い所
answer: 南の面の、てっぺん近く
correct: 2
hint: 北は、夜も沈まない星の方角。もう一つは、毎日、太陽が沈んでいく方角。
right: 二つ目の入口は、西の面の、地面から33メートルほどの高い所にあります。北の入口は下の部屋へ、西の入口は上の部屋へ通じ、二つは中の細い通路でつながっています。ピラミッドの入口がふつう北にあるのは、王が北の空の沈まない星へ向かうため、と考えられています。西は、日の沈む方角。太陽の信仰が強くなったこの時代に、西にも入口を造ったのだろう、という見方があります（入口が二つある理由は、はっきりとは分かっていません）。
wrong: 二つ目の入口は、西の面の、地面から33メートルほどの高い所にあります。北の入口は下の部屋へ、西の入口は上の部屋へ通じ、中でつながっています。北は王が向かう沈まない星の方角、西は日の沈む方角、という見方があります。
:::

# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: eg_tarek
    西です。北は、星へ帰る道。西は、太陽が沈む道。……そう読む人がいます
- else:
    # speaker: eg_tarek
    西の、高い所です。北は、星へ帰る道。西は、太陽が沈む道。……そう読む人がいます
}
# speaker: heroine
# emotion: smile
星の道と、夕日の道。二つも玄関がある家なんだ
# speaker: eg_tarek
わたしたちは、星の方から入ります
# speaker: narrator
木の階段を上がって、入口をくぐる。そこから、細い通路が、まっすぐ下へのびていた。
# speaker: narrator
背中を丸めて、手すりにつかまって降りる。前を行く{heroine_name}の髪が、天井の石に触れそうだった。
# speaker: heroine
# reaction: heroine,surprised,sweat
ひ、低い……。どこまで続くの、これ
# speaker: eg_tarek
八十メートルくらいです
# speaker: heroine
# reaction: heroine,exasperated,sweat
八十……！
# speaker: narrator
空気が、だんだんひんやりしてきた。最後の段を降りると、急に、頭の上が開けた。
# speaker: narrator
石の壁が、上へいくほど、一段ずつ内側へせり出している。天井は、見上げても暗くて、どこまであるのか分からない。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
天井が……階段を、逆さにしたみたい
# speaker: eg_tarek
石を少しずつ内へずらして、天井を閉じています。ギザの大きなピラミッドの、中の大回廊と、同じ考え方です
# speaker: narrator
奥の部屋には、黒っぽい木の梁が、壁から壁へ、何本も渡してあった。石ばかりの中で、そこだけ、木の色だった。
# speaker: eg_tarek
二つ目。……あの木は、四千六百年前の、当時のままの木です

::: quiz eg_cairo_dahshur_cedar
difficulty: medium
question: 屈折ピラミッドの部屋には、当時のままの木の梁が渡してあります。四千六百年前のこの木は、どこから来たのでしょう？
answer: ナイルの岸に生えていた、ナツメヤシの幹
answer: 海の向こうから、船で運んできた杉
answer: 砂漠の下から掘り出した、もっと古い時代の木
correct: 2
hint: この王の時代の記録に、たくさんの船が、ある木を満たしてやって来た、と書いてある。
right: 部屋の梁は、杉の木です。この王スネフェルの時代を記した年代記（パレルモ石）には、「杉の木を満たした船40艘を運んだ」と書かれ、杉で長さ100キュビトの船を造ったこと、王宮の扉を杉で作ったことも記されています。杉は、海の向こうのレバノンのあたりから運ばれたと考えられています。梁が何のためかは、ひびの入った部屋を支えるため、という見方と、葬りの支度のための木組みだった、という見方に分かれています。
wrong: 梁は、海の向こうから船で運んだ杉の木です。この王の時代の年代記（パレルモ石）には、「杉の木を満たした船40艘を運んだ」と書かれています。杉は、レバノンのあたりから来たと考えられています。
:::

# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: eg_tarek
    杉です。海の向こうから、船で来た木
- else:
    # speaker: eg_tarek
    杉です。エジプトの木ではありません。海の向こうから、船で来た
}
# speaker: eg_tarek
この王の時代の記録に、こう書いてあります。「杉を満たした船、四十艘」
# speaker: heroine
# reaction: heroine,surprised,exclamation
四十艘……。木を運ぶための、船の行列だ
# speaker: eg_tarek
その杉で、長さ五十メートルを超える船も造らせました。王宮の扉も、杉
# speaker: narrator
{heroine_name}は、胸のバッグの上から、そっと舟に触れた。
# speaker: heroine
わたしの舟は、何の木なんだろう。……考えたこと、なかった
# speaker: eg_tarek
彫った人に、聞くしかありません
# speaker: narrator
ターレクは、懐中電灯で、天井近くの石を、端から順に照らしていった。
# speaker: eg_tarek
上の部屋の石の一つに、王の名前が書いてある、と本にあります。それで、これがスネフェル王のピラミッドだと分かった
# speaker: heroine
どれですか？
# speaker: eg_tarek
……わたしは、まだ見つけられていません
# speaker: heroine
# reaction: heroine,happy,music
ふふ。じゃあ、ターレクさんの、次の宿題
# speaker: narrator
長い通路を、今度は上りで戻る。外へ出ると、日の光が、白くまぶしかった。
# speaker: narrator
ピラミッドの東側に、細い影ができていた。三人で、その影の中に腰を下ろす。
# speaker: eg_tarek
お父さんの家に、着きました。三つ目の話を、します
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ……ひとり言です
}
# speaker: eg_tarek
スネフェル王は、ある日、退屈していました。王宮の部屋という部屋を歩き回って、楽しいことを探したけれど、何もなかった
# speaker: eg_tarek
王は、巻物を読む神官のかしら、ジャジャエムアンクを呼びました。神官は言いました。「王宮の湖で、舟遊びをなさいませ」
# speaker: eg_tarek
「王宮のいちばん美しい娘たちに漕がせて、行ったり来たりするのを、ご覧なさい」
# speaker: eg_tarek
「岸の野原や、鳥の巣を眺めれば、お心が晴れます」
# speaker: eg_tarek
王は言いました
# speaker: eg_tarek
「金で飾った黒檀の櫂を、二十本。子を産んだことのない、髪を編んだ美しい娘を、二十人。それから、網を二十枚」
# speaker: eg_tarek
「娘たちの服を脱がせて、その網を着せよ」
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
……網？　服の代わりに？
# speaker: eg_tarek
……書いてあるとおりに、言いました
# speaker: heroine
# emotion: teasing
王さまの退屈しのぎって、そういう……
# speaker: narrator
彼女は、ちらりとこちらを見た。目が、笑いをこらえている。
# speaker: heroine
# emotion: teasing_big
今、想像した？
* [「……してない」 # option: didnt]
    # speaker: heroine
    # emotion: teasing
    目が、泳いでる
* [「ちょっとだけ」 # option: a_little]
    # speaker: heroine
    # reaction: heroine,shy,sweat
    正直……。聞いたわたしが、困るやつだ
* [黙って、ターレクに続きをうながす # option: go_on]
    # speaker: heroine
    # emotion: teasing
    あ、逃げた
-
# speaker: eg_tarek
……続けます
# speaker: eg_tarek
娘たちは、湖を行ったり来たり漕ぎました。王の心は、晴れました
# speaker: eg_tarek
ところが、先頭で拍子をとっていた漕ぎ手の、編んだ髪がもつれて、飾りが一つ、水に落ちてしまった
# speaker: eg_tarek
新しいトルコ石の、魚の形の飾りです
# speaker: eg_tarek
その娘は、黙って、漕ぐのをやめました。すると、その側の娘たちも、みんな、漕ぐのをやめた
# speaker: eg_tarek
王が聞きました。「なぜ漕がない」。娘は言いました。「魚の飾りが、水に落ちました」
# speaker: eg_tarek
王は言いました。「漕げ。代わりを、わたしがやろう」
# speaker: eg_tarek
三つ目。……娘は、何と答えたでしょう

::: quiz eg_cairo_dahshur_my_own
difficulty: medium
question: 湖で、トルコ石の魚の飾りを落として漕ぐのをやめた漕ぎ手に、スネフェル王は「漕げ。代わりをやろう」と言いました。漕ぎ手は、何と答えたでしょう？
answer: 「では、二つください」
answer: 「代わりより、わたしのがいいのです」
answer: 「では、王さまが漕いでください」
correct: 2
hint: 新しい飾りをもらっても、それは、落としたあの飾りではない。
right: 漕ぎ手は「代わりより、わたしのがいいのです」と答え、漕ぐのをやめたままでした。王は神官ジャジャエムアンクを呼び、神官は呪文で、湖の水の半分を、もう半分の上に重ねました。底の土器のかけらの上に落ちていた魚の飾りを拾って、持ち主に返します。まん中で12キュビト（6メートルほど）だった水の深さは、重ねたあと24キュビトになった、と書かれています。ウェストカー・パピルスで、クフ王の息子のバウエフラーが、父に語る話です。
wrong: 漕ぎ手は、二つ欲しいとも、王に漕げとも言いませんでした。「代わりより、わたしのがいいのです」。王は神官を呼び、神官は湖の水の半分を、もう半分の上に重ねて、底の飾りを拾って返しました。
:::

# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: eg_tarek
    「代わりより、わたしのがいい」。……王さまに、そう言いました
- else:
    # speaker: eg_tarek
    「代わりより、わたしのがいい」。娘は、王さまに、そう言いました
}
# speaker: eg_tarek
それで、王は神官を呼びました。神官は呪文を唱えて、湖の水の半分を、もう半分の上に、重ねた
# speaker: eg_tarek
底が見えて、土器のかけらの上に、魚の飾りが落ちていた。神官はそれを拾って、娘に返しました。それから、水を元に戻した
# speaker: heroine
# reaction: heroine,surprised,question
湖を、半分に折ったんだ……
# speaker: eg_tarek
まん中で六メートルくらいの深さが、重ねたら、十二メートル。……書いた人は、そこを、ちゃんと計算しています
# speaker: eg_tarek
王は、その日を、王宮のみんなと楽しく過ごしました。おしまいです
# speaker: narrator
{heroine_name}は、膝を抱えたまま、しばらく黙っていた。それから、胸のバッグから、白い帆の舟を出した。
# speaker: heroine
わかるな、その人の気持ち
# speaker: heroine
この舟にも、似た舟が、ほかにもあるんだって。でも、わたしは、これがいい。わたしが選んだ、これが
# speaker: eg_tarek
……漕ぎ手と、同じです
# speaker: heroine
# emotion: smile
それに、王さまも、怒らなかったんだね。漕ぐのをやめられたのに
# speaker: eg_tarek
怒らないで、湖を、半分に折りました
# speaker: eg_tarek
この話の中で、王は、神官のことを「兄弟」と呼んでいます。……気さくな王さまに、書かれています
# speaker: narrator
ターレクは、指で、砂の上に細長い輪を描いた。輪の中に、小さな字を三つ並べる。
# speaker: narrator
たたんだ布のような形。棒に横木のついた、ふくらんだ形。それから、ひよこのような鳥。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
あっ、真ん中の！　心臓と、のど……
# speaker: eg_tarek
ネフェルです。ス・ネフェル・ウ。スネフェル
# speaker: eg_tarek
意味は、「わたしを、完全にしてくれた」。……完全になるまで、ピラミッドを三つ造った王です
# speaker: eg_tarek
王の名前を、こういう輪で囲むようになったのも、この王の時代からです
# speaker: narrator
ターレクは、北を指さした。砂の向こうに、赤みがかった、低く広いピラミッドが見える。
# speaker: eg_tarek
赤いピラミッドです。次の試し。初めから、ゆるい角度で積みました
# speaker: eg_tarek
面がまっすぐなピラミッドが、初めてうまくいったのは、あちらです
# speaker: heroine
でも、外の石がきれいに残ってるのは、こっちなんですよね。……途中で、気が変わった方
# speaker: eg_tarek
……それも、どの本にも書いていません
{
- quiz_score == 3:
    # speaker: eg_tarek
    三つとも。……問題のあいだ、あくびは、ゼロでした
- quiz_score == 2:
    # speaker: eg_tarek
    二つ。いい数です。全部当たると、次が、退屈になる
- else:
    # speaker: eg_tarek
    外れた問題の話の方が、よく覚えます。……わたしは、そうでした
}
# speaker: narrator
ターレクは、ポケットから数取器を出して、窓の数字を見た。0002。
# speaker: eg_tarek
記録が、続いています
# speaker: eg_tarek
少し、歩いてきてください。車を、日陰に回しておきます
-> observe ->
-> END
