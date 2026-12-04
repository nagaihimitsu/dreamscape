INCLUDE modules.ink
-> DONE

// シティ・パレスの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark jaipur_city_palace
name: シティ・パレス
description: 中庭が連なる王宮。人の背丈ほどの銀の壺の前で、母と息子が言い争っている。
image_asset: gt_img_jaipur_city_palace
battle: gt_jaipur_main_city_palace_battle
observation: false
clues:
:::

::: episode gt_jaipur_main_city_palace
kind: episode
landmark: jaipur_city_palace
battle: gt_jaipur_main_city_palace_battle
title: 漬物五キロ
description: シティ・パレスで、ドイツへ発つ息子と漬物を持たせたい母の口論の審判にされる。
clear_title: 二キロと毎週の電話
clear_description: どちらの味方もせず、二キロと毎週日曜の電話で手を打った。審判の報酬は、二百グラムのライムの漬物。
:::

// 観光案内。
=== gt_jaipur_city_palace_guide ===
# scene: guide
# background: gt_bg_jaipur_city_palace
# speaker: narrator
# term: gt_term_pagri
# term: gt_term_moustache
シティ・パレスの門の前に、赤いターバンと白い制服の門番が立っていた。
# speaker: narrator
立派な口ひげが、左右にくるりと巻き上がっている。
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_jaipur_city_palace_guide_001
# photo: gt_album_j031 # photo_caption: 門番のひげ
ひげ、すごい……。あの形、毎朝どうやって作ってるんだろう
# speaker: narrator
観光客が次々と門番と並んで写真を撮っていく。門番は表情を変えず、ひげの角度だけを完璧に保っていた。
# speaker: narrator
門をくぐると、中庭がいくつも連なっていた。白と桃色の建物、細かな彫刻の柱。
# speaker: narrator
奥の方の建物には、見学者の入れない階もある。
# speaker: heroine
# voice: gt_jaipur_city_palace_guide_002
# photo: gt_album_j032 # photo_caption: 町の中の、もう一つの町
お城っていうより、町の中に、もう一つ町があるみたい
# speaker: narrator
ある中庭の真ん中で、{heroine_name}の足が止まった。人の背丈ほどもある銀の壺が、二つ並んでいる。
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_jaipur_city_palace_guide_003
# photo: gt_album_j033 # photo_caption: 銀の壺は、お風呂？
なに、これ……！　お風呂？　……じゃないよね。何を入れるための壺なんだろう
# speaker: narrator
壺の陰で、サリー姿の女性と青年が、何やら言い合いをしていた。
# speaker: narrator
青年の手には、小さな秤。女性の手提げからは、ガラス瓶がのぞいている。
# speaker: heroine
# voice: gt_jaipur_city_palace_guide_004
……あの二人、何か揉めてる。秤と、瓶……？
-> END

::: battle gt_jaipur_main_city_palace_battle
title: 漬物五キロ
description: シティ・パレスの銀の壺の前で、ドイツへ発つ息子に漬物を持たせたい母と、断る息子の口論の審判にされる。
landmark: jaipur_city_palace
enemy_name: スシュマ
enemy_title: 漬物で息子を引き止める母
enemy_description: ジャイプールの母親。季節ごとに漬けた瓶を、息子の旅行鞄に詰めたい。王様だって自分の水を持っていった、が切り札。
quiz: gt_jaipur_main_city_palace_quiz
background: gt_bg_jaipur_city_palace
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
// 【3】頭の札（結果を初めて記録したとき1回当たる）。足した札：審判の報酬のライムの漬物を受け取る
=== gt_jaipur_main_city_palace_battle ===
# scene: battle
# on_done: item gt_jaipur_sushma_lime_pickle
# background: gt_bg_jaipur_city_palace
# speaker: narrator
人の背丈ほどもある銀の壺の陰で、言い合いは近づくほど大きくなった。
# speaker: narrator
{heroine_name}がそばまで来たところで、女性の声が跳ね上がった。
# speaker: gt_jaipur_city_palace_woman
# unnamed
# voice: gt_jaipur_main_city_palace_battle_sushma_001
五キロ！　五キロのどこが多いの！
# speaker: narrator
# together: enemy gt_vishal
# photo: gt_album_j034 # photo_caption: 漬物五キロと、荷物の秤 # photo_with: gt_jaipur_city_palace_woman gt_vishal
サリー姿の女性と、二十代半ばの青年。青年が女性の手提げを荷物用の秤に吊るすと、中の瓶が鳴り、針が大きく振れた。
# speaker: gt_vishal
# unnamed
# term: gt_term_achar
# voice: gt_jaipur_main_city_palace_battle_vishal_001
母さん、預け荷物は二十三キロまでなんだ。漬物だけで五キロは無理だって
# speaker: gt_vishal
# cutin: name
# voice: gt_jaipur_main_city_palace_battle_vishal_002
すみません、騒がしくて。ヴィシャールです。来週、仕事でドイツに発つんです
# speaker: gt_vishal
# voice: gt_jaipur_main_city_palace_battle_vishal_003
最後の週末だから、家族で宮殿を見に来たんですけど
# speaker: enemy
# cutin: name
# voice: gt_jaipur_main_city_palace_battle_sushma_002
ちょっと、そこの旅行者さん。あなた、外国から来たのよね
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_jaipur_main_city_palace_001
は、はい。日本から……
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_003
この子ったら、向こうで漬物の匂いがしたら恥ずかしいって言うの。あなた、審判をしてちょうだい
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_004
教えて。外国に家の味を持っていくのは、恥ずかしいこと？
# speaker: narrator
二組の目が、同時に{heroine_name}を見た。母親の目と、息子の目。どちらに答えても、片方が傷つく。
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_jaipur_main_city_palace_002
え、ええと……それは……
# speaker: narrator
スシュマは返事を待たず、銀の壺を指さした。最後の証拠を出す弁護士のような手つきだった。
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_005
この壺はね、昔の王様が外国へ持っていったのよ。中に何を入れていったと思う？

::: quiz gt_jaipur_palace_silver_water_jars
difficulty: easy
question: 母親が巨大な銀の壺を指さします。ジャイプールのマハラジャは、なぜこのような壺をイギリスへ持っていったのですか？
answer: エドワード7世の戴冠式へ向かう旅のために、ガンジス川の水を運ぶため。
answer: イギリス国王への結婚の贈り物にするため。
answer: 宮殿へイギリスの紅茶を持ち帰るため。
correct: 1
hint: 信仰を守るため、王は旅の間、よその国の水を口にしたくなかった。
right: マハーラージャ・マドー・シング2世は、英国王エドワード7世の戴冠式に向かう旅に、ガンジス川の水を満たした巨大な銀の壺を持っていきました。英国の水を使わずに済ませるためです。そのうち二つが今も宮殿に展示されています。
wrong: 壺に入れて運んだのは、ガンジス川の水でした。戴冠式に招かれた王は、旅の間も信仰の決まりを守るため、自分の水を持っていったのです。
:::

# background: gt_bg_jaipur_city_palace
{ quiz_correct:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_006
    そう！　ガンジスの水！　王様だって、自分の家の水を持っていったのよ。漬物五キロくらい、何よ
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_007
    ガンジスの水よ！　王様だって、自分の家の水を壺に詰めて持っていったの。漬物五キロくらい、何よ
}
# speaker: gt_vishal
# term: gt_term_gangajali
# voice: gt_jaipur_main_city_palace_battle_vishal_004
王様には、荷物の重量制限がなかったんだよ、母さん
# speaker: narrator
# emotion: happy
# photo: gt_album_j035 # photo_caption: 審判、吹き出す # photo_with: gt_jaipur_city_palace_woman gt_vishal
ヴィシャールの切り返しに、{heroine_name}は思わず吹き出した。慌てて口を押さえたが、もう遅い。
# speaker: enemy
# reaction: enemy,anger
# voice: gt_jaipur_main_city_palace_battle_sushma_008
笑ったわね。審判が笑うなんて
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_main_city_palace_003
す、すみません！　……でも、どっちの言い分も、ちょっと分かるんです
# speaker: narrator
ヴィシャールが小声で言った。
# speaker: gt_vishal
# voice: gt_jaipur_main_city_palace_battle_vishal_005
向こうの新しい同僚に、漬物の匂いのする部屋だと思われたくないんです。最初くらい、身軽に始めたくて
# speaker: narrator
スシュマは聞こえないふりをして、二人を隣の中庭へ引っぱっていった。四方に、色の違う四つの門が並んでいる。
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_009
ほら、この門。何を表してるか、あんたは知ってる？　小さい頃に連れてきたのに、どうせ覚えてないでしょう

::: quiz gt_jaipur_palace_four_season_gates
difficulty: medium
question: シティ・パレスのある中庭には、装飾された四つの門があります。それらは何を表していますか？
answer: それらを建てた王の、四人の妃。
answer: 四つの季節。それぞれにヒンドゥーの神が結びついている。
answer: ジャイプールと交易した四つの国。
correct: 2
hint: 孔雀の門、蓮の門、緑の門、薔薇の門。巡るものと言えば？
right: プリタム・ニワス中庭の四つの門は、四つの季節を表し、それぞれヒンドゥーの神にささげられています。孔雀の門は秋、蓮の門は夏、緑の門は春、薔薇の門は冬です。
wrong: 四つの門が表すのは四季です。孔雀は秋、蓮は夏、緑は春、薔薇は冬。それぞれに神が結び付けられています。
:::

# background: gt_bg_jaipur_city_palace
{ quiz_correct:
    # speaker: enemy
    # photo: gt_album_j036 # photo_caption: 四つの季節の門 # photo_with: gt_jaipur_city_palace_woman gt_vishal
    # voice: gt_jaipur_main_city_palace_battle_sushma_019
    四つの季節。春も、夏も、秋も、冬も
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_020
    ……うちの台所には、季節ごとの漬物があったの。あんたが忘れても、瓶は覚えてる
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_011
    # photo: gt_album_j036 # photo_caption: 四つの季節の門 # photo_with: gt_jaipur_city_palace_woman gt_vishal
    四季よ。孔雀が秋で、蓮が夏。……うちの台所にも、季節ごとの漬物があったの。あんたが忘れても、瓶は覚えてる
}
# speaker: narrator
# term: gt_term_pritam_niwas
ヴィシャールは、緑の門を見上げたまま黙った。それから、母親に聞こえないくらいの声で言った。
# speaker: gt_vishal
# voice: gt_jaipur_main_city_palace_battle_vishal_006
……持っていったら、向こうで毎日食べる。そしたら毎日、帰りたくなる。だから、持っていきたくないんだ
# speaker: narrator
{heroine_name}は少し考えてから、口を開いた。
# speaker: heroine
# voice: gt_jaipur_main_city_palace_004
わたし、旅の途中で、家のお味噌汁が恋しくなることがあります。我慢したら、もっと恋しくなりました
# speaker: heroine
# voice: gt_jaipur_main_city_palace_005
# photo: gt_album_j037 # photo_caption: 恋しくなるのは、帰る場所があるってこと # photo_with: gt_jaipur_city_palace_woman gt_vishal
恋しくなるのは、帰る場所があるってことだと思います。……恥ずかしいことじゃ、ないです
# speaker: narrator
スシュマが、こちらを見た。得意げな顔ではなかった。それから、隣に立つ息子を、黙って見上げた。
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_012
……ねえ、上を見て。この宮殿の奥には、今も住んでる人がいるのよ。出ていかずに。知ってた？

::: quiz gt_jaipur_palace_still_home
difficulty: medium
question: シティ・パレスは、今では博物館でしかないのですか？
answer: はい。1900年に、イギリスが宮殿全体を博物館にした。
answer: はい。ジャイプールが築かれて以来、誰も住んでいない。
answer: いいえ。一部は今も、現在の王家の住まいになっている。
correct: 3
hint: 宮殿の奥には、見学者の入れない階がある。
right: 宮殿の一部、チャンドラ・マハルの一角は、今も王家の人々の住まいです。ほかの部分は博物館として公開されています。
wrong: 博物館だけではありません。宮殿の一部は、今も現在の王家の住まいとして使われています。
:::

# background: gt_bg_jaipur_city_palace
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_city_palace_006
    はい。宮殿の一部は、今も王家の方の住まいなんですよね
- else:
    # speaker: narrator
    案内板には、宮殿の一部が今も王家の住まいだと書いてあった。博物館だけの建物ではないのだ。
}
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_013
王様の家族は、まだここに住んでる。……でも、うちの息子は出ていくの
# speaker: narrator
冗談めかした声が、途中でかすれた。ヴィシャールが母親の肩に手を置く。
# speaker: narrator
審判の答えを、二人が待っていた。{heroine_name}は、ヴィシャールが提げた秤を指さした。
# speaker: heroine
# emotion: serious
# voice: gt_jaipur_main_city_palace_battle_001
五キロは無理でも、二キロなら入りますよね
# speaker: heroine
# voice: gt_jaipur_main_city_palace_battle_002
……それで、漬物がなくなったら、電話してください
# speaker: heroine
# voice: gt_jaipur_main_city_palace_battle_003
お母さんに、次の分を頼むって
# speaker: heroine
# voice: gt_jaipur_main_city_palace_008
なくなるたびに、電話する理由ができます
# speaker: narrator
スシュマとヴィシャールが、同時に黙った。先に口を開いたのは、母親の方だった。
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_014
# photo: gt_album_j038 # photo_caption: 二キロと、毎週の電話 # photo_with: gt_jaipur_city_palace_woman gt_vishal
……毎週よ。日曜の朝。時差があるなら、そっちに合わせてあげる
# speaker: gt_vishal
# voice: gt_jaipur_main_city_palace_battle_vishal_007
二キロと、毎週の電話。……分かった
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_015
    審判さん、全問正解ね。うちの息子より、この宮殿に詳しいじゃない
- battle_score == 2:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_016
    二問正解。審判としては合格。笑ったのは減点だけど
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_city_palace_battle_sushma_017
    答えは、まあまあね。でも、判定は一番いいのを出してくれた
}
# speaker: narrator
# item_show: gt_jaipur_sushma_lime_pickle
スシュマは手提げから小瓶を一つ取り出し、{heroine_name}の手に握らせた。ライムの漬物。審判の報酬だという。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_jaipur_main_city_palace_009
# photo: gt_album_j039 # photo_caption: 審判の報酬、ライムの漬物 # photo_with: gt_jaipur_city_palace_woman
あ、ありがとうございます。……わたしにも、重量制限が……
# speaker: enemy
# voice: gt_jaipur_main_city_palace_battle_sushma_018
二百グラムよ。文句があるなら、電話してちょうだい
-> END
