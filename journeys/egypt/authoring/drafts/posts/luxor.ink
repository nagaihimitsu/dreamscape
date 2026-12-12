// 【下書き】エジプト編・ルクソールの SNS の投稿（2026-11-29 に書き、2026-12-07 の作り直し「上り舟と下り舟」の今の台本に合わせて書き直した）。
// 書き方は authoring/SNS_PLAN.md の「札（書き方）」「文の書き方」と、インド編 journeys/golden_triangle/content/cities/delhi/posts.ink。
// ★ ゲームでの置き場所は journeys/egypt/content/cities/luxor/posts.ink（インド編と同じく、都市のフォルダの posts.ink）。
//   前の下書きに書いてあった content/stories/posts/ は、今は使わない。
// ★ まだ置けない（置くと content:build が止まる）。置く前にそろえるものは cairo.ink の頭と同じ：
//   1. アルバムの絵（content/cities/luxor/photos/album/<ID>.webp）と、台本の行の # photo: の札（remake_20261207/PHOTOS.md）。
//   2. 出会った人の投稿の絵（content/cities/luxor/photos/sns/<ID>.webp。中身は各投稿の上の「// 絵」）。
//   3. 書く人・コメントする人・# likes: の人の立ち絵と自己紹介（案は people-sns.json）。
//      今、エジプト編の人物には立ち絵が一人もなく、立ち絵のない人は SNS に出せない。
// - ルクソールの常連（ヒロインの投稿にコメントする人）は4人：マフムード船長・ハーゼム・ラシード・サラーハ。
//   サラーハは、ルクソールのエピローグで初めて名乗る。名乗る前は、いいねだけ（カイロから追ってきている）。
// - ヒロインの投稿は6つ：到着の朝の二艘・印のないパン・カルナック・ルクソール神殿（フィナーレと竜骨の写し）・熱気球（デート）・北行きの列車。
// - 二人がしたことへの反応：
//   カルナックで八回まわったか（flag eg_luxor_scarab_eight。# one_of: hazem）。
//   下りの舟を持っているか（item eg_luxor_down_boat held。# one_of: captain）。
//   持っていないのは、二艘並べて船長に残した道。
// - 関係の変化（# when: couple）：熱気球の投稿の船長の後のコメント。告白はカイロに戻ってからなので、カイロの夜に届く。
// - 出会った人の投稿：常連のハーゼム（夜行の座席）・ラシード（はじめての寝台）・マフムード船長（夜明けの船尾）と、前の下書きから残したハサン・マナール。
//   ハーゼムとラシードは、カイロに1つずつ、ルクソールに1つずつ（常連は2つまで）。
// - 条件は、今の台本で立つフラグ・場面・クイズ・出来事だけ。届くかは夜にだけ調べるので、time day は書かない。
// - 前の下書きからの変更：
//   残した投稿：熱気球（コメントを常連に替えた）・ハサン・マナール。
//   書き直した投稿：カルナック・ルクソール神殿。
//   やめた投稿：到着（ユースフ）・ユースフの馬。
//   新しい投稿：到着の朝の二艘・印のないパン・北行きの列車、出会った人のハーゼム・ラシード・船長。
INCLUDE modules.ink
-> DONE

// ============ ヒロインの投稿 ============

// 到着の朝：川沿いの道で見つけた、船長の船の日よけの屋根の二艘。到着の投稿なので条件を書かない。
// 船長は、朝のうちに「舟の話は、町の話が分かる客にだけする」と言っている（神殿の前で「朝、言ったな」と受ける）。
// ハーゼムの後のコメントは、カルナックで会った後。下りの舟の場所は、フィナーレまで知らない（神殿の前で「下りの舟、ここ？」）。
=== eg_post_luxor_arrival ===
# post: heroine
# images: eg_album_l004
# likes: eg_salah
帆を下ろした舟が、屋根に二艘

= captain
# speaker: eg_captain_mahmoud
舟の話は、町の話が分かる客にだけ。
# speaker: heroine
分かるまで、通います

= hazem_after
# timing: later
# when: episode eg_luxor_main_karnak
# speaker: eg_hazem
下りの舟、どこ！？
# speaker: heroine
教えません

// 宿の屋上の朝ごはん。ルクソールのパンには焼き印がない（カイロのパン1を見ているときだけ、台本でも印の話をする）。
// 一言の「目がない」は、好物の言い回しと掛けた。
=== eg_post_luxor_bread ===
# post: heroine
# images: eg_album_l014
# when: seen eg_luxor_hotel_first_morning
# when: seen eg_cairo_bread_1
# likes: eg_salah
ルクソールのパンには、目がない

= rashid
# speaker: eg_rashid
パンの目より、舟の目を探しなさい。
# speaker: heroine
両方、探してます

// カルナック（本筋の場所）。相手は、あとの夜行で追いついたハーゼム。
// 数え違えて彼女が八回まわった道（flag eg_luxor_scarab_eight）では、新しい習わしが目の前で生まれた。
// そうでない道では、ハーゼムの数は九か十（当てにならない）。
=== eg_post_luxor_karnak ===
# post: heroine
# images: eg_album_l02 eg_album_l024
# when: episode eg_luxor_main_karnak
七回まわると、願いが叶うんだって

= hazem_eight
# one_of: hazem
# when: flag eg_luxor_scarab_eight
# speaker: eg_hazem
明日から「七か八か」って聞かれる。
# speaker: heroine
八回目は、おまけです

= hazem
# one_of: hazem
# when: not flag eg_luxor_scarab_eight
# speaker: eg_hazem
ぼくの数、当てにならないって？
# speaker: heroine
なりません

// ルクソール神殿のフィナーレと、竜骨の写し（フルン）。写真：一本だけのオベリスク（l140）・神殿の上のモスク（l142。夜でない道だけ）・竜骨をこする鉛筆（l158）。
// 下りの舟をどうしたかで、船長のコメントを書き分ける（# one_of: captain）。
// 買った・譲られた道では、彼女が持っている。二艘並べて残した道では、船長が屋根の縁に結び直した。
// ラシードの後のコメントは、北行きのホームで寝台を買った後（「わたしの手帳は、一枚足りなくなった」）。
=== eg_post_luxor_temple ===
# post: heroine
# images: eg_album_l140 eg_album_l142 eg_album_l158
# when: episode eg_luxor_finale
二つそろえて、一つの字

= captain_held
# one_of: captain
# when: item eg_luxor_down_boat held
# speaker: eg_captain_mahmoud
片割れを、頼んだ。
# speaker: heroine
ちゃんと、連れて帰ります

= captain_pair
# one_of: captain
# when: not item eg_luxor_down_boat held
# speaker: eg_captain_mahmoud
屋根の二艘、今夜も並んでる。
# speaker: heroine
やっぱり、似合ってます

= rashid_after
# timing: later
# when: seen eg_luxor_depart_rashid
# speaker: eg_rashid
手帳の頁は、返さなくていい。
# speaker: heroine
値段の頁でしたよね

// 夜明けの熱気球のデート。マナールは常連ではないので、いいねだけ（前の下書きのマナールのコメントは、彼女の投稿のほうに残した）。
// 船長の後のコメントは、交際が始まった後（カイロに戻ってから）。「北へ帰る舟は縁起がいい」の人が、二人をからかう。
=== eg_post_luxor_balloon ===
# post: heroine
# images: eg_album_l125
# when: date eg_luxor_date_balloon
# likes: eg_manar
怖かった。で、きれいだった

= hazem
# speaker: eg_hazem
空の案内は、さすがに無理。
# speaker: heroine
地上の案内、待ってます

= captain_couple
# timing: later
# when: couple
# speaker: eg_captain_mahmoud
上りも下りも、二人なら縁起がいい。
# speaker: heroine
……それ、舟の話ですよね？

// 北行きの列車の夜（ホームの推理クイズBの後）。サラーハは、ルクソールのエピローグで名乗った後。
// サラーハは、ハーゼムのためにいちばん安い寝台を取った（代金は帳面に）。
=== eg_post_luxor_night_train ===
# post: heroine
# images: eg_album_l16
# when: battle eg_luxor_special_b_train
北へ帰る舟は、縁起がいいんだって

= salah
# speaker: eg_salah
ハーゼム様は、隣の車両でお休みです。
# speaker: heroine
サラーハさんも、おやすみなさい

= hazem
# speaker: eg_hazem
いちばん安い寝台、いちばん揺れる。
# speaker: heroine
帳面に、書いておきますね

// ============ 出会った人の投稿 ============

// ハーゼム（常連。カイロの偽の舟と合わせて2つ）：カルナックで会った後。寝台代を惜しんで、あとの夜行の座席で九時間半。
// ラシードは、南行きのホームで「寝台の値段は、眠る値段だ」と寝台代を惜しんだ人（北行きでは、はじめて寝台を買う）。
// 絵 eg_sns_hazem_seat：夜明けの夜行列車の二等の座席から撮った一枚。硬そうな背もたれの端と肘掛け、自分の膝、膝の上に丸めた上着。
//   上着のポケットから、座席の切符がはみ出す（字は読めない）。窓の外は、白みはじめた畑と、やしの木の黒い線。
//   顔は写さない。左上の角（アイコン）と右下の角（場所の名）には、大事な物を置かない。
=== eg_post_hazem_seat ===
# post: eg_hazem
# images: eg_sns_hazem_seat
# when: episode eg_luxor_main_karnak
座席は、思ってたより座席だった

= rashid
# speaker: eg_rashid
寝台の値段は、眠る値段だ。
# speaker: eg_hazem
眠れなかった分は、返ってくる？

// ラシード（常連。カイロの四艘の棚と合わせて2つ）：北行きのホームで、値段を聞かずに、はじめて寝台を買った夜。
// 神殿から宿まで歩いて、右の足首をくじいた。「今夜は、足が眠りたがっている。わたしではない。足だ」。
// 絵 eg_sns_rashid_berth：寝台車の個室の下の段。白い枕と、きちんとたたんだ毛布。寝台のふちに、杖が一本立てかけてある。
//   床に、白く埃をかぶった革靴が一足、きちんとそろえて脱いである。小さな台の上に、切符（字は読めない）と、角のやわらかくなった手帳。
//   夜、枕もとの灯りの黄色い光。人は写さない。左上と右下の角は空ける。
=== eg_post_rashid_berth ===
# post: eg_rashid
# images: eg_sns_rashid_berth
# where: 北行きの寝台車
# when: seen eg_luxor_depart_rashid
足が、眠りたがっている

= heroine
# speaker: heroine
寝心地は、何ポンドでした？
# speaker: eg_rashid
聞かずに払った。

// マフムード船長（常連・ルクソールのフィナーレの相手）：着いた朝に会った後（到着の場面の # person: にいるので met で読める）。
// 朝の挨拶「朝の川は、まだ誰のものでもない」を一言に。後のコメントは、フィナーレの後（「分かる客だ。こういう客には、話が長くなる」）。
// 絵 eg_sns_captain_dawn：夜明け前のナイル。ファルーカの船べりに置いた、湯気の立つ細いグラスのお茶。
//   その向こうに、まだ青い川面と、西岸の山並みの黒い影。絵の上の端に、日よけの屋根の縁から下がる小さな舟の舳先が二つだけ入る。
//   人は写さない。左上と右下の角は空ける。
=== eg_post_captain_dawn ===
# post: eg_captain_mahmoud
# images: eg_sns_captain_dawn
# when: met eg_captain_mahmoud
朝の川は、まだ誰のものでもない

= heroine
# timing: later
# when: episode eg_luxor_finale
# speaker: heroine
分かる客に、なれました？
# speaker: eg_captain_mahmoud
話が長くなる客にな。

// ハサン（王家の谷のクイズの相手）：谷の上の峰の写真。言葉なし。前の下書きのまま。
// 一言の行は、空にできないので「。」だけにする案（仕組みが空の一言を許すなら、空にする）。
// 絵 eg_sns_hasan_peak：谷の底から見上げた、ピラミッドの形の峰。手前の地面に、黒い表紙の記録簿の端
// （前の依頼の「帳面」。台本では、帳面はサラーハの目印なので、ハサンのは「記録簿」と呼ぶ。絵はそのまま）。
=== eg_post_hasan_peak ===
# post: eg_hasan
# images: eg_sns_hasan_peak
# where: luxor_valley_of_kings
# when: episode eg_luxor_main_valley_of_kings
。

// マナール：毎朝同じ構図の空と、点検の回数だけ。前の下書きのまま。台本の「五、全員、無事。……おしまい」を受ける。
// 絵 eg_sns_manar_sky：夜明け前の、かごの縁越しの空。地平に白い線。
=== eg_post_manar_count ===
# post: eg_manar
# images: eg_sns_manar_sky
# where: luxor_balloon
# when: date eg_luxor_date_balloon
点検 五。全員、無事

= heroine
# speaker: heroine
数えてもらって、安心でした
# speaker: eg_manar
数えるのは、ただですから。
