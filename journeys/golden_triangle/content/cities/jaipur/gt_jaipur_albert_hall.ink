INCLUDE modules.ink
-> DONE

// アルバート・ホールのデート（噛み合いの選択は2回）。
// 遠足の子は、展示室の前で先生とクラスが待っている所まで付き添うだけにする（知らない子を連れ回さない）。
// ミイラの展示室が何階にあるかは書かない（2017年に地下の展示室へ移ったが、2020年8月の浸水で上の階へ移され、今の階は確かめられていない。2026-11-15）。

::: destination jaipur_albert_hall
name: アルバート・ホール博物館
description: ラームニワース庭園内の博物館。
background: gt_bg_jaipur_albert_hall
:::

::: date gt_jaipur_date_albert_hall
kind: normal
title: ミイラより鳩
description: 鳩だらけの広場と、博物館のミイラ。遠足で一人取り残された女の子に出会う。
clear_title: エーク、ドー、ティーン
clear_description: 鳩だらけの広場で遠足からはぐれた女の子と、三つ数えてミイラの展示室へ入った。怖いと言えた八歳は、先生に「見た！」と自慢しに走っていった。
min_romance_stage: 1
destination: jaipur_albert_hall
reward_only_once: true
background: gt_bg_jaipur_albert_hall
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_jaipur_date_albert_hall_memory
title: ミイラより鳩
description: トゥトゥに会いに行った階段と、怖いと言えた女の子。広場を埋める鳩。
:::

// 【3】
=== gt_jaipur_date_albert_hall ===
# scene: date
# title: ミイラより鳩
# when: count jaipur_stories >= 1
# hint: ジャイプールの観光を一つ終えてから
# background: gt_bg_jaipur_albert_hall
# speaker: narrator
# photo: gt_album_j040 # photo_caption: 灰色に揺れる広場
アルバート・ホールは、白と薄茶の石でできた、ドームと塔だらけの博物館だった。
# speaker: narrator
その正面の広場が、灰色に揺れている。鳩だ。
# speaker: narrator
何百羽もの鳩が、地面を埋めつくしていた。
# speaker: narrator
# term: gt_term_pigeon_feeding
広場の端で、男が小さな袋に入った穀物を売っている。
# speaker: narrator
# se: pigeons_takeoff
買った人が撒くたびに、灰色の波が、ざあっと音を立てて動く。
{ cond("date gt_delhi_date_agrasen_baoli"):
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # recall: gt_album_d078
    # voice: gt_jaipur_date_albert_hall_001
    鳩……。デリーの階段井戸以来、鳩には、ちょっと思うところがあるんだけど
    # speaker: narrator
    デリーの階段井戸では、くぼみから飛び出した鳩に、本物の悲鳴を上げさせられた。
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,sweat
    # voice: gt_jaipur_date_albert_hall_002
    鳩！　こんなに、いっぺんに。地面が動いてるみたい
}
* [穀物を一袋買って、撒いてみる # option: feed_pigeons]
    # profile: playful
    # memory: gt_jaipur_date_albert_hall_memory
    # money: -20
    { romance_result == "negative":
        # speaker: narrator
        一握り撒いた瞬間、灰色の波が、こちらではなく彼女の足もとに押し寄せた。
        # speaker: narrator
        # photo: gt_album_j042 # photo_caption: 肩に一羽
        そのうちの一羽が、彼女の肩へ飛び乗った。
        # speaker: heroine
        # emotion: surprised_big
        # voice: gt_jaipur_date_albert_hall_003
        やだ、肩に！　は、早く払って！
    - else:
        # speaker: narrator
        # emotion: happy
        一握り撒いた瞬間、灰色の波が足もとに押し寄せた。こちらの肩に一羽、頭に一羽。彼女は、悲鳴の手前で笑い出した。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_jaipur_date_albert_hall_004
        頭！　頭に乗ってる！　ふふっ、すごく似合ってるよ、鳩の王さま
    }
* [鳩の群れを、大回りでよける # option: avoid_pigeons]
    # profile: honest
    # memory: gt_jaipur_date_albert_hall_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_albert_hall_005
        ……ちょっとだけ、鳩とも遊びたかったかも。ううん、いいの。行こう
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_albert_hall_006
        賢い。わたしも、そっちに一票。鳩は、遠くから見るのがいちばん
    }
* [彼女の前に立って、鳩よけになる # option: shield_her]
    # profile: bold
    # memory: gt_jaipur_date_albert_hall_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: gt_jaipur_date_albert_hall_007
        鳩から守られるの、ちょっと恥ずかしい……。みんな、普通に歩いてるよ
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_jaipur_date_albert_hall_008
        守ってくれてる？　鳩から？　……ふふ、ありがと。でも、背中に一羽、乗ってるよ
    }
-
# speaker: narrator
# term: gt_term_miniature
博物館の中は、ひんやりしていた。細密画、絨毯、金属や木の細工。
# speaker: narrator
ひときわ賑やかなのは、制服の子どもたちの遠足の一団だった。
# speaker: narrator
先生に連れられて、別の展示室に続く階段へ、列になって向かっていく。
階段の手前の柱の陰に、一人だけ、取り残された女の子がいた。八歳くらい。三つ編みの先を、ぎゅっと握っている。
# speaker: heroine
# emotion: worried
# voice: gt_jaipur_date_albert_hall_009
……あの子、下りられないみたい
# speaker: narrator
彼女は女の子の前にしゃがんで、目の高さを合わせた。女の子は階段の先を指さして、小さな声で言った。
# speaker: gt_kavya
# cutin: name
# em_shake: 怖い
# voice: gt_jaipur_date_albert_hall_kavya_001
# term: gt_term_tutu
……わたし、カヴィヤ。あそこに、ミイラがいるの。エジプトの、本物の。……みんな、平気だって。でも、わたし、怖い
# speaker: heroine
# voice: gt_jaipur_date_albert_hall_010
そっか。……実はね、わたしも、ちょっと怖い。ミイラって、本物を見たことないから
# speaker: narrator
階段の先で、先生が手を振っていた。ほかの子たちは、もう展示室の前に集まっている。
# speaker: heroine
# voice: gt_jaipur_date_albert_hall_011
# photo: gt_album_j044 # photo_caption: 柱の陰の女の子 # photo_with: gt_kavya
先生、あそこで待ってるね。下まで、一緒に行こうか。わたしも怖いから、手、つないでくれる？
# speaker: narrator
カヴィヤは、少し考えてから、彼女の手を握った。
* [先に立って、二人の前を歩く # option: lead_ahead]
    # profile: bold
    { romance_result == "negative":
        # speaker: narrator
        先に歩き出すと、カヴィヤは足を止め、彼女の後ろに隠れてしまった。知らない大人が前にいるのは、かえって怖いらしい。
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_albert_hall_012
        大丈夫。この人、鳩より怖くないから。ね、ゆっくり行こう
    - else:
        # speaker: narrator
        一段ずつ、先を行く。振り返るたびに、カヴィヤの足が一段ずつついてくる。
    }
* [二人の後ろを、ゆっくりついていく # option: walk_behind]
    # profile: attentive
    { romance_result == "negative":
        # speaker: narrator
        カヴィヤは何度も振り返り、後ろのこちらを確かめた。前を見ていないので、そのたびに足が止まる。
    - else:
        # speaker: narrator
        後ろから見ると、彼女の方が、カヴィヤよりしっかり手を握っていた。
    }
* [「怖いときは、数を数えるといい」と教える # option: count_numbers]
    # profile: playful
    { romance_result == "negative":
        # speaker: gt_kavya
        # voice: gt_jaipur_date_albert_hall_kavya_002
        エーク、ドー、ティーン！
        # speaker: narrator
        声が大きすぎて、階段の先で先生が人差し指を口に当てた。カヴィヤは首をすくめ、彼女も一緒に首をすくめた。
    - else:
        # speaker: gt_kavya
        # voice: gt_jaipur_date_albert_hall_kavya_003
        # photo: gt_album_j045 # photo_caption: エーク、ドー、ティーン # photo_with: gt_kavya
        ……エーク、ドー、ティーン
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_albert_hall_013
        いち、に、さん。二つの国の言葉で数えたら、倍、強くなれそう
    }
-
# speaker: narrator
展示室の真ん中に、ガラスの箱があった。中に、布にくるまれた細長い姿が横たわっている。
# speaker: narrator
# photo: gt_album_j046 # photo_caption: トゥトゥに会いに # photo_with: gt_kavya
カヴィヤは彼女の手を握ったまま、案内の字を、指でたどって声に出した。
# speaker: gt_kavya
# voice: gt_jaipur_date_albert_hall_kavya_004
エジプトの、女の人。神官のおうちの人、だったかもって。……二千三百年くらい、前の人
# speaker: gt_kavya
# voice: gt_jaipur_date_albert_hall_kavya_005
カイロから、ジャイプールまで来たんだって。……トゥトゥ？　名前、あるの？
# speaker: gt_kavya
# voice: gt_jaipur_date_albert_hall_kavya_006
かわいい名前。……トゥトゥは、遠くから来て、さみしくないのかな
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_date_albert_hall_014
毎日、こんなにたくさんの子が、会いに来てくれるなら。たぶん、さみしくないと思うよ
# speaker: narrator
カヴィヤは、ガラスに額がつくほど近づいた。それから、振り向いて、先生のところへ走っていった。
# speaker: gt_kavya
# leave: gt_kavya
# voice: gt_jaipur_date_albert_hall_kavya_007
# photo: gt_album_j047 # photo_caption: 「先生！　わたし、見た！」 # photo_with: gt_kavya
先生！　わたし、見た！
# speaker: narrator
自慢しに行ったのだ。
外に出ると、鳩は相変わらず、広場を埋めていた。
# speaker: heroine
# voice: gt_jaipur_date_albert_hall_017
怖いって、ちゃんと言えるの、えらいよね
# speaker: heroine
# voice: gt_jaipur_date_albert_hall_018
……わたし、八歳のとき、たぶん言えなかった。平気なふりして、一人で泣いてた気がする
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_jaipur_date_albert_hall_016
# photo: gt_album_j048 # photo_caption: ミイラより、鳩の方が怖い
それにしても、ミイラより、鳩の方がよっぽど元気。わたし、やっぱり鳩の方が怖いかも
-> END
