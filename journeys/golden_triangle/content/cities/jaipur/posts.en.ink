// 【SNS の投稿のファイル】ジャイプールの投稿（2026-11-27）。書き方は authoring/SNS_GUIDE.md の「札（書き方）」と「文の書き方」。
// - knot が1つの投稿、その中の stitch（= 名前）が1件のコメント。コメントの最初の行がコメント、次の行からが返事。
// - ジャイプールの常連（ヒロインの投稿にコメントする人）は4人：カムラ・フロントの女性・ファルハーナ・プージャー。
//   カムラは旅の芯なので、ジャイプールでも句点で終わる短い命令・問いの口調。フロントの女性は着いた日に誰でも会い、宿の場面に何度も出る。
//   ファルハーナは、会った場面（ジャル・マハル）の投稿にだけ書く。プージャーはフィナーレで会うので、フィナーレの投稿と、前の投稿への後のコメントだけ。
// - ヒロインの投稿は5つ：到着・ハワー・マハル（本筋のクイズ）・フィナーレ（ここまでは誰でも通る）と、ジャル・マハル・ジョーハリー・バザールのデート。
//   告白・返事のデートの投稿は書かない（人前では言わない）。関係の変化は、到着の投稿のカムラの後のコメント（# when: couple）。
// - 二人がしたことへの反応：メヘンディに何を隠したか（ジャル・マハル）、祝儀袋に手紙を入れたか（フィナーレ）、デリーの動画がばれたか（プージャーの投稿）。
// - 出会った人の投稿は、クイズの相手（サリーム・ガウラ・スシュマ・ディヴィヤ・フィナーレのカムラ）と、二つの場面に出るプージャー、
//   都市をまたぐアマン。1人1つ、新しく描く日常の写真（gt_sns_*）を1枚。アマンは着いた夜、ほかは会った場面の夜に届く（同じ夜に届く人は多くて2〜3人）。
// - 過去の投稿（# past:。ファイルの最後）：立ち絵のあるジャイプールの15人に、会う前の暮らしを写真3〜4枚ずつ（カムラ・アマンはデリーのファイル）。夜には届かない。
INCLUDE modules.ink
-> DONE

// 到着：町じゅうピンクと、「踊りは要相談」。旅のジャイプールの最初の夜に届く（デリーの到着と同じく、条件は写真だけ）。
// 後のコメントは、交際が始まった後の夜に届く（アーグラで始まっていれば、この夜に一緒に届く。どちらでも読める言葉にした）。
=== gt_post_jaipur_arrival ===
# post: heroine
# images: gt_album_j001 gt_album_j002 gt_album_j003 gt_album_j004 gt_album_j005
# likes: gt_aman
I never said I'd dance

= kamla
# speaker: gt_kamla
Dance.
# speaker: heroine
...Any room to discuss it?
# speaker: gt_kamla
None.

= kamla_couple
# timing: later
# when: couple
# when: comment gt_post_jaipur_arrival.kamla
# speaker: gt_kamla
Did you say what you wanted to say?
# speaker: heroine
I did. What I said is a secret.

// ハワー・マハル（本筋のクイズの後の夜）：ガウラの大根。フロントの女性は、宿の台所に預ける場面（その夜の宿）より先に気づいている。
// プージャーの後のコメントは、フィナーレの後に届く（花嫁の家は、ハワー・マハルの向かい）。
=== gt_post_jaipur_hawa_mahal ===
# post: heroine
# images: gt_album_j025 gt_album_j026 gt_album_j027 gt_album_j028 gt_album_j029 gt_album_j030
# when: done gt_jaipur_main_hawa_mahal_battle
# likes: gt_jaipur_hawa_woman
On the way back from the palace, I got a radish

= front
# speaker: gt_jaipur_hotel_front
If it's a radish, we'll keep it at the front desk.
# speaker: heroine
...I haven't said anything yet.
# speaker: gt_jaipur_hotel_front
The leaves are in the photo.

= pooja
# timing: later
# when: done gt_jaipur_finale_battle
# speaker: gt_pooja
That's across from our house!
# speaker: heroine
I should have waved at the window

// ジャル・マハルのデート。手が乾くまでのことは書くが、食べさせてもらったことは書かない（耳まで赤い写真 j059 も載せない）。
// ファルハーナのコメントは、模様に何を隠したかで書き分ける（名前・彼女に任せた秘密・模様だけ。3つのうち1つだけが届く）。
// 模様だけの道の「真ん中」は、その夜の宿で見つかる FARHANA と電話番号の前振り。
=== gt_post_jaipur_jal_mahal ===
# post: heroine
# images: gt_album_j056 gt_album_j057 gt_album_j060 gt_album_j061 gt_album_j062 gt_album_j064
# when: done gt_jaipur_date_jal_mahal
I can't use both hands until it dries

= farhana_name
# one_of: farhana
# when: flag gt_jaipur_mehndi_his_name
# speaker: gt_farhana
No hints for the one who's looking.
# speaker: heroine
I didn't give any from the start.

= farhana_secret
# one_of: farhana
# when: flag gt_jaipur_mehndi_her_secret
# speaker: gt_farhana
You're keeping that secret well.
# speaker: heroine
Please keep it that way.

= farhana_plain
# one_of: farhana
# when: not flag gt_jaipur_mehndi_his_name
# when: not flag gt_jaipur_mehndi_her_secret
# speaker: gt_farhana
Look closely at the middle of the palm.
# speaker: heroine
...Is there something in the middle?

// ジョーハリー・バザールのデート：初めての値切り。カムラの「欲しいものは、欲しいと言いなさい」（デリーの到着）の続き。
// 「花嫁さん？」「違います！」の写真 j067 は載せる（人前で打ち消している写真なので）。「旦那さんの分」の j071 は載せない。
=== gt_post_jaipur_johari_bazaar ===
# post: heroine
# images: gt_album_j065 gt_album_j066 gt_album_j067 gt_album_j068 gt_album_j069 gt_album_j070 gt_album_j072
# when: done gt_jaipur_date_johari_bazaar
# likes: gt_nasreen
I bargained for the first time in my life

= kamla
# speaker: gt_kamla
Could you say you wanted it?
# speaker: heroine
Yes. I said it before I bargained.
# speaker: gt_kamla
That's fine.

// フィナーレ（旅の最後の夜）：一言は、到着の投稿の「踊るとは、言ってません」を受ける。手を取る写真 j126 は載せない。
// カムラのコメントは、祝儀袋を一ルピーと手紙にしたか（gt_jaipur_envelope_letter。フィナーレの前の朝に決まる）で書き分ける。
=== gt_post_jaipur_finale ===
# post: heroine
# images: gt_album_j118 gt_album_j123 gt_album_j124 gt_album_j125 gt_album_j129
# when: done gt_jaipur_finale_battle
# likes: gt_jaipur_bride_grandmother gt_aman
I hadn't said I'd dance

= kamla_letter
# one_of: kamla
# when: flag gt_jaipur_envelope_letter
# speaker: gt_kamla
I read the letter in front of the bride.
# speaker: heroine
...What kind of face did Aman have?
# speaker: gt_kamla
Hidden behind the flowers.

= kamla_rupee
# one_of: kamla
# when: not flag gt_jaipur_envelope_letter
# speaker: gt_kamla
One rupee, received.
# speaker: heroine
May it keep going, never dividing evenly

= pooja
# speaker: gt_pooja
Your answering voice reached the end of the street!
# speaker: heroine
...The first answer shouldn't have reached.

// ───── 出会った人の投稿

// アマン：叔父の家に移ったカムラが、家具を動かして門の見える所に椅子を置いた（デリーの路地の椅子の続き）。ジャイプールに着いた夜に届く。
=== gt_post_jaipur_aman_chair ===
# post: gt_aman
# images: gt_sns_aman_grandma_chair
# where: Uncle's house
# when: done gt_delhi_epilogue
Grandmother came, and the map of the house changed

= kamla
# speaker: gt_kamla
Somewhere with a view of the gate is good.
# speaker: gt_aman
My uncle's car can't get in

= heroine
# speaker: heroine
Peanuts in Jaipur too?
# speaker: gt_aman
You found a shop on the first day.

// サリーム：彼女が土産物屋の前で大きな声を出した後、中庭の露店の絵が早く売れた（場面の後のこと）。
=== gt_post_jaipur_saleem_board ===
# post: gt_saleem
# images: gt_sns_saleem_empty_board
# where: jaipur_amber_fort
# when: done gt_jaipur_main_amber_fort_battle
The board was free early today.

= heroine
# speaker: heroine
Did my loud voice reach a little?
# speaker: gt_saleem
The part for your voice sold.

= shopkeeper
# speaker: gt_jaipur_amber_shopkeeper
...We had a slow day today.

// ガウラ：「行くなら、自分のお金で、自分の足で行く」の続き。入場券の分を、売り上げから缶に貯め始めた。
=== gt_post_jaipur_gaura_tin ===
# post: gt_jaipur_hawa_woman
# images: gt_sns_gaura_ticket_tin
# where: jaipur_hawa_mahal
# when: done gt_jaipur_main_hawa_mahal_battle
Saving up for the ticket, in tomatoes

= heroine
# speaker: heroine
How are your knees?
# speaker: gt_jaipur_hawa_woman
They're not listening today.

// スシュマ：審判の答え（二キロと、毎週日曜の電話）のとおりに詰めた漬物。息子のヴィシャールが量り直した。
=== gt_post_jaipur_sushma_pickles ===
# post: gt_jaipur_city_palace_woman
# images: gt_sns_sushma_two_kilos
# where: Kitchen at home
# when: done gt_jaipur_main_city_palace_battle
Packed exactly two kilos.

= vishal
# speaker: gt_vishal
Mom, it was two kilos and a hundred grams.
# speaker: gt_jaipur_city_palace_woman
The hundred grams is love.

= heroine
# speaker: heroine
I'm looking forward to Sunday morning.
# speaker: gt_jaipur_city_palace_woman
I already checked the time difference.

// ディヴィヤ：場面の最後にシャーストリーの隣に座り直し、影の読み方を習い始めた。
=== gt_post_jaipur_divya_shadow ===
# post: gt_jaipur_jantar_woman
# images: gt_sns_divya_shadow_notes
# where: jaipur_jantar_mantar
# when: done gt_jaipur_main_jantar_mantar_battle
Practicing reading shadows. The error is still five minutes.

= shastri
# speaker: gt_shastri
In three days, it'll be one minute.
# speaker: gt_jaipur_jantar_woman
I'll do it in two.

= heroine
# speaker: heroine
11:43. I'm rooting for you.
# speaker: gt_jaipur_jantar_woman
I'll match it to the second.

// カムラ：行列の夜の終わり、花嫁の家の階段で、二人の祖母が履き物を脱いだ。フィナーレの夜に届く。
=== gt_post_jaipur_kamla_sandals ===
# post: gt_kamla
# images: gt_sns_kamla_two_sandals
# where: The bride's house
# when: done gt_jaipur_finale_battle
Both of us have sore feet.

= grandmother
# speaker: gt_jaipur_bride_grandmother
We walked sixty years' worth.
# speaker: gt_kamla
Still not enough.

= heroine
# speaker: heroine
Kamla, please go to bed now.
# speaker: gt_kamla
I can still dance.

// プージャー：門のリボンの通行料を、いとこたちで山分けする。点数で額が違うので、額は書かない。
// 彼女のコメントは、デリーの階段井戸の動画がばれた場面（gt_jaipur_finale_after_reel）を見たかで書き分ける。
=== gt_post_jaipur_pooja_toll ===
# post: gt_pooja
# images: gt_sns_pooja_toll_split
# where: The bride's house
# when: done gt_jaipur_finale_battle
The toll: the cousins are in a meeting to split it

= heroine_reel
# one_of: heroine
# when: seen gt_jaipur_finale_after_reel
# speaker: heroine
I won't say “Eek?” anymore.
# speaker: gt_pooja
I'll get some pigeons ready.

= heroine_plain
# one_of: heroine
# when: not seen gt_jaipur_finale_after_reel
# speaker: heroine
Thank you for letting us through.
# speaker: gt_pooja
Answer at the next gate too.
# speaker: heroine
...What next gate?

// ───── 旅の終わりに届く、出会った人のその後（2026-11-27 に足した）

// ヴィシャール：ドイツへ発つ日の空港。母の漬物の入った預け荷物が、二十三キロちょうど。シティ・パレスのクイズをして、旅を終えたときに届く。
// スシュマの「百グラムは、愛よ」（旅の間の投稿 gt_post_jaipur_sushma_pickles）の続き。
=== gt_post_jaipur_vishal_scale ===
# post: gt_vishal
# images: gt_sns_vishal_scale
# where: Airport counter
# when: done gt_jaipur_main_city_palace_battle
# when: done gt_jaipur_epilogue
Checked baggage: exactly 23 kilos

= sushma
# speaker: gt_jaipur_city_palace_woman
I put the hundred grams in my carry-on.
# speaker: gt_vishal
...No wonder it felt heavy.

= heroine
# speaker: heroine
I hope the pickles fly safely.

// アマン：式の夜明け、片付いた会場の隅で、椅子に座る祖母。旅を終えたときに届く。
=== gt_post_jaipur_aman_dawn ===
# post: gt_aman
# images: gt_sns_aman_dawn
# where: The bride's house
# when: done gt_jaipur_epilogue
The one who danced to the very end was my grandmother

= kamla
# speaker: gt_kamla
I wasn't asleep. I sat and listened.

= heroine
# speaker: heroine
Kamla, thank you for all your hard work.
# speaker: gt_aman
Grandmother said you two too.

// ───── 過去の投稿（会うと人物ページで読める。夜には届かない）
// 二人に会う前の、その人の暮らし。場面の種明かし（窓の本当の数、宝の最後の印、印刷の絵の出どころなど）は書かない。
// 1人分は新しいものから。写真は立ち絵のある人ごとに3枚以上（クイズの相手と常連は4枚）。コメントは、その人を知っている立ち絵のある人だけ。

// サリーム（4枚）：場面の絵を描く前に鏡の間に座った日々、猿、八年前の最初の日。隣の土産物屋の店主は、昔から見ている。
=== gt_past_saleem_mirror ===
# post: gt_saleem
# past: Last month
# images: gt_sns_saleem_mirror_sketch
# where: jaipur_amber_fort
Hall of Mirrors, day three. The guard nodded to me.

= shopkeeper
# speaker: gt_jaipur_amber_shopkeeper
Does sitting there so much really sell anything?
# speaker: gt_saleem
I don't sit to sell.

=== gt_past_saleem_monkey ===
# post: gt_saleem
# past: Last summer
# images: gt_sns_saleem_monkey_gold
# where: jaipur_amber_fort
A monkey took my gold plate.

= shopkeeper
# speaker: gt_jaipur_amber_shopkeeper
It dropped it in front of my shop.

=== gt_past_saleem_first_day ===
# post: gt_saleem
# past: Eight years ago
# images: gt_sns_saleem_first_corner gt_sns_saleem_first_board
# where: jaipur_amber_fort
From today, I paint here.

// ガウラ（4枚）：窓を数える、朝四時の市場、孫にもらった携帯。花嫁の祖母は、向かいの窓から毎朝見ている（ガウラは知らない）。
=== gt_past_gaura_windows ===
# post: gt_jaipur_hawa_woman
# past: Last month
# images: gt_sns_gaura_window_tally
# where: jaipur_hawa_mahal
I counted the windows. Nine hundred fifty-one again.

= pooja
# speaker: gt_pooja
Is it different from the guide's number?
# speaker: gt_jaipur_hawa_woman
One of them is wrong.

=== gt_past_gaura_market ===
# post: gt_jaipur_hawa_woman
# past: Last winter
# images: gt_sns_gaura_dawn_radish gt_sns_gaura_dawn_bundle
# where: The wholesale market
4 a.m. Today's radishes look good.

= grandmother
# speaker: gt_jaipur_bride_grandmother
The umbrella is first again this morning.
# speaker: gt_jaipur_hawa_woman
...Who are you?

=== gt_past_gaura_phone ===
# post: gt_jaipur_hawa_woman
# past: Five years ago
# images: gt_sns_gaura_new_phone
My grandson gave me a phone. What do you do with this?

// スシュマ（4枚）：息子の旅支度、季節の漬物、古いアルバム。コメントは息子のヴィシャール。
=== gt_past_sushma_suitcase ===
# post: gt_jaipur_city_palace_woman
# past: Last week
# images: gt_sns_sushma_big_suitcase
# where: Living room at home
I chose the biggest bag for Germany

= vishal
# speaker: gt_vishal
Mom, the bag alone is five kilos.
# speaker: gt_jaipur_city_palace_woman
That's the light one.

=== gt_past_sushma_mango ===
# post: gt_jaipur_city_palace_woman
# past: This summer
# images: gt_sns_sushma_mango_jars gt_sns_sushma_mango_basin
# where: Roof at home
Mango pickle, sunbathing on the roof

=== gt_past_sushma_album ===
# post: gt_jaipur_city_palace_woman
# past: Three years ago
# images: gt_sns_sushma_old_album
From an old album. When I was smaller than the jar.

= vishal
# speaker: gt_vishal
Mom, delete this.
# speaker: gt_jaipur_city_palace_woman
I don't know how to delete.

// ディヴィヤ（4枚）：論文の最後の章、山の観測所、母の口ぐせ。ジャイプールに知り合いの立ち絵の人はいないので、コメントなし。
=== gt_past_divya_thesis ===
# post: gt_jaipur_jantar_woman
# past: Last month
# images: gt_sns_divya_last_chapter
# where: Research institute
The last chapter. Fourth cup of coffee.

=== gt_past_divya_observatory ===
# post: gt_jaipur_jantar_woman
# past: Last winter
# images: gt_sns_divya_dome_night gt_sns_divya_cold_console
# where: Mountain observatory
Night shift at the observatory. My fingers are numb.

=== gt_past_divya_mother ===
# post: gt_jaipur_jantar_woman
# past: Three years ago
# images: gt_sns_divya_mother_almanac
# where: Family home in Jaipur
I told my mother about my research. She said, “So what time?”

// プージャー（4枚）：門の問題づくり、いとこの縁談、大学の討論大会。コメントはナーニー（花嫁の祖母）。
=== gt_past_pooja_questions ===
# post: gt_pooja
# past: Last week
# images: gt_sns_pooja_question_meeting
# where: The bride's house
Making the gate questions at the cousins' meeting!

= grandmother
# speaker: gt_jaipur_bride_grandmother
Let me ask one too.
# speaker: gt_pooja
Nani, you watch from the window.

=== gt_past_pooja_engagement ===
# post: gt_pooja
# past: Six months ago
# images: gt_sns_pooja_engagement_box gt_sns_pooja_engagement_sweet
# where: The bride's house
A cousin's marriage is settled! He's from Delhi.

= grandmother
# speaker: gt_jaipur_bride_grandmother
Even from Delhi, he's a good man.
# speaker: gt_pooja
From Delhi?

=== gt_past_pooja_debate ===
# post: gt_pooja
# past: Two years ago
# images: gt_sns_pooja_debate_stage
# where: University hall
Won the debate tournament. She said no microphone needed.

// ファルハーナ（4枚）：店の夢の貯金、結婚式の季節、遊歩道の最初の日。ナスリーンとは花嫁の客を紹介し合う仲。
=== gt_past_farhana_fan ===
# post: gt_farhana
# past: Last week
# images: gt_sns_farhana_fan_box
# where: jaipur_jal_mahal
# likes: gt_nasreen
I've saved enough for the fan. Now for the shop.

=== gt_past_farhana_brides ===
# post: gt_farhana
# past: Last winter
# images: gt_sns_farhana_bride_hands gt_sns_farhana_tired_wrist
Three brides in one day. My wrist is at its limit.

= nasreen
# speaker: gt_nasreen
We sold three sets of bangles too.
# speaker: gt_farhana
Let's split the referral fee in half.

=== gt_past_farhana_first_day ===
# post: gt_farhana
# past: Three years ago
# images: gt_sns_farhana_own_hand
# where: jaipur_jal_mahal
First day on the promenade. I only drew on my own hand.

// ヴィシャール（3枚）：内定と秤、去年の夏の屋上。
=== gt_past_vishal_scale ===
# post: gt_vishal
# past: Three months ago
# images: gt_sns_vishal_scale_box
Job offer in Germany. The first thing I bought was a scale.

= sushma
# speaker: gt_jaipur_city_palace_woman
A scale before your mother?
# speaker: gt_vishal
...I told Mom too.

=== gt_past_vishal_roof ===
# post: gt_vishal
# past: Last summer
# images: gt_sns_vishal_roof_cot gt_sns_vishal_roof_stars
# where: Roof at home
Too hot, so I slept on the roof

= sushma
# speaker: gt_jaipur_city_palace_woman
Don't kick the pickle jars.
# speaker: gt_vishal
I already kicked two.

// シャーストリー（3枚）：毎朝の影と、孫に習う携帯。ジャイガルの茶屋の老人は、町の年寄り仲間。
=== gt_past_shastri_shadow ===
# post: gt_shastri
# past: Last week
# images: gt_sns_shastri_morning_shadow
# where: jaipur_jantar_mantar
# likes: gt_jaipur_jaigarh_old_man
This morning's shadow is exactly on time too.

=== gt_past_shastri_phone ===
# post: gt_shastri
# past: Last year
# images: gt_sns_shastri_two_phones gt_sns_shastri_phone_lesson
My grandson taught me the phone. It's harder than shadows.

= old_man
# speaker: gt_jaipur_jaigarh_old_man
My grandson types mine.
# speaker: gt_shastri
That's cheating.

// ラージュー（3枚）：新しい地図（最後の印は見せない）と、初めて売れた日。
=== gt_past_raju_maps ===
# post: gt_raju
# past: Last week
# images: gt_sns_raju_new_maps gt_sns_raju_red_cross
# where: jaipur_jaigarh_fort
Three new maps. The X marks are a secret.

=== gt_past_raju_first_sale ===
# post: gt_raju
# past: Last year
# images: gt_sns_raju_first_sale
# where: jaipur_jaigarh_fort
Sold my first map in front of the cannon!

= old_man
# speaker: gt_jaipur_jaigarh_old_man
What did you buy with the money?
# speaker: gt_raju
A red pen.

// ナスリーン（3枚）：職人の路地の新しい炉と、割れやすい腕輪。
=== gt_past_nasreen_furnace ===
# post: gt_nasreen
# past: Last month
# images: gt_sns_nasreen_new_furnace gt_sns_nasreen_lac_hands
# where: Craftsmen's alley
My husband's furnace is new. The heat is brand new too.

=== gt_past_nasreen_broken ===
# post: gt_nasreen
# past: Last year
# images: gt_sns_nasreen_broken_bangles
# where: jaipur_johari_bazaar
My brother-in-law broke ten while carrying them.

// カヴィヤ（3枚。ママの携帯で書いている）：遠足の前の晩と、去年の自転車。
=== gt_past_kavya_trip ===
# post: gt_kavya
# past: Last week
# images: gt_sns_kavya_trip_bag
Tomorrow is the school trip. I'm okay with mummies.

=== gt_past_kavya_bicycle ===
# post: gt_kavya
# past: Last year
# images: gt_sns_kavya_bicycle gt_sns_kavya_bike_knee
I rode a bicycle. I fell down three times.

// フロントの女性（3枚）：結婚式に行くお客さんのための一ルピー玉と、宿の屋上の山羊。
=== gt_past_front_rupees ===
# post: gt_jaipur_hotel_front
# past: Last week
# images: gt_sns_jaipur_front_rupee_bowl
# where: jaipur_hotel_hub
I refilled the one-rupee coins at the front desk.

=== gt_past_front_goat ===
# post: gt_jaipur_hotel_front
# past: Last year
# images: gt_sns_jaipur_front_roof_goat gt_sns_jaipur_front_goat_stare
# where: Hotel roof
A goat on the roof again. Where do they come from?

// 店主（3枚）：観光バスの日と、象の置物。
=== gt_past_shopkeeper_buses ===
# post: gt_jaipur_amber_shopkeeper
# past: Last week
# images: gt_sns_amber_shop_buses
# where: jaipur_amber_fort
Three tour buses. A good day.

=== gt_past_shopkeeper_elephants ===
# post: gt_jaipur_amber_shopkeeper
# past: Last year
# images: gt_sns_amber_shop_elephants gt_sns_amber_shop_broken_trunk
# where: jaipur_amber_fort
Rearranged the elephant figures. One lost its decorative tassel. I won't sell that one.

// 花嫁の祖母（3枚）：窓から見るガンガウルと、向かいの歩道の日傘（ガウラの日傘。名前は知らない）。
=== gt_past_bride_grandmother_gangaur ===
# post: gt_jaipur_bride_grandmother
# past: This spring
# images: gt_sns_bride_nani_gangaur gt_sns_bride_nani_lattice
# where: The bride's house
The last Gangaur with my granddaughter. Next year I'll watch it from a window in her new home.

=== gt_past_bride_grandmother_parasol ===
# post: gt_jaipur_bride_grandmother
# past: Last year
# images: gt_sns_bride_nani_parasol
# where: The bride's house
The umbrella across the street opened again today.

= pooja
# speaker: gt_pooja
Nani is stuck to the window again.
# speaker: gt_jaipur_bride_grandmother
Looking is free.

// ジャイガルの茶屋の老人（3枚。投稿は孫のラージューが打っている）：今日の杯数と、昔の話。
=== gt_past_jaigarh_old_man_chai ===
# post: gt_jaipur_jaigarh_old_man
# past: Last week
# images: gt_sns_jaigarh_chai_pot gt_sns_jaigarh_chai_cups
# where: jaipur_jaigarh_fort
Chai today: ninety-eight cups. My grandson counted.

= raju
# speaker: gt_raju
I typed it too.

=== gt_past_jaigarh_old_man_story ===
# post: gt_jaipur_jaigarh_old_man
# past: Last year
# images: gt_sns_jaigarh_raju_runs
# where: jaipur_jaigarh_fort
I told old stories, and my grandson ran away.
