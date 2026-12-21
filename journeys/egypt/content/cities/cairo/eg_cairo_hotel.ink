INCLUDE modules.ink
-> DONE

// カイロの宿の場所のファイル：到着（旅のオープニング）と、その続きの夜のハーン・ハリーリの露店、
// 宿の場面（手紙を初めて読む夜・サイードのパンの朝3つ・ルクソールから戻った後の捜査会議・すり替えの朝）、
// 告白の答えを待つ後の朝・エピローグ・彼女の返事のデート。出発（南行きの夜行列車）とカイロへ戻った朝は eg_cairo_depart.ink。
// 2026-12-20 に本筋を簡単にした（舟は二艘で一組。上り舟＝彼女の舟、下り舟＝ルクソールの船長の舟）。筋は authoring/PLAN.md の「2026-12-20」。
// 宿・宿の支配人・ハーゼム・ラシード・サイード・アドリーは架空。


// ───── 到着。カイロに着いた時点の場面（# at: arrive cairo・# priority: +1。都市の名前の絵の後に出る）。旅の最初の場面で、必ず通る。
// 1日目の前の晩（ゲームの時計は、到着の後の9:00から）。空港からの道 → 宿の前で、ハーゼムが「カイロ一の案内人」を名乗る
// → 夜のハーン・ハリーリへ誘われる。露店と値切りは、続きの差しこみ eg_cairo_arrival_stall（払えることを頭の when で保証する）。
// ハーゼムは、まだ祖母の手紙を知らない（手紙が見つかるのは1日目。宿の最初の夜に駆けこむ）。
// 行き来の決まり（ルクソールへは夜の寝台で一晩、いつでも戻れる）を、ここで一度だけ渡す。
// 主人公の3択はどれも正解にしない。どれでも、行くと決めるのは彼女（段階1→2の小さな一歩）。
=== eg_cairo_arrival ===
# scene
# at: arrive cairo
# priority: +1
# person: eg_hazem
# background: eg_bg_cairo_hotel
# ambience: eg_amb_tahrir_traffic
# speaker: narrator
# se: car_horn
空港から乗ったタクシーは、宿の手前の角を曲がるまで、ずっとクラクションを鳴らしていた。
# speaker: narrator
# term: eg_term_downtown
宿は、ダウンタウンにある古い建物だった。ビルとビルの間の細い空に、夕焼けの桃色が少しだけ残っている。
# speaker: narrator
車を降りると、宿の入口の段に、アイロンのきいたシャツを着た青年が座っていた。
# speaker: narrator
彼は立ち上がるより先に、こちらへ名刺を差し出してきた。
# speaker: eg_hazem
# unnamed
# local_word: eg_cairo_word_ahlan_wa_sahlan
アハラン・ワ・サハラン！　ようこそ、カイロへ。荷物は二つだね。二人で二つ。いい旅になるよ
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_arrival_005
あ……こんばんは
# speaker: eg_hazem
# cutin: name
ぼくはハーゼム。カイロ一の案内人だよ。名刺をどうぞ
# speaker: narrator
# photo: eg_album_c002 # photo_caption: 名刺に手書きで足された「カイロ一の」
名刺には、英語とアラビア語で「ハーゼム観光　代表」と印刷してある。
# speaker: narrator
その上に、ボールペンの手書きで「カイロ一の」と書き足してあった。
# speaker: heroine
# emotion: smile
「カイロ一」のところだけ、手書きなんですね
# speaker: eg_hazem
今日の名刺はね。名刺はしょっちゅう作り直してるんだ。次のは、まだ印刷してない
# speaker: narrator
宿の扉が開いて、黒い上着の男の人が顔を出した。胸の名札に「支配人」と書いてある。
# speaker: eg_cairo_hotel_manager
ハーゼムさん。うちの玄関で客引きをされては困ります……
# speaker: eg_hazem
客引きじゃないよ。歓迎してるんだ。お客さんがカイロで最初に会うのがぼくなら、カイロの印象がよくなるだろう？
# speaker: eg_cairo_hotel_manager
# cutin: name
お客さま、ようこそお越しくださいました。お部屋のご用意はできております。この方のことは、どうぞお気になさらずに
# speaker: narrator
支配人は二人の荷物を受け取ると、ハーゼムとは目を合わせずに、中へ運んでいった。こういうことには慣れているようだった。
# speaker: eg_hazem
カイロは、ナイル川をはさんだ町だよ。川の西の砂漠の入口に、ギザのピラミッド。東には、千年前のモスクが残る古い町と、市場
# speaker: eg_hazem
この宿があるダウンタウンは、その間。近い所へは歩いて、遠い所へはタクシーか地下鉄で行ける
# speaker: heroine
# emotion: smile
西がピラミッドで、東が古い町。……覚えやすいね
# speaker: eg_hazem
今夜は、ハーン・ハリーリに行こう。夜中まで灯りがついている市場なんだ。カイロの最初の夜は、あそこに行くって決まってる
# speaker: eg_hazem
今夜の案内は、ただでいいよ。明日からは、払える分だけ払ってくれればいい
# speaker: eg_hazem
# term: eg_term_sleeper
それから、ルクソールの案内もできるよ。カイロから夜の寝台列車に乗れば、ひと晩で着く
# speaker: eg_hazem
行ったあと、またカイロに戻ってくることもできる。カイロとルクソールは、行ったり来たりして楽しむのがいちばんだよ
# speaker: narrator
{heroine_name}は名刺とハーゼムの顔を見比べてから、こちらを見た。
* [「この人、怪しくない？」と小声で聞く # option: suspicious]
    # speaker: heroine
    # emotion: teasing
    わたしも、ちょっと思った。「カイロ一」が手書きだし
    # speaker: heroine
    # emotion: smile
    でも、夜の市場は見てみたいな。人の多い所だけなら、大丈夫だと思う。疲れたら、すぐに帰ろうって言うね
    -> go
* [「行ってみようか」 # option: lets_go]
    # speaker: heroine
    # reaction: heroine,happy,music
    うん、行こう。ふふ、着いたばっかりなのにね
    # speaker: heroine
    でも、疲れたらすぐに帰ろうって言うね。わたし、言うときはちゃんと言うから
    -> go
* [黙って、彼女の答えを待つ # option: her_call]
    # speaker: heroine
    # emotion: shy
    わたしが決めていいの？　……じゃあ、行きたい
    # speaker: heroine
    # emotion: smile
    夜の市場って、写真でしか見たことがないの。ずっと行ってみたかったんだ
    -> go
= go
# speaker: eg_hazem
決まりだね。タクシーは呼ばないよ。カイロの街は、歩いてこそ分かるんだ
# speaker: narrator
三十分後、三人は結局タクシーに乗っていた。ハーゼムは、どの道を通るかで、最後まで運転手と言い争っていた。
-> END

// ───── 到着の続き：夜のハーン・ハリーリの露店（# at: arrive cairo・+2。払えることを頭の when で保証する）。
// 彼女が、樹脂の土産の中から本物の縄の舟（上り舟）を見つけ、生まれて初めて値切って買う（ミニゲーム boat_haggle）。
// アドリーの一言で、舟が二艘で一組だったこと・もう一艘（下り舟）はルクソールの船長が買ったことを置く。ハーゼムは舟を見ようとしない（自分が売った舟だから）。
=== eg_cairo_arrival_stall ===
# scene
# at: arrive cairo
# priority: +2
# when: money >= 400
# person: eg_adly
# background: eg_bg_cairo_khan_el_khalili
# ambience: eg_amb_old_street
# speaker: narrator
# photo: eg_album_c004 # photo_caption: 路地の天井に下がる、何百ものランタン
夜のハーン・ハリーリは、昼間よりも明るかった。路地の天井から、色ガラスのランタンが何百も下がっている。
# speaker: narrator
どこかで真鍮を打つ音がして、カルダモンの入ったコーヒーの匂いがする。
# speaker: narrator
ハーゼムは歩きながら、ずっと何か説明していた。話の半分くらいは、たぶん本当だろう。
# speaker: heroine
# emotion: happy
ねえ、見て。足もとに落ちたランタンの影が、全部ちがう模様になってる
# speaker: eg_hazem
それ、ぼくが今から説明しようとしてたんだよ
# speaker: heroine
# emotion: teasing
ふふ。じゃあ、わたしが先に言っちゃったね
# speaker: narrator
# term: eg_term_scarab
角を曲がった所に、小さな露店があった。真鍮の皿、ガラスの香水瓶、樹脂のピラミッド、緑のスカラベが並んでいる。
# speaker: narrator
店の奥の椅子に座っていた太った男が、こちらに手を上げた。
# speaker: eg_adly
# cutin: name
いらっしゃい。うちの品物は、毎晩全部売れて、棚が空っぽになるんだ
# speaker: eg_adly
……おや、ハーゼムじゃないか。今夜はお客さんを連れてるのか
# speaker: eg_hazem
……仕事中なんだよ、アドリー
# speaker: narrator
# photo: eg_album_c005 # photo_caption: 露店の主人と、そっぽを向くハーゼム
ハーゼムは、隣の店のランタンを急に熱心に見はじめた。
# speaker: narrator
{heroine_name}は、店先の真ん中で立ち止まっていた。
# speaker: narrator
# photo: eg_album_c006 # photo_caption: 樹脂のピラミッドに囲まれた、一艘の木の舟
樹脂のピラミッドが並ぶ中に、木の舟が一艘だけ置いてある。手のひらに乗るくらいの大きさで、白い帆を高く上げていた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_arrival_002
あ……
# speaker: heroine
見て。この舟だけ、帆を張る綱に本物の縄が使ってある
# speaker: narrator
言われてみると、ほかのお土産の舟は、綱が帆に絵で描いてあるだけだった。
# speaker: narrator
# photo: eg_album_c007 # photo_caption: 本物の縄の綱と、舳先に描かれた目
この舟だけは、髪の毛ほどの細い縄が、帆柱から舳先までしっかり張ってある。結び目も、ちゃんと小さく作ってあった。
# speaker: heroine
それに、舳先に目が描いてある。なんだか、こっちを見てるみたい
# speaker: eg_adly
お目が高いね。それは、ある工房で手彫りした舟なんだ。その工房の舟の中でも、いちばんの出来だよ。だから、店先に飾ってるのさ
# speaker: eg_adly
# local_word: eg_cairo_word_kam
# term: eg_term_pound
カーム？　いくらか聞きたいって顔だね。……六百ポンドだよ
# speaker: narrator
{heroine_name}は舟を手に取ってから、こちらに小声で話しかけてきた。
# speaker: heroine
# emotion: worried
# term: eg_term_haggling
ねえ。値切るのって、失礼にならないのかな
# speaker: eg_hazem
ここでは、値切らないほうが失礼なんだ。値段は、店の人と話して決めるものだからね
# speaker: eg_hazem
黙って言い値で払うのは、話しかけられて返事をしないのと同じだよ
# speaker: narrator
ハーゼムはそれだけ言うと、また隣の店のランタンの方を向いた。舟の方は見ようとしない。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_arrival_stall_006
……やってみたい
# speaker: heroine
ちょっと怖いけどね。わたし、値切ったことが一回もないの。……隣で、アドリーさんの顔を見ててくれる？
# speaker: narrator
# minigame: boat_haggle auto rope_deal
アドリーは腕を組んで、目を細めた。その目が、ときどき舟の帆の結び目の方へ動く。
* [値切り：アドリーが結び目を見たときに、彼女が本物の縄の話をした。三百ポンドまで下がった # option: rope_deal]
    # money: -300
    # item: eg_cairo_up_boat
    # set: eg_cairo_haggled
    # speaker: eg_adly
    本物の縄に気づくお客さんには、かなわないな。……三百ポンド。おれの負けだ
    -> bought
* [値切り：何度かうまくいかなかったが、二人で粘って四百ポンドまで下げた # option: ground_deal]
    # money: -400
    # item: eg_cairo_up_boat
    # set: eg_cairo_haggled
    # speaker: eg_adly
    粘るねえ。……四百ポンド。それより下げたら、舟がかわいそうだ
    -> bought
* [値切り：彼女に任せると、小さな声のまま一人で三百五十ポンドまで下げた # option: her_own_deal]
    # money: -350
    # item: eg_cairo_up_boat
    # set: eg_cairo_haggled
    # speaker: eg_adly
    ……三百五十ポンド。値切るときは、小さい声のほうが効くんだ。覚えておきな
    -> bought
= bought
# speaker: eg_adly
# local_word: eg_cairo_word_khalas
ハラース。これで決まりだ
# speaker: narrator
# item_show: eg_cairo_up_boat
アドリーが舟を古い新聞で包もうとすると、{heroine_name}は首を振って、包まないまま両手で受け取った。
# speaker: heroine
# reaction: heroine,happy,sparkle
# photo: eg_album_c010 # photo_caption: 包まずに、両手で受け取った舟
……買えた。わたし、自分で値切って買えたよ
# speaker: eg_adly
その工房の舟は、二艘で一組だったんだ。帆を下ろしたほうは、先週、ルクソールの船長が買っていったよ。……うちは、品物が全部売れる店だからな
# speaker: narrator
# photo: eg_album_c011 # photo_caption: 舟の話に、びくっとしたハーゼム
アドリーがそう言ったとき、ランタンを見ていたハーゼムが、一瞬びくっとした。
# speaker: narrator
# photo: eg_album_c012 # photo_caption: 初めて値切って買った舟
{heroine_name}は舟をランタンの下にかざして、携帯で写真を一枚撮った。そのまま、もう何か文字を打っている。
# speaker: heroine
# emotion: shy
SNSに載せちゃった。「初めて値切って買った舟」って。……記念だから
# speaker: narrator
宿へ戻る道で、ハーゼムは珍しく黙っていた。宿の入口の段まで来て、ようやくこちらを振り返った。
# speaker: eg_hazem
いい舟を選んだね。……本当に、いい目をしてるよ
# speaker: eg_hazem
明日も来るよ。案内が必要なら連絡して。電話番号は名刺に書いてあるから
# speaker: narrator
# photo: eg_album_c013 # photo_caption: 部屋の灯りの下で、舟の結び目を指でなぞる
ハーゼムが帰った後も、{heroine_name}は部屋の灯りの下で、舟の帆の結び目をしばらく指でなぞっていた。
-> END

// ───── 【宿・眠る前／南へ発つ前】手紙を初めて読む夜（1回だけ。宿で休む前か、南へ発つ前の、早いほうで流れる。場所はどちらも宿のロビー）。
// ハーゼムが、亡くなった祖母ナビーラの手紙（お茶でにじんだ）を持って駆けこむ。読めるのは「金は」「舟の腹」「二つ」「そろえて」だけ。
// 舟は二艘で一組（上り舟＝彼女の舟。下り舟＝ルクソールの船長が買った）。ラシードが十倍の値で買いたいと言い、彼女は断る（売らない・開けない）。
// 最後の行はナビーラのなぞなぞで、ラシードはスフィンクスの前でだけ出すと言う。ここで旅の目当てが二つ決まる（もう一艘の舟・なぞなぞ）。
// 主人公の3択はどれも正解にしない。断るのは彼女。
=== eg_cairo_hotel_first_night ===
# scene
# at: hotel cairo_hotel
# at: depart cairo
# priority: -6
# when: not flag eg_letter_read_1
# on_done: set eg_letter_read_1
# person: eg_hazem
# person: eg_rashid
# background: eg_bg_cairo_hotel
# speaker: narrator
宿のロビーは静かで、天井の扇風機がゆっくり回る音しか聞こえなかった。
# speaker: narrator
{heroine_name}は長椅子に座って、露店で買った舟の帆の綱を、指でなぞっている。
# speaker: narrator
そのとき、宿の扉が勢いよく開いた。
# speaker: eg_hazem
# se: footsteps_run
いた！　よかった、間に合った
# speaker: narrator
ハーゼムだった。初めて会ったときはアイロンのきいていたシャツが、もうしわだらけになっている。
# speaker: narrator
手には、茶色いしみの広がった封筒を握っていた。
# speaker: eg_hazem
聞いてよ。ばあちゃんに叱られたんだ
# speaker: heroine
# emotion: surprised
おばあさまに？　今ですか？
# speaker: eg_hazem
先週死んだ、ばあちゃんにだよ
# speaker: narrator
{heroine_name}は何か言おうとして、言葉を探した。ハーゼムは、彼女が言うより先に手を振った。
# speaker: eg_hazem
いいんだ。九十一歳だったし。最後まで口が悪くてね。最後の手紙まで、口が悪かった
# speaker: eg_hazem
ばあちゃんの工房を片づけてたら出てきたんだ。ぼくあての手紙。一行目から、これだよ
# speaker: eg_hazem
「ハーゼムへ。あんたのことだから、この手紙もお茶を飲みながら寝ころんで読むんでしょう。起きなさい」
# speaker: heroine
# emotion: teasing
本当に、寝ころんで読んでたんですか？
# speaker: eg_hazem
# term: eg_term_tea
お茶を飲みながらね。言われたとおり跳ね起きたよ。そしたら、お茶がこぼれた
# speaker: narrator
便せんの半分以上が、こぼれたお茶で薄い茶色ににじんでいた。
# speaker: heroine
# reaction: heroine,smile,music
ふふっ……ごめんなさい。でも、おばあさまの勝ちですね
# speaker: eg_hazem
いつもそうだよ。ぼくが名刺を刷るたびに、ばあちゃんは「カイロ一」のところに赤ペンで二重線を引いて、送り返してきた
# speaker: heroine
# emotion: teasing
だから、今の名刺は「カイロ一」が手書きなんだ
# speaker: eg_hazem
印刷したら、直されちゃうからね
# speaker: narrator
ハーゼムは長椅子に座って、便せんを灯りの下に広げた。にじまずに読める字は、四か所しか残っていない。
# speaker: narrator
# letter: letter
金は
# letter: letter
舟の腹
# letter: letter
二つ
# letter: letter
そろえて
# speaker: heroine
# reaction: heroine,surprised,question
「金は」「舟の腹」……「二つ」「そろえて」？
# speaker: eg_hazem
じいちゃんは舟大工だったんだ。最後に彫ったのが、手のひらに乗る舟を二艘。二つで一組なんだよ
# speaker: narrator
ハーゼムは帳場のメモ用紙を一枚ちぎって、ボールペンで小さな舟を二つ描いた。片方には帆があり、もう片方には帆がない。
# speaker: eg_hazem
# local_word: eg_cairo_word_khenti
# local_word: eg_cairo_word_khedi
帆を上げたほうが「上り舟」、帆を下ろしたほうが「下り舟」。昔のエジプトの字でも、帆のある舟は「川を上る」、帆のない舟は「川を下る」って意味なんだ
# speaker: eg_hazem
じいちゃんが死んでから、ばあちゃんは、その二艘を工房の棚にずっと飾ってた
# speaker: eg_hazem
……なのに先月、ぼくが二艘とも売っちゃった。借金があってさ
# speaker: heroine
# emotion: surprised
アドリーさんのお店に……？
# speaker: eg_hazem
そう。ばあちゃんは止めなかったよ。「舟は運ぶためにある。飾るためじゃない」ってさ
# speaker: narrator
ハーゼムは、{heroine_name}の膝の上の舟を見た。白い帆を、高く上げている。
# speaker: eg_hazem
それが、上り舟だよ。……「金は、舟の腹」。ねえ、その舟のおなか、ちょっとだけ開けてみない？
# speaker: narrator
舟の腹の板は、細い縄で縫って閉じてある。縄の端は、帆の綱と同じ、小さな結び目になっていた。
# speaker: heroine
# emotion: serious
……これ、ほどいたら、同じ結び目には戻せないですよね
# speaker: narrator
彼女は、舟を胸の前へ少しだけ引き寄せた。
# speaker: narrator
そのとき、宿の扉がもう一度開いた。今度は、そっと静かに開いた。
# speaker: narrator
白い口ひげの老人が入ってきた。仕立てのいい背広を着ているのに、靴だけは白く埃をかぶっている。
# speaker: eg_rashid
# unnamed
失礼。この宿に、舟の写真を載せたお嬢さんが泊まっていると聞いてね。……ああ、あなただ
# speaker: eg_hazem
ラシードさん……
# speaker: eg_rashid
# cutin: name
ラシードだ。手作りの模型を集めている。この青年の祖母、ナビーラの工房には、四十年通った
# speaker: eg_rashid
# term: eg_term_pound
四十年間、あの人はわたしに一ポンドもまけなかった。わたしも、一ポンドも多く払わなかった。……いい取引相手だった
# speaker: eg_rashid
お嬢さん、その舟を譲っていただきたい。わたしの見立てでは、あなたが払った値段の十倍の値打ちがある。その値で買おう
# speaker: eg_hazem
ぼくなら二十倍出す！　……と言いたいけど、今はお金がない！
# speaker: eg_rashid
君には聞いていない
# speaker: narrator
ラシードは、{heroine_name}だけを見ていた。答えを急かす様子はない。彼女が、こちらを見た。
* [「売ってもいいんじゃない？」 # option: suggest_sale]
    # speaker: heroine
    # emotion: serious
    これは、わたしの舟だよ
    # speaker: heroine
    一緒に考えてくれるのはうれしい。でも、決めるのはわたしにさせて
    -> refuse
* [「君の舟だよ」 # option: her_boat]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    うん。そう言ってもらえると、わたしも言いやすい
    -> refuse
* [黙って、彼女の手の中の舟を見る # option: look_at_boat]
    # speaker: heroine
    # emotion: shy
    ……見ないで。手がちょっと震えてるの。十倍なんて、聞いたことない金額だから
    -> refuse
= refuse
# speaker: heroine
# emotion: serious
売りません。開けもしません
# speaker: heroine
# term: eg_term_haggling
初めて自分で選んで、自分で値切って買った舟なんです。中に何が入っていても、いなくても
# speaker: narrator
ラシードは怒らなかった。むしろ、少し満足そうにうなずいた。
# speaker: eg_rashid
値段というのは、約束だ。わたしは、値打ちの分だけを払う。だが、売らない人から無理には買わない。今夜は、売ってくれる人がいなかった。それだけのことだ
# speaker: narrator
ハーゼムが、便せんのいちばん下を指さした。茶色くにじんだ所に、短い行が一つだけある。
# speaker: eg_hazem
最後の行だけ、字の形も分からないんだ
# speaker: narrator
ラシードは便せんを灯りにかざして、にじんだ字の形を目でたどった。口ひげの下で、口元が少し笑った。
# speaker: eg_rashid
読めなくていい。にじんでいても、わたしには分かる。これは、あの人のなぞなぞだ。四十年前、わたしに出して、答えを教えないまま逝ってしまった
# speaker: heroine
# reaction: heroine,surprised,question
なぞなぞ……？　問題は、覚えてるんですか？
# speaker: eg_rashid
覚えている。知りたければ、ギザへ来なさい。スフィンクスの前でなら、出してもいい
# speaker: eg_rashid
スフィンクスといえば、なぞなぞだ。なぞなぞの決着は、あの前でつけるのが筋だろう
# speaker: narrator
ラシードは軽く帽子に手をやって、扉へ向かった。支配人が「タクシーをお呼びしましょうか」と聞くと、「歩く」とだけ答えた。
# speaker: narrator
扉が閉まると、{heroine_name}は手帳を開いて、鉛筆で二行書いた。
# speaker: narrator
# letter: note
一、もう一艘の舟を見つけて、二つそろえる。
# letter: note
二、スフィンクスの前で、なぞなぞを聞く。
# speaker: heroine
# emotion: serious
手紙がちゃんと読めるまで、この舟は開けません。それまでは、わたしが守ります
# speaker: eg_hazem
……分かったよ。下り舟なら、アドリーが言ってただろ。ルクソールの船長が買っていった。カイロから夜の列車で、ひと晩だ
# speaker: narrator
ハーゼムが帰った後、{heroine_name}は膝の上の舟を耳の横に持ち上げて、そっと振った。
# speaker: heroine
# emotion: smile
……何の音もしないね
# speaker: heroine
帆を張って、川を上る舟。……わたしの舟は、上り舟なんだ
-> END

// ───── 【宿・起きた後】サイードのパン（毎朝ひとつずつ、3回）。どれも短い。
// 種明かしの手がかりを一つずつ置く（言い切らない）：パンの印（舟の舳先の目）・名前とギザ・手の古傷と「ほどくときは、自分で決めてから」。
// 並びは小さい優先度から調べるので、+4（パン3）から+6（パン1）の順に「前の一つを見たか」を見て、一朝に一つだけ流れる。
// 告白の返事を待つ朝から屋上の返事のデートまでと、フィナーレの後は、パンを出さない。名乗りはパン2（それまでは # unnamed）。
=== eg_cairo_bread_1 ===
# scene
# at: hotel cairo_hotel
# priority: +6
# when: not condition eg_cairo_answer_waiting
# until: done eg_cairo_finale_battle
# on_done: clue eg_clue_cairo_bread_mark
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# ambience: eg_amb_tahrir_traffic
# speaker: narrator
朝の食堂に、焼きたてのパンの匂いが流れてきた。
# speaker: narrator
# photo: eg_album_c027 # photo_caption: 自転車の荷台に積まれたパンの山
# term: eg_term_bread_bicycle
戸口で、日焼けした男が自転車の荷台から大きな籠を下ろしている。籠には、平たくて丸いパンが山のように入っていた。
# speaker: eg_said_baker
# unnamed
# local_word: eg_cairo_word_sabah_el_kheir
サバーフ・イル＝ヘール
# speaker: heroine
# local_word: eg_cairo_word_sabah_el_nour
# emotion: smile
# voice: eg_cairo_bread_1_001
え、えっと……サバーフ・インヌール？
# speaker: narrator
男は、返事が返ってきたことに少し驚いた顔をした。それから、籠のいちばん上のパンを一枚、彼女の皿に置いた。
# speaker: eg_said_baker
# unnamed
焼きたてのうちに食べな。冷めたら、もう昨日のパンと同じだ
# speaker: narrator
パンを指で押すと、ふくらんだ中から空気が抜けた。表には、小さな焼き印が押してある。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_bread_1_002
……あ。この印
# speaker: narrator
# photo: eg_album_c028 # photo_caption: 朝のパンに押された、舟の目の印
細い線で描いた舟の舳先に、目が一つ付いている印だった。
# speaker: heroine
舟に目がある。……わたしの舟にも、舳先に目が描いてあるよね
# speaker: narrator
振り返ると、男はもう自転車にまたがっていた。籠のパンは、まだ半分以上残っている。次の宿へ届けに行くのだろう。
# speaker: heroine
# emotion: happy
# photo: eg_album_c029 # photo_caption: 外はぱりっと、中は空っぽのパン
……おいしい。外はぱりっとしてて、中は空っぽなんだ
# speaker: heroine
# emotion: teasing
中が空っぽなのがおいしいって、変かな
-> END

=== eg_cairo_bread_2 ===
# scene
# sources: none
# at: hotel cairo_hotel
# priority: +5
# when: not condition eg_cairo_answer_waiting
# when: seen eg_cairo_bread_1
# until: done eg_cairo_finale_battle
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# speaker: narrator
# term: eg_term_bread_bicycle
今朝も同じ時間に、あの自転車のベルが鳴った。
# speaker: narrator
# photo: eg_album_c030 # photo_caption: 戸口でパンを待つ朝
今朝の{heroine_name}は、戸口でパン売りの男を待っていた。
# speaker: heroine
# emotion: smile
おはようございます。あの、このパンって、どこで焼いてるんですか？
# speaker: eg_said_baker
# unnamed
ギザだ
# speaker: heroine
# emotion: surprised
ギザって……ピラミッドのある、あのギザですか？
# speaker: eg_said_baker
# unnamed
ピラミッドのふもとの町だ。毎朝焼いて、自転車に積んで、ここまで来る
# speaker: heroine
自転車で？　遠くないですか？
# speaker: eg_said_baker
# unnamed
遠い。だから、早く起きる
# speaker: heroine
このパン、なんていう名前ですか？
# speaker: eg_said_baker
# unnamed
# local_word: eg_cairo_word_aish
# term: eg_term_aish
アエーシ
# speaker: heroine
# emotion: smile
# voice: eg_cairo_bread_2_005
アエーシ。……覚えた
# speaker: narrator
男は、話はもう終わりだという顔で籠を下ろした。けれど、立ち去る前に、彼女の方を振り返った。
# speaker: eg_said_baker
# cutin: name
サイードだ
# speaker: heroine
# emotion: happy
# voice: eg_cairo_bread_2_006
サイードさん
# speaker: narrator
# photo: eg_album_c031 # photo_caption: 名乗った朝は、パンが一枚多かった
{heroine_name}も名乗った。サイードはうなずいただけだった。
# speaker: narrator
それでも、この前より一枚多く、彼女の皿にパンを置いていった。
-> END

=== eg_cairo_bread_3 ===
# scene
# sources: none
# at: hotel cairo_hotel
# priority: +4
# when: not condition eg_cairo_answer_waiting
# when: seen eg_cairo_bread_2
# until: done eg_cairo_finale_battle
# on_done: clue eg_clue_cairo_said_scar
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# speaker: narrator
今朝の{heroine_name}は、舟を持って食堂に下りてきた。
# speaker: narrator
籠を下ろしていたサイードの手が、途中で止まった。帆の綱の小さな結び目を、長いこと見ている。
# speaker: narrator
# photo: eg_album_c032 # photo_caption: 親指から手首へ走る、白い古傷
その手には、親指の付け根から手首にかけて、白い古傷が一本走っていた。
# speaker: heroine
# emotion: worried
その傷、痛くないですか？
# speaker: eg_said_baker
昔の傷だ。……木を削っていた
# speaker: eg_said_baker
いい結び目だ
# speaker: narrator
サイードは舟に触れなかった。触れそうになった指を、パンの籠の縁へ戻した。
# speaker: eg_said_baker
その舟の縄は、ほどくな。ほどくときは、自分で決めてからにしろ。誰かに言われたからじゃなくてな
# speaker: heroine
# emotion: serious
……はい
# speaker: heroine
# emotion: smile
変なの。パン屋さんに舟のことを言われて、まじめに返事しちゃった
-> END

// ───── 【宿・眠る前】ルクソールで舟の底の字（窯）を見た後の、ロビーの「捜査会議」。なぞなぞがまだなら、短い会議（スフィンクスへ行く、と決めるだけ）。
=== eg_cairo_hotel_riddle_hint ===
# scene
# sources: none
# at: hotel cairo_hotel
# priority: -4
# when: city luxor
# when: not clue eg_clue_cairo_aish
# background: eg_bg_cairo_hotel
# speaker: narrator
ロビーの長椅子の前の低いテーブルに、{heroine_name}が、お店でも開くみたいに物を並べていた。
# speaker: narrator
茶色くにじんだ手紙と、舟の底の字を写した紙と、鉛筆だ。
# speaker: heroine
# emotion: teasing
これより、捜査会議を始めます。助手さんの席は、そこね
# speaker: narrator
彼女が指さしたのは、長椅子の自分の隣だった。
# speaker: heroine
分かったこと。二艘の舟の底を合わせると、「窯」って読める
# speaker: heroine
# emotion: serious
分からないこと。何を焼く窯なのか。……それと、手紙のいちばん下の、なぞなぞの行
# speaker: heroine
なぞなぞの文を知ってるのは、ラシードさんだけ。で、そのラシードさんは、スフィンクスの前でしか問題を出してくれない
# speaker: heroine
# emotion: teasing
場所にうるさい人だよね。値段にもうるさいけど
# speaker: heroine
# emotion: smile
決めた。ギザへ行こう。スフィンクスの前で、なぞなぞを出してもらうの
-> END

// ───── 【宿・眠る前】なぞなぞの答えも出たのに、カイロの話がまだ4つに届かないとき（1回だけ）。
// 捜査会議（eg_cairo_third_reading）の条件 count cairo_stories >= 4 を、遊ぶ人に伝える（2026-12-21 の点検で足した）。
=== eg_cairo_hotel_more_cairo ===
# scene
# sources: none
# at: hotel cairo_hotel
# priority: -3
# when: city luxor
# when: clue eg_clue_cairo_aish
# when: count cairo_stories <= 3
# background: eg_bg_cairo_hotel
# speaker: narrator
ロビーの長椅子の前のテーブルに、{heroine_name}は手紙と、舟の底の字を写した紙を並べかけて、手を止めた。
# speaker: heroine
# emotion: teasing
……捜査会議は、まだ開きません。せっかくカイロにいるのに、名所をまだ少ししか見てないもの
# speaker: heroine
# emotion: smile
あと何か所か回ってから、ここで会議にしよう。歩いてるうちに、何か思いつくかもしれないでしょ
-> END

// ───── 【宿・眠る前】捜査会議（舟の底の字「窯」と、なぞなぞの答え「パン」がそろった夜。1回だけ）。
// 窯とパン → パンを焼く窯。彼女は、毎朝パンが届く台の籠に残ったパンの焼き印（舟の舳先の目）に気づくが、確かめるまで言わない。
// ハーゼムは「金はパン屋の窯にある」と思いこみ、帰りぎわに彼女の舟を見る（次の朝のすり替えの種）。フラグ eg_letter_read_3 を立てる。
=== eg_cairo_third_reading ===
# scene
# sources: none
# at: hotel cairo_hotel
# priority: -1
# when: city luxor
# when: clue eg_clue_cairo_aish
# when: count cairo_stories >= 4
# when: not flag eg_letter_read_3
# on_done: set eg_letter_read_3
# person: eg_hazem
# person: eg_cairo_hotel_manager
# background: eg_bg_cairo_hotel
# speaker: narrator
ロビーの長椅子の前の低いテーブルに、{heroine_name}が三つの物を並べていた。
# speaker: narrator
茶色くにじんだ手紙。舟の底の字を写した紙。それから、なぞなぞの答えを書いた手帳の頁。
# speaker: heroine
# emotion: teasing
これより、捜査会議を始めます。助手さんの席は、そこね
# speaker: narrator
彼女が指さしたのは、長椅子の自分の隣だった。
# speaker: narrator
厨房の戸が開いて、ハーゼムが出てきた。湯気の立つグラスを三つ、盆にのせている。
# speaker: eg_hazem
# local_word: eg_cairo_word_shai
会議には、お茶がいるだろ？　シャイをもらってきたよ
# speaker: narrator
盆がテーブルに置かれる前に、支配人が音もなく現れた。そして、グラスを三つとも隣のテーブルへ移した。
# speaker: eg_cairo_hotel_manager
お手紙のそばには、お茶を置かないことにいたしましょう。当館の決まりでございます
# speaker: eg_hazem
いつからの決まり？
# speaker: eg_cairo_hotel_manager
今からでございます
# speaker: heroine
# reaction: heroine,teasing,music
ふふっ。この手紙をにじませたのは、誰のお茶でしたっけ？
# speaker: eg_hazem
……ぼくのお茶です
# speaker: heroine
# emotion: serious
じゃあ、始めます。分かったことは、二つ
# speaker: heroine
一つ目。二艘の舟の底を合わせると、「フルン」。窯っていう意味
# speaker: heroine
# local_word: eg_cairo_word_aish
二つ目。なぞなぞの答えは、「アエーシ」。パンのこと
# speaker: eg_hazem
窯と、パン。……パンを焼く窯だ！　金は、どこかのパン屋の窯に隠してあるんだよ
# speaker: eg_hazem
でも、カイロにパン屋がいくつあると思ってるんだ、ばあちゃん
# speaker: narrator
ハーゼムは指を折って、知っているパン屋を数えはじめた。
# speaker: narrator
{heroine_name}は黙って、ロビーの奥を見ていた。灯りの消えた食堂に、毎朝、焼きたてのパンの籠が置かれる台がある。
# speaker: narrator
台の上の籠の底に、今朝のパンが一枚だけ残っていた。表に、小さな焼き印が押してある。細い線で描いた舟の舳先に、目が一つ。
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: surprised
    ……朝のパンの印。やっぱり、わたしの舟の舳先と同じ目だ
- else:
    # speaker: heroine
    # emotion: surprised
    ……わたしの舟の舳先と、同じ目だ
}
# speaker: eg_hazem
なに？　何か分かった？
# speaker: heroine
# emotion: teasing
まだ言わない。探偵は、確かめてから言うものでしょ
# speaker: narrator
ハーゼムは、テーブルの端に置いた白い帆の舟を見た。それから急に、天井の方へ目をそらした。
# speaker: heroine
# emotion: teasing
今、舟を見たでしょ
# speaker: eg_hazem
扇風機を見てたんだよ
# speaker: heroine
扇風機、そんなに面白い？
# speaker: eg_hazem
カイロ一の扇風機だよ
# speaker: narrator
彼女は笑った。それでも、テーブルの端の舟を、自分の膝の上へ移した。
* [「何を考えてるのか、言ってみて」とハーゼムに聞く # option: ask_hazem]
    # speaker: eg_hazem
    金のことだよ。決まってるだろ。今月の末までに、借金を返すお金がいるんだ
    # speaker: narrator
    きっぱり言ったわりに、声は少しだけ細かった。
    # speaker: heroine
    # emotion: serious
    ……うん。それは知ってる
* [「探偵さん、次の手は？」と彼女に聞く # option: next_move]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing
    助手さんがそれを聞くのは、まだ早いです。……でも、ちょっとだけ教えてあげる
    # speaker: heroine
    明日の朝、いちばんに食堂へ行くの。そこから先は、まだ内緒
* [「その舟は、君の膝の上がいちばん安全だ」と言う # option: keep_close]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    うん。今夜は、枕の横に寝かせる。……開けるかどうかは、わたしが決めるから
-
# speaker: narrator
ハーゼムは立ち上がって、隣のテーブルのすっかり冷めたシャイを、三つとも一息に飲みほした。
# speaker: eg_hazem
……ぬるい。じゃあ、ぼくは帰るよ。会議、おつかれさま
# speaker: narrator
ハーゼムは戸口で一度だけ振り返って、彼女の膝の上の舟を見た。
# speaker: heroine
# emotion: serious
……今の、見た？
# speaker: heroine
# emotion: smile
助手さん。明日は、早起きね。パン屋さんが来る時間に、食堂で待つの
-> END

// ───── 【宿・起きた後】ハーゼムのすり替え（捜査会議の次の朝。+7。パンの朝の後）。
// ハーゼムがシャイをわざとこぼし、騒ぎの間に、彼女の舟を土産物の舟とすり替える。彼女は帆の綱の結び目で見抜く。
// 「……今の、少し悲しかった」。すぐには許さず、謝る機会を、彼に自分から渡す。主人公の受け方（フラグ3つ）は、エピローグのハーゼムの一言が読む。
// ハーゼムの芯「頼んで、断られるのが、こわかった」。罰は、名刺の「カイロ一の」を「カイロ一の、お茶こぼし」に直されること。
// 終わりに、彼女がパン屋のサイードに舟の底の字を見せる。サイードは「ピラミッドの前へ来い」と言う（ギザのフィナーレの入口。フィナーレの地図の条件は、この場面を見たこと）。
=== eg_cairo_hazem_swap ===
# scene
# at: hotel cairo_hotel
# priority: +7
# when: flag eg_letter_read_3
# person: eg_hazem
# person: eg_cairo_hotel_manager
# person: eg_said_baker
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
朝いちばんの食堂で、{heroine_name}は窓際の席に座り、パンの皿の横に白い帆の舟を置いていた。
# speaker: narrator
パンに押された舳先の目の焼き印と、舟の舳先に描かれた目。彼女はその二つを、長いこと見比べていた。
# speaker: heroine
# emotion: serious
……やっぱり、同じ目だ
# speaker: narrator
食堂の戸が開いて、ハーゼムが入ってきた。シャツにアイロンをかけ直したらしく、初めて会った日と同じくらい、ぴんとしている。
# speaker: eg_hazem
おはよう！　朝ごはん、おごらせてよ
# speaker: eg_hazem
……宿代に入ってるのは知ってるよ。気持ちの上で、おごらせて
# speaker: heroine
# emotion: teasing
じゃあ、気持ちの上で、いただきます
# speaker: narrator
ハーゼムは向かいの席ではなく、舟のある側の椅子に座った。
# speaker: narrator
# local_word: eg_cairo_word_shai
シャイを頼んで、届いたグラスを、すぐに倒した。
# speaker: eg_hazem
わっ……ごめん！
# speaker: narrator
熱いお茶が、テーブルの上に広がった。
# speaker: narrator
{heroine_name}はとっさに、舟ではなく、手紙を挟んだ手帳の方をつかんで立ち上がった。
# speaker: eg_cairo_hotel_manager
お手紙は、ご無事ですか！
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
無事です！
# speaker: narrator
支配人が布巾を何枚も抱えて走ってきた。ハーゼムは「拭くよ、拭くから」とテーブルに覆いかぶさる。
# speaker: eg_hazem
じゃあ、ぼくは今日、急ぐから！　ほんとに、ごめん
# speaker: narrator
ハーゼムは、来たときよりも早足で戸口へ向かった。
# speaker: narrator
{heroine_name}は席に戻って、舟を手に取った。いつものように、帆の綱を指でなぞる。その指が、止まった。
# speaker: heroine
# emotion: surprised
……結び目が、違う
# speaker: narrator
帆の綱の端が、ただの固結びになっている。舳先の目をなでた指先には、乾ききっていない黒い絵の具が、うっすら付いていた。
# speaker: narrator
戸口で、ハーゼムが足を止めていた。こちらに背中を向けたまま、振り返らない。
# speaker: heroine
# emotion: serious
# quiet: line
……今の、少し悲しかった
# speaker: narrator
彼女はこちらを見た。それから、戸口のハーゼムの背中を見た。
* [「どうするかは、君が決めて」 # option: her_call]
    # set: eg_cairo_swap_her_call
    # rel: trust +1
    # speaker: heroine
    うん。……ありがとう
    # speaker: heroine
    # emotion: serious
    ハーゼムさん。わたしが「返して」って言う前に、ハーゼムさんから言うことはない？
* [彼女の隣に立って、一緒に戸口を見る # option: together]
    # set: eg_cairo_swap_together
    # rel: affection +1
    # speaker: narrator
    並んで立つと、彼女の肩から、少しだけ力が抜けた。
    # speaker: heroine
    # emotion: serious
    ハーゼムさん。わたしたち、待ってるから。ハーゼムさんの口から聞きたいの
* [「ハーゼム、返せ」と声を上げる # option: angry]
    # set: eg_cairo_swap_angry
    # speaker: narrator
    思ったより大きな声が出た。食堂の客が何人か、こちらを見た。
    # speaker: heroine
    # emotion: serious
    ……怒ってくれて、ありがとう。でも、先にハーゼムさんの口から聞きたいの
    # speaker: heroine
    ハーゼムさん。わたしが「返して」って言う前に、何か言うことはない？
-
# speaker: narrator
ハーゼムが、ゆっくり振り返った。上着の内側から、白い帆の舟を出す。帆の綱が正しく結んである、本物の舟だった。
# speaker: eg_hazem
……ごめん
# speaker: eg_hazem
土産物屋で、いちばん似てる舟を買ったんだ。目は、ゆうべぼくが描いた。……絵の具が、乾かなかった
# speaker: eg_hazem
お茶は、わざとこぼした。……わざとこぼしたのは、生まれて初めてだよ
# speaker: heroine
# emotion: serious
……どうして
# speaker: eg_hazem
手紙には「金は、舟の腹」って書いてあっただろ。開けて金があれば、今月の末の返済に間に合う。なかったら、それであきらめがつく
# speaker: heroine
わたしに頼めばよかったのに
# speaker: eg_hazem
頼んで、断られるのが、こわかった
# speaker: narrator
ハーゼムは本物の舟を、彼女の手の届く所に、そっと置いた。
# speaker: narrator
{heroine_name}は舟を取って、帆の綱の結び目を確かめた。それから、舟の腹の縫い目を、指で一目ずつなぞった。
# speaker: heroine
# emotion: serious
断ったかもしれないよ。今だって、頼まれたら、たぶん断る
# speaker: heroine
でも、頼まれないほうがもっといや。黙って持っていかれたら、断ることもできないもの
# speaker: eg_hazem
……うん
# speaker: heroine
開けるかどうかは、わたしが決める。でも、開けるときは、ハーゼムさんにもそばにいてほしい。ナビーラさんの孫なんだから
# speaker: eg_hazem
……うん
# speaker: narrator
彼女は偽物の舟を拾い上げて、ハーゼムの手に返した。
# speaker: heroine
# emotion: teasing
これは、ハーゼムさんに返すね。目、上手に描けてるよ。今度描くときは、ちゃんと乾かしてから持ってきてね
# speaker: heroine
それと。……罰は受けてもらいます
# speaker: eg_hazem
罰……？
# speaker: heroine
# emotion: teasing
今日の名刺、出して
# speaker: narrator
ハーゼムは胸のポケットから、名刺を出した。今朝書いたばかりの、手書きの「カイロ一の」のインクが、まだ少し光っている。
# speaker: narrator
{heroine_name}は手帳の鉛筆で、その「カイロ一の」に、まっすぐ二本線を引いた。
# speaker: eg_hazem
……ばあちゃんみたいなことを！
# speaker: narrator
そして、線の上に小さく書き足した。
# speaker: narrator
# letter: note
カイロ一の、お茶こぼし
# speaker: heroine
# reaction: heroine,teasing_big,music
今日一日、この名刺で案内すること。お客さんに配るのも、この名刺ね
# speaker: eg_hazem
……ひどい。ばあちゃんより、ひどい
# speaker: eg_hazem
……でも、これはほんとにカイロ一だな。手紙にもこぼしたし、今朝もこぼした
# speaker: narrator
ハーゼムが先にふき出した。{heroine_name}もこらえきれずに笑い出し、笑いながら、目の端を指の背でぬぐった。
# speaker: narrator
戸口では、毎朝パンを届けるパン屋のサイードが、空になった籠を自転車の荷台にくくりつけていた。
# speaker: narrator
{heroine_name}は、舟と、舟の底の字を写した紙を持って、戸口へ出た。
# speaker: heroine
# emotion: serious
サイードさん。……聞きたいことが、あります
# speaker: heroine
この舟の底には、「窯」って彫ってありました。サイードさんのパンには、この舟と同じ目が押してあります
# speaker: heroine
ナビーラさんの手紙の「窯」は、サイードさんの窯ですか
# speaker: narrator
サイードは、紙を見た。舟を見た。それから、ハーゼムの顔を、長いこと見た。
# speaker: eg_said_baker
……答えは、ギザで言う。ピラミッドの前へ来い。舟を持ってな
# speaker: eg_said_baker
ナビーラさんの孫も、連れてこい
# speaker: eg_hazem
なんで、ばあちゃんの名前を……
# speaker: narrator
サイードは答えずに、自転車のベルを一度鳴らして、行ってしまった。
# speaker: heroine
# emotion: smile
……行こう、ギザへ。ピラミッドの前で、答えを聞くの
-> END

// ───── 【宿・起きた後】告白のデート（ナイルのファルーカ）で「少しだけ、待ってて」と言われた後、宿で一度眠った朝。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 彼女の返事のデート（このファイルの最後）を開けるフラグ eg_cairo_answer_ready を立てる。
// 保留は、告白のデートを終えたのに、交際も断りもない状態として読む（返事の後は、交際か断りのどちらかになる）。
// 彼女の三行の書き置きを、パンを届けるサイードが皿にのせていく。サイードは聞かれもしないのに「読んでない」と言う（預かった物を守る人）。
// パン2の前（名を聞く前）なら、サイードは呼び名で話す（# unnamed）。
=== eg_cairo_hotel_morning_after_deferral ===
# scene
# at: hotel cairo_hotel
# priority: +1
# when: done eg_cairo_date_confession
# when: not couple
# when: not rejected
# on_done: set eg_cairo_answer_ready
# person: eg_said_baker
# sources: none
# background: eg_bg_cairo_hotel
# bgm: morning
# speaker: narrator
朝の食堂に下りると、皿の上に、焼きたてのパンが一枚と、たたんだ紙が一枚のっていた。
# speaker: narrator
紙の端が、パンの湯気で少しだけ反っている。
# speaker: narrator
# term: eg_term_bread_bicycle
戸口に、自転車の荷台へ籠を戻している男の背中が見えた。
{ cond("seen eg_cairo_bread_2"):
    # speaker: eg_said_baker
    お連れさんから預かった。……中は読んでない
- else:
    # speaker: eg_said_baker
    # unnamed
    お連れさんから預かった。……中は読んでない
}
# speaker: narrator
聞いてもいないのにそう言うと、男は自転車のベルを一度鳴らして、行ってしまった。
# speaker: narrator
紙には、彼女の字で三行だけ書いてあった。
# speaker: narrator
# letter: note
話したいことがある。
# letter: note
屋上で。
# letter: note
わたしから言う。
# speaker: narrator
三行目だけは、ペンを強く押しつけて書いたらしい。紙の裏まで、字の形が浮き出ていた。
-> END

// エピローグ。ギザのフィナーレの場面（eg_cairo_giza_pyramids.ink）の頭の # then: がこの knot を指す。読むとカイロをクリアする。
// 推理クイズ（ナズレット・エル＝サンマンのファイル。epilogue の前の差しこみ）の後の、同じ夜明け。場所は、ふもとの町のパン屋の前。
// ハーゼムは、金の腕輪が窯になって十五年、毎朝町じゅうに食べられていた「遺産」を数えて、泣き笑いする（彼女「おいしかったよ。遺産」）。
// すり替えの朝の主人公の受け方（フラグ3つ）で、ハーゼムの一言が変わる。サイードの「明日の朝、四時に来い」。
// ラシードが今朝の一枚目を言い値どおりに買う。彼女は舟の腹に書き付けを戻して縫い直す。ハーゼムの名刺は「カイロ一の、見習い」。
// 関係の状態で、二人の最後の言葉を分ける：交際・断られた・返事を待っている（告白のデートの後）・告白していない。
=== eg_cairo_epilogue ===
# scene
# on_done: clear
# person: eg_said_baker
# person: eg_hazem
# person: eg_rashid
# background: eg_bg_cairo_giza_pyramids
# bgm: inner_light
# tint: off
# speaker: narrator
東の空が白くなりはじめた。ピラミッドの斜面に、朝いちばんの光が当たる。
# speaker: narrator
パン屋の台に、焼きたてのパンが一枚ずつ積まれていく。どのパンにも、舳先の目の焼き印が押してある。
# speaker: narrator
ハーゼムは窯の前の丸椅子に座りこんで、指を折って何か数えていた。
# speaker: eg_hazem
金の腕輪が一つ。それがこの窯になって、十五年。毎朝、何百枚も焼いて……
# speaker: heroine
# reaction: heroine,surprised,question
何を数えてるの？
# speaker: eg_hazem
ぼくの遺産だよ。……十五年間、毎朝、町じゅうの人に食べられてたんだ
# speaker: heroine
# emotion: teasing
おいしかったよ。遺産
# speaker: eg_hazem
きみも食べてたのか
# speaker: heroine
# emotion: teasing
宿で、毎朝ね。……おかわりもしたよ
# speaker: narrator
ハーゼムはふき出した。笑いながら、目もとを手の甲でこすっている。
# speaker: narrator
笑いすぎたのか、泣いているのか。どっちなのかは、聞かないことにした。
# speaker: eg_hazem
ばあちゃんは、全部わかってたんだ。ぼくが舟を売って、手紙を読んで、カイロとルクソールを走り回って、最後にここへ来るってことまで
# speaker: heroine
もし手紙に、ふつうに「働きなさい」って書いてあったら、ハーゼムさん、ちゃんと読んだ？
# speaker: eg_hazem
……読まなかったと思う。一行目で、お茶をこぼして終わりだ
{
- cond("flag eg_cairo_swap_angry"):
    # speaker: eg_hazem
    あの朝、怒鳴ってもらえて助かったよ。あれで目が覚めた。……濃いお茶より、よく効いた
- cond("flag eg_cairo_swap_together"):
    # speaker: eg_hazem
    あの朝、二人そろって待っててくれたろ。……待たれてると、逃げられないんだな。いい意味でさ
- else:
    # speaker: eg_hazem
    あの朝、「返して」って言われる前に、ぼくから先に言わせてくれたろ。あれで、泥棒にならずにすんだよ
}
# speaker: narrator
サイードが、へらの先で窯の横の粉の袋を指した。
# speaker: eg_said_baker
明日の朝、四時に来い
# speaker: eg_hazem
……え
# speaker: eg_said_baker
粉を三度ふるうところから教える。遅れたやつは、昨日のパンと同じだ
# speaker: eg_hazem
四時……。ぼく、四時って寝る時間だと思ってた
# speaker: eg_hazem
……行くよ。借金は、パンを焼いて返す。何年かかるか、分からないけど
# speaker: narrator
台のいちばん手前に、今朝焼けた最初の一枚が置いてあった。ラシードが、台の前に出た。
# speaker: eg_rashid
一枚、いくらだ
# speaker: narrator
サイードが値段を言った。ラシードは、言われたとおりの金を台に置いた。一ポンドもまけさせず、一ポンドも多く払わずに。
# speaker: eg_rashid
……正しい値段だ
# speaker: narrator
ラシードは、一枚目を両手で持って、ピラミッドのほうを向いた。
# speaker: eg_rashid
ナビーラ。四十年かかったなぞなぞが、やっと解けたぞ。……答えたのは、わたしではなかったがな
# speaker: heroine
# emotion: teasing
腹が立ちますか？
# speaker: eg_rashid
立つとも。……だが、焼きたてを食べながらだと、あまり腹も立たない
# speaker: narrator
{heroine_name}は、パン屋の戸口の段に座って、舟の腹を縫い直していた。
# speaker: narrator
四つにたたんだ書き付けを腹の板の下に戻して、ほどいた縄を、もとの穴に一目ずつ通していく。
# speaker: heroine
# emotion: smile
この書き付けは、もとの場所に戻しておくね。「毎朝、お返しします」って、ちゃんと毎朝返してもらってるもの
# speaker: narrator
最後の結び目で、彼女の指が迷った。サイードが粉のついた手を伸ばして、その結び目を一つだけ、帆の綱と同じ結び方に直した。
# speaker: eg_said_baker
舟は、運ぶためにある。……ナビーラさんの口ぐせだった
# speaker: heroine
# emotion: happy
はい。だから、この舟で運びます。中身は紙一枚だけど、ここまでの旅の話が全部入ってるから
# speaker: narrator
ハーゼムは胸のポケットから名刺を一枚出して、台の上でペンを走らせた。それを、{heroine_name}の前に置く。
# speaker: narrator
# letter: note
カイロ一の、見習い
# speaker: heroine
# emotion: teasing
「お茶こぼし」は、もういいの？
# speaker: eg_hazem
四時に起きる見習いは、お茶をこぼさない。……たぶん
# speaker: narrator
ハーゼムは籠を一つ抱えて、店の脇の古い自転車にまたがり、サイードの後を追っていった。ラシードは、来たときと同じように、歩いて帰っていった。
# speaker: narrator
戸口の段には、二人だけが残った。焼きたてのパンが一枚、{heroine_name}の膝の上で湯気を立てている。
{
- ending_reached:
    { cond("item eg_luxor_down_boat held"):
        # speaker: heroine
        # emotion: smile
        ねえ。あなたの舟も、出して
        # speaker: narrator
        # item_show: eg_luxor_down_boat
        段の上に、帆を上げた舟と、帆を下ろした舟が、二艘並んだ。
        # speaker: heroine
        # emotion: shy
        行きの舟と、帰りの舟。……帰り道も、二人で一組だね
    }
    # speaker: heroine
    # emotion: happy
    このパン、半分こしよう。ちぎるのはわたしね。大きいほうをあげる
    # speaker: heroine
    # reaction: heroine,shy,blush
    恋人っぽいこと、一回やってみたかったの。……冷める前に食べよう、ね
- cond("rejected"):
    # speaker: heroine
    # emotion: smile
    いい旅だったね。最後まで、いい旅の連れでした
    # speaker: heroine
    はい、パン半分。大きいほうをあげる。ずっと隣にいてくれた分ね
- cond("done eg_cairo_date_confession"):
    # speaker: heroine
    # emotion: shy
    返事、まだだったね。言う場所は、もう決めてあるの。ちゃんと、わたしから言うから
    # speaker: heroine
    その前に、焼きたてを食べよう。冷めたら、昨日のパンになっちゃうから
- else:
    # speaker: heroine
    # emotion: smile
    この旅は、ずっと舟に連れていってもらったみたいだったね
    # speaker: heroine
    # emotion: teasing
    次の旅は、行き先から、わたしが決める。……まずは、焼きたてのパンを半分こ
}
# speaker: narrator
ピラミッドの上に、日が昇った。
# speaker: narrator
路地の向こうで、二台の自転車のベルが、少しずれて鳴った。
-> END

::: memory eg_cairo_date_answer_memory
title: 光の朝を
description: カイロの宿の屋上で。たとえ話にならない場所を選んだのに、干した敷布が帆みたいにふくらんだ朝。パンを一枚ずつ持って、彼女が自分の言葉で返事をくれた。
:::

// 彼女の返事（# confession: answer。頭の # when: deferred）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 告白のデート（ナイルのファルーカ、eg_cairo_nile_felucca.ink の eg_cairo_date_confession）で「少しだけ、待ってて」と言われ、
// 宿で一度眠った朝から（eg_cairo_answer_ready）、昼のうち。場所は宿の屋上。
// 返事は、場面を始めたときの関係の状態で決まる（confession_result：accepted か rejected。もう一度の保留にはならない）。乱数で決めない。
// 川の上では舟のたとえ話で言いかけてやめた。屋上を選んだのは「たとえるものがないから」。なのに、干した敷布が帆みたいにふくらむ（「……あった」）。
// それでも、たとえ話をやめて、声で言う。「サバーフ・イル＝ヘール」は、パン1（サイードの朝のあいさつ）を見ていれば「返事、覚えてる？」で受ける。
// 選択は、返事の後の主人公の返し（1回。choiceCount）。成立の道だけ思い出を残す。
=== eg_cairo_date_answer ===
# scene
# title: 光の朝を
# confession: answer
# when: flag eg_cairo_answer_ready
# when: time day
# when: stage >= 2
# when: deferred
# sources: none
# background: eg_bg_cairo_hotel_rooftop
# bgm: morning
# speaker: narrator
宿の屋上には、干した敷布と古いアンテナがあって、白い日ざしが当たっていた。
# speaker: narrator
# term: eg_term_minaret
手すりのそばで、{heroine_name}が両手にパンを一枚ずつ持って待っていた。屋根の向こうに、ミナレットが何本も立っている。
# speaker: heroine
# emotion: smile
# local_word: eg_cairo_word_sabah_el_kheir
サバーフ・イル＝ヘール
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # reaction: heroine,teasing,music
    このあいさつの返し方、覚えてる？　「光の朝を」っていう意味のやつ
- else:
    # speaker: heroine
    # local_word: eg_cairo_word_sabah_el_nour
    「おはよう」って意味なの。返すときは「サバーフ・インヌール」。「光の朝を」って意味なんだって
}
# speaker: heroine
はい、一枚どうぞ。半分こじゃなくて、一人一枚。今日は、そういう気分なの
# speaker: heroine
# emotion: teasing
川の上で返事をしたら、また舟のたとえ話になりそうで
# speaker: heroine
# emotion: teasing
だから、洗濯物の横にしたの。ここなら、たとえるものがないから
# speaker: narrator
風が吹いて、彼女の後ろの敷布が一枚、帆のように大きくふくらんだ。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……あった。たとえるもの
# speaker: heroine
# emotion: serious
待たせてごめんね。ちゃんと考えたかったの。自分の言葉で言いたかったから
{ confession_result == "accepted":
    -> yes
- else:
    -> not_now
}

= yes
# speaker: heroine
# quiet: scene
たとえ話、なしで言うね
# speaker: heroine
# emotion: serious
好き。……この先も、あなたの隣で旅をしたい
# speaker: narrator
下の通りで、クラクションが一つ鳴った。彼女は笑わずに、こちらを見たまま待っている。
# speaker: narrator
手の中のパンが、少しずつ冷めていく。
* [「好きだ。ずっと、言いたかった」 # option: say_it_back]
    # memory: eg_cairo_date_answer_memory
    # speaker: heroine
    # reaction: heroine,shy_deep,heart
    ……ずっと？　いつから？　……ううん、今は聞かない。あとで全部聞くね
* [「もう一回、言って」 # option: once_more]
    # memory: eg_cairo_date_answer_memory
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    だめ。……うそ。好き。はい、二回目。三回目は、あなたが言ってから
* [黙って、うなずく # option: nod]
    # memory: eg_cairo_date_answer_memory
    # speaker: heroine
    # reaction: heroine,shy,blush
    うなずくだけ？　……ふふ、いいよ。顔に全部書いてあるもん
-
# speaker: heroine
# emotion: smile
……パン、冷めちゃった。「冷めたら昨日のパンだ」って、パン屋さんに怒られちゃうね
# speaker: heroine
# reaction: heroine,teasing,music
いいの。今日のパンは、冷めて昨日のパンになっても、たぶんいちばんおいしい
-> END

= not_now
# speaker: heroine
# quiet: scene
一晩、考えたの。ちゃんと自分で
# speaker: heroine
# emotion: serious
あなたといると、楽しい。旅の連れとしては、これ以上の人はいないと思う
# speaker: heroine
でも、恋人としては、一緒にいられない。……それが、わたしの答え
# speaker: narrator
彼女は目をそらさなかった。屋根の向こうで、ミナレットの影が、少しずつ向きを変えていく。
# speaker: heroine
あなたといて楽しかったのは、本当だよ。答えとは別に、それもちゃんと本当だから
* [「言ってくれて、ありがとう」 # option: thank_her]
    # speaker: heroine
    # emotion: smile
    うん。……実はね、屋上に上ってくるあいだに、階段で三回くらい引き返したんだ
* [「パン、冷めないうちに食べよう」 # option: eat_bread]
    # speaker: heroine
    # emotion: smile
    うん。……そう言ってくれて、助かる。冷めたら昨日のパンだもんね
* [「残りの旅も、いつもどおりで」 # option: as_usual]
    # speaker: heroine
    # reaction: heroine,teasing,music
    # local_word: eg_cairo_word_shai
    それ、わたしが言おうと思ってたのに。……うん、いつもどおりね。まずは朝のシャイから
-
# speaker: narrator
風が吹いて、敷布がまた帆のようにふくらんだ。
# speaker: narrator
# term: eg_term_bread_bicycle
下の通りを、パンを積んだ自転車が、ベルを鳴らして通っていった。
-> END
