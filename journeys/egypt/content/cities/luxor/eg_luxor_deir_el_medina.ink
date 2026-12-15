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
// 囲む所（# exhibit_focus:）：猫＝猫 0.33 0.3 0.27 0.63、刃物と蛇の頭 0.55 0.45 0.2 0.47、木 0.03 0.06 0.33 0.89／
//   畑＝刈る夫婦 0.1 0.28 0.24 0.19、麦 0.33 0.28 0.45 0.19、耕す夫と種をまく妻 0.4 0.46 0.27 0.17、まわりの水 0.02 0.03 0.96 0.94、上の段の小舟 0.53 0.1 0.15 0.15。
// 事実の元：クイズ・展示・手がかりの出典（luxor.data.json）。調べの資料は authoring/research/egypt-myth-20261213/sites/luxor.md の5節。

::: exhibit eg_exhibit_luxor_deir_cat
name: 大蛇を斬る猫
place: デイル・エル＝メディーナ（センネジェムの墓）
description: センネジェムの墓の、玄室の戸口に描かれた場面です。しま模様の猫が、前足で刃物を押さえ、まだらの大蛇の首を切っています。猫のうしろには、葉の茂った木が一本。
description: 死者の書の17章に「ヘリオポリスのペルセアの木のそばの、大いなる猫」が出てきます。大蛇は、毎晩、太陽の舟を呑もうとする混沌の蛇アペプです。
description: 壁の傷んだ所まで、本物と同じ大きさで写した模写です。
photo_note: メトロポリタン美術館が公開している写真です。1920〜21年に、チャールズ・K・ウィルキンソンが壁を写した模写です
image: eg_img_luxor_deir_cat
:::

::: exhibit eg_exhibit_luxor_deir_iaru
name: 葦の原の、夫婦の畑
place: デイル・エル＝メディーナ（センネジェムの墓）
description: センネジェムの墓の、玄室の東の壁。死んだ人が行く楽園「葦の原」で、センネジェムと妻イイネフェルティが働いています。夫が鎌で麦を刈り、妻がうしろで穂を拾う。その下の段では亜麻を抜き、まだらの牛で畑を耕し、妻が種をまきます。
description: 畑の下にはナツメヤシとドームヤシの林、いちばん下には花の列。畑のまわりを、水路の水がぐるりと囲んでいます。
description: いちばん上の段では、夫婦が神々を拝み、息子のラーホテプが小舟に乗り、もう一人の息子コンスが、父のミイラに口開けの儀式をしています。
photo_note: メトロポリタン美術館が公開している写真です。1922年に、チャールズ・K・ウィルキンソンが、本物の半分の大きさで写した模写です
image: eg_img_luxor_deir_iaru
:::

::: observation luxor_deir_el_medina
name: デイル・エル＝メディーナ
description: 西岸の丘のあいだの、王の墓を造った職人たちの村の跡。斜面には、小さなピラミッドを載せた職人たちの墓。サミーハの本には、しおりが何枚も挟まっている。
image_asset: eg_img_luxor_valley_of_kings
clues: eg_clue_luxor_deir_vase_song eg_clue_luxor_deir_nakhtsobek eg_clue_luxor_deir_sinuhe eg_clue_luxor_deir_paneb
:::

::: clue eg_clue_luxor_deir_vase_song
observation: luxor_deir_el_medina
kind: document
title: 大きな穴から出た、恋の歌の壺
description: 背の高い壺に、恋の歌がたくさん書かれていた。今は三十一のかけらで残り、三つはルクソールで買われたもの、二十八はこの村の「大きな穴」から掘り出されたもの。歌は女と男のかけあいで、恋人を「妹」「兄」と呼ぶ。男の歌の一つ。「妹の愛は、向こう岸にある。川が、ふたりのからだのあいだにある。増水の水は強く、浅瀬にはワニが待つ。わたしは水に入り、波を越える。ワニはネズミのように見え、流れは足もとの地面のよう。彼女の愛が、わたしを強くする」
:::

::: clue eg_clue_luxor_deir_nakhtsobek
observation: luxor_deir_el_medina
kind: document
title: 墓の書記ナクトソベクの、恋の歌の束
description: テーベで見つかった、ラムセス5世のころの書記の巻物（チェスター・ビーティ・パピルス1号）には、恋の歌の束がいくつも入っている。その一つの頭に「書き物の中に見つかった、甘い言葉の始まり。墓の書記ナクトソベクが作った」とある。「作った」と訳される言葉は、ふつうは、作った人でない書記が「写した」ときにも使う。本当にナクトソベクが作ったのかは、分からない。
:::

::: clue eg_clue_luxor_deir_sinuhe
observation: luxor_deir_el_medina
kind: document
title: 棺のそばの、物語の石
description: センネジェムの墓の玄室では、棺のそばに、大きな石の板が置かれていた。長さ106センチ。磨いた面に、昔の物語『シヌヘの物語』の初めが書いてある。木の書き板をまねた形で、墓に納める品として作られた。好きな物語だったのかもしれない。
:::

::: clue eg_clue_luxor_deir_paneb
observation: luxor_deir_el_medina
kind: document
title: 現場監督パネブへの訴え
description: 職人の村の現場監督パネブを訴えた文書（パピルス・ソルト124）。夫のある女たちと寝た、王の墓から品を盗んだ、職人を自分の墓の仕事に使った、と並べている。書いたのはアメンナクト。父が監督だったので自分が継ぐと思っていたのに、その座をパネブに取られた男だった。
:::

// ───── 観光案内（頭の札のない普通の knot。観光地の場面が最初に呼ぶ）。村の跡と、斜面の墓。
=== eg_luxor_deir_el_medina_guide ===
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
西岸の丘のあいだの、細長い谷間に、村の跡があった。
# speaker: narrator
腰ほどの高さの壁が、一本の細い道の両側に、ぎっしりと並んでいる。石の土台に、日干し煉瓦。屋根はもう、どこにもない。
# speaker: heroine
# emotion: surprised
家が、壁一枚でくっついてる。……ここが、王さまのお墓を掘った人たちの村？
# speaker: narrator
谷の西の斜面には、小さなピラミッドが、いくつも建っていた。
# speaker: narrator
二階建ての家ほどの高さ。とがった屋根の下に、戸口が一つずつ開いている。
# speaker: heroine
# reaction: heroine,surprised,question
お墓の上に、ピラミッドが載ってる。……ちっちゃい
# speaker: heroine
# emotion: teasing
王さまは、谷の奥に隠れて、ピラミッドをやめたのに。掘った人たちのほうが、自分のお墓にピラミッドを載せてる
* [「王さまが見たら、怒りそう」 # option: deir_guide_king_angry]
    # speaker: heroine
    # emotion: teasing
    見に来ないもん。王さまは、谷の向こう側
* [「小さいほうが、かわいい」 # option: deir_guide_small_cute]
    # speaker: heroine
    # emotion: smile
    分かる。手の届く大きさのピラミッド。……自分の家の、すぐ上の斜面にあるのも、いいね
* [斜面の名前を探す # option: deir_guide_find_names]
    # speaker: narrator
    斜面の墓の一つの戸口に、字の跡が残っていた。読めないが、同じ形の字の並びが、何度も出てくる。
    # speaker: heroine
    # emotion: serious
    王家の谷では、掘った人の名前は、どこにもなかったのに。……ここは、名前だらけだ
-
# speaker: narrator
斜面の下のほうから、男の人の声が聞こえてきた。
# speaker: eg_fathy
# unnamed
……で、ここから下りる。下りた先の戸口に、猫がいる。ナイフを持った猫だ。……と、ガイドが言ってた
# speaker: eg_samiha
# unnamed
「と、ガイドが言ってた」は、もういいの。今日は、見るの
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
小さなピラミッドの前の中庭に、年配の夫婦がいた。
# speaker: narrator
# term: eg_term_galabeya
日に焼けたガラベーヤの男の人が、地面の四角い穴をのぞきこんでいる。墓の入口の、縦穴だ。
# speaker: narrator
隣で、眼鏡の女の人が、厚い本を胸に抱えている。本の上から、しおりが何枚も飛び出していた。
# speaker: eg_samiha
# unnamed
あら。……ちょうどいい。あなたたち、答えを知ってそうな顔をしてる
# speaker: heroine
# reaction: heroine,surprised,question
答え、ですか？
# speaker: eg_fathy
# introduce: eg_fathy
……ファトヒーだ。川で、渡し舟をやってる。東岸から、こっちへ
# speaker: narrator
男の人は、日に焼けた手で、川のほうを指した。
# speaker: eg_samiha
# cutin: name
妻のサミーハです。この人、毎朝、観光のお客さんを、こっちの岸に渡してるの。何十年も
# speaker: eg_fathy
ガイドたちは、行きの舟で、客に問題を出す。「墓の戸口の猫は、誰でしょう」。……で、答えは、向こう岸に着いてから言う
# speaker: eg_fathy
おれは、向こう岸では降りない。客を降ろしたら、すぐ戻る。次の客が待ってる
# speaker: heroine
# emotion: surprised
じゃあ……問題だけ、ずっと聞いてて
# speaker: eg_fathy
答えは、一つも知らん
# speaker: eg_samiha
だから、今日は、答えを聞きに来たの。舟は、甥っ子に任せて。この人、こっちの墓に入るの、生まれて初めてなのよ
# speaker: eg_fathy
……渡すのが、仕事だからな
# speaker: narrator
サミーハは本を開いて、しおりの一枚をめくった。
# speaker: eg_samiha
この村の職人たちは、自分たちのことを、こう呼んだの。「真理の場で、呼びかけを聞く者」
# speaker: eg_samiha
「召使い」っていう意味の言葉。でも、字で書くと、「聞く」と「呼びかけ」。「聞く」の字は、耳の形
# speaker: heroine
# emotion: smile
呼ばれたら、聞いて、行く人
# speaker: eg_fathy
……岸で手を振られたら、舟を出す。おれも、耳の字だな
# speaker: eg_samiha
そういうこと、自分で言う？
# speaker: heroine
# emotion: teasing
わたしたちも、ご一緒していいですか。……答えは、分かる所だけ
# speaker: eg_fathy
頼む。おれは、問題なら、山ほど持ってる

// ───── センネジェムの墓。戸口の猫。
# speaker: narrator
狭い下り口を下りると、小さな部屋が続き、その奥に、もう一段、下り口があった。その下に、小さな戸口が開いている。
# speaker: narrator
戸口の奥は、細長い部屋だった。丸い天井まで、壁という壁が、黄色い地に、隙間なく描かれている。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……わあ。全部、色が残ってる
# speaker: eg_samiha
センネジェムさんの墓。王さまの墓を掘った職人の一人。この部屋は、長いほうでも五メートルくらいしかないの
# speaker: eg_fathy
狭い。……おれの舟と、同じくらいだ
# speaker: narrator
戸口の脇の壁に、それはいた。
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_cat # exhibit_focus: 0.33 0.3 0.27 0.63
しま模様の猫が、背筋を伸ばして座っている。前足で、刃物を押さえていた。
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_cat # exhibit_focus: 0.55 0.45 0.2 0.47
刃の下で、まだらの大蛇の首が、切り落とされかけている。
# speaker: eg_fathy
……ほんとに、いた
# speaker: eg_fathy
もっと大きいのかと思ってた。ライオンくらいの。……ふつうの猫だ。うちの舟の、屋根で寝てるやつと同じ顔だ
# speaker: eg_samiha
問題、出すんでしょ
# speaker: eg_fathy
……ああ。毎朝、聞いてた問題だ

::: quiz eg_luxor_deir_el_medina_great_cat
difficulty: easy
question: センネジェムの墓の戸口に描かれた、刃物で大蛇の首を切る猫。ファトヒーが、渡し舟の上で毎朝聞いていた問題です。「この猫は、誰でしょう？」
answer: 墓の持ち主の一家が飼っていた、ネズミ捕りの猫
answer: 猫の姿になった、太陽神ラー
answer: 墓を守るために、職人が戸口に描いた番の猫
correct: 2
hint: 切られている大蛇は、毎晩、太陽の舟を襲う蛇です。
right: 猫は、太陽神ラーです。死者の書の17章で、死者は「わたしはヘリオポリスのペルセアの木のそばの、大いなる猫」と唱えます。章に付いた古い注は「その大いなる猫とは誰か。ラーその人である」と答え、ラーが猫と呼ばれるのは、「猫」と、自分の造ったものの「似姿」とが、同じ音の言葉だからだ、と言葉遊びで説明しています。切られている大蛇は、毎晩、太陽の舟を呑もうとする混沌の蛇アペプ。戸口の反対側には地平線の二頭のライオンが描かれ、この猫の場面は、夜に勝って朝が来ることを表しています。
wrong: 猫は、太陽神ラーです。死者の書の17章に付いた古い注に「その大いなる猫とは誰か。ラーその人である」とあります。切られている大蛇は、毎晩、太陽の舟を襲う混沌の蛇アペプ。この戸口の絵は、夜に勝って朝が来ることを表しています。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_fathy
    ラー。……太陽の神さまが、猫になって、蛇の首を切るのか
- else:
    # speaker: eg_samiha
    太陽の神さま、ラーですって。猫になって、蛇の首を切るの
}
# speaker: eg_fathy
……毎朝、川の上で、ずっと考えてた。飼い猫か、番の猫か。神さまとは、思わなかった
# speaker: heroine
# emotion: teasing
「猫」と「似姿」が同じ音だから、ラーは猫なんだって。……昔の神官さん、だじゃれで説明してる
# speaker: eg_samiha
だじゃれは、偉い人がやると、神学になるのよ
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_cat # exhibit_focus: 0.03 0.06 0.33 0.89
猫のうしろには、細い葉の茂った木が一本、描かれていた。夜の戦いのあいだ、猫はこの木のそばにいた、と文には書かれている。
# speaker: eg_fathy
……やっと、向こう岸の答えを一つ、聞いた

// ───── 東の壁。葦の原の麦。
# speaker: narrator
部屋の奥の、短い壁の前で、サミーハが立ち止まった。
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_iaru # exhibit_focus: 0.1 0.28 0.24 0.19
白い服の男の人が、鎌で麦を刈っている。そのうしろで、白い服の女の人が、こぼれた穂を拾っていた。
# speaker: eg_samiha
センネジェムさんと、奥さんのイイネフェルティさん。ここは、あの世の楽園。「葦の原」
# speaker: heroine
# reaction: heroine,surprised,question
楽園で……畑仕事？
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_iaru # exhibit_focus: 0.4 0.46 0.27 0.17
下の段では、夫がまだらの牛で畑を耕し、妻がそのうしろで、籠から種をまいていた。
# speaker: eg_fathy
あの世に行っても、まだ、耕すのか
# speaker: eg_samiha
二人で、ね
# speaker: eg_fathy
……問題がある。これも、舟の上で聞いた

::: quiz eg_luxor_deir_el_medina_iaru_wheat
difficulty: medium
question: センネジェムの墓の東の壁。楽園「葦の原」で、夫婦が麦を刈っています。死者の書には、葦の原の麦の高さも書かれています。どのくらいでしょう？
answer: 足首ほど。刈らなくても、穂がひとりでに手に落ちてくる
answer: 七キュビト。人の背丈の倍ほどもある
answer: この世の麦と同じ。あの世の畑は、この世を写しただけ
correct: 2
hint: 楽園は、この世よりも、すべてが豊かな所でした。
right: 死者の書によると、葦の原の麦は高さ七キュビト（3メートル半ほど）、穂だけで二キュビト。刈り取る死者たちも、七キュビトや九キュビトの大きさだと書かれています（149章）。この壁でも、刈る夫婦の頭の高さまで、麦がぎっしり描かれています。葦の原は、ナイルの国と同じように畑と水路のある所で、ただ、畑は広く、麦は高く、実りは多い。夫婦は、祭りの日のような、白いひだの服で働いています。働かなくていい所ではなく、働けば、いくらでも実る所でした。
wrong: 答えは七キュビト（3メートル半ほど）。死者の書には、葦の原の麦は高さ七キュビト、穂だけで二キュビトで、刈る死者たちも七キュビトや九キュビトの大きさだ、と書かれています（149章）。この世と同じ畑仕事でも、実りはこの世よりずっと多い楽園でした。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_fathy
    七キュビト。……おれの舟の、帆柱くらいか
- else:
    # speaker: eg_fathy
    七キュビト？　……おれの舟の、帆柱くらいあるぞ
}
# speaker: eg_samiha
刈る人も、九キュビトなんですって。大きな人たちが、大きな麦を刈るの
# speaker: heroine
# emotion: smile
二人とも、すごくいい服で働いてる。……お祭りの日みたい
# speaker: eg_samiha
あの世でも働く。でも、働いたぶん、ちゃんと実る。……わたしは、そっちのほうが好き
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_iaru # exhibit_focus: 0.02 0.03 0.96 0.94
ファトヒーは、畑ではなく、そのまわりを見ていた。畑の四方を、水の帯が囲んでいる。
# speaker: eg_fathy
……まわりが、全部、水だ
# speaker: eg_samiha
葦の原は、水に囲まれた島なの。死んだ人は、舟で渡って行く
# speaker: eg_fathy
舟がなきゃ、行けないのか。あの世の楽園は
# speaker: narrator
# exhibit: eg_exhibit_luxor_deir_iaru # exhibit_focus: 0.53 0.1 0.15 0.15
いちばん上の段では、小さな舟に、男の人が一人乗っていた。息子の一人が、両親のほうを振り返っている。
# speaker: eg_fathy
……これも、聞いた。あの世の舟の問題。答えは、知らん

::: quiz eg_luxor_deir_el_medina_ferry_names
difficulty: medium
question: 楽園「葦の原」へは、水を舟で渡って行きます。ファトヒーが舟の上で聞いた、もう一つの問題。「あの世の舟に乗るには、何をしなければならないでしょう？」
answer: 舟の部品の一つひとつに、その名前を言い当てる
answer: 舟頭に、金の指輪を一つ渡す
answer: 生きているあいだに渡った川の数を、正しく数える
correct: 1
hint: 舟のほうが、乗る人に問いかけます。
right: 死者の書の99章「あの世で舟を渡る章」では、舟の部品の一つひとつが「わたしの名前を言え」と求め、死者は一つずつ答えます。もやい杭、舵の羽根、綱、帆柱、帆、櫂……。帆の名は「ヌト（天の女神）」、櫂の名は「年長の者の指」。舟の下の流れや、着いた岸の土の名前まで尋ねられます。全部言えれば、葦の原に上がって、七キュビトの麦を食べられる、と章の終わりに書かれています。
wrong: 答えは、舟の部品に、名前を言い当てること。死者の書の99章では、舟の部品の一つひとつが「わたしの名前を言え」と求めます。帆の名は「ヌト（天の女神）」、櫂の名は「年長の者の指」。全部言えれば、葦の原に上がれる、と書かれています。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_fathy
    部品に、名前を……。言わなきゃ、乗せてもらえないのか
- else:
    # speaker: eg_fathy
    指輪じゃないのか。……部品に、名前を言うのか
}
# speaker: eg_samiha
帆は「天の女神」。櫂は「年長の者の指」。あなた、自分の舟の櫂、何て呼んでる？
# speaker: eg_fathy
……櫂だ
# speaker: heroine
# emotion: teasing
それだと、あの世の舟には乗せてもらえないですね
# speaker: eg_fathy
いい。あの世では、おれが漕ぐ
# speaker: narrator
サミーハが、少しだけ笑った。それから、本の頁のあいだから、古い紙を一枚取り出した。
# speaker: narrator
何度も折って開いたらしく、折り目が白く擦り切れている。

// ───── 中庭へ。詩と推理。
# speaker: narrator
縦穴を上ると、中庭の日差しが、まぶしかった。サミーハは、小さなピラミッドの陰の石に腰を下ろし、紙を広げた。
# speaker: narrator
不ぞろいな字が、紙いっぱいに並んでいる。ところどころ、書いては消した跡がある。
# speaker: eg_samiha
これね、この人が、若いときにくれた詩なの。わたしが、毎朝この人の舟で、西岸の学校に通ってたころ
# speaker: eg_fathy
……今、出すのか、それを
# speaker: eg_samiha
今日は、答えを聞きに来た日でしょ。……読むわね
# speaker: narrator
サミーハは、眼鏡を押し上げて、ゆっくり読んだ。
# speaker: eg_samiha
「きみの愛は、向こう岸にある。川が、ふたりのあいだを流れる。水は強く、浅瀬にはワニがいる」
# speaker: eg_samiha
「それでも、おれは水に入る。ワニは、ネズミに見える。流れは、地面に変わる。きみの愛が、おれを強くする」
# speaker: eg_samiha
「渡し賃は、いらない」
# speaker: heroine
# emotion: shy
……すてき
# speaker: eg_samiha
でしょう。この人ね、五十年、これは自分で作ったって言うの
-> eg_luxor_special_b_deir_el_medina_claim ->
# speaker: eg_samiha
どう思う？　あなたたち
# speaker: heroine
# emotion: serious
ワニと、ネズミ。……向こう岸。どこかで、読んだ気がする
# speaker: narrator
{heroine_name}は、サミーハに断って、しおりだらけの本を開いた。
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_luxor_special_b_deir_el_medina_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_luxor_deir_el_medina
    # speaker: eg_fathy
    それは、昔のこの村の人の話だろう。おれの詩の話じゃない
    # speaker: heroine
    # emotion: worried
    村の人の話じゃなくて……詩と、同じ言葉が書いてあるもの
    -> stop
}
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
{heroine_name}は、紙の詩と、壺の恋の歌とを、声に出して比べた。
# speaker: narrator
壺の歌では、恋人どうしが、たがいを「妹」「兄」と呼ぶ。
# speaker: heroine
「妹の愛は、向こう岸にある。川が、ふたりのからだのあいだにある。増水の水は強く、浅瀬にはワニが待つ」
# speaker: heroine
「わたしは水に入り、波を越える。ワニはネズミのように見え、流れは足もとの地面のよう。彼女の愛が、わたしを強くする」
# speaker: narrator
読んでいるあいだ、サミーハの唇が、同じ言葉をなぞって動いていた。
# speaker: heroine
この村の、大きな穴から出た壺の、恋の歌。三千年くらい前の
# speaker: eg_fathy
# reaction: enemy,surprised
……三千年
# speaker: narrator
ファトヒーは、しばらく黙っていた。それから、帽子を取って、頭をかいた。
# speaker: eg_fathy
……ガイドが、読んでたんだ。行きの舟で、外国の客に、英語で。ある年の夏じゅう、毎朝
# speaker: eg_fathy
英語は、半分しか分からん。ワニと、ネズミと、川だけ分かった。……残りは、おれが埋めた。三晩かかった
# speaker: heroine
# emotion: surprised
三晩
# speaker: eg_fathy
字を書くのが、遅いんだ
# speaker: narrator
サミーハは、紙を膝の上で、ていねいに折りなおした。
# speaker: eg_samiha
知ってたわよ。最初の日から
# speaker: eg_fathy
# reaction: enemy,surprised
……なに？
# speaker: eg_samiha
わたし、英語の先生よ。あのガイドさんの声、毎朝、同じ舟の上で聞いてたもの。ワニとネズミの歌
# speaker: eg_fathy
……じゃあ、なんで、黙ってた
# speaker: eg_samiha
壺の歌に、渡し賃の話は出てこないの
# speaker: narrator
サミーハは、折った紙の、いちばん下の一行を、指で押さえた。
# speaker: eg_samiha
「渡し賃は、いらない」。……この一行だけは、あなたの。三千年前の村の人も、書かなかった言葉
# speaker: eg_samiha
それから五十年、あなた、わたしから一度も、渡し賃を取らなかったでしょ
# speaker: eg_fathy
……取れるか
# speaker: heroine
# emotion: shy
# reaction: heroine,shy,sweat
……わたし、今、すごく、聞いちゃいけないものを聞いてる気がする
# speaker: eg_samiha
いいのよ。今日は、答えを聞く日だから
# speaker: eg_fathy
……それで、その壺は、どこから出た。この村の、どこだ
# speaker: eg_samiha
村の外れの、大きな穴。……最後に行きましょう。その前に、もう一つ、見たいお墓があるの

// ───── インヘルカウの墓。竪琴弾きの歌。
# speaker: narrator
斜面を少し上った所に、もう一つ、墓の口が開いていた。
# speaker: eg_samiha
インヘルカウさん。ラムセス3世と4世のころの、職人の組の長。……ここの壁に、歌が書いてあるの
# speaker: narrator
中に下りると、壁の一面に、竪琴を抱えた男の人が描かれていた。
# speaker: narrator
その前に、墓の主の夫婦が並んで座っている。竪琴弾きの前に、字の列が続いていた。
# speaker: eg_fathy
……歌か
# speaker: eg_samiha
問題。これは、わたしが出すわ。先生だったもの

::: quiz eg_luxor_deir_el_medina_harper_song
difficulty: medium
question: インヘルカウの墓の壁で、竪琴弾きが、墓の主の夫婦の前で歌っています。壁に書かれたその歌は、二人に何と言っているでしょう？
answer: 「この世のことは忘れて、あの世の裁きに備えよ」
answer: 「休みの日を過ごせ。心から愛する人と、生きているうちに」
answer: 「家の宝を数えて、子どもたちに分けよ」
correct: 2
hint: 墓の壁に書かれていますが、あの世の話ではありません。
right: 歌は「だから、その日をつかめ。休みの日を過ごせ。疲れることなく、やめることなく、生きよ、あなたと、あなたの本当の恋人と。地上にいるあいだ、心を悩ませるな」と歌います（J・L・フォスターの英訳から）。紀元前1160年ごろ、ラムセス3世と4世の時代に、職人の組の長だったインヘルカウの墓に書かれました。墓の壁から、生きているうちに楽しめ、と呼びかける。「竪琴弾きの歌」と呼ばれる歌の仲間で、宴の席で歌われたと考えられています。
wrong: 答えは「休みの日を過ごせ、愛する人と」。インヘルカウの墓の竪琴弾きの歌は「その日をつかめ。休みの日を過ごせ。生きよ、あなたと、あなたの本当の恋人と。地上にいるあいだ、心を悩ませるな」と歌います（J・L・フォスターの英訳から）。墓の壁から、生きているうちに楽しめ、と呼びかける歌です。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_samiha
    はい、正解。……休みの日を過ごせ。本当の恋人と
- else:
    # speaker: eg_samiha
    休みの日を過ごせ、ですって。本当の恋人と
}
# speaker: eg_fathy
墓の中で、言うことか、それを
# speaker: eg_samiha
墓の中だから、言うんでしょ。……生きてるうちに、って
# speaker: heroine
# emotion: smile
お墓の人に歌ってるようで、見に来た人に歌ってるみたい
# speaker: eg_fathy
……休み、か
# speaker: narrator
ファトヒーは、竪琴弾きの前で、長いこと黙って立っていた。舟の上でも、こんなふうに川を見ているのだろう、と思った。

// ───── 大きな穴。水の出なかった井戸、恋の歌、渡し守の神ネムティ。
# speaker: narrator
村の外れに、大きな穴があった。乾いた斜面が、深く、すり鉢のように落ちこんでいる。
# speaker: eg_samiha
これが、大きな穴。……もとは、井戸だったの
# speaker: eg_samiha
この村には、水がなかったの。水は、水の運び屋が届けてた。でも、届かない日もあったみたい
# speaker: eg_samiha
それで、ラムセス3世の時代に、村の人たちが井戸を掘ったんですって
# speaker: eg_samiha
五十二メートルまで掘って……水は、出なかった
# speaker: eg_fathy
……五十二メートル
# speaker: eg_samiha
それで、ごみ捨て場になった。字を書いた石のかけらや、割れた壺を、みんなここに捨てたの
# speaker: eg_samiha
あとで掘り返したら、五千ほどのかけらが出てきた。手紙も、勘定書きも、物語も
# speaker: heroine
# emotion: surprised
それで……恋の歌の壺も
# speaker: eg_samiha
そう。二十八のかけらが、ここから
# speaker: narrator
ファトヒーは、穴のふちにしゃがんで、底をのぞきこんだ。
# speaker: eg_fathy
水は出なかったのか
# speaker: eg_samiha
出なかった
# speaker: eg_fathy
……水の代わりに、ワニの歌が出たのか
# speaker: heroine
# emotion: teasing
ワニも、きっとびっくりしてます。三千年、井戸の底で
{
- quiz_score >= 4:
    # speaker: eg_fathy
    四つとも、あんたたちが答えた。……向こう岸の答えを、全部、持ってたんだな
- quiz_score >= 2:
    # speaker: eg_fathy
    答えを、いくつも聞けた。……向こう岸の話は、思ってたより、ずっとおもしろかった
- else:
    # speaker: eg_fathy
    あんたたちも、知らない答えがあった。……向こう岸の人間も、全部は知らんのだな。安心した
}
# speaker: eg_samiha
もう一つ、教えてあげる。墓の書記の、ナクトソベクっていう人の恋の歌の束があってね
# speaker: eg_samiha
それが入ってた巻物には、神さまたちの裁判の話も書いてあるの
# speaker: eg_samiha
その中に、渡し守の神さまが出てくるのよ。ネムティっていう
# speaker: eg_fathy
……渡し守の？
# speaker: eg_samiha
神さまたちが、川の中の島で会議をするの。ネムティは「イシス女神に似た女は、一人も渡すな」って言われてた
# speaker: eg_samiha
そこへ、イシスが、おばあさんに化けて来る
# speaker: eg_samiha
食べ物を出しても断られたから、今度は、金の指輪を出した。ネムティは、それを受け取って、渡した
# speaker: eg_fathy
……渡したのか
# speaker: eg_samiha
罰として、足の指を切られたの
# speaker: eg_fathy
# reaction: enemy,surprised
渡し守が、渡して、罰か！
# speaker: heroine
# emotion: teasing
ネムティは、ハヤブサの姿の神さまなんだって。足の指がないと、舟に止まっていられない
# speaker: eg_fathy
……ひどい話だ。渡すのが、仕事だろう
# speaker: eg_samiha
あなたは、指輪も、渡し賃も、取らなかったものね
# speaker: eg_fathy
……取れるか
# speaker: narrator
ファトヒーは立ち上がって、膝の砂を払った。それから、紙の詩を折りたたんで持っているサミーハに、手を差し出した。
# speaker: eg_fathy
帰るぞ。……向こう岸へは、おれが渡す
# speaker: eg_samiha
今日は、甥っ子の舟でしょ
# speaker: eg_fathy
甥っ子に、言う。今日の客は、おれが乗せる
# speaker: narrator
サミーハは、その手を取って立ち上がった。それから、こちらを振り返った。
# speaker: eg_samiha
ありがとう。三千年前の答えまで、聞かせてくれて。……あなたたちも、休みの日を過ごしてね。本当の恋人と
# speaker: narrator
二人は、村の一本道を、ゆっくり川のほうへ歩いていった。
# speaker: narrator
途中で一度、ファトヒーが何か言い、サミーハが、本で彼の肩を叩いた。

// ───── 二人の選択。
# speaker: narrator
穴のふちに、二人だけが残った。谷間に、風の音がする。
# speaker: heroine
# emotion: teasing
ねえ。……もし、わたしに詩をくれるとしたら
# speaker: heroine
自分で作る？　それとも、三千年前の、いちばんいいのを写す？
* [「自分で作る。下手でも」 # option: deir_write_own]
    # rel: spark +1
    # speaker: heroine
    # emotion: shy
    下手でも、ね。……三晩かかっても、待つから
* [「いちばんいいのを探して、写す」 # option: deir_copy_best]
    # rel: affection +1
    # speaker: heroine
    # emotion: smile
    探すのも、選ぶのも、ちゃんと、その人の仕事だもんね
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
    ……ファトヒーさんに、聞かせてあげたい。五十年、言い張らなくてすんだのに
-
# speaker: narrator
{heroine_name}は、穴の底を、もう一度のぞきこんだ。それから、川のある東のほうを見た。丘にさえぎられて、ここから水は見えない。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……渡し賃は、いらない、か
    # speaker: heroine
    # emotion: teasing
    今日の帰りの舟。わたし、払わないで乗ってみようかな。……誰かさんが、代わりに払ってくれるなら
- else:
    # speaker: heroine
    # emotion: smile
    帰りの舟、ファトヒーさんのだといいね。……今度は、答えを持って乗れる
}
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_luxor_special_b_deir_el_medina_claim ===
# background: eg_bg_luxor_deir_el_medina
# speaker: eg_fathy
あの詩は、おれが作った。舟の上で、向こう岸のこいつを見ながら、一行ずつ考えた
# speaker: eg_fathy
誰の歌でもない。おれの歌だ
->->

=== eg_luxor_special_b_deir_el_medina_press ===
# background: eg_bg_luxor_deir_el_medina
# speaker: eg_fathy
朝の川は、霧が出る。向こう岸が、見えたり、見えなかったりする。そこに、こいつが立ってた
# speaker: eg_fathy
ワニも、いた。……いや、いた気がする。とにかく、おれが、川の上で考えたんだ
# speaker: eg_samiha
ワニなんか、一度も見たことないくせに
# speaker: heroine
川の上で……誰かの声も、聞こえてませんでした？
->->
