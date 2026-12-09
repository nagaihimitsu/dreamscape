INCLUDE modules.ink
-> DONE

// ラーム・バーグのデート（二人きり。茶屋の主人が少し出る。噛み合いの選択は2回）。
// 不満リストに何を書くかは、手伝いの knot の選択。茶屋の代金は頭の # on_done: で払う（選択のない買い物）。

::: destination agra_ram_bagh
name: Ram Bagh
description: One of the early Mughal gardens remaining in India, laid out in the time of Babur.
background: gt_bg_agra_ram_bagh
:::

::: date gt_agra_date_ram_bagh
kind: normal
title: The Emperor's List of Complaints
description: In the garden of the first emperor, who wrote down his complaints about India, you two make a list of complaints about India too.
clear_title: The Other Side of the List
clear_description: Following the first emperor, you made a list of complaints about India. Turned over, it was a list of things you will miss when you go home.
min_romance_stage: 1
destination: agra_ram_bagh
reward_only_once: true
background: gt_bg_agra_ram_bagh
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_agra_date_ram_bagh_memory
title: The Emperor's List of Complaints
description: In the garden of the emperor who cried over melons, a list of complaints turned over. Maggi that doesn't taste like Japan, but feels so familiar.
:::

// 【3】
=== gt_agra_date_ram_bagh ===
# scene: date
# title: The Emperor's List of Complaints
# when: count agra_stories >= 1
# hint: After finishing one sight in Agra
# on_done: money -80
# background: gt_bg_agra_ram_bagh
# speaker: narrator
# photo: gt_album_a086 # photo_caption: The first emperor's quiet garden
There were hardly any people at Ram Bagh.
# speaker: narrator
A raised stone path divided the garden into four, and a dry water channel ran straight down toward the river. Green parrots were noisy in the trees.
# term: gt_term_babur
It is one of the oldest Mughal gardens in India. They say Babur, who began the empire, had it made.
# speaker: heroine
# voice: gt_agra_date_ram_bagh_001
It's the first emperor's garden, and it's so quiet. There aren't even a tenth as many people as at the Taj.
# speaker: narrator
# term: gt_term_baburnama
Her guidebook had words that Babur left in his memoir. It was a list of things this country doesn't have.
# speaker: narrator
# letter: card
No good horses. No good meat. No grapes or melons. No ice or cold water.
# speaker: narrator
# letter: card
No good bread in the markets. No baths to soak in hot water. No schools. No candles or candlesticks.
# speaker: heroine
# emotion: surprised_big
# voice: gt_agra_date_ram_bagh_002
# photo: gt_album_a087 # photo_caption: “All complaints?!”
All complaints?! That's not what a man who just won a country should write.
# speaker: narrator
There is also a story that he cut a melon sent from Kabul and cried. His body was first buried in this garden, and later carried to Kabul.
# speaker: heroine
# voice: gt_agra_date_ram_bagh_003
He came from more than a thousand kilometers away and just complained about the country he reached. An emperor who cries over a melon. But I kind of get it.
# speaker: heroine
# emotion: teasing
# voice: gt_agra_date_ram_bagh_004
Hey. Why don't we write one too? A list of complaints about India. Like the emperor.
# speaker: narrator
She opened the back cover of the guidebook and took the cap off her pen.
-> gt_agra_ram_bagh_complaints ->
# speaker: heroine
# voice: gt_agra_date_ram_bagh_005
# photo: gt_album_a088 # photo_caption: The complaint list on the back cover
Can I go first? When you ask for directions, everyone tells you, even if they don't know. And everyone points a different way.
# speaker: heroine
# voice: gt_agra_date_ram_bagh_006
And also...
# speaker: narrator
# emotion: smile
The pen stopped there. She looked toward the dry channel and smiled a little.
# speaker: heroine
# emotion: worried
# voice: gt_agra_date_ram_bagh_007
# photo: gt_album_a089 # photo_caption: A dream about salmon onigiri
Actually, last night I dreamed about a convenience store onigiri. Salmon. Even the part where you peel the wrapper in three steps was in the dream.
# speaker: heroine
# voice: gt_agra_date_ram_bagh_008
It's a trip I wanted to take myself, and I still think about going home. That's not fair, is it? I'm having fun. I'm having so much fun.
* [“I want miso soup, too.” # option: miss_miso]
    # profile: honest
    # memory: gt_agra_date_ram_bagh_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_ram_bagh_009
        You too? Oh. I feel like I lost a little, as if I was the only one whining.
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,sparkle
        # voice: gt_agra_date_ram_bagh_010
        Really? Good. It wasn't only me.
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_ram_bagh_011
        Miso soup and onigiri. When we get home, that's a whole set meal.
    }
* [“Wanting to go home and wanting to be here can both be true.” # option: both_true]
    # profile: attentive
    # memory: gt_agra_date_ram_bagh_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_ram_bagh_012
        ...I'm happy you say that. But it feels like you tied it up too neatly.
    - else:
        # speaker: heroine
        # voice: gt_agra_date_ram_bagh_013
        ...Yeah. Both are true. I don't have to choose one.
    }
* [“Then let's flip that list over.” # option: flip_list]
    # profile: playful
    # memory: gt_agra_date_ram_bagh_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_ram_bagh_014
        I was being a little serious just now. But okay. Let's flip it.
    - else:
        # speaker: heroine
        # emotion: surprised
        # voice: gt_agra_date_ram_bagh_015
        Flip it? Oh, I get it. Let's try.
    }
-
# speaker: narrator
After that, you kept adding to it together, and the back cover filled up with complaints.
# speaker: narrator
# photo: gt_album_a090 # photo_caption: When you flip the complaints
Then you read it again from the top. This time, you turned each one into something you would miss after going home.
# speaker: heroine
# voice: gt_agra_date_ram_bagh_030
Without the car horns, it might be too quiet to sleep. And chai isn't sold at convenience stores in Japan.
# speaker: heroine
# voice: gt_agra_date_ram_bagh_031
A country where, if you ask for directions, a whole crowd of strangers thinks about it together. Probably only here.
# speaker: heroine
# emotion: smile
# voice: gt_agra_date_ram_bagh_017
If you flip a complaint over, it becomes something you miss.
# speaker: narrator
Even Babur had things he praised in this country. One was the cool wind in the rainy season.
{
- cond("item gt_delhi_rain_attar held"):
    # speaker: heroine
    # voice: gt_agra_date_ram_bagh_018
    Rain. The thing I bought in the alley was the smell of rain, too. The emperor and I have the same taste.
- cond("flag gt_agra_rain_on_lawn"):
    # speaker: narrator
    The little bottle of rain smell you bought in Delhi was stolen by a monkey at Akbar's Tomb and broke on the lawn.
    # speaker: heroine
    # voice: gt_agra_date_ram_bagh_019
    Rain. My rain already fell on the deer's lawn, thanks to the monkey. But so we did have the same taste as the emperor.
- else:
    # speaker: heroine
    # voice: gt_agra_date_ram_bagh_020
    A man who complained about everything praised the rain. That's kind of cute.
}
# speaker: narrator
# term: gt_term_maggi
When you left the garden, there was a small tea stall across the road.
# speaker: narrator
Three plastic chairs and a big pot of steam.
# speaker: narrator
You ordered instant Maggi noodles and two chai.
The owner who brought the noodles looked back and forth between you and grinned.
# speaker: gt_agra_ram_bagh_tea_master
# voice: gt_agra_date_ram_bagh_agra_ram_bagh_tea_master_001
You're Samir's guests, aren't you? From the room with the swans. In this town, that honeymoon couple is famous.
# speaker: heroine
# reaction: heroine,surprised_big,sweat
# voice: gt_agra_date_ram_bagh_021
H-how do you know?! And we're not newlyweds!
# speaker: gt_agra_ram_bagh_tea_master
# voice: gt_agra_date_ram_bagh_agra_ram_bagh_tea_master_002
# photo: gt_album_a091 # photo_caption: Gossip boils faster than noodles # photo_with: gt_agra_ram_bagh_tea_master
Because Samir tells everyone he meets. In this town, gossip boils faster than noodles.
* [“We're not newlyweds.” # option: not_newlyweds]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_ram_bagh_022
        ...You don't have to deny it that firmly. I mean, it's true.
    - else:
        # speaker: gt_agra_ram_bagh_tea_master
        # voice: gt_agra_date_ram_bagh_agra_ram_bagh_tea_master_003
        Everyone says that at first.
        # speaker: heroine
        # reaction: heroine,exasperated,gloom
        # voice: gt_agra_date_ram_bagh_023
        That's what Samir said... Is everyone in this town connected?
    }
* [“We're not newlyweds. ...Not yet.” # option: for_now]
    # profile: bold
    # set: gt_agra_said_for_now
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_date_ram_bagh_024
        ...You say a joke like that here? The shop owner will take it seriously.
        # speaker: narrator
        # leave: gt_agra_ram_bagh_tea_master
        The tea stall owner seemed to take it seriously, and put down two boiled eggs you hadn't ordered.
    - else:
        # speaker: heroine
        # reaction: heroine,shy_deep,blush
        # voice: gt_agra_date_ram_bagh_025
        ...What does “not yet” mean?
        # speaker: narrator
        # emotion: shy
        # leave: gt_agra_ram_bagh_tea_master
        The tea stall owner nodded in satisfaction and put down two boiled eggs you hadn't ordered.
        # speaker: narrator
        She slurped her noodles and didn't look at you for a while.
    }
* [Laugh it off # option: laugh_it_off]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_date_ram_bagh_026
        Don't brush it off. ...If you don't deny it properly, it's a problem for me.
    - else:
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_ram_bagh_027
        Don't brush it off. Deny it properly. No, I'll do it. We're not newlyweds!
        # speaker: gt_agra_ram_bagh_tea_master
        # voice: gt_agra_date_ram_bagh_agra_ram_bagh_tea_master_004
        Yes, yes.
    }
-
# speaker: narrator
The Maggi was unlike any instant noodles in Japan. The spices were strong, and it was a little sweet.
# speaker: heroine
# voice: gt_agra_date_ram_bagh_028
# photo: gt_album_a093 # photo_caption: Not a Japanese taste, but nostalgic
It's nothing like Japanese food, but somehow, it feels a little nostalgic.
# speaker: heroine
# emotion: smile
# voice: gt_agra_date_ram_bagh_029
When we get home, I'll miss this too, won't I? One more thing to miss. That makes me a little happy.
-> END

// 【3】手伝いの knot：インドの不満リスト（噛み合いでない選択）
=== gt_agra_ram_bagh_complaints ===
* [“Car horns.” # option: list_horns]
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_ram_bagh_complaints_001
    Strong from the first one. And horns that answer horns.
* [“The chai is sweet whatever you order.” # option: list_sweet_chai]
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing,question
    # voice: gt_agra_ram_bagh_complaints_002
    But you drink all of it every time. So do I.
* [“Nothing ever comes on time.” # option: list_late]
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,exasperated,sigh
    # voice: gt_agra_ram_bagh_complaints_003
    Right. Our train, the autos, even the water we ordered just now.
- ->->
