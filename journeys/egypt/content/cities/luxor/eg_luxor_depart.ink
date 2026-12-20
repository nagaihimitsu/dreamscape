INCLUDE modules.ink
-> DONE

// ルクソールの出発の差しこみ（北行きの夜行列車でカイロへ）。どれも # at: depart luxor。2026-12-20 に短くした（ホームの推理クイズはやめた）。
// 出発の時点は、ルクソールを発つたびに開く（行き来できる都市）。並び：
//   -4 eg_luxor_depart_again     2回目からの出発（eg_luxor_depart_first を見た後、毎回）。運賃を払う。
//   -3 eg_luxor_depart_first     初めての出発（一度だけ）。運賃を払う。
//   -2 eg_luxor_depart_rashid    ルクソールのクリアの後の、最初の出発（一度だけ）。足をくじいたラシードが、はじめて寝台を買う。
// again を first より前に置くのは、初めての出発で first が終わった後に again が続けて流れないため。
// 運賃（2人分、EGP）：寝台 2人で1室 11,845／夜行の座席 8,080（カイロの出発と同じ）。
// どちらも払えないときだけ、払わずに乗れる選択肢が出る（彼女が念のため、帰りの座席を二人分押さえていた）。

// 【出発】初めてルクソールを発つ夕方。ルクソール駅のホーム。
=== eg_luxor_depart_first ===
# scene
# at: depart luxor
# priority: -3
# background: eg_bg_luxor_station
# speaker: narrator
ルクソール駅。北へ向かう夜行列車を待つ人で、ホームが少しずつ埋まっていく。
# speaker: heroine
帰りの切符、まだ決めてなかったね。値段は、行きと同じだよ。……どっちにする？
{ cond("money >= 8080"):
    -> fares
- else:
    -> kept_seat
}
= fares
* [「寝台に、二人で一部屋」 # option: standard_shared]
    # money: -11845
    # speaker: heroine
    # emotion: smile
    下の段、わたしでいい？　窓が近いから。……上の段で寝相が悪くても、知らないふりしてあげる
* [「座席の列車にしよう」 # option: seat]
    # money: -8080
    # speaker: heroine
    # emotion: smile
    座ったまま一晩かあ。……でも、窓の外の灯りを、ずっと数えていられるね
- -> platform
= kept_seat
# speaker: narrator
画面の値段を見ていた{heroine_name}の指が、止まった。今の旅行予算では、どちらの席も買えない。
# speaker: heroine
# emotion: teasing
……実はね。行きの切符を取ったとき、念のため、帰りの座席も二人分、押さえておいたの。使わずに済んだら、黙ってるつもりだった
* [「その座席で帰ろう」 # option: kept_seat]
    # speaker: heroine
    # emotion: smile
    うん。座ったまま一晩だけど……窓の外の灯りを、一緒に数えようね
- -> platform
= platform
# speaker: narrator
# se: whistle
ホームの端で、駅員が笛を短く吹いた。列車は、少し遅れて入ってくるらしい。
# speaker: heroine
# emotion: smile
川を下る舟と同じ向きだね。……北へ帰る列車
-> END

// 【出発】2回目からルクソールを発つ夕方（毎回）。短く、運賃だけ。
=== eg_luxor_depart_again ===
# scene
# at: depart luxor
# priority: -4
# when: seen eg_luxor_depart_first
# repeat: always
# background: eg_bg_luxor_station
# speaker: narrator
ルクソール駅。北へ向かう夜行列車を待つ人で、ホームが埋まっていく。
# speaker: heroine
# emotion: smile
また、このホームだね。……切符、今度はどうする？
{ cond("money >= 8080"):
    -> fares
- else:
    -> kept_seat
}
= fares
* [「寝台に、二人で一部屋」 # option: standard_shared]
    # money: -11845
    # speaker: heroine
    下の段、わたしでいい？　窓が近いから
    -> END
* [「座席の列車にしよう」 # option: seat]
    # money: -8080
    # speaker: heroine
    窓側、今夜はあなたに譲るね
    -> END
= kept_seat
# speaker: heroine
# emotion: teasing
帰りの座席なら、押さえてあるよ。……念のため、いつも取っておくの
* [「その座席で帰ろう」 # option: kept_seat]
    # speaker: heroine
    # emotion: smile
    うん。わたしの「念のため」、けっこう役に立つでしょ
    -> END

// 【出発】ルクソールのクリアの後の、最初の北行き（一度だけ）。乗る前の切符の窓口。
// カイロのホームで「眠ることに金は払わない」と言ったラシードが、神殿から宿まで歩いて足をくじき（ルクソールのエピローグ）、はじめて寝台を買う。
// 値段に一ポンドも上乗せしない人が、窓口で値段を聞かずに払う（「今夜は、足の言い値で払う」）。けがは軽い扱いにする。
// 選択肢の3つは、どれも正解にしない。
=== eg_luxor_depart_rashid ===
# scene
# at: depart luxor
# priority: -2
# when: city luxor
# person: eg_rashid
# sources: none
# background: eg_bg_luxor_station
# speaker: narrator
列車を待つ間に駅舎へ戻ると、切符の窓口の前に、杖をついた白い口ひげの老人がいた。右の足首に、白い布がぐるぐる巻いてある。
# speaker: heroine
# emotion: teasing
ラシードさん。足との交渉は、どうなりました？
# speaker: eg_rashid
# term: eg_term_pound
……足の勝ちだ。一晩たっても、一ポンドもまけようとせん。わたしに似て、頑固な足だ
# speaker: eg_rashid
寝台を一つ。カイロまでだ
# speaker: narrator
窓口の係が値段を言いかけると、ラシードは手のひらを上げて止めた。
# speaker: eg_rashid
# term: eg_term_haggling
値段は言わなくていい。聞けば、値切りたくなる。今夜は、足の言い値で払う
# speaker: heroine
# reaction: heroine,surprised,question
「眠ることに金は払わない」って、カイロの駅で言ってましたよね？
# speaker: eg_rashid
今夜眠りたがっているのは、足だ。わたしではない。わたしの頭は、窯のなぞなぞで忙しい
* [「乗り口まで、肩を貸しましょうか」 # option: offer_shoulder]
    # rel: trust +1
    # speaker: eg_rashid
    いらん。……と言いたいが、乗り口の段のところだけ借りよう。貸し賃は言うなよ。値切りたくなる
    # speaker: heroine
    # emotion: smile
    ただです。これなら、値切りようがないでしょう？
* [「足の言い値は、高くつきましたね」 # option: tease_walk]
    # speaker: eg_rashid
    タクシー代をただにした代わりに、寝台代を払っておる。計算は、どこかで合っているはずだ
    # speaker: heroine
    # reaction: heroine,teasing,music
    合ってない気がします
* [隣の彼女と、顔を見合わせる # option: look_at_her]
    # rel: affection +1
    # speaker: narrator
    {heroine_name}も、こちらを見ていた。口もとが、笑うのをこらえて震えている。
    # speaker: eg_rashid
    何をこそこそ笑っておる。……笑うなら、ナビーラのように堂々と笑え
-
# speaker: eg_rashid
ナビーラがもし見ていたら、わたしが寝台に金を払うのを、四十年分笑うだろう。……今夜は、笑わせておいてやる
# speaker: narrator
ラシードは杖をつきながら、寝台車が止まるホームの先のほうへ歩いていった。足音は、思ったより軽かった。
-> END
