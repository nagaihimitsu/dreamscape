INCLUDE modules.ink
-> DONE

// デリーの布の店（話して買う店。2026-11-26）。チャンドニー・チョークの布の市場カトラー・ニールの問屋、ゴーヴィンド。
// 三都市の布の店は「織る・縫う・押す」：デリーは織り（バナーラスの絹のサリー。銀の花は織り込み）、アーグラは縫い（ザルドージー）、
// ジャイプールは押す（サーンガーネールの木版）。出典は scenes/catalog.json（この knot の ID ごと）。
// 値切るのは主人公（英語の選択肢）。ヒロインが自分で値切るのは、ジャイプールのジョーハリー・バザールが生まれて初めて（そちらの台本）なので、
// ここで彼女は値切らない（「欲しい」と自分で言うことはある）。
// 交渉の分かれ方（どれにも得と損）：
//   haggle_hard ₹2,000・spark +1（安いが、ゴーヴィンドは織り手の話をやめる）
//   pay_asking  ₹2,800・affection +1・品物 gt_delhi_govind_card（高いが、アーグラの刺繍の店への名刺。旅の間持ち歩き、アーグラで問屋の値段になる）
//   ask_her     ₹2,400・trust +1（彼女が自分で「欲しい」と言う）
//   kamla_way   ₹1,900（デリーのフィナーレで、ジャレビーを三回値切った話を聞いた後だけ。いちばん安い）
//   think_later 「また今度」

::: shop gt_delhi_cloth_shop
name: Cloth wholesaler
description: A narrow wholesale shop in Katra Neel, the cloth market of the old city. Cloth from other regions is piled up almost to the ceiling.
heroine_line: It's more like a cloth warehouse than a shop... Is there someone behind that pile?
outfits: gt_saree_blue
photo_asset: gt_img_delhi_cloth_shop
:::

::: outfit gt_saree_blue
costume: saree_01
name: Blue sari
description: A silk sari woven in Banaras (Varanasi). It is one long piece of cloth with no seams, which you wrap around your body. Flowers woven with silver thread are scattered over the deep blue.
price: 2800
bought_line: I really bought it... If it doesn't suit me, tell me honestly, okay? Though I'd know from your face anyway.
terms: gt_term_saree
:::

// 初めて店に入ったときだけ。この後に、交渉の場面（gt_delhi_cloth_shop_haggle）が続く。
=== gt_delhi_cloth_shop_intro ===
# scene: talk
# at: shop gt_delhi_cloth_shop
# priority: -2
# person: gt_govind
{ cond("time night"):
    # background: gt_bg_delhi_chandni_chowk_night
    # tint: off
    # speaker: narrator
    After dark, the shops of Katra Neel, the cloth market, were still open under bare bulbs.
    # speaker: narrator
    Every narrow shop was packed with cloth up to the ceiling.
- else:
    # background: gt_bg_delhi_chandni_chowk
    # speaker: narrator
    Deep in the lanes of Chandni Chowk lies Katra Neel, the cloth market.
    # speaker: narrator
    Every narrow shop was packed with cloth up to the ceiling.
}
# speaker: narrator
At the back of one shop, a man with a white mustache held two phones, one on each ear.
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_001
Forty bolts, Thursday. ...You get thirty. I said Thursday!
# speaker: narrator
He put both phones down. Without looking at you, he wrote some numbers in his ledger.
# speaker: gt_govind
# cutin: name
# voice: gt_delhi_cloth_shop_intro_govind_002
I'm Govind. This is a wholesale shop. We sell cloth by the bolt to shops in the northern towns. We don't sell one piece at a time.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_cloth_shop_intro_001
Three seconds in, and we got turned down...
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_003
Looking is free.
# speaker: narrator
She looked up at the mountains of cloth. Plain cotton, thin muslin, shiny silk.
# speaker: narrator
Even in one pile, many cloths with different feels lay on top of each other.
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: gt_delhi_cloth_shop_intro_002
Even white is all different whites. ...Oh.
# speaker: narrator
Between the white piles, there was just one deep blue.
# speaker: heroine
# voice: gt_delhi_cloth_shop_intro_003
Is that blue one a bolt, too?
# speaker: gt_govind
# term: gt_term_saree
# voice: gt_delhi_cloth_shop_intro_govind_004
Good eyes. That is a sari. Banarasi silk.
# speaker: narrator
Govind lifted the edge of the blue cloth a little with his fingertips. Small silver flowers shone here and there.
# speaker: gt_govind
# em: weave
# voice: gt_delhi_cloth_shop_intro_govind_005
The silver flowers are not sewn on top. When we weave the cloth, we weave the silver thread in with it. That's the Banarasi way.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_delhi_cloth_shop_intro_004
They're woven in... So the flowers are not decoration. They are the cloth itself.
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_006
Iqbal wove it. He's a weaver in Banaras. I've bought his cloth for thirty years.
# speaker: heroine
# voice: gt_delhi_cloth_shop_intro_005
Thirty years. You must be very close.
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_007
I only know his voice. Only by phone.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_delhi_cloth_shop_intro_006
What? You've never met him, not once?
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_008
They say Banaras is a town on the Ganga. For forty years I've looked at cloth every day, but I've never seen that town.
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_009
I'll go when I close the shop. ...I've been saying that for twenty years.
# speaker: narrator
Govind closed his ledger and stroked the edge of the blue cloth once more.
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_010
The name Banaras is registered.
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_011
Calling cloth woven somewhere else Banaras is what a liar does.
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_012
In my shop, I only call Iqbal's cloth that.
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_intro_govind_013
...Shall I spread it out? Once I spread it out, people usually buy it.
-> END

// 交渉の場面。何度でも入れる（# repeat: always）。サリーを買うと、もう流れない（# when:）。
// 選択肢の関係値と名刺は、サリーを手に入れる選択肢にだけ付ける（買うと選択肢が隠れるので、一度しか当たらない）。
=== gt_delhi_cloth_shop_haggle ===
# scene: encounter
# title: The price of the blue sari
# at: shop gt_delhi_cloth_shop
# priority: -1
# repeat: always
# when: not outfit gt_saree_blue
# person: gt_govind
# sources: none
{ cond("time night"):
    # background: gt_bg_delhi_chandni_chowk_night
    # tint: off
    # speaker: narrator
    Under the bare bulb, Govind spread the blue cloth on the table.
- else:
    # background: gt_bg_delhi_chandni_chowk
    # speaker: narrator
    Govind spread the blue cloth on the table.
}
{ cond("seen gt_delhi_cloth_shop_haggle"):
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_001
    You again. The blue one hasn't sold yet. ...Not that I'm in a hurry to sell it.
}
# speaker: narrator
Silver flowers were scattered over the deep blue. Spread out, it was much longer than you expected.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_delhi_cloth_shop_haggle_001
Wow... It's one piece of cloth, but it's like a river.
# speaker: narrator
She reached out to the cloth, then stopped halfway.
# speaker: gt_govind
# voice: gt_delhi_cloth_shop_haggle_govind_002
Two thousand eight hundred.
# speaker: heroine
# emotion: worried
# voice: gt_delhi_cloth_shop_haggle_002
...Two thousand eight hundred. The travel money is for both of us. And for just my own clothes, that's...
# speaker: narrator
# recall: gt_album_d001
As she stood silent, looking at the cloth, you suddenly remembered the old woman's voice in the alley.
# speaker: gt_kamla
# remembered
# recall: gt_album_d001
# voice: gt_delhi_arrival_kamla_009
Delhi is a pushy city. If you want something, say you want it. If you stay quiet, no one notices.
# speaker: gt_govind
# term: gt_term_bargaining
# voice: gt_delhi_cloth_shop_haggle_govind_003
I told you the price. If you want to bargain, it's your turn next.
* [Two thousand. That's all we can do. # option: haggle_hard]
    # outfit: gt_saree_blue
    # money: -2000
    # rel: spark +1
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_004
    Two thousand? Who tells a wholesaler the wholesale price? ...Two thousand five hundred.
    # speaker: narrator
    Each time you shook your head, the number went down. Two thousand three hundred. Two thousand two hundred. Govind looked up at the ceiling.
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_005
    ...Two thousand. Any lower, and I can't face Iqbal.
    # speaker: narrator
    Govind silently folded the sari and wrapped it in newspaper. The rest of the weaver's story did not come.
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: gt_delhi_cloth_shop_haggle_003
    That was a bit like Kamla just now. The price melting away right in front of us.
    # speaker: heroine
    # emotion: worried
    # voice: gt_delhi_cloth_shop_haggle_004
    I'm happy it got cheaper. ...But I wanted to hear a little more about Iqbal.
* [It's worth it. We'll pay your price. # option: pay_asking]
    # outfit: gt_saree_blue
    # money: -2800
    # rel: affection +1
    # item: gt_delhi_govind_card
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_006
    Customers who don't bargain usually hide something. What are you hiding?
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: gt_delhi_cloth_shop_haggle_005
    N-nothing! ...Probably.
    # speaker: narrator
    Govind snorted and turned over the edge of the sari. At the end of the weave, one silver thread was tied in a small knot.
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_007
    That's Iqbal's habit. He always ties the last thread like this. For thirty years, this knot tells me it's his cloth.
    # speaker: narrator
    # item_show: gt_delhi_govind_card
    Then he wrote something on the back of a business card and pressed it into your hand.
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_008
    If you go to Agra, visit Rafiq's shop. He does gold-thread embroidery. Say my name, and he'll sell to you at the price he gives me.
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_cloth_shop_haggle_006
    It was expensive, but the extra feels bigger than the sari.
    # speaker: heroine
    # emotion: serious
    # voice: gt_delhi_cloth_shop_haggle_007
    ...But it's our money. Next time, let me decide half of it, too.
* [Tell him yourself. Do you want it? # option: ask_her]
    # outfit: gt_saree_blue
    # money: -2400
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: gt_delhi_cloth_shop_haggle_008
    Huh? Me?
    # speaker: narrator
    She looked from the cloth to your face, then turned back to Govind.
    # speaker: heroine
    # emotion: serious
    # voice: gt_delhi_cloth_shop_haggle_009
    I want it. I really like this blue.
    # speaker: narrator
    On the ledger, Govind's pen stopped.
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_009
    Cloth lasts longer on someone who wants it. ...Two thousand four hundred. I'll take off something for saying you like it.
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    # voice: gt_delhi_cloth_shop_haggle_010
    I didn't even bargain, and it got cheaper...
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_cloth_shop_haggle_011
    I'm glad I said it. ...Thank you for letting me say it.
// デリーのフィナーレで、揚げ菓子屋から「ジャレビー百グラムで三回値切った」と聞いた後だけ。
* [Your best price? ... Your real best? ... One more time? # option: kamla_way]
    # requires: battle gt_delhi_finale_battle
    # outfit: gt_saree_blue
    # money: -1900
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_010
    Two thousand four hundred.
    # speaker: narrator
    When you asked again, it was two thousand two hundred. The third time, Govind laughed out loud for the first time.
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_011
    Only the old woman in Old Delhi asks three times. Who taught you?
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_delhi_cloth_shop_haggle_012
    The person who bargained three times for a hundred grams of jalebi.
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_012
    ...One thousand nine hundred. Take it. It's like there are three old women now. I'm tired.
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_cloth_shop_haggle_013
    Heh. I bet Kamla is doing just this in Jaipur, too.
* [Let us think about it. # option: think_later]
    # later
    # speaker: gt_govind
    # voice: gt_delhi_cloth_shop_haggle_govind_013
    Cloth doesn't run away. Neither do I. ...Forty years, I haven't moved from here.
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_cloth_shop_haggle_014
    Heh. Then we'll come again.
    -> END
-
# speaker: narrator
When you took the package, it was lighter than you expected. It was the weight of one piece of cloth.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_cloth_shop_haggle_015
How do you wear a sari? ...Before I wear it, I have to learn from someone.
-> END
