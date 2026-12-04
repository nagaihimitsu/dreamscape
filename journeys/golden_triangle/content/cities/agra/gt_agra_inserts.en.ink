INCLUDE modules.ink
-> DONE

// アーグラの差し込み。【4】の時点を使う。

// 【4】到着の会話の後：デリーの階段井戸の動画が、もう届いている
=== gt_agra_arrive_reel ===
# scene: talk
# at: arrive agra
# priority: +1
# when: date gt_delhi_date_agrasen_baoli
# sources: none
# background: gt_bg_agra_hotel_hub
# bgm: gt_jalandhar
# speaker: narrator
In front of the desk, she spoke to Samir. At once he looked at his phone, then at her, then at his phone again.
# speaker: gt_samir
# recall: gt_album_d078
# voice: gt_agra_arrive_reel_samir_001
# photo: gt_album_a006 # photo_caption: Samir comparing her with his phone # photo_with: gt_samir
Excuse me... Are you the person in the stepwell video from Delhi? The one with the “Kyaa?” at the end?
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_arrive_reel_001
How do you know that?!
# speaker: narrator
It was the scary video you made at the stepwell in Delhi. At the end, her scream sounds like a question.
# speaker: gt_samir
# voice: gt_agra_arrive_reel_samir_002
Everyone at the hotels in Agra has seen it. It has more views than my swan video. I'm a little jealous, really.
{ cond("flag gt_delhi_baoli_player_pigeon"):
    # speaker: gt_samir
    # voice: gt_agra_arrive_reel_samir_003
    And the pigeon, jumping out with the cloth spread wide. ...That was your husband, wasn't it?
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: gt_agra_arrive_reel_002
    He's not my husband! He's the pigeon guy!
- else:
    # speaker: gt_samir
    # voice: gt_agra_arrive_reel_samir_004
    Your honeymoon memories are already a video. I wish you happiness.
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: gt_agra_arrive_reel_003
    We're not newlyweds...! The only famous things are the pigeon and the scream that sounds like a question.
}
# speaker: narrator
Samir nodded happily and wrote something down. Probably one more misunderstanding had been added.
-> END

// 【4】都市の出発：アーグラ最後の夜（2026-11-29 のユーザー判断「場面を分ける」）。
// インド編は自分で出発を選ぶので、エピローグを読んだ後もアーグラに残れる。エピローグの終わりにあった
// 「アーグラ最後の夜だった」を、出発を押したときに流れるここへ移した。窓辺のグラスの花びらは、エピローグの
// 「着いた日の花びら」を受ける。
=== gt_agra_depart_last_night ===
# scene: talk
# at: depart agra
# priority: -1
# sources: none
# background: gt_bg_agra_hotel_room
# speaker: narrator
In the room where the packing was done, only the petals in the glass by the window still floated, just as on the day you arrived.
# speaker: narrator
It was the last night in Agra for two people who were not newlyweds.
-> END
