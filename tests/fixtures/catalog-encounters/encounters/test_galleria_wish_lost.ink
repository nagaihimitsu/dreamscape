// Test fixture (not game content): the Galleria's wish as a catalog encounter (its story the knot of its own file), with its quiz and
// ticket lottery, as Milan had it until 2026-11-13 (the game's wish is the knot galleria_fortune of places/milano_galleria.ink,
// without a quiz or a lottery). Its IDs are the tests' own (test_galleria_wish…), for the tests of the catalog's quiz and lottery.
VAR player_name = ""
VAR heroine_name = ""
VAR player_address = ""

-> test_galleria_wish_lost

=== test_galleria_wish_lost ===

# background: milano_galleria
# speaker: narrator
少年の母が箱を閉めた。
# speaker: milano_galleria_mother
今日は券なし。でもリナの店は見本ならただよ。行ったら、牛の腹を見てね
# speaker: heroine
今日は角より、お腹の日みたい
-> END
