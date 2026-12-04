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
name: Gold thread embroidery shop
description: A zardozi (gold and silver thread embroidery) shop, down a lane off the main street. In front of the shop, a craftsman pushes a needle through cloth stretched on a wooden frame.
heroine_line: That person hasn't looked up once. All I can hear is the needle.
outfits: gt_anarkali_jade gt_salwar_kameez_navy
photo_asset: gt_img_agra_cloth_shop
:::

::: outfit gt_salwar_kameez_navy
costume: salwar_kameez_01
name: Navy salwar kameez
description: An Indian outfit: a long tunic that reaches below the knee (kameez), loose trousers that narrow at the ankle (salwar), and a thin see-through cloth over the shoulders (dupatta). Small flowers (zardozi) are embroidered in silver thread on navy.
price: 1800
bought_line: They're trousers, but they're really dressy. And I think I could walk all day in these.
terms: gt_term_salwar_kameez gt_term_dupatta
:::

::: outfit gt_anarkali_jade
costume: anarkali_01
name: Jade-green anarkali
description: An Indian outfit: a long tunic that fits under the chest and flares like an umbrella to the hem, narrow trousers that gather at the ankle (churidar), and a thin see-through cloth over the shoulders (dupatta). On jade green, there are red flowers embroidered (zardozi) with gold edges. The dupatta is orange.
price: 2400
bought_line: They say the skirt opens all the way when you spin. Just once, okay? Don't laugh while you watch.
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
Just one lane off the main road, the sound of cars grew distant.
# speaker: narrator
At the entrance of a small shop stood a wooden frame.
# speaker: narrator
A man was bending over the cloth stretched on the frame.
# speaker: narrator
One hand was above the cloth, one below. The upper hand pushed the needle in, the lower hand caught it and sent it back. Little by little, the silver thread became the shape of a flower.
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: gt_agra_cloth_shop_intro_001
He sews with both hands, with the cloth between them. And he can't even see the hand underneath.
# speaker: gt_rafiq
# cutin: name
# voice: gt_agra_cloth_shop_intro_rafiq_001
Welcome. I'm Rafiq. ...My wife went to her sister's house. She won't be back for three days.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_cloth_shop_intro_002
Um... what does that mean?
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_002
It means I'm the one selling today. And I'm bad at selling.
# speaker: narrator
Folded clothes lined the shelves at the back, each with a small price tag. Round, neat handwriting.
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_003
The tags are in my wife's writing.
# speaker: narrator
Rafiq kept sewing without looking up.
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_004
This is zardozi. Zar is gold, dozi is sewing. They're Persian words.
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_005
In the old days, it was only sewn onto the clothes of kings and queens. The Mughal emperors and nobles loved it. Now we sew it on saris and shoes, too.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_agra_cloth_shop_intro_003
Mughal-era embroidery, in the town of the Taj Mahal... That fits so well.
# speaker: heroine
# voice: gt_agra_cloth_shop_intro_004
...Is this real gold?
# speaker: narrator
The needle stopped for a moment.
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_006
Everyone asks that.
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_007
Today's thread is copper wire coated in a gold or silver color. I hear real gold and silver were used long ago.
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_008
So don't ask me the price of gold. There's almost no gold in it. What's in it is days.
# speaker: heroine
# voice: gt_agra_cloth_shop_intro_005
Days?
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_intro_rafiq_009
How many days one piece took. That, I can tell you.
-> END

// 交渉の場面。何度でも入れる（# repeat: always）。二着とも手に入れると、もう流れない（# when:）。
=== gt_agra_cloth_shop_haggle ===
# scene: encounter
# title: The Price of Days
# at: shop gt_agra_cloth_shop
# priority: -1
# repeat: always
# when: not condition gt_agra_cloth_all_owned
# person: gt_rafiq
# background: gt_bg_agra_fatehabad_road
{ cond("seen gt_agra_cloth_shop_haggle"):
    # speaker: narrator
    When you came back to Rafiq's shop, there was one more flower on the wooden frame than before.
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_001
    ...My wife still isn't back.
- else:
    # speaker: narrator
    With the needle still in the cloth, Rafiq pointed his chin at two pieces on the shelf.
}
{ cond("outfit gt_anarkali_jade") || cond("outfit gt_salwar_kameez_navy"):
    -> second
}
# speaker: narrator
The long jade-green jacket had red flowers edged in gold thread. The navy jacket had small silver flowers in rows.
# speaker: heroine
# voice: gt_agra_cloth_shop_haggle_001
Both are beautiful... The jade one looks like clothes for a celebration. The navy one looks like I could wear it every day.
* [The jade one. # option: look_jade]
    -> jade
* [The navy one. # option: look_navy]
    -> navy
* [Which one do you like? # option: ask_which]
    # speaker: heroine
    # emotion: worried
    # voice: gt_agra_cloth_shop_haggle_002
    Ugh, I can't decide... I like both a little.
    { cond("outfit gt_saree_blue"):
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_cloth_shop_haggle_003
        ...But I already have the blue one with silver from Delhi. Today, the gold one.
        -> jade
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_cloth_shop_haggle_004
        ...I'll take the one I can wear every day. The trip isn't over yet.
        -> navy
    }
* [Just looking today. # option: just_looking]
    # later
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_002
    Looking is free. If my wife were here, I wouldn't say that.
    -> END

= jade
# speaker: narrator
# term: gt_term_anarkali
Rafiq opened the jade-green one. From under the chest to the hem, it spread like an umbrella.
{ cond("outfit gt_saree_blue"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: gt_agra_cloth_shop_haggle_005
    The silver on the Delhi sari was woven in. This gold is sewn on top. They shine the same way, but they're made differently.
}
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_003
The tag says 2,400 rupees. That's my wife's price. ...This took eleven days. The rest is for you to decide.
* [Fifteen hundred? # option: jade_low]
    # outfit: gt_anarkali_jade
    # money: -1500
    # set: gt_agra_rafiq_low
    -> low
* [Your wife's price. Twenty-four hundred. # option: jade_tag]
    # outfit: gt_anarkali_jade
    # money: -2400
    # rel: affection +1
    -> tag
* [Show me the first flower you sewed. # option: jade_first_flower]
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_004
    ...Here.
    # speaker: narrator
    Rafiq pointed at one small flower at the edge of the hem. Its thread was just a little thicker than the others.
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_005
    On the first day, my hands are stiff. By the eleventh day, my hands know the cloth.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_cloth_shop_haggle_006
    The first day's flower is still there. I think this is my favorite.
    -> his_price_jade
* [Govind in Delhi sent us. # option: jade_govind]
    # requires: item gt_delhi_govind_card held
    # outfit: gt_anarkali_jade
    # money: -1800
    -> govind
* [Let me think. # option: jade_later]
    # later
    -> think

= navy
# speaker: narrator
# term: gt_term_salwar_kameez
When you opened the navy one, small silver flowers ran in rows from the collar to the hem. A thin, see-through cloth was attached to the shoulders.
{ cond("outfit gt_saree_blue"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: gt_agra_cloth_shop_haggle_007
    The silver on the Delhi sari was woven in. This silver is sewn on top. They shine the same way, but they're made differently.
}
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_006
The tag says 1,800 rupees. That's my wife's price. ...This took eight days. The rest is for you to decide.
* [Eleven hundred? # option: navy_low]
    # outfit: gt_salwar_kameez_navy
    # money: -1100
    # set: gt_agra_rafiq_low
    -> low
* [Your wife's price. Eighteen hundred. # option: navy_tag]
    # outfit: gt_salwar_kameez_navy
    # money: -1800
    # rel: affection +1
    -> tag
* [Show me the first flower you sewed. # option: navy_first_flower]
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_007
    ...This one, on the collar.
    # speaker: narrator
    It was the smallest flower. Only one petal was a little longer than the others.
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_008
    On the first day, I pull the thread too hard. By the eighth day, I don't pull anymore.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_cloth_shop_haggle_008
    That long petal looks like it's standing on tiptoe. I think this is my favorite.
    -> his_price_navy
* [Govind in Delhi sent us. # option: navy_govind]
    # requires: item gt_delhi_govind_card held
    # outfit: gt_salwar_kameez_navy
    # money: -1300
    -> govind
* [Let me think. # option: navy_later]
    # later
    -> think

= his_price_jade
# speaker: narrator
For the first time, Rafiq looked up.
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_009
...Two thousand. I decided. I'll tell my wife myself.
* [Two thousand. Thank you. # option: jade_his_price]
    # outfit: gt_anarkali_jade
    # money: -2000
    # rel: trust +1
    -> named
* [Let me think. # option: jade_flower_later]
    # later
    -> think

= his_price_navy
# speaker: narrator
For the first time, Rafiq looked up.
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_010
...Fifteen hundred. I decided. I'll tell my wife myself.
* [Fifteen hundred. Thank you. # option: navy_his_price]
    # outfit: gt_salwar_kameez_navy
    # money: -1500
    # rel: trust +1
    -> named
* [Let me think. # option: navy_flower_later]
    # later
    -> think

= low
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_011
...Fine.
# speaker: narrator
Rafiq said nothing more. He folded the clothes and wrapped them in paper. Back at the wooden frame, his needle didn't move for a while.
# speaker: heroine
# emotion: worried
# voice: gt_agra_cloth_shop_haggle_009
That was decided so fast... It was cheap, but I feel like I did something wrong.
-> wrap

= tag
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_012
That helped. Now my wife won't scold me.
# speaker: narrator
For the first time, Rafiq smiled a little.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_cloth_shop_haggle_010
His wife's handwriting on the tags is strong. She isn't here, but she's still protecting the prices.
-> wrap

= named
# speaker: narrator
When you handed over the money, Rafiq picked up his needle again. His hands were faster than before.
# speaker: heroine
# emotion: smile
# voice: gt_agra_cloth_shop_haggle_011
He looked like it was a price he chose himself. ...His wife will be surprised.
-> wrap

= govind
# speaker: gt_rafiq
# item_out: gt_delhi_govind_card
# voice: gt_agra_cloth_shop_haggle_rafiq_013
Govind? That man sells my gold-thread borders in Delhi for double.
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_014
...If it's the price I'd give that man, I know it. That's fine.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_agra_cloth_shop_haggle_012
One business card really made it cheaper... What we paid in Delhi at the asking price came back to us here.
-> wrap

= second
// 一着をもう持っているとき：残りの一着。一着目を安く付けた（gt_agra_rafiq_low）ときは、札の値段だけ。
{ cond("flag gt_agra_rafiq_low"):
    # speaker: narrator
    Rafiq took the last piece down from the shelf and tapped the price tag with his finger.
    # speaker: gt_rafiq
    # voice: gt_agra_cloth_shop_haggle_rafiq_015
    This time, it's the price on the tag. You can read my wife's writing, right?
    # speaker: narrator
    You bought the first piece for much less than the tag. Rafiq said nothing then.
    # speaker: heroine
    # emotion: worried
    # voice: gt_agra_cloth_shop_haggle_013
    ...He remembers the last price, doesn't he?
- else:
    # speaker: narrator
    Rafiq took the last piece down from the shelf.
    { cond("outfit gt_anarkali_jade"):
        # speaker: gt_rafiq
        # voice: gt_agra_cloth_shop_haggle_rafiq_016
        I decide the price of the second one. Fifteen hundred.
    - else:
        # speaker: gt_rafiq
        # voice: gt_agra_cloth_shop_haggle_rafiq_017
        I decide the price of the second one. Two thousand.
    }
}
* [The jade one, at the price on the tag. # option: second_jade_tag]
    # outfit: gt_anarkali_jade
    # money: -2400
    -> second_done
* [The jade one, at your price. # option: second_jade_his]
    # requires: not flag gt_agra_rafiq_low
    # outfit: gt_anarkali_jade
    # money: -2000
    -> second_done
* [The navy one, at the price on the tag. # option: second_navy_tag]
    # outfit: gt_salwar_kameez_navy
    # money: -1800
    -> second_done
* [The navy one, at your price. # option: second_navy_his]
    # requires: not flag gt_agra_rafiq_low
    # outfit: gt_salwar_kameez_navy
    # money: -1500
    -> second_done
* [Not today. # option: second_later]
    # later
    -> think

= second_done
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_018
Both pieces left my shop. When my wife comes back, she'll be surprised to see the empty shelf.
# speaker: heroine
# reaction: heroine,happy,music
# voice: gt_agra_cloth_shop_haggle_014
A gold flower and a silver flower... Which day should I wear which?
-> END

= wrap
# speaker: narrator
The package you received was much heavier than it looked. Every flower had metal thread in it.
-> END

= think
# speaker: gt_rafiq
# voice: gt_agra_cloth_shop_haggle_rafiq_019
The clothes will wait. I'm sewing here, too.
-> END
