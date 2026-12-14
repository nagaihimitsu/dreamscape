INCLUDE modules.ink
-> DONE

// タハリールのエジプト考古学博物館の場所のファイル（推理クイズB「呪いの最終章」）。
// 2026-12-14 に話を丸ごと書き直した（drafts/REDESIGN_20261213.md の 3-1 と 2-1 の6。進め方は案B：旅の展示室を使い、暗さと古代を一度で書く）。
// 前の版（2026-11-30）は、呪いを怖がる作家と、墓の上の原稿を片づけていた掃除係の話だった。前の版は git の履歴にある。
// 流れ：案内（前庭。マリエットの墓と、掃除係のイドリース。墓の縁で書いている作家が見える）
//   → 推理クイズB・矛盾追及（相手エドマンド。第1問の後に資料を選ぶ。呪いの文はなかった）→ 最終章が白紙に戻る
//   → 彼女が、三日一度も館に入っていない作家を中へ誘う → イドリースが「見られていない物」を案内する
//     （中央の広間 → ナルメルのパレット → カフラー王の座像 → クフ王の象牙の小像 → 2階29室のメジェド）→ 第3問（メジェド）
//   → 前庭に戻り、最終章の題が「見えない番人」になる → エドマンドを見送る。
// 地図に出るのはカイロの観光を二つ終えた後（頭の # when:）。エドマンドとは、この前庭で初めて会う。
// 場面の意図：
// - エドマンドは『ツタンカーメンの呪い』を三十年書いてきた作家（架空）。新しい版の最終章「扉の言葉」を、今日中にロンドンへ送る。
//   ツタンカーメンの宝がギザの大エジプト博物館へ移ってから館の中には入らず、前庭のマリエットの墓の縁を机にしている。
// - 推理の一段は前の版のまま：主張は「扉に呪いの言葉が刻まれ、開けた日にカーターたちが読んだ」。正しい資料は、エドマンド自身の第一章の年表で、
//   答え（呪いの文はなかった・カーターの「たわごと」）は書いていない。墓が開いた日（1922年11月29日）と、「呪いが見つかった」と書く新聞が
//   出た時（翌春、小説家の手紙の後）を比べると、開けた日に読まれた言葉が四か月だれにも書かれなかったことになる、で主張が崩れる。
// - 彼女の見せ場：白紙に戻った最終章のかわりを、館の中で見つける。メジェドを知っているのは彼女だけで、29室のメジェドと、
//   1階のクフ王の小像のホルス名「メジェドゥ」が同じ字だと気づくのも彼女。エドマンドは彼女を、新しい章の人物（見えない番人を見つけた人）として書く。
//   前の版の「彼女が四つ目の不運に数えられる」はやめた（REDESIGN 2-1 の6）。叱られる・締め出される終わりにしない。
// - 重ね（担当の見立て。台詞で言い切らない）：死者の書はメジェドを「目で射るが、その姿は見えない」と書く。
//   イドリースは三日間、エドマンドの原稿を持ち上げては墓の縁を掃き、元に戻していたが、エドマンドは一度も気づいていない（案内で先に遊ぶ人に知らせる）。
// - イドリース（架空）の癖：館の中も前庭も掃く。床のほこりで、人が立ち止まらない所が分かる。ガイドの話を、掃きながら長年聞いてきた。
//   ガイドの言う解釈は「とガイドは言う」、分からないことは「分からない」と言う（事実と解釈を分ける役）。
// - 展示が今もその部屋にあるかを確かめていない物がある。ユーザーの判断（2026-12-13「展示されているものとして扱う。」）で、あるものとして書く。
// - クフ王のホルス名と神メジェドが同じ字なのは字の上の話で、古代の人が二つを結びつけていたかは分からない（調べの K14・4-6）。台詞でもそう言う。
// - カーナーヴォン卿の死因は言わない（資料で書き方が違う）。「1923年4月、カイロで」まで。
// - 写真（# photo:）は、前の版の前庭の絵のうち、新しい筋の行にも合うものだけを残した（館の中の行には付けていない）。
// 事実の元：クイズの出典（cairo.data.json の sources）、展示の出典（同じファイルの catalogs の gallery/exhibits.json）、
//   調べ authoring/research/egypt-myth-20261213/（sites/cairo_museums_and_reading.md の館2・9・10・11、kawae-checks.md の K14 と4章、glyphs-and-walls.md の G16）。
// イドリースのほこりの話と、29室の台の前で日本の人が立ち止まるというイドリースの話、エドマンドの本と原稿は、ゲームの架空【仮定】。

::: observation cairo_egyptian_museum
name: エジプト考古学博物館
description: タハリール広場の赤い博物館。前庭のマリエットの墓の縁で、呪いの本を書く作家が、最終章の紙を広げている。
image_asset: eg_img_cairo_egyptian_museum
clues: eg_clue_cairo_museum_no_curse_text eg_clue_cairo_museum_corelli_letter eg_clue_cairo_museum_canary eg_clue_cairo_museum_saqqara_curse eg_clue_cairo_museum_mariette_grave eg_obs_cairo_museum_facade eg_obs_cairo_museum_moved_out
:::

::: clue eg_clue_cairo_museum_no_curse_text
observation: cairo_egyptian_museum
kind: document
title: 第一章の年表
description: エドマンドの原稿の束のいちばん下の一枚。1922年11月29日、ツタンカーメンの墓が開かれる。1923年2月16日、カーターが王の眠る部屋を開ける。卿が亡くなる2週間前、小説家コレッリの手紙が雑誌に載る。その後、「王の墓で呪いが見つかった」と書く新聞が出はじめる。1923年4月5日、卿が亡くなる。
:::

::: clue eg_clue_cairo_museum_corelli_letter
observation: cairo_egyptian_museum
kind: document
title: 雑誌の切り抜き
description: 卿が亡くなる2週間前、作家マリー・コレッリが、封じられた墓に入る者には「恐ろしい罰」があるとする古い本を引いた手紙を、ニューヨークの雑誌に載せた。
:::

::: clue eg_clue_cairo_museum_canary
observation: cairo_egyptian_museum
kind: document
title: カナリアの噂
description: カーターの家の鳥かごで、カナリアがコブラにやられた。王の額の飾りと同じコブラだと噂になった（1922年12月22日のニューヨーク・タイムズが伝えた話）。
:::

::: clue eg_clue_cairo_museum_saqqara_curse
observation: cairo_egyptian_museum
kind: document
title: 古い墓の呪いの文
description: 本物の墓の呪いの文は、ごくまれにある。古王国時代の私人の墓（サッカラのケンティカ・イケヒの墓など）にあり、墓を守る神官に向けたものらしい。
:::

::: clue eg_clue_cairo_museum_mariette_grave
observation: cairo_egyptian_museum
kind: document
title: 前庭の墓
description: 博物館の前庭に、博物館のもとを作ったフランス人マリエットの墓がある。生涯をかけて集めた品々のそばに葬られることを望み、1902年に博物館が今の場所へ移ったとき、墓も庭へ移された。
:::

::: clue eg_obs_cairo_museum_facade
observation: cairo_egyptian_museum
kind: hotspot
title: 赤い壁と入口のアーチ
description: 1895年の国際設計競技で、フランスの建築家マルセル・ドゥルニョンの案が選ばれた。館はアッバース・ヒルミー2世のもとで、1902年に開いた。
:::

::: clue eg_obs_cairo_museum_moved_out
observation: cairo_egyptian_museum
kind: hotspot
title: 王たちが出ていった扉
description: 2021年4月3日の夜、王18人と女王4人のミイラが、この館から文明博物館へ移った。金色の車22台が、王の治めた順に並んで、約5kmを走った。
:::

// ───── 旅の展示室の展示（2026-12-14）。写真は journey.data.json の tourism/catalog.json の assets、解説の出典は cairo.data.json の gallery/exhibits.json。
// 囲む所（# exhibit_focus:）の数は、写真の幅と高さを1とした割合。ナルメルの名の枠 0.40 0.07 0.115 0.085、サンダルを持つ従者 0.14 0.31 0.21 0.28、
// カフラー王の頭の後ろのハヤブサ 0.14 0.04 0.15 0.2、クフ王の小像の名の枠 0.635 0.69 0.06 0.155、メジェド 0.11 0.19 0.29 0.73。

::: exhibit eg_exhibit_cairo_museum_central_hall
name: 中央の広間
place: エジプト考古学博物館（タハリール）の1階
description: 1902年にタハリール広場に開いた館の、入口からまっすぐ奥へのびる広間です。両側の回廊に石の像や棺が並び、奥の階段の上から、人の背の何倍もある二人の座像が広間を見下ろしています。
description: 写真は、トリノのエジプト博物館の写真アーカイブにある古い絵葉書です。撮られたのは昔なので、像の並べ方が今も同じとは限りません。
photo_note: 昔の絵葉書の写真です
image: eg_img_cairo_museum_central_hall
:::

::: exhibit eg_exhibit_cairo_museum_narmer
name: ナルメル王のパレット
place: エジプト考古学博物館（タハリール）の1階
description: 黒っぽい石の板の両面に、浮き彫りがあります。南のヒエラコンポリスで見つかった、5000年ほど前の物です。1階の、時代の順に並ぶ展示の始めに置かれています。
description: いちばん上、二つの牛の顔のあいだの四角い枠に、王の名前があります。ナマズ（ナル）とノミ（メル）の二つの絵で「ナルメル」。絵の音をつないで名前を書く、当て字のような書き方です。四角い枠は宮殿の正面の形で、のちに王の名前を楕円の輪（カルトゥーシュ）で囲むようになる前の書き方です。
description: 白い冠をかぶった王が、ひざまずく敵の髪をつかみ、棍棒を振り上げています。王ははだしで、後ろに小さな従者が王のサンダルを持って立ちます。戦いの場ではなく、神殿での儀式の場面だとする読み方があります。
photo_note: 昔の絵葉書の写真です
image: eg_img_cairo_museum_narmer_palette
:::

::: exhibit eg_exhibit_cairo_museum_khafre
name: カフラー王の座像
place: エジプト考古学博物館（タハリール）の1階
description: ギザの二つ目のピラミッドを建てたカフラー王の像です。硬い黒っぽい石に、指や爪まで細かく彫ってあります。玉座の脚はライオンで、横には上と下のエジプトの植物（ロータスとパピルス）を結んだ模様があります。
description: 頭の後ろで、ハヤブサの姿のホルス神が翼を広げ、王の頭を包んでいます。正面から見ると、ほとんど見えません。
description: 王のピラミッドのそばの、スフィンクスの近くの神殿のために作られた像です。見つけたのは、館の前庭に眠るマリエットです。
photo_note: 昔の絵葉書の写真です
image: eg_img_cairo_museum_khafre
:::

::: exhibit eg_exhibit_cairo_museum_khufu
name: クフ王の象牙の小像
place: エジプト考古学博物館（タハリール）の1階、32室
description: ギザの大ピラミッドを建てたクフ王の、高さ7cmほどの象牙の座像です。クフ王の立体の像で、ほぼ全部が残っているのはこれだけです。
description: 1903年、ペトリーがアビドスの神殿の跡で見つけました。掘っているときに頭が折れて土の中に消え、ペトリーはほかの仕事を止めて、3週間ふるいにかけ続けて頭を見つけました。
description: 玉座の前の、膝の横の小さな枠に、王のホルス名「メジェドゥ」が彫ってあります。神メジェドの名前と同じ字で書く名です。ただ、古代の人が二つを結びつけていたかは分かりません。
description: 多くの学者はクフ王の時代の物と見ていますが、ずっと後の第26王朝に作られた写しだとする学者もいます。
photo_note: 1903年の発掘報告書の図版です（実物の1.5倍の大きさで載っています）
image: eg_img_cairo_museum_khufu_ivory
:::

::: exhibit eg_exhibit_cairo_museum_medjed
name: アンクエフエンコンスの死者の書のメジェド
place: エジプト考古学博物館（タハリール）の2階、29室
description: アメン・ラー神に仕えた神官アンクエフエンコンスの死者の書です。長さ159cmの巻物で、3000年ほど前（第21王朝）のテーベの物です。
description: いちばん左の、目と足だけの神がメジェドです。ナイフを持つ3体の悪霊の、最後の1体として描かれています。右にいるのは、頭が二つのハヤブサの悪霊と、トビの頭の悪霊です。列の先には、さらに3柱の神と供物の台があり、死者の魂（人の頭の鳥）が手を挙げています。
description: 死者の書の17章は、メジェドを「目で射るが、その姿は見えない。口の炎で天をめぐり、ナイルの増水を告げるが、その姿は見えない」と書きます。見えない神を描くために、頭のない円すいの体に目と足だけを付けた、と読む学者もいます。
description: メジェドの姿が描かれた物は、知られている限り世界に10ほどです。色のついた絵は4本だけで、そのうち3本がこの館にあります。日本で知られるようになったのは、2012年に東京と福岡で開かれた大英博物館の古代エジプト展からです。
photo_note: 挿絵の左の端だけを写した写真です
image: eg_img_cairo_museum_medjed
:::

// ───── 観光案内（頭の札のない普通の knot。観光地の場面が最初に呼ぶ）。前庭。
// 館の中の展示は、推理の後で彼女がエドマンドを中へ誘ってから見る（この案内では前庭だけ）。
=== eg_cairo_egyptian_museum_guide ===
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
タハリール広場の車の音を背に、赤い壁の建物の前に出た。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_egyptian_museum_guide_001
赤い博物館……。入口のアーチ、すごく細かい飾りだね
# speaker: narrator
# photo: eg_album_c198 # photo_caption: 胸像に囲まれた墓
前庭には細長い池があり、その脇の庭に、学者たちの胸像がずらりと並んでいた。胸像に囲まれて、墓がひとつ据えられている。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_egyptian_museum_guide_008
博物館の庭に、お墓……？
# speaker: narrator
# photo: eg_album_c199 # photo_caption: 墓の縁を掃くほうき
墓の石の縁を、ほうきを持った年配の男が、端から端まで掃いていた。飴の包み紙を一枚つまみ上げ、手の袋に入れる。
# speaker: eg_cairo_museum_gardener
# unnamed
# term: eg_term_mariette
マリエットさん。この館の、いちばん最初の人だ
# speaker: eg_cairo_museum_gardener
# unnamed
集めた物のそばで眠りたい、と言った。だから、館が引っ越したとき、墓も一緒に引っ越してきた
# speaker: heroine
# emotion: worried
# term: eg_term_tutankhamun
# voice: eg_cairo_egyptian_museum_guide_009
でも、王さまたちのミイラは、もう別の博物館に行っちゃったんですよね。ツタンカーメンの宝も、ギザへ
# speaker: eg_cairo_museum_gardener
# unnamed
みんな、そう言う。入口の前で写真を一枚撮って、帰っていく
# speaker: eg_cairo_museum_gardener
# unnamed
中は、空っぽじゃない。……見られていないだけだ
# speaker: heroine
# reaction: heroine,surprised,question
見られていないって、どうして分かるんですか？
# speaker: narrator
男は、ほうきの先を少し持ち上げて見せた。
# speaker: eg_cairo_museum_gardener
# unnamed
ほこりだ。ほこりは、人が立ち止まらない所に積もる。中も外も、わたしが掃く
# speaker: heroine
# emotion: smile
ほこりで、人気が分かるんだ……
# speaker: narrator
男の目が、墓の向こう側へ動いた。
# speaker: narrator
# photo: eg_album_c200 # photo_caption: 手帳とボールペンで押さえた原稿
墓の低い石の縁に、紙の束が広げてある。風で飛ばないよう、紙の端を手帳とボールペンで押さえて、その前に男が一人、背中を丸めて座っていた。
# speaker: eg_cairo_museum_gardener
# unnamed
あの人は、三日、マリエットさんの墓を机にしている。中には、一度も入らない
# speaker: heroine
# reaction: heroine,surprised,question
三日も？　博物館の前まで来て、中に入らないで？
# speaker: eg_cairo_museum_gardener
# unnamed
墓を掃くときは、紙を持ち上げて、掃いて、元に戻す。……あの人は、一度も気づかない
# speaker: narrator
男はほうきを担いで、館の入口のほうへ歩いていった。
# speaker: heroine
# emotion: smile
三日も同じ所で、何を書いてるんだろう。……ちょっと、聞いてみたい
->->

// ───── 推理クイズB・矛盾追及（資料と正解は、データファイルの scenes/catalog.json の、この場面の reasoning。資料を選ぶ所は -> reasoning ->）。knot の名前＝バトルID。
// 第1問（コレッリの手紙）→ 主張と資料（第一章の年表）→ 第2問（カーターは呪いを何と呼んだか。資料には書いていない）
// → 最終章が白紙に戻る → 館の中（中央の広間・ナルメル・カフラー・クフ・29室）→ 第3問（死者の書はメジェドをどう書いたか）
// → 前庭で、題が「見えない番人」に変わる → イドリースの名前 → 見送る。
=== eg_cairo_special_b_egyptian_museum ===
# scene
# title: 呪いの最終章
# when: count cairo_stories >= 2
# person: eg_edmund
# observe: cairo_egyptian_museum
-> eg_cairo_egyptian_museum_guide ->
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
# photo: eg_album_c201 # photo_caption: ボールペンを剣のように
声をかけると、男は跳ねるように振り向いた。手にしたボールペンを、短い剣のように構えている。
# speaker: eg_edmund
# introduce: eg_edmund
……なんだ、観光客か。脅かさないでくれたまえ。エドマンド。イギリスの、作家だ
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: eg_cairo_special_b_egyptian_museum_018
脅かしてないです。……あの、顔色が
# speaker: eg_edmund
寝ていない。三晩だ。締め切りというやつは、呪いよりたちが悪い
# speaker: narrator
ツイードの上着が、ひと回り大きく見えた。中身のほうが縮んだらしい。
# speaker: eg_edmund
『ツタンカーメンの呪い』。三十年、版を重ねてきた本だ。今度の版に最終章を一つ足して、今日中にロンドンへ送る
# speaker: heroine
# reaction: heroine,surprised,question
それで、ここで書いてるんですか？　中じゃなくて
# speaker: eg_edmund
三十年、この館の中の長椅子で書いてきた。王の宝が、まだこの館にあったころからね
# speaker: eg_edmund
宝は、ギザの新しい博物館へ引っ越した。……王のいない部屋で書く気には、なれんよ
# speaker: eg_edmund
だから、ここだ。この墓の人も、集めた物のそばにいたかったらしい。気が合う
# speaker: eg_edmund
最終章の題は、もう決めてある。『扉の言葉』だ
# speaker: eg_edmund
王の墓の扉に、呪いの言葉が本当に刻まれていたなら、最終章が書ける。なかったなら……三十年分の本の、最後の頁がない
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_023
どっちだったら、いいんですか
# speaker: eg_edmund
作家としては、前者だ。わたし個人としては……それも、分からん
{ cond("flag eg_luxor_tut_tomb_entered"):
    # speaker: heroine
    # voice: eg_cairo_special_b_egyptian_museum_024
    わたし、王家の谷で、ツタンカーメンのお墓に入りました
    # speaker: eg_edmund
    ……その後、何か起きなかったかね
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_special_b_egyptian_museum_025
    暑かったです。それと、帰りにマンゴーのジュースを飲みました。おいしかった
    # speaker: eg_edmund
    それは、呪いの逆だ
- else:
    # speaker: eg_edmund
    君たちは、王の墓には入らんことだ。……わたしの本の読者なら、入らん
}
# speaker: eg_edmund
わたしの本の第一章は、一通の手紙から始まる。カーナーヴォン卿が死ぬ二週間前に、ニューヨークで載った手紙だ
# speaker: eg_edmund
誰が、何を書いたか。君たちに分かるかね

::: quiz eg_cairo_egyptian_museum_corelli_letter
difficulty: medium
question: 「わたしの本の第一章は、手紙から始まる」と作家は言います。1923年にカーナーヴォン卿が亡くなる2週間前、ニューヨークで何が掲載されたのでしょう？
answer: 読者みんなに、王の墓へ近づかないよう求めるカーターの手紙。
answer: すぐ下に呪いの言葉が書かれた、王の金の仮面の写真。
answer: 封じられた墓に入ると「恐ろしい罰」がある、と警告する小説家の手紙。
correct: 3
hint: 騒ぎを始めたのは、墓を掘った人ではなく、墓に行ったこともない書き手だった。
right: 卿が亡くなる2週間前、作家マリー・コレッリが、「封じられた墓に入る者には恐ろしい罰がある」とする古い本を引いた手紙を、ニューヨークの雑誌に載せました。これをきっかけに騒ぎが広がり、「王の墓で呪いが見つかった」という報道まで出ました。これは事実ではありませんでした。卿は1923年4月、カイロで亡くなりました。
wrong: 載ったのはカーターの手紙や写真ではなく、作家マリー・コレッリの手紙でした。「封じられた墓に入る者には恐ろしい罰がある」とする古い本を引いたもので、ここから騒ぎが広がりました。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_edmund
    そのとおり。墓に行ったこともない小説家だ。封じた墓に入る者には、恐ろしい罰がある、とね。わたしの同業者だよ
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_special_b_egyptian_museum_026
    掘った人じゃなくて、書く人から始まったんですね
- else:
    # speaker: eg_edmund
    小説家の手紙だよ。マリー・コレッリ。封じた墓に入る者には、恐ろしい罰がある、と書いた
    # speaker: eg_edmund
    墓に行ったこともない、わたしの同業者だ
}
# speaker: eg_edmund
だが、手紙は手紙だ。最終章の要は、扉にある
-> eg_cairo_special_b_egyptian_museum_claim ->
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_b_egyptian_museum_027
開けたその日に、読んだ……？
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_cairo_special_b_egyptian_museum_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_cairo_egyptian_museum
    # speaker: eg_edmund
    それは扉の字の話ではない。わたしが聞いているのは、開けたその日に、何が読まれたか、だ
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_special_b_egyptian_museum_028
    その日に……。日付の順に追える紙は、なかったかな
    -> stop
}
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
{heroine_name}が差し出したのは、原稿の束のいちばん下にあった一枚だった。端が茶色く、何度も書き足した跡がある。
# speaker: eg_edmund
……わたしの年表じゃないか。第一章の下書きの
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_029
はい。墓が開いたのが、11月の終わり。王の墓で呪いが見つかったって新聞が書くのは、次の年の春。小説家の手紙の後です
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_030
扉に書いてあって、開けた日に読んだなら……四か月も、誰も書かないかな
# speaker: narrator
# photo: eg_album_c203 # photo_caption: 一度も引き算をしなかった年表
エドマンドは年表の上で、指を一行目から下へ滑らせた。それから、もう一度、上から滑らせた。
# speaker: eg_edmund
四か月。……本を出すたびにこの年表を書き写してきて、一度も引き算をしなかった
# speaker: eg_edmund
だが、掘った本人は。カーターは、呪いを恐れていたはずだ。そうだろう？　ほかの誰よりも

::: quiz eg_cairo_egyptian_museum_tommy_rot
difficulty: easy
question: 作家は、あなたが見せた紙を見て顔をしかめます。「墓を開けた男は、さすがに呪いを恐れたはずだろう？」。ハワード・カーターは、呪いを何と呼んだのでしょう？
answer: 「本物の警告」。彼は二度と墓に戻らなかった。
answer: 「たわごと」、つまりばかげたこと。彼が感じたのは恐れではなく敬意だった。
answer: 「個人的なこと」。彼はそれについて話すのを拒んだ。
correct: 2
hint: 年表を思い出す。呪いの話を言い出したのは、墓の中にいた人だったか、墓に行ったこともない人だったか。
right: カーターは呪いの話をまったく信じず、「たわごと（tommy-rot）」と呼びました。そして「エジプト学者の気持ちは恐れではなく、敬意と畏れだ」と言っています。墓の中に呪いの文は彫られていませんでした。扉の呪いの言葉は、新聞の騒ぎの中で作られた話でした。
wrong: カーターは呪いを恐れて黙っていたのではありません。「たわごと（tommy-rot）」と呼び、エジプト学者の気持ちは恐れではなく敬意と畏れだ、と言いました。墓に呪いの文はありませんでした。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_edmund
    「たわごと」、か。……カーターが言うと、上品な悪口に聞こえるな
    # speaker: narrator
    # photo: eg_album_c204 # photo_caption: 何も書かずに下ろしたペン
    エドマンドは手帳を開いてボールペンを構え、それから、何も書かずに下ろした。
    # speaker: eg_edmund
    恐れではなく、敬意と畏れ。……わたしの本には、一度も出てこない言葉だ
- else:
    # speaker: eg_edmund
    「たわごと」。カーターは、そう呼んだそうだ。恐れではなく、敬意と畏れだ、と
    # speaker: narrator
    # photo: eg_album_c204 # photo_caption: 何も書かずに下ろしたペン
    エドマンドは手帳を開いてボールペンを構え、それから、何も書かずに下ろした。
}
# speaker: eg_edmund
よろしい。扉の字は、なかった。わたしの年表がそう言うなら、仕方がない
# speaker: narrator
エドマンドは、束のいちばん上の一枚を持ち上げた。『扉の言葉』と書いた題の下は、真っ白だった。
# speaker: eg_edmund
……そして、最終章に書くことも、なくなった
# speaker: eg_edmund
ロンドンに白紙を送るわけにもいかん。三十年目にして、締め切りを破る作家になるか
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_b_egyptian_museum_010
エドマンドさん。一つ、お願いしてもいいですか
# speaker: eg_edmund
聞こう
# speaker: heroine
最終章を書く前に、中を、少しだけ見てくれませんか。三日、一度も入ってないって聞きました
# speaker: eg_edmund
今日中に送る約束なんだがね
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_012
はい。それでも、お願いします
# speaker: eg_edmund
……誰に聞いた。わたしが入っていないと
# speaker: narrator
{heroine_name}は、入口の階段の下を指さした。さっきの男が、段の端の砂を掃いている。
# speaker: eg_edmund
……あんな人が、いたかね
# speaker: heroine
# reaction: heroine,teasing,music
三日、ずっといたみたいですよ
# speaker: narrator
エドマンドは原稿の束を手帳で押さえ直し、首をひねりながら立ち上がった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_central_hall
扉をくぐると、天井の高い広間が奥までのびていた。両側の回廊に石の像と棺が並び、いちばん奥から、巨大な二人の座像がこちらを見下ろしている。
# speaker: narrator
入口の脇で、さっきの男が、ほうきを壁に立てかけていた。
# speaker: heroine
# emotion: smile
あの、さっき言ってた、見られていない物。少しの時間で見られるのを、教えてください
# speaker: eg_cairo_museum_gardener
# unnamed
少しなら、三つだ。……いや、四つ
# speaker: eg_cairo_museum_gardener
# unnamed
一つ目は、ここだ。入ってすぐなのに、みんな奥へ急ぐ
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_narmer
ガラスの箱の中に、盾のような形の黒っぽい石の板が立っていた。冠をかぶった王が、ひざまずく敵の髪をつかみ、棍棒を振り上げている。
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
いちばん上の、四角い枠の中……魚？
# speaker: eg_cairo_museum_gardener
# unnamed
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
ナマズだ。その下は、ノミ。大工の使う、あれだ
# speaker: eg_cairo_museum_gardener
# unnamed
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
ナマズが「ナル」、ノミが「メル」。この王の名前だ。ナルメル。ガイドが、一日に二十回は言う
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
絵の音をつないで、名前を書いてるんだ。……当て字だ！
# speaker: eg_edmund
# exhibit: eg_exhibit_cairo_museum_narmer
五千年前の署名か。わたしのサインより読みやすい
# speaker: heroine
# emotion: teasing
# exhibit: eg_exhibit_cairo_museum_narmer
わたしの名前なら、何の絵で書けるかな。……魚は、入れたくないな
# speaker: eg_cairo_museum_gardener
# unnamed
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.14 0.31 0.21 0.28
王の後ろの小さい男は、王のサンダルを持っている。王は、はだしだ
# speaker: eg_cairo_museum_gardener
# unnamed
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.14 0.31 0.21 0.28
戦いの場じゃない、神さまの前の儀式だからだ、とガイドは言う。……本当かどうかは、わたしは知らん
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_khafre
奥の部屋で、黒っぽい石の王が、ライオンの脚の玉座にまっすぐ座っていた。像の正面に人が三人立ち止まり、王の顔を見上げている。
# speaker: eg_cairo_museum_gardener
# unnamed
# exhibit: eg_exhibit_cairo_museum_khafre
二つ目。正面の床は、すり減っている。……後ろの床には、ほこりが積もる
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_khafre
{heroine_name}は、像の横へ回りこんだ。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khafre # exhibit_focus: 0.14 0.04 0.15 0.2
あっ、鳥！　頭の後ろに、鳥がいる！
# speaker: eg_cairo_museum_gardener
# unnamed
# term: eg_term_horus
# exhibit: eg_exhibit_cairo_museum_khafre # exhibit_focus: 0.14 0.04 0.15 0.2
ハヤブサのホルスだ。翼で、王の頭を後ろから包んでいる。正面からは、見えない
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_khafre # exhibit_focus: 0.14 0.04 0.15 0.2
正面から見て帰ったら、一生気づかないね……
# speaker: eg_cairo_museum_gardener
# unnamed
# exhibit: eg_exhibit_cairo_museum_khafre
カフラー王。二つ目のピラミッドの王だ。この像を見つけたのは、マリエットさんだ。外の墓の人
# speaker: eg_edmund
# exhibit: eg_exhibit_cairo_museum_khafre
……わたしは三日、その人の墓を机にしていたのか
# speaker: heroine
# emotion: teasing
# exhibit: eg_exhibit_cairo_museum_khafre
帰りに、お礼を言っておいたほうがいいかもしれませんね
# speaker: heroine
# emotion: smile
あの……お名前、聞いてもいいですか
# speaker: narrator
男は、少しのあいだ黙っていた。ほうきの柄を、持ち直す。
# speaker: eg_cairo_museum_gardener
イドリース
# speaker: eg_cairo_museum_gardener
三つ目は、同じ部屋だ。……ここ
# speaker: narrator
イドリースが指したのは、大きな像のあいだの、小さなガラスの箱だった。中に、指ほどの白っぽい像が一つ、座っている。
# speaker: heroine
# reaction: heroine,surprised,question
……ちっちゃい。これも、王さま？
# speaker: eg_cairo_museum_gardener
# exhibit: eg_exhibit_cairo_museum_khufu
クフ王。いちばん大きなピラミッドの王だ。体ごと残っている像は、これしかない
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khufu
あんなに大きなピラミッドの王さまが、手のひらに載る大きさ……
# speaker: eg_cairo_museum_gardener
# exhibit: eg_exhibit_cairo_museum_khufu
掘っているときに、頭が取れて、土の中に消えた。掘った男は、三週間、土をふるい続けて、頭を見つけた
# speaker: eg_edmund
# exhibit: eg_exhibit_cairo_museum_khufu
三週間。……わたしなら二日で「呪いだ」と書いて、帰っているな
# speaker: heroine
# emotion: smile
# exhibit: eg_exhibit_cairo_museum_khufu
三週間ふるってくれて、よかった
# speaker: eg_cairo_museum_gardener
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
膝の横の小さな枠に、王の名前が彫ってある。ホルスの名前だ。メジェドゥ、とガイドは読む
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
メジェドゥ……。なんか、どこかで聞いたような
# speaker: eg_cairo_museum_gardener
四つ目は、上だ。この館で、いちばん見られていない部屋にある
# speaker: narrator
階段を上がった先の29室は、細長いガラスの台がいくつも並ぶ、静かな部屋だった。台の中に、黄ばんだ巻物が、長く広げてある。
# speaker: eg_cairo_museum_gardener
変な部屋だ。誰も来ないのに、この台の前だけ、ほこりがたまらない
# speaker: narrator
イドリースは、いちばん端の台を、ほうきの柄で指した。
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_medjed
巻物の端に、ナイフを持った神々が並んで座っている。そのいちばん左に、目が二つあるだけの、丸くて白いものがいた。下から、足が二本出ている。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
メ……メジェド！　本物だ！
# speaker: eg_edmund
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
……知っているのかね
# speaker: heroine
# emotion: happy
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
日本では、有名なんです。たぶん、エジプトの神さまの中で、いちばん
# speaker: eg_cairo_museum_gardener
# exhibit: eg_exhibit_cairo_museum_medjed
やっぱりな。この台の前で立ち止まるのは、日本の人だけだ
# speaker: eg_edmund
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
目と足しかない。……これは、何の神だ
# speaker: heroine
# reaction: heroine,exasperated,sweat
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
姿は知ってるんですけど……何の神さまかは、知らないかも
# speaker: eg_cairo_museum_gardener
# exhibit: eg_exhibit_cairo_museum_medjed
死者の書に、この神のことが書いてある。ガイドは、それを読む
# speaker: eg_edmund
# exhibit: eg_exhibit_cairo_museum_medjed
何と書いてある。……君たち、分かるかね

::: quiz eg_cairo_egyptian_museum_medjed_unseen
difficulty: medium
question: イドリースが、巻物の端の、足だけが出た白い神を指します。この神メジェドのことを、死者の書の17章はどう書いているでしょう？
answer: 「布をかぶり、目だけを外にのぞかせている」
answer: 「目で射るが、その姿は見えない」
answer: 「口を持たず、オシリスの家の戸口で黙って立つ」
correct: 2
hint: 絵にする人が、いちばん困ったはずの一言。
right: 17章は、メジェドを「目で射るが、その姿は見えない。口の炎で天をめぐり、ナイルの増水を告げるが、その姿は見えない」と書きます。布をかぶっているとも、口がないとも書いていません。見えないはずの神を描くために、頭のない円すいの体に目と足だけを付けた、と読む学者もいます。メジェドの姿が描かれた物は、知られている限り世界に10ほどで、そのうち3本の巻物がこの館にあります。
wrong: 17章は、メジェドを「目で射るが、その姿は見えない」と書きます。布をかぶっているとも、口がないとも書いていません。見えない神をどう描くか、絵を描いた人は工夫したのかもしれません。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_edmund
    # exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
    「目で射るが、その姿は見えない」……
    # speaker: narrator
    # exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
    エドマンドは、ガラスの台に顔を近づけたまま、しばらく動かなかった。
- else:
    # speaker: eg_cairo_museum_gardener
    # exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
    「目で射るが、その姿は見えない」。ガイドは、そう読む
    # speaker: eg_edmund
    # exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
    ……見えない、か
}
# speaker: eg_edmund
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
姿の見えない神を描けと言われた絵描きは、さぞ困っただろうな
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
だから、頭がなくて、目と足だけなのかも。見えないものを、なんとか描こうとして
# speaker: eg_cairo_museum_gardener
# exhibit: eg_exhibit_cairo_museum_medjed
そう言う学者もいる、とガイドは言う
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
……メジェド。……メジェドゥ？
# speaker: narrator
{heroine_name}は、ぱっと顔を上げた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
さっきの、ちっちゃいクフ王の名前！　メジェドゥって！
# speaker: eg_cairo_museum_gardener
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
同じ字で書く。……ガイドが言うのは、そこまでだ
# speaker: eg_edmund
# exhibit: eg_exhibit_cairo_museum_khufu
大ピラミッドの王が、見えない番人の名を名乗った……！　これだ、これが最終章の——
# speaker: eg_cairo_museum_gardener
そうかもしれん。そうでないかもしれん。昔の人が二つを結びつけていたかは、誰も知らない
# speaker: heroine
# emotion: smile
分からないんだって。……でも、分からないの、ちょっとわくわくしますね
# speaker: narrator
エドマンドは手帳を開き、「分からない」と書いて、下に二本、線を引いた。
# speaker: eg_edmund
便利な言葉だ。三十年、どうして一度も使わなかったんだろうな
# speaker: eg_edmund
戻ろう。……送る前に、書くことができた
# speaker: narrator
前庭に戻ると、エドマンドは墓の縁ではなく、池の縁に腰を下ろした。
# speaker: narrator
# photo: eg_album_c215 # photo_caption: 題に二本の線
いちばん上の一枚の『扉の言葉』に、ボールペンで二本の線を引く。その横に、太い字で書いた。
# speaker: narrator
# letter: note
最終章　見えない番人
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_b_egyptian_museum_038
題、変えちゃうんですか？　出版社の人は……
# speaker: eg_edmund
泣くだろうな。だが、白紙よりはいい
# speaker: eg_edmund
最初の頁に、君を書かせてもらう。見えない番人を見つけた人として
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わ、わたしがですか！？
# speaker: eg_edmund
見つけたときの君の顔を、正確に書きたい。どんな顔だったかね
# speaker: narrator
{heroine_name}は少し考えてから、エドマンドの白紙の一枚を借りた。紙を目の下まで持ち上げて顔を隠し、足をぴたりとそろえて、まっすぐに立つ。
# speaker: heroine
# emotion: teasing
……こういう顔でした
# speaker: narrator
エドマンドが、ぷっと噴き出した。
# speaker: narrator
一度噴き出すと、止まらなくなったらしい。腰を折って、声を上げて笑った。入口の階段の下で、イドリースがほうきを止めて、こちらを見ていた。
# speaker: eg_edmund
……書けん。笑って、手が震える
* [「似てました？」と聞く # option: museum_ask_likeness]
    # speaker: heroine
    # emotion: teasing
    似てました？
    # speaker: eg_edmund
    まるで似ていない。目が、二つとも笑っている
* [イドリースに、手を振る # option: museum_wave_idris]
    # speaker: narrator
    手を振ると、イドリースはほうきを持った手を、少しだけ上げた。
    # speaker: eg_edmund
    ……あの人には、手を振る人がいるのか
* [日本のメジェドの話をする # option: museum_tell_japan]
    # speaker: heroine
    # emotion: happy
    日本では、東京の展覧会で人気になったんです。それからずっと、あの姿の物が、そこらじゅうにあって
    # speaker: eg_edmund
    三千年後に、海の向こうで人気者か。……呪いの話より、よほどいい後日談だ
-
# speaker: narrator
入口の階段の下から、イドリースが歩いてきた。ほうきの先で、池の縁の砂を払う。
# speaker: eg_edmund
あなたにも、礼を言わねば。名前を、本の謝辞に書かせてくれんか
# speaker: eg_cairo_museum_gardener
今日は、よく名前を聞かれる日だ
# speaker: narrator
# photo: eg_album_c214 # photo_caption: 二つの文字で書いた名前
イドリースは、エドマンドの手帳を取って、自分で名前を書いた。アラビア文字と、ぎこちないローマ字と、両方で。
# speaker: eg_edmund
イドリース。……どこかで会ったかね
# speaker: eg_cairo_museum_gardener
三日、あんたの紙を持ち上げて、墓を掃いて、元に戻した
# speaker: narrator
エドマンドは、口を開けたまま、しばらく閉じなかった。
# speaker: eg_edmund
……原稿の順番が、一度も狂わなかったわけだ
# speaker: narrator
# photo: eg_album_c217 # photo_caption: 二つの名前に二重の丸
エドマンドは、題の下に二つの名前を書いた。{heroine_name}と、イドリース。二つの名前に、二重の丸がついた。
{
- quiz_score == 3:
    # speaker: eg_edmund
    三つとも、か。君は、見えないものを見つけるのが得意らしい
- quiz_score == 2:
    # speaker: eg_edmund
    二つ。わたしの三十年より、よほど確かだ
- else:
    # speaker: eg_edmund
    君たちにも、知らないことがあるらしい。……わたしと同じだ。少し安心した
}
# speaker: eg_edmund
では、送ってくる。ロンドンの編集者が、白紙を覚悟する前に
# speaker: narrator
# leave: enemy
# photo: eg_album_c218 # photo_caption: 墓に帽子を持ち上げて
エドマンドは原稿を小脇に抱え直し、マリエットの墓に、帽子を持ち上げる仕草だけして、門の方へ歩いていった。
# speaker: narrator
イドリースは墓の縁をひと掃きして、何も言わずに、館の中へ戻っていった。
# speaker: heroine
# emotion: smile
本ができたら、読んでみたいな。……わたし、あの顔で載るのかな
# speaker: heroine
# reaction: heroine,teasing,music
今度メジェドの前に来たら、一緒にやろうね。あの顔
-> observe ->
-> END

=== eg_cairo_special_b_egyptian_museum_claim ===
# background: eg_bg_cairo_egyptian_museum
# speaker: eg_edmund
最終章の要は、これだ。墓の扉には、王の眠りを妨げる者への、呪いの言葉が刻まれていた
# speaker: eg_edmund
開けたその日に、カーターたちは、それを読んだのだ。わたしの最終章は、その場面から始まる
->->

=== eg_cairo_special_b_egyptian_museum_press ===
# background: eg_bg_cairo_egyptian_museum
# speaker: eg_edmund
読んだからこそ、新聞が書いたのだ。王の墓で呪いが見つかった、とね。新聞は、飛ぶように売れた
# speaker: eg_edmund
卿が死んだのは1923年4月、ここカイロでだ。扉の言葉がなければ、話がつながらん
# speaker: heroine
# voice: eg_cairo_special_b_egyptian_museum_press_002
その新聞が書いたのは……いつ、だったんだろう
->->
