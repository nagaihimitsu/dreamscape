INCLUDE modules.ink
-> DONE

// ロディ・ガーデンのデート（噛み合いの選択は2回。2回目は、フマユーン廟の回を終えたかで別の場面になる）。
// 終えていれば、スレーシュと「大学の同級生」に再会する。終えていなければ、二人を知らないまま、胸に薔薇をさした老人を見かけるだけ。
// 後の道（スレーシュたちに会わない道）の二回目の噛み合いは、ミニゲーム「一緒に言う」（# minigame: say_together）。彼女の「せーの」に声を合わせ、そろい方で話が進む。
// 最初の噛み合いの後、ドゥベイが元・放送係として、駅の運休の知らせ方を話す（手がかり gt_delhi_clue_dubey_announcement を、デートを初めて終えたときに頭の # on_done: で渡す。デリーを発つ日の駅前の推理クイズの証拠になる）。

::: destination delhi_lodhi_garden
name: ロディ・ガーデン
description: サイイド朝・ロディ朝の廟やモスクを含む近代都市の緑地。
background: gt_bg_delhi_lodhi_garden
:::

::: date gt_delhi_date_lodhi_garden
kind: normal
title: 笑う会の秘密
description: 墓の間の芝生で、元駅の案内放送係が率いる「笑う会」に入る。理由のない笑いの輪の向こうに、胸に薔薇をさした老人がいる。
clear_title: 理由のない笑い
clear_description: 墓の間の芝生で、元駅の案内放送係が率いる「笑う会」に混ざった。理由がなくても笑っていいと言われて、{heroine_name}は少し楽になったらしい。
min_romance_stage: 1
destination: delhi_lodhi_garden
reward_only_once: true
background: gt_bg_delhi_lodhi_garden
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_delhi_date_lodhi_garden_memory
title: 笑う会の秘密
description: 理由もなく笑う輪の中で、作り笑いが本物になった朝。胸の薔薇と、言えない秘密。
:::

// 【3】
=== gt_delhi_date_lodhi_garden ===
# scene: date
# title: 笑う会の秘密
# when: count delhi_stories >= 1
# hint: デリーの観光を一つ終えてから
# on_done: clue gt_delhi_clue_dubey_announcement
# background: gt_bg_delhi_lodhi_garden
# speaker: narrator
ロディ・ガーデンの芝生には、五百年以上前の墓が、まるで大きな置物のように点々と座っている。
# speaker: narrator
散歩の人、走る人、ベンチで新聞を読む人。
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_001
# photo: gt_album_d089 # photo_caption: 五百年前の墓の間をジョギング
お墓の間を、みんなジョギングしてる。日本だと、ちょっと考えられないね
# speaker: narrator
もっとも、先にいたのは墓の方だ。公園は1930年代に、墓のまわりに後から作られた。
# speaker: narrator
そのとき、芝生の真ん中で、二十人ほどの輪が、いっせいに笑い出した。
# speaker: narrator
手を叩き、空を仰ぎ、腹を抱えて。冗談を言った人は、どこにもいない。
# speaker: heroine
# emotion: surprised_big
# voice: gt_delhi_date_lodhi_garden_002
え、なに？　何がおかしかったの？　誰も、何も言ってないよね？
# speaker: narrator
# photo: gt_album_d090 # photo_caption: 理由なく笑い出す二十人の輪 # photo_with: gt_dubey
輪の中心にいた白い口ひげの老人が、二人に気づいて手招きした。張りのある、よく通る声だった。
# speaker: gt_dubey
# unnamed
# voice: gt_delhi_date_lodhi_garden_dubey_001
乗客の皆さま、ご注意ください。まもなく、新しい笑いが到着いたします
# speaker: gt_dubey
# cutin: name
# voice: gt_delhi_date_lodhi_garden_dubey_002
ドゥベイと申します。鉄道の駅で、三十年、列車の案内放送をしておりました
# speaker: gt_dubey
# term: gt_term_laughter_club
# voice: gt_delhi_date_lodhi_garden_dubey_003
ここは、笑うために集まる会。理由がなくても笑う。作り笑いを続けているうちに、本当の笑いに変わっていくんです
# speaker: narrator
会の人たちは、そう信じている。
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_004
ホー、ホー、ハ、ハ、ハ。手を叩いて。はい、次は電話の笑い。誰かから電話が来たつもりで、受話器に向かって笑うんです
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_lodhi_garden_003
理由がないのに笑うの、難しい……。顔が、ひきつってるのが自分で分かる
* [見えない電話を耳に当て、全力で笑う # option: phone_laugh]
    # profile: playful
    # memory: gt_delhi_date_lodhi_garden_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_delhi_date_lodhi_garden_004
        ちょ、ちょっと、声が大きい。みんな、こっち見てる……
        # speaker: narrator
        # photo: gt_album_d091 # photo_caption: 見えない電話に向かって笑う
        それでも、隣の老人がつられて笑い出し、輪の笑い声が一段大きくなった。彼女は、少し遅れて、小さく笑った。
    - else:
        # speaker: narrator
        # emotion: happy
        # photo: gt_album_d091 # photo_caption: 見えない電話に向かって笑う
        架空の相手は、よほど面白いことを言ったらしい。こちらが膝を叩いて笑い転げると、彼女が先に吹き出した。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_delhi_date_lodhi_garden_005
        誰と話してるの、それ。だめ、止まらない。作り笑いじゃなくなっちゃった
    }
* [輪の外で、見ているだけにする # option: watch_only]
    # profile: honest
    # memory: gt_delhi_date_lodhi_garden_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_lodhi_garden_006
        見てるだけ？　……一人でやるの、恥ずかしいって分かってるのに
        # speaker: narrator
        # photo: gt_album_d091 # photo_caption: 見えない電話に向かって笑う
        彼女は少しだけ肩を落とし、一人で輪に入った。こちらが後から加わると、何も言わずに隣を空けた。
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: gt_delhi_date_lodhi_garden_007
        あっ、見てるだけ？　ずるい。わたしだけ変な顔させる気？
        # speaker: narrator
        # emotion: happy
        # photo: gt_album_d091 # photo_caption: 見えない電話に向かって笑う
        腕をつかまれ、輪の中へ引っぱり込まれた。
        # speaker: narrator
        隣の老人が、こちらの肩を叩いて、頼まれてもいないのに笑い出す。結局、二人とも笑っていた。
    }
* [「一緒に入ろう」と手を差し出す # option: join_hand]
    # profile: bold
    # memory: gt_delhi_date_lodhi_garden_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_delhi_date_lodhi_garden_008
        あ、手は……ううん、大丈夫。並んでやろう
        # speaker: narrator
        # emotion: smile
        # photo: gt_album_d091 # photo_caption: 見えない電話に向かって笑う
        差し出した手は、見えない電話を持つ手になった。並んで笑ううち、彼女の声も、だんだん本物になっていった。
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: gt_delhi_date_lodhi_garden_009
        ……うん。一人だと恥ずかしいけど、二人なら、恥ずかしさも半分だね
        # speaker: narrator
        # emotion: happy
        # photo: gt_album_d091 # photo_caption: 見えない電話に向かって笑う
        手をつないだまま、二人で見えない電話を耳に当てた。
        # speaker: narrator
        相手のいない電話に笑ううち、彼女の笑い声が、だんだん本物になっていった。
    }
-
# speaker: narrator
笑いがひと区切りすると、ドゥベイが二人のところへ来た。
# speaker: heroine
# emotion: surprised
# voice: gt_delhi_date_lodhi_garden_027
駅の案内放送をされていたんですよね。ホームに響く、あの声ですか？　わたしたち、今度、列車でアーグラへ行くんです
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_012
さようでございます。では、元・放送係より、お知らせいたします
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_013
運休・遅れのご案内は、駅の構内放送と、駅の掲示板にて行っております
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_014
駅の外でお客様をお呼び止めし、運休とお伝えする者は――わたしの知るかぎり、駅の者ではございません
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_015
ご不明の点は、駅の中の窓口か、お電話の139番にてお確かめください。……以上、お知らせでした
# speaker: narrator
彼女が、こちらに小声で言う。
# speaker: heroine
# emotion: smile
# voice: gt_delhi_date_lodhi_garden_028
# photo: gt_album_d092 # photo_caption: 元・放送係のお知らせ # photo_with: gt_dubey
放送で言われると、忘れられなさそう
{ cond("done gt_delhi_main_humayun_tomb_battle"):
    -> suresh_again
- else:
    -> rose_stranger
}

= suresh_again
# speaker: narrator
# leave: gt_dubey
輪の向こう側で、誰よりも大きな声で笑っている老人がいた。胸ポケットに、赤い薔薇。隣には、淡い色のサリーの女性。
目が合った。老人の笑いが、途中で止まった。フマユーン廟で、姪とその同級生を問い詰めていた、あの元調査官だった。
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_delhi_date_lodhi_garden_010
スレーシュさん！
# speaker: gt_dubey
# leave: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_005
はい、次はあいさつの笑い。全員と握手して、言葉のかわりに笑いましょう
# speaker: narrator
逃げ場はなかった。スレーシュは彼女の手を握り、律儀に笑いながら、早口でささやいた。
# speaker: gt_suresh
# voice: gt_delhi_date_lodhi_garden_suresh_001
# photo: gt_album_d093 # photo_caption: 握手しながら「誰にも会わなかった。ハ、ハ」 # photo_with: gt_suresh gt_dubey
ハ、ハ、ハ。……今日も、誰も、誰にも会わなかった。ハ、ハ
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_011
ハ、ハ……はい。ハ
# speaker: narrator
フマユーン廟で、全員で口裏を合わせた、あの一言だった。
# speaker: narrator
# photo: gt_album_d094 # photo_caption: 集合写真の端、新聞で顔を隠す人 # photo_with: gt_dubey gt_suresh gt_meena
会の最後に、ドゥベイが集合写真を撮った。
# speaker: narrator
新入りにも送るからと、二人の番号を聞いていく。
# speaker: narrator
スレーシュは写真の端で、新聞で顔を隠していた。
# together: gt_suresh gt_meena
それから、観念したように、女性を連れてやってきた。
# speaker: gt_suresh
# voice: gt_delhi_date_lodhi_garden_suresh_002
ミーナだ。大学の同級生。……週に二回、ここで笑っている。健康のためだ。あくまで健康の
# speaker: gt_meena
# cutin: name
# voice: gt_delhi_date_lodhi_garden_meena_001
この人、四十年前の教室では一度も笑わなかったのよ。あなたたち、すごいものを見たわね
# speaker: gt_suresh
# voice: gt_delhi_date_lodhi_garden_suresh_003
家族に知れたら、夕飯の前に親戚中に知れる。この年で何をしている、と笑われる
# speaker: narrator
# emotion: surprised
彼女が、ほんの一瞬、目を見開いた。廟の庭で、姪のメヘルも、ほとんど同じことを言っていた。
# speaker: heroine
# emotion: serious
# voice: gt_delhi_date_lodhi_garden_012
メヘルさんなら、笑わないと思います
# speaker: gt_suresh
# voice: gt_delhi_date_lodhi_garden_suresh_004
どうして、そう言い切れる
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_013
理由は、言えません。わたしが言っていいことじゃないので。……でも、たぶん、笑いません
# speaker: narrator
スレーシュは長いこと彼女の顔を見ていた。三十五年、話の合わない申告を見抜いてきた目だった。
* [「自分たちは、今日も誰にも会っていません」 # option: keep_secret]
    # profile: attentive
    # set: gt_delhi_suresh_kept_secret
    { romance_result == "negative":
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_005
        よろしい。申告に誤りなし
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_lodhi_garden_014
        ……それで、いいのかな
        # speaker: narrator
        # leave: gt_suresh
        # leave: gt_meena
        彼女の小さな声は、東の門へ歩いていく二人には届かなかった。
    - else:
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_006
        よろしい。申告に誤りなし
        # speaker: narrator
        # leave: gt_suresh
        # leave: gt_meena
        スレーシュは胸の薔薇を指で直し、ミーナと並んで東の門へ歩いていった。笑う会の後なのに、背中が少し誇らしげだった。
    }
    # speaker: narrator
    人がいなくなった芝生を、二人で歩いた。大きなドームの墓の階段に腰を下ろすと、日陰の石は、まだ少しひんやりしていた。
* [「笑う会の写真、メヘルさんに送ってみたら」 # option: suggest_tell]
    # profile: bold
    # set: gt_delhi_suresh_encouraged
    { romance_result == "negative":
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_007
        君に申告の指導を受ける覚えはない
        # speaker: gt_meena
        # voice: gt_delhi_date_lodhi_garden_meena_002
        まあまあ。……いい考えだと、わたしは思うけれど
    - else:
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_008
        わしが？　自分から？　……それは、自主申告というやつだな
        # speaker: gt_meena
        # voice: gt_delhi_date_lodhi_garden_meena_003
        いい考えね。四十年ぶりに会えたのに、隠れてばかりなのは、もう十分
    }
    # speaker: narrator
    スレーシュは携帯を取り出し、さっきの集合写真を開いたまま、しばらく固まっていた。送ったかどうかは、分からない。
    # speaker: gt_suresh
    # voice: gt_delhi_date_lodhi_garden_suresh_009
    結果は、笑う会の連絡で知らせる
    # speaker: narrator
    # leave: gt_suresh
    # leave: gt_meena
    それだけ言って、帰っていった。
    # speaker: narrator
    人がいなくなった芝生を、二人で歩いた。大きなドームの墓の階段に腰を下ろすと、日陰の石は、まだ少しひんやりしていた。
* [「ミーナさんは、どう思いますか」と聞く # option: ask_meena]
    # profile: honest
    # set: gt_delhi_suresh_kept_secret
    { romance_result == "negative":
        # speaker: gt_meena
        # voice: gt_delhi_date_lodhi_garden_meena_004
        わたしに決めさせないで。それは、この人の申告だもの
        # speaker: narrator
        スレーシュは返事のかわりに、咳払いを一つした。
        # speaker: narrator
        # leave: gt_meena
        # leave: gt_suresh
        人がいなくなった芝生を、二人で歩いた。大きなドームの墓の階段に腰を下ろすと、日陰の石は、まだ少しひんやりしていた。
    - else:
        # speaker: gt_meena
        # voice: gt_delhi_date_lodhi_garden_meena_005
        この人が決めることよ。でも、決めるまでは、一緒に笑っててあげる
        # speaker: narrator
        スレーシュは返事のかわりに、小さく一回だけ笑った。
        # speaker: gt_suresh
        # voice: gt_delhi_date_lodhi_garden_suresh_010
        ……ハ
        # speaker: narrator
        たぶん、本物の方だった。
        # speaker: narrator
        # leave: gt_suresh
        # leave: gt_meena
        人がいなくなった芝生を、二人で歩いた。大きなドームの墓の階段に腰を下ろすと、日陰の石は、まだ少しひんやりしていた。
    }
- -> two_of_us

= rose_stranger
# speaker: narrator
# leave: gt_dubey
輪の向こう側で、誰よりも大きな声で笑っている老人がいた。胸ポケットに、赤い薔薇。隣には、淡い色のサリーの女性。
# speaker: narrator
会が終わると、老人とサリーの女性は、人目を避けるように別々の門から出ていった。
# speaker: heroine
# reaction: heroine,teasing,heart
# voice: gt_delhi_date_lodhi_garden_015
# photo: gt_album_d095 # photo_caption: 胸に薔薇の老人と、別々の門
見た？　あのおじいさん、胸に薔薇さしてた。デートかな。別々に帰るところまで、本気だね
# speaker: narrator
ドゥベイが、二人の前に立った。会の最後に、新入りには、いつも一つ頼むことがあるという。
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_016
わたしの決まり文句を、大きな声で。『乗客の皆さま、ご注意ください』
# speaker: gt_dubey
# local_word: gt_delhi_word_yatrigan
# local_word: gt_delhi_word_kripya
# voice: gt_delhi_date_lodhi_garden_dubey_017
ヒンディー語でね。ヤートリーガン、クリプヤー、ディヤーン、デーン
# speaker: heroine
# local_word: gt_delhi_word_dhyan
# voice: gt_delhi_date_lodhi_garden_016
や、ヤートリーガン、クリプヤー、ディヤーン、デーン
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_007
小さい。駅は広いんです。一番奥のホームまで届かせて
// 二回目の噛み合いの代わりに、ミニゲーム「一緒に言う」（2026-11-16。前は「一緒に言おう」を選んだときだけ遊んだ）。
// 彼女の「せー」「の」の次の拍で、主人公が「言う」を押す。大きさではなく、出だしのタイミングを合わせる（2026-11-13 ユーザー判断）。
// ゲームの結果と同じ ID の選択肢をゲームが選ぶ（噛み合いはここで1回）。結果の後は、ドゥベイの「合格」へ合流する。
# speaker: narrator
# photo: gt_album_d096 # photo_caption: 「ヤートリーガン、クリプヤー……」せーので言う # photo_with: gt_dubey
彼女が、こちらの袖を引いた。一緒に、と口の形だけで言う。こちらがうなずくと、彼女も小さくうなずき返した。
{ romance_result == "negative":
    # speaker: heroine
    # emotion: worried
    # voice: gt_delhi_lodhi_garden_say_together_001
    うん。じゃあ、『せーの』で。……わたしの声が小さくても、笑わないでね
- else:
    # speaker: heroine
    # emotion: happy
    # voice: gt_delhi_lodhi_garden_say_together_002
    うん、二人なら届きそう。わたしが『せーの』って言うから、その次ね
}
# speaker: narrator
# minigame: say_together auto together art.lawn gt_img_delhi_lodhi_lawn
彼女は小さく息を吸って、こちらを見た。
* [声を合わせた：「の」の次の拍で、二人の声がそろった # option: together]
    # profile: playful
    { romance_result == "negative":
        # speaker: narrator
        出だしは、ぴったり重なった。二人の声は、芝生の向こうの墓まで届いた。ただ、届いたのはほとんどこちらの声だった。
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_delhi_date_lodhi_garden_017
        ……今の、九割くらい、そっちの声だったよ
    - else:
        # speaker: narrator
        出だしが、ぴたりと重なった。二人の声が、芝生の向こうの墓まで届いた。
        # speaker: narrator
        散歩の人が振り返り、ジョギングの若者が、走りながら笑った。
        # speaker: heroine
        # reaction: heroine,happy,music
        # voice: gt_delhi_lodhi_garden_say_together_003
        そろった！　今の、ぴったりだったよね
    }
* [声を合わせた：合図より先に、こちらが言った # option: early]
    # profile: provocative
    # speaker: narrator
    こちらの声だけが、先に飛び出した。一人分の声が芝生を渡っていき、少し遅れて、彼女の声が追いかけてきた。
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_delhi_lodhi_garden_say_together_004
        えっ、もう？　……わたし、置いていかれちゃった
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: gt_delhi_lodhi_garden_say_together_005
        早いよ！　『その次』って言ったのに。ふふ、一人で全部言っちゃうんだもん
    }
    # speaker: gt_dubey
    # voice: gt_delhi_date_lodhi_garden_dubey_008
    ただいまの列車は、定刻より早く発車いたしました。お乗り遅れのお客様が、お一人
* [声を合わせた：彼女が先に言い、こちらは後から続いた # option: late]
    # profile: honest
    # speaker: narrator
    「の」の次の一拍で、彼女の声だけが先に出た。こちらの声は、その後から追いかけた。
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: gt_delhi_lodhi_garden_say_together_006
        今の、わたしの声だけ先に出てた。……恥ずかしい
    - else:
        # speaker: heroine
        # emotion: surprised_big
        # voice: gt_delhi_lodhi_garden_say_together_007
        遅いよ！　一瞬、わたし一人で叫んでた
        # speaker: narrator
        # emotion: happy
        そう言いながら、彼女は笑っていた。
    }
    # speaker: gt_dubey
    # voice: gt_delhi_date_lodhi_garden_dubey_009
    後続の列車は、少々遅れての到着となりました
* [声を合わせた：こちらは言わず、彼女が一人で言った # option: silent]
    # profile: attentive
    # speaker: narrator
    「の」の次の一拍で、彼女の声だけが芝生に響いた。こちらの口は、開いたまま動かなかった。
    { romance_result == "negative":
        # speaker: narrator
        最後の「デーン」は、ほとんど聞こえなかった。彼女は、ゆっくりこちらを向いた。
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_lodhi_garden_say_together_008
        ……一緒にって、言ったよね
    - else:
        # speaker: narrator
        彼女は最後まで言い切ってから、ゆっくりこちらを向いた。
        # speaker: heroine
        # emotion: teasing
        # voice: gt_delhi_lodhi_garden_say_together_009
        もしかして、わざと黙ってた？
        # speaker: heroine
        # reaction: heroine,happy,music
        # voice: gt_delhi_lodhi_garden_say_together_010
        もう。……でも、言えちゃった。一人で、最後まで
    }
    # speaker: gt_dubey
    # voice: gt_delhi_date_lodhi_garden_dubey_010
    お知らせいたします。列車が一本、運休となりました
-
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_018
合格。退職してから、毎日、誰にも話しかけることがなくなりましてね
# speaker: gt_dubey
# voice: gt_delhi_date_lodhi_garden_dubey_019
それで、この会を始めたんです。声には、行き先が要る
# speaker: narrator
# leave: gt_dubey
人がいなくなった芝生を、二人で歩いた。大きなドームの墓の階段に腰を下ろすと、日陰の石は、まだ少しひんやりしていた。
-> two_of_us

= two_of_us
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_023
ねえ、さっきの、もう一回やってみる。理由のない笑い
# speaker: narrator
# emotion: serious
彼女は真顔で言った。
# speaker: heroine
# emotion: serious
# voice: gt_delhi_date_lodhi_garden_024
# photo: gt_album_d097 # photo_caption: ドームの墓の階段で、真顔の「ハ、ハ、ハ」
ハ、ハ、ハ
# speaker: narrator
# emotion: happy
三回目で、自分で吹き出した。
# speaker: heroine
# emotion: happy
# voice: gt_delhi_date_lodhi_garden_025
だめだ、一人だと、ただの変な人だね。理由のない笑いって、誰かと一緒じゃないと、できないのかも
# speaker: heroine
# emotion: smile
# voice: gt_delhi_date_lodhi_garden_029
理由がなくても笑っていいって言われると、ちょっと楽になるね
# speaker: heroine
# voice: gt_delhi_date_lodhi_garden_030
わたし、いつも、笑っていい理由を探してから笑ってた気がする
-> END
