INCLUDE modules.ink
-> DONE

// ダルセナ（都市フィナーレの会場）の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 都市フィナーレ（travel/milano.json の milano_finale の地点 p_darsena）の前の「ダルセナの一音」、フィナーレ、告白のデートと「待って」の後の彼女の返事
// （どちらも地図の出来事がダルセナにある）と、エピローグ。

// 道中交流「ダルセナの一音」（knot の名前 milano_darsena_tino）。都市フィナーレの前（# at: finale milano、# priority: -1）。
// 城でピックを持たずにティノに会い（flag milano_tino_needs_pick）、その後ドゥオモでノラの青いピックをもらって、まだ持っているときだけ起こる。
// 城を先に回ったときの小さな回収。渡す・持っておくのどちらでも完了する。
// リヴィオは出さない。フィナーレのクイズの題材（港・大理石・洗い場・椅子・人数の制限）には触れない。土地の事実は言わない（# sources: none）。
=== milano_darsena_tino ===
# scene
# title: One Note at the Darsena
# at: finale milano
# priority: -1
# when: flag milano_tino_needs_pick
# when: item blue_pick held
# person: milano_tino
# sources: none
# background: milano_darsena_finale
# speaker: narrator
Halfway down the steps by the water sat a boy with a small guitar on his knees. It was Tino from the castle courtyard. He was playing with his thumb again today.
# speaker: milano_tino
Oh, you're the castle people. ...There's the sound of water here, so nobody notices when I make a mistake.
# speaker: narrator
In your pocket, the corner of the blue pick touched your finger.
# speaker: narrator
When you took it out, {heroine_name} leaned in to look.
# speaker: heroine
# item_out: blue_pick
Hey, look at this. It's the same shape as the mark in that case.

* [Here, this is yours. # option: give]
    # give: blue_pick milano_tino
    # speaker: narrator
    Tino held the pick in his fingertips and played just one string. The sound went out across the water.
    # speaker: milano_tino
    ...It goes a little farther than my thumb.
    # speaker: heroine
    I'm so glad we got to hear that first note.
    -> END

* [I'll keep it a little longer. # option: keep]
    # speaker: narrator
    The pick went back into your pocket. Tino didn't seem to mind. He went back to playing with his thumb.
    # speaker: heroine
    I thought we could give it to him, you know. ...But if that's your choice, keep it safe until the end of the trip.
    -> END

::: episode milano_finale
kind: city_finale
battle: milano_city_boss_01
when: episode milano_duomo_episode
when: episode milano_galleria_episode
when: episode milano_last_supper_episode
when: episode milano_castello_episode
when: done milano_brera_c01
when: done milano_la_scala_b01
epilogue_story: milano_epilogue
title: Who Gets These Ten Seconds?
description: A little radio show starts at the Darsena. He asks you to choose just one sound from your trip.
clear_title: Milan: City Clear
clear_description: The show is over. The two of you can still decide when to leave the water.
:::

::: battle milano_city_boss_01
scope: city_finale
city: milano
title: Who Gets These Ten Seconds?
description: A little radio show starts at the Darsena. He asks you to choose just one sound from your trip.
enemy_name: Livio
enemy_title: A Broadcaster with Only Ten Seconds
enemy_description: He is editing the last part of his traveling radio show. He's afraid silence will sound like a broadcasting mistake.
quiz: milano_finale_quiz
background: milano_darsena_finale
:::

// ───── 都市フィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
=== milano_city_boss_01 ===
# scene: battle
# background: milano_darsena_finale
# speaker: narrator
On the bank of the Darsena stood a folding chair and a small transmitter. Livio sat in the chair with bread crumbs on his lap and raised one hand.
# speaker: narrator
It was the man who recorded sounds under a cloth in Piazza del Duomo.
# speaker: enemy
# cutin: name
# reaction: heroine,surprised
One slot just opened up. Ten seconds. What would you play for people who don't know Milan?
# speaker: heroine
Can I ask something first? Who is listening, and where?
# speaker: enemy
A small internet radio show. One person on the way home from work, one person making dinner. The rest, I don't know. We drop in on strangers' dinners.
# speaker: player
Then maybe no growling stomach sounds.
# speaker: enemy
I saved that one for the morning show.

::: quiz milano_finale_q1
difficulty: easy
question: What did the Darsena give Milan before people started to go there for evening walks?
answer: A place for opera outside.
answer: A port where canals meet.
answer: A pool for baptism.
correct: 2
hint: On this shore today, what would people have waited for long ago?
right: The Darsena, where two canals meet, is the old port. Today people gather here in the evening.
wrong: A stage or a pool for baptism doesn't explain what this water was really for. The Darsena, where two canals meet, is the old port. Today people gather here in the evening.
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
So long ago, people waited by the water for boats and their loads.
- else:
# speaker: heroine
That walking path used to be a port. The people waiting on the bank had another job, too.
}
# speaker: narrator
Bicycle bells mixed with footsteps along the bank. Livio pointed his mic at the water.
# speaker: enemy
With just the water, I can't record what this place was used for.
# speaker: heroine
Even the square had people underground. Your first ten seconds only looked up, didn't they?

::: quiz milano_finale_q2
difficulty: medium
question: What did boats carry on the canals to the place where they built the Duomo?
answer: Marble for the cathedral.
answer: Frames for the glass arcade.
answer: Seats for the boxes of the theatre.
correct: 1
hint: A load that linked the water and the square as part of the same day's work.
right: Marble for building the cathedral came through these canals to the center of the city.
wrong: The sources don't talk about iron frames or theatre chairs. Marble for building the cathedral came through these canals to the center of the city.
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
Stone traveled too, from here to that square.
- else:
# speaker: heroine
The boats carried stone for the cathedral. The water here took the weight of that square.
}
# speaker: heroine
I'd love to hear the voices of the people unloading, if you had them on tape.
# speaker: enemy
I can't say a sound is there when it isn't. But if you say it, the listeners can imagine it.
# speaker: narrator
He held out the mic, but she didn't take it yet.

::: quiz milano_finale_q3
difficulty: easy
question: Why can only a small number of people go into the old dining hall at one time?
answer: So there is space for the friars to eat there today.
answer: So people in the street cannot see the painted figures.
answer: To help protect a wall painting that is easily damaged.
correct: 3
hint: Think about what stays in the room with the painting after people have looked at it.
right: To keep the painting safe and still let people see it, the number of visitors and their time inside are limited.
wrong: The reason is not the number of seats at a table still in use, or people looking in from the street. To keep the painting safe and still let people see it, the number of visitors and their time inside are limited.
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
Even the short viewing time had a reason. It protects the painting.
- else:
# speaker: heroine
They take people in for a short time each to protect the painting. Those three seconds, I'll keep for myself.
}
# speaker: narrator
She listened, alone, to the three seconds she recorded after leaving the old refectory. She didn't delete them or give them to anyone. She put her phone back in her bag.
# speaker: heroine
Keeping a sound and letting people hear it are different things, aren't they?
# speaker: enemy
Too bad for a radio guy. But it belongs to you.

::: quiz milano_finale_q4
difficulty: medium
question: In the early years of La Scala, why could people dance on the floor in front of the stage?
answer: The boxes could go down onto the stage.
answer: People could take the seats away.
answer: The orchestra played outside the building.
correct: 2
hint: Stand, sit, dance. The way the floor is used changes.
right: Because the seats on the main floor could be moved, the floor was also used for things other than shows, like dances.
wrong: Nothing says the boxes moved up and down, or that music was played outside. Because the seats on the main floor could be moved, the floor was also used for things other than shows, like dances.
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
Clear the floor, and the listeners turn into dancers.
- else:
# speaker: heroine
Not the boxes, but the chairs down on the main floor that can move. Put them away, and you can dance right there.
}
# speaker: narrator
Livio got up from his chair and gave her his seat. Bread crumbs fell from his pocket.
# speaker: narrator
She sat down and lightly tapped the leg of the folding chair with her finger.
# speaker: heroine
# emotion: smile
Can I talk about this on the live show?
# speaker: enemy
# reaction: heroine,teasing
Chair talk is fine. Bread talk, and you pay me a sponsor fee.
# speaker: narrator
She burst out laughing. The switch wasn't on yet.

::: quiz milano_finale_q5
difficulty: easy
question: In Vicolo dei Lavandai, what can you still see from the work people did there?
answer: A stone tub for washing clothes.
answer: A stone table for cutting marble.
answer: A stone counter for selling tickets.
correct: 1
hint: By the same water where people loaded boats, what were other people doing?
right: You can still see the stone basins where people washed clothes for work.
wrong: It's not a table for cutting stone or a place to sell boat tickets. You can still see the stone basins where people washed clothes for work.
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
In the sound of the water, I feel like I can see the hands of the people who worked here.
- else:
# speaker: heroine
Stone doesn't always mean a tool for loading boats. In that little lane, the job was washing clothes.
}
# speaker: narrator
Livio's fingers went down: three, two, one. She turned to the water and held the mic.
# speaker: heroine
I'm at the Darsena in Milan. Next to me is someone who walked all the way here with me. ...Please listen, just for a little while.
# speaker: narrator
The rest of the ten seconds was the sound of water hitting the bank. Livio put his hand down. No one spoke right away.
# speaker: enemy
If it were me, I'd have put a song in that gap.
# speaker: heroine
I know. That's why today, I was the one holding it.
# speaker: narrator
When she gave the mic back, there was a net pattern on her palm from holding it.
{ battle_score >= 3:
# speaker: enemy
You name the show.
# speaker: heroine
“Ten Seconds of Milan.” Next time, can I just be a listener?
- else:
# speaker: enemy
Will you listen to my show again? Sometimes I get the place wrong.
# speaker: heroine
Then I'll write in to the show. Without my name.
}
-> END

::: date milano_confession_01
kind: confession
title: Halfway Across, She Turns to You
description: A night in the Navigli. Before crossing the bridge, you put into words the relationship you want to keep after the trip.
min_romance_stage: 2
min_affection: 0
when: episodes milano >= 1
reward_only_once: true
background: milano_night_landmark
repeatable: false
needs_deferred: false
choice_count: 1
effect_count: 1
:::

::: memory milano_confession_promise
title: Halfway Across
description: Halfway across a bridge in the Navigli, she turned to you. Before you reached the other side, you put your feelings into words.
:::

// デート（本筋）「橋の途中で、こちらを向く」。romance/date_catalog.json の milano_confession_01 の storyId がこの knot を指す（地図の出来事はダルセナ、場面はナヴィリオの橋）。
// 2026-11-13 に 1場面1ファイル（stories/dates/milano_date_confession.ink）から移した。
// 告白のデートでは噛み合いの札（# profile:）と関係値の札を書かない。返事は、デートを始めたときにゲームが関係状態から決めた confession_result で分ける。
// 告白のデートは、ほかのデートと同じく1回だけ（2026-11-13。返事にかかわらず思い出になり、保留・拒否の後も同じ告白をもう一度選べない）。
// 「待って」の後は、ガッレリアの「今日は返事をしない日」の次の日以降に、彼女から返事をする（下の milano_answer_01）。
// どの選択肢でも思い出 milano_confession_promise（橋の途中で告白したこと）を残す。マウリツィオ教会のデートを遊んでいれば、待ち合わせの話を一言足す。
=== milano_confession_01 ===
# scene: date
# title: Halfway Across, She Turns to You
# background: milano_night_landmark
# speaker: narrator
Even before you stepped onto the bridge, you had opened your mouth a few times, then closed it again.
# speaker: narrator
Halfway up the bridge over the Navigli, she stopped first. She wasn't looking at the canal. She was looking at you.
# speaker: heroine
You were about to say something, right? I want to hear it before we get across.
{ cond("date milano_maurizio_date_sound"):
    # speaker: heroine
    I thought so at San Maurizio too, when we looked around on our own and met up again. I really like meeting up with you.
}
* [“I want to keep seeing you, as a couple.” # option: as_lovers]
    # memory: milano_confession_promise
    # speaker: narrator
    She took a breath and let go of the railing.
* [“I like you. How do you feel?” # option: ask_her_heart]
    # memory: milano_confession_promise
    # speaker: narrator
    She nodded just once. It was a small move that said she had heard the question.
* [“I want you in my plans after we go home. Will you go out with me?” # option: after_the_trip]
    # memory: milano_confession_promise
    # speaker: narrator
    The crowd in front of you thinned out. She didn't start to cross. She stayed where she was.
-
{
- confession_result == "accepted":
    # speaker: heroine
    # emotion: shy
    Yes. I want to be together. I've been thinking about what time we'll meet tomorrow for a while now.
    # speaker: player
    What time?
    # speaker: heroine
    # emotion: teasing
    I'll talk about that with my partner. ...That's you, by the way.
    # speaker: narrator
    She reached out her hand first. When your fingers met, the two of you finally crossed the second half of the bridge.
- confession_result == "deferred":
    # speaker: heroine
    I'm really happy. That's why I want you to wait. I don't want to say “yes” just because of the moment. I want to think a little more, in my own words.
    # speaker: player
    Okay. Can we still meet tomorrow, like normal?
    # speaker: heroine
    Yes. That much I can answer right now. I want to see you, like normal.
    # speaker: narrator
    She was the first to step forward. Under the bridge, the water hit the stone just once.
- else:
    # speaker: heroine
    # emotion: serious
    I can't see you as a couple right now. If I don't say it clearly, I'll only keep you waiting.
    # speaker: player
    Thank you for telling me. ...I'll rest here for a bit.
    # speaker: heroine
    Okay. I'll be on the other side of the bridge.
    # speaker: narrator
    Not right next to you, but where you could still see her, she turned toward the canal.
}
-> END

::: date milano_answer_01
kind: answer
title: The Day for an Answer
description: After the night you decided not to answer. At the Darsena by day, she begins by talking about a street name.
min_romance_stage: 2
min_affection: 0
when: date milano_reassurance_01
when: time day
reward_only_once: true
background: milano_darsena_finale
repeatable: false
needs_deferred: true
choice_count: 1
effect_count: 1
:::

::: memory milano_answer_memory
title: A Rope Pulled from the Shore
description: In front of a street sign at the Darsena, she gave you her answer in her own words.
:::

// デート「今日は返事をする日」：「待って」の後の、彼女の返事（kind: answer。2026-11-13 のユーザー判断「彼女から返事をする場面を足す」）。
// romance/date_catalog.json の milano_answer_01 の storyId がこの knot を指す（地図の出来事はダルセナ）。
// ミラノ編は1都市で、告白のデートは1回なので、「待って」の後に告白し直す場面がない。そこで、彼女から返事をする（主人公はもう一度告白しない）。
// 地図に出るのは、「待って」と言われ（JSON の needsDeferred）、ガッレリアの「今日は返事をしない日」（milano_reassurance_01）を遊んだ後の昼
// （JSON の when）。「今日は返事をしない日」は夜だけ出るので、返事は早くてもその次の日になる（「今日はしない」と言った日には言わない）。
// エピローグの前でも後でも出る（エピローグは街歩きか夜の画面から読むので、先に休めば必ず間に合う）。
// 返事は、デートを始めたときの関係の値で決まる（confession_result：告白が成立する条件を満たせば accepted、満たさなければ rejected。
// 乱数では決めず、もう一度「待って」にもならない）。噛み合いの札（# profile:）と関係値の札は書かない。
// 選択は、返事を聞いた後の主人公の返し（1回。choiceCount）。交際が始まる道だけ、思い出 milano_answer_memory を残す。
// 場所：ダルセナから運河沿いに延びる通り Alzaia Naviglio Grande の入口。alzaia は「水路で舟を岸から引く綱」と「その引き道」
// （Treccani「alzaia」）。市内の区間は、昔は舟を綱で上流へ引いた二本の引き道に沿う（italia.it「Naviglio Grande」ドイツ語版）。どちらも2026-11-13に確認。
// 港・大理石・洗い場はフィナーレのクイズの答えなので、ここでは言わない。フィナーレの後なら、ラジオの十秒を一言。
=== milano_answer_01 ===
# scene: date
# title: The Day for an Answer
# background: milano_darsena_finale
# speaker: narrator
At midday, the sky was in the water of the Darsena. A few people sat here and there on the steps by the water.
She stopped at the start of the street along the canal and pointed at the sign on the corner.
# speaker: heroine
“Alzaia Naviglio Grande.” I looked up this name after that day.
# speaker: heroine
An alzaia is a rope for pulling boats from the bank. Long ago, boats going up against the current were pulled with ropes from this road.
# speaker: heroine
# emotion: serious
On the bridge, I said “wait” because I didn't want the current to carry me into a “yes.”
# speaker: heroine
I didn't want to be carried along. I wanted to pull myself there.
# speaker: heroine
# reaction: heroine,teasing
...Okay, that was me trying to sound cool. But I really did feel that way.
{ cond("episode milano_finale"):
    # speaker: heroine
    When I talked on the radio for ten seconds, I think I understood. When you really use your voice, it's yours.
}
# speaker: heroine
At the Galleria, I said I wouldn't answer that day. So today, I will. And I'll be the one to say it.
{ confession_result == "accepted":
    -> yes
- else:
    -> not_now
}

= yes
# speaker: heroine
# emotion: shy
I want to go out with you. As a couple. I want to see you after we go home, too.
# speaker: player
...That wasn't just the moment talking?
# speaker: heroine
# reaction: heroine,teasing
If it were the moment, it wouldn't take this long, right? This is an answer I pulled here myself.
* [“I'm glad I waited.” # option: worth_waiting]
    # memory: milano_answer_memory
    # speaker: heroine
    # emotion: smile
    It's funny for me to say it, since I made you wait... but I'm glad I waited too. I found my own words.
* [“Let's plan tomorrow together.” # option: plan_tomorrow]
    # memory: milano_answer_memory
    # speaker: heroine
    # emotion: smile
    Okay. I'll pick tomorrow's breakfast. The next one is yours. We take turns.
* [“Say it one more time.” # option: say_again]
    # memory: milano_answer_memory
    # speaker: heroine
    # reaction: heroine,teasing
    I wanted you to remember it the first time. ...I want to go out with you. There. I should have recorded that, huh?
-
# speaker: narrator
When you took her hand, she walked under the sign and along the canal. Like pulling a rope, she walked just a little ahead.
-> END

= not_now
# speaker: heroine
# emotion: serious
I can't be your girlfriend right now. No matter how many times I thought about it, I came back to that.
# speaker: heroine
You waited for me, and I'm sorry. This is my answer. I won't hide it in soft words.
# speaker: player
...Okay.
# speaker: heroine
Walking with you on this trip was really fun. That's separate from my answer. I want to keep it.
* [“Thank you for saying it in your own words.” # option: thank_her]
    # speaker: heroine
    Mm. If I answered with borrowed words, I thought it would be rude to you.
* [“I'm going to walk by the canal alone for a bit.” # option: walk_alone]
    # speaker: heroine
    Okay. I'll sit here on the steps. When you come back, let's start with normal talk.
* [“Can we still meet tomorrow, like normal?” # option: see_you_tomorrow]
    # speaker: heroine
    # emotion: smile
    Yes. That hasn't changed since I answered on the bridge. I want to see you, like normal.
-
# speaker: narrator
The sky in the water shook a little in the wind, then went still again.
-> END

// エピローグ。フィナーレのエピソードの欄の epilogue_story がこの knot を指す。放送の後のダルセナ。
=== milano_epilogue ===
# scene: epilogue
# background: milano_darsena_finale
# speaker: narrator
At the Darsena, after the show, she opened her left hand. The net pattern on her palm was gone now.
# speaker: player
When did you decide to do the talking yourself at the end?
# speaker: heroine
When he gave me his chair. I sat down, and I could hear the water so well.
{
- ending_reached:
# speaker: heroine
# emotion: shy
When we get home, let's listen to it together. Does a girlfriend's voice sound like a stranger's on a recording? I want to find out.
- romance_stage >= 3:
# speaker: heroine
# emotion: teasing
Did you want to record what we just said, too? If you ask me again, I might give a different answer.
- romance_stage == 2:
# speaker: heroine
# emotion: smile
Next time, tell me a sound you like. I'll stay quiet for ten seconds.
- else:
# speaker: heroine
Right now, I'd like to walk a little, without a mic. Will you come with me?
}
# speaker: narrator
Her jacket sleeve rubbed and made a soft sound. She didn't hold her sleeve still.
-> END
