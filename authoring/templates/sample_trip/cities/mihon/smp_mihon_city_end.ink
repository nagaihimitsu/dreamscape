// 【場所のファイル】見本の街・都市の終わり（架空の街・人物）。フィナーレの場面の前後と、エピローグを始める時の例。
// - エピローグ（smp_mihon_hotel.ink の smp_mihon_epilogue。# at: のない場面）を始める時を、作者が
//   「# then: smp_mihon_epilogue」で決める。ほかの旅行編は、フィナーレの場面の頭に書いて、すぐ続ける。
// - then: は、その場面を終えるとすぐ進む。同じ時点の残りの場面は流れない。
// - 「もう少し、歩こう」を選んだ人は、翌朝の宿の場面（受け皿。必須の宿の場所のファイル smp_mihon_hotel.ink の
//   smp_mihon_last_morning）でエピローグへ進む。このファイルを外しても、エピローグはその朝の場面から開く。
// - 選択のない支払い（# on_done: money -20）の例も入れた。
INCLUDE modules.ink
-> DONE

// ───── フィナーレの場面の前（# at: scene smp_mihon_finale_battle の -1）。選択のない買い物。
// 使えるお金（予算 − 帰りの取り置き − 支払いの取り置き）が20より少ないときは、この場面は出ない。出すときに20を取り置き、払うのは場面を終えたとき。
=== smp_mihon_finale_sweets ===
# scene
# title: 三時の砂糖菓子
# at: scene smp_mihon_finale_battle
# priority: -1
# on_done: money -20
# sources: none
# background: smp_bg_mihon_clock_tower
# speaker: narrator
広場の屋台に、時計の形の砂糖菓子が並んでいた。針はどれも三時を指している。
# speaker: heroine
二つください。……はい、一個ずつ。最後の大仕事の前の、三時のおやつ
-> END

// ───── フィナーレの場面の後（+1）。エピローグへ進むか、もう少し街にいるかを選ぶ。
=== smp_mihon_after_finale ===
# scene
# title: フィナーレの後の広場
# at: scene smp_mihon_finale_battle
# priority: +1
# sources: none
# background: smp_bg_mihon_clock_tower
# speaker: heroine
終わったね。……このまま、この街の最後の話にしちゃう？　それとも、もう少しだけ歩く？
* [「今日は、ここまでにしよう」 # option: to_epilogue]
    # then: smp_mihon_epilogue
    # speaker: heroine
    うん。じゃあ、最後に鐘の音を聞いていこう
* [「もう少し、歩こう」 # option: stay]
    # speaker: heroine
    やった。宿に戻るまで、まだ時間あるよね
-
-> END
