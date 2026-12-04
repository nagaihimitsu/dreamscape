INCLUDE modules.ink
-> DONE

// アーグラ城の場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark agra_agra_fort
name: アーグラ城
description: 赤い城壁の奥に、遠くタージを望む八角形の塔。ツアーの一行から、一人だけ動かない老人がいる。
image_asset: gt_img_agra_agra_fort
battle: gt_agra_main_agra_fort_battle
observation: false
clues:
:::

::: episode gt_agra_main_agra_fort
kind: episode
landmark: agra_agra_fort
battle: gt_agra_main_agra_fort_battle
title: 大佐の座り込み
description: アーグラ城の塔で、座り込む退役大佐の国際監視団に任命される。
clear_title: 最前列の解説係
clear_description: 座り込みの本当の理由は、言えない車酔い。大佐は見栄を守ったまま、最前列で窓の外の解説を引き受けた。
:::

// 観光案内。
=== gt_agra_agra_fort_guide ===
# scene: guide
# background: gt_bg_agra_agra_fort
# speaker: narrator
アーグラ城の赤い城壁は、デリーの赤い城より、さらに分厚く見えた。入口の門へ続く坂道の両側に、高い壁がそびえている。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_agra_fort_guide_001
# photo: gt_album_a020 # photo_caption: 兄弟みたいな赤い城壁
デリーのお城と、色がそっくり。……兄弟みたいだね
# speaker: narrator
# term: gt_term_monkey
城壁の上を、猿が一列になって歩いていた。一匹が、観光客の持つ水のボトルをじっと見ている。
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_agra_agra_fort_guide_002
# photo: gt_album_a021 # photo_caption: ボトルを狙う猿
あの子、狙ってる。ボトル、しまっておこう。……目、合わせないようにしよう
# speaker: narrator
# photo: gt_album_a022 # photo_caption: 赤い宮殿と白い宮殿
門の中は、赤い石の宮殿と白い大理石の宮殿が、隣り合って並んでいた。
# speaker: narrator
旗を掲げた添乗員のあとを、ツアーの一行が列になって進んでいく。
# speaker: heroine
# voice: gt_agra_agra_fort_guide_003
赤い建物と、白い建物。同じお城の中で、こんなに雰囲気が違うんだ
# speaker: narrator
# photo: gt_album_a023 # photo_caption: テラスから見える小さなタージ
白い建物のテラスに出ると、川の向こうに、小さく白いドームが見えた。
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_agra_agra_fort_guide_004
あれ、タージ・マハルだ。こんなに遠くから、ちゃんと見えるんだね
# speaker: narrator
川に面した八角形の塔の欄干から、ツアーの人々が順番にタージを眺めている。誰かが言った。
# speaker: gt_agra_fort_tourist
# voice: gt_agra_agra_fort_guide_agra_fort_tourist_001
ここは、ある皇帝が、最後の年月を過ごした場所なんだって
# speaker: heroine
# emotion: neutral
# voice: gt_agra_agra_fort_guide_005
# photo: gt_album_a024 # photo_caption: 八角形の塔、皇帝の最後の年月
最後の年月を、遠くのタージを見ながら……。どんな気持ちだったんだろう
# speaker: narrator
# leave: gt_agra_fort_tourist
ツアーの一行が出口へ流れ始める。ただ一人、鳥打ち帽の老人が、塔の床にどっかと腰を下ろした。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_agra_fort_guide_006
……あの人、動かないね
-> END

::: battle gt_agra_main_agra_fort_battle
title: 大佐の座り込み
description: アーグラ城の八角形の塔で、ツアーを拒んで座り込む退役大佐の「国際監視団」に任命される。
landmark: agra_agra_fort
enemy_name: ドゥッガル大佐
enemy_title: 塔から動かない元陸軍大佐
enemy_description: 退役した陸軍大佐。命令される側を四十年やってきた、と言う。抗議の理由は立派に語るが、本当の理由だけは口にしない。
quiz: gt_agra_main_agra_fort_quiz
background: gt_bg_agra_agra_fort
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_agra_main_agra_fort_battle ===
# scene: battle
# background: gt_bg_agra_agra_fort
# speaker: narrator
出口へ流れていくツアーの一行の先頭で、添乗員が旗を振っている。
# speaker: narrator
鳥打ち帽の老人は、塔の床にあぐらをかいたまま、まだ動かなかった。
# speaker: gt_agra_fort_old_man
# unnamed
# voice: gt_agra_main_agra_fort_battle_duggal_001
断る
# speaker: narrator
# photo: gt_album_a025 # photo_caption: 座り込みの大佐と、頭を下げる添乗員 # photo_with: gt_agra_fort_old_man gt_riya
添乗員の若い女性が、携帯を二台握ったまま頭を下げる。胸の名札にはリヤとある。
# speaker: gt_riya
# cutin: name
# voice: gt_agra_main_agra_fort_battle_riya_001
大佐、バスが出ます。ジャイプールまで五時間なんです
# speaker: narrator
バス、と聞いたとたん、老人は駐車場の方から顔をそむけた。
# speaker: gt_agra_fort_old_man
# unnamed
# term: gt_term_shah_jahan
# term: gt_term_dharna
# voice: gt_agra_main_agra_fort_battle_duggal_022
タージを建てたシャー・ジャハーンは、この塔に八年座っていた
# speaker: gt_agra_fort_old_man # unnamed
# voice: gt_agra_main_agra_fort_battle_duggal_023
わしは八十分でいい。これは座り込みだ。平和的な抗議である
# speaker: narrator
老人の視線が、近くにいた{heroine_name}たちを捉えた。背筋がさらに伸びる。
# speaker: gt_agra_fort_old_man
# unnamed
# voice: gt_agra_main_agra_fort_battle_duggal_003
ちょうどいい。君たちを国際監視団に任命する。この抗議が平和的であることを見届けたまえ
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_main_agra_fort_001
こ、国際……？　わたしたち、ただの観光客です
# speaker: enemy
# cutin: name
# voice: gt_agra_main_agra_fort_battle_duggal_004
ドゥッガル。退役した陸軍大佐だ。観光客でも、目は二つある。十分だ
# speaker: narrator
# photo: gt_album_a026 # photo_caption: 国際監視団に任命される # photo_with: gt_agra_fort_old_man gt_riya
リヤが、すがるような目でこちらを見た。{heroine_name}は、おそるおそる大佐の隣にしゃがむ。
# speaker: heroine
# voice: gt_agra_main_agra_fort_002
あの、大佐。何に抗議されてるんですか？
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_005
閉じ込める者すべてにだ。この塔の主を閉じ込めたのが誰だったか、知っているかね

::: quiz gt_agra_fort_who_confined
difficulty: easy
question: 大佐は、シャー・ジャハーンをアーグラ城に閉じ込めたのは誰かと尋ねます。それは誰でしたか？
answer: 1857年の反乱のあとの、イギリス軍。
answer: デリーに侵攻したペルシアの王。
answer: 王位を手にした、実の息子のアウラングゼーブ。
correct: 3
hint: 皇帝が病に倒れると、息子たちが跡目を争った。勝った者が、父をこの城に置いた。
right: 帝位を得た息子アウラングゼーブが、父シャー・ジャハーンをアーグラ城に幽閉しました。シャー・ジャハーンは1666年に亡くなるまで、ここで暮らしました。
wrong: 閉じ込めたのは英国でもペルシアの王でもなく、実の息子アウラングゼーブでした。帝位を争って勝った息子が、父をアーグラ城に置いたのです。
:::

# background: gt_bg_agra_agra_fort
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_006
    そう、実の息子だ。……そして今、わしを閉じ込めようとしているのは、旅行会社のバスだ
- else:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_007
    # term: gt_term_aurangzeb
    実の息子、アウラングゼーブだよ。……そして今、わしを閉じ込めようとしているのは、旅行会社のバスだ
}
# speaker: narrator
# se: phone_ring
リヤの二台の携帯が、同時に鳴った。会社と、バスの運転手らしい。
# speaker: narrator
リヤは片方の電話に謝りながら、旗を振って、大佐に出口を示した。
# speaker: enemy
# reaction: enemy,anger
# voice: gt_agra_main_agra_fort_battle_duggal_008
娘さん、旗を振っていればいいと思うな。わしは命令される側を四十年やってきた
# speaker: heroine
# emotion: serious
# voice: gt_agra_main_agra_fort_003
# photo: gt_album_a027 # photo_caption: 「その言い方はひどいと思います」 # photo_with: gt_agra_fort_old_man gt_riya
大佐。……リヤさんに、その言い方はひどいと思います。リヤさんは、ほかの人たちを五時間運ばなきゃいけないんです
# speaker: narrator
大佐の眉が跳ね上がった。監視団が抗議するとは、予定になかったらしい。
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_009
……監視団の意見を記録する。リヤ君、今のは失礼した
# speaker: narrator
大佐はポケットから飴を出して、口に入れた。生姜の匂い。さっきから三つ目だ。顔色が、塔の大理石と同じくらい白い。
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_010
では、監視団に問う。閉じ込められた皇帝の世話を、最後までしたのは誰だったと思う

::: quiz gt_agra_fort_jahanara_care
difficulty: medium
question: 1666年に亡くなるまで、城でシャー・ジャハーンの世話をしたのは誰ですか？
answer: のちに彼について有名な本を書いた、宮殿の衛兵。
answer: 娘のジャハーナーラー。
answer: ムムターズ・マハルの妹。
correct: 2
hint: デリーの大通りを造ったと伝えられる、皇帝の娘。
right: シャー・ジャハーンの娘ジャハーナーラーが、1666年に父が亡くなるまで世話を続けました。デリーのチャンドニー・チョークを造ったことで知られる皇女です。
wrong: 最期まで父の世話をしたのは、娘のジャハーナーラーでした。デリーのチャンドニー・チョークを造ったことでも知られています。
:::

# background: gt_bg_agra_agra_fort
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_011
    # term: gt_term_jahanara
    娘だ。ジャハーナーラー。……娘というのは、ありがたいものだ
- else:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_012
    # term: gt_term_jahanara
    娘のジャハーナーラーだよ。……娘というのは、ありがたいものだ
}
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_013
うちの娘はな、わしとバスに乗るときだけは、必ず一番前の席を取ってくれた。理由は聞かずに
# speaker: narrator
生姜の飴。白い顔。駐車場の方を見ようとしない目。一番前の席。{heroine_name}の中で、ばらばらだったものがつながった。
# speaker: heroine
# emotion: worried
# voice: gt_agra_main_agra_fort_004
# photo: gt_album_a028 # photo_caption: 生姜の飴と、白い顔 # photo_with: gt_agra_fort_old_man
……大佐。もしかして、車、苦手ですか？
# speaker: enemy
# reaction: enemy,anger
# em_shake: 何を言うか
# voice: gt_agra_main_agra_fort_battle_duggal_014
軍人に向かって何を言うか！
# speaker: narrator
怒鳴った声は、すぐにしぼんだ。大佐は欄干の向こうのタージを見たまま、小さく言った。
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_024
……後ろの席だと、十分でだめなんだ。今日の座席表では、わしは最後列だ
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_025
言えるか、そんなこと。若い娘さんの前で、元大佐が
# speaker: narrator
リヤは電話中で、こちらの話には気づいていない。大佐は咳払いをして、声を大きくした。
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_016
それに、わしがここに残る正当な理由はほかにもある。この城には、今も軍がいるのだ

::: quiz gt_agra_fort_army_today
difficulty: medium
question: 大佐は、今も城には兵士がいると言います。彼の言うことは正しいですか？
answer: はい。城の一部はインド陸軍が使っていて、一般には公開されていない。
answer: いいえ。軍は1858年に城を離れ、二度と戻らなかった。
answer: 年に一度、祝日に兵士が中を行進するときだけ。
correct: 1
hint: 城の地図を見ると、入れない区域がある。
right: アーグラ城の一部は今もインド陸軍が使っており、その区域には一般の人は入れません。見学できるのは城の一部です。
wrong: 大佐の言うとおりです。城の一部はインド陸軍が使っていて、一般公開されていません。
:::

# background: gt_bg_agra_agra_fort
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_main_agra_fort_battle_001
    はい。城の一部は、今も陸軍の区域ですよね
    # speaker: heroine
    # voice: gt_agra_main_agra_fort_battle_002
    ……だったら大佐、城の守りは万全です。大佐が座っている必要はないと思います
- else:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_017
    城の一部は、今も陸軍が使っている。……つまり、わしがいなくても守りは万全ということか。理屈では、ぐうの音も出んな
}
# speaker: narrator
# photo: gt_album_a029 # photo_caption: リヤへの耳打ち # photo_with: gt_riya gt_agra_fort_old_man
大佐が言い返す言葉を探している間に、{heroine_name}はリヤのそばへ行き、小声で何か話した。
# speaker: narrator
リヤの顔が、ぱっと明るくなる。彼女は旗を下ろし、大佐の前に立った。
# speaker: gt_riya
# voice: gt_agra_main_agra_fort_battle_riya_003
大佐。ジャイプールまでの道中、一番前の席で、窓の外の解説をお願いできませんか
# speaker: gt_riya
# voice: gt_agra_main_agra_fort_battle_riya_004
皆さん、大佐のお話を聞きたがっています
# speaker: enemy
# voice: gt_agra_main_agra_fort_battle_duggal_018
……任務とあらば
# speaker: narrator
大佐は立ち上がり、帽子をかぶり直した。座り込みは終わった。抗議の成果として、最前列の席と、解説係の肩書きが残った。
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_019
    監視団の報告は完璧だった。君は軍でも通用する。……車酔いの件は、報告書から削除するように
- battle_score == 2:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_020
    二問正解。監視団としては合格だ。……車酔いの件は、報告書から削除するように
- else:
    # speaker: enemy
    # voice: gt_agra_main_agra_fort_battle_duggal_021
    歴史の点数はともかく、観察力は一級だった。……車酔いの件は、報告書から削除するように
}
# speaker: narrator
大佐はポケットから生姜の飴を一つ出し、{heroine_name}の手に載せた。監視団への勲章だそうだ。
# speaker: narrator
{heroine_name}は、さっそく口に入れた。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_main_agra_fort_006
# photo: gt_album_a030 # photo_caption: 勲章は、生姜の飴
勲章、ちょっと辛い……
# speaker: narrator
# photo: gt_album_a031 # photo_caption: 先頭で解説する大佐、手を合わせるリヤ # photo_show: small # photo_with: gt_agra_fort_old_man gt_riya
出口へ向かう一行の先頭で、大佐が誰より大きな声で、城の説明を始めていた。
# speaker: narrator
リヤが振り返り、こちらに小さく手を合わせた。
-> END
