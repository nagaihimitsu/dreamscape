INCLUDE modules.ink
-> DONE

// ジャイガル城のデート（噛み合いの選択は2回）。
// 宝の地図と、祖父が1976年の宝探しで水を運んだという話は、人物の作り話。砦の事実と分けて書く。
// 地図の値段は手伝いの knot のミニゲーム（raju_haggle）で決める（買わなくても話は進む）。二人分のチャイは頭の # on_done: で払う。

::: destination jaipur_jaigarh_fort
name: Jaigarh Fort
description: A fort in the hills of Jaipur.
background: gt_bg_jaipur_jaigarh_fort
:::

::: date gt_jaipur_date_jaigarh_fort
kind: normal
title: The Last X
description: You follow a boy's hand-drawn treasure map. The cannon, the water tank, and then the last X.
clear_title: The Taste of Treasure
clear_description: You followed a boy's hand-drawn treasure map, and the last X was his grandfather's tea stall. No treasure came out, but sweet, strong chai did.
min_romance_stage: 1
destination: jaipur_jaigarh_fort
reward_only_once: true
background: gt_bg_jaipur_jaigarh_fort
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_jaipur_date_jaigarh_fort_memory
title: The Last X
description: Strong, sweet chai at the last X on the treasure map. The treasure that can't be found.
:::

// 【3】
=== gt_jaipur_date_jaigarh_fort ===
# scene: date
# title: The Last X
# when: count jaipur_stories >= 1
# hint: After finishing one sight in Jaipur
# on_done: money -20
# background: gt_bg_jaipur_jaigarh_fort
# speaker: narrator
Jaigarh Fort stood on the ridge right above Amber Fort.
# speaker: narrator
It was built to protect Amber, and its walls ran along the mountain ridge as far as you could see.
# photo: gt_album_j049 # photo_caption: A Treasure Map With Red X Marks # photo_with: gt_raju
Right after the gate, a boy of about ten blocked your way. In his hand was a torn sheet from a notebook.
# speaker: narrator
On the pencil map, a big red X had been drawn with a pen.
# speaker: gt_raju
# unnamed
# voice: gt_jaipur_date_jaigarh_fort_raju_001
Want to buy a treasure map? The king's treasure is hidden in this fort. It's true. Long ago, the government dug for months to find it!
# speaker: gt_raju
# cutin: name
# voice: gt_jaipur_date_jaigarh_fort_raju_002
I'm Raju. I drew this whole map myself.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_jaipur_date_jaigarh_fort_001
# photo: gt_album_j050 # photo_caption: When You Stare, I Give In # photo_with: gt_raju
A treasure map! Hey, I think I really want this. When I was a kid, I used to draw things like this myself.
-> gt_jaipur_jaigarh_fort_map ->
# speaker: narrator
# term: gt_term_jaivana
The first mark was a huge cannon.
# speaker: narrator
Under a roof, a barrel on wheels lay stretched out. Jaivana.
# speaker: narrator
It was made in this fort, and at that time it was said to be the biggest cannon on wheels in the world.
# speaker: gt_raju
# voice: gt_jaipur_date_jaigarh_fort_raju_003
# photo: gt_album_j052 # photo_caption: The World's Biggest Cannon on Wheels # photo_with: gt_raju
A cannon that guards the treasure. They fired it once, and the ball flew thirty-five kilometers. Where it landed, it became a pond!
# speaker: narrator
It is said that it was fired only once as a test. There is a story that it flew thirty-five kilometers, but no one knows how much of it is true.
* [Listen to Raju's story to the end # option: hear_him_out]
    # profile: attentive
    # memory: gt_jaipur_date_jaigarh_fort_memory
    { romance_result == "negative":
        # speaker: narrator
        Raju's story went on and on, from the pond to the fish, and from the fish to the king's fishing.
        # speaker: narrator
        She quietly swallowed a yawn.
    - else:
        # speaker: narrator
        Raju seemed happy to have someone listening. He spread both arms wide to show the size of the pond.
        # speaker: heroine
        # emotion: teasing
        # voice: gt_jaipur_date_jaigarh_fort_002
        I can't tell where the truth ends and the treasure map begins. But that's the fun of it.
    }
* [Tilt your head and say, “Is thirty-five kilometers really true?” # option: doubt_the_story]
    # profile: honest
    # memory: gt_jaipur_date_jaigarh_fort_memory
    { romance_result == "negative":
        # speaker: gt_raju
        # voice: gt_jaipur_date_jaigarh_fort_raju_004
        ...It's true!
        # speaker: narrator
        When Raju pouted, she tugged your sleeve.
        # speaker: heroine
        # voice: gt_jaipur_date_jaigarh_fort_003
        We promised not to say that during a treasure hunt.
    - else:
        # speaker: gt_raju
        # voice: gt_jaipur_date_jaigarh_fort_raju_005
        The pond part, I made it a bit bigger. But the cannon is real.
        # speaker: heroine
        # emotion: teasing
        # voice: gt_jaipur_date_jaigarh_fort_004
        An honest guide. He even tells us himself the part he made bigger.
    }
* [Join in and say, “Let's go see the pond where it landed.” # option: play_along]
    # profile: playful
    # memory: gt_jaipur_date_jaigarh_fort_memory
    { romance_result == "negative":
        # speaker: gt_raju
        # voice: gt_jaipur_date_jaigarh_fort_raju_006
        Eh, that's... too far today. Can't.
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_jaipur_date_jaigarh_fort_005
        Don't trouble the guide.
    - else:
        # speaker: gt_raju
        # voice: gt_jaipur_date_jaigarh_fort_raju_007
        That's the next map. Extra charge.
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_jaipur_date_jaigarh_fort_006
        Hehe, good at business! The rest is in the next map, he says.
    }
-
# speaker: narrator
The second mark was a big underground water tank with a stone lid.
# speaker: gt_raju
# voice: gt_jaipur_date_jaigarh_fort_raju_008
The treasure is at the bottom of this water. ...Everyone said so. That's why, long ago, the government really dug here.
# speaker: narrator
In 1976, a large treasure hunt was really carried out in this fort. There is no record that any treasure was found.
{ cond("flag gt_jaipur_raju_guided"):
    # speaker: gt_raju
    # voice: gt_jaipur_date_jaigarh_fort_raju_009
    The third mark is a secret passage to Amber. But we don't have time today, so I'll skip it. ...The last mark is the most important.
- else:
    # speaker: narrator
    The third mark on the map pointed to a passage going down to Amber.
    # speaker: narrator
    It is said that the fort and Amber Fort are connected by an underground passage.
    # speaker: narrator
    Today, you only peeked at the entrance.
}
# speaker: narrator
# term: gt_term_chaiwala
The last X was right outside the gate. On an old wooden stand, a pot was steaming.
# speaker: narrator
At a small tea stall, an old man with a white beard was boiling chai.
# speaker: gt_raju
# voice: gt_jaipur_date_jaigarh_fort_raju_010
# local_word: gt_jaipur_word_nana
The treasure is here. My nana... my grandpa's chai. It's the best in Jaipur. It's true!
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: gt_jaipur_date_jaigarh_fort_007
# photo: gt_album_j053 # photo_caption: The Last Mark Is a Tea Stall # photo_with: gt_raju
We got tricked! Hehe, the last mark was a tea stall!
# speaker: narrator
The old man lightly tapped his grandson's head and set out two clay cups.
# speaker: gt_jaipur_jaigarh_old_man
# voice: gt_jaipur_date_jaigarh_fort_jaipur_jaigarh_old_man_001
When I was a boy, I carried water to the soldiers digging in that treasure hunt.
# speaker: narrator
That's what he said, at least.
# speaker: gt_jaipur_jaigarh_old_man
# photo: gt_album_j054 # photo_caption: Chai That Tastes Like Treasure
# voice: gt_jaipur_date_jaigarh_fort_jaipur_jaigarh_old_man_006
They dug for months. What came out was bats and one old shoe.
# speaker: gt_jaipur_jaigarh_old_man
# voice: gt_jaipur_date_jaigarh_fort_jaipur_jaigarh_old_man_007
...But that year, this fort was the most famous in the country.
* [“It really tastes like treasure.” # option: treasure_taste]
    # profile: playful
    { romance_result == "negative":
        # speaker: gt_jaipur_jaigarh_old_man
        # voice: gt_jaipur_date_jaigarh_fort_jaipur_jaigarh_old_man_003
        The taste of treasure is sweeter. Maybe we needed more sugar.
        # speaker: narrator
        The old man really tried to add more sugar, so she stopped him in a hurry.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_jaigarh_fort_008
        It's sweet. Strong. It's true. It tastes like treasure.
    }
* [Order one for Raju too # option: chai_for_raju]
    # profile: attentive
    # money: -10
    { romance_result == "negative":
        # speaker: gt_raju
        # voice: gt_jaipur_date_jaigarh_fort_raju_011
        I don't drink on the job. ...But I'll take it.
        # speaker: narrator
        # leave: gt_raju
        Raju drank it in three seconds and ran toward the gate to look for the next customer.
    - else:
        # speaker: gt_raju
        # voice: gt_jaipur_date_jaigarh_fort_raju_012
        Yes! ...You're the first customer who adds chai to the guide fee.
    }
* [Ask, “Please tell me more about those days.” # option: more_stories]
    # profile: honest
    { romance_result == "negative":
        # speaker: gt_jaipur_jaigarh_old_man
        # voice: gt_jaipur_date_jaigarh_fort_jaipur_jaigarh_old_man_004
        One story for each cup of chai.
        # speaker: narrator
        After that, the old man did not stop stirring the pot.
    - else:
        # speaker: gt_jaipur_jaigarh_old_man
        # voice: gt_jaipur_date_jaigarh_fort_jaipur_jaigarh_old_man_005
        People who want to hear stories are people who find treasure. ...I only tell my old stories to such people.
        # speaker: heroine
        # emotion: teasing
        # voice: gt_jaipur_date_jaigarh_fort_009
        People who find treasure, he says. Then maybe we have a little hope today.
    }
-
# speaker: narrator
# photo: gt_album_j055 # photo_caption: Amber Fort Like a Model
With the cups of chai in your hands, you stood at the edge of the wall. Below, Amber Fort and the lake in front of it looked as small as a model.
{ cond("done gt_jaipur_main_amber_fort_battle"):
    # speaker: narrator
    The gate was in the painting you bought from the painter Saleem in Amber's courtyard, too.
    # speaker: heroine
    # voice: gt_jaipur_date_jaigarh_fort_010
    Oh, that gate. The gate Saleem painted. From above, it's much smaller than in the painting.
}
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_date_jaigarh_fort_011
Treasure is better when it's never found. Then you can keep searching. So much that after fifty years, a boy is still drawing maps and selling them.
-> END

// 【3】手伝いの knot：宝の地図の値段（ミニゲーム raju_haggle。噛み合いでない選択）。ラージューとのにらめっこ。言い値は₹50。
// ラージューは胸を張る時と目が泳ぐ時をくり返し、目が泳いだ時の「じっと見る」2回ごとに₹40、₹30と下がる
// （時間では下がらない）。₹40では背を向けて振り返るふりもし、振り返った所を見ると、すぐ₹30。胸を張っている時と
// ₹30で見ると跳ね返され、3回跳ね返されるとへそを曲げて売らない。12秒何もしなくても買わずに終わる。決めた値段を払う。
// ₹30で決めると、しぶしぶ安い方の地図。断るか、決めずに終わると、ラージューが地図なしで案内してくれる。払えない値段は、
// ゲームが次に安い値段へ下げる（どれも払えなければ断るだけ）。
// 関係値は前の選択肢のまま（言い値は affection、いちばん安くは spark、₹40と断るは無し）。値切り方は腕前でなく態度
// （どこまで粘るか）。
=== gt_jaipur_jaigarh_fort_map ===
# speaker: gt_raju
# minigame: raju_haggle auto fair_map bg gt_bg_jaipur_jaigarh_fort art.raju_glad gt_mg_raju_boast art.raju_unsure gt_mg_raju_wobble art.raju_back gt_mg_raju_back art.raju_peek gt_mg_raju_peek
# voice: gt_jaipur_jaigarh_fort_map_raju_001
Fifty rupees. ...But when you stare at me, I give in a little at a time.
* [Map price: bought it at his price of ₹50 # option: buy_map]
    # money: -50
    # rel: affection +1
    # speaker: gt_raju
    # voice: gt_jaipur_jaigarh_fort_map_raju_002
    Thank you. ...Even if we find the treasure, I won't split it.
* [Map price: agreed on ₹40 # option: fair_map]
    # money: -40
    # speaker: gt_raju
    # voice: gt_jaipur_jaigarh_fort_map_raju_003
    Forty. ...Yes, deal. My grandpa says customers who bargain just a little read the map all the way to the end.
    # speaker: narrator
    Raju smoothed the wrinkles of the map with his palm, then held it out with both hands.
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    # voice: gt_jaipur_jaigarh_fort_map_002
    # photo: gt_album_j051 # photo_caption: The Map Changed With the Price # photo_with: gt_raju
    A real treasure map. ...Hey, where's the first mark?
* [Map price: bargained down to ₹30 # option: haggle_map]
    # money: -30
    # rel: spark +1
    # speaker: gt_raju
    # voice: gt_jaipur_jaigarh_fort_map_raju_004
    People who bargain over the price of treasure won't find treasure. ...But okay. The cheaper map, then.
    # speaker: narrator
    Raju took another sheet out of his pocket. Its X marks were a little smaller than before.
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_jaipur_jaigarh_fort_map_001
    # photo: gt_album_j051 # photo_caption: The Map Changed With the Price # photo_with: gt_raju
    Hehe, the map changed with the price!
// decline_map は「やめておく」、3回跳ね返されてへそを曲げた（「もういい！　地図は売らない！」）、12秒何もしなかった、のどれでも来る
// （どれかは物語に渡らない）。最初の一言は、すねたときにも、断られたときにも合う形にする。
* [Map price: did not buy # option: decline_map]
    # set: gt_jaipur_raju_guided
    # speaker: gt_raju
    # voice: gt_jaipur_jaigarh_fort_map_raju_005
    ...Hmph. My map is great, you know.
    # speaker: gt_raju
    # voice: gt_jaipur_jaigarh_fort_map_raju_006
    Then you can follow me as an apprentice. I won't show you the map, though.
    # speaker: narrator
    Raju held the map to his chest and started walking ahead. You would go around the marks on the map, one by one.
- ->->
