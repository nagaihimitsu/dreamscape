INCLUDE modules.ink
-> DONE

// カイロの出発（ルクソールへ。南行きの夜行列車）と、ルクソールからカイロへ戻った朝。どれも時点の差しこみ（# at: depart cairo・arrive cairo）。
// 2026-12-20 に短くした：駅の推理クイズ・列車のなぞなぞ・席の種類の細かい分かれ道をやめ、列車の夜は「手紙を灯りに透かす」と「真夜中に止まる」の二つにした。
// 出発の時点の番（小さいほど先）：-5 手紙を初めて読む夜（宿のファイル。まだ読んでいないとき）／2回目からの出発 → -4 宿の支配人と切符 → -1 ホームと列車の夜。
// 運賃（2人分、EGP）：寝台 2人で1室 11,845／夜行の座席 8,080（調査 research/egypt-luxor-transport-20261129/README.md の B3）。
// どちらも払えないときだけ、宿の支配人が宿の名前で押さえておいた座席で、払わずに乗れる。
// 座席を選んだときは、フラグ eg_cairo_train_class_seat を立てる（初めての列車の夜の書き分けが読む）。

// 【出発・初めて（1）宿】宿の支配人の見送りと、切符の席選び。駅へ向かう所で終える。
=== eg_cairo_depart_first_hotel ===
# scene
# at: depart cairo
# priority: -4
# when: not seen eg_cairo_depart_first
# person: eg_cairo_hotel_manager
# background: eg_bg_cairo_hotel
# speaker: narrator
宿を出る前に帳場へ寄ると、支配人が宿帳の新しい行に「ルクソール」と書いた。
# speaker: eg_cairo_hotel_manager
お部屋は、お戻りになる朝まで、このままにしておきます
# speaker: narrator
{heroine_name}は、胸のバッグの中を確かめた。バッグの口から、舟の帆の先が少しだけのぞいている。
# speaker: heroine
# emotion: smile
夜行列車の切符の取り方、支配人さんに教わったの。どの席にする？
{ cond("money >= 8080"):
    -> tickets
- else:
    -> reserved_seats
}
= tickets
* [寝台車。二人で一部屋 # option: standard_twin]
    # money: -11845
    # speaker: heroine
    # emotion: happy
    二人で一部屋だね。うん、寝台車って、一度乗ってみたかったんだ
    -> leave
* [座席だけの夜行列車 # option: night_seat]
    # money: -8080
    # set: eg_cairo_train_class_seat
    # speaker: heroine
    # emotion: smile
    座ったまま一晩か。うん、いいと思う。浮いたお金で、ルクソールで何かおいしいものを食べよう
    -> leave
= reserved_seats
# speaker: heroine
# reaction: heroine,worried,sweat
あれ……今の旅行予算じゃ、どの席の切符も買えない
# speaker: narrator
彼女が手帳の数字とにらめっこしていると、帳場の向こうで支配人が小さく咳ばらいをした。
# speaker: eg_cairo_hotel_manager
失礼いたしました。お話が聞こえてしまいまして
# speaker: eg_cairo_hotel_manager
当館では毎晩、夜行列車の座席を二つ、宿の名前で押さえております。お代は宿の積み立てから出しますので、お支払いはいりません
* [「ありがとうございます。使わせてください」 # option: manager_seats]
    # set: eg_cairo_train_class_seat
    # speaker: eg_cairo_hotel_manager
    お返しは、わたくしにではなく、いつかどこかで困っている、どなたかにしてさしあげてください
    # speaker: heroine
    # emotion: smile
    借りができちゃった。返す相手が支配人さんじゃないなんて、ちょっと不思議だね
    -> leave
= leave
# speaker: narrator
支配人は宿帳を閉じると、二人が出ていくまで、玄関の扉を押さえていてくれた。
# speaker: eg_cairo_hotel_manager
どうぞ、静かな旅になりますように。……できれば、ですが
-> END

// 【出発・初めて（2）ホームと列車の夜】
// ①ホーム。ハーゼムとラシードは、後から出るいちばん安い夜行で追ってくる。ハーゼムが手紙を彼女に預ける（品物 eg_cairo_letter は頭の # on_done:）。
// ②列車の夜。彼女の案内の本の「太陽の舟は二隻でひと組」から、手紙を灯りに透かす（ミニゲーム letter_light）。「並べて」「底を見なさい」が読める。
//   → ルクソールでの目当て（もう一艘の下り舟を見つけて、二艘を並べて底を見る）が決まる。読みの後の3択は、どれも正解にしない。
// ③真夜中、列車が暗がりで止まる。本の真夜中のページの大蛇アポピス（太陽の舟を砂に乗り上げさせる）と、槍で突くセト。噛み合いの3択。
// ④寝る前（寝台の二人部屋／座席）。
=== eg_cairo_depart_first ===
# scene
# at: depart cairo
# priority: -1
# when: flag eg_letter_read_1
# on_done: item eg_cairo_letter
# person: eg_hazem
# person: eg_rashid
# background: eg_bg_cairo_station
# speaker: narrator
# term: eg_term_upper_egypt
カイロの上エジプト駅のホームに、南へ向かう夜行列車が入っていた。
# speaker: narrator
列車の扉の前で、ハーゼムが封筒を両手で持って立っていた。その後ろで、ラシードが発車時刻の表示を、値札でも見るような目で眺めている。
# speaker: heroine
# reaction: heroine,surprised,question
二人とも、この列車に乗るんですか？
# speaker: eg_hazem
まさか。この列車は、ぼくの一週間の稼ぎより高いんだよ。ぼくらは、このあとに出る、いちばん安い夜行で追いかける
# speaker: heroine
ラシードさんも、ルクソールへ？
# speaker: eg_rashid
二艘がそろう所を、この目で見ておきたい。見るだけなら、金はかからん
# speaker: eg_rashid
寝台の料金は、運んでもらう値段ではない。眠るための値段だ。わたしは、眠ることに金は払わない
# speaker: eg_hazem
ばあちゃんも言ってたよ。「あの人は、眠ることまで値切る」って
# speaker: narrator
ハーゼムは、持っていた封筒を、{heroine_name}の前に突き出した。
# speaker: eg_hazem
これ、預かってて。ぼくが持ってたら、座席の夜行で、たぶん枕にしちゃうから
# speaker: heroine
# emotion: surprised
……おばあさまの手紙を、わたしが？
# speaker: eg_hazem
ばあちゃんの手紙だからだよ。よだれなんかつけたら、ばあちゃんが化けて出る
# speaker: eg_rashid
出るだろうな。あれは、そういう女だった
# speaker: narrator
{heroine_name}は封筒を受け取ると、舟が入っているのと同じ、胸のバッグにしまった。
# speaker: narrator
# se: whistle
発車の笛が鳴った。
# speaker: eg_hazem
ルクソールで会おう！　カイロ一の案内人は、ルクソールでも一番だから！
# speaker: eg_rashid
それは、ルクソールの案内人が決めることだ
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
# leave: eg_rashid
列車が動きだした。ホームの二人は、すぐに駅の灯りの向こうで小さくなった。
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: narrator
    座席の車両は、もう明かりが暗くしてあった。前の席から、誰かの寝息が聞こえる。
    # speaker: heroine
    # emotion: teasing
    ……修学旅行の夜行バスを思い出しちゃう。先生が見回りに来たら、寝たふりね
- else:
    # speaker: narrator
    個室に、乗務員が夕食の盆を運んできた。窓の外は、もう真っ暗だ。
    # speaker: heroine
    # emotion: happy
    寝台車で晩ごはんだ。……動く部屋で食べるごはんって、なんだか不思議
}
# speaker: narrator
しばらくして、{heroine_name}は小さな灯りをつけて、鞄から本を一冊出した。
# speaker: heroine
# emotion: teasing
カイロの本屋さんで買ったの。王家の谷のお墓の案内の本。……ルクソールで知ったかぶりをするためにね
# speaker: heroine
# term: eg_term_solar_boat
# exhibit: eg_exhibit_cairo_train_amduat_boat
ねえ、見て。昔のエジプトの人は、太陽は舟に乗って空を渡るって考えたんだって。しかも、舟は二隻あるの
# speaker: heroine
# emotion: serious
昼の空を行く昼の舟と、夜の地下を行く夜の舟。……二隻で、ひと組
# speaker: narrator
彼女の指が、ページの上で止まった。それから、その手が胸のバッグに伸びた。
# speaker: heroine
……「二つ」「そろえて」。手紙の、お茶で茶色くにじんだ所。あそこを、まだちゃんと見てない
# speaker: narrator
彼女は封筒からにじんだ便せんを出して、灯りにかざした。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ほら、インクは消えてるのに、ペンで押した跡がうっすら残ってる
# speaker: heroine
灯りに透かすと、へこんだ所だけ光るの。……一緒に探して
# speaker: narrator
# minigame: letter_light auto both_read
列車が揺れるたびに、灯りの輪が、便せんの上を行ったり来たりした。
* [灯り：二つとも、自分が先に見つけた # option: both_read]
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    二つとも……！　わたし、まだ一つ目を探してたのに。目、よすぎない？
* [灯り：一つは自分が、一つは彼女が先に見つけた # option: one_read]
    # speaker: heroine
    # reaction: heroine,teasing,music
    一つずつだね。……でも、ちょっとだけ、わたしのほうが早かったよ
* [灯り：二つとも、彼女が先に見つけた # option: her_read]
    # speaker: heroine
    # reaction: heroine,teasing,music
    二つとも、わたしの勝ち。……でも、灯りを持ってるほうが有利だから、ずるいか
-
# speaker: narrator
# letter: letter
並べて
# speaker: narrator
# letter: letter
底を見なさい
# speaker: heroine
# emotion: serious
「二つそろえて」「並べて」「底を見なさい」。……つながった
# speaker: heroine
二艘の舟を並べて、底を見るんだ。だから、もう一艘が要るんだね。ルクソールの船長さんが買った、下り舟
* [「ルクソールで、下り舟を探そう」 # option: find_down_boat]
    # rel: spark +1
    # speaker: heroine
    # emotion: happy
    うん。観光のついでに、舟探しだね。……ついでのほうが大きくなりそうだけど
* [「ハーゼムには、明日このことを話そう」 # option: tell_hazem]
    # speaker: heroine
    # emotion: smile
    うん。ハーゼムさんのおばあさまの手紙だもんね。……でも今夜、先に読んじゃったのは、二人だけの内緒ね
* [「君は、この手紙をどう読む？」 # option: her_reading]
    # rel: trust +1
    # speaker: heroine
    # emotion: serious
    「金は」って書いてあるのに、「取り出せ」とは、どこにも書いてないの。書いてあるのは「そろえて」「並べて」「見なさい」だけ
    # speaker: heroine
    ……ナビーラさんは、孫に何を見せたかったんだろうね
-
# speaker: narrator
彼女は便せんを封筒に戻し、舟と並べて、胸のバッグにしまった。
-> midnight
= midnight
# speaker: narrator
灯りを消して、しばらくしたころだった。長いきしみの音がして、列車が止まった。駅ではない。
# ambience: stop
# quiet: line
# speaker: narrator
車輪の音が消えると、急に静かになった。窓の外には、灯り一つない畑が暗く広がっている。
# speaker: heroine
# emotion: serious
……真夜中だね
# speaker: narrator
彼女は、閉じかけていた本をもう一度開いた。
# speaker: heroine
# term: eg_term_apep
# exhibit: eg_exhibit_cairo_train_amduat_apep
この本、真夜中のページもあるの。太陽の舟の行く手に、長い蛇がいるでしょ。大蛇のアポピス。川の水をぜんぶ飲みこんで、舟を砂の上に乗り上げさせるんだって
# speaker: heroine
# reaction: heroine,teasing,question
……もしかして今、この列車も、砂に乗り上げてない？
* [「槍を持って、列車の前でアポピスを追い払ってくる」 # option: spear]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        槍なんて、どこにあるの。……歯ブラシで戦うの？
        # speaker: heroine
        座ってて。アポピスと戦うのは、もっと大きくて、もっと乱暴な神さまの仕事なの
    - else:
        # speaker: narrator
        彼女は本で口もとをかくして、肩を揺らして笑った。
        # speaker: heroine
        # emotion: teasing
        じゃあ、わたしは呪文の係ね。舟の先に立って、呪文で舟を前に進めるの
    }
* [「アポピスも、夜食の時間なんじゃない？」 # option: supper]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        アポピスの味方をするの？　太陽が止まったら、朝も来ないし、朝ごはんも来ないんだよ
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        真夜中に、川の水を一気飲み。……喉がかわいてたのかな
        # speaker: heroine
        わたし、アポピスのこと、ちょっと好きになってきた
    }
* [「列車が動くまで、続きを読んで」 # option: read_on]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        わたしだけ働かせる気？　……まあ、読むけど。わたしが読みたいからね
    - else:
        # speaker: heroine
        # emotion: shy
        ……うん。「読んで」って言われるの、ちょっとうれしい
        # speaker: narrator
        彼女は灯りのほうへ、本を少しかたむけた。
    }
-
# speaker: heroine
# term: eg_term_set
# exhibit: eg_exhibit_cairo_train_amduat_apep
続きはね、セトっていう力持ちの神さまが、槍で蛇を突くの。飲みこんだ水をぜんぶ吐き出させて、それで舟は、また進める
# ambience: eg_amb_night_train
# shake: small
# speaker: narrator
その時、がくん、と床が揺れた。列車が、ゆっくり動きだした。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……刺した。今、セトが刺した！
{ cond("flag eg_cairo_train_class_seat"):
    -> seat_night
- else:
    -> twin_room
}
= twin_room
# speaker: narrator
壁ぎわには、上と下の二段の寝台ができていた。
# speaker: heroine
# emotion: happy
上の段は、わたしね。寝台のはしご、一回登ってみたかったの
# speaker: narrator
彼女は上の段に上がって、カーテンから顔だけ出した。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……もう少し話したくて、下の段まで行こうかなって、今ちょっと思った。でも、今日はここまでね
    # speaker: heroine
    カーテン、閉めるね。おやすみ。……朝、ルクソールで会おうね
- else:
    # speaker: heroine
    # emotion: smile
    カーテン、閉めるね。……おやすみなさい
}
# speaker: narrator
線路の継ぎ目を通る音が、ことん、ことん、と規則正しく続いた。
-> END
= seat_night
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    肩を借りたいけど……ここではやめとく。まわりの人が起きちゃうから
    # speaker: heroine
    着いたら、起こしてね
- else:
    # speaker: heroine
    # emotion: teasing
    寝顔、見ないでね。……おやすみなさい
}
# speaker: narrator
彼女は帽子を脱いで膝にのせると、窓に頭をあずけた。暗い窓の外を、ときどき小さな駅の灯りが流れていった。
-> END

// 【出発・2回目から】宿の支配人と切符、短い列車の夜（毎回流れる）。
=== eg_cairo_depart_again ===
# scene
# at: depart cairo
# priority: -5
# when: seen eg_cairo_depart_first
# repeat: always
# until: started eg_cairo_epilogue
# background: eg_bg_cairo_hotel
# speaker: narrator
帳場で、支配人が宿帳に、また「ルクソール」と書いた。
# speaker: eg_cairo_hotel_manager
お部屋は、このままにしておきます。……南でも、どうぞ静かな旅になりますように
# speaker: heroine
# emotion: smile
また切符を頼んでくるね。今度は、どの席にする？
{ cond("money >= 8080"):
    -> tickets
- else:
    -> reserved_seats
}
= tickets
* [寝台車。二人で一部屋 # option: standard_twin]
    # money: -11845
    # speaker: heroine
    # emotion: teasing
    うん。上の段は、わたしね
    -> twin_night
* [座席だけの夜行列車 # option: night_seat]
    # money: -8080
    # speaker: heroine
    # emotion: smile
    座席で一晩だね。夜行には、もう慣れたよ。……たぶん
    -> seat_night
= reserved_seats
# speaker: heroine
# reaction: heroine,worried,sweat
あれ……今の旅行予算じゃ、どの席の切符も買えないや
# speaker: eg_cairo_hotel_manager
当館が毎晩押さえている座席が二つ、空いております。お代はいりません。お返しは、いつか、どこかのどなたかに
* [「お借りします」 # option: manager_seats]
    # speaker: heroine
    # reaction: heroine,shy,sweat
    返さなきゃいけない借りが、また増えちゃった
    -> seat_night
= twin_night
# background: eg_bg_cairo_station
# speaker: narrator
# leave: eg_cairo_hotel_manager
# term: eg_term_upper_egypt
上エジプト駅に着くと、南へ向かう夜行列車が、もうホームに入っていた。
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
個室の寝台に上がると、{heroine_name}は上の段のカーテンから顔だけ出した。
# speaker: heroine
# emotion: smile
おやすみ。朝には、ルクソールだね
-> END
= seat_night
# background: eg_bg_cairo_station
# speaker: narrator
# leave: eg_cairo_hotel_manager
上エジプト駅に着くと、南へ向かう夜行列車が、もうホームに入っていた。
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
# speaker: narrator
座席に落ち着くと、{heroine_name}は帽子を脱いで膝にのせ、窓に頭をあずけた。
# speaker: heroine
# emotion: smile
ルクソールに着いたら、起こしてね。……今度は、わたしのほうが先に起きるかもしれないけど
-> END

// 【カイロへ戻った朝】ルクソールをクリアして、初めてカイロへ戻った朝。一度だけ。
// 支配人は、ロビーが静かだった数日を「静かすぎて、少し、さびしゅうございました」と白状しかけて、取り消す。
// パン屋は自分の話をしない。ベルを、いつもは一度のところ、二度鳴らす。支配人の訳は「お帰りなさいませ」。
=== eg_cairo_return_morning ===
# scene
# at: arrive cairo
# priority: -1
# when: city luxor
# person: eg_cairo_hotel_manager
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
北行きの夜行列車を降りて、まだ眠っている大通りを抜け、宿の扉を押した。
# speaker: narrator
ロビーの扇風機は、出かけた日と同じ速さで回っていた。
# speaker: eg_cairo_hotel_manager
お帰りなさいませ。お部屋は、そのままにしてございます
# speaker: eg_cairo_hotel_manager
お留守のあいだ、ロビーは、たいへん静かでございました
# speaker: heroine
# emotion: teasing
よかったですね。夜は静かなのがいちばんですもんね
# speaker: eg_cairo_hotel_manager
はい。……静かすぎて、少し、さびしゅうございました
# speaker: heroine
# reaction: heroine,surprised,question
……今、なんて？
# speaker: eg_cairo_hotel_manager
いえ。今のは、聞かなかったことにしてくださいませ
# speaker: narrator
# term: eg_term_bread_bicycle
表で、自転車のベルが鳴った。戸口で、パン屋の男が大きな籠を下ろしている。
# speaker: narrator
男は彼女の顔を見ると、籠のいちばん上の一枚を、黙って彼女の手にのせた。それから自転車にまたがって、走りだした。
# speaker: narrator
角を曲がる前に、ベルがもう一度鳴った。
# speaker: eg_cairo_hotel_manager
……おや。あの方は、毎朝、ベルを一度しか鳴らしません。二度鳴らしたのは、初めてでございます
# speaker: heroine
二度鳴らすのは、どういう意味なんですか
# speaker: eg_cairo_hotel_manager
さあ。……当館では、「お帰りなさいませ」と訳しておきます
# speaker: narrator
{heroine_name}は、焼きたての一枚を両手で持ったまま、しばらく戸口を見ていた。
# speaker: heroine
# emotion: happy
……ただいま
-> END
