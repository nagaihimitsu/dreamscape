INCLUDE modules.ink
-> DONE

// ルクソールの差し込み（2026-11-30、REWRITE_20261130 8章「突飛な人物」）。突飛な人物のうち、ボスとアメリカ人の場面をここに置く。
// 盗掘の泥棒と刑事の通し線（W7 の eg_cairo_inserts_caper.ink・eg_luxor_inserts_caper.ink）と、同じ場所・同じ時点にしない。
// 二人とも、出るのはこの場面だけ。前後には普通の人の場面が来る（ボスの後はユースフの到着、アメリカ人の後はカルナックのアブドゥ）。
//
// ───── 南行きの寝台列車の朝「日の出の段取り」（ボス）
// 時点：ルクソールへ初めて着く朝の、ロゴの前（# at: arrive luxor・# priority: -2）。まだ列車の中。
// 初めての出発（eg_cairo_depart_first）を見た後、一度だけ。行き来の2回目からの到着（eg_luxor_arrive_again、-1）とは番を分けた。
// 初めての南行きの朝なので、席のフラグ（eg_cairo_train_class_*）は、この回の席を表す（eg_cairo_depart.ink の頭のコメント）。
// 座席の列車にはラウンジ車がないので、どの席でも同じになるよう、車両の端の扉の窓（デッキ）を舞台にした。
// 人物：ドン（74、男。架空。国は言わない。本名を言わない）。名乗るのは「ドン」だけ。クリーム色の三つ揃い（一晩でしわになった）、
//   襟にしおれかけた赤いカーネーション、自分の折りたたみの腰掛け。オレンジを小刀で、皮を一本の帯のまま剥く。
//   声は低く小さい。「大きな声を出すのは、小物だ」と本人が決めているので、まわりが身を乗り出して聞く。
//   オマージュの目くばせ（カーネーション・オレンジ・ささやく声・「断れない申し出」・ファミリー）。作品の人物を本人としては出さない。筋も写さない。
//   （インド編との重なりを避けた：審判にする拍は gt_jaipur_city_palace.ink、口の中の飴と老人が役を振る形は gt_agra_agra_fort.ink の大佐にある。
//    猫の置物は W7 の「呪いの猫」と取り違えるので使わない。2026-11-30 の点検）
//   欲しいもの：起きたことは何でも「わたしが段取りした」ことにすること。今朝は、妻にナイルの朝を、いちばんいい窓で見せること。
//   弱さ：ひざが悪く、立つのに手すりが要る。人に借りを作らせたがり、自分は返させない。
// エレナ（71、女。架空。ドンの妻。普通の人）：予約も切符も、全部自分でした人。夫の「段取りした」を一度も打ち消さない。
// 筋（反転の型は 10「相手の計画が成功しすぎて困る」に近い。言い張りが、日の出まで通ってしまう）：
//   1 デッキの窓は、ドンが「ゆうべ段取りした」縄張り。彼女は朝日を見に、自分から主人公を起こしてきた。
//   2 ドンは「日の出も、わたしの合図で出る」と言い、片手を上げて待つ。日はなかなか出ない。
//      サミールが通りかかって「少し遅れております。予定のうちです」。ドンは「列車も、日に合わせて遅らせた」と言い張りを広げる。
//      （サミールは二言だけ。彼女に裁かせない）
//   3 ドンが手を下ろした、ちょうどその時に、丘のふちから日が出る。偶然か、毎朝の空を見てきた人の目か、地の文は決めない。言い張りは通る。
//   4 ドンの本気の場面：日が出ると、ドンは手すりをつかんで立ち、腰掛けを黙ってエレナに譲り、肩に手を置いて一緒に窓を見る。
//   5 ドンの「断れない申し出」（ルクソールの段取りを、全部わたしの者に）を、彼女が自分で断る（彼女の見せ場）。
//      ボスの理屈では、断られた側が借りを負う。
//   6 「この娘の、何だ」への主人公の答えで、結末が分かれる。
//      companion：借りは残る。ドンは剥いたオレンジを置いていく。「返す日が来たら、こちらから行く」。
//      family   ：「ファミリーに、貸し借りはない」。借りは帳消し。ドンが主人公の両肩をつかんで、ファミリーとして迎える。彼女はうろたえる。
//      look_at_her：彼女が「わたしが決めて連れてきた人です」と答える。ドンは「では、あんたが、この旅のドンだ」と、襟のカーネーションを彼女に渡す。
//   7 ホームで、手書きの「DON」の紙を持った男が二人を迎える。誰なのかは言わない（正体を明かす反転にしない）。
// 宗教・国・人種の型の笑いにしない。エジプトの人を悪役にしない（ホームの迎えの男は、ただ紙を持って立っている）。
// 事実は言わない（# sources: none）。列車が遅れることがあるのは、サミールの口ぐせとして南行きの場面と同じ。時刻は言わない。
=== eg_luxor_train_don ===
# scene: talk
# title: 日の出の段取り
# at: arrive luxor
# priority: -2
# when: seen eg_cairo_depart_first
# person: eg_luxor_don
# person: eg_luxor_don_wife
# sources: none
# background: eg_bg_cairo_night_train
# ambience: eg_amb_night_train
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: narrator
    まだ暗いうちに、肩を軽くつつかれた。となりの座席で、{heroine_name}がもう上着を着ていた。
- else:
    # speaker: narrator
    まだ暗いうちに、個室の扉が二度、そっとたたかれた。サミールではなかった。扉の向こうで、{heroine_name}がもう上着を着ていた。
}
# speaker: heroine
# emotion: teasing
起きて。朝日、見に行こう。車両の端の扉に、大きい窓があるの。昨日の夜、見つけておいた
# speaker: narrator
揺れる通路を、手すりを伝って歩いた。車両の端のデッキに出ると、扉の窓が、うっすらと青くなりはじめていた。
# speaker: narrator
その窓の前に、先客がいた。
# speaker: narrator
クリーム色の三つ揃いの老人が、自分で持ちこんだらしい折りたたみの腰掛けに座っていた。上着は一晩でしわになっているのに、ネクタイだけは、きちんと結んである。襟には、しおれかけた赤いカーネーション。
# speaker: narrator
老人は、ひざの上でオレンジを剥いていた。小さな刃物を親指で回すと、皮が切れずに、一本の帯になって垂れていく。
# speaker: eg_luxor_don
# unnamed
朝日かね
# speaker: narrator
聞き取れないほど、低く小さな声だった。{heroine_name}が思わず一歩、身を乗り出した。
# speaker: heroine
# reaction: heroine,surprised,question
あ、はい。……ここの窓から、見られるかなって
# speaker: eg_luxor_don
# unnamed
この窓は、今朝は、わたしのだ。ゆうべのうちに、段取りしてある
# speaker: heroine
……どなたと、ですか
# speaker: eg_luxor_don
# unnamed
窓と
# speaker: heroine
# reaction: heroine,exasperated,sweat
窓と……
# speaker: narrator
皮の帯が、床に届いた。老人は、それを一度も切らずに剥き終えた。
# speaker: eg_luxor_don
# cutin: name
ドンと呼びなさい。名前は、要らん
# speaker: heroine
あの……もう少し、大きい声で話していただけると
# speaker: eg_luxor_don
大きな声を出すのは、小物だ。聞きたい者が、寄ってくればいい
# speaker: narrator
寄らないと聞こえないので、寄った。ドンは、それで満足そうだった。
# speaker: eg_luxor_don
窓は、譲ってもいい。……そのかわり、いつか、一つ頼みを聞いてもらう。その日まで、借りは預かっておく
# speaker: heroine
# emotion: worried
……借り、ですか
# speaker: narrator
{heroine_name}は窓とドンを見比べて、立つ場所を窓の端に決めた。窓のガラスの、ドンの頭が映っていない所だった。
# speaker: heroine
# emotion: teasing
わたし、窓の端っこを、勝手に見てるだけです。譲ってもらってないので、借りもなしです
# speaker: eg_luxor_don
……端も、わたしの段取りのうちだ
# speaker: narrator
通路の扉が開いて、カーディガンを羽織った女の人が入ってきた。ドンと同じくらいの年で、手には魔法瓶を二本さげている。
# speaker: eg_luxor_don_wife
# cutin: name
エレナです。この人の、家内です。……おはよう。また、窓を自分のものにしてるのね
# speaker: eg_luxor_don
今朝の日の出も、わたしが段取りした
# speaker: eg_luxor_don_wife
はいはい
# speaker: narrator
エレナは魔法瓶のふたにお茶を注いで、ドンに一つ、{heroine_name}に一つ、こちらに一つ渡した。ドンは剥いたオレンジを房に割って、エレナの手のひらにだけ載せた。
# speaker: narrator
ドンが、片手を上げた。指をそろえて、窓の外の、まだ暗い丘の方へ。
# speaker: eg_luxor_don
わたしが、この手を下ろしたら、日が出る
# speaker: heroine
# reaction: heroine,surprised,sweat
……出るんですか
# speaker: eg_luxor_don
出る
# speaker: narrator
窓の外は、青いままだった。畑と、用水路と、低い家並みが、ゆっくり流れていく。
# speaker: narrator
ドンの手は、上がったままだった。しばらくすると、少し震えはじめた。
# speaker: eg_luxor_don_wife
あなた、腕
# speaker: eg_luxor_don
日が、少し遅れている
# speaker: narrator
# se: door_knock
デッキの扉が、二度たたかれた。制服のサミールが、盆に紅茶のコップをのせて顔を出す。
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: eg_samir
    # cutin: name
    寝台車の乗務員のサミールです。こちらの車両まで、お茶を配っております。……少し、遅れております。ご心配なく。遅れるのも、予定のうちです
- else:
    # speaker: eg_samir
    おはようございます。……少し、遅れております。ご心配なく。遅れるのも、予定のうちです
}
# speaker: eg_luxor_don
知っている。列車も、日に合わせて、わたしが遅らせた。着くのが早すぎると、日が出る前に降ろされるのでね
# speaker: eg_samir
……さようでございますか
# speaker: narrator
サミールは、上がったままのドンの手を見て、それから窓の外を見て、盆を持ったまま、黙ってそこに立った。紅茶を配るのを、やめていた。
# speaker: narrator
誰も、何も言わなかった。列車の継ぎ目の音だけが、規則正しく続いた。{heroine_name}も、いつの間にか、ドンの手のほうを見ていた。
# speaker: narrator
ドンの指先が、すっと下りた。
# speaker: narrator
畑の向こうの低い丘のふちが、細く光った。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……出た
# speaker: eg_samir
……出ました
# speaker: narrator
光が、窓いっぱいに広がっていった。畑が、一枚ずつ、順に明るくなる。用水路の水が細く光り、どこかの家の屋根で、鳩が飛び立った。
# speaker: narrator
偶然だったのか、毎朝の空を見てきた人の目だったのか、こちらには分からなかった。ドンは、何も説明しなかった。
# speaker: narrator
ドンが、手すりをつかんで、ゆっくり立ち上がった。ひざが、一度だけ、きしむように止まった。
# speaker: narrator
立ち上がると、ドンは何も言わずに腰掛けをエレナの方へ押した。エレナも、何も言わずに座った。
# speaker: narrator
ドンは手すりと、エレナの肩に、片手ずつを置いて立っていた。上げていた手より、ずっと力が入っていた。
# speaker: eg_luxor_don
……見えるか
# speaker: eg_luxor_don_wife
見えるわ
# speaker: narrator
それきり、二人は何も言わなかった。サミールが、音を立てないように一礼して、紅茶の盆を次の車両へ運んでいった。
# speaker: narrator
しばらくして、ドンが咳ばらいをした。また、聞き取れないほどの小さな声に戻っていた。
# speaker: eg_luxor_don
ルクソールは、初めてかね
# speaker: heroine
はい。二人とも
# speaker: eg_luxor_don
では、向こうの段取りも、わたしの者に任せなさい。馬車も、船も、気球も。駅に着いたら、もう話はついている
# speaker: eg_luxor_don
断れない申し出、というやつだ
# speaker: narrator
{heroine_name}は、魔法瓶のふたを両手で持ったまま、少しだけ背を伸ばした。今度は、身を乗り出さなかった。
# speaker: heroine
# emotion: serious
ありがとうございます。……でも、お断りします
# speaker: heroine
ルクソール、初めてなので。迷うのも、自分たちで迷ってみたいんです
# speaker: narrator
デッキの床が、がたん、と一度揺れた。ドンは、窓から目を離して、ゆっくり{heroine_name}の方を向いた。
# speaker: eg_luxor_don
……断ったな
# speaker: heroine
はい
# speaker: eg_luxor_don
日の出を、段取りした男の申し出を
# speaker: eg_luxor_don_wife
あなた、ゆうべ、サミールさんにも断られてたじゃない。卵の焼き方で
# speaker: eg_luxor_don
あれは、数に入らん
# speaker: eg_luxor_don
いいだろう。断られたのなら、借りは、こちらにできた。ドンは、借りを忘れん
# speaker: heroine
# reaction: heroine,surprised,question
え。そういう決まりなんですか
# speaker: eg_luxor_don
わたしの決まりだ
# speaker: narrator
ドンの目が、今度はこちらを向いた。
# speaker: eg_luxor_don
で、おまえさん。……この娘の、何だ
* [「旅の連れです」 # option: companion]
    # speaker: eg_luxor_don
    連れ、か。連れは、選んで連れてくるものだ。……大事にしなさい
    # speaker: heroine
    # emotion: smile
    ……はい。選んで、来ました
    -> platform_companion
* [「ファミリーです」 # option: family]
    # rel: spark +1
    -> platform_family
* [黙って、彼女の方を見る # option: look_at_her]
    # rel: trust +1
    # speaker: heroine
    # emotion: teasing
    わたしに答えさせるんだ。……いいよ
    # speaker: heroine
    わたしが、決めて連れてきた人です
    -> platform_her

= platform_companion
# speaker: narrator
# se: whistle
列車が速度を落とした。窓の外に、低い家並みと、ヤシの木と、駅のホームが流れこんでくる。
# speaker: narrator
ドンは、剥いたオレンジの残りを、皮の帯で包みなおして、窓の桟に置いた。
# speaker: eg_luxor_don
借りの、利子だ。元の借りは、そのうち返す。返す日が来たら、こちらから行く
-> platform

= platform_family
# speaker: eg_luxor_don
……ファミリー
# speaker: narrator
ドンは、手すりから手を離した。それから、ひざをきしませながら一歩前に出て、こちらの両肩を、両手でがっしりとつかんだ。思っていたより、ずっと強い手だった。
# speaker: eg_luxor_don
では、話は別だ。ファミリーに、貸し借りはない。さっきの借りは、帳消しにする
# speaker: heroine
# reaction: heroine,shy,blush
ちょ……っと待って。わたしの断った分、どこに行ったんですか
# speaker: eg_luxor_don
ファミリーの中に、消えた
# speaker: eg_luxor_don_wife
よかったわね。この人、それ、いちばん好きな言葉なの。……一日に三回は言うわよ。覚悟して
# speaker: narrator
# se: whistle
列車が速度を落とした。窓の外に、低い家並みと、ヤシの木と、駅のホームが流れこんでくる。
# speaker: heroine
# emotion: teasing
……あとで、ちゃんと話そうね。わたしたちのファミリーのこと
-> platform

= platform_her
# speaker: eg_luxor_don
……あんたが、決めたのか
# speaker: narrator
ドンは、しばらく{heroine_name}を見ていた。それから、襟のしおれかけたカーネーションを抜いて、彼女の上着の胸のボタン穴に差しこんだ。
# speaker: eg_luxor_don
では、この旅のドンは、あんただ。わたしは、ルクソールでは隠居する
# speaker: heroine
# reaction: heroine,surprised,sweat
え、あの、これ、返さなくていいんですか
# speaker: eg_luxor_don
ドンは、物を返さん。借りは別だがね
# speaker: narrator
# se: whistle
列車が速度を落とした。窓の外に、低い家並みと、ヤシの木と、駅のホームが流れこんでくる。
# speaker: narrator
{heroine_name}は、胸の赤い花を見下ろして、それからこちらを見て、困ったように笑った。
-> platform

= platform
# speaker: narrator
ホームの柱のそばに、男が一人立っていた。厚紙に、黒いペンで大きく「DON」と書いて、胸の前に掲げている。
# speaker: heroine
# reaction: heroine,surprised,exclamation
……ほんとに、迎えが来てる
# speaker: narrator
男が誰なのかは、分からなかった。宿の迎えの人にも見えたし、そうでないようにも見えた。ドンは何も説明しなかった。
# speaker: narrator
エレナが魔法瓶を二本さげ、ドンが腰掛けをたたんだ。
# speaker: eg_luxor_don_wife
よい旅を。……その人、段取りのことだけは、嘘をつかないのよ
# speaker: narrator
扉が開くと、ドンは手すりをつかんで一段ずつホームへ降り、厚紙の男に、ゆっくりうなずいた。男も、うなずき返した。
# speaker: heroine
# emotion: smile
……本物、だったのかな
# speaker: heroine
# emotion: teasing
少なくとも、日の出は、時間どおりだったね
-> END

// ───── カルナックの入口の券の後「ふたつのカルナック」（アメリカ人）
// 時点：カルナックの入場料を払った後、入る前（# at: ticket luxor_karnak・# priority: -1）。初めての一度だけ（# repeat: を書かない）。
// 本筋（アブドゥ、eg_luxor_karnak.ink。ほかの書き手の持ち物）の前の寄り道。本筋の中身（スカラベ・オベリスク・隠し場所）には触れない。
// 人物：デューク（自称。本名デール・プルーイット。61、男。架空）。アメリカ、イリノイ州の南の村カルナック（人口430：2020年の国勢調査）の
//   大豆とトウモロコシの農家。出発の空港で買った、値札のついたままのカウボーイの帽子と、新しいブーツ。
//   考え（最初から本人が言う。隠した本音ではない）：「外国の人は、アメリカ人に会ったら、アメリカ人を見たい。だから、ちゃんとやる」。
//   大げさなのは、本人が演じている「アメリカ人」の姿で、国を笑うのではない。笑いは、この人の思い込みと、ものさしのずれから出す。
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
# speaker: narrator
帽子のつばの横で、値札が風に揺れていた。
# speaker: eg_luxor_duke
# unnamed
ハウディ！
# speaker: heroine
# reaction: heroine,surprised,sweat
……は、ハウディ
# speaker: eg_luxor_duke
# cutin: name
デュークだ。デューク・プルーイット。……本名はデールだが、国の外ではデュークで通してる。そのほうが、らしいだろう？
# speaker: heroine
らしい、ですか
# speaker: eg_luxor_duke
外国の人は、アメリカ人に会ったら、アメリカ人を見たいはずだ。だから、ちゃんとやる。帽子もブーツも、出発の空港で買った
# speaker: heroine
# emotion: teasing
……値札、ついたままです
# speaker: eg_luxor_duke
それも込みで、アメリカだ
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
カイロにも寄ってきた。向こうの人は、カイロの言い方を間違えてたな。ケイロだ。うちの郡では、ケイロ
# speaker: heroine
# emotion: teasing
……向こうのほうが、先なんじゃないでしょうか
# speaker: eg_luxor_duke
先に住んだほうが正しいとは、限らない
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
デュークは、ゆっくり帽子を取った。値札が、指にからまった。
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
