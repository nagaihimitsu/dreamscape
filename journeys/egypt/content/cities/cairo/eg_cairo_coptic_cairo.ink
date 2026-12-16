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
description: 鐘楼が二つ並ぶ正面は、19世紀に造られたもの。通りの鉄の門をくぐると、狭い中庭の先に見える。
:::

::: clue eg_obs_cairo_coptic_cairo_stairs
observation: cairo_coptic_cairo
kind: hotspot
title: 入口へ上る階段
description: 教会へは、29段の階段を上って入る。昔の旅人は、この教会を「階段の教会」と呼んだ。
:::

::: clue eg_obs_cairo_coptic_cairo_raised_church
observation: cairo_coptic_cairo
kind: hotspot
title: 高い所の教会
description: 「吊り下げ教会」という名前は、教会がローマの要塞バビロンの門の上に建ち、身廊が通路の上に架かっていることから付いた。
:::

// ───── 旅の展示室の展示と、旅の図鑑の言葉（2026-12-16）。写真は journey.data.json の assets、展示の出典は cairo.data.json の gallery/exhibits.json。
// 天井の展示は、クイズ2の答え（ノアの方舟）を言わない（クイズ1の後の行から出す）。囲む所：木の天井 0.28 0 0.44 0.45。

::: exhibit eg_exhibit_cairo_coptic_ceiling
name: 吊り下げ教会の木の天井
place: 吊り下げ教会（オールド・カイロ）
description: 吊り下げ教会の中です。教会は、ローマ時代の要塞バビロンの門の上に建ち、身廊（中央の広い所）が通路の上に架かっています。
description: 身廊の上には、木で組んだ天井が架かっています。
description: 教会は10世紀に、教皇アブラハムのもとで大きく建て直されました。
photo_note: Dan さんが2007年に撮った写真です（Flickr、CC BY-SA 2.0）。奥の仕切りの上に、聖人の絵が並んでいます
image: eg_img_cairo_coptic_ceiling
:::

::: term eg_term_crux_ansata
name: 取っ手つきの十字
alias: クルクス・アンサタ
category: design
line: 上が輪になった十字。エジプトのキリスト教徒が、古代のアンクを十字として使った形。
image: eg_img_term_crux_ansata
photo_note: 6世紀のエジプトの壁掛けの一部です（クリーブランド美術館、CC0）。二羽の鳥にはさまれた赤い印です
:::

// ───── 観光案内。
// クイズ1の答え（要塞の門の塔の上）を先に言わない。彼女の「上に答えがある気がする」は、クイズの後の
// デミアナの「上じゃなくて、足の下」で返す。黒い服の女性は、ウンム・ミーナ。
=== eg_cairo_coptic_cairo_guide ===
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
とがった石のアーチの下で、鉄の門が半分だけ開いていた。
# speaker: narrator
門をくぐると、狭い中庭に出た。その先に、二つの鐘楼が並ぶ白い正面が見える。
# speaker: heroine
ここが、吊り下げ教会……
# speaker: narrator
{heroine_name}は正面を見上げ、左右を見て、もう一度見上げた。
# speaker: heroine
# emotion: surprised
あれ？　どこも吊り下がってないよ。ちゃんと地面に建ってる
# speaker: narrator
教会の入口へは、細い階段が上へ続いている。
# speaker: narrator
階段の上り口で、黒い服を着た年配の女性が、胸の前で十字を切った。
# speaker: narrator
女性は細いろうそくを一本持って、一段ずつ上っていった。
# speaker: heroine
# emotion: serious
お祈りに来る人が上る階段なんだね。静かに行こう
# speaker: narrator
女性が上りきるのを待ってから、二人も一段目に足をかけた。
# speaker: heroine
# emotion: teasing
段を数えながら上ってもいい？　「吊り下げ」っていう名前の謎、上に答えがある気がするの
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
階段は二十九段あった。最後の段で、{heroine_name}は振り返って、ひとつ大きく息をついた。
# speaker: narrator
入口の脇の日の当たる壁ぎわで、若い女性が低い腰掛けに座っていた。膝に板をのせて、身をかがめている。
# speaker: narrator
板には聖人が描かれていて、その後ろの背景が、半分だけ金色に光っていた。
# speaker: heroine
# emotion: surprised
わあ……
# speaker: narrator
その声といっしょに出た息が、まっすぐ板にかかった。
# speaker: narrator
金箔が一枚、ふわりと浮いた。日の光の中を、ひらひらと階段の下へ舞っていく。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
あっ、待って……！
# speaker: narrator
# se: footsteps_run
{heroine_name}は両手を伸ばして、金箔を追いかけた。一段、二段と下りて、三段目でやっと指先が追いついた。
# speaker: narrator
金箔は、人さし指の腹にぺたりと貼りついた。
# speaker: eg_demiana
# unnamed
動かないで
# speaker: eg_demiana
# unnamed
一度指に付いた金箔は、もう貼れないの
# speaker: heroine
# reaction: heroine,worried,sweat
ご、ごめんなさい。弁償します、あの、おいくらで……
# speaker: narrator
若い女性は顔を上げて、金色になった指先と、真っ赤になった顔を順番に見た。それから、ぷっと吹きだした。
# speaker: eg_demiana
# unnamed
金箔一枚を、弁償。……そんな人、はじめて
# speaker: eg_demiana
# introduce: eg_demiana
# term: eg_term_icon
わたしはデミアナ。下の路地にある、聖画の店の娘よ。父が絵を描いて、金はわたしが貼るの
# speaker: eg_demiana
じゃあ、こうしましょう。帰るまでその金を指から落とさなかったら、帳消しにしてあげる
# speaker: heroine
もし、落としたら？
# speaker: eg_demiana
父に頼んで、あなたを描いてもらうわ。聖人さまの横に小さく、「金箔を飛ばした人」って
# speaker: heroine
# reaction: heroine,surprised,sweat
それは、困る……！
# speaker: eg_demiana
それと、息は横に向けて吐いてね。金箔は、ため息でも飛ぶから
# speaker: narrator
{heroine_name}は人さし指を立てたまま、顔を横に向けて、こくこくとうなずいた。
# speaker: eg_demiana
階段を上ってきた人は、みんな最後の段で振り返って、首をかしげるの。「吊り下がってないじゃない」って
# speaker: heroine
# emotion: shy
……それ、さっき下で言いました

::: quiz eg_cairo_coptic_hanging_on
difficulty: easy
question: 「二十九段も上ってきたでしょう」とデミアナが言います。吊り下げ教会は、実は何の上に建っているのでしょう？
answer: 昔の川床に深く打ち込まれた木の杭。
answer: 「バビロン」と呼ばれたローマの要塞の、門の塔。
answer: 砂に埋もれた、もっと古い教会の屋根。
correct: 2
hint: この地区では、教会より古いローマ時代の石の壁が、今も地面から顔を出しています。
right: 吊り下げ教会は、ローマ時代の要塞「バビロン」の門の塔の上に建っていて、身廊が通路の上に架かっています。29段の階段があるので、昔の旅人は「階段の教会」とも呼びました。ローマ時代より地面が高くなったため、塔の多くは土に埋まり、今は「吊り下がって」いるようには見えにくくなっています。エジプトの「バビロン」という名前は、前6世紀にペルシア人が築いた砦の集落が、そう呼ばれたことに始まります。
wrong: 教会が建っているのは、杭や古い教会の上ではなく、ローマ時代の要塞「バビロン」の門の塔の上です。身廊が通路の上に架かっているので、「吊り下げ」と呼ばれます。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    そう。答えは上じゃなくて、足の下にあったの。当てた人は、今週これで二人目よ
- else:
    # speaker: eg_demiana
    答えは上じゃなくて、足の下にあったの。ローマ時代の要塞の、門の塔よ
}
# speaker: eg_demiana
ローマの時代より、まわりの地面がずっと高くなってしまったの。だから今は、吊り下がっているようには見えないのよ
# speaker: heroine
# emotion: smile
上に答えがあると思って、一生懸命上ってきちゃった
# speaker: narrator
デミアナは金箔の箱のふたを閉めると、板を胸に抱えて立ち上がった。
# speaker: eg_demiana
中を見るなら、一緒に行きましょう。わたしも父に言われてるの。金の色を、中の古い聖画と見比べてこいって
# speaker: eg_demiana
それと、中に入ったら上を見てね。……その指は、どこにもさわらないで
# speaker: narrator
扉をくぐると、外の光がすっと遠のいた。中は薄暗く、燭台の火があちこちで小さく揺れている。
# speaker: narrator
木の仕切りの向こうに、古い聖画が並んでいた。
# speaker: narrator
{heroine_name}は言われたとおりに上を見た。そして、見上げたまま、口がぽかんと開いた。
# speaker: narrator
# exhibit: eg_exhibit_cairo_coptic_ceiling # exhibit_focus: 0.28 0 0.44 0.45
木の天井が、ゆるい弧を描いて両側へ下りている。板と板の継ぎ目が、肋骨のように並んでいた。
# speaker: eg_demiana
この天井、何に似せて造ったと思う？

::: quiz eg_cairo_coptic_ark_ceiling
difficulty: easy
question: 「何に似せて造ったと思う？」とデミアナが天井を指さします。吊り下げ教会の木の天井は、何に似せて造られたのでしょう？
answer: ノアの方舟。洪水の物語に出てくる大きな舟。
answer: 砂漠の夜空。暗く、果てしない。
answer: 砂漠の旅人が使ったような、テントの内側。
correct: 1
hint: 天井の板は、ゆるい弧を描いて両側へ下りています。その形を、上下さかさまにして思い浮かべてみましょう。
right: 観光考古省の案内によれば、吊り下げ教会の木の天井は、ノアの方舟に似せて造られました。教会で祈る人々は、洪水を渡った舟の腹の中で祈っていることになります。
wrong: 天井は夜空でも、テントの内側でもありません。観光考古省の案内では、吊り下げ教会の木の天井は、ノアの方舟に似せて造られた、とされています。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    # exhibit: eg_exhibit_cairo_coptic_ceiling # exhibit_focus: 0.28 0 0.44 0.45
    そう、ノアの方舟よ。わたしたちは今、洪水を渡る舟のおなかの中にいるの
- else:
    # speaker: eg_demiana
    # exhibit: eg_exhibit_cairo_coptic_ceiling # exhibit_focus: 0.28 0 0.44 0.45
    ノアの方舟よ。わたしたちは今、洪水を渡る舟のおなかの中にいるの
}
# speaker: heroine
# emotion: happy
# exhibit: eg_exhibit_cairo_coptic_ceiling
外は町なのに、ここだけ水の上にいるみたい
# speaker: narrator
{heroine_name}は左手で携帯を出した。右の人さし指は、ろうそくのように立てたままだ。
# speaker: narrator
携帯を天井に向けて構えると、画面の下の端に、黒い服の背中が入った。奥の聖画の前で、誰かがひざまずいている。
# speaker: narrator
さっき階段を一段ずつ上っていった、あの女性だった。
# speaker: narrator
ろうそくの火が、女性の横顔と聖画の金を、同じ色に照らしている。
# speaker: narrator
{heroine_name}はしばらく画面を見ていた。それから、携帯をそっと下ろした。
# speaker: heroine
# emotion: serious
天井は、あとで撮ろう。今撮ったら、あの人も写っちゃう
# speaker: narrator
デミアナは横目でそれを見ていたが、何も言わなかった。ただ、口の端が少しだけ上がった。
# speaker: eg_demiana
その指、ろうそくみたいね
# speaker: heroine
# emotion: teasing
火が消えないように、守ってるの
# speaker: narrator
デミアナは古い聖画の前に立って、自分の板をその横にかざした。二つの金の色を見比べる目は、真剣だった。
# speaker: eg_demiana
父はね、筆を洗いながら、よくこの教会の話をするの。いつも同じ節をつけて
# speaker: narrator
デミアナの声が、少し低くなった。ゆっくりと、節をつけて話している。父親の口まねらしい。
# speaker: eg_demiana
# term: eg_term_caliph
むかし、カリフが総主教さまに言いました。「信仰があれば山も動く、と書いてあるのなら、動かしてみせよ」と
# speaker: eg_demiana
総主教さまは、三日のあいだ祈りました。三日目の朝、この教会に聖母さまが現れて、こう言いました
# speaker: eg_demiana
「市場へお行き。水がめを担いだ、片目の男をお探し」
# speaker: heroine
# emotion: smile
水がめを担いだ、片目の人……。なんだか、おとぎ——
# speaker: narrator
# pause: 600
そこで、{heroine_name}は口を閉じた。デミアナの手が、板の上で止まっていた。
# speaker: heroine
# emotion: serious
……ううん。今のは、なし
# speaker: heroine
本当かどうかより、何代も語り継がれてきたことのほうが、すごいと思う
# speaker: heroine
お父さんも、そのまたお父さんも、この話をしてきたんだよね
# speaker: narrator
デミアナは、しばらく{heroine_name}の顔を見ていた。
# speaker: eg_demiana
……途中で言い直した人は、はじめて
# speaker: eg_demiana
それでね、総主教さまは、市場で——
# speaker: narrator
# term: eg_term_simon
「シモン」
# speaker: narrator
低い声がした。いつの間にか、祈りを終えた黒い服の女性が、すぐ後ろに立っていた。
# speaker: narrator
手の中で、ろうそくの燃えさしを転がしている。
# speaker: narrator
女性は、早口のアラビア語でデミアナに何か言った。デミアナは笑って、肩をすくめた。
# speaker: eg_demiana
この人はウンム・ミーナ。毎朝ここに来る人よ
# speaker: eg_demiana
続きは自分が話すって。うちの父の節は、遅すぎるんですって
# speaker: narrator
ウンム・ミーナは{heroine_name}の目を見て、ゆっくり話しはじめた。
# speaker: narrator
ひとこと話すたびに、デミアナが言葉を探しながら訳していく。
# speaker: eg_demiana
片目の男は、シモンという皮なめしの職人だった。片方の目がないのは、自分で取ってしまったから
# speaker: heroine
# reaction: heroine,surprised,question
自分で？
# speaker: eg_demiana
聖書に、こう書いてあるの。「右の目があなたをつまずかせるなら、えぐり出して捨てなさい」
# speaker: eg_demiana
シモンは、その言葉を、そのとおりに守ったの
# speaker: eg_demiana
それからシモンは、毎朝仕事に行く前に、年寄りと病人の家へ水を担いで運んだ
# speaker: eg_demiana
だから、水がめの男なの
# speaker: narrator
ウンム・ミーナは、両手で何かを肩に担ぐしぐさをしてみせた。それから、指を三本立てた。
# speaker: eg_demiana
シモンに言われたとおり、みんなで山に向かって、三度「主よ、あわれみたまえ」と叫んだ
# speaker: eg_demiana
# term: eg_term_moqattam
すると、町の東にあるモカッタムの山が、持ち上がったの
# speaker: eg_demiana
総主教さまがお礼を言おうとして、右を見て、左を見たら……シモンは、もういなかった
# speaker: narrator
ウンム・ミーナは、両手をぱっと開いた。それで、話は終わりだった。
# speaker: heroine
# emotion: smile
一番いいところで、いなくなっちゃうんだ
# speaker: eg_demiana
だから今も毎年、降誕祭の前の断食を、三日長くするの。山が動いたことを忘れないように
# speaker: narrator
ウンム・ミーナが、またデミアナに何か言った。自分の胸を指さしてから、燭台の新しいろうそくを指さす。
# speaker: eg_demiana
「わたしも毎朝ここへ来るけれど、運ぶのは水じゃなくて、ろうそくだけ。シモンにはかなわない」って
# speaker: heroine
ウンム・ミーナさん……。お名前は、ミーナさんっていうんですか？
# speaker: eg_demiana
# local_word: eg_cairo_word_umm
ミーナは、この人の息子さんの名前よ。ウンム・ミーナは「ミーナのお母さん」っていう呼び名なの
# speaker: eg_demiana
こっちでは、いちばん上の子どもの名前で、親を呼ぶことがあるの
# speaker: eg_demiana
# term: eg_term_cat
昔の偉い人には、「子猫のお父さん」って呼ばれた人もいるのよ。いつも猫を連れていたから
# speaker: heroine
# emotion: happy
子猫のお父さん……。いいなあ、それ
# speaker: narrator
ウンム・ミーナは、{heroine_name}と、隣に立つこちらの顔を、かわるがわる見た。それから、デミアナに短く何か聞いた。
# speaker: narrator
デミアナが、笑いをかみ殺しながら訳した。
# speaker: eg_demiana
「二人は夫婦なの？」……って
# speaker: heroine
# reaction: heroine,shy,blush
えっ
* [「まだです」と答える # option: married_not_yet]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        「まだ」って……勝手に予定を立てないで。……今のは訳さなくていいです、デミアナさん
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ま、「まだ」って……。今のは訳さなくていいです、デミアナさん
    }
    # speaker: narrator
    でも、デミアナはもう訳していた。ウンム・ミーナが声を上げて笑った。
* [「旅の連れです」と答える # option: married_companion]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: smile
        ……うん。旅の連れです。正しい答えだね
    - else:
        # speaker: heroine
        # emotion: shy
        ……旅の連れ、です。うん。……今のところは
    }
    # speaker: narrator
    デミアナが訳すと、ウンム・ミーナは何も言わずに目を細めた。
* [彼女が答えるのを待つ # option: married_wait]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        なんで、わたしに振るの
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……ひ、ひみつです
    }
    # speaker: narrator
    デミアナが訳すと、ウンム・ミーナは満足そうにうなずいた。
-
# speaker: narrator
ウンム・ミーナが、デミアナに短く何か言った。
# speaker: eg_demiana
答えはどっちでもいいって。……顔に書いてあるから、ですって
# speaker: heroine
# reaction: heroine,shy,blush
顔に何が書いてあるの……！
# speaker: narrator
ウンム・ミーナは、黒い服のふところから、小さな祈りの本を出した。
# speaker: narrator
開いた頁には、見慣れない字が並んでいた。ギリシャの字に似ているのに、ところどころに知らない形が混じっている。
# speaker: eg_demiana
# term: eg_term_coptic_script
これが、この人の祈りの言葉。コプト語よ
# speaker: eg_demiana
ファラオの時代から続いてきたエジプトの言葉の、いちばん新しい姿なの
# speaker: heroine
# emotion: surprised
ファラオの時代の言葉で、今もお祈りしてるの？
# speaker: eg_demiana
ふだんの会話で使う人は、もういないの。でも、教会では今も唱えるのよ
# speaker: eg_demiana
この字、何でできてると思う？

::: quiz eg_cairo_coptic_script
difficulty: medium
question: 「この字、何でできてると思う？」とデミアナが祈りの本を指さします。古代エジプトの言葉のいちばん新しい姿であるコプト語は、どんな字で書かれるでしょう？
answer: アラビア文字に、点を足して母音を書けるようにしたもの。
answer: ヒエログリフを、そのまま簡単な線にしたもの。
answer: ギリシャ文字に、古代エジプトの崩し字から取った字を足したもの。
correct: 3
hint: 本の字は、ギリシャの字に似ているのに、ところどころに知らない形が混じっていました。
right: コプト語は、ギリシャ文字に、古代エジプトの崩し字（デモティック）から取った6〜7個の字を足して書きます。ギリシャ文字にはない音を書くためです。エジプトの言葉を、母音まで書けるアルファベットで書いたのは、これが初めてでした。エジプトの言葉は、紀元前3200年ごろのヒエログリフからコプト語まで、どの言葉よりも長く書き残されてきたと言われます。コプト語は今も、コプト正教会の祈りの言葉です。
wrong: アラビア文字でも、ヒエログリフを簡単にしたものでもありません。コプト語は、ギリシャ文字に、古代エジプトの崩し字（デモティック）から取った6〜7個の字を足して書きます。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    # local_word: eg_cairo_word_shlel
    そう。ギリシャの字に、ファラオの時代の崩し字を少し足したの。ギリシャの字にない音を書くためにね
- else:
    # speaker: eg_demiana
    # local_word: eg_cairo_word_shlel
    答えは、ギリシャの字に、ファラオの時代の崩し字を少し足したもの。ギリシャの字にない音を書くためよ
}
# speaker: eg_demiana
それとね、「コプト」っていう言葉は、もとは「エジプト人」っていう意味なの
# speaker: eg_demiana
# local_word: eg_cairo_word_kibt
ギリシャ語の「アイギュプティオス」が、アラビア語で「キブト」になって、それが「コプト」になったの
# speaker: heroine
# emotion: surprised
じゃあ「コプト」って、「エジプト」って言ってるのと同じなんだ
# speaker: narrator
デミアナは、聖画の縁の飾りを、金色の爪の先で指した。上に輪のついた、小さな十字だ。
# speaker: eg_demiana
# term: eg_term_crux_ansata
この十字も見て。上が輪になってるでしょう
# speaker: eg_demiana
# term: eg_term_ankh
昔の人は、古代の生命の印アンクを、取っ手つきの十字にして使ったの。服の織物にも、たくさん織りこんだのよ
# speaker: eg_demiana
# term: eg_term_alexandria
アレクサンドリアの大きな神殿が壊されたとき、その石にこの印が彫ってあったんですって
# speaker: eg_demiana
古い神さまを信じる人たちは、「これは、これから来る命の印だ」って言ったの
# speaker: eg_demiana
キリスト教の人たちは、「これは、わたしたちの十字だ」って言った
# speaker: heroine
# emotion: smile
どっちも、自分たちの印だと思ったんだ。……喧嘩しないで、半分こすればいいのに
# speaker: eg_demiana
父が言うにはね、聖金曜日に歌う古い歌の節は、ファラオのお葬式の節から来たのかもしれないって
# speaker: eg_demiana
……「かもしれない」だけどね
# speaker: narrator
ウンム・ミーナは祈りの本を閉じた。それから、{heroine_name}の右手に目を留めた。立てたままの人さし指に、金が光っている。
# speaker: narrator
デミアナが事情を話すと、ウンム・ミーナは目を丸くして、それから顔をしわくちゃにして笑った。
# speaker: eg_demiana
聖人さまに貼るはずの金が、あなたの指に貼りついたのなら、それはあなたの分なんですって
# speaker: eg_demiana
落とさないようにね、って
# speaker: heroine
# emotion: smile
はい、落としません。……落としたら、聖人さまの横に描かれちゃうので
# speaker: narrator
ウンム・ミーナは、何のことか分からない顔をした。デミアナが訳すと、今度は、方舟の天井に響くくらい大きな声で笑った。
# speaker: narrator
それから新しいろうそくに火を移して、燭台の砂に差した。そして二人に小さく手を上げて、扉の外へ出ていった。
{
- quiz_score == 3:
    # speaker: eg_demiana
    三つとも正解ね。父に言っておくわ。天井を当てた人が、字まで当てたって
- quiz_score == 2:
    # speaker: eg_demiana
    二つ正解。天井を見上げてたときのあなた、いい顔してたわよ
- else:
    # speaker: eg_demiana
    外れのほうが多かったわね。……でも、ウンム・ミーナをあんなに笑わせた人は、今月はじめてよ
}
# speaker: narrator
外の踊り場に出ると、日の光がまぶしかった。デミアナは腰掛けに戻って、板を膝にのせた。
# speaker: eg_demiana
それで……指は？
# speaker: narrator
{heroine_name}は、右手をゆっくり日にかざした。人さし指の腹で、金がまだ光っていた。
# speaker: heroine
# reaction: heroine,smile,exclamation
まだ、光ってるよ
# speaker: eg_demiana
じゃあ、帳消しね。惜しいなあ。父に、新しい聖人さまを一人描いてもらうつもりだったのに
# speaker: heroine
# emotion: teasing
描いてもらってもいいけど……。「金箔を飛ばした人」じゃない題にしてね
# speaker: eg_demiana
じゃあ、「指で光を運んだ人」
# speaker: narrator
{heroine_name}は人さし指を見つめてから、こちらにも見せてくれた。
# speaker: heroine
# emotion: smile
洗うの、もったいないな。今日は、このままごはんを食べようっと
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
教会のある通りを出て、路地を二つ曲がった。{heroine_name}は、さっきから人さし指の金ばかり見ている。
# speaker: narrator
三つ目の角で、たぶん曲がる方向を間違えた。
# speaker: narrator
シャッターの下りた小さな店の前の段に、見覚えのある背中が座っていた。ハーゼムだ。
# speaker: narrator
膝の上に、紐でくくった古い冊子の束をのせている。
{ cond("seen eg_cairo_hazem_swap"):
    # speaker: narrator
    ハーゼムは、こちらに気づくと、先に{heroine_name}の胸のバッグを見た。それから、ばつが悪そうに笑った。
}
# speaker: eg_hazem
あれ？　なんで、ここが分かったの
# speaker: heroine
# emotion: teasing
分かったわけじゃないよ。指の金を見てたら、角を一つ間違えちゃっただけ
# speaker: narrator
彼女は、人さし指を立てて見せた。指の腹で、金箔が光っている。
# speaker: eg_hazem
指が光ってる理由は、聞かないでおくよ。ようこそ、ばあちゃんの工房へ
# speaker: narrator
ここは、亡くなったハーゼムの祖母、ナビーラの工房だ。{heroine_name}の白い帆の舟も、四十年のあいだ、ここの棚に置いてあったという。
# speaker: narrator
シャッターの上に、木の看板が掛かっていた。字は日に焼けて、ほとんど読めない。
# speaker: narrator
はっきり残っているのは、端に描かれた絵だけだった。
# speaker: narrator
# photo: eg_album_c348 # photo_caption: 看板の端の舳先の目
細い線で描いた舟の舳先に、目が一つ描いてある。
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: surprised
    あ……この目の印、宿で朝に出るパンにも押してあるよ
    # speaker: eg_hazem
    パンに？　カイロのパン屋が、ばあちゃんの真似を？　ないない
    # speaker: eg_hazem
    ばあちゃんは、パンは焼けなかったよ。焼けば、いつも焦がしてた
    # speaker: narrator
    ハーゼムは笑って手を振った。でも{heroine_name}は笑わずに、看板の目をもう一度見上げた。
- else:
    # speaker: heroine
    # emotion: surprised
    舳先に目が描いてある。……わたしの舟と同じだ
}
# speaker: eg_hazem
じいちゃんの印だよ。舟がちゃんと前を見て進むように、って。十二艘の舳先にも、全部描いてある
# speaker: heroine
# emotion: smile
さっきの教会の天井も、ノアの方舟の形だったの。この辺りって、舟に縁があるね
# speaker: eg_hazem
その縁も、今月の終わりまでだよ。工房は大家に返すんだ。中はもう空っぽで、残ったのはこれだけ
# speaker: narrator
ハーゼムは、膝の上の冊子の束を、指で一度だけ叩いた。
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    北行きのホームで見せた注文帳だよ。サラーハさんにも、売り物にはならないって言われたろ
    # speaker: eg_hazem
    # term: eg_term_pound
    紙くず屋に持っていけば、三ポンドになる
- else:
    # speaker: eg_hazem
    # term: eg_term_pound
    ばあちゃんの注文帳だよ。四十年ぶんある。紙くず屋に持っていけば、三ポンドになる
}
# speaker: heroine
# reaction: heroine,surprised,question
三ポンド？
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # emotion: serious
    # term: eg_term_djoser
    サッカラで、ガイドの見習いのマルワさんに聞いたの。ジェセル王のピラミッドの下から、石の器が四万個も出てきたって
    # speaker: heroine
    ほとんどは、前の王さまたちの器なの
    # speaker: heroine
    荒らされたお墓から、ジェセル王が自分のピラミッドの下へ移して、しまっておいたんだって
    # speaker: eg_hazem
    自分の墓に、人の器を？　……場所ふさぎだな
    # speaker: heroine
    # emotion: teasing
    でも四千年たったら、それが、前の王さまたちの名前が残る大事な宝物になってたの
- else:
    # speaker: heroine
    # emotion: teasing
    四十年ぶんで三ポンドって……一年あたり、いくら？
    # speaker: eg_hazem
    ……計算させないでよ
}
# speaker: heroine
ちょっと、見せて
# speaker: narrator
ハーゼムが紐をほどいた。{heroine_name}は金のついた人さし指を浮かせたまま、ほかの指で、いちばん古そうな一冊を開いた。
# speaker: narrator
日付、客の名前、舟の名前、値段。几帳面な字が、頁の下までびっしり並んでいる。
# speaker: heroine
# reaction: heroine,surprised,exclamation
あ、ラシードさんの名前がある
# speaker: narrator
四十年のあいだ、この工房の客だった収集家、ラシードの名前だ。次の年の冊子にも、その次の年の冊子にも出てくる。
# speaker: narrator
名前の横には、いつも同じ言葉が、少し怒った字で書き足してあった。
# speaker: heroine
# term: eg_term_haggling
「値切ろうとした。半分」
# speaker: eg_hazem
……ふはっ
# speaker: heroine
# reaction: heroine,teasing_big,music
こっちにも、こっちにも。毎年、書いてある
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: narrator
    四十年前、ラシードは舟を値切ろうとして、ナビーラになぞなぞを出された。「解けたら、まけてあげる」と。
    # speaker: narrator
    それから毎年、ラシードは「太陽」と答え、毎年「半分」と言われてきたのだ。
    # speaker: heroine
    # emotion: smile
    スフィンクスの前で聞いた、あの「半分」だ。なぞなぞの点数を、注文帳にまでつけてたんだね
    # speaker: eg_hazem
    ばあちゃん、四十年も点をつけてたのか。……一ポンドもまけなかったくせに
- else:
    # speaker: heroine
    # emotion: surprised
    半分って、なにが半分なんだろう
    # speaker: eg_hazem
    知らない。ばあちゃんの点のつけ方は、いつもなぞだったから
    # speaker: eg_hazem
    ラシードさんに聞けば分かるかもね。教えてくれないだろうけど
}
# speaker: heroine
# emotion: smile
これ、三ポンドなんかじゃないよ。ラシードさんとナビーラさんの、四十年ぶんのやりとりが書いてあるんだもの
# speaker: eg_hazem
……三ポンドは、取り消しだな
# speaker: narrator
ハーゼムは冊子を元の順に重ね直して、紐を結んだ。
# speaker: narrator
そして、紙くず屋へ持っていくのではなく、自分の肩かけ鞄に押しこんだ。鞄が、はちきれそうに膨らんだ。
* [「ラシードさんに見せてあげたら？」 # option: show_rashid]
    # speaker: eg_hazem
    絶対に怒るよ。……で、怒りながら、一ポンドも払わずに全部読む
    # speaker: heroine
    # reaction: heroine,teasing,music
    目に浮かぶなあ。一冊ずつ、ちゃんと順番どおりに読むんでしょ
* [「お祖母さまの話、もう少し聞かせて」 # option: ask_nabila]
    # speaker: eg_hazem
    ばあちゃんの話？　そうだなあ。舟を客に渡すとき、毎回、舳先の目に向かって言ってたよ
    # speaker: eg_hazem
    「よそ見しないで、運びなさい」って
    # speaker: heroine
    # emotion: smile
    舟にまで、口が悪かったんだね
    # speaker: eg_hazem
    舟にだけは、ぼくより優しかったよ
* [看板の目を写真に撮る # option: photo_sign]
    # speaker: narrator
    # photo: eg_album_c351 # photo_caption: 目が合うと、撮りにくい
    {heroine_name}は携帯を構え、看板の目に合わせて、少しかがんだ。
    # speaker: heroine
    # emotion: teasing
    目が合っちゃって、撮りにくいね。ちゃんと、こっちを見てる
    # speaker: eg_hazem
    じいちゃんの描いた目は、どこから撮ってもこっちを見るんだって。ばあちゃんの自慢だったよ
-
# speaker: eg_hazem
看板も、工房を返す前に外さなきゃ。……どこに掛ければいいんだろう。ぼくの部屋、もう壁が空いてないんだ
# speaker: heroine
# emotion: smile
掛ける所は、そのうち見つかるよ。この看板、目が付いてるんだもの。道は間違えないよ
# speaker: eg_hazem
君は、角を一つ間違えたけどね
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
# term: eg_term_pound
切符の値段は、乗る駅の数で変わるんだって。九駅までなら、一人十ポンド。十六駅までなら十二ポンド
# speaker: heroine
# emotion: serious
# voice: eg_cairo_trip_metro_010
……数えてみるね
# speaker: narrator
# photo: eg_album_c354 # photo_caption: 路線図の丸をたどる指
{heroine_name}は、今いる駅の丸に人さし指を置いた。それから、一つずつ行き先のほうへずらしていく。
# speaker: heroine
# voice: eg_cairo_trip_metro_011
いち、に、さん、し……ご、ろく、なな、はち。……く
# speaker: narrator
指は、行き先の丸の上で止まった。彼女は首をかしげて、指を最初の丸に戻した。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_trip_metro_012
待って。今いる駅も数に入るのかな。入れたら十になる。……十だと、十二ポンドのほうだ
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_trip_metro_013
ちょうど、九と十の境目だ……
* [「今いる駅は、数えないんじゃないかな」]
    # speaker: heroine
    # voice: eg_cairo_trip_metro_014
    だよね。まだ乗ってないもん。じゃあ、九駅だ
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_trip_metro_015
    ふふ。ぎりぎり九駅で収まると、なんだか得した気分
* [「窓口で、行き先を言えば分かるよ」]
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_cairo_trip_metro_016
    あ……そっか。それがいちばん早いね
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_trip_metro_017
    でも、窓口に着く前に、自分の答えを出しておきたいの。答え合わせしたいから
    # speaker: narrator
    彼女はもう一度、最初の丸から数え直した。今度は声を出さずに、唇だけを動かしている。
* [「もう一回、一緒に数えよう」]
    # speaker: narrator
    今度は二人で、両側から数えた。彼女は今いる駅から、こちらは行き先から、指でたどっていく。
    # speaker: narrator
    真ん中あたりの丸の上で、指先がぶつかった。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_trip_metro_018
    ぶつかった。ここで会ったってことは……どっちから数えても、同じ数なんだね。たぶん
-
# speaker: narrator
後ろから、小さな男の子が母親の手を引いて、路線図の前に割りこんできた。
# speaker: narrator
男の子は、{heroine_name}の指の先をじっと見て、自分も人さし指を丸に置いた。
# speaker: narrator
# photo: eg_album_c356 # photo_caption: 男の子の指のほうが速い
二本の指が並んで、一つずつ丸をたどっていく。男の子の指のほうが、少し速い。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_trip_metro_019
……負けた。この子、もう行き先に着いてる
-> END
