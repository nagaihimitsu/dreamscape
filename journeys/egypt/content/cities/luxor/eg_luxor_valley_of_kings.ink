INCLUDE modules.ink
-> DONE

// 王家の谷の場所のファイル（2026-12-14 に一から書き直した。前の版「言った言葉、書いた言葉」の筋・声・写真には合わせていない）。
// 2026-12-16 の見直し（テンポ。journeys/egypt/authoring/drafts/TEMPO_20261216.md の6章）：入る墓を、観光案内の券売所で選ぶ形にした。
//   ラムセス6世の墓（KV9）だけ・セティ1世の墓（KV17）だけ・両方。片方だけを選んだら、もう片方には入らない（ユーザー判断「それきり」）。
//   場面のクイズは、どの道でも全部を順に1回ずつ聞く決まり（content:build の A16）なので、墓ごとに場面を分けた：
//   本筋 eg_luxor_main_valley_of_kings_battle（題・券売所・外の話）の観察（-> observe ->）の「進む」で、選んだ墓の場面
//   eg_luxor_valley_kv9・eg_luxor_valley_kv17 が流れ（# at: observe。両方なら KV9 が先）、終わると観察に戻り、「進む」で本筋の外の話へ続く。
//   クイズは、KV9 が2問（旅人の落書き・天井のヌト）、KV17 が2問（門の書の世界の人々・天の牝牛の書の赤いビール）、外が1問（職人の出勤簿）。
//   片方だけなら3問、両方なら5問。KV17 の井戸と鉄砲水は、クイズをやめて会話に移した。
// 本筋の題「黙って、見とれた」。
// 墓の番ハサン：毎日、谷の墓の湿り気の数字を記録簿に写す。人の息で壁が濡れるのを知っていて、墓の口の前と中では口をきかず、記録簿に書いて話す。
// ラシード：墓を掘った手（名の残らない職人）を見に来た収集家。終わりに、ナビーラの工房の舟を直していた若い弟子の名を、四十年聞きもしなかったと言う（サイードの前触れ。名は出さない）。
// 主題は「名前と、黙ること」。
//   KV9：古代の旅人の落書き（いちばん多いのは名前。「ヒエログリフが読めない！」。医者ダドゥキオスの「松明を持って、黙って見とれた」）。門の書の門と蛇には名前がある。峰の女神メレトセゲル（沈黙を愛する女）。玄室の天井の二人のヌト。奥の柱は彫りかけ。
//   KV17：見つけたベルツォーニは字が読めず、門の書の世界の人々を捕虜の行列と思った。入口の太陽の円盤に、後の旅行者が彫った名前。井戸（縦穴）と鉄砲水。ハトホルの首飾りの場面（後に読める人が壁から切り取った）。天の牝牛の書の赤いビール。奥のトンネルの、半分だけ彫った最後の一段と、壁に残った工事の指示。
//   外：職人の出勤簿（サソリ）。KV9 を掘った職人の小屋が、ツタンカーメンの墓の入口を三千年隠していた。
// 主題と手がかり（ダドゥキオスの落書き）は、どちらの墓でも届く：KV9 では壁の落書きの前で。KV17 だけの道では、入口の円盤に彫られた旅行者の名前の前で、
//   ハサンが記録簿にはさんだ図版の写しを見せ、「いちばん好きな落書き」として書く。手がかりは本筋の頭の # on_done: で渡す。
// 噛み合いの選択は、どの道でも1回（eg_luxor_valley_palm）：彼女がこちらの手のひらに指で字を書く。KV9 を通る道は玄室で、KV17 だけの道は門の書の世界の人々の前で。
//   何と書いたかは、本筋の終わりに関係の段階で少しだけ明かす。
// ほかの場面の受け：気球のヌト（done eg_luxor_valley_kv9）、メムノンの赤いビール（done eg_luxor_valley_kv17）、スフィンクスの太陽の七十いくつの名（done eg_luxor_valley_kv17）。
// 事実の出典は、データファイルの scenes/catalog.json の本筋の項目（墓の場面の分も、そこにまとめた）。
// 展示は2つ（ベルツォーニの図版。1820年）。門の書の世界の人々／ハトホルとセティ1世。
//   2026-12-16 に6つ足した：KV9 の天井の二人のヌト（クイズの前は「二人のヌト」、答えの後は「太陽を飲み、太陽を産む女神」。同じ写真）、
//   KV17 の入口の通路の太陽の円盤（ラーの連祷）、KV17 の玄室の星座の天井、職人の出勤簿（バーチの1868年の図版。表の面と、答えの後の「赤い字」の裏の面）。
//   さらに3つ：KV9 の入口の上の円盤（レプシウスの図版 III 223 a）、旅人の落書きの写し（レプシウスの図版 VI 76。クイズの前は字を訳さない）と、答えの後のダドゥキオス（同じ図版の53番）。
// 囲む所（# exhibit_focus:）：人々＝ヌビアの人たち 0.01 0.24 0.55 0.72、リビアの人たち 0.56 0.27 0.43 0.72、上の字の帯 0 0 1 0.3／ハトホル＝冠 0.12 0.03 0.36 0.23、首飾り 0.3 0.3 0.22 0.13、つないだ手 0.38 0.56 0.14 0.13。
//   ヌト＝体の中の赤い丸の列 0.33 0.38 0.67 0.18、左の端の二人の顔 0.12 0.05 0.17 0.68、上のヌトの口の前の太陽 0.22 0.13 0.08 0.1／円盤＝円盤の中 0.28 0.16 0.48 0.68／
//   KV9 の入口＝円盤 0.34 0.04 0.32 0.92／落書き＝53番（ダドゥキオス）0.435 0.585 0.07 0.09。

::: exhibit eg_exhibit_luxor_kv17_peoples
name: 門の書の、世界の人々
place: 王家の谷（セティ1世の墓）
description: セティ1世の墓の、柱が並ぶ広間の壁に描かれた絵です。冥界の門を描いた「門の書」の一場面で、服も髪も肌の色もちがう人たちが、四人ずつ組になって歩いています。この図版には、肩に赤い帯をかけたヌビアの人たちと、頭に羽を挿し、腕に入れ墨をして模様のある服を着たリビアの人たちが写っています。
description: 同じ段には、「一生」という意味の字が書かれています。
description: 1817年にこの墓を見つけたベルツォーニは、ヒエログリフが読めませんでした（そのころは、まだ誰も読めませんでした）。それで、この図版に「英雄が連れ帰った、エチオピア人とバビロニア人の捕虜」という題を付けています。
photo_note: ベルツォーニが1820年に出した図版です（壁の絵を写した、色刷りの版画）
image: eg_img_luxor_kv17_peoples
:::

::: exhibit eg_exhibit_luxor_kv17_hathor
name: 首飾りを差し出す女神
place: 王家の谷（セティ1世の墓）
description: 牛の角と太陽の円盤の冠をかぶった女神が、片手でセティ1世の手を取り、もう片方の手で、メナトという首飾りを差し出しています。メナトは女神ハトホルの持ち物で、守りと恵みのしるしです。
description: ベルツォーニはこの絵に「イシスが英雄を迎える」という題を付けました。今は、女神ハトホルの場面だと考えられています。
description: この墓の、玄室へ下りる通路には、ハトホルが王にメナトを差し出す場面がいくつもありました。その壁の多くは、1828〜29年に、シャンポリオン（ヒエログリフの読み方を見つけた人）と、仲間のロッセリーニが切り取りました。今は、パリとフィレンツェの博物館にあります。
photo_note: ベルツォーニが1820年に出した図版です（壁の絵を写した、色刷りの版画）
image: eg_img_luxor_kv17_hathor
:::

::: exhibit eg_exhibit_luxor_kv9_nut_ceiling
name: 玄室の天井の、二人のヌト
place: 王家の谷（ラムセス6世の墓、玄室）
description: ラムセス6世の墓の、玄室の丸い天井です。空の女神ヌトが二人並んで、細長く体を伸ばし、天井いっぱいに横たわっています。写真の左の端に、二人の顔が見えます。
description: 二人のヌトが囲んでいるのは、太陽の昼と夜の旅を描いた「昼の書」と「夜の書」です。舟に乗った神々や、星や、行列が、何段にも並んでいます。
photo_note: 1992年に撮られた写真です
image: eg_img_luxor_kv9_nut_ceiling
:::

::: exhibit eg_exhibit_luxor_kv9_nut_sun
name: 太陽を飲み、太陽を産む女神
place: 王家の谷（ラムセス6世の墓、玄室）
description: 空の女神ヌトは、夕方に太陽を飲み込み、夜のあいだ体の中を通らせて、朝に産むと考えられていました。日の入りはヌトに飲み込まれること、日の出はヌトから生まれることです。
description: この天井でも、ヌトの体に沿って、太陽の丸が点々と並んでいます。上のヌトの口の前にも、太陽の丸があります。
description: 王も、太陽と同じように、夜明けに生まれ変わることを願いました。
photo_note: 1992年に撮られた写真です
image: eg_img_luxor_kv9_nut_ceiling
:::

::: exhibit eg_exhibit_luxor_kv17_litany_disc
name: 円盤の中の、太陽の二つの姿
place: 王家の谷（セティ1世の墓、入口の通路）
description: セティ1世の墓の、入口の通路の壁に彫られた、大きな太陽の円盤です。円盤の中には、フンコロガシと、羊の頭をした神がいます。どちらも太陽の神ラーの姿で、フンコロガシは朝の太陽、羊の頭の神は夜の太陽を表します。
description: 太陽の神をたくさんの名前で呼んでたたえる「ラーの連祷」の、初めの場面です。ラーの連祷の絵が王の墓に描かれたのは、この墓が初めてです。続く階段の通路には、太陽の神の75の姿が並んでいます。
description: 石の表面には、のちの旅行者たちが刻んだ名前が、いくつも残っています。左には「1836」という年も読めます。
image: eg_img_luxor_kv17_litany_disc
:::

::: exhibit eg_exhibit_luxor_kv17_star_ceiling
name: 星座の天井
place: 王家の谷（セティ1世の墓、玄室）
description: セティ1世の墓の、玄室の丸い天井の一部です。黒に近い青の地に、夜空の星座が、動物や人の姿で描かれています。
description: 右の大きな姿は、背中にワニを乗せて立つカバです。まん中の上には牛がいて、その左下には、ライオンとワニが並んでいます。
image: eg_img_luxor_kv17_star_ceiling
:::

::: exhibit eg_exhibit_luxor_valley_attendance
name: 職人たちの出勤簿
place: 大英博物館（ロンドン）
description: 王の墓を掘った職人たちの、出勤簿です。石灰岩のかけらの両面に、黒と赤のインクで、神官文字（ヒエログリフをくずして速く書く字）が書かれています。大きさは、38.5センチ×33センチです。
description: ラムセス2世の治世の39〜40年目、紀元前1250年ごろの物です。40人の職人の名前が並び、名前のあとに日付が書き込まれています。
description: 大英博物館が1823年に買い入れました。王の墓を掘った職人たちの村、デイル・エル＝メディーナから出たと考えられています。
photo_note: 1868年に大英博物館が出した本の図版です（石に書かれた字を、色もそのまま写した版画）
image: eg_img_luxor_valley_attendance_1
:::

::: exhibit eg_exhibit_luxor_valley_attendance_reasons
name: 出勤簿の、赤い字
place: 大英博物館（ロンドン）
description: 出勤簿の黒い字は、職人の名前と、来なかった日の日付です。その日付の上に、休んだわけが、赤い字で書き添えてあります。
description: いちばん多いのは、ただ「病気」と書いた休みです。「目の病気」が2人。「サソリにひどく刺された」が1人で、セバという職人です。妻や娘の月のものを理由にした休みは、10人の記録に出てきます。葬式や祭りで休んだ日もあります。
description: 40人のうち、休みの記録がないのは、2人だけです。
photo_note: 1868年に大英博物館が出した本の図版です（石に書かれた字を、色もそのまま写した版画）。かけらの、もう片方の面です
image: eg_img_luxor_valley_attendance_2
:::

::: exhibit eg_exhibit_luxor_kv9_entrance
name: 入口の上の、太陽の円盤
place: 王家の谷（ラムセス6世の墓、入口）
description: ラムセス6世の墓の、入口の上の壁です。大きな円盤の中に、フンコロガシと、羊の頭をした神がいます。どちらも、太陽の神ラーの姿です。
description: 円盤の左では女神イシスが、右では女神ネフティスが、ひざまずいて両手を上げ、太陽をたたえています。二人の女神は、頭の上の印で見分けられます。円盤のすぐ両側の縦の枠には、王の名前が書かれています。
photo_note: 1840年代にエジプトを調べたプロイセンの調査隊の本（レプシウス『エジプトとエチオピアの記念物』）の図版です
image: eg_img_luxor_kv9_entrance_lintel
:::

::: exhibit eg_exhibit_luxor_kv9_graffiti
name: 旅人の落書きの写し
place: 王家の谷（ラムセス6世の墓）
description: 1840年代にエジプトを調べたプロイセンの調査隊が、壁に書かれたギリシャ語の落書きを、字の形のまま写し取った図です。
description: この図には、ほかの墓や、メムノンの巨像に書かれた落書きも並んでいます。番号の38番から58番までが、ラムセス6世の墓の落書きです。
photo_note: プロイセンの調査隊の本（レプシウス『エジプトとエチオピアの記念物』）の図版です
image: eg_img_luxor_kv9_graffiti_lepsius
:::

::: exhibit eg_exhibit_luxor_kv9_dadouchios
name: 医者ダドゥキオスの落書き
place: 王家の谷（ラムセス6世の墓）
description: 53番の写しには、ダドゥキオスの名前と、「学者」「医者」、そして「来て、見とれた」という言葉が読めます。この写しには、その先の言葉は写されていません。
description: ダドゥキオスという名前は、「松明を持つ人」という意味の言葉とかけてあります。そのころの旅人は、松明の明かりで、暗い通路の壁を見ました。
photo_note: プロイセンの調査隊の本（レプシウス『エジプトとエチオピアの記念物』）の図版です
image: eg_img_luxor_kv9_graffiti_lepsius
:::

// ───── 本筋の前の寄り道。
// 墓の口の前で、ラシードが三十分、ハサンに話しかけている。ハサンは口をきかず、記録簿に「静かに」と書いて見せるだけ。
// 3択に正誤はない。どれでも、ハサンは墓の口から離れてから口を開き、なぜ黙るか（息の湿り気）を話して名のる。
// ハサンは名のるまで `# unnamed`（呼び名は luxor.ink の call）。
=== eg_luxor_valley_rashid ===
# scene
# title: 声は、中まで届く
# at: scene eg_luxor_main_valley_of_kings_battle
# priority: -1
# person: eg_rashid
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
日ざしが強く、谷の底の岩も砂も、もう白っぽく焼けていた。
# speaker: narrator
谷の道を少し歩いた所で、聞き覚えのある声がした。
# speaker: eg_rashid
……だから、わたしは墓の中で騒ぐつもりはない。ここで、ひとつ聞きたいことがあるだけだ
# speaker: narrator
岩をくりぬいて作った墓の入口があり、その横に日よけの布が張ってある。
# speaker: narrator
その下で、白い口ひげの老人が折りたたみの椅子に座り、誰かに話しかけていた。
# speaker: narrator
相手は作業着の男だった。しゃがみこんで、墓の入口の横の壁に掛けた、小さな計器を見ている。
# speaker: narrator
男は返事をしなかった。そのかわりに、膝の上の記録簿をくるりと回して、老人のほうへ向けた。
# speaker: narrator
# letter: note
静かに。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ラシードさん！
# speaker: narrator
作業着の男は記録簿をこちらに向けて、「静かに」の字を、鉛筆の後ろの端で二度たたいた。
# speaker: eg_rashid
……君たちも、叱られたか
# speaker: narrator
ラシードは声を落とした。
# speaker: eg_rashid
この人は、墓の入口の前では、ひと言もしゃべらんのだ。わたしはもう三十分も、ここでこうして待っている
# speaker: narrator
{heroine_name}は口に手を当てて、ささやき声で聞いた。
# speaker: heroine
# emotion: smile
ラシードさんは、どうしてここに？
# speaker: eg_rashid
墓を掘った職人たちの仕事を、見に来たのだ
# speaker: eg_rashid
王の墓の壁には、王の名前ならいくらでも書いてある。だが、墓を掘った者たちの名前は、どこにも書いてない
# speaker: eg_rashid
その者たちの話を聞きたくてな。谷のことならこの人に聞け、と村で教わって来たのだが
# speaker: narrator
男は計器の数字を記録簿に写し、鉛筆の先をなめてから、もう一行書いた。
# speaker: narrator
# letter: note
話は外で。あとで。
# speaker: eg_rashid
外で、と言われてもな。ここはもう外だろう
# speaker: narrator
男は首を振って、墓の入口を指さした。それから、自分の口を指さした。
* [小声で「何を書いてるんですか」と聞く # option: whisper]
    # speaker: heroine
    何を書いてるんですか？
    # speaker: narrator
    男は少し考えてから、記録簿のページをこちらに向けた。日付と時刻の横に、よく似た数字が何十行も並んでいる。
    # speaker: narrator
    # letter: note
    墓の中の湿度。
* [黙って、記録簿の数字をのぞきこむ # option: peek]
    # speaker: narrator
    {heroine_name}は口を閉じたまま、記録簿の数字の列をのぞきこんだ。
    # speaker: narrator
    男は記録簿を少し傾けて、見やすくしてくれた。日付と時刻の横に、よく似た数字が何十行も並んでいる。
    # speaker: narrator
    # letter: note
    墓の中の湿度。毎日、写してる。
* [身ぶりで「おはようございます」と伝える # option: gesture]
    # speaker: narrator
    {heroine_name}は胸に手を当てて、小さく頭を下げた。
    # speaker: narrator
    男は一度まばたきをしてから、同じように胸に手を当てた。それから、記録簿の数字の列を指でとんとたたいた。
    # speaker: narrator
    # letter: note
    墓の中の湿度。
-
# speaker: narrator
男は立ち上がって記録簿を脇にはさみ、日よけの下から出た。そして、墓の入口から二十歩ほど離れた。
# speaker: narrator
そこで、初めて口を開いた。
# speaker: eg_hasan
# unnamed
人の吐く息は、湿ってるんだ
# speaker: eg_hasan
# unnamed
しゃべれば、もっと湿る。客が千人来て、千人ともしゃべれば、計器の数字が上がる
# speaker: eg_hasan
# unnamed
壁が湿って、乾いて、また湿る。それを繰り返すと、三千年もった壁の色がはがれるんだ
# speaker: heroine
# emotion: serious
だから、お墓の前ではしゃべらないんですか
# speaker: eg_hasan
# unnamed
俺一人が黙っても、数字はたいして変わらん
# speaker: eg_hasan
# unnamed
……でも、少しは変わる
# speaker: eg_rashid
律儀なことだ
# speaker: eg_hasan
# cutin: name
俺はハサン。墓の番だ。……中に入るなら、俺が書く字を読め。声は、墓の中まで届くからな
# speaker: narrator
それだけ言うと、ハサンは谷の奥へ歩いていった。次の墓の計器の数字を、写しに行くのだろう。
# speaker: eg_rashid
聞いたかね。三十分待って、ようやく名前を聞けた
# speaker: heroine
# emotion: teasing
名前を教えてもらえたなら、いいほうですよ。きっと
# speaker: eg_rashid
……そうかもしれん。人の名前というのは、思ったより教えてもらえないものだ
# speaker: narrator
ラシードは椅子をたたんで、脇にかかえた。
# speaker: eg_rashid
わたしもついていこう。膝が痛いと文句を言いだしたら、置いていってくれ
-> END

::: observation luxor_valley_of_kings
name: 王家の谷
description: ナイルの西岸にある、乾いた谷。新王国時代の王たちは、ピラミッドではなく、この谷の岩を掘って作った地下の墓に葬られた。
image_asset: eg_img_luxor_valley_of_kings
clues: eg_obs_luxor_valley_of_kings_tombs eg_obs_luxor_valley_of_kings_cliffs eg_obs_luxor_valley_of_kings_entrance eg_clue_luxor_kv9_dadouchios
:::

::: clue eg_obs_luxor_valley_of_kings_tombs
observation: luxor_valley_of_kings
kind: hotspot
title: 谷の底の墓の入口
description: 新王国時代の第18〜20王朝の王たちが、この乾いた谷の地下の墓に葬られた。墓は60を超え、そのほかに、作りかけで終わったものもある。
:::

::: clue eg_obs_luxor_valley_of_kings_cliffs
observation: luxor_valley_of_kings
kind: hotspot
title: 人里離れた崖
description: まわりを崖に囲まれた、人里離れた谷。トトメス1世の墓を掘らせた役人イネニは、その仕事について「誰にも見られず、誰にも聞かれず」と書き残した。
:::

::: clue eg_obs_luxor_valley_of_kings_entrance
observation: luxor_valley_of_kings
kind: hotspot
title: 谷の入口
description: 谷の入口の券売所には、その日に入れる墓の名前が貼り出してある。ふつうの券でいくつかの墓に入れるが、ラムセス6世の墓とセティ1世の墓には、別の券が要る。
:::

::: clue eg_clue_luxor_kv9_dadouchios
observation: luxor_valley_of_kings
kind: document
title: 松明を持った医者の落書き
description: ラムセス6世の墓の壁の、高い所に残るギリシャ語の落書き。「学者で医者のわたし、ダドゥキオスは、ここに来て、松明を持って、黙って見とれた」とある。ダドゥキオスという名前は、「松明を持つ人」という意味の言葉とかけてある。
:::

// 観光案内。
// 券売所の掲示（開いている墓は日ごとの掲示）。ふつうの券（地図の出来事の入場料。二人で EGP 1,500）のほかに、別の券の要る墓を選ぶ（2026-12-16）：
//   ラムセス6世の墓だけ（二人で EGP 440）・セティ1世の墓だけ（EGP 4,000）・両方（EGP 4,440）。選んだときに払い、選んだ墓をフラグに残す
//   （eg_luxor_valley_kv9・eg_luxor_valley_kv17。両方なら両方）。片方だけなら、もう片方には入らない（ユーザー判断「それきり」）。
//   どの券も払えないときだけ、ラシードがラムセス6世の墓の券を買ってくれる（払わずに KV9）。お金の足りない選択肢は選べない。
// 谷の上の峰クルンと、峰の女神メレトセゲル（沈黙を愛する女）。ラシードが話す。
=== eg_luxor_valley_of_kings_guide ===
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
墓に入る券を買いに、ラシードと三人で、谷の入口の券売所まで戻った。
# speaker: narrator
券売所の横に、その日に入れる墓の名前を書いた掲示が貼ってあった。
# speaker: narrator
彼女は掲示の前で、墓の名前を上から下まで、指で一つずつたどった。それから、もう一度上からたどり直した。
# speaker: heroine
# emotion: surprised
開いてるお墓、毎日ちがうんだ。……お墓にも、お休みの日があるんだね
# speaker: narrator
ふつうの券で、いくつかの墓に入れる。掲示のいちばん下には、別の券が要る墓が二つ書いてあった。
# speaker: narrator
# term: eg_term_ramesses6
ラムセス6世の墓は、一人二百二十ポンド。
# speaker: narrator
# term: eg_term_seti1
# term: eg_term_pound
セティ1世の墓は、一人二千ポンド。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
二千……！　ラムセス6世のお墓の、九倍もする
# speaker: eg_rashid
ラムセス6世の墓は、壁の色がよく残っている。いちばん奥の部屋の天井いっぱいに、空の女神が描いてある
# speaker: eg_rashid
壁には、二千年前の旅人の落書きも残っている
# speaker: eg_rashid
セティ1世の墓は、この谷でいちばん長い。壁の絵は、石を彫ってから色を塗ってある
# speaker: eg_rashid
……わたしは、谷でいちばん美しい墓だと思っている
# speaker: heroine
# emotion: smile
わたしは、天井の女神さまを見てみたいな
# speaker: heroine
# emotion: teasing
……でも、「いちばん美しい」って言われると、そっちも気になる。ずるい言い方ですよ、ラシードさん
# speaker: eg_rashid
美しいものは、たいてい高い。ずるいのは、わたしではなく値段のほうだ
# speaker: eg_rashid
どちらにするにしても、一度きりのつもりで選ぶことだ。墓は逃げんが、旅の日数は減っていく
{ cond("money >= 440"):
    -> tickets
- else:
    -> no_tickets
}
= tickets
* [「ラムセス6世の墓にしよう」 # option: valley_kv9]
    # money: -440
    # set: eg_luxor_valley_kv9
    # speaker: heroine
    # emotion: smile
    うん。天井の女神さまに、会いに行こう
    # speaker: heroine
    # emotion: teasing
    ……安いほうを選んだんじゃなくて、見たいほうを選んだの。そういうことにしておこうね
    -> peak
* [「セティ1世の墓にしよう」 # option: valley_kv17]
    # money: -4000
    # set: eg_luxor_valley_kv17
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    九倍のほう！　……いいの？
    # speaker: heroine
    # emotion: teasing
    じゃあ、九倍しっかり見なきゃ。まばたきも、なるべくしないでおくね
    # speaker: eg_rashid
    高い墓ほど、黙ってじっくり見る値打ちがある。……と、わたしは自分に言い聞かせている
    -> peak
* [「両方、入ろう」 # option: valley_both]
    # money: -4440
    # set: eg_luxor_valley_kv9
    # set: eg_luxor_valley_kv17
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    両方！　……ぜいたくだね。でも、すごくうれしい
    # speaker: heroine
    # emotion: teasing
    今日は一日、お墓の中だね。ラシードさんの膝、もつかな
    # speaker: eg_rashid
    膝には、まだ言っておらん。言えば、宿に帰ると言いだすからな
    -> peak
= no_tickets
# speaker: heroine
# reaction: heroine,worried,sweat
あれ……今の旅行予算じゃ、どっちの券も買えない
# speaker: eg_rashid
では、ラムセス6世の墓の券は、わたしが買おう
# speaker: eg_rashid
三十分待っても聞けなかったあの男の名前を、君たちが来たら聞けた。その礼だ
# speaker: eg_rashid
……セティの墓までは、礼が届かんがね
* [「ありがとうございます。お言葉に甘えます」 # option: valley_rashid_kv9]
    # set: eg_luxor_valley_kv9
    # speaker: heroine
    # emotion: smile
    ……この借りは、旅のどこかで、ちゃんと返しますね
    -> peak
= peak
# speaker: narrator
谷の上に、ピラミッドのような形をした山の峰が、ひとつそびえていた。
# speaker: heroine
あの山、ピラミッドみたい。……あれも、誰かが作ったのかな
# speaker: eg_rashid
# local_word: eg_luxor_word_qurn
あれは人ではなく、神が作ったほうだな。今の名前はクルン。「角」という意味だ
# speaker: eg_rashid
# term: eg_term_cobra
# term: eg_term_meretseger
昔は、あの峰に女神が住んでいた。コブラの姿をしたメレトセゲルだ。……名前の意味は、「沈黙を愛する女」
# speaker: heroine
# emotion: teasing
沈黙を愛する女神……。ハサンさんの守り神みたい
# speaker: eg_rashid
墓を掘った職人の村の者たちが、拝んでいた女神だ。悪いことをした者には毒で罰を与えて、謝れば許してくれたそうだ
# speaker: eg_rashid
……あのハサンという男が峰の下で黙っているのも、案外、その女神の縁かもしれんな
->->

// ───── 本筋（題「黙って、見とれた」）。
// 観光案内（券売所で墓を選ぶ）→ 谷の道でハサンに会う（選んだ墓にひと言）→ 観察 → 観察の「進む」で、選んだ墓の場面（eg_luxor_valley_kv9・eg_luxor_valley_kv17）
//   → 観察に戻り、「進む」で外の話。墓の場面は、外に出た所で終わる。
// クイズはこの場面では1問：外で、職人の出勤簿。墓の中のクイズは、墓の場面にある。
// 外では、ハサンは話す。ラシードの問い（字を書いた者・柱を彫った者）は、入った墓で分ける（セティ1世の墓に入れば、トンネルの扉の柱の字）。
// 頭の # on_done: で、会話の手がかり eg_clue_luxor_kv9_dadouchios を渡す（どちらの墓を選んでも、ダドゥキオスの落書きは見せている）。
=== eg_luxor_main_valley_of_kings_battle ===
# scene
# title: 黙って、見とれた
# on_done: count luxor_stories
# on_done: clue eg_clue_luxor_kv9_dadouchios
# person: eg_hasan
# observe: luxor_valley_of_kings
-> eg_luxor_valley_of_kings_guide ->
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
券を持って、谷の道を奥へ歩いた。道の両側の岩の壁に、墓の入口が、ぽつりぽつりと口を開けている。
# speaker: narrator
道の途中の日よけの下に、ハサンがいた。こちらを見て、小さくうなずいた。
# speaker: eg_hasan
# introduce: eg_hasan
来たか。ここは墓の入口から離れてるから、話してもいい
# speaker: narrator
ハサンは、こちらの手の券をちらりと見た。
{
- cond("flag eg_luxor_valley_kv9") and cond("flag eg_luxor_valley_kv17"):
    # speaker: eg_hasan
    両方か。……今日は、長い一日になるぞ
- cond("flag eg_luxor_valley_kv17"):
    # speaker: eg_hasan
    セティの墓か。高い券だ。壁を一枚ずつ、ちゃんと見ていけ
- else:
    # speaker: eg_hasan
    6世の墓か。あそこは、色がいい
}
# speaker: eg_hasan
中に入ったら、俺は話さずに書く。壁の字が読めなくても、声に出して聞くな。黙って見ろ
# speaker: narrator
ハサンは記録簿を脇にはさんで、日よけの下から出た。
-> observe ->

// ───── 外へ。職人の出勤簿、ラシードの弟子の話、ツタンカーメンの墓の入口。
# background: eg_bg_luxor_valley_of_kings
{ cond("flag eg_luxor_valley_kv17"):
    # speaker: eg_rashid
    ……ふう。百三十七メートル下りて、また上った。膝が、これ以上歩くなら割り増しだと言いだしている
- else:
    # speaker: eg_rashid
    ……ふう。墓の坂は、下りより上りのほうが長く感じる。膝が、これ以上歩くなら割り増しだと言いだしている
}
# speaker: heroine
# emotion: smile
膝の文句は、聞かなかったことにしておきます
# speaker: eg_rashid
助かる
# speaker: narrator
ラシードは日よけの下の石に腰を下ろして、ハサンを見上げた。
{ cond("flag eg_luxor_valley_kv17"):
    # speaker: eg_rashid
    さて、ここは外だ。……今度こそ聞かせてもらおう。あの扉の柱に字を書いた者たちは、どこの誰だったのかね
- else:
    # speaker: eg_rashid
    さて、ここは外だ。……今度こそ聞かせてもらおう。あの彫りかけの柱を彫っていた者たちは、どこの誰だったのかね
}
# speaker: eg_hasan
峰の向こうに、村があった。墓を掘る職人と、その家族だけが住む村だ
# speaker: eg_hasan
職人たちは峰を越えて、この谷に通ってた。仕事が終われば、また峰を越えて村に帰る
# speaker: eg_hasan
# exhibit: eg_exhibit_luxor_valley_attendance
そいつらの出勤簿が残ってる。石のかけらに、インクで書いたやつだ

::: quiz eg_luxor_valley_of_kings_scorpion_sting
difficulty: medium
question: 王の墓を掘った職人たちの村から、3000年以上前の、40人の職人の出勤簿が見つかっています。石灰岩のかけらに、インクで書かれたものです。この出勤簿には、職人たちが休んだ日について、何が書かれているでしょう？
answer: どの休みの日にも、同じ理由が書かれている。「王の墓の呪いがこわかった」
answer: 誰が来たかだけが書かれていて、休んだ理由は一度も書かれていない
answer: 休んだ理由が書かれている。「サソリに刺された」「目が悪い」といった、毎日の暮らしの理由
correct: 3
hint: 王の永遠の墓を作ったのも、毎日の暮らしを持つ人たちでした。
right: 大英博物館にある石灰岩のかけら（EA 5634）は、40人の職人の出勤簿です。ラムセス2世の治世の39〜40年目、紀元前1250年ごろのもので、休んだ日には理由が書き込まれています。「目の病気」が2人、「サソリにひどく刺された」が1人。妻や娘の月のものを理由にした休みも、何人もの記録に繰り返し出てきます。この出勤簿を紹介した記事は、「ビールを造っていた」などの理由も挙げています。王の永遠の墓は、ふつうの暮らしを持つ人たちが作りました。
wrong: 出勤簿には、休んだ日の理由が書かれています。サソリにひどく刺された、目の病気、家族の事情など、毎日の暮らしの理由です。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: eg_hasan
    # term: eg_term_scorpion
    # exhibit: eg_exhibit_luxor_valley_attendance_reasons
    「サソリに刺されたから休む」。……三千年前も、今と同じだ
- else:
    # speaker: eg_hasan
    # term: eg_term_scorpion
    # exhibit: eg_exhibit_luxor_valley_attendance_reasons
    休んだ理由が書いてあるんだ。目の病気とか、サソリにひどく刺されたとかな。……三千年前も、今と同じだ
}
# speaker: eg_rashid
# exhibit: eg_exhibit_luxor_valley_attendance_reasons
サソリに刺されて休む日があっても、墓はちゃんと仕上がったわけだ
# speaker: eg_rashid
# exhibit: eg_exhibit_luxor_valley_attendance_reasons
そのサソリに刺された男の名前は、残っているのかね
# speaker: eg_hasan
# exhibit: eg_exhibit_luxor_valley_attendance_reasons
出勤簿には残ってる。墓の壁には、どこにもない
# speaker: eg_rashid
……そういうものだ
# speaker: narrator
ラシードは、杖がわりの傘の先で、足もとの砂を一度だけつついた。
# speaker: eg_rashid
わたしは四十年、舟を買い付けてきた。ナビーラの工房の舟もだ
# speaker: narrator
ナビーラは、ハーゼムの亡くなった祖母だ。{heroine_name}の白い帆の舟も、もとはその工房の棚にあった。
# speaker: eg_rashid
舟を彫ったのは、ナビーラの亭主だ。だが、傷んだ舟を直していたのは、若い弟子だった
# speaker: eg_rashid
……その弟子の名前を、わたしは四十年のあいだ、一度も聞かなかった
# speaker: heroine
# emotion: surprised
お弟子さんが、いたんですか
# speaker: eg_rashid
いたとも。口数の少ない若者だった。亭主が死んでからは、姿を見なくなった
# speaker: eg_rashid
わたしは、舟を彫った者の名前だけを覚えて、舟の値段をつけてきたのだ
{ cond("flag eg_luxor_valley_kv17"):
    # speaker: eg_rashid
    ……さっきの扉の柱に字を書いた者の名前を、知りたがる資格など、本当はあまりないのだ
- else:
    # speaker: eg_rashid
    ……さっきの柱を彫った者の名前を、知りたがる資格など、本当はあまりないのだ
}
# speaker: narrator
ハサンは何も言わずに、記録簿に次の数字を書き込んだ。それから、ふと顔を上げた。
# speaker: eg_hasan
名前なら、今から聞けばいい。生きてる者の名前なら、まだ聞ける
# speaker: narrator
ラシードは少し驚いた顔でハサンを見てから、小さく笑った。
# speaker: eg_rashid
……墓の番に、そんなことを言われるとはな
# speaker: narrator
谷の入口へ戻る途中で、ハサンが、ラムセス6世の墓の入口のすぐ下にある窪みを指さした。
# speaker: narrator
# term: eg_term_tutankhamun
低い石垣に囲まれた、小さな入口があった。
# speaker: eg_hasan
ツタンカーメンの墓だ
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
えっ。……こんなにすぐ近くにあったの？
# speaker: eg_hasan
ラムセス6世の墓を掘った職人たちが、このすぐ上に小屋を建てたんだ。寝泊まりして、道具を置いておく小屋だ
# speaker: eg_hasan
ツタンカーメンの墓の入口は、その小屋の下に埋もれた。だから、それから後の盗人たちに見つからなかった
# speaker: eg_hasan
# term: eg_term_howard_carter
三千年あとに、カーターが小屋の跡をどけて掘った。そうしたら、墓へ下りる階段の最初の一段が出てきた
# speaker: heroine
# emotion: serious
……名前の残ってない職人さんたちの小屋が、いちばん有名な王さまのお墓を、ずっと隠してたんだ
# speaker: eg_rashid
そういうものだ。……いちばん大事な仕事は、たいてい誰の名前も残らずに終わる
# speaker: narrator
{heroine_name}は谷の上の峰を見上げてから、胸のバッグの上から、中の舟をそっと押さえた。
# speaker: heroine
# emotion: serious
わたしの舟も、誰かが彫って、誰かが直したんだよね。……その人たちの名前、どこかに残ってるのかな
# speaker: narrator
ハサンは記録簿を脇にはさんで、次の墓のほうへ歩いていった。また日よけの下で、何時間も黙って数字を写すのだろう。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……さっき手のひらに書いた字。ヒント、ほしい？
    # speaker: heroine
    # emotion: teasing
    二文字だよ。……それ以上は言わない。お墓の中で書いたことは、お墓の中だけの秘密だから
- else:
    # speaker: heroine
    # emotion: teasing
    さっき手のひらに書いた字？　……教えない。ダドゥキオスさんだって、何に見とれたかまでは書いてないでしょ
}
-> END

// ───── ラムセス6世の墓（KV9）。券売所でこの墓の券を買ったとき（flag eg_luxor_valley_kv9。ラムセス6世の墓だけか、両方）。
// 本筋の観察で「進む」を押すと流れ、終わると観察に戻る（両方なら、続けてセティ1世の墓の場面が流れる）。外に出た所で終わる。
// クイズ2問：1 旅人の落書き／2 玄室の天井のヌト。噛み合いの選択（手のひら）は玄室で、eg_luxor_valley_palm。
// 墓の中では、ハサンの言葉は記録簿に書いた字（# letter: note）。ラシードは、墓の中でときどき声が大きくなり、記録簿の「静かに」を見せられる。
=== eg_luxor_valley_kv9 ===
# scene
# at: observe luxor_valley_of_kings
# priority: +1
# when: flag eg_luxor_valley_kv9
# person: eg_hasan
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
# term: eg_term_ramesses6
ラムセス6世の墓の入口は、谷の道に向かって大きく開いていた。隠そうという気が、少しもない入口だった。
# speaker: narrator
# term: eg_term_scarab
# exhibit: eg_exhibit_luxor_kv9_entrance # exhibit_focus: 0.34 0.04 0.32 0.92
入口の上には、大きな太陽の円盤があった。円盤の中には、フンコロガシと、羊の頭をした太陽神がいる。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv9_entrance
円盤の両側では、二人の女神がひざまずいていた。
# speaker: narrator
入口の二十歩ほど手前で、ハサンが足を止めた。
# speaker: eg_hasan
ここはラムセス6世の墓だ。でも、掘り始めたのは5世のほうだ
# speaker: eg_hasan
5世がここに葬られたあとで、叔父の6世が、この墓を自分の墓にした
# speaker: eg_rashid
甥の墓を、叔父が自分の墓に使い直したわけか。……つまり、中古だな
{ cond("done eg_cairo_date_nmec"):
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_ramesses_ii
    文明博物館で、アズィーザさんが言ってた。ラムセス2世の棺も、借り物だったって
    # speaker: heroine
    # emotion: teasing
    ……王さまって、意外とお下がりを使うんだね
}
# speaker: narrator
ハサンは記録簿を脇にはさんで、先に階段を下りていった。

# speaker: narrator
# quiet: line
中に入ると、外の音がふっと消えた。
# speaker: narrator
まっすぐな通路が、ずっと奥まで下っている。左右の壁にも天井にも、すきまなく絵と字が描かれていた。
# speaker: narrator
黄色、赤、青、黒。どの色も、きのう塗ったばかりのように鮮やかだった。
# speaker: narrator
ハサンが、記録簿をこちらに向けた。
# speaker: narrator
# letter: note
塗り直してない。三千年前の色だ。
# speaker: narrator
{heroine_name}は声を出さずに、口の動きだけで「うそ」と言った。
# speaker: narrator
# term: eg_term_book_of_gates
片側の壁には、門の前で蛇がとぐろを巻いている絵が、何度も出てくる。
# speaker: narrator
ハサンはその一つを鉛筆で指してから、記録簿に書いた。
# speaker: narrator
# letter: note
あの世の門だ。どの門にも、門を守る蛇にも、名前がある。
# speaker: narrator
# letter: note
名前を知らないと、門を通れない。
# speaker: narrator
彼女はしばらく蛇の絵を見ていた。それから、ハサンを指さし、次に自分の胸を指さして、にっこりした。
# speaker: narrator
「ハサンさんの名前はもう知ってるから、わたしは通れる」。たぶん、そう言いたいのだろう。
# speaker: narrator
ハサンは、口の端を少しだけ上げた。それから鉛筆で、壁のずっと上のほうを指した。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv9_graffiti
絵の上に、黒いインクで細い字がいくつも走り書きしてあった。墓に描かれた字とは、形がまるでちがう。
# speaker: narrator
# letter: note
ギリシャの字だ。二千年くらい前の旅人が書いた落書き。
# speaker: narrator
# letter: note
そのころは通路が途中まで埋まってて、床が今より高かった。だから、落書きが高い所にある。
# speaker: eg_rashid
二千年前の観光客というわけか
# speaker: narrator
ラシードの声が、通路の奥まで響いた。ハサンは記録簿の最初のページを開いて、黙ってラシードに向けた。
# speaker: narrator
# letter: note
静かに。
# speaker: narrator
ハサンは、もう一枚ページをめくって、こちらに向けた。
# speaker: narrator
# letter: note
旅人が書いた言葉を、一つ当ててみろ。

::: quiz eg_luxor_valley_of_kings_kv9_graffiti
difficulty: easy
question: ラムセス6世の墓の壁の高い所に、二千年ほど前の旅人たちが、ギリシャ語などで落書きを残しています。この墓に本当に書かれている落書きは、どれでしょう？
answer: 「ここは偉大なラムセス6世の墓。その名を覚えて帰れ」
answer: 「ヒエログリフが読めない！」
answer: 「王の呪いがこわいので、ここで引き返した」
correct: 2
hint: 旅人たちは、この墓が誰の墓なのか、ちゃんと分かっていませんでした。
right: ラムセス6世の墓には、紀元前1世紀から紀元4世紀ごろまでの落書きが、千ほど残っています（ある調査で数えると995）。多くはギリシャ語で、ラテン語やエジプトの民衆文字、コプト語のものもあります。その中に「ヒエログリフが読めない！」と書いた人がいます。そのころの旅人は、この墓を、トロイア戦争の英雄メムノンの墓だと思っていました。いちばん多い落書きは、旅人の名前です。「石棺のほかは、何も気に入らなかった！」と書いた人もいました。
wrong: 本当に書かれているのは「ヒエログリフが読めない！」です。そのころの旅人は、この墓をトロイア戦争の英雄メムノンの墓だと思っていて、ラムセス6世の名前は知りませんでした。王の呪いをこわがる話は、ずっと後の時代に生まれたものです。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: narrator
    ハサンは、記録簿の端に小さな丸を描いた。
- else:
    # speaker: narrator
    ハサンは首を振って、壁の高い所にある短い一行を、鉛筆で指した。
}
# speaker: narrator
# letter: note
# term: eg_term_hieroglyph
「ヒエログリフが読めない！」
# speaker: narrator
彼女は口を押さえて、声を出さずに肩をふるわせた。ヒエログリフが読めないのは、彼女も二千年前の旅人と同じだった。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv9_dadouchios # exhibit_focus: 0.435 0.585 0.07 0.09
ハサンは、少し奥の壁にある、もう一つの落書きを指した。それから、ゆっくりと長めに書いた。
# speaker: narrator
# letter: note
「学者で医者のわたし、ダドゥキオスは、ここに来て、松明を持って、黙って見とれた」
# speaker: narrator
# letter: note
ダドゥキオスという名前は、「松明を持つ人」という言葉とかけてある。しゃれだ。
# speaker: narrator
# letter: note
俺がいちばん好きな落書きだ。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv9_dadouchios # exhibit_focus: 0.435 0.585 0.07 0.09
彼女は、その一行をしばらく見上げていた。
# speaker: narrator
二千年前、その医者は松明を持って、ここで黙って立っていたのだ。たぶん、今三人が立っているのと同じ場所で。
# speaker: eg_rashid
……二千年前の医者にまで、黙れと言われた気分だ
# speaker: narrator
今度は、ラシードもちゃんとささやき声で言った。

# speaker: narrator
# term: eg_term_cobra
通路の先の広間には、王が神々の前に立つ絵がいくつもあった。その中に、コブラの姿をした女神もいた。
# speaker: narrator
ハサンは女神を指さしてから、真上を指さした。天井のずっと向こうにある、谷の上の峰のほうを。
# speaker: narrator
# letter: note
# term: eg_term_meretseger
メレトセゲル。この上の峰にいる女神だ。
# speaker: narrator
彼女は、さっきラシードから聞いた「沈黙を愛する女」の話を思い出したらしい。壁の女神とハサンの顔を、見比べていた。
# speaker: narrator
広間の天井には、体をうんと長く伸ばした女神が、端から端まで横たわっていた。
# speaker: narrator
女神の体の中には、太陽と星と舟が、びっしり描かれている。
# speaker: narrator
# term: eg_term_burial_chamber
さらに通路を下って、いちばん奥の部屋に出た。王の棺を納める部屋、玄室だ。
# speaker: narrator
# quiet: line
天井は丸く、高かった。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv9_nut_ceiling
見上げると、天井いっぱいに、さっきと同じ女神が二人並んで、弓なりに体を伸ばしていた。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv9_nut_ceiling
手の先と足の先が、天井の両端に届いている。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv9_nut_ceiling # exhibit_focus: 0.33 0.38 0.67 0.18
二人の体の中を、小さな赤い丸が、点々と並んで進んでいく。
# speaker: narrator
# letter: note
# term: eg_term_nut
# exhibit: eg_exhibit_luxor_kv9_nut_ceiling # exhibit_focus: 0.12 0.05 0.17 0.68
空の女神、ヌト。
# speaker: narrator
# letter: note
# exhibit: eg_exhibit_luxor_kv9_nut_ceiling # exhibit_focus: 0.22 0.13 0.08 0.1
女神の口のところと、足のところを見ろ。

::: quiz eg_luxor_valley_of_kings_nut_ceiling
difficulty: medium
question: ラムセス6世の玄室の天井いっぱいに、空の女神ヌトが二人並んで、弓なりに体を伸ばしています。体の中には、太陽が点々と描かれています。ヌトは、夕方の太陽をどうすると考えられていたでしょう？
answer: 口から飲み込み、夜のあいだ体の中を旅させて、朝にまた産む
answer: 腕に抱いて天の果てまで運び、朝まで眠らせる
answer: 細かく砕いて夜空にまき、それが星になる
correct: 1
hint: 太陽は、毎朝、生まれたばかりでした。
right: 空の女神ヌトは、夕方に太陽を飲み込み、夜のあいだ体の中を通らせて、朝に産むと考えられていました。日の入りはヌトに飲み込まれること、日の出はヌトから生まれることです。ラムセス6世の玄室の丸い天井には、太陽の昼と夜の旅を描いた「昼の書」と「夜の書」があり、それを二人のヌトが囲んでいます。王も、太陽と同じように、夜明けに生まれ変わることを願いました。
wrong: ヌトは、夕方に太陽を飲み込み、夜のあいだ体の中を通らせて、朝に産むと考えられていました。玄室の天井の二人のヌトは、「昼の書」と「夜の書」を囲んでいます。王も、太陽と同じように、夜明けに生まれ変わることを願いました。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: narrator
    # exhibit: eg_exhibit_luxor_kv9_nut_sun
    ハサンは、また記録簿に小さな丸を描いた。
- else:
    # speaker: narrator
    # exhibit: eg_exhibit_luxor_kv9_nut_sun # exhibit_focus: 0.22 0.13 0.08 0.1
    ハサンは鉛筆で、女神の口から体の中の赤い丸をたどって、足の先までなぞってみせた。
}
# speaker: narrator
# letter: note
# exhibit: eg_exhibit_luxor_kv9_nut_sun
夕方に太陽を飲んで、朝に産む。毎日だ。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv9_nut_sun # exhibit_focus: 0.22 0.13 0.08 0.1
彼女は天井の女神を、口のあたりから足の先まで、ゆっくり目でたどった。
# speaker: narrator
それから、両手を口の前で開いて、ぱくっと閉じてみせた。夕日を飲みこむまねだ。しかも、真顔で。
# speaker: narrator
ラシードが、天井ではなく、いちばん奥の壁を見ていた。
# speaker: narrator
奥の壁の前に、柱が二本ある。でも、その柱は壁から切り離されておらず、半分ほど壁にくっついたままだった。
# speaker: narrator
ラシードは杖がわりの傘で柱を指して、声を出さずに、口の動きだけで言った。
# speaker: narrator
「彫りかけだ」。
# speaker: narrator
彫り終わる前に王が死んだのか、それとも仕事が間に合わなかったのか。ハサンは何も書かなかった。

# speaker: narrator
玄室を出る前に、{heroine_name}がこちらの袖を引いた。
-> eg_luxor_valley_palm ->
# speaker: narrator
ハサンは見なかったふりをして、天井のヌトを見上げていた。それから記録簿に一行だけ書いて、こちらに向けた。
# speaker: narrator
# letter: note
外に出る。

# speaker: narrator
外に出ると、日の光が白くまぶしかった。
# speaker: heroine
# emotion: smile
……ぷはっ。もう声を出してもいいんだよね？
# speaker: heroine
# reaction: heroine,happy,sparkle
すごかった。色も天井も。……それに、「ヒエログリフが読めない！」って、二千年前の人も、わたしと同じことを思ってたんだね
# speaker: heroine
# emotion: teasing
……さっき手のひらに書いた字、読めなかったでしょ
# speaker: heroine
# emotion: teasing
いいの。ヒエログリフと同じだよ。読めなくても、ちゃんと書いてあるんだから
-> END

// ───── セティ1世の墓（KV17）。券売所でこの墓の券を買ったとき（flag eg_luxor_valley_kv17。セティ1世の墓だけか、両方）。
// 本筋の観察で「進む」を押すと流れ（両方なら、ラムセス6世の墓の場面の後）、終わると観察に戻る。外に出た所で終わる。
// クイズ2問：1 門の書の世界の人々／2 天の牝牛の書の赤いビール。井戸と鉄砲水は会話（2026-12-16 にクイズをやめた）。
// ラムセス6世の墓に入っていない道（KV17 だけ）では：入口の円盤に彫られた旅行者の名前の前で、ハサンがダドゥキオスの落書きを見せる（題と手がかり）。
//   門の書の世界の人々の前で、噛み合いの選択（手のひら。eg_luxor_valley_palm）。外に出た所で、彼女の手のひらのひと言。
// 両方の道では、円盤の名前はひと言だけ、世界の人々の前の手のひらは選択のない二度目。
=== eg_luxor_valley_kv17 ===
# scene
# at: observe luxor_valley_of_kings
# priority: +2
# when: flag eg_luxor_valley_kv17
# person: eg_hasan
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
ハサンのあとについて、谷の奥へ続く細い枝道に入った。
# speaker: eg_hasan
# term: eg_term_seti1
セティ1世の墓は、この奥だ。この谷でいちばん長い墓で、入口から奥まで百三十七メートルある
# speaker: eg_hasan
# term: eg_term_belzoni
見つけたのは、ベルツォーニというイタリアの男だ。一八一七年に、雨が降ると水が集まる窪みを、勘で掘らせたんだ
# speaker: eg_rashid
もとは、ロンドンの見世物小屋や大通りで、力自慢の芸をしていた男だ。二メートルを超える大男でな
# speaker: heroine
# reaction: heroine,surprised,question
力持ちの人が、お墓を見つけたんですか
# speaker: eg_hasan
ベルツォーニは、壁のヒエログリフが読めなかった。……そのころは、誰も読めなかった。読み方が分かったのは、五年あとだ
# speaker: eg_hasan
だから、読めないまま壁の絵を写して、本にした
# speaker: eg_hasan
……それで、中身を知らないまま付けた呼び名が、いろいろある。中に入って見れば、分かる
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_djoser
    サッカラでも、そうでした。階段ピラミッドの王さまの「ジェセル」って名前は、千年あとの人たちが付けた呼び名なんだって
    # speaker: eg_hasan
    名前は、あとから来た者が付けるもんだ。……王でも、墓でもな
}
# speaker: narrator
セティ1世の墓の入口まで来ると、ハサンはもう何も言わなくなった。

# speaker: narrator
# quiet: line
階段を下りると、空気がひやりとした。
# speaker: narrator
壁の絵は、色を塗った浮き彫りだった。王の顔の線も、神々の指の一本一本も、石から浮き上がって見える。
# speaker: narrator
# term: eg_term_scarab
# exhibit: eg_exhibit_luxor_kv17_litany_disc
通路の壁に、大きな太陽の円盤が彫ってあった。円盤の中に、フンコロガシと、羊の頭をした神がいる。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_litany_disc
円盤の石の表面には、細い線で、人の名前がいくつも彫りこまれていた。「1836」という数字も読める。
# speaker: narrator
# letter: note
二百年くらい前の旅行者が彫った名前だ。
{ cond("flag eg_luxor_valley_kv9"):
    # speaker: narrator
    彼女は、ラムセス6世の墓の旅人たちを思い出したのか、小さくうなずいた。
- else:
    # speaker: narrator
    ハサンは、記録簿のいちばん後ろのページを開いた。古い本の図版を写した紙が、一枚はさんであった。
    # speaker: narrator
    # exhibit: eg_exhibit_luxor_kv9_graffiti
    細いギリシャの字の落書きが、何十も並んでいる。
    # speaker: narrator
    # letter: note
    ラムセス6世の墓の壁にある、二千年くらい前の旅人の落書きだ。いちばん多いのは、やっぱり名前だ。
    # speaker: narrator
    # exhibit: eg_exhibit_luxor_kv9_dadouchios # exhibit_focus: 0.435 0.585 0.07 0.09
    ハサンは、その中の一つを鉛筆で指した。それから、ゆっくりと長めに書いた。
    # speaker: narrator
    # letter: note
    「学者で医者のわたし、ダドゥキオスは、ここに来て、松明を持って、黙って見とれた」
    # speaker: narrator
    # letter: note
    ダドゥキオスという名前は、「松明を持つ人」という言葉とかけてある。しゃれだ。
    # speaker: narrator
    # letter: note
    俺がいちばん好きな落書きだ。
    # speaker: narrator
    彼女は、壁に彫られた名前と、記録簿の一行を見比べた。
    # speaker: narrator
    名前だけを残していった旅人もいれば、黙って見とれたことを書いていった旅人もいる。
    # speaker: eg_rashid
    ……二千年前の医者にまで、黙れと言われた気分だ
    # speaker: narrator
    ラシードは、ちゃんとささやき声で言った。
}
# speaker: narrator
階段の天井には、名前が添えられた神々の姿が、ずらりと並んでいた。
# speaker: narrator
# letter: note
# exhibit: eg_exhibit_luxor_kv17_litany_disc # exhibit_focus: 0.28 0.16 0.48 0.68
どれも太陽の神だ。太陽の別の名前が、七十いくつ書いてある。
# speaker: narrator
彼女は指を折って数えはじめ、十を過ぎたところで、あきらめた。
# speaker: narrator
通路を下りきった所で、急に足もとの床がなくなった。
# speaker: narrator
深い縦穴が、通路をふさいでいたのだ。今は渡し板がかけてあるが、のぞきこむと、底は暗くて見えない。
# speaker: narrator
# letter: note
「井戸」と呼ばれてる穴だ。
# speaker: narrator
# letter: note
まれに大雨が降ると、谷に鉄砲水が来る。その水を、奥へ入れないための穴だったらしい。
# speaker: narrator
# letter: note
ベルツォーニが、水をせき止めてた瓦礫をどけた。そのせいで、あとで墓に水が入った。
# speaker: narrator
ハサンは壁の計器を指でたたいて、出ている数字を記録簿に写した。
# speaker: narrator
# letter: note
水は、この谷のいちばんの敵だ。
# speaker: narrator
井戸の部屋の天井は深い青で、黄色い星がいくつも散らばっていた。
# speaker: narrator
壁には、王が神々の前に立つ絵がある。その中に、さっきの峰の女神、メレトセゲルもいた。
# speaker: narrator
彼女はコブラの女神を見つけると、女神を指さし、次にハサンを指さして、こっそり笑った。

# speaker: narrator
渡し板を渡ると、四本の柱が立つ広間に出た。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_peoples # exhibit_focus: 0.01 0.24 0.55 0.72
壁の下の段に、人の行列が描かれていた。四人ずつ組になって、同じ向きに歩いていく。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_peoples # exhibit_focus: 0.56 0.27 0.43 0.72
組ごとに、服も髪も肌の色もちがう。
# speaker: narrator
肩に赤い帯をかけた人たちもいれば、頭に羽を挿し、腕に入れ墨をして、模様のある服を着た人たちもいる。
# speaker: narrator
# letter: note
ベルツォーニは、これを王が連れて帰った捕虜の行列だと思った。
# speaker: narrator
# letter: note
本に載せた絵の題にも、そう書いた。
# speaker: narrator
ハサンは、行列の先頭を鉛筆で指した。ハヤブサの頭をした神が、行列を導いている。

::: quiz eg_luxor_valley_of_kings_four_peoples
difficulty: hard
question: 柱の広間の壁に、服も髪も肌の色もちがう人たちが、四人ずつ組になって歩いています。見つけたベルツォーニは「王が連れ帰った捕虜の行列」だと考えました。「門の書」のこの場面に、本当に描かれているのは何でしょう？
answer: 王に貢ぎ物を届けに来た、よその国の使いたちの列
answer: 神ホルスに導かれて、あの世へ向かう、エジプトの人・アジアの人・ヌビアの人・リビアの人
answer: 王の墓を掘るために集められた、外国の職人たちの列
correct: 2
hint: 行列の先頭にいるのは、王ではなく、ハヤブサの頭の神です。
right: 「門の書」の第5時間の、下の段に描かれた場面です。ハヤブサの頭の神ホルスが、四人ずつの組を、あの世へ導いていきます。四つの組は、エジプトの人、アジアの人、ヌビアの人、リビアの人です。そのころのエジプトの人が知っていた、この世のすべての人たちです。同じ段には「一生」という意味の字が書かれていて、どの国の人も、あの世へ迎えられて、あの世の旅をすると考えられていました。字が読めなかったベルツォーニは、図版に「ユダヤ人の行列」「エチオピア人とバビロニア人の捕虜」という題を付けました。
wrong: 描かれているのは、神ホルスに導かれてあの世へ向かう、エジプトの人・アジアの人・ヌビアの人・リビアの人です。そのころのエジプトの人が知っていた、この世のすべての人たちが、あの世へ迎えられると考えられていました。捕虜の行列だと思ったのは、まだ字が読めなかったころのベルツォーニです。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: narrator
    ハサンは記録簿に丸を描いた。今度の丸は、少し大きかった。
- else:
    # speaker: narrator
    ハサンは、行列の先頭の神とうしろの人たちを、鉛筆の線でつないでみせた。
}
# speaker: narrator
# letter: note
捕虜じゃない。みんな、あの世へ行くところだ。エジプト人も、よその国の人も。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_peoples # exhibit_focus: 0 0 1 0.3
彼女は、行列の上に並ぶ字の帯を、端から端までゆっくり眺めた。読めないのは分かっていても、一字ずつ、ていねいに。
{ cond("flag eg_luxor_valley_kv9"):
    # speaker: narrator
    それから、またこちらの手のひらに、指で何か書いた。今度は短くて、二画くらいだった。
    # speaker: narrator
    やっぱり読めない。でも、たぶんいい意味の字だと思う。
- else:
    # speaker: narrator
    それから、こちらの袖を引いた。
    -> eg_luxor_valley_palm ->
    # speaker: narrator
    ハサンは見なかったふりをして、行列の先頭の神を見上げていた。
}

# speaker: narrator
広間から、さらに下へ続く通路に入った。
# speaker: narrator
壁には、ところどころ四角くえぐられた跡があった。絵の途中で、壁がきれいな四角に切り取られているのだ。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_hathor # exhibit_focus: 0.12 0.03 0.36 0.23
残っている壁には、牛の角と太陽の円盤の冠をかぶった女神が描かれていた。女神は王の前に立って、片手で王の手を取っている。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_hathor # exhibit_focus: 0.3 0.3 0.22 0.13
もう片方の手では、首飾りのような物を王に差し出していた。
# speaker: narrator
# letter: note
# term: eg_term_hathor
# term: eg_term_menat
女神ハトホルだ。首飾りはメナトといって、守りのしるし。
# speaker: narrator
# letter: note
# term: eg_term_isis
ベルツォーニは、この絵に「イシスが英雄を迎える」と題を付けた。
# speaker: narrator
彼女は、女神と王がつないだ手を、じっと見ていた。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_hathor # exhibit_focus: 0.38 0.56 0.14 0.13
「手、つないでる」。声は出さずに、彼女の唇がそう動いた。
# speaker: narrator
ラシードが、四角くえぐられた跡の前で、足を止めていた。
# speaker: narrator
ハサンが記録簿に書いて、ラシードに見せた。ラシードはそれを読むと、こちらにも見せてくれた。
# speaker: narrator
# letter: note
# term: eg_term_champollion
シャンポリオン。ヒエログリフの読み方を見つけた男だ。この通路の女神の絵を、壁ごと切り取って持っていった。
# speaker: narrator
# letter: note
今は、パリとフィレンツェの博物館にある。
# speaker: narrator
ラシードは、えぐられた跡の縁を指でなぞるような手つきをした。でも、壁にはさわらなかった。
# speaker: narrator
字が読めなかったベルツォーニは、壁の絵を写して帰った。字が読めたシャンポリオンは、壁を切り取って帰った。
# speaker: narrator
ラシードは、そんなことを考えているような顔をしていた。

# speaker: narrator
通路のいちばん奥に、玄室があった。
# speaker: narrator
# term: eg_term_hippo
# term: eg_term_crocodile
# exhibit: eg_exhibit_luxor_kv17_star_ceiling
丸い天井は、黒に近い青だった。そこに、星座の動物たちが描かれている。カバ、ワニ、ハヤブサの頭の人、牛。
# speaker: narrator
# term: eg_term_falcon
その下の床の真ん中に、何も置かれていない場所があった。
# speaker: narrator
# term: eg_term_alabaster
ハサンが、記録簿に書いた。
# speaker: narrator
# letter: note
# term: eg_term_sarcophagus
王の石棺があった所だ。白いアラバスターの石棺で、光を当てると透けた。
# speaker: narrator
# letter: note
# local_word: eg_luxor_word_belzoni
今はロンドンにある。ベルツォーニが運び出して、縁に自分の名前を彫った。そのNの字が、裏返しだ。
# speaker: narrator
彼女は思わず吹き出しかけて、両手で口を押さえた。ハサンは、記録簿の「静かに」のページを、そっと開いてみせた。
{ cond("done eg_cairo_date_nmec"):
    # speaker: narrator
    彼女はハサンから鉛筆を借りて、記録簿の余白に何か書いた。ハサンはそれを読んでうなずき、こちらにも見せてくれた。
    # speaker: narrator
    # letter: note
    # term: eg_term_ramesses_ii
    ラムセス2世も、ここにいたんですか？
    # speaker: narrator
    # letter: note
    # term: eg_term_mummy
    いた。墓が荒らされたあと、神官たちが、息子のラムセス2世のミイラを父のこの墓に移した。しばらくは親子で一緒だった。
    # speaker: narrator
    # exhibit: eg_exhibit_luxor_kv17_star_ceiling
    彼女は、文明博物館で聞いた話を、ここで確かめたかったのだろう。天井の星座の動物たちを見上げて、小さくうなずいた。
}
# speaker: narrator
玄室の脇に、小さな部屋があった。のぞくと、四方の壁いっぱいに字と絵が書かれている。
# speaker: narrator
壁には、大きな牛の絵があった。体に星をちりばめた牛のおなかを、一人の神が両腕を上げて支えている。
# speaker: narrator
# letter: note
# term: eg_term_heavenly_cow
「天の牝牛の書」。人間が滅ぼされかけた話だ。
# speaker: narrator
# letter: note
# term: eg_term_ra
太陽の神ラーが年をとると、人間たちが言うことを聞かなくなった。ラーは人間を罰するために、娘の女神を送った。
# speaker: narrator
# letter: note
ところが女神は、人を襲うのをやめなかった。

::: quiz eg_luxor_valley_of_kings_red_beer
difficulty: medium
question: 玄室の脇の小部屋の壁いっぱいに、「天の牝牛の書」が書かれています。年老いた太陽神ラーに人間たちが背き、ラーは娘の女神を送って罰させました。ところが女神は、人を襲うのをやめません。ラーは、どうやって女神を止めたでしょう？
answer: ビールに赤い土を混ぜて血に見せ、夜のうちに野にまいて、女神を酔わせた
answer: ナイルの流れを逆にして、女神の行く道を水でふさいだ
answer: 夜を一晩だけ長くして、女神が眠っているあいだに隠れた
correct: 1
hint: 女神は、人の血を求めていました。
right: ラーは、ビールに赤い土を混ぜて血のように見せかけ、夜のうちにそれを野一面にまかせました。朝、女神はそれを見つけて飲み、酔って、おとなしく帰っていきました。人間は救われましたが、ラーは地上を離れ、空の女神ヌトの姿である天の牝牛の背に乗って、天へ去ります。それから、神と人は離れて暮らすことになりました。この話のいちばん完全な写しが、このセティ1世の墓の小部屋にあります。いちばん古い写しは、ツタンカーメンの金張りの厨子の内側に書かれています。
wrong: ラーは、ビールに赤い土を混ぜて血に見せかけ、夜のうちにそれを野にまかせました。女神はそれを飲んで酔い、おとなしく帰っていきました。そのあとラーは、天の牝牛の背に乗って天へ去り、神と人は離れて暮らすことになりました。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: narrator
    ハサンは、記録簿の端に丸を一つ足した。
- else:
    # speaker: narrator
    ハサンは記録簿にジョッキの形を描いて、中を鉛筆で塗りつぶした。赤い色鉛筆は持っていないらしい。
}
# speaker: narrator
# letter: note
# term: eg_term_beer
ビールのおかげで、人間は助かった。
# speaker: narrator
ラシードが、ハサンの鉛筆を借りて、その下に書き足した。
# speaker: narrator
# letter: note
乾杯するのに、これ以上の理由はない。
# speaker: narrator
彼女は二人が書いた行を見比べて、声を出さずに、おなかを抱えて笑った。
# speaker: narrator
それから、牛のおなかを支える神の絵を、もう一度見上げた。
# speaker: narrator
その神は、天へ去っていくラーを乗せた牛を、下からずっと支えている。
# speaker: heroine
# emotion: serious
……
# speaker: narrator
彼女は何か言いかけて、口をつぐんだ。お墓の中では、言わないことにしたらしい。

# speaker: narrator
玄室の奥の床には、さらに下へ続く暗い穴があった。柵がしてあって、その先には入れない。
# speaker: narrator
ハサンが、記録簿に少し長く書いた。
# speaker: narrator
# letter: note
トンネルだ。玄室の下を通って、さらに奥へ百七十四メートル続いてる。
# speaker: narrator
# letter: note
その先に宝の部屋があると、何十年も思われてた。でも、最後まで掘ってみたら、何もなかった。
# speaker: narrator
# letter: note
いちばん奥の階段の最後の一段は、半分だけ彫ってある。王が死んで、工事が止まったらしい。
# speaker: narrator
ハサンは一度鉛筆を止めてから、もう一行書いた。
# speaker: narrator
# letter: note
トンネルの途中の、扉の柱に字が書いてあった。「扉の柱を上げよ。通路を広げよ」。
# speaker: narrator
ラシードは、その一行を長いこと見ていた。
# speaker: narrator
王の名前でも、神の名前でもない。工事の現場にいた誰かが、次に来る誰かのために書いた、仕事の指示だ。
# speaker: narrator
ラシードは、柵の向こうの暗がりに向かって、帽子を少し持ち上げてあいさつした。
# speaker: narrator
ハサンが、記録簿を閉じた。

# speaker: narrator
長い階段を上って、外に出た。谷の日ざしがまぶしい。
{ cond("not flag eg_luxor_valley_kv9"):
    # speaker: heroine
    # emotion: smile
    ……ぷはっ。もう声を出してもいいんだよね？
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    すごかった。浮き上がって見える壁も、星の天井も。……ビールで人間が助かる話まであるなんて
    # speaker: heroine
    # emotion: teasing
    ……さっき手のひらに書いた字、読めなかったでしょ
    # speaker: heroine
    # emotion: teasing
    いいの。ヒエログリフと同じだよ。読めなくても、ちゃんと書いてあるんだから
}
-> END

// 噛み合いの選択（# profile:）：彼女がこちらの手のひらに指で字を書く。どの道でも1回だけ呼ぶ：ラムセス6世の墓の玄室（eg_luxor_valley_kv9）、
// ラムセス6世の墓に入らない道では、セティ1世の墓の門の書の世界の人々の前（eg_luxor_valley_kv17）。前と後ろの一行は、呼ぶ側に書く。
// 何と書いたかは、本筋の終わりに関係の段階で少しだけ明かす。
=== eg_luxor_valley_palm ===
# speaker: narrator
声は出さずに、身ぶりで「手のひらを上に向けて」と伝えてくる。
# speaker: narrator
手を差し出すと、彼女は人さし指で、こちらの手のひらに字を書きはじめた。
# speaker: narrator
一画、二画、三画。くすぐったいばかりで、何の字なのか、さっぱり分からない。
# speaker: narrator
書き終えると、彼女は首をかしげて、こちらの顔をのぞきこんだ。「読めた？」と目で聞いている。
* [「もう一回書いて」と、手のひらを差し出す # option: palm_again]
    # profile: attentive
    { romance_result == "negative":
        # speaker: narrator
        彼女は少しむっとした顔で、さっきより速く書いた。これでは、ますます読めない。
        # speaker: narrator
        最後に、手のひらをぺちんとたたかれた。
    - else:
        # speaker: narrator
        彼女は、もう一度ゆっくり書いてくれた。さっきよりていねいに、一画ずつ、こちらの目を見ながら。
        # speaker: narrator
        それでも、読めなかった。読めないまま、手のひらだけが熱くなった。
    }
* [彼女の手を取って、その手のひらに字を書き返す # option: palm_back]
    # profile: bold
    { romance_result == "negative":
        # speaker: narrator
        彼女はくすぐったそうに手を引っこめて、こちらをにらんだ。「声を出せないお墓の中で、ずるい」という顔だった。
    - else:
        # speaker: narrator
        彼女の手のひらに、字を一文字だけ書いた。
        # speaker: narrator
        彼女は目を丸くしてから、口を押さえて肩をふるわせた。声を出さずに笑うのは、難しいらしい。
    }
* [分かったふりをして、深くうなずく # option: palm_nod]
    # profile: playful
    { romance_result == "negative":
        # speaker: narrator
        彼女は「ぜったい読めてないでしょ」という目で、こちらをじっと見た。それから、そっぽを向いた。
    - else:
        # speaker: narrator
        彼女はうたがわしそうに目を細めてから、こちらの手のひらに、大きく「？」と書いた。
        # speaker: narrator
        今度の字は、ちゃんと読めた。
    }
-
->->
