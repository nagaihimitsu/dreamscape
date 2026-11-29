// （仮）カルナック神殿の場所のファイル。データの担当が content:build を通すために置いた仮の knot だけがある。シナリオの担当が書き直す。
INCLUDE modules.ink
-> DONE

=== eg_luxor_karnak_guide ===
# scene: guide
# background: eg_bg_luxor_karnak
# speaker: narrator
（仮）カルナック神殿の観光案内。
-> END

=== eg_luxor_main_karnak_battle ===
# scene: battle
# background: eg_bg_luxor_karnak
# speaker: narrator
（仮）カルナック神殿のクイズの会話。
-> quiz(1) ->
# background: eg_bg_luxor_karnak
-> quiz(2) ->
# background: eg_bg_luxor_karnak
-> quiz(3) ->
# background: eg_bg_luxor_karnak
# speaker: narrator
（仮）クイズの会話の終わり。
-> END
