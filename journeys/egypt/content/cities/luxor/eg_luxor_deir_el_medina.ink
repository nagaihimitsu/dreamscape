INCLUDE modules.ink
-> DONE

// デイル・エル＝メディーナの場所のファイル（2026-12-14 に一から書き直した。前の版「一礼で終わる劇」の筋・人物・声・写真には合わせていない）。
// 推理クイズB（矛盾追及）。題「向こう岸の歌」。地図に出るのは王家の谷の本筋の後（頭の # when:）。
// 主題は「向こう岸」。
//   ファトヒー：東岸と西岸を結ぶ渡し舟の舟頭。毎朝、観光の客を西岸へ渡す。ガイドは行きの舟で問題を出し、答えは向こう岸に着いてから言う。
//     ファトヒーは向こう岸で降りないので、問題だけ知っていて、答えを一度も聞いたことがない。墓に入るのは、今日が初めて。
//   サミーハ：ファトヒーの妻。英語の先生だった。若いころ、毎朝その舟で西岸の学校へ通った。夫の詩を、ずっと取ってある。
//   詩：若いファトヒーが、サミーハに「おれが作った」と言って渡した詩。本当は、舟の上でガイドが客に英語で読んでいた古い恋の歌。
//     英語は半分しか分からず、残りは自分で埋めた。一行だけ、古い歌にない言葉がある（「渡し賃は、いらない」）。
//     元の歌は、この村の「大きな穴」から出た、恋の歌の壺のかけら（カイロ・オストラコン25218＋デイル・エル＝メディーナ1266）。
//   主張は「あの詩は、おれが作った」。正しい資料は壺の恋の歌だけ。ナクトソベクの束（「作った」か「写した」か分からない）は迷わせる資料。
// 流れ：案内（村の跡、墓の上の小さなピラミッド、王家の谷との違い）→ センネジェムの墓（猫・葦の原の麦・あの世の舟）→
//   中庭で詩と推理 → インヘルカウの墓（竪琴弾きの歌）→ 大きな穴（水の出なかった井戸、恋の歌のかけら、渡し守の神ネムティ）→ 二人の選択。
// クイズ：1 戸口の大いなる猫／2 葦の原の麦の高さ／3 あの世の舟に名前を言う／4 竪琴弾きの歌。
// 展示は2つ（メトロポリタン美術館の模写。ウィルキンソン、1920〜22年）。大蛇を斬る猫／葦の原の夫婦の畑。
//   2026-12-16 に、恋の歌の壺のかけら（ダレシーの1901年の目録の図版。CG 25218 の、取っ手の残ったかけら）を足した。推理の後の読み比べに出す。
// 囲む所（# exhibit_focus:）：猫＝猫 0.33 0.3 0.27 0.63、刃物と蛇の頭 0.55 0.45 0.2 0.47、木 0.03 0.06 0.33 0.89／
//   畑＝刈る夫婦 0.1 0.28 0.24 0.19、麦 0.33 0.28 0.45 0.19、耕す夫と種をまく妻 0.4 0.46 0.27 0.17、まわりの水 0.02 0.03 0.96 0.94、上の段の小舟 0.53 0.1 0.15 0.15。
// 事実の元：クイズ・展示・手がかりの出典（luxor.data.json）。調べの資料は authoring/research/egypt-myth-20261213/sites/luxor.md の5節。

::: exhibit eg_exhibit_luxor_deir_cat
name: 大蛇を斬る猫
place: デイル・エル＝メディーナ（センネジェムの墓）
description: センネジェムの墓の、棺を納めた部屋（玄室）の戸口に描かれた絵です。しま模様の猫が、前足で刃物を押さえて、まだらの大蛇の首を切っています。猫のうしろには、葉の茂った木が一本立っています。
description: 死者の書の17章に、「ヘリオポリスのペルセアの木のそばにいる、大いなる猫」が出てきます。大蛇は、毎晩、太陽の舟を呑みこもうとする混沌の蛇アペプです。
description: 壁の傷んだ所まで、本物と同じ大きさで写した模写です。
photo_note: メトロポリタン美術館が公開している写真です。1920〜21年に、チャールズ・K・ウィルキンソンが壁を写した模写です
image: eg_img_luxor_deir_cat
:::

::: exhibit eg_exhibit_luxor_deir_iaru
name: 葦の原の、夫婦の畑
place: デイル・エル＝メディーナ（センネジェムの墓）
description: センネジェムの墓の、玄室の東の壁の絵です。死んだ人が行く楽園「葦の原」で、センネジェムと妻のイイネフェルティが働いています。夫が鎌で麦を刈り、妻がそのうしろで穂を拾っています。その下の段では、亜麻を抜き、まだらの牛で畑を耕し、妻が種をまいています。
description: 畑の下にはナツメヤシとドームヤシの林があり、いちばん下には花が並んでいます。畑のまわりは、水路の水がぐるりと囲んでいます。
description: いちばん上の段では、夫婦が神々を拝んでいます。その横で、息子のラーホテプが小舟に乗り、もう一人の息子のコンスが、父のミイラに「口開けの儀式」をしています。
photo_note: メトロポリタン美術館が公開している写真です。1922年に、チャールズ・K・ウィルキンソンが、本物の半分の大きさで写した模写です
image: eg_img_luxor_deir_iaru
:::

::: exhibit eg_exhibit_luxor_deir_love_song_jar
name: 恋の歌の壺のかけら
place: カイロのエジプト博物館
description: 素焼きの壺の、取っ手の残ったかけらです。表に、神官文字（ヒエログリフをくずして速く書く字）で、歌が何行も書かれています。
description: この壺には、二度、字が書かれました。行と行のあいだに、初めに書いて消しきれなかった字が、うっすら残っています。その上から書かれたのが、恋の歌です。男の人が、川のほとりで、恋人の「妹」に思いを打ち明けます。
description: 壺は割れて、三十一のかけらが残っています。二十八はデイル・エル＝メディーナの「大きな穴」から掘り出され、三つはルクソールで買い取られました。これは、その三つのうちの一つです。
photo_note: 1901年に出た、カイロのエジプト博物館の目録の図版です
image: eg_img_luxor_deir_love_song_jar
:::

::: observation luxor_deir_el_medina
name: デイル・エル＝メディーナ
description: 西岸の丘のあいだにある、王の墓を造った職人たちの村の跡。斜面には、上に小さなピラミッドを載せた職人たちの墓が並ぶ。サミーハの本には、しおりが何枚も挟まっている。
image_asset: eg_img_luxor_valley_of_kings
clues: eg_clue_luxor_deir_vase_song eg_clue_luxor_deir_nakhtsobek eg_clue_luxor_deir_sinuhe eg_clue_luxor_deir_paneb
:::

::: clue eg_clue_luxor_deir_vase_song
observation: luxor_deir_el_medina
kind: document
title: 「大きな穴」から出た、恋の歌の壺
description: 背の高い壺に、恋の歌がたくさん書かれていた。壺は割れて、今は三十一のかけらが残っている。そのうち三つはルクソールで買い取られたもの、二十八はこの村の「大きな穴」から掘り出されたもの。歌は女と男のかけあいで、恋人どうしが、たがいを「妹」「兄」と呼ぶ。男の歌の一つは、こう歌う。「妹の愛は、向こう岸にある。ふたりのからだのあいだには、川がある。増水した水は強く、浅瀬ではワニが待っている。わたしは水に入り、波を越えていく。ワニはネズミのように見え、流れは足もとの地面のよう。彼女の愛が、わたしを強くする」
:::

::: clue eg_clue_luxor_deir_nakhtsobek
observation: luxor_deir_el_medina
kind: document
title: 墓の書記ナクトソベクの、恋の歌の束
description: テーベで見つかった、ラムセス5世のころの書記の巻物（チェスター・ビーティ・パピルス1号）には、恋の歌の束がいくつも入っている。その一つの初めに、「書き物の中に見つかった、甘い言葉の始まり。墓の書記ナクトソベクが作った」とある。ただ、「作った」と訳されるこの言葉は、自分で作っていない書記が、ただ「写した」ときにもよく使われる。本当にナクトソベクが作ったのかは、分からない。
:::

::: clue eg_clue_luxor_deir_sinuhe
observation: luxor_deir_el_medina
kind: document
title: 棺のそばの、物語の石
description: センネジェムの墓の玄室では、棺のそばに、長さ106センチの大きな石の板が置かれていた。磨いた面に、昔の物語『シヌヘの物語』の初めの部分が書いてある。木の書き板をまねた形で、墓に納めるために作られたものだ。センネジェムの好きな物語だったのかもしれない。
:::

::: clue eg_clue_luxor_deir_paneb
observation: luxor_deir_el_medina
kind: document
title: 現場監督パネブへの訴え
description: 職人の村の現場監督パネブを訴えた文書（パピルス・ソルト124）。パネブのしたこととして、夫のいる女たちと寝た、王の墓から品物を盗んだ、職人たちを自分の墓の工事に使った、などを並べている。書いたのはアメンナクト。父が監督だったので自分が跡を継ぐと思っていたのに、その座をパネブに取られた男だった。
:::

// ───── 観光案内（頭の札のない普通の knot。観光地の場面が最初に呼ぶ）。村の跡と、斜面の墓。
=== eg_luxor_deir_el_medina_guide ===
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
# term: eg_term_west_bank
西岸の丘のあいだの細長い谷間に、村の跡があった。
# speaker: narrator
一本の細い道の両側に、腰ほどの高さの壁がぎっしり並んでいる。
# speaker: narrator
# term: eg_term_mudbrick
石の土台に日干し煉瓦を積んだ、家の壁の跡だ。屋根は、もうどこにも残っていない。
# speaker: heroine
# emotion: surprised
隣の家と、壁一枚でくっついてる。……ここが、王さまのお墓を掘った人たちの村？
# speaker: narrator
# term: eg_term_tomb_pyramid
谷の西の斜面には、小さなピラミッドがいくつも建っていた。
# speaker: narrator
どれも二階建ての家くらいの高さで、とがった屋根の下に、戸口が一つずつ開いている。
# speaker: heroine
# reaction: heroine,surprised,question
お墓の上に、ピラミッドが載ってる。……ずいぶん、ちっちゃいね
# speaker: heroine
# emotion: teasing
王さまたちは、谷の奥にお墓を隠して、ピラミッドをやめたのに。お墓を掘った職人さんたちは、自分のお墓にピラミッドを載せてる
* [「王さまが見たら、怒りそう」 # option: deir_guide_king_angry]
    # speaker: heroine
    # emotion: teasing
    見に来ないもん。王さまのお墓は、谷の向こう側だから
* [「小さいほうが、かわいい」 # option: deir_guide_small_cute]
    # speaker: heroine
    # emotion: smile
    分かる。手が届きそうな大きさだもんね。……自分の家のすぐ上の斜面にあるのも、いいな
* [斜面の墓に、名前が書いてないか探す # option: deir_guide_find_names]
    # speaker: narrator
    斜面の墓の一つの戸口に、字の跡が残っていた。読めないけれど、同じ形の字の並びが何度も出てくる。名前だろうか。
    # speaker: heroine
    # emotion: serious
    王家の谷では、お墓を掘った人の名前は、どこにも書いてなかったのに。……ここは、名前だらけだね
-
# speaker: narrator
斜面の下のほうから、男の人の声が聞こえてきた。
# speaker: eg_fathy
# unnamed
# term: eg_term_cat
……で、ここから下りるんだ。下りた先の戸口に、猫がいる。ナイフを持った猫だ。……と、ガイドが言ってた
# speaker: eg_samiha
# unnamed
「……と、ガイドが言ってた」は、もういいの。今日は、自分の目で見るのよ
->->

// ───── 推理クイズB・矛盾追及（資料と正解は、データファイルの scenes/catalog.json の、この場面の reasoning）。knot の名前＝場面のID。
=== eg_luxor_special_b_deir_el_medina ===
# scene
# title: 向こう岸の歌
# when: done eg_luxor_main_valley_of_kings_battle
# person: eg_fathy
# person: eg_samiha
-> eg_luxor_deir_el_medina_guide ->
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
# term: eg_term_tomb_pyramid
小さなピラミッドの前の中庭に、年配の夫婦がいた。
# speaker: narrator
# term: eg_term_galabeya
# local_word: eg_cairo_word_galabeya
ガラベーヤを着た、日に焼けた男の人が、地面の四角い穴をのぞきこんでいる。墓の入口の縦穴だ。
# speaker: narrator
その隣で、眼鏡をかけた女の人が、厚い本を胸に抱えていた。本の上から、しおりが何枚も飛び出している。
# speaker: eg_samiha
# unnamed
あら、ちょうどよかった。あなたたち、答えを知ってそうな顔をしてるわね
# speaker: heroine
# reaction: heroine,surprised,question
答えって……何の答えですか？
# speaker: eg_fathy
# introduce: eg_fathy
# term: eg_term_ferry
# term: eg_term_west_bank
……ファトヒーだ。川で渡し舟をやってる。東岸から、こっちの岸へ客を渡すんだ
# speaker: narrator
男の人は、日に焼けた手で、川のほうを指した。
# speaker: eg_samiha
# cutin: name
妻のサミーハです。この人、もう何十年も、毎朝、観光のお客さんをこっちの岸に渡してるの
# speaker: eg_fathy
# term: eg_term_cat
ガイドたちは、行きの舟の上で、客に問題を出す。「墓の戸口の猫は、誰でしょう」とかな
# speaker: eg_fathy
答えは、向こう岸に着いてから言うんだ
# speaker: eg_fathy
おれは、向こう岸では舟を降りない。客を降ろしたら、すぐに戻る。次の客が待ってるからな
# speaker: heroine
# emotion: surprised
じゃあ……問題だけ、ずっと聞いてきたんですか？
# speaker: eg_fathy
答えは、一つも知らん
# speaker: eg_samiha
だから今日は、舟を甥っ子に任せて、答えを聞きに来たの。この人、こっちの岸のお墓に入るのは、生まれて初めてなのよ
# speaker: eg_fathy
……おれの仕事は、客を渡すことだからな
# speaker: narrator
サミーハは本を開いて、しおりを挟んだ頁をめくった。
# speaker: eg_samiha
この村の職人たちは、自分たちのことを「真理の場で、呼びかけを聞く者」って呼んだの
# speaker: eg_samiha
# local_word: eg_luxor_word_sedjem
「召使い」っていう意味の言葉よ。でも、字で書くと「聞く」と「呼びかけ」になるの。「聞く」の字は、耳の形をしてるのよ
# speaker: heroine
# emotion: smile
呼ばれたら、ちゃんと聞いて、すぐ行く人ってことだね
# speaker: eg_fathy
……岸で手を振られたら、おれは舟を出す。おれも、耳の字の仲間だな
# speaker: eg_samiha
そういうこと、自分で言う？
# speaker: heroine
# emotion: teasing
わたしたちも、ご一緒していいですか？　……答えられるのは、分かる所だけですけど
# speaker: eg_fathy
頼む。問題なら、おれが山ほど持ってる

// ───── センネジェムの墓。戸口の猫。
# speaker: narrator
狭い下り口を下りると、小さな部屋が続いていた。その奥にもう一つ下り口があり、下りた先に、小さな戸口が開いている。
# speaker: narrator
戸口の奥は、細長い部屋だった。壁にも丸い天井にも、黄色い地の上に、隙間なく絵が描かれている。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……わあ。全部、色が残ってる
# speaker: eg_samiha
# term: eg_term_sennedjem
ここが、センネジェムさんのお墓。王さまのお墓を掘った職人の一人よ。この部屋は、長いほうでも五メートルくらいしかないの
# speaker: eg_fathy
狭いな。……おれの舟と同じくらいだ
# speaker: narrator
戸口の脇の壁に、あの猫がいた。
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_cat # exhibit_focus: 0.33 0.3 0.27 0.63
しま模様の猫が背筋を伸ばして座り、前足で刃物を押さえている。
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_cat # exhibit_focus: 0.55 0.45 0.2 0.47
刃の下で、まだらの大蛇の首が、切り落とされかけている。
# speaker: eg_fathy
……ほんとに、いたな
# speaker: eg_fathy
ライオンくらいの、もっと大きいのかと思ってた。……ふつうの猫だな。うちの舟の屋根で寝てるやつと、同じ顔だ
# speaker: eg_samiha
ほら、問題を出すんでしょ
# speaker: eg_fathy
……ああ。毎朝、舟の上で聞いてた問題だ

::: quiz eg_luxor_deir_el_medina_great_cat
difficulty: easy
question: センネジェムの墓の戸口に、刃物で大蛇の首を切る猫が描かれています。ファトヒーが渡し舟の上で毎朝聞いていた問題です。「この猫は、誰でしょう？」
answer: 墓の持ち主の一家が飼っていた、ネズミ捕りの猫
answer: 猫の姿になった、太陽神ラー
answer: 墓を守るために、職人が戸口に描いた番の猫
correct: 2
hint: 切られている大蛇は、毎晩、太陽の舟を襲う蛇です。
right: 猫は、太陽神ラーです。死者の書の17章で、死者は「わたしは、ヘリオポリスのペルセアの木のそばにいる、大いなる猫だ」と唱えます。この章に付いた古い注は、「その大いなる猫とは誰か。ラーその人である」と答えています。注はさらに、ラーが猫と呼ばれるのは、「猫」という言葉と、ラーの造ったものの「似姿」という言葉が同じ音だからだ、と言葉遊びで説明しています。切られている大蛇は、毎晩、太陽の舟を呑みこもうとする混沌の蛇アペプ。戸口の反対側には、地平線を表す二頭のライオンが描かれています。この猫の場面は、夜に勝って朝が来ることを表しています。
wrong: 答えは、太陽神ラーです。死者の書の17章に付いた古い注に、「その大いなる猫とは誰か。ラーその人である」とあります。切られている大蛇は、毎晩、太陽の舟を襲う混沌の蛇アペプです。この戸口の絵は、夜に勝って朝が来ることを表しています。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_fathy
    # term: eg_term_ra
    ラーか。……太陽の神さまが猫になって、蛇の首を切るのか
- else:
    # speaker: eg_samiha
    # term: eg_term_ra
    答えは、太陽の神さまのラーですって。ラーが猫になって、蛇の首を切るのね
}
# speaker: eg_fathy
……毎朝、川の上でずっと考えてた。飼い猫か、番の猫か。まさか神さまだとは思わなかった
# speaker: heroine
# emotion: teasing
古い注によると、「猫」と「似姿」が同じ音だから、ラーは猫なんだって。……昔の神官さん、だじゃれで説明してるね
# speaker: eg_samiha
だじゃれは、偉い人がやると、神学になるのよ
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_cat # exhibit_focus: 0.03 0.06 0.33 0.89
猫のうしろには、細い葉の茂った木が一本描かれていた。
# speaker: narrator
# term: eg_term_book_of_dead
死者の書には、夜の戦いのあいだ、猫はこの木のそばにいた、と書かれている。
# speaker: eg_fathy
……やっと、向こう岸の答えを一つ聞けた

// ───── 東の壁。葦の原の麦。
# speaker: narrator
サミーハが、部屋の奥の短い壁の前で立ち止まった。
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_iaru # exhibit_focus: 0.1 0.28 0.24 0.19
白い服の男の人が、鎌で麦を刈っている。そのうしろで、白い服の女の人が、こぼれた穂を拾っていた。
# speaker: eg_samiha
# term: eg_term_field_of_reeds
センネジェムさんと、奥さんのイイネフェルティさんよ。ここは「葦の原」っていう、あの世の楽園なの
# speaker: heroine
# reaction: heroine,surprised,question
楽園なのに……畑仕事をしてるんですか？
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_iaru # exhibit_focus: 0.4 0.46 0.27 0.17
下の段では、夫がまだらの牛で畑を耕し、妻がそのうしろで、籠から種をまいていた。
# speaker: eg_fathy
あの世に行っても、まだ畑を耕すのか
# speaker: eg_samiha
そう。二人一緒にね
# speaker: eg_fathy
……ここにも問題がある。これも、舟の上で聞いたんだ

::: quiz eg_luxor_deir_el_medina_iaru_wheat
difficulty: medium
question: センネジェムの墓の東の壁では、楽園「葦の原」で夫婦が麦を刈っています。死者の書には、葦の原の麦の高さも書かれています。どのくらいの高さでしょう？
answer: 足首ほど。刈らなくても、穂がひとりでに手に落ちてくる
answer: 七キュビト。人の背丈の倍ほどもある
answer: この世の麦と同じ。あの世の畑は、この世の畑をそのまま写したもの
correct: 2
hint: 楽園は、この世よりも、すべてが豊かな所でした。
right: 死者の書によると、葦の原の麦は高さ七キュビト（3メートル半ほど）で、穂だけで二キュビトもあります。刈り取る死者たちの背も、七キュビトや九キュビトあると書かれています（149章）。この壁でも、刈る夫婦の頭の高さまで、麦がぎっしり描かれています。葦の原は、エジプトと同じように畑と水路のある所ですが、畑は広く、麦は高く、実りはずっと多いのです。夫婦は、祭りの日に着るような白いひだの服で働いています。働かなくていい所ではなく、働けば、いくらでも実る所でした。
wrong: 答えは七キュビト（3メートル半ほど）です。死者の書には、葦の原の麦は高さ七キュビトで、穂だけで二キュビト、刈る死者たちの背も七キュビトや九キュビトある、と書かれています（149章）。畑仕事はこの世と同じでも、実りはこの世よりずっと多い楽園でした。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_fathy
    # term: eg_term_cubit
    七キュビトか。……おれの舟の帆柱くらいだな
- else:
    # speaker: eg_fathy
    # term: eg_term_cubit
    七キュビト？　……おれの舟の帆柱くらいあるぞ
}
# speaker: eg_samiha
刈る人の背も、九キュビトもあるんですって。大きな人たちが、大きな麦を刈るのね
# speaker: heroine
# emotion: smile
二人とも、すごくいい服を着て働いてる。……お祭りの日みたい
# speaker: eg_samiha
あの世でも働くのね。でも、働いたぶん、ちゃんと実る。……わたしは、そういう楽園のほうが好き
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_iaru # exhibit_focus: 0.02 0.03 0.96 0.94
ファトヒーは、畑ではなく、畑のまわりを見ていた。畑の四方を、帯のような水が囲んでいる。
# speaker: eg_fathy
……まわりが、全部水だな
# speaker: eg_samiha
葦の原は、水に囲まれた島なの。死んだ人は、そこへ舟で渡っていくのよ
# speaker: eg_fathy
あの世の楽園には、舟がなきゃ行けないのか
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_iaru # exhibit_focus: 0.53 0.1 0.15 0.15
いちばん上の段では、息子の一人が小さな舟に乗って、両親のほうを振り返っていた。
# speaker: eg_fathy
……これも、舟の上で聞いたぞ。あの世の舟の問題だ。答えは知らん

::: quiz eg_luxor_deir_el_medina_ferry_names
difficulty: medium
question: 楽園「葦の原」へは、舟で水を渡って行きます。ファトヒーが舟の上で聞いた、もう一つの問題です。「あの世の舟に乗るには、何をしなければならないでしょう？」
answer: 舟の部品の一つひとつに、その名前を言い当てる
answer: 船頭に、金の指輪を一つ渡す
answer: 生きているあいだに渡った川の数を、正しく数える
correct: 1
hint: 舟のほうが、乗る人に問いかけます。
right: 死者の書の99章「あの世で舟を渡る章」では、舟の部品の一つひとつが「わたしの名前を言え」と求め、死者は一つずつ答えます。もやい杭、舵の羽根、綱、帆柱、帆、櫂……。帆の名は「ヌト（天の女神）」、櫂の名は「年長の者の指」です。舟の下の流れや、着いた岸の土の名前まで聞かれます。全部言えれば、葦の原に上がって、七キュビトの麦を食べられる、と章の終わりに書かれています。
wrong: 答えは、舟の部品の一つひとつに、名前を言い当てることです。死者の書の99章では、舟の部品が一つずつ「わたしの名前を言え」と求めます。帆の名は「ヌト（天の女神）」、櫂の名は「年長の者の指」。全部言えれば、葦の原に上がれる、と書かれています。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_fathy
    舟の部品に、名前を言うのか……。言えなきゃ、乗せてもらえないのか
- else:
    # speaker: eg_fathy
    指輪じゃないのか。……舟の部品に、名前を言うのか
}
# speaker: eg_samiha
帆の名前は「天の女神」、櫂は「年長の者の指」ですって。あなた、自分の舟の櫂を何て呼んでる？
# speaker: eg_fathy
……櫂だ
# speaker: heroine
# emotion: teasing
それだと、あの世の舟には乗せてもらえないですね
# speaker: eg_fathy
かまわん。あの世でも、おれが自分で漕ぐ
# speaker: narrator
サミーハが、少しだけ笑った。それから、本の頁のあいだから、古い紙を一枚取り出した。
# speaker: narrator
何度も折ったり開いたりしたらしく、折り目が白く擦り切れている。

// ───── 中庭へ。詩と推理。
# speaker: narrator
縦穴を上ると、中庭の日差しがまぶしかった。サミーハは、小さなピラミッドの陰の石に腰を下ろして、紙を広げた。
# speaker: narrator
不ぞろいな字が、紙いっぱいに並んでいる。ところどころ、書いては消した跡がある。
# speaker: eg_samiha
これね、この人が若いころ、わたしにくれた詩なの。わたしが毎朝、この人の舟に乗って、西岸の学校に通ってたころにね
# speaker: eg_fathy
……それを、今出すのか
# speaker: eg_samiha
今日は、答えを聞きに来た日でしょ。……読むわね
# speaker: narrator
サミーハは、眼鏡を押し上げて、ゆっくり読んだ。
# speaker: eg_samiha
# term: eg_term_crocodile
「きみの愛は、向こう岸にある。川が、ふたりのあいだを流れる。水は強く、浅瀬にはワニがいる」
# speaker: eg_samiha
「それでも、おれは水に入る。ワニは、ネズミに見える。流れは、地面に変わる。きみの愛が、おれを強くする」
# speaker: eg_samiha
「渡し賃は、いらない」
# speaker: heroine
# emotion: shy
……すてき
# speaker: eg_samiha
でしょう。この人ね、五十年ずっと、これは自分で作ったって言い張ってるの
-> eg_luxor_special_b_deir_el_medina_claim ->
# speaker: eg_samiha
あなたたちは、どう思う？
# speaker: heroine
# emotion: serious
ワニとネズミと、向こう岸……。似た言葉を、どこかで読んだ気がする
# speaker: narrator
{heroine_name}は、サミーハに断ってから、しおりだらけの本を開いた。
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_luxor_special_b_deir_el_medina_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_luxor_deir_el_medina
    # speaker: eg_fathy
    それは、昔この村にいた人の話だろう。おれの詩とは関係ない
    # speaker: heroine
    # emotion: worried
    村の人の話じゃなくて……詩と同じ言葉が書いてあるものを、探さないと
    -> stop
}
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
# term: eg_term_love_song
# exhibit: eg_exhibit_luxor_deir_love_song_jar
{heroine_name}は、サミーハの紙の詩と、壺の恋の歌を、声に出して読み比べた。
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_love_song_jar
壺の歌では、恋人どうしが、たがいを「妹」「兄」と呼んでいる。
# speaker: heroine
# term: eg_term_inundation
# exhibit: eg_exhibit_luxor_deir_love_song_jar
「妹の愛は、向こう岸にある。ふたりのからだのあいだには、川がある。増水した水は強く、浅瀬ではワニが待っている」
# speaker: heroine
# exhibit: eg_exhibit_luxor_deir_love_song_jar
「わたしは水に入り、波を越えていく。ワニはネズミのように見え、流れは足もとの地面のよう。彼女の愛が、わたしを強くする」
# speaker: narrator
{heroine_name}が読んでいるあいだ、サミーハの唇も、同じ言葉をなぞるように動いていた。
# speaker: heroine
# exhibit: eg_exhibit_luxor_deir_love_song_jar
三千年くらい前の、恋の歌です。この村の「大きな穴」から出た壺に書かれていたんです
# speaker: eg_fathy
# reaction: enemy,surprised
……三千年
# speaker: narrator
ファトヒーは、しばらく黙っていた。それから、帽子を取って、頭をかいた。
# speaker: eg_fathy
……ガイドが読んでたんだ。行きの舟の上で、外国の客に英語で。ある年の夏のあいだ、毎朝な
# speaker: eg_fathy
英語は半分しか分からん。分かったのは、ワニとネズミと川だけだ。……残りは、おれが考えて埋めた。三晩かかった
# speaker: heroine
# emotion: surprised
三晩も？
# speaker: eg_fathy
字を書くのが遅いんだ
# speaker: narrator
サミーハは、膝の上で紙をていねいに折りなおした。
# speaker: eg_samiha
知ってたわよ。この詩をもらった最初の日から
# speaker: eg_fathy
# reaction: enemy,surprised
……なに？
# speaker: eg_samiha
わたし、英語の先生よ。ワニとネズミの歌なら、あのガイドさんが読むのを、毎朝同じ舟の上で聞いてたもの
# speaker: eg_fathy
……じゃあ、なんで黙ってたんだ
# speaker: eg_samiha
壺の歌には、渡し賃の話は出てこないからよ
# speaker: narrator
サミーハは、折った紙のいちばん下の一行を、指で押さえた。
# speaker: eg_samiha
「渡し賃は、いらない」。……この一行だけは、あなたが作ったのよ。三千年前の村の人も書かなかった言葉
# speaker: eg_samiha
それから五十年、あなたは、わたしから一度も渡し賃を取らなかったでしょ
# speaker: eg_fathy
……取れるか
# speaker: heroine
# emotion: shy
# reaction: heroine,shy,sweat
……わたし今、聞いちゃいけない話を聞いてる気がする
# speaker: eg_samiha
いいのよ。今日は、答えを聞く日だから
# speaker: eg_fathy
……それで、その壺はどこから出たんだ。この村のどこだ
# speaker: eg_samiha
村の外れの「大きな穴」よ。最後にそこへ行きましょう。その前に、もう一つ見たいお墓があるの

// ───── インヘルカウの墓。竪琴弾きの歌。
# speaker: narrator
斜面を少し上った所に、もう一つ、墓の入口が開いていた。
# speaker: eg_samiha
# term: eg_term_inherkhau
# term: eg_term_ramesses3
インヘルカウさんのお墓よ。ラムセス3世と4世のころの、職人の組の長。……ここの壁に、歌が書いてあるの
# speaker: narrator
# term: eg_term_harper_song
中に下りると、壁の一面に、竪琴を抱えた男の人が描かれていた。
# speaker: narrator
その前には、墓の主の夫婦が並んで座っている。竪琴弾きの前には、字の列が何行も続いていた。
# speaker: eg_fathy
……歌か
# speaker: eg_samiha
この問題は、わたしが出すわ。先生だったんだもの

::: quiz eg_luxor_deir_el_medina_harper_song
difficulty: medium
question: インヘルカウの墓の壁で、竪琴弾きが、墓の主の夫婦の前で歌っています。壁に書かれたその歌は、二人に何と言っているでしょう？
answer: 「この世のことは忘れて、あの世の裁きに備えよ」
answer: 「休みの日を過ごせ。心から愛する人と、生きているうちに」
answer: 「家の宝を数えて、子どもたちに分けよ」
correct: 2
hint: 墓の壁に書かれていますが、あの世の話ではありません。
right: 歌は「だから、その日をつかめ。休みの日を過ごせ。疲れることなく、やめることなく、生きよ、あなたと、あなたの本当の恋人と。地上にいるあいだ、心を悩ませるな」と歌います（J・L・フォスターの英訳から）。紀元前1160年ごろ、ラムセス3世と4世の時代に、職人の組の長だったインヘルカウの墓に書かれました。墓の壁から、生きているうちに楽しめ、と呼びかけているのです。「竪琴弾きの歌」と呼ばれる歌の仲間で、宴の席で歌われたと考えられています。
wrong: 答えは「休みの日を過ごせ。心から愛する人と、生きているうちに」です。インヘルカウの墓の竪琴弾きの歌は「その日をつかめ。休みの日を過ごせ。生きよ、あなたと、あなたの本当の恋人と。地上にいるあいだ、心を悩ませるな」と歌います（J・L・フォスターの英訳から）。墓の壁から、生きているうちに楽しめ、と呼びかける歌です。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_samiha
    はい、正解。「休みの日を過ごせ、本当の恋人と」ですって
- else:
    # speaker: eg_samiha
    「休みの日を過ごせ、本当の恋人と」ですって
}
# speaker: eg_fathy
それを、墓の中で言うのか
# speaker: eg_samiha
墓の中だから言うんでしょ。……生きてるうちに楽しめ、って
# speaker: heroine
# emotion: smile
お墓の主に歌ってるようで、本当は、見に来た人に歌ってるみたいだね
# speaker: eg_fathy
……休み、か
# speaker: narrator
ファトヒーは、竪琴弾きの絵の前で、長いこと黙って立っていた。
# speaker: narrator
舟の上でも、きっとこんなふうに川を見ているのだろう、と思った。

// ───── 大きな穴。水の出なかった井戸、恋の歌、渡し守の神ネムティ。
# speaker: narrator
村の外れに、大きな穴があった。乾いた地面が、すり鉢のように深く落ちこんでいる。
# speaker: eg_samiha
これが「大きな穴」。……もとは、井戸だったの
# speaker: eg_samiha
この村には、水がなかったの。水は運び屋さんが届けてたんだけど、届かない日もあったみたい
# speaker: eg_samiha
それで、ラムセス3世の時代に、村の人たちが井戸を掘ったんですって
# speaker: eg_samiha
五十二メートルまで掘ったのに……水は出なかった
# speaker: eg_fathy
……五十二メートルも
# speaker: eg_samiha
それで、ここはごみ捨て場になったの。字を書いた石のかけらや割れた壺を、みんなここに捨てたのよ
# speaker: eg_samiha
後の時代に掘り返したら、字の書かれたかけらが五千ほど出てきたの。手紙も、勘定書きも、物語もあったわ
# speaker: heroine
# emotion: surprised
それで……恋の歌の壺も、ここから？
# speaker: eg_samiha
そう。壺のかけらのうち二十八が、ここから出たの
# speaker: narrator
ファトヒーは、穴のふちにしゃがんで、底をのぞきこんだ。
# speaker: eg_fathy
水は出なかったのか
# speaker: eg_samiha
出なかったのよ
# speaker: eg_fathy
……水の代わりに、ワニの歌が出たのか
# speaker: heroine
# emotion: teasing
井戸の底で三千年も眠ってたなんて、ワニもきっとびっくりしてますね
{
- quiz_score >= 4:
    # speaker: eg_fathy
    四つとも、あんたたちが答えた。……向こう岸の答えを、全部知ってたんだな
- quiz_score >= 2:
    # speaker: eg_fathy
    答えを、いくつも聞けた。……向こう岸の話は、思ってたよりずっとおもしろかった
- else:
    # speaker: eg_fathy
    あんたたちにも、知らない答えがあったな。……向こう岸の人間も、全部は知らんのか。安心した
}
# speaker: eg_samiha
もう一つ、教えてあげる。ナクトソベクっていう墓の書記の、恋の歌の束があってね
# speaker: eg_samiha
それが入ってた巻物には、神さまたちの裁判の話も書いてあるの
# speaker: eg_samiha
# term: eg_term_nemty
その話に、ネムティっていう渡し守の神さまが出てくるのよ
# speaker: eg_fathy
……渡し守の？
# speaker: eg_samiha
# term: eg_term_isis
神さまたちが、川の中の島で会議をすることになったの。ネムティは「イシス女神に似た女は、一人も渡すな」って言いつけられてた
# speaker: eg_samiha
そこへ、イシスがおばあさんに化けてやって来るの
# speaker: eg_samiha
食べ物をあげると言っても断られたから、今度は金の指輪を差し出した。ネムティは指輪を受け取って、イシスを島へ渡したの
# speaker: eg_fathy
……渡したのか
# speaker: eg_samiha
それで、罰として足の指を切られたの
# speaker: eg_fathy
# reaction: enemy,surprised
渡し守が、客を渡して罰を受けたのか！
# speaker: heroine
# emotion: teasing
# term: eg_term_falcon
ネムティは、ハヤブサの姿の神さまなんだって。足の指がないと、舟の上に止まっていられないよね
# speaker: eg_fathy
……ひどい話だ。渡し守の仕事は、渡すことだろう
# speaker: eg_samiha
あなたは、指輪も渡し賃も、取らなかったものね
# speaker: eg_fathy
……取れるか
# speaker: narrator
ファトヒーは立ち上がって、膝の砂を払った。それから、詩の紙を折りたたんで持っているサミーハに、手を差し出した。
# speaker: eg_fathy
帰るぞ。……向こう岸へは、おれが渡してやる
# speaker: eg_samiha
今日は、甥っ子に舟を任せたんでしょ
# speaker: eg_fathy
甥っ子には、おれから言っとく。今日のこの客だけは、おれが乗せる
# speaker: narrator
サミーハは、その手を取って立ち上がった。それから、こちらを振り返った。
# speaker: eg_samiha
三千年前の答えまで聞かせてくれて、ありがとう。……あなたたちも、休みの日を過ごしてね。本当の恋人と
# speaker: narrator
二人は、村の一本道を、ゆっくり川のほうへ歩いていった。
# speaker: narrator
途中で一度、ファトヒーが何か言って、サミーハが本で彼の肩を叩いた。

// ───── 二人の選択。
# speaker: narrator
穴のふちには、二人だけが残った。谷間を吹く風の音がする。
# speaker: heroine
# emotion: teasing
ねえ。……もし、わたしに詩をくれるとしたら
# speaker: heroine
自分で作る？　それとも、三千年前の歌から、いちばんいいのを探して写す？
* [「下手でも、自分で作る」 # option: deir_write_own]
    # rel: spark +1
    # speaker: heroine
    # emotion: shy
    下手でもいいよ。……三晩かかっても、待ってるから
* [「いちばんいい歌を探して、写す」 # option: deir_copy_best]
    # rel: affection +1
    # speaker: heroine
    # emotion: smile
    探すのも選ぶのも、ちゃんと、贈る人の仕事だもんね
    # speaker: heroine
    # emotion: teasing
    ……一行だけ、自分の言葉を足すのを、忘れないでね
* [「どこで見つけたかも、書いて渡す」 # option: deir_cite_source]
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,surprised,question
    出典つき？
    # speaker: heroine
    # emotion: happy
    ……それ、ファトヒーさんに聞かせてあげたいな。そうしてたら、五十年も言い張らなくてすんだのに
-
# speaker: narrator
{heroine_name}は、もう一度穴の底をのぞきこんでから、川のある東のほうを見た。丘にさえぎられて、ここから川は見えない。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……渡し賃は、いらない、か
    # speaker: heroine
    # emotion: teasing
    今日の帰りの舟、わたしは渡し賃を払わないで乗ってみようかな。……誰かさんが、代わりに払ってくれるなら
- else:
    # speaker: heroine
    # emotion: smile
    帰りの舟、ファトヒーさんの舟だといいね。……今度は、舟の上で、問題の答えまで教えてあげられるもん
}
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_luxor_special_b_deir_el_medina_claim ===
# background: eg_bg_luxor_deir_el_medina
# speaker: eg_fathy
あの詩は、おれが作った。舟の上で、向こう岸に立ってるこいつを見ながら、一行ずつ考えたんだ
# speaker: eg_fathy
誰の歌でもない。おれの歌だ
->->

=== eg_luxor_special_b_deir_el_medina_press ===
# background: eg_bg_luxor_deir_el_medina
# speaker: eg_fathy
朝の川には、霧が出る。向こう岸が見えたり、見えなかったりするんだ。そこに、こいつが立ってた
# speaker: eg_fathy
# term: eg_term_crocodile
ワニもいた。……いや、いた気がする。とにかく、おれが川の上で考えたんだ
# speaker: eg_samiha
ワニなんか、一度も見たことないくせに
# speaker: heroine
川の上で……ほかの誰かの声も、聞こえてませんでした？
->->
