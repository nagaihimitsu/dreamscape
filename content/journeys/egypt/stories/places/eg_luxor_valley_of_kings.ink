// （仮）王家の谷の場所のファイル。データの担当が content:build を通すために置いた仮の knot だけがある。シナリオの担当が書き直す。
INCLUDE modules.ink
-> DONE

=== eg_luxor_valley_of_kings_guide ===
# scene: guide
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
（仮）王家の谷の観光案内。
-> END

=== eg_luxor_main_valley_of_kings_battle ===
# scene: battle
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
（仮）王家の谷のクイズの会話。
-> quiz(1) ->
# background: eg_bg_luxor_valley_of_kings
-> quiz(2) ->
# background: eg_bg_luxor_valley_of_kings
-> quiz(3) ->
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
（仮）クイズの会話の終わり。
-> END
