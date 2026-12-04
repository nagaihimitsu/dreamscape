INCLUDE modules.ink
-> DONE

// ジャンタル・マンタルの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark jaipur_jantar_mantar
name: Jantar Mantar
description: An observatory with huge stone instruments lined up. In the shade of the Great Sundial, an astronomer is pressing an astrologer.
image_asset: gt_img_jaipur_jantar_mantar
battle: gt_jaipur_main_jantar_mantar_battle
observation: false
clues:
:::

::: episode gt_jaipur_main_jantar_mantar
kind: episode
landmark: jaipur_jantar_mantar
battle: gt_jaipur_main_jantar_mantar_battle
title: Calculating the Lucky Hour
description: In the shadow of the great sundial, an astronomer is protesting to an astrologer.
clear_title: The Time to Mother, the Content to Herself
clear_description: It was the astronomer who had read the time wrong. She will submit her thesis at 11:43. The content is hers whatever time she submits it.
:::

// 観光案内。
=== gt_jaipur_jantar_mantar_guide ===
# scene: guide
# background: gt_bg_jaipur_jantar_mantar
# speaker: narrator
# term: gt_term_samrat_yantra
# term: gt_term_jai_prakash
In the grounds of Jantar Mantar, there were shapes you had never seen.
# speaker: narrator
A giant staircase, a half-sphere hollow, triangular walls leaning toward the sky.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_jaipur_jantar_mantar_guide_001
A modern art park... no, it can't be. They say every one of these is a tool for measuring the sky.
# speaker: narrator
It was an observatory built in the eighteenth century by the king who founded Jaipur.
# speaker: narrator
They were stone instruments for measuring the positions of the stars and the sun with the naked eye, not with a telescope.
# speaker: heroine
# voice: gt_jaipur_jantar_mantar_guide_002
# photo: gt_album_j016 # photo_caption: Stone Tools for Measuring the Sky
People can walk right inside the tools. The tools are bigger than me.
# speaker: narrator
# photo: gt_album_j017 # photo_caption: Hat Brim and Sharp Shadows
The sun was strong. {heroine_name} pulled down the brim of her hat and squinted at the dark shadows on the ground.
# speaker: heroine
# emotion: neutral
# voice: gt_jaipur_jantar_mantar_guide_003
The shadows are so sharp. ...Here, maybe the shadows are part of the instruments.
# speaker: narrator
# term: gt_term_dhoti
In the shade of the biggest triangular wall, an old man in a white waist cloth sat with an old booklet open on his knees.
# speaker: narrator
A young woman in glasses was walking straight toward him.
# speaker: heroine
# reaction: heroine,worried,question
# voice: gt_jaipur_jantar_mantar_guide_004
...She's so fast. She looks angry about something.
-> END

::: battle gt_jaipur_main_jantar_mantar_battle
title: Calculating the Lucky Hour
description: In the shadow of the great sundial at Jantar Mantar, an astronomer is protesting to an astrologer. His mother chose the time to hand in his doctoral thesis by astrology.
landmark: jaipur_jantar_mantar
enemy_name: Divya
enemy_title: Astronomer who is strict about time
enemy_description: A doctoral student who studies the stars at a research institute in Bengaluru. He lives in a world of seconds. He says plainly that a time picked by astrology has no basis.
quiz: gt_jaipur_main_jantar_mantar_quiz
background: gt_bg_jaipur_jantar_mantar
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_jaipur_main_jantar_mantar_battle ===
# scene: battle
# background: gt_bg_jaipur_jantar_mantar
# speaker: narrator
The slope of the huge triangle stretched toward the sky.
# speaker: narrator
The Samrat Yantra, one of the biggest sundials in the world.
# speaker: narrator
In its shade, an argument had begun.
# speaker: gt_jaipur_jantar_woman
# unnamed
# voice: gt_jaipur_main_jantar_mantar_battle_divya_001
Eleven forty-three? You want me to hand in my astrophysics doctoral thesis at a time from a horoscope?
# speaker: narrator
# together: enemy gt_shastri
# term: gt_term_panchang
The voice came from the young woman in glasses. On the stone step across from her sat the old man in the white waist cloth, a well-used almanac on his knees.
# speaker: narrator
The old man gave you a light nod.
# speaker: gt_shastri
# cutin: name
# voice: gt_jaipur_main_jantar_mantar_battle_shastri_001
# term: gt_term_muhurat
I'm Shastri. Every morning I watch the shadows here. I'm the town's astrologer.
# speaker: enemy
# cutin: name
# voice: gt_jaipur_main_jantar_mantar_battle_divya_021
I'm Divya. I study stars at a research institute in Bengaluru.
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_022
My mother had this man choose the time without telling me.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_jaipur_main_jantar_mantar_001
So you came to protest in person...?
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_003
Yes. He says it's a time chosen by the sun. But there's no basis for it.
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_004
Noon is twelve o'clock. The sun is highest at twelve. Eleven forty-three is just a whim.
# speaker: narrator
Shastri said nothing and pointed with the tip of his cane at the shadow on the slope of the sundial.
# speaker: enemy
# photo: gt_album_j018 # photo_caption: An Argument in the Shade of the Great Sundial # photo_with: gt_jaipur_jantar_woman gt_shastri
# voice: gt_jaipur_main_jantar_mantar_battle_divya_023
Perfect. You're from another country, right? Please be my witness.
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_024
When it's twelve, this sundial will prove I'm right.
# speaker: narrator
{heroine_name} compared the shadow on the slope with the woman's confident face. A simple question came to her mind. What time was this shadow showing?

::: quiz gt_jaipur_jantar_local_time
difficulty: easy
question: What time does the shadow on the very big sundial, the Samrat Yantra, show?
answer: Indian Standard Time, the same time as on a mobile phone.
answer: The local time. It comes from where the sun is over Jaipur.
answer: London time, for the British officials long ago.
correct: 2
hint: A sundial knows only the sun above its head.
right: The Samrat Yantra's shadow shows local time, which is set by the sun's position over Jaipur. It is different from the standard time the whole country uses.
wrong: The sundial shows local time by the sun of this place. It is different from the standard time on a mobile phone and from London time.
:::

# background: gt_bg_jaipur_jantar_mantar
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_jantar_mantar_002
    What this sundial shows is the time set by Jaipur's sun, right? A different time from the one on a phone.
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_006
    ...Local time. Of course I know. It's basic astronomy.
- else:
    # speaker: narrator
    Shastri spoke gently.
    # speaker: gt_shastri
    # voice: gt_jaipur_main_jantar_mantar_battle_shastri_002
    The shadow shows the time of this town's sun. It's different from your phone.
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_007
    ...Local time. Of course I know. It's basic astronomy.
}
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_008
But that's just an error. A sundial only gives roughly the time. In our world, we count in seconds.
# speaker: narrator
The old man slowly shook his head. Then he pointed to the fine scale carved at the edge of the slope.
# speaker: gt_shastri
# voice: gt_jaipur_main_jantar_mantar_battle_shastri_003
Roughly, is it? Do you know how finely this instrument can measure time?
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_main_jantar_mantar_003
# photo: gt_album_j019 # photo_caption: The Scale Is So Fine
Wow... the scale is so fine. It wasn't big just to show off.

::: quiz gt_jaipur_jantar_two_seconds
difficulty: medium
question: How exact is the time on Jaipur's Samrat Yantra?
answer: To about two seconds.
answer: Only to the nearest hour.
answer: It only tells you if it is morning or afternoon.
correct: 1
hint: The instrument is huge so that its scale can be marked finely.
right: Jaipur's Samrat Yantra can measure time to about two seconds. Its huge size makes the fine scale possible.
wrong: It is accurate to about two seconds. On a bigger sundial, the movement of the shadow is easier to see, and the scale can be marked more finely.
:::

# background: gt_bg_jaipur_jantar_mantar
{ quiz_correct:
    # speaker: enemy
    # em: two seconds
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_009
    ...Just two seconds? With a stone instrument? Nearly three hundred years ago?
- else:
    # speaker: narrator
    Shastri said,
    # speaker: gt_shastri
    # em: two seconds
    # voice: gt_jaipur_main_jantar_mantar_battle_shastri_004
    It's two seconds.
    # speaker: narrator
    Divya's mouth stayed half open.
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_010
    ...Down to two seconds, with a stone instrument, nearly three hundred years ago?
}
# speaker: narrator
Some of the edge left Divya's voice. A researcher's face began to follow the scale on the slope.
# speaker: narrator
Noon came near. The three of you left the shade and watched the tip of the shadow. Divya held up her phone screen.
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_011
Exactly twelve. ...Look, the shadow...
# speaker: narrator
# pause: 800
The shadow had not reached the noon line. It was still clearly short of it.
# speaker: enemy
# reaction: enemy,interrobang
# voice: gt_jaipur_main_jantar_mantar_battle_divya_012
# photo: gt_album_j020 # photo_caption: Exactly Twelve, a Shadow That Doesn't Reach # photo_with: gt_jaipur_jantar_woman gt_shastri
Why? The sun should be highest at twelve!
# speaker: narrator
Shastri closed his almanac and finally stood up.
# speaker: narrator
His look at the young astronomer was not unkind. It was the look you give a grandchild's homework.

::: quiz gt_jaipur_jantar_time_correction
difficulty: hard
question: It is twelve o'clock on Divya's phone, but the shadow is not at the noon line yet. Why?
answer: The sundial has been broken since the early 1900s.
answer: The shadow only moves the right way when the moon is in the sky.
answer: You must change the sundial's time to get the phone's time. The change depends on where Jaipur is and on the time of year.
correct: 3
hint: Even if the whole country uses the same clock, the time when the sun is due south is different in the east and the west.
right: To change a sundial's local time into standard time, you use a formula that corrects for the difference in longitude and for the day-to-day shift of the seasons. Jaipur lies west of the standard time's reference line, so the sun is at its highest later than clock noon.
wrong: The sundial is not broken. To get standard time from local time, you need to correct for the difference in longitude and the shift with the seasons.
:::

# background: gt_bg_jaipur_jantar_mantar
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_jantar_mantar_battle_001
    The time on a phone is the national standard time, right?
    # speaker: heroine
    # voice: gt_jaipur_main_jantar_mantar_battle_002
    To get Jaipur's sun time, I think you have to correct for the difference in longitude and the shift in the seasons.
- else:
    # speaker: narrator
    The sign beside the slope explained the conversion. To change a sundial's local time into standard time, you correct for the difference in longitude and the shift in the seasons.
}
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_013
...Jaipur is west of the standard-time line. So the sun here is at its highest later than twelve.
# speaker: narrator
Divya put a hand on her forehead. It was something she should have known.
# speaker: narrator
It was just that she had never thought the old man in front of her would know it.
# speaker: narrator
Shastri opened his almanac and showed it. Next to eleven forty-three, a fine conversion was written in numbers.
# speaker: gt_shastri
# voice: gt_jaipur_main_jantar_mantar_battle_shastri_005
I calculated by this town's sun and changed it to your phone's time. Your mother only looks at the time on her phone.
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_jaipur_main_jantar_mantar_battle_divya_014
...And I said there was no basis. I'm sorry.
# speaker: narrator
The old man laughed and waved his hand.
# speaker: gt_shastri
# voice: gt_jaipur_main_jantar_mantar_battle_shastri_006
I'm not telling you to believe in horoscopes. But we have learned how to read the clock here since long ago.
# speaker: heroine
# voice: gt_jaipur_main_jantar_mantar_005
Divya, what time will you hand in your thesis?
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_015
...At eleven forty-three. Not because I believe in horoscopes. The contents are mine, whatever time I hand it in.
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_016
Then I can give the time to my mother. If she can sleep in peace, that's part of the calculation too.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_017
    Witness, you got everything right. ...You noticed before I did.
- battle_score == 2:
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_018
    Two right. That's enough for a witness. If you had missed at least one, I would have had no standing.
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_019
    Both of us were wrong today. On days when many people are wrong, you learn more.
}
# speaker: narrator
As she was leaving, Divya sat down again next to the old man.
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_020
Could you teach me how to read shadows, from the start?
# speaker: heroine
# reaction: heroine,smile,music
# voice: gt_jaipur_main_jantar_mantar_006
# photo: gt_album_j021 # photo_caption: An Astronomer and an Astrologer, the Same Shadow # photo_with: gt_jaipur_jantar_woman gt_shastri
An astronomer and an astrologer, looking at the same shadow. ...Somehow, it's a nice sight.
-> END
