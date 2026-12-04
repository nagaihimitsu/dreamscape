INCLUDE modules.ink
-> DONE

// ドゥオモ（ミラノ大聖堂）の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、通常戦、道中交流（バトルの後と散歩のデートの後の「切れた三本目」）とデート。

::: landmark duomo_milano
name: Milan Cathedral (the Duomo)
description: In the square, a man making a recording puts a small cloth over his head.
image_asset: duomo_milano_photo
battle: milano_duomo_01
clues: duomo_marble_surface duomo_spire_figures duomo_marble_waterway duomo_original_and_copy duomo_buried_baptistery duomo_donor_register
:::

::: clue duomo_marble_surface
landmark: duomo_milano
kind: hotspot
title: Stone that is not just white
description: If you compare the stones on the front, even the bright parts have pale colors and lines. Official sources say the cathedral was built with Candoglia marble, which has pink lines. You cannot tell where the stone came from just by looking at the photo, but this is a clue that links the surface you see with the records of the quarry.
:::

::: clue duomo_spire_figures
landmark: duomo_milano
kind: hotspot
title: There are people on the spires, too
description: If you zoom in on the tips of the pointed shapes, you can see statues of people standing there. The roof is not just made pointed; each spire has a sculpture built into it. The photo alone cannot tell you when each statue was made, or whether it is the original or a copy.
:::

::: clue duomo_marble_waterway
landmark: duomo_milano
kind: document
title: The stone traveled over water
description: The marble was put on boats and carried from the Toce River to Lake Maggiore, then along the Ticino River and the Naviglio Grande into the city. Near the cathedral, there was also a small harbor where the stone was unloaded. The photo of the square does not show any canal, but this was the route that made such a big building possible.
:::

::: clue duomo_original_and_copy
landmark: duomo_milano
kind: document
title: Another stone takes the same place
description: The statue of Saint George on the Carelli Spire was replaced with a copy in the 1950s to protect the original, which was damaged in an air raid. The restored original is in the Duomo Museum. You cannot see this spire in the photo of the front, so it is treated as a source. The copy and the original have different jobs: one keeps the look outside, and the other keeps the artwork safe.
:::

::: clue duomo_buried_baptistery
landmark: duomo_milano
kind: document
title: Source: The baptistery under the square
description: According to the foundation that runs the cathedral, the remains of an earlier baptistery, San Giovanni alle Fonti, are under the square. It was torn down and buried to build the new cathedral. It is also the place where Ambrose baptized Augustine. It is not in the photo of the square.
:::

::: clue duomo_donor_register
landmark: duomo_milano
kind: document
title: Source: A list that keeps names
description: According to the foundation that runs the cathedral, people who give money can leave their names in a paper list and an online list if they wish. Names are not carved into stone or tiles.
:::

::: episode milano_duomo_episode
kind: episode
landmark: duomo_milano
battle: milano_duomo_01
title: An Empty Square, Plus One
description: In the square, a man making a recording puts a small cloth over his head.
clear_title: The Duomo: Clear
clear_description: With the sound of a sleeve, you set off across the square.
:::

// 観光案内。
=== duomo_milano_guide ===
# scene: guide
# background: milano_duomo
# speaker: narrator
When you came out onto Piazza del Duomo, {heroine_name} held up her phone. The whole cathedral fit nicely on the screen, all the way to the top.
# speaker: heroine
What do you think my first one was?
# speaker: player
The cathedral. Even I can guess that one.
# speaker: heroine
# emotion: teasing
Wrong. It's a recording. So when I get home, I can come back here for ten seconds.
# speaker: narrator
When she played it, there was a rustle, rustle, of cloth rubbing. She glared at her own sleeve.
# speaker: heroine
...Well, back home I'll get to hear my jacket.
# speaker: narrator
Right next to you, someone had an even bigger cloth over their head.
-> END

::: battle milano_duomo_01
title: An Empty Square, Plus One
description: In the square, a man making a recording puts a small cloth over his head.
landmark: duomo_milano
enemy_name: Livio
enemy_title: Seller of Ten-Second Sounds
enemy_description: He wants to record the sounds of the square and sell them. He has a habit of deleting even the sounds that went wrong.
quiz: milano_main_duomo_quiz
background: milano_duomo
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== milano_duomo_01 ===
# scene: battle
# background: milano_duomo
# speaker: narrator
Only a microphone on a pole stuck out from under the cloth. Its tip followed her sleeve.
# speaker: enemy
# cutin: name
# reaction: heroine,surprised,question
Sorry, but please leave this place empty for ten more seconds.
# speaker: heroine
Then you have to leave first.
# speaker: narrator
The cloth lifted. The man who came out had the pattern of the cloth pressed into his nose.
# speaker: enemy
I'm Livio. My order for a recording says, “A square in Milan, no sign of people.” The guy who ordered it has never been here.
# speaker: player
How long have you been waiting?
# speaker: enemy
Since the morning, when there were only pigeons. I took out the sound of their wings, and then my stomach started growling.
# speaker: narrator
She pointed at the entrance where visitors go underground.
# speaker: heroine
I'll go look down there too. I don't think a square is only on top.

::: quiz milano_duomo_q1
difficulty: easy
question: Why did people put the older church buildings here under the ground?
answer: To keep them safe from water in winter.
answer: To make space for the new cathedral.
answer: To make a square for a market every week.
correct: 2
hint: Think about the order: the building you see now, and the old remains you can't see.
right: The baptistery under the square was pulled down and buried to build the new cathedral.
wrong: Stopping floods and holding markets are not the reasons the site gives for pulling it down. The baptistery under the square was pulled down and buried to build the new cathedral.
:::

# background: milano_duomo
{ quiz_correct:
# speaker: heroine
Someone was here before us, even underground.
- else:
# speaker: heroine
So under this church too, there's a history of a place being cleared for it.
}
# speaker: heroine
I thought the empty space was here first. They cleared away someone's building to make room here.
# speaker: enemy
You're going all the way down? Can I record your footsteps?
# speaker: heroine
Only mine. For the person behind me, ask them.
# speaker: narrator
The two of you went down under the ground through the visitors' entrance.

::: quiz milano_duomo_q2
difficulty: medium
question: What did people do long ago in the pool under the square?
answer: People were baptised there.
answer: Visitors washed their clothes.
answer: Builders checked stone for cracks.
correct: 1
hint: Don't look at the shape of the water. Look at why people came to the building.
right: San Giovanni alle Fonti is a baptistery. It is also where Ambrose baptised Augustine.
wrong: It was not a place to wash clothes or to test stone. A pool for baptism is still in the middle. San Giovanni alle Fonti is a baptistery. It is also where Ambrose baptised Augustine.
:::

# background: milano_duomo
{ quiz_correct:
# speaker: heroine
So that shape welcomed people stepping into the water.
- else:
# speaker: heroine
I thought it was a place for washing, but it was a basin for baptism. For someone, it was a day they'd never forget.
}
# speaker: narrator
When you two came back, Livio was holding the mic close to the ground. His own shoes made noise, so he was lifting one foot.
# speaker: player
Your other foot is still on the ground.
# speaker: enemy
Nobody paid me to lift both.
# speaker: heroine
Even if we can't tell whose footsteps they are, the fact that someone came here stays.

::: quiz milano_duomo_q3
difficulty: easy
question: Today, how can a person who gives money put their name in the history of the Duomo?
answer: By giving a name to a new door.
answer: By writing their name on a roof tile.
answer: By putting their name on the list of people who give money.
correct: 3
hint: What stays is not always words cut into the building.
right: If they want, people who give money can have their names put on a list, on paper and online.
wrong: Naming an entrance and signing the roof are not part of this list that the official site explains. If they want, people who give money can have their names put on a list, on paper and online.
:::

# background: milano_duomo
{ quiz_correct:
# speaker: heroine
The names in that book hold this place up, even if you can't see them in the stone.
- else:
# speaker: heroine
There's a book that keeps names, even without carving them in stone. I like that it still goes on today.
}
# speaker: narrator
When the ten seconds were almost done, a small child at the edge of the square waved, looking for someone.
# speaker: narrator
The mother the child was looking for was right behind you. She noticed first.
# speaker: heroine
Oh, over here!
# speaker: enemy
...Nine and a half seconds.
# speaker: narrator
The man pressed stop. He didn't press record again until the child reached the mother.
# speaker: enemy
I'll sell my client a night with no people. That one I'll keep for my own show. Can I use your voice from just now?
# speaker: heroine
I said that to the child, so...
# speaker: enemy
Got it. Then I'll record again, starting with my stomach.
# speaker: narrator
The red record button stayed on her phone. She could still press it at the next place.
-> END

// 道中交流「切れた三本目」（knot の名前 duomo_string が交流のID）。
// ドゥオモの場所（p_duomo）の本筋の後（# priority: +1）：ドゥオモのバトルの結果を閉じた後と、散歩のデート（milano_walk_01）の後。ドゥオモを終えた後だけ。
// 完了すると青いピックをもらう（# on_done: item blue_pick）。「場所を空ける」は「また今度」で、散歩のデートの後にまた会える。
// ピックの行き先：城でピックのないティノにもう会っていれば（flag milano_tino_needs_pick）ダルセナを教え、まだならノラは「城の中庭の子に」と言う。
// 尖塔の上に人物像が立つことは scenes/catalog.json の出典。リヴィオの話には頼らない（デートの後にも読める）。
=== duomo_string ===
# scene: encounter
# title: The Broken Third String
# at: place p_duomo
# priority: +1
# when: episode milano_duomo_episode
# person: milano_nora
# on_done: item blue_pick
# background: milano_duomo
# speaker: narrator
By the front of the cathedral, a woman holding a guitar was changing a string. Her open case was empty, and no one stopped to listen.
# speaker: milano_nora
# cutin: name
I have listeners. Up there.
# speaker: narrator
She pointed with her chin. At the top of the sharp spires stood people made of stone. On that spire, and on this one too.
# speaker: milano_nora
I'm Nora. Every day I play for them. Where else can you find listeners who never go home?
# speaker: heroine
It's true... From down here, it looks like they're all listening.
# speaker: narrator
There was a dull sound, and the third string snapped. Nora tried to open the packet of spare strings with her teeth and dropped the whole thing on the stones.
# speaker: milano_nora
If I pick it up first, the guitar falls too. Sorry, could you lend me one hand?
# speaker: heroine
I'll hold the guitar. ...It's not as light as I thought.

* [I'll hold the loose string. # option: coil]
    # speaker: narrator
    When you held down the curling string, Nora had both hands free. She put on the new string, then took two blue picks from the corner of her case.
    -> duomo_string_pick

* [Let me pick up the packet. # option: case]
    # speaker: narrator
    When you picked up the packet, two blue picks fell out.
    # speaker: narrator
    You picked up the picks too, and gave the whole bag to Nora.
    # speaker: narrator
    Nora took a new string from the bag, put it on, and played it once.
    # speaker: narrator
    Then she pushed one of the two picks back to you.
    -> duomo_string_pick

* [I'll give you some room. # option: leave]
    # later
    # speaker: narrator
    When {heroine_name} gave the guitar back, Nora laid it in its case and finally had both hands free.
    # speaker: milano_nora
    The space helps too. Come back while I'm playing.
    # speaker: heroine
    Next time we pass here, let's listen and see if the string is back.
    -> END

=== duomo_string_pick ===
# speaker: milano_nora
# item_show: blue_pick
Take one. Some days, a spare is what someone really needs.
{ cond("flag milano_tino_needs_pick"):
    # speaker: heroine
    Oh... In the castle courtyard, there was a kid playing with his thumb. His case had a mark the same shape as this.
    # speaker: milano_nora
    That's Tino. He often plays on the bank of the Darsena too. If you see him, give it to him. You don't have to say it's from me.
- else:
    # speaker: milano_nora
    If you see a kid playing a small guitar in the castle courtyard, give it to him. If not, it's yours.
    # speaker: heroine
    Let's decide if we give it when we meet him.
}
# speaker: narrator
The new string rang out. Today again, not one of the listeners on the spires went home.
-> END

::: destination milano_duomo_square_walk
name: A walk in Piazza del Duomo
description: Look up at the cathedral's spires and walk around the square.
background: milano_walk_landmark
:::

::: date milano_walk_01
kind: normal
title: A Photo to Find Me In
description: In Piazza del Duomo, she steps into the corner of a tourist photo on her own.
min_romance_stage: 1
min_affection: 0
when: episodes milano >= 1
reward_only_once: true
background: milano_walk_landmark
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
destination: milano_duomo_square_walk
:::

::: memory sound_memory_walk_01
title: A Photo to Find Me In
description: She crossed the square and stepped into the photo on her own.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_walk_01 ===
# scene: date
# title: A Photo to Find Me In
# background: milano_walk_landmark
# speaker: narrator
In Piazza del Duomo, she held out her camera. She didn't plan to pose. It seemed she wanted to mix into the crowd in the square.
# speaker: heroine
Take a picture of the cathedral. With me small, so you have to look for me later.
They say there are remains of old places of worship under our feet. Will those be in the picture too?
# speaker: player
You don't want to be the star of the photo?
# speaker: heroine
I'm always the one taking pictures. I want at least one that proves I was really here.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She didn't take both hands off the camera until she gave you the strap.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
When she gave you the camera, she stood on her toes and peeked at you through the viewfinder.
}

* [“I'd know you by your sleeve.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        This is about me being here, so don't stop at my sleeve.
    - else:
        # speaker: heroine
        # emotion: teasing
        Then I won't wave. I'll make it a little harder.
    }
    -> join_1

* [“How far do you want to walk?” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        If you know the area, it's too easy to find me. Where I go is a secret.
    - else:
        # speaker: heroine
        To that line there. Since the old square is still underground, I want you to get my feet walking on the stones too.
    }
    -> join_1

* [“Leave just one shot to me.” # option: first_bold]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        Just one makes me nervous. Can you take a few?
    - else:
        # speaker: heroine
        Okay. Just one. Even if it's weird, we'll look at it together later.
    }
    -> join_1

= join_1
# speaker: narrator
After she disappeared into the crowd in the square, you took the photo with the whole cathedral in it.
# speaker: narrator
When you zoomed in, she was there between people's shoulders. She wasn't looking up at the cathedral. She was facing you and smiling.
# speaker: heroine
Oops. I looked at the camera, so it's just a normal souvenir photo.

* [Ask why she looked this way. # option: second_honest]
    # profile: honest
    # memory: sound_memory_walk_01
    { romance_result == "negative":
        # speaker: heroine
        Did I look like I had a reason? Maybe it just happened.
    - else:
        # speaker: heroine
        I wanted to know if you were really looking for me. ...You were.
    }
    -> join_2

* [“Next time, switch and find me.” # option: second_playful]
    # profile: playful
    # memory: sound_memory_walk_01
    { romance_result == "negative":
        # speaker: heroine
        Today I want a break from being the one with the camera. Just a little longer.
    - else:
        # speaker: heroine
        I'll find you. I already know your habit of stopping to let people pass.
    }
    -> join_2

* [“Can I send you this one?” # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_walk_01
    { romance_result == "negative":
        # speaker: heroine
        Let's look at it together first. Let me think about sending it.
    - else:
        # speaker: heroine
        Yes. Full size. I want to take the looking-for-me part home too.
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
Your shoulders touched as you looked at the small screen together.
}
# speaker: narrator
You two zoomed back out. The tiny her got lost in the crowd again. But this time, you found her right away.
-> END
