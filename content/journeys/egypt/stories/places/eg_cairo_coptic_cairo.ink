// （仮）オールド・カイロのコプト地区の場所のファイル。データの担当が content:build を通すために置いた仮の knot だけがある。シナリオの担当が書き直す。
INCLUDE modules.ink
-> DONE

=== eg_cairo_coptic_cairo_guide ===
# scene: guide
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
（仮）オールド・カイロのコプト地区の観光案内。
-> END

=== eg_cairo_main_coptic_cairo_battle ===
# scene: battle
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
（仮）オールド・カイロのコプト地区のクイズの会話。
-> quiz(1) ->
# background: eg_bg_cairo_coptic_cairo
-> quiz(2) ->
# background: eg_bg_cairo_coptic_cairo
-> quiz(3) ->
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
（仮）クイズの会話の終わり。
-> END
