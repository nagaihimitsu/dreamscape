// 【下書き】エジプト編・ルクソールの SNS の投稿（2026-11-29、周りの仕上げの担当）。
// ★ 2026-12-07 の作り直し（上り舟と下り舟）より前の下書き。ナビール・ダリアなど、今の台本にない人物とフラグを使っている。置く前に、今の筋に合わせて書き直す（作り直しの段4。remake_20261207/SCENE_PLAN.md）。
// 置く前にそろえるものは cairo.ink の頭と同じ（アルバムの絵・SNS の絵・立ち絵と自己紹介）。
// - 常連：ユースフ・ザイナブ・アブドゥ（ザイナブは孫の携帯で読む、という扱い。案）。
// - 熱気球の投稿は design 7章の言葉を、台本の最後の一言（romance_stage < 3 の道）と重ならないよう少し変えた。
INCLUDE modules.ink
-> DONE

// ============ ヒロインの投稿 ============

// ルクソール到着。歩くと決めた朝。
=== eg_post_luxor_arrival ===
# post: heroine
# images: eg_album_l01
馬車に乗らずに、馬と並んで歩きました

= yusuf
# speaker: eg_yusuf
カーターが、次は乗れって。
# speaker: heroine
次も、たぶん歩きます

= yusuf_again
# timing: later
# when: seen eg_luxor_arrive_again
# speaker: eg_yusuf
また歩いた。カーターがすねてる。
# speaker: heroine
にんじん、持っていきます

// カルナック。七回歩いたか、見ていただけかでアブドゥのコメントを書き分ける。
=== eg_post_luxor_karnak ===
# post: heroine
# images: eg_album_l02 eg_album_l03 eg_album_l04
# when: episode eg_luxor_main_karnak
七回まわる人たちを、ずっと見てた

= abdu_walked
# one_of: abdu
# when: flag eg_luxor_scarab_walked
# speaker: eg_abdu
七回目で照れた人は、たいてい叶う。……と、わたしは言う。
# speaker: heroine
それ、盛ってますよね

= abdu_watched
# one_of: abdu
# when: not flag eg_luxor_scarab_walked
# speaker: eg_abdu
石は待つ。急がなくていい。
# speaker: heroine
決まったら、歩きに行きます

// ルクソール神殿（フィナーレ）。
=== eg_post_luxor_temple ===
# post: heroine
# images: eg_album_l06 eg_album_l07 eg_album_l08
# when: episode eg_luxor_finale
神殿の上に、モスクが乗っていました

= yusuf
# speaker: eg_yusuf
祖母が「写真のほうが、本人より偉そうだ」って。
# speaker: heroine
ザイナブさんに、よろしく

= zaynab
# timing: later
# when: epilogue luxor
# speaker: eg_zaynab
お茶、甘かったろう
# speaker: heroine
三杯目から、ちょうどよくなりました

// 夜明けの熱気球のデート。
=== eg_post_luxor_balloon ===
# post: heroine
# images: eg_album_l09
# when: date eg_luxor_date_balloon
# likes: eg_manar
怖かった。で、きれいだった

= manar
# speaker: eg_manar
五、全員、無事。
# speaker: heroine
数えてもらって、安心でした

// ============ 出会った人の投稿 ============

// ユースフ：馬の写真。
// 絵 eg_sns_yusuf_horse：駅前の朝の光の中の、飾りの房をつけた馬の横顔。人は写さない。
=== eg_post_yusuf_carter ===
# post: eg_yusuf
# images: eg_sns_yusuf_horse
# when: met eg_yusuf
カーター、今日もよく掘る

// ハサン：谷の上の峰の写真。言葉なし（一言の行は、空にできないので「。」だけにする案。仕組みが空の一言を許すなら、空にする）。
// 絵 eg_sns_hasan_peak：谷の底から見上げた、ピラミッドの形の峰。
=== eg_post_hasan_peak ===
# post: eg_hasan
# images: eg_sns_hasan_peak
# where: luxor_valley_of_kings
# when: episode eg_luxor_main_valley_of_kings
。

// マナール：毎朝同じ構図の空と、点検の回数だけ。
// 絵 eg_sns_manar_sky：夜明け前の、かごの縁越しの空。地平に白い線。
=== eg_post_manar_count ===
# post: eg_manar
# images: eg_sns_manar_sky
# where: luxor_balloon
# when: date eg_luxor_date_balloon
点検 五。全員、無事
