INCLUDE modules.ink
-> DONE

// タージ・マハルの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）と都市フィナーレは、このファイルの最後の knot。

::: landmark agra_taj_mahal
name: タージ・マハル
description: 白い墓廟へ続く水路の途中に、記念写真の列ができる大理石のベンチがある。
image_asset: gt_img_agra_taj_mahal
battle: gt_agra_main_taj_mahal_battle
observation: false
clues: gt_agra_clue_tavernier_tomb gt_agra_clue_moonlight_garden_dig gt_agra_clue_twenty_thousand gt_agra_clue_garden_marble
:::

::: clue gt_agra_clue_tavernier_tomb
landmark: agra_taj_mahal
kind: document
title: いちばん古い記録・タヴェルニエ
description: 1665年にアーグラを訪れたフランスの宝石商タヴェルニエは、旅行記にこう書いた。「シャー・ジャハーンは川の向こう岸に自分の墓を建て始めたが、息子たちとの戦いで計画は途切れ、今のアウラングゼーブ帝は完成させる気がない」。黒い墓の話は、この一文が出どころとされる。ただ、この記録には「黒い」という言葉がない。
:::

::: clue gt_agra_clue_moonlight_garden_dig
landmark: agra_taj_mahal
kind: document
title: この岸の土・メヘターブ・バーグの調査
description: タージの対岸のメヘターブ・バーグ（月光の庭）を、インド考古調査局と米国スミソニアンが七年かけて調べた。出てきたのは墓の土台ではなく、一段高い八角形の池を持つ庭だった。調査は、タージとその水に映る姿を眺めるための庭だった可能性が高いとし、黒大理石の墓の予定地という俗説を退けた。
:::

::: clue gt_agra_clue_twenty_thousand
landmark: agra_taj_mahal
kind: document
title: 同じ旅行記・二万人と二十二年
description: タヴェルニエは妃の墓について、工事の始まりと完成を自分の目で見たと書き、二十二年のあいだ二万人が休みなく働いたと記した。アンワルの語る「二万の職人」と同じ数だ。ただし、その手のその後については何も書いていない。
:::

::: clue gt_agra_clue_garden_marble
landmark: agra_taj_mahal
kind: document
title: 同じ旅行記・庭の小道の大理石
description: タヴェルニエによれば、タージの庭では、ヨーロッパなら砂利を敷くところに白と黒の大理石が敷かれていた。黒い石は、白い墓の庭にも最初から使われていた。
:::

::: episode gt_agra_main_taj_mahal
kind: episode
landmark: agra_taj_mahal
battle: gt_agra_main_taj_mahal_battle
title: ベンチの番
description: タージ・マハルの名物ベンチで、求婚の場所取りを頼まれる。
clear_title: 指輪は、また今度
clear_description: 恋人が嫌だったのはタージではなく、一度も聞かれなかったこと。指輪は出てこなかった。名物のベンチに座ったのは、ふりの恋人の二人だけ。
:::

// 観光案内。
=== gt_agra_taj_mahal_guide ===
# scene: guide
# background: gt_bg_agra_taj_mahal
# speaker: narrator
# term: gt_term_taj_electric_bus
# photo: gt_album_a007 # photo_caption: 手荷物検査の列でお菓子を食べる家族
タージ・マハルの手前で、車は入れない。
# speaker: narrator
二人は電動の小さなバスに乗り換え、手荷物検査の列に並んだ。
# speaker: narrator
前の家族が、持ち込めないお菓子を慌てて食べている。
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_taj_mahal_guide_001
ここで全部食べちゃうんだ。わたしも見習って、心の準備を全部しておこう
# speaker: narrator
赤い砂岩の大きな門をくぐる。暗いアーチの向こうに、白いものが四角く切り取られて見えた。
# speaker: narrator
# photo: gt_album_a008 # photo_caption: 門のアーチからはみ出していく白 # photo_show: large
# term: gt_term_makrana_marble
一歩進むごとに、白がアーチからはみ出していく。最後の一歩で、全体が現れた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# pause: 700
# voice: gt_agra_taj_mahal_guide_002
……あ
# speaker: narrator
# emotion: surprised
# photo: gt_album_a009 # photo_caption: 「……あ」と立ち尽くす
{heroine_name}は足を止めたまま、しばらく何も言わなかった。
# speaker: heroine
# emotion: neutral
# voice: gt_agra_taj_mahal_guide_003
写真と、同じ形なのに。全然、同じじゃない。……大きいのに、浮いてるみたい
# speaker: narrator
# photo: gt_album_a010 # photo_caption: 水路に揺れる逆さのタージ
まっすぐな水路が、建物まで続いている。水面に、もう一つのタージが逆さに揺れていた。
# speaker: narrator
# term: gt_term_diana_bench
水路の途中に、白い大理石のベンチ。その前に、記念写真の列が長く伸びている。
# speaker: heroine
# reaction: heroine,smile,question
# voice: gt_agra_taj_mahal_guide_004
# photo: gt_album_a011 # photo_caption: 二人組ばかりのベンチの列
あのベンチ、写真でよく見るやつだ。みんな、あそこで撮るんだね。……並んでる人、ほとんど二人組
# speaker: narrator
列の脇で、胸ポケットを何度も押さえている青年が、きょろきょろと誰かを探していた。
# speaker: heroine
# voice: gt_agra_taj_mahal_guide_005
# photo: gt_album_a012 # photo_caption: 建物より緊張している青年 # photo_with: gt_nikhil
なんだか、あの人の方が、建物より緊張してるみたい
-> END

::: battle gt_agra_main_taj_mahal_battle
title: ベンチの番
description: タージ・マハルの名物ベンチで、求婚の段取りのために「恋人のふり」で場所を取らされる。
landmark: agra_taj_mahal
enemy_name: ニキル
enemy_title: 三十枚のスライドで求婚する銀行員
enemy_description: ラクナウの銀行員。三か月前から決めていた求婚の手順を、三十枚のスライドにした。母親には見せたが、恋人本人には一枚も見せていない。
quiz: gt_agra_main_taj_mahal_quiz
background: gt_bg_agra_taj_mahal
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_agra_main_taj_mahal_battle ===
# scene: battle
# background: gt_bg_agra_taj_mahal
# speaker: narrator
# leave: enemy
# term: gt_term_diana_bench
二人は、白い大理石のベンチの前の、記念写真の列に並んでみた。前には、二十人ほど。
# speaker: narrator
さっきの青年が、{heroine_name}の前に飛び出してきた。額に汗。胸ポケットを、何度も手で押さえている。
# speaker: gt_nikhil
# unnamed
# voice: gt_agra_main_taj_mahal_battle_nikhil_001
# photo: gt_album_a013 # photo_caption: 「ベンチを十分だけ確保してください！」 # photo_with: gt_nikhil
お願いがあります！　あのベンチを、十分だけ確保してください！
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_agra_main_taj_mahal_001
か、確保？
# speaker: enemy
# cutin: name
# voice: gt_agra_main_taj_mahal_battle_nikhil_013
ニキルです。ラクナウで銀行員をしています
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_014
恋人のタンヴィが、今トイレの列に並んでいて
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_015
戻ってきたら、あのベンチで指輪を出すんです。三か月前から決めてたんです
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_003
列に並んで、写真も撮ってくれるはずだった友達が、来られなくなって。今から僕が並んだら、その間に彼女が戻ってきてしまう
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_004
お二人で、恋人同士みたいに、ベンチでゆっくり写真を撮っていてくれませんか。彼女が戻ったら、代わってください
# speaker: heroine
# reaction: heroine,shy,blush
# voice: gt_agra_main_taj_mahal_002
わたしたちが、あそこに？　二人で？　……ゆっくり？
# speaker: narrator
# photo: gt_album_a014 # photo_caption: 三十枚のスライド、七枚目に赤い丸 # photo_with: gt_nikhil
ニキルは携帯を見せた。プロポーズの手順が三十枚のスライドになっている。七枚目に、ベンチの写真と赤い丸。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_main_taj_mahal_003
スライドまで……。わ、分かりました。ゆっくり、ですね
# speaker: narrator
# photo: gt_album_a015 # photo_caption: 世界一ロマンチックなベンチで、髪を三回 # photo_show: small
列の順番が来て、二人はベンチに並んで座った。後ろの視線が痛い。{heroine_name}は、意味もなく三回、髪を直した。
# speaker: narrator
# together: enemy gt_tanvi
# photo: gt_album_a016 # photo_caption: すべてを理解した顔のタンヴィ # photo_with: gt_nikhil gt_tanvi
予定より早く、緑のクルタの女性が戻ってきた。タンヴィだ。
# speaker: narrator
ベンチの二人と、汗だくの恋人と、彼の胸ポケットを順に見て、彼女はすべてを理解した顔になった。
# speaker: narrator
ニキルが、練習どおりの台詞を始める。皇帝が亡き妃のために建てた、この白い墓の話からだ。
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_005
# term: gt_term_shah_jahan
シャー・ジャハーンは、ムムターズをそれほど愛して……
# speaker: narrator
タンヴィが静かに遮った。
# speaker: gt_tanvi
# cutin: name
# voice: gt_agra_main_taj_mahal_battle_tanvi_001
# term: gt_term_mumtaz_mahal
ねえ、ニキル。ムムターズがどこで、どうやって亡くなったか、知ってる？

::: quiz gt_agra_taj_mumtaz_last_journey
difficulty: easy
question: タンヴィはニキルに、ムムターズ・マハルがどこで、どのように亡くなったかを尋ねます。答えは何ですか？
answer: 年老いてから、アーグラの宮殿で安らかに。
answer: シャー・ジャハーンの軍に同行していたデカン地方のブルハーンプルで、出産の際に。
answer: ヤムナー川の近くで、狩りの事故によって。
correct: 2
hint: ムムターズは何度も身ごもりながら、夫の遠征の旅に同行していた。
right: ムムターズ・マハルは1631年、デカン地方のブルハーンプルで、出産の際に亡くなりました。度重なる妊娠の中でも、シャー・ジャハーンの遠征に同行していたのです。
wrong: 亡くなったのは1631年、遠征先のブルハーンプルで、出産の最中でした。何人目の子だったかは資料によって十三人目とも十四人目ともされます。
:::

# background: gt_bg_agra_taj_mahal
{ quiz_correct:
    # speaker: narrator
    タンヴィはうなずいた。
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_002
    そう。戦の旅の途中で、出産で。何人目の子かは、資料でも十三とか十四とか揺れるの。それくらい、何度も
- else:
    # speaker: narrator
    タンヴィは首を振った。
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_003
    ブルハーンプル。夫の遠征についていって、出産の途中で。何人目の子かは、資料でも十三とか十四とか揺れるの
}
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_agra_main_taj_mahal_battle_nikhil_006
で、でも、それだけ愛してたから、こんな建物を、すぐに……
# speaker: narrator
タンヴィは、白いドームを見上げた。声を荒らげはしなかった。ずっと前から、言う順番を決めていたように。
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_004
すぐ、じゃないよ。最初のお墓、どこだったと思う？
# speaker: narrator
ベンチの上で、{heroine_name}は身動きできなかった。立てば、ニキルの計画が終わる。座っていれば、二人の喧嘩の特等席。

::: quiz gt_agra_taj_first_grave
difficulty: medium
question: 「彼はすぐに、彼女のためにこれを建てたんだ」とニキルは言います。ムムターズ・マハルが最初に埋葬されたのはどこですか？
answer: ブルハーンプルの塀に囲まれた庭園に、数か月のあいだ。その後、遺体はアーグラへ運ばれた。
answer: 亡くなったその日に、タージ・マハルの大ドームの真下へ。
answer: ペルシアにある、彼女の一族の故郷の町。
correct: 1
hint: 亡くなった土地とアーグラは、何百キロも離れていた。
right: 遺体はまずブルハーンプルのザイナーバードという庭園に仮に葬られ、1631年12月に掘り出されてアーグラへ運ばれました。今の姿の墓廟は、その後に造られていきます。
wrong: 最初の墓はブルハーンプルの塀に囲まれた庭園でした。数か月後に遺体がアーグラへ運ばれ、それから墓廟の造営が進みました。
:::

# background: gt_bg_agra_taj_mahal
{ quiz_correct:
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_005
    そう。遠くの庭に仮に埋めて、何か月もたってから、ここへ運ばれたの
- else:
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_006
    ブルハーンプルの庭に、仮に埋められたの。ここへ運ばれたのは、何か月もあと
}
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_007
# term: gt_term_burhanpur
タンヴィ……君は、タージが嫌いなの？
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_007
好きよ。建物としては、世界で一番。でも、ここで求婚されるのは、また別の話
# speaker: heroine
# emotion: serious
# voice: gt_agra_main_taj_mahal_004
……わたしも、ちょっと分かります。きれいだからこそ、自分の話と重ねたくないこともあるのかなって
# speaker: narrator
# emotion: surprised
# reaction: enemy,gloom
言ってから、{heroine_name}ははっとした。ニキルの顔が、さらに一段沈んだ。
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_agra_main_taj_mahal_005
ご、ごめんなさい。ニキルさんの三か月を、否定したいわけじゃなくて……
# speaker: narrator
タンヴィは、廟の左右に一つずつ建つ、そっくりな赤い建物を指さした。
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_008
あっちはモスク。じゃあ、反対側のそっくりな方は、何のために建てたと思う？

::: quiz gt_agra_taj_balancing_twin
difficulty: medium
question: タンヴィは、モスクにそっくりな東側の建物を指さします。それは何のために建てられましたか？
answer: 一つでは群衆に小さすぎたので、二つ目のモスクとして。
answer: 皇帝の衛兵とその馬の住まいとして。
answer: 全体の設計の釣り合いを取るための、モスクの写しとして。
correct: 3
hint: 西のモスクと東の建物は、鏡に映したようにそっくり。左右がそろうと、何が生まれる？
right: 東の建物は、西のモスクとの釣り合いを取るためだけに、その写しとして造られました。もとはムムターズの命日に集う客を泊める場所でもありました。
wrong: 東の建物はモスクの写しで、全体の左右の釣り合いを取るために造られました。前の池も、機能を持たない鏡像だと説明されています。
:::

# background: gt_bg_agra_taj_mahal
{ quiz_correct:
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_009
    そう。釣り合いのため。片方があるから、もう片方が要る。きれいだけど、それだけの役目
- else:
    # speaker: gt_tanvi
    # voice: gt_agra_main_taj_mahal_battle_tanvi_010
    釣り合いのためよ。モスクの写し。きれいだけど、片方のためだけにある
}
# speaker: narrator
# term: gt_term_jawab
タンヴィはニキルに向き直った。
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_011
わたし、誰かの設計図の釣り合いのために置かれる方には、なりたくないの
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_008
設計図なんて、僕は……
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_012
スライド三十枚。わたしは一枚も見てない。あなたのお母さんは見たのに
# speaker: narrator
# pause: 800
沈黙。{heroine_name}は、ずっと引っかかっていたことを、やっと言葉にした。
# speaker: heroine
# voice: gt_agra_main_taj_mahal_006
# photo: gt_album_a017 # photo_caption: 「一度も、聞かれなかったこと、ですよね」 # photo_with: gt_nikhil gt_tanvi
タンヴィさんが嫌なのは、タージじゃなくて……一度も、聞かれなかったこと、ですよね
# speaker: narrator
タンヴィは少し驚いた顔をして、それから、ゆっくりうなずいた。
# speaker: enemy
# voice: gt_agra_main_taj_mahal_battle_nikhil_009
……聞けばよかった。どこで、どうしたいか
# speaker: narrator
ニキルは胸ポケットから手を離した。指輪の箱は、出てこなかった。
# speaker: gt_tanvi
# voice: gt_agra_main_taj_mahal_battle_tanvi_013
次は、場所から一緒に決めて。そうしたら、答えはたぶん同じだから
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_agra_main_taj_mahal_battle_nikhil_010
    あなた、三問とも彼女の側の答えでしたね。……僕の味方は、いないのか
- battle_score == 2:
    # speaker: enemy
    # voice: gt_agra_main_taj_mahal_battle_nikhil_011
    二問は彼女の言うとおりでした。残りの一問で、僕を励ましてください
- else:
    # speaker: enemy
    # voice: gt_agra_main_taj_mahal_battle_nikhil_012
    あなたも知らなかったんですね。……よかった。僕だけじゃなかった
}
# speaker: narrator
後ろの列から、拍手とも抗議ともつかない声が上がった。ベンチの番は、とっくに時間切れだった。
# speaker: narrator
# leave: enemy
# leave: gt_tanvi
# photo: gt_album_a018 # photo_caption: ベンチではなく出口へ、少し近い距離で # photo_show: small # photo_with: gt_nikhil gt_tanvi
こちらと{heroine_name}が席を立つと、ニキルとタンヴィは並んで、ベンチではなく出口の方へ歩いていった。
# speaker: narrator
さっきより、少しだけ近い距離で。
# speaker: heroine
# reaction: heroine,shy,blush
# voice: gt_agra_main_taj_mahal_007
# photo: gt_album_a019 # photo_caption: 「ふりで、だけど」
……ねえ。わたしたち、世界で一番ロマンチックなベンチに座っちゃったね。ふりで、だけど
-> END

::: episode gt_agra_finale
kind: city_finale
required_episodes: gt_agra_main_taj_mahal gt_agra_main_agra_fort gt_agra_main_itimad_tomb gt_agra_main_fatehpur_sikri
epilogue_story: places/gt_agra_hotel_hub.gt_agra_epilogue
battle: gt_agra_finale_battle
title: 一番いい話
description: 名物ガイドに「新婚さん」として観客に紹介される。泣ける伝説の出どころを、古い記録とこの岸の土で確かめる推理クイズ。
clear_title: 手を受け継いだ人の話
clear_description: 新婚ではないと、人前で言えた。ガイドは明日も古い伝説を話す。ただ、終わりに書家の名前と、南門の外の町の話を足すという。
:::

::: battle gt_agra_finale_battle
title: 一番いい話
description: タージ・マハルで、名物ガイドに「日本の新婚さん」として観客に紹介される。泣ける伝説を崩すたび、本当の話で泣かせてみろと迫られる。
scope: city_finale
city: agra
enemy_name: アンワル
enemy_title: アーグラで一番泣かせるガイド
enemy_description: 四十年、タージの物語を語ってきた。本当のことは人を泣かせない、が持論。宿の支配人の叔父で、町じゅうのガイドに顔が利く。
quiz: gt_agra_finale_quiz
background: gt_bg_agra_taj_mahal
portrait: abstract
format: C
:::

// ───── 都市フィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
// 【3】頭の札（結果を初めて記録したとき1回当たる）。足した札：アンワルの詫びのペーターを受け取る（アーグラのエピローグで食べ切る）
=== gt_agra_finale_battle ===
# scene: battle
# on_done: item gt_agra_anwar_petha
# background: gt_bg_agra_taj_mahal
# ambience: amb_crowd_outdoor
# speaker: narrator
タージ・マハルの正門の近くに、ひときわ大きな人だかりができていた。
# speaker: narrator
真ん中に、白いクルタに銀の握りの杖を持った老ガイドが立っている。
# speaker: narrator
アンワルだ、とツアーの客らしい男が連れにささやいた。この町で一番泣かせるガイドだよ、と。
# speaker: narrator
名刺にあった名前だ。宿の支配人のサミールが薦めていた、あの叔父。
# speaker: enemy
# cutin: name
# voice: gt_agra_finale_battle_anwar_001
そして最後の石が置かれた日。皇帝は命じたのです。二度とこれほどのものを造らせぬよう、二万の職人の手を、切り落とせと
# speaker: narrator
# photo: gt_album_a131 # photo_caption: 一番泣かせるガイドの人だかり # photo_with: gt_anwar
観客から、悲鳴に近い溜め息が漏れた。何人かは本当に目を拭っている。
# speaker: narrator
アンワルは満足げに杖を鳴らし、ぐるりと見回して、こちらで目を止めた。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_002
おお、ご覧なさい！　甥の宿にお泊まりの、日本から来た新婚のお二人です。愛の記念碑に、愛を誓いに来られた
# speaker: narrator
# se: applause
拍手が起きた。サミールが帳面に書き留めていた新婚の話は、叔父の口から、町中のガイドに回っていたらしい。
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_finale_001
# photo: gt_album_a132 # photo_caption: 「日本から来た新婚のお二人です」 # photo_with: gt_anwar
ち、違います！　わたしたち、新婚じゃ……！
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_003
ご覧なさい、この照れよう。タージの前では、誰もが恋に正直になる
# speaker: narrator
笑いと拍手が大きくなる。{heroine_name}の言葉は、そのたびに物語の一部にされていく。
# speaker: narrator
# recall: gt_album_d001
# emotion: serious
彼女は唇を結んだ。デリーの最後の朝、車の窓からカムラが言った言葉が、頭の中で聞こえた。
# speaker: gt_kamla
# remembered
# recall: gt_album_d001
# reaction: heroine,serious
# voice: gt_agra_finale_battle_kamla_001
アーグラでも、言いたいことは言いなさい。
# speaker: heroine
# emotion: serious
# voice: gt_agra_finale_002
# photo: gt_album_a133 # photo_caption: 結んだ唇、カムラの言葉
……アンワルさん。その、職人の手を切ったっていう話。本当なんですか
# speaker: narrator
観客が、一斉にこちらを振り向いた。アンワルの笑顔は崩れない。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_004
お嬢さん。この町では、昔からみんながそう語ってきた。それを違うと言うなら、証明できるかね

::: quiz gt_agra_finale_cut_hands
difficulty: easy
question: ガイドは、シャー・ジャハーンがタージ・マハルの職人たちの手を切り落としたと言います。歴史家はどう言っていますか？
answer: 本当であり、職人たちの名前は宮廷の日誌に記されている。
answer: それを示す歴史的な証拠はない。よく知られた伝説である。
answer: 罰として手を失ったのは、主任建築家だけだった。
correct: 2
hint: 二度と同じ建物を造らせないために職人の手を切った、という話。記録には残っているだろうか。
right: 職人の手を切ったという話に、歴史的な裏付けはありません。歴史家たちは、広く語られてきた伝説だと指摘しています。
wrong: この話を裏付ける記録はなく、歴史家は根拠のない伝説としています。建築家だけが罰を受けたという記録もありません。
:::

# background: gt_bg_agra_taj_mahal
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_finale_003
    記録が、ないんです。歴史家の人たちも、根拠のない伝説だって言ってます
- else:
    # speaker: narrator
    観客の中の学生らしい青年が、携帯を見ながら言った。
    # speaker: gt_agra_finale_student
    # voice: gt_agra_finale_battle_agra_finale_student_001
    歴史家は、記録がない伝説だって言ってますよ
}
# speaker: narrator
# term: gt_term_cut_hands_legend
観客がざわめく。さっき目を拭っていた何人かが、そそくさとハンカチをしまった。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_005
本当のことは、人を泣かせない。泣かない客は、タージを忘れる。わしは四十年、それを見てきた
# speaker: narrator
アンワルは杖を上げた。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_006
日が傾いたら、対岸の庭へ参りましょう。今日のツアーの最後の、とっておきの話は、そこでいたします
# speaker: narrator
杖の先が、二人を指した。新婚のお二人も、ぜひ、と。客たちの笑い声に押されて、断りそびれた。
# background: gt_bg_agra_mehtab_bagh_sunset
# tint: off
# ambience: amb_wind
# speaker: narrator
夕方、一行は川を渡った。メヘターブ・バーグの岸辺。夕日に染まるタージが、川向こうに正面から見えた。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_026
皇帝は、この岸に、自分のための黒いタージを建てるつもりだった
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_027
白い妃と、黒い皇帝。川を挟んで、永遠に見つめ合うはずだったのです
# speaker: narrator
観客がまた息をのむ。アンワルは横目で、{heroine_name}を見た。今度は何と言う、という目で。
# speaker: heroine
# voice: gt_agra_finale_battle_003
# photo: gt_album_a134 # photo_caption: 夕日の対岸、正面のタージ # photo_with: gt_anwar
その黒いタージの話、最初に書いたのは誰なんですか
# speaker: enemy
# term: gt_term_tavernier
# voice: gt_agra_finale_battle_anwar_028
フランスの宝石商、タヴェルニエだよ
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_029
三百六十年前、タージが建っていくのをその目で見た男だ
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_030
手を切る話の二万という数も、あの男の旅行記にある
# speaker: narrator
アンワルは杖の先で、足もとの土を軽く突いた。
-> gt_agra_finale_battle_claim ->
// 手帳の資料をどこで得たかを一行で（2026-12-03）。推理クイズの資料は見つけていなくても読めるので、ここで手にした形にする。
# speaker: narrator
{heroine_name}は手帳を開いた。携帯で探して書き写した、タヴェルニエの旅行記の一節。岸辺の案内板にあった、この庭の調査の話。
# speaker: heroine
# emotion: serious
# voice: gt_agra_finale_battle_004
昔の人が書いたことと、この岸から出てきたもの。手帳で、並べてみます
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_031
    それは黒い墓の話ではないね。昔の人が向こう岸について何と書いたか
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_032
    この岸の土から何が出たか。わしが聞きたいのは、その二つだ
    -> stop
}
# speaker: heroine
# voice: gt_agra_finale_battle_005
タヴェルニエさんの記録は、川の向こうに自分の墓を建て始めた、とだけ書いてるんです。黒いとは、一言も書いてない
# speaker: heroine
# voice: gt_agra_finale_battle_006
それに、この岸を何年もかけて掘った人たちがいます
# speaker: narrator
# photo: gt_album_a135 # photo_caption: 土の上で止まった杖 # photo_with: gt_anwar
アンワルの杖が、土の上で止まった。

::: quiz gt_agra_finale_moonlight_garden
difficulty: medium
question: 二つの記録を合わせると、川向こうの「黒いタージ」について何が言えますか？
answer: タージの庭の小道の黒い大理石が、二つ目の墓のために取っておかれた。
answer: いちばん古い記録はそれを黒いとは書いておらず、その場所はタージを眺めるための庭だった。
answer: 二万人の職人が黒い墓を建てたが、川がそれを押し流した。
correct: 2
hint: いちばん古い記録に何が書いてあって、何が書いていないか。そして、この岸の土から何が出てきたか。
right: 黒い墓の話の出どころとされるタヴェルニエの記録は、川の向こうに自分の墓を建て始めたと書くだけで、「黒い」とは書いていません。そして対岸を調べて出てきたのは、タージを眺めるための池のある庭でした。二つを重ねると、「黒いタージ」は記録にも土の中にも見当たらない、と言えます。
wrong: 庭の黒い大理石を二つ目の墓に回したという記録も、川が墓を流したという調査結果もありません。タヴェルニエの記録は「黒い」と書かず、対岸から出てきたのはタージを眺めるための池のある庭でした。
:::

# background: gt_bg_agra_mehtab_bagh_sunset
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_finale_004
    調べた人たちが見つけたのは、黒い墓の土台じゃなくて、庭でした。タージと、水に映るタージを眺めるための
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_024
    ……黒、は誰が足したのだろうね。わしの前の、誰かのガイドか。わしの前の前か
- else:
    # speaker: narrator
    岸辺の案内板に、調査の結果が書いてあった。見つかったのは墓の土台ではなく、水に映るタージを眺めるための庭だった。
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_025
    黒いとは書いていない、か。……古い本は、わしの話を半分しか手伝ってくれなかったらしい
}
# speaker: narrator
# term: gt_term_black_taj
アンワルは杖をついたまま、しばらく黙った。それから、観客に向かって両手を広げた。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_033
皆さん、この若いお嬢さんは、わしの話を二つも壊した。では、お願いしよう
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_034
あなたの本当の話で、この人たちを泣かせてみなさい
# speaker: narrator
# photo: gt_album_a136 # photo_caption: 五十人の目の前へ # photo_with: gt_anwar
観客が、拍手で彼女を前へ押し出した。逃げ場はない。五十人の目が、こちらを見ている。
# speaker: heroine
# reaction: heroine,worried,sweat
# voice: gt_agra_finale_005
え、わたしが？　む、無理です。人前で話すのは……
# speaker: narrator
声が震えた。けれど、一歩下がりはしなかった。
# speaker: heroine
# emotion: serious
# voice: gt_agra_finale_006
……やってみます。下手でも、本当の話をします
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_009
では、聞こう。手を切られなかったというなら、職人たちはそのあと、どこへ行った

::: quiz gt_agra_finale_builders_next
difficulty: medium
question: タージ・マハルが完成したあと、熟練した建設者の多くは次に何をしましたか？
answer: ペルシアへ送り返され、二度とインドに戻らなかった。
answer: もう誰も彼らの技能を必要としなかったので、働くのをやめた。
answer: デリーに造られる、シャー・ジャハーンの新しい都シャージャハーナーバードの建設を手伝った。
correct: 3
hint: シャー・ジャハーンは、タージのあと、デリーに新しい都を築いた。赤い城と大きなモスクのある都だ。
right: 同じ職人たちが、のちにデリーの新都シャージャハーナーバードの建設に携わったと伝えられています。レッド・フォートやジャーマー・マスジドのある都です。手を切られていたら、できなかった仕事でした。
wrong: 職人たちは、のちにデリーの新都シャージャハーナーバードの建設に関わったと伝えられています。技術は途切れず、次の都に受け継がれました。
:::

# background: gt_bg_agra_mehtab_bagh_sunset
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_finale_battle_001
    デリーです。皇帝の新しい都。赤いお城と、大きなモスクのある町
    # speaker: heroine
    # voice: gt_agra_finale_battle_002
    ……わたしたち、デリーで見てきました。あの壁も、同じ人たちの手だったのかもしれない
- else:
    # speaker: narrator
    アンワルが代わりに答えた。
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_010
    デリーの新しい都だ。赤い城と、大きなモスク
    # speaker: narrator
    答えてから、アンワルは慌てて口をつぐんだ。もう遅い。
    # speaker: heroine
    # voice: gt_agra_finale_008
    ……デリーで見てきました。あの壁も、同じ人たちの手だったのかもしれない
}
# speaker: narrator
# term: gt_term_shahjahanabad
観客が静かになった。泣いてはいない。けれど、さっきとは違う顔で、川向こうの白い建物を見ている。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_011
名もない手の話では、人は泣かないよ。人は、名前に泣くんだ
# speaker: heroine
# voice: gt_agra_finale_009
名前、ありますよ。一人だけ、タージに自分の名前を書き残した人がいるんです
# speaker: narrator
アンワルの眉が、わずかに上がった。四十年、聞かれたことのない方向からの話だった。

::: quiz gt_agra_finale_one_signature
difficulty: medium
question: タージ・マハルの碑文の中に、誰の署名が見つかりますか？
answer: 正面の扉の上に刻まれた、シャー・ジャハーン自身の署名。
answer: 1638年の日付が入った、書家アマーナト・ハーンの署名。
answer: ムムターズの墓に刻まれた、石工の親方の署名。
correct: 2
hint: 壁を飾る美しい文字。それを書いた人だけが、自分の名を残すことを許された。
right: 廟の内部の銘文を書いた書家アマーナト・ハーン・シーラーズィーは、ヒジュラ暦1048年（1638年）の日付とともに署名を残しました。タージで作品に署名を許されたのは彼だけだったと言われます。
wrong: 署名があるのは書家アマーナト・ハーンです。1638年に内部の銘文を完成させ、自分の名を書き添えました。
:::

# background: gt_bg_agra_mehtab_bagh_sunset
{ quiz_correct:
    # speaker: heroine
    # voice: gt_agra_finale_010
    # term: gt_term_amanat_khan
    書家のアマーナト・ハーン。壁の文字を書いた人です。一六三八年って、日付まで入れて
- else:
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_012
    # term: gt_term_amanat_khan
    ……アマーナト・ハーン。書家だ。知っていたとも。わしは、その話をしたことがないだけだ
}
# speaker: narrator
# em: 名前
# photo: gt_album_a137 # photo_caption: 白い壁のどこかに、一人の名前 # photo_with: gt_anwar
観客の何人かが、川向こうのタージを、目を細めて見つめた。あの白い壁のどこかに、一人の名前がある。
# speaker: heroine
# voice: gt_agra_finale_011
それと、もう一つ、言っておきたいことがあります
# speaker: narrator
{heroine_name}は観客に向き直った。耳が熱い。それでも、声は最初より通っていた。
# speaker: heroine
# reaction: heroine,shy,blush
# photo: gt_album_a138 # photo_caption: 「わたしたちのことは、わたしたちで決めます」
# voice: gt_agra_finale_battle_007
わたしたちは、新婚じゃありません。……でも、二人でここに来たのは、本当です
# speaker: heroine
# voice: gt_agra_finale_battle_008
わたしたちのことは、わたしたちで決めます
# speaker: narrator
# pause: 800
一瞬の静寂。
# speaker: narrator
# se: applause
それから、どっと拍手が起きた。さっきの拍手より、ずっと温かい音だった。
# speaker: narrator
アンワルは杖の先で地面を叩き、苦笑いした。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_035
参った。……では、わしの番だ。わしの家がどこか、お嬢さんは知っているかね
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_036
タージの南門の外、タージ・ガンジだ。七代、あそこに住んでいる

::: quiz gt_agra_finale_taj_ganj
difficulty: hard
question: ガイドの家族は、タージの南門のすぐ外にあるタージ・ガンジに住んでいます。タージ・マハルの計画の中で、タージ・ガンジは何でしたか？
answer: 一般の人々の立ち入りが禁じられた、王家の狩猟場。
answer: アーグラの町よりもずっと古い農村。
answer: タージの建物群の一部だった、市場と隊商宿の区域。
correct: 3
hint: 墓廟の南門の外には、旅人と商人のための場所が、最初から設けられていた。
right: タージ・ガンジは、タージ・マハルの南門の外に設けられた市場と隊商宿の区画です。墓廟と同じ計画の一部が、今は人の暮らす町になっています。
wrong: タージ・ガンジは狩猟場でも古い農村でもなく、南門の外の市場と隊商宿の区画として、タージの複合体の一部でした。
:::

# background: gt_bg_agra_mehtab_bagh_sunset
{ quiz_correct:
    # speaker: heroine
    # term: gt_term_caravanserai
    # voice: gt_agra_finale_013
    タージ・ガンジは、市場と隊商宿の町。最初から、タージの計画の一部だったんですよね
- else:
    # speaker: enemy
    # term: gt_term_caravanserai
    # voice: gt_agra_finale_battle_anwar_014
    市場と隊商宿だよ。タージの南門の外に、最初から造られた町だ。墓と一緒に生まれた町なんだ
}
# speaker: narrator
{heroine_name}は、川向こうの白い墓から、杖を握るアンワルの手に目を移した。
# speaker: narrator
切られたと語られてきた手は、切られずに、次の都を建てに行ったと伝わる。
# speaker: heroine
# bgm: touching_moments_four
# voice: gt_agra_finale_014
アンワルさん。わたし、今日聞いた中で一番泣けるのは、アンワルさんの話だと思います
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_015
わしの？
# speaker: heroine
# voice: gt_agra_finale_015
手を切られた人の話じゃなくて、手を受け継いだ人の話。タージと一緒に生まれた町に、七代、住んでる人の話
# speaker: narrator
# photo: gt_album_a139 # photo_caption: 白から灰色へ、杖を握る手 # photo_with: gt_anwar
アンワルは答えなかった。杖を握る指に、少し力が入った。日が沈み、川向こうのタージが、白から灰色へ変わっていく。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_016
……明日も、わしは手を切る話をするよ。客はあれで泣く。泣いた客は、また来る
# speaker: heroine
# emotion: serious
# voice: gt_agra_finale_016
はい。……そう言うと思ってました
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_017
だが、終わりに一つ足そう。壁に名前を残した書家の話と、南門の外の町の話を
{
- battle_score == 5:
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_018
    五つとも、あなたの言うとおりだった。四十年で初めて、話を全部取られた。……悔しいが、いい夕方だった
- battle_score >= 3:
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_019
    いくつかは、わしが守った。だが、大事なところは全部あなたに取られた
- else:
    # speaker: enemy
    # voice: gt_agra_finale_battle_anwar_020
    答えは半分も合わなかったね。それでも客は、あなたの方を見ていた。話というのは、そういうものだ
}
# speaker: narrator
帰りぎわ、アンワルは甥のサミールに電話をかけ、何か短く言った。
# speaker: narrator
# item_show: gt_agra_anwar_petha
# term: gt_term_petha
それから、二人に紙の箱を差し出した。
# speaker: enemy
# voice: gt_agra_finale_battle_anwar_021
# photo: gt_album_a140 # photo_caption: 詫びのペーター # photo_with: gt_anwar
詫びの印だ。新婚でなくても、甘いものは食べられる
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_finale_017
……それは、受け取ります。そこは、譲らないです
-> END

// 推理クイズC（証拠連結）の主張。battles/catalog.json の gt_agra_finale_battle の reasoning（roundIndex 1）が、1問目（1つ目のクイズの欄）の後にここを読む。
// 証拠は tourism/catalog.json のタージ・マハルの手がかり4つ。正しい組は、タヴェルニエの記録（「黒い」と書いていない）と、メヘターブ・バーグの調査（池のある庭）。
=== gt_agra_finale_battle_claim ===
# background: gt_bg_agra_mehtab_bagh_sunset
# speaker: enemy
# voice: gt_agra_finale_battle_claim_anwar_002
黒い墓は、この岸に建つはずだった
# speaker: enemy
# voice: gt_agra_finale_battle_claim_anwar_003
違うと言うなら、昔の記録から一つ、この岸の土から一つ
# speaker: enemy
# voice: gt_agra_finale_battle_claim_anwar_004
二つ並べて、わしの話のどこが嘘か見せてみなさい
->->
