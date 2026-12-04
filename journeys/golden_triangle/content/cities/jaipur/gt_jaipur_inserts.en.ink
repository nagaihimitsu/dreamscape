INCLUDE modules.ink
-> DONE

// ジャイプールの差し込み（宿・フィナーレの前後）。どれも【4】の時点を使う。
// 土地の事実を言う場面は scenes/catalog.json に出典を書く（gt_jaipur_hotel_mehndi_night・gt_jaipur_hotel_mehndi_morning・gt_jaipur_hotel_radish_morning・gt_jaipur_finale_before_envelope・gt_jaipur_finale_after_envelope）。ほかは # sources: none。
// 服装は別の作業（ジャイプール用の衣装）で決まるので、服の色や種類は書かない。

// 【4】宿・眠る前：手のひらの模様の中を探す（「明日にする」は # later。夜だけ）
// 探すのはミニゲーム「手のひらの模様」（# minigame: mehndi_hidden_name）。灯りを動かし、模様にまぎれた文字を押す。
// 文字の場所と中身は、ジャル・マハルのフラグで分かれ道に書き分ける（主人公の名前はアルファベットで、飾り文字の書体で描き、
// 模様に日本語の文字は入れない：2026-11-16 のユーザー判断。ひらがな・カタカナの名前はそのままローマ字に、漢字の名前は
// 名前を入れたときの読みからローマ字にする。ローマ字にできない名前（読みの分からない漢字の名前など）とヒンディー語の文字の
// 所は、わざと読めない印にする：偽の文字は作らない）。
// 結果は found・wrong_spot（違う所も指してから見つけた。違う所や文字に似せた飾りを指すたびに彼女が答えて探すのが続き、
// 3つ目からは彼女がだいたいの場所を教える（点線の輪と「このへん、かな」。場所は見せない：見つけるのはいつも遊ぶ人。
// 2026-11-14）。その後で自分で見つける）・later（「明日にする」のボタン。時間の制限は無い（2026-11-13）。# later なので、
// また次の夜に出る）。場面の中のゲームなので、関係値の札は付けない。
=== gt_jaipur_hotel_mehndi_night ===
# scene: talk
# at: hotel jaipur_hotel_hub
# priority: -1
# when: date gt_jaipur_date_jal_mahal
# when: time night
# background: gt_bg_jaipur_hotel_courtyard_night
# tint: off
# bgm: feather_waltz
{ cond("seen gt_jaipur_hotel_mehndi_night"):
    # speaker: narrator
    Tonight too, she held out her palm. The pattern was much darker than the last time you saw it.
    # speaker: heroine
    # emotion: teasing
    # voice: gt_jaipur_hotel_mehndi_night_001
    Here, the next part. Tonight, you have to find it.
- else:
    { cond("seen gt_jaipur_hotel_mehndi_morning"):
        # speaker: narrator
        Night, under the lamp in the hotel courtyard. She held out her palm, dyed a deep reddish brown.
    - else:
        # speaker: narrator
        Night, under the lamp in the hotel courtyard. When you scraped off the dried paste with your fingers, an orange pattern appeared.
        # speaker: narrator
        It was the mehndi Farhana had drawn for her on the Jal Mahal promenade.
        # speaker: narrator
        She held out that palm to you.
    }
    // 「模様だけで」を選んだ道では、彼女も何が隠されたか知らない（2026-12-03）。
    { cond("flag gt_jaipur_mehndi_his_name") or cond("flag gt_jaipur_mehndi_her_secret"):
        # speaker: heroine
        # emotion: teasing
        # voice: gt_jaipur_hotel_mehndi_night_002
        # photo: gt_album_j090 # photo_caption: A palm held out under the lamp
        Here. Look for it. There's something hidden in it, you know.
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,question
        # photo: gt_album_j090 # photo_caption: A palm held out under the lamp
        # voice: gt_jaipur_hotel_mehndi_night_019
        Hey, look. It should be just a pattern, but the middle part looks kind of strange.
    }
}
{
- cond("flag gt_jaipur_mehndi_his_name"):
    # speaker: narrator
    # minigame: mehndi_hidden_name target thumb text player auto found art.lamp gt_mg_mehndi_lamp
    Your eyes followed the petals and vines. Somewhere, your own name should be.
- cond("flag gt_jaipur_mehndi_her_secret"):
    { cond("seen gt_jaipur_hotel_mehndi_morning"):
        # speaker: narrator
        # minigame: mehndi_hidden_name target peacock text illegible auto found art.lamp gt_mg_mehndi_lamp
        You'd already heard what was written, and where. Even so, your eyes followed the petals and vines by themselves.
    - else:
        # speaker: narrator
        # minigame: mehndi_hidden_name target peacock text illegible auto found art.lamp gt_mg_mehndi_lamp
        You didn't even know what was hidden. Your eyes followed the petals and vines.
    }
- else:
    # speaker: narrator
    # minigame: mehndi_hidden_name target vine text farhana auto found art.lamp gt_mg_mehndi_lamp
    The name wasn't supposed to be hidden. But only the vine in the middle of her palm was strangely complicated.
}
// 選択肢の代わりにミニゲーム。結果の ID の選択肢をゲームが選ぶ。
* [You found the letters in the pattern # option: found]
    -> found
// wrong_spot はゲームの中で違う所を指した後（そのたびに彼女が「そこは、ただの花びら」「それは字じゃなくて、飾り。似てるでしょ」などと答え、探すのは続く）。
// その後で自分で見つけたときも、3つ目からの彼女のヒント（だいたいの場所の輪。場所は見せない）の後で見つけたときも、この選択肢。だから台詞は、済んだことを振り返る形にする。
* [You pointed at some wrong places first, then found the letters in the pattern # option: wrong_spot]
    { cond("flag gt_jaipur_mehndi_her_secret") and cond("seen gt_jaipur_hotel_mehndi_morning"):
        # speaker: narrator
        It was the very spot the woman at the front desk had pointed to this morning. But the first place you pointed to was a completely different pattern.
        # speaker: heroine
        # reaction: heroine,teasing,question
        # voice: gt_jaipur_hotel_mehndi_night_017
        You were just told this morning! ...Heh, you're so forgetful.
    - else:
        # speaker: narrator
        What you pointed to first was not letters, just a pattern. She giggled, and you traced the pattern again in the lamplight.
        # speaker: heroine
        # reaction: heroine,teasing,question
        # voice: gt_jaipur_hotel_mehndi_night_018
        # photo: gt_album_j094 # photo_caption: Pointing at the wrong place, so confidently
        You were pointing at the wrong place so confidently a minute ago. ...Heh, I wish I could show you that face.
    }
    -> found
* [“I'll do it tomorrow, when the color is darker.” # option: later]
    # later
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_hotel_mehndi_night_006
    You're running away. Okay. Maybe tomorrow it'll be darker and easier to find.
    -> END

= found
{
- cond("flag gt_jaipur_mehndi_his_name"):
    // 模様に描いた名前と同じもの（ローマ字にできない名前は、ファルハーナさんがヒンディー語の文字で書いた）。
    { player_name_latin != "":
        # speaker: narrator
        At the base of her thumb, where the vine curled three times. Small letters pretending to be a pattern stood in a row. In the alphabet: {player_name_latin}.
    - else:
        # speaker: narrator
        At the base of her thumb, where the vine curled three times.
        # speaker: narrator
        Small letters pretending to be a pattern stood in a row.
        # speaker: narrator
        Hindi letters, each with a line drawn on top.
        # speaker: narrator
        You couldn't read them. Even so, you knew it was your own name.
    }
    # speaker: heroine
    # reaction: heroine,shy_deep,blush
    # voice: gt_jaipur_hotel_mehndi_night_007
    # photo: gt_album_j091 # photo_caption: Your own name, at the base of the thumb
    ...You found it. How does it feel to see your own name on someone's palm?
    # speaker: heroine
    # voice: gt_jaipur_hotel_mehndi_night_008
    For me, it's a little ticklish. I've been carrying it around all this time.
- cond("flag gt_jaipur_mehndi_her_secret"):
    # speaker: narrator
    In the middle of her palm, at the base of the peacock feather, there was a row of small letters.
    # speaker: narrator
    Letters with one horizontal line on top. Hindi. You couldn't read them.
    { cond("seen gt_jaipur_hotel_mehndi_morning"):
        # speaker: narrator
        But you already knew what they said.
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_jaipur_hotel_mehndi_night_009
        You found it. The front desk person already read it, though. But I'm happy you found it yourself.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_jaipur_hotel_mehndi_night_010
        # photo: gt_album_j093 # photo_caption: Found it, but can't read it
        You found it, but you can't read it. Heh, safe. Farhana wrote it in Hindi letters for me.
        # speaker: heroine
        # voice: gt_jaipur_hotel_mehndi_night_011
        I won't tell you what it says. If you couldn't read it, it stays unread.
    }
- else:
    # speaker: narrator
    As you looked, untangling the complicated vines, English letters pretending to be a pattern appeared. FARHANA. Under it, a row of small numbers.
    # speaker: heroine
    # reaction: heroine,surprised_big,interrobang
    # voice: gt_jaipur_hotel_mehndi_night_012
    A phone number!? What she hid was Farhana's own advertisement!
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_jaipur_hotel_mehndi_night_013
    # photo: gt_album_j092 # photo_caption: What was hidden was FARHANA
    Ha ha ha! Wow, she's serious. I bet that girl will definitely have her own shop someday.
}
-> END

// 【4】宿・起きた後：色が濃くなる。フロントの女性が、隠した名前を読み上げてしまう
=== gt_jaipur_hotel_mehndi_morning ===
# scene: talk
# at: hotel jaipur_hotel_hub
# priority: +1
# when: date gt_jaipur_date_jal_mahal
# background: gt_bg_jaipur_hotel_hub
# bgm: morning
# speaker: narrator
Morning, at the hotel front desk. Overnight, the pattern on her palm had darkened a lot, from orange to reddish brown.
{ not cond("seen gt_jaipur_hotel_mehndi_night"):
    # speaker: narrator
    It was the mehndi Farhana had drawn for her on the Jal Mahal promenade.
}
# speaker: narrator
The woman at the front desk saw it and cried out.
# speaker: gt_jaipur_hotel_front
# term: gt_term_mehndi_colour
# voice: gt_jaipur_hotel_mehndi_morning_jaipur_hotel_front_003
Oh, so dark. A good color. ...They say the darker it gets, the more you're loved.
# speaker: gt_jaipur_hotel_front
# voice: gt_jaipur_hotel_mehndi_morning_jaipur_hotel_front_004
By your husband, they say. Some say by your mother-in-law.
# speaker: heroine
# reaction: heroine,surprised_big,blush
# voice: gt_jaipur_hotel_mehndi_morning_001
# photo: gt_album_j095 # photo_caption: A color that darkened overnight # photo_with: gt_jaipur_hotel_front
I h-have no husband!
{ cond("flag gt_jaipur_mehndi_her_secret"):
    -> secret_read
- else:
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_hotel_mehndi_morning_006
    But I'm glad it came out so pretty. It looks like it will last a while.
    -> END
}

= secret_read
# speaker: narrator
The woman at the front desk peered at her palm and pointed a finger at the base of the peacock feather.
# speaker: gt_jaipur_hotel_front
# voice: gt_jaipur_hotel_mehndi_morning_jaipur_hotel_front_002
Oh. There's a name written here. In Hindi. ...“{player_name}.”
# speaker: narrator
# photo: gt_album_j096 # photo_caption: The name, read aloud # photo_with: gt_jaipur_hotel_front
# pause: 900
A short silence fell in front of the desk. She slowly closed her palm.
# speaker: heroine
# emotion: shy_deep
# voice: gt_jaipur_hotel_mehndi_morning_003
I told you I wouldn't tell you. ...Honestly. Can you pretend you didn't hear it?
* [“I didn't hear it.” # option: didnt_hear]
    # rel: affection +1
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_hotel_mehndi_morning_004
    Liar. But thanks.
* [“I heard it.” # option: did_hear]
    # rel: spark +2
    # speaker: heroine
    # reaction: heroine,shy_deep,heart
    # voice: gt_jaipur_hotel_mehndi_morning_005
    # photo: gt_album_j097 # photo_caption: It's the name I chose
    ...Right. Yeah. I'm the one who hid it. It's the name I chose.
- -> END

// 【4】宿・眠る前：ハワー・マハルでガウラにもらった大根を、宿の台所に預ける（大根を持っているときだけ。終えると持ち物から消える）
// ガウラの「宿の台所に渡しなさい。明日の朝、あんたの皿に戻ってくるから」を受ける。選択肢はなく、休めば自動で流れる。
// 昼に休んでも流れる（背景は時刻の色に任せる）。priority -2 なので、メヘンディの夜（-1）より先。
=== gt_jaipur_hotel_radish_night ===
# scene: talk
# at: hotel jaipur_hotel_hub
# priority: -2
# when: item gt_jaipur_gaura_radish held
# on_done: use gt_jaipur_gaura_radish
# sources: none
# background: gt_bg_jaipur_hotel_hub
# speaker: narrator
When you got back to the hotel, {heroine_name} went straight to the front desk with a bundle wrapped in newspaper.
# speaker: narrator
# item_out: gt_jaipur_gaura_radish
Radish leaves stuck out of the end of the bundle. It was the one Gaura gave her in front of the Hawa Mahal.
# speaker: heroine
# voice: gt_jaipur_hotel_radish_night_001
Um, this... I was told to give it to the kitchen. By Gaura, who sells vegetables on the street.
# speaker: gt_jaipur_hotel_front
# voice: gt_jaipur_hotel_radish_night_jaipur_hotel_front_001
Oh, a radish. ...The leaves are still crisp. It looks like it came from the first market of the morning.
# speaker: gt_jaipur_hotel_front
# voice: gt_jaipur_hotel_radish_night_jaipur_hotel_front_002
All right, I'll give it to the cook. Tomorrow morning.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_jaipur_hotel_radish_night_002
# photo: gt_album_j087 # photo_caption: A bundle in newspaper, to the front desk # photo_with: gt_jaipur_hotel_front
It really will come back on the plate... What will it become?
# speaker: gt_jaipur_hotel_front
# voice: gt_jaipur_hotel_radish_night_jaipur_hotel_front_003
That's a morning surprise.
# speaker: narrator
# leave: gt_jaipur_hotel_front
The woman at the front desk took the bundle and disappeared through the door at the back.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_jaipur_hotel_radish_night_003
I was wondering what to do with a radish at a hotel. Gaura knew everything, didn't she.
-> END

// 【4】宿・起きた後：預けた大根が、朝食の大根のパラーターになって戻ってくる（眠る前に大根を預けたときだけ。一度きり）
// 土地の事実（大根はヒンディー語でムーリー、北インドでは大根をパラーターに詰める、ダヒーと漬物を添える）は scenes/catalog.json に出典。
// ライムの漬物（シティ・パレスの審判の報酬）を持っていれば、取り出して添える（品物は使わない）。priority +2 なので、メヘンディの朝（+1）の後。
=== gt_jaipur_hotel_radish_morning ===
# scene: talk
# at: hotel jaipur_hotel_hub
# priority: +2
# when: item gt_jaipur_gaura_radish used
# background: gt_bg_jaipur_hotel_courtyard
# bgm: morning
# speaker: narrator
# term: gt_term_paratha
Morning, in the hotel courtyard. When you sat at the table, freshly baked flatbread was brought out.
# speaker: narrator
White shreds peeked out from the seam of the golden dough.
# speaker: gt_jaipur_hotel_front
# voice: gt_jaipur_hotel_radish_morning_jaipur_hotel_front_001
Here you go. Last night's radish. Chopped, mixed with spices, wrapped in wheat dough and baked.
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
# voice: gt_jaipur_hotel_radish_morning_001
It really came back...! Gaura's radish turned into bread.
# speaker: gt_jaipur_hotel_front
# local_word: gt_jaipur_word_mooli
# voice: gt_jaipur_hotel_radish_morning_jaipur_hotel_front_002
Radish is “mooli” in our language. So it's mooli paratha. In North India, we often stuff radish into parathas.
# speaker: gt_jaipur_hotel_front
# local_word: gt_jaipur_word_dahi
# voice: gt_jaipur_hotel_radish_morning_jaipur_hotel_front_003
Eat it with dahi and pickles. Dahi is yogurt.
# speaker: narrator
# leave: gt_jaipur_hotel_front
The woman at the front desk set down a small bowl of white dahi and went back to the desk. {heroine_name} tore off the edge of the paratha and dipped it in the dahi.
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_jaipur_hotel_radish_morning_002
# photo: gt_album_j088 # photo_caption: Gaura's radish turned into bread # photo_with: gt_jaipur_hotel_front
...Delicious! Crispy outside, and the radish inside is a little spicy and a little sweet.
{ cond("item gt_jaipur_sushma_lime_pickle held"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: gt_jaipur_hotel_radish_morning_003
    Oh, pickles! I have pickles.
    # speaker: narrator
    # item_out: gt_jaipur_sushma_lime_pickle
    She took a small jar out of her bag and opened the lid.
    # speaker: narrator
    It was the lime pickle Sushma pressed into her hands at the City Palace.
    # speaker: narrator
    A sour smell spread across the courtyard.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_jaipur_hotel_radish_morning_004
    # photo: gt_album_j089 # photo_caption: A breakfast made only of things from Jaipur
    Gaura's radish, and Sushma's pickle. This breakfast is made only of things we got in Jaipur.
- else:
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_hotel_radish_morning_005
    Gaura has sold radishes like this under those windows for forty years. Picking them at the market at four every morning.
}
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_hotel_radish_morning_006
Next time we pass the Hawa Mahal, I have to tell Gaura. It was delicious. ...Properly, under her umbrella.
-> END

// フィナーレの前：旅の最後の日の朝、祝儀袋を用意する（封筒は品物。フィナーレの後の差し込みで渡す）
// 本筋のフィナーレは「昼のうちに、行列の道を確かめておいた」から始まるので、その前の朝にする。
// 【4】
=== gt_jaipur_finale_before_envelope ===
# scene: talk
# at: finale jaipur
# priority: -1
# on_done: item gt_jaipur_wedding_envelope
# background: gt_bg_jaipur_hotel_courtyard
# tint: off
# bgm: morning
# speaker: narrator
# photo: gt_album_j114 # photo_caption: A white envelope and one rupee
This morning, she placed a white envelope on the courtyard table of the hotel.
# speaker: narrator
Just as the woman at the front desk had taught her on the day you arrived.
# speaker: narrator
A wedding gift is cash, with one rupee added at the end of the amount.
# speaker: heroine
# voice: gt_jaipur_finale_before_envelope_001
An amount that doesn't divide evenly is lucky. It means it doesn't end, it keeps going. Right?
# speaker: heroine
# emotion: worried
# voice: gt_jaipur_finale_before_envelope_002
But how much should we put in? Too little is rude, and too much makes them feel awkward.
* [“Let's give enough to show our feelings.” # option: modest_gift]
    # money: -501
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_finale_before_envelope_003
    Yeah. Enough to show our feelings. Do you have the one-rupee coin?
* [“It's the end of the trip, so let's be generous.” # option: generous_gift]
    # money: -1101
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: gt_jaipur_finale_before_envelope_004
    Generous, huh. Kamla will look inside and say “hmph.” But she'll say it happily.
* [“Only one rupee in money. Let's write a letter for the rest.” # option: letter_gift]
    # set: gt_jaipur_envelope_letter
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: gt_jaipur_finale_before_envelope_005
    One rupee and a letter. That might be nice. The smallest of the numbers that don't divide evenly.
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_finale_before_envelope_006
    I'll write to Aman, “Please put it into words every day.” I'm just repeating Kamla's words, though.
    # speaker: narrator
    It was what Kamla had told Aman on the last night in Delhi.
-
# speaker: narrator
# item_show: gt_jaipur_wedding_envelope
On the front of the envelope, she wrote her name and yours side by side. Then she checked her preparations for tonight, one by one.
{ cond("item gt_jaipur_lac_bangles held"):
    # speaker: narrator
    In her bag there was also the lac bangle she bought at Johari Bazaar.
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_finale_before_envelope_007
    I'll put on the bangles right before we leave. Nasreen said they break easily. Tonight, they'll jingle.
}
{ cond("date gt_jaipur_date_jal_mahal"):
    # speaker: heroine
    # voice: gt_jaipur_finale_before_envelope_008
    The mehndi is still there, too. I'm glad the wedding is when the color is darkest.
}
{
- cond("item gt_delhi_rain_attar held"):
    # speaker: narrator
    # item_out: gt_delhi_rain_attar
    # photo: gt_album_j115 # photo_caption: One drop on the wrist, Delhi rain
    She took a small bottle out of her bag, pulled out the stopper, and put just one drop on her wrist. The smell of rain, bought in an alley in Delhi.
    # speaker: heroine
    # item_out: gt_delhi_rain_attar
    # voice: gt_jaipur_finale_before_envelope_009
    I'll take a little Delhi rain to the wedding in Jaipur. I won't use it all. I'll save some for Japan.
- cond("flag gt_agra_rain_on_lawn"):
    # speaker: narrator
    The small bottle with the smell of rain bought in Delhi was gone. A monkey took it at the tomb in Agra, and it broke on the stone walkway.
    # speaker: heroine
    # reaction: heroine,teasing,music
    # recall: gt_album_a073
    # voice: gt_jaipur_finale_before_envelope_010
    If I had the smell of rain, I'd have liked to put on one drop. It all fell on the deer lawn in Agra, though.
}
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_finale_before_envelope_011
Dancing was “to be discussed,” right? Though I guess there's no room to discuss.
-> END

// 【4】フィナーレの後（+1）：踊りの輪がひと息ついたころ、カムラに祝儀袋を渡す
=== gt_jaipur_finale_after_envelope ===
# scene: talk
# person: gt_kamla
# at: finale jaipur
# priority: +1
# when: item gt_jaipur_wedding_envelope held
# on_done: use gt_jaipur_wedding_envelope
# background: gt_bg_jaipur_hawa_mahal_night
# tint: off
# bgm: gt_naraina
# speaker: narrator
# item_out: gt_jaipur_wedding_envelope
When the ring of dancers took a breath, she took the envelope out of her bag and held it out to Kamla, the groom's grandmother.
# speaker: heroine
# voice: gt_jaipur_finale_after_envelope_001
For Aman.
# speaker: narrator
# photo: gt_album_j130 # photo_caption: For Aman. # photo_with: gt_kamla
Kamla held the envelope up to the light and felt the one-rupee coin inside with her fingers.
{ cond("flag gt_jaipur_envelope_letter"):
    # speaker: enemy
    # voice: gt_jaipur_finale_after_envelope_kamla_001
    There's a letter inside too. ...“Put it into words every day,” huh. Isn't that what I said?
    # speaker: enemy
    # voice: gt_jaipur_finale_after_envelope_kamla_002
    Fine. I'll read it out to Aman myself. In front of the bride.
- else:
    # speaker: enemy
    # voice: gt_jaipur_finale_after_envelope_kamla_003
    ...Hmph. It doesn't divide evenly. Good.
}
# speaker: heroine
# voice: gt_jaipur_finale_after_envelope_002
Please tell Aman congratulations from us.
# speaker: enemy
# voice: gt_jaipur_finale_after_envelope_kamla_004
Tell him yourself. The groom isn't going to run away.
# speaker: narrator
# leave: enemy
Kamla tucked the envelope into the front of her sari and went back toward the dancers. Her steps were much lighter than when you saw her in Delhi.
-> END

// 【4】フィナーレの後（+2）：花嫁のいとこに、デリーの動画がばれる
=== gt_jaipur_finale_after_reel ===
# scene: talk
# at: finale jaipur
# priority: +2
# when: date gt_delhi_date_agrasen_baoli
# sources: none
# background: gt_bg_jaipur_hawa_mahal_night
# tint: off
# bgm: gt_naraina
# speaker: narrator
When the ring of dancers broke up, Pooja, the bride's cousin, came running, clutching her phone. She looked back and forth between the screen and her face.
# speaker: gt_pooja
# voice: gt_jaipur_finale_after_reel_pooja_001
# photo: gt_album_j131 # photo_caption: The “Eek?” girl # photo_with: gt_pooja
I knew it! You're the “Eek?” girl from the stepwell in Delhi! All the cousins watched that video!
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_jaipur_finale_after_reel_001
E-even here!? All the way to Jaipur!
# speaker: narrator
It was the scary video she had been asked to appear in at the stepwell in Delhi. At the very end, her “Eek?” from before she was startled by the pigeon was included as a bonus.
# speaker: gt_pooja
# voice: gt_jaipur_finale_after_reel_pooja_002
I knew it from the voice you used to answer the question. It sounded like a question. ...Hey, do it one more time. Say “Eek?”
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_finale_after_reel_002
N-no way! I can only do it when there's a pigeon.
# speaker: narrator
# leave: gt_pooja
# emotion: shy
# photo: gt_album_j132 # photo_caption: Through the gaps between her fingers
Pooja laughed out loud and ran back to call the other cousins.
# speaker: narrator
# emotion: shy
She covered her face with both hands, then looked at you through the gaps between her fingers.
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_finale_after_reel_003
On the last night of the trip, the stepwell in Delhi comes chasing after me. But I'm a little happy about it. It feels like everything is connected.
-> END
