// 【任意：会話の手がかりと時点の推理クイズ】【場所のファイル】見本の停留所（stories/places/<接頭辞>_<都市ID>_<場所>.ink）。見本の停留所と人物は架空。
// - この1本に、時点に置く推理クイズB（時点のクイズ）を書く。観光地 mihon_coach_stop（tourism/catalog.json）は地図の出来事を持たず、
//   観察も案内もない（observation: false）。このクイズは progression/journey.json の storyBattles にも、travel の出来事にも書かない
//   （地図から始めると時点の外で開き、保存を読み込めなくなるので、ビルドが止める）。
// - 頭の # at: epilogue mihon と # priority: -3 で、都市のエピローグの時点の手番として、エピローグの前（-2・-1 の場面より先）に流れる。
//   置ける時点は今は depart（出発）と epilogue（エピローグ）だけ。形式は推理のある B・C だけ。頭に # then: は書けない。
// - # when: は、番が来たときに調べる条件（# at: のないクイズの # when: は、地図に出る条件）。手がかり smp_obs_mihon_coach_bell は、
//   時計塔の鐘の会話で「下から見上げておく」を選ぶと手がかり帳に入る（その選択肢の # clue:）。持っていなければ、このクイズは流れない。
// - # repeat: を書かなければ once（一度遊んだクイズは、もう流れない）。会話の選択肢の札と頭の # on_done: は最初の1回だけ当たる。
//   頭の # on_done: はお金を減らせない（払いは選択肢の # money: に書く）。
// - 結果の画面の出口は「先へ進む」。押すと、エピローグの時点の次の手番（-2・-1 の場面、エピローグ）へ続く。
// - 書き方は特殊戦B（朝市）と同じ：主張は手伝いの knot <バトル>_claim、追及は <バトル>_press。
// - この部分を外すときは、このファイルごと外す（README の「任意の部分」）。
INCLUDE modules.ink
-> DONE

::: landmark mihon_coach_stop
name: 見本の停留所
description: 時計塔の下にある、乗合馬車の架空の停留所。地図の出来事はなく、街を出る前の推理クイズ（時点のクイズ）だけに使う。
image_asset: smp_img_mihon_clock_tower
battle: smp_mihon_special_b_coach
observation: false
clues: smp_obs_mihon_coach_bell smp_obs_mihon_coach_timetable smp_obs_mihon_coach_trough
:::

::: clue smp_obs_mihon_coach_bell
landmark: mihon_coach_stop
kind: document
title: 夕方の鐘の合図
description: 乗合馬車は塔の時計ではなく、夕方の鐘を合図に出る。（時計塔の鐘の下で、トーマに聞いた）
:::

::: clue smp_obs_mihon_coach_timetable
landmark: mihon_coach_stop
kind: document
title: 色あせた時刻表
description: 停留所の時刻表は色あせて、行き先の街の名前しか読めない。
:::

::: clue smp_obs_mihon_coach_trough
landmark: mihon_coach_stop
kind: document
title: 馬の水桶
description: 停留所の水桶は、毎朝いっぱいに満たされる。
:::

::: battle smp_mihon_special_b_coach
title: 三時に出た馬車
description: 街を出る前、時計塔の下の停留所で、切符売りのヨナが『馬車はもう出た』と言う。全3問のうち第2問は矛盾追及。地図には出ない時点のクイズ。
landmark: mihon_coach_stop
enemy_name: ヨナ
enemy_title: 停留所の切符売り
enemy_description: 停留所で馬車の札を出し入れして三十年。三時のまま止まった街を見ないで出ていく旅人を見送るのが、少しさみしい。
quiz: smp_mihon_special_b_coach_quiz
format: B
background: smp_bg_mihon_clock_tower
portrait: abstract
:::

=== smp_mihon_special_b_coach ===
# scene: battle
# at: epilogue mihon
# priority: -3
# when: clue smp_obs_mihon_coach_bell
# background: smp_bg_mihon_clock_tower
# speaker: narrator
街を出る前に、時計塔の下の停留所へ寄った。切符売りの男が、乗合馬車の札を裏返している。
# speaker: enemy
おや、次の街へ？　残念。今日の馬車は、三時にもう出ましたよ
// 会話の選択肢（# option:）も書ける。札（# rel:・# money: など）は、このクイズを最初に遊んだときだけ当たる。
* [「三時って、どの三時ですか」と聞き返す # option: ask_which_three]
    # speaker: heroine
    三時に？　この街の時計、ずっと三時ですけど……
    # speaker: enemy
    だからこそ、きっちり三時に出るんです
* [黙って時刻表を見に行く # option: look_timetable]
    # speaker: narrator
    時刻表は色あせて、行き先の街の名前しか読めない。
    # speaker: enemy
    時刻表を見ても無駄ですよ。馬車は、きっちり三時に出るんです
-
# speaker: enemy
まずは、この停留所のことから

::: quiz smp_mihon_coach_b_q1
difficulty: easy
question: この街の乗合馬車は、どこに止まる？
answer: 時計塔の下。
answer: 朝市。
answer: 図書室の前。
correct: 1
hint: 停留所の上を見上げる。
right: 乗合馬車は、時計塔の下の停留所に止まる。
wrong: 朝市や図書室ではない。停留所は時計塔の下にある。
:::

# background: smp_bg_mihon_clock_tower
{ quiz_correct:
    # speaker: enemy
    そう、塔の真下。馬車は三十年、ここで止まって、ここから出ていきます
- else:
    # speaker: enemy
    停留所は時計塔の真下です。馬車は三十年、ここで止まって、ここから出ていきます
}
-> smp_mihon_special_b_coach_claim ->
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> smp_mihon_special_b_coach_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: smp_bg_mihon_clock_tower
    # speaker: enemy
    その資料で、馬車がまだ出ていないと言えますか
    # speaker: heroine
    これじゃない。馬車がいつ出るのか、誰かに聞いた気がする
    -> stop
}
# background: smp_bg_mihon_clock_tower
# speaker: heroine
トーマさんが言っていました。馬車は塔の時計じゃなくて、夕方の鐘で出るって
# speaker: narrator
切符売りは塔を見上げた。鐘は、まだ鳴っていない。
# speaker: enemy
……聞いていましたか。でも、答えはまだですよ

::: quiz smp_mihon_coach_b_q2
difficulty: easy
question: 御者に出発を知らせるのは何？
answer: 時計の針。
answer: 夕方の鐘。
answer: 町長の笛。
correct: 2
hint: 塔の時計は止まっている。
right: 御者は夕方の鐘を合図に馬車を出す。
wrong: 塔の時計の針は三時で止まっていて、合図にならない。馬車は夕方の鐘で出る。
:::

# background: smp_bg_mihon_clock_tower
{ quiz_correct:
    # speaker: enemy
    夕方の鐘。御者は、あれを聞いてから手綱を取ります
- else:
    # speaker: enemy
    合図は夕方の鐘です。止まった針では、誰も出発できません
}
# speaker: heroine
じゃあ、どうして、もう出たなんて

::: quiz smp_mihon_coach_b_q3
difficulty: easy
question: 切符売りは、なぜ馬車がもう出たと言った？
answer: 時刻表をなくした。
answer: 馬が疲れていた。
answer: わたしたちにもう一晩泊まってほしかった。
correct: 3
hint: ヨナが最後に話したことを思い出す。
right: ヨナは、三時の街をもう一晩見てほしくて、馬車はもう出たと言った。
wrong: 時刻表をなくしたのでも、馬が疲れたのでもない。ヨナは、もう一晩泊まってほしかった。
:::

# background: smp_bg_mihon_clock_tower
{ quiz_correct:
    # speaker: enemy
    三時の街を、もう一晩見てほしかった。……見送るのに、少し疲れていたのかもしれません
- else:
    # speaker: enemy
    時刻表も馬も関係ありません。ただ、三時の街をもう一晩見てほしかったんです
}
{
- battle_score == 3:
    # speaker: enemy
    鐘が鳴るまで、ここで待ちましょう。次に来るときは、どの三時でもいいですから
    # speaker: heroine
    # emotion: happy
    はい。そのときは、ちゃんと一晩泊まります
- else:
    # speaker: enemy
    馬車は夕方に出ます。乗り遅れないように、鐘を聞いていてください
}
-> END

=== smp_mihon_special_b_coach_claim ===
# background: smp_bg_mihon_clock_tower
# speaker: enemy
この街の馬車は、塔の三時に合わせて出るんです。今日の馬車は、もう行ってしまいました
->->

=== smp_mihon_special_b_coach_press ===
# background: smp_bg_mihon_clock_tower
# speaker: enemy
塔の三時に出る、と決まっているんです。今から急いでも、もう間に合いません
# speaker: heroine
……塔の三時、ですか。馬車の合図は、本当に時計なんでしょうか
->->
