INCLUDE modules.ink
-> DONE

// スカラ座の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、特殊戦B、道中交流（推理クイズの後とデートの後の「喉飴を噛む人」）とデート。

::: landmark la_scala_case
name: La Scala
description: In front of La Scala, there is a chair. It's not for sale, and it's not for sitting.
image_asset: la_scala_date_photo
battle: milano_la_scala_b01
clues: scala_ducal_fire scala_air_raid scala_reopening scala_mobile scala_box scala_light
:::

::: clue scala_ducal_fire
landmark: la_scala_case
kind: document
title: The fire at the theater before it
description: In 1776, the building lost in a fire was not La Scala but the Teatro Ducale that stood before it. La Scala was built after that. This photo does not show the fire.
:::

::: clue scala_air_raid
landmark: la_scala_case
kind: document
title: A theater hurt in an air raid
description: The official theater history says La Scala was badly damaged in an air raid in August 1943. The photo of the building today does not show that damage.
:::

::: clue scala_reopening
landmark: la_scala_case
kind: document
title: Before the reopening, and the day it reopened
description: The records say La Scala reopened in May 1946 with a concert. Before that official reopening, at concerts in the war-damaged theater, the audience is said to have sat on ordinary chairs. Read this as a different event from the reopening concert. The date alone cannot tell you why the building had closed.
:::

::: clue scala_mobile
landmark: la_scala_case
kind: document
title: The chairs on the main floor
description: In the early days, the chairs on the main floor could be moved. Guests who wanted to sit rented a chair, and the floor was also used for other things, such as balls.
:::

::: clue scala_box
landmark: la_scala_case
kind: document
title: Inside the boxes
description: The families who owned the boxes could each choose the decoration inside as they liked.
:::

::: clue scala_light
landmark: la_scala_case
kind: document
title: Lights for the seats
description: With electric lights, the seating area became brightly lit. The source does not say how the chairs were fixed.
:::

// 観光案内。
=== la_scala_case_guide ===
# scene: guide
# background: milano_la_scala_date
# speaker: narrator
In front of La Scala, a woman was lifting up a chair. A man walking by had been just about to sit on it.
# speaker: narrator
She said “Sorry” once, thought for a moment, and then said, “It's mine.”
# speaker: heroine
A chair you're not allowed to sit on. So there are some outside the theatre too.
-> END

::: story_battle milano_la_scala_b01
title: Even a Chair Has a Story
description: In front of La Scala, there is a chair. It's not for sale, and it's not for sitting.
action_label: Go to La Scala
:::

::: battle milano_la_scala_b01
title: Even a Chair Has a Story
description: In front of La Scala, there is a chair. It's not for sale, and it's not for sitting.
enemy_name: Ada
enemy_title: Chair Maker on Clearing-Out Day
enemy_description: On the morning she closes her repair workshop, she wants to keep just one chair, her grandmother's. More than its history, she wants a reason to decide.
quiz: milano_special_b_la_scala_quiz
format: B
landmark: la_scala_case
background: milano_la_scala_date
:::

// ───── 特殊戦B（矛盾追及）。1本の流れ（「::: quiz」の欄でクイズ）。主張・追及は手伝いの knot milano_la_scala_b01_claim、milano_la_scala_b01_press（knot の名前＋_claim・_press）。
=== milano_la_scala_b01 ===
# scene: battle
# background: milano_la_scala_date
# speaker: enemy
I came to get rid of my grandmother's chair. My family says it “was on the main floor of La Scala.” The buyer just laughed.
# speaker: narrator
When she turned the chair over, pale green paint had dripped onto the bar under the seat. She said it was the same color her grandmother used on the kitchen that year.
# speaker: heroine
If it turns out to be a theatre chair, can you sell it?
# speaker: enemy
# reaction: heroine,worried
It'll be worth more. ...Then I'll have an excuse not to throw it away. In my family, you need an excuse to bring something home.

::: quiz milano_la_scala_b_q1
difficulty: easy
question: In the early years of La Scala, what could a family do with its box in the theatre?
answer: Make it beautiful in the way they liked.
answer: Choose the conductor for each show.
answer: Decide who could use the door to the stage.
correct: 1
hint: This is from a time when part of the theatre was like a room in a family's home.
right: Families who owned a box could decorate it the way they liked, and they could also rent it out or give it to others.
wrong: Being free to decorate does not mean they chose the conductor or controlled the stage door. Families who owned a box could decorate it the way they liked, and they could also rent it out or give it to others.
:::

# background: milano_la_scala_date
{ quiz_correct:
# speaker: enemy
So even the wallpaper in the boxes showed the owners' taste.
- else:
# speaker: enemy
I thought people only rented the boxes. So the owners could decorate them however they liked.
}
# speaker: narrator
Ada brushed the chair legs with her hand. The edges had marks from being lifted many times.
# speaker: enemy
My grandmother says it was here. The buyer says that could never be true. Did one of them lie?
# speaker: player
Let's check the “never” part first.
-> milano_la_scala_b01_claim ->
# background: milano_la_scala_date
# speaker: heroine
Touching it only tells us about this chair. To learn about all the other chairs, let's open the records.
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> milano_la_scala_b01_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: milano_la_scala_date
    # speaker: enemy
    Interesting. But I want to know if chairs on the main floor could be moved. A story about some other place won't work on the buyer.
    -> stop
}
# background: milano_la_scala_date
# speaker: heroine
On the main floor, people rented chairs to sit on, and the chairs could be moved. The buyer's reason falls apart.
# speaker: heroine
But we still can't prove this chair came from there.

::: quiz milano_la_scala_b_q2
difficulty: medium
question: Someone says the seats on the main floor were always fixed in place. Which record shows this is not right?
answer: Families made their own boxes beautiful.
answer: Visitors paid to use seats on the main floor that could be moved.
answer: Electric light filled the theatre.
correct: 2
hint: Look for proof about the same place and the same thing as the claim.
right: In the early years, the chairs on the main floor could be moved, and the people who sat in them rented them. This alone shows that “always fixed” is wrong.
wrong: Owning boxes and lighting the theatre are both true history, but they don't show whether the main floor chairs could be moved. In the early years, the chairs on the main floor could be moved, and the people who sat in them rented them. This alone shows that “always fixed” is wrong.
:::

# background: milano_la_scala_date
{ quiz_correct:
# speaker: enemy
Now I can see one way people sat, in a different time.
- else:
# speaker: enemy
The buyer didn't know about the main floor chairs. They moved them and rented them to visitors.
}
# speaker: enemy
A chair that could move, moved all the way to our house. If only someone could connect those two.
# speaker: heroine
# emotion: serious
I can't be a witness for that part.
# speaker: narrator
The cloth Ada was using on the chair fell from her hand. {heroine_name} picked it up and put it on the seat.

::: quiz milano_la_scala_b_q3
difficulty: easy
question: Before the theatre was fully open again, what did people do in its ruins?
answer: They sold the boxes to the people who paid the most.
answer: They built a second stage for practice.
answer: They had a concert. The audience sat on ordinary chairs.
correct: 3
hint: What was needed to start the music again?
right: After the war damage, at a concert before the official reopening, the audience sat on ordinary chairs. Don't mix it up with the reopening concert.
wrong: Selling boxes at auction or building another practice room is not about this concert. After the war damage, at a concert before the official reopening, the audience sat on ordinary chairs. Don't mix it up with the reopening concert.
:::

# background: milano_la_scala_date
{ quiz_correct:
# speaker: enemy
They wanted to hear the music so much, they even brought their own seats.
- else:
# speaker: enemy
Some people couldn't wait for the official reopening. In the ruins, they listened to music on ordinary chairs.
}
# speaker: narrator
Ada called the buyer.
# speaker: enemy
I can't promise it's a theatre chair. Yes. ...Then let's call it off.
# speaker: narrator
She hung up and finally sat down. The price tag on the back swung.
# speaker: narrator
The chair was just right for Ada's knees.
# speaker: enemy
When I was little, my feet didn't reach the floor, so Grandma put a board across that bar. Look, there are marks on both sides.
# speaker: heroine
What will you do with the price tag?
# speaker: enemy
Take it off. If anyone at home complains, this time they'll have to move me off it first.
-> END

=== milano_la_scala_b01_claim ===
# background: milano_la_scala_date
# speaker: enemy
Here's what the buyer says: “The seats on La Scala's main floor were always fixed. No chair from there could ever go home with anyone.”
->->

=== milano_la_scala_b01_press ===
# background: milano_la_scala_date
# speaker: heroine
Not this chair's history, but the “always” part. What record, for which seats, could check that?
->->

// 道中交流「喉飴を噛む人」（knot の名前 scala_mint が交流のID）。
// スカラ座の場所（p_scala）の本筋の後（# priority: +1）：スカラ座の推理クイズ（特殊戦B）の結果を閉じた後と、スカラ座のデートの後。特殊戦を遊んだ後だけ。
// 「飴は遠慮する」は「また今度」で、スカラ座のデートの後にまた会える。小袋は2ユーロ。
// 前の劇場が焼け、その桟敷の持ち主たちが新しい劇場の建設費を出したことは scenes/catalog.json の出典。推理クイズの答え（桟敷の内装・平土間の椅子・瓦礫の中の演奏）には触れない。
// デートの後にも読めるように、アダの椅子の件を前提にしない。
=== scala_mint ===
# scene: encounter
# title: Crunching a Throat Sweet
# at: place p_scala
# priority: +1
# when: battle milano_la_scala_b01
# person: milano_la_scala_candy_seller
# background: milano_la_scala_date
# speaker: narrator
By the fence in front of La Scala, two older theatregoers were sucking throat sweets and arguing, with the bag between them.
# speaker: milano_la_scala_regular_man
My grandfather owned a box. So half of this theatre is like family to me.
# speaker: milano_la_scala_regular_woman
My grandmother had a box too. Yours was on a higher floor, wasn't it?
# speaker: milano_la_scala_candy_seller
# cutin: name
It's a little show before the big show. These two use up their throats on this every time. That's why my sweets sell. A small bag is two euros.
# speaker: heroine
Speaking of boxes... After the old theatre burned down, the box owners paid to build this one, right?
# speaker: narrator
They both looked at her at the same time.
# speaker: milano_la_scala_regular_man
...So we've been family since before my grandfather's time.
# speaker: milano_la_scala_regular_woman
The one who built it was my grandmother's grandmother.
# speaker: heroine
# emotion: teasing
Oops. I just added fuel to the fire.

* [A small bag, please. # option: buy]
    # money: -2
    # speaker: narrator
    She took the bag and put one sweet in her mouth. It went crunch, and the two theatregoers turned around together.
    # speaker: heroine
    ...I didn't even last three seconds.
    -> END

* [Who usually gets the last word? # option: ask]
    # speaker: milano_la_scala_candy_seller
    Me. When they argue for a long time, I sell one more bag before the show.
    # speaker: narrator
    The two of them held their bags tight.
    # speaker: heroine
    Today's going to be a long one.
    -> END

* [No sweets for me, thanks. # option: leave]
    # later
    # speaker: narrator
    The sweet seller pointed at you.
    # speaker: milano_la_scala_candy_seller
    You two should follow this one's example and try being quiet for once.
    # speaker: narrator
    They both complained at once. Their sweets made the same cheek puff out.
    -> END

::: destination milano_la_scala
name: La Scala
description: Watch the people waiting for the show to start, and talk about being on stage.
background: milano_la_scala_date
:::

::: date milano_la_scala_date_01
kind: normal
destination: milano_la_scala
title: An Encore on Purpose
description: In front of La Scala, she practices a line she could not say as a child.
min_romance_stage: 1
min_affection: 0
when: episode milano_galleria_episode
allow_after_ending: true
reward_only_once: true
background: milano_la_scala_date
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
:::

::: memory sound_memory_la_scala_date_01
title: An Encore on Purpose
description: She waited for her turn until the very end.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_la_scala_date_01 ===
# scene: date
# title: An Encore on Purpose
# background: milano_la_scala_date
# speaker: narrator
In the square in front of La Scala, she bowed. When you clapped, she stopped you with her hand.
# speaker: heroine
# emotion: teasing
It hasn't started yet. You're much too early, dear audience.
# speaker: player
What's starting?
# speaker: heroine
A school play. I had just one line, but I said it at the same time as the kid before me. This is a do-over of that one line.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She measured with the tip of her shoe how far her voice would carry.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
She bowed again, a small bow, just for you.
}

* [“I'll wait quietly in my seat.” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        If you're really that quiet, I get more nervous than at the school play. Say something.
    - else:
        # speaker: heroine
        # emotion: smile
        What a good audience. Oh, wait, I'm the one doing all the talking.
    }
    -> join_1

* [“Should I play the kid before you?” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        With that part too, it'd be just like that day. Today I'll try it alone.
    - else:
        # speaker: heroine
        Yes! Your line is “Is someone there?” Say the whole thing, okay?
    }
    -> join_1

* [“Even if I laugh, I'll watch to the end.” # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        Thinking you'll laugh still scares me. Turn around for a bit.
    - else:
        # speaker: heroine
        That makes me feel better. If I make you laugh, I might do it twice.
    }
    -> join_1

= join_1
# speaker: narrator
With her back to the theatre's entrance, she took a deep breath.
# speaker: heroine
I'm here.
# speaker: narrator
Until the light across the street changed, nobody said a line over hers.
# speaker: heroine
They say people at old La Scala decorated their boxes however they liked. Where's your seat for my show?

* [“Half a step closer.” # option: second_bold]
    # profile: bold
    # memory: sound_memory_la_scala_date_01
    { romance_result == "negative":
        # speaker: heroine
        From there you can see my whole face. This is close enough for now.
    - else:
        # speaker: heroine
        ...That's close. But then I know my line reached you.
    }
    -> join_2

* [“The back row, where I can still see you.” # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_la_scala_date_01
    { romance_result == "negative":
        # speaker: heroine
        You don't have to go that far back. Next time, I want to talk in a normal voice.
    - else:
        # speaker: heroine
        I like that. An actor is happy when even the person farthest away waited for her.
    }
    -> join_2

* [“I'm on stage now. You're the audience.” # option: second_playful]
    # profile: playful
    # memory: sound_memory_la_scala_date_01
    { romance_result == "negative":
        # speaker: heroine
        Just one more show with me as the actor. Okay?
    - else:
        # speaker: heroine
        We switch! I won't clap, though. Not until the very end.
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
Even after her last bow, she kept looking at you for a moment.
}
# speaker: narrator
In the busy square, a show for just two people ended. Instead of a curtain, the traffic light changed once more.
-> END
