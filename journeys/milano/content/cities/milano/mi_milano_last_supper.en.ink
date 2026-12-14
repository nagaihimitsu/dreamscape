INCLUDE modules.ink
-> DONE

// 『最後の晩餐』（旧食堂）の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、通常戦と、出会いの場面。

::: observation milano_last_supper
name: The Last Supper
description: In the old refectory, a brother won't speak, and his sister stands up when she sees his hand.
image_asset: mi_milano_last_supper_photo
clues: mi_milano_last_supper_perspective mi_milano_last_supper_apostle_groups mi_milano_last_supper_light mi_milano_last_supper_doorway mi_milano_last_supper_technique_card mi_milano_last_supper_real_windows mi_milano_last_supper_matthew
:::

::: clue mi_milano_last_supper_perspective
observation: milano_last_supper
kind: hotspot
title: Follow the ceiling lines
description: Follow the depth lines of the ceiling toward the center. The vanishing point of the perspective is near Christ's own right temple. The room in the painting also pulls your eyes to his head.
:::

::: clue mi_milano_last_supper_apostle_groups
observation: milano_last_supper
kind: hotspot
title: A stir in groups of three
description: Three at the far left, and three more next to them. The twelve apostles are split into four groups of three, and they answer each other with gestures. Christ in the center sits apart from the people on both sides. Compare the busy people around him with the quiet center.
:::

::: clue mi_milano_last_supper_light
observation: milano_last_supper
kind: hotspot
title: Instead of a halo
description: There is no clear ring behind Christ's head. There is only the central window and the bright sky. In the museum's guide, this natural light is read as taking the place of the usual halo.
:::

::: clue mi_milano_last_supper_doorway
observation: milano_last_supper
kind: hotspot
title: The gap left under the table
description: At the bottom center, the painting stops in an arch shape. This is where a doorway to the kitchen was made bigger in the 17th century, and Christ's feet were lost there. Not all the damage to the painting happened for the same reason.
:::

::: clue mi_milano_last_supper_technique_card
observation: milano_last_supper
kind: document
title: Source: Choosing to paint slowly
description: A story about the painting method that you cannot tell from the image alone. Painting on a dry surface lets the artist take time and fix small details. But the paint did not become part of wet plaster, so it was easily damaged. The conditions in the room also played a part in the damage. Today, protecting the painting also includes controlling the air.
:::

::: clue mi_milano_last_supper_real_windows
observation: milano_last_supper
kind: document
title: Source: The light in the painting comes from the room's windows
description: The museum's guide says the light in the painting was painted to match the light from the real windows on the left side of the old refectory. Because of this, the table in the painting looks like part of the room. In the photo it is hard to check which way the windows and the painting face, so it is shown as a source.
:::

::: clue mi_milano_last_supper_matthew
observation: milano_last_supper
kind: document
title: Source: Arms and face, toward different people
description: In the museum's guide, Matthew reaches his arms toward Christ, but turns his face to the apostles next to him. This is read as him trying to make them notice the words they just heard. This is the museum's reading, not an intention the artist wrote down.
:::

// 観光案内。
=== mi_milano_last_supper_guide ===
# background: mi_milano_refectory
# speaker: narrator
The moment you walked into the old refectory, just following the width of the painting made your head turn. {heroine_name} started to take out her phone, then put it back at the bottom of her bag.
# speaker: heroine
I'll record it later today. What I almost said in here.
# speaker: narrator
The man next to you opened his hand a little. The woman with him moved her eyes from his hand to her own wrist.
# speaker: player
A sign you know?
# speaker: heroine
No. But if he needs something...
# speaker: narrator
Before she could speak to him, the woman shook her head.
->->

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== mi_milano_last_supper_01 ===
# scene
# title: Talking with Five Fingers
# on_done: count milano_stories
# person: mi_milano_ida
# observe: milano_last_supper
-> mi_milano_last_supper_guide ->
-> observe ->
# background: mi_milano_refectory
# speaker: heroine
Would you like some water?
# speaker: narrator
The man raised one hand. When she stepped a little closer, the woman with him stepped between them.
# speaker: mi_milano_ida
# introduce: mi_milano_ida
# reaction: heroine,surprised
My brother promised to rest his voice. He has a small show this evening. If you ask him something, he'll talk for sure.
# speaker: narrator
Her brother nodded, his lips pressed together.
# speaker: heroine
I thought that hand meant “help me”...
# speaker: mi_milano_ida
# reaction: heroine,shy
That's his “five more minutes” hand, for me. When we were kids, he made the same hand when he wouldn't get out of the bath.

::: quiz mi_milano_last_supper_q1
difficulty: easy
question: Why does the room in the painting seem to have the same light as the friars' room?
answer: The painted lamps look the same as the lamps on the table.
answer: Real daylight comes through the wall and the people in the painting.
answer: The light in the painting goes the same way as the light from the real windows.
correct: 3
hint: Think about which side the bright parts are on.
right: The main light in the painting matches the light from the windows on the left side of the old refectory. So the table in the painting and the real room look like one space.
wrong: The main light is not a lamp on the table, and it's not a trick that lets light through the people. The main light in the painting matches the light from the windows on the left side of the old refectory. So the table in the painting and the real room look like one space.
:::

# background: mi_milano_refectory
{ quiz_correct:
# speaker: heroine
It's like the painted light reaches all the way to this wall.
- else:
# speaker: heroine
I was looking for a lamp. So the light in the painting matches the windows in this room.
}
# speaker: narrator
His sister took off her watch and put it in his hand. He didn't look at the time. He held the watch and looked at the painting.
# speaker: heroine
Like that, he won't know what time to leave.
# speaker: player
Maybe that's not what she wants him to look at.
# speaker: narrator
She almost stepped in to help, then looked at the hands of the people in the painting.

::: quiz mi_milano_last_supper_q2
difficulty: medium
question: Matthew puts his hands out toward Jesus, but he looks the other way. What does this show?
answer: He is asking the others, 'Did you hear what Jesus said?'
answer: He is calling a servant to take the plates away.
answer: He is turning to see who came into the room.
correct: 1
hint: Look separately at where each face turns and where each arm points.
right: The museum explains that Matthew is asking the apostles next to him to notice the words they just heard. His arms and his face connect him to different people.
wrong: The museum does not say he is asking for food to be served, or turning to someone who came in. The museum explains that Matthew is asking the apostles next to him to notice the words they just heard. His arms and his face connect him to different people.
:::

# background: mi_milano_refectory
{ quiz_correct:
# speaker: heroine
So you need both: where the face turns, and where the arms point.
- else:
# speaker: heroine
I only looked at the hands, so I got it wrong. Matthew wanted the people next to him to notice those words too.
}
# speaker: heroine
Even the same hand means something different, depending on who it's for.
# speaker: mi_milano_ida
Our five minutes are usually seven. You can't tell that from the painting.
# speaker: narrator
Her brother's shoulders went up once. He laughed without a sound and gave the watch back to his sister.

::: quiz mi_milano_last_supper_q3
difficulty: easy
question: Leonardo painted on dry plaster. What did this let him do?
answer: He could move the wall after he painted it.
answer: He could work slowly and change his work.
answer: He could paint the picture with no light.
correct: 2
hint: Think about time, for the person who makes the painting.
right: Painting on a dry wall let him take his time and make changes. Each slow, careful brushstroke also had a reason in the method.
wrong: He did not choose it to move the wall or to paint without light. Painting on a dry wall let him take his time and make changes. Each slow, careful brushstroke also had a reason in the method.
:::

# background: mi_milano_refectory
{ quiz_correct:
# speaker: heroine
So he chose a way that gave him time to change things while he painted.
- else:
# speaker: heroine
He chose a dry wall so he could take his time and make changes. The viewers weren't the only ones who stopped in front of the painting.
}
# speaker: narrator
Outside, she started recording. She stopped after three seconds.
# speaker: heroine
Back there, I tried to turn his quiet time into a nice story to take home. What should I say?
# speaker: player
Maybe three seconds is fine as it is.
# speaker: narrator
The brother and sister turned the far corner. Just as they went around it, the brother raised his hand. This time, you both waved back without deciding what it meant.
-> END

// 出会いの場面「広場の無声映画」（knot の名前 mi_milano_supper_pantomime が場面のID）。
// 『最後の晩餐』の訪問の本筋の後（# priority: +1）：バトルの結果を閉じた後（この場所にデートはないので、いつもバトルの直後）。条件はない。どの選択肢でも完了する。
// バトルの最後に角を曲がった兄妹に、その先でまた会う。声を休める兄が、身振りで夕食を頼む。
// 絵の人物が手と顔の向きで反応を伝えることは scenes/catalog.json の出典（館の解説）。
=== mi_milano_supper_pantomime ===
# scene
# title: A Silent Movie in the Square
# at: scene mi_milano_last_supper_01
# priority: +1
# person: mi_milano_ida
# person: mi_milano_last_supper_brother
# background: mi_milano_refectory
# speaker: narrator
Around the corner in front of the church, there they were again. Still resting his voice, the brother stood frozen with his arms spread wide.
# speaker: mi_milano_ida
That means “a big fish.” ...No? He said he'd order today's dinner with his hands.
# speaker: heroine
The people in the painting answered with their hands and faces too, not their voices.
# speaker: mi_milano_ida
Well, those people have kept the same hands for centuries, and everyone still gets it.
# speaker: narrator
Her brother shook his head and drew a square with his fingers.

* [May I try a gesture? # option: act]
    # speaker: narrator
    You held up one finger and turned it around and around. He answered by acting out rolling pasta on a fork.
    # speaker: heroine
    It worked. When it's about food, everyone's an actor.
    -> END

* [What do you actually want for dinner? # option: ask]
    # speaker: narrator
    He thought for a moment, then made a circle with both hands.
    # speaker: mi_milano_ida
    ...Pizza? You drew a square, so I just decided it was pasta.
    # speaker: heroine
    Asking was faster than guessing. ...I should have asked about that hand earlier too.
    -> END

* [Enjoy your dinner together. # option: leave]
    # speaker: narrator
    He kissed his fingers and gently tossed it toward you.
    # speaker: mi_milano_ida
    That one doesn't need a translator.
    # speaker: heroine
    I want to do that naturally someday too.
    -> END
