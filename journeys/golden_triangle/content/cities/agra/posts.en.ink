// 【SNS の投稿のファイル】アーグラの投稿（2026-11-27）。書き方は authoring/SNS_PLAN.md の「札（書き方）」と「文の書き方」。
// - knot が1つの投稿、その中の stitch（= 名前）が1件のコメント。コメントの最初の行がコメント、次の行からが返事。
// - アーグラの常連（彼女の投稿にコメントする人）は4人：サミール・ドゥッガル・ヴィムラー（どれもアーグラで誰もが会う）と、
//   デリーのカムラ（フィナーレで「アーグラでも、言いたいことは言いなさい」を思い出す。エピローグの「カムラさんに、報告できる」の相手）。
//   ヴィムラーは、会う前に届くかもしれない投稿では # when: battle gt_agra_main_itimad_tomb_battle を付ける。
// - ヒロインの投稿は5つ：到着（白鳥）・アーグラ城（監視団）・フィナーレ（五十人の前で）は誰でも通る。ラーム・バーグ・アクバル廟はデートの後。
// - 二人がしたことへの反応：ラーム・バーグの「今のところは」（flag gt_agra_said_for_now）、アクバル廟で猿に取られた物
//   （雨の匂いの小瓶が芝生で割れた・取り返した・サングラス）。どれも # one_of: で書き分ける。
// - 関係の変化は、到着の投稿のサミールの後のコメント（# when: couple）。アーグラかジャイプールで交際が始まった夜に届く。
// - 出会った人の投稿は、クイズの相手（ニキル・ドゥッガル・ヴィムラー・ムケーシュ・アンワル）、二つ以上の場面に出る人（タンヴィ・サミール・ヴィノード）、
//   都市をまたぐ人（デリーのハルバンス）に1つずつ。写真は新しく描く絵（gt_sns_*。依頼は scratchpad の sns-agra-photos.md）。
//   同じ夜に重ならないよう、サミールは2日目の夜から、タンヴィはチーニー・カ・ラウザーのデートの後、ヴィノードはツアーから宿に戻った夜にした。
// - 過去の投稿（# past:。ファイルの最後）：二人に会う前の暮らし。会うと人物ページで読める（夜には届かない）。クイズの相手と常連は3つ、
//   ほかの名前のある人は2つ、名前のない人は3人（茶屋の主人・番人・ピクニックの父親）に1つ。コメントはその人を知っている人だけ
//   （サミールとアンワル、ニキルとタンヴィ、大佐とリヤ、グルミートと父のハルバンス、ヴィノード・茶屋の主人とサミール、父親と娘）。
//   場面の種明かし（タンヴィが嫌だったこと・大佐の車酔い・ムケーシュの息子のこと・ヴィノードの母）は書かない。
INCLUDE modules.ink
-> DONE

// 到着：ハネムーン・スペシャルの白鳥。アーグラの最初の夜に届く（「見ないで、白鳥」の写真は、恋人でない道だけ）。
// 後のコメントは、交際が始まった夜に届く（サミールの最初のコメントが届いていれば）。
=== gt_post_agra_arrival ===
# post: heroine
# images: gt_album_a001 gt_album_a002 gt_album_a003 gt_album_a004 gt_album_a005
The only newlywed here is the swan

= samir
# speaker: gt_samir
Everyone says that at first
# speaker: heroine
...They say it to the very end

= samir_couple
# timing: later
# when: couple
# when: comment gt_post_agra_arrival.samir
# speaker: gt_samir
I knew it. A honeymoon!
# speaker: heroine
We're not newlyweds. That's the only part

// アーグラ城：国際監視団（対決の後の夜に届く）。大佐の白い顔とリヤへの耳打ちの写真は載せない（大佐の秘密を守る）。
=== gt_post_agra_agra_fort ===
# post: heroine
# images: gt_album_a025 gt_album_a026 gt_album_a030 gt_album_a031
# when: battle gt_agra_main_agra_fort_battle
# likes: gt_riya
I've been appointed to the international watch team

= duggal
# speaker: gt_agra_fort_old_man
Permission granted to post the medal.
# speaker: heroine
I ate the medal
# speaker: gt_agra_fort_old_man
...I have spares.

// フィナーレ：五十人の前で、新婚ではないと言えた（対決の後の夜に届く）。カムラへの報告。
=== gt_post_agra_finale ===
# post: heroine
# images: gt_album_a131 gt_album_a134 gt_album_a136 gt_album_a138 gt_album_a140
# when: battle gt_agra_finale_battle
# likes: gt_anwar
I told fifty people we're not newlyweds

= kamla
# speaker: gt_kamla
Could you say it in Agra too?
# speaker: heroine
I did. My voice shook, though
# speaker: gt_kamla
If you said it even with a shaky voice, that's good enough.

= vimla
# speaker: gt_vimla
Very well.
# speaker: heroine
...I'm being graded

// ラーム・バーグのデート：インドの不満リスト。サミールのコメントは、茶屋で「今のところは」と答えたかで書き分ける（茶屋の主人からの噂）。
=== gt_post_agra_ram_bagh ===
# post: heroine
# images: gt_album_a086 gt_album_a087 gt_album_a088 gt_album_a090 gt_album_a091 gt_album_a093
# when: date gt_agra_date_ram_bagh
# likes: gt_agra_ram_bagh_tea_master
Making my list of complaints about India

= samir_for_now
# one_of: samir
# when: flag gt_agra_said_for_now
# speaker: gt_samir
"For now," I wrote in my notebook
# speaker: heroine
Please don't write it down!

= samir_swans
# one_of: samir
# when: not flag gt_agra_said_for_now
# speaker: gt_samir
Is the swan on your complaint list?
# speaker: heroine
...Not yet

= vimla
# when: battle gt_agra_main_itimad_tomb_battle
# speaker: gt_vimla
Check a complaint before you write it down.
# speaker: heroine
I've checked everything

// アクバル廟のデート：猿に取られた物。カムラのコメントの返事を、雨の匂いの小瓶が芝生で割れたか・取り返したか・サングラスだったかで書き分ける。
=== gt_post_agra_akbar_tomb ===
# post: heroine
# images: gt_album_a067 gt_album_a069 gt_album_a070 gt_album_a072 gt_album_a073 gt_album_a074 gt_album_a075 gt_album_a076 gt_album_a079
# when: date gt_agra_date_akbar_tomb
# likes: gt_agra_akbar_guard
I got robbed by a trainee monkey

= kamla_rain
# one_of: kamla
# when: flag gt_agra_rain_on_lawn
# speaker: gt_kamla
What did it take from you?
# speaker: heroine
The rain. It fell on the deer's lawn
# speaker: gt_kamla
Rain will fall again.

= kamla_attar
# one_of: kamla
# when: not flag gt_agra_rain_on_lawn
# when: item gt_delhi_rain_attar held
# speaker: gt_kamla
What did it take from you?
# speaker: heroine
The rain. I got it back, don't worry

= kamla_glasses
# one_of: kamla
# when: not flag gt_agra_rain_on_lawn
# when: not item gt_delhi_rain_attar held
# speaker: gt_kamla
What did it take from you?
# speaker: heroine
Sunglasses. That monkey has good taste

// ───── 出会った人の投稿

// サミール：その日の部屋に置く、タオルの白鳥。到着の夜に彼女の白鳥の投稿と重ならないよう、2日目の夜から。
=== gt_post_agra_samir_swans ===
# post: gt_samir
# images: gt_sns_samir_swans
# where: Hotel front desk
# when: day >= 2
Honeymoon Special: three couples today

= heroine
# speaker: heroine
Please don't count our two rooms
# speaker: gt_samir
I'll count them

// ニキル：タージ・マハルの後、食堂で。スライドをやめて、紙の地図を二人で（対決の後の夜に届く）。
=== gt_post_agra_nikhil_map ===
# post: gt_nikhil
# images: gt_sns_nikhil_map
# where: A restaurant near the Taj
# when: battle gt_agra_main_taj_mahal_battle
One map. Zero slides

= tanvi
# speaker: gt_tanvi
What's that red circle?
# speaker: gt_nikhil
...I just erased it

= heroine
# speaker: heroine
You use two pens, I see
# speaker: gt_nikhil
She chose the green one

// タンヴィ：指輪。チーニー・カ・ラウザーのデートの後、タージ・マハルの回を終えていれば届く。
// タージの回をデートの後に終えた道では、二人がほかの所で決めたことになる（場所は書かない）。
=== gt_post_agra_tanvi_ring ===
# post: gt_tanvi
# images: gt_sns_tanvi_ring
# when: date gt_agra_date_chini_rauza
# when: episode gt_agra_main_taj_mahal
We chose the place together

= heroine
# speaker: heroine
Congratulations!
# speaker: gt_tanvi
Thanks to the two on the bench

= nikhil
# speaker: gt_nikhil
Her answer was one word
# speaker: gt_tanvi
That's enough

// ドゥッガル：ジャイプールへ向かうバスの最前列から（アーグラ城の対決の後の夜に届く）。
=== gt_post_agra_duggal_bus ===
# post: gt_agra_fort_old_man
# images: gt_sns_duggal_front_seat
# where: The road to Jaipur
# when: battle gt_agra_main_agra_fort_battle
Report from the front row. All clear.

= riya
# speaker: gt_riya
Colonel, please give the microphone back
# speaker: gt_agra_fort_old_man
I'm on duty.

= heroine
# speaker: heroine
Watch team, request accepted

// ヴィムラー：ニームの木の下の請願書。一番上に、彼女の一文の紙（対決の後の夜に届く）。
=== gt_post_agra_vimla_petition ===
# post: gt_vimla
# images: gt_sns_vimla_neem
# where: agra_itimad_tomb
# when: battle gt_agra_main_itimad_tomb_battle
Number forty-three: in your own words

= heroine
# speaker: heroine
I-t-i-m-a-a-d
# speaker: gt_vimla
Still wrong

// ムケーシュ：四時のミキサー車の後、自分の家の現場で（対決の後の夜に届く）。ヴィノードのコメントは、会っていれば。
=== gt_post_agra_mukesh_roof ===
# post: gt_agra_fatehpur_man
# images: gt_sns_mukesh_roof
# where: A building site outside the city
# when: battle gt_agra_main_fatehpur_sikri_battle
The roof went on at four, on schedule

= heroine
# speaker: heroine
Where's the room for reading books?
# speaker: gt_agra_fatehpur_man
Back of the second floor. Just pillars so far

= vinod
# when: met gt_vinod
# speaker: gt_vinod
My roof is only iron bars too
# speaker: gt_agra_fatehpur_man
I'll build one floor

// アンワル：タージ・ガンジの家の窓から（フィナーレの後の夜に届く）。
=== gt_post_agra_anwar_window ===
# post: gt_anwar
# images: gt_sns_anwar_window
# where: Taj Ganj
# when: battle gt_agra_finale_battle
Two of my stories got ruined today

= heroine
# speaker: heroine
Tell the hand story again tomorrow
# speaker: gt_anwar
I will, even if you don't ask

= samir
# speaker: gt_samir
Uncle was laughing to himself in the lobby

// ヴィノード：母が替えた、バックミラーの悪い目よけ。シークリーのツアーから宿に戻った夜に届く（どの買い方でも）。
=== gt_post_agra_vinod_lemons ===
# post: gt_vinod
# images: gt_sns_vinod_lemons
# where: On the way back from Sikri
# when: seen gt_agra_tour_home
My mother changed it for a new one

= heroine
# speaker: heroine
Did the cow wait again today?
# speaker: gt_vinod
Three of them. I didn't honk

// ハルバンス（デリーの人）：グル・カ・タールの台所で焼いた、カナダのつもりのローティー（デートの後の夜に届く）。
// 彼女のコメントは、デリーのバングラー・サーヒブのデート（世界地図のローティー）をしていれば。
=== gt_post_agra_harbans_roti ===
# post: gt_harbans
# images: gt_sns_harbans_canada_roti
# where: agra_guru_ka_taal
# when: date gt_agra_date_guru_ka_taal
I baked it to look like Canada

= gurmeet
# speaker: gt_gurmeet
Dad, that's Iceland
# speaker: gt_harbans
All cold countries look the same

= heroine
# when: date gt_delhi_date_bangla_sahib
# speaker: heroine
So it became a different country again
# speaker: gt_harbans
I copied the girl with the world map

// ───── 後の都市で届く、出会った人のその後（2026-11-27 に足した）

// グルミート：カナダに戻り、父ゆずりの丸くないローティーを焼いた。グル・カ・タールのデートの後、ジャイプールの観光を一つ終えた夜に届く。
=== gt_post_agra_gurmeet_brampton ===
# post: gt_gurmeet
# images: gt_sns_gurmeet_brampton
# where: House in Brampton
# when: date gt_agra_date_guru_ka_taal
# when: episodes jaipur >= 1
Recreating Dad's shape in Brampton

= harbans
# speaker: gt_harbans
The shape is weak.
# speaker: gt_gurmeet
I can't get as bad at it as Dad

= heroine
# speaker: heroine
What country is that?
# speaker: gt_gurmeet
Ask Dad

// ───── 過去の投稿（会うと人物ページで読める。夜には届かない）
// 1人分は新しいものから。写真は1人3枚以上（クイズの相手は3〜4枚）。

// サミール：白鳥と帳面と、叔父
=== gt_past_samir_swan_video ===
# post: gt_samir
# past: Last month
# images: gt_sns_samir_swan_video
# where: Hotel room
My swan video has over a hundred views!

= anwar
# speaker: gt_anwar
My story would make you cry even more
# speaker: gt_samir
My policy: no crying for swans

=== gt_past_samir_first_swans ===
# post: gt_samir
# past: Last winter
# images: gt_sns_samir_first_swans
# where: Hotel room
Honeymoon Special is now open

= anwar
# speaker: gt_anwar
That bird is a duck
# speaker: gt_samir
...By spring, I'll make it a swan

=== gt_past_samir_ledger ===
# post: gt_samir
# past: Three years ago
# images: gt_sns_samir_new_ledger
# where: Hotel front desk
I became the manager. New notebook too

= anwar
# speaker: gt_anwar
A notebook is where a story begins
# speaker: gt_samir
Yes. I'll write down everything

// アンワル：詫びの菓子屋、最初の客、杖
=== gt_past_anwar_petha_shop ===
# post: gt_anwar
# past: Last week
# images: gt_sns_anwar_petha_shop
# where: Petha shop
I always buy my apology gifts at this shop

= samir
# speaker: gt_samir
Uncle, that's your third box this month
# speaker: gt_anwar
My customers are too honest

=== gt_past_anwar_first_guests ===
# post: gt_anwar
# past: Last year
# images: gt_sns_anwar_first_guests
My first guests, forty years ago

= samir
# speaker: gt_samir
Uncle, your hair is black!
# speaker: gt_anwar
My stories were worse than now

=== gt_past_anwar_cane ===
# post: gt_anwar
# past: Three years ago
# images: gt_sns_anwar_silver_cane
I got a new cane. For use as a pointer

// ニキル：裏返した三十枚、送別会の段取り、三軒の予約
=== gt_past_nikhil_slides ===
# post: gt_nikhil
# past: Last week
# images: gt_sns_nikhil_slides
# where: Lucknow
The thirtieth page of my big presentation is done

= tanvi
# speaker: gt_tanvi
Thirty pages of what?
# speaker: gt_nikhil
I-it's work

=== gt_past_nikhil_farewell ===
# post: gt_nikhil
# past: Last month
# images: gt_sns_nikhil_farewell_table
# where: Lucknow branch
# likes: gt_tanvi
A manager's farewell party. I planned it

=== gt_past_nikhil_first_date ===
# post: gt_nikhil
# past: Last autumn
# images: gt_sns_nikhil_first_date
# where: Lucknow
Our first dinner. I booked three restaurants

= tanvi
# speaker: gt_tanvi
One would have been fine
# speaker: gt_nikhil
...Next time I'll book one

// タンヴィ：伝記と、緑の服
=== gt_past_tanvi_biographies ===
# post: gt_tanvi
# past: Last week
# images: gt_sns_tanvi_biographies
My fourth biography this month

= nikhil
# speaker: gt_nikhil
Will I be in a biography someday?
# speaker: gt_tanvi
First, tell your own story

=== gt_past_tanvi_green_kurtas ===
# post: gt_tanvi
# past: Last year
# images: gt_sns_tanvi_green_kurtas gt_sns_tanvi_mirror
Third green kurta. The tailor won't give it back until he takes a photo of his shop

= nikhil
# speaker: gt_nikhil
Green again?
# speaker: gt_tanvi
Green is already decided

// ドゥッガル：旅行会社の指揮下、孫とチェス、八十歳
=== gt_past_duggal_tour_flag ===
# post: gt_agra_fort_old_man
# past: Three days ago
# images: gt_sns_duggal_tour_flag
From today, I'm under the tour company's command.

= riya
# speaker: gt_riya
Colonel, we meet at nine
# speaker: gt_agra_fort_old_man
I was here at 8:40.

=== gt_past_duggal_chess ===
# post: gt_agra_fort_old_man
# past: Last month
# images: gt_sns_duggal_chess
I lost to my grandson. I demand a rematch.

=== gt_past_duggal_birthday ===
# post: gt_agra_fort_old_man
# past: Last year
# images: gt_sns_duggal_pushup gt_sns_duggal_cake
Eighty years old. Push-ups: eight.

// リヤ：旗と、二台の電話
=== gt_past_riya_no_strays ===
# post: gt_riya
# past: Last week
# images: gt_sns_riya_flag gt_sns_riya_headcount
# where: agra_taj_mahal
Lost tourists today: zero!

=== gt_past_riya_two_phones ===
# post: gt_riya
# past: Last year
# images: gt_sns_riya_two_phones
My phone never stops ringing, so I got a second one

// ツアーの客：寝ている夫と、屋上の菜園
=== gt_past_fort_tourist_husband ===
# post: gt_agra_fort_tourist
# past: Last week
# images: gt_sns_fort_tourist_husband
I tell my husband everything I hear. He's asleep

=== gt_past_fort_tourist_chillies ===
# post: gt_agra_fort_tourist
# past: Last autumn
# images: gt_sns_fort_tourist_pots gt_sns_fort_tourist_harvest
So many chillies on the roof this year

// ヴィムラー：満員の木陰、書き直しの請願書、返さない赤ペン
=== gt_past_vimla_full_shade ===
# post: gt_vimla
# past: Last month
# images: gt_sns_vimla_full_shade
# where: agra_itimad_tomb
Signatures: zero. The shade is full.

=== gt_past_vimla_drafts ===
# post: gt_vimla
# past: Three years ago
# images: gt_sns_vimla_drafts
Petition, rewritten for the seventh time.

=== gt_past_vimla_red_pen ===
# post: gt_vimla
# past: Five years ago
# images: gt_sns_vimla_red_pen
Retired. I'm not giving back the red pen.

// ムケーシュ：自分の家の三年（型枠・基礎・土地）
=== gt_past_mukesh_formwork ===
# post: gt_agra_fatehpur_man
# past: Last month
# images: gt_sns_mukesh_formwork
# where: A building site outside the city
The mold is done. Next month, the roof

=== gt_past_mukesh_foundation ===
# post: gt_agra_fatehpur_man
# past: Two years ago
# images: gt_sns_mukesh_foundation
# where: A building site outside the city
The foundation of my own house. The client is so picky

=== gt_past_mukesh_land ===
# post: gt_agra_fatehpur_man
# past: Three years ago
# images: gt_sns_mukesh_land
# where: A building site outside the city
I bought land. The second floor is for my son

// 青年（観客の中の学生）：締め切りと、寮の屋上
=== gt_past_student_deadline ===
# post: gt_agra_finale_student
# past: Last week
# images: gt_sns_student_desk
History homework, three hours before the deadline

=== gt_past_student_rooftop ===
# post: gt_agra_finale_student
# past: Last month
# images: gt_sns_student_rooftop gt_sns_student_thumb
From the dorm roof. The Taj is as big as a thumb

// ジャグディープ：帰った光と、三代目の反射板
=== gt_past_jagdeep_empty_arch ===
# post: gt_jagdeep
# past: Last week
# images: gt_sns_jagdeep_empty_arch
# where: agra_chini_rauza
I waited two hours. The light went home

=== gt_past_jagdeep_reflectors ===
# post: gt_jagdeep
# past: Last year
# images: gt_sns_jagdeep_reflectors gt_sns_jagdeep_river
Third reflector. The second one went to the river

// 花嫁になる人：決まらない色と、二本の傘
=== gt_past_bride_colours ===
# post: gt_agra_chini_bride
# past: Last month
# images: gt_sns_bride_swatches gt_sns_bride_fiance_swatches
# where: Pune
Still can't decide the colours for the wedding

= jagdeep
# speaker: gt_jagdeep
Decide the colours after you see the light
# speaker: gt_agra_chini_bride
I'll choose a day to go and see the light

=== gt_past_bride_umbrellas ===
# post: gt_agra_chini_bride
# past: Six months ago
# images: gt_sns_bride_umbrellas
# where: Pune
We got engaged. Still two umbrellas

// グルミート：三台目のトラックと、ブランプトンのチャイ（父のハルバンスがコメントする）
=== gt_past_gurmeet_third_truck ===
# post: gt_gurmeet
# past: Last month
# images: gt_sns_gurmeet_third_truck gt_sns_gurmeet_white_road
# where: Brampton
The third truck has arrived. The road is still white

= harbans
# speaker: gt_harbans
Nobody drives on a white road.
# speaker: gt_gurmeet
You don't have to ride, Dad

=== gt_past_gurmeet_chai ===
# post: gt_gurmeet
# past: Last summer
# images: gt_sns_gurmeet_brampton_chai
# where: Brampton
The chai at this shop is strong

= harbans
# speaker: gt_harbans
Weak. I can tell from the photo.
# speaker: gt_gurmeet
Drink it, then tell me

// ピクニックの父親：映画と、母の弁当（娘がコメントする）
=== gt_past_picnic_father_movie ===
# post: gt_agra_mariam_father
# past: Last month
# images: gt_sns_picnic_father_movie
Third time watching this movie. I cried again

= daughter
# speaker: gt_agra_mariam_daughter
Dad cries at the same place every time
# speaker: gt_agra_mariam_father
It's the best scene

=== gt_past_picnic_father_tiffin ===
# post: gt_agra_mariam_father
# past: Last winter
# images: gt_sns_picnic_father_tiffin gt_sns_picnic_father_mat
# where: Park lawn
Mom's lunch box, five tiers. Finished it all

= daughter
# speaker: gt_agra_mariam_daughter
Dad ate the third tier by himself
# speaker: gt_agra_mariam_father
That tier is Dad's tier

// ピクニックの娘：父の解説の訂正と、ゲーム
=== gt_past_picnic_daughter_corrections ===
# post: gt_agra_mariam_daughter
# past: Last week
# images: gt_sns_picnic_daughter_lecture gt_sns_picnic_daughter_grandma
Dad's history lecture: three corrections today

= father
# speaker: gt_agra_mariam_father
Corrections at home
# speaker: gt_agra_mariam_daughter
It's faster to fix it on the spot

=== gt_past_picnic_daughter_game ===
# post: gt_agra_mariam_daughter
# past: Last month
# images: gt_sns_picnic_daughter_game
Top of my class at gaming

= father
# speaker: gt_agra_mariam_father
What about studying?
# speaker: gt_agra_mariam_daughter
I did. Then I got first place

// ソニア：煉瓦と、テープのバット
=== gt_past_sonia_bricks ===
# post: gt_sonia
# past: Last week
# images: gt_sns_sonia_bricks
# where: Empty lot outside the wall
Got three new bricks

=== gt_past_sonia_taped_bat ===
# post: gt_sonia
# past: Last month
# images: gt_sns_sonia_cracked_bat gt_sns_sonia_taped_bat
Bat broke again. Three rounds of tape

// 茶屋の主人：マギーの日と、雨の日（サミールがコメントする）
=== gt_past_teashop_maggi ===
# post: gt_agra_ram_bagh_tea_master
# past: Last month
# images: gt_sns_teashop_maggi
# where: Tea shop across from Ram Bagh
Maggi: forty plates today

= samir
# speaker: gt_samir
I'll send you some newlywed guests soon
# speaker: gt_agra_ram_bagh_tea_master
I'll have boiled eggs ready

=== gt_past_teashop_rain ===
# post: gt_agra_ram_bagh_tea_master
# past: Last rainy season
# images: gt_sns_teashop_rain_chairs gt_sns_teashop_two_cups
# where: Tea shop across from Ram Bagh
Rain. No customers. I drank two chais myself

// ヴィノード：洗車と、牛一頭の渋滞（サミールがコメントする）
=== gt_past_vinod_car_wash ===
# post: gt_vinod
# past: Last week
# images: gt_sns_vinod_car_wash gt_sns_vinod_cow_mirror
Washed the car. A cow came to look

=== gt_past_vinod_cow_jam ===
# post: gt_vinod
# past: Last year
# images: gt_sns_vinod_cow_jam
Today's traffic jam: one cow

= samir
# speaker: gt_samir
Why not just honk?
# speaker: gt_vinod
If I honk, it tires me out

// 番人（アクバル廟）：見習いの猿と、ずれる鹿の数
=== gt_past_guard_trainee_monkey ===
# post: gt_agra_akbar_guard
# past: Last week
# images: gt_sns_guard_trainee_monkey
# where: agra_akbar_tomb
Trainee won juice for the first time

=== gt_past_guard_blackbuck ===
# post: gt_agra_akbar_guard
# past: Last month
# images: gt_sns_guard_blackbuck_herd gt_sns_guard_blackbuck_stare
# where: agra_akbar_tomb
Counted the deer. Always off by one
