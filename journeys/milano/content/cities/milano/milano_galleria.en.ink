INCLUDE modules.ink
-> DONE

// ガッレリアの場所のファイル。
// 観光案内、通常戦、道中交流と会話、デート（告白を除く特別なデートも、地図の出来事がガッレリアにある）。
// 訪問の流れ：案内 → 観察 → 「回らない願掛け」 → 「券を一枚」 → バトル → 「リナの紋章室」。観察の後の場面は、終わると次の場面か観察へ戻る。

::: landmark galleria_vittorio_emanuele_ii
name: Galleria Vittorio Emanuele II
description: Behind you two, a stranger keeps doing the same movement again and again.
image_asset: galleria_milano_photo
battle: milano_galleria_01
clues: galleria_roof_light galleria_bull_card galleria_shopfronts galleria_city_link
:::

::: clue galleria_roof_light
landmark: galleria_vittorio_emanuele_ii
kind: hotspot
title: Thin lines that divide the sky
description: The bright surface above is glass, and the frame that divides it is iron. If you look up from the fancy wall decorations, you can see a structure that covers the walkway while letting light in.
:::

::: clue galleria_bull_card
landmark: galleria_vittorio_emanuele_ii
kind: document
title: Source: Where the bull comes from
description: The bull on the floor is the coat of arms of Turin. You cannot see the bull's details in this photo, so it is shown on a source card. There is also a legend that spinning on the bull brings good luck, but it is not a proven fact that it works.
:::

::: clue galleria_shopfronts
landmark: galleria_vittorio_emanuele_ii
kind: hotspot
title: Chairs face the street
description: There are shops and cafés on both sides of the walkway. You can also see chairs in front of the shops in the photo. Not only shopping, but also time spent watching the city over a drink is part of this street's scenery.
:::

::: clue galleria_city_link
landmark: galleria_vittorio_emanuele_ii
kind: hotspot
title: A path that goes on past the shops
description: The central walkway does not end at the shop doors. The Galleria is also a covered street that connects Piazza del Duomo and Piazza della Scala. Follow the walkway you see in the photo as a route through the city.
:::

::: episode milano_galleria_episode
kind: episode
landmark: galleria_vittorio_emanuele_ii
battle: milano_galleria_01
title: Excuse Me, You're in the Shot
description: Behind you two, a stranger keeps doing the same movement again and again.
clear_title: The Galleria: Clear
clear_description: The recording of the square is gone. Now you can go back there on your own feet.
:::

// 観光案内。
=== galleria_vittorio_emanuele_ii_guide ===
# scene: guide
# background: milano_galleria
# speaker: narrator
Footsteps echoed again and again under the glass roof of the Galleria. While {heroine_name} recorded ten seconds, you even held your breath.
# speaker: heroine
# emotion: smile
You don't have to try that hard. It's okay if your breathing gets in.
# speaker: player
Then my breathing can be a Milan sound too.
# speaker: narrator
A red bag passed in front of you, turned back, and passed again at the same speed.
# speaker: heroine
That wasn't me rewinding it, right?
-> END

::: battle milano_galleria_01
title: Excuse Me, You're in the Shot
description: Behind you two, a stranger keeps doing the same movement again and again.
landmark: galleria_vittorio_emanuele_ii
enemy_name: Sandro
enemy_title: Ad Man Who Borrows Smiles
enemy_description: He takes product photos with the Galleria behind them. He puts his next order before the people walking by.
quiz: milano_main_galleria_quiz
background: milano_galleria
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== milano_galleria_01 ===
# scene: battle
# background: milano_galleria
# speaker: enemy
# cutin: name
# reaction: heroine,serious
Stay like that, just like that. Now smile at me like we just met.
# speaker: heroine
We did just meet.
# speaker: narrator
The man took a perfume bottle from the case at his feet, held it up in front of your two faces, and checked his screen.
# speaker: narrator
The woman with the red bag was already on her third trip back and forth.
# speaker: enemy
A bottle alone doesn't sell. Put a couple behind it, and people want to know what happens next.
# speaker: player
Who said you could film us?
# speaker: enemy
If you walk through the Galleria, it's hard not to end up in the background.

::: quiz milano_galleria_q1
difficulty: easy
question: You can walk under the roof of the arcade. From where to where?
answer: From the castle to the old port.
answer: From the Duomo to La Scala.
answer: From Brera to the old dining hall.
correct: 2
hint: At one end, you find a church. At the other end, the world of the stage.
right: The Galleria connects the cathedral side and the La Scala side. Even if you don't need the shops, there's a reason to walk through here.
wrong: The castle and the port, or Brera and the old refectory, are not the two ends of this passage. The Galleria connects the cathedral side and the La Scala side. Even if you don't need the shops, there's a reason to walk through here.
:::

# background: milano_galleria
{ quiz_correct:
# speaker: heroine
The two exits are for different things, but the path is the same until halfway.
- else:
# speaker: heroine
The people who went straight ahead maybe weren't shopping. Maybe they were going to La Scala.
}
# speaker: heroine
Sure, if you wait on a street people walk through, they'll be in your video. But this person's face isn't your product.
# speaker: enemy
# reaction: heroine,worried
There's a recorder in your hand too, you know.
# speaker: narrator
Her thumb stopped. When she played it back, it even had the woman with the bag, out of breath, bargaining over a price.
# speaker: heroine
# emotion: serious
...You're right. I'll delete this myself.

::: quiz milano_galleria_q2
difficulty: medium
question: Why do people say the Galleria is the city's living room?
answer: People meet and spend time there.
answer: Artists pay to use it and draw people's faces.
answer: Long ago, its shops sold only tables and chairs.
correct: 1
hint: A drawing room is a room in a house where you welcome guests.
right: It is part of city life, a place to stand and chat, take a walk, and enjoy a meal.
wrong: Thinking of an art room from the word “drawing,” or saying the shops only sold furniture, can't explain the nickname. It is part of city life, a place to stand and chat, take a walk, and enjoy a meal.
:::

# background: milano_galleria
{ quiz_correct:
# speaker: heroine
So even if you don't sit down, this place can be someone's living room.
- else:
# speaker: heroine
When I see those two chatting on their feet, I think I understand why people call it a living room.
}
# speaker: narrator
She pressed delete, and this time she stood in front of the lens.
# speaker: enemy
Nice face. Now hold the perfume, just like that.
# speaker: heroine
No, I won't. Show me what you're filming right now.
# speaker: narrator
Sandro held the screen against his chest and pointed his chin at the mosaic on the floor. On the bull, someone was spinning on one heel again.
# speaker: enemy
That's next. “The Lucky Scent of Milan.” A spinning person and this city's bull. No need to explain, right?
# speaker: milano_galleria_bag_woman
That bull... is it really Milan's bull?

::: quiz milano_galleria_bull_city
difficulty: easy
question: The Galleria has a mosaic of a bull on the floor. Which city does the bull show?
answer: Milan.
answer: Venice.
answer: Turin.
correct: 3
hint: Remember the observation card “Where the bull comes from.”
right: The bull is the symbol of Turin. On a floor in Milan, people gather on the sign of another city.
wrong: The floor is in Milan. The bull on it stands for Turin, not Venice.
:::

# background: milano_galleria
{ quiz_correct:
# speaker: heroine
In the middle of Milan, everyone was spinning on Turin's bull.
# speaker: heroine
People here make wishes on another city's sign. I like things like that.
- else:
# speaker: heroine
Even on a floor in Milan, the bull is Turin's sign. It wasn't “this city's bull” after all.
}
# speaker: enemy
...I have to rewrite the copy. “Another city's luck” won't sell perfume.
# speaker: narrator
The woman with the bag put her hand on the edge of the hidden screen.
# speaker: milano_galleria_bag_woman
Show me too.
# speaker: narrator
With three people around his screen, the man deleted the takes with you two in them. The woman with the bag didn't leave until she got paid for her part.
# speaker: enemy
Next time I'll use dolls. They're cheaper by the hour.
# speaker: narrator
The man took the bottle out of the case again and held it in front of his own face.
# speaker: heroine
...I thought the person recording wasn't part of the scene.
# speaker: player
Your hand stopped when you were deleting it.
# speaker: heroine
Yeah. Because it was a nice sound. That was the part I hated most.
-> END

// 道中交流「回らない願掛け」（knot の名前 galleria_fortune が交流のID。2026-11-13 に 1場面1ファイル・encounters/catalog.json から移した）。
// ガッレリアの観察で「進む」を押した後（# priority: after observe）に始まり、終わると観察に戻る。どの選択肢でも完了する（「また今度」はない）。
// 観察を開き直すと、また会える（# repeat: always。前のカタログと同じ）。
// 雄牛がどこの紋章かは言わない（観察の資料と、バトルの第3問の答え）。言い伝えは言い伝えとして言う（出典は scenes/catalog.json）。
=== galleria_fortune ===
# scene: encounter
# title: A Wish Without a Spin
# at: visit galleria_vittorio_emanuele_ii
# priority: after observe
# repeat: always
# person: milano_galleria_boy
# person: milano_galleria_mother
# background: milano_galleria
# speaker: narrator
On the floor in the middle of the Galleria, in front of the bull mosaic, a boy was taking off his shoes. His mother held his shoulder while he stood on one foot.
# speaker: milano_galleria_boy
# cutin: name
If you spin on your heel, good things happen, right? I just bought these shoes yesterday. It would be bad if only my shoes got lucky.
# speaker: milano_galleria_mother
# cutin: name
That's the old story. You spin once on your heel, on the bull. But nobody has checked if it works.
# speaker: heroine
I kind of want to try spinning... But isn't spinning in socks scary?

* [I'll keep count for you. # option: believe]
    # speaker: narrator
    The boy put his shoes back on, spun just once on his heel, and clapped for himself.
    # speaker: milano_galleria_boy
    Just one. The rest is for me tomorrow.
    # speaker: heroine
    Nice. Luck you don't use up all at once.
    -> END

* [I'd rather make my own luck. # option: doubt]
    # speaker: milano_galleria_mother
    Then step back one step, so he doesn't fall. There, one good thing done already.
    # speaker: heroine
    That one step was some pretty good luck.
    -> END

* [I'll leave the bull in peace. # option: leave]
    # speaker: milano_galleria_boy
    The bull needs a break too, right?
    # speaker: narrator
    The boy tied his shoes again and gave his turn to the person behind him.
    # speaker: heroine
    ...Honestly, I wanted to spin a little too. Next time we come, then.
    -> END

// 会話「券を一枚」（knot の名前 milano_galleria_ticket_gift）。願掛けを終えた後、同じ観察から「進む」で始まる。
// 少年の母親が、リナの紋章室の展示券をくれる（くじではなく、子どもの相手をしてくれた人へのお礼。どの選択肢の後でも同じ）。
// 券はバトルの後の「リナの紋章室」（galleria_print）で使う。今の版のセーブで願掛けを終えている人は、この会話に会わずに券を持たない（リナの見本と実演の道がある）。
=== milano_galleria_ticket_gift ===
# scene: talk
# at: visit galleria_vittorio_emanuele_ii
# priority: after observe
# when: done galleria_fortune
# person: milano_galleria_mother
# on_done: item galleria_ticket
# sources: none
# background: milano_galleria
# speaker: narrator
By a pillar, the boy's mother took a long, thin piece of paper out of her wallet.
# speaker: milano_galleria_mother
This is a ticket for Lina's Crest Room. It's a little stall with a hand press for prints. She gave me a few for people who spend time with my boy.
# speaker: heroine
But we were just talking about shoes?
# speaker: milano_galleria_mother
With strangers, he only talks about shoes. If you listen to the end, that's plenty.
# speaker: narrator
# item_show: galleria_ticket
The ticket you got had just one notch cut in its corner.
-> END

// 道中交流「リナの紋章室」（knot の名前 galleria_print が交流のID。2026-11-13 の改稿で「券を一枚、手の中へ」（galleria_ticket_press）をまとめた）。
// ガッレリアの場所（p_galleria）の本筋の後（# priority: +1）：ガッレリアのバトルの結果を閉じた後と、ガッレリアのデートの後に始まる。願掛けを見た後だけ。
// 券（願掛けの後の会話でもらう）を持っていれば、刷る版を選ぶ：雄牛・屋根・列の少年に譲る（くじの代わりの「候補から選ぶ」。どれも正誤はない）。
// 券がなければ（今の版のセーブで願掛けを終えた人も）、見本を見るか、4ユーロで実演。どちらの道にも「また今度」があり、同じ場所の後の時点（デートの後）にまた会える。
// リナの出店はゲームの中の作り物（本文で実在の店と思わせない）。雄牛がトリノの紋章であること、屋根が鉄とガラスであることは scenes/catalog.json の出典。
// バトルの直後でもデートの後でも読めるように、直前の出来事を前提にしない。
=== galleria_print ===
# scene: encounter
# title: Lina's Crest Room
# at: place p_galleria
# priority: +1
# when: seen galleria_fortune
# person: milano_rina
# background: milano_galleria
# speaker: narrator
Behind a pillar stood one folding table. Next to a hand-turned press, fresh prints hung from clothespins, swaying a little.
# speaker: milano_rina
# cutin: name
Welcome to the Crest Room. Well, it's a “room” with just this one table.
# speaker: narrator
One of the hanging prints showed the same bull as the floor mosaic.
# speaker: milano_rina
The bull on the floor is Turin's crest. Another city's bull, right in the middle of Milan. I love printing things like that.
{ cond("item galleria_ticket held"):
    # speaker: milano_rina
    # item_out: galleria_ticket
    Want to use that ticket? Instead of cutting a notch, I'll print you one sheet from any plate you like.
    # speaker: narrator
    There were two plates on the table. Next to the bull, there was a plate of thin lines in a grid. Iron ribs divided the glass into squares. It was the same shape as the roof above.
    # speaker: heroine
    For me, the roof, I think. I was only looking at the floor, so I was late to notice those lines up there.
    # speaker: narrator
    A short line had formed in front of the table.
    # speaker: narrator
    At the very end of it was the boy who took off his shoes at the bull. He had no ticket, and he was standing on his toes.
- else:
    # speaker: milano_rina
    Looking at the samples is free. A live print is four euros. Until the paper comes out, don't make a face like you already know what I printed.
}

* [The bull, please. # option: bull]
    # use: galleria_ticket
    # speaker: narrator
    Half a turn of the handle. When the paper came off, the bull's belly was the darkest part.
    # speaker: heroine
    On the floor, people step on this bull. On paper, it stands proud. ...Yeah, I like this one too.
    -> END

* [The roof, please. # option: roof]
    # use: galleria_ticket
    # speaker: narrator
    Thin lines crossed on the fresh print. When Lina held it up to the light, only the spaces between the lines shone white.
    # speaker: heroine
    # emotion: happy
    You were listening to what I said. ...With this, I can take the roof home without looking up.
    -> END

* [Let the boy print his own. # option: boy]
    # give: galleria_ticket milano_galleria_boy
    # speaker: narrator
    The boy took the ticket with both hands and hung on the handle with his whole body. The bull that came out had one faded horn.
    # speaker: milano_galleria_boy
    This one's mine. I only spun once, after all.
    # speaker: heroine
    I wanted one too... but you can't print a face like that, right?
    -> END

* [Can we look at the sample? # option: sample]
    # requires: not item galleria_ticket held
    # speaker: narrator
    The sample showed three of the same bull in a row. Only the one at the end had Lina's fingerprint on it.
    # speaker: milano_rina
    That one almost sold first. I kind of wanted to ask where they planned to hang my fingerprint.
    # speaker: heroine
    I looked at that one first too.
    -> END

* [Show us a fresh print, please. # option: pay]
    # requires: not item galleria_ticket held
    # money: -4
    # speaker: narrator
    Lina put a thin layer of color on the plate. The bull that came out was missing ink on one horn.
    # speaker: milano_rina
    A missing horn is part of the show. I won't charge for the second one.
    # speaker: narrator
    The second bull had both horns.
    # speaker: heroine
    Now that I see the second one, the first one is starting to look cute.
    -> END

* [We'll come back another time. # option: leave]
    # later
    # speaker: narrator
    Lina waved goodbye with the back of her hand. Her palm was bright blue.
    # speaker: heroine
    If we'd shaken hands with her, we'd have a great souvenir.
    -> END

::: date milano_invitation_01
kind: special
title: Leading the Way, One Way Only
description: In the Galleria, she turns the corner first.
min_romance_stage: 2
min_affection: 0
when: episodes milano >= 1
reward_only_once: true
background: milano_city_date_landmark
repeatable: false
needs_deferred: false
choice_count: 1
effect_count: 1
:::

::: memory sound_memory_invitation_01
title: Leading the Way, One Way Only
description: She chose to lead the way, the opposite of usual.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_invitation_01 ===
# scene: date
# title: Leading the Way, One Way Only
# background: milano_city_date_landmark
# speaker: narrator
In the middle of the Galleria, she stepped in front of you. She reached out, and stopped just before touching your sleeve.
# speaker: heroine
Today, just one way, I want to walk in front. When I turn around, will you be there?
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She took back the fingers that almost touched you and held her own cuff.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
On her own, she made her steps shorter, so she wouldn't lose you.
}

* [“I'll stay one step behind.” # option: first_attentive]
    # profile: attentive
    # memory: sound_memory_invitation_01
    { romance_result == "negative":
        # speaker: heroine
        If you're that close, it's like a school trip. Just stay where I can see you.
    - else:
        # speaker: heroine
        Okay. Sometimes I'll check in the shop windows that you're still there.
    }
    -> join_1

* [“Where I can see your face from the side.” # option: first_bold]
    # profile: bold
    # memory: sound_memory_invitation_01
    { romance_result == "negative":
        # speaker: heroine
        Look at where we're going, not at my face. Watch which way I choose.
    - else:
        # speaker: heroine
        # emotion: shy
        Then can I still keep my eyes on the road? Let's try it.
    }
    -> join_1

* [“Only one question until we get there.” # option: first_playful]
    # profile: playful
    # memory: sound_memory_invitation_01
    { romance_result == "negative":
        # speaker: heroine
        I want to hear your questions. I'm in front, but we're walking together.
    - else:
        # speaker: heroine
        Then I'll go first. Are you hungry? ...That changes where we go.
    }
    -> join_1

= join_1
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
She turned her face away. A word she almost said stayed on her lips.
}
# speaker: narrator
She didn't choose a shop. She chose a spot between the pillars, where you first see the square.
# speaker: heroine
I wanted to be the one waiting here today.
-> END

::: date milano_reassurance_01
kind: reassurance
title: A Day Without an Answer
description: After she asks to wait, the two of you decide what you need to talk normally in the Galleria.
min_romance_stage: 2
min_affection: 0
when: episodes milano >= 1
when: time night
reward_only_once: true
background: milano_city_date_landmark
repeatable: false
needs_deferred: true
choice_count: 1
effect_count: 1
:::

::: memory sound_memory_reassurance_01
title: A Day Without an Answer
description: You chose time together without rushing an answer.
:::

// デート（本筋）。
// 「待って」の後に、夜だけ出る（JSON の when の time night。2026-11-13）。「今日は返事をしない」と言った日には返事をせず、次の日以降の昼に、
// ダルセナで彼女から返事をする（milano_darsena.ink の milano_answer_01）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_reassurance_01 ===
# scene: date
# title: A Day Without an Answer
# background: milano_city_date_landmark
# speaker: narrator
The crowd in the Galleria opened up, and a space two pillars wide appeared in front of you two. She stopped in the middle of it.
# speaker: narrator
Since you told her your feelings on the bridge, her answer has still been "Wait."
# speaker: heroine
Let me say this first: I won't give you my answer today. Then if we talk about normal things, it won't feel like I'm running away.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She breathed out toward the next pillar.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
She looked at you beside her, then began to talk in a voice only you two could hear.
}

* [“Then let's talk about dinner.” # option: first_attentive]
    # profile: attentive
    # memory: sound_memory_reassurance_01
    { romance_result == "negative":
        # speaker: heroine
        It's hard to switch so fast. Let's walk side by side a little longer.
    - else:
        # speaker: heroine
        Nice. I've wanted to say I'm hungry for a long time.
    }
    -> join_1

* [Tell her I'm bad at waiting. # option: first_honest]
    # profile: honest
    # memory: sound_memory_reassurance_01
    { romance_result == "negative":
        # speaker: heroine
        Today, those words sounded a little like you were rushing me. Please give me time.
    - else:
        # speaker: heroine
        Thank you for telling me. It's okay if you can't wait well. When I decide, I'll be the one to tell you.
    }
    -> join_1

* [“Can I fail at normal talk first?” # option: first_playful]
    # profile: playful
    # memory: sound_memory_reassurance_01
    { romance_result == "negative":
        # speaker: heroine
        You don't have to try to be funny. Just being next to me is enough.
    - else:
        # speaker: heroine
        Go ahead. If your first topic is the weather, I'll fail big too, just for you.
    }
    -> join_1

= join_1
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
Your two pairs of shoes, still with no answer, walked on to one more pillar.
}
# speaker: narrator
At the next pillar, she asked, “What did you eat yesterday?” Today, she really waited for just that answer.
-> END

::: destination milano_galleria_revisit
name: The way back through the Galleria
description: Look back on your trip, walking down the street under the roof.
background: milano_city_date_landmark
:::

::: date milano_city_date_01
kind: normal
title: Booking the Way Back
description: At the crossing in the middle of the Galleria, the two of you look for a reason to meet after the trip.
min_romance_stage: 1
min_affection: 0
when: episodes milano >= 1
when: city milano
allow_after_ending: true
reward_only_once: true
background: milano_city_date_landmark
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
destination: milano_galleria_revisit
:::

::: memory sound_memory_city_date_01
title: Booking the Way Back
description: You made the way back a little longer.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_city_date_01 ===
# scene: date
# title: Booking the Way Back
# background: milano_city_date_landmark
# speaker: narrator
The Galleria links two squares. In the middle of it, she didn't turn right or left. She turned back the way you came.
# speaker: heroine
On the way back, is it okay to say where I want to go?
# speaker: player
Where?
# speaker: heroine
The place we just passed. I wanted to talk to you in front of that shop, but we walked right past it.
This passage connects Piazza del Duomo and Piazza della Scala, right? Today I wanted to turn back halfway.
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
Shop lights passed between you two. She was still half a step ahead.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
She pulled your sleeve a little and pointed at the pillars back the way you came.
}

* [“Then let's rewind.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        That took a little courage. It's not something to joke about. Let's just go back.
    - else:
        # speaker: heroine
        My first time rewinding with my feet. If the lines are the same too, I'll miss my chance again, so change those, okay?
    }
    -> join_1

* [“Tell me here.” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        I want to remember the place too. Stay with me a little longer.
    - else:
        # speaker: heroine
        Thank you. Is it okay if it's not about famous sights?
    }
    -> join_1

* [“I have something to say too.” # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        Can I go first? I just opened my mouth.
    - else:
        # speaker: heroine
        Tell me that first... Oh, I gave you my turn again. Today I'm going first.
    }
    -> join_1

= join_1
# speaker: narrator
In the glass of a closed shop, your two reflections stood side by side. She gave one small nod to herself in the glass.
# speaker: heroine
After the trip, I want to meet on a day with no reason. I want a place like this, one we pass through just to see each other.

* [“I'll make up a reason.” # option: second_playful]
    # profile: playful
    # memory: sound_memory_city_date_01
    { romance_result == "negative":
        # speaker: heroine
        I said we don't need one. Even without a reason, I want to see you.
    - else:
        # speaker: heroine
        What will it be? Oh, now we're both making plans.
    }
    -> join_2

* [“Let's meet at the nearest station.” # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_city_date_01
    { romance_result == "negative":
        # speaker: heroine
        It's a little early to decide that. But I'm happy you asked.
    - else:
        # speaker: heroine
        Nice. Let's just decide who finds the other first.
    }
    -> join_2

* [“I'll come if you say you want to see me.” # option: second_bold]
    # profile: bold
    # memory: sound_memory_city_date_01
    { romance_result == "negative":
        # speaker: heroine
        It's lonely if it's always me. Let's do half and half.
    - else:
        # speaker: heroine
        I'll say it. But you say it too, okay?
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
She looked at the two of you in the shop glass, then started walking.
}
# speaker: narrator
This time she really turned toward home. The two in the glass turned at almost the same time.
-> END

::: date milano_rain_pause_01
kind: special
title: Sheltered Together by the Rain
description: At the Galleria entrance, how will you spend the short time before the umbrella opens?
min_romance_stage: 1
min_affection: 0
when: episodes milano >= 1
when: episode milano_galleria_episode
until: episode milano_last_supper_episode
reward_only_once: true
background: milano_city_date_landmark
repeatable: false
needs_deferred: false
choice_count: 1
effect_count: 1
:::

::: memory sound_memory_rain_pause_01
title: Sheltered Together by the Rain
description: You waited for the rain at the edge of the roof.
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_rain_pause_01 ===
# scene: date
# title: Sheltered Together by the Rain
# background: milano_city_date_landmark
# speaker: narrator
At the end of the Galleria, rain was falling only outside the glass roof. She took out her umbrella, but just before opening it, she held the handle again.
# speaker: heroine
If I open my umbrella now, our nice break from the rain ends in one second, right?
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She watched the rain falling in lines out there.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
She moved the closed umbrella to her hand farther from you. The hand between you was free now.
}

* [“I'll hold your umbrella for a minute.” # option: first_playful]
    # profile: playful
    # memory: sound_memory_rain_pause_01
    { romance_result == "negative":
        # speaker: heroine
        I won't open it, even if you don't hold it. I decided that myself.
    - else:
        # speaker: heroine
        Okay. The interest is one minute of listening to the rain together.
    }
    -> join_1

* [“I want to stay here a bit longer.” # option: first_honest]
    # profile: honest
    # memory: sound_memory_rain_pause_01
    { romance_result == "negative":
        # speaker: heroine
        Let's walk before the rain gets heavy. Not forever, okay?
    - else:
        # speaker: heroine
        Me too. We both look like we missed our time to go, but we really want to stay.
    }
    -> join_1

* [“Which sound on the roof do you like?” # option: first_attentive]
    # profile: attentive
    # memory: sound_memory_rain_pause_01
    { romance_result == "negative":
        # speaker: heroine
        Today I'd rather just listen, not compare.
    - else:
        # speaker: heroine
        The edge. Where the rain hits twice, on the glass and on the street.
    }
    -> join_1

= join_1
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
On the handle of the closed umbrella, the shadows of your fingers touched.
}
# speaker: narrator
People who stopped and people who walked on went their own ways. When she opened her umbrella, the rain was still light.
-> END

::: date milano_recovery_01
kind: special
title: Taking Turns to Speak
description: Away from the crowds in the Galleria, each of you says just one wish for today.
min_romance_stage: 1
min_affection: 0
when: episodes milano >= 1
when: rejected
when: date_since_rejection
reward_only_once: false
background: milano_city_date_landmark
repeatable: true
recovery: true
needs_deferred: false
choice_count: 1
effect_count: 1
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_recovery_01 ===
# scene: date
# title: Taking Turns to Speak
# background: milano_city_date_landmark
# speaker: narrator
At the edge of the Galleria, she stepped out of the flow of people. In a shop window, you two stood with a small gap between you.
# speaker: narrator
When you told her your feelings, her answer was no.
# speaker: narrator
Until now, you had both walked here almost without talking.
# speaker: heroine
# emotion: serious
If only one of us decides what to do today, the other can only say “okay.” Shall we each say one thing?
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
She quickly tried to read your face, then looked down at her own hands for a moment.
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
She pointed at the two of you in the window and called your name first.
}

* [“You first. Tell me yours.” # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        Me first again? Something small is fine. Today I want to hear yours too.
    - else:
        # speaker: heroine
        Today I'll walk to the square. That's mine, that's all. Now, your turn.
    }
    -> join_1

* [“My wish is a snack.” # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        Okay, you're hungry. I'd like a place where we can talk slowly.
    - else:
        # speaker: heroine
        Good. My wish is not eating standing up. Let's find a place for both.
    }
    -> join_1

* [“I don't want to rush to fill that silence.” # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        I think today is a day I want to chat. Let's do half and half.
    - else:
        # speaker: heroine
        Me too. Then let's be quiet for a bit, until the next pillar.
    }
    -> join_1

= join_1
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
Between you two, the first thing to reach out was her hand, pointing the way.
}
# speaker: narrator
After one pillar, she chose the pace herself. Next to her, there was room for one person.
-> END
