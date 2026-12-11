INCLUDE modules.ink
-> DONE

// フマユーン廟の場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: observation delhi_humayun_tomb
name: Humayun's Tomb
description: A garden divided into four by water channels. On the benches in the shade, many pairs sit a little apart.
image_asset: gt_img_delhi_humayun_tomb
clues:
:::

// 観光案内。
=== gt_delhi_humayun_tomb_guide ===
# background: gt_bg_delhi_humayun_tomb
# speaker: narrator
# term: gt_term_humayun
# term: gt_term_charbagh
The garden of Humayun's Tomb was divided into four parts by straight water channels. Beyond them, the tomb of red stone and white marble sat calmly.
# speaker: heroine
# reaction: heroine,happy,sparkle
# photo: gt_album_d023 # photo_caption: A garden divided into four by water channels
So quiet... Where did all the road noise go?
# speaker: narrator
# term: gt_term_rose_ringed_parakeet
After the flood of car horns, the birds sounded very loud in your ears. Green parrots flew from tree to tree.
# speaker: narrator
# item_out: gt_delhi_kamla_memo 3
{heroine_name} opened the scrap of cardboard and read the third line aloud.
# speaker: heroine
# photo: gt_album_d024 # photo_caption: Counting to the shade of the third tree
The third tree... one, two, three. Maybe that one. There's a bench, and it does look cool.
# speaker: narrator
On the bench in the shade, a young man and woman sat, with a gap big enough for one person between them. In the shade of other trees, there were similar pairs.
# speaker: heroine
# reaction: heroine,teasing,question
Hey, did you notice? There are so many pairs that aren't families. And they all sit a little apart.
# speaker: narrator
# emotion: smile
She giggled, and then her face turned thoughtful.
# speaker: heroine
Kamla's “shade of the third tree” might be... No, let's not imagine things on our own. That's rude.
# speaker: narrator
Saying that, she looked back at the third tree once more.
# speaker: heroine
# emotion: smile
# photo: gt_album_d025 # photo_caption: “...But I imagined it a little.”
...But I imagined it a little. Let's go see inside the tomb. If we walk along the water channel, we should see it from the front.
->->

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_delhi_main_humayun_tomb_battle ===
# scene
# title: The Third Friend
# on_done: count delhi_stories
# person: gt_suresh
-> gt_delhi_humayun_tomb_guide ->
# background: gt_bg_delhi_humayun_tomb
# speaker: narrator
# leave: enemy
In the shade of a tree by the water channel, while {heroine_name} was looking up at the tomb's dome, someone grabbed her arm.
# speaker: narrator
It was a girl about twenty. Next to her was a young man of the same age. Both of them had gone pale.
# speaker: gt_mehr
# unnamed
# photo: gt_album_d026 # photo_caption: “Please, be my friends for ten minutes!” # photo_with: gt_mehr gt_kabir
Please, be my friends for ten minutes!
# speaker: heroine
# reaction: heroine,surprised,interrobang
F-friends? Right now?
# speaker: gt_mehr
# cutin: name
I'm Mehr. This is Kabir. We're classmates at university. My uncle just came in through the west gate.
# speaker: gt_kabir
# cutin: name
...I'm Kabir.
# speaker: gt_mehr
If he sees us alone together, my mother will know before dinner. If my mother knows, all my relatives will know!
# speaker: narrator
She spoke fast.
# speaker: gt_mehr
Kabir studies history, so we'll say he's showing foreign friends around. You two are my pen pals. Please!
# speaker: heroine
# emotion: worried
Um, but I don't tell lies...
# speaker: gt_suresh
# unnamed
Mehr!
# speaker: narrator
# term: gt_term_kurta
A deep voice came before any answer. A mustache, a kurta stretched tight over his belly, and for some reason a newspaper in his hand. He was walking toward you with big steps.
# speaker: gt_suresh
# unnamed
What are you doing in a place like this? ...Who is that young man?
# speaker: narrator
Mehr explained that you were foreign friends, and that her classmate was your guide. {heroine_name} didn't deny it. It was closer to saying she missed the chance to deny it.
# speaker: enemy
# introduce: gt_suresh
I'm Suresh. This girl's uncle. I was an income tax inspector for thirty-five years. I can smell a report that doesn't add up.
# speaker: narrator
# photo: gt_album_d027 # photo_caption: A former inspector using a newspaper as a baton # photo_with: gt_suresh gt_mehr gt_kabir
Suresh pointed his nose at you and actually made a sniffing motion. Then he rolled up his newspaper and waved it like a conductor's baton.
# speaker: enemy
If you were shown around, you can answer this, right? How did the emperor who rests here die?

::: quiz gt_delhi_humayun_library_stairs
difficulty: easy
question: The uncle tests the 'foreign friends'. How did Emperor Humayun die?
answer: He fell down the stairs in his library.
answer: Someone put poison in his food at a wedding party in Agra.
answer: He died in a river. He was crossing it on an elephant.
correct: 1
hint: He was an emperor who loved books. When he heard the call to prayer, where did he turn around in a hurry?
right: In 1556, Humayun slipped on the steep stairs of the building he used as a library when he heard the call to prayer. He died a few days later.
wrong: It was not poison or drowning. The cause of death is said to be a fall down the steep stairs of the library. It happened just after he heard the call to prayer.
:::

# background: gt_bg_delhi_humayun_tomb
{ quiz_correct:
    # speaker: enemy
    ...The library stairs. Hm. It seems you really listened.
    # speaker: narrator
    Kabir's shoulders visibly dropped. He seemed to have been holding his breath.
- else:
    # speaker: enemy
    # reaction: enemy,question
    With a guide, that's your answer? He fell down the steps of the library. He turned around at the sound of the call to prayer.
    # speaker: narrator
    Kabir quickly cut in.
    # speaker: gt_kabir
    I did explain it. They just forgot.
    # speaker: narrator
    Suresh's eyes narrowed.
}
# speaker: narrator
# term: gt_term_sher_mandal
While Suresh wrote something in his notebook, Mehr whispered in {heroine_name}'s ear.
# speaker: gt_mehr
Thank you. Just a little longer.
# speaker: heroine
# emotion: worried
...I'm sorry. Staying quiet feels like part of the lie. It hurts.
# speaker: narrator
Mehr's eyes wavered for a moment. But her uncle turned around faster.
# speaker: enemy
Next item. The books are read from the entrance. The first tomb you saw as you came in. Whose tomb is that?
# speaker: narrator
The tip of the newspaper pointed toward the main gate. Kabir started to answer, but one glare from his uncle shut his mouth.
# speaker: enemy
I'm not asking you. I'm asking our guests.

::: quiz gt_delhi_humayun_first_tomb
difficulty: medium
question: 'The first tomb you see when you come in. Whose is it?' Which answer is right?
answer: A tomb that the British moved here from Agra in the 1800s.
answer: Isa Khan's. He was an important man at the court of Sher Shah Suri. It was built before Humayun's tomb.
answer: The tomb of Humayun's cook. His son Akbar built it.
correct: 2
hint: The tomb that welcomes you at the entrance is older than Humayun's Tomb. Its owner lived at the court of a different king.
right: Isa Khan's tomb near the entrance was built in 1547-48, as its inscription shows, so it is older than Humayun's Tomb. Isa Khan was an important man at the court of Sher Shah Suri.
wrong: The first tomb you meet is Isa Khan's, a man of Sher Shah Suri's court. Its inscription says it was built in 1547-48, so it is older than Humayun's Tomb.
:::

# background: gt_bg_delhi_humayun_tomb
{ quiz_correct:
    # speaker: enemy
    # term: gt_term_isa_khan
    Isa Khan. Correct. ...At the entrance of Humayun's Tomb, the tomb of a man who served another king greets you. Interesting, isn't it?
    # speaker: narrator
    Suresh was the one who asked the question, yet he looked a little proud.
- else:
    # speaker: enemy
    # term: gt_term_isa_khan
    # term: gt_term_sher_shah
    Wrong. Isa Khan, a man of Sher Shah's court. It's older than Humayun's Tomb. You already tripped on the entrance report.
    # speaker: narrator
    Mehr's hand tightly gripped {heroine_name}'s sleeve.
}
# speaker: narrator
Suresh looked at his watch. It was the third time. His eyes drifted not toward you, but toward the east gate.
# speaker: narrator
# photo: gt_album_d028 # photo_caption: A red rose peeking from his breast pocket # photo_with: gt_suresh
Something red peeked out of his kurta's breast pocket. A rose. He changed his posture, as if to hide it with the newspaper.
# speaker: heroine
# reaction: heroine,teasing,question
...Um, Suresh. Are you meeting someone?
# speaker: enemy
# reaction: enemy,sweat
Don't question an inspector. I'm the one who asks questions.
# speaker: narrator
He cleared his throat once. His voice got a little louder.
# speaker: enemy
Last item. In September 1857, what happened at this tomb?

::: quiz gt_delhi_humayun_1857_arrest
difficulty: medium
question: Last question: what happened at Humayun's Tomb in September 1857?
answer: The British had a royal wedding in its garden.
answer: The tomb closed for repairs for the first time.
answer: The British caught the last Mughal emperor there.
correct: 3
hint: After the uprising was put down, the last emperor ran to the place where his ancestors rest.
right: On 19 September 1857, the last Mughal emperor, Bahadur Shah Zafar, was caught by the British while he was sheltering in the tomb of his ancestor Humayun.
wrong: In September 1857, the last Mughal emperor, Bahadur Shah Zafar, was arrested by the British at this tomb. He had run to the place where his ancestors rest.
:::

# background: gt_bg_delhi_humayun_tomb
{ quiz_correct:
    # speaker: enemy
    The last emperor ran to his ancestors' tomb and was caught here. ...Pass. No errors in your report.
    # speaker: enemy
    That's all for the inspection. ...Now, you young people may go. I have some other business here.
- else:
    # speaker: enemy
    The last emperor was caught here. He ran into his ancestors' tomb. ...Well, fine. I'll let you pass.
}
# speaker: narrator
# term: gt_term_bahadur_shah_zafar
Then a woman's voice came from the east gate.
# speaker: gt_meena
# unnamed
Suresh!
# speaker: narrator
A woman in a pale-colored sari was waving.
# speaker: narrator
# se: paper_drop
# reaction: enemy,exclamation
# photo: gt_album_d029 # photo_caption: The newspaper falls, the rose is revealed # photo_with: gt_suresh gt_meena gt_mehr gt_kabir
The newspaper fell from Suresh's hand, and the rose in his breast pocket was revealed to everyone.
# speaker: narrator
Mehr's eyes slowly narrowed.
# speaker: gt_mehr
...Uncle. That rose. Who is it for?
# speaker: enemy
# reaction: enemy,sweat
A university classmate. She contacted me for the first time in forty years, and... no, wait, this is an investigation.
# speaker: narrator
# pause: 800
Silence. Only the wind crossed over the garden's water channel. Suresh was the first to speak.
# speaker: enemy
I have a proposal. Today, in this tomb, nobody met anybody.
# speaker: gt_mehr
No objection.
# speaker: narrator
# photo: gt_album_d030 # photo_caption: “Today, in this tomb, nobody met anybody.” # photo_with: gt_suresh gt_mehr gt_kabir
Mehr answered at once, and Kabir nodded many times. All three pairs of eyes turned to {heroine_name}.
# speaker: heroine
# emotion: serious
I won't tell anyone. I don't have anyone to tell, anyway.
# speaker: heroine
...But I hope that someday you can tell your mother yourselves. Both of you.
# speaker: enemy
Both of us? ...Am I included?
# speaker: heroine
You are.
# speaker: narrator
Suresh picked up the fallen newspaper and smiled a little.
# speaker: enemy
There's something I learned in thirty-five years at the tax office.
# speaker: enemy
The reports that never add up are the family books.
# speaker: enemy
When I was young, all the young people met here too.
{
- quiz_score == 3:
    # speaker: enemy
    Your report was perfect. As an inspector, I'll say this. ...It was so perfect that it was suspicious.
- quiz_score == 2:
    # speaker: enemy
    Your report had just one mistake. Today, I'll forgive it with a correction.
- else:
    # speaker: enemy
    Your report is full of holes. But today I met nobody, so I saw nothing.
}
# speaker: narrator
# leave: enemy
# photo: gt_album_d031 # photo_caption: To the east gate, to the west gate # photo_with: gt_suresh gt_mehr gt_kabir
The uncle went to the east gate, and the two young people to the west gate. Without looking back at each other, they walked in different directions.
# speaker: heroine
# reaction: heroine,exasperated,sigh
...I became a fake friend, then a fake partner in crime, and in the end I even passed the audit.
-> END
