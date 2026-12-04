INCLUDE modules.ink
-> DONE

// カイロの布の店（話して買う店。2026-11-29）。ムイッズ通りの脇道の、ハナーンの店。ガラベーヤを二着売る。
// ガラベーヤの形（女性のものは柄や明るい色、腰で絞る型とゆったりした型、地方で違う：文化 S51）、首回りの手刺繍（S58）、
// モスクの服装（女性は手首から足首まで：S59）は、ここで一度だけ言う（モスクの場面ではくり返さない。設計 7章）。
// 値段（【仮定】）：刺繍の型 1,800・ゆったりした型 1,500。ハーン・ハリーリで彼女が自分で値切った（eg_cairo_haggled）後だけ、
// 彼女が値段を言う選択肢が出る（1,500・1,250）。

// 初めて店に入ったときだけ。この後に、選ぶ場面（eg_cairo_cloth_shop_mirror）が続く。
=== eg_cairo_cloth_shop_intro ===
# scene: talk
# at: shop eg_cairo_cloth_shop
# priority: -2
# person: eg_hanan
# background: eg_bg_cairo_muizz_street
# speaker: narrator
ムイッズ通りから一本入った脇道に、布の店がある。間口いっぱいに、色とりどりの長い服が吊るしてあった。
# speaker: eg_hanan
# unnamed
いらっしゃい。……あなた、肩に力が入ってるわね。旅の人の肩
# speaker: heroine
# emotion: surprised
え、そうですか？
# speaker: eg_hanan
# cutin: name
# term: eg_term_galabeya
# local_word: eg_cairo_word_galabeya
ハナーンよ。ここで、ガラベーヤを売ってるの
# speaker: heroine
ガラベーヤ？
# speaker: eg_hanan
エジプトの服。ゆったりした、長い服よ。男の人のは無地か縞、女の人のは、色も柄も明るいの
# speaker: eg_hanan
同じガラベーヤでも、土地で形が違うの。南のほうは腰で絞る型。北の三角州のほうは、肩からすとんと落ちる型
# speaker: narrator
ハナーンは壁から二着を外して、台に並べた。
# speaker: narrator
一着は、首回りと袖に、細かい刺繍がある。もう一着は刺繍が少なく、肩から下がゆったりしている。
# speaker: eg_hanan
この刺繍は、機械じゃないわよ。針目を見れば分かる
# speaker: heroine
# emotion: happy
ほんとだ……。一針ずつ、数えられそう
# speaker: eg_hanan
それから、教えておくわね。モスクに入るとき、女の人は手首から足首まで覆うのが礼儀。これなら、どっちもちゃんと隠れる
{ cond("flag eg_cairo_scarf_self"):
    # speaker: heroine
    # emotion: smile
    スカーフは、自分で巻いてみたんです。ちょっと曲がってたけど
    # speaker: eg_hanan
    曲がってるくらいが、旅の人らしくていいのよ
}
# speaker: eg_hanan
着てみる？　鏡はあっち。……鏡を見て。わたしを見ないで
# speaker: heroine
# emotion: surprised
え？
# speaker: eg_hanan
わたしの顔を見て決める人が多いの。わたしは、いつも売りたい顔をしてるから
-> END

// 選ぶ場面。何度でも入れる（# repeat: always）。二着とも買うと、もう流れない（# when:）。
=== eg_cairo_cloth_shop_mirror ===
# scene: encounter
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
彼女は二着を順に体に当てて、鏡の前に立った。
# speaker: heroine
刺繍のほうは、お祝いの日の服みたい。ゆったりしたほうは……すごく楽そう
* [The embroidered one. # option: look_embroidered # translation: 刺繍のほうを。]
    -> embroidered
* [The loose one. # option: look_loose # translation: ゆったりしたほうを。]
    -> loose
* [Which one do you like? # option: ask_which # translation: どっちが好き？]
    # speaker: heroine
    # emotion: worried
    えー、迷う。両方、少しずつ好き……
    # speaker: narrator
    彼女がこちらを振り向くと、ハナーンが鏡のほうを指さした。
    # speaker: eg_hanan
    鏡を見て。わたしも、その人も見ないで
    # speaker: narrator
    彼女はもう一度、刺繍のほうを体に当てて、鏡の中の自分をしばらく見た。
    # speaker: heroine
    # emotion: smile
    ……こっち。自分で選んだ服で、一度くらい、お祝いの日みたいに歩いてみたい
    -> embroidered
* [Just looking today. # option: just_looking # translation: 今日は見るだけにします。]
    # later
    # speaker: eg_hanan
    見るだけの人ほど、よく戻ってくるのよ
    -> END

= embroidered
# speaker: narrator
腰のところで絞った形で、すそは足首まである。首回りの刺繍は、近くで見ると小さな花の形だった。
# speaker: eg_hanan
千八百
* [We'll take it. # option: emb_buy # translation: これにします。]
    # outfit: eg_galabeya_embroidered
    # money: -1800
    -> wrap
* [She'll name the price. # option: emb_her_price # translation: 値段は、彼女が言います。]
    # requires: flag eg_cairo_haggled
    # outfit: eg_galabeya_embroidered
    # money: -1500
    # rel: trust +1
    -> her_price_embroidered
* [Let us think. # option: emb_later # translation: 少し考えます。]
    # later
    -> think

= loose
# speaker: narrator
肩から下がまっすぐ落ちて、どこも締めつけない。袖口にだけ、細い刺繍の線がある。
# speaker: eg_hanan
千五百
* [We'll take it. # option: loose_buy # translation: これにします。]
    # outfit: eg_galabeya_loose
    # money: -1500
    -> wrap
* [She'll name the price. # option: loose_her_price # translation: 値段は、彼女が言います。]
    # requires: flag eg_cairo_haggled
    # outfit: eg_galabeya_loose
    # money: -1250
    # rel: trust +1
    -> her_price_loose
* [Let us think. # option: loose_later # translation: 少し考えます。]
    # later
    -> think

= her_price_embroidered
# speaker: heroine
# emotion: serious
……千二百で、どうですか
# speaker: eg_hanan
あら。市場で、値切りを覚えてきたのね
# speaker: narrator
ハナーンは笑って、首を横に振った。
# speaker: heroine
千三百
# speaker: eg_hanan
千五百。鏡の前で、あんなにいい顔をした人には、それ以上は下げられない
-> wrap

= her_price_loose
# speaker: heroine
# emotion: serious
……千で、どうですか
# speaker: eg_hanan
あら。市場で、値切りを覚えてきたのね
# speaker: narrator
ハナーンは笑って、首を横に振った。
# speaker: heroine
千百
# speaker: eg_hanan
千二百五十。楽な服は、楽に値切られるのよ。……困ったものね
-> wrap

// 一着をもう持っているとき：残りの一着。
= second_loose
# speaker: narrator
ハナーンは、残りのゆったりした一着を台に広げた。
# speaker: eg_hanan
お祝いの日の服の次は、ふだんの日の服でしょう
* [We'll take it. # option: second_loose_buy # translation: これもください。]
    # outfit: eg_galabeya_loose
    # money: -1500
    -> wrap
* [She'll name the price. # option: second_loose_her_price # translation: 値段は、彼女が言います。]
    # requires: flag eg_cairo_haggled
    # outfit: eg_galabeya_loose
    # money: -1250
    -> her_price_loose
* [Not today. # option: second_loose_later # translation: 今日はやめておきます。]
    # later
    -> think

= second_embroidered
# speaker: narrator
ハナーンは、残りの刺繍の一着を台に広げた。
# speaker: narrator
彼女はそれを体に当てて、鏡の前に立った。
# speaker: eg_hanan
ふだんの日の服の次は、お祝いの日の服でしょう
* [We'll take it. # option: second_emb_buy # translation: これもください。]
    # outfit: eg_galabeya_embroidered
    # money: -1800
    -> wrap
* [She'll name the price. # option: second_emb_her_price # translation: 値段は、彼女が言います。]
    # requires: flag eg_cairo_haggled
    # outfit: eg_galabeya_embroidered
    # money: -1500
    -> her_price_embroidered
* [Not today. # option: second_emb_later # translation: 今日はやめておきます。]
    # later
    -> think

= wrap
# speaker: narrator
ハナーンは服を畳み、薄い紙で包んで、紐をかけた。
# speaker: eg_hanan
着たら、鏡を見なさい。人の顔じゃなくて
# speaker: heroine
# emotion: smile
はい。……でも、一回だけ、感想は聞いてもいいですか。この人に
-> END

= think
# speaker: eg_hanan
鏡は、ここで待ってるわよ
-> END
