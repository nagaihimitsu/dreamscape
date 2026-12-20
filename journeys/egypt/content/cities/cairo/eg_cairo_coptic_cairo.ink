INCLUDE modules.ink
-> DONE

// オールド・カイロのコプト地区（吊り下げ教会）の場所のファイル。観光案内・本筋（相手デミアナ）・地下鉄に初めて乗るときの会話。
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
階段の上り口で、黒い服を着た年配の女性が胸の前で十字を切り、細いろうそくを一本持って、一段ずつ上っていった。
# speaker: heroine
# emotion: serious
お祈りに来る人が上る階段なんだね。静かに行こう
# speaker: narrator
女性が上りきるのを待ってから、二人も一段目に足をかけた。
# speaker: heroine
# emotion: teasing
段を数えながら上ってもいい？　「吊り下げ」っていう名前の謎、上に答えがある気がするの
->->


// ───── 本筋「指先の金」。彼女の息でデミアナの金箔が一枚飛び、人さし指に貼りつく。「帰るまで落とさなかったら帳消し」で、彼女は指をかばって歩く。
// クイズは、門の塔の上に建つ教会・方舟の天井・コプト語の字。祈るウンム・ミーナを撮らずに携帯を下ろし、「二人は夫婦？」に主人公が答える（噛み合い）。
// 終わりに「まだ光ってる」で帳消し。
=== eg_cairo_main_coptic_cairo_battle ===
# scene
# title: 指先の金
# on_done: count cairo_stories
# person: eg_demiana
# observe: cairo_coptic_cairo
-> eg_cairo_coptic_cairo_guide ->
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
階段は二十九段あった。上りきった入口の脇で、若い女性が低い腰掛けに座り、膝にのせた板に身をかがめていた。
# speaker: narrator
板には聖人が描かれていて、その後ろが、半分だけ金色に光っている。
# speaker: heroine
# emotion: surprised
わあ……
# speaker: narrator
その声といっしょに出た息で、金箔が一枚、ふわりと浮いた。日の光の中を、ひらひらと階段の下へ舞っていく。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
あっ、待って……！
# speaker: narrator
# se: footsteps_run
{heroine_name}は三段駆け下りて、やっと指先で追いついた。金箔は、人さし指の腹にぺたりと貼りついた。
# speaker: eg_demiana
# unnamed
動かないで。一度指に付いた金箔は、もう貼れないの
# speaker: heroine
# reaction: heroine,worried,sweat
ご、ごめんなさい。弁償します、あの、おいくらで……
# speaker: narrator
女性は、金色になった指先と、真っ赤になった顔を順番に見た。それから、ぷっと吹きだした。
# speaker: eg_demiana
# introduce: eg_demiana
# term: eg_term_icon
金箔一枚を弁償なんて、はじめて言われた。わたしはデミアナ。下の路地にある、聖画の店の娘よ。父が絵を描いて、金はわたしが貼るの
# speaker: eg_demiana
じゃあ、こうしましょう。帰るまでその金を落とさなかったら、帳消し。落としたら、父に頼んで、聖人さまの横にあなたを小さく描いてもらうわ。「金箔を飛ばした人」って
# speaker: heroine
# reaction: heroine,surprised,sweat
それは、困る……！
# speaker: narrator
{heroine_name}は人さし指を立てたまま、こくこくとうなずいた。
# speaker: eg_demiana
上ってきた人は、みんな最後の段で首をかしげるの。「吊り下がってないじゃない」って
# speaker: heroine
# emotion: shy
……それ、さっき下で言いました

::: quiz eg_cairo_coptic_hanging_on
difficulty: easy
question: 吊り下げ教会は、実は何の上に建っているのでしょう？
answer: 昔の川床に深く打ち込まれた木の杭。
answer: 「バビロン」と呼ばれたローマの要塞の、門の塔。
answer: 砂に埋もれた、もっと古い教会の屋根。
correct: 2
hint: この地区では、教会より古いローマ時代の石の壁が、今も地面から顔を出しています。
right: 教会は、ローマ時代の要塞「バビロン」の門の塔の上に建ち、身廊（中央の広い所）が通路の上に架かっています。その後まわりの地面が高くなり、今は吊り下がって見えにくくなりました。
wrong: 杭や古い教会の上ではありません。ローマ時代の要塞「バビロン」の門の塔の上に建ち、身廊が通路の上に架かっているので、「吊り下げ」と呼ばれます。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    そう。答えは上じゃなくて、足の下にあったの
- else:
    # speaker: eg_demiana
    答えは上じゃなくて、足の下。ローマ時代の要塞の、門の塔よ
}
# speaker: eg_demiana
昔より、まわりの地面がずっと高くなったの。だから今は、吊り下がっているようには見えないのよ
# speaker: heroine
# emotion: smile
上に答えがあると思って、一生懸命上ってきちゃった
# speaker: eg_demiana
中も見るなら、一緒に行きましょう。入ったら上を見てね。……その指は、どこにもさわらないで
# speaker: narrator
扉をくぐると、中は薄暗く、燭台の火があちこちで揺れていた。{heroine_name}は上を見て、口がぽかんと開いた。
# speaker: narrator
# exhibit: eg_exhibit_cairo_coptic_ceiling # exhibit_focus: 0.28 0 0.44 0.45
木の天井が、ゆるい弧を描いて両側へ下りている。板の継ぎ目が、肋骨のように並んでいた。
# speaker: eg_demiana
この天井、何に似せて造ったと思う？

::: quiz eg_cairo_coptic_ark_ceiling
difficulty: easy
question: 吊り下げ教会の木の天井は、何に似せて造られたのでしょう？
answer: ノアの方舟。洪水の物語に出てくる大きな舟。
answer: 砂漠の夜空。暗く、果てしない。
answer: 砂漠の旅人が使ったような、テントの内側。
correct: 1
hint: 天井の板は、ゆるい弧を描いて両側へ下りています。その形を、上下さかさまにして思い浮かべてみましょう。
right: 観光考古省の案内によれば、吊り下げ教会の木の天井は、ノアの方舟に似せて造られました。ここで祈る人々は、洪水を渡った舟の腹の中で祈っていることになります。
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
天井に向けて構えると、画面の下の端に、黒い服の背中が入った。さっき階段を上っていった女性が、奥の聖画の前でひざまずいている。
# speaker: narrator
{heroine_name}はしばらく画面を見て、携帯をそっと下ろした。
# speaker: heroine
# emotion: serious
天井は、あとで撮ろう。今撮ったら、あの人も写っちゃう
# speaker: narrator
デミアナは横目でそれを見て、口の端を少しだけ上げた。
# speaker: eg_demiana
その指、ろうそくみたいね
# speaker: heroine
# emotion: teasing
火が消えないように、守ってるの
# speaker: narrator
祈りを終えた女性が、こちらへ来た。デミアナと早口のアラビア語で話し、{heroine_name}の光る指を見て、顔をしわくちゃにして笑う。
# speaker: eg_demiana
この人はウンム・ミーナ。毎朝、ろうそくを持ってお祈りに来るの
# speaker: eg_demiana
聖人さまに貼るはずの金が、あなたの指に付いたのなら、それはあなたの分ですって
# speaker: narrator
ウンム・ミーナは、{heroine_name}と、隣に立つこちらの顔をかわるがわる見て、デミアナに短く何か聞いた。
# speaker: eg_demiana
……「二人は夫婦なの？」って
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
-
# speaker: eg_demiana
答えはどっちでもいいって。……顔に書いてあるから、ですって
# speaker: heroine
# reaction: heroine,shy,blush
顔に何が書いてあるの……！
# speaker: narrator
ウンム・ミーナは、小さな祈りの本を開いて見せた。ギリシャの字に似ているのに、ところどころに知らない形が混じっている。
# speaker: eg_demiana
# term: eg_term_coptic_script
これはコプト語。ファラオの時代から続くエジプトの言葉の、いちばん新しい姿よ。ふだんはもう話さないけど、教会では今も唱えるの
# speaker: eg_demiana
この字、何でできてると思う？

::: quiz eg_cairo_coptic_script
difficulty: medium
question: 古代エジプトの言葉のいちばん新しい姿、コプト語は、どんな字で書かれるでしょう？
answer: アラビア文字に、点を足して母音を書けるようにしたもの。
answer: ヒエログリフを、そのまま簡単な線にしたもの。
answer: ギリシャ文字に、古代エジプトの崩し字から取った字を足したもの。
correct: 3
hint: 本の字は、ギリシャの字に似ているのに、ところどころに知らない形が混じっていました。
right: コプト語は、ギリシャ文字に、古代エジプトの崩し字（デモティック）から取った6〜7個の字を足して書きます。ギリシャ文字にない音を書くためです。今もコプト正教会の祈りの言葉です。
wrong: アラビア文字でも、ヒエログリフを簡単にしたものでもありません。ギリシャ文字に、古代エジプトの崩し字（デモティック）から取った6〜7個の字を足して書きます。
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
# speaker: narrator
デミアナは、聖画の縁の飾りを、金色の爪の先で指した。上が輪になった、小さな十字だ。
# speaker: eg_demiana
# term: eg_term_crux_ansata
# term: eg_term_ankh
古代の生命の印アンクを、昔の人は、こうして取っ手つきの十字にして使ったの
# speaker: heroine
# emotion: smile
ファラオの時代の印が、ここでは十字になってるんだ
# speaker: narrator
ウンム・ミーナは新しいろうそくに火を移して燭台に差し、二人に小さく手を上げて、扉の外へ出ていった。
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
# speaker: heroine
# emotion: smile
洗うの、もったいないな。今日は、このままごはんを食べようっと
-> observe ->
-> END

// ───── 会話（時点：カイロで初めて地下鉄に乗るとき。一度だけ。効果はない）。
// 切符の値段は乗る駅の数で決まる（出典は scenes/catalog.json）。彼女が路線図で駅を数え、今いる駅を数に入れるかで、九と十の境目に立ってしまう。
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
# speaker: narrator
# photo: eg_album_c354 # photo_caption: 路線図の丸をたどる指
{heroine_name}は、今いる駅の丸に人さし指を置いた。それから、一つずつ行き先のほうへずらしていく。
# speaker: heroine
# voice: eg_cairo_trip_metro_011
いち、に、さん、し……ご、ろく、なな、はち。……く
# speaker: heroine
# emotion: worried
待って。今いる駅も数に入るのかな。入れたら十で、十二ポンドのほうになっちゃう
* [「今いる駅は、数えないんじゃないかな」]
    # speaker: heroine
    # voice: eg_cairo_trip_metro_014
    だよね。まだ乗ってないもん。じゃあ、九駅だ
* [「窓口で、行き先を言えば分かるよ」]
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_cairo_trip_metro_016
    あ……そっか。それがいちばん早いね
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_trip_metro_017
    でも、窓口に着く前に、自分の答えを出しておきたいの。答え合わせしたいから
* [「もう一回、一緒に数えよう」]
    # speaker: narrator
    今度は二人で、両側から数えた。彼女は今いる駅から、こちらは行き先から。真ん中あたりの丸の上で、指先がぶつかった。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_trip_metro_018
    ぶつかった。ここで会ったってことは……どっちから数えても、同じ数なんだね。たぶん
-
# speaker: narrator
後ろから、小さな男の子が母親の手を引いて割りこんできた。男の子も、{heroine_name}のまねをして、人さし指を丸に置く。
# speaker: narrator
# photo: eg_album_c356 # photo_caption: 男の子の指のほうが速い
二本の指が並んで、一つずつ丸をたどっていく。男の子の指のほうが、少し速い。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_trip_metro_019
……負けた。この子、もう行き先に着いてる
-> END
