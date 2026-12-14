INCLUDE modules.ink
-> DONE

// スフォルツェスコ城の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、通常戦と出会いの場面（バトルの後の「弦を一本、余らせて」）。

::: observation milano_castello_sforzesco
name: Sforza Castle
description: In the castle courtyard, a father is protecting his own nose.
image_asset: mi_milano_castello_courtyard_photo
clues: mi_milano_castello_bona_tower mi_milano_castello_public_courtyard mi_milano_castello_sala_asse mi_milano_castello_court_reception mi_milano_castello_pieta_hospital mi_milano_castello_pieta_rework
:::

::: clue mi_milano_castello_bona_tower
observation: milano_castello_sforzesco
kind: hotspot
title: A tall tower in the courtyard
description: In the courtyard photo, a tall tower rises from the brick walls. This is the Tower of Bona of Savoy. Do not judge the castle's history only by its defensive look; think also about its role as a home for the court and, later, as a museum.
:::

::: clue mi_milano_castello_public_courtyard
observation: milano_castello_sforzesco
kind: hotspot
title: People walking inside the walls
description: In the courtyard in the photo, people come and go between the gates and signs. The old castle is now also a place with museums and cultural spaces. Even if the building's outer shape remains, the reasons people visit and the way it is used have changed.
:::

::: clue mi_milano_castello_sala_asse
observation: milano_castello_sforzesco
kind: document
title: Tree shade spreading from the walls to the ceiling
description: In the Sala delle Asse, a decoration by Leonardo, like an arbor of branches and knotted cords, spreads from the walls to the ceiling. No real trees were planted; it is a painted space. This room is not in the courtyard photo, so you check it on a card based on official sources.
:::

::: clue mi_milano_castello_court_reception
observation: milano_castello_sforzesco
kind: document
title: A painting for welcoming guests
description: The Sala delle Asse was where the Sforza family welcomed guests and ambassadors. Leonardo, invited by Ludovico, decorated this room, and people met each other here. If you look at what the room was used for, not only what is painted, you can see the link between the court and art.
:::

::: clue mi_milano_castello_pieta_hospital
observation: milano_castello_sforzesco
kind: document
title: Source: What the Pietà room used to be
description: According to the castle museum, the room where the Rondanini Pietà is shown was once the Spanish Hospital, and sick soldiers were also cared for there. It is not in the courtyard photo.
:::

::: clue mi_milano_castello_pieta_rework
observation: milano_castello_sforzesco
kind: document
title: Source: A statue he kept changing
description: According to the castle museum, Michelangelo reworked this statue again and again for about the last ten years of his life. In today's display, you can walk around the statue and see it from many sides.
:::

::: person mi_milano_davide
name: Davide
title: A Father Who Wants His Face Back
description: He really likes the clay version of himself that his daughter made. His daughter is bored and wants to make the next face.
:::

// 観光案内。
=== mi_milano_castello_sforzesco_guide ===
# background: mi_milano_castello
# speaker: narrator
In the courtyard of Sforza Castle, a little girl was staring at the side of her father's face. Her father was trying not to sneeze.
# speaker: heroine
Is he a model for a picture?
# speaker: narrator
The girl opened her hand. Inside was a clay head about the size of a thumb.
# speaker: narrator
The father sneezed. The girl jumped, her fingers squeezed, and the clay nose got squashed.
# speaker: player
So who says sorry for that one?
# speaker: heroine
# emotion: happy
If it were me, I'd want the sneezing face.
->->

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== mi_milano_castello_01 ===
# scene
# title: Before the Nose Is Gone
# on_done: count milano_stories
# person: mi_milano_davide
# observe: milano_castello_sforzesco
-> mi_milano_castello_sforzesco_guide ->
-> observe ->
# background: mi_milano_castello
# speaker: mi_milano_davide
# introduce: mi_milano_davide
# reaction: heroine,smile
Can we fix just the nose? Just the nose. That one looked exactly like my dad.
# speaker: narrator
The girl pushed her thumb into the clay head with the squashed nose and made one more hole.
# speaker: mi_milano_castello_daughter
Then it's Grandpa's piggy bank.
# speaker: heroine
# emotion: happy
How much can it save?
# speaker: narrator
The girl looked at the tips of her fingers.
# speaker: mi_milano_castello_daughter
Sand, maybe.
# speaker: mi_milano_davide
One photo would have been enough. Please wait before you make a new face.
# speaker: narrator
To go into the castle museum, the clay went into a small box. Only the father kept looking at the closed lid.

::: quiz mi_milano_castello_q1
difficulty: easy
question: The Rondanini Pietà is in this room now. Who needed this room in the past?
answer: Musicians who were waiting to play for the court.
answer: Soldiers who needed help because they were sick or hurt.
answer: Artists who were learning to cut stone.
correct: 2
hint: Think about what the room was used for before it became a museum room.
right: The museum room today was once the Spanish Hospital. Sick soldiers also stayed here to get better.
wrong: The people who used this room in the past were not musicians or sculpture students. The museum room today was once the Spanish Hospital. Sick soldiers also stayed here to get better.
:::

# background: mi_milano_castello
{ quiz_correct:
# speaker: mi_milano_davide
Who used to lie here before? It changes how the room looks.
- else:
# speaker: mi_milano_davide
When I hear “castle,” I think of important people. But the people lying here were sick soldiers.
}
# speaker: narrator
The girl looked up at the ceiling of the room that used to be a hospital, then at the stone statue in the middle of the room.
# speaker: mi_milano_castello_daughter
If you're lying down, you see the ceiling best.
# speaker: mi_milano_davide
When my dad was in the hospital, he only talked about the spots on the ceiling. Every time, I told him the weather outside.
# speaker: heroine
Did you ever ask him what shapes the spots were?
# speaker: mi_milano_davide
...I should have asked.

::: quiz mi_milano_castello_q2
difficulty: medium
question: What was special about how Michelangelo worked on his last Pietà?
answer: He changed it again and again for years.
answer: He copied a finished model and did not change anything.
answer: He cut a new figure for each bed in the hospital.
correct: 1
hint: What kind of time came before its final shape?
right: The castle's museum explains that he changed this sculpture again and again for about ten years, late in his life.
wrong: It is not an exact copy of a finished model, and not a set of figures, one for each sickbed. The castle's museum explains that he changed this sculpture again and again for about ten years, late in his life.
:::

# background: mi_milano_castello
{ quiz_correct:
# speaker: mi_milano_davide
So the time spent remaking it is in its shape now, too.
- else:
# speaker: mi_milano_davide
That shape didn't come from one cut. Even Michelangelo kept changing it until late in his life.
}
# speaker: narrator
The girl walked around the statue one step at a time. Her father didn't move. He seemed to like the shape from where he stood.
# speaker: heroine
I like the side of the face from here. How does it look from there?
# speaker: mi_milano_davide
If I move from here, I feel like I'll forget the shape I liked.

::: quiz mi_milano_castello_q3
difficulty: easy
question: In the room today, what can a visitor do with the Pietà?
answer: Hold a piece of the stone it was cut from.
answer: Watch the statue go around above the beds.
answer: Look at the statue from every side.
correct: 3
hint: Look at where the visitor stands, not at tricks in the stand.
right: In the room today, you can walk around the statue and see it from many sides. One photo from the front doesn't show all of it.
wrong: Nothing says you can touch the original stone, or that it turns above hospital beds. In the room today, you can walk around the statue and see it from many sides. One photo from the front doesn't show all of it.
:::

# background: mi_milano_castello
{ quiz_correct:
# speaker: mi_milano_davide
One step to the side, and the same statue looks different again.
- else:
# speaker: mi_milano_davide
If I walk around, I can see the back of that statue too, huh. I thought it only faced one way.
}
# speaker: narrator
Back in the courtyard, the girl took the clay out of the small box. Davide put down the phone he was looking at, screen down.
# speaker: mi_milano_davide
I'll sit for you again. If my dad shows up in the next face, tell me.
# speaker: narrator
The girl pushed his eyebrows up with her finger.
# speaker: mi_milano_castello_daughter
Don't smile. It makes you look cute.
# speaker: mi_milano_davide
You can make that part look like me, you know.
# speaker: narrator
Each time her father smiled, the girl made the clay eyebrows look sterner. {heroine_name} quietly walked past the two of them.
-> END

// 出会いの場面「弦を一本、余らせて」（knot の名前 mi_milano_castello_pick が場面のID）。
// スフォルツェスコ城の訪問の本筋の後（# priority: +1）：城のバトルの結果を閉じた後。条件はない（城にはデートがないので「また今度」もない）。
// 青いピック（ドゥオモの「切れた三本目」でもらう）を持っていれば、ティノに渡すか、持っておく（どちらも完了）。
// 持っていなければ、聴く・尋ねる・通り過ぎる（どれも完了し、フラグ mi_milano_tino_needs_pick を立てる。後でピックをもらったら、フィナーレの前のダルセナで渡せる）。
// 城が砦から宮廷の住まいへ、今は博物館や図書館の入る場所になったことは scenes/catalog.json の出典。
=== mi_milano_castello_pick ===
# scene
# title: One String to Spare
# at: scene mi_milano_castello_01
# priority: +1
# person: mi_milano_tino
# background: mi_milano_castello
# speaker: narrator
At the edge of the castle courtyard, a boy was holding a small guitar. He kept rewrapping the bandage on his thumb and playing the same chord.
# speaker: mi_milano_tino
# cutin: name
Here, the sound hits the wall and comes back. At home, my neighbor hits back on the wall.
# speaker: heroine
Is it okay to practice inside a castle?
# speaker: mi_milano_tino
They say it was a fort first, and then a home for the court.
# speaker: mi_milano_tino
Now there's a museum and a library inside, so anyone can walk in the courtyard. Even someone like me.
# speaker: narrator
In the open case, there was only a blue triangle-shaped mark.
{ cond("item mi_milano_blue_pick held"):
    # speaker: heroine
    # item_out: mi_milano_blue_pick
    ...Nora's pick is the same shape as that mark.
    -> mi_milano_castello_pick_with_pick
- else:
    # speaker: heroine
    I wonder what used to be in that spot. ...Am I asking too much?
    -> mi_milano_castello_pick_without_pick
}

// ピックを持っているとき（渡す・一音を頼む・持っておく）。
=== mi_milano_castello_pick_with_pick ===
* [Would this pick fit your hand? # option: give]
    # give: mi_milano_blue_pick mi_milano_tino
    # speaker: narrator
    Tino took the pick and played just one string.
    # speaker: mi_milano_tino
    Whoa. With my own finger, I couldn't play this strong.
    # speaker: narrator
    A thin sound came back from the courtyard wall.
    # speaker: heroine
    I love that the first sound was just one note.
    -> END

* [Could you play one note with this? # option: ask]
    # give: mi_milano_blue_pick mi_milano_tino
    # speaker: mi_milano_tino
    One note, not a song? Then I can't get it wrong.
    # speaker: narrator
    Tino took the pick, got ready, and hit the string next to it hard. He was the most surprised of all.
    # speaker: heroine
    Let's keep that one, please. If you play it again, it'll be a different sound.
    # speaker: narrator
    The pick stayed in Tino's fingers.
    -> END

* [I'll hold on to it for now. # option: keep]
    # speaker: narrator
    She brushed a leaf off the blue mark in the case and said hello to Tino with her eyes. The pick was still with you.
    # speaker: heroine
    If we give it to him, it can wait until he says he wants it, right?
    -> END

// ピックを持っていないとき（聴く・尋ねる・通り過ぎる）。どれも、後でダルセナで渡せるようにフラグを立てる。
=== mi_milano_castello_pick_without_pick ===
* [Can I listen for a while? # option: listen]
    # set: mi_milano_tino_needs_pick
    # speaker: narrator
    The boy played the same chord three times. Only on the third time, the wall answered a little late.
    # speaker: mi_milano_tino
    Did you hear that? The castle plays one beat behind me.
    # speaker: heroine
    I heard it. ...So the wall is your partner.
    -> END

* [Did something use to sit in that case? # option: wonder]
    # set: mi_milano_tino_needs_pick
    # speaker: mi_milano_tino
    A blue pick. Someone who plays in front of the Duomo gave it to me, but I dropped it somewhere. I can play with my thumb anyway.
    # speaker: narrator
    His thumb under the bandage was a little red.
    # speaker: heroine
    ...I see. If I see it, I'll remember.
    -> END

* [Let's not interrupt him. # option: pass]
    # set: mi_milano_tino_needs_pick
    # speaker: narrator
    The two of you went around the other side of the courtyard. Behind you, one chord hit the wall and came back.
    -> END
