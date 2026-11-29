// （仮）メムノンの巨像の場所のファイル。データの担当が content:build を通すために置いた仮の knot だけがある。シナリオの担当が書き直す。
INCLUDE modules.ink
-> DONE

=== eg_luxor_date_memnon ===
# scene: date
# when: episodes luxor >= 1
# background: eg_bg_luxor_memnon
# speaker: narrator
（仮）メムノンの巨像のデート。
* [「（仮）firstの1」 # option: first_attentive]
    # profile: attentive
    # speaker: heroine
    （仮）
    -> second
* [「（仮）firstの2」 # option: first_playful]
    # profile: playful
    # speaker: heroine
    （仮）
    -> second
* [「（仮）firstの3」 # option: first_honest]
    # profile: honest
    # speaker: heroine
    （仮）
    -> second
= second
# speaker: heroine
（仮）
* [「（仮）secondの1」 # option: second_bold]
    # profile: bold
    # speaker: heroine
    （仮）
    -> ending
* [「（仮）secondの2」 # option: second_honest]
    # profile: honest
    # speaker: heroine
    （仮）
    -> ending
* [「（仮）secondの3」 # option: second_playful]
    # profile: playful
    # speaker: heroine
    （仮）
    -> ending
= ending
# speaker: narrator
（仮）デートの終わり。
-> END
