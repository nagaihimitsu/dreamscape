INCLUDE modules.ink
-> DONE

// 『最後の晩餐』（旧食堂）の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、通常戦と、道中交流。

::: landmark last_supper
name: 最後の晩餐
description: 旧食堂で声を出さない兄と、その手を見て席を立つ妹がいる。
image_asset: last_supper_photo
battle: milano_last_supper_01
clues: last_supper_perspective last_supper_apostle_groups last_supper_light last_supper_doorway last_supper_technique_card last_supper_real_windows last_supper_matthew
:::

::: clue last_supper_perspective
landmark: last_supper
kind: hotspot
title: 天井の線をたどる
description: 天井の奥行きの線を、中央へ延ばしてみよう。遠近法の消失点は、キリスト本人の右のこめかみ付近にある。絵の中の部屋も、その頭部へ視線を集めている。
:::

::: clue last_supper_apostle_groups
landmark: last_supper
kind: hotspot
title: 三人ずつのざわめき
description: 左端にも三人、その隣にも三人。十二使徒は三人ずつ四組に分かれ、身振りで応じ合う。中央のキリストは両隣から離れて座る。にぎやかな周囲と、静かな中央を見比べてみよう。
:::

::: clue last_supper_light
landmark: last_supper
kind: hotspot
title: 光輪のかわりに
description: キリストの頭の後ろに、くっきりした輪はない。あるのは中央の窓と明るい空。美術館の解説では、この自然の光が従来の光輪に代わる表現として読まれている。
:::

::: clue last_supper_doorway
landmark: last_supper
kind: hotspot
title: 食卓の下に残る切れ目
description: 中央の下部は、絵が弧を描いて途切れている。これは十七世紀に厨房へ通じる出入口を広げた跡で、キリストの足元が失われた部分。絵の傷みが、すべて同じ理由で起きたわけではない。
:::

::: clue last_supper_technique_card
landmark: last_supper
kind: document
title: 資料：ゆっくり描くための選択
description: 画像だけでは判別できない制作技法の話。乾いた下地に描く方法なら、時間をかけて細部を直せる。一方、顔料は湿った漆喰に取り込まれず、傷みやすかった。劣化には室内環境も関わる。現在の保存は、空気の管理にも及んでいる。
:::

::: clue last_supper_real_windows
landmark: last_supper
kind: document
title: 資料：絵の光は、部屋の窓から
description: 美術館の解説によると、絵の中の光は、旧食堂の左側にある本物の窓からの光とそろえて描かれている。そのため、絵の食卓が部屋の続きに見える。写真では窓と絵の向きを確かめにくいので、資料で紹介する。
:::

::: clue last_supper_matthew
landmark: last_supper
kind: document
title: 資料：腕と顔が、別々の相手へ
description: 美術館の解説では、マタイは腕をキリストのほうへ伸ばしながら、顔は隣の使徒たちへ向けている。いま聞いた言葉に気づかせようとする姿だと読まれている。作者が書き残した意図ではなく、館の解釈。
:::

::: episode milano_last_supper_episode
kind: episode
landmark: last_supper
battle: milano_last_supper_01
title: 五本の指で話す人
description: 旧食堂で声を出さない兄と、その手を見て席を立つ妹がいる。
clear_title: 最後の晩餐編 クリア
clear_description: 三秒のままの録音をしまい、旧食堂を出る。
:::

// 観光案内。
=== last_supper_guide ===
# scene: guide
# background: milano_refectory
# speaker: narrator
旧食堂に入った瞬間、絵の横幅を目で追うだけで首が動いた。{heroine_name}はスマホを出しかけて、鞄の底にしまう。
# speaker: heroine
今日はあとで録ります。ここで、わたしが何を言いそうになったか
# speaker: narrator
隣の男が手のひらを少し開いた。連れの女性が男の手から、自分の手首へと目を移す。
# speaker: player
知ってる合図？
# speaker: heroine
いいえ。でも、あの人に何か必要なら……
# speaker: narrator
声をかける前に、女性が首を振った。
-> END

::: battle milano_last_supper_01
title: 五本の指で話す人
description: 旧食堂で声を出さない兄と、その手を見て席を立つ妹がいる。
landmark: last_supper
enemy_name: イーダ
enemy_title: 兄の声を預かった付き人
enemy_description: 今日だけ兄の付き人を買って出た。兄妹の合図を、世間の常識のように使う。
quiz: milano_main_last_supper_quiz
background: milano_refectory
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== milano_last_supper_01 ===
# scene: battle
# background: milano_refectory
# speaker: heroine
お水、いりますか？
# speaker: narrator
男は片手を上げた。彼女がもう一歩寄ると、連れの女性が二人の間に入った。
# speaker: enemy
# cutin: name
# reaction: heroine,surprised
兄には声を休める約束があるの。夕方、小さな舞台が一本。聞き返されると、この人は絶対しゃべっちゃう
# speaker: narrator
兄は唇を結んだままうなずいた。
# speaker: heroine
あの手、助けてっていう意味かと……
# speaker: enemy
# reaction: heroine,shy
それ、私に「あと五分」の手。子どもの頃、風呂から出ないときも同じ手だった

::: quiz milano_last_supper_q1
difficulty: easy
question: 絵の部屋と修道士の部屋に、同じ光が差すように見えるのはなぜですか。
answer: 絵のランプと実物の食卓のランプが対応するから。
answer: 壁が人物像を通して日光を透かすから。
answer: 絵の中の光が実際の窓からの光と対応するから。
correct: 3
hint: 明るい場所がどちら側に寄っているかを考えよう。
right: 絵の主光源は旧食堂の左側からの採光とそろう。それで絵の食卓と実際の部屋が地続きに見える。
wrong: 主光源は卓上のランプでも人物を透かす仕掛けでもない。 絵の主光源は旧食堂の左側からの採光とそろう。それで絵の食卓と実際の部屋が地続きに見える。
:::

# background: milano_refectory
{ quiz_correct:
# speaker: heroine
描いた光が、こちらの壁まで届いたみたい
- else:
# speaker: heroine
ランプを探してた。こっちの部屋の窓と、絵の光を合わせたんですね
}
# speaker: narrator
妹は腕時計を外し、兄の手にのせた。兄は時刻を見ず、時計を持ったまま絵を見た。
# speaker: heroine
あれじゃ、何時に出たらいいか分からないよね
# speaker: player
見てほしいのは、そっちじゃないのかも
# speaker: narrator
彼女は助け舟を出しかけて、絵の中の人の手を見た。

::: quiz milano_last_supper_q2
difficulty: medium
question: マタイはイエスの方に両腕を伸ばし、別の方を向いています。この動きは何を示しますか。
answer: ほかの人にイエスの言葉へ注意を向けるよう促している。
answer: 食卓を片づけるよう召使いを呼んでいる。
answer: 部屋に入ってきた人を見ようとしている。
correct: 1
hint: 人の顔の向きと、腕が指す先を別々に見よう。
right: 館はマタイが隣の使徒たちに、いま聞いた言葉への注意を促す姿と解説する。腕と顔が別々の相手を結ぶ。
wrong: 配膳の指示や入室者への振り向きとは解説されていない。 館はマタイが隣の使徒たちに、いま聞いた言葉への注意を促す姿と解説する。腕と顔が別々の相手を結ぶ。
:::

# background: milano_refectory
{ quiz_correct:
# speaker: heroine
顔が向く先と腕が指す先、両方いるんだ
- else:
# speaker: heroine
手だけ見たから読み違えた。マタイは隣の人にも、あの言葉に気づいてほしかったんだ
}
# speaker: heroine
同じ手でも、誰に向けたかで違うんですね
# speaker: enemy
うちの五分はたいてい七分。それは絵を見ても分かんないよ
# speaker: narrator
兄の肩が一度だけ上がった。声を出さずに笑って、時計を妹に返した。

::: quiz milano_last_supper_q3
difficulty: easy
question: 乾いた漆喰に描く方法は、レオナルドにどんな自由を与えましたか。
answer: 描いたあとに壁を移動できた。
answer: 時間をかけて描き直せた。
answer: 明かりがなくても絵を描けた。
correct: 2
hint: 制作する人にとっての時間を考えてみよう。
right: 乾いた壁に描くことで時間をかけて変更を加えられた。じっくり選んだ一筆には、技法上の理由もある。
wrong: 壁を移動したり、光なしで描いたりするための選択ではない。 乾いた壁に描くことで時間をかけて変更を加えられた。じっくり選んだ一筆には、技法上の理由もある。
:::

# background: milano_refectory
{ quiz_correct:
# speaker: heroine
描きながら変えられる時間を選んだんですね
- else:
# speaker: heroine
乾いた壁を選んだのは、急がずに手を入れられるから。絵を前に立ち止まるのは、見る人だけじゃなかったんだ
}
# speaker: narrator
外へ出ると、彼女は録音を始めた。三秒で止めた。
# speaker: heroine
さっき、あの人の静かな時間を、わたしがいい話にして持って帰ろうとした。なんて言えばいいかな
# speaker: player
三秒のままでも、いいんじゃない
# speaker: narrator
兄妹は向こうの角を曲がった。曲がり切るところで兄が手を上げた。今度は二人とも、意味を決めずに手を振り返した。
-> END

// 道中交流「広場の無声映画」（knot の名前 supper_pantomime が交流のID）。
// 『最後の晩餐』の訪問の本筋の後（# priority: +1）：バトルの結果を閉じた後（この場所にデートはないので、いつもバトルの直後）。条件はない。どの選択肢でも完了する。
// バトルの最後に角を曲がった兄妹に、その先でまた会う。声を休める兄が、身振りで夕食を頼む。
// 絵の人物が手と顔の向きで反応を伝えることは scenes/catalog.json の出典（館の解説）。
=== supper_pantomime ===
# scene: encounter
# title: 広場の無声映画
# at: visit last_supper
# priority: +1
# person: milano_ida
# person: milano_last_supper_brother
# background: milano_refectory
# speaker: narrator
教会の前の角を曲がった先に、さっきの兄妹がいた。兄は声を休めたまま、両腕を大きく広げて静止している。
# speaker: milano_ida
それだと「大きな魚」。……違うの？　今日の注文、この人が手でやるって言い出して
# speaker: heroine
絵の中の人たちも、声じゃなくて、手と顔の向きで返事してましたね
# speaker: milano_ida
あの人たちは、ずっとあの手のままで通じてるから
# speaker: narrator
兄が首を振り、今度は指で四角を描いた。

* [身振りを一つ試してもいい？ # option: act]
    # speaker: narrator
    こちらが指を一本立て、くるくる回すと、兄はフォークを巻き取る真似で応じた。
    # speaker: heroine
    通じた。食べたいものの話になると、みんな役者なんですね
    -> END

* [本当は夕食に何が食べたいの？ # option: ask]
    # speaker: narrator
    兄は少し考えてから、両手で丸を作った。
    # speaker: milano_ida
    ……ピザ？　四角って言うから、私が勝手にパスタにした
    # speaker: heroine
    当てるより、聞いたほうが早かったね。……わたしも、さっきの手、聞けばよかったんだ
    -> END

* [二人で夕食を楽しんで。 # option: leave]
    # speaker: narrator
    兄は指にキスをして、こちらへ小さく投げた。
    # speaker: milano_ida
    それだけは通訳がいらないね
    # speaker: heroine
    あれ、わたしもいつか自然にやってみたい
    -> END
