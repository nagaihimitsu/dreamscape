INCLUDE modules.ink
-> DONE

// マリアム廟のデート（噛み合いの選択は2回）。
// イティマード・ウッダウラ廟の回を終えていれば、ヴィムラーが新しい請願書を持って現れる（署名は手伝いの knot の選択）。
// 終えていなければ、ピクニックの家族だけで話が進む（ヴィムラーとの初対面は本筋に残す）。

::: destination agra_mariam_tomb
name: Tomb of Mariam-uz-Zamani
description: The tomb of a woman who was a queen of Akbar and is said to be the mother of Jahangir.
background: gt_bg_agra_mariam_tomb
:::

::: date gt_agra_date_mariam_tomb
kind: normal
title: A Real Name
description: You walk through the tomb of a queen who is still called by a name given after her death.
clear_title: About What You Call Each Other
clear_description: You walked through the tomb of a queen who has been called by a name given after her death. On the way back, you talked about what the two of you call each other.
min_romance_stage: 1
destination: agra_mariam_tomb
reward_only_once: true
background: gt_bg_agra_mariam_tomb
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_agra_date_mariam_tomb_memory
title: A Real Name
description: In front of the grave of someone who was called by other names, you checked what you call each other.
:::

// 【3】
=== gt_agra_date_mariam_tomb ===
# scene: date
# title: A Real Name
# when: count agra_stories >= 1
# hint: After finishing one sight in Agra
# background: gt_bg_agra_mariam_tomb
# speaker: narrator
# term: gt_term_akbar
# term: gt_term_mariam_uz_zamani
A little way from Akbar's Tomb, a square red sandstone building stood quietly in the middle of a lawn.
# speaker: narrator
It was the Tomb of Mariam-uz-Zamani. Far fewer people visit it.
In the shade, a family was having a picnic and opening their lunch boxes. The father was proudly explaining things to his children.
# speaker: gt_agra_mariam_father
# voice: gt_agra_date_mariam_tomb_agra_mariam_father_001
This is the tomb of Jodha Bai. You saw it in the movie, right? She was Akbar's most famous queen.
# speaker: gt_agra_mariam_daughter
# voice: gt_agra_date_mariam_tomb_agra_mariam_daughter_001
Dad, no. They say the name Jodha Bai doesn't appear in the records of that time. Look, it says so right here.
# speaker: narrator
The daughter, fifteen or sixteen, thrust her phone forward. Her father didn't even try to look at the screen.
# speaker: gt_agra_mariam_father
# voice: gt_agra_date_mariam_tomb_agra_mariam_father_002
The movie is more right.
# speaker: narrator
Her mother laughed and passed around fried sweets. Her grandmother took one without a word.
# speaker: heroine
# emotion: surprised
# voice: gt_agra_date_mariam_tomb_001
# photo: gt_album_a080 # photo_caption: The movie name and the real name
The name is different? The name of the person in the tomb?
# speaker: gt_agra_mariam_daughter
# voice: gt_agra_date_mariam_tomb_agra_mariam_daughter_002
Yes. The person sleeping here was the daughter of the king of Amber. Amber is a fort on a hill near Jaipur.
# speaker: gt_agra_mariam_daughter
# voice: gt_agra_date_mariam_tomb_agra_mariam_daughter_003
She married Akbar, gave birth to the prince who would be the heir, and was given the title “Mariam of the Age.”
# speaker: narrator
The daughter turned the screen back toward her father.
# speaker: heroine
# voice: gt_agra_date_mariam_tomb_002
Amber... That's where we're going next. So it's where she was born.
# speaker: heroine
# emotion: serious
# voice: gt_agra_date_mariam_tomb_003
# photo: gt_album_a081 # photo_caption: “If I were called by a different name”
Hey. If after you died, people started calling you by a different name, and everyone remembered you by that name, what would you do?
* [“I'd go around correcting people.” # option: correct_everyone]
    # profile: honest
    # memory: gt_agra_date_mariam_tomb_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_mariam_tomb_004
        Go around correcting everyone? That sounds really tiring.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_agra_date_mariam_tomb_005
        One by one? People all over the world? But I kind of get it. I'd probably go around too.
    }
* [“Maybe I'd like the new name better.” # option: like_new_name]
    # profile: playful
    # memory: gt_agra_date_mariam_tomb_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_date_mariam_tomb_006
        I think that's for the person to say. ...And she can't say anything anymore.
    - else:
        # speaker: heroine
        # emotion: surprised
        # voice: gt_agra_date_mariam_tomb_007
        Like it? I guess some people might. The movie's name is pretty.
    }
* [“It's fine if the people who call you remember.” # option: remembered_is_enough]
    # profile: attentive
    # memory: gt_agra_date_mariam_tomb_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_mariam_tomb_008
        ...Isn't that a little sad? What if the people who remember are gone?
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_mariam_tomb_009
        The people who call you. Yeah. Maybe it's enough if there's one person who calls you properly.
    }
-
{ cond("done gt_agra_main_itimad_tomb_battle"):
    -> vimla_again
- else:
    -> grandmother
}

= vimla_again
# speaker: narrator
At the entrance of the tomb, there was a clipboard you recognized.
# speaker: narrator
A woman with neatly tied white hair was quietly handing a sheet of paper to the picnic father.
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: gt_agra_date_mariam_tomb_010
# photo: gt_album_a082 # photo_caption: Ms. Vimla, again # photo_with: gt_vimla gt_agra_mariam_father
Ms. Vimla!
# speaker: narrator
She was the former Hindi teacher who had been collecting signatures at Itimad-ud-Daulah's Tomb for a petition that exaggerated.
# speaker: gt_vimla
# voice: gt_agra_date_mariam_tomb_vimla_007
Oh. The person who reads before signing. ...This time, the petition is this one.
# speaker: gt_vimla
# voice: gt_agra_date_mariam_tomb_vimla_008
It asks that guides and information signs call this lady by her proper name.
# speaker: narrator
On the paper, only three lines were written, in small letters. Only things that can be checked, in words that can be checked. There were no big letters anywhere.
# speaker: gt_vimla
# voice: gt_agra_date_mariam_tomb_vimla_002
Since you marked me with a red pen, I stopped using big letters. ...I only have seven signatures so far.
-> gt_agra_mariam_tomb_petition ->
# speaker: narrator
The father, done signing, went back to his family looking embarrassed. His daughter had a triumphant look.
# speaker: heroine
# voice: gt_agra_date_mariam_tomb_011
Ms. Vimla, why do you care so much about the name on the tomb?
# speaker: narrator
Vimla looked up at the red wall of the tomb for a moment.
# speaker: gt_vimla
# local_word: gt_agra_word_bahu
# voice: gt_agra_date_mariam_tomb_vimla_003
In the house I married into, for thirty years, I was called “Bahu.” It means daughter-in-law.
# speaker: gt_vimla
# voice: gt_agra_date_mariam_tomb_vimla_004
My husband's mother, my husband's brother, the neighbors. The only people who said my name were the school papers and the officer on the day of my husband's funeral.
# speaker: gt_vimla
# voice: gt_agra_date_mariam_tomb_vimla_005
It's sad to be called by a name given after you die, even now. ...At least at her grave, let it be right.
# speaker: heroine
# emotion: serious
# voice: gt_agra_date_mariam_tomb_012
# photo: gt_album_a083 # photo_caption: “Ms. Vimla. Ms. Vimla.” # photo_with: gt_vimla
A name seems to disappear if no one calls it. ...Ms. Vimla. Ms. Vimla.
# speaker: gt_vimla
# voice: gt_agra_date_mariam_tomb_vimla_006
You don't need to say it twice.
# speaker: narrator
Even as she said it, Vimla didn't seem bothered at all.
# speaker: narrator
# leave: gt_vimla
Vimla held the clipboard again and went back to the entrance to wait for the next visitor.
-> what_we_call

= grandmother
# speaker: narrator
Beside the arguing father and daughter, the grandmother, who had been silent, slowly began to speak. The daughter translated into English.
# speaker: gt_agra_mariam_daughter
# voice: gt_agra_date_mariam_tomb_agra_mariam_daughter_006
Grandma says this.
# speaker: gt_agra_mariam_daughter
# voice: gt_agra_date_mariam_tomb_agra_mariam_daughter_007
Men say a name doesn't matter, but that's what you say when you've always been called by your own name.
# speaker: gt_agra_mariam_daughter
# voice: gt_agra_date_mariam_tomb_agra_mariam_daughter_005
Since she married, Grandma has always been “someone's wife” or “someone's mother.” ...I never heard this before.
# speaker: narrator
# term: gt_term_tiffin
# photo: gt_album_a084 # photo_caption: A silent father and a calm grandmother # photo_with: gt_agra_mariam_father gt_agra_mariam_daughter
The father went quiet, still holding the lid of the lunch box. The grandmother calmly took another fried sweet.
# speaker: heroine
# emotion: serious
# leave: gt_agra_mariam_daughter
# voice: gt_agra_date_mariam_tomb_013
What does it feel like to be called by a name given after you die? And she can't say anything anymore.
-> what_we_call

= what_we_call
# speaker: narrator
It was quiet behind the tomb. They say this building was once used as a government printing press in British times.
# speaker: heroine
# voice: gt_agra_date_mariam_tomb_014
A printing press in a tomb. This lady has been called so many names and used in so many ways.
# speaker: narrator
She stopped at the edge of the lawn and looked at you, as if unsure.
# speaker: heroine
# voice: gt_agra_date_mariam_tomb_023
Hey. I always call you the way I do, right? Did I ever ask first if I could?
* [“Keep it as it is.” # option: keep_as_is]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # voice: gt_agra_date_mariam_tomb_016
        ...Okay. Yeah, I'll keep it as it is.
        # speaker: narrator
        # emotion: worried
        She nodded, but she looked like she wanted to say a little more.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_mariam_tomb_017
        Good. I like it too. A little, every time I say it.
    }
* [“Call me whatever you like.” # option: call_me_anything]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_mariam_tomb_018
        “Whatever you like” is the hardest one. It really is. I wish you'd given me a real answer.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_agra_date_mariam_tomb_019
        “Whatever you like” is the hardest one. Okay, then I'll keep it as it is. I call you that because I like it.
    }
* [“How do you want to be called?” # option: ask_her_name]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_agra_date_mariam_tomb_020
        Eh... me? You ask so suddenly. I'll think about it.
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,blush
        # voice: gt_agra_date_mariam_tomb_021
        Me? I didn't think you'd ask.
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_mariam_tomb_022
        # photo: gt_album_a085 # photo_caption: “By my name. Like now.”
        By my name. Like now. That's enough. It's really my name.
    }
- -> END

// 【3】手伝いの knot：ヴィムラーの請願書に署名する（噛み合いでない選択）
=== gt_agra_mariam_tomb_petition ===
* [Read everything first, then sign # option: read_then_sign]
    # rel: trust +1
    # speaker: gt_vimla
    # voice: gt_agra_mariam_tomb_petition_vimla_001
    You read too. Both of you. ...That's a good way to travel.
* [Sign right away # option: sign_at_once]
    # speaker: gt_vimla
    # voice: gt_agra_mariam_tomb_petition_vimla_002
    Read it. Sign after you read.
    # speaker: narrator
    She took the pen away. You didn't get it back until you finished the three lines.
* [“Let's have you read it first.” # option: she_reads_first]
    # rel: affection +1
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_mariam_tomb_petition_001
    Yeah. I'll read it. All three lines are only true things. This time, there's nothing to cross out.
- ->->
