// （仮）サッカラの場所のファイル。データの担当が content:build を通すために置いた仮の knot だけがある。シナリオの担当が書き直す。
INCLUDE modules.ink
-> DONE

=== eg_cairo_saqqara_guide ===
# scene: guide
# background: eg_bg_cairo_saqqara
# speaker: narrator
（仮）サッカラの観光案内。
-> END

=== eg_cairo_main_saqqara_battle ===
# scene: battle
# background: eg_bg_cairo_saqqara
# speaker: narrator
（仮）サッカラのクイズの会話。
-> quiz(1) ->
# background: eg_bg_cairo_saqqara
-> quiz(2) ->
# background: eg_bg_cairo_saqqara
-> quiz(3) ->
# background: eg_bg_cairo_saqqara
# speaker: narrator
（仮）クイズの会話の終わり。
-> END
