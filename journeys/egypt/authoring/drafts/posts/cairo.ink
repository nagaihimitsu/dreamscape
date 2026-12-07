// 【下書き】エジプト編・カイロの SNS の投稿（2026-11-29、周りの仕上げの担当）。
// ★ 2026-12-07 の作り直し（上り舟と下り舟）より前の下書き。ナビール・ダリアなど、今の台本にない人物とフラグを使っている。置く前に、今の筋に合わせて書き直す（作り直しの段4。remake_20261207/SCENE_PLAN.md）。
// 書き方は authoring/SNS_PLAN.md の「札（書き方）」と、インド編 journeys/golden_triangle/content/stories/posts/delhi.ink。
// ★ まだ journeys/egypt/content/stories/posts/ に置けない（置くと content:build が止まる）。置く前にそろえるもの：
//   1. ヒロインの投稿の # images: のアルバムの絵（public/assets/album/eg_album_*.webp）。ID と絵の中身は periphery-tags.md の「アルバムの写真」。
//      撮った写真だけが載るので、台本の行に # photo: の札も要る（同じ表）。
//   2. 出会った人の投稿の絵（public/assets/sns/eg_sns_*.webp）。絵の中身はこのファイルの各投稿の上のコメント。
//   3. 書く人・コメントする人の立ち絵（progression/story.json の people の characterId）と自己紹介（sns.introJa。案は people-sns.json）。
//      立ち絵のない人は SNS に出せない（scripts/sns-posts.ts の writerProblem）。
// - 常連（彼女の投稿にコメントする人）：ナビール・ダリア・マフムード・シャイマー（都市ごとに数人に絞る。SNS_PLAN「疲れを避ける決まり」）。
// - 条件は台本で立つフラグ・出来事だけ。夜にしか届かないので time day は書かない。本筋に要る情報は SNS だけに置かない。
// - 神の名を含む言葉（インシャアッラーなど）は、落ちにしない（STORY_DESIGN 0章の4）。マフムードの投稿は「ボクラ」の小さな笑いまでにした。
INCLUDE modules.ink
-> DONE

// ============ ヒロインの投稿 ============

// 到着の夜。受付の台の絵はがき。ナビールの後のコメントは、エピローグ（最後の勤め）の後に届く。
=== eg_post_cairo_arrival ===
# post: heroine
# images: eg_album_c01
引き出しの奥から、続きのない絵はがきが一枚

= nabil
# speaker: eg_nabil
お似合いの持ち主に、渡りました。
# speaker: heroine
台帳にも、書いてありましたね

= nabil_last
# timing: later
# when: epilogue cairo
# speaker: eg_nabil
引き出しは、空になりました。一つを除いて。
# speaker: heroine
その一つ、大事にしてください

// スフィンクス。ダリアの後のコメントは、ギザのフィナーレ（三分じゃない案内）の後に届く。
=== eg_post_cairo_sphinx ===
# post: heroine
# images: eg_album_c02 eg_album_c03
# when: episode eg_cairo_main_great_sphinx
# likes: eg_shaimaa if met eg_shaimaa
後半は割れて読めないんだって。読めない所が、いちばん気になる

= dalia
# speaker: eg_dalia
読めない所は、案内書にも載っていません。
# speaker: heroine
だから、聞きたくなったんです

= dalia_finale
# timing: later
# when: episode eg_cairo_finale
# speaker: eg_dalia
火曜の午後の回は、三分じゃありません。
# speaker: heroine
火曜、覚えておきます

// ハーン・ハリーリ。香油の店で何をしたかで、マフムードのコメントを書き分ける（どれか一つ）。
=== eg_post_cairo_khan ===
# post: heroine
# images: eg_album_c10 eg_album_c11 eg_album_c12
# when: episode eg_cairo_main_khan_el_khalili
香りは、写真に写らないんだって

= mahmoud_haggled
# one_of: mahmoud
# when: flag eg_cairo_haggled
# speaker: eg_mahmoud
三百六十。いい会話だった。
# speaker: heroine
手、まだ少しふるえてます

= mahmoud_declined
# one_of: mahmoud
# when: flag eg_cairo_declined_perfume
# speaker: eg_mahmoud
断るのも会話だ。手首の分は、もう消えたかね。
# speaker: heroine
まだ、ちょっとだけ残ってます

= mahmoud_asked
# one_of: mahmoud
# when: not flag eg_cairo_haggled
# when: not flag eg_cairo_declined_perfume
# speaker: eg_mahmoud
つまらない値段だった。だが、自分の口で言った。
# speaker: heroine
次は、値切りに行きます

= karim
# when: seen eg_cairo_khan_ahwa
# speaker: eg_karim
つまり、香りの話を、写真でしている、と。
# speaker: heroine
……まとめなくていいから

// 南行きの寝台列車。二人で一部屋のときと、一人ずつのときで別の投稿にした（投稿の一言は一行で、書き分けられないため）。
// 座席の夜（ナビールの席を含む）は投稿しない。
=== eg_post_cairo_train_twin ===
# post: heroine
# images: eg_album_c23 eg_album_c24
# when: seen eg_cairo_depart_first
# when: not flag eg_cairo_train_class_single
# when: not flag eg_cairo_train_class_seat
上の段、わたしが取った

= nabil
# speaker: eg_nabil
お部屋は、そのままにしてございます。
# speaker: heroine
おやすみなさい、ナビールさん

=== eg_post_cairo_train_single ===
# post: heroine
# images: eg_album_c23 eg_album_c24
# when: seen eg_cairo_depart_first
# when: flag eg_cairo_train_class_single
隣の部屋、静かすぎる

= nabil
# speaker: eg_nabil
壁は、たたいてもよいものです。二回まで。
# speaker: heroine
……どうして知ってるんですか

// ムイッズ通りの夜のデート。
=== eg_post_cairo_muizz ===
# post: heroine
# images: eg_album_c17
# when: date eg_cairo_date_muizz_street
七百年前の約束と、明日のわたしの約束

= hanan
# when: met eg_hanan
# speaker: eg_hanan
その通りなら、うちの店は一本入った所よ。
# speaker: heroine
鏡、まだありますか

// ============ 出会った人の投稿 ============

// ダリア：毎朝同じ構図の台地。フィナーレの後は一言が変わるので、投稿を二つにした。
// 絵 eg_sns_dalia_plateau：朝の見物の台から見た、スフィンクスの背中とカフラー王のピラミッド。人は写さない。
=== eg_post_dalia_three_minutes ===
# post: eg_dalia
# images: eg_sns_dalia_plateau
# where: cairo_great_sphinx
# when: episode eg_cairo_main_great_sphinx
今日も三分

// 絵は同じ。フィナーレの後に届く。
=== eg_post_dalia_not_three ===
# post: eg_dalia
# images: eg_sns_dalia_plateau
# where: cairo_giza_pyramids
# when: episode eg_cairo_finale
# likes: eg_fathi
今日は、三分じゃなかった

// シャイマー：作業台の写真に「1962」とだけ。
// 絵 eg_sns_shaimaa_bench：濡れた作業台に、縦横に重ねたパピルスの芯と、木の槌。手は写さない。
=== eg_post_shaimaa_1962 ===
# post: eg_shaimaa
# images: eg_sns_shaimaa_bench
# when: seen eg_cairo_sphinx_papyrus
1962

// ハーテム：光に間に合わなかった偽の扉のスケッチ。
// 絵 eg_sns_hatem_sketch：画板の上の、周壁の彫られた扉の鉛筆の写し。半分だけ線が濃い。
=== eg_post_hatem_sketch ===
# post: eg_hatem
# images: eg_sns_hatem_sketch
# where: cairo_saqqara
# when: episode eg_cairo_main_saqqara
光に間に合わなかった。明日

= heroine
# speaker: heroine
四人目、まだ空いてますか
# speaker: eg_hatem
訳がまだです。

// マフムード：棚の香油の瓶。
// 絵 eg_sns_mahmoud_shelf：細いガラスの小瓶が並ぶ店の棚。奥は暗い。
=== eg_post_mahmoud_shelf ===
# post: eg_mahmoud
# images: eg_sns_mahmoud_shelf
# where: cairo_khan_el_khalili
# when: episode eg_cairo_main_khan_el_khalili
香りは写真に写らない。だから来なさい

= heroine
# speaker: heroine
ボクラ（明日）、行きます
# speaker: eg_mahmoud
明日の客は、たいてい来ない。

// アマル：寮の窓からのミナレット。祖母のコメントにだけ返事をする。
// 絵 eg_sns_amal_window：夜の寮の窓から見たミナレットの灯り。窓枠の端に、充電中の携帯。
=== eg_post_amal_window ===
# post: eg_amal
# images: eg_sns_amal_window
# when: episode eg_cairo_main_islamic_cairo
今日の分

= grandmother
# speaker: eg_amal_grandmother
床屋は、まだあったかい
# speaker: eg_amal
明日、見てくる

// ラナ：推理クイズCの後。
// 絵 eg_sns_rana_ring：駅のベンチに置いた切符と、指輪をはめた手の甲。顔は写さない。
=== eg_post_rana_called ===
# post: eg_rana
# images: eg_sns_rana_ring
# when: flag eg_cairo_rana_called
電話した。しるしは、なかった。でも話せた

// アッバース：風の日だけ投稿する（風のない日は投稿がない、が彼の暮らし）。
// 絵 eg_sns_abbas_sail：ふくらんだ三角の帆を、下から見上げた写真。
=== eg_post_abbas_wind ===
# post: eg_abbas
# images: eg_sns_abbas_sail
# where: cairo_nile_felucca
# when: date eg_cairo_date_nile_felucca
今日は風。ヤッラ

// エドマンド：推理クイズBの後。原稿の束。
// 絵 eg_sns_edmund_manuscript：博物館の前庭の石の縁に置いた原稿の束。いちばん上の頁に、斜めの線。字は読めない大きさ。
=== eg_post_edmund_rewrite ===
# post: eg_edmund
# images: eg_sns_edmund_manuscript
# where: cairo_egyptian_museum
# when: episode eg_cairo_special_b_egyptian_museum
最終章、書き直し

= hasan
# when: met eg_hasan
# speaker: eg_hasan
読ませてから送れ。
# speaker: eg_edmund
……送る前に、読ませた。

// カリーム：ラジオの前の席。
// 絵 eg_sns_karim_radio：路地のアフワの棚の上の古いラジオと、空いた椅子。
=== eg_post_karim_radio ===
# post: eg_karim
# images: eg_sns_karim_radio
# when: seen eg_cairo_khan_ahwa
今日、前奏で三回勝った
