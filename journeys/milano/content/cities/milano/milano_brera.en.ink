INCLUDE modules.ink
-> DONE

// ブレラ絵画館の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、特殊戦C、道中交流とデート。

::: landmark brera_case
name: Pinacoteca di Brera
description: At Brera, a costume person and a director are holding the two ends of the same cloth.
image_asset: brera_courtyard_case_photo
battle: milano_brera_c01
clues: brera_original_altar brera_collection_transfer brera_distributed_panels brera_collection_origins brera_mantegna_purchase brera_colours brera_show brera_view brera_legacy
:::

::: clue brera_original_altar
landmark: brera_case
kind: document
title: Record 1: The Camerino altar
description: Crivelli's Camerino Altarpiece was first placed on the main altar of the church of San Domenico in Camerino. This painting is not in the photo of the Brera Palace courtyard.
:::

::: clue brera_collection_transfer
landmark: brera_case
kind: document
title: Record 2: The boxes that came to Milan
description: The official guide to the work says the Camerino altarpiece arrived at Brera in 1811. Under Napoleon's government, officials wanted a collection where students could study paintings from many places, and they took works from churches and other places in the Marche.
:::

::: clue brera_distributed_panels
landmark: brera_case
kind: document
title: Panels that stayed in different places
description: The guide to the work explains that the three main panels stayed at Brera, and the three upper pieces changed hands and ended up split between Frankfurt and Bern. You cannot check the details of the panels in the courtyard photo.
:::

::: clue brera_collection_origins
landmark: brera_case
kind: document
title: Another collection: How the Pinacoteca began
description: The Pinacoteca di Brera was officially founded in 1809. Even before that, there was a collection so that the school's students could study artworks. This general history alone does not tell you where each work was first kept.
:::

::: clue brera_mantegna_purchase
landmark: brera_case
kind: document
title: Another work: A painting from Rome
description: The official guide says Bossi found Mantegna's The Dead Christ at an art dealer in Rome, and it came to Brera in 1824. It is a different work from the Camerino altarpiece.
:::

::: clue brera_colours
landmark: brera_case
kind: document
title: Inside the painting: the clothes
description: The museum explains that the colors of the clothes, such as red and green, or blue and white, hint at the flags of Italy and France.
:::

::: clue brera_show
landmark: brera_case
kind: document
title: Outside the painting: the first viewers
description: In 1859, The Kiss was first shown at a Brera exhibition that celebrated the progress of the movement to unite Italy.
:::

::: clue brera_view
landmark: brera_case
kind: document
title: A view from another work
description: In Mantegna's The Dead Christ, the shortened view of the body pulls viewers into the scene.
:::

::: clue brera_legacy
landmark: brera_case
kind: document
title: How it joined the collection
description: The Kiss became part of the Pinacoteca's collection in 1886, left in the will of the person who ordered it. This is a different event from when it was first shown.
:::

// 観光案内。
=== brera_case_guide ===
# scene: guide
# background: milano_brera_case
# speaker: narrator
In the Brera Palace courtyard, a man with red and blue cloth on his shoulders was measuring his steps. He stopped after four steps, then went back one.
# speaker: heroine
If you're lost, that's a very small place to be lost in.
# speaker: narrator
A woman watching nearby pulled one of the cloths on his shoulder.
# speaker: milano_brera_woman
In those three steps, the audience forgets all about you.
# speaker: narrator
Without looking at you, the two of them walked straight into the gallery.
-> END

::: story_battle milano_brera_c01
title: Untying the Blue Cloth
description: At Brera, a costume person and a director are holding the two ends of the same cloth.
action_label: Go to the Pinacoteca di Brera
:::

::: battle milano_brera_c01
title: Untying the Blue Cloth
description: At Brera, a costume person and a director are holding the two ends of the same cloth.
enemy_name: Mina
enemy_title: A Director Who Wants One-Color Costumes
enemy_description: She runs a small theatre with her younger brother. She wants costumes that show a goodbye even to people far away in the audience.
quiz: milano_special_c_brera_quiz
format: C
landmark: brera_case
background: milano_brera_date
:::

// ───── 特殊戦C（証拠連結）。1本の流れ（「::: quiz」の欄でクイズ）。主張は手伝いの knot milano_brera_c01_claim（knot の名前＋_claim）。
=== milano_brera_c01 ===
# scene: battle
# background: milano_brera_date
# speaker: narrator
In front of The Kiss stood two people with red and blue cloth on their shoulders. They were the man and woman who were counting steps in the courtyard.
# speaker: enemy
The stage is dark. Blue cloth just disappears. For the goodbye scene, all red. Then even the back row can see it.
# speaker: narrator
The one talking was the older sister. Her younger brother, next to her, would not fold up the borrowed blue cloth.
# speaker: narrator
In front of them hung Hayez's The Kiss.
# speaker: heroine
And you? What color do you want?
# speaker: milano_brera_brother
I'm the costume guy, but today is the first time anyone's asked me that.
# speaker: enemy
# reaction: heroine,serious
There's no time. We came to ask the paintings what the people in the last row will notice.
# speaker: narrator
The sister left The Kiss and walked over to Mantegna's painting. Her brother followed, holding the cloth.

::: quiz milano_brera_c_q1
difficulty: easy
question: What makes people feel very close to Mantegna's Dead Christ?
answer: A long line of people going far away into the picture.
answer: A very unusual view: we look along the body from its feet.
answer: A picture of the person who is looking, next to the people who are crying.
correct: 2
hint: Think about the body and the place where the viewer stands.
right: The museum explains that the very strong foreshortening pulls viewers into the center of the scene.
wrong: It is not a long line going far into the picture, and not a way of painting the viewer into the picture. The museum explains that the very strong foreshortening pulls viewers into the center of the scene.
:::

# background: milano_brera_date
{ quiz_correct:
# speaker: enemy
So the place you look from can pull people in, even more than the color of a cloth.
- else:
# speaker: enemy
It's the opposite of a long line going far into the picture. You look along the body from the feet, so it comes toward you.
}
# speaker: narrator
In front of Mantegna's painting, the brother and sister stopped for a moment. The picture felt close, but not because of any bright red.
# speaker: enemy
I see. A painting can even decide where the audience stands.
# speaker: player
On a stage, you can choose the angle they see it from.
# speaker: narrator
Holding the cloth to his chest, the brother went back to The Kiss.

::: quiz milano_brera_c_q2
difficulty: medium
question: In 1859, Brera had a show for everyone. What did it celebrate?
answer: A royal wedding in Milan in the Middle Ages.
answer: The start of the opera season.
answer: Steps forward in the fight to make Italy one country.
correct: 3
hint: The clothes in the painting come from one time, and the people who saw the painting lived in another.
right: The Kiss was shown at an exhibition that celebrated progress in the war of independence and the fight for unity.
wrong: The medieval-style clothes don't prove a royal wedding, and this exhibition was not an opera event. The Kiss was shown at an exhibition that celebrated progress in the war of independence and the fight for unity.
:::

# background: milano_brera_date
{ quiz_correct:
# speaker: enemy
So people back then looked at the painting together with their own times.
- else:
# speaker: enemy
The two look like people from the Middle Ages, but the people looking at them were celebrating steps toward one Italy. I had that part wrong.
}
# speaker: enemy
Long ago, people saw these two and talked about love. I can see that much. What comes after that?
# speaker: heroine
What's inside the painting, and what was happening outside it. I'll bring you both.
-> milano_brera_c01_claim ->
# background: milano_brera_case
# speaker: heroine
What we can tell just from the cloth, and what people knew because of their time. Let's split them first, then connect them.
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: milano_brera_date
    # speaker: enemy
    With only one, I can't connect the choice of color to politics. What you can see, and who saw it and when. I want to know both.
    -> stop
}
# background: milano_brera_date
# speaker: heroine
Clothes in colors like the flags of two countries, and a show that celebrated the fight for unity.
# speaker: heroine
Put them together, and while you look at the two people holding each other, you can think about the country at that time too.

::: quiz milano_brera_c_q3
difficulty: easy
question: Think about the clothes in The Kiss and the time when people first saw it. What can the painting mean?
answer: The love of two people also has a message of love for their country.
answer: The two people are singers in opera clothes.
answer: The lovers are showing the clothes of one army.
correct: 1
hint: Put together the colors in the picture and the time of the people who saw it.
right: The museum explains that the clothes share the colors of the Italian and French flags, so people back then saw a message of love for their country, as well as love.
wrong: Neither source shows that the clothes are an actor's costume or the uniform of one army. The museum explains that the clothes share the colors of the Italian and French flags, so people back then saw a message of love for their country, as well as love.
:::

# background: milano_brera_date
{ quiz_correct:
# speaker: enemy
Put the two pieces together, and this blue has more to say.
- else:
# speaker: enemy
People back then saw colors like their flags. Even in a love scene, they could think about their country.
}
# speaker: narrator
The brother took the cloth off his shoulders and laid the end over the arm of his sister, who faced him. One of his feet already pointed toward the exit.
# speaker: enemy
...So you're going that way.
# speaker: milano_brera_brother
Yeah. Did the people in the last row get it just now?
# speaker: enemy
We keep the colors. Showing the goodbye, I'll leave that to your foot.
# speaker: narrator
The brother walked off, and only the sister stayed, holding the cloth. {heroine_name} held her breath a little too, until she understood it was still the rehearsal.
-> END

=== milano_brera_c01_claim ===
# background: milano_brera_date
# speaker: enemy
Why do the colors of these clothes tell a bigger story than just these two people's? I want one piece of proof from inside the picture and one from outside.
->->

// 道中交流「モデルは五秒」（knot の名前 brera_sitter が交流のID）。
// ブレラ絵画館の観察で「進む」を押した後（# priority: after observe）に始まり、終わると観察に戻る。条件はない。どの選択肢でも完了する。
// 絵画館の絵が、正式な設立の前から美術学校の学生が学べるように集められたことは scenes/catalog.json の出典。
// 観察の後に流れるので、推理クイズの答え（《接吻》の衣装と1859年の展覧会、マンテーニャの視点）には触れない。
=== brera_sitter ===
# scene: encounter
# title: A Five-Second Model
# at: visit brera_case
# priority: after observe
# person: milano_brera_student
# background: milano_brera_case
# speaker: narrator
In the Brera Palace courtyard, a student holding a drawing board called out to you. Behind the pillars, a few more students sat on the ground, drawing.
# speaker: milano_brera_student
# cutin: name
Could you be my model for just five seconds? I can't draw a knee right before it starts to move.
# speaker: heroine
Everyone's drawing here, huh.
# speaker: milano_brera_student
The paintings here were first collected so art school students could look at them and learn. Even before it opened as a gallery.
# speaker: milano_brera_student
So when we come here, it feels like a little bit of it is ours too.
# speaker: heroine
Five seconds is fine. ...Oh no, I already froze my knees, ready to move.

* [I'll be the one about to leave. # option: pose]
    # speaker: narrator
    You held one step in the air, and the student put his pencil down.
    # speaker: milano_brera_student
    Now that's the knee of someone who's staying. You can go now.
    # speaker: narrator
    His pencil moved only at the moment you started walking.
    -> END

* [I'll count to five. # option: count]
    # speaker: narrator
    When you said “five,” she let her shoulders drop.
    # speaker: milano_brera_student
    That sixth second, right after. That's the knee.
    # speaker: heroine
    One extra round. Just one, okay?
    -> END

* [I'd rather stay out of the sketch. # option: decline]
    # speaker: narrator
    The student closed his drawing board right away.
    # speaker: milano_brera_student
    Got it. Too bad, though. Those looked like the knees that would leave fastest today.
    # speaker: heroine
    The legs walking away after saying no... those were the ones he really wanted to draw.
    -> END

::: destination milano_brera
name: Pinacoteca di Brera
description: In front of Hayez's The Kiss, you each notice a different detail.
background: milano_brera_date
:::

::: date milano_brera_date_01
kind: normal
destination: milano_brera
title: One Word Before Looking Back
description: In front of Hayez's The Kiss at Brera, she chooses for herself the words of the one who says goodbye.
min_romance_stage: 1
min_affection: 0
when: episode milano_last_supper_episode
allow_after_ending: true
reward_only_once: true
background: milano_brera_date
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
:::

::: memory sound_memory_brera_date_01
title: One Word Before Looking Back
description: In front of the painting, you thought about how to say goodbye.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_brera_date_01 ===
# scene: date
# title: One Word Before Looking Back
# background: milano_brera_date
# speaker: narrator
In front of The Kiss at Brera. She looked at the two people holding each other and put one hand behind her back.
# speaker: heroine
Look at their feet. One is already on the step. It's like he might leave first, and that bothers me.
# emotion: serious
Say you could say just one thing after this. “Be careful” or “Don't go.” Which one would really help him?
# speaker: player
What about saying both?
# speaker: heroine
If I talk too long, I'll probably hide the ending behind a “bye.”
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She left a step of space beside you until the other visitors moved on.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
From right beside your shoulder, she pointed to the edge of the painting.
}

* [“Try saying ‘Don't go.’” # option: first_bold]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        Just saying it feels heavy today. I'll leave that line to the two in the painting.
    - else:
        # speaker: heroine
        Don't go. ...Oh. Saying it makes it easier to really send someone off.
    }
    -> join_1

* [“Seeing them off quietly could work too.” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        People who can choose that are strong. Me, today I want to say something.
    - else:
        # speaker: heroine
        Yeah. But the days I remember most are the ones when I said nothing.
    }
    -> join_1

* [“Even ‘bye’ can have a next part.” # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        When I really want things to go on, “bye” sounds too light to me.
    - else:
        # speaker: heroine
        It's a way of saying there's a next time, right? Then I might like it a little.
    }
    -> join_1

= join_1
# speaker: narrator
She said some people see flags in the colors of their clothes. Maybe the two in the painting had their city's troubles too, she whispered.
# speaker: heroine
If we knew all the reasons, would we have more words to say? Or fewer?

* [“I'd want to ask first, then decide.” # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_brera_date_01
    { romance_result == "negative":
        # speaker: heroine
        Making someone wait for an answer is hard too. I want to say it even without being asked.
    - else:
        # speaker: heroine
        I'd want you to do that too. If there's a reason, ask me, even if it takes the long way.
    }
    -> join_2

* [“Just one word? ‘See you again.’” # option: second_honest]
    # profile: honest
    # memory: sound_memory_brera_date_01
    { romance_result == "negative":
        # speaker: heroine
        Is “see you again” a promise? Sometimes, when someone says it lightly, I'm not sure.
    - else:
        # speaker: heroine
        Nice. It's short, but there's one more time inside it.
    }
    -> join_2

* [“I'll book my first word for next time too.” # option: second_playful]
    # profile: playful
    # memory: sound_memory_brera_date_01
    { romance_result == "negative":
        # speaker: heroine
        If you book it, what if different words come out that day? I want to leave it open.
    - else:
        # speaker: heroine
        Then I'll go first. “You're late.” That tells you I was waiting, right?
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
She glanced softly at your lips, which had just picked their words.
}
# speaker: narrator
As you moved on to the next painting, she said “bye” to The Kiss, in a voice only it could hear.
-> END
