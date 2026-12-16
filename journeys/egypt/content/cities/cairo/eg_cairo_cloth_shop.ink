INCLUDE modules.ink
-> DONE

// カイロの布の店（話して買う店。2026-11-29）。ムイッズ通りの脇道の、ハナーンの店。ガラベーヤを二着売る。
// ガラベーヤの形（女性のものは柄や明るい色、腰で絞る型とゆったりした型、地方で違う：文化 S51）、首回りの手刺繍（S58）、
// モスクの服装（女性は手首から足首まで：S59）は、ここで一度だけ言う（モスクの場面ではくり返さない。設計 7章）。
// 値段（【仮定】）：刺繍の型 1,800・ゆったりした型 1,500。到着の夜の露店で彼女が自分で舟を値切った（eg_cairo_haggled）後だけ、
// 彼女が値段を言う選択肢が出る（1,500・1,250）。

::: shop eg_cairo_cloth_shop
name: 布の店
description: ムイッズ通りから一本入った脇道にある店。ガラベーヤという色とりどりの長い服が、店先いっぱいに吊るしてある。
heroine_line: 長い服ばっかり。どれも、すそが床に届きそう
outfits: eg_galabeya_embroidered eg_galabeya_loose
photo_asset: eg_img_cairo_muizz_street
:::

::: outfit eg_galabeya_embroidered
costume: anarkali_01
name: 刺繍のガラベーヤ
description: エジプトの長い服、ガラベーヤ。腰のところを絞った型で、首回りと袖に、手で刺した小さな花の刺繍がある。
price: 1800
bought_line: すそが長いから、階段で踏みそう。……踏んだら笑わないでね？
terms: eg_term_galabeya
:::

::: outfit eg_galabeya_loose
costume: kurta_01
name: ゆったりしたガラベーヤ
description: 肩から下がまっすぐ落ちる、ゆったりした型のガラベーヤ。体のどこも締めつけない。袖口にだけ、細い線の刺繍がある。
price: 1500
bought_line: これ、すごく楽。……夜行列車で着てたら、寝ちゃいそう
terms: eg_term_galabeya
:::

// 初めて店に入ったときだけ。この後に、選ぶ場面（eg_cairo_cloth_shop_mirror）が続く。
=== eg_cairo_cloth_shop_intro ===
# scene
# at: shop eg_cairo_cloth_shop
# priority: -2
# person: eg_hanan
# background: eg_bg_cairo_muizz_street
# speaker: narrator
# photo: eg_album_c318 # photo_caption: 店先いっぱいに吊るされた長い服
ムイッズ通りから一本入った脇道に、布の店があった。店先いっぱいに、色とりどりの長い服が吊るしてある。
{ cond("done eg_cairo_date_muizz_street"):
    # speaker: eg_hanan
    いらっしゃい。……あら、うちの父の後をつけてくれた、探偵さんたちじゃない
    # speaker: eg_hanan
    今日は、誰の後もつけなくていいのよ
    # speaker: eg_hanan
    ……それにしても、あなた、肩に力が入ってるわね。旅の人は、みんなそう
- else:
    # speaker: eg_hanan
    # unnamed
    いらっしゃい。……あなた、肩に力が入ってるわね。旅の人は、みんなそう
}
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_cloth_shop_intro_001
え、そうですか？
{ cond("done eg_cairo_date_muizz_street"):
    # speaker: eg_hanan
    # cutin: name
    # term: eg_term_galabeya
    # local_word: eg_cairo_word_galabeya
    改めて、ハナーンよ。ここで、ガラベーヤを売ってるの
- else:
    # speaker: eg_hanan
    # cutin: name
    # term: eg_term_galabeya
    # local_word: eg_cairo_word_galabeya
    ハナーンよ。ここで、ガラベーヤを売ってるの
}
# speaker: heroine
# voice: eg_cairo_cloth_shop_intro_002
ガラベーヤ？
# speaker: eg_hanan
エジプトの、ゆったりした長い服よ。男の人のは無地か縞模様で、女の人のは色も柄も明るいの
# speaker: eg_hanan
同じガラベーヤでも、土地によって形が違うの。南は腰で絞る型。北の三角州のほうは、肩からすとんと落ちる型
# speaker: narrator
ハナーンは壁から二着を外して、台に並べた。
# speaker: narrator
# photo: eg_album_c319 # photo_caption: 台に並べた二着
一着は、首回りと袖に、細かい刺繍がある。もう一着は刺繍が少なく、肩から下がゆったりしている。
# speaker: eg_hanan
この刺繍は、機械で刺したんじゃないわよ。針目を見れば分かるでしょう
# speaker: heroine
# emotion: happy
# voice: eg_cairo_cloth_shop_intro_003
ほんとだ……一針ずつ、数えられそう
# speaker: eg_hanan
それから、教えておくわね。モスクに入るとき、女の人は手首から足首まで隠すのが礼儀なの
# speaker: eg_hanan
この服なら、どっちを着てもちゃんと隠れるわ
{ cond("flag eg_cairo_scarf_self"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_cloth_shop_intro_004
    # term: eg_term_scarf
    モスクに入るとき、スカーフは自分で巻いてみたんです。ちょっと曲がってたけど
    # speaker: eg_hanan
    曲がってるくらいが、旅の人らしくていいのよ
}
# speaker: eg_hanan
着てみる？　鏡はあっちよ。……選ぶときは、鏡を見てね。わたしの顔は見ないで
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_cloth_shop_intro_005
え？
# speaker: eg_hanan
わたしの顔を見て決めちゃう人が多いのよ。わたしは、いつも「買って」って顔をしてるから
-> END

// 選ぶ場面。何度でも入れる（# repeat: always）。二着とも買うと、もう流れない（# when:）。
=== eg_cairo_cloth_shop_mirror ===
# scene
# title: 鏡の前の二着
# at: shop eg_cairo_cloth_shop
# priority: -1
# repeat: always
# when: not condition eg_cairo_cloth_all_owned
# person: eg_hanan
# sources: none
# background: eg_bg_cairo_muizz_street
{ cond("seen eg_cairo_cloth_shop_mirror"):
    # speaker: eg_hanan
    また来たのね。鏡は、まだあそこにあるわよ
}
{ cond("outfit eg_galabeya_embroidered"):
    -> second_loose
}
{ cond("outfit eg_galabeya_loose"):
    -> second_embroidered
}
# speaker: narrator
# photo: eg_album_c320 # photo_caption: 鏡の前の二着
彼女は二着を一着ずつ体に当てて、鏡の前に立った。
# speaker: heroine
# voice: eg_cairo_cloth_shop_mirror_001
刺繍のほうは、お祝いの日の服みたい。ゆったりしたほうは……すごく楽そう
* [刺繍のほうを、よく見てみる # option: look_embroidered]
    -> embroidered
* [ゆったりしたほうを、よく見てみる # option: look_loose]
    -> loose
* [「どっちが好き？」と彼女に聞く # option: ask_which]
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_cloth_shop_mirror_002
    えー、迷う。どっちも、少しずつ好きなんだもん
    # speaker: narrator
    彼女がこちらを振り向くと、ハナーンが鏡のほうを指さした。
    # speaker: eg_hanan
    鏡を見て。わたしの顔も、その人の顔も見ないで
    # speaker: narrator
    彼女はもう一度、刺繍のほうを体に当てて、鏡の中の自分をしばらく見た。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_cloth_shop_mirror_003
    ……こっちにする。自分で選んだ服を着て、一度くらい、お祝いの日みたいに歩いてみたい
    -> embroidered
* [今日は見るだけにします。 # option: just_looking]
    # later
    # speaker: eg_hanan
    見るだけの人ほど、よく戻ってくるのよ
    -> END

= embroidered
# speaker: narrator
# photo: eg_album_c322 # photo_caption: 小さな花の刺繍
腰のところで絞った形で、すそは足首まである。首回りの刺繍は、近くで見ると小さな花の形だった。
# speaker: eg_hanan
# term: eg_term_pound
千八百ポンドよ
* [これにします。 # option: emb_buy]
    # outfit: eg_galabeya_embroidered
    # money: -1800
    -> wrap
* [値段の交渉は、彼女に任せる # option: emb_her_price]
    # requires: flag eg_cairo_haggled
    # outfit: eg_galabeya_embroidered
    # money: -1500
    # rel: trust +1
    -> her_price_embroidered
* [少し考えます。 # option: emb_later]
    # later
    -> think

= loose
# speaker: narrator
肩から下がまっすぐ落ちる形で、体のどこも締めつけない。袖口にだけ、細い線の刺繍がある。
# speaker: eg_hanan
千五百ポンドよ
* [これにします。 # option: loose_buy]
    # outfit: eg_galabeya_loose
    # money: -1500
    -> wrap
* [値段の交渉は、彼女に任せる # option: loose_her_price]
    # requires: flag eg_cairo_haggled
    # outfit: eg_galabeya_loose
    # money: -1250
    # rel: trust +1
    -> her_price_loose
* [少し考えます。 # option: loose_later]
    # later
    -> think

= her_price_embroidered
# speaker: heroine
# emotion: serious
# voice: eg_cairo_cloth_shop_mirror_004
……千二百ポンドで、どうですか
# speaker: eg_hanan
# term: eg_term_haggling
あら。市場で、値切りを覚えてきたのね
# speaker: narrator
# photo: eg_album_c323 # photo_caption: 市場で覚えた値切り
ハナーンは笑って、首を横に振った。
# speaker: heroine
# voice: eg_cairo_cloth_shop_mirror_005
じゃあ、千三百
# speaker: eg_hanan
千五百ポンド。鏡の前であんなにいい顔をした人には、それ以上は下げられないわ
-> wrap

= her_price_loose
# speaker: heroine
# emotion: serious
# voice: eg_cairo_cloth_shop_mirror_006
……千ポンドで、どうですか
# speaker: eg_hanan
あら。市場で、値切りを覚えてきたのね
# speaker: narrator
ハナーンは笑って、首を横に振った。
# speaker: heroine
# voice: eg_cairo_cloth_shop_mirror_007
じゃあ、千百
# speaker: eg_hanan
千二百五十ポンド。楽な服だと、値切りも楽に通っちゃうのよ。……困ったものね
-> wrap

// 一着をもう持っているとき：残りの一着。
= second_loose
# speaker: narrator
ハナーンは、残りのゆったりした一着を台に広げた。
# speaker: eg_hanan
お祝いの日の服の次は、ふだんの日の服でしょう
* [これもください。 # option: second_loose_buy]
    # outfit: eg_galabeya_loose
    # money: -1500
    -> wrap
* [値段の交渉は、彼女に任せる # option: second_loose_her_price]
    # requires: flag eg_cairo_haggled
    # outfit: eg_galabeya_loose
    # money: -1250
    -> her_price_loose
* [今日はやめておきます。 # option: second_loose_later]
    # later
    -> think

= second_embroidered
# speaker: narrator
ハナーンは、残りの刺繍の一着を台に広げた。
# speaker: narrator
彼女はそれを体に当てて、鏡の前に立った。
# speaker: eg_hanan
ふだんの日の服の次は、お祝いの日の服でしょう
* [これもください。 # option: second_emb_buy]
    # outfit: eg_galabeya_embroidered
    # money: -1800
    -> wrap
* [値段の交渉は、彼女に任せる # option: second_emb_her_price]
    # requires: flag eg_cairo_haggled
    # outfit: eg_galabeya_embroidered
    # money: -1500
    -> her_price_embroidered
* [今日はやめておきます。 # option: second_emb_later]
    # later
    -> think

= wrap
# speaker: narrator
ハナーンは服を畳み、薄い紙で包んで、紐をかけた。
# speaker: eg_hanan
着たら、鏡を見なさい。人の顔じゃなくてね
# speaker: heroine
# emotion: smile
# voice: eg_cairo_cloth_shop_mirror_008
はい。……でも、この人に一回だけ、感想を聞いてもいいですか？
-> END

= think
# speaker: eg_hanan
鏡は、ここで待ってるわよ
-> END
