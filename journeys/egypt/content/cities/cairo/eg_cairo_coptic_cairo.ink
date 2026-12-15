INCLUDE modules.ink
-> DONE

// オールド・カイロのコプト地区（吊り下げ教会）の場所のファイル。観光案内・本筋（相手デミアナ）・工房の差しこみ・地下鉄に初めて乗るときの会話。
// 2026-12-14に、観光案内と本筋を一から書き直した（案Bの書く順の19番目。前の「消した一枚」の、祈る人を撮って外で待たされる筋はやめた）。
// 筋：彼女の息で、デミアナの金箔が一枚飛び、彼女の人さし指に貼りつく。「弁償します」に、デミアナは笑って
//   「帰るまで、その金を落とさなかったら、帳消し」。場面のあいだじゅう、彼女は人さし指をかばって歩く。終わりに「まだ光ってる」で帳消し。
// - クイズ1（要塞の門の塔）・クイズ2（ノアの方舟の天井）は残し、問いの前置きを書き直した。
// - 天井を撮ろうと構えた携帯の画面に、祈るウンム・ミーナが入り、彼女は自分で携帯を下ろす。
// - デミアナが父の口まねで言い伝え（モカッタムの山）を語り、彼女は「おとぎ——」を言い直す（「言い直した人は、はじめて」）。
//   続きは、祈りを終えたウンム・ミーナが自分から話す（片目の男は皮なめしのシモン。毎朝、年寄りと病人に水を運んだ）。デミアナが訳す。
//   言い伝えは言い伝えとして語り、論破しない。カリフのその後は使わない。
// - ウンム・ミーナの問い「二人は、夫婦？」に、主人公が答える（噛み合い。どの答えでも、彼女は真っ赤になる）。
// - クイズ3は、ゲニザの問いをやめ、コプト語の字の問い（ギリシャ文字に、古代エジプトの崩し字デモティックから取った字を足した）に替えた。
//   「コプト」は「エジプト人」という意味の言葉から。生命の印アンクは、取っ手つきの十字に。古代とのつながりの話をここに置く。
// - ウンム・ミーナは話すが、新しい人物の札は作らない（アラビア語で話し、デミアナが訳す。台詞は地の文の中に書く）。
// 小話の出典は cairo.data.json（クイズは sources、会話は scenes/catalog.json の eg_cairo_main_coptic_cairo_battle）。

::: observation cairo_coptic_cairo
name: オールド・カイロのコプト地区
description: 吊り下げ教会の階段の上で、若い女性が聖画に金を貼っている。
image_asset: eg_img_cairo_coptic_cairo
clues: eg_obs_cairo_coptic_cairo_bell_towers eg_obs_cairo_coptic_cairo_stairs eg_obs_cairo_coptic_cairo_raised_church
:::

::: clue eg_obs_cairo_coptic_cairo_bell_towers
observation: cairo_coptic_cairo
kind: hotspot
title: 二つの鐘楼
description: 鐘楼が二つ並ぶ正面は19世紀のもの。通りの鉄の門をくぐり、狭い中庭の先に見える。
:::

::: clue eg_obs_cairo_coptic_cairo_stairs
observation: cairo_coptic_cairo
kind: hotspot
title: 入口へ上る階段
description: 教会へは29段の階段を上る。昔の旅人は「階段の教会」と呼んだ。
:::

::: clue eg_obs_cairo_coptic_cairo_raised_church
observation: cairo_coptic_cairo
kind: hotspot
title: 高い所の教会
description: 吊り下げ教会の名は、ローマの要塞バビロンの門の上に建ち、身廊が通路の上に架かっていることから。
:::

// ───── 観光案内。
// クイズ1の答え（要塞の門の塔の上）を先に言わない。彼女の「上に答えがある気がする」は、クイズの後の
// デミアナの「上じゃなくて、足の下」で返す。黒い服の女性は、ウンム・ミーナ。
=== eg_cairo_coptic_cairo_guide ===
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
とがった石のアーチの下で、鉄の門が半分だけ開いていた。
# speaker: narrator
くぐると、狭い中庭。その先に、鐘楼を二つ並べた白い正面が見える。
# speaker: heroine
ここが、吊り下げ教会……
# speaker: narrator
{heroine_name}は正面を見上げ、左右を見て、もう一度見上げた。
# speaker: heroine
# emotion: surprised
……どこも、吊り下がってない。ちゃんと地面に建ってる
# speaker: narrator
入口へは、細い階段が一本、上へ続いている。
# speaker: narrator
上り口で、黒い服の年配の女性が胸の前で十字を切り、細いろうそくを一本持って、一段ずつ上っていった。
# speaker: heroine
# emotion: serious
……祈りに来る人の階段なんだね。静かに行こう
# speaker: narrator
女性が上りきるのを待ってから、二人も一段目に足をかけた。
# speaker: heroine
# emotion: teasing
数えながら上ってもいい？　名前の謎、上に答えがある気がする
->->

// ───── 本筋。
=== eg_cairo_main_coptic_cairo_battle ===
# scene
# title: 指先の金
# on_done: count cairo_stories
# person: eg_demiana
# observe: cairo_coptic_cairo
-> eg_cairo_coptic_cairo_guide ->
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
二十九段。最後の段で、{heroine_name}は振り返って、肩で一つ息をした。
# speaker: narrator
入口の脇の、日の当たる壁ぎわに、低い腰掛けが一つ。若い女性が膝に板をのせ、身をかがめている。
# speaker: narrator
板に描かれた聖人の後ろで、地の半分だけが、金色に光っていた。
# speaker: heroine
# emotion: surprised
わあ……
# speaker: narrator
感嘆の息が、まっすぐ板にかかった。
# speaker: narrator
金の一枚が、ふわりと浮いた。日の光の中を、ひらひらと階段の下へ舞っていく。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
あっ、待って……！
# speaker: narrator
# se: footsteps_run
{heroine_name}は両手を伸ばして金を追った。一段下り、二段下り、三段目で、指先がやっと追いついた。金は、人さし指の腹に、ぺたりと貼りついた。
# speaker: eg_demiana
# unnamed
……動かないで
# speaker: eg_demiana
# unnamed
指に付いた金は、もう貼れないの
# speaker: heroine
# reaction: heroine,worried,sweat
ご、ごめんなさい。弁償します、あの、おいくらで……
# speaker: narrator
若い女性は、顔を上げた。金色の指先と、真っ赤になった顔を、順番に見た。それから、吹きだした。
# speaker: eg_demiana
# unnamed
金箔一枚を、弁償。……そんな人、はじめて
# speaker: eg_demiana
# introduce: eg_demiana
デミアナです。下の路地の、聖画の店の娘。父が描いて、金はわたしが貼るの
# speaker: eg_demiana
じゃあ、こうしましょう。帰るまで、その金を指から落とさなかったら、帳消し
# speaker: heroine
……落としたら？
# speaker: eg_demiana
父に、あなたを描いてもらう。聖人さまの横に、小さく。金箔を飛ばした人、って
# speaker: heroine
# reaction: heroine,surprised,sweat
それは、困る……！
# speaker: eg_demiana
それと、息は、横に向けてね。金は、ため息でも飛ぶから
# speaker: narrator
{heroine_name}は、人さし指を立てたまま、顔を横に向けて、こくこくうなずいた。
# speaker: eg_demiana
上ってきた人は、みんな最後の段で振り返るの。それから首をかしげる。吊り下がってないじゃない、って
# speaker: heroine
# emotion: shy
……それ、さっき下で言いました

::: quiz eg_cairo_coptic_hanging_on
difficulty: easy
question: 「二十九段、上ってきたでしょう」と若い女性が言います。吊り下げ教会は、実は何の上に建っているのでしょう？
answer: 昔の川床に深く打ち込まれた木の杭。
answer: バビロンと呼ばれるローマの要塞の、門の塔。
answer: 砂に埋もれた、もっと古い教会の屋根。
correct: 2
hint: この地区には、教会より古い、ローマの時代の石の壁が、いまも地面から顔を出している。
right: 吊り下げ教会は、ローマ時代の要塞「バビロン」の門の塔の上に建ち、身廊が通路の上に架かっています。29段の階段から、昔の旅人は「階段の教会」とも呼びました。ローマ時代から地面が高くなったので、塔の多くは土に埋まり、今は「吊り下がって」いるようには見えにくくなっています。エジプトの「バビロン」の名は、前6世紀にペルシア人が築いた砦の集落がそう呼ばれたことに始まります。
wrong: 教会が乗っているのは杭や古い教会ではなく、ローマ時代の要塞「バビロン」の門の塔です。身廊が通路の上に架かっているので「吊り下げ」と呼ばれます。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    そう。答えは、上じゃなくて、足の下。……当てた人、今週は二人目
- else:
    # speaker: eg_demiana
    答えは、上じゃなくて、足の下。ローマの時代の、要塞の門の塔
}
# speaker: eg_demiana
まわりの地面のほうが、ずっと高くなってしまったの。だから今は、吊り下がって見えない
# speaker: heroine
# emotion: smile
上に答えがあると思って、一生懸命上ってきちゃった
# speaker: narrator
デミアナは金の箱のふたを閉めて、板を胸に抱えて立ち上がった。
# speaker: eg_demiana
中を見るなら、一緒に。父に言われてるの。金の色を、中の古い聖画と見比べてこいって
# speaker: eg_demiana
それと、入ったら、上を見て。……指は、どこにもさわらないで
# speaker: narrator
扉をくぐると、外の光が、すっと遠のいた。燭台の火が、あちこちで小さく揺れている。
# speaker: narrator
木の仕切りの向こうに、古い聖画が並んでいた。
# speaker: narrator
{heroine_name}は、言われたとおり、上を見た。見上げたまま、口が開いた。
# speaker: narrator
木の天井が、ゆるい弧を描いて、両側へ下りていく。板と板の継ぎ目が、肋骨のように並んでいた。
# speaker: eg_demiana
……この天井、何に似せて造ったと思う？

::: quiz eg_cairo_coptic_ark_ceiling
difficulty: easy
question: 「何に似せて造ったと思う？」と若い女性が天井を指さします。吊り下げ教会の木の天井は、何に似せて造られたのでしょう？
answer: ノアの方舟。洪水の物語に出てくる大きな舟。
answer: 砂漠の夜空。暗く、果てしない。
answer: テントの内側。砂漠の旅人が使ったような。
correct: 1
hint: 天井の板は、ゆるい弧を描いて、両側へ下りていく。その形を、上下さかさまにして思い浮かべて。
right: 観光考古省の案内によれば、吊り下げ教会の木の天井は、ノアの方舟に似せて造られました。人々を乗せて洪水を渡った舟の腹の中で、人々が祈っていることになります。
wrong: 天井は夜空でも、テントの内側でもありません。観光考古省の案内では、吊り下げ教会の木の天井は、ノアの方舟に似せて造られた、とされています。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    そう。ノアの方舟。洪水を渡る舟の、おなかの中
- else:
    # speaker: eg_demiana
    ノアの方舟よ。洪水を渡る舟の、おなかの中に、わたしたちはいるの
}
# speaker: heroine
# emotion: happy
外は町なのに、ここだけ、水の上みたい
# speaker: narrator
{heroine_name}は、左手で携帯を出した。右の人さし指は、ろうそくのように立てたまま。
# speaker: narrator
天井に向けて、構える。画面の下の端に、奥の聖画の前でひざまずく、黒い服の背中が入った。
# speaker: narrator
階段を一段ずつ上っていった、あの人だった。
# speaker: narrator
ろうそくの火が、女性の横顔と、聖画の金を、同じ色に照らしている。
# speaker: narrator
{heroine_name}は、しばらく画面を見ていた。それから、携帯を、そっと下ろした。
# speaker: heroine
# emotion: serious
……天井は、あとで。今撮ったら、あの人も入っちゃう
# speaker: narrator
デミアナが、横目でそれを見ていた。何も言わなかった。ただ、口の端が、少しだけ上がった。
# speaker: eg_demiana
その指。ろうそくみたい
# speaker: heroine
# emotion: teasing
消えないように、守ってるの
# speaker: narrator
デミアナは古い聖画の前に立ち、自分の板を、その横にかざした。金と金を見比べる目は、真剣だった。
# speaker: eg_demiana
父はね、筆を洗いながら、この教会の話をするの。いつも同じ節で
# speaker: narrator
デミアナの声が、ひとつ低くなった。ゆっくりで、節のついた話し方。父親の口まねらしい。
# speaker: eg_demiana
むかし、カリフが総主教さまに言いました。信仰があれば山も動くと書いてあるなら、動かしてみせよ、と
# speaker: eg_demiana
総主教さまは、三日のあいだ祈りました。三日目の朝、この教会で、聖母さまが現れて、言いました
# speaker: eg_demiana
市場へお行き。水がめを担いだ、片目の男をお探し
# speaker: heroine
# emotion: smile
片目の、水がめの人……。なんだか、おとぎ——
# speaker: narrator
# pause: 600
そこで、{heroine_name}は口を閉じた。デミアナの手が、板の上で止まっていた。
# speaker: heroine
# emotion: serious
……ううん。今の、なし
# speaker: heroine
ほんとうかどうかより、ずっと話し続けられてきたことのほうが、すごいと思う。お父さんも、そのまたお父さんも
# speaker: narrator
デミアナは、しばらく{heroine_name}の顔を見ていた。
# speaker: eg_demiana
……言い直した人は、はじめて
# speaker: eg_demiana
それでね、総主教さまは、市場で——
# speaker: narrator
「シモン」
# speaker: narrator
低い声がした。いつの間にか、黒い服の女性が、祈りを終えて、すぐ後ろに立っていた。
# speaker: narrator
手の中で、ろうそくの燃えさしを転がしている。
# speaker: narrator
女性は、デミアナに何か言った。早口のアラビア語。デミアナが笑って、肩をすくめた。
# speaker: eg_demiana
ウンム・ミーナ。毎朝来る人。……続きは自分が話すって。わたしの父の節は、遅すぎるんだって
# speaker: narrator
ウンム・ミーナは、{heroine_name}の目を見て、ゆっくり話しはじめた。ひとこと話すたびに、デミアナが言葉を探して、追いかける。
# speaker: eg_demiana
片目の男は、皮なめしの職人で、シモンといった。目が片方ないのは、自分で取ったから
# speaker: heroine
# reaction: heroine,surprised,question
自分で？
# speaker: eg_demiana
聖書に、こう書いてあるの。右の目があなたをつまずかせるなら、えぐり出して捨てなさい。……シモンは、それを、そのまま守った
# speaker: eg_demiana
それから、シモンは毎朝、仕事に行く前に、年寄りと病人の家へ、水を担いで運んだ。だから、水がめの男
# speaker: narrator
ウンム・ミーナは、両手で、何かを肩に担ぐ形をしてみせた。それから、指を三本立てた。
# speaker: eg_demiana
シモンの言うとおりに、みんなで山に向かって、三度、「主よ、あわれみたまえ」と叫んだ
# speaker: eg_demiana
すると、東のモカッタムの山が、持ち上がった
# speaker: eg_demiana
総主教さまが、お礼を言おうと右を見て、左を見たら……シモンは、もういなかった
# speaker: narrator
ウンム・ミーナは、両手をぱっと開いた。それで、話は終わりだった。
# speaker: heroine
# emotion: smile
いなくなっちゃうんだ。……一番いい所で
# speaker: eg_demiana
だから今も、毎年、降誕祭の前の断食を、三日長くするの。山が動いたのを、忘れないように
# speaker: narrator
ウンム・ミーナが、またデミアナに何か言って、自分の胸を指さし、それから、燭台の新しいろうそくを指さした。
# speaker: eg_demiana
わたしも毎朝来る。でも、水は運ばない。ろうそくだけ。……シモンには、かなわないって
# speaker: heroine
ウンム・ミーナ、さん。……ミーナさん、っていうお名前？
# speaker: eg_demiana
ミーナは、この人の息子の名前。ウンム・ミーナは、ミーナのお母さん、っていう呼び名なの
# speaker: eg_demiana
こっちでは、いちばん上の子の名前で、親を呼ぶことがあるの
# speaker: eg_demiana
昔の偉い人で、子猫のお父さん、って呼ばれた人もいるのよ。猫を、いつも連れてたから
# speaker: heroine
# emotion: happy
子猫のお父さん……。いいなあ、それ
# speaker: narrator
ウンム・ミーナは、{heroine_name}と、隣に立つこちらを、かわるがわる見た。それから、デミアナに、短く何か聞いた。
# speaker: narrator
デミアナが、笑いをかみ殺しながら訳した。
# speaker: eg_demiana
二人は、夫婦？　……って
# speaker: heroine
# reaction: heroine,shy,blush
えっ
* [「まだです」と答える # option: married_not_yet]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        まだ、って……勝手に予定を立てないで。……訳さなくていいです、デミアナさん
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ま、まだ、って……。……訳さなくていいです、デミアナさん
    }
    # speaker: narrator
    デミアナは、もう訳していた。ウンム・ミーナが、声を上げて笑った。
* [「旅の連れです」と答える # option: married_companion]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: smile
        ……うん。連れ、です。正しい答え
    - else:
        # speaker: heroine
        # emotion: shy
        ……連れ、です。うん。……今のところは
    }
    # speaker: narrator
    デミアナが訳すと、ウンム・ミーナは、何も言わずに、目を細めた。
* [彼女が答えるのを待つ # option: married_wait]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        ……なんで、わたしに振るの
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……ひ、ひみつです
    }
    # speaker: narrator
    デミアナが訳すと、ウンム・ミーナは、満足そうにうなずいた。
-
# speaker: narrator
ウンム・ミーナが、デミアナに短く何か言った。
# speaker: eg_demiana
どっちでもいい、って。……顔に、書いてあるから
# speaker: heroine
# reaction: heroine,shy,blush
何が書いてあるの……！
# speaker: narrator
ウンム・ミーナは、黒い布のあいだから、小さな祈りの本を出した。
# speaker: narrator
開いた頁に、見慣れない字が並んでいる。ギリシャの字に似ているのに、ところどころ、知らない形が混じっていた。
# speaker: eg_demiana
これが、この人の祈りの言葉。コプト語。……昔の、ファラオの時代の言葉の、いちばん新しい姿
# speaker: heroine
# emotion: surprised
ファラオの言葉で、今も祈ってるの？
# speaker: eg_demiana
毎日話す人は、もういない。でも、教会では、今も唱えるの。……この字、何でできてると思う？

::: quiz eg_cairo_coptic_script
difficulty: medium
question: 「この字、何でできてると思う？」と若い女性が祈りの本を指さします。古代エジプトの言葉のいちばん新しい姿、コプト語は、どんな字で書かれるでしょう？
answer: アラビア文字に、点を足して母音を書けるようにしたもの。
answer: ヒエログリフを、そのまま簡単な線にしたもの。
answer: ギリシャ文字に、古代エジプトの崩し字から取った字を足したもの。
correct: 3
hint: 頁の字は、ギリシャの字に似ているのに、ところどころ、知らない形が混じっている。
right: コプト語は、ギリシャ文字に、古代エジプトの崩し字（デモティック）から取った6〜7の字を足して書きます。ギリシャ文字にはない音を書くためです。エジプトの言葉を、母音まで書けるアルファベットで書いたのは、これが初めてでした。エジプトの言葉は、紀元前3200年ごろのヒエログリフからコプト語まで、どの言葉よりも長く書き残されてきたと言われます。コプト語は今も、コプト正教会の祈りの言葉です。
wrong: アラビア文字でも、ヒエログリフを簡単にしたものでもありません。コプト語は、ギリシャ文字に、古代エジプトの崩し字（デモティック）から取った6〜7の字を足して書きます。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    そう。ギリシャの字に、ファラオの崩し字を、少し足したの。ギリシャの字にない音を書くために
- else:
    # speaker: eg_demiana
    ギリシャの字に、ファラオの時代の崩し字を、少し足したの。ギリシャの字にない音を書くために
}
# speaker: eg_demiana
それとね。コプト、って言葉は、もとは「エジプト人」っていう意味なの
# speaker: eg_demiana
ギリシャの言葉の「アイギュプティオス」が、アラビア語で「キブト」になって、それがコプトになった
# speaker: heroine
# emotion: surprised
コプトって、エジプト、って言ってるんだ
# speaker: narrator
デミアナは、聖画の縁の飾りを、金色の爪の先で指した。輪のついた、小さな十字。
# speaker: eg_demiana
この十字も、見て。上が輪になってるでしょう
# speaker: eg_demiana
昔の人は、生命の印のアンクを、取っ手つきの十字にして使ったの。服の織物にも、たくさん
# speaker: eg_demiana
アレクサンドリアの大きな神殿が壊されたとき、石にこの印が彫ってあったんだって
# speaker: eg_demiana
古い神さまの側の人は「これは、来る命の印だ」って言って、キリスト教の側の人は「これは、わたしたちの十字だ」って言った
# speaker: heroine
# emotion: smile
どっちも、自分の印だと思ったんだ。……喧嘩しないで、半分こすればいいのに
# speaker: eg_demiana
父は、聖金曜日に歌う古い歌の節は、ファラオのお葬式の節から来たのかもしれない、って言う。……かもしれない、だけどね
# speaker: narrator
ウンム・ミーナは、祈りの本を閉じた。それから、{heroine_name}の右手に目を留めた。立てたままの人さし指の、金。
# speaker: narrator
デミアナが事情を話すと、ウンム・ミーナは目を丸くして、それから、しわくちゃに笑った。
# speaker: eg_demiana
聖人さまに貼るはずの金が、あなたの指に貼ったのなら、それは、あなたの分だって。……落とさないように、って
# speaker: heroine
# emotion: smile
はい。落としません。……聖人さまの横に描かれちゃうので
# speaker: narrator
ウンム・ミーナは、何のことか分からない顔をした。デミアナが訳すと、今度は、天井の舟の腹に響くくらい、笑った。
# speaker: narrator
それから、新しいろうそくに火を移して、燭台の砂に差し、二人に小さく手を上げて、扉の外へ出ていった。
{
- quiz_score == 3:
    # speaker: eg_demiana
    三つとも、当たり。父に言っておく。天井を当てた人が、字まで当てたって
- quiz_score == 2:
    # speaker: eg_demiana
    二つ、当たり。天井を見上げてたときの顔は、いい顔だった
- else:
    # speaker: eg_demiana
    外れのほうが、多かった。……でも、ウンム・ミーナを笑わせた人は、今月はじめて
}
# speaker: narrator
外の踊り場に出ると、日の光が、まぶしかった。デミアナは腰掛けに戻り、板を膝にのせた。
# speaker: eg_demiana
で。……指は？
# speaker: narrator
{heroine_name}は、右手を、ゆっくり日に向けた。人さし指の腹で、金が、まだ光っていた。
# speaker: heroine
# reaction: heroine,smile,exclamation
まだ、光ってる
# speaker: eg_demiana
……帳消し。惜しい。父に、新しい聖人さまを一人、描いてもらうつもりだったのに
# speaker: heroine
# emotion: teasing
描いてもらっても、いいけど。……金箔を飛ばした人、じゃない題で
# speaker: eg_demiana
じゃあ、指で光を運んだ人
# speaker: narrator
{heroine_name}は、人さし指を見つめた。それから、こちらにも見せた。
# speaker: heroine
# emotion: smile
洗うの、もったいないな。……今日は、このまま、ごはんを食べる
-> observe ->
-> END


// ───── 【差しこみ・訪問の後】閉じた祖母の工房（読み1の後、ギザのフィナーレの前だけ）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 教会の帰りに、人さし指の金ばかり見ていて角を一つ間違え、ナビーラの工房の前で、注文帳の束を抱えたハーゼムに会う。
// 看板の、舳先の目の印（推理クイズCの資料 eg_clue_cairo_workshop_mark。Cの場所の記録 cairo_nazlet_el_samman の資料）を # on_done: clue で渡す。
// パン1を見ていれば、彼女はパンの印と同じだと言い、ハーゼムは「ばあちゃん、パンは焼けなかった」と笑う（Cの前に答えを言わない）。
// 工房は月末に大家に返す。注文帳は「紙くず屋なら、三ポンド」。彼女が値打ちに気づく（REDESIGN 2-5 の工房の差しこみ。調べの SQ8）：
// サッカラを終えていれば、ジェセル王が、前の王たちの器4万個を、自分のピラミッドの下に移してしまった話（マルワの父の手帳）と重ねる。
// 注文帳には、ラシードの名が毎年あり、横にナビーラの字で「値切ろうとした。半分」（なぞなぞの採点）。スフィンクスを終えていれば、彼女があの「半分」だと気づく。
// 終えていなければ、ハーゼムも意味を知らない（スフィンクスへの好奇心）。ハーゼムは「三ポンド」を取り消し、注文帳を自分の鞄に入れる。
// 北行きのBの後なら、もう頁を繰った注文帳として受ける（2011年の弟子の行は、ここでは読まない）。すり替えの後なら、ハーゼムは先に彼女の胸のバッグを見る。
// 取り立て屋は出さない（REDESIGN の「減らす」。前の版の、足音に隠れる終わりはやめた）。
// 事実：方舟の天井（クイズ2の出典）と、ジェセル王のピラミッドの下の4万の器（Wikipedia「Pyramid of Djoser」）。工房・看板・注文帳は架空。
=== eg_cairo_coptic_workshop ===
# scene
# at: scene eg_cairo_main_coptic_cairo_battle
# priority: +1
# when: flag eg_letter_read_1
# until: done eg_cairo_finale_battle
# on_done: clue eg_clue_cairo_workshop_mark
# person: eg_hazem
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
教会の通りを出て、路地を二つ曲がった。{heroine_name}は、さっきから人さし指の先の金ばかり見ている。
# speaker: narrator
三つ目の角で、たぶん、曲がる方を間違えた。
# speaker: narrator
シャッターの下りた小さな店の前の段に、見覚えのある背中が座っていた。膝の上に、紐でくくった古い冊子の束。
{ cond("seen eg_cairo_hazem_swap"):
    # speaker: narrator
    ハーゼムは、こちらに気づくと、先に{heroine_name}の胸のバッグを見た。それから、ばつが悪そうに笑った。
}
# speaker: eg_hazem
あれ。……なんで、ここが分かったの
# speaker: heroine
# emotion: teasing
分かってないよ。金を見てたら、角を一つ間違えただけ
# speaker: narrator
彼女は、人さし指を立てて見せた。指の腹で、金箔が光っている。
# speaker: eg_hazem
……指が光ってる理由は、聞かないでおく。ようこそ。ばあちゃんの工房
# speaker: narrator
亡くなったハーゼムの祖母、ナビーラの工房だ。{heroine_name}の白い帆の舟も、四十年、ここの棚にあったという。
# speaker: narrator
シャッターの上に、木の看板が掛かっていた。字は日に焼けて、ほとんど読めない。
# speaker: narrator
はっきり残っているのは、端に描かれた絵だけだった。
# speaker: narrator
細い線で描いた、舟の舳先。その先に、目が一つ。
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: surprised
    ……あ。この目。宿の朝のパンにも、同じ印が押してある
    # speaker: eg_hazem
    パンに？　カイロじゅうのパン屋が、ばあちゃんの真似を？　ないない。ばあちゃん、パンは焼けなかったし。焦がす専門
    # speaker: narrator
    ハーゼムは笑って手を振った。{heroine_name}は笑わずに、看板の目を、もう一度見上げた。
- else:
    # speaker: heroine
    # emotion: surprised
    舳先に、目。……わたしの舟と、同じ
}
# speaker: eg_hazem
じいちゃんの印だよ。舟が、ちゃんと前を見て進むように。十二艘の舳先にも、全部描いてある
# speaker: heroine
# emotion: smile
さっきの教会の天井も、ノアの方舟の形だったの。……この辺、舟に縁があるね
# speaker: eg_hazem
縁も、今月の終わりまで。工房は、大家に返す。中は、もう空っぽ。残ったのは、これだけ
# speaker: narrator
ハーゼムは、膝の冊子の束を、指で一度だけ叩いた。
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    北行きのホームで見せた、注文帳。サラーハさんに、売れる物には入らないって、言われたろ。紙くず屋なら、三ポンド
- else:
    # speaker: eg_hazem
    ばあちゃんの注文帳。四十年ぶん。紙くず屋に持っていけば、三ポンドになる
}
# speaker: heroine
# reaction: heroine,surprised,question
三ポンド
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # emotion: serious
    サッカラで、ガイドの見習いのマルワさんに聞いたの。ジェセル王のピラミッドの下から、石の器が四万個も出てきたって
    # speaker: heroine
    ほとんどは、前の王さまたちの器。荒らされたお墓から、ジェセル王が、自分のピラミッドの下へ移して、しまっておいたんだって
    # speaker: eg_hazem
    自分の墓に、人の器を？　……場所ふさぎだな
    # speaker: heroine
    # emotion: teasing
    四千年たったら、それが、王さまたちの名前の残ってる宝物になってたの
- else:
    # speaker: heroine
    # emotion: teasing
    四十年ぶんで、三ポンド。……一年、いくら？
    # speaker: eg_hazem
    ……計算させないでよ
}
# speaker: heroine
ちょっと、見せて
# speaker: narrator
ハーゼムが紐をほどいた。{heroine_name}は、金のついた人さし指を浮かせたまま、残りの指で、いちばん古そうな一冊を開いた。
# speaker: narrator
日付と、客の名前と、舟の名前と、値段。几帳面な字が、頁の下まで並んでいる。
# speaker: heroine
# reaction: heroine,surprised,exclamation
あ。……ラシードさん
# speaker: narrator
四十年、この工房の客だったという収集家、ラシードの名前があった。次の年の冊子にも。その次の年にも。
# speaker: narrator
名前の横には、いつも同じ言葉が、少し怒った字で書き足してあった。
# speaker: heroine
「値切ろうとした。半分」
# speaker: eg_hazem
……ふはっ
# speaker: heroine
# reaction: heroine,teasing_big,music
こっちも。こっちも。……毎年、書いてある
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: narrator
    四十年前、ラシードは舟を値切ろうとして、ナビーラになぞなぞを出された。解けたら、引いてあげる、と。
    # speaker: narrator
    それから毎年、「太陽」と答えて、毎年、「半分」と言われてきた。
    # speaker: heroine
    # emotion: smile
    スフィンクスの前の、あの「半分」だ。……なぞなぞの採点、帳面にまでつけてたんだ
    # speaker: eg_hazem
    ばあちゃん、四十年、点をつけてたのか。……一ポンドも引かなかったくせに
- else:
    # speaker: heroine
    # emotion: surprised
    半分って、なにが半分なんだろう
    # speaker: eg_hazem
    知らない。ばあちゃんの点のつけ方は、いつも、なぞだった。……ラシードさんに聞けば分かるかもね。教えてくれないだろうけど
}
# speaker: heroine
# emotion: smile
これ、三ポンドじゃないよ。四十年ぶんの、ラシードさんとナビーラさんだもの
# speaker: eg_hazem
……三ポンドは、取り消し
# speaker: narrator
ハーゼムは冊子を元の順に重ね直して、紐を結んだ。
# speaker: narrator
それから、紙くず屋の方角ではなく、自分の肩の鞄に押しこんだ。鞄が、少し膨らみすぎた。
* [「ラシードさんに、見せてあげたら」 # option: show_rashid]
    # speaker: eg_hazem
    怒るよ、絶対。……で、怒りながら、一ポンドも足さずに、全部読む
    # speaker: heroine
    # reaction: heroine,teasing,music
    目に浮かぶ。……一冊ずつ、正しい順番で
* [「お祖母さまの話、もう少し聞かせて」 # option: ask_nabila]
    # speaker: eg_hazem
    ばあちゃんの話？　……そうだな。舟を客に渡すとき、毎回、舳先の目に向かって言ってた。「よそ見しないで、運びなさい」
    # speaker: heroine
    # emotion: smile
    舟にも、口が悪かったんだ
    # speaker: eg_hazem
    舟にだけは、ちょっと優しかった。……ぼくより
* [看板の目を、写真に撮る # option: photo_sign]
    # speaker: narrator
    {heroine_name}は携帯を構え、看板の目に合わせて、少しかがんだ。
    # speaker: heroine
    # emotion: teasing
    目が合うと、撮りにくいね。……ちゃんと、こっちを見てる
    # speaker: eg_hazem
    じいちゃんの目は、どこから撮っても、こっちを見るんだって。ばあちゃんの自慢
-
# speaker: eg_hazem
看板も、返す前に外さなきゃ。……どこに掛けりゃいいんだろ。ぼくの部屋、壁が足りない
# speaker: heroine
# emotion: smile
掛ける所は、そのうち見つかるよ。……目があるんだもの。道は、間違えない
# speaker: eg_hazem
君は、間違えたけどね。角を一つ
# speaker: narrator
看板の上で、舳先の目が、路地の出口のほうを見ていた。
-> END

// ───── 会話（時点：地下鉄に初めて乗るとき。設計 6章の eg_cairo_trip_metro。2026-11-30 に作り直した。W7 の持ち物）。
// どこから乗っても、カイロで初めて地下鉄に乗る前に一度だけ（行き先・駅の名前は言わない）。効果はない。
// 前の稿の「女性専用の車両」は、インド編のデリーのフィナーレ（女性車両）と重なるのでやめた。
// 拍：切符の値段は、乗る駅の数で決まる（2026年3月からの運賃。出典は scenes/catalog.json）。彼女が壁の路線図を指でたどって、駅を数える。
// 今いる駅を数に入れるかで、九と十の境目に立ってしまう（数え方の決まりは調べていないので、場面でも決めない。彼女の迷いのまま）。
// （前の稿にあった「呪いの猫」の地下鉄の回は、2026-11-30 の作り直しでなくした。）
=== eg_cairo_trip_metro ===
# scene
# title: 九つ目の駅
# at: trip metro
# priority: -1
# when: not rides metro >= 1
# speaker: narrator
改札の手前の壁に、路線図が貼ってあった。線の上に、駅の丸がずらりと並んでいる。
# speaker: heroine
# voice: eg_cairo_trip_metro_009
切符の値段、乗る駅の数で変わるんだって。九駅までなら、一人十ポンド。十六駅までなら、十二ポンド
# speaker: heroine
# emotion: serious
# voice: eg_cairo_trip_metro_010
……数えてみる
# speaker: narrator
# photo: eg_album_c354 # photo_caption: 路線図の丸をたどる指
{heroine_name}は人さし指を、今いる駅の丸に置いた。それから、一つずつ、行き先のほうへずらしていく。
# speaker: heroine
# voice: eg_cairo_trip_metro_011
いち、に、さん、し……ご、ろく、なな、はち。……く
# speaker: narrator
指は、行き先の丸の上で止まった。彼女は首をかしげて、指を最初の丸に戻した。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_trip_metro_012
待って。今いる駅は、数に入るのかな。入れたら、十。……十だと、十二ポンドの側だ
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_trip_metro_013
九と十の、ちょうど境目にいる……
* [「今いる駅は、数えないんじゃないかな」]
    # speaker: heroine
    # voice: eg_cairo_trip_metro_014
    だよね。まだ乗ってないもん。じゃあ、九つ
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_trip_metro_015
    ふふ。九で止まると、なんだか得した気分。……一駅ぶん、ぎりぎりで
* [「窓口で、行き先を言えば分かるよ」]
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_cairo_trip_metro_016
    あ。……そっか。それが、いちばん早いね
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_trip_metro_017
    でも、窓口に着く前に、自分の答えを出しておきたいの。答え合わせしたいから
    # speaker: narrator
    彼女は、もう一度、最初の丸から数え直した。今度は声を出さずに、唇だけ動かして。
* [「もう一回、一緒に数えよう」]
    # speaker: narrator
    今度は二本の指で、両側から数えた。彼女は今いる駅から、こちらは行き先から。
    # speaker: narrator
    真ん中あたりの丸の上で、指先がぶつかった。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_trip_metro_018
    ぶつかった。……ここで会うなら、どっちから数えても同じ数なんだね。たぶん
-
# speaker: narrator
後ろで、小さな男の子が母親の手を引いて、路線図の前に割りこんできた。
# speaker: narrator
男の子は、{heroine_name}の指の先をじっと見て、自分も人さし指を丸に置いた。
# speaker: narrator
# photo: eg_album_c356 # photo_caption: 男の子の指のほうが速い
二本の指が、並んで、一つずつ丸をたどっていく。男の子のほうが、少し速い。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_trip_metro_019
……負けた。この子、もう行き先に着いてる
-> END
