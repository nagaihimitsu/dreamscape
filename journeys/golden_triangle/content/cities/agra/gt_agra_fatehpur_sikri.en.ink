INCLUDE modules.ink
-> DONE

// ファテープル・シークリーの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark agra_fatehpur_sikri
name: Fatehpur Sikri
description: A red stone city left on a ridge. On the stone steps of the huge gate, a man who read the inscription has collapsed.
image_asset: gt_img_agra_fatehpur_sikri
battle: gt_agra_main_fatehpur_sikri_battle
observation: false
clues:
:::

::: episode gt_agra_main_fatehpur_sikri
kind: episode
landmark: agra_fatehpur_sikri
battle: gt_agra_main_fatehpur_sikri_battle
title: A House on the Bridge
description: A builder collapses after reading the inscription on the great gate, and pushes you to decide his life for him.
clear_title: The One Who Didn't Decide
clear_description: He thanked you for not deciding for him. The four o'clock cement mixer came as planned. A reading room will be added at the back of the second floor.
:::

// 観光案内。
=== gt_agra_fatehpur_sikri_guide ===
# scene: guide
# background: gt_bg_agra_fatehpur_sikri
# weather: dust
# speaker: narrator
# photo: gt_album_a049 # photo_caption: A whole town on a ridge
You walked up the slope from the town below. On top of the ridge sat a whole town of red stone.
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_agra_fatehpur_sikri_guide_001
A whole town? Not a castle, but a town?
# speaker: narrator
# photo: gt_album_a050 # photo_caption: A town without the sounds of life
Palaces, squares, columned halls. Red sandstone everywhere. But there was no laundry and no calling of sellers.
# speaker: narrator
Only the sounds of daily life were missing.
# speaker: heroine
# emotion: neutral
# voice: gt_agra_fatehpur_sikri_guide_002
It's beautiful, but a little strange. There are shops and houses, but it feels like nobody lives here.
# speaker: narrator
# term: gt_term_buland_darwaza
In one corner of the town stood a huge gate. A high arch, so high you had to look up. Beneath it, steep stone steps went on and on.
# speaker: heroine
# reaction: heroine,exasperated,dizzy
# voice: gt_agra_fatehpur_sikri_guide_003
# photo: gt_album_a051 # photo_caption: A gate you climb
We have to climb these stairs...? I thought you walk through a gate. But this one you climb.
# speaker: narrator
# term: gt_term_calligraphy_band
After three rests, {heroine_name} finally reached the spot right under the arch.
# speaker: narrator
Looking up, you saw flowing letters cut into the stone in a band.
# speaker: heroine
# voice: gt_agra_fatehpur_sikri_guide_004
I wonder what it says. ...Even if I can't read it, I can tell it says something important.
# speaker: narrator
A man sat on the same step. He held his phone up to the writing, and his shoulders were shaking. Was he laughing, or crying?
# speaker: heroine
# reaction: heroine,worried,question
# voice: gt_agra_fatehpur_sikri_guide_005
...Is that man okay?
-> END

::: battle gt_agra_main_fatehpur_sikri_battle
title: A House on the Bridge
description: A builder who read the inscription on the great gate of Fatehpur Sikri has fallen onto the stone steps. At four in the afternoon, a mixer truck will come to pour the roof of his house.
landmark: agra_fatehpur_sikri
enemy_name: Mukesh
enemy_title: Builder who can't build only his own house
enemy_description: He has built other people's houses for thirty years. For three years, he has been building his own house, to live with his son and his wife. He wants to leave decisions to others only at his own site.
quiz: gt_agra_main_fatehpur_sikri_quiz
background: gt_bg_agra_fatehpur_sikri
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_agra_main_fatehpur_sikri_battle ===
# scene: battle
# background: gt_bg_agra_fatehpur_sikri
# speaker: narrator
# photo: gt_album_a052 # photo_caption: Right under the arch, a band of letters
# term: gt_term_buland_darwaza
# term: gt_term_calligraphy_band
Still catching her breath, {heroine_name} looked at the man on the same step. He was over fifty, and his hair still showed the mark of a helmet.
# speaker: narrator
He held a translation app on his phone up to the writing, making a sound that could be laughing or crying.
# speaker: gt_agra_fatehpur_man
# unnamed
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_001
Do not build a house... he says.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_main_fatehpur_sikri_001
A-are you all right?
# speaker: enemy
# cutin: name
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_002
Do I look all right? I'm Mukesh. I'm a builder. I've built other people's houses for thirty years, and for three years now I've been building my own.
# speaker: narrator
It was on the edge of Agra. Two floors. Four million rupees, from savings and loans.
# speaker: narrator
This afternoon at four, a mixer truck was due to come and pour the concrete for the roof.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_025
I came to ask the saint in this town's tomb for a sign.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_026
And then the gate gave me this. The world is a bridge. Do not build a house on it.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_027
...The sign came, didn't it?
# speaker: narrator
Mukesh held out his phone. The site manager's number was on the screen.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_004
Should I stop the mixer truck? You decide. You're a foreigner, so you have no ties here. You can say what's right.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_main_fatehpur_sikri_002
# photo: gt_album_a053 # photo_caption: The man holding his phone to the writing # photo_with: gt_agra_fatehpur_man
Me? I can't. That's for you to decide, Mukesh.
# speaker: enemy
# reaction: enemy,anger
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_005
How cold. And I came here for life advice.
# speaker: heroine
# emotion: worried
# voice: gt_agra_main_fatehpur_sikri_003
So you were asking for life advice...? But about your house, I still think it's your choice.
# speaker: narrator
Mukesh snorted and looked up at the arch again. He followed the rest of the translation with his finger.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_006
Anyway, who said this? The emperor? And he built a whole town himself!

::: quiz gt_agra_fatehpur_bridge_words
difficulty: medium
question: The words on the great gate say, 'The world is a bridge, pass over it, but build no houses on it.' Who first said these words?
answer: Jesus, son of Mary.
answer: Emperor Akbar. He wrote them on his wedding day.
answer: The man who built the gate. It was a joke for builders in the future.
correct: 1
hint: The gate of a Muslim emperor carries the words of a person who is also important in another religion.
right: The inscription on the gate's arch says, "Jesus, son of Mary (peace be upon him) said: The world is a bridge. Pass over it, but build no houses on it." In Islam, Jesus is also honoured as the prophet Isa.
wrong: The inscription quotes Jesus, son of Mary. It is not a joke by the emperor or a doodle by a workman.
:::

# background: gt_bg_agra_fatehpur_sikri
{ quiz_correct:
    # speaker: enemy
    # em: Jesus
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_007
    Jesus...? The Christian Jesus? On the gate of a Muslim emperor?
    # speaker: heroine
    # voice: gt_agra_main_fatehpur_sikri_004
    Yes. They say it's the words of Jesus, son of Mary.
- else:
    # speaker: enemy
    # em: Jesus
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_008
    ...Wait. It's in the rest of the translation. “Jesus, son of Mary, said.” The words of Christ. On the gate of a Muslim emperor?
}
# speaker: narrator
Mukesh kept his mouth open for a while. Then he started admiring a strange thing.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_028
An emperor must have a big heart.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_029
He carved another religion's words on the gate that celebrates his victory.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_030
...My client would never allow that.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_main_fatehpur_sikri_005
Your client must be strict.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_010
# photo: gt_album_a054 # photo_caption: “My client is me.” # photo_with: gt_agra_fatehpur_man
My client is me. That's why he's the strictest.
# speaker: narrator
He looked out over the red stone town beyond the steps. Palaces, squares, columned halls. A town where no one lived went on and on.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_011
But isn't it odd? An emperor who carved “do not build a house” built a whole town here in the first place. Why?

::: quiz gt_agra_fatehpur_saint_for_heir
difficulty: easy
question: Why did Emperor Akbar first go to the village of Sikri?
answer: To hunt tigers in the forests near a lake.
answer: To get away from a fire. The fire burned his palace in Agra.
answer: To ask the Sufi holy man Shaikh Salim Chishti for a blessing, so he could have a son.
correct: 3
hint: The emperor still had no heir. The prince who was born was given a certain person's name.
right: Akbar had no heir, so he asked for advice from Shaikh Salim Chishti, a Sufi saint of the village of Sikri. In 1569 a prince was born, and he was named Salim after the saint. He later became the emperor Jahangir.
wrong: Akbar came to see the saint Salim Chishti, hoping for an heir. The prince who was born was named Salim after this saint.
:::

# background: gt_bg_agra_fatehpur_sikri
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_012
    He wanted an heir. He came to see a saint. Then a son was born, and he built a town. ...A whole town, for his son.
- else:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_013
    An heir, right. He came to see a saint, a son was born, and he built a town. ...A whole town, for his son.
}
# speaker: narrator
# term: gt_term_salim_chishti
The tone of Mukesh's voice changed. He put the phone on his knee, screen down.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_014
# term: gt_term_kite
My house is for my son too. The whole second floor is for my son and his wife. When I have grandchildren, we'll fly kites on the roof.
# speaker: enemy
# photo: gt_album_a055 # photo_caption: A phone face down, a second floor no one will live in # photo_with: gt_agra_fatehpur_man
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_031
Last week my son told me. He got a job in Bengaluru. He'll live there.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_032
...Today I pour the roof over a second floor where no one will live.
# speaker: narrator
{heroine_name} could say nothing. She could think of many words of comfort. All of them were too light for this man's four million rupees.
# speaker: heroine
# emotion: serious
# voice: gt_agra_main_fatehpur_sikri_006
...I'm sorry. I can't say anything clever.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_016
It's all right. If you had, I probably would have been angry.
# speaker: narrator
Mukesh sniffed and pointed his chin at the town.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_017
So how many years did the emperor live in this town he built for his son?

::: quiz gt_agra_fatehpur_short_capital
difficulty: medium
question: For how long was Fatehpur Sikri the capital city of the Mughals?
answer: For more than two hundred years.
answer: Only until 1585, about fifteen years after it was built.
answer: Never. The king and his people left before any building was finished.
correct: 2
hint: The emperor built a grand city, but he left it surprisingly soon.
right: The city, founded in 1569, served as the capital until 1585. After that the court left. Only about fifteen years later, the city lost its master, and it still stands almost as it was.
wrong: It was the capital for only about fifteen years, until 1585. The buildings were finished and the court lived here, but in time the emperor left the city.
:::

# background: gt_bg_agra_fatehpur_sikri
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_018
    Fifteen years... Even an emperor left.
- else:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_019
    About fifteen years. ...Even an emperor left.
}
# speaker: heroine
# voice: gt_agra_main_fatehpur_sikri_007
But the town is still here. After more than four hundred years, people still come and climb the steps all the way up.
# speaker: heroine
# voice: gt_agra_main_fatehpur_sikri_battle_001
This gate says do not build a house, but it doesn't say do not cross the bridge.
# speaker: heroine
# voice: gt_agra_main_fatehpur_sikri_battle_002
...I think your house could be like a bridge that someone will cross someday.
# speaker: narrator
# emotion: shy
After saying it, {heroine_name} blushed.
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_main_fatehpur_sikri_009
# photo: gt_album_a056 # photo_caption: “It doesn't say do not cross the bridge.” # photo_with: gt_agra_fatehpur_man
T-that was just my opinion. I'm not deciding for you.
# speaker: narrator
# pause: 900
Mukesh stayed silent for a long time. Then he turned his phone face up and pressed the site manager's number.
# speaker: enemy
# photo: gt_album_a057 # photo_caption: “Pour the roof at four, as planned.” # photo_with: gt_agra_fatehpur_man
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_033
It's me. Pour the roof at four, as planned. ...And one change to the plans.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_034
Make one room at the back of the second floor. My room. A room for reading books.
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_035
When my son comes home, we'll drink tea there together.
# speaker: narrator
After the call, he stood up and brushed the dust off his trousers.
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_021
    You read everything correctly. And still you didn't decide for me. ...I'd trust the key of my house to a person like that.
- battle_score == 2:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_022
    Two right answers. One, like this gate, I couldn't read either. So we're even.
- else:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_023
    Neither of us could read the inscription. But we could still decide for ourselves.
}
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_024
You never decided for me, to the very end. ...Thank you. I almost lived in a house that someone else decided for me.
# speaker: narrator
# leave: enemy
# photo: gt_album_a058 # photo_caption: His back, going down toward the site # photo_with: gt_agra_fatehpur_man
He went down the steps one at a time, toward the building site. There was still a little time before four.
# speaker: heroine
# emotion: smile
# voice: gt_agra_main_fatehpur_sikri_010
...I didn't do anything, and he thanked me.
-> END
