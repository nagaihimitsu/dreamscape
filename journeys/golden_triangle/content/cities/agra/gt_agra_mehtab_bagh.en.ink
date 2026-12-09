INCLUDE modules.ink
-> DONE

// メヘターブ・バーグのデート（噛み合いの選択は2回：チーム分けと、最後の一球）。
// 岸辺の夕日のタージと「黒いタージ」の話はアーグラのフィナーレが使うので、ここでは庭の外の空き地のクリケットにし、タージは背景にとどめる。
// 最後の一球はミニゲーム「クリケットの打席」（# minigame: cricket_batting）。選択肢の代わりに主人公が打ち、彼女が投げる。
// 打った結果（six・over_wall・edge・bowled・no_swing）が同じ ID の選択肢を選び、その選択肢の # profile: で噛み合いが決まる。
// 振らなかったとき（no_swing）は、噛み合いの後でソニアが「もう一球」と言い、手伝いの knot でもう一度だけ打つ
// （そちらは場面の中の選択で、噛み合いはない。1回の打席で噛み合いは1回だけ。二球目も振らなければ、ループせずに終わる）。
// 結果ごとの出来事と彼女の反応は、手伝いの knot（gt_agra_mehtab_bagh_ball_*）にまとめ、一球目と二球目で同じものを使う。
// 写真代を払うかは、手伝いの knot の選択（払わなくても話は進む）。

::: destination agra_mehtab_bagh
name: Mehtab Bagh
description: A garden across the Yamuna river from the Taj Mahal.
background: gt_bg_agra_mehtab_bagh
:::

::: date gt_agra_date_mehtab_bagh
kind: normal
title: Over the Wall Is Out
description: In an empty lot outside the garden wall, village kids call you in for cricket because they are one short.
clear_title: With the Taj Behind You, Bowling
clear_description: In an empty lot with a view of the Taj Mahal, you played cricket with village kids. {heroine_name} chose to bowl, and the twelve-year-old captain firmly charged you a fee for the photo.
min_romance_stage: 1
destination: agra_mehtab_bagh
reward_only_once: true
background: gt_bg_agra_mehtab_bagh
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_agra_date_mehtab_bagh_memory
title: Over the Wall Is Out
description: In an empty lot with the Taj behind you, the first day you were chosen first. One throw, thrown for real.
:::

// 【3】
=== gt_agra_date_mehtab_bagh ===
# scene: date
# title: Over the Wall Is Out
# when: count agra_stories >= 1
# hint: After finishing one sight in Agra
# background: gt_bg_agra_mehtab_bagh
# weather: dust
# speaker: narrator
After one walk around Mehtab Bagh garden, you went out through the wall. Outside was an empty lot belonging to the next village.
# speaker: narrator
# term: gt_term_cricket
On the dry ground, children were playing cricket. Beyond the batter, across the river, a white dome floated.
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_agra_date_mehtab_bagh_001
# photo: gt_album_a111 # photo_caption: Cricket outside the wall, the Taj across the river
Look. Cricket in front of the Taj Mahal. Nobody is looking at the Taj.
# speaker: narrator
In cricket, there is a side that throws and a side that hits. The batter uses the bat to protect the target behind them.
# speaker: narrator
Here, instead of the real target of three sticks, three bricks were stacked.
# speaker: narrator
If the thrown ball hits and knocks the bricks down, the batter is out. If the batter hits the ball far away, the side scores points.
# speaker: narrator
The bat was a wooden board. One girl, with her hair tied tightly back, was giving orders to everyone.
She noticed you and ran over. Her English was short and sure.
# speaker: gt_sonia
# unnamed
# voice: gt_agra_date_mehtab_bagh_sonia_001
We're one short. Join us. Either side. ...No, the throwing side.
# speaker: gt_sonia
# cutin: name
# voice: gt_agra_date_mehtab_bagh_sonia_010
I'm Sonia, twelve. Captain of this lot. Three rules.
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_011
Hit it to the river, six points. But you go get it yourself. Over the garden wall, you're out.
# speaker: narrator
# photo: gt_album_a112 # photo_caption: Sonia, captain of the empty lot # photo_with: gt_sonia
She counted them on her fingers as she told you.
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_003
Behind the wall is the government office garden. If you go in to get the ball, you get yelled at. So over the wall is out.
# speaker: heroine
# voice: gt_agra_date_mehtab_bagh_002
...The throwing side, she says.
# speaker: narrator
She was looking at the ball in Sonia's hand. It was a lumpy ball wrapped in many layers of tape.
# speaker: heroine
# emotion: serious
# voice: gt_agra_date_mehtab_bagh_003
# photo: gt_album_a113 # photo_caption: “I want to do it. The throwing side.”
I want to do it. The throwing side. In PE, I was always the last one left when we picked teams. But still.
* [“Nice. I'll be on the hitting side.” # option: rival_team]
    # profile: playful
    # memory: gt_agra_date_mehtab_bagh_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_mehtab_bagh_004
        On different teams... That makes me a little nervous. All my teammates are kids I don't know.
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_agra_date_mehtab_bagh_005
        Then we're on different teams. I won't go easy on you.
    }
* [“I want to be on the same team.” # option: same_team]
    # profile: bold
    # memory: gt_agra_date_mehtab_bagh_memory
    { romance_result == "negative":
        # speaker: gt_sonia
        # voice: gt_agra_date_mehtab_bagh_sonia_004
        No. Join the side that needs batters. The captain decides.
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_agra_date_mehtab_bagh_006
        ...Don't say that in front of kids. The captain scolded me.
    - else:
        # speaker: gt_sonia
        # voice: gt_agra_date_mehtab_bagh_sonia_005
        No. Join the side that needs batters. The captain decides.
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_agra_date_mehtab_bagh_007
        Heh, you can't argue with the captain. So we're on different teams.
    }
* [“Can I watch the first ball?” # option: watch_first_ball]
    # profile: attentive
    # memory: gt_agra_date_mehtab_bagh_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_agra_date_mehtab_bagh_008
        If you watch me, I really might not be able to throw. ...Look away for a little bit.
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_agra_date_mehtab_bagh_009
        I get nervous when you watch. ...But watch anyway. If you laugh later, I'll be mad.
    }
-
# speaker: narrator
When the teams were picked, Sonia pointed at her first. The taped ball was tossed into her hand.
# speaker: narrator
# emotion: happy
Her first ball bounced three times on the ground and stopped at the batter's feet. The children laughed, and so did she.
# speaker: narrator
The second ball lost speed just before the bricks behind the batter.
# speaker: narrator
# se: bricks_fall
# photo: gt_album_a114 # photo_caption: On the third ball, one brick fell # photo_with: gt_sonia
On the third ball, one brick fell. Out. The boy at bat looked like he couldn't believe it, and Sonia shouted the loudest.
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: gt_agra_date_mehtab_bagh_010
I hit it?! Was that me?!
# speaker: narrator
After that, it went by in a flash. They seemed to have to finish before Sonia's time to help at home.
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_006
Last ball. It's tied now. You hit. This one throws. If you can't hit it, we win.
# speaker: narrator
# photo: gt_album_a115 # photo_caption: “I'm throwing for real. Hit it for real.”
You were handed the board bat. She stood on a mound of dirt in place of a pitcher's mound.
# speaker: narrator
Behind your back were the three bricks. If you couldn't hit the ball back and it knocked them down, you were out.
# speaker: narrator
She gripped the ball again and looked straight at you.
# speaker: heroine
# emotion: serious
# minigame: cricket_batting auto over_wall bg gt_bg_agra_mehtab_bagh_lawn art.kid1 gt_mg_cricket_kid1 art.kid1_cheer gt_mg_cricket_kid1_cheer art.kid2 gt_mg_cricket_kid2 art.kid2_cheer gt_mg_cricket_kid2_cheer art.kid3 gt_mg_cricket_kid3 art.kid3_cheer gt_mg_cricket_kid3_cheer art.kid4 gt_mg_cricket_kid4 art.kid4_cheer gt_mg_cricket_kid4_cheer art.bat gt_mg_cricket_bat art.ball gt_mg_cricket_ball art.brick gt_mg_cricket_brick
# voice: gt_agra_date_mehtab_bagh_011
I'm throwing for real. Hit it for real.
// 最後の一球：選択肢の代わりにミニゲーム。打った結果の ID の選択肢をゲームが選ぶ（噛み合いはここで1回）。
* [Last ball: hit it straight back # option: six]
    # profile: bold
    -> gt_agra_mehtab_bagh_ball_six ->
* [Last ball: hit it high to the side # option: over_wall]
    # profile: honest
    -> gt_agra_mehtab_bagh_ball_over_wall ->
* [Last ball: touch it with the edge of the board # option: edge]
    # profile: attentive
    -> gt_agra_mehtab_bagh_ball_edge ->
* [Last ball: swing and miss # option: bowled]
    # profile: honest
    -> gt_agra_mehtab_bagh_ball_bowled ->
* [Last ball: didn't swing # option: no_swing]
    # profile: provocative
    # speaker: narrator
    # emotion: serious
    # photo: gt_album_a119 # photo_caption: The ball you let go by # photo_with: gt_sonia
    The board stayed still on your shoulder.
    # speaker: narrator
    The ball slipped past your side and knocked down the bricks behind you. The children cheered.
    # speaker: narrator
    Only she wasn't laughing.
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_date_mehtab_bagh_023
        ...You didn't swing just now, did you? That's the worst.
        # speaker: heroine
        # voice: gt_agra_date_mehtab_bagh_024
        I threw it for real, and if you don't even swing, it's like my ball never happened.
    - else:
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_mehtab_bagh_025
        You let that one go by, didn't you? If you were trying to let me win, I know that's kind. But that's not okay.
        # speaker: heroine
        # voice: gt_agra_date_mehtab_bagh_026
        I wanted you to really hit my ball.
    }
    # speaker: narrator
    Sonia looked back and forth between the two of you and shrugged.
    # speaker: gt_sonia
    # voice: gt_agra_date_mehtab_bagh_sonia_007
    One more ball. That one doesn't count. The captain decides.
    -> gt_agra_mehtab_bagh_another_ball ->
-
# speaker: narrator
# term: gt_term_baksheesh
When the game ended, Sonia held out her hand. You thought it was a handshake, but her palm was facing up.
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_008
# photo: gt_album_a120 # photo_caption: The captain who charges photo money # photo_with: gt_sonia
The Taj, cricket, and you two. Photo money, please. Foreigners all want to take pictures.
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_agra_date_mehtab_bagh_020
She's so sharp!
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_009
I want a real bat. And a proper leather ball. For the state team tryouts, if you don't hit with the real thing, they laugh at you.
-> gt_agra_mehtab_bagh_photo ->
# speaker: narrator
# leave: gt_sonia
# photo: gt_album_a122 # photo_caption: Leaning my back against the wall
When the children scattered, only dust and the two of you were left on the lot. She brushed the dirt from her clothes and leaned her back against the wall.
# speaker: heroine
# voice: gt_agra_date_mehtab_bagh_021
It might be the first time in my life I was picked first for a team. Did Sonia know I wanted to throw?
# speaker: heroine
# emotion: smile
# voice: gt_agra_date_mehtab_bagh_022
I'm glad I said I wanted to throw. If I hadn't, I'd probably have just watched again today.
-> END

// 【3】手伝いの knot：二球目（一球目を振らなかったとき。同じミニゲームを、選択肢の ID に again_ を付けてもう一度だけ。
// 場面の中の選択なので噛み合いはない。彼女の声は、一球目の噛み合いの romance_result のまま）
=== gt_agra_mehtab_bagh_another_ball ===
# speaker: narrator
# minigame: cricket_batting prefix again ball slower letgo plank auto over_wall bg gt_bg_agra_mehtab_bagh_lawn art.kid1 gt_mg_cricket_kid1 art.kid1_cheer gt_mg_cricket_kid1_cheer art.kid2 gt_mg_cricket_kid2 art.kid2_cheer gt_mg_cricket_kid2_cheer art.kid3 gt_mg_cricket_kid3 art.kid3_cheer gt_mg_cricket_kid3_cheer art.kid4 gt_mg_cricket_kid4 art.kid4_cheer gt_mg_cricket_kid4_cheer art.bat gt_mg_cricket_bat art.ball gt_mg_cricket_ball art.brick gt_mg_cricket_brick
Sonia threw the ball back. She caught it with both hands and stood on the mound of dirt once more.
* [One more ball: hit it straight back # option: again_six]
    -> gt_agra_mehtab_bagh_ball_six ->
* [One more ball: hit it high to the side # option: again_over_wall]
    -> gt_agra_mehtab_bagh_ball_over_wall ->
* [One more ball: touch it with the edge of the board # option: again_edge]
    -> gt_agra_mehtab_bagh_ball_edge ->
* [One more ball: swing and miss # option: again_bowled]
    -> gt_agra_mehtab_bagh_ball_bowled ->
* [One more ball: didn't swing again # option: again_no_swing]
    # speaker: narrator
    The board didn't move again.
    # speaker: narrator
    But this time, the slow ball hit the board, rolled limply, and stopped at her feet.
    # speaker: gt_sonia
    # voice: gt_agra_mehtab_bagh_another_ball_sonia_001
    ...It hit. Time's up. A draw.
    # speaker: heroine
    # reaction: heroine,exasperated,sigh
    # voice: gt_agra_mehtab_bagh_another_ball_001
    It hit even though you didn't swing. ...Not fair.
    # speaker: narrator
    # emotion: smile
    She picked up the ball, and then, at last, she laughed.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_mehtab_bagh_another_ball_002
    Next time we play somewhere, please really swing. You don't have to look cool. I'd rather you mean it.
- ->->

// 【3】手伝いの knot：結果ごとの出来事と彼女の反応（一球目と二球目で共通。ボールの音はミニゲームが鳴らしたので、行の # se: は書かない）
=== gt_agra_mehtab_bagh_ball_six ===
# speaker: narrator
# photo: gt_album_a116 # photo_caption: Six points over my head # photo_with: gt_sonia
There was a dry crack from the middle of the board. The ball flew over her head, straight toward the river.
# speaker: gt_sonia
# voice: gt_agra_mehtab_bagh_ball_six_sonia_001
Six points. ...Your side wins. You go get the ball.
{ romance_result == "negative":
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: gt_agra_mehtab_bagh_ball_six_001
    That was right over my head. ...I said for real, but that's too real.
    # speaker: heroine
    # voice: gt_agra_mehtab_bagh_ball_six_002
    You're the one who has to go get it. I'll wait here.
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,sparkle
    # voice: gt_agra_mehtab_bagh_ball_six_003
    Whoa, did you see? It went straight over my head!
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_mehtab_bagh_ball_six_004
    I'm annoyed, but I kind of stared at it. ...I'll run with you to get it. I threw it, so it's my job.
}
# speaker: narrator
The taped ball was found right away in the grass by the river. When you got back, the children on your team were still jumping around.
->->

=== gt_agra_mehtab_bagh_ball_over_wall ===
{ romance_result == "negative":
    # speaker: narrator
    The swung board made a louder sound than you expected. She flinched for a moment.
- else:
    # speaker: narrator
    You felt the board connect.
}
# speaker: narrator
# photo: gt_album_a117 # photo_caption: The last ball, over the wall, out # photo_with: gt_sonia
The ball went high and flew right over the garden wall. After a moment of silence, Sonia raised both hands.
# speaker: gt_sonia
# voice: gt_agra_mehtab_bagh_ball_over_wall_sonia_001
Out! Over the wall is out! We win!
# speaker: heroine
# reaction: heroine,teasing_big,music
# voice: gt_agra_date_mehtab_bagh_012
Ha ha ha! You hit it and still lost! And it was the best hit of the day!
# speaker: heroine
# voice: gt_agra_date_mehtab_bagh_013
But you really swung for real. I'm happy. Winning is nice too, but this is better.
->->

=== gt_agra_mehtab_bagh_ball_edge ===
# speaker: narrator
Your swing was a little late. The ball hit the edge of the board, rolled across the dirt, and stopped at the tip of her shoe.
# speaker: gt_sonia
# voice: gt_agra_mehtab_bagh_ball_edge_sonia_001
It hit. But no points. ...A draw.
{ romance_result == "negative":
    # speaker: heroine
    # reaction: heroine,worried,sigh
    # voice: gt_agra_mehtab_bagh_ball_edge_001
    A draw, huh. ...I wanted to win, at least today.
- else:
    # speaker: heroine
    # reaction: heroine,teasing,anger
    # voice: gt_agra_mehtab_bagh_ball_edge_002
    You hit it. Annoying. Next time I'll knock down the bricks for sure.
}
# speaker: narrator
She picked up the ball and rolled it once in her palm.
->->

=== gt_agra_mehtab_bagh_ball_bowled ===
# speaker: narrator
The board you swung with all your strength cut through the air. Behind you, you heard the bricks fall.
# speaker: gt_sonia
# voice: gt_agra_mehtab_bagh_ball_bowled_sonia_001
Out. We win.
{ romance_result == "negative":
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    # voice: gt_agra_mehtab_bagh_ball_bowled_001
    It fell! The second one! My ball, the second one today!
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: gt_agra_mehtab_bagh_ball_bowled_002
    ...Oh. Sorry, I got too excited. In front of the person who just missed.
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    # voice: gt_agra_mehtab_bagh_ball_bowled_003
    It fell again! The second one! That's my second one today!
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_agra_mehtab_bagh_ball_bowled_004
    Ha ha, that swing and miss was so serious. I could hear the wind all the way over here.
    # speaker: heroine
    # voice: gt_agra_mehtab_bagh_ball_bowled_005
    Because you swung for real, I feel like I really won.
}
->->

// 【3】手伝いの knot：写真代（噛み合いでない選択）
=== gt_agra_mehtab_bagh_photo ===
* [Pay for the photo, and take it with everyone # option: pay_photo]
    # money: -10
    # speaker: narrator
    # photo: gt_album_a121 # photo_caption: Group photo in front of the bricks # photo_show: small # photo_with: gt_sonia
    The children lined up in front of the bricks, with Sonia in the middle holding the board bat.
    # speaker: narrator
    The white dome behind them looked, in the photo, like exactly where the ball was going.
* [“Before we take it, can I ask what you'll use the photo money for?” # option: ask_photo_money]
    # money: -10
    # rel: trust +1
    # speaker: gt_sonia
    # voice: gt_agra_mehtab_bagh_photo_sonia_001
    All for a bat. ...Just kidding. Half for a bat, half for my sister's notebooks.
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_mehtab_bagh_photo_001
    An honest captain. It's worth paying.
    # speaker: narrator
    # photo: gt_album_a121 # photo_caption: Group photo in front of the bricks # photo_show: small # photo_with: gt_sonia
    When you paid the photo money, the children lined up in front of the bricks.
* [“Forget the photo. Let's shake hands.” # option: shake_instead]
    # speaker: narrator
    Sonia looked a little annoyed for a moment, then gripped the hand you offered as hard as she could.
    # speaker: gt_sonia
    # voice: gt_agra_mehtab_bagh_photo_sonia_002
    No business in this. ...But it was a good game.
- ->->
