INCLUDE modules.ink
-> DONE

// ジャイプールの布の店（話して買う店。2026-11-26）。サーンガーネールの刷り師、スミトラー。
// 三都市の「織る・縫う・押す」の、押す。出典は scenes/catalog.json（この knot の ID ごと）。
// 変化球：スミトラーは値段を一度しか言わない（版は一度押したら押し直せない、と同じ）。値切ると、まけずに、息子が初めて刷って
// 版がにじんだ一着（売り物にしていない）を出してくる。
// 分かれ方（どれにも得と損）：
//   pay_once        ₹1,200・affection +1（言い値。端切れに版を一つ押させてもらえる）
//   ask_cheaper → take_son_print ₹800（安い。にじんだ花を彼女が自分で見つける。版は押させてもらえない）
//               → back_to_first  ₹1,200（値切ろうとした分、版は押させてもらえないまま、言い値で買う）
// ヒロインが自分で値切るのは、ジョーハリー・バザールのデートが初めて。そのデートの後だけ、ここで値切りかけて断られる。

::: shop gt_jaipur_cloth_shop
name: Wood-block print shop
description: A shop that a printer from Sanganer keeps in the old city. Printed cloth hangs in front, and at the back table, flowers are being pressed with wooden blocks.
heroine_line: Every cloth hanging here has little flowers in rows. If you look closely, each one might be different.
outfits: gt_kurta_block_print
photo_asset: gt_img_jaipur_cloth_shop
:::

::: outfit gt_kurta_block_print
costume: kurta_01
name: Wood-block print kurta
description: A cotton kurta (long tunic) with matching loose trousers. A printer from Sanganer put dye on carved wooden blocks and pressed the pattern on by hand, one at a time. Small red flowers are in rows on an off-white base.
price: 1200
bought_line: If you look closely, every flower is a little different. They were pressed by hand. Doesn't that make them feel kind of precious?
terms: gt_term_kurta gt_term_block_print
:::

// 初めて店に入ったときだけ。この後に、交渉の場面（gt_jaipur_cloth_shop_haggle）が続く。
=== gt_jaipur_cloth_shop_intro ===
# scene
# at: shop gt_jaipur_cloth_shop
# priority: -2
# person: gt_sumitra
# background: gt_bg_jaipur_johari_bazaar
# speaker: narrator
Under an arcade in the old city, a shop hung printed cloth all along its eaves.
# speaker: narrator
Small red flowers on a white ground. Every time the wind came, the rows of flowers swayed together.
# speaker: heroine
All the hanging cloths have rows of little flowers. ...Up close, maybe each one is different.
# speaker: narrator
# term: gt_term_block_print
At a table in the back, a woman pressed a wooden block onto cloth and pushed it down with her palm, thump. When she lifted the block, there was one more flower.
# speaker: narrator
Her fingertips were blue, right up to the edge of her nails.
# speaker: gt_sumitra
# cutin: name
It's indigo. It doesn't wash off right away. ...I'm Sumitra. Every morning I bring cloth by bus from Sanganer.
# speaker: heroine
# reaction: heroine,surprised,question
Sanganer?
# speaker: gt_sumitra
A town of block printers, right near Jaipur. Ours is a chhipa family. The word comes from chhapa, to press.
# speaker: narrator
Carved wooden blocks were lined up on the table. A big flower, a small flower, a thin vine. Each was small enough to rest on your palm.
# speaker: gt_sumitra
We carve them from teak. The flowers, the vines, all blocks. We press, then dry them in the sun.
# speaker: gt_sumitra
The cloth from Sanganer has a white ground. Small flowers on white. The old people say the river water is good, so the white looks sharp.
# speaker: heroine
# emotion: smile
White, from river water... Is that true? But when I hear that, this white looks even prettier.
{ cond("seen gt_delhi_cloth_shop_intro"):
    { cond("seen gt_agra_cloth_shop_intro"):
        # speaker: heroine
        # reaction: heroine,happy,sparkle
        In Delhi the cloth is woven, in Agra it's sewn, and here it's pressed. ...In the three cities, the way they put on the flowers is all different.
    }
}
-> END

// 交渉の場面。何度でも入れる（# repeat: always）。クルタを手に入れると、もう流れない（# when:）。
// 関係値はクルタを手に入れる選択肢にだけ付ける（買わずに出る道には付けない）。
=== gt_jaipur_cloth_shop_haggle ===
# scene
# title: The price, once
# at: shop gt_jaipur_cloth_shop
# priority: -1
# repeat: always
# when: not outfit gt_kurta_block_print
# person: gt_sumitra
# sources: none
# background: gt_bg_jaipur_johari_bazaar
{ cond("seen gt_jaipur_cloth_shop_haggle"):
    # speaker: narrator
    When you came back to Sumitra's shop, the cloths under the eaves had changed a little again.
    # speaker: gt_sumitra
    You're back. The price hasn't changed.
    # speaker: narrator
    Sumitra took down the same kurta as before from the eaves once more.
- else:
    # speaker: narrator
    # term: gt_term_kurta
    Sumitra took one outfit down from the eaves.
    # speaker: narrator
    A kurta with a white ground, and matching loose trousers.
    # speaker: narrator
    Small red flowers were neatly lined up in rows.
}
{ cond("done gt_jaipur_date_johari_bazaar"):
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    I want this one. ...Oh, I said it. If you say you want it first, you can't bargain.
- else:
    # speaker: heroine
    # emotion: smile
    I'd like to try this on. ...The flowers lean a tiny bit, each one.
}
# speaker: gt_sumitra
Twelve hundred. I say the price only once.
# speaker: gt_sumitra
It's like the block. Once you press, you can't press again. Press the same place twice, and it smudges.
{ cond("done gt_jaipur_date_johari_bazaar"):
    # speaker: heroine
    # reaction: heroine,teasing,question
    At the bangle shop in the jewelry district, I tried bargaining a little, but...
    # speaker: gt_sumitra
    This is not a bangle shop.
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ...That ended in one sentence.
}
* [Twelve hundred. Done. # option: pay_once]
    # outfit: gt_kurta_block_print
    # money: -1200
    # rel: affection +1
    # speaker: gt_sumitra
    Settled. A customer who decides in one go is a pleasure.
    # speaker: narrator
    Before wrapping it, Sumitra spread a scrap of cloth on the table. Then she put one flower block in {heroine_name}'s hand.
    # speaker: gt_sumitra
    Press it. Only once. Straight.
    # speaker: heroine
    # emotion: serious
    Only once, right. ...Here I go.
    # speaker: narrator
    She held her breath, set down the block, and pressed it with her palm, thump.
    # speaker: narrator
    When she lifted the block, one slightly tilted flower had bloomed on the white scrap.
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    It bloomed! ...It's a little tilted, though.
    # speaker: gt_sumitra
    A tilted flower is proof it was pressed by hand.
* [Is there anything a little cheaper? # option: ask_cheaper]
    # speaker: gt_sumitra
    I won't change the price. ...If you want a cheaper one, here.
    # speaker: narrator
    Sumitra took out a kurta with the same pattern from the basket under the table.
    # speaker: gt_sumitra
    Eight hundred. If you can find what's different, I'll sell it.
    # speaker: narrator
    {heroine_name} brought her face close to the cloth and traced the row of flowers with her finger, one flower at a time, from the end.
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    Found it. Only here, the flower is smudged and doubled.
    # speaker: gt_sumitra
    My son printed this one all by himself for the first time. He pressed the same place twice. So I don't sell it.
    # speaker: heroine
    You don't sell it, but you didn't throw it away.
    # speaker: gt_sumitra
    ...I just left it in the basket.
    * * [We'll take that one. # option: take_son_print]
        # outfit: gt_kurta_block_print
        # money: -800
        # speaker: gt_sumitra
        ...I'll tell him. That a customer chose the smudged one on purpose.
        # speaker: heroine
        # emotion: smile
        The smudged flower looks a little shy.
    * * [No, the first one. At your price. # option: back_to_first]
        # outfit: gt_kurta_block_print
        # money: -1200
        # speaker: gt_sumitra
        You should have said that from the start.
        # speaker: narrator
        Sumitra put the smudged one back in the basket. The scrap and the block did not come out onto the table again.
        # speaker: heroine
        # emotion: worried
        So this is what it means to say the price only once...
    * * [Let us think about it. # option: cheaper_later]
        # later
        -> think
    - -
* [Let us think about it. # option: think_later]
    # later
    -> think
-
# speaker: narrator
The same flower block was pressed on the wrapping paper too.
# speaker: heroine
# emotion: smile
When I get home, maybe I'll count these flowers. ...Each one has a different face.
-> END

= think
# speaker: gt_sumitra
I'll keep the cloth hanging. The price stays the same, too.
-> END
