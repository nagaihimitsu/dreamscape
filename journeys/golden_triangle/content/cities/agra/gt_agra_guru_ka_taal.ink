INCLUDE modules.ink
-> DONE

// グル・カ・タールのデート（噛み合いの選択は2回）。
// デリーのバングラー・サーヒブのデートで会っていれば、ハルバンスとの再会になる。会っていなければ、ここで初めて会う。

::: destination agra_guru_ka_taal
name: グル・カ・タール
description: シク教第9代グルの逸話と17世紀の水槽に関わる礼拝所。
background: gt_bg_agra_guru_ka_taal
:::

::: date gt_agra_date_guru_ka_taal
kind: normal
title: 寒い国へは、夏だけ
description: 幹線道路沿いの古い貯水池で、カナダへ来いという息子と、行かないという父。二人のあいだで、彼女に伝言役が回ってくる。
clear_title: 自分の口で
clear_description: 古い貯水池のそばで、カナダへ来いという息子と、行かないという父に会った。{heroine_name}は伝言を運ばなかった。寒い国へは、夏だけなら行くらしい。
min_romance_stage: 1
destination: agra_guru_ka_taal
reward_only_once: true
background: gt_bg_agra_guru_ka_taal
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_agra_date_guru_ka_taal_memory
title: 寒い国へは、夏だけ
description: トラックの音の横で、父と息子のあいだの一人分の隙間が埋まった。伝言ではなく、自分の口で。
:::

// 【3】
=== gt_agra_date_guru_ka_taal ===
# scene: date
# title: 寒い国へは、夏だけ
# when: count agra_stories >= 1
# hint: アーグラの観光を一つ終えてから
# background: gt_bg_agra_guru_ka_taal
# speaker: narrator
# photo: gt_album_a103 # photo_caption: 幹線道路のそばの、古い石の池
デリーへ続く幹線道路を、トラックが途切れなく唸りながら走っていく。
# speaker: narrator
その道沿いに、赤い砂岩の塔を残した、古い石の貯水池があった。グル・カ・タール。
雨水をためる池として、四百年あまり前に造られた。そのそばに、シク教の礼拝所が建っている。
# speaker: narrator
# term: gt_term_tegh_bahadur
# term: gt_term_aurangzeb
九代目のグル、テーグ・バハードゥルには、こんな言い伝えがある。
# speaker: narrator
ここで皇帝アウラングゼーブの前に自ら進み出て、捕らえられたのだという。
# speaker: heroine
# voice: gt_agra_date_guru_ka_taal_001
道路の音が、すごい。でも、池の方を向くと、少しだけ静かになるね
# speaker: narrator
# term: gt_term_langar
礼拝所の食堂で、湯気の立つ豆の皿を受け取ったときだった。
{ cond("date gt_delhi_date_bangla_sahib"):
    # speaker: narrator
    奥の長い敷物の端から、聞き覚えのある大声が飛んできた。
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_001
    # photo: gt_album_a104 # photo_caption: 「世界地図の娘じゃないか！」 # photo_with: gt_harbans
    世界地図！　世界地図の娘じゃないか！
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    # voice: gt_agra_date_guru_ka_taal_002
    ハルバンスさん！　どうして、アーグラに？
    # speaker: narrator
    デリーのバングラー・サーヒブで、ローティーの生地を一緒に丸めた老人だ。
    # speaker: narrator
    彼女の丸めた一枚目を見て、これはインドだ、と言った人。
- else:
    # speaker: narrator
    奥の長い敷物の端から、大きな声が飛んできた。
    # speaker: narrator
    白いひげの大柄な老人が、こちらを手招きしていた。
    # speaker: narrator
    外国の若い二人が珍しいらしい。
    # speaker: gt_harbans
    # cutin: name
    # voice: gt_agra_date_guru_ka_taal_harbans_002
    ハルバンス・シンだ。四十年、トラックで国じゅうを走ってきた
}
# speaker: narrator
# together: gt_harbans gt_gurmeet
ハルバンスの隣には、同じ鼻と同じ肩幅の、四十代くらいの男が座っていた。
# speaker: narrator
二人のあいだには、ちょうど一人分の隙間が空いている。
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_003
息子のグルミートだ。カナダから来た。わしを連れて帰るつもりで
# speaker: narrator
グルミートは、父親の方を見ないまま、軽く頭を下げた。
# speaker: gt_gurmeet
# cutin: name
# voice: gt_agra_date_guru_ka_taal_gurmeet_001
カナダのブランプトンで、トラックの会社をやっています
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_002
親父が、昔の自分の道を見せると言って聞かなくて。デリーから、ずっとこの街道を。……車の中で、三回喧嘩しました
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_004
四回だ
# speaker: narrator
それきり、二人とも黙った。豆の皿だけが、ゆっくり冷めていく。
しばらくすると、ハルバンスが彼女の袖を引いた。
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_005
あいつに言ってくれ。わしは寒い国には行かん、と
# speaker: narrator
反対側から、グルミートが小声で言う。
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_003
親父に言ってください。意地を張るのもいい加減にしろ、と
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_date_guru_ka_taal_003
……隣に座ってるのに
* [「君が決めていいよ」と、目で合図する # option: leave_it_to_her]
    # profile: attentive
    # memory: gt_agra_date_guru_ka_taal_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_guru_ka_taal_004
        えっ、わたし一人で？　……う、うん。やってみる
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_guru_ka_taal_005
        うん。任せて。わたし、こういうの、ちょっとだけ得意かも
    }
* [グルミートの方に、チャイを持っていく # option: tea_for_gurmeet]
    # profile: bold
    # memory: gt_agra_date_guru_ka_taal_memory
    { romance_result == "negative":
        # speaker: narrator
        湯気の立つ素焼きのカップを置いたが、グルミートは手をつけなかった。父親の方から、鼻を鳴らす音がした。
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_guru_ka_taal_006
        ……あ、冷めないうちに、どうぞ
    - else:
        # speaker: narrator
        湯気の立つ素焼きのカップを置くと、グルミートは、少し驚いた顔で受け取った。父親に背を向けたまま、一口飲む。
    }
* [二人の間の、一人分の隙間に座る # option: sit_between]
    # profile: playful
    # memory: gt_agra_date_guru_ka_taal_memory
    # set: gt_agra_sat_between
    { romance_result == "negative":
        # speaker: narrator
        敷物の隙間に腰を下ろすと、左右から、同じ大きさの視線が刺さった。しばらく、誰も口をきかなかった。
    - else:
        # speaker: narrator
        敷物の隙間に腰を下ろすと、左右から、同じ大きさのため息が聞こえた。
    }
-
# speaker: heroine
# emotion: serious
# voice: gt_agra_date_guru_ka_taal_007
ごめんなさい。伝言は、運べません
# speaker: heroine
# photo: gt_album_a107 # photo_caption: 「何が、怖いんですか」 # photo_with: gt_harbans gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_018
わたしが伝えたら、お二人の言葉じゃなくなっちゃうから
# speaker: heroine
# voice: gt_agra_date_guru_ka_taal_019
……そのかわり、一つずつ聞いてもいいですか。何が、怖いんですか
# speaker: narrator
二人とも、同時に彼女を見た。怒っているというより、そんなことを聞かれたのは初めてだ、という顔だった。
{ cond("flag gt_delhi_harbans_fear_told"):
    # speaker: heroine
    # voice: gt_agra_date_guru_ka_taal_009
    ハルバンスさん。デリーで話してくれたこと、ご自分で言えますか
    # speaker: narrator
    ハルバンスは、しばらく豆の皿を見ていた。それから、息子の方を見ないまま、口を開いた。
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_012
    ……向こうへ行ったら、わしは、何も運ばない人になる
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_013
    四十年、何かを運んできた。運ばないわしを、息子に見せるのが嫌なんだ
    # speaker: narrator
    グルミートが、初めて父親の方を向いた。そんな話は、一度も聞いたことがなかったらしい。
- else:
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_014
    ……向こうへ行ったら、わしは、何も運ばない人になる
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_015
    四十年、何かを運んできた。運ばないわしを、息子に見せるのが嫌なんだ
    # speaker: narrator
    グルミートが、初めて父親の方を向いた。
}
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_004
俺は……電話が鳴るのが怖い。夜中に鳴ったら、親父のことかもしれない。一万キロ先じゃ、何が起きても間に合わない
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_005
運ばなくていいんだ。生きててくれれば、それで
# speaker: narrator
# se: truck_horn
# photo: gt_album_a108 # photo_caption: 長い警笛、「冬は、だめだ。道が白い」 # photo_with: gt_harbans gt_gurmeet
食堂の窓の外を、トラックが一台、長い警笛を鳴らして通り過ぎた。
# speaker: narrator
ハルバンスは、その音が遠ざかるまで、黙って聞いていた。
# speaker: gt_harbans
# pause: 900
# voice: gt_agra_date_guru_ka_taal_harbans_008
……冬は、だめだ。道が白い
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_006
じゃあ、夏は。夏なら、道は白くない。三か月だけ。うちのトラックの、助手席に乗ればいい
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_009
助手席は嫌だ
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_007
……じゃあ、洗車係
# speaker: narrator
ハルバンスが、鼻を鳴らした。それから、敷物の隙間を、自分から詰めた。
{ cond("flag gt_agra_sat_between"):
    # speaker: narrator
    # emotion: happy
    # photo: gt_album_a106 # photo_caption: 隙間に座って、左右から同じため息 # photo_with: gt_harbans gt_gurmeet
    隙間に座っていたこちらが、二人に挟まれて身動きできなくなった。彼女が、それを見て吹き出した。
}
# speaker: gt_harbans
# voice: gt_agra_date_guru_ka_taal_harbans_010
夏だけだ。寒い国へは、夏だけ。……それと、向こうのチャイが薄かったら、すぐ帰る
# speaker: gt_gurmeet
# voice: gt_agra_date_guru_ka_taal_gurmeet_008
濃いのを探しておく。ブランプトンには、パンジャーブの店がいくらでもある
{ cond("date gt_delhi_date_bangla_sahib"):
    # speaker: gt_harbans
    # voice: gt_agra_date_guru_ka_taal_harbans_011
    世界地図の娘。カナダの地図のローティーを、いつか焼いてやる。……たぶん、また違う国になるがな
    // 次の行は else の行と同じ文。どちらでも、父と息子の2人とも下ろす（together の札で並んで立っている）。文を直すときは両方。
    # speaker: narrator
    # leave: gt_harbans
    # leave: gt_gurmeet
    食堂を出て、古い貯水池のふちに立つ。
- else:
    # speaker: narrator
    # leave: gt_gurmeet
    # leave: gt_harbans
    食堂を出て、古い貯水池のふちに立つ。
}
# speaker: narrator
# photo: gt_album_a109 # photo_caption: 四百年分の雨の底
四百年分の雨を受けとめてきた、深い石の底。道路の向こうでは、相変わらずトラックが走っている。
# speaker: heroine
# voice: gt_agra_date_guru_ka_taal_010
わたし、どっちの味方もしなかったね。……できなかった、の方が近いかな
* [「それで、よかったと思う」 # option: it_was_right]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_agra_date_guru_ka_taal_011
        そうかな。……本当は、何もできなかっただけかも
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_agra_date_guru_ka_taal_012
        うん。伝言を運ばなくてよかった。同じことでも、自分の口で言った方が、ちゃんと届くもんね
    }
* [「正直、少し息子さんの味方だった」 # option: honest_side]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_agra_date_guru_ka_taal_013
        そう？　……わたしは、お父さんの方だったかも。運ばない自分を見せたくないの、分かるから
    - else:
        # speaker: heroine
        # emotion: surprised
        # voice: gt_agra_date_guru_ka_taal_014
        そうなの？　実は、わたしも。電話が鳴るのが怖いって、あれ、ずるいくらい本当だった
    }
* [「来年の夏、ブランプトンまで洗車を手伝いに行こう」 # option: go_wash_trucks]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_agra_date_guru_ka_taal_015
        ……今、ちょっと真面目な話してたんだけど
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_agra_date_guru_ka_taal_016
        # photo: gt_album_a110 # photo_caption: 洗車係の、助手の助手
        ふふっ、洗車係の、助手の助手？　ハルバンスさん、絶対に口出ししてくるよ。ホースの持ち方から
    }
-
# speaker: heroine
# emotion: smile
# voice: gt_agra_date_guru_ka_taal_017
隣に座ってるなら、なおさらだね。伝言じゃなくて、自分の口で
-> END
