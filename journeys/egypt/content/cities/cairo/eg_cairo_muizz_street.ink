INCLUDE modules.ink
-> DONE

// ムイッズ通りの場所のファイル（2026-11-29。2026-11-30 に作り直した：REWRITE_20261130.md 4章）。夜のデート「通りがかりの運び手」。
// 前の稿は、彼女が携帯の画面を読み上げて二つの誓いを話していた。読み上げはやめ、夜の通りの第三者と、体を動かす体験に替えた。
// 第三者：布の店のハナーン（eg_cairo_cloth_shop.ink の人）。店の前で倒れかかった長い布の筒を、彼女が受け止めてしまい、そのままズワイラ門の下の仕立て屋まで運ばされる（2回目の書き直しで、アズハル公園の「人が来ない」入り方と重ならないように替えた）。
//   仕立て屋（架空）が布をめくると、仕立ての布ではなく、春に貸した仕立て台の覆いだった。裾の縫い方の言い合いの続きで顔を合わせたくないハナーンが、わざと倒して通りがかりに返させた（笑いの芯。「毎晩誰かが」の落ちはタワーと重なるので使わない）。
// 体験：二人で布の前と後ろを持って、夜の人波の中を南へ歩く。間に一本の布が渡る（人の多い通りなので手はつながない：設計 0章の5。体は布でつながる）。
//   受け止めた彼女が前を持つ。子どもが布の下をくぐる。彼女が急に止まると布が張って、こちらがつんのめる。
// 小話（sub Z1）：カラーウーンの病院の誓い（マクリーズィーの伝え）と、同じ人が書いた強制労働（通りがかりの人・捕虜）。
//   どちらの誓いも、門の下の仕立て屋の愚痴として出す（ハナーンの通りがかり使いと、裾を直すと言って直さない愚痴に溶かす。お金の借りにはしない：本筋のハーゼムの借金と重ねない。講義にしない）。
// 噛み合いの選択は2回：
//   1回目：病院の前で、彼女「わたしたち、なんで運んでるんだろう」：〈運び賃を請求しよう〉〈嫌なら降りてもいい〉〈なんだか楽しいから〉
//   2回目：仕立て屋が、仕上がった服の包みをハナーンへ持って帰れと言う：〈持って帰ろう〉〈どうする？〉〈代わりに何かもらえるなら〉
//   〈どうする？〉で彼女は自分で断る（彼女の小さな一歩）。どれも正解ではなく、帰り道の形が変わる。
// 恋の段階3以上なら、彼女から誘った冒頭。ルクソールのフィナーレを終えていれば、ルクソール神殿の門と比べるひと言。カルカデを知っていれば屋台の前でひと言。
// ハナーンにもう会っていれば（布の店に入った後）、ハナーンは名乗らない。
// 主題（書いた言葉・自分の言葉）を台詞で言い切らない。時刻を彼女の台詞で言わない。

::: memory eg_cairo_date_muizz_street_memory
title: 通りがかりの運び手
description: 夜のムイッズ通りを、長い布の両端を持って南の門まで歩いた。誓いで建った病院の前で、自分たちも通りがかりで働かされていると気づいた。
:::

=== eg_cairo_date_muizz_street ===
# scene
# title: 通りがかりの運び手
# when: count cairo_stories >= 1
# when: time night
# hint: カイロの観光を一つ終えて、夜に
# person: eg_hanan
# on_done: count dates
# background: eg_bg_cairo_muizz_street
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_muizz_street_001
    ここ、来たかったの。……今夜は、わたしが誘ったんだからね。案内も、わたしがする
- else:
    # speaker: heroine
    # voice: eg_cairo_date_muizz_street_002
    夜なのに、昼より人が多いみたい
}
# speaker: narrator
# term: eg_term_minaret
古い通りの両側に、石の建物が続いている。丸屋根、細いミナレット、格子の窓。壁に当てた灯りで、石の面の彫り物が、一つ一つ浮かび上がっている。
# speaker: narrator
子どもを肩車した父親。腕を組んで歩く年配の姉妹。灯りの下で、写真を撮り合う学生たち。
{ cond("seen eg_cairo_cloth_shop_intro"):
    # speaker: eg_hanan
    あら、肩に力の入ってた人たち。ちょうどいいわ。手が空いてるわね
- else:
    # speaker: eg_hanan
    # unnamed
    ちょっと、そこの二人。手が空いてるわね
    # speaker: eg_hanan
    # cutin: name
    ハナーンよ。この脇道で、布の店をやってるの
}
# speaker: narrator
脇道の入口で、布を巻いた太い筒が、ハナーンの腕の中でぐらりと傾いた。大人の背丈より長い。
# speaker: narrator
筒は人の流れのほうへ倒れてきて——ちょうど前にいた彼女の両腕に、すとんと収まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_date_muizz_street_031
わっ、重……っ！
# speaker: eg_hanan
あら、いい腕。そのまま、そのまま。あなたは後ろを持って
# speaker: narrator
ハナーンは、こちらにも筒の反対の端を押しつけた。
# speaker: eg_hanan
ズワイラ門の下の仕立て屋まで。わたしは店を空けられないの。今夜じゅうに届かないと、明日の仕立てに間に合わない
# speaker: eg_hanan
まっすぐ南。門が見えたら、門の下
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_date_muizz_street_032
え、わたしたちが？　……もう、持っちゃってるけど
# speaker: narrator
彼女は筒を抱え直して、前と後ろを見比べた。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_date_muizz_street_033
……じゃあ、前を持つね。どっちが重いのか、分からないけど。後ろ、お願い
# speaker: narrator
二人で布の両端を抱えて、人の流れに入った。前を彼女が、後ろをこちらが。間に、布が一本、橋のように渡っている。
# speaker: narrator
子どもが二人、きゃあきゃあ言いながら布の下をくぐっていった。三人目は、くぐる途中で止まって、布にぶら下がろうとした。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_date_muizz_street_034
だめだめ、それ売り物！　……じゃなかった、預かり物！
# speaker: narrator
ひときわ大きな建物の前で、彼女が急に止まった。布がぴんと張って、こちらが一歩つんのめる。
# speaker: narrator
灯りに照らされた正面を、彼女は首をそらして見上げていた。それから、自分の腕の中の布を見下ろした。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_date_muizz_street_035
ねえ。わたしたち、なんで運んでるんだろう。知らない人の布を、知らない門まで
* [「ハナーンさんに、あとで運び賃を請求しよう」 # option: first_hospital]
    # profile: playful
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_cairo_date_muizz_street_036
        笑わせないで。今、ほんとに落としそう……
        # speaker: narrator
        布の真ん中が、石畳すれすれまで垂れた。彼女はあわてて抱え直し、しばらく黙って前だけを見て歩いた。
    - else:
        # speaker: narrator
        前で、布が小刻みに揺れた。彼女が、声を殺して笑っている。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: eg_cairo_date_muizz_street_037
        運び賃は、カルカデ一杯ずつね。二人分、ちゃんと
    }
* [「嫌なら、ここで降りてもいいよ」 # option: first_quit]
    # profile: attentive
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_cairo_date_muizz_street_038
        降りてもいい、って……。わたし、そんなに嫌そうな顔してた？
        # speaker: narrator
        首を振ると、彼女は少しだけ唇をとがらせて、前に向き直った。
        # speaker: heroine
        # voice: eg_cairo_date_muizz_street_039
        降りないよ。……顔、気をつける
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_date_muizz_street_040
        降りないよ。今ここで降りたら、布の前が空いちゃう
    }
* [「なんだか、楽しいから」 # option: first_willing]
    # profile: honest
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_muizz_street_041
        楽しい、かな。わたし、半分くらいは、断れなかっただけかも
        # speaker: narrator
        彼女はそう言って、筒を抱え直した。言ったことを、自分で少し気にしているようだった。
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_date_muizz_street_042
        うん。……わたしも。知らない町で、知らない人に頼まれごとをしてるの、ちょっと誇らしい
    }
-
# speaker: narrator
# term: eg_term_bab_zuwayla
人の流れに押されながら、南へ歩いた。やがて通りの先に、両脇に塔を一本ずつ載せた、大きな門が見えてきた。ズワイラ門だ。
{ cond("seen eg_cairo_citadel_karkade"):
    # speaker: narrator
    門の手前に、赤い水の器を据えた屋台があった。
    # speaker: heroine
    # emotion: exasperated
    # voice: eg_cairo_date_muizz_street_043
    あ、カルカデ。……手がふさがってて、飲めない
}
{ cond("done eg_luxor_finale_battle"):
    # speaker: heroine
    # voice: eg_cairo_date_muizz_street_044
    ルクソールの神殿の門より、ずっと狭いね。……そのかわり、人がぎゅうぎゅう
}
# speaker: narrator
門の下の暗がりに、小さな仕立て屋があった。裸電球の下で、老人がミシンを踏んでいる。
# speaker: eg_cairo_tailor
遅い
# speaker: narrator
老人はミシンから顔も上げずに言った。それから、二人の顔を見て、布を見て、もう一度二人の顔を見た。
# speaker: eg_cairo_tailor
……ハナーンだな
# speaker: narrator
# photo: eg_album_c395 # photo_caption: 仕立て台の覆いだった
老人は筒の端をめくって、中の布を指でつまんだ。それから、鼻を鳴らした。
# speaker: eg_cairo_tailor
これは仕立ての布じゃない。わたしが春に貸した、仕立て台の覆いだ
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_date_muizz_street_045
え？　でも、明日の仕立てに間に合わないって……
# speaker: eg_cairo_tailor
返しに来たら、わたしと顔を合わせる。顔を合わせたら、裾の縫い方の言い合いの続きになる
# speaker: eg_cairo_tailor
だから、通りがかりに持たせた。……倒れたんじゃない、倒したんだろう
# speaker: eg_cairo_tailor
通りがかりを使うのは、この通りの古い悪い癖だ
# speaker: eg_cairo_tailor
あそこの病院を建てた王も、治ったら建てると誓っておいて、通りがかりの者に無理やり石を運ばせた、と昔の歴史家が書いている
# speaker: narrator
彼女は口を開けたまま、しばらく固まっていた。それから、布の筒を台に下ろして、声を出して笑った。
# speaker: heroine
# reaction: heroine,teasing_big,music
# voice: eg_cairo_date_muizz_street_046
七百年たっても、通りがかりに運ばせる人がいる……！
# speaker: eg_cairo_tailor
笑いごとか。誓いを守ったやつなら、そこにいる
# speaker: narrator
老人があごで門の上を示した。二本のミナレットが、灯りの上の暗い空に立っていた。
# speaker: eg_cairo_tailor
この門の横の牢に入れられた男が、王になったら牢を祈りと学びの場所にすると誓って、本当にやった
# speaker: eg_cairo_tailor
あの塔がそれだ。……ハナーンは、裾の始末ひとつ、直すと言って直さん
# speaker: narrator
老人は棚から、紙に包んだ服の束を下ろした。
# speaker: eg_cairo_tailor
ちょうどいい。これは仕上がった分だ。帰りに、ハナーンへ持っていってくれ
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_date_muizz_street_047
帰りも……？
* [「持って帰ろう」 # option: second_carry]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: eg_cairo_date_muizz_street_048
        ……そう言うと思った。いいけど、帰りは、そっちが前ね
        # speaker: narrator
        包みは二つあった。彼女は小さいほうを取って、こちらの少し後ろを歩いた。
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_date_muizz_street_049
        うん。行きは、前と後ろだったから……帰りは、横に並べるね
        # speaker: narrator
        包みは二つあった。一つずつ抱えて、人の流れの中を並んで歩いた。
    }
* [「どうする？」 # option: second_ask]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_cairo_date_muizz_street_050
        え、わたしが決めるの？　……えっと、じゃあ、持って帰ります。……持って帰ります
        # speaker: narrator
        二回言ってから、彼女は自分で小さくため息をついた。断りたかった顔だった。
    - else:
        # speaker: narrator
        # photo: eg_album_c399 # photo_caption: 断れた
        彼女は包みと老人の顔を見比べて、それから、ゆっくり首を横に振った。
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_muizz_street_051
        今日は、持ちません。……ハナーンさんに、自分で取りに来てくださいって、伝えてもらえますか
        # speaker: eg_cairo_tailor
        はっ。やっと断る通りがかりが来た
        # speaker: heroine
        # reaction: heroine,happy,sparkle
        # voice: eg_cairo_date_muizz_street_052
        ……断れた。断っちゃった
    }
* [「代わりに、何かもらえるなら」 # option: second_tea]
    # profile: playful
    { romance_result == "negative":
        # speaker: eg_cairo_tailor
        ハナーンのつけにしておけ
        # speaker: heroine
        # emotion: exasperated
        # photo: eg_album_c400b # photo_caption: ハナーンのつけ
        # voice: eg_cairo_date_muizz_street_053
        それ、ぜったい払ってもらえないやつ……
    - else:
        # speaker: narrator
        老人は鼻を鳴らすと、台の下の箱から、細い布の端切れを二本引き抜いた。さっきの覆いと同じ、色あせた縞の布だった。
        # speaker: eg_cairo_tailor
        運び賃だ。ハナーンのつけでな
        # speaker: narrator
        # photo: eg_album_c400 # photo_caption: 運び手の印
        彼女は一本を自分の手首に巻いて、もう一本をこちらに差し出した。
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: eg_cairo_date_muizz_street_054
        運び手の印。……帰りも、これで持てるね
    }
-
# speaker: narrator
帰り道で一度振り返ると、門の上の二本の塔が、通りの灯りを見下ろしていた。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_date_muizz_street_055
腕が、まだ布の重さを覚えてる。……明日も、ちょっと残ってそう
-> END
