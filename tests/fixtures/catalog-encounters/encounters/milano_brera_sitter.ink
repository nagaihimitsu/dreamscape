// Test fixture (not game content): this encounter's story as a catalog encounter (its story the knot of its own file), as Milan had it
// until 2026-11-13 (the game's is a knot of a place file). For the tests of the catalog encounters' checks.
// 道中交流「モデルは五秒」（encounters/catalog.json の brera_sitter）。
// 今は起こらない：条件『ブレラ絵画館の特殊戦を戦った』（入場ルールの when の battlePlayed）を満たすと、ブレラ絵画館の観察はもう開かないため。
// 特殊戦を戦うと、ブレラ絵画館は地図の行き先に出なくなる。
// シナリオの改稿で見直す（2026-11-08 のユーザー判断）。それまで起こる時は変えない。変えたら、このコメントも直す。
VAR player_name = ""
VAR heroine_name = ""
VAR player_address = ""

-> milano_brera_sitter

=== milano_brera_sitter ===

# background: milano_brera_case
# speaker: narrator
ブレラ宮殿の中庭で、素描の学生がこちらに声をかけた。「五秒だけモデル、お願いしていいですか。動く前の人の膝が描けなくて」
# speaker: heroine
「五秒なら。あ、私、もう動くつもりで膝を固めちゃった。」

* [出ていく直前の役をやるよ。 # option: pose]
    # speaker: narrator
    一歩を宙に止めると、学生は鉛筆を下ろした。「もう残る人の膝です。帰っていいですよ」。歩き出した瞬間だけ、鉛筆が動いた。
    -> END

* [五秒数えるよ。 # option: count]
    # speaker: narrator
    五、と言ったところで、彼女は肩を下ろした。学生「その後の六秒目、いまの膝です」。
    # speaker: heroine
    「契約延長は、一度だけですよ。」
    -> END

* [私は絵の外にいたいです。 # option: decline]
    # speaker: narrator
    学生はすぐスケッチ帳を閉じた。「了解。今日いちばん早く立ち去れそうな膝だったから惜しいけど」。
    # speaker: heroine
    「断った後の足が、一番描くのに向いてたね。」
    -> END
