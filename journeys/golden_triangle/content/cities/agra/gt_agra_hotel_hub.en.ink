INCLUDE modules.ink
-> DONE

// 宿の場所のファイル：到着とエピローグ（新しい書き方への形の移し替え。文は今のまま）と、宿で休む前のヴィノード（ツアーの紹介。2026-11-26）

// 到着。都市に着いた時点の場面（# at: arrive agra・# priority: +1。都市の名前の絵の後に出る）。
=== gt_agra_arrival ===
# scene
# at: arrive agra
# priority: +1
# background: gt_bg_agra_hotel_hub
# speaker: narrator
# photo: gt_album_a001 # photo_caption: The Path of Rose Petals # photo_with: gt_samir
The hotel in Agra was at the end of a lane near the south gate of the Taj Mahal.
# speaker: narrator
The young manager, Samir, led her to her room himself. The moment he opened the door, {heroine_name} froze.
# background: gt_bg_agra_hotel_room_heart
# speaker: narrator
# se: door_open
Rose petals made a path from the doorway all the way to the bed.
# speaker: narrator
On the bed, two towel swans pressed their beaks together, and their necks made a heart.
# speaker: gt_samir
# cutin: name
# voice: gt_agra_arrival_samir_001
It's our Honeymoon Special!
# speaker: narrator
# photo: gt_album_a002 # photo_caption: Proud Samir and the swan beds # photo_with: gt_samir
Samir puffed out his chest.
# speaker: narrator
# pause: 700
In your room next door, the very same path of petals and heart of swans were waiting.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_arrival_001
H-honeymoon?! N-no, we're not newlyweds...!
# speaker: gt_samir
# voice: gt_agra_arrival_samir_002
Everyone says that at first. A young couple, rooms right next to each other. You're just shy.
# speaker: narrator
You explained three times, and three times he smiled and brushed it off.
# speaker: narrator
Still smiling, Samir wrote something in the notebook in his hand.
# speaker: narrator
# leave: gt_samir
On the business card Samir left as he went, there was a line.
# speaker: narrator
“My uncle Anwar is the best guide in Agra. For love stories, ask my uncle.”
{ ending_reached:
    # speaker: heroine
    # reaction: heroine,shy_deep,blush
    # voice: gt_agra_arrival_002
    ...We are a couple, but we're not newlyweds. That part matters.
- else:
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_agra_arrival_003
    # photo: gt_album_a003 # photo_caption: “Don't look, swans” # photo_show: small
    What do I do? The swans look so close. ...Don't look, swans.
}
# speaker: narrator
# photo: gt_album_a004 # photo_caption: Petals floating in a glass
She gathered the petals and was about to throw them away, then stopped. She filled a glass in the bathroom with water, floated the petals in it, and put it by the window.
# speaker: heroine
# voice: gt_agra_arrival_004
Someone got this ready for us, after all.
# speaker: heroine
# emotion: worried
# recall: gt_album_d001
# voice: gt_agra_arrival_005
Kamla told me to say what I want to say. ...I couldn't say it at all just now.
# speaker: narrator
Outside the window, beyond the roofs of the houses, the tip of a white dome peeked out just a little.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# photo: gt_album_a005 # photo_caption: A white dome beyond the roofs
# voice: gt_agra_arrival_007
Oh... I can see it. That's the roof of the Taj Mahal, right?
# speaker: heroine
# voice: gt_agra_arrival_008
I've seen it in photos a hundred times, but my fingertips are restless. ...Okay.
# speaker: heroine
# voice: gt_agra_arrival_009
I'll clear up the misunderstanding properly. But first, where should we go?
-> END

// 宿で休む前（-1）：路地の入口の大通りで、駅の客を待つ運転手のヴィノードに会う。
// 夜だけ。ファテープル・シークリーをまだ見ておらず、ツアーを宿のフロントや予約サイトで買っていないとき（一度きり）。
// この場面を見ると、ファテープル・シークリー日帰りツアー（tours/gt_agra_tour_fatehpur_sikri.json）の紹介の販売 vinod_direct が出る（when: encounterSeen）。
// ツアーの朝は、cond("seen gt_agra_hotel_vinod") で顔見知りとして迎える（places/gt_agra_tour_fatehpur_sikri.ink）。ここで母のことは言わない（ツアーの車の中で初めて聞く）。金額と時刻は書かない。
=== gt_agra_hotel_vinod ===
# scene
# at: hotel agra_hotel_hub
# priority: -1
# when: time night
# when: not done gt_agra_main_fatehpur_sikri_battle
# when: not tour gt_agra_tour_fatehpur_sikri by hotel_desk
# when: not tour gt_agra_tour_fatehpur_sikri by web
# person: gt_vinod
# sources: none
# background: gt_bg_agra_fatehabad_road
# bgm: late_night_radio
# ambience: gt_amb_street_traffic
# speaker: narrator
At the entrance of the lane back to the hotel, a white car was parked at the edge of the main road.
# speaker: narrator
A man standing by the driver's seat was holding up a sheet of paper in front of his chest.
# speaker: narrator
There was something like a name written on it. It was handwriting you could only call “something like” a name.
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_hotel_vinod_001
R... Ra, ji...? Oh, sorry. I was staring at it.
# speaker: gt_vinod
# cutin: name
# voice: gt_agra_hotel_vinod_vinod_001
It says Rajiv. A customer coming from the station. His train is late. ...I'm Vinod. I'm a driver.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_002
I wrote that myself. No wonder you can't read it.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_hotel_vinod_002
I'm glad it wasn't only me who couldn't read it.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_003
The day after tomorrow I'm taking this customer to Sikri. Fatehpur Sikri. ...Have you two been yet?
# speaker: heroine
# voice: gt_agra_hotel_vinod_003
Not yet. I saw the tour paper at the hotel desk.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_004
If you buy at the hotel, you get a guide. If you buy on the booking site, you share the car with other customers. In both cases, I'm the driver.
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: gt_agra_hotel_vinod_004
What, both?
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_005
The car is mine. The company sells it in many places.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_006
...If you ask me directly, you don't pay for the middle part. There's no guide.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_007
And no sharing. Just me and the two of you.
# speaker: narrator
She stepped back half a step.
# speaker: heroine
# emotion: worried
# voice: gt_agra_hotel_vinod_005
Sorry. At Delhi station, someone talked to us so kindly on the street.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_008
That's right. Doubt what people tell you on the street.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_009
At the hotel desk, ask if it's Vinod's white car. Samir knows.
# speaker: narrator
Just then, Samir put his head out from the end of the lane.
# speaker: gt_samir
# voice: gt_agra_hotel_vinod_samir_001
Oh, Vinod! Picking someone up tonight, too? ...And these are our honeymoon couple.
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_hotel_vinod_006
N-no, we're not!
# speaker: narrator
# leave: gt_samir
Samir waved and went back to the front desk. There was no need to check, and it got checked anyway.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_010
...Honeymoon.
# speaker: heroine
# reaction: heroine,exasperated,sigh
# voice: gt_agra_hotel_vinod_007
It isn't true. It's only in Samir's notebook.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_011
I see. Only in the notebook.
# speaker: narrator
Vinod took a toll receipt from the dashboard and wrote three prices in numbers on the back. They were much easier to read than the name.
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_hotel_vinod_008
I can read numbers.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_012
Numbers are the only thing I write well. I'm a driver.
# speaker: gt_vinod
# voice: gt_agra_hotel_vinod_vinod_013
Which one to take is for you two to decide. The desk, the site, or me.
# speaker: heroine
# emotion: smile
# voice: gt_agra_hotel_vinod_009
So you really let us choose.
# speaker: narrator
Vinod's phone rang. The train had probably arrived. He put the paper with the unreadable name on the passenger seat and drove off toward the station.
-> END

// エピローグ。フィナーレの場面の頭の # then: がこの場面を開き、終えると都市クリア（# on_done: clear）。
// 【3】足した札：ペーターを食べ切る
=== gt_agra_epilogue ===
# scene
# on_done: clear
# person: gt_anwar
# on_done: use gt_agra_anwar_petha
# bgm: touching_moments_four
# background: gt_bg_agra_hotel_hub
# speaker: narrator
Back at the hotel, in the lobby, Anwar was drinking chai on a bench with his nephew Samir. His silver cane was leaning against the wall.
# speaker: enemy
# voice: gt_agra_epilogue_anwar_001
Oh, the young lady of the true story. One of today's customers says he's going to the Taj again tomorrow, to look for the calligrapher's name on the wall with his own eyes.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_agra_epilogue_001
What... really?
# speaker: enemy
# voice: gt_agra_epilogue_anwar_002
It's a true story. I only tell lies inside stories.
# speaker: narrator
He finished his chai, patted his nephew's shoulder, and stood up.
# speaker: enemy
# voice: gt_agra_epilogue_anwar_003
I had the rooms cleaned up.
# speaker: gt_samir
# voice: gt_agra_epilogue_samir_001
My uncle told me on the phone. So you weren't newlyweds. ...I'm very sorry.
# speaker: narrator
# photo: gt_album_a141 # photo_caption: Chai in the lobby, one line in the notebook # photo_with: gt_anwar gt_samir
Samir opened his notebook and carefully drew a line through one line. Then he wrote something else beside it.
# background: gt_bg_agra_hotel_room
# leave: gt_samir
# speaker: narrator
# recall: gt_album_a002
When you opened the doors of the two rooms, the swans were gone, and the beds were just plain white beds again. The path of petals in your room was gone too.
{
- ending_reached:
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: gt_agra_epilogue_002
    ...Everything's cleaned up. Maybe I should have asked them to leave a few. Just forget I said that.
- romance_stage >= 3:
    # speaker: heroine
    # voice: gt_agra_epilogue_003
    I'm glad they cleaned up. ...I should be glad. Yeah.
- else:
    # speaker: heroine
    # voice: gt_agra_epilogue_004
    I feel relieved. ...But I'm relieved, and a little sad too. Why is that?
}
# speaker: narrator
# photo: gt_album_a142 # photo_caption: Just a plain white bed
Only in the glass by the window were the petals from the day we arrived still floating. It seemed even the cleaner didn't touch them.
# background: gt_bg_agra_hotel_rooftop_night
# tint: off
# speaker: narrator
# item_out: gt_agra_anwar_petha
# local_word: gt_agra_word_petha
You two went up to the hotel roof and opened the box of sweets Anwar gave you. Translucent squares in sugar syrup.
# speaker: narrator
The box said that petha is made from ash gourd.
# speaker: heroine
# reaction: heroine,happy,music
# voice: gt_agra_epilogue_005
# photo: gt_album_a143 # photo_caption: Petha on the roof
Sweet... But lighter than I thought. Ash gourd can turn into this?
# speaker: narrator
Beyond the dark line of rooftops, the Taj's white dome floated faintly.
# speaker: heroine
# voice: gt_agra_epilogue_006
Telling a true story in words that really reach someone is hard. Just being right, like Anwar said, makes nobody cry.
# speaker: heroine
# emotion: serious
# voice: gt_agra_epilogue_007
But today I said it in my own words. I can tell Kamla.
# speaker: narrator
# item_out: gt_delhi_aman_wedding_invitation
She took out of her bag the invitation that Kamla's grandson Aman gave her.
# speaker: narrator
# item_out: gt_delhi_aman_wedding_invitation
# photo: gt_album_a144 # photo_caption: Tracing the wedding date with a finger
She wanted to decide for herself whether to go, so she had asked them to wait for her answer. She traced the date of the Jaipur wedding with her finger.
# speaker: heroine
# voice: gt_agra_epilogue_008
I want to go to the wedding in Jaipur. Not because I was invited, but because I want to. ...Will you come with me?
{
- ending_reached:
    # speaker: heroine
    # emotion: smile
    # recall: gt_album_a138
    # voice: gt_agra_epilogue_013
    Today, in front of people, I said, “We decide about us, ourselves.”
    # speaker: heroine
    # voice: gt_agra_epilogue_014
    I said that as your girlfriend. Did it reach you?
- romance_stage >= 3:
    # speaker: heroine
    # recall: gt_album_a138
    # voice: gt_agra_epilogue_010
    Do you remember that today I said, “It's true that we came here as two”? ...That's because it's true.
- romance_stage == 2:
    # speaker: heroine
    # reaction: heroine,teasing,blush
    # voice: gt_agra_epilogue_011
    In front of everyone, I said “we.” ...It was the moment. Just the moment.
- else:
    # speaker: heroine
    # voice: gt_agra_epilogue_012
    Speaking in front of people was really scary. I'm glad you were next to me. ...Thank you.
}
# speaker: narrator
# photo: gt_album_a145 # photo_caption: The last piece, broken in half
She broke the last piece of petha in half and held one half out to you.
-> END
