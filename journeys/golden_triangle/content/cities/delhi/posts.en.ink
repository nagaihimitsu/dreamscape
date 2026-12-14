// 【SNS の投稿のファイル】デリーの投稿（2026-11-27）。書き方は authoring/SNS_GUIDE.md の「札（書き方）」と「文の書き方」。
// - knot が1つの投稿、その中の stitch（= 名前）が1件のコメント。コメントの最初の行がコメント、次の行からが返事。
// - デリーの常連（ヒロインの投稿にコメントする人）は4人：カムラ・ルーヒー・モヌ・クナール（自己紹介は progression/story.json の people の sns）。
// - ヒロインの投稿は5つ：到着・クトゥブ・ミナール・インド門・チャンドニー・チョーク・アグラセン・キ・バオリ。
// - 出会った人の投稿（「出会った人の投稿」の所）。1人1つ（常連は2つまで）、写真は1枚で、たいてい会った場面の夜に届く：
//   常連：モヌ（インド門の写真。1回目の3択で3通りのうち1つだけ届く／村の上映会）、クナール（階段井戸の動画／次の撮影の下見）、
//         カムラ（段ボール、あと三つ）、ルーヒー（地下鉄の女性車両）。
//   クイズの相手：ニディ（帰りのバス）、ラームキシャン（柱の小さな土産）、スレーシュ（特記事項なし）、ハミード（雨が一本）、アマン（招待状）。
//   2つの場面に出る人・都市をまたぐ人：ミーナ（押し花）、ハルバンス（まん丸のローティー）。
//   新しい写真（gt_sns_*）は public/assets/sns/<ID>.webp。ほかの人（駅の3人も）には、旅の間に届く投稿はない。
// - 過去の投稿（# past:。二人に会う前の暮らし。会うと人物ページで読め、夜には届かず、増えない）：立ち絵のあるデリーの全員（役だけの人・駅の3人も）に
//   写真3枚ずつ（常連とクイズの相手は1枚の投稿を3つ、ほかは1枚と2枚の投稿を2つ）。1人分は新しいものから。ファイルの最後の「過去の投稿」の所。
// - 関係の変化は、インド門の投稿のモヌの後のコメント（# when: couple）。アーグラ・ジャイプールで交際が始まった夜にも届く。
INCLUDE modules.ink
-> DONE

// 到着：カムラの段ボールの地図。旅の最初の夜に届く。
// 後のコメントは、エピローグ（五行のデリー、全部行った）を見た後、都市を出るときに届く。
=== gt_post_delhi_arrival ===
# post: heroine
# images: gt_album_d002 gt_album_d003 gt_album_d005
Guidebook failed on day one

= kamla
# speaker: gt_kamla
The photos are too pretty.
# speaker: heroine
...That's the second fail.

= kamla_after
# timing: later
# when: done gt_delhi_epilogue
# speaker: gt_kamla
Did you visit all five lines?
# speaker: heroine
All of them. Even the third tree's shade

// クトゥブ・ミナール：鉄の柱と、理科の先生（対決の後の夜に届く）。
=== gt_post_delhi_qutb_minar ===
# post: heroine
# images: gt_album_d016 gt_album_d017 gt_album_d022
# when: done gt_delhi_main_qutb_minar_battle
I stopped them, and the teacher scolded me anyway

= kamla
# speaker: gt_kamla
Is the fence still there?
# speaker: heroine
Have you ever hugged it?
# speaker: gt_kamla
If I explain it, it's boring.

// インド門のデート。写真は、選んだ道で撮れたものだけが載る（十三人目・十四人・アイス、探した・探さなかった）。
=== gt_post_delhi_india_gate ===
# post: heroine
# images: gt_album_d054 gt_album_d056 gt_album_d057 gt_album_d058 gt_album_d061 gt_album_d062
# when: done gt_delhi_date_india_gate
# likes: gt_kamla
# likes: gt_roohi if met gt_roohi
Twelve more relatives

= monu
# speaker: gt_monu
Dadi sound asleep on the bus home
# speaker: heroine
Thank her for the fried bread when she wakes up

= monu_couple
# timing: later
# when: couple
# when: comment gt_post_delhi_india_gate.monu
# speaker: gt_monu
Dadi said, "See?"
# speaker: heroine
...You don't have to translate that

// チャンドニー・チョークのデート。カムラのコメントは、誰が「バス」と言ったかで書き分ける（どちらのフラグもない道では来ない）。
// ルーヒーの後のコメントは、腹を壊した翌朝の宿の場面（キチュリーとクミンの水）を見た後の夜に届く。
=== gt_post_delhi_chandni_chowk ===
# post: heroine
# images: gt_album_d044 gt_album_d047 gt_album_d048 gt_album_d049 gt_album_d051 gt_album_d052
# when: done gt_delhi_date_chandni_chowk
"Enough" means "bus"

= kamla_said
# one_of: kamla
# when: flag gt_delhi_said_bas
# speaker: gt_kamla
Could you say "bus"?
# speaker: heroine
Yes. The other kind, not the vehicle

= kamla_for_her
# one_of: kamla
# when: flag gt_delhi_bas_for_her
# speaker: gt_kamla
Could you say "bus"?
# speaker: heroine
...My friend told me to
# speaker: gt_kamla
Next time, say it yourself.

= roohi
# timing: later
# when: seen gt_delhi_hotel_sick_morning
# speaker: gt_roohi
I'm fine up to forty
# speaker: heroine
I heard you cried all night

// アグラセン・キ・バオリのデート。クナールの後のコメントは、アーグラの宿で動画に気づかれた夜（gt_agra_arrive_reel）に届く。
=== gt_post_delhi_agrasen_baoli ===
# post: heroine
# images: gt_album_d073 gt_album_d077 gt_album_d081
# when: done gt_delhi_date_agrasen_baoli
# likes: gt_roohi if met gt_roohi
My first scream ever came out as a question

= kunal
# speaker: gt_kunal
I put the bonus in, just as you asked
# speaker: heroine
Did you hide my face?
# speaker: gt_kunal
The pigeon is hiding it

= kunal_views
# timing: later
# when: seen gt_agra_arrive_reel
# speaker: gt_kunal
The bonus is getting more views than the main one
# speaker: heroine
...I said it was a bonus

// ───── 出会った人の投稿

// モヌ：インド門の写真を自分の投稿に。1回目の3択で、モヌの携帯に残った写真が違う（3つのうち1つだけが届く）。
// 主人公が撮った十三人目（彼女が祖母の隣に入った）。
=== gt_post_delhi_monu_thirteen ===
# post: gt_monu
# images: gt_album_d056
# where: delhi_india_gate
# when: done gt_delhi_date_india_gate
# when: not flag gt_delhi_photo_both_in
# when: not flag gt_delhi_india_gate_ice
The thirteenth person is a foreigner

= heroine
# speaker: heroine
Aren't I too much in the middle?
# speaker: gt_monu
Because Dadi wouldn't let go

// 写真屋を呼んで、二人とも入った十四人。
=== gt_post_delhi_monu_fourteen ===
# post: gt_monu
# images: gt_album_d057
# where: delhi_india_gate
# when: flag gt_delhi_photo_both_in
Two foreigners got in

= heroine
# speaker: heroine
What will they call you in the village?
# speaker: gt_monu
Dadi's friend

// アイスを買いに走った道：彼女が撮った、十二人と、走ってくる一人。
=== gt_post_delhi_monu_ice ===
# post: gt_monu
# images: gt_album_d058
# where: delhi_india_gate
# when: flag gt_delhi_india_gate_ice
Thirteenth person, ice-cream runner

= heroine
# speaker: heroine
Did the ice cream arrive before it melted?
# speaker: gt_monu
Half of it was dropped by the great-grandchild

// クナール：階段井戸の新しい動画（ジャスミートの本物の悲鳴と、おまけの鳩）。
=== gt_post_delhi_kunal_baoli ===
# post: gt_kunal
# images: gt_album_d080 gt_album_d078
# where: delhi_agrasen_baoli
# when: done gt_delhi_date_agrasen_baoli
New video. Two real screams

= heroine
# speaker: heroine
Jasmeet's was amazing
# speaker: gt_kunal
She says so too

= roohi
# when: met gt_roohi
# speaker: gt_roohi
That's a guest at our guesthouse!
# speaker: heroine
Don't watch it at night

// モヌ：村に帰った夕方、ダーディーが近所の人に携帯の写真を見せる（インド門のデートの夜に届く。帰りのバスの後の夕方）。
// 携帯の画面の中身は写さないので、十三人目・十四人・アイスのどの道でも同じ投稿。
=== gt_post_delhi_monu_village ===
# post: gt_monu
# images: gt_sns_monu_village
# where: A village in Haryana
# when: done gt_delhi_date_india_gate
Dadi's movie night in the village

= heroine
# speaker: heroine
Grandma looks so proud!
# speaker: gt_monu
Third showing today

// クナール：次の撮影の下見（夜の屋敷の階段に、ジャスミートの白い布）。デリーを終えた後の夜に届く（アーグラにいるときのこともある）。
// 下見の場所は明かさない（# where: なし）。
=== gt_post_delhi_kunal_location ===
# post: gt_kunal
# images: gt_sns_kunal_location
# when: done gt_delhi_date_agrasen_baoli
# when: city delhi
# likes: gt_roohi if met gt_roohi
Scouting the next spot

= jasmeet
# speaker: gt_jasmeet
Give my cloth back
# speaker: gt_kunal
When the shoot is over

= heroine
# speaker: heroine
I'm not going
# speaker: gt_kunal
I haven't invited you yet

// カムラ：引っ越しの朝の戸口（段ボールが三つ）。デリーの2日目の夜から、エピローグの前まで（エピローグの翌朝に車で出るため）。
=== gt_post_delhi_kamla_boxes ===
# post: gt_kamla
# images: gt_sns_kamla_last_boxes
# where: A house in the alley
# when: day >= 2
# until: done gt_delhi_epilogue
# likes: gt_roohi if met gt_roohi
Three more boxes.

= heroine
# speaker: heroine
Shall I help?
# speaker: gt_kamla
I have enough people giving orders.

// ルーヒー：地下鉄の女性車両（作文の場面の後、その夜に届く）。作文の題がメトロになったかで、返事を書き分ける。
// メトロにならなかった道の返事は、駅の場面の伝言（誰にも見せない作文）を先に言わない。
=== gt_post_delhi_roohi_metro ===
# post: gt_roohi
# images: gt_sns_roohi_metro
# where: The women's car of the metro
# when: seen gt_delhi_hotel_homework
# likes: gt_kamla
In the front car again today

= heroine_essay
# one_of: heroine
# when: flag gt_delhi_roohi_metro_essay
# speaker: heroine
A kid doing homework on the floor, really there!
# speaker: gt_roohi
He writes his essay here, too

= heroine_monument
# one_of: heroine
# when: not flag gt_delhi_roohi_metro_essay
# speaker: heroine
A kid doing homework on the floor, really there!
# speaker: gt_roohi
I won't put it in the essay, though

// ニディ：遠足の帰りのバス（レッド・フォートのクイズの夜に届く）。約束を破った子はバスで歌う決まりだった。
=== gt_post_delhi_nidhi_bus ===
# post: gt_nidhi
# images: gt_sns_nidhi_bus
# where: The bus home
# when: done gt_delhi_main_red_fort_battle
# likes: gt_anjali gt_faiz
Nobody sang on the bus home

= heroine
# speaker: heroine
Are all thirty-nine here?
# speaker: gt_nidhi
I counted. Three times

= sonu
# speaker: gt_sonu
Teacher, I can sing now
# speaker: gt_nidhi
Go to sleep.

// ラームキシャン：帰りの夜行バスで、鉄の柱の小さな土産を手のひらに（クトゥブ・ミナールのクイズの夜に届く）。
=== gt_post_delhi_ramkishan_souvenir ===
# post: gt_delhi_qutb_man
# images: gt_sns_ramkishan_pillar
# where: The night bus home
# when: done gt_delhi_main_qutb_minar_battle
I can't hug it, so I bought a small one

= heroine
# speaker: heroine
Is it the kind that doesn't rust?
# speaker: gt_delhi_qutb_man
It's cheap. If it rusts, it becomes a lesson

// スレーシュ：誰も誰にも会わなかった日の、家の机（フマユーン廟のクイズの夜に届く）。椅子の背のクルタの胸ポケットは空。
// メヘルの「異議なし」は、廟での口裏合わせへの返事。スレーシュは返事をしない。
=== gt_post_delhi_suresh_desk ===
# post: gt_suresh
# images: gt_sns_suresh_desk
# when: done gt_delhi_main_humayun_tomb_battle
# likes: gt_meena if done gt_delhi_date_lodhi_garden
Nothing special to report today

= mehr
# speaker: gt_mehr
No objection

// ミーナ：古い本に挟んだ薔薇の押し花（フマユーン廟のクイズとロディ・ガーデンのデートの両方の後の夜に届く。順はどちらでも二本目）。
// スレーシュのコメントは、ロディ・ガーデンで、写真をメヘルに送ってみたらと勧めた道だけ（隠すのをやめかけている）。
=== gt_post_delhi_meena_book ===
# post: gt_meena
# images: gt_sns_meena_book
# when: done gt_delhi_main_humayun_tomb_battle
# when: done gt_delhi_date_lodhi_garden
Second pressed flower now

= heroine
# speaker: heroine
Does it still smell nice?
# speaker: gt_meena
It smells like the book now

= suresh
# when: flag gt_delhi_suresh_encouraged
# speaker: gt_suresh
Keep that book closed
# speaker: gt_meena
It's closed

// ハミード：店の棚、ミッティ（雨の匂い）の瓶が一本ぶん空いた（ジャーマー・マスジドのクイズの夜に届く）。
// ゾヘブへの返事で、ハミードが息子と電話で話したことが分かる（ハミードの過去の投稿は九〜十年前のものだけ。下の「過去の投稿」）。
=== gt_post_delhi_hamid_shelf ===
# post: gt_delhi_jama_old_man
# images: gt_sns_hamid_shelf
# where: delhi_jama_masjid
# when: done gt_delhi_main_jama_masjid_battle
One umbrella sold

= zoheb
# speaker: gt_zoheb
Grandpa, your first post in nine years?
# speaker: gt_delhi_jama_old_man
My son taught me again

// ハルバンス：ランガルの台所、夕方のローティーは全部まん丸（バングラー・サーヒブのデートの夜に届く）。
// アーグラのグル・カ・タールの再会（息子）は先に言わない。
=== gt_post_delhi_harbans_roti ===
# post: gt_harbans
# images: gt_sns_harbans_roti
# where: delhi_bangla_sahib
# when: done gt_delhi_date_bangla_sahib
Everything in the evening batch is perfectly round. Boring

= heroine
# speaker: heroine
I'm going out to make maps again
# speaker: gt_harbans
There are still so many countries

// アマン：空になった祖母の家で、結婚式の招待状を書く（エピローグの後、都市を出るときに届く）。横で祖母が落花生を割っている。
=== gt_post_delhi_aman_invitations ===
# post: gt_aman
# images: gt_sns_aman_invitations
# where: Grandmother's house
# when: done gt_delhi_epilogue
Two hundred invitations left

= kamla
# speaker: gt_kamla
Your handwriting is crooked.
# speaker: gt_aman
...It's past midnight

= heroine
# speaker: heroine
I received one
# speaker: gt_aman
Grandmother asks if you've replied yet
# speaker: heroine
...It's only been one night

// ───── 後の都市で届く、出会った人のその後（2026-11-27 に足した。二人のしたことや、前の都市の出来事が返ってくる）

// クナール：階段井戸の動画の「おまけ」が、勝手に切り抜かれて出回る。アーグラの宿で動画に気づかれた夜に届く（3つ目の投稿）。
=== gt_post_delhi_kunal_clip ===
# post: gt_kunal
# images: gt_sns_kunal_clip
# where: A cafe near the university
# when: seen gt_agra_arrive_reel
Clips are going around without my say

= heroine
# speaker: heroine
...Can't you delete them?
# speaker: gt_kunal
The internet doesn't delete

= jasmeet
# speaker: gt_jasmeet
Watch the main video, too

// スレーシュ：ロディ・ガーデンで、写真を送ってみたらと勧めた道だけ。駅の伝言（今夜、カビールが夕食に来る）の後に届く。
// 「本日、特記事項なし」（フマユーン廟の夜）の続き。
=== gt_post_delhi_suresh_dinner ===
# post: gt_suresh
# images: gt_sns_suresh_dinner
# where: The dining table at home
# when: flag gt_delhi_suresh_encouraged
# when: seen gt_delhi_depart_station
Something to report today. One more person at dinner

= mehr
# speaker: gt_mehr
Uncle, please delete that photo
# speaker: gt_suresh
I keep the records.

= heroine
# speaker: heroine
I want to hear the report
# speaker: gt_suresh
Reports come from the person themselves

// ラームキシャン：反対していたデリーの大学の願書を、娘と二人で書いた。アーグラの観光を一つ終えた夜に届く。
// 机の上に、クトゥブ・ミナールの土産の柱の置き物（旅の間の投稿 gt_post_delhi_ramkishan_souvenir）。
=== gt_post_delhi_ramkishan_application ===
# post: gt_delhi_qutb_man
# images: gt_sns_ramkishan_application
# where: The desk at home
# when: done gt_delhi_main_qutb_minar_battle
# when: count agra_stories >= 1
My daughter and I wrote a university application

= heroine
# speaker: heroine
Teacher, any objection?
# speaker: gt_delhi_qutb_man
Withdrawn. Blame the pillar

// モヌ：インド門のデートをして、交際が始まった夜だけ届く。村の布屋で、ダーディーが婚礼の布を広げている。
// 「二人はいつ結婚するのか」と、コメントの「ダーディーが「ほらね」って」の、さらに先。
=== gt_post_delhi_monu_bridal_cloth ===
# post: gt_monu
# images: gt_sns_monu_bridal_cloth
# where: The cloth shop in the village
# when: done gt_delhi_date_india_gate
# when: couple
Dadi has started picking out wedding cloth

= heroine
# speaker: heroine
It's too early!
# speaker: gt_monu
I already translated it

// ルーヒー：作文が返ってきた。駅の伝言の後に届く。作文の題で2つに分かれ、1つだけが届く。
// 女性車両の作文：クラスで読まれて、点はまあまあ。車両の子たちに見せた。
=== gt_post_delhi_roohi_essay_metro ===
# post: gt_roohi
# images: gt_sns_roohi_essay_metro
# where: The women's car of the metro
# when: flag gt_delhi_roohi_metro_essay
# when: seen gt_delhi_depart_station
The essay was pretty good!

= heroine
# speaker: heroine
Did you show it to the people in the car, too?
# speaker: gt_roohi
A reading in three stations

// インド門の作文：満点。引き出しには、誰にも見せない女性車両の作文（駅の伝言のとおり。中身は写さない）。
=== gt_post_delhi_roohi_essay_monument ===
# post: gt_roohi
# images: gt_sns_roohi_essay_monument
# where: Hotel front desk
# when: seen gt_delhi_hotel_homework
# when: not flag gt_delhi_roohi_metro_essay
# when: seen gt_delhi_depart_station
Full marks for the India Gate essay

= heroine
# speaker: heroine
I want to read the one in the drawer, too
# speaker: gt_roohi
...It's a secret

// ───── 過去の投稿（会うと人物ページで読める。夜には届かない）
// 二人に会う前の暮らし。場面の種明かし・ヒロインが守った秘密・フィナーレの手がかり（女性車両・月の池・香辛料・城の灯り）は書かない。
// コメントは、その人を知っている立ち絵のある人だけ。1人分は新しいものから。

// カムラ（落花生・引っ越しを決めた日・路地の椅子）。椅子の片方は、亡き夫の席（フィナーレの前に、そうとは言わない）。
=== gt_past_kamla_peanut_cart ===
# post: gt_kamla
# past: Last week
# images: gt_sns_kamla_peanut_cart
# where: The alley
The peanut seller raised his price again.

= okami
# speaker: gt_delhi_hotel_okami
Get mine too
# speaker: gt_kamla
Bargain for yourself.

=== gt_past_kamla_flat_boxes ===
# post: gt_kamla
# past: Last month
# images: gt_sns_kamla_flat_boxes
# where: A house in the alley
I've decided on Jaipur.

= aman
# speaker: gt_aman
I'll do the packing
# speaker: gt_kamla
I give the orders.

=== gt_past_kamla_two_chairs ===
# post: gt_kamla
# past: Last winter
# images: gt_sns_kamla_two_chairs
# where: The alley
Two chairs. One is for luggage.

= roohi
# speaker: gt_roohi
Can I sit in that chair?
# speaker: gt_kamla
No.

// ルーヒー（忘れ物の箱・兄のクリケット・カムラに習った値切り）。
=== gt_past_roohi_lost_box ===
# post: gt_roohi
# past: Last week
# images: gt_sns_roohi_lost_box
# where: Hotel front desk
Lost items are my job

= okami
# speaker: gt_delhi_hotel_okami
Roohi, bring that thing
# speaker: gt_roohi
Which one?

=== gt_past_roohi_cricket ===
# post: gt_roohi
# past: Last month
# images: gt_sns_roohi_cricket
# where: The alley
My brother's cricket. I fetch the balls

=== gt_past_roohi_vegetables ===
# post: gt_roohi
# past: Last summer
# images: gt_sns_roohi_vegetables
# likes: gt_delhi_hotel_okami
I learned bargaining from Grandma Kamla

= kamla
# speaker: gt_kamla
Still too soft.

// モヌ（割れた画面・去年の望遠・村の水牛）。去年の名前探しは、デートの前の話として。
=== gt_past_monu_cracked_phone ===
# post: gt_monu
# past: Last week
# images: gt_sns_monu_cracked_phone
The third crack in my screen

=== gt_past_monu_zoom_names ===
# post: gt_monu
# past: Last year
# images: gt_sns_monu_zoom_names
# where: delhi_india_gate
Took it with zoom. Still can't read it

=== gt_past_monu_buffalo ===
# post: gt_monu
# past: Two years ago
# images: gt_sns_monu_buffalo
# where: A village in Haryana
Our buffalo hates photos

// クナール（ジャスミートが台詞を忘れる・再生数・初めての撮影）。
=== gt_past_kunal_yawn ===
# post: gt_kunal
# past: Last week
# images: gt_sns_kunal_yawn
During the shoot, Jasmeet forgot her line

= jasmeet
# speaker: gt_jasmeet
Because you shoot at midnight
# speaker: gt_kunal
It only comes out at night

=== gt_past_kunal_editing ===
# post: gt_kunal
# past: Last month
# images: gt_sns_kunal_editing
New video, 17 views. Three are my mother

= jasmeet
# speaker: gt_jasmeet
The other fourteen are mine
# speaker: gt_kunal
...Thank you

=== gt_past_kunal_tripod ===
# post: gt_kunal
# past: One year ago
# images: gt_sns_kunal_tripod
# likes: gt_jasmeet
First shoot. The tripod fell first

// ニディ（遠足の下見・運動会・笛）。ファイズが話さなくなった話は書かない。
=== gt_past_nidhi_scouting ===
# post: gt_nidhi
# past: Last week
# images: gt_sns_nidhi_scouting
# where: delhi_red_fort
Field trip scouting. Three toilets

= anjali
# speaker: gt_anjali
Teacher, the numbers in the handout are off
# speaker: gt_nidhi
Fixed.

=== gt_past_nidhi_sports_day ===
# post: gt_nidhi
# past: Last autumn
# images: gt_sns_nidhi_sports_day
# where: The school yard
Sports day. Sonu's salute beat the principal's

= sonu
# speaker: gt_sonu
I practiced!
# speaker: gt_nidhi
Practice running, too.

=== gt_past_nidhi_whistles ===
# post: gt_nidhi
# past: Three years ago
# images: gt_sns_nidhi_whistles
Third whistle. The first two don't sound

// ラームキシャン（錆の実験・娘の点数・父の古い写真）。娘のデリーの大学の話は書かない。
=== gt_past_ramkishan_nails ===
# post: gt_delhi_qutb_man
# past: Last week
# images: gt_sns_ramkishan_nails
# where: The science room
Nail rust experiment. No magic again this week

=== gt_past_ramkishan_laddoo ===
# post: gt_delhi_qutb_man
# past: Two years ago
# images: gt_sns_ramkishan_laddoo
My daughter got 98 in science. More than her father

=== gt_past_ramkishan_father ===
# post: gt_delhi_qutb_man
# past: Three years ago
# images: gt_sns_ramkishan_father
Father's old photo. The pillar before the fence

// スレーシュ（釣り銭・三紙の見出し・退職の日）。薔薇・ミーナ・笑う会は書かない。
=== gt_past_suresh_coins ===
# post: gt_suresh
# past: Last week
# images: gt_sns_suresh_coins
The grocer's change is two rupees short

= mehr
# speaker: gt_mehr
Uncle, it's two rupees
# speaker: gt_suresh
Two rupees are still rupees

=== gt_past_suresh_three_papers ===
# post: gt_suresh
# past: Last month
# images: gt_sns_suresh_three_papers
Three papers, three different headlines

=== gt_past_suresh_retirement ===
# post: gt_suresh
# past: Three years ago
# images: gt_sns_suresh_retirement
Thirty-five years. Investigation closed today

= mehr
# speaker: gt_mehr
Good work, Uncle!
# speaker: gt_suresh
...Hmm

// ハミード（九〜十年前、息子がドバイへ行くときに置いていった電話で。それきり九年、投稿していない）。店を売る話は書かない。
=== gt_past_hamid_clock ===
# post: gt_delhi_jama_old_man
# past: Winter nine years ago
# images: gt_sns_hamid_clock
# where: delhi_jama_masjid
The grandfather clock stopped. It started when I hit it

= zoheb
# speaker: gt_zoheb
Grandpa, don't hit it
# speaker: gt_delhi_jama_old_man
If you hit it, it works.

=== gt_past_hamid_thumb ===
# post: gt_delhi_jama_old_man
# past: Spring nine years ago
# images: gt_sns_hamid_thumb
# where: delhi_jama_masjid
I photographed the shop. My finger is in it

=== gt_past_hamid_son_bottle ===
# post: gt_delhi_jama_old_man
# past: Ten years ago
# images: gt_sns_hamid_son_bottle
They say Dubai gets little rain. I gave him a bottle

// アマン（ターバンの試着・初めて二人で会った日・いとこの結婚式の馬の係）。祖母の地下鉄のことは知らない。
=== gt_past_aman_turban ===
# post: gt_aman
# past: Last week
# images: gt_sns_aman_turban
Turban try-on, third time

= kamla
# speaker: gt_kamla
It's crooked.
# speaker: gt_aman
The shop people said so, too

=== gt_past_aman_cafe ===
# post: gt_aman
# past: Last month
# images: gt_sns_aman_cafe
First time alone together. We only talked about the weather

=== gt_past_aman_horse ===
# post: gt_aman
# past: Three years ago
# images: gt_sns_aman_horse
My cousin's wedding. I'm in charge of the horse

// ハルバンス（日曜の朝の電話・トラックを降りた日・街道の茶屋）。カナダへ行かない本当の訳と、アーグラの息子は書かない。
=== gt_past_harbans_sunday_chai ===
# post: gt_harbans
# past: Last week
# images: gt_sns_harbans_sunday_chai
Sunday morning. Chai before the phone call

=== gt_past_harbans_truck ===
# post: gt_harbans
# past: Last year
# images: gt_sns_harbans_truck
Ran fifty times around the earth, and got off today

=== gt_past_harbans_dhaba ===
# post: gt_harbans
# past: Ten years ago
# images: gt_sns_harbans_dhaba
# where: A teahouse on the highway
The chai at this teahouse is so thick the spoon stands up

// メヘル（叔父の新聞・試験前夜）。カビールとのことは書かない（同級生のまま）。
=== gt_past_mehr_uncle_paper ===
# post: gt_mehr
# past: Last week
# images: gt_sns_mehr_uncle_paper
Uncle, a wall of newspapers since morning

= suresh
# speaker: gt_suresh
Don't take photos.
# speaker: gt_mehr
Already posted

=== gt_past_mehr_exam ===
# post: gt_mehr
# past: Last month
# images: gt_sns_mehr_notes gt_sns_mehr_chai
Night before the exam. History, thanks to borrowed notes

= kabir
# speaker: gt_kabir
...Give them back after the exam
# speaker: gt_mehr
If I remember

// カビール（閉館まで図書室・レポートの下見）。
=== gt_past_kabir_library ===
# post: gt_kabir
# past: Last week
# images: gt_sns_kabir_library
Library until the closing announcement

= mehr
# speaker: gt_mehr
Last one out again?
# speaker: gt_kabir
...Yes

=== gt_past_kabir_report ===
# post: gt_kabir
# past: Last year
# images: gt_sns_kabir_tomb gt_sns_kabir_stairs
Scouting for the report. The stairs of the emperor's library are steep

// ゾヘブ（新作のケース・開店の日）。店を買いたがる訳は書かない。
=== gt_past_zoheb_cases ===
# post: gt_zoheb
# past: Last week
# images: gt_sns_zoheb_cases
# where: delhi_jama_masjid
New cases arrived. I won't even look next door

=== gt_past_zoheb_opening ===
# post: gt_zoheb
# past: Five years ago
# images: gt_sns_zoheb_opening gt_sns_zoheb_garland
# where: delhi_jama_masjid
Opening day. The garland is from the old man next door

// アンジャリ（遠足の質問・学級委員）。
=== gt_past_anjali_questions ===
# post: gt_anjali
# past: Last week
# images: gt_sns_anjali_tabs gt_sns_anjali_pencils
Twenty questions for the field trip, with numbers

= nidhi
# speaker: gt_nidhi
Three are enough
# speaker: gt_anjali
Just in case

=== gt_past_anjali_badge ===
# post: gt_anjali
# past: Last year
# images: gt_sns_anjali_badge
Class representative two years in a row

= sonu
# speaker: gt_sonu
I'm the deputy!
# speaker: gt_anjali
You didn't run for it.

// ソーヌー（鏡の前の敬礼・独立記念日のテレビ）。
=== gt_past_sonu_mirror ===
# post: gt_sonu
# past: Last week
# images: gt_sns_sonu_mirror
A hundred salutes in front of the mirror

= anjali
# speaker: gt_anjali
The angle is off
# speaker: gt_sonu
Fixed it!

=== gt_past_sonu_august ===
# post: gt_sonu
# past: Last August
# images: gt_sns_sonu_tv gt_sns_sonu_paper_flag
Saluting at the same time as the prime minister on TV

// ファイズ（窓の鳩・古い詩の本）。話さなくなった訳と、話す場面は書かない。
=== gt_past_faiz_pigeons ===
# post: gt_faiz
# past: Last week
# images: gt_sns_faiz_pigeons
Three pigeons outside the window

= classmate
# speaker: gt_delhi_red_fort_classmate
Faiz, the teacher was looking for you!

=== gt_past_faiz_poems ===
# post: gt_faiz
# past: Last winter
# images: gt_sns_faiz_poetry_book gt_sns_faiz_flashlight
Old poetry book. I returned it a week late

// 隣の子（ファイズの隣の席の、声の大きい子）。
=== gt_past_classmate_tiffins ===
# post: gt_delhi_red_fort_classmate
# past: Last week
# images: gt_sns_classmate_tiffins
# likes: gt_faiz
Sharing my lunch with Faiz!

=== gt_past_classmate_recital ===
# post: gt_delhi_red_fort_classmate
# past: Last year
# images: gt_sns_classmate_medal gt_sns_classmate_stage
Reading contest, second place for the loudest voice!

= anjali
# speaker: gt_anjali
First place was me
# speaker: gt_delhi_red_fort_classmate
I know!

// ジャスミート（台所のヤモリ・怖い映画）。鳩の悲鳴は書かない。
=== gt_past_jasmeet_gecko ===
# post: gt_jasmeet
# past: Last week
# images: gt_sns_jasmeet_gecko
A real scream in the kitchen. The culprit was a gecko

= kunal
# speaker: gt_kunal
Why didn't you film it?
# speaker: gt_jasmeet
How could I?

=== gt_past_jasmeet_movie ===
# post: gt_jasmeet
# past: Last month
# images: gt_sns_jasmeet_cinema gt_sns_jasmeet_popcorn
Fell asleep halfway through the scary movie

= kunal
# speaker: gt_kunal
Not helpful
# speaker: gt_jasmeet
The popcorn was good

// ドゥベイ（笑う会の朝・最後の放送）。会に来る人の名前は書かない。
=== gt_past_dubey_lawn ===
# post: gt_dubey
# past: Last week
# images: gt_sns_dubey_lawn
# where: delhi_lodhi_garden
The Laughing Club will arrive shortly

=== gt_past_dubey_last_call ===
# post: gt_dubey
# past: Three years ago
# images: gt_sns_dubey_microphone gt_sns_dubey_platform
After thirty years, today's broadcast ends

// ミーナ（同窓会の名簿・淡い色のサリー）。古い集合写真は、四十年前に日本の大学から来た留学生たちと撮ったもの。真ん中で腕を組む、笑っていない青年は誰とも言わない。
=== gt_past_meena_reunion ===
# post: gt_meena
# past: Last month
# images: gt_sns_meena_class_photo gt_sns_meena_address_book
Making an alumni list. It includes the exchange student from Japan, forty years ago

=== gt_past_meena_sarees ===
# post: gt_meena
# past: Last year
# images: gt_sns_meena_sarees
One more pastel color

// 揚げ菓子屋の店主（朝の一鍋・祭りの前）。
=== gt_past_sweetshop_first_pot ===
# post: gt_delhi_sweet_shopkeeper
# past: Last week
# images: gt_sns_sweetshop_first_pot gt_sns_sweetshop_tray
# where: delhi_chandni_chowk
Five a.m., the first pot

=== gt_past_sweetshop_diwali ===
# post: gt_delhi_sweet_shopkeeper
# past: Last autumn
# images: gt_sns_sweetshop_diwali_boxes
# where: delhi_chandni_chowk
Before Diwali. Three days without sleep

// 香辛料の問屋（くしゃみの客・父の代の店）。
=== gt_past_spice_sneezes ===
# post: gt_delhi_spice_trader
# past: Last week
# images: gt_sns_spice_chillies
Today's sneezes: twenty-seven customers

=== gt_past_spice_same_corner ===
# post: gt_delhi_spice_trader
# past: Last year
# images: gt_sns_spice_old_print gt_sns_spice_same_corner
The same corner as my father's day. Only my hair has changed

// 宿のおかみ（朝の台所・屋上の洗濯物）。
=== gt_past_okami_tiffins ===
# post: gt_delhi_hotel_okami
# past: Last week
# images: gt_sns_okami_tiffins
# where: The guesthouse kitchen
Two lunch boxes and breakfast for twelve

= roohi
# speaker: gt_roohi
Don't make mine spicy
# speaker: gt_delhi_hotel_okami
Make it yourself.

=== gt_past_okami_sheets ===
# post: gt_delhi_hotel_okami
# past: Last month
# images: gt_sns_okami_rooftop_sheets gt_sns_okami_clothespins
# where: Hotel roof
Twenty sheets. The roof is a white sea

= owner
# speaker: gt_delhi_hotel_owner
Strong wind today
# speaker: gt_delhi_hotel_okami
That's why I hang them

// 宿の主人（車の芳香剤・屋上の机）。駅前の「運休」の話は、駅の場面の前に言わない。
=== gt_past_owner_air_freshener ===
# post: gt_delhi_hotel_owner
# past: Last week
# images: gt_sns_owner_air_freshener
My daughter chose the car air freshener. It's strong

= roohi
# speaker: gt_roohi
Smells nice, right?
# speaker: gt_delhi_hotel_owner
It stings my eyes

=== gt_past_owner_tables ===
# post: gt_delhi_hotel_owner
# past: Last year
# images: gt_sns_owner_rooftop_before gt_sns_owner_rooftop_after
# where: Hotel roof
Painted the roof desk blue. Three days to dry

= okami
# speaker: gt_delhi_hotel_okami
Nobody asked me about the color
# speaker: gt_delhi_hotel_owner
...Blue is a good color, too

// オートリキシャの運転手（メーター・塗り直し）。
=== gt_past_auto_meter ===
# post: gt_delhi_auto_driver
# past: Last week
# images: gt_sns_auto_meter
The meter is acting up again today

=== gt_past_auto_fresh_paint ===
# post: gt_delhi_auto_driver
# past: Last year
# images: gt_sns_auto_fresh_paint gt_sns_auto_back_art
Repainted my partner. Left the meter as it is

// レッド・フォートの係員（日没の門・昼休み）。夜の催しのことは書かない（フィナーレの手がかり）。
=== gt_past_fortguide_sunset ===
# post: gt_delhi_red_fort_guide
# past: Last week
# images: gt_sns_fortguide_sunset_gate
# where: delhi_red_fort
Sunset. Lots of "just a little more" again today

=== gt_past_fortguide_lunch ===
# post: gt_delhi_red_fort_guide
# past: Last summer
# images: gt_sns_fortguide_lunch gt_sns_fortguide_squirrel
# where: delhi_red_fort
Lunch break. Even the squirrel knows the shade

// 荷運びの男（仲間の記録・ホームの昼休み）。
=== gt_past_porter_four_cases ===
# post: gt_delhi_porter
# past: Last week
# images: gt_sns_porter_four_cases
# where: New Delhi Railway Station
The newcomer is already like this on day one. I had two on mine

=== gt_past_porter_break ===
# post: gt_delhi_porter
# past: Last month
# images: gt_sns_porter_platform_chai gt_sns_porter_head_pad
# where: New Delhi Railway Station
Lunch break. My head feels light

// 検札係（靴底・夜勤明け）。
=== gt_past_checker_loafers ===
# post: gt_delhi_ticket_checker
# past: Last week
# images: gt_sns_checker_loafers
Walking the platform. Third pair of soles this year

=== gt_past_checker_night_shift ===
# post: gt_delhi_ticket_checker
# past: Last month
# images: gt_sns_checker_dawn_tracks gt_sns_checker_breakfast
After the night shift. Beyond the tracks, it's already bright

// ゴルガッパの屋台の男（一日の皮・雨の日）。
=== gt_past_vendor_shells ===
# post: gt_delhi_chandni_vendor
# past: Last week
# images: gt_sns_vendor_shells
# where: delhi_chandni_chowk
Today's peels: two thousand. Two hands

=== gt_past_vendor_rain ===
# post: gt_delhi_chandni_vendor
# past: Last rainy season
# images: gt_sns_vendor_tarp_rain gt_sns_vendor_green_water
# where: delhi_chandni_chowk
Even on rainy days, green water sells

// 屋台の隣の客（昼休みの六個・休みの日）。
=== gt_past_customer_lunch ===
# post: gt_delhi_chandni_customer
# past: Last week
# images: gt_sns_customer_lunch
Fifteen-minute lunch. Six, then the bus

=== gt_past_customer_holiday ===
# post: gt_delhi_chandni_customer
# past: Last month
# images: gt_sns_customer_bhature gt_sns_customer_kulfi
On days off, I don't say "bus"

// 駅前の「案内係」の青年（だましていたときの名乗りのまま。手口は書かない）。
=== gt_past_scam_youth_desk ===
# post: gt_delhi_scam_young_man
# past: Last week
# images: gt_sns_scam_youth_desk
Standing here again today to announce the cancellations

=== gt_past_scam_youth_rain ===
# post: gt_delhi_scam_young_man
# past: Last month
# images: gt_sns_scam_youth_umbrella gt_sns_scam_youth_wet_shoes
# where: In front of Howrah Station in Kolkata
Before coming to Delhi. Guiding people in front of the station, rain or shine

// ベストの男（駅の「係」の名乗りのまま）。
=== gt_past_scam_vest_radio ===
# post: gt_delhi_scam_vest_man
# past: Last week
# images: gt_sns_scam_vest_radio
Radio battery changed. Signal is good

=== gt_past_scam_vest_laundry ===
# post: gt_delhi_scam_vest_man
# past: Last month
# images: gt_sns_scam_vest_laundry gt_sns_scam_vest_glow
Washed my vest. It glows well even at night

// 背広の男（「政府公認・観光案内所」の名乗りのまま）。
=== gt_past_scam_suit_chai ===
# post: gt_delhi_scam_suit_man
# past: Last week
# images: gt_sns_scam_suit_chai
Today's chai: twelve cups served

=== gt_past_scam_suit_frames ===
# post: gt_delhi_scam_suit_man
# past: Last month
# images: gt_sns_scam_suit_frames gt_sns_scam_suit_hammer
Three more frames on the wall
