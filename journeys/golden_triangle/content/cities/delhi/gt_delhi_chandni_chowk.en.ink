INCLUDE modules.ink
-> DONE

// チャンドニー・チョークのデート（二人きり。噛み合いの選択は2回）。
// 「チャンドニー」の名の由来はデリーのフィナーレの答えなので、ここでは言わない。
// 二人分の皿の代金は、頭の # on_done: で払う（選択のない買い物。2026-11-16 からゲームで二人とも食べるので二皿分）。腹を壊した夜と翌朝は gt_delhi_inserts.ink【4】。
// 一回目の噛み合いは、ミニゲーム「ゴルガッパの勝負」（結果で、前の3択の道の台詞へつなぐ。下の注）。

::: destination delhi_chandni_chowk
name: Chandni Chowk
description: A modern pedestrian shopping area, rebuilt, with roots in the 17th-century Shahjahanabad.
background: gt_bg_delhi_chandni_chowk
:::

::: date gt_delhi_date_chandni_chowk
kind: normal
title: Until You Say “Bas”
description: At a golgappa stall, the seller's hands never stop. She can't say "enough."
clear_title: The Last One
clear_description: You compared golgappas at the stall and learned "bas (enough)" together. What happens to the last one, you find out at night.
min_romance_stage: 1
destination: delhi_chandni_chowk
reward_only_once: true
background: gt_bg_delhi_chandni_chowk
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_delhi_date_chandni_chowk_memory
title: Until You Say “Bas”
description: The hands of the stall that never stop, and the "enough" in the name of a vehicle. Green water, sour and spicy.
:::

// 【3】
=== gt_delhi_date_chandni_chowk ===
# scene: date
# title: Until You Say “Bas”
# when: count delhi_stories >= 1
# hint: After finishing one sight in Delhi
# on_done: money -80
{ cond("time night"):
    # background: gt_bg_delhi_chandni_chowk_night
    # tint: off
    # speaker: narrator
    # photo: gt_album_d043 # photo_caption: The alley under the ball of yarn wires
    Even after sunset, the alleys of Chandni Chowk don't sleep.
    # speaker: narrator
    Overhead, the wires were tangled like a black ball of yarn. Under bare bulbs, oil in a big pot kept sizzling.
- else:
    # background: gt_bg_delhi_chandni_chowk
    # speaker: narrator
    # photo: gt_album_d043 # photo_caption: The alley under the ball of yarn wires
    The alleys of Chandni Chowk are dim even in the daytime.
    # speaker: narrator
    Overhead, the wires were tangled like a black ball of yarn, and under them, oil in a big pot kept sizzling.
}
# speaker: narrator
# term: gt_term_dona
There was a stall with a crowd. Everyone held a small bowl made of pressed leaves, standing in a half circle in front of the man at the stall.
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: gt_delhi_date_chandni_chowk_001
Look. Those people eat the round things in one bite. Is there water inside?
# speaker: narrator
# term: gt_term_golgappa
Golgappa. The man poked a hole with his thumb, filled it with a little potato, and dipped it in sour, spicy green water.
# speaker: narrator
Then he placed them in the customers' bowls, one by one.
# speaker: heroine
# voice: gt_delhi_date_chandni_chowk_002
I want to try. Just one. No, one plate.
# speaker: narrator
The moment she got her bowl, the first one was placed in it. She made up her mind and put the whole thing in her mouth.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_delhi_date_chandni_chowk_003
# photo: gt_album_d044 # photo_caption: The first one: “It broke in my mouth!” # photo_with: gt_delhi_chandni_vendor
Sour, spicy, yummy! It broke in my mouth!
# speaker: narrator
Before she finished her comment, the second one came. Before she swallowed, the third.
# speaker: narrator
The man at the stall wasn't looking at his customers. Only his hands moved, exactly and without a break.
# speaker: narrator
# emotion: smile
# photo: gt_album_d045 # photo_caption: Teary eyes, politely nodding # photo_with: gt_delhi_chandni_vendor
The fourth. The fifth. With teary eyes, she kept nodding and smiling politely. Her mouth was so full she couldn't say anything.
A man standing next to her said something short.
# speaker: gt_delhi_chandni_customer
# local_word: gt_delhi_word_bas
# voice: gt_delhi_date_chandni_chowk_delhi_chandni_customer_001
Bas.
# speaker: narrator
# leave: gt_delhi_chandni_customer
# photo: gt_album_d046 # photo_caption: A hand that stops at “bas” # photo_show: small # photo_with: gt_delhi_chandni_customer gt_delhi_chandni_vendor
The man's hand skipped only that customer's bowl.
// 一回目の噛み合いの代わりに、ミニゲーム「ゴルガッパの勝負」（2026-11-16。前は「勝負を挑む」を選んだときだけ遊んだ）。
// 屋台の男が二人の器に交互に置き、ゲームの結果と同じ ID の選択肢をゲームが選ぶ（噛み合いはここで1回）。結果ごとに、前の3択の道の台詞へつなぐ。
// 同時（together）：手では止まらず、こちらの「バス」を聞いた彼女が自分で言う（前の「耳打ち」の道。gt_delhi_said_bas）。
// 先に言った（you_first）：男の手が止まり、彼女は「わたしが言うところだった」（前の「代わりに言う」の道。gt_delhi_bas_for_her）。
// むせた（choke）：彼女が「この人の分も、バス！」と自分で言う（gt_delhi_said_bas）。長く食べた（outlast）：拍手。フラグなし。
# speaker: narrator
The man also gave you a leaf bowl, since you were standing beside her.
# speaker: narrator
Then he began to place them in your bowls, one by one, taking turns.
# speaker: narrator
Before you knew it, it had become a contest to see who could keep eating longer.
# speaker: narrator
# minigame: golgappa_duel auto together art.stall gt_img_delhi_golgappa_stall art.bowl gt_mg_golgappa_bowl art.puri gt_mg_golgappa_puri art.hand_hold gt_mg_golgappa_hand_hold art.hand_open gt_mg_golgappa_hand_open
With every one he placed, his hand got faster. The customers around you started counting.
* [Golgappa contest: at fourteen, you both raised your hands at the same time. # option: together]
    # profile: attentive
    # memory: gt_delhi_date_chandni_chowk_memory
    # set: gt_delhi_said_bas
    # speaker: narrator
    # photo: gt_album_d047 # photo_caption: At fourteen, both hands went up at once # photo_with: gt_delhi_chandni_vendor
    At fourteen, both of your hands went up at the same time.
    # speaker: narrator
    But the man at the stall wasn't looking at hands. A fifteenth was placed in each of your bowls.
    # speaker: narrator
    Without thinking, you said “bas,” and the man's hand stopped, only over your bowl.
    { romance_result == "negative":
        # speaker: narrator
        With her mouth full, she asked with just her eyes, “Bas?”
        # speaker: narrator
        You nodded. It sounds like “bus,” but here it means “enough.” She swallowed, took a breath, and said it to the man at the stall.
        # speaker: heroine
        # voice: gt_delhi_date_chandni_chowk_006
        B-bas...
        # speaker: narrator
        It was too small, so another one came. The second time, his hand finally stopped.
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_delhi_date_chandni_chowk_007
        ...I said the right word, but my voice wasn't enough.
    - else:
        # speaker: narrator
        With her mouth full, she asked with just her eyes, “Bas?”
        # speaker: narrator
        You nodded. It sounds like “bus,” but here it means “enough.” She swallowed, took a breath, and said it to the man at the stall.
        # speaker: heroine
        # voice: gt_delhi_date_chandni_chowk_008
        B-Bas!
        # speaker: narrator
        The man's hand stopped right away. Then, for the first time, he looked at her face and grinned.
        # speaker: heroine
        # reaction: heroine,happy,sparkle
        # voice: gt_delhi_date_chandni_chowk_009
        It stopped! It stopped for a word that sounds like “bus”! Maybe this is a word I want to take back to Japan.
    }
* [Golgappa contest: you said “bas” first. # option: you_first]
    # profile: bold
    # memory: gt_delhi_date_chandni_chowk_memory
    # set: gt_delhi_bas_for_her
    # speaker: narrator
    It was you who said “bas” first.
    { romance_result == "negative":
        # speaker: narrator
        The man's hand stopped. She somehow swallowed the last one, took a sip of water, and looked at you.
        # speaker: heroine
        # reaction: heroine,exasperated,anger
        # voice: gt_delhi_date_chandni_chowk_004
        ...That was my line. It's a little annoying to be stopped by someone else.
    - else:
        # speaker: narrator
        The man's hand stopped. She somehow swallowed the last one, took a sip of water, and looked at you.
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        # voice: gt_delhi_date_chandni_chowk_005
        You saved me. You saved me, but. Next time, I'll say it myself.
    }
* [Golgappa contest: it piled up in your bowl, and you choked. # option: choke]
    # profile: playful
    # memory: gt_delhi_date_chandni_chowk_memory
    # set: gt_delhi_said_bas
    # speaker: narrator
    Two had piled up in your bowl. You rushed to put one in, and the sour water went down your throat the wrong way. You choked and couldn't speak.
    { romance_result == "negative":
        # speaker: narrator
        She quickly held her hand over your bowl.
    - else:
        # speaker: narrator
        Trying not to laugh, she held her hand over your bowl.
    }
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: gt_delhi_chandni_chowk_duel_002
    # photo: gt_album_d048 # photo_caption: “Bas for this person too!” # photo_with: gt_delhi_chandni_vendor
    Bas! Bas for this person too!
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_delhi_chandni_chowk_duel_003
    Can I say I won the contest? ...Here, water. Drink slowly.
* [Golgappa contest: you kept eating longer than she did. # option: outlast]
    # profile: provocative
    # memory: gt_delhi_date_chandni_chowk_memory
    # speaker: narrator
    # photo: gt_album_d049 # photo_caption: Eating longer, and applause # photo_with: gt_delhi_chandni_vendor
    At fourteen, she raised her hand. Your hand didn't go up.
    # speaker: narrator
    The counting voices got louder.
    # speaker: narrator
    At last the man at the stall laughed and stopped his hand, and the customers around you applauded.
    { romance_result == "negative":
        # speaker: narrator
        In the middle of the applause, only she didn't clap. She was looking at your red face.
    - else:
        # speaker: narrator
        She clapped too, pulled along by the others.
    }
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_delhi_chandni_chowk_duel_004
    I lost... But that's not the face of a winner. You're all red, and you even have tears.
-
# speaker: narrator
The man at the stall held up one finger.
# speaker: gt_delhi_chandni_vendor
# voice: gt_delhi_date_chandni_chowk_delhi_chandni_vendor_001
One last one. A bonus.
# speaker: narrator
He put the last one in {heroine_name}'s bowl.
# speaker: narrator
It had the most green water of the day.
# speaker: heroine
# emotion: worried
# voice: gt_delhi_date_chandni_chowk_012
...I want to eat it. I want to, but I might be full. But he gave it to me.
# speaker: narrator
# photo: gt_album_d050 # photo_caption: Comparing the last one three times each # photo_with: gt_delhi_chandni_vendor
She looked three times at the one in the bowl, and three times at your face.
* [You ate it yourself. # option: eat_last_myself]
    # profile: provocative
    # set: gt_delhi_player_sick
    # set: gt_delhi_golgappa_sick
    { romance_result == "negative":
        # speaker: narrator
        You pulled the bowl toward you and popped it in at once. The sourest taste of the day shot up to the back of your nose.
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_delhi_date_chandni_chowk_013
        Ah. That was mine! I really wanted to eat it.
    - else:
        # speaker: narrator
        You pulled the bowl toward you and popped it in at once. The sourest taste of the day shot up to the back of your nose.
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_delhi_date_chandni_chowk_014
        Hey, that's not fair. Heh, you're crying. Thanks for taking my share. That's probably a taste you'll really regret.
    }
* [“You look like you want it,” you said, letting her have it. # option: give_her_last]
    # profile: attentive
    # set: gt_delhi_heroine_sick
    # set: gt_delhi_golgappa_sick
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_delhi_date_chandni_chowk_015
        Don't decide by my face. I do want it, but it's a little annoying when you decide before I say it.
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_delhi_date_chandni_chowk_016
        You noticed? Then I'll take it. I think the last one is always the most delicious.
    }
    # speaker: narrator
    # emotion: happy
    # photo: gt_album_d051 # photo_caption: The face of a winner, an empty bowl
    She closed her eyes and enjoyed the last one, whole. Then, with the face of a winner, she showed the empty bowl to the man at the stall.
* [“Let's say it together. Ready, go.” # option: say_bas_together]
    # profile: playful
    # set: gt_delhi_said_bas
    { romance_result == "negative":
        # speaker: heroine
        # voice: gt_delhi_date_chandni_chowk_017
        Bas!
        # speaker: narrator
        Your voices didn't match. She was half a beat early, and your voice chased after.
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_delhi_date_chandni_chowk_018
        ...We were off. I was a little early.
    - else:
        # speaker: heroine
        # voice: gt_delhi_date_chandni_chowk_019
        Bas!
        # speaker: narrator
        Your voice matched hers exactly.
    }
    # speaker: narrator
    The man at the stall shrugged and took one green-water piece back from {heroine_name}'s bowl.
    # speaker: narrator
    In its place, he gave her a dry one, not dipped in water. It was only sprinkled with salt and spices.
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    # voice: gt_delhi_date_chandni_chowk_020
    # photo: gt_album_d052 # photo_caption: A no-water bonus of the bonus # photo_with: gt_delhi_chandni_vendor
    A no-water bonus of the bonus. I said no, and I still got something. It pays to speak up.
-
# speaker: narrator
# leave: gt_delhi_chandni_vendor
When you left the alley, the flow of people pushed you, and your shoulders bumped. She kept breathing out, as if to cool the spice in her mouth.
# speaker: heroine
# voice: gt_delhi_date_chandni_chowk_021
I don't think we can do this whole street in one day. There are more people than shops.
# speaker: heroine
# emotion: smile
# voice: gt_delhi_date_chandni_chowk_022
# photo: gt_album_d053 # photo_caption: Shoulders bump in the flow of people
Hey. Say the word we learned today. No, not the vehicle. Heh.
{ cond("flag gt_delhi_golgappa_sick"):
    # speaker: narrator
    # pause: 800
    At that time, the two of you didn't know yet. What that last one would do in the middle of the night.
}
-> END
