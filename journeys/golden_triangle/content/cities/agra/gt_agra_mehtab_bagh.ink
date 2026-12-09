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
name: メヘターブ・バーグ
description: ヤムナー川をはさんでタージ・マハルの向かいにある庭園。
background: gt_bg_agra_mehtab_bagh
:::

::: date gt_agra_date_mehtab_bagh
kind: normal
title: 塀を越えたらアウト
description: 庭の塀の外の空き地で、村の子どもたちのクリケットに、一人足りないと呼ばれる。
clear_title: タージを背に、投げる方
clear_description: タージ・マハルの見える空き地で、村の子どもたちとクリケットをした。{heroine_name}は投げる方を選び、十二歳のキャプテンには、しっかり写真代を請求された。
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
title: 塀を越えたらアウト
description: タージを背にした空き地で、初めて最初に選ばれた日。本気で投げた一球。
:::

// 【3】
=== gt_agra_date_mehtab_bagh ===
# scene: date
# title: 塀を越えたらアウト
# when: count agra_stories >= 1
# hint: アーグラの観光を一つ終えてから
# background: gt_bg_agra_mehtab_bagh
# weather: dust
# speaker: narrator
メヘターブ・バーグの庭をひと回りして、塀の外へ出た。そこは、隣の村の空き地だった。
# speaker: narrator
# term: gt_term_cricket
乾いた土の上で、子どもたちがクリケットをしている。打席の向こう、川の対岸には、白いドームが浮かんでいた。
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_agra_date_mehtab_bagh_001
# photo: gt_album_a111 # photo_caption: 塀の外のクリケット、対岸のタージ
見て。タージ・マハルの前で、クリケット。誰もタージの方、見てないね
# speaker: narrator
クリケットは、投げる側と打つ側に分かれる。打者は、自分の後ろにある的を、バットで守る。
# speaker: narrator
ここでは、本当なら三本の棒を立てる的の代わりに、煉瓦が三つ積んである。
# speaker: narrator
投げた球が当たって煉瓦が落ちたら、打者はアウト。打ち返して遠くへ飛ばせば、点が入る。
# speaker: narrator
バットは板きれ。一人だけ、髪を後ろで固く結んだ女の子が、全員に指示を飛ばしていた。
その子が、こちらに気づいて走ってきた。英語は短く、迷いがない。
# speaker: gt_sonia
# unnamed
# voice: gt_agra_date_mehtab_bagh_sonia_001
一人足りない。入って。どっちでもいい。……ううん、やっぱり、投げられる方
# speaker: gt_sonia
# cutin: name
# voice: gt_agra_date_mehtab_bagh_sonia_010
ソニア、十二歳。この空き地のキャプテン。ルールは三つ
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_011
川まで飛ばしたら六点。ただし、自分で拾いに行くこと。庭の塀を越えたら、アウト
# speaker: narrator
# photo: gt_album_a112 # photo_caption: 空き地のキャプテン、ソニア # photo_with: gt_sonia
指を折りながら、そう教えてくれた。
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_003
塀の向こうは役所の庭だから、ボールを取りに入ると怒られる。だから、越えたらアウト
# speaker: heroine
# voice: gt_agra_date_mehtab_bagh_002
……投げられる方、だって
# speaker: narrator
彼女は、ソニアの手の中のボールを見ていた。テープを何重にも巻いた、でこぼこのボールだ。
# speaker: heroine
# emotion: serious
# voice: gt_agra_date_mehtab_bagh_003
# photo: gt_album_a113 # photo_caption: 「わたし、やりたい。投げる方」
わたし、やりたい。投げる方。体育のチーム分けで、いつも最後まで残ってた方なんだけど。それでも
* [「いいね。自分は打つ方に入る」 # option: rival_team]
    # profile: playful
    # memory: gt_agra_date_mehtab_bagh_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_mehtab_bagh_004
        敵同士……。ちょっと心細いな。味方、知らない子ばっかりだし
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: gt_agra_date_mehtab_bagh_005
        じゃあ、敵同士だね。手加減しないから
    }
* [「同じチームがいい」 # option: same_team]
    # profile: bold
    # memory: gt_agra_date_mehtab_bagh_memory
    { romance_result == "negative":
        # speaker: gt_sonia
        # voice: gt_agra_date_mehtab_bagh_sonia_004
        だめ。打つ人が足りない方に入って。キャプテンが決める
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_agra_date_mehtab_bagh_006
        ……子どもの前で、そういうこと言わないで。キャプテンに怒られちゃった
    - else:
        # speaker: gt_sonia
        # voice: gt_agra_date_mehtab_bagh_sonia_005
        だめ。打つ人が足りない方に入って。キャプテンが決める
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_agra_date_mehtab_bagh_007
        ふふ、キャプテンには逆らえないね。敵同士になっちゃった
    }
* [「最初の一球、見てていい？」 # option: watch_first_ball]
    # profile: attentive
    # memory: gt_agra_date_mehtab_bagh_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_agra_date_mehtab_bagh_008
        見られてると、ほんとに投げられないかも……。少しだけ、あっち向いてて
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_agra_date_mehtab_bagh_009
        見られてると、緊張する。……でも、見てて。あとで笑ったら怒るけど
    }
-
# speaker: narrator
チーム分けで、ソニアが真っ先に指さしたのは、彼女だった。テープのボールが、その手に放られる。
# speaker: narrator
# emotion: happy
彼女の最初の一球は、地面を三回はねて、打者の足もとで止まった。子どもたちが笑い、彼女も笑った。
# speaker: narrator
二球目は、打者の後ろの煉瓦の手前で失速した。
# speaker: narrator
# se: bricks_fall
# photo: gt_album_a114 # photo_caption: 三球目、煉瓦が一つ落ちた # photo_with: gt_sonia
三球目で、煉瓦が一つ落ちた。アウト。打席の少年が信じられないという顔をして、ソニアが一番大きな声で叫んだ。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: gt_agra_date_mehtab_bagh_010
当たった！？　今の、わたし！？
# speaker: narrator
それから先は、あっという間だった。ソニアの家の手伝いの時間が来る前に、終わらせなければならないらしい。
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_006
最後の一球。今、同点。あなたが打って。この人が投げる。打てなかったら、わたしたちの勝ち
# speaker: narrator
# photo: gt_album_a115 # photo_caption: 「本気で投げるから。本気で打ってね」
板きれのバットを渡された。マウンドの代わりの土の盛り上がりに、彼女が立つ。
# speaker: narrator
こちらの背中の後ろには、あの煉瓦が三つ。球を打ち返せずに崩されたら、こちらのアウトだ。
# speaker: narrator
ボールを握り直して、まっすぐこちらを見た。
# speaker: heroine
# emotion: serious
# minigame: cricket_batting auto over_wall bg gt_bg_agra_mehtab_bagh_lawn art.kid1 gt_mg_cricket_kid1 art.kid1_cheer gt_mg_cricket_kid1_cheer art.kid2 gt_mg_cricket_kid2 art.kid2_cheer gt_mg_cricket_kid2_cheer art.kid3 gt_mg_cricket_kid3 art.kid3_cheer gt_mg_cricket_kid3_cheer art.kid4 gt_mg_cricket_kid4 art.kid4_cheer gt_mg_cricket_kid4_cheer art.bat gt_mg_cricket_bat art.ball gt_mg_cricket_ball art.brick gt_mg_cricket_brick
# voice: gt_agra_date_mehtab_bagh_011
本気で投げるから。本気で打ってね
// 最後の一球：選択肢の代わりにミニゲーム。打った結果の ID の選択肢をゲームが選ぶ（噛み合いはここで1回）。
* [最後の一球：まっすぐ打ち返した # option: six]
    # profile: bold
    -> gt_agra_mehtab_bagh_ball_six ->
* [最後の一球：横へ高く打ち上げた # option: over_wall]
    # profile: honest
    -> gt_agra_mehtab_bagh_ball_over_wall ->
* [最後の一球：板の端に当てた # option: edge]
    # profile: attentive
    -> gt_agra_mehtab_bagh_ball_edge ->
* [最後の一球：空振りした # option: bowled]
    # profile: honest
    -> gt_agra_mehtab_bagh_ball_bowled ->
* [最後の一球：振らなかった # option: no_swing]
    # profile: provocative
    # speaker: narrator
    # emotion: serious
    # photo: gt_album_a119 # photo_caption: 見送った一球 # photo_with: gt_sonia
    板きれは、肩の上で止まったままだった。
    # speaker: narrator
    ボールは脇を抜けて、後ろの煉瓦を落とした。子どもたちが歓声を上げる。
    # speaker: narrator
    彼女だけが、笑っていなかった。
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_date_mehtab_bagh_023
        ……今の、振らなかったでしょ。それ、一番嫌
        # speaker: heroine
        # voice: gt_agra_date_mehtab_bagh_024
        本気で投げたのに、振ってももらえなかったら、わたしの一球、なかったことになっちゃう
    - else:
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_mehtab_bagh_025
        今の、見送ったでしょ。勝たせてくれようとしたなら、優しいのは分かる。でも、それはだめ
        # speaker: heroine
        # voice: gt_agra_date_mehtab_bagh_026
        わたしの一球、ちゃんと打ってほしかった
    }
    # speaker: narrator
    ソニアが二人を見比べて、肩をすくめた。
    # speaker: gt_sonia
    # voice: gt_agra_date_mehtab_bagh_sonia_007
    もう一球。今のは数えない。キャプテンが決める
    -> gt_agra_mehtab_bagh_another_ball ->
-
# speaker: narrator
# term: gt_term_baksheesh
試合が終わると、ソニアは手を差し出した。握手かと思ったら、手のひらは上を向いていた。
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_008
# photo: gt_album_a120 # photo_caption: 写真代を請求するキャプテン # photo_with: gt_sonia
タージと、クリケットと、あなたたち。写真代、ちょうだい。外国の人は、みんな撮りたがるから
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_agra_date_mehtab_bagh_020
しっかりしてる！
# speaker: gt_sonia
# voice: gt_agra_date_mehtab_bagh_sonia_009
本物のバットが欲しいの。ちゃんとした革のボールも。州のチームの選考は、本物で打たないと笑われる
-> gt_agra_mehtab_bagh_photo ->
# speaker: narrator
# leave: gt_sonia
# photo: gt_album_a122 # photo_caption: 塀に背中をあずけて
子どもたちが散っていくと、空き地には土ぼこりと、二人だけが残った。彼女は服の土を払いながら、塀に背中をあずけた。
# speaker: heroine
# voice: gt_agra_date_mehtab_bagh_021
チーム分けで、最初に選ばれたの、生まれて初めてかも。ソニアさん、わたしが投げたいって顔してたの、分かってたのかな
# speaker: heroine
# emotion: smile
# voice: gt_agra_date_mehtab_bagh_022
投げたい、って言ってよかった。言わなかったら、たぶん今日も、見てるだけだった
-> END

// 【3】手伝いの knot：二球目（一球目を振らなかったとき。同じミニゲームを、選択肢の ID に again_ を付けてもう一度だけ。
// 場面の中の選択なので噛み合いはない。彼女の声は、一球目の噛み合いの romance_result のまま）
=== gt_agra_mehtab_bagh_another_ball ===
# speaker: narrator
# minigame: cricket_batting prefix again ball slower letgo plank auto over_wall bg gt_bg_agra_mehtab_bagh_lawn art.kid1 gt_mg_cricket_kid1 art.kid1_cheer gt_mg_cricket_kid1_cheer art.kid2 gt_mg_cricket_kid2 art.kid2_cheer gt_mg_cricket_kid2_cheer art.kid3 gt_mg_cricket_kid3 art.kid3_cheer gt_mg_cricket_kid3_cheer art.kid4 gt_mg_cricket_kid4 art.kid4_cheer gt_mg_cricket_kid4_cheer art.bat gt_mg_cricket_bat art.ball gt_mg_cricket_ball art.brick gt_mg_cricket_brick
ソニアがボールを投げ返す。彼女はそれを両手で受け取って、もう一度、土の盛り上がりに立った。
* [もう一球：まっすぐ打ち返した # option: again_six]
    -> gt_agra_mehtab_bagh_ball_six ->
* [もう一球：横へ高く打ち上げた # option: again_over_wall]
    -> gt_agra_mehtab_bagh_ball_over_wall ->
* [もう一球：板の端に当てた # option: again_edge]
    -> gt_agra_mehtab_bagh_ball_edge ->
* [もう一球：空振りした # option: again_bowled]
    -> gt_agra_mehtab_bagh_ball_bowled ->
* [もう一球：また振らなかった # option: again_no_swing]
    # speaker: narrator
    板きれは、また動かなかった。
    # speaker: narrator
    けれど今度は、少し遅いボールの方が板きれに当たって、ぼてぼてと転がり、彼女の足もとで止まった。
    # speaker: gt_sonia
    # voice: gt_agra_mehtab_bagh_another_ball_sonia_001
    ……当たった。時間。引き分け
    # speaker: heroine
    # reaction: heroine,exasperated,sigh
    # voice: gt_agra_mehtab_bagh_another_ball_001
    振らなくても、当たっちゃうんだ。……ずるい
    # speaker: narrator
    # emotion: smile
    彼女はボールを拾って、それから、ようやく笑った。
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_mehtab_bagh_another_ball_002
    次にどこかでやるときは、ちゃんと振ってね。かっこよくなくていいから、本気の方がいい
- ->->

// 【3】手伝いの knot：結果ごとの出来事と彼女の反応（一球目と二球目で共通。ボールの音はミニゲームが鳴らしたので、行の # se: は書かない）
=== gt_agra_mehtab_bagh_ball_six ===
# speaker: narrator
# photo: gt_album_a116 # photo_caption: 頭の上を越えていく六点 # photo_with: gt_sonia
板きれの真ん中で、乾いた音がした。打球は彼女の頭の上を越えて、まっすぐ川の方へ飛んでいった。
# speaker: gt_sonia
# voice: gt_agra_mehtab_bagh_ball_six_sonia_001
六点。……そっちの勝ち。ボールは、あなたが拾ってくること
{ romance_result == "negative":
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: gt_agra_mehtab_bagh_ball_six_001
    今の、わたしの頭のすぐ上だったよ。……本気で、とは言ったけど。本気すぎ
    # speaker: heroine
    # voice: gt_agra_mehtab_bagh_ball_six_002
    拾いに行くのは、そっちだからね。わたしは、ここで待ってる
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,sparkle
    # voice: gt_agra_mehtab_bagh_ball_six_003
    わ、見た？　わたしの頭の上、まっすぐ越えていった！
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: gt_agra_mehtab_bagh_ball_six_004
    悔しいのに、ちょっと見とれちゃった。……拾いに行くの、一緒に走ってあげる。投げた責任があるから
}
# speaker: narrator
テープのボールは、川べりの草の中ですぐに見つかった。戻ってくると、こちらの組の子どもたちが、まだ跳びはねていた。
->->

=== gt_agra_mehtab_bagh_ball_over_wall ===
{ romance_result == "negative":
    # speaker: narrator
    振った板きれが、思った以上に大きな音を立てた。彼女が一瞬、肩をすくめる。
- else:
    # speaker: narrator
    振った板きれに、手ごたえがあった。
}
# speaker: narrator
# photo: gt_album_a117 # photo_caption: 最後の一球、塀を越えてアウト # photo_with: gt_sonia
打球は高く上がり、そのまま――庭の塀を越えていった。一瞬の静けさのあと、ソニアが両手を上げた。
# speaker: gt_sonia
# voice: gt_agra_mehtab_bagh_ball_over_wall_sonia_001
アウト！　塀を越えたらアウト！　わたしたちの勝ち！
# speaker: heroine
# reaction: heroine,teasing_big,music
# voice: gt_agra_date_mehtab_bagh_012
ふふっ、あははっ！　打てたのに負けてる！　今日いちばんの当たりだったのに！
# speaker: heroine
# voice: gt_agra_date_mehtab_bagh_013
でも、ちゃんと本気で打ってくれた。うれしい。勝ったのも、うれしいけど
->->

=== gt_agra_mehtab_bagh_ball_edge ===
# speaker: narrator
振るのが、ほんの少し遅れた。ボールは板きれの端に当たって、土の上を転がり、彼女の靴の先で止まった。
# speaker: gt_sonia
# voice: gt_agra_mehtab_bagh_ball_edge_sonia_001
当たった。でも、点はなし。……引き分け
{ romance_result == "negative":
    # speaker: heroine
    # reaction: heroine,worried,sigh
    # voice: gt_agra_mehtab_bagh_ball_edge_001
    引き分け、か。……今日くらいは、勝ちたかったな
- else:
    # speaker: heroine
    # reaction: heroine,teasing,anger
    # voice: gt_agra_mehtab_bagh_ball_edge_002
    当てられた。悔しい。次は、ちゃんと煉瓦を落とすから
}
# speaker: narrator
彼女はボールを拾い上げて、手のひらの上で一度だけ転がした。
->->

=== gt_agra_mehtab_bagh_ball_bowled ===
# speaker: narrator
思いきり振った板きれは、空を切った。背中の後ろで、煉瓦の崩れる音がした。
# speaker: gt_sonia
# voice: gt_agra_mehtab_bagh_ball_bowled_sonia_001
アウト。わたしたちの勝ち
{ romance_result == "negative":
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    # voice: gt_agra_mehtab_bagh_ball_bowled_001
    落ちた！　二つ目！　わたしの球で、今日、二つ目！
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: gt_agra_mehtab_bagh_ball_bowled_002
    ……あ。ごめん、喜びすぎた。空振りした人の、目の前で
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    # voice: gt_agra_mehtab_bagh_ball_bowled_003
    また落ちた！　二つ目！　今日、わたし、二つ目だよ！
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: gt_agra_mehtab_bagh_ball_bowled_004
    ふふっ、今の空振り、すっごく本気だった。風の音、ここまで聞こえたもん
    # speaker: heroine
    # voice: gt_agra_mehtab_bagh_ball_bowled_005
    本気で振ってくれたから、ちゃんと勝った気がする
}
->->

// 【3】手伝いの knot：写真代（噛み合いでない選択）
=== gt_agra_mehtab_bagh_photo ===
* [写真代を払って、みんなで撮る # option: pay_photo]
    # money: -10
    # speaker: narrator
    # photo: gt_album_a121 # photo_caption: 煉瓦の前の集合写真 # photo_show: small # photo_with: gt_sonia
    子どもたちが煉瓦の前に並び、真ん中にソニアが板きれを構えて立った。
    # speaker: narrator
    後ろの白いドームは、写真の中で、ちょうど打球の行き先みたいに見えた。
* [「撮る前に、写真代の使い道を聞いてもいい？」 # option: ask_photo_money]
    # money: -10
    # rel: trust +1
    # speaker: gt_sonia
    # voice: gt_agra_mehtab_bagh_photo_sonia_001
    全部バット。……うそ。半分バット、半分は妹のノート
    # speaker: heroine
    # emotion: smile
    # voice: gt_agra_mehtab_bagh_photo_001
    正直なキャプテン。払う価値、あるね
    # speaker: narrator
    # photo: gt_album_a121 # photo_caption: 煉瓦の前の集合写真 # photo_show: small # photo_with: gt_sonia
    写真代を渡すと、子どもたちが煉瓦の前に並んだ。
* [「写真はいいから、握手にしよう」 # option: shake_instead]
    # speaker: narrator
    ソニアは少しむっとした顔をしてから、差し出された手を、思いきり握り返した。
    # speaker: gt_sonia
    # voice: gt_agra_mehtab_bagh_photo_sonia_002
    商売にならない。……でも、いい試合だった
- ->->
