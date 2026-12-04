// Test fixture (not game content): the Galleria's wish as a catalog encounter (its story the knot of its own file), with its quiz and
// ticket lottery, as Milan had it until 2026-11-13 (the game's wish is the knot galleria_fortune of places/milano_galleria.ink,
// without a quiz or a lottery). Its IDs are the tests' own (test_galleria_wish…), for the tests of the catalog's quiz and lottery.
VAR player_name = ""
VAR heroine_name = ""
VAR player_address = ""

-> test_galleria_wish_won

=== test_galleria_wish_won ===

# background: milano_galleria
# speaker: narrator
少年の母が箱の底から展示券を一枚抜いた。
# speaker: milano_galleria_mother
当たり。リナの紋章室で使って。あの人、紙に牛を戻すのが仕事なの
# speaker: heroine
# emotion: happy
床で見た牛が、紙の上だとどうなるんだろう。券、しまっておきますね
-> END
