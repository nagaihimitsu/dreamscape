INCLUDE modules.ink
-> DONE

// アクバル廟のデート（二人きり。ほかに出るのは猿とブラックバックと、番人が少し。噛み合いの選択は2回）。
// デリーで買った雨の匂いの小瓶（gt_delhi_rain_attar）を持っていれば、猿が盗むのはそれ。
// 猿への応じ方（取引・追う・待つ）は手伝いの knot の選択（関係値はここ）。どれでも最後に猿が盗んだ物を落とし、
// ミニゲーム「猿の落とし物」（# minigame: monkey_catch、手伝いの knot gt_agra_akbar_tomb_monkey_catch_*）で受け止める。
// 小瓶を受け止められなければ（fumbled・missed）瓶が割れて小瓶は「使った」になり、芝生に雨の匂いの場面になる。
// サングラスは、受け止めても落としても無事に戻る。

::: destination agra_akbar_tomb
name: Akbar's Tomb
description: A tomb that Emperor Akbar himself began and his son Jahangir finished.
background: gt_bg_agra_akbar_tomb
:::

::: date gt_agra_date_akbar_tomb
kind: normal
title: A Deal With a Monkey
description: In a tomb garden with blackbuck, a monkey steals your things. In front of the grave of an emperor who could not read, you become the one who reads the guide pages aloud.
clear_title: A Garden Ruled by Deer and Monkeys
clear_description: In the garden of an emperor's tomb, monkeys went after your things and blackbuck kept watch. In place of the emperor who could not read, you read the guide pages out loud.
min_romance_stage: 1
destination: agra_akbar_tomb
reward_only_once: true
background: gt_bg_agra_akbar_tomb
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_agra_date_akbar_tomb_memory
title: A Deal With a Monkey
description: A lawn with blackbuck, and a commotion with an apprentice monkey. To be read to is to be trusted.
:::

// 【3】
=== gt_agra_date_akbar_tomb ===
# scene: date
# title: A Deal With a Monkey
# when: count agra_stories >= 1
# hint: After finishing one sight in Agra
# background: gt_bg_agra_akbar_tomb
# speaker: narrator
# term: gt_term_akbar
Akbar's Tomb in Sikandra felt like a whole palace, and that was only the gate.
# speaker: narrator
Through the big red sandstone gate, a wide lawn opened up. The tomb lay low beyond it.
# term: gt_term_blackbuck
A few animals with dark backs were eating grass on the lawn. They were blackbuck. You can see a herd of them in the gardens of this tomb.
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
# voice: gt_agra_date_akbar_tomb_001
# photo: gt_album_a067 # photo_caption: Deer at a king's tomb
Deer! At a king's tomb! Look at those horns, all twisted. How do they grow like that?
* [“Let's not go close. We can watch from here.” # option: watch_from_here]
    # profile: attentive
    # memory: gt_agra_date_akbar_tomb_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_akbar_tomb_002
        ...Yeah. I wanted a closer look, though. But it'd be sad to scare them.
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_akbar_tomb_003
        Yeah. I can almost hear them chewing from here. Oh, one of them looked at us.
    }
* [“Guess how many times the horns twist.” # option: guess_the_twists]
    # profile: playful
    # memory: gt_agra_date_akbar_tomb_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_agra_date_akbar_tomb_004
        I can't count them, we're too far... Oh, it put its head down again.
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: gt_agra_date_akbar_tomb_005
        Um, one, two, three, four! No, maybe five. That's not fair, stay still.
    }
* [“Let's get closer.” # option: get_closer]
    # profile: bold
    # memory: gt_agra_date_akbar_tomb_memory
    { romance_result == "negative":
        # speaker: narrator
        After three steps, all the blackbuck raised their heads at once and ran off across the lawn.
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_akbar_tomb_006
        ...They ran away. We were a bit too fast.
    - else:
        # speaker: narrator
        You moved closer slowly, and only one of them stayed. You were close enough to see the lines on its horns.
        # speaker: heroine
        # emotion: surprised
        # voice: gt_agra_date_akbar_tomb_007
        # photo: gt_album_a068 # photo_caption: The one with long eyelashes
        So close! Its eyelashes are long.
    }
-
# speaker: narrator
You were watching the blackbuck. Then it happened.
{ cond("item gt_delhi_rain_attar held"):
    -> gt_agra_akbar_tomb_monkey_attar ->
- else:
    -> gt_agra_akbar_tomb_monkey_glasses ->
}
# speaker: narrator
# leave: gt_agra_akbar_guard
When the guard went back toward the gate, she opened the English guide to the tomb on her phone. You looked at the screen together.
// 案内の英文と訳（2026-11-15のユーザー判断「英語の原文を出し、下に日本語の訳を添える」）。読めなかったことは
// 「伝えられている」に留める（出典は romance/date_destinations.json の agra_akbar_tomb の facts。「毎日」は The Tribune の
// B.N. Goswamy の記事が引くアブル・ファズルの「daily」。『アーイーニ・アクバリー』の原典は開いていない）。
# speaker: narrator
# letter: card
# translation: アクバルは、生涯、文字を読めなかったと伝えられている。
Akbar is said to have never learned to read.
# speaker: narrator
# letter: card
# translation: それでも本が大好きで、毎日、人に読み上げさせていた。
Still, he loved books, and every day he had people read them aloud to him.
# speaker: narrator
# letter: card
# translation: 宮廷には、たくさんの写本が集められていた。
Many handwritten books were collected at his court.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_date_akbar_tomb_008
He couldn't read, but he loved books... Being read to means trusting that the person reads exactly what's written, right?
# speaker: heroine
# emotion: teasing
# voice: gt_agra_date_akbar_tomb_009
So read me that page. I'll listen like an emperor.
* [Read it seriously # option: read_plainly]
    # profile: honest
    { romance_result == "negative":
        # speaker: narrator
        You read it line by line, just as it was written. Around the third line, her eyes drifted toward the blackbuck.
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_agra_date_akbar_tomb_010
        Sorry, I was watching the deer. I'm a terrible emperor.
    - else:
        # speaker: narrator
        # photo: gt_album_a077 # photo_caption: Listening like an emperor
        You read it line by line, just as it was written. She folded her arms, closed her eyes, and nodded like a proper emperor.
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_akbar_tomb_011
        Very good. Being read to is nice. Words turn into a person's voice and reach you.
    }
* [Read it loudly, like an actor # option: read_grandly]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_agra_date_akbar_tomb_012
        Too loud... That family is looking at us.
    - else:
        # speaker: narrator
        You read in a voice that could reach the gate. A family nearby turned around, and even the blackbuck raised their heads.
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_agra_date_akbar_tomb_013
        # photo: gt_album_a078 # photo_caption: “You're too loud!”
        Ha ha, you're too loud! The emperor didn't ask for that much.
    }
* [Mix in one false line as you read # option: read_with_a_lie]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_date_akbar_tomb_014
        You just lied, didn't you? ...And I only just said that being read to means trusting someone.
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: gt_agra_date_akbar_tomb_015
        Wait. Did it just say “The emperor made a deal with a monkey”?
        # speaker: heroine
        # voice: gt_agra_date_akbar_tomb_016
        I'm only pretending to be the emperor. I can read English, you know. Reader of Akbar, you're fired.
    }
-
# speaker: narrator
On the way back, at the edge of the lawn, one blackbuck was staring at you.
# speaker: heroine
# voice: gt_agra_date_akbar_tomb_017
# photo: gt_album_a079 # photo_caption: Deer and monkeys like the owners
This is a king's tomb, but the deer and monkeys seem like the owners. We're just guests, and they've pushed us around.
-> END

// 【3】手伝いの knot：雨の匂いの小瓶を盗まれたとき（噛み合いでない選択）
=== gt_agra_akbar_tomb_monkey_attar ===
# speaker: narrator
# item_out: gt_delhi_rain_attar
# emotion: exasperated
Frowning in the heat, she took a small cloth bag out of her bag.
# speaker: heroine
# voice: gt_agra_akbar_tomb_monkey_attar_001
It's so hot, I miss the smell of rain. Just a little sniff, through the bag...
# speaker: narrator
# shake: window
# se: snatch
# term: gt_term_monkey
Before she finished, a gray shadow ran past from the side. The cloth bag was gone.
# speaker: narrator
A monkey was climbing the gate wall with the bag in one hand, looking down at you.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_akbar_tomb_monkey_attar_002
# photo: gt_album_a069 # photo_caption: “My rain!”
Hey! That's my rain! Give it back!
# speaker: narrator
# se: whistle
A whistle blew, and a young guard came running. He looked up at the monkey and sighed.
# speaker: gt_agra_akbar_guard
# voice: gt_agra_akbar_tomb_monkey_attar_agra_akbar_guard_001
Don't chase it. You have to make a deal. Trade it a drink and it will drop the bag.
# speaker: gt_agra_akbar_guard
# voice: gt_agra_akbar_tomb_monkey_attar_agra_akbar_guard_002
# term: gt_term_vrindavan_monkeys
The monkeys in a town called Vrindavan are famous. They steal glasses and trade them for juice. The one here is still an apprentice.
* [Buy a juice box at the stall and offer a trade # option: attar_trade]
    # money: -20
    # rel: trust +1
    # speaker: narrator
    You held the juice box high, and the monkey tilted its head.
    # speaker: narrator
    It took the small bottle out of the cloth bag and kept comparing the bottle with your juice.
    When you tossed the juice up to the wall, the monkey caught it with one hand. The other hand was still holding the bottle.
    -> gt_agra_akbar_tomb_monkey_catch_attar ->
    { cond("item gt_delhi_rain_attar held"):
        # speaker: narrator
        On top of the wall, the monkey skillfully found the hole for the straw.
        # speaker: heroine
        # emotion: teasing
        # voice: gt_agra_akbar_tomb_monkey_attar_007
        It's a deal, then. ...Thank you very much?
        # speaker: narrator
        # photo: gt_album_a071 # photo_caption: A polite bow to the monkey on the wall
        She bowed politely to the monkey on the wall. The monkey was drinking its juice and didn't see it.
    }
* [Run after it to the foot of the wall # option: attar_chase]
    # rel: spark +1
    # speaker: narrator
    When you ran to the foot of the wall, the monkey got scared and jumped higher. The small bottle slipped out of the bag.
    -> gt_agra_akbar_tomb_monkey_catch_attar ->
* [“Let's wait. The monkey needs time to think, too.” # option: attar_wait]
    # rel: affection +1
    # speaker: narrator
    While you waited, the monkey opened the bag and took out the small bottle.
    # speaker: narrator
    It bit the stopper and pulled. It wouldn't come out.
    # speaker: narrator
    # photo: gt_album_a070 # photo_caption: The bottle in the air
    It sniffed around the stopper... and sneezed loudly. The bottle left its hand.
    -> gt_agra_akbar_tomb_monkey_catch_attar ->
-
{ cond("flag gt_agra_rain_on_lawn"):
    # speaker: narrator
    # se: glass_break_small
    A small clink on the stone path.
    The next moment, the smell spread. It was the smell of earth, like the first rain at the end of summer falling on the dry lawn.
    # speaker: narrator
    A little way off, the blackbuck all raised their heads at once.
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: gt_agra_akbar_tomb_monkey_attar_004
    ...The deer think it's raining.
    # speaker: narrator
    # photo: gt_album_a073 # photo_caption: Akbar's Tomb that smelled of rain
    # emotion: happy
    She looked down at the broken bottle and said nothing for a while. Then she couldn't hold it in and started to laugh.
    # speaker: heroine
    # emotion: happy
    # voice: gt_agra_akbar_tomb_monkey_attar_005
    When it rains in Japan, I was going to remember that alley. But it rained first on the lawn in India.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_akbar_tomb_monkey_attar_006
    But maybe that's good. Now there are two places I'll remember whenever it rains. The alley, and the deer.
}
- ->->

// 【3】手伝いの knot：猿が落とした小瓶を受け止める（噛み合いでない、場面の中の選択。取引・追う・待つのどれからも来る）。
// 選択肢の代わりにミニゲーム「猿の落とし物」。結果の選択肢に関係値は付けない（腕前で関係値が動かないように）。
// 弾いた・届かなかったときは小瓶を使う（割れる）。ここへ来る道は、デートの knot の cond("item gt_delhi_rain_attar held") の中だけ。
// おまかせは fumbled：雨の場面（アルバムの写真 a39）へ進む（クリケットのおまかせも、写真のある結末へ進むのと同じ考え）。
=== gt_agra_akbar_tomb_monkey_catch_attar ===
# speaker: narrator
# minigame: monkey_catch auto fumbled art.wall gt_img_agra_akbar_tomb_gate art.monkey gt_mg_monkey_hold art.monkey_open gt_mg_monkey_open art.monkey_laugh gt_mg_monkey_laugh art.monkey_peer gt_mg_monkey_peer art.ledge gt_mg_monkey_ledge art.bottle gt_mg_monkey_bottle art.glasses gt_mg_monkey_glasses art.shell gt_mg_monkey_shell art.hand_left gt_mg_paw_cup_left art.hand_right gt_mg_paw_cup_right
The small bottle fell from the wall... or almost did, then went back into the monkey's hand. It was teasing you. Your hands went out before you could think.
* [Catch the falling bottle with both hands # option: caught]
    # speaker: narrator
    # item_out: gt_delhi_rain_attar
    A small, cool weight settled into your hands. When you opened your fingers, the bottle was there, not broken.
    # speaker: heroine
    # item_out: gt_delhi_rain_attar
    # reaction: heroine,surprised_big,sparkle
    # voice: gt_agra_akbar_tomb_monkey_catch_attar_001
    # photo: gt_album_a072 # photo_caption: My rain is safe
    My rain is safe!
    # speaker: heroine
    # emotion: teasing
    # voice: gt_agra_akbar_tomb_monkey_catch_attar_002
    ...That was a little cool just now. Just a little.
    # speaker: narrator
    She took the bottle and this time put it at the very bottom of her bag.
* [Almost catch it, but flick it with your fingertips # option: fumbled]
    # use: gt_delhi_rain_attar
    # set: gt_agra_rain_on_lawn
    # speaker: narrator
    For a moment, your fingertips touched the cold glass. The bottle you thought you had caught bounced between your fingers and spilled out.
* [Your hand didn't reach it # option: missed]
    # use: gt_delhi_rain_attar
    # set: gt_agra_rain_on_lawn
    # speaker: narrator
    The bottle brushed past your outstretched hand and fell.
- ->->

// 【3】手伝いの knot：サングラスを盗まれたとき（噛み合いでない選択）
=== gt_agra_akbar_tomb_monkey_glasses ===
# speaker: narrator
# photo: gt_album_a074 # photo_caption: Sunglasses gone from my head
Squinting in the glare, she tried to pull down the sunglasses on top of her head. Her hand grabbed only air.
# se: snatch
# term: gt_term_monkey
A monkey was climbing the gate wall with the sunglasses in one hand, looking down at you.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# shake: window
# voice: gt_agra_akbar_tomb_monkey_glasses_001
Hey! Were those on my head just now?! I didn't feel a thing!
# speaker: narrator
# se: whistle
A whistle blew, and a young guard came running. He looked up at the monkey and sighed.
# speaker: gt_agra_akbar_guard
# voice: gt_agra_akbar_tomb_monkey_glasses_agra_akbar_guard_001
Don't chase it. You have to make a deal. Trade it a drink and it will drop the bag.
# speaker: gt_agra_akbar_guard
# voice: gt_agra_akbar_tomb_monkey_glasses_agra_akbar_guard_002
# term: gt_term_vrindavan_monkeys
The monkeys in a town called Vrindavan are famous. They steal glasses and trade them for juice. The one here is still an apprentice.
* [Buy a juice box at the stall and offer a trade # option: glasses_trade]
    # money: -20
    # rel: trust +1
    # speaker: narrator
    When you held the juice box high, the monkey chewed on the sunglasses' arm and kept comparing them with the juice.
    # speaker: narrator
    Soon it let go.
    -> gt_agra_akbar_tomb_monkey_catch_glasses ->
    # speaker: heroine
    # emotion: teasing
    # voice: gt_agra_akbar_tomb_monkey_glasses_002
    # photo: gt_album_a076 # photo_caption: Sunglasses with teeth marks
    There are teeth marks. But I can still wear them. They're a souvenir now.
* [Run after it to the foot of the wall # option: glasses_chase]
    # rel: spark +1
    # speaker: narrator
    When you ran to the foot of the wall, the monkey escaped higher, and there it put the sunglasses on its own face.
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_agra_akbar_tomb_monkey_glasses_003
    They suit it. Ha ha, what do I do, they really suit it.
    # speaker: narrator
    # emotion: teasing_big
    # photo: gt_album_a075 # photo_caption: A monkey that looks great in sunglasses
    As she laughed and took a photo, the monkey looked up at the sky through the sunglasses, tilted its head, took them off, and tossed them up.
    # speaker: narrator
    It seems they were darker than it expected.
    -> gt_agra_akbar_tomb_monkey_catch_glasses ->
* [“Let's wait. The monkey needs time to think, too.” # option: glasses_wait]
    # rel: affection +1
    # speaker: narrator
    While you waited, the monkey turned the sunglasses over, then back, chewed one arm, and let go as if it had lost interest.
    -> gt_agra_akbar_tomb_monkey_catch_glasses ->
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_akbar_tomb_monkey_glasses_004
    It came back when we waited. Waiting was cheaper than a trade.
- ->->

// 【3】手伝いの knot：猿が落としたサングラスを受け止める（噛み合いでない、場面の中の選択。小瓶と同じミニゲームを
// prefix glasses で。結果の選択肢に関係値は付けない）。どの結果でも、サングラスは無事に戻る。
=== gt_agra_akbar_tomb_monkey_catch_glasses ===
# speaker: narrator
# minigame: monkey_catch prefix glasses thing glasses auto caught art.wall gt_img_agra_akbar_tomb_gate art.monkey gt_mg_monkey_hold art.monkey_open gt_mg_monkey_open art.monkey_laugh gt_mg_monkey_laugh art.monkey_peer gt_mg_monkey_peer art.ledge gt_mg_monkey_ledge art.bottle gt_mg_monkey_bottle art.glasses gt_mg_monkey_glasses art.shell gt_mg_monkey_shell art.hand_left gt_mg_paw_cup_left art.hand_right gt_mg_paw_cup_right
The sunglasses fell from the wall... or almost did, then went back into the monkey's hand. It was teasing you. Your hands went out before you could think.
* [Catch the falling sunglasses with both hands # option: glasses_caught]
    # speaker: narrator
    The sunglasses dropped neatly into your hands.
* [Almost catch it, but flick it with your fingertips # option: glasses_fumbled]
    # speaker: narrator
    The sunglasses bounced once off your fingertips, spun around, and clinked on the stone path. When you picked them up, the lenses were not broken.
* [Your hand didn't reach it # option: glasses_missed]
    # speaker: narrator
    The sunglasses brushed past your hand and fell on the stone path. When you picked them up, the lenses were not broken.
- ->->
