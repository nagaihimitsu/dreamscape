// 【下書き】エジプト編・カイロの SNS の投稿（2026-11-29 に書き、2026-12-07 の作り直し「上り舟と下り舟」の今の台本に合わせて書き直した）。
// 書き方は authoring/SNS_PLAN.md の「札（書き方）」「文の書き方」と、インド編 journeys/golden_triangle/content/cities/delhi/posts.ink。
// ★ ゲームでの置き場所は journeys/egypt/content/cities/cairo/posts.ink（インド編と同じく、都市のフォルダの posts.ink）。
//   前の下書きに書いてあった content/stories/posts/ は、今は使わない。
// ★ まだ置けない（置くと content:build が止まる）。置く前にそろえるもの：
//   1. ヒロインの投稿の # images: のアルバムの絵（content/cities/cairo/photos/album/<ID>.webp）と、
//      台本の行の # photo: の札。ID と行と絵の中身は remake_20261207/PHOTOS.md。撮った写真だけが載る（1枚も撮っていない投稿は届かない）。
//   2. 出会った人の投稿の絵（content/cities/cairo/photos/sns/<ID>.webp）。絵の中身は、各投稿の上の「// 絵」のコメント。
//   3. 書く人・コメントする人・# likes: の人の立ち絵（progression/story.json の people の characterId）と自己紹介（sns.introJa。案は people-sns.json）。
//      今、エジプト編の人物には、立ち絵が一人もない。立ち絵のない人は SNS に出せない（scripts/sns-posts.ts の writerProblem）。
//   いちばん少なく置くなら：常連4人（ハーゼム・ラシード・支配人・サミール）と、いいねのサラーハ・ムーサ・アドリーの立ち絵がそろえば、ヒロインの投稿は全部置ける。
// - カイロの常連（ヒロインの投稿にコメントする人）は4人：ハーゼム・ラシード・支配人・サミール（サミールは寝台列車の投稿だけ）。
//   サラーハ・ムーサ・アドリーは、いいね（# likes:）だけ。彼女の最初の投稿を見て二人を探しに来た人たちで、会う前から、いいねの顔に並ぶ。
// - ヒロインの投稿：到着の舟・朝のパン・ハーン・ハリーリ・大スフィンクス・南行きの寝台（席で3つに分け、届くのは1つ）・入れ替えの朝・
//   ムイッズ通り（デート）・ギザのフィナーレ・パン屋の朝。1回の旅で届くのは、多くて9つ。
//   大スフィンクスの差しこみのパン屋の看板（eg_album_c062）は、彼女が「これは、載せない」と言うので、どの投稿にも入れない。
//   手紙の写真（c34・c40・c42）も、ハーゼムあての手紙なので載せない。
// - 二人がしたことへの反応：入れ替えの朝の選択（flag eg_cairo_swap_her_call／together／angry。# one_of: hazem）と、寝台列車の席
//   （flag eg_cairo_train_class_single・eg_cairo_train_class_seat・eg_cairo_manager_seats で投稿とコメントを書き分ける）。
// - 関係の変化（# when: couple）：朝のパンの投稿の支配人の後のコメントと、パン屋の朝の投稿のハーゼム（# one_of: hazem）。
// - 出会った人の投稿：
//   常連：ハーゼム（偽の舟）・ラシード（四艘の棚）・支配人（棚のすきま）・サミール（寝台車の通路）。
//   クイズの相手・2つ以上の場面に出る人・都市をまたぐ人：アドリー（空の棚）・サラーハ（最初の売り上げ）。
//   前の下書きから残した人：シャイマー・ハーテム・アマル・ラナ（書き直し。新しい絵）・アッバース・エドマンド・カリーム。
// - SNS に出さない案（ユーザーが決める）：
//   サイード（パン屋）。口数の少ない人なので、投稿もいいねもしない。
//   アマルの祖母。「電話の向こうの声」なので、SNS_PLAN の「SNSに出さない印」の人にする。前の下書きの祖母のコメントは、彼女のコメントに替えた。
// - 条件は、今の台本で立つフラグ・場面・クイズ・出来事だけ。届くかは夜にだけ調べるので、time day は書かない。本筋に要る情報は SNS だけに置かない。
// - 神の名を含む言葉（インシャアッラーなど）は、落ちにしない（STORY_DESIGN 0章の4）。
// - 前の下書きからの変更：
//   残した投稿：シャイマー・ハーテム・アッバース・エドマンド・カリーム。
//   書き直した投稿：南行きの寝台（2つ→3つ）・ムイッズ通り・アマル・ラナ。
//   やめた投稿：到着の絵はがき・スフィンクス（ダリア）・ハーンの香油・ダリアの2つ・マフムードの棚。
//   新しい投稿：到着の舟・朝のパン・ハーン・ハリーリ・大スフィンクス・入れ替えの朝・ギザのフィナーレ・パン屋の朝、
//   出会った人のハーゼム・ラシード・支配人・サミール・アドリー・サラーハ。
INCLUDE modules.ink
-> DONE

// ============ ヒロインの投稿 ============

// 到着の夜：露店で値切って買った舟。台本の中で彼女が載せた投稿そのもの（eg_cairo_arrival_stall の bought：「載せちゃった。「初めて値切った舟」」）。
// 到着の投稿なので条件を書かない（到着の場面は seen で読めない）。
// いいね：アドリー（売った人）、サラーハとムーサ（この写真で二人を見つけた。まだ会っていない人の顔が、いいねに並ぶ）。
// ラシードのコメントは同じ夜。宿で十倍の値を言われた前でも後でも読めるように、彼女の返事は「近くでも、売りません」。
// ハーゼムの後のコメントは、エピローグの後（「ばあちゃん、全部わかってて売らせたんだ」を受ける）。
=== eg_post_cairo_boat ===
# post: heroine
# images: eg_album_c012
# likes: eg_adly eg_salah eg_musa
初めて値切った舟

= rashid
# speaker: eg_rashid
結び目を、もう一枚。近くで。
# speaker: heroine
近くでも、売りません

= hazem_after
# timing: later
# when: epilogue cairo
# speaker: eg_hazem
この写真、ばあちゃんに見せたかった。
# speaker: heroine
たぶん、全部お見通しだったよ

// 朝のパン（パン1）。焼き印の舳先の目。
// 支配人の後のコメントは、交際が始まった後（関係の変化）。人前で甘いことを言われると、照れて打ち消す。
=== eg_post_cairo_bread ===
# post: heroine
# images: eg_album_c028
# when: seen eg_cairo_bread_1
朝のパンに、舟の目が押してあった

= manager
# speaker: eg_cairo_hotel_manager
お代わりは、帳場まで。
# speaker: heroine
目のあるのを、もう一枚

= manager_couple
# timing: later
# when: couple
# speaker: eg_cairo_hotel_manager
窓際のお席、二つ並べておきました。
# speaker: heroine
……並べなくて、いいです

// 南行きの寝台列車。席で投稿を3つに分けた（一言は一行で、書き分けられないため）。届くのはどれか1つ。
// 写真：上エジプト駅のホーム（c39。初めての出発の推理クイズBの最初の行なので、いつも撮れる）と、ファヌースの灯り（寝台は c509、座席は c509b。持っているときだけ）。
// サミールは、寝台の切符のときだけ会う（flag eg_cairo_met_samir）。
// ハーゼムの後のコメントは、カルナックで会った後（寝台代を惜しんで、あとの夜行の座席で九時間半）。
=== eg_post_cairo_train_twin ===
# post: heroine
# images: eg_album_c39 eg_album_c509
# when: seen eg_cairo_depart_first
# when: not flag eg_cairo_train_class_single
# when: not flag eg_cairo_train_class_seat
上の段、わたしが取った

= samir
# speaker: eg_samir
上の段から、顔は出さないように。
# speaker: heroine
……見てたんですか

= hazem_seat
# timing: later
# when: episode eg_luxor_main_karnak
# speaker: eg_hazem
こっちは座席で、九時間半。
# speaker: heroine
寝台は、ちゃんと寝台でした

// 一人ずつ一部屋。台本では、壁の向こうから軽い音が二つ聞こえる。
=== eg_post_cairo_train_single ===
# post: heroine
# images: eg_album_c39 eg_album_c509
# when: seen eg_cairo_depart_first
# when: flag eg_cairo_train_class_single
隣の部屋、静かすぎる

= samir
# speaker: eg_samir
壁は、二回までなら叩いても。
# speaker: heroine
……どうして知ってるんですか

= hazem_seat
# timing: later
# when: episode eg_luxor_main_karnak
# speaker: eg_hazem
こっちは座席で、九時間半。
# speaker: heroine
寝台は、ちゃんと寝台でした

// 座席の夜。台本では、暗い窓に小さな駅の灯りが流れていく。
// 宿の積み立ての席（flag eg_cairo_manager_seats）なら支配人。ハーゼムは、どちらの席でも後で同じ座席の話をする。
=== eg_post_cairo_train_seat ===
# post: heroine
# images: eg_album_c39 eg_album_c509b
# when: seen eg_cairo_depart_first
# when: flag eg_cairo_train_class_seat
小さな駅の灯り、十七まで数えた

= manager
# when: flag eg_cairo_manager_seats
# speaker: eg_cairo_hotel_manager
お席の座り心地は、いかがでしたか。
# speaker: heroine
借りは、どなたかに返します

= hazem_seat
# timing: later
# when: episode eg_luxor_main_karnak
# speaker: eg_hazem
座席は、思ってたより座席だった。
# speaker: heroine
知ってます。こっちもです

// ハーン・ハリーリ（本筋の場所）。着いた晩の「夜のハーン・ハリーリは、昼より明るかった」を裏返した一言。
// 写真：屋根の下の路地（c286）・頬の上の模様（c305。ファヌースを買ったときだけ）・アフワの梁の下りの舟（c311。アフワに入ったときだけ）。
// いいね：アドリー（露店の主）。アフワに入っていれば、カリームと、屋根の上で二人を追いかけたムーサも。
=== eg_post_cairo_khan ===
# post: heroine
# images: eg_album_c286 eg_album_c305 eg_album_c311
# when: episode eg_cairo_main_khan_el_khalili
# likes: eg_adly
# likes: eg_karim eg_musa if seen eg_cairo_khan_ahwa
昼のハーン・ハリーリは、夜より暗かった

= hazem
# speaker: eg_hazem
ハーンの案内なら、カイロ一に。
# speaker: heroine
付き添い料、値切ります

// 大スフィンクス（本筋の場所）。相手はラシード。タクシー代を惜しんで、砂の上を歩いてくる人。
=== eg_post_cairo_sphinx ===
# post: heroine
# images: eg_album_c041
# when: episode eg_cairo_main_great_sphinx
スフィンクスより、砂だらけの人がいた

= rashid
# speaker: eg_rashid
歩けば、ただだ。
# speaker: heroine
砂も、ただですね

// 入れ替えの朝（eg_cairo_hazem_swap）。本物の舟が卓の上に戻った写真。何があったかは書かない（半分おおやけの場なので）。
// 二人が選んだことで、ハーゼムのコメントを書き分ける（# one_of: hazem）。
=== eg_post_cairo_swap ===
# post: heroine
# images: eg_album_c542
# when: seen eg_cairo_hazem_swap
本物は、結び目でわかる

= hazem_her_call
# one_of: hazem
# when: flag eg_cairo_swap_her_call
# speaker: eg_hazem
先に言わせてくれて、ありがとう。
# speaker: heroine
言ったのは、ハーゼムさんだよ

= hazem_together
# one_of: hazem
# when: flag eg_cairo_swap_together
# speaker: eg_hazem
二人で待たれるのが、いちばん効く。
# speaker: heroine
待つの、得意なんです

= hazem_angry
# one_of: hazem
# when: flag eg_cairo_swap_angry
# speaker: eg_hazem
相棒の人の声、まだ耳に残ってる。
# speaker: heroine
わたしの分まで、怒ってくれたから

// ムイッズ通りの夜のデート（通りがかりの運び手）。ハナーンは常連ではないので、いいねだけ。
=== eg_post_cairo_muizz ===
# post: heroine
# images: eg_album_c17
# when: date eg_cairo_date_muizz_street
# likes: eg_hanan
知らない人の布を、門まで運んだ

= hazem
# speaker: eg_hazem
それ、案内人の仕事じゃない？
# speaker: heroine
運び賃は、出ませんでした

// ギザのフィナーレ（台地の端に舟を並べ、彼女が自分の舟を開ける）。一言は、腹から出た物だけを言う（何が書いてあったかは言わない）。
// 支配人は、ロビーの棚の舟をラシードに一晩だけ貸した人。ラシードの後のコメントは、エピローグ（言い値でパンを一枚買った）の後。
=== eg_post_cairo_finale ===
# post: heroine
# images: eg_album_c548 eg_album_c566
# when: episode eg_cairo_finale
# likes: eg_salah
金の代わりに、紙が一枚

= manager
# speaker: eg_cairo_hotel_manager
宿の舟は、一晩だけのお約束です。
# speaker: heroine
ラシードさんに、念を押しておきます

= rashid_after
# timing: later
# when: epilogue cairo
# speaker: eg_rashid
答えは、毎朝焼けていた。
# speaker: heroine
四十年分の、正解ですね

// パン屋の朝（推理クイズCとエピローグ）。写真：窯の口から出た一枚（c580）と、戸口の段で縫い直す舟（c590）。
// ハーゼムのコメントを、恋の結末で書き分ける（# one_of: hazem）。交際していれば、自転車で籠を運んでいった彼に、戸口の二人を見られている（関係の変化）。
// ハーゼムは、サイードに「明日の朝、四時に来い」と言われた。ラシードは、言われた値を一ポンドも引かず、足さずに払った。
=== eg_post_cairo_bakery ===
# post: heroine
# images: eg_album_c580 eg_album_c590
# when: epilogue cairo
今朝のパンにも、舳先の目

= hazem_couple
# one_of: hazem
# when: couple
# speaker: eg_hazem
戸口の段の二人、自転車から見えた。
# speaker: heroine
パンを、食べてただけです

= hazem
# one_of: hazem
# when: not couple
# speaker: eg_hazem
明日から四時起き。誰か起こして。
# speaker: heroine
パンの目が、起こしてくれます

= rashid
# speaker: eg_rashid
一枚、正しい値段だった。
# speaker: heroine
一ポンドも、足さずに

// ============ 出会った人の投稿 ============

// ハーゼム（常連。2つまで。もう1つはルクソールの座席）：入れ替えの朝の後。土産物屋で買った似た舟と、乾いていなかった目。
// 絵 eg_sns_hazem_fake_boat：ハーゼムの手のひらにのった、安い土産の木の舟。白い帆で、綱は帆に描いてあるだけ。
//   舳先の目の黒い絵の具がこすれてにじみ、彼の指先に黒が少し移っている。手のひらと袖口だけで、顔は写さない。
//   背景は、ぼけた街角のアフワの金属の卓と、夕方の路地の光。字は入れない。
//   左上の角（アイコン）と右下の角（場所の名）には、大事な物を置かない。
=== eg_post_hazem_fake_boat ===
# post: eg_hazem
# images: eg_sns_hazem_fake_boat
# when: seen eg_cairo_hazem_swap
絵の具は、乾くまで触らないこと

= heroine
# speaker: heroine
目、上手に描けてたよ
# speaker: eg_hazem
……二度と描かない。

// ラシード（常連）：宿で初めて会った夜の後。アドリーの店で買った四艘を並べた棚。
// 絵 eg_sns_rashid_shelf：古い家の居間の、濃い色の木の飾り棚の一段。手のひらほどの木の舟が四艘、等間隔に並ぶ。
//   白い帆を上げた舟が二艘と、帆を畳んで小さな櫂を下ろした舟が二艘。どれも舳先に小さな目。
//   その右に、あと八艘は並べられるくらいの、空いた棚板が続く。
//   棚の手前に、値段を書きとめる黒い革の小さな手帳と、短い鉛筆（字は見えない）。
//   夜、卓上の灯りの暖かい光。人は写さない。左上と右下の角は空ける。
=== eg_post_rashid_shelf ===
# post: eg_rashid
# images: eg_sns_rashid_shelf
# when: met eg_rashid
四つ。値段は、どれも正しかった

= heroine
# speaker: heroine
棚、あと八つ分あいてますね
# speaker: eg_rashid
空いた所を数えるのが、収集だ。

// 支配人（常連）：ギザのフィナーレの後。ロビーの棚の舟を、ラシードに一晩だけ貸した。
// 絵 eg_sns_manager_shelf：夜の古い宿の、帳場の後ろの棚。真ん中に、舟が置いてあった所だけ埃のない、細長い跡が残る。
//   両わきに、古い鍵を下げた板と、真鍮の呼び鈴。台の上の真鍮の電気スタンドの光。人は写さない。字は入れない。
//   左上と右下の角は空ける。
=== eg_post_manager_shelf ===
# post: eg_cairo_hotel_manager
# images: eg_sns_manager_shelf
# where: cairo_hotel
# when: episode eg_cairo_finale
一晩だけ、のお約束です

= rashid
# speaker: eg_rashid
朝には返す。正しい時刻に。
# speaker: eg_cairo_hotel_manager
泣かずに、お待ちしております。

// サミール（常連・都市をまたぐ人）：寝台で会った夜（flag eg_cairo_met_samir。寝台の切符のときだけ立つ）。
// いいね：ムーサ（南行きの寝台の通路にいた）。
// 絵 eg_sns_samir_corridor：夜の寝台車の細い通路。片側に、閉まった個室の扉が奥へ並ぶ。
//   反対側の窓の外は暗く、小さな駅の灯りが横に流れる線になる。
//   手前の扉の横に、軽く握った指の背だけ（ノックの直前）。制服の袖口。顔は写さない。字は入れない。
//   左上と右下の角は空ける。
=== eg_post_samir_knock ===
# post: eg_samir
# images: eg_sns_samir_corridor
# where: 南行きの寝台車
# when: flag eg_cairo_met_samir
# likes: eg_musa
本日も、ノックは二回

= heroine
# speaker: heroine
三回のときは、何の急ぎですか
# speaker: eg_samir
たいてい、遅れのお知らせです。

// アドリー（2つの場面に出る人：着いた晩の露店・ハーン・ハリーリのクイズ）：クイズの後。
// 裏の棚の「売約済み」の包みは、娘の誕生日の贈り物で、代金は娘のほっぺたに一回。後のコメントは、ルクソールのクリアの後。
// 絵 eg_sns_adly_shelf：夜のハーン・ハリーリの露店の、空っぽの木の棚。樹脂の小さなピラミッドが三つだけ残る。
//   裏の棚の奥に、古い新聞でくるんだ細長い包みが一つ。紐で結ばれて、小さな札が下がる。新聞の字も札の字も読めない。
//   上から、色ガラスのランタンの赤と青の光。人は写さない。左上と右下の角は空ける。
=== eg_post_adly_shelf ===
# post: eg_adly
# images: eg_sns_adly_shelf
# where: cairo_khan_el_khalili
# when: episode eg_cairo_main_khan_el_khalili
今夜も、全部売れた。ピラミッド以外

= heroine
# speaker: heroine
裏の包みの代金、もらえました？
# speaker: eg_adly
来週。ほっぺたに一回。

= paid
# timing: later
# when: city luxor
# speaker: eg_adly
払ってもらった。二回。おまけ付き。

// サラーハ（推理クイズCの相手・都市をまたぐ人）：エピローグの後。帳面に「返済の予定：毎朝のパンの売り上げから。」と書き、最初の一枚を買った。
// 絵 eg_sns_salah_first_bread：夜明けのパン屋の台。閉じた分厚い黒い帳面の上に、焼きたての平たい丸いパンが一枚。
//   帳面の表紙に字はない。パンの表に、細い線の舳先と目の焼き印。帳面の横に、まっすぐそろえて置いた万年筆。
//   奥は、ぼけた窯の口の橙の火と、積まれたパン。人は写さない。左上と右下の角は空ける。
=== eg_post_salah_first_bread ===
# post: eg_salah
# images: eg_sns_salah_first_bread
# where: ナズレット・エル＝サンマン
# when: epilogue cairo
本日の最初の売り上げ

= hazem
# speaker: eg_hazem
利子は？
# speaker: eg_salah
パンには、つきません。

// シャイマー：パピルスの店で会った後（大スフィンクスの差しこみ）。作業台の写真に「1962」とだけ。前の下書きのまま。
// 絵 eg_sns_shaimaa_bench：濡れた作業台に、縦横に重ねたパピルスの芯と、木の槌。手は写さない。
=== eg_post_shaimaa_1962 ===
# post: eg_shaimaa
# images: eg_sns_shaimaa_bench
# when: seen eg_cairo_sphinx_papyrus
1962

// ハーテム（サッカラのクイズの相手）：光に間に合わなかった偽の扉のスケッチ。前の下書きのまま。
// 彼女の「四人目、わたしじゃだめですか」と、彼の「日本語に訳すほうが、論文より時間がかかります」を受けたコメント。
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

// アマル（イスラーム地区のクイズの相手）：寮の窓からのミナレット。
// 前の下書きでは祖母がコメントしていたが、祖母は「電話の向こうの声」なので、SNS に出さない案にし、彼女のコメントに替えた。
// 絵 eg_sns_amal_window：夜の寮の窓から見たミナレットの灯り。窓枠の端に、充電中の携帯。
=== eg_post_amal_window ===
# post: eg_amal
# images: eg_sns_amal_window
# when: episode eg_cairo_main_islamic_cairo
今日の分

= heroine
# speaker: heroine
今日の分は、何の話にしたの？
# speaker: eg_amal
床屋の門と、外国の二人。

// ラナ（イブン・トゥールーンの推理クイズCの相手）：Cの後（flag eg_cairo_rana_called。「ラナが、発つ前の友だちに電話をかけた」）。
// 前の下書きの絵 eg_sns_rana_ring（婚約の指輪）は、今のラナに合わないので、新しい絵にした。
// 今のラナは、今夜シドニーへ発つ友だちモナに「どっちでもいいでしょ」と言ってしまい、搭乗口の彼女に二十秒で三回言い直した人。
// 後のコメントは、ルクソールのクリアの後（返事は、飛行機が着いてから）。
// 絵 eg_sns_rana_night_sky：夜のカイロの古い家並みの屋上から見上げた空。暗い空の高い所に、点滅する飛行機の小さな灯りが一つ。
//   下の端に、らせんのミナレットの黒い影と、屋上の手すりにのせた携帯（画面は下向き）。人は写さない。
//   左上と右下の角は空ける。
=== eg_post_rana_called ===
# post: eg_rana
# images: eg_sns_rana_night_sky
# where: cairo_ibn_tulun
# when: flag eg_cairo_rana_called
二十秒で三回。返事は、着いてから

= heroine
# speaker: heroine
三回目が、いちばんよかった
# speaker: eg_rana
聞いてたの？　……どっちでもいいけど。

= reply
# timing: later
# when: city luxor
# speaker: eg_rana
返事きた。「どっちでもよくない」って。
# speaker: heroine
おそろいですね

// アッバース：風の日だけ投稿する（風のない日は投稿がない、が彼の暮らし）。前の下書きのまま。
// 後のコメントは、ルクソールを初めて発つ夕方の後。台本では、ホームの旗を見た彼女が「ルクソールの風も、北から来てたよ」と言う（ファルーカに乗った人だけ）。
// 絵 eg_sns_abbas_sail：ふくらんだ三角の帆を、下から見上げた写真。
=== eg_post_abbas_wind ===
# post: eg_abbas
# images: eg_sns_abbas_sail
# where: cairo_nile_felucca
# when: date eg_cairo_date_nile_felucca
今日は風。ヤッラ

= heroine_luxor
# timing: later
# when: seen eg_luxor_depart_first
# speaker: heroine
ルクソールの風も、北からでした
# speaker: eg_abbas
なら、行ける。

// エドマンド（タハリールの博物館の推理クイズBの相手）：Bの後。原稿の束。
// ハサンは、王家の谷のクイズの後にコメントする。前の下書きの条件 met eg_hasan は、ハサンが場面の # person: に名前のない人なので、真にならない。
// 台本では、彼女が「ハサンさんの話は、ハサンさんに読んでもらって」と頼む。
// 絵 eg_sns_edmund_manuscript：博物館の前庭の石の縁に置いた原稿の束。いちばん上の頁に、斜めの線。字は読めない大きさ。
=== eg_post_edmund_rewrite ===
# post: eg_edmund
# images: eg_sns_edmund_manuscript
# where: cairo_egyptian_museum
# when: battle eg_cairo_special_b_egyptian_museum
最終章、書き直し

= hasan
# timing: later
# when: episode eg_luxor_main_valley_of_kings
# speaker: eg_hasan
読ませてから送れ。
# speaker: eg_edmund
……送る前に、読ませた。

// カリーム：アフワに入った後。ラジオの前の席。カリームは、客の話を短くまとめて返す人。
// 天井の舟は、主人が先月、市場の露店で買った下りの舟。
// 絵 eg_sns_karim_radio：路地のアフワの棚の上の古いラジオと、空いた椅子。参考の絵は、アルバムの c311（同じアフワ。前の C-12 の代わり）。
=== eg_post_karim_radio ===
# post: eg_karim
# images: eg_sns_karim_radio
# where: cairo_khan_el_khalili
# when: seen eg_cairo_khan_ahwa
今日、前奏で三回勝った

= heroine
# speaker: heroine
天井の舟も、元気ですか
# speaker: eg_karim
つまり、舟の安否確認、と。
