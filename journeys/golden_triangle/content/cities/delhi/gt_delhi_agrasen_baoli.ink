INCLUDE modules.ink
-> DONE

// アグラセン・キ・バオリのデート（噛み合いの選択は2回）。
// ここで撮られた短い動画は、アーグラの到着の後と、ジャイプールのフィナーレの後で話題になる（差し込み【4】）。
// 2回目の3択の後、主人公が鳩の役になり、布を広げる所がミニゲーム「鳩の役」（# minigame: cloth_flap、
// 手伝いの knot gt_delhi_agrasen_baoli_pigeon_flap）。3択のどれでも遊ぶ（2026-11-16）。どの結果でも、ジャスミートの本物の悲鳴で動画が撮れる。

::: destination delhi_agrasen_baoli
name: アグラセン・キ・バオリ
description: 階段井戸の機能を持つ遺構。由来に関する伝承と立証された歴史を区別する必要がある。
background: gt_bg_delhi_agrasen_baoli
:::

::: date gt_delhi_date_agrasen_baoli
kind: normal
title: 本物の悲鳴
description: 階段井戸で、大学生の怖い動画の撮影に巻き込まれる。彼女の悲鳴は、なぜか「質問」にしかならない。
clear_title: 質問みたいな悲鳴
clear_description: 階段井戸で、大学生の怖い動画の撮影を手伝った。{heroine_name}の悲鳴は、最後まで少し質問の形をしていた。
min_romance_stage: 1
destination: delhi_agrasen_baoli
reward_only_once: true
background: gt_bg_delhi_agrasen_baoli
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_delhi_date_agrasen_baoli_memory
title: 本物の悲鳴
description: 百八段あるという階段の底で上げた、質問みたいな悲鳴と、本物の悲鳴。上りきっても減らなかった煩悩。
:::

// 【3】
=== gt_delhi_date_agrasen_baoli ===
# scene: date
# title: 本物の悲鳴
# when: count delhi_stories >= 1
# hint: デリーの観光を一つ終えてから
# background: gt_bg_delhi_agrasen_baoli
# speaker: narrator
# photo: gt_album_d073 # photo_caption: ビルの谷間に口を開けた階段井戸
ガラス張りのビルに囲まれた路地の奥に、それは突然口を開けていた。
# speaker: narrator
石の階段が、まっすぐ地面の下へ下りていく。
# speaker: narrator
両側の壁には、アーチの形のくぼみが何層も並んでいる。
# term: gt_term_stepwell
アグラセン・キ・バオリ。階段で水面まで下りる、昔の井戸だ。今は水が涸れて、底には鳩の声だけが溜まっている。
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_delhi_date_agrasen_baoli_001
すごい……。上のビルの音が、ここから急に聞こえなくなる。町の真ん中に、穴が空いてるみたい
# speaker: narrator
# together: gt_kunal gt_jasmeet
# term: gt_term_dupatta
階段の途中で、大学生くらいの二人が言い争っていた。携帯を構えた青年と、白いドゥパッターを頭からかぶった女の子。
# speaker: gt_kunal
# unnamed
# voice: gt_delhi_date_agrasen_baoli_kunal_001
ジャスミート、今のは悲鳴じゃない。あくびだ
# speaker: gt_jasmeet
# cutin: name
# voice: gt_delhi_date_agrasen_baoli_jasmeet_001
本当に怖くないのに、本物の声なんか出ないってば
# speaker: narrator
青年が、二人に気づいた。正確には、彼女に。
# speaker: gt_kunal
# cutin: name
# voice: gt_delhi_date_agrasen_baoli_kunal_002
クナールです。こっちはジャスミート。怖い動画を撮って、ネットに載せてるんです。叫ぶ役は、いつも彼女
# speaker: gt_kunal
# voice: gt_delhi_date_agrasen_baoli_kunal_003
お願いがあります。一人で底まで下りていく外国の旅行者、の役。最後に悲鳴を一つ。三十秒で終わります
# speaker: narrator
隣で、ジャスミートが白いドゥパッターの端を握りしめた。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_agrasen_baoli_002
# photo: gt_album_d074 # photo_caption: あくびじゃない悲鳴を撮りたい二人 # photo_with: gt_kunal gt_jasmeet
わたし？　悲鳴なんて、人生で上げたことないかも……
* [「自分が幽霊をやる」 # option: play_ghost]
    # profile: playful
    # memory: gt_delhi_date_agrasen_baoli_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_agrasen_baoli_003
        幽霊……。ほんとに驚いて、階段で転んだらどうするの
        # speaker: narrator
        結局、こちらは途中のくぼみに隠れることになった。
        # speaker: narrator
        彼女は一段ごとに、くぼみの数を数えながら下りてきた。
        # speaker: narrator
        くぼみの端から、こちらのいつもの靴がはみ出している。
        # speaker: narrator
        どこにいるか、最初から分かっている顔だった。
    - else:
        # speaker: narrator
        ジャスミートのドゥパッターを借りて頭からかぶり、途中のくぼみに身を隠した。
        # speaker: narrator
        彼女が一人で階段を下りてくる。足音が近づく。今だ。
        # emotion: happy
        # photo: gt_album_d075 # photo_caption: 幽霊の足は、いつもの靴 # photo_with: gt_kunal
        飛び出した瞬間、彼女は悲鳴のかわりに、思いきり吹き出した。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_delhi_date_agrasen_baoli_004
        ご、ごめんなさいっ。足、見えてた。いつもの靴だったから、ふふっ
    }
    # speaker: gt_kunal
    # voice: gt_delhi_date_agrasen_baoli_kunal_004
    カット。……幽霊は、靴を履き替えてください
    # speaker: narrator
    幽霊の案は、そこで没になった。撮り直しは最初の筋書きどおり、彼女が一人で底まで下りる。
* [「一緒に下まで降りよう」 # option: go_down_together]
    # profile: attentive
    # memory: gt_delhi_date_agrasen_baoli_memory
    { romance_result == "negative":
        # speaker: heroine
        # voice: gt_delhi_date_agrasen_baoli_005
        一緒だと、一人の旅行者の役にならないよ。でも、うしろにはいてね
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_delhi_date_agrasen_baoli_006
        うん。一人じゃないなら、やってみる。でも、役の上では一人ってことにしてね
    }
    # speaker: narrator
    カメラに映らないぎりぎりの所を、こちらは半歩うしろからついていった。
* [「彼女はやらないと思う」と断る # option: refuse_for_her]
    # profile: bold
    # memory: gt_delhi_date_agrasen_baoli_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_delhi_date_agrasen_baoli_007
        待って。勝手に決めないで。……やるかどうかは、わたしが決める
    - else:
        # speaker: heroine
        # emotion: serious
        # voice: gt_delhi_date_agrasen_baoli_008
        心配してくれて、ありがとう。でも、やるかどうかは、わたしが決めたいな
    }
    # speaker: heroine
    # voice: gt_delhi_date_agrasen_baoli_009
    怖いけど、ちょっとやってみたい。こういうの、旅じゃないと、たぶん一生やらないから
-
# speaker: narrator
# photo: gt_album_d076 # photo_caption: 一段ごとに冷たくなる空気
一段下りるごとに、空気が冷たくなっていく。上の路地の暑さが、嘘みたいだった。彼女は小さな声で、段を数えている。
# speaker: gt_jasmeet
# voice: gt_delhi_date_agrasen_baoli_jasmeet_006
ここ、出るって言われてるんですよ
# speaker: gt_jasmeet
# voice: gt_delhi_date_agrasen_baoli_jasmeet_007
昔は底に黒い水が溜まっていて、その水に呼ばれて、飛び込んだ人がいたって。……言い伝えですけど
# speaker: heroine
# emotion: worried
# voice: gt_delhi_date_agrasen_baoli_010
水がなくなっても、話だけは残ってるんだ。……今それ、聞きたくなかったな
# speaker: narrator
底に着いた。涸れた井戸の口には柵があり、覗き込むと、丸い暗がりがずっと下まで続いている。
# speaker: narrator
クナールが手で合図をした。本番だ。
# speaker: heroine
# voice: gt_delhi_date_agrasen_baoli_011
# photo: gt_album_d077 # photo_caption: 「きゃ、きゃー……？」 # photo_with: gt_kunal
きゃ、きゃー……？
# speaker: gt_kunal
# voice: gt_delhi_date_agrasen_baoli_kunal_005
カット。それは悲鳴じゃない。質問だ
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_agrasen_baoli_012
質問……。だって、何に向かって叫べばいいのか、分からなくて
# speaker: narrator
もう一度、と彼女が井戸の方を向いた、そのときだった。
# speaker: narrator
# se: pigeon_flutter
# photo: gt_album_d078 # photo_caption: 鳩が顔の前に、悲鳴の一瞬前
すぐ横のくぼみから、灰色の塊が、羽音ごと顔の前に飛び出した。
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# shake: window
# size: large
# voice: gt_delhi_date_agrasen_baoli_013
きゃああああっ！
# speaker: narrator
本物だった。悲鳴は井戸の壁に跳ね返り、階段を駆け上がり、上の路地まで届いた。
# speaker: narrator
鳩は何事もなかったように、反対側のくぼみに収まった。
# speaker: gt_kunal
# voice: gt_delhi_date_agrasen_baoli_kunal_006
それだ！　撮れた！　今のが、今日の一番！
# speaker: narrator
クナールが飛び上がる。その後ろで、ジャスミートが拍手をしていた。
# speaker: narrator
笑ってはいたけれど、拍手は、ほんの少しだけ遅かった。
* [「次は、ジャスミートさんの番だ」 # option: jasmeet_turn]
    # profile: attentive
    # set: gt_delhi_baoli_player_pigeon
    { romance_result == "negative":
        # speaker: gt_jasmeet
        # voice: gt_delhi_date_agrasen_baoli_jasmeet_003
        ……同情なら、いらない
        # speaker: heroine
        # voice: gt_delhi_date_agrasen_baoli_014
        同情じゃないよ。本物、聞いてみたいだけ。鳩の役なら、ここにちょうどいい人がいるし
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,sparkle
        # voice: gt_delhi_date_agrasen_baoli_015
        わたしも、今そう言おうと思ってた。鳩の役なら、ここにちょうどいい人がいるし
    }
* [「最高の悲鳴だった」と褒める # option: praise_scream]
    # profile: playful
    # set: gt_delhi_baoli_player_pigeon
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy_deep,gloom
        # voice: gt_delhi_date_agrasen_baoli_016
        その話、もうしないで。恥ずかしくて、井戸に入りたい
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,question
        # voice: gt_delhi_date_agrasen_baoli_017
        褒めてないよね、それ。ふふ
    }
    # speaker: narrator
    彼女はそこで、ジャスミートの顔に気づいた。
    # speaker: heroine
    # voice: gt_delhi_date_agrasen_baoli_018
    クナールさん。これ、ジャスミートさんの動画だよね。もう一回、撮ろう。今度は、本物の鳩なしで
* [「本物の悲鳴は、一回きりだね」 # option: once_only]
    # profile: provocative
    # set: gt_delhi_baoli_player_pigeon
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_delhi_date_agrasen_baoli_019
        そういう言い方、ジャスミートさんの前でしないで。……鳩さえいれば、何回でも出るよ
    - else:
        # speaker: heroine
        # voice: gt_delhi_date_agrasen_baoli_020
        そうかな。……鳩さえいれば、何回でも出ると思うよ
    }
    # speaker: heroine
    # emotion: smile
    # voice: gt_delhi_date_agrasen_baoli_021
    ジャスミートさん、もう一回やろう。鳩の役なら、ここにちょうどいい人がいるし
-
// 2回目の3択のどれでも、鳩の役は主人公（2026-11-16。前は「最高の悲鳴だった」の道だけ彼女が鳩の役で、ゲームが無かった）。
-> gt_delhi_agrasen_baoli_pigeon_flap ->
# speaker: gt_jasmeet
# voice: gt_delhi_date_agrasen_baoli_jasmeet_004
きゃあああっ！
# speaker: narrator
# photo: gt_album_d080 # photo_caption: 二本目の本物、お腹を抱えて笑う # photo_with: gt_jasmeet gt_kunal
二本目の本物が、井戸の底から空へ抜けていった。ジャスミートは自分の声に驚いて、それから、お腹を抱えて笑い出した。
# speaker: gt_jasmeet
# voice: gt_delhi_date_agrasen_baoli_jasmeet_005
出た！　本当に出た！　……ねえ、今の、わたしの方がすごかったでしょ？
# speaker: heroine
# reaction: heroine,happy,music
# voice: gt_delhi_date_agrasen_baoli_022
うん、負けた。わたしのは、質問だったもん
# speaker: narrator
動画は、ジャスミートの悲鳴で締めることになった。
# speaker: gt_kunal
# voice: gt_delhi_date_agrasen_baoli_kunal_007
あなたの、質問みたいな悲鳴。おまけとして、最後に入れたいです
# speaker: narrator
彼女は少し考えてから、うなずいた。
# speaker: heroine
# voice: gt_delhi_date_agrasen_baoli_023
顔は、ちょっとだけ隠してね
# speaker: narrator
# leave: gt_kunal
# leave: gt_jasmeet
帰りは、上り。百段を過ぎたあたりで、彼女の息が上がってきた。
# speaker: heroine
# voice: gt_delhi_date_agrasen_baoli_024
この階段、百八段あるんだって。日本だと、百八って煩悩の数なんだよ。大みそかに、鐘を百八回つくでしょ
# speaker: heroine
# emotion: teasing
# voice: gt_delhi_date_agrasen_baoli_025
一段上るごとに、煩悩が一個ずつ消えてたらいいな。上に着いたら、わたし、もう何も欲しくなくなってるかも
# speaker: narrator
最後の一段を上りきると、路地の暑さと車の音が、いっぺんに戻ってきた。彼女は膝に手をついて、しばらく黙っていた。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# pause: 700
# voice: gt_delhi_date_agrasen_baoli_026
# photo: gt_album_d081 # photo_caption: 百八段の上で、煩悩一個も減ってない
……だめだ。冷たいものが飲みたい。煩悩、一個も減ってない
-> END

// 【3】手伝いの knot：主人公の鳩の役（噛み合いでない、場面の中の選択。2回目の3択のどれの後でも来る）。
// 選択肢の代わりにミニゲーム「鳩の役」：足音がくぼみの前の段に来たときに布を広げる。結果の選択肢に関係値は付けない。
// どの結果も、戻った先のジャスミートの本物の悲鳴へつながる（後の動画の話：布を広げて飛び出す鳩の役）。
=== gt_delhi_agrasen_baoli_pigeon_flap ===
# speaker: narrator
# photo: gt_album_d079 # photo_caption: 布を広げる鳩の役 # photo_with: gt_jasmeet
鳩の役は、こちらだった。ジャスミートのドゥパッターを借りてくぼみに隠れ、両手に持って、羽ばたく準備をする。
# speaker: narrator
ジャスミートが、階段を途中まで上り直した。
# speaker: narrator
# minigame: cloth_flap auto perfect art.wall gt_img_delhi_agrasen_baoli_wall art.cloth_spread gt_mg_cloth_spread art.cloth_folded gt_mg_cloth_folded art.fist gt_mg_paw_fist art.pigeon_up gt_mg_pigeon_up art.pigeon_down gt_mg_pigeon_down art.boy gt_mg_cloth_boy
上から、ジャスミートの足音が下りてくる。一段、また一段。くぼみの前の段まで、あと少し。
* [布を広げた：ちょうど目の前で # option: perfect]
    # speaker: narrator
    今だ。白い布が、ばさりと広がった。
* [布を広げた：早すぎた # option: early]
    # speaker: narrator
    早すぎた。ジャスミートがくぼみの前の段に下りてくるより先に、広げた布が、ばさりと鳴った。
    # speaker: gt_jasmeet
    # voice: gt_delhi_agrasen_baoli_pigeon_flap_jasmeet_001
    見えてるよ。鳩にしては、大きすぎ
    # speaker: narrator
    ジャスミートが笑いかけた、そのとき。
    # speaker: narrator
    # se: pigeon_flutter
    布の音に驚いた本物の鳩が、くぼみの奥から、こちらの肩を越えて飛び出した。
* [布を広げた：遅すぎた # option: late]
    # speaker: narrator
    遅かった。足音は、もうくぼみの前の段を離れていた。
    # speaker: narrator
    広げた布が、ジャスミートの背中の後ろで、ばさりと鳴る。
    # speaker: narrator
    振り返ったジャスミートの目の前に、白い布が広がっていた。
* [布を広げられなかった # option: frozen]
    # speaker: narrator
    手が、動かなかった。足音はくぼみの前を通り過ぎ、少し下で止まった。
    ジャスミートが引き返してきて、そっと、くぼみを覗き込む。目が合った。
    # se: cloth_flap
    驚いたのは、こちらが先だった。飛びのいた拍子に、ドゥパッターが勝手に、ばさりと広がった。
- ->->
