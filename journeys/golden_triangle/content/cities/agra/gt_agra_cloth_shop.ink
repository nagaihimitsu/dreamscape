INCLUDE modules.ink
-> DONE

// アーグラの布の店（話して買う店。2026-11-26）。ザルドージー（金糸・銀糸の刺繍）の職人、ラフィーク。
// 三都市の「織る・縫う・押す」の、縫う。出典は scenes/catalog.json（この knot の ID ごと）。
// 値段を決めるのはいつも奥さん（留守。値札は奥さんの字）。ラフィークは日にちなら言えるが、値段が言えない。
// だから交渉は逆向き：ラフィークが「あんたが決めてくれ」と言い、主人公が値を付ける（英語の選択肢）。
// 一着目の分かれ方（翡翠色のアナルカリ／紺のサルワール・カミーズ。どれにも得と損）：
//   *_low    ₹1,500／₹1,100（いちばん安いが、ラフィークは黙り、フラグ gt_agra_rafiq_low。二着目は札の値段でしか売らない）
//   *_tag    ₹2,400／₹1,800・affection +1（札の値段。ラフィークは奥さんに叱られずにすむ）
//   *_first_flower → *_his_price ₹2,000／₹1,500・trust +1（最初に縫った花を見せてもらうと、ラフィークが初めて自分で値段を言う）
//   *_govind ₹1,800／₹1,300（デリーで言い値で払い、ゴーヴィンドの名刺をもらったときだけ。問屋の値段）
// 二着目：札の値段か、ラフィークの値段（₹2,000／₹1,500。一着目を安く付けたときは出ない）。
// 関係値は服を手に入れる選択肢にだけ付ける（何度でも入れる場面なので、買わずに出る道には付けない）。

::: shop gt_agra_cloth_shop
name: 金糸刺繍の店
description: 大通りから路地へ入った、ザルドージー（金や銀の糸の刺繍）の店。店先で、職人が木の枠に張った布に針を刺している。
heroine_line: あの人、さっきから一度も顔を上げないね。針の音しか聞こえない
outfits: gt_anarkali_jade gt_salwar_kameez_navy
photo_asset: gt_img_agra_cloth_shop
:::

::: outfit gt_salwar_kameez_navy
costume: salwar_kameez_01
name: 紺のサルワール・カミーズ
description: 膝下まである長い上着（カミーズ）に、足首ですぼまるゆったりしたズボン（サルワール）、肩には透ける薄布（ドゥパッタ）を合わせるインドの装い。紺の地に、銀の糸で刺した小さな花（ザルドージー）。
price: 1800
bought_line: ズボンなのに、ちゃんとよそ行きなんだね。……これなら、一日じゅう歩いても平気そう
terms: gt_term_salwar_kameez gt_term_dupatta
:::

::: outfit gt_anarkali_jade
costume: anarkali_01
name: 翡翠色のアナルカリ
description: 胸の下で切り替えて、裾まで傘のように広がる長い上着に、足首にしわを寄せてはく細身のズボン（チュリダール）と、肩に透ける薄布（ドゥパッター）を合わせるインドの装い。翡翠色の地に、金の糸で縁どった赤い花の刺繍（ザルドージー）。薄布は橙色。
price: 2400
bought_line: くるっと回ると、裾がぜんぶ広がるんだって。……一回だけね。笑わないで見てて
terms: gt_term_anarkali gt_term_churidar gt_term_dupatta
:::

// 初めて店に入ったときだけ。この後に、交渉の場面（gt_agra_cloth_shop_haggle）が続く。
=== gt_agra_cloth_shop_intro ===
# scene: talk
# at: shop gt_agra_cloth_shop
# priority: -2
# person: gt_rafiq
# background: gt_bg_agra_fatehabad_road
# speaker: narrator
大通りの車の音が、路地へ一本入っただけで遠くなった。
# speaker: narrator
小さな店の入口に、木の枠が据えてある。
# speaker: narrator
枠に張った布の上に、男が一人かがみこんでいた。
# speaker: narrator
片手は布の上、片手は布の下。上の手が針を刺すと、下の手が受けて、また返す。銀色の糸が、少しずつ花の形になっていく。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: gt_agra_cloth_shop_intro_001
両手で、布をはさんで縫ってるんだ。下の手、見えてないのに
# speaker: gt_rafiq
# cutin: name
# voice: gt_agra_cloth_shop_intro_rafiq_001
いらっしゃい。ラフィークだ。……女房は、妹の家へ行ってる。三日、帰らない
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_cloth_shop_intro_002
えっと……それは、つまり？
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_002
つまり、今日は俺が売る。俺は、売るのが下手だ
# speaker: narrator
奥の棚には畳んだ服が並び、どれにも小さな値札が下がっていた。丸い、きれいな字。
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_003
札は、女房の字だ
# speaker: narrator
ラフィークは顔を上げないまま、針を進めた。
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_004
これはザルドージー。ザルは金、ドージーは縫うこと。ペルシャの言葉だ
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_005
昔は、王さまと妃さまの服にしか刺さなかった。ムガルの皇帝や貴族が好んだそうだ。今は、サリーにも、靴にも刺す
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_agra_cloth_shop_intro_003
タージ・マハルの町で、ムガルの時代の刺繍……。なんだか、ぴったりだね
# speaker: heroine
# voice: gt_agra_cloth_shop_intro_004
……これ、本物の金ですか？
# speaker: narrator
針が、一瞬だけ止まった。
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_006
みんな、それを聞く
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_007
今の糸は、銅の針金に金や銀の色をかけたものだ。本物の金と銀を使ったのは、昔の話だと聞いてる
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_008
だから、金の値段を聞かれても困る。金は、ほとんど入ってない。入ってるのは、日にちだ
# speaker: heroine
# voice: gt_agra_cloth_shop_intro_005
日にち？
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_009
一枚に、何日かかったか。それなら、言える
-> END

// 交渉の場面。何度でも入れる（# repeat: always）。二着とも手に入れると、もう流れない（# when:）。
=== gt_agra_cloth_shop_haggle ===
# scene: encounter
# title: 日にちの値段
# at: shop gt_agra_cloth_shop
# priority: -1
# repeat: always
# when: not condition gt_agra_cloth_all_owned
# person: gt_rafiq
# background: gt_bg_agra_fatehabad_road
{ cond("seen gt_agra_cloth_shop_haggle"):
    # speaker: narrator
    ラフィークの店に戻ると、木の枠の上の花が、前に来たときより一輪増えていた。
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_001
    ……女房は、まだ帰らない
- else:
    # speaker: narrator
    ラフィークは針を布に刺したまま、棚の二着を顎で示した。
}
{ cond("outfit gt_anarkali_jade") || cond("outfit gt_salwar_kameez_navy"):
    -> second
}
# speaker: narrator
翡翠色の長い上着には、金の糸で縁どった赤い花。紺の上着には、銀の小さな花が並んでいる。
# speaker: heroine
# voice: gt_agra_cloth_shop_haggle_001
どっちも、きれい……。翡翠色のは、お祝いの日の服みたい。紺のは、毎日でも着られそう
* [翡翠色のほうを。 # option: look_jade]
    -> jade
* [紺のほうを。 # option: look_navy]
    -> navy
* [どっちが好き？ # option: ask_which]
    # speaker: heroine
    # emotion: worried
    # voice: gt_agra_cloth_shop_haggle_002
    えー、迷う……。両方、少しずつ好き
    { cond("outfit gt_saree_blue"):
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_cloth_shop_haggle_003
        ……でも、銀の花はもう、デリーの青いのがあるから。今日は金のほう
        -> jade
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_cloth_shop_haggle_004
        ……毎日着られるほうにする。旅は、まだ続くもんね
        -> navy
    }
* [今日は見るだけにします。 # option: just_looking]
    # later
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_002
    見るのは、ただだ。女房がいたら、そうは言わないが
    -> END

= jade
# speaker: narrator
# term: gt_term_anarkali
ラフィークが翡翠色の一着を広げた。胸の下から裾まで、傘のように広がる。
{ cond("outfit gt_saree_blue"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: gt_agra_cloth_shop_haggle_005
    デリーのサリーの銀は、織り込んであった。こっちの金は、上から縫ってあるんだね。同じように光るのに、作り方が違う
}
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_003
札は二千四百。女房の値段だ。……これは、十一日。あとは、あんたが決めてくれ
* [千五百で、どうですか。 # option: jade_low]
    # outfit: gt_anarkali_jade
    # money: -1500
    # set: gt_agra_rafiq_low
    -> low
* [奥さんの値段で。二千四百。 # option: jade_tag]
    # outfit: gt_anarkali_jade
    # money: -2400
    # rel: affection +1
    -> tag
* [最初に縫った花を、見せてください。 # option: jade_first_flower]
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_004
    ……ここだ
    # speaker: narrator
    ラフィークは裾の端の、小さな一輪を指さした。ほかの花より、ほんの少しだけ糸が太い。
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_005
    一日目は、手が硬い。十一日目には、手が布に慣れる
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_cloth_shop_haggle_006
    一日目の花、ちゃんと残ってるんだ。わたし、これがいちばん好きかも
    -> his_price_jade
* [デリーのゴーヴィンドさんの紹介です。 # option: jade_govind]
    # requires: item gt_delhi_govind_card held
    # outfit: gt_anarkali_jade
    # money: -1800
    -> govind
* [少し考えます。 # option: jade_later]
    # later
    -> think

= navy
# speaker: narrator
# term: gt_term_salwar_kameez
紺の一着を広げると、銀の花が、襟から裾まで小さく並んでいた。肩には、透ける薄布がついている。
{ cond("outfit gt_saree_blue"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: gt_agra_cloth_shop_haggle_007
    デリーのサリーの銀は、織り込んであった。こっちの銀は、上から縫ってあるんだね。同じように光るのに、作り方が違う
}
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_006
札は千八百。女房の値段だ。……これは、八日。あとは、あんたが決めてくれ
* [千百で、どうですか。 # option: navy_low]
    # outfit: gt_salwar_kameez_navy
    # money: -1100
    # set: gt_agra_rafiq_low
    -> low
* [奥さんの値段で。千八百。 # option: navy_tag]
    # outfit: gt_salwar_kameez_navy
    # money: -1800
    # rel: affection +1
    -> tag
* [最初に縫った花を、見せてください。 # option: navy_first_flower]
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_007
    ……襟の、これだ
    # speaker: narrator
    いちばん小さな花だった。花びらの一枚だけが、ほかよりほんの少し長い。
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_008
    一日目は、糸を引きすぎる。八日目には、引かなくなる
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_cloth_shop_haggle_008
    長い花びら、ちょっと背伸びしてるみたい。わたし、これがいちばん好きかも
    -> his_price_navy
* [デリーのゴーヴィンドさんの紹介です。 # option: navy_govind]
    # requires: item gt_delhi_govind_card held
    # outfit: gt_salwar_kameez_navy
    # money: -1300
    -> govind
* [少し考えます。 # option: navy_later]
    # later
    -> think

= his_price_jade
# speaker: narrator
ラフィークが、初めて顔を上げた。
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_009
……二千。俺が決めた。女房には、俺が言う
* [二千で。ありがとうございます。 # option: jade_his_price]
    # outfit: gt_anarkali_jade
    # money: -2000
    # rel: trust +1
    -> named
* [少し考えます。 # option: jade_flower_later]
    # later
    -> think

= his_price_navy
# speaker: narrator
ラフィークが、初めて顔を上げた。
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_010
……千五百。俺が決めた。女房には、俺が言う
* [千五百で。ありがとうございます。 # option: navy_his_price]
    # outfit: gt_salwar_kameez_navy
    # money: -1500
    # rel: trust +1
    -> named
* [少し考えます。 # option: navy_flower_later]
    # later
    -> think

= low
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_011
……いい
# speaker: narrator
ラフィークはそれ以上何も言わず、服を畳んで紙に包んだ。木の枠の前に戻っても、針はしばらく動かなかった。
# speaker: heroine
# emotion: worried
# voice: gt_agra_cloth_shop_haggle_009
あっさり決まっちゃった……。安く買えたのに、なんだか悪いことをした気がする
-> wrap

= tag
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_012
助かった。これで、女房に叱られずにすむ
# speaker: narrator
ラフィークが、初めて少し笑った。
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_cloth_shop_haggle_010
奥さんの字の値札、強いね。ここにいないのに、ちゃんと値段を守ってる
-> wrap

= named
# speaker: narrator
包みを渡すと、ラフィークは針を取り直した。さっきより、手が速い。
# speaker: heroine
# emotion: smile
# voice: gt_agra_cloth_shop_haggle_011
自分で決めた値段、って顔してた。……奥さん、びっくりするだろうな
-> wrap

= govind
# speaker: gt_rafiq
# item_out: gt_delhi_govind_card
# voice: gt_agra_cloth_shop_haggle_rafiq_013
ゴーヴィンドか。あの男は、俺の金糸の縁取りを、デリーで倍の値で売る
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_014
……あの男に売る値段なら、俺にも分かる。それでいい
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_agra_cloth_shop_haggle_012
名刺一枚で、ほんとに安くなった……。デリーで言い値で払った分、ここで返ってきたね
-> wrap

= second
// 一着をもう持っているとき：残りの一着。一着目を安く付けた（gt_agra_rafiq_low）ときは、札の値段だけ。
{ cond("flag gt_agra_rafiq_low"):
    # speaker: narrator
    ラフィークは残りの一着を棚から下ろし、値札を指で叩いた。
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_015
    今度は、札の値段だ。女房の字は、読めるだろう
    # speaker: narrator
    一着目は、札よりずっと安い値を付けて買った。ラフィークは、あのとき何も言わなかった。
    # speaker: heroine
    # emotion: worried
    # voice: gt_agra_cloth_shop_haggle_013
    ……この前の値段、やっぱり覚えてるよね
- else:
    # speaker: narrator
    ラフィークは残りの一着を棚から下ろした。
    { cond("outfit gt_anarkali_jade"):
        # speaker: gt_rafiq
        # voice: gt_agra_cloth_shop_haggle_rafiq_016
        二着目は、俺が決める。千五百
    - else:
        # speaker: gt_rafiq
        # voice: gt_agra_cloth_shop_haggle_rafiq_017
        二着目は、俺が決める。二千
    }
}
* [翡翠色のを、札の値段で。 # option: second_jade_tag]
    # outfit: gt_anarkali_jade
    # money: -2400
    -> second_done
* [翡翠色のを、あなたの値段で。 # option: second_jade_his]
    # requires: not flag gt_agra_rafiq_low
    # outfit: gt_anarkali_jade
    # money: -2000
    -> second_done
* [紺のを、札の値段で。 # option: second_navy_tag]
    # outfit: gt_salwar_kameez_navy
    # money: -1800
    -> second_done
* [紺のを、あなたの値段で。 # option: second_navy_his]
    # requires: not flag gt_agra_rafiq_low
    # outfit: gt_salwar_kameez_navy
    # money: -1500
    -> second_done
* [今日はやめておきます。 # option: second_later]
    # later
    -> think

= second_done
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_018
二着とも、うちから出ていったか。女房が帰ったら、棚が空いてて驚く
# speaker: heroine
# reaction: heroine,happy,music
# voice: gt_agra_cloth_shop_haggle_014
金の花と、銀の花。……どの日に、どっちを着よう
-> END

= wrap
# speaker: narrator
受け取った包みは、見た目よりずっと重かった。花の一輪ずつに、金属の糸が入っている。
-> END

= think
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_019
服は待つ。俺も、ここで縫ってる
-> END
