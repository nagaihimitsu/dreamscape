INCLUDE modules.ink
-> DONE

// ジョーハリー・バザールのデート（噛み合いの選択は2回）。
// デリーの赤い城（チャッタ・チョーク）で、彼女は腕輪の棚に手を伸ばしたところで生徒たちの波に遮られ、買えずじまいだった。その続き。
// 腕輪は必ず一組買う（選択のない買い物）。代金と品物は、頭の # on_done: で、デートを終えたときに当たる。

::: destination jaipur_johari_bazaar
name: Johari Bazaar
description: A market of jewelry and crafts.
background: gt_bg_jaipur_johari_bazaar
:::

::: date gt_jaipur_date_johari_bazaar
kind: normal
title: Say What You Want
description: At a bangle shop at the edge of the jewelry street, her first time bargaining. A sequel to the bangles she could not buy at the Red Fort in Delhi.
clear_title: The Sound of Wanting It
clear_description: At a bangle shop at the edge of the jewelry street, {heroine_name} bargained for the first time and said she wanted what she wanted. With every step, her wrist makes a small sound.
min_romance_stage: 1
destination: jaipur_johari_bazaar
reward_only_once: true
background: gt_bg_jaipur_johari_bazaar
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_jaipur_date_johari_bazaar_memory
title: Say What You Want
description: The clink of a bangle she chose herself, asked for, and bought.
:::

// 【3】
=== gt_jaipur_date_johari_bazaar ===
# scene: date
# title: Say What You Want
# when: count jaipur_stories >= 1
# hint: After finishing one sight in Jaipur
# on_done: money -500
# on_done: item gt_jaipur_lac_bangles
# background: gt_bg_jaipur_johari_bazaar
# speaker: narrator
# term: gt_term_kundan
# term: gt_term_meenakari
Johari Bazaar was a street of jewelers. Under a pink arcade, shops of gold and gems lined up their glass doors.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_date_johari_bazaar_001
# photo: gt_album_j065 # photo_caption: A Dazzling Street of Jewels
Every shop is too bright... I'm even scared to look at the price tags.
# speaker: narrator
# term: gt_term_lac_bangles
At the end of the arcade, one shop looked like a flood of color.
# speaker: narrator
Lac bangles were stacked on racks all the way to the ceiling. Red, green, yellow, pink.
# speaker: narrator
Set with tiny pieces of glass and stone, they sparkled under a bare light bulb.
# photo: gt_album_j066 # photo_caption: A Bangle Shop Like a Flood of Color # photo_with: gt_nasreen
The woman minding the shop looked up.
# speaker: gt_nasreen
# cutin: name
# voice: gt_jaipur_date_johari_bazaar_nasreen_015
Welcome. I'm Nasreen.
# speaker: gt_nasreen
# voice: gt_jaipur_date_johari_bazaar_nasreen_016
My husband and his brother make the bangles at small furnaces in the craftsmen's alley nearby. Selling is women's work.
{ cond("done gt_delhi_main_red_fort_battle"):
    # speaker: narrator
    Her feet stopped in front of the shop. Her hand, reaching for a shelf, stopped halfway.
    # speaker: heroine
    # voice: gt_jaipur_date_johari_bazaar_002
    At the shopping street by the Red Fort in Delhi. Do you remember when I reached for the bangle shelf and a wave of students came?
    # speaker: heroine
    # emotion: worried
    # voice: gt_jaipur_date_johari_bazaar_024
    After that, I never got to say it. That I wanted them.
    # speaker: heroine
    # emotion: worried
    # voice: gt_jaipur_date_johari_bazaar_025
    ...And Kamla had just told me to say what I want.
}
// 結婚式（フィナーレ）の後にも選べるので、式の前と後で分ける（2026-12-03）。
{ cond("done gt_jaipur_finale_battle"):
    # speaker: narrator
    When {heroine_name} said she had been to a wedding in this city, Nasreen's eyes lit up.
- else:
    # speaker: narrator
    When {heroine_name} said she had been invited to a wedding in this town, Nasreen's eyes lit up.
}
# speaker: gt_nasreen
# voice: gt_jaipur_date_johari_bazaar_nasreen_002
A wedding? Are you the bride?
# speaker: heroine
# reaction: heroine,surprised_big,blush
# voice: gt_jaipur_date_johari_bazaar_023
# photo: gt_album_j067 # photo_caption: “A bride?” “No!” # photo_with: gt_nasreen
N-no! I'm only a guest!
{ cond("flag gt_agra_said_for_now"):
    # speaker: narrator
    At the tea stall in Agra, someone had asked if you two were newlyweds, and it was you who added, “For now.”
    # speaker: heroine
    # reaction: heroine,teasing,question
    # voice: gt_jaipur_date_johari_bazaar_005
    You, the “for now” person. You were about to say something just now, weren't you?
}
{ cond("done gt_jaipur_finale_battle"):
    # speaker: gt_nasreen
    # voice: gt_jaipur_date_johari_bazaar_nasreen_019
    Even guests need bangles. In this city, when one wedding is over, the next one comes soon.
- else:
    # speaker: gt_nasreen
    # voice: gt_jaipur_date_johari_bazaar_nasreen_003
    If you're a guest, even more so. Wedding bangles are the joy of all the women.
}
# speaker: narrator
Nasreen took a bangle from the shelf and held it to her wrist as she talked.
# speaker: gt_nasreen
# term: gt_term_parvati
# term: gt_term_shiva
# voice: gt_jaipur_date_johari_bazaar_nasreen_017
Long ago, when the goddess Parvati married Shiva, the bangle makers made lac bangles.
# speaker: gt_nasreen
# voice: gt_jaipur_date_johari_bazaar_nasreen_018
Ever since, brides and married women decorate their wrists with lac bangles.
# speaker: gt_nasreen
# voice: gt_jaipur_date_johari_bazaar_nasreen_005
...It's just a legend, though.
# speaker: narrator
When she slid the bangle on, Nasreen held her hand and pressed the base of her fingers tightly together. She made the hand thin, then slid the bangle over it.
# speaker: heroine
# reaction: heroine,surprised,exclamation
# se: bangles_clink
# voice: gt_jaipur_date_johari_bazaar_006
# photo: gt_album_j068 # photo_caption: It Jingled on My Wrist # photo_with: gt_nasreen
Ow, ow, ow...! Oh, it's on. It jingled on my wrist.
* [“Red suits you.” # option: red_suits_you]
    # profile: bold
    # memory: gt_jaipur_date_johari_bazaar_memory
    { romance_result == "negative":
        # speaker: gt_nasreen
        # voice: gt_jaipur_date_johari_bazaar_nasreen_006
        Red is the color brides often choose.
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_jaipur_date_johari_bazaar_007
        ...That's a little hard for me right now. See, she called me a bride again.
    - else:
        # speaker: gt_nasreen
        # voice: gt_jaipur_date_johari_bazaar_nasreen_007
        Red is the color brides often choose.
        # speaker: heroine
        # reaction: heroine,teasing,blush
        # voice: gt_jaipur_date_johari_bazaar_008
        You knew that when you said it, didn't you? ...But when you say it suits me, I start to wonder a little.
    }
* [“You choose.” # option: you_choose]
    # profile: attentive
    # memory: gt_jaipur_date_johari_bazaar_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_johari_bazaar_009
        ...Can't you see I'm wondering? I wanted you to look with me.
        # speaker: narrator
        # photo: gt_album_j069 # photo_caption: The Color of Jaipur in the Evening
        Even so, she wondered in front of the shelf for a long time. Then she pointed by herself to a set mixed in patches of pink and orange.
    - else:
        # speaker: narrator
        # photo: gt_album_j069 # photo_caption: The Color of Jaipur in the Evening
        She wondered in front of the shelf for a long time. Then she pointed by herself to a set mixed in patches of pink and orange.
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_johari_bazaar_010
        This one. The color of Jaipur in the evening. It's the color I saw from the window the day we arrived in this town.
    }
// 赤い城の回の後だけ出す選択肢。# requires: を満たさないと、選択肢は隠れる（灰色にならない。2026-11-09 に決まった仕組み）
* [“Let's choose together today, since we couldn't buy them at the Red Fort.” # option: red_fort_promise]
    # requires: done gt_delhi_main_red_fort_battle
    # profile: honest
    # memory: gt_jaipur_date_johari_bazaar_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: gt_jaipur_date_johari_bazaar_011
        ...When you say it like that, it's a little embarrassing.
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,blush
        # voice: gt_jaipur_date_johari_bazaar_012
        You remembered. I said nothing at that time.
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_johari_bazaar_013
        Then choose with me. But in the end, I decide.
    }
-
# speaker: narrator
When Nasreen named the price, she took a breath and looked straight into Nasreen's eyes. It seemed to be her first time bargaining in her life.
# speaker: heroine
# voice: gt_jaipur_date_johari_bazaar_014
I want them. I really want them. But could you make them just a little cheaper?
# speaker: gt_nasreen
# voice: gt_jaipur_date_johari_bazaar_nasreen_008
Ha ha! If you say you want them first, you can't bargain!
# speaker: heroine
# reaction: heroine,exasperated,gloom
# voice: gt_jaipur_date_johari_bazaar_015
# photo: gt_album_j070 # photo_caption: If You Say “I Want It” First # photo_with: gt_nasreen
...Kamla's lesson wasn't good for bargaining.
* [Watch her bargain in silence # option: watch_her_bargain]
    # profile: attentive
    { romance_result == "negative":
        # speaker: narrator
        # emotion: worried
        Several times, she looked back at you as if asking for help.
        # speaker: narrator
        When you stayed quiet, she sighed a little and turned back to Nasreen.
        # speaker: gt_nasreen
        # voice: gt_jaipur_date_johari_bazaar_nasreen_009
        For an honest person, a little off.
    - else:
        # speaker: gt_nasreen
        # voice: gt_jaipur_date_johari_bazaar_nasreen_010
        For an honest person, I'll take a little off. Only today.
        # speaker: heroine
        # reaction: heroine,happy,sparkle
        # voice: gt_jaipur_date_johari_bazaar_016
        I got a discount! I was honest, and I still got a discount.
    }
* [Join in from the side and help bargain # option: join_bargain]
    # profile: bold
    { romance_result == "negative":
        # speaker: gt_nasreen
        # voice: gt_jaipur_date_johari_bazaar_nasreen_011
        Oh, the husband has appeared.
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_jaipur_date_johari_bazaar_017
        It was my negotiation... And he's not my husband.
    - else:
        # speaker: gt_nasreen
        # voice: gt_jaipur_date_johari_bazaar_nasreen_012
        Oh, the husband has appeared. ...All right, for the husband's sake, a little off.
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_jaipur_date_johari_bazaar_018
        He's not my husband...! How many times has this been on this trip...
    }
* [“If you want them, you don't have to bargain.” # option: no_need_to_haggle]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_johari_bazaar_019
        ...I was looking forward to bargaining a little, too.
    - else:
        # speaker: heroine
        # voice: gt_jaipur_date_johari_bazaar_020
        No. Bargaining is part of shopping. But thank you.
    }
    # speaker: narrator
    Nasreen laughed and added one thin bangle as a gift.
    # speaker: gt_nasreen
    # voice: gt_jaipur_date_johari_bazaar_nasreen_013
    That's for your husband.
    # speaker: narrator
    # photo: gt_album_j071 # photo_caption: For Your Husband # photo_with: gt_nasreen
    She said so and slipped it onto your wrist.
-
# speaker: narrator
# item_show: gt_jaipur_lac_bangles
When you paid, Nasreen wrapped each set of bangles in newspaper and put them in a paper bag.
# speaker: gt_nasreen
# voice: gt_jaipur_date_johari_bazaar_nasreen_014
They break easily, so don't leave them on all the time. Wear them only on special days.
# speaker: narrator
# se: bangles_clink
# photo: gt_album_j072 # photo_caption: Clink, With Every Step
As you walked under the arcade, the one bangle she had left on from the try-on jingled softly on her wrist. With every step, clink.
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_date_johari_bazaar_021
I can hear it. Every time I walk. The sound of something I chose myself and said I wanted myself.
# speaker: heroine
# voice: gt_jaipur_date_johari_bazaar_022
Next time, I won't say I want it before I bargain. No, I will say it after all. I'll say it, and then bargain.
-> END
