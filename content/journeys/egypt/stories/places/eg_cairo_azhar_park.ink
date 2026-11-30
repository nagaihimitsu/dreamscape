INCLUDE modules.ink
-> DONE

// アズハル公園の場所のファイル（2026-11-29。2026-11-30 に作り直した：REWRITE_20261130.md 4章）。デート「がれきの丘の代役」。
// 前の稿は、彼女が入口の案内の紙を読み上げていた。紙は使わない。小話は、婚約写真を撮る写真屋の口上から出す。
// 第三者：写真屋のシャリーフ（40代。架空）と、婚約した二人ヤスミーン・オマル（架空）。
//   シャリーフの欲しいもの：助手が来ない日に、光が変わる前に婚約写真を撮り終えること。客はみな、ごみの下から出た城壁を背に撮りたがる、と言う。
//   ヤスミーンとオマルは、写真機の前で板のように固い。
// 体験：彼女が自分から、助手の代わりに銀の板（光を返す板）を持つ。最初はオマルの顔にまともに当てる（笑い）。
//   それから、光を合わせる間だけ、二人が婚約者の「代役」として壁の前に立たされる。
//   見つめ合え、と言われて、彼女が自分でポーズを変える：二人で同じほうを見る。触れない距離のまま（人前の触れ合いは控えめ：設計 0章の5）。
// 反転：代役の写真が、今日いちばんの一枚になってしまう（計画が成功しすぎて困る）。オマルがすねる。彼女が謝る（代償）。
//   最後に二人の形を見つけるのはオマル本人で、彼女ではない（ヒロインが人の問題を解く係にしない）。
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
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
ごめんなさい！　そっちじゃなくて、花嫁さんのほう……！
# speaker: eg_sherif
まだ花嫁じゃない。婚約だ。……もう少し左。そう。そのまま、息もしないで
# speaker: narrator
彼女は両腕で板を支えたまま、本当に息を止めた。
# speaker: eg_sherif
この壁が人気なんだ。客はみんな、ここで撮りたがる
# speaker: eg_sherif
この丘は、何百年も、町で壊した物のがれきを捨ててきた山だった。公園にしようと掘ったら、ごみの下から、この壁が出てきた。一キロ半も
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
        彼女が吹き出した。板の光が芝生の上で跳ねる。シャッターの音が、続けて鳴った。
        # speaker: eg_sherif
        それだ！　……いや、代役で「それだ」じゃ困るんだが
    }
-
# speaker: heroine
# emotion: serious
シャリーフさん。見つめ合うの、なしでもいいですか
# speaker: narrator
返事を待たずに、彼女は壁の前で向きを変えた。城塞のほうを向いて、こちらの隣に、肩が触れない距離で立つ。
# speaker: heroine
こっち。……二人で、同じほうを見るの
# speaker: narrator
並んで、城塞の丸屋根を見た。シャッターの音が、何度か鳴った。
# speaker: narrator
シャリーフは、カメラの画面をのぞきこんだまま、しばらく黙っていた。
# speaker: eg_sherif
……今日いちばんの一枚だ。代役の
# speaker: narrator
戻ってきたヤスミーンが、画面をのぞきこんだ。
# speaker: eg_yasmine
# cutin: name
ヤスミーンです。……わたし、これがいい。このポーズがいい
# speaker: eg_omar
# cutin: name
オマルです。……それ、他人の写真だろ
# speaker: eg_omar
見つめ合うのが嫌だったなら、最初から言えばいい
# speaker: heroine
# reaction: heroine,surprised,sweat
ち、違うんです。見つめ合うのが嫌とかじゃなくて、わたしが勝手に——
# speaker: eg_omar
いいよ。どうせ、ぼくは板だ
# speaker: narrator
彼女は、さっきまで持っていた銀の板を、そっと芝生に置いた。
# speaker: heroine
# emotion: serious
ごめんなさい。余計なことをしました
# speaker: narrator
オマルは何か言いかけて、やめた。それから、丘の下の町を、しばらく眺めていた。
# speaker: eg_omar
……あっちが、ぼくの家の方角。あっちが、きみの
# speaker: narrator
オマルは、遠くの二つの方角を、両手で指さした。ヤスミーンが、その真ん中を見る。
# speaker: eg_omar
真ん中を見る。……二人で、真ん中
# speaker: eg_sherif
それだ。……今度は、本物の「それだ」だ
# speaker: narrator
シャッターの音が鳴った。今度の二人は、板ではなかった。
# speaker: narrator
シャリーフはカメラを下ろすと、急に口が軽くなった。
# speaker: eg_sherif
この公園を造るお金を出した人は、昔この町を造ったカリフたちの子孫なんだそうだ。だから、客には「カリフの丘」と言っている
{ cond("episode eg_cairo_main_khan_el_khalili"):
    # speaker: heroine
    # emotion: worried
    ……マフムードさんが言ってた。カリフたちの骨は、町の東のごみの丘に捨てられた、って
    # speaker: heroine
    もしかして、この丘だったりして。……そう書いてあるのを見たわけじゃないけど
    # speaker: eg_sherif
    # reaction: heroine,exasperated,sweat
    そんな話、婚約の客の前でするな！
    # speaker: heroine
    しません。……でも、もしそうなら、子孫が、骨の丘を緑の丘にしたことになるなって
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
撮り終えた三人が、壁の前で荷物をまとめている。ヤスミーンが、こちらに小さく手を振った。
# speaker: heroine
# emotion: smile
がれきの丘で、知らない人の婚約の代役。……今日のこと、誰に話しても、信じてもらえなさそう
-> END
