INCLUDE modules.ink
-> DONE

// フマユーン廟の場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark delhi_humayun_tomb
name: フマユーン廟
description: 水路で四つに区切られた庭。木陰のベンチには、少し離れて座る二人組が多い。
image_asset: gt_img_delhi_humayun_tomb
battle: gt_delhi_main_humayun_tomb_battle
observation: false
clues:
:::

::: episode gt_delhi_main_humayun_tomb
kind: episode
landmark: delhi_humayun_tomb
battle: gt_delhi_main_humayun_tomb_battle
title: 三人目の友達
description: フマユーン廟で、隠れて会う大学生の二人に「友達のふり」を頼まれる。
clear_title: 誰も誰にも会わなかった日
clear_description: 叔父の尋問を切り抜けたら、叔父の胸にも薔薇があった。今日は誰も誰にも会わなかったことにして、三人は東と西の門へ別れていった。
:::

// 観光案内。
=== gt_delhi_humayun_tomb_guide ===
# scene: guide
# background: gt_bg_delhi_humayun_tomb
# speaker: narrator
# term: gt_term_humayun
# term: gt_term_charbagh
フマユーン廟の庭は、まっすぐな水路で四つに区切られていた。その奥に、赤い石と白い大理石の廟が、ゆったり座っている。
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_delhi_humayun_tomb_guide_001
# photo: gt_album_d023 # photo_caption: 水路で四つに区切られた庭
静か……。さっきまでの道路の音、どこに行ったの？
# speaker: narrator
# term: gt_term_rose_ringed_parakeet
クラクションの洪水を抜けてきた耳に、鳥の声がやけに大きく聞こえる。オウムの緑が、木から木へ飛んだ。
# speaker: narrator
# item_out: gt_delhi_kamla_memo 3
{heroine_name}は段ボールの切れ端を開き、三行目を読み上げた。
# speaker: heroine
# voice: gt_delhi_humayun_tomb_guide_002
# photo: gt_album_d024 # photo_caption: 三本目の木陰を数える
三本目……一、二、三。あの木かな。ベンチがあって、確かに涼しそう
# speaker: narrator
木陰のベンチには、若い男女が座っていた。間に、人ひとり分の隙間を空けて。ほかの木陰にも、似たような二人組がいる。
# speaker: heroine
# reaction: heroine,teasing,question
# voice: gt_delhi_humayun_tomb_guide_003
ねえ、気づいた？　家族連れじゃない二人組、すごく多い。しかも、みんな少しだけ離れて座ってる
# speaker: narrator
# emotion: smile
彼女はくすっと笑い、それから少し考える顔になった。
# speaker: heroine
# voice: gt_delhi_humayun_tomb_guide_004
カムラさんの『三本目の木陰』も、もしかして……。いや、勝手に想像するのはやめよう。失礼だよね
# speaker: narrator
そう言いながら、彼女はもう一度だけ三本目の木を振り返った。
# speaker: heroine
# emotion: smile
# voice: gt_delhi_humayun_tomb_guide_005
# photo: gt_album_d025 # photo_caption: 「……でも、ちょっとだけ想像しちゃった」
……でも、ちょっとだけ想像しちゃった。廟の中も見に行こう。水路沿いに歩いたら、正面から見えるはず
-> END

::: battle gt_delhi_main_humayun_tomb_battle
title: 三人目の友達
description: フマユーン廟で、隠れて会っていた大学生の二人に「友達のふり」を頼まれる。現れた叔父は、元税務調査官だった。
landmark: delhi_humayun_tomb
enemy_name: スレーシュ
enemy_title: 申告の嘘を嗅ぎ分ける叔父
enemy_description: 所得税の調査官を三十五年務めた。姪の連れを帳簿のように問いただす。なぜか胸ポケットに、赤い薔薇を一輪さしている。
quiz: gt_delhi_main_humayun_tomb_quiz
background: gt_bg_delhi_humayun_tomb
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_delhi_main_humayun_tomb_battle ===
# scene: battle
# background: gt_bg_delhi_humayun_tomb
# speaker: narrator
# leave: enemy
水路沿いの木陰で、{heroine_name}が廟のドームを見上げていたとき、誰かに腕をつかまれた。
# speaker: narrator
二十歳くらいの女の子だった。隣に、同じくらいの年の青年。二人とも、顔から血の気が引いている。
# speaker: gt_mehr
# unnamed
# voice: gt_delhi_main_humayun_tomb_battle_mehr_001
# photo: gt_album_d026 # photo_caption: 「お願い、十分だけ友達になって！」 # photo_with: gt_mehr gt_kabir
お願い、十分だけ友達になって！
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_delhi_main_humayun_tomb_001
と、友達？　今から？
# speaker: gt_mehr
# cutin: name
# voice: gt_delhi_main_humayun_tomb_battle_mehr_002
わたし、メヘル。こっちはカビール。大学の同級生なの。今、西門から、わたしの叔父さんが入ってきたの
# speaker: gt_kabir
# cutin: name
# voice: gt_delhi_main_humayun_tomb_battle_kabir_001
……カビールです
# speaker: gt_mehr
# voice: gt_delhi_main_humayun_tomb_battle_mehr_003
二人きりでいるところを見られたら、夕飯の前にお母さんに知れる。お母さんに知れたら、親戚中に知れる！
# speaker: narrator
早口だった。
# speaker: gt_mehr
# voice: gt_delhi_main_humayun_tomb_battle_mehr_004
カビールは歴史学科だから、外国のお友達を案内してるってことにする。あなたたちは、わたしの文通相手。お願い！
# speaker: heroine
# emotion: worried
# voice: gt_delhi_main_humayun_tomb_002
え、でも、わたし、嘘は……
# speaker: gt_suresh
# unnamed
# voice: gt_delhi_main_humayun_tomb_battle_suresh_001
メヘル！
# speaker: narrator
# term: gt_term_kurta
返事より先に、太い声が飛んできた。口ひげ、腹の上で張ったクルタ、手にはなぜか新聞。大股で近づいてくる。
# speaker: gt_suresh
# unnamed
# voice: gt_delhi_main_humayun_tomb_battle_suresh_002
こんな所で何をしている。……そっちの若いのは誰だ
# speaker: narrator
メヘルが、外国の友達とガイド役の同級生だと説明する。{heroine_name}は否定しなかった。否定しそびれた、の方が近い。
# speaker: enemy
# cutin: name
# voice: gt_delhi_main_humayun_tomb_battle_suresh_003
スレーシュだ。この子の叔父。所得税の調査官を三十五年やった。話の合わない申告は、匂いで分かる
# speaker: narrator
# photo: gt_album_d027 # photo_caption: 新聞を指揮棒にする元調査官 # photo_with: gt_suresh gt_mehr gt_kabir
スレーシュはこちらに鼻を向け、本当に匂いをかぐ仕草をした。それから新聞を丸め、指揮棒のように振る。
# speaker: enemy
# voice: gt_delhi_main_humayun_tomb_battle_suresh_004
案内してもらったんなら、答えられるな？　ここに眠る皇帝は、どうやって死んだ

::: quiz gt_delhi_humayun_library_stairs
difficulty: easy
question: 叔父が「外国の友人たち」を試します。フマユーン帝はどのように亡くなりましたか？
answer: 書庫の急な階段から転落した。
answer: アーグラの婚礼の宴で毒を盛られた。
answer: 象に乗って川を渡る途中で溺れ死んだ。
correct: 1
hint: 本の好きな皇帝だった。礼拝を呼びかける声を聞いて、急いで振り向いた場所は？
right: 1556年、フマユーンは書庫として使っていた建物の急な階段で、礼拝の呼びかけを聞いた拍子に足を滑らせ、数日後に亡くなりました。
wrong: 毒殺でも溺死でもありません。書庫の急な階段から転げ落ちたのが死因とされています。礼拝の呼びかけを聞いた直後のことでした。
:::

# background: gt_bg_delhi_humayun_tomb
{ quiz_correct:
    # speaker: enemy
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_005
    ……図書室の階段。ほう。ちゃんと聞いていたようだな
    # speaker: narrator
    カビールの肩が、目に見えて下がった。息を止めていたらしい。
- else:
    # speaker: enemy
    # reaction: enemy,question
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_006
    ガイドがいて、それか？　書庫の階段から落ちたんだ。礼拝の声に振り向いてな
    # speaker: narrator
    カビールが慌てて口を挟む。
    # speaker: gt_kabir
    # voice: gt_delhi_main_humayun_tomb_battle_kabir_002
    説明はしたんです、忘れちゃったんです
    # speaker: narrator
    スレーシュの目が細くなった。
}
# speaker: narrator
# term: gt_term_sher_mandal
スレーシュが手帳に何か書き込む隙に、メヘルが{heroine_name}の耳元でささやく。
# speaker: gt_mehr
# voice: gt_delhi_main_humayun_tomb_battle_mehr_005
ありがとう、あと少しだけ
# speaker: heroine
# emotion: worried
# voice: gt_delhi_main_humayun_tomb_003
……ごめんなさい。黙ってるのも、嘘の一部みたいで、苦しいの
# speaker: narrator
メヘルの目が一瞬揺れた。けれど、叔父が振り返る方が早かった。
# speaker: enemy
# voice: gt_delhi_main_humayun_tomb_battle_suresh_007
次の項目。帳簿は入口から見るものだ。入ってすぐ、最初に見た墓。あれは誰の墓だ
# speaker: narrator
新聞の先が、正門の方を指した。カビールが答えかけ、叔父の一睨みで口を閉じる。
# speaker: enemy
# voice: gt_delhi_main_humayun_tomb_battle_suresh_008
お前には聞いていない。お客さんに聞いている

::: quiz gt_delhi_humayun_first_tomb
difficulty: medium
question: 「入ってきて最初に見える墓。あれは誰の墓だ？」正しい答えはどれですか？
answer: 1800年代にイギリスがアーグラからここへ移した墓。
answer: シェール・シャー・スーリの宮廷に仕えた貴族、イーサー・ハーンの墓。フマユーン廟より前に建てられた。
answer: フマユーンの宮廷料理人の墓。息子のアクバルが建てた。
correct: 2
hint: 入口で出迎えるのは、フマユーン廟より古い墓。その主は、別の王の宮廷にいた人物だった。
right: 入口近くのイーサー・ハーンの墓は、碑文から1547〜48年の建造と分かり、フマユーン廟より古い建物です。イーサー・ハーンは、シェール・シャー・スーリーの宮廷の有力者でした。
wrong: 最初に出会う墓は、シェール・シャー・スーリーの宮廷にいたイーサー・ハーンのものです。碑文によれば1547〜48年の建造で、フマユーン廟より古い建物です。
:::

# background: gt_bg_delhi_humayun_tomb
{ quiz_correct:
    # speaker: enemy
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_009
    # term: gt_term_isa_khan
    イーサー・ハーン。正解だ。……フマユーンの廟の入口で、別の王に仕えた男の墓が出迎える。面白いだろう
    # speaker: narrator
    スレーシュは問題を出した側なのに、少し得意そうだった。
- else:
    # speaker: enemy
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_010
    # term: gt_term_isa_khan
    # term: gt_term_sher_shah
    違う。イーサー・ハーン、シェール・シャーの宮廷の男だ。フマユーンの廟より古い。入口の申告で、もうつまずいたな
    # speaker: narrator
    メヘルの手が、{heroine_name}の袖を強く握った。
}
# speaker: narrator
スレーシュは腕時計を見た。三度目だった。視線が、こちらではなく東の門の方へ流れる。
# speaker: narrator
# photo: gt_album_d028 # photo_caption: 胸ポケットからのぞく赤い薔薇 # photo_with: gt_suresh
クルタの胸ポケットから、赤いものが少しのぞいていた。薔薇だ。新聞で隠すように、彼は姿勢を変えた。
# speaker: heroine
# reaction: heroine,teasing,question
# voice: gt_delhi_main_humayun_tomb_004
……あの、スレーシュさん。どなたかと、待ち合わせですか？
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_delhi_main_humayun_tomb_battle_suresh_011
調査官に質問するな。質問するのはわたしだ
# speaker: narrator
咳払いを一つ。声が、少しだけ大きくなった。
# speaker: enemy
# voice: gt_delhi_main_humayun_tomb_battle_suresh_012
最後の項目だ。千八百五十七年の九月、この廟で何があった

::: quiz gt_delhi_humayun_1857_arrest
difficulty: medium
question: 最後の質問です。1857年9月、フマユーン廟で何が起きましたか？
answer: イギリス側が、その庭で王族の結婚式を挙げた。
answer: 廟が初めて修理のために閉鎖された。
answer: 最後のムガル皇帝が、そこでイギリス側に捕らえられた。
correct: 3
hint: 大反乱が鎮圧されたあと、最後の皇帝は先祖の眠る場所へ逃れた。
right: 1857年9月19日、最後のムガル皇帝バハードゥル・シャー・ザファルは、先祖フマユーンの廟に身を寄せていたところを英国側に捕らえられました。
wrong: 1857年9月、最後のムガル皇帝バハードゥル・シャー・ザファルが、この廟で英国側に捕らえられました。先祖の眠る場所に逃れていたのです。
:::

# background: gt_bg_delhi_humayun_tomb
{ quiz_correct:
    # speaker: enemy
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_013
    最後の皇帝が、先祖の墓に逃げ込んで、ここで捕まった。……合格だ。申告に誤りなし
    # speaker: enemy
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_014
    調査は以上。……さあ、君たちはもう行きなさい。わしは、ここで少し別件がある
- else:
    # speaker: enemy
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_015
    最後の皇帝が、ここで捕まったんだ。先祖の墓に逃げ込んでな。……まあ、いい。合格にしてやる
}
# speaker: narrator
# term: gt_term_bahadur_shah_zafar
そのとき、東の門の方から女性の声がした。
# speaker: gt_meena
# unnamed
# voice: gt_delhi_main_humayun_tomb_battle_meena_001
スレーシュ！
# speaker: narrator
淡い色のサリーの女性が、手を振っている。
# speaker: narrator
# se: paper_drop
# reaction: enemy,exclamation
# photo: gt_album_d029 # photo_caption: 新聞が落ち、薔薇があらわに # photo_with: gt_suresh gt_meena gt_mehr gt_kabir
スレーシュの手から新聞が落ち、胸ポケットの薔薇が、全員の前にあらわになった。
# speaker: narrator
メヘルの目が、ゆっくり細くなる。
# speaker: gt_mehr
# voice: gt_delhi_main_humayun_tomb_battle_mehr_006
……叔父さん。その薔薇、誰に？
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_delhi_main_humayun_tomb_battle_suresh_016
大学の同級生だ。四十年ぶりに連絡が来て……いや、違う、これは調査だ
# speaker: narrator
# pause: 800
沈黙。庭の水路の上を、風だけが渡っていく。最初に口を開いたのはスレーシュだった。
# speaker: enemy
# voice: gt_delhi_main_humayun_tomb_battle_suresh_017
提案がある。今日この廟で、誰も、誰にも会わなかった
# speaker: gt_mehr
# voice: gt_delhi_main_humayun_tomb_battle_mehr_007
異議なし
# speaker: narrator
# photo: gt_album_d030 # photo_caption: 「今日この廟で、誰も、誰にも会わなかった」 # photo_with: gt_suresh gt_mehr gt_kabir
メヘルが即答し、カビールが何度もうなずいた。三人の視線が、そろって{heroine_name}に向く。
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_humayun_tomb_battle_001
わたしは、誰にも言いません。言う相手もいないですし
# speaker: heroine
# voice: gt_delhi_main_humayun_tomb_battle_002
……でも、いつかお母さんに、自分の口で言えたらいいなって思います。二人とも
# speaker: enemy
# voice: gt_delhi_main_humayun_tomb_battle_suresh_018
二人とも、とは。……わしも入っているのか
# speaker: heroine
# voice: gt_delhi_main_humayun_tomb_006
入ってます
# speaker: narrator
スレーシュは落ちた新聞を拾い、少し笑った。
# speaker: enemy
# voice: gt_delhi_main_humayun_tomb_battle_suresh_023
税務署に三十五年いて分かったことがある
# speaker: enemy
# voice: gt_delhi_main_humayun_tomb_battle_suresh_024
いちばん申告が合わないのは、家族の帳簿だ
# speaker: enemy
# voice: gt_delhi_main_humayun_tomb_battle_suresh_025
わしの頃も、若いのはみんなここで会っていたよ
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_020
    君の申告は完璧だった。調査官として言う。……完璧すぎて、むしろ怪しかった
- battle_score == 2:
    # speaker: enemy
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_021
    君の申告には一か所だけ誤りがあった。今日は修正申告で許す
- else:
    # speaker: enemy
    # voice: gt_delhi_main_humayun_tomb_battle_suresh_022
    君の申告は穴だらけだ。だが今日、わしは誰にも会っていないから、何も見なかった
}
# speaker: narrator
# leave: enemy
# photo: gt_album_d031 # photo_caption: 東の門へ、西の門へ # photo_with: gt_suresh gt_mehr gt_kabir
叔父は東の門へ、若い二人は西の門へ。互いに振り返らないまま、別々の方向へ歩いていった。
# speaker: heroine
# reaction: heroine,exasperated,sigh
# voice: gt_delhi_main_humayun_tomb_007
……わたし、嘘の友達になって、嘘の共犯者になって、最後は監査に通っちゃった
-> END
