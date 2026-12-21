INCLUDE modules.ink
-> DONE

// オールド・カイロのコプト地区（吊り下げ教会）の場所のファイル。観光案内・本筋（案内役デミアナ）・地下鉄に初めて乗るときの会話。
// ここは何か：エジプトのキリスト教徒（コプト）の古い教会が、ローマの要塞バビロンの跡に集まる地区。
// 見どころ（歩く順）：二つの鐘楼の正面と29段の階段（クイズ1：何の上に建つか）→ 方舟の天井（クイズ2）→ 奥の仕切りの聖人の絵 → 祈りの本のコプト語（クイズ3）。
// コツ：地下鉄のマール・ギルギス駅から歩いて行ける。地下鉄の場面では、切符は乗る駅の数で値段が変わる。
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

// ───── 観光案内。ここは何か（エジプトのキリスト教＝コプトの古い教会が集まる地区）→ コツ（地下鉄のマール・ギルギス駅から歩ける）→
// 二つの鐘楼の正面 → 今日見る三つ → 入口へ上る階段。
// クイズ1の答え（要塞の門の塔の上）を先に言わない。彼女の「上に答えがある気がする」は、クイズの後の
// デミアナの「上じゃなくて、足の下」で返す。黒い服の女性は、ウンム・ミーナ。
=== eg_cairo_coptic_cairo_guide ===
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
とがった石のアーチの下で、鉄の門が半分だけ開いていた。
# speaker: heroine
ここがオールド・カイロのコプト地区。コプトは、エジプトのキリスト教徒のこと。ローマ時代の要塞の跡に、古い教会がいくつも集まってるの
# speaker: heroine
# emotion: teasing
地下鉄のマール・ギルギス駅から、歩いて十分くらいなんだって。帰りも地下鉄にしようね
# speaker: narrator
門をくぐると、狭い中庭に出た。その先に、二つの鐘楼が並ぶ白い正面が見える。
# speaker: heroine
ここが、吊り下げ教会……
# speaker: narrator
{heroine_name}は正面を見上げ、左右を見て、もう一度見上げた。
# speaker: heroine
# emotion: surprised
あれ？　どこも吊り下がってないよ。ちゃんと地面に建ってる
# speaker: heroine
見たいのは三つ。入口へ上る階段と、中の木の天井と、聖人の絵
# speaker: narrator
階段の上り口で、黒い服を着た年配の女性が胸の前で十字を切り、細いろうそくを一本持って、一段ずつ上っていった。
# speaker: heroine
# emotion: serious
お祈りに来る人が上る階段なんだね。静かに行こう
# speaker: heroine
# emotion: teasing
段を数えながら上ってもいい？　「吊り下げ」っていう名前の謎、上に答えがある気がするの
->->

// ───── 本筋。階段の上で、聖画に金を貼るデミアナ（下の路地の聖画の店の娘）が案内役になる。
// 階段と名前の謎（クイズ1：ローマの要塞の門の塔の上）→ 方舟の天井（クイズ2）→ 奥の仕切りの聖人の絵 →
// 祈りに来たウンム・ミーナの「二人は夫婦？」に主人公が答える（噛み合い）→ 祈りの本のコプト語の字（クイズ3）→ 取っ手つきの十字。
=== eg_cairo_main_coptic_cairo_battle ===
# scene
# title: 階段の上の教会
# on_done: count cairo_stories
# person: eg_demiana
# observe: cairo_coptic_cairo
-> eg_cairo_coptic_cairo_guide ->
# background: eg_bg_cairo_coptic_cairo
# speaker: heroine
いち、に、さん……にじゅうはち、にじゅうく。……二十九段！
# speaker: narrator
上りきった入口の脇で、若い女性が低い腰掛けに座り、膝にのせた板に身をかがめていた。
# speaker: narrator
板には聖人が描かれていて、その後ろが、半分だけ金色に光っている。女性は、薄い金の箔を、一枚ずつ貼っていた。
# speaker: heroine
# emotion: surprised
わあ……。金を、手で貼ってるんですね
# speaker: eg_demiana
# introduce: eg_demiana
# term: eg_term_icon
ええ。わたしはデミアナ。下の路地にある、聖画の店の娘よ。父が聖人の絵を描いて、金はわたしが貼るの
# speaker: eg_demiana
上ってきた人は、みんな最後の段で首をかしげるの。「吊り下がってないじゃない」って
# speaker: heroine
# emotion: shy
……それ、さっき下で言いました
# speaker: eg_demiana
ふふ。じゃあ、答え合わせ。この教会、何の上に建ってると思う？

::: quiz eg_cairo_coptic_hanging_on
difficulty: easy
question: 吊り下げ教会は、実は何の上に建っているのでしょう？
answer: 昔の川床に深く打ち込まれた木の杭。
answer: 「バビロン」と呼ばれたローマの要塞の、門の塔。
answer: 砂に埋もれた、もっと古い教会の屋根。
correct: 2
hint: この地区では、教会より古いローマ時代の石の壁が、今も地面から顔を出しています。
right: 教会は、ローマ時代の要塞「バビロン」の門の塔の上に建ち、身廊（中央の広い所）が通路の上に架かっています。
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
# reaction: heroine,surprised,question
エジプトなのに、「バビロン」っていう名前の要塞なんだ
# speaker: eg_demiana
ローマより前に、ペルシアの人たちがここに築いた砦が、そう呼ばれていたの。あとから来たローマの要塞が、その名前を受け継いだのね
# speaker: heroine
# emotion: smile
砦はなくなっても、名前は残るんだね。教会の下で、まだ門の塔ががんばってるみたいに
# speaker: heroine
# emotion: smile
上に答えがあると思って、一生懸命上ってきちゃった
# speaker: eg_demiana
中も見るなら、一緒に行きましょう。入ったら、上を見てね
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
# exhibit: eg_exhibit_cairo_coptic_ceiling
奥の仕切りの上には、聖人の絵がずらりと並んでいた。どの絵も、人物の後ろが金色に光っている。
# speaker: eg_demiana
あれも、わたしたちの聖画。イコンって呼ぶの。父が描くのも、ああいう絵よ
# speaker: heroine
# emotion: smile
さっきの金も、いつかあそこに並ぶんだね
# speaker: eg_demiana
# term: eg_term_caliph
この教会には、言い伝えがあるの。千年くらい前、国を治めるカリフが、総主教さまに難題を出した。「信じれば山も動く、と聖書にあるなら、動かしてみせよ」
# speaker: eg_demiana
困った総主教さまがここで祈っていると、聖母マリアが現れたんですって。「水がめを担いだ、片目の男を探しなさい」
# speaker: eg_demiana
その男は靴職人で、彼と一緒に祈ったら、町はずれの山が本当に持ち上がった、っていうお話
# speaker: heroine
# emotion: surprised
山が！　……その靴職人の絵も、どこかにあるんですか？
# speaker: eg_demiana
あるわよ。片目で、水を担いだ姿で描くの。毎朝、病気の人やお年寄りに水を運んだ人だから
# speaker: narrator
さっき階段を上っていった黒い服の女性が、絵の前のろうそくに火をともして、ひざまずいた。
# speaker: narrator
祈りを終えた女性が、こちらへ来た。デミアナと早口のアラビア語で話し、{heroine_name}と、隣に立つこちらの顔をかわるがわる見て、短く何か聞いた。
# speaker: eg_demiana
この人はウンム・ミーナ。毎朝、ろうそくを持ってお祈りに来るの。……「二人は夫婦なの？」って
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
# speaker: narrator
ウンム・ミーナは、肩をゆらして笑った。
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
デミアナは、本の縁の飾りを指さした。上が輪になった、小さな十字だ。
# speaker: eg_demiana
# term: eg_term_crux_ansata
# term: eg_term_ankh
古代の生命の印アンクを、昔の人は、こうして取っ手つきの十字にして使ったの
# speaker: heroine
# emotion: smile
ファラオの時代の印が、ここでは十字になってるんだ。言葉も印も、ずっと続いてるんだね
# speaker: narrator
ウンム・ミーナは二人に小さく手を上げて、扉の外へ出ていった。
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
下の路地にも、古い教会がまだあるわ。迷ったら、聖画の店で聞いて。わたしの店よ
# speaker: heroine
# emotion: teasing
ちゃっかり、お店の宣伝だ
# speaker: eg_demiana
金の貼り方も、見せてあげる。……息は止めてね。箔が飛ぶから
# speaker: heroine
# emotion: smile
うん。……階段、下りるときも数えていこうか。二十九段、ちゃんとあるか確かめたいの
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
    だよね。まだ乗ってないもん。じゃあ、九駅だ
* [「窓口で、行き先を言えば分かるよ」]
    # speaker: heroine
    # reaction: heroine,surprised,sweat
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
