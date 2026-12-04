INCLUDE modules.ink
-> DONE

// ジャンタル・マンタルの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark jaipur_jantar_mantar
name: ジャンタル・マンタル
description: 石の巨大な観測器が並ぶ天文台。大日時計の日陰で、天文学者が占星術師に詰め寄っている。
image_asset: gt_img_jaipur_jantar_mantar
battle: gt_jaipur_main_jantar_mantar_battle
observation: false
clues:
:::

::: episode gt_jaipur_main_jantar_mantar
kind: episode
landmark: jaipur_jantar_mantar
battle: gt_jaipur_main_jantar_mantar_battle
title: 吉時の計算
description: 大日時計の陰で、天文学者が占星術師に抗議していた。
clear_title: 時刻は母に、中身は自分に
clear_description: 時刻を読み違えていたのは天文学者の方だった。論文は十一時四十三分に出す。中身は、何時に出しても彼女のものだから。
:::

// 観光案内。
=== gt_jaipur_jantar_mantar_guide ===
# scene: guide
# background: gt_bg_jaipur_jantar_mantar
# speaker: narrator
# term: gt_term_samrat_yantra
# term: gt_term_jai_prakash
ジャンタル・マンタルの敷地には、見たことのない形が並んでいた。
# speaker: narrator
巨大な階段、半球のくぼみ、空に向かって傾いた三角の壁。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_jaipur_jantar_mantar_guide_001
現代美術の公園……じゃないよね。全部、空を測るための道具なんだって
# speaker: narrator
十八世紀に、ジャイプールを築いた王が造らせた天文台。
# speaker: narrator
望遠鏡ではなく、肉眼で星や太陽の位置を測るための、石の道具たちだ。
# speaker: heroine
# voice: gt_jaipur_jantar_mantar_guide_002
# photo: gt_album_j016 # photo_caption: 空を測る、石の道具
道具の中に、人が歩いて入れるんだ。道具の方が、わたしより大きい
# speaker: narrator
# photo: gt_album_j017 # photo_caption: 帽子のつばと、くっきりした影
日差しが強い。{heroine_name}は帽子のつばを下げ、地面に落ちた影の濃さに目を細めた。
# speaker: heroine
# emotion: neutral
# voice: gt_jaipur_jantar_mantar_guide_003
影が、すごくくっきりしてる。……ここだと、影も道具の一部なのかもね
# speaker: narrator
# term: gt_term_dhoti
一番大きな三角の壁の日陰で、白い腰布の老人が、古い冊子を膝に広げて座っていた。
# speaker: narrator
そこへ、眼鏡の若い女性が、まっすぐ歩いていく。
# speaker: heroine
# reaction: heroine,worried,question
# voice: gt_jaipur_jantar_mantar_guide_004
……あの人、すごい勢い。何かに怒ってるみたい
-> END

::: battle gt_jaipur_main_jantar_mantar_battle
title: 吉時の計算
description: ジャンタル・マンタルの大日時計の陰で、天文学者が占星術師に抗議していた。博士論文の提出時刻を、母親が占いで決めたのだという。
landmark: jaipur_jantar_mantar
enemy_name: ディヴィヤ
enemy_title: 時刻に厳しい天文学者
enemy_description: ベンガルールの研究所で星を研究する博士課程の学生。秒単位の世界に生きている。占いで決めた時刻には、根拠がないと言い切る。
quiz: gt_jaipur_main_jantar_mantar_quiz
background: gt_bg_jaipur_jantar_mantar
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_jaipur_main_jantar_mantar_battle ===
# scene: battle
# background: gt_bg_jaipur_jantar_mantar
# speaker: narrator
巨大な三角の斜面が、空に向かって伸びていた。
# speaker: narrator
世界でも指折りの大きな日時計、サムラート・ヤントラ。
# speaker: narrator
その日陰で、言い争いが始まっていた。
# speaker: gt_jaipur_jantar_woman
# unnamed
# voice: gt_jaipur_main_jantar_mantar_battle_divya_001
十一時四十三分？　天体物理学の博士論文を、占いの時刻に提出しろって言うんですか！
# speaker: narrator
# together: enemy gt_shastri
# term: gt_term_panchang
声の主は、眼鏡の若い女性だった。向かいの石段には、白い腰布の老人が座っている。膝の上に、使い込んだ暦の冊子。
# speaker: narrator
老人は、こちらに軽く会釈した。
# speaker: gt_shastri
# cutin: name
# voice: gt_jaipur_main_jantar_mantar_battle_shastri_001
# term: gt_term_muhurat
シャーストリー。毎朝ここで、影を眺めている。町の占星術師だよ
# speaker: enemy
# cutin: name
# voice: gt_jaipur_main_jantar_mantar_battle_divya_021
ディヴィヤです。ベンガルールの研究所で、星の研究をしています
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_022
母が、わたしに黙って、この人に時刻を決めさせたんです
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_jaipur_main_jantar_mantar_001
それで、直接、抗議に……？
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_003
ええ。この人は、太陽で決めた時刻だと言うんです。でも、根拠がない
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_004
正午は十二時。太陽が一番高いのも十二時。十一時四十三分なんて、ただの思いつきです
# speaker: narrator
シャーストリーは何も言わず、日時計の斜面に落ちた影を、杖の先で示した。
# speaker: enemy
# photo: gt_album_j018 # photo_caption: 大日時計の日陰の言い争い # photo_with: gt_jaipur_jantar_woman gt_shastri
# voice: gt_jaipur_main_jantar_mantar_battle_divya_023
ちょうどいい。あなた、外国の人ですよね。証人になってください
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_024
十二時になったら、この日時計が、わたしの正しさを証明しますから
# speaker: narrator
{heroine_name}は、斜面の影と、女性の自信に満ちた顔を見比べた。ふと、素朴な疑問が浮かぶ。この影は、何の時刻を示しているのだろう。

::: quiz gt_jaipur_jantar_local_time
difficulty: easy
question: 巨大な日時計サムラート・ヤントラの影は、どんな時刻を示しますか？
answer: 携帯電話と同じ、インド標準時。
answer: ジャイプールの上空の太陽の位置で決まる、地方時。
answer: 昔のイギリス人役人のための、ロンドンの時刻。
correct: 2
hint: 日時計が知っているのは、頭の上の太陽だけ。
right: サムラート・ヤントラの影が示すのは、ジャイプールの太陽の位置で決まる地方時です。国全体で使う標準時とは別のものです。
wrong: 日時計が示すのは、その土地の太陽による地方時です。携帯の標準時とも、ロンドンの時刻とも違います。
:::

# background: gt_bg_jaipur_jantar_mantar
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_jantar_mantar_002
    この日時計が示すのは、ジャイプールの太陽で決まる時刻、なんですよね。携帯の時刻とは、別の
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_006
    ……地方時。もちろん知ってます。天文学の基礎です
- else:
    # speaker: narrator
    シャーストリーが、穏やかに口を開いた。
    # speaker: gt_shastri
    # voice: gt_jaipur_main_jantar_mantar_battle_shastri_002
    影が示すのは、この町の太陽の時刻だよ。あんたの携帯とは違う
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_007
    ……地方時。もちろん知ってます。天文学の基礎です
}
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_008
でも、そんなの誤差でしょう。日時計なんて、だいたいの時刻しか分からない。わたしたちの世界は、秒の単位なんです
# speaker: narrator
老人は、ゆっくり首を振った。そして、斜面の端に刻まれた、細かな目盛りを指さす。
# speaker: gt_shastri
# voice: gt_jaipur_main_jantar_mantar_battle_shastri_003
だいたい、かどうか。この装置がどれだけ細かく時を測れるか、あんたは知っているかね
# speaker: heroine
# emotion: smile
# voice: gt_jaipur_main_jantar_mantar_003
# photo: gt_album_j019 # photo_caption: 目盛りが、すごく細かい
わ……目盛りが、すごく細かい。大きいのは、見せびらかすためじゃなかったんだ

::: quiz gt_jaipur_jantar_two_seconds
difficulty: medium
question: ジャイプールのサムラート・ヤントラは、どれくらい精密に時刻を測ることができますか？
answer: 約2秒の精度まで。
answer: 1時間単位までしか測れない。
answer: 午前か午後かが分かるだけ。
correct: 1
hint: 装置が巨大なのは、目盛りを細かく刻むため。
right: ジャイプールのサムラート・ヤントラは、時刻を約二秒の精度で測ることができます。巨大な大きさが、細かな目盛りを可能にしました。
wrong: 精度は約二秒です。大きな日時計ほど影の動きが目に見えやすく、細かく刻めます。
:::

# background: gt_bg_jaipur_jantar_mantar
{ quiz_correct:
    # speaker: enemy
    # em: 二秒
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_009
    ……二秒。石の装置で、二秒？　三百年近く前に？
- else:
    # speaker: narrator
    シャーストリーが言った。
    # speaker: gt_shastri
    # em: 二秒
    # voice: gt_jaipur_main_jantar_mantar_battle_shastri_004
    二秒だよ
    # speaker: narrator
    ディヴィヤの口が、半分開いたまま止まった。
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_010
    ……二秒。石の装置で、三百年近く前に？
}
# speaker: narrator
ディヴィヤの声から、とげが少し抜けた。研究者の顔が、斜面の目盛りを追い始める。
# speaker: narrator
正午が近づいた。三人は日陰を出て、影の先端を見守った。ディヴィヤが携帯の画面を掲げる。
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_011
十二時ちょうど。……ほら、影は……
# speaker: narrator
# pause: 800
影は、正午の線に届いていなかった。まだ、目に見えて手前にある。
# speaker: enemy
# reaction: enemy,interrobang
# voice: gt_jaipur_main_jantar_mantar_battle_divya_012
# photo: gt_album_j020 # photo_caption: 十二時ちょうど、届かない影 # photo_with: gt_jaipur_jantar_woman gt_shastri
どうして？　太陽が一番高いのは、十二時のはずなのに
# speaker: narrator
シャーストリーは暦の冊子を閉じ、ようやく立ち上がった。
# speaker: narrator
若い天文学者に向ける目は、意地悪ではなかった。孫の宿題を見る目だった。

::: quiz gt_jaipur_jantar_time_correction
difficulty: hard
question: ディヴィヤの携帯で12時ちょうどなのに、影は正午の線に届いていません。なぜですか？
answer: 日時計は1900年代の初めから壊れているから。
answer: 影は、月が出ているときにしか正しく動かないから。
answer: 標準時を得るには、経度の差と、一年の中の時期による違いを補正しなければならないから。
correct: 3
hint: 国中が同じ時計を使っても、太陽が真南に来る時刻は、東と西で違う。
right: 日時計の地方時を標準時に直すには、経度の差と、季節による日々のずれを補正する式を使います。ジャイプールは標準時の基準より西にあるため、太陽が南中するのは時計の正午より遅くなります。
wrong: 日時計は壊れていません。地方時から標準時を求めるには、経度の差と季節のずれを補正する必要があります。
:::

# background: gt_bg_jaipur_jantar_mantar
{ quiz_correct:
    # speaker: heroine
    # voice: gt_jaipur_main_jantar_mantar_battle_001
    携帯の時刻は、国の標準時ですよね
    # speaker: heroine
    # voice: gt_jaipur_main_jantar_mantar_battle_002
    ジャイプールの太陽の時刻にするには、経度の差と、季節のずれを直さないといけないんだと思います
- else:
    # speaker: narrator
    斜面の脇の案内板に、換算の説明があった。日時計の地方時を標準時に直すには、経度の差と季節のずれを補正する。
}
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_013
……ジャイプールは、標準時の基準より西。だから、ここの太陽が南中するのは、十二時より遅い
# speaker: narrator
ディヴィヤは自分の額に手を当てた。知っていたはずのことだった。
# speaker: narrator
ただ、目の前の老人が知っているとは、思っていなかった。
# speaker: narrator
シャーストリーが暦を開いて見せた。十一時四十三分の横に、細かな数字の換算が書き込まれている。
# speaker: gt_shastri
# voice: gt_jaipur_main_jantar_mantar_battle_shastri_005
この町の太陽で計算して、あんたの携帯の時刻に直してある。あんたのお母さんは、携帯の時刻しか見ないからね
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_jaipur_main_jantar_mantar_battle_divya_014
……根拠がない、なんて言って。すみませんでした
# speaker: narrator
老人は笑って手を振った。
# speaker: gt_shastri
# voice: gt_jaipur_main_jantar_mantar_battle_shastri_006
占いを信じろとは言わないよ。ただ、時計の読み方は、昔からここで教わってきたんだ
# speaker: heroine
# voice: gt_jaipur_main_jantar_mantar_005
ディヴィヤさん、論文、何時に出すんですか？
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_015
……十一時四十三分に出します。占いを信じたからじゃない。中身は、何時に出しても、わたしのものだから
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_016
だったら時刻くらい、母にあげてもいい。母が安心して眠れるなら、それも計算のうちです
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_017
    証人さん、全部正解でしたね。……わたしより、先に気づいてた
- battle_score == 2:
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_018
    二問正解。証人としては十分です。一問くらい外してくれないと、わたしの立場がなかった
- else:
    # speaker: enemy
    # voice: gt_jaipur_main_jantar_mantar_battle_divya_019
    わたしも、あなたも、今日は間違えた。間違えた人が多い日の方が、たくさん学べるんです
}
# speaker: narrator
帰りぎわ、ディヴィヤは老人の隣に座り直した。
# speaker: enemy
# voice: gt_jaipur_main_jantar_mantar_battle_divya_020
影の読み方を、最初から教えてもらえますか
# speaker: heroine
# reaction: heroine,smile,music
# voice: gt_jaipur_main_jantar_mantar_006
# photo: gt_album_j021 # photo_caption: 天文学者と占星術師が、同じ影を # photo_with: gt_jaipur_jantar_woman gt_shastri
天文学者と占星術師が、同じ影を見てる。……なんだか、いい眺め
-> END
