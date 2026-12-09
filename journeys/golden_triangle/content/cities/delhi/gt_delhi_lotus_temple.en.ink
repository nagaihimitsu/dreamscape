INCLUDE modules.ink
-> DONE

// ロータス寺院のデート（二人きり。噛み合いの選択は2回）。
// 背中に書いた最後の言葉は、この場面では読めない（何と書いたかは、交際が始まる告白の夜に彼女が明かす。
// gt_<都市>_hotel_hub_dates.ink。2026-11-16 のユーザー判断：「まだいたい」と書いたことは、この場面の中では分からないように）。
// 「読めなかった」と答えると、彼女は「いつか声で言う」と約束し、告白の夜にその約束どおり言い直す。

::: destination delhi_lotus_temple
name: Lotus Temple
description: Completed in 1986 as a Baha'i house of worship. It is open to visitors of many faiths.
background: gt_bg_delhi_lotus_temple
:::

::: date gt_delhi_date_lotus_temple
kind: normal
title: Guessing the Letters on Your Back
description: In a chapel where you must not talk, she writes letters on your back with her finger.
clear_title: Five Letters on Your Back
clear_description: In a chapel where you must not talk, {heroine_name} wrote letters on your back with her finger. You have not yet heard the answer to the last five letters out loud.
min_romance_stage: 1
destination: delhi_lotus_temple
reward_only_once: true
background: gt_bg_delhi_lotus_temple
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_delhi_date_lotus_temple_memory
title: Guessing the Letters on Your Back
description: In the quiet of white petals, five letters written on your back. Were there two dots or not?
:::

// 【3】
=== gt_delhi_date_lotus_temple ===
# scene: date
# title: Guessing the Letters on Your Back
# when: count delhi_stories >= 1
# hint: After finishing one sight in Delhi
# background: gt_bg_delhi_lotus_temple
# speaker: narrator
# photo: gt_album_d064 # photo_caption: A white lotus beyond the lawn
Beyond the lawn, a building like layered white marble petals floated into view.
# speaker: narrator
# term: gt_term_lotus
# term: gt_term_bahai
The Lotus Temple. A Baha'i house of worship, shaped like a lotus flower.
# speaker: narrator
Just before the entrance, a young volunteer was quietly explaining the rules.
# speaker: narrator
People of any religion can enter. There are no set rituals, no sermons, no music.
# speaker: narrator
At the end, he raised one finger in front of his lips.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_lotus_temple_001
So I can't talk. I might be bad at this. When I think of something, I want to say it right away.
# speaker: heroine
# emotion: teasing
# voice: gt_delhi_date_lotus_temple_002
# photo: gt_album_d065 # photo_caption: “If you make me laugh in there, I'll be mad”
I'll tell you first. If you make me laugh in there, I'll be mad.
# speaker: narrator
# quiet: line
# photo: gt_album_d066 # photo_caption: Up the white steps, barefoot
You left your shoes and walked up the white steps barefoot. The moment you passed through the door, the sound disappeared.
The ceiling was high, and white light fell through the gaps between the layers of petals.
# speaker: narrator
Many people sat silently on wooden benches.
# speaker: narrator
Some closed their eyes. Some pressed their hands together. Some just looked up at the ceiling.
You sat side by side. One minute. Two minutes. Her fingertip touched your back.
One straight line. Then a curve, and another line. A letter. The game everyone plays once as a child, writing on a back and guessing.
B. Then, O.
When you looked sideways, she was facing straight ahead with a calm face.
# speaker: narrator
B, O, R, E, D. Bored. In this quiet, it was the worst word you could possibly write.
* [Write “ME TOO” back on her back. # option: me_too_back]
    # profile: playful
    # memory: gt_delhi_date_lotus_temple_memory
    # set: gt_delhi_lotus_made_her_laugh
    { romance_result == "negative":
        # speaker: narrator
        # emotion: shy_deep
        At the third letter, her shoulders shook hard. She turned bright red, looked down, and didn't look at you again.
    - else:
        # speaker: narrator
        Before you finished the third letter, her shoulders started to shake. Laughing without a sound is much harder than laughing out loud.
        # emotion: exasperated
        She covered her mouth with both hands and glared at you with teary eyes. Her eyes said, I told you I'd be mad.
    }
* [Write “SHH” back on her back. # option: hush_back]
    # profile: honest
    # memory: gt_delhi_date_lotus_temple_memory
    { romance_result == "negative":
        # speaker: narrator
        # emotion: worried
        When you finished, her fingertip slipped away.
        # speaker: narrator
        She folded her hands on her knees like a scolded child. Her profile looked a little lonely.
    - else:
        # speaker: narrator
        # emotion: exasperated
        When you finished, she pouted a little. Then she slowly wrote on your back, letter by letter.
        S. T. I. F. F.
    }
* [Shake your head slightly, still facing forward. # option: shake_head]
    # profile: provocative
    # memory: gt_delhi_date_lotus_temple_memory
    { romance_result == "negative":
        # speaker: narrator
        When she realized there was no answer, her fingertip stopped. She faced forward and didn't touch your back again.
    - else:
        # speaker: narrator
        When she realized there was no answer, her fingertip poked your back. Once. Twice.
        # speaker: narrator
        The third time, you shrugged, and she pulled her hand back, satisfied.
        # speaker: narrator
        She had only wanted to see your reaction.
    }
-
# speaker: narrator
From the row behind, you felt the volunteer's eyes. You both straightened your backs at the same time and didn't move again.
# quiet: line
This time, it was real silence. Someone's cough. A child far away, rubbing a sock on the floor. The angle of the light slowly changing.
{ cond("stage >= 2"):
    # speaker: narrator
    # stand: close
    Before you knew it, her shoulder was touching yours. Neither of you looked for a reason to move away.
}
# speaker: narrator
# pause: 1000
How much time had passed? Before you stood up, her fingertip touched your back once more.
# photo: gt_album_d069 # photo_caption: Guessing the Letters on Your Back
It was much slower than before. One stroke at a time, as if checking each one.
While you were following the first letter, the next one had already begun.
# speaker: narrator
The lines on your back came undone as soon as they were written.
# speaker: narrator
The more you tried to read them, the more only the warmth of her fingertip stayed.
# leave: heroine
When she finished, she stood up right away and walked toward the exit without looking back.
You got your shoes back and came to the pool around the building. Only then did she finally let out a big breath.
# speaker: heroine
# reaction: heroine,happy,sparkle
# stand: near
# voice: gt_delhi_date_lotus_temple_003
# photo: gt_album_d070 # photo_caption: “Haah! I can talk!”
Haah! I can talk! That was amazing. There was nothing there, and I could keep looking forever.
# speaker: heroine
# voice: gt_delhi_date_lotus_temple_004
But when I was quiet, my head got really loud. The more I tried not to think, the more I thought. That was training.
{ cond("flag gt_delhi_lotus_made_her_laugh"):
    # speaker: heroine
    # emotion: exasperated
    # voice: gt_delhi_date_lotus_temple_005
    And. I told you not to make me laugh, didn't I? That “me too,” I'll never forget it.
}
# speaker: heroine
# emotion: teasing
# voice: gt_delhi_date_lotus_temple_006
# photo: gt_album_d071 # photo_caption: “...So. Could you read the last one?”
...So. Could you read the last one?
* [“I could read it. ...But it's a secret.” # option: bluff_read]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy_deep,sweat
        # voice: gt_delhi_date_lotus_temple_019
        What... really? ...That's not fair, saying it like that.
        # speaker: narrator
        She turned her face toward the pool. All you could see was her red ear.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_delhi_date_lotus_temple_020
        You're lying. Someone who could really read it wouldn't look so proud.
        # speaker: heroine
        # emotion: shy
        # voice: gt_delhi_date_lotus_temple_021
        ...Good. If you really could read it, I would have run away from here.
    }
* [“The word after “bored”?” # option: guess_tease]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_lotus_temple_022
        ...No. I didn't write it as a joke.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_delhi_date_lotus_temple_023
        Heh. No, it wasn't.
        # speaker: heroine
        # emotion: smile
        # voice: gt_delhi_date_lotus_temple_024
        Being a continuation, that's a little right. ...I won't tell you the answer yet.
    }
* [“I couldn't read it.” # option: couldnt_read]
    # profile: attentive
    # set: gt_delhi_back_word_secret
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_lotus_temple_013
        ...I see. I wrote it so slowly, though.
        # speaker: heroine
        # voice: gt_delhi_date_lotus_temple_014
        No, it's okay. Someday, I'll say it properly with my voice. Not on your back.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_delhi_date_lotus_temple_015
        I see. ...Then it's fine. If you couldn't read it, maybe that's better.
        # speaker: heroine
        # voice: gt_delhi_date_lotus_temple_016
        If I said it out loud, it felt like it might become real, so I wrote it on your back. Someday, I'll say it properly with my voice. Not on your back.
    }
-
# speaker: narrator
# photo: gt_album_d072 # photo_caption: Another petal reflected in the pool
Another white petal was reflected on the surface of the pool. She looked at it for a while, then fixed the heel of her shoe.
# speaker: heroine
# voice: gt_delhi_date_lotus_temple_017
They say you can pray for anything here, or not pray at all. Instead of praying, I wrote letters.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_delhi_date_lotus_temple_018
Nobody got angry, so it's safe. Right?
-> END
