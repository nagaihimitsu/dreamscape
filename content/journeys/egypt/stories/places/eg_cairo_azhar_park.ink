INCLUDE modules.ink
-> DONE

// アズハル公園の場所のファイル（2026-11-29。2026-11-30 に作り直した：REWRITE_20261130.md 4章）。デート「がれきの丘の代役」。
// 前の稿は、彼女が入口の案内の紙を読み上げていた。紙は使わない。小話は、婚約写真を撮る写真屋の口上から出す。
// 第三者：写真屋のシャリーフ（40代。架空）と、婚約した二人ヤスミーン・オマル（架空）。
//   シャリーフの欲しいもの：助手が来ない日に、光が変わる前に婚約写真を撮り終えること。客はみな、ごみの下から出た城壁を背に撮りたがる、と言う。
//   ヤスミーンとオマルは、写真機の前で板のように固い。
// 体験：彼女が自分から、助手の代わりに銀の板（光を返す板）を持つ。最初はオマルの顔にまともに当てる（笑い）。
//   光を当てられたオマルが、今日初めて板でない顔で笑う（失敗だが、謝る拍にしない。2回目の書き直し）。
//   それから、光を合わせる間だけ、二人が婚約者の「代役」として壁の前に立たされる。触れない距離のまま（人前の触れ合いは控えめ：設計 0章の5）。
// 反転：1回目の選択で決まった代役の一枚が、今日いちばんの一枚になってしまう（計画が成功しすぎて困る）。
//   その一枚を見て、婚約者の二人が、真似から始めて自分たちの形を見つける（彼女が人の問題を解く係にしない）。
// 小話はシャリーフの口上でなく、その場の出来事から：花壇を掘った庭師（架空）の手押し車のがれきと、苗木を植える手から。
// 小話：sub A1（何百年もがれきを捨てた丘。掘ったら、ごみの下から1.5kmの城壁）、sub A2（公園のお金を出した人はファーティマ朝のカリフの子孫）。
//   「カリフの骨を捨てた東のごみの丘が、この丘かもしれない」は、ハーン・ハリーリを終えたときだけの、彼女の「もしかして」（sub A2【仮定】。言い切らない）。
// 噛み合いの選択は2回：
//   1回目：代役で「もっと近く。お互いを見て」：〈半歩だけ寄る〉〈どこまでならいいか聞く〉〈変な顔で笑わせる〉
//   2回目：シャリーフが代役の写真を送ろうかと言う：〈ください〉〈消してください〉〈彼女の顔を見る〉
// 時間帯は決めていない（昼なら傾いた日の光、夜なら三脚の灯りを板で返す）。

=== eg_cairo_date_azhar_park ===
# scene: date
# title: がれきの丘の代役
# when: episodes cairo >= 1
# hint: カイロの観光を一つ終えてから
# person: eg_sherif
# background: eg_bg_cairo_azhar_park
# speaker: narrator
# term: eg_term_minaret
丘の上の公園は、町の音が一段遠かった。芝生の向こうに、城塞の丸屋根と、ミナレットがいくつも並んで見える。
{ cond("time night"):
    # speaker: narrator
    丘の下には、町の灯りが、どこまでも広がっていた。
- else:
    # speaker: narrator
    ミナレットの先が、傾いた日を受けて白く光っている。
}
# speaker: heroine
# emotion: happy
きれい……。さっきまで、あの下を歩いてたんだね
# speaker: narrator
芝生の端の、古い石の壁の前で、カメラを二台ぶら下げた男が、電話に向かって声を荒らげていた。
# speaker: narrator
そのそばで、白いドレスの若い女性と、背広の若い男性が、少し離れて立っている。どうやら、婚約の写真らしい。
# speaker: eg_sherif
# unnamed
来ない？　今日に限って？
# speaker: narrator
男は電話を切ると、ぐるりと見回して、まっすぐこちらへ歩いてきた。手に、銀色の大きな丸い板を持っている。
# speaker: eg_sherif
# unnamed
あなた。腕は、まっすぐ伸びる？
# speaker: heroine
# reaction: heroine,surprised,question
え、はい。伸び……ます
# speaker: eg_sherif
# cutin: name
シャリーフ。写真屋だ。助手が来ない。これで、光をあの人の顔に返して。五分。……いや、十分
# speaker: narrator
こちらが何か言うより先に、彼女はもう板を受け取っていた。
# speaker: heroine
# emotion: teasing
やってみたい。……こういうの、一回やってみたかったの
{ cond("time night"):
    # speaker: narrator
    三脚の上の灯りが、板の銀色に跳ね返る。
- else:
    # speaker: narrator
    傾いた日の光が、板の銀色に跳ね返る。
}
# speaker: narrator
彼女が板を傾けると、まぶしい光の輪が芝生の上を走り——背広の男性の顔に、まともに当たった。
# speaker: eg_omar
# unnamed
うわっ
# speaker: narrator
男性は目を押さえて、それから、思わず笑った。今日初めての、板でない顔だった。
# speaker: eg_sherif
今の顔！　今の、もう一回！
# speaker: eg_omar
# unnamed
……無理です
# speaker: heroine
# emotion: teasing
もう一回、当てましょうか？
# speaker: eg_sherif
当てるな！　……いや、当てるか？　いや、当てるな。もう少し左。そう。そのまま、息もしないで
# speaker: narrator
彼女は両腕で板を支えたまま、本当に息を止めた。
# speaker: narrator
そこへ、手押し車を押した年配の庭師が、婚約者の二人と壁の間を、のんびり横切っていった。荷台には、割れた煉瓦と、土のついた石のかけらが山になっている。
# speaker: eg_sherif
おじさん！　写ってる！
# speaker: eg_cairo_azhar_gardener
花壇を掘ったら、また出た。この丘は、どこを掘ってもこれだ。何百年分の、町のがれきの山だからな
# speaker: eg_cairo_azhar_gardener
その壁だって、ごみの下から出てきたんだ。掘っても掘っても、一キロ半続いた
# speaker: narrator
庭師は手押し車を止めずに、花壇のほうへ行ってしまった。
# speaker: eg_yasmine
# unnamed
……シャリーフさん。わたしたちの写真の後ろ、ごみの山なの？
# speaker: eg_sherif
昔の話だ！　今は公園だ！　……はい、笑って
# speaker: narrator
二人は笑った。板のように固い笑顔だった。シャリーフが、空を仰ぐ。
# speaker: eg_sherif
だめだ、板が二枚だ。……ちょっと、髪と服を直してきて。それから、あなたたち
# speaker: narrator
シャリーフは、銀の板を持った彼女とこちらを、壁の前に並べた。
# speaker: eg_sherif
光を合わせる間だけ、代わりに立って。婚約者の代役。ほら、もっと近く。お互いを見て
# speaker: heroine
# reaction: heroine,shy,sweat
だ、代役……？　わたしたちが？
* [半歩だけ、彼女のほうへ寄る # option: first_closer]
    # profile: bold
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: narrator
        彼女は、同じだけ、半歩下がった。
        # speaker: heroine
        # emotion: worried
        人が見てるから……ここでは、ね
        # speaker: eg_sherif
        遠ざかってどうする！
    - else:
        # speaker: narrator
        彼女は下がらなかった。板を胸の前に抱えたまま、ちらりとこちらを見上げる。
        # speaker: heroine
        # emotion: shy
        ……半歩なら。代役だから
    }
    -> shot_half
* [「どこまでなら、いい？」と小声で聞く # option: first_ask]
    # profile: attentive
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        そ、そういうの聞かれると、かえって意識しちゃう……
        # speaker: eg_sherif
        そこ、相談しない！
    - else:
        # speaker: heroine
        # emotion: smile
        ……聞いてくれるんだ。じゃあ、ここまで
        # speaker: narrator
        彼女はつま先で、砂利の上に小さな線を引いた。肩一つ分の距離だった。
        # speaker: eg_sherif
        遠い！
    }
    -> shot_line
* [変な顔をして、彼女を笑わせる # option: first_funny_face]
    # profile: playful
    # memory: eg_cairo_date_azhar_park_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        今、笑わせないで……！　板、まだ持ってるんだから
        # speaker: narrator
        板が揺れて、光の輪がシャリーフの顔を直撃した。
        # speaker: eg_sherif
        目が！
    - else:
        # speaker: narrator
        彼女が吹き出した。板の光が芝生の上で跳ねる。
    }
    -> shot_laugh

// 1回目の選択で、代役の「いちばんの一枚」の形が変わり、それを見た婚約者の二人が、自分たちの形を見つける（2回目の書き直し）。
// 半歩：寄った半歩か、下がった半歩。線：足もとの線か、照れてそっぽを向いた二人。笑い：笑った彼女か、光が入りすぎた一枚。
= shot_half
# speaker: narrator
シャッターの音が、何度か鳴った。シャリーフは、画面をのぞきこんだまま、しばらく黙っていた。
{ romance_result == "negative":
    # speaker: eg_sherif
    ……今日いちばんの一枚だ。代役の。半歩、離れたところ
- else:
    # speaker: eg_sherif
    ……今日いちばんの一枚だ。代役の。半歩、寄ったところ
}
-> yasmine_sees ->
{ romance_result == "negative":
    # speaker: eg_yasmine
    この、間があいてるのがいい。近すぎないの
    # speaker: eg_omar
    # cutin: name
    オマルです。……間なら、ぼくだって
    # speaker: narrator
    オマルは、わざわざ半歩、下がった。ヤスミーンが、こらえきれずに笑い出した。
- else:
    # speaker: eg_yasmine
    この半歩のところがいい。近づいてる途中の
    # speaker: eg_omar
    # cutin: name
    オマルです。……半歩なら、ぼくだって
    # speaker: narrator
    オマルは、ヤスミーンのほうへ、自分から半歩だけ寄った。ヤスミーンは、下がらなかった。
}
-> own_pose

= shot_line
# speaker: narrator
シャッターの音が、何度か鳴った。シャリーフは、画面をのぞきこんだまま、しばらく黙っていた。
{ romance_result == "negative":
    # speaker: eg_sherif
    ……今日いちばんの一枚だ。代役の。二人とも、そっぽを向いて、耳が赤い
    -> yasmine_sees ->
    # speaker: eg_yasmine
    照れてる……。わたしたち、照れてもいないのに
    # speaker: eg_omar
    # cutin: name
    オマルです。……照れてるよ。ずっと
    # speaker: narrator
    ヤスミーンが、初めてまっすぐオマルの顔を見た。オマルは、見られて、そっぽを向いた。
- else:
    # speaker: eg_sherif
    ……今日いちばんの一枚だ。代役の。顔じゃない。足もとだ。靴が二足と、砂利の線
    -> yasmine_sees ->
    # speaker: eg_yasmine
    線、わたしも引きたい
    # speaker: narrator
    ヤスミーンはかかとで、砂利の上に線を引いた。オマルが、わざとその線を踏んだ。
    # speaker: eg_omar
    # cutin: name
    オマルです。……踏んだら、だめだった？
    # speaker: narrator
    ヤスミーンはオマルの腕を軽く押して、それから笑った。
}
-> own_pose

= shot_laugh
# speaker: narrator
シャッターの音が、何度か鳴った。シャリーフは、画面をのぞきこんだまま、しばらく黙っていた。
{ romance_result == "negative":
    # speaker: eg_sherif
    ……光が入りすぎて、顔が分からない。分からないのに、今日いちばんの一枚だ
    -> yasmine_sees ->
    # speaker: eg_yasmine
    顔が分からないの、いい。緊張しない
    # speaker: narrator
    芝生に置いてあった銀の板を、オマルが拾い上げた。そして、まっすぐシャリーフの顔に光を当てた。
    # speaker: eg_omar
    # cutin: name
    オマルです。……仕返しです
    # speaker: eg_sherif
    目が！
    # speaker: narrator
    ヤスミーンが声を上げて笑った。光の中で、二人の顔が、もう板ではなかった。
- else:
    # speaker: eg_sherif
    ……今日いちばんの一枚だ。代役の。笑ってる彼女と、それを見てる顔
    -> yasmine_sees ->
    # speaker: eg_yasmine
    わたし、今日、笑ってる写真が一枚もない
    # speaker: narrator
    オマルは少し考えて、それから、さっきこちらがしたのと同じ、変な顔をした。
    # speaker: eg_omar
    # cutin: name
    オマルです。……こう？
    # speaker: narrator
    ヤスミーンが、声を立てて笑った。
}
-> own_pose

= yasmine_sees
# speaker: narrator
戻ってきたヤスミーンが、画面をのぞきこんだ。
# speaker: eg_yasmine
# cutin: name
ヤスミーンです。……わたし、これがいい
->->

= own_pose
# speaker: eg_sherif
それだ。……今度は、本物の「それだ」だ
# speaker: narrator
シャッターの音が鳴った。今度の二人は、代役の真似から始めて、途中から、自分たちの顔になっていた。
# speaker: narrator
花壇のほうで、さっきの庭師が、苗木の根もとに土をかけていた。がれきをよけて、少しずつ。
# speaker: eg_cairo_azhar_gardener
この公園の金を出したのは、昔この町を造ったカリフたちの子孫だそうだ。……だから、がれきの上でも丁寧に植えろと、うるさく言われる
{ cond("episode eg_cairo_main_khan_el_khalili"):
    # speaker: heroine
    # emotion: worried
    ……マフムードさんが言ってた。カリフたちの骨は、町の東のごみの丘に捨てられた、って
    # speaker: heroine
    もしかして、この丘だったりして。……そう書いてあるのを見たわけじゃないけど
    # speaker: eg_cairo_azhar_gardener
    骨？　わたしが掘るのは、苗木の穴だけだ
    # speaker: eg_sherif
    そんな話、婚約の客の前でするな！
}
# speaker: eg_sherif
そうだ。代役の写真、送ろうか。番号をくれれば
* [「ください」 # option: second_take]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,question
        え、欲しいの？　……代役の写真なのに
        # speaker: narrator
        彼女は、そう言ってから、送り先の番号を言うこちらの口もとを、黙って見ていた。
    - else:
        # speaker: heroine
        # emotion: shy
        ……わたしにも、送ってね。待ち受けにはしないけど
    }
* [「消してください」 # option: second_delete]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        ……消しちゃうんだ。ちょっとだけ、いい写真だったのに
        # speaker: narrator
        シャリーフが消すボタンを押すのを、彼女は最後まで見ていた。
    - else:
        # speaker: heroine
        # emotion: smile
        うん。あれは、ヤスミーンさんたちの写真の、練習だもんね
    }
* [彼女の顔を見る # option: second_look_her]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        わたしに決めさせるの？　……じゃあ、いらない。ずるいから
    - else:
        # speaker: heroine
        # emotion: smile
        じゃあ、一枚だけ。……同じほうを見てるのだけ、ください
    }
-
# speaker: narrator
撮り終えたヤスミーンとオマルが、壁の前で、さっきの一枚をのぞきこんで笑っている。
# speaker: heroine
# emotion: smile
知らない二人の婚約写真に、わたしたちの真似が混ざっちゃった
# speaker: heroine
# emotion: teasing
……何百年かして、誰かがこの丘を掘ったら、首をかしげるかもね。この二人の最初の一枚、どうして他人なんだろう、って
-> END
