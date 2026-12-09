INCLUDE modules.ink
-> DONE

// ロディ・ガーデンのデート（噛み合いの選択は2回。2回目は、フマユーン廟の回を終えたかで別の場面になる）。
// 終えていれば、スレーシュと「大学の同級生」に再会する。終えていなければ、二人を知らないまま、胸に薔薇をさした老人を見かけるだけ。
// 後の道（スレーシュたちに会わない道）の二回目の噛み合いは、ミニゲーム「一緒に言う」（# minigame: say_together）。彼女の「せーの」に声を合わせ、そろい方で話が進む。
// 最初の噛み合いの後、ドゥベイが元・放送係として、駅の運休の知らせ方を話す（手がかり gt_delhi_clue_dubey_announcement を、デートを初めて終えたときに頭の # on_done: で渡す。デリーを発つ日の駅前の推理クイズの証拠になる）。

::: destination delhi_lodhi_garden
name: Lodhi Garden
description: A green space in a modern city that holds tombs and mosques of the Sayyid and Lodi dynasties.
background: gt_bg_delhi_lodhi_garden
:::

::: date gt_delhi_date_lodhi_garden
kind: normal
title: The Laughing Club's Secret
description: On the lawn between the tombs, you join the "laughing club" led by a former station announcer. Beyond the circle laughing for no reason, there is an old man with a rose pinned to his chest.
clear_title: Laughing for No Reason
clear_description: On the lawn between the tombs, you joined the "laughing club" led by a former station announcer. Told that you can laugh without a reason, {heroine_name} seemed to feel a little lighter.
min_romance_stage: 1
destination: delhi_lodhi_garden
reward_only_once: true
background: gt_bg_delhi_lodhi_garden
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_delhi_date_lodhi_garden_memory
title: The Laughing Club's Secret
description: The morning a fake laugh became real in a circle laughing for no reason. The rose on his chest, and the secret he can't tell.
:::

// 【3】
=== gt_delhi_date_lodhi_garden ===
# scene: date
# title: The Laughing Club's Secret
# when: count delhi_stories >= 1
# hint: After finishing one sight in Delhi
# on_done: clue gt_delhi_clue_dubey_announcement
# background: gt_bg_delhi_lodhi_garden
# speaker: narrator
On the lawns of Lodhi Garden, tombs more than five hundred years old sat here and there like big ornaments.
# speaker: narrator
People walking, people running, people reading newspapers on benches.
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_001
# photo: gt_album_d089 # photo_caption: Jogging between tombs five hundred years old
Everyone is jogging between the tombs. In Japan, that would be hard to imagine.
# speaker: narrator
Still, the tombs were there first. The park was built around them later, in the 1930s.
# speaker: narrator
Just then, in the middle of the lawn, a circle of about twenty people burst out laughing all at once.
# speaker: narrator
Clapping their hands, looking up at the sky, holding their stomachs. Nobody had told a joke.
# speaker: heroine
# emotion: surprised_big
# voice: gt_delhi_date_lodhi_garden_002
Huh, what? What was funny? Nobody said anything, right?
# speaker: narrator
# photo: gt_album_d090 # photo_caption: A circle of twenty people laughing for no reason # photo_with: gt_dubey
An old man with a white mustache in the middle of the circle noticed the two of you and waved you over. His voice was strong and carried well.
# speaker: gt_dubey
# unnamed
# voice: gt_delhi_date_lodhi_garden_dubey_001
Attention, passengers. A new laugh will be arriving shortly.
# speaker: gt_dubey
# cutin: name
# voice: gt_delhi_date_lodhi_garden_dubey_002
My name is Dubey. For thirty years, I made train announcements at a railway station.
# speaker: gt_dubey
# term: gt_term_laughter_club
# voice: gt_delhi_date_lodhi_garden_dubey_003
This is a club that meets to laugh. We laugh even without a reason. If you keep up a fake laugh, it turns into a real one.
# speaker: narrator
The people in the club believe this.
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_004
Ho, ho, ha, ha, ha. Clap your hands. Now, the phone laugh next. Pretend someone is calling you, and laugh into the receiver.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_lodhi_garden_003
It's hard to laugh without a reason... I can feel my face twitching.
* [You held an invisible phone to your ear and laughed with all your might. # option: phone_laugh]
    # profile: playful
    # memory: gt_delhi_date_lodhi_garden_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_delhi_date_lodhi_garden_004
        H-hey, you're too loud. Everybody is looking at us...
        # speaker: narrator
        # photo: gt_album_d091 # photo_caption: Laughing into an invisible phone
        Even so, the old man next to you started laughing along, and the laughter of the circle grew louder. After a little while, she laughed too, softly.
    - else:
        # speaker: narrator
        # emotion: happy
        # photo: gt_album_d091 # photo_caption: Laughing into an invisible phone
        The person on your imaginary call must have said something very funny. When you slapped your knee and rolled with laughter, she burst out first.
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_delhi_date_lodhi_garden_005
        Who are you talking to? No, I can't stop. It's not a fake laugh anymore.
    }
* [You decided to just watch from outside the circle. # option: watch_only]
    # profile: honest
    # memory: gt_delhi_date_lodhi_garden_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_lodhi_garden_006
        Just watching? ...I know it's embarrassing to do it alone.
        # speaker: narrator
        # photo: gt_album_d091 # photo_caption: Laughing into an invisible phone
        Her shoulders dropped a little, and she joined the circle alone. When you joined later, she made room next to her without a word.
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: gt_delhi_date_lodhi_garden_007
        Oh, just watching? That's not fair. Do you want only me to make funny faces?
        # speaker: narrator
        # emotion: happy
        # photo: gt_album_d091 # photo_caption: Laughing into an invisible phone
        She grabbed your arm and pulled you into the circle.
        # speaker: narrator
        The old man next to you patted your shoulder and started laughing without being asked. In the end, both of you were laughing.
    }
* [“Let's join together,” you said, holding out your hand. # option: join_hand]
    # profile: bold
    # memory: gt_delhi_date_lodhi_garden_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_delhi_date_lodhi_garden_008
        Oh, hands... no, it's okay. Let's do it side by side.
        # speaker: narrator
        # emotion: smile
        # photo: gt_album_d091 # photo_caption: Laughing into an invisible phone
        The hand you held out became a hand holding the invisible phone. As you laughed side by side, her voice slowly became real too.
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: gt_delhi_date_lodhi_garden_009
        Yes. I'm embarrassed alone, but with two of us, it's half the embarrassment.
        # speaker: narrator
        # emotion: happy
        # photo: gt_album_d091 # photo_caption: Laughing into an invisible phone
        Still holding hands, you each put an invisible phone to your ear.
        # speaker: narrator
        As you laughed at a phone with nobody on it, her laughter slowly became real.
    }
-
# speaker: narrator
When the laughter paused, Dubey came over to the two of you.
# speaker: heroine
# emotion: surprised
# voice: gt_delhi_date_lodhi_garden_027
You made train announcements at a station, right? Is that the voice that echoes on the platform? We're going to Agra by train soon.
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_012
That's right. Then, from your former announcer, a notice.
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_013
Announcements about cancellations and delays are made over the station's loudspeakers and on the station's notice boards.
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_014
Anyone who stops you outside the station and tells you the train is cancelled — as far as I know, that person is not from the station.
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_015
If you are unsure, please check at a counter inside the station, or call 139. ...That was the announcement.
# speaker: narrator
She whispered to you.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_date_lodhi_garden_028
# photo: gt_album_d092 # photo_caption: A notice from the former announcer # photo_with: gt_dubey
If it's said in an announcement, I don't think I'll forget it.
{ cond("done gt_delhi_main_humayun_tomb_battle"):
    -> suresh_again
- else:
    -> rose_stranger
}

= suresh_again
# speaker: narrator
# leave: gt_dubey
On the other side of the circle, there was an old man laughing louder than anyone. A red rose in his breast pocket. Next to him, a woman in a pale-colored sari.
Your eyes met. The old man's laugh stopped halfway. He was the former inspector who had questioned his niece and her classmate at Humayun's Tomb.
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_delhi_date_lodhi_garden_010
Suresh!
# speaker: gt_dubey
# leave: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_005
Now, the greeting laugh. Shake hands with everyone, and laugh instead of words.
# speaker: narrator
There was no escape. Suresh took her hand, laughing dutifully, and whispered quickly.
# speaker: gt_suresh
# voice: gt_delhi_date_lodhi_garden_suresh_001
# photo: gt_album_d093 # photo_caption: Shaking hands: “Nobody met anybody. Ha, ha” # photo_with: gt_suresh gt_dubey
Ha, ha, ha. ...Today too, nobody met anybody. Ha, ha.
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_011
Ha, ha... Yes. Ha.
# speaker: narrator
It was the line they had all agreed on at Humayun's Tomb.
# speaker: narrator
# photo: gt_album_d094 # photo_caption: At the edge of the group photo, a face behind a newspaper # photo_with: gt_dubey gt_suresh gt_meena
At the end of the meeting, Dubey took a group photo.
# speaker: narrator
He asked for the two of your numbers, saying he would send it to the new members too.
# speaker: narrator
At the edge of the photo, Suresh was hiding his face behind a newspaper.
# together: gt_suresh gt_meena
Then, as if giving up, he came over with the woman.
# speaker: gt_suresh
# voice: gt_delhi_date_lodhi_garden_suresh_002
This is Mina. A university classmate. ...She laughs here twice a week. For health. Strictly for health.
# speaker: gt_meena
# cutin: name
# voice: gt_delhi_date_lodhi_garden_meena_001
This man never laughed once in the classroom forty years ago. You two have seen something amazing.
# speaker: gt_suresh
# voice: gt_delhi_date_lodhi_garden_suresh_003
If my family finds out, all my relatives will know before dinner. They'll laugh and say, what are you doing at your age?
# speaker: narrator
# emotion: surprised
She widened her eyes for just a moment. In the tomb's garden, his niece Mehr had said almost the same thing.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_date_lodhi_garden_012
I don't think Mehr would laugh.
# speaker: gt_suresh
# voice: gt_delhi_date_lodhi_garden_suresh_004
Why can you say that so surely?
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_013
I can't say why. It's not mine to tell. ...But I think she wouldn't laugh.
# speaker: narrator
Suresh looked at her face for a long time. They were the eyes that had spotted reports that didn't add up for thirty-five years.
* [“We haven't met anyone today either.” # option: keep_secret]
    # profile: attentive
    # set: gt_delhi_suresh_kept_secret
    { romance_result == "negative":
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_005
        Good. No errors in the report.
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_lodhi_garden_014
        ...Is that really okay?
        # speaker: narrator
        # leave: gt_suresh
        # leave: gt_meena
        Her small voice didn't reach the two of them walking toward the east gate.
    - else:
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_006
        Good. No errors in the report.
        # speaker: narrator
        # leave: gt_suresh
        # leave: gt_meena
        Suresh fixed the rose on his chest with his fingers and walked to the east gate beside Mina. Even after the laughing club, his back looked a little proud.
    }
    # speaker: narrator
    You walked across the empty lawn together. When you sat on the steps of a big domed tomb, the stone in the shade was still a little cool.
* [“Why not send the laughing club photo to Mehr?” # option: suggest_tell]
    # profile: bold
    # set: gt_delhi_suresh_encouraged
    { romance_result == "negative":
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_007
        I don't recall asking you for guidance on my reports.
        # speaker: gt_meena
        # voice: gt_delhi_date_lodhi_garden_meena_002
        Now, now. ...I think it's a good idea.
    - else:
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_008
        Me? Of my own accord? ...That is what you call a voluntary disclosure.
        # speaker: gt_meena
        # voice: gt_delhi_date_lodhi_garden_meena_003
        It's a good idea. We finally met after forty years, and it's enough of hiding.
    }
    # speaker: narrator
    Suresh took out his phone and froze for a while, with the group photo open. We don't know whether he sent it.
    # speaker: gt_suresh
    # voice: gt_delhi_date_lodhi_garden_suresh_009
    I'll let you know the result through the laughing club.
    # speaker: narrator
    # leave: gt_suresh
    # leave: gt_meena
    That was all he said, and he went home.
    # speaker: narrator
    You walked across the empty lawn together. When you sat on the steps of a big domed tomb, the stone in the shade was still a little cool.
* [“What do you think, Mina?” you asked. # option: ask_meena]
    # profile: honest
    # set: gt_delhi_suresh_kept_secret
    { romance_result == "negative":
        # speaker: gt_meena
        # voice: gt_delhi_date_lodhi_garden_meena_004
        Don't make me decide. That is his report.
        # speaker: narrator
        Suresh cleared his throat once instead of answering.
        # speaker: narrator
        # leave: gt_meena
        # leave: gt_suresh
        You walked across the empty lawn together. When you sat on the steps of a big domed tomb, the stone in the shade was still a little cool.
    - else:
        # speaker: gt_meena
        # voice: gt_delhi_date_lodhi_garden_meena_005
        It's for him to decide. But until he decides, I'll laugh with him.
        # speaker: narrator
        Instead of answering, Suresh laughed once, just a little.
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_010
        ...Ha.
        # speaker: narrator
        Probably, it was the real one.
        # speaker: narrator
        # leave: gt_suresh
        # leave: gt_meena
        You walked across the empty lawn together. When you sat on the steps of a big domed tomb, the stone in the shade was still a little cool.
    }
- -> two_of_us

= rose_stranger
# speaker: narrator
# leave: gt_dubey
On the other side of the circle, there was an old man laughing louder than anyone. A red rose in his breast pocket. Next to him, a woman in a pale-colored sari.
# speaker: narrator
After the meeting ended, the old man and the woman in the sari left through separate gates, as if avoiding people's eyes.
# speaker: heroine
# reaction: heroine,teasing,heart
# voice: gt_delhi_date_lodhi_garden_015
# photo: gt_album_d095 # photo_caption: An old man with a rose, and separate gates
Did you see? That old man had a rose on his chest. A date, maybe. They even go home separately, they're serious.
# speaker: narrator
Dubey stood in front of the two of you. At the end of the meeting, he said, he always asks the new members for one thing.
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_016
Say my catchphrase in a loud voice. “Passengers, may I have your attention.”
# speaker: gt_dubey
# local_word: gt_delhi_word_yatrigan
# local_word: gt_delhi_word_kripya
# voice: gt_delhi_date_lodhi_garden_dubey_017
In Hindi, please. Yatrigan, kripya dhyan dein.
# speaker: heroine
# local_word: gt_delhi_word_dhyan
# voice: gt_delhi_date_lodhi_garden_016
Y-Yatrigan, kripya dhyan dein.
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_007
Too small. A station is big. Make it reach the farthest platform.
// 二回目の噛み合いの代わりに、ミニゲーム「一緒に言う」（2026-11-16。前は「一緒に言おう」を選んだときだけ遊んだ）。
// 彼女の「せー」「の」の次の拍で、主人公が「言う」を押す。大きさではなく、出だしのタイミングを合わせる（2026-11-13 ユーザー判断）。
// ゲームの結果と同じ ID の選択肢をゲームが選ぶ（噛み合いはここで1回）。結果の後は、ドゥベイの「合格」へ合流する。
# speaker: narrator
# photo: gt_album_d096 # photo_caption: “Yatrigan, kripya...” said on “ready, go” # photo_with: gt_dubey
She tugged your sleeve. Together, she said, only with her lips. When you nodded, she nodded back a little.
{ romance_result == "negative":
    # speaker: heroine
    # emotion: worried
    # voice: gt_delhi_lodhi_garden_say_together_001
    Okay. Then on “ready, go.” ...Even if my voice is small, don't laugh.
- else:
    # speaker: heroine
    # emotion: happy
    # voice: gt_delhi_lodhi_garden_say_together_002
    Yes, with two of us it might reach. I'll say “ready, go,” and you come in right after.
}
# speaker: narrator
# minigame: say_together auto together art.lawn gt_img_delhi_lodhi_lawn
She took a small breath and looked at you.
* [Voices together: your voices matched on the beat after the count. # option: together]
    # profile: playful
    { romance_result == "negative":
        # speaker: narrator
        The start matched perfectly. Your voices reached the tomb across the lawn. But most of what reached it was your voice.
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_delhi_date_lodhi_garden_017
        ...About ninety percent of that was your voice.
    - else:
        # speaker: narrator
        The start matched exactly. Your voices reached the tomb across the lawn.
        # speaker: narrator
        Walkers turned around, and young joggers laughed as they ran.
        # speaker: heroine
        # reaction: heroine,happy,music
        # voice: gt_delhi_lodhi_garden_say_together_003
        Together! That was perfect, wasn't it?
    }
* [Voices together: you spoke before the signal. # option: early]
    # profile: provocative
    # speaker: narrator
    Only your voice jumped out first. One voice crossed the lawn, and hers came chasing a little later.
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_delhi_lodhi_garden_say_together_004
        What, already? ...I got left behind.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_delhi_lodhi_garden_say_together_005
        You're early! I said “right after.” Heh, you said it all by yourself.
    }
    # speaker: gt_dubey
    # voice: gt_delhi_date_lodhi_garden_dubey_008
    The train just now left earlier than scheduled. One passenger missed it.
* [Voices together: she spoke first, and you followed. # option: late]
    # profile: honest
    # speaker: narrator
    On the beat after the count, only her voice came out first. Your voice came chasing after.
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: gt_delhi_lodhi_garden_say_together_006
        Just now, only my voice came out first. ...I'm embarrassed.
    - else:
        # speaker: heroine
        # emotion: surprised_big
        # voice: gt_delhi_lodhi_garden_say_together_007
        You're late! For a moment, I was shouting alone.
        # speaker: narrator
        # emotion: happy
        Even as she said it, she was laughing.
    }
    # speaker: gt_dubey
    # voice: gt_delhi_date_lodhi_garden_dubey_009
    The following train will arrive a little late.
* [Voices together: you didn't speak, and she said it alone. # option: silent]
    # profile: attentive
    # speaker: narrator
    On the beat after the count, only her voice rang across the lawn. Your mouth stayed open and didn't move.
    { romance_result == "negative":
        # speaker: narrator
        The last “dein” was almost impossible to hear. She slowly turned to you.
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_lodhi_garden_say_together_008
        ...I said together, didn't I?
    - else:
        # speaker: narrator
        She finished it to the end, then slowly turned to you.
        # speaker: heroine
        # emotion: teasing
        # voice: gt_delhi_lodhi_garden_say_together_009
        Were you silent on purpose?
        # speaker: heroine
        # reaction: heroine,happy,music
        # voice: gt_delhi_lodhi_garden_say_together_010
        Honestly. ...But I did it. By myself, to the end.
    }
    # speaker: gt_dubey
    # voice: gt_delhi_date_lodhi_garden_dubey_010
    Attention, please. One train has been cancelled.
-
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_018
You pass. After I retired, I had nobody to talk to every day.
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_019
So I started this club. A voice needs somewhere to go.
# speaker: narrator
# leave: gt_dubey
You walked across the empty lawn together. When you sat on the steps of a big domed tomb, the stone in the shade was still a little cool.
-> two_of_us

= two_of_us
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_023
Hey, I'll try that again. A laugh without a reason.
# speaker: narrator
# emotion: serious
She said it with a straight face.
# speaker: heroine
# emotion: serious
# voice: gt_delhi_date_lodhi_garden_024
# photo: gt_album_d097 # photo_caption: On the steps of the domed tomb, a straight-faced “Ha, ha, ha”
Ha, ha, ha.
# speaker: narrator
# emotion: happy
On the third one, she burst out herself.
# speaker: heroine
# emotion: happy
# voice: gt_delhi_date_lodhi_garden_025
No good. Alone, I'm just a strange person. Maybe a laugh without a reason can't be done unless you're with someone.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_date_lodhi_garden_029
When someone tells me it's okay to laugh without a reason, I feel a little lighter.
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_030
I think I always looked for a reason to laugh before I laughed.
-> END
