INCLUDE modules.ink
-> DONE

// カイロの宿の場所のファイル：到着（旅のオープニング）と、その続きの夜のハーン・ハリーリの露店（到着の時点の差しこみ）、
// 宿の場面（眠る前の最初の夜＝手紙の一度目の読み、起きた後のサイードのパン）、告白の答えを待つ後の朝・エピローグ・彼女の返事のデート。
// 出発（南行きの寝台列車）とカイロへ戻った朝は eg_cairo_depart.ink。
// 設計：journeys/egypt/authoring/drafts/remake_20261207/DESIGN.md（6章「カイロ（行き）」）と SCENE_PLAN.md（2章・7章）。
// 宿・宿の支配人・ハーゼム・ラシード・サイード・サラーハ・アドリーは架空。
// 【書き直し中（2026-12-07）】告白の答えを待つ後の朝・エピローグ・彼女の返事のデートは、2026-11-30 の稿のまま（SCENE_PLAN.md 11章の3で書き直す）。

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
# voice: eg_cairo_arrival_006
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
    # voice: eg_cairo_arrival_007
    わたしも、ちょっと思った。「カイロ一」が手書きだし
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_arrival_008
    でも、夜の市場は見てみたいな。人の多い所だけなら、大丈夫だと思う。疲れたら、すぐに帰ろうって言うね
    -> go
* [「行ってみようか」 # option: lets_go]
    # speaker: heroine
    # reaction: heroine,happy,music
    # voice: eg_cairo_arrival_009
    うん、行こう。ふふ、着いたばっかりなのにね
    # speaker: heroine
    # voice: eg_cairo_arrival_010
    でも、疲れたらすぐに帰ろうって言うね。わたし、言うときはちゃんと言うから
    -> go
* [黙って、彼女の答えを待つ # option: her_call]
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_arrival_011
    わたしが決めていいの？　……じゃあ、行きたい
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_arrival_012
    夜の市場って、写真でしか見たことがないの。ずっと行ってみたかったんだ
    -> go
= go
# speaker: eg_hazem
決まりだね。タクシーは呼ばないよ。カイロの街は、歩いてこそ分かるんだ
# speaker: narrator
三十分後、三人は結局タクシーに乗っていた。ハーゼムは、どの道を通るかで、最後まで運転手と言い争っていた。
-> END

// ───── 【到着の時点・差しこみ】夜のハーン・ハリーリ、アドリーの露店（設計 6章「到着」、直した所1）。
// 到着の会話の後（# priority: +2）。最初の都市の到着は一度だけ（頭の札は一度きり）。
// 店先の一艘（上り1）にだけ、本物の縄の帆の綱。いちばん出来のよい舟だから、アドリーが店先に飾っていた。
// ヒロインがそれに気づく（ほかの人が通り過ぎる細部に気づく目：バイブル 08「言葉選びの特色」）。
// アドリーはハーゼムを名前で呼び、ハーゼムは目をそらす（先月、彼が十二艘をアドリーに売った。宿の最初の夜に分かる）。
// アドリーの「これで十二艘、全部売れた」は、ハーン・ハリーリの推理クイズBで崩れる言い分の種（本当は娘の贈り物に一艘、取ってある）。
// 生まれて初めての値切り：ミニゲーム boat_haggle（step_pick）。結果で払う額が変わる（300・400・350。ゲーム用の仮定）。
// 結果の選択肢はいつも払える：頭の # when: money >= 400（最初の都市の到着なので、旅の初めの予算がある）。
// 写真を載せる（彼女の失敗が筋を動かす：この写真で、ラシードとサラーハに見つかる）。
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
# voice: eg_cairo_arrival_stall_001
ねえ、見て。足もとに落ちたランタンの影が、全部ちがう模様になってる
# speaker: eg_hazem
それ、ぼくが今から説明しようとしてたんだよ
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_arrival_stall_002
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
# voice: eg_cairo_arrival_stall_003
見て。この舟だけ、帆を張る綱に本物の縄が使ってある
# speaker: narrator
言われてみると、ほかのお土産の舟は、綱が帆に絵で描いてあるだけだった。
# speaker: narrator
# photo: eg_album_c007 # photo_caption: 本物の縄の綱と、舳先に描かれた目
この舟だけは、髪の毛ほどの細い縄が、帆柱から舳先までしっかり張ってある。結び目も、ちゃんと小さく作ってあった。
# speaker: heroine
# voice: eg_cairo_arrival_stall_004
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
# voice: eg_cairo_arrival_stall_005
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
# voice: eg_cairo_arrival_stall_007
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
# voice: eg_cairo_arrival_stall_008
# photo: eg_album_c010 # photo_caption: 包まずに、両手で受け取った舟
……買えた。わたし、自分で値切って買えたよ
# speaker: eg_adly
その工房の舟は、それが最後の一艘だったんだ。これで十二艘、全部売れた。……うちは、品物が全部売れる店だからな
# speaker: narrator
# photo: eg_album_c011 # photo_caption: 「十二艘、全部売れた」と聞いて、びくっとしたハーゼム
アドリーがそう言ったとき、ランタンを見ていたハーゼムが、一瞬びくっとした。
# speaker: narrator
# photo: eg_album_c012 # photo_caption: 初めて値切って買った舟
{heroine_name}は舟をランタンの下にかざして、携帯で写真を一枚撮った。そのまま、もう何か文字を打っている。
# speaker: heroine
# emotion: shy
# voice: eg_cairo_arrival_stall_009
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

// ───── 【宿・眠る前】最初の夜。手紙の一度目の読み（設計 5章「手紙の三度の読み」の1、6章「宿の最初の夜」）。
// 2026-12-14：一から書き直した（REDESIGN_20261213.md 2-5「訃報」・3-20 の宿・1-5）。声と写真は付けていない。
// 初めて宿で休む夜に一度だけ。先にルクソールへ発ったときは、出発の時点の駅の版（eg_cairo_depart.ink の eg_cairo_depart_first_night）
// が代わりに流れる（どちらかを一度だけ。同じフラグ eg_letter_read_1 を立てる）。
// - 入り：ハーゼムは「死んだばあちゃんに、叱られた」と駆けこむ。手紙の一行目「どうせ寝ころんで読むんでしょう。起きなさい」で跳ね起きて、
//   お茶をこぼした。祖母の口の悪さ（名刺の「カイロ一」に赤で二重線を引いて送り返した）から入り、悲しみの言葉は短くする。
// - 読み1「金は／舟の腹／十二」。十二艘は、祖父の舟大工が彫った、上り舟と下り舟の六組。
// - 舟の字（3-20 の宿。FE1）：帆を張った舟の字は「川を上る（南へ行く）」、帆のない舟の字は「川を下る（北へ行く）」。帆だけの字は「息」「風」。
//   ハーゼムが宿のメモ用紙に描く。ファルーカの見習いの子の話を先に聞いていれば、彼女が受ける。
// - 十二艘は先月ハーゼムがアドリーに売った。ハーゼムの目が彼女の舟へ行くのは、軽い疑いの種として残した（彼女が「今、見たでしょ」と言い、彼は扇風機と言う）。
// - ラシードの十倍の値と、彼女の「売りません」。主人公の3択はどれも正解にしない（「売ってもいいのでは」には、彼女が自分で決めると返す）。
//   四十年、ナビーラは一ポンドも引かず、ラシードは一ポンドも足さなかった。ロビーの上り4をめぐる、ラシードと支配人の押し問答。
// - 手紙の最後の行は、ナビーラのなぞなぞの書き方。答えを知りたければ、スフィンクスの前で（大スフィンクスの対決の種）。
// - サラーハは、取り立ての重さでなく可笑しさで入れる（柱の陰を見て見ぬふりで、帳面に「不在」と書く）。
// - 終わりは、彼女が手帳に二つの舟の字を描き、明日アドリーの帳面を見に行く、の好奇心。
// 時刻の札は付けない。手紙の品物は、ここでは渡さない（ハーゼムが持っている。南行きの寝台で預かる）。
=== eg_cairo_hotel_first_night ===
# scene
# at: hotel cairo_hotel
# priority: -3
# when: not flag eg_letter_read_1
# on_done: set eg_letter_read_1
# person: eg_hazem
# person: eg_rashid
# background: eg_bg_cairo_hotel
# speaker: narrator
宿のロビーは静かで、天井の扇風機がゆっくり回る音しか聞こえなかった。
# speaker: narrator
帳場の後ろの棚に、白い帆を上げた木の舟が一艘飾ってある。{heroine_name}は、膝の上の自分の舟と見比べた。
# speaker: heroine
# reaction: heroine,surprised,question
あれ？　あの舟にも、舳先に目が描いてある
# speaker: narrator
そのとき、宿の扉が勢いよく開いた。
# speaker: eg_hazem
# se: footsteps_run
いた！　よかった、まだ起きてたんだね
# speaker: narrator
ハーゼムだった。朝はアイロンのきいていたシャツが、もうしわだらけになっている。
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
# speaker: heroine
# emotion: serious
手紙、ですか？
# speaker: eg_hazem
今日、ばあちゃんの工房を片づけてたら出てきたんだ。ぼくあての手紙。一行目から、これだよ
# speaker: narrator
ハーゼムは、ばあちゃんの声をまねてみせた。思っていたより低い声だった。
# speaker: eg_hazem
「ハーゼムへ。あんたのことだから、この手紙もお茶を飲みながら寝ころんで読むんでしょう。起きなさい」
# speaker: heroine
# emotion: teasing
本当に、寝ころんで読んでたんですか？
# speaker: eg_hazem
お茶を飲みながらね。言われたとおり跳ね起きたよ。そしたら、お茶がこぼれた
# speaker: narrator
便せんの半分以上が、こぼれたお茶で薄い茶色ににじんでいた。
# speaker: heroine
# reaction: heroine,smile,music
ふふっ……ごめんなさい。でも、おばあさまの勝ちですね
# speaker: eg_hazem
いつもそうだよ。ぼくが名刺を刷るたびに、ばあちゃんは一枚取って、赤ペンで直して送り返してきた
# speaker: eg_hazem
「カイロ一」のところに、二重線を引いてね
# speaker: heroine
# emotion: teasing
だから、今の名刺は「カイロ一」が手書きなんだ
# speaker: eg_hazem
印刷したら、直されちゃうからね
# speaker: narrator
ハーゼムは長椅子に座って、便せんを灯りの下に広げた。にじまずに読める字は、ところどころにしか残っていない。
# speaker: narrator
# letter: letter
金は
# letter: letter
舟の腹
# letter: letter
十二
# speaker: heroine
# emotion: serious
「金は」「舟の腹」……「十二」？
# speaker: eg_hazem
じいちゃんは舟大工だったんだ。死ぬ前に、模型の舟を十二艘彫った
# speaker: eg_hazem
川を上る舟と、川を下る舟。二つで一組にして、六組
# speaker: eg_hazem
昔のエジプトの墓には、そういう舟を二つ一組で入れたんだ
# speaker: eg_hazem
ぼくは案内人だから、昔の字も知ってる。見てて
# speaker: narrator
ハーゼムは帳場のメモ用紙を一枚ちぎって、ボールペンで小さな舟を二つ描いた。
# speaker: narrator
片方の舟には帆があり、もう片方には帆がない。
# speaker: eg_hazem
# local_word: eg_cairo_word_khenti
帆を張った舟の字は「川を上る」。南へ行くって意味だ
# speaker: eg_hazem
# local_word: eg_cairo_word_khedi
帆のない舟の字は「川を下る」。こっちは、北へ行くって意味
# speaker: eg_hazem
ナイル川は南から北へ流れてる。それに、風はたいてい北から吹くんだ
# speaker: eg_hazem
だから、南へ行くときは帆を張って、風に押してもらう。北へ帰るときは帆を下ろして、川の流れに乗る
# speaker: heroine
# emotion: surprised
へえ……字の形で、風の向きまでわかるんだね
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: heroine
    # term: eg_term_felucca
    ファルーカの見習いの子も言ってたね。帆を上げてるのが、川を上る舟だって。字まで同じなんだ
}
# speaker: eg_hazem
# local_word: eg_cairo_word_tjau
帆だけを描いた字もあるよ。そっちは「息」とか「風」って意味
# speaker: heroine
# emotion: smile
じゃあ、川を上る舟は、風の息に押されて上っていくんだね
# speaker: eg_hazem
それ、いいね。今度、お客さんに言ってもいい？
# speaker: heroine
# emotion: teasing
どうぞ。自分で思いついた顔で、言ってくださいね
# speaker: eg_hazem
ばあちゃんは、その十二艘を工房の棚に四十年飾ってた。一艘も売らなかったんだ
# speaker: eg_hazem
……なのに先月、ぼくが十二艘とも売っちゃった。借金があってさ
# speaker: heroine
# emotion: surprised
アドリーさんのお店に……？
# speaker: eg_hazem
そう。ばあちゃんは止めなかったよ。「舟は運ぶためにある。飾るためじゃない」ってさ
# speaker: eg_hazem
いつもの、口の悪い言い方でね
# speaker: narrator
ハーゼムは、{heroine_name}の膝の上の舟をちらりと見た。それから急に、天井の扇風機の方へ目をそらした。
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
彼女は笑った。それでも、膝の上の舟を、胸の前へ少しだけ引き寄せた。
# speaker: narrator
そのとき、宿の扉がもう一度開いた。今度は、そっと静かに開いた。
# speaker: narrator
白い口ひげの老人が入ってきた。仕立てのいい背広を着ているのに、靴だけは白く埃をかぶっている。
# speaker: eg_rashid
# unnamed
夜分に失礼。この宿に、舟の写真を載せたお嬢さんが泊まっていると聞いてね。……ああ、あなただ
# speaker: eg_hazem
ラシードさん……
# speaker: eg_rashid
# cutin: name
ラシードだ。手作りの模型を集めている。ナビーラの工房には、四十年通った客だ
# speaker: eg_hazem
ナビーラは、ばあちゃんの名前だよ
# speaker: eg_rashid
# term: eg_term_pound
四十年間、あの人はわたしに一ポンドもまけなかった。わたしも、一ポンドも多く払わなかった
# speaker: eg_rashid
……いい取引相手だった
# speaker: eg_rashid
その舟の綱の結び目を、写真で見た。あれは、あの人の亡くなったご主人の結び方だ。間違いない
# speaker: eg_rashid
十二艘のうち四艘は、もうアドリーの店で買ってある
# speaker: eg_rashid
お嬢さん、その舟を譲っていただきたい。あなたが払った値段の、十倍を出そう
# speaker: eg_hazem
ぼくなら二十倍出す！　……と言いたいけど、今はお金がない！
# speaker: eg_rashid
君には聞いていない
# speaker: narrator
ラシードは、{heroine_name}だけを見ていた。答えを急かす様子はない。言うべき値段は言った、という顔だった。
# speaker: narrator
彼女が、こちらを見た。
* [「売ってもいいんじゃない？」 # option: suggest_sale]
    # set: eg_cairo_suggested_sale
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
売りません
# speaker: heroine
# term: eg_term_haggling
初めて自分で選んで、自分で値切って買った舟なんです。中に何が入っていても、いなくても
# speaker: narrator
ラシードは怒らなかった。むしろ、少し満足そうにうなずいた。
# speaker: eg_rashid
値段というのは、約束だ。約束の値より一ポンドでも高ければ、わたしは買わずに帰る
# speaker: eg_rashid
今夜は、売ってくれる人がいなかった。それだけのことだ
# speaker: narrator
そう言うと、ラシードは帳場の後ろの棚の方へ向き直った。白い帆の舟が飾ってある棚だ。
# speaker: eg_rashid
支配人。あの舟は、いくらかね
# speaker: eg_cairo_hotel_manager
あれは、当館の飾りでございます。売り物ではございませんので
# speaker: eg_rashid
先月、きみがアドリーの店で買った舟だろう。きみが払った値段に、二割足して払おう。それが正しい値段だ
# speaker: eg_cairo_hotel_manager
ですから、売り物では……
# speaker: eg_rashid
では、三割足そう
# speaker: eg_hazem
四割足してくれたら、ぼくが仲介するよ
# speaker: eg_cairo_hotel_manager
# reaction: heroine,exasperated,sweat
お客さま。当館のロビーは、競りの会場ではございません
# speaker: narrator
支配人は、ほとんど泣きそうな声だった。ラシードはそれ以上何も言わず、棚の舟を長いこと見ていた。
# speaker: narrator
ハーゼムが、便せんのいちばん下を指さした。
# speaker: narrator
茶色くにじんだ所に、短い行が一つだけある。字の形が、うっすら見える程度だ。
# speaker: eg_hazem
最後の行だけ、どうしても読めないんだ
# speaker: eg_rashid
……見せなさい
# speaker: narrator
ラシードは便せんを灯りにかざして、すぐに下ろした。口ひげの下で、口元が少し笑った。
# speaker: eg_rashid
読めなくていい。これは、あの人がなぞなぞを書くときの書き方だ
# speaker: eg_rashid
四十年前、あの人がわたしに出して、わたしがとうとう解けなかったなぞなぞだ
# speaker: heroine
# emotion: surprised
なぞなぞ……？　答えを知ってるんですか？
# speaker: eg_rashid
問題は覚えている。答えは、あの人が教えないまま逝ってしまった
# speaker: eg_rashid
四十年、毎週聞いた。そのたびに、「また来週」と言われたよ
# speaker: eg_rashid
知りたければ、ギザへ来なさい。スフィンクスの前でなら、その問題を出してもいい
# speaker: eg_rashid
スフィンクスの前では、なぞなぞで決着をつけるのが昔からの筋だ
# speaker: narrator
ラシードは軽く帽子に手をやって、扉へ向かった。
# speaker: narrator
支配人が「タクシーをお呼びしましょうか」と聞くと、「歩く」とだけ答えた。
# speaker: narrator
扉が閉まりきる前に、ラシードと入れ替わりで、誰かが外からのぞきこんだ。
# speaker: narrator
髪をきちんと分けて、分厚い帳面をわきに抱えた男だった。
# speaker: narrator
ハーゼムは、いつの間にかロビーの柱の陰に隠れていた。でも、柱は彼の体より少し細かった。
# speaker: eg_salah
# unnamed
夜分にどうも。……こちらに、ハーゼムさんはいらしていませんか
# speaker: narrator
支配人は、ほんの一瞬だけ柱の方を見てから、首を振った。
# speaker: eg_cairo_hotel_manager
さあ。存じません
# speaker: narrator
帳面の男も柱を見た。柱からはみ出したシャツの肘を、しばらく見ていた。
# speaker: narrator
それから帳面を開いて、何か書きこんだ。
# speaker: eg_salah
# unnamed
「本日、宿にて不在」。……宿の方がそうおっしゃるなら、そういうことにしておきます。また参ります
# speaker: narrator
帳面の男は丁寧に頭を下げて、出ていった。足音が遠くなるまで、ハーゼムの肘は柱の陰からはみ出したままだった。
# speaker: heroine
# emotion: teasing
今の人、ハーゼムさんの肘をずっと見てましたよ
# speaker: eg_hazem
友だちだよ。……たぶん、カイロでいちばん礼儀正しいやつ
# speaker: eg_hazem
それより、十二艘の行き先なら、アドリーの帳面に書いてあるよ
# speaker: eg_hazem
あいつは、誰に何を売ったか、全部帳面につけてるから
# speaker: narrator
ハーゼムが帰った後、ロビーには扇風機の音だけが戻った。
# speaker: narrator
{heroine_name}は長椅子に座ったまま、膝の上の舟を耳の横に持ち上げて、そっと振った。
# speaker: heroine
# emotion: serious
……何の音もしないね
# speaker: narrator
それから、テーブルに残ったメモ用紙を引き寄せて、ハーゼムが描いた二つの舟の字を自分の手帳に写した。
# speaker: heroine
# emotion: smile
帆を張って川を上る舟と、帆を下ろして川を下る舟。……わたしの舟は、上る舟だ
# speaker: heroine
明日、アドリーさんに帳面を見せてもらおう。十二艘の舟が、今どこにあるのか知りたい
-> END

// ───── 【宿・起きた後】サイードのパン（毎朝ひとつずつ、5回）。
// 設計 6章「宿の朝」。どれも短い。毎朝、ギザのふもとから自転車でダウンタウンの宿々へパンを届ける。
// 種明かしの手がかりを一つずつ積む（どれも、言い切らない）：パンの印（舳先の目）・ギザのふもと・手の傷・印は昔の仕事場の印・結び目。
// サイードはナビーラとの約束（孫が自分で働き出すまで黙っている）を守るので、自分からは何も話さない。ヒロインが話しかけ続ける。
// パン1・3は、会話の手がかり（推理クイズCの資料 eg_clue_cairo_bread_mark・eg_clue_cairo_said_scar。Cの場所の記録 cairo_nazlet_el_samman の資料）を
// # on_done: clue で渡す。パン5の「ほどくのは、自分で決めてから」は、ギザで彼女が舟を開ける時の言葉の種。
// 並びは小さい優先度から調べるので、+2（パン5）から+6（パン1）の順に「前の一つを見たか」を見て、一朝に一つだけ流れる。
// 告白の返事を待つ朝（+1 の書き置き。サイードが届ける）から、屋上の返事のデートまでは、パンを出さない（名前付きの条件 eg_cairo_answer_waiting。
// 彼女は屋上で待っていて、食堂にいないため。2026-12-07）。
// フィナーレの後（エピローグの前の街歩き）も、パンを出さない（# until: done eg_cairo_finale_battle。サイードはフィナーレで名乗り、
// 師匠の口ぐせで弟子と分かり、彼女は舟の結び目をほどくので、名乗り直し・「木を削っていた」・「ほどくな」が食い違う。2026-12-07 の点検 G1-04）。
// 名乗りはパン2（# cutin: name）。それまでのサイードの行は、どれも # unnamed（呼び名「パン売りの男」）。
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
# voice: eg_cairo_bread_1_003
舟に目がある。……わたしの舟にも、舳先に目が描いてあるよね
# speaker: narrator
振り返ると、男はもう自転車にまたがっていた。籠のパンは、まだ半分以上残っている。次の宿へ届けに行くのだろう。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_bread_1_004
# photo: eg_album_c029 # photo_caption: 外はぱりっと、中は空っぽのパン
……おいしい。外はぱりっとしてて、中は空っぽなんだ
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_bread_1_005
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
# voice: eg_cairo_bread_2_001
おはようございます。あの、このパンって、どこで焼いてるんですか？
# speaker: eg_said_baker
# unnamed
ギザだ
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_bread_2_002
ギザって……ピラミッドのある、あのギザですか？
# speaker: eg_said_baker
# unnamed
ピラミッドのふもとの町だ。毎朝焼いて、自転車に積んで、ここまで来る
# speaker: heroine
# voice: eg_cairo_bread_2_003
自転車で？　遠くないですか？
# speaker: eg_said_baker
# unnamed
遠い。だから、早く起きる
# speaker: heroine
# voice: eg_cairo_bread_2_004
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
サイードが、宿に届ける分のパンを紙に包んでいる。指の動きがとても速い。
# speaker: narrator
# photo: eg_album_c032 # photo_caption: 親指から手首へ走る、白い古傷
{heroine_name}は、その手を見ていた。親指の付け根から手首にかけて、白い古傷が一本走っている。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_bread_3_001
その傷、痛くないですか？
# speaker: eg_said_baker
昔の傷だ
# speaker: heroine
# voice: eg_cairo_bread_3_002
パンを焼いてて、けがしたんですか？
# speaker: eg_said_baker
いや。……木を削っていた
# speaker: narrator
サイードはそれ以上何も言わずに、紙の端を折りこんだ。折り目は、定規を当てたようにまっすぐだった。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_bread_3_003
……木を、削っていた
# speaker: narrator
# photo: eg_album_c033 # photo_caption: 舟の舳先をなでる指
# term: eg_term_bread_bicycle
自転車が角を曲がって見えなくなってから、{heroine_name}は、自分の舟の舳先を指でそっとなでた。
-> END

=== eg_cairo_bread_4 ===
# scene
# sources: none
# at: hotel cairo_hotel
# priority: +3
# when: not condition eg_cairo_answer_waiting
# when: seen eg_cairo_bread_3
# until: done eg_cairo_finale_battle
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# speaker: narrator
今朝のパンにも、舟の舳先と目の焼き印が押してあった。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_bread_4_001
サイードさん。この印、目ですよね。なんの印なんですか？
# speaker: eg_said_baker
昔の仕事場の印だ
# speaker: heroine
# voice: eg_cairo_bread_4_002
パン屋さんの前に、働いてた所ですか？
# speaker: eg_said_baker
……もう、なくなった仕事場だ
# speaker: narrator
# photo: eg_album_c034 # photo_caption: パンの道は「窯から、口まで」
サイードは少しだけ黙った。それから籠のパンを一枚取って、印を指さした。
# speaker: eg_said_baker
舟の目だ。舟が道を間違えないように、舳先に目を描く
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_bread_4_003
パンにも、間違えちゃいけない道があるんですか？
# speaker: eg_said_baker
ある。窯から、人の口までの道だ
# speaker: narrator
# term: eg_term_bread_bicycle
それが冗談だったのかどうか、{heroine_name}には分からなかった。サイードは、もう自転車のベルを鳴らしていた。
-> END

=== eg_cairo_bread_5 ===
# scene
# sources: none
# at: hotel cairo_hotel
# priority: +2
# when: not condition eg_cairo_answer_waiting
# when: seen eg_cairo_bread_4
# until: done eg_cairo_finale_battle
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# speaker: narrator
今朝の{heroine_name}は、舟を持って食堂に下りてきた。
# speaker: narrator
部屋に置いていくと、誰かが取りに来そうな気がするから、と言っていた。
# speaker: narrator
籠を下ろしていたサイードの手が、途中で止まった。
# speaker: narrator
サイードは、舟の帆の綱の小さな結び目を、長いこと見ていた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_bread_5_001
……サイードさん？
# speaker: eg_said_baker
いい結び目だ
# speaker: narrator
# photo: eg_album_c035 # photo_caption: 舟に触れそうになった指
サイードは舟に触れなかった。触れそうになった指を、パンの籠の縁へ戻した。
# speaker: eg_said_baker
この結び目は、ほどくな
# speaker: eg_said_baker
ほどくときは、自分で決めてからにしろ。誰かに言われたからじゃなくてな
# speaker: heroine
# emotion: serious
# voice: eg_cairo_bread_5_002
……はい
# speaker: narrator
返事をしてから、{heroine_name}は、どうして自分が「はい」と答えたのか考えているようだった。
# speaker: heroine
# emotion: smile
# photo: eg_album_c036 # photo_caption: パン屋さんに、まじめに返事をした朝
# voice: eg_cairo_bread_5_003
変なの。パン屋さんに舟のことを言われて、まじめに返事しちゃった
-> END

// ───── 【宿・眠る前】ルクソールのクリアの後、まだスフィンクスのなぞなぞを解いていない夜（一度だけ）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 三度目の読みには、竜骨の写しの「フルン（窯）」と、なぞなぞの答えの両方が要る。彼女は「捜査会議」と言って物を並べ、写しを手紙に当てて「窯」までは読む。
// その前の字が、いちばん下のなぞの行と同じ書き方だと気づく。なぞの文を知っているのはラシードだけで、彼はスフィンクスの前でしか問わない（最初の夜）。
// 終わりは、ギザへ行って、ラシードに、なぞを出させる、の好奇心。
=== eg_cairo_hotel_riddle_hint ===
# scene
# at: hotel cairo_hotel
# priority: -4
# when: city luxor
# when: not clue eg_clue_cairo_aish
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
ロビーの長椅子の前の低いテーブルに、{heroine_name}が、お店でも開くみたいに物を並べていた。
# speaker: narrator
茶色くにじんだ手紙と、竜骨の写しを挟んだ手帳と、鉛筆だ。
# speaker: heroine
# emotion: teasing
これより、捜査会議を始めます。助手さんの席は、そこね
# speaker: narrator
彼女が指さしたのは、長椅子の自分の隣だった。
# speaker: heroine
# emotion: serious
見てて。竜骨の写しを、手紙の真ん中の行に重ねると……
# speaker: narrator
竜骨の写しの灰色の線を、便せんのにじんだ所に並べてみる。
# speaker: narrator
字の形だけがうっすら残っている所と、線の曲がり方が、ぴたりと重なった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# local_word: eg_luxor_word_furn
フルン。……「窯」だ。ナビーラさん、手紙にも同じ字を書いてたんだ
# speaker: heroine
# emotion: serious
でも、その前の字が読めない。この字の形、いちばん下のなぞなぞの行と同じ書き方なの
# speaker: narrator
便せんのいちばん下の、ナビーラのなぞなぞの行は、初めて手紙を読んだ夜から、にじんで読めないままだ。
# speaker: heroine
# emotion: teasing
# item_out: eg_cairo_riddle_notes 1
なぞなぞの文を知ってるのは、ラシードさんだけ
# speaker: heroine
# emotion: teasing
で、そのラシードさんは、スフィンクスの前でしか問題を出してくれない
# speaker: heroine
場所にうるさい人だよね。値段にもうるさいけど
# speaker: narrator
彼女は手紙をたたみ、写しを手帳に戻して、鉛筆を耳にはさんだ。
# speaker: heroine
# emotion: smile
決めた。ギザへ行こう。スフィンクスの前で、ラシードさんになぞなぞを出してもらう
# speaker: heroine
# reaction: heroine,teasing,music
助手さん、明日は早起きね。あの人、きっと歩いて、先に着いてるから
-> END

// ───── 【宿・眠る前】手紙の三度目の読み。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// ルクソールのクリア（竜骨の写し）と、スフィンクスのなぞなぞ（答えの手がかり eg_clue_cairo_aish）の両方の後に、一度だけ。
// 彼女は「捜査会議」を開く（なぞの手前の夜を見ていれば、二回目）。ハーゼムが厨房から茶のグラスを三つ持ってきて、
// 支配人が、手紙のそばから茶を遠ざけ、天井の扇風機を止める（にじみの元は、ハーゼムのこぼした茶）。
// 読み方：竜骨の写しの彫りが、にじんだ字の「フルン（窯）」と重なる。その前の字は、スフィンクスの前でラシードの紙から形のまま写した、
// なぞの最初の言葉「毎朝」と同じ形。一度つながると、残りが読める：「舟の腹から出た金は／毎朝／窯の腹から」。「入っている」ではなく「出た」。
// ハーゼムは、開けた十艘が空だったので「ぼくが開ける前に、誰かが出した」と考え、ラシード・アドリー・支配人の順に疑う。
// 支配人を疑ったところで、彼女が順番（支配人が買ったのは、ハーゼムが開けて売った後）で崩す。
// ハーゼムは窯の種類を指で数え、三本目の「パン」を素通りする。彼女は灯りの消えた食堂のパンの台を見るが、言わない（推理クイズCの前に答えを言わない）。
// ハーゼムの目が上り1へ行く（縫ってある＝誰かが後から閉じた。次の朝のすり替えの前触れ）。最初の夜の「今、見たでしょ」「扇風機を見てた」を、
// 支配人の「扇風機は、先ほど、お止めいたしました」で崩す。主人公の3択は、どれも彼女の判断を代わりに決めない。
// 終わりは「明日の朝、確かめること」（食堂のパンと、ハーゼム）の好奇心。すり替えの場面の頭が、その二つを受ける。
=== eg_cairo_third_reading ===
# scene
# at: hotel cairo_hotel
# priority: -1
# when: city luxor
# when: clue eg_clue_cairo_aish
# when: not flag eg_letter_read_3
# on_done: set eg_letter_read_3
# on_done: clue eg_clue_cairo_third_reading
# person: eg_hazem
# person: eg_cairo_hotel_manager
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
夜のロビーで、{heroine_name}が長椅子の前の低いテーブルに、三つの物を並べていた。
# speaker: narrator
茶色くにじんだ手紙と、竜骨の写し。
# speaker: narrator
それから、なぞなぞを写した手帳の頁。スフィンクスの前で、ラシードの紙から一字ずつ、字の形のまま写したものだ。
{ cond("seen eg_cairo_hotel_riddle_hint"):
    # speaker: heroine
    # emotion: teasing
    第二回、捜査会議です。今日は、なぞなぞの文がちゃんと手帳に写してあります
- else:
    # speaker: heroine
    # emotion: teasing
    これより、捜査会議を始めます。助手さんの席は、そこね
    # speaker: narrator
    彼女が指さしたのは、長椅子の自分の隣だった。
}
# speaker: narrator
厨房の戸が開いて、ハーゼムが出てきた。湯気の立つグラスを三つ、盆にのせている。
# speaker: eg_hazem
# local_word: eg_cairo_word_shai
会議には、お茶がいるだろ？　シャイをもらってきたよ。厨房に知り合いがいるんだ
# speaker: narrator
盆がテーブルに置かれる前に、支配人が音もなく現れた。そして、グラスを三つとも隣のテーブルへ移した。
# speaker: narrator
それから壁のつまみを回して、天井の扇風機を止めた。
# speaker: eg_cairo_hotel_manager
お手紙のそばには、お茶も風も置かないことにいたしましょう。当館の決まりでございます
# speaker: eg_hazem
いつからの決まり？
# speaker: eg_cairo_hotel_manager
今からでございます
# speaker: heroine
# reaction: heroine,teasing_big,music
ふふっ。この手紙をにじませたのは、誰のお茶でしたっけ？
# speaker: eg_hazem
……ぼくのお茶です
# speaker: heroine
# emotion: serious
じゃあ、始めます。見てて
# speaker: narrator
彼女は竜骨の写しを、便せんの真ん中の行の横に並べた。
# speaker: narrator
茶色くにじんだ中に、字の形だけがうっすら残っている所だ。
# speaker: narrator
写しの灰色の線と、にじんだ字の曲がり方が、ぴたりと重なった。
# speaker: heroine
# local_word: eg_luxor_word_furn
フルン。……「窯」だ
# speaker: eg_hazem
また窯か。竜骨にも窯、手紙にも窯だ
# speaker: heroine
それから、その前の字。こっちは、なぞなぞの字と比べるの
# speaker: narrator
# item_out: eg_cairo_riddle_notes 2
彼女は、なぞなぞを写した手帳の頁を、便せんの横に並べた。
# speaker: narrator
なぞなぞは「毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる」。その最初の言葉の、字の形を見る。
# speaker: narrator
便せんのにじみの中にも、同じ形の字があった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# local_word: eg_cairo_word_kull_sabah
……毎朝
# speaker: narrator
一つわかると、ほかの字もするすると読めた。ただの染みに見えていた所が、急に言葉として読めるようになった。
# speaker: narrator
# letter: letter
舟の腹から出た金は
# letter: letter
毎朝
# letter: letter
窯の腹から
# speaker: heroine
# emotion: serious
舟の腹から出た金は……毎朝、窯の腹から
# speaker: eg_hazem
……出た？
# speaker: narrator
ハーゼムが、便せんに鼻がつくほど顔を近づけた。
# speaker: narrator
支配人は、隣のテーブルのグラスを、さらに一つ向こうのテーブルへ移した。
# speaker: eg_hazem
「入ってる」じゃなくて、「出た」？　ぼくが開けた十艘は、どれも空っぽだった
# speaker: eg_hazem
ってことは、ぼくが開ける前に、誰かが金を出したんだ
# speaker: eg_hazem
誰だ？　ラシードさんか？　いや、あの人は、払った値段の分しか取らない
# speaker: eg_hazem
アドリーか？　いや、あいつは売った客を帳面につけるだけだ
# speaker: narrator
ハーゼムは、ゆっくりと帳場のほうを見た。
# speaker: eg_hazem
……支配人さん。先月、上りの舟を一艘買ったよね
# speaker: eg_cairo_hotel_manager
お客さま。……当館のロビーは、取り調べの会場でもございません
# speaker: narrator
支配人は、ほとんど泣きそうな声だった。{heroine_name}は手帳で口もとを隠している。笑いをこらえて、肩が震えていた。
# speaker: heroine
# emotion: teasing
はい、そこまで。支配人さんがアドリーさんのお店で舟を買ったのは、ハーゼムさんが開けて売った後です
# speaker: heroine
# emotion: teasing
順番が合いません
# speaker: eg_hazem
……あ
# speaker: eg_cairo_hotel_manager
恐れ入ります。お客さまのほうが、よほど名探偵でいらっしゃいます
# speaker: eg_hazem
じゃあ、窯のほうだ。窯ってなんだよ。カイロに窯がいくつあると思ってるんだ、ばあちゃん
# speaker: narrator
彼は指を折って数えはじめた。
# speaker: eg_hazem
焼き物の窯。ガラスの窯。パンの窯。炭焼きの窯。レンガの窯……
# speaker: narrator
ハーゼムは三本目の指も、何も気にせずに折った。そのまま、四本目、五本目と数えていく。
# speaker: narrator
{heroine_name}は黙って、ロビーの奥を見ていた。
# speaker: narrator
灯りの消えた食堂に、毎朝、焼きたてのパンの籠が置かれる台がある。
{ cond("seen eg_cairo_bread_1"):
    # speaker: narrator
    舳先の目の焼き印を押したパンが、毎朝あそこに届く。
}
# speaker: heroine
# emotion: serious
……毎朝、窯の腹から
# speaker: eg_hazem
なに？　何か分かった？
# speaker: heroine
# emotion: teasing
まだ言わない。探偵は、確かめてから言うものでしょ
# speaker: eg_hazem
……ぼくがまだ開けてない舟は、二艘だけなんだ。上り6と……
# speaker: narrator
ハーゼムは、テーブルの端に置いた白い帆の舟を見た。{heroine_name}の舟だ。
# speaker: narrator
舟の腹の板は、細い縄で縫いつけてある。
# speaker: eg_hazem
縫ってあるってことは……誰かが、あとから閉じたってことだよな
# speaker: narrator
それから急に、天井の方へ目をそらした。
# speaker: heroine
# emotion: teasing
今、舟を見たでしょ
# speaker: eg_hazem
扇風機を見てたんだよ
# speaker: eg_cairo_hotel_manager
扇風機でしたら、先ほどお止めいたしました
# speaker: narrator
天井の羽根は、一枚も動いていなかった。
# speaker: eg_hazem
……止まってる扇風機を、見てたんだよ
# speaker: heroine
# reaction: heroine,teasing_big,music
カイロ一の、止まってる扇風機だね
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
    # reaction: heroine,teasing,music
    助手さんがそれを聞くのは、まだ早いです。……でも、ちょっとだけ教えてあげる
    # speaker: heroine
    # emotion: smile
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
# speaker: narrator
彼女は閉まった戸をしばらく見ていた。それから手帳の新しい頁を開いて、鉛筆で書いた。
# speaker: narrator
# letter: note
明日の朝、確かめること。
# letter: note
一、食堂のパン。
# letter: note
二、ハーゼムさん。
# speaker: heroine
# reaction: heroine,teasing,music
助手さん。明日は、早起きね
-> END

// ───── 【宿・起きた後】ハーゼムのすり替え。三度目の読みの次の朝（+7。パンの朝の後）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 頭は、ゆうべの「確かめること」を受ける。一つ目：朝いちばんの食堂で、パンの印と舟の舳先の目を見比べる（パン1を見ていれば）。二つ目：ハーゼムが来る。
// ハーゼムが、アイロンをかけ直したシャツで来て、シャイのグラスを倒す。今度だけは、わざと。騒ぎの間に、上り1を、ハーン・ハリーリの土産の舟とすり替える。
// 彼女は帆の綱の結び目で見抜く（偽の舟は固結び。舳先の目は、ゆうべハーゼムが描いたばかりで、絵の具が指に移る）。
// 「……今の、少し悲しかった」（バイブル「傷ついたとき」。2026-12-13 のユーザーの答えで残す）。すぐには許さず、謝る機会を、彼に自分から渡す。
// 主人公の受け方（彼女に任せる／一緒に待つ／ハーゼムに怒る）は、どれでも話が進み、フラグ（eg_cairo_swap_her_call・_together・_angry）を
// カイロのエピローグのハーゼムの一言が読む（任せる＝先に言わせてくれた、待つ＝二人で待ってくれた、怒る＝怒鳴ってもらった）。
// ハーゼムの芯「頼んで、断られるのが、こわかった」。彼女の返し「断るかもしれない。でも、頼まれないほうが、もっといや」。
// 罰：彼女が今日の名刺の「カイロ一の」に二本線を引いて（ナビーラが刷った名刺を直したのと同じ）、「カイロ一の、お茶こぼし」と書き足す。
// 今日一日、その名刺で案内して、配ること。カルナックを終えていれば、ハーゼムは「（自称）より、ひどい」。二人で笑う。
// ファルーカのデートを終えていれば、石の舟の競争（ホルスは木の舟に色を塗って石に見せ、浮いた）で彼女がからかう。終えていなければ、絵の具の一言だけ。
// 終わりに、支配人がラシードの伝言を渡す（ギザのフィナーレの入口。フィナーレの地図の条件はこの場面を見たこと）。
// 支配人は宿の舟を一晩貸すことになり、「一晩だけ」を三度言う（ギザのフィナーレのラシード「一晩だけです、と三度言った」）。
// ハーゼムは、罰の名刺の一枚目を、支配人の胸のポケットに差す。支配人「……よく、存じております」。
=== eg_cairo_hazem_swap ===
# scene
# at: hotel cairo_hotel
# priority: +7
# when: flag eg_letter_read_3
# person: eg_hazem
# person: eg_cairo_hotel_manager
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
朝いちばんの食堂で、{heroine_name}は窓際の席に座り、パンの皿の横に白い帆の舟を置いていた。
{ cond("seen eg_cairo_bread_1"):
    # speaker: narrator
    パンに押された舳先の目の焼き印と、舟の舳先に描かれた目。
    # speaker: narrator
    彼女はその二つを、長いこと見比べていた。
    # speaker: heroine
    # emotion: serious
    確かめること、一つ目。……やっぱり、同じ目だ
}
# speaker: narrator
食堂の戸が開いて、ハーゼムが入ってきた。
# speaker: narrator
シャツにアイロンをかけ直したらしく、初めて会った日と同じくらい、ぴんとしている。
# speaker: heroine
# emotion: teasing
確かめること、二つ目。……向こうから来てくれた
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
# speaker: narrator
騒ぎは、一分もかからずに片づいた。
# speaker: eg_hazem
じゃあ、ぼくは今日、急ぐから！　ほんとに、ごめん
# speaker: narrator
ハーゼムは、来たときよりも早足で戸口へ向かった。
# speaker: narrator
{heroine_name}は席に戻って、舟を手に取った。いつものように、帆の綱を指でなぞる。
# speaker: narrator
その指が、止まった。
# speaker: heroine
# emotion: surprised
……結び目が、違う
# speaker: narrator
帆の綱の端が、ただの固結びになっている。
# speaker: narrator
舳先の目をなでた指先には、乾ききっていない黒い絵の具が、うっすら付いていた。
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
    # speaker: narrator
    帳場の奥で、支配人が布巾を取り落とした。
    # speaker: heroine
    # emotion: serious
    ……怒ってくれて、ありがとう。でも、先にハーゼムさんの口から聞きたいの
    # speaker: heroine
    ハーゼムさん。わたしが「返して」って言う前に、何か言うことはない？
-
# speaker: narrator
ハーゼムが、ゆっくり振り返った。上着の内側から、白い帆の舟を出す。
# speaker: narrator
帆の綱が正しく結んである、本物の舟だった。
# speaker: eg_hazem
……ごめん
# speaker: eg_hazem
ハーン・ハリーリの土産物屋で、いちばん似てる舟を買ったんだ
# speaker: eg_hazem
目は、ゆうべぼくが描いた。……絵の具が、乾かなかった
# speaker: eg_hazem
お茶は、わざとこぼした。……わざとこぼしたのは、生まれて初めてだよ
# speaker: heroine
# emotion: serious
……どうして
# speaker: eg_hazem
ゆうべ、手紙を「舟の腹から出た金」って読んだだろ
# speaker: eg_hazem
その金がどこかにしまってあるなら、縫って閉じてある舟の中だと思ったんだ
# speaker: eg_hazem
開けて金があれば、今月末の返済に間に合う。なかったら、それで終わりにできる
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
開けるかどうかは、わたしが決める
# speaker: heroine
でも、開けるときは、ハーゼムさんにもそばにいてほしい。ナビーラさんの孫なんだから
# speaker: eg_hazem
……うん
# speaker: narrator
彼女は偽物の舟を拾い上げて、ハーゼムの手に返した。
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_felucca
    ファルーカの船頭さんに、神さまたちの石の舟の競争の話を聞いたの
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_horus
    ホルスは木の舟に色を塗って、石の舟に見せかけて勝ったんだって
    # speaker: eg_hazem
    ずるいな、ホルス。……ぼくと同じだ
    # speaker: heroine
    # reaction: heroine,teasing,music
    ううん。ホルスは、ちゃんと絵の具を乾かしてから、川に出したと思う
- else:
    # speaker: heroine
    # emotion: teasing
    これは、ハーゼムさんに返すね。目、上手に描けてるよ
    # speaker: heroine
    # emotion: teasing
    今度描くときは、ちゃんと乾かしてから持ってきてね
}
# speaker: heroine
# emotion: teasing
それと。……罰は受けてもらいます
# speaker: eg_hazem
罰……？
# speaker: heroine
今日の名刺、出して
# speaker: narrator
ハーゼムは胸のポケットから、名刺を出した。
# speaker: narrator
今朝書いたばかりの、手書きの「カイロ一の」のインクが、まだ少し光っている。
# speaker: narrator
{heroine_name}は手帳の鉛筆で、その「カイロ一の」に、まっすぐ二本線を引いた。
# speaker: eg_hazem
……ばあちゃんみたいなことを！
# speaker: heroine
# reaction: heroine,teasing_big,music
まだ続きがあります
# speaker: narrator
そして、線の上に小さく書き足した。
# speaker: narrator
# letter: note
カイロ一の、お茶こぼし
# speaker: heroine
# emotion: teasing
今日一日、この名刺で案内すること。お客さんに配るのも、この名刺ね
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: eg_hazem
    「（自称）」より、ひどいよ……
    # speaker: heroine
    # emotion: teasing
    ハーゼムさん、カイロの名刺には「（自称）」を写さなかったでしょう？　だから、代わりにわたしが書いたの
- else:
    # speaker: eg_hazem
    ……ひどい。ばあちゃんより、ひどい
}
# speaker: eg_hazem
……でも、これはほんとにカイロ一だな。手紙にもこぼしたし、今朝もこぼした
# speaker: narrator
ハーゼムが先にふき出した。{heroine_name}もこらえきれずに笑い出し、笑いながら、目の端を指の背でぬぐった。
# speaker: narrator
食堂の戸口に、支配人がたたんだ紙を一枚持って立っていた。騒ぎが終わるのを待っていたらしい。
# speaker: eg_cairo_hotel_manager
ラシード様から、ご伝言でございます。今朝、歩いてお見えになりまして
# speaker: narrator
# letter: note
ギザの台地の端で、集めた舟をすべて並べる。
# letter: note
開けるなら、全部の舟の前で。
# letter: note
ラシード
# speaker: heroine
# emotion: serious
……全部の舟の前で。うん、それがいい
# speaker: eg_hazem
でも、ラシードさんは、なんでぼくらが舟を開けたがってるって知ってるんだ？
# speaker: eg_cairo_hotel_manager
さあ。……ゆうべの会議は、たいへんお声が大きゅうございましたので
# speaker: eg_cairo_hotel_manager
それから、当館の舟も並べたいとおっしゃいまして。……一晩だけ、お貸しすることになりました
# speaker: eg_cairo_hotel_manager
一晩だけでございます
# speaker: heroine
# emotion: smile
はい。一晩だけ
# speaker: eg_cairo_hotel_manager
……一晩だけでございますよ
# speaker: narrator
三度目は、ほとんど泣きそうな声だった。
# speaker: narrator
ハーゼムが、罰の名刺を一枚、支配人の胸のポケットに差しこんだ。
# speaker: eg_hazem
舟は、ちゃんと返すから。この名刺、配る一枚目は支配人さんにあげる
# speaker: narrator
支配人は、胸の名刺を抜いて、読んだ。
# speaker: eg_cairo_hotel_manager
……よく存じております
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

// エピローグ。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// カイロのフィナーレの場面（eg_cairo_giza_pyramids.ink）の頭の # then: がこの knot を指す。読むと旅が終わる（宿の場所のファイルに置く決まり）。
// 推理クイズC（ナズレット・エル＝サンマンのファイル、epilogue の -1）の後の、同じ夜明け。場所は、ふもとの町のパン屋の前。
// ハーゼムは、金の腕輪が窯になって十五年、毎朝町じゅうに食べられていた「遺産」を数えて、泣き笑いする（彼女「おいしかったよ。遺産」）。
// すり替えの朝の主人公の受け方（フラグ3つ）で、ハーゼムの一言が変わる。サイードの「明日の朝、四時に来い」。
// 取り立て屋（サラーハ）は減らした（REDESIGN の「減らす」）：帳面に「返済の予定：毎朝、四時から」と書く一言と、十五年で初めて一枚目を逃す一言だけ。
// ラシードが今朝の一枚目を言い値どおりに買い、「四十一年目のなぞなぞ」（竜骨の窯）が解けたことをナビーラに言う。答えたのはまた自分ではないので、腹が立つ。
// 彼女は空の舟の腹に書き付けを戻して縫い直し、サイードが最後の結び目を、帆の綱と同じ結び方に直す（「舟は、運ぶためにある」）。
// ハーゼムは名刺に「カイロ一の、見習い」と書き、自転車でサイードの後を追う（すり替えの罰の「お茶こぼし」、カルナックの「（自称）」を受ける）。
// 関係の状態で、二人の最後の言葉を分ける：交際・断られた・返事を待っている（告白のデートの後）・告白していない。
// 交際の道で下り舟を持っていれば、二艘を並べる。お金の支払いは書かない。
// 背景はピラミッドの写真を借りる（パン屋の前の背景は、段4の依頼書で頼む）。
=== eg_cairo_epilogue ===
# scene
# on_done: clear
# person: eg_said_baker
# person: eg_hazem
# person: eg_rashid
# person: eg_salah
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
# reaction: heroine,teasing_big,music
宿で、毎朝ね。……おかわりもしたよ
# speaker: narrator
ハーゼムはふき出した。笑いながら、目もとを手の甲でこすっている。
# speaker: narrator
笑いすぎたのか、泣いているのか。どっちなのかは、聞かないことにした。
# speaker: eg_hazem
ばあちゃんは、全部わかってて、ぼくに舟を売らせたんだ
# speaker: eg_hazem
ぼくが舟を売って、手紙を読んで、カイロとルクソールを走り回って、最後にここへ来るってことまで
# speaker: eg_hazem
「売るなら、腹を見てからにしなさい」って、ばあちゃんに言われてた。いつもの小言だと思ってたよ
# speaker: heroine
# emotion: smile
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
    あの朝、「返して」って言われる前に、ぼくから先に言わせてくれたろ
    # speaker: eg_hazem
    あれで、泥棒にならずにすんだよ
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
# speaker: eg_rashid
今朝は、三時に起きていたではないか
# speaker: eg_hazem
あれは、まだ寝てなかったんだよ
# speaker: narrator
サラーハが帳面を開いた。ハーゼムの頁のいちばん下の、空いている行にペンを当てる。
# speaker: narrator
# letter: note
返済の予定：毎朝、四時から。
# speaker: eg_salah
働いて返すと決めた方の名前は、帳面から消しません。消すのは、返し終えた日です
# speaker: narrator
台のいちばん手前に、今朝焼けた最初の一枚が置いてあった。
# speaker: narrator
サラーハが財布を出すより先に、ラシードが杖をついて台の前に出た。
# speaker: eg_rashid
一枚、いくらだ
# speaker: narrator
サイードが値段を言った。ラシードは、言われたとおりの金を台に置いた。
# speaker: narrator
# term: eg_term_pound
一ポンドもまけさせず、一ポンドも多く払わずに。
# speaker: eg_rashid
……正しい値段だ
# speaker: eg_salah
この店が開いた朝から十五年、毎朝一枚目を買ってきましたが……逃したのは初めてです
# speaker: narrator
サラーハは二枚目を買った。それから、帳面の端に何か小さく書きこんだ。
# speaker: narrator
ラシードは、一枚目を両手で持って、ピラミッドのほうを向いた。
# speaker: eg_rashid
ナビーラ。四十一年目のなぞなぞは、ひと月もかからずに解けたぞ
# speaker: eg_rashid
……答えたのは、また、わたしではなかったがな
# speaker: heroine
# emotion: teasing
腹が立ちますか？
# speaker: eg_rashid
立つとも。……だが、焼きたてを食べながらだと、あまり腹も立たない
# speaker: narrator
# item_out: eg_cairo_riddle_notes
{heroine_name}は手帳のうしろの頁を開いて、なぞなぞの答えを最後まで書き足した。
# speaker: narrator
{heroine_name}は、パン屋の戸口の段に座って、舟の腹を縫い直していた。
# speaker: narrator
四つにたたんだ書き付けを腹の板の下に戻して、ほどいた縄を、もとの穴に一目ずつ通していく。
# speaker: heroine
# emotion: smile
この書き付けは、もとの場所に戻しておくね。「毎朝、お返しします」って、ちゃんと毎朝返してもらってるもの
# speaker: narrator
最後の結び目で、彼女の指が迷った。
# speaker: narrator
サイードが粉のついた手を伸ばして、その結び目を一つだけ、帆の綱と同じ結び方に直した。
# speaker: eg_said_baker
舟は、運ぶためにある。……おかみさんの、ナビーラさんの口ぐせだった
# speaker: heroine
# emotion: smile
はい。だから、この舟で運びます。中身は紙一枚だけど、ここまでの旅の話が全部入ってるから
# speaker: eg_said_baker
パンを届けに行く。……道を知ってる者がいると、助かるんだが
# speaker: eg_hazem
道？　道案内なら、ぼくがカイロ一だよ
# speaker: narrator
ハーゼムは胸のポケットから名刺を一枚出して、台の上でペンを走らせた。
# speaker: narrator
それを、{heroine_name}の前に置く。
# speaker: narrator
# letter: note
カイロ一の、見習い
# speaker: heroine
# reaction: heroine,teasing,music
「お茶こぼし」は、もういいの？
# speaker: eg_hazem
四時に起きる見習いは、お茶をこぼさない。……たぶん
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: heroine
    # emotion: teasing
    「（自称）」も、付けないんだ
    # speaker: eg_hazem
    いらないよ。……見習いなのは、本当のことだから
}
# speaker: narrator
# term: eg_term_bread_bicycle
ハーゼムは籠を一つ抱えて、店の脇の古い自転車にまたがり、サイードの後を追っていった。
# speaker: narrator
ラシードは杖をついて、サラーハは帳面を閉じて、それぞれの道へ戻っていった。
# speaker: narrator
戸口の段には、二人だけが残った。焼きたてのパンが一枚、{heroine_name}の膝の上で湯気を立てている。
{
- ending_reached:
    { cond("item eg_luxor_down_boat held"):
        # speaker: heroine
        # emotion: shy
        ねえ。あなたの舟も、出して
        # speaker: narrator
        # item_show: eg_luxor_down_boat
        段の上に、帆を上げた舟と、帆を下ろした舟が、二艘並んだ。
        # speaker: heroine
        # emotion: smile
        川を上る行きの舟と、下る帰りの舟。……今度はたとえ話じゃなくて、本当に二人で帰るんだね
    }
    # speaker: heroine
    # reaction: heroine,shy,blush
    このパン、半分こしよう。ちぎるのはわたしね。大きいほうをあげる
    # speaker: heroine
    # emotion: teasing
    恋人っぽいこと、一回やってみたかったの。……冷める前に食べよう、ね
- cond("rejected"):
    # speaker: heroine
    # emotion: smile
    いい旅だったね。最後まで、いい旅の連れでした
    # speaker: heroine
    # emotion: teasing
    はい、パン半分。大きいほうをあげる。ずっと隣にいてくれた分ね
- cond("done eg_cairo_date_confession"):
    # speaker: heroine
    # emotion: serious
    返事、まだだったね。言う場所は、もう決めてあるの。ちゃんと、わたしから言うから
    # speaker: heroine
    # emotion: smile
    その前に、焼きたてを食べよう。冷めたら、昨日のパンになっちゃうから
- else:
    # speaker: heroine
    # emotion: smile
    この旅は、ずっと舟に連れていってもらったみたいだったね
    # speaker: heroine
    # emotion: smile
    次の旅は、行き先から、わたしが決める
    # speaker: heroine
    # emotion: teasing
    まずは、焼きたてのパンを半分こ。行き先を決めるのは、それから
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
