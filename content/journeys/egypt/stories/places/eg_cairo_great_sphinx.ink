// （仮）大スフィンクスの場所のファイル。データの担当が content:build を通すために置いた仮の knot だけがある。シナリオの担当が書き直す。
INCLUDE modules.ink
-> DONE

=== eg_cairo_great_sphinx_guide ===
# scene: guide
# background: eg_bg_cairo_great_sphinx
# speaker: narrator
（仮）大スフィンクスの観光案内。
-> END

=== eg_cairo_main_great_sphinx_battle ===
# scene: battle
# background: eg_bg_cairo_great_sphinx
# speaker: narrator
（仮）大スフィンクスのクイズの会話。
-> quiz(1) ->
# background: eg_bg_cairo_great_sphinx
-> quiz(2) ->
# background: eg_bg_cairo_great_sphinx
-> quiz(3) ->
# background: eg_bg_cairo_great_sphinx
# speaker: narrator
（仮）クイズの会話の終わり。
-> END
