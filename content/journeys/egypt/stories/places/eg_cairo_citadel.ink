// （仮）シタデルとムハンマド・アリー・モスクの場所のファイル。データの担当が content:build を通すために置いた仮の knot だけがある。シナリオの担当が書き直す。
INCLUDE modules.ink
-> DONE

=== eg_cairo_citadel_guide ===
# scene: guide
# background: eg_bg_cairo_citadel
# speaker: narrator
（仮）シタデルとムハンマド・アリー・モスクの観光案内。
-> END

=== eg_cairo_main_citadel_battle ===
# scene: battle
# background: eg_bg_cairo_citadel
# speaker: narrator
（仮）シタデルとムハンマド・アリー・モスクのクイズの会話。
-> quiz(1) ->
# background: eg_bg_cairo_citadel
-> quiz(2) ->
# background: eg_bg_cairo_citadel
-> quiz(3) ->
# background: eg_bg_cairo_citadel
# speaker: narrator
（仮）クイズの会話の終わり。
-> END
