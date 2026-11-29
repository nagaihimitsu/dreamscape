// （仮）ハーン・ハリーリの場所のファイル。データの担当が content:build を通すために置いた仮の knot だけがある。シナリオの担当が書き直す。
INCLUDE modules.ink
-> DONE

=== eg_cairo_khan_el_khalili_guide ===
# scene: guide
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
（仮）ハーン・ハリーリの観光案内。
-> END

=== eg_cairo_main_khan_el_khalili_battle ===
# scene: battle
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
（仮）ハーン・ハリーリのクイズの会話。
-> quiz(1) ->
# background: eg_bg_cairo_khan_el_khalili
-> quiz(2) ->
# background: eg_bg_cairo_khan_el_khalili
-> quiz(3) ->
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
（仮）クイズの会話の終わり。
-> END
