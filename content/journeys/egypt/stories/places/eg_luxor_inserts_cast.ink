INCLUDE modules.ink
-> DONE

// ルクソールの差し込み（2026-11-30、REWRITE_20261130 8章「突飛な人物」）。突飛な人物のうち、アメリカ人の場面をここに置く。
// （ボスのドンと、ダハシュールのイルマは、濃い人物を間引くユーザーの判断で外した。2026-11-30）
// 盗掘の泥棒と刑事の通し線（W7 の eg_cairo_inserts_caper.ink・eg_luxor_inserts_caper.ink）と、同じ場所・同じ時点にしない。
// デュークが出るのはこの場面だけ。後には普通の人の場面（カルナックのアブドゥ）が来る。
//
// ───── カルナックの入口の券の後「ふたつのカルナック」（アメリカ人）
// 時点：カルナックの入場料を払った後、入る前（# at: ticket luxor_karnak・# priority: -1）。初めての一度だけ（# repeat: を書かない）。
// 本筋（アブドゥ、eg_luxor_karnak.ink。ほかの書き手の持ち物）の前の寄り道。本筋の中身（スカラベ・オベリスク・隠し場所）には触れない。
// 人物：デューク（自称。本名デール・プルーイット。61、男。架空）。アメリカ、イリノイ州の南の村カルナック（人口430：2020年の国勢調査）の
//   大豆とトウモロコシの農家。父の形見のカウボーイの帽子と、この日のために磨いたブーツ。村の250周年の行進で旗を持って先頭を歩いた「正装」のまま来た。
//   役は崩さない（2026-11-30 のユーザーの言葉「役は演じきる。笑いは話から出す」）：本気で村とアメリカを背負って来た人。値札や「演じている」と言わせる笑いは外した。
//   大げさなのは、本人が本気で背負っている「村とアメリカ」の大きさで、国を笑うのではない。笑いは、この人のものさしと、名前の来歴の話から出す。
//   ものさし：今年（2026年）アメリカは250歳になった。だから年は「アメリカ何個ぶん」で数える。
//   欲しいもの：村から預かった横断幕（「カルナック、イリノイ州から、カルナックへ。こんにちは。人口430」）を、本物のカルナックの人に渡し、
//   写真を撮って村へ送ること。弱さ：何でもいちばん大きくしたがる。人の話より先に、自分の話を大きくする。
//   オマージュの目くばせ：西部劇の決めの立ち姿（ベルトに親指、日をにらむ）、あだ名「デューク」。作品の人物を本人としては出さない。
// 筋（反転の型は 13「物の来歴が分かって、意味がひっくり返る」＋ 6「探し物が別物だった」）：
//   カルナックの村の名は神殿から取った。ところが、神殿の今の呼び名「カルナック」は、近くの村エル＝カルナックの名から（昔の名はイペト・スウト）。
//   それを言うのは、彼女でも案内の紙でもなく、入口で冷たい飲み物を売るナグワ（普通の人。エル＝カルナックに住む）。
//   彼女の見せ場：横断幕を誰に渡すか迷うデュークの前で、彼女が自分からナグワに「カルナックって、どこですか」と聞く（問う側に立つ）。
//   デュークの本気の場面：帽子を取って、自分の村のことを、ものさしなしで話す（郵便局が1905年から、という事実だけ。寂しかった型にしない）。
//   結末：横断幕は、ナグワの飲み物の箱の日よけになる。村から村へ。デュークは日よけの横で、もう一度決めの立ち姿をする。
//   ボスの再登場は置かない（アクの強い人物を一つの場面に重ねない。2026-11-30 の点検）。
// 英語の3択（正誤なし。効果なし）：デュークの「Is this the biggest thing you ever saw, or what?」に。
// カイロ（イリノイ州）の言い方がケイロであることは、デュークの言い張りの小さな笑いとしてだけ使う。
// 事実と出典は scenes/catalog.json の eg_luxor_karnak_duke：イリノイ州カルナック（人口・リトル・エジプトの地方・神殿から名をとった・郵便局）、
//   イリノイ州カイロの発音、カルナックの名の由来（エル＝カルナック、「とりでのある村」の意。昔の名イペト・スウト）、
//   建てた期間（中王国から、プトレマイオス朝まで。およそ三十人の王）、アメリカの250周年（2026年）。
// 言い切らないこと：エル＝カルナックの今の人口・様子、ナグワの村が昔の村と同じ場所か（「うちのあたり」までにする）。
=== eg_luxor_karnak_duke ===
# scene: encounter
# title: ふたつのカルナック
# at: ticket luxor_karnak
# priority: -1
# person: eg_luxor_duke
# person: eg_luxor_nagwa
# background: eg_bg_luxor_karnak
# speaker: narrator
券を受け取って入口へ向かうと、門の手前で、人の流れが二つに割れていた。
# speaker: narrator
割れ目のまん中に、男が一人、立っている。
# speaker: narrator
つば広の白いカウボーイの帽子。まだ固そうな革のブーツ。両手の親指をベルトに引っかけ、塔門の上の日を、目を細めてにらんでいた。
# speaker: eg_luxor_duke
# unnamed
ハウディ！
# speaker: heroine
# reaction: heroine,surprised,sweat
……は、ハウディ
# speaker: eg_luxor_duke
# cutin: name
デュークだ。デューク・プルーイット。……本名はデールだが、村じゃ誰もそう呼ばん
# speaker: heroine
# reaction: heroine,surprised,question
すごい……格好ですね
# speaker: eg_luxor_duke
村の正装だ。七月の四日、二百五十周年の行進で、旗を持って先頭を歩いた。その格好のまま来た
# speaker: eg_luxor_duke
村を代表して来たんだ。普段着じゃ、向こうに失礼だろう。帽子は親父の。ブーツは、ゆうべ宿で磨いた
# speaker: heroine
# emotion: smile
……正装、なんですね
# speaker: narrator
デュークは脇に抱えていた筒を、勢いよく広げた。手縫いの横断幕だった。赤と青の布に、白い字が縫いつけてある。
# speaker: narrator
KARNAK, ILL. SAYS HOWDY TO KARNAK — POP. 430
# speaker: eg_luxor_duke
カルナックから来た。イリノイ州の、カルナック。人口四百三十。大豆とトウモロコシと、郵便局が一つ
# speaker: eg_luxor_duke
うちのあたりは、昔から「リトル・エジプト」と呼ばれててね。カイロもある。テーベもある。カルナックは、この神殿から名前をもらった
# speaker: heroine
# reaction: heroine,surprised,exclamation
アメリカに、カルナックって村があるんですか
# speaker: eg_luxor_duke
ある。だから、名前の親に、村からのあいさつを届けに来た。この幕を、本物のカルナックの人に渡して、写真を撮って送る。村の集会所に貼るんだ
# speaker: eg_luxor_duke
カイロにも寄ってきた。隣の郡にも、カイロって町があってな。うちのほうでは、ケイロと読む。向こうの人にそう言ったら、笑って握手された
# speaker: heroine
# emotion: teasing
……どっちが先か、聞きました？
# speaker: eg_luxor_duke
聞いた。向こうが先だった。……五千年くらい
# speaker: narrator
デュークは横断幕を肩にかけ、塔門を見上げた。
# speaker: eg_luxor_duke
今年、アメリカは二百五十歳になった。だから俺は、年を、アメリカで数える
# speaker: eg_luxor_duke
この神殿は、三十人くらいの王が、建て増しを続けたって聞いた。二千年近く。……アメリカが七つか八つ生まれて死ぬあいだ、ずっと工事中だ！
# speaker: eg_luxor_duke
うちの教会の駐車場なんか、三年もめただけで、町が二つに割れたってのに
# speaker: heroine
# reaction: heroine,smile,music
アメリカ七つぶんの、工事……
# speaker: eg_luxor_duke
Is this the biggest thing you ever saw, or what?
* [It's big. But you came a long way to say hello. # option: long_way # translation: 大きいです。でも、あいさつのために、ずいぶん遠くから来ましたね。]
    # speaker: eg_luxor_duke
    遠い？　ハッ。地図の上じゃ、指二本ぶんだ
    # speaker: heroine
    # emotion: smile
    指二本ぶんで、アメリカ七つぶん
* [Bigger than your village? # option: bigger_village # translation: あなたの村より、大きいですか？]
    # speaker: eg_luxor_duke
    うちの村より？　……面積なら、いい勝負かもしれん。人の数なら、こっちの勝ちだ。今、ここに並んでる人だけで、村が二つできる
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    勝ち負け、なんですね
* [Can I see the banner up close? # option: banner # translation: その幕、近くで見てもいいですか？]
    # speaker: eg_luxor_duke
    いいとも。この星の縫い目は、村の婆さんたちが、三晩でやった。こっちのPの字は、俺だ
    # speaker: heroine
    # emotion: teasing
    Pの字だけ、ちょっと曲がってます
    # speaker: eg_luxor_duke
    曲がってるところが、アメリカだ
-
# speaker: narrator
デュークは、横断幕を渡す相手を探して、入口のまわりを見回した。
# speaker: narrator
券を確かめている係の人に差し出しかけて、首を横に振られる。団体の先頭の旗を持った人に差し出しかけて、旗ごと人の波にさらわれていく。
# speaker: eg_luxor_duke
本物のカルナックの人は、どこにいるんだ。……みんな、旅の人じゃないか
# speaker: narrator
{heroine_name}は、入口の脇の日陰に目をやった。青い保冷の箱を前に、女の人が座って、冷たい水と炭酸の瓶を売っている。
# speaker: narrator
{heroine_name}は、自分からそちらへ歩いていった。
# speaker: heroine
あの、すみません。……カルナックって、どこですか
# speaker: eg_luxor_nagwa
# unnamed
ここよ
# speaker: eg_luxor_nagwa
# unnamed
ここも。それから、うちのあたりも。カルナックは、村の名前だもの
# speaker: heroine
# reaction: heroine,surprised,question
村の……？
# speaker: eg_luxor_nagwa
# cutin: name
ナグワ。水、一本どう？　……神殿のほうは、昔は別の名前で呼ばれてたの。イペト・スウト。いちばん選ばれた場所、って意味
# speaker: eg_luxor_nagwa
カルナックって名前は、そばの村のほう。とりでのある村、って意味だって、学校で習った。神殿は、あとから村の名前で呼ばれるようになったのよ
# speaker: narrator
後ろで、横断幕が、ばさりと音を立てた。デュークが、幕を持ったまま固まっていた。
# speaker: eg_luxor_duke
待て。……うちの村は、神殿の名前をもらった
# speaker: eg_luxor_duke
その神殿は、村の名前をもらってた
# speaker: eg_luxor_duke
つまり、うちの名前の親は……村か
# speaker: heroine
# emotion: smile
村から、村へ、ですね
# speaker: narrator
デュークは、ゆっくり帽子を取った。父の帽子のつばの、汗のしみを、親指でなぞった。
# speaker: narrator
帽子の下の髪は、日に焼けたところと、焼けていないところで、くっきり線がついていた。畑で、毎日、別の帽子をかぶっている人の線だった。
# speaker: eg_luxor_duke
……うちの村はな、郵便局が一九〇五年からある。いちばん古い建物は、たぶん、あれだ
# speaker: eg_luxor_duke
村の名前を言うと、たいてい聞き返される。エジプトの？　って。……そのたびに、いや、イリノイのだ、と言ってきた
# speaker: eg_luxor_duke
大豆の値段がいい年も、悪い年もある。……このへんの畑も、土の色がいいな。黒い
# speaker: eg_luxor_nagwa
川の土だもの
# speaker: eg_luxor_duke
うちも、川の土だ。二本の川が、ぶつかるところの
# speaker: narrator
それは、ものさしを使わない話し方だった。何個ぶん、とも、いちばん、とも言わなかった。
# speaker: narrator
デュークは、帽子を胸に当てたまま、横断幕をたたみ直して、ナグワの前に差し出した。
# speaker: eg_luxor_duke
カルナックの人に。……カルナックから
# speaker: eg_luxor_nagwa
こんなに大きいの、どこに飾るのよ
# speaker: narrator
ナグワは幕を受け取ると、広げて、長さを目で測った。それから、保冷の箱の上に立てた二本の棒に、端をくくりつけた。
# speaker: narrator
赤と青の幕が、箱の上に、ちょうどいい影を落とした。
# speaker: eg_luxor_nagwa
日よけ。ちょうどよかった。前の傘、先週、風に持っていかれたの
# speaker: eg_luxor_duke
ハッ！
# speaker: eg_luxor_duke
聞いたか。村から村へ、日よけとして！　これ以上の使い道があるか
# speaker: narrator
デュークは帽子をかぶり直し、日よけの横に立った。両手の親指をベルトに。目を細めて、塔門の上の日を。
# speaker: eg_luxor_duke
撮ってくれ。集会所の、いちばん目立つ壁に貼る
# speaker: narrator
{heroine_name}が携帯を構えた。画面の中で、決めの立ち姿の男と、日よけの下で瓶を並べ直すナグワと、その上に縫いつけられた POP. 430 の字が、一枚に収まった。
# speaker: heroine
# emotion: teasing
ナグワさんも、こっち向いてください
# speaker: eg_luxor_nagwa
水を一本買ったら、向いてあげる
# speaker: narrator
デュークは、帽子のつばを指で一度はじいて、門の方へ歩きだした。
# speaker: eg_luxor_duke
さて、名前の親の、そのまた親を、見に行くとするか。アメリカ七つぶんの工事現場を
# speaker: narrator
ナグワの保冷の箱の上で、KARNAK, ILL. の字が、風にふくらんでいた。
-> END
