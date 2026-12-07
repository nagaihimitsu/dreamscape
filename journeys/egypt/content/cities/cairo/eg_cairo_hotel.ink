INCLUDE modules.ink
-> DONE

// カイロの宿の場所のファイル：到着（旅のオープニング）と、その続きの夜のハーン・ハリーリの露店（到着の時点の差しこみ）、
// 宿の場面（眠る前の最初の夜＝手紙の一度目の読み、起きた後のサイードのパン）、告白の答えを待つ後の朝・エピローグ・彼女の返事のデート。
// 出発（南行きの寝台列車）とカイロへ戻った朝は eg_cairo_depart.ink。
// 設計：journeys/egypt/authoring/drafts/remake_20261207/DESIGN.md（6章「カイロ（行き）」）と SCENE_PLAN.md（2章・7章）。
// 宿・宿の支配人・ハーゼム・ラシード・サイード・サラーハ・アドリーは架空。
// 【書き直し中（2026-12-07）】告白の答えを待つ後の朝・エピローグ・彼女の返事のデートは、2026-11-30 の稿のまま（SCENE_PLAN.md 11章の3で書き直す）。

// ───── 到着。cities/cairo/cairo.data.json の city の arrivalStoryId がこの knot を指す。旅の最初の場面で、必ず通る。
// 1日目の前の晩（ゲームの時計は、到着の後の9:00から）。空港からの道 → 宿の前で、ハーゼムが「カイロ一の案内人」を名乗る
// → 夜のハーン・ハリーリへ誘われる。露店と値切りは、続きの差しこみ eg_cairo_arrival_stall（払えることを頭の when で保証する）。
// ハーゼムは、まだ祖母の手紙を知らない（手紙が見つかるのは1日目。宿の最初の夜に駆けこむ）。
// 行き来の決まり（ルクソールへは夜の寝台で一晩、いつでも戻れる）を、ここで一度だけ渡す。
// 主人公の3択はどれも正解にしない。どれでも、行くと決めるのは彼女（段階1→2の小さな一歩）。
=== eg_cairo_arrival ===
# scene: arrival
# person: eg_hazem
# background: eg_bg_cairo_hotel
# ambience: eg_amb_tahrir_traffic
# speaker: narrator
# se: car_horn
空港からのタクシーは、最後の角までクラクションを鳴らしていた。
# speaker: narrator
ダウンタウンの古い宿。ビルとビルの間に、夕方の桃色が細く残っている。
# speaker: narrator
車を降りると、宿の入口の段に、アイロンのきいたシャツの青年が座っていた。立ち上がるより先に、もう名刺を差し出している。
# speaker: eg_hazem
# unnamed
# local_word: eg_cairo_word_ahlan_wa_sahlan
アハラン・ワ・サハラン！　ようこそ、カイロへ。荷物は二つ？　……二つ。いい旅の数だ
# speaker: heroine
# reaction: heroine,surprised,question
あ……こんばんは
# speaker: eg_hazem
# cutin: name
ハーゼム。カイロ一の案内人。名刺をどうぞ
# speaker: narrator
名刺には、英語とアラビア語で「ハーゼム観光　代表」。その上に、ボールペンで「カイロ一の」と書き足してある。
# speaker: heroine
# emotion: smile
……「カイロ一」は、手書きなんですね
# speaker: eg_hazem
今日の名刺はね。昨日のは忘れて。明日のは、まだ刷ってない
# speaker: narrator
宿の扉が開いて、黒い上着の男が顔を出した。胸の札に「支配人」。
# speaker: eg_cairo_hotel_manager
ハーゼムさん。当館の玄関で、ご商売は……
# speaker: eg_hazem
商売じゃない。歓迎だよ。お客さんが最初に会うカイロの顔が、ぼくなら、カイロは得をする
# speaker: eg_cairo_hotel_manager
# cutin: name
……お客さま、ようこそお越しくださいました。お部屋のご用意はできております。この方のことは、どうぞお気になさらず
# speaker: narrator
支配人は二人の荷物を受け取り、ハーゼムには目を合わせずに、中へ運んでいった。慣れた手つきだった。
# speaker: eg_hazem
今夜は、ハーン・ハリーリ。カイロの最初の夜は、あそこって決まってる。夜中まで灯りがついてる市場だ
# speaker: eg_hazem
案内の代金は、今夜はただ。明日から、お気持ちで
# speaker: eg_hazem
それから、ルクソールも案内できるよ。夜の寝台列車で、ひと晩。行って、また戻ってこられる。カイロとルクソールは、行ったり来たりが正しい旅だ
# speaker: narrator
{heroine_name}が、名刺とハーゼムの顔を見比べて、それから、こちらを見た。
* [「……怪しくない？」と小声で聞く # option: suspicious]
    # speaker: heroine
    # emotion: teasing
    ……ちょっと思った。カイロ一が手書きだし
    # speaker: heroine
    # emotion: smile
    でも、夜の市場は見たいな。人の多い所だけ、なら。疲れたら、すぐ帰るって言うね
    -> go
* [「行ってみようか」 # option: lets_go]
    # speaker: heroine
    # reaction: heroine,happy,music
    うん。……ふふ、着いたばっかりなのに
    # speaker: heroine
    でも、疲れたら、すぐ帰るって言うね。わたし、言うときは言うから
    -> go
* [黙って、彼女の答えを待つ # option: her_call]
    # speaker: heroine
    # emotion: shy
    わたしが決めるの？　……じゃあ、行きたい
    # speaker: heroine
    # emotion: smile
    夜の市場、写真でしか見たことないの。ずっと、行ってみたかった
    -> go
= go
# speaker: eg_hazem
決まり。タクシーは呼ばない。カイロの道は、歩いた人のものだ
# speaker: narrator
三十分後、結局タクシーに乗った。ハーゼムは運転手と、道の選び方について最後まで言い争っていた。
-> END

// ───── 【到着の時点・差しこみ】夜のハーン・ハリーリ、アドリーの露店（設計 6章「到着」、直した所1）。
// 到着の会話の後（# priority: +1）。最初の都市の到着は一度だけ（頭の札は一度きり）。
// 店先の一艘（上り1）にだけ、本物の縄の帆の綱。いちばん出来のよい舟だから、アドリーが店先に飾っていた。
// ヒロインがそれに気づく（ほかの人が通り過ぎる細部に気づく目：バイブル 08「言葉選びの特色」）。
// アドリーはハーゼムを名前で呼び、ハーゼムは目をそらす（先月、彼が十二艘をアドリーに売った。宿の最初の夜に分かる）。
// アドリーの「これで十二艘、全部売れた」は、ハーン・ハリーリの推理クイズBで崩れる言い分の種（本当は娘の贈り物に一艘、取ってある）。
// 生まれて初めての値切り：ミニゲーム boat_haggle（step_pick）。結果で払う額が変わる（300・400・350。ゲーム用の仮定）。
// 結果の選択肢はいつも払える：頭の # when: money >= 400（最初の都市の到着なので、旅の初めの予算がある）。
// 写真を載せる（彼女の失敗が筋を動かす：この写真で、ラシードとサラーハに見つかる）。
=== eg_cairo_arrival_stall ===
# scene: talk
# at: arrive cairo
# priority: +1
# when: money >= 400
# person: eg_adly
# background: eg_bg_cairo_khan_el_khalili
# ambience: eg_amb_old_street
# speaker: narrator
夜のハーン・ハリーリは、昼より明るかった。色ガラスのランタンが、路地の天井から何百も下がっている。
# speaker: narrator
真鍮を打つ音。カルダモンの匂いのコーヒー。ハーゼムは歩きながら、ずっと何か説明している。半分は、たぶん本当だ。
# speaker: heroine
# emotion: happy
ねえ、見て。ランタンの影が、足もとで全部ちがう模様になってる
# speaker: eg_hazem
それは、ぼくが説明しようとしてたとこ
# speaker: heroine
# emotion: teasing
ふふ。じゃあ、先に言っちゃった
# speaker: narrator
角を曲がった所に、小さな露店があった。真鍮の皿、ガラスの香水瓶、樹脂のピラミッド、緑のスカラベ。店の奥の椅子から、太った男が手を上げた。
# speaker: eg_adly
# cutin: name
いらっしゃい。うちは、全部売れる店だ。毎晩、棚が空っぽになる。……おや、ハーゼムじゃないか。今夜は客連れか
# speaker: eg_hazem
……仕事中だよ
# speaker: narrator
ハーゼムは、隣の店のランタンを急に熱心に見はじめた。
# speaker: narrator
{heroine_name}は、店先の真ん中で足を止めていた。
# speaker: narrator
樹脂のピラミッドの間に、一艘だけ、木の舟が置いてある。手のひらに乗るくらいの大きさで、白い帆を高く上げている。
# speaker: heroine
# emotion: surprised
あ……
# speaker: heroine
見て。この舟だけ、帆の綱が本物の縄で結んである
# speaker: narrator
言われて見ると、ほかの土産の舟は、綱が帆に描いてあるだけだった。この一艘は、髪の毛ほどの細い縄が、帆柱から舳先へ、きちんと張ってある。結び目まで、小さい。
# speaker: heroine
それに、舳先に目が描いてある。……こっちを見てるみたい
# speaker: eg_adly
お目が高い。それは、ある工房の手彫りでね。その工房の舟で、いちばんの出来だ。だから、店先に置いてる
# speaker: eg_adly
# local_word: eg_cairo_word_kam
カーム？　いくら、って顔だ。……六百ポンド
# speaker: narrator
{heroine_name}が舟を手に取り、それから、こちらに小声で言った。
# speaker: heroine
# emotion: worried
……ねえ。値切るのって、失礼じゃないのかな
# speaker: eg_hazem
値切らないほうが失礼。ここじゃ、値段は会話だよ。黙って払う客は、話しかけても返事をしない客と同じ
# speaker: narrator
ハーゼムはそれだけ言って、また隣のランタンの方を向いた。舟の方は、見ない。
# speaker: heroine
# emotion: serious
……やってみたい
# speaker: heroine
怖いけど。わたし、値切ったこと、一回もないの。……隣で、アドリーさんの顔、見ててくれる？
# speaker: narrator
# minigame: boat_haggle auto rope_deal
アドリーは腕を組み、目を細めた。視線が、ときどき、舟の帆の結び目へ行く。
* [値切り：アドリーが結び目を見た時に、彼女が本物の縄の話をした。三百まで下がった # option: rope_deal]
    # money: -300
    # item: eg_cairo_up_boat
    # speaker: eg_adly
    縄に気づく客には、負けるしかない。……三百。おれの負けだ
    -> bought
* [値切り：何度か空振りしたが、二人で粘って四百まで下げた # option: ground_deal]
    # money: -400
    # item: eg_cairo_up_boat
    # speaker: eg_adly
    粘るねえ。……四百。それ以下は、舟が泣く
    -> bought
* [値切り：任せると、彼女が一人で、小さな声のまま三百五十まで下げた # option: her_own_deal]
    # money: -350
    # item: eg_cairo_up_boat
    # speaker: eg_adly
    ……三百五十。小さい声のほうが、値切りは効くんだ。覚えときな
    -> bought
= bought
# speaker: eg_adly
# local_word: eg_cairo_word_khalas
ハラース。決まりだ
# speaker: narrator
# item_show: eg_cairo_up_boat
アドリーが、舟を古い新聞で包もうとした。{heroine_name}は、首を振って、そのまま両手で受け取った。
# speaker: heroine
# reaction: heroine,happy,sparkle
……買えた。わたし、自分で値切って買えた
# speaker: eg_adly
その工房の舟は、それが最後の一艘だ。これで、十二艘とも売れた。……うちは、全部売れる店だからな
# speaker: narrator
アドリーがそう言ったとき、ランタンを見ていたハーゼムの肩が、少しだけ動いた。
# speaker: narrator
{heroine_name}は、舟をランタンの下にかざして、携帯で一枚撮った。指が、もう何か打っている。
# speaker: heroine
# emotion: shy
載せちゃった。「初めて値切った舟」。……記念だから
# speaker: narrator
宿へ戻る道で、ハーゼムは珍しく黙っていた。宿の入口の段で、ようやく振り返る。
# speaker: eg_hazem
いい舟を選んだね。……いい目だ。ほんとに
# speaker: eg_hazem
明日も来る。案内がいる時は、いつでも。名刺の電話番号は、今日の名刺のが正しい
# speaker: narrator
彼が帰った後も、{heroine_name}は部屋の灯りの下で、舟の帆の結び目を、しばらく指でなぞっていた。
-> END

// ───── 【宿・眠る前】最初の夜。手紙の一度目の読み（設計 5章「手紙の三度の読み」の1、6章「宿の最初の夜」）。
// 初めて宿で休む夜に一度だけ。先にルクソールへ発ったときは、出発の時点の駅の版（eg_cairo_depart.ink の eg_cairo_depart_first_night）
// が代わりに流れる（どちらかを一度だけ。同じフラグ eg_letter_read_1 を立てる）。
// 意図：①ハーゼムの知らせ（祖母ナビーラが先週亡くなり、今日、工房で孫あての手紙が見つかった。お茶で半分読めない）
//       ②一度目の読み「金は／舟の腹／十二」 ③十二艘は先月ハーゼムがアドリーに売った ④ヒロインの写真を見たラシードの十倍の値と、
//       彼女の「売りません」 ⑤ロビーの上り4をめぐるラシードと支配人の押し問答 ⑥手紙の最後の行はナビーラのなぞなぞの癖で、
//       答えを知るのはラシード（「スフィンクスの前でなら」：大スフィンクスの対決の種） ⑦帳面の男（サラーハ）がのぞく。
// 主人公の3択（ラシードの十倍の値）はどれも正解にしない。「売ってもいいのでは」には、彼女が自分で決めると返す（設計 10章）。
// 時刻の札は付けない（休めば、その晩の場面として書く）。手紙の品物は、ここでは渡さない（ハーゼムが持っている。南行きの寝台で預かる）。
=== eg_cairo_hotel_first_night ===
# scene: talk
# at: hotel cairo_hotel
# priority: -1
# when: not flag eg_letter_read_1
# on_done: set eg_letter_read_1
# person: eg_hazem
# person: eg_rashid
# background: eg_bg_cairo_hotel
# speaker: narrator
宿のロビーは、天井の扇風機がゆっくり回る音しかしなかった。
# speaker: narrator
帳場の後ろの棚に、木の舟が一艘飾ってある。白い帆を上げた舟。{heroine_name}が、自分の舟と見比べて、首をかしげた。
# speaker: heroine
# emotion: surprised
……あれ。あの舟も、綱が本物
# speaker: narrator
そのとき、宿の扉が勢いよく開いた。
# speaker: eg_hazem
# se: footsteps_run
いた！　……よかった、まだ起きてた
# speaker: narrator
ハーゼムだった。シャツのアイロンは、朝の名残しかない。手に、茶色いしみの広がった封筒を握っている。
# speaker: eg_hazem
ばあちゃんが、死んだんだ。先週。……今日、工房を片づけてたら、これが出てきた。ぼくあての手紙
# speaker: heroine
# emotion: worried
……お祖母さまが。ごめんなさい、知らなくて
# speaker: eg_hazem
いいんだ。いい年だった。九十一。最後まで、口が悪かった
# speaker: narrator
ハーゼムは長椅子に座り、封筒から便せんを一枚出した。半分以上が、薄い茶色ににじんでいる。
# speaker: eg_hazem
読んでる途中で、お茶をこぼした。……ぼくが
# speaker: heroine
# emotion: teasing
……読んでる途中で
# speaker: eg_hazem
緊張すると、手が動くんだ。ばあちゃんの字は、怒ってる時の字だったから
# speaker: narrator
便せんの上で、にじまなかった字だけが、ぽつりぽつりと残っていた。
# speaker: narrator
# letter: letter
金は
# letter: letter
舟の腹
# letter: letter
十二
# speaker: heroine
# emotion: serious
金は、舟の腹……十二
# speaker: eg_hazem
じいちゃんは、舟大工だった。死ぬ前に、模型の舟を十二艘彫った。上りの舟と下りの舟、二つで一組の、六組
# speaker: eg_hazem
昔の墓には、そういう舟を二つ一組で入れたんだって。帆を上げて南へ上る舟と、帆を下ろして北へ下る舟。死んだ人が、どっちへも行けるように
# speaker: eg_hazem
ばあちゃんは、その十二艘を工房に飾ってた。四十年。一艘も売らなかった
# speaker: heroine
飾ってた……のに
# speaker: eg_hazem
先月、ぼくが売った。十二艘とも。……借金があって
# speaker: narrator
{heroine_name}の目が、膝の上の自分の舟へ落ちた。それから、ハーゼムの顔へ戻った。
# speaker: heroine
# emotion: surprised
アドリーさんのお店に……？
# speaker: eg_hazem
ばあちゃんは、止めなかった。「舟は運ぶためにある。飾るためじゃない」って。いつもの、口の悪い言い方で
# speaker: eg_hazem
金が舟の腹に入ってたなんて、知ってたら……
# speaker: narrator
ハーゼムは、彼女の舟を見た。見ないようにしていたものを、とうとう見た、という顔だった。
# speaker: narrator
彼女の両手が、舟を少しだけ胸の方へ引き寄せた。
# speaker: narrator
宿の扉が、もう一度開いた。今度は、静かに。
# speaker: narrator
白い口ひげの老人が入ってきた。仕立てのいい背広。けれど靴だけが、白く埃をかぶっている。
# speaker: eg_rashid
# unnamed
夜分に失礼。この宿に、舟の写真を載せたお嬢さんがいると聞いた。……見つけた
# speaker: eg_hazem
# reaction: heroine,surprised,sweat
ラシードさん……
# speaker: eg_rashid
# cutin: name
ラシードだ。手仕事の模型を集めている。ナビーラの工房の客を、四十年やった
# speaker: eg_rashid
その舟の綱を、写真で見た。あの人の亡くなったご主人の結び方だ。間違いない
# speaker: eg_rashid
十二艘のうち、わたしはもう四艘、持っている。アドリーの店で買った。……その一艘を、譲っていただきたい。払った値の、十倍で
# speaker: eg_hazem
二十倍！　……と言いたいが、いまは持ち合わせがない！
# speaker: eg_rashid
君には聞いていない
# speaker: narrator
ラシードは、{heroine_name}だけを見ていた。答えを急かす顔ではない。値段を言い終えた人の顔だった。
# speaker: narrator
彼女が、こちらを見た。
* [「売ってもいいんじゃない？」 # option: suggest_sale]
    # set: eg_cairo_suggested_sale
    # speaker: heroine
    # emotion: serious
    ……わたしの舟だよ
    # speaker: heroine
    一緒に考えてくれるのは、うれしい。でも、決めるのは、わたしにさせて
    -> refuse
* [「君の舟だよ」 # option: her_boat]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    うん。……ありがとう。言ってもらえると、言いやすい
    -> refuse
* [黙って、彼女の手の中の舟を見る # option: look_at_boat]
    # speaker: heroine
    # emotion: shy
    ……見ないで。手が、ちょっと震えてるの
    -> refuse
= refuse
# speaker: heroine
# emotion: serious
売りません
# speaker: heroine
初めて自分で選んで、自分で値切って買ったんです。……中に何が入っていても、入っていなくても
# speaker: narrator
ラシードは、怒らなかった。むしろ、少し満足そうにうなずいた。
# speaker: eg_rashid
値段とは、約束だ。約束より一ポンドでも高いなら、わたしは歩く。……今夜は、売り手がいない。それだけのことだ
# speaker: narrator
そう言うと、彼は帳場の後ろの棚へ向き直った。白い帆の舟へ。
# speaker: eg_rashid
支配人。あの舟は、いくらかね
# speaker: eg_cairo_hotel_manager
あれは、当館の飾りでございます。売り物では
# speaker: eg_rashid
先月、アドリーの店で、きみが買った舟だ。わたしは、きみが払った値に二割を足そう。それが、正しい値段だ
# speaker: eg_cairo_hotel_manager
ですから、売り物では……
# speaker: eg_rashid
では、三割
# speaker: eg_hazem
四割で、ぼくが仲介を
# speaker: eg_cairo_hotel_manager
# reaction: heroine,exasperated,sweat
お客さま。当館のロビーは、競りの会場ではございません
# speaker: narrator
支配人の声は、ほとんど泣きそうだった。ラシードは、それ以上は言わなかった。棚の舟を、長いこと見ているだけだった。
# speaker: narrator
ハーゼムが、便せんのいちばん下を指さした。にじんだ茶色の中に、短い行が一つ。字の形だけが、うっすら残っている。
# speaker: eg_hazem
最後の行が、どうしても読めない
# speaker: eg_rashid
……見せなさい
# speaker: narrator
ラシードは便せんを灯りにかざし、すぐに下ろした。口ひげの下で、何かが笑った。
# speaker: eg_rashid
読めなくていい。これは、あの人のなぞなぞの書き方だ。四十年前、わたしに出して、わたしが、とうとう解けなかったなぞだ
# speaker: heroine
# emotion: surprised
なぞなぞ……？　答え、知ってるんですか
# speaker: eg_rashid
問いは覚えている。答えは、あの人が教えずに逝った
# speaker: eg_rashid
知りたければ、ギザへ来なさい。スフィンクスの前でなら、問うてもいい。……あそこでは、なぞで決めるのが筋だ
# speaker: narrator
ラシードは軽く帽子に手をやり、扉へ向かった。タクシーを呼びましょうか、と支配人が言うと、「歩く」とだけ答えた。
# speaker: narrator
扉が閉まる前に、入れ替わりに、誰かが外からのぞきこんだ。
# speaker: narrator
きちんと分けた髪。わきに、分厚い帳面を抱えた男。
# speaker: eg_salah
# unnamed
夜分に、どうも。……こちらに、ハーゼムさんは、お見えではありませんか
# speaker: narrator
ハーゼムは、いつの間にか柱の陰にいた。支配人が、ほんの一瞬だけ柱の方を見て、それから首を振った。
# speaker: eg_cairo_hotel_manager
さあ。存じません
# speaker: eg_salah
そうですか。……また、参ります
# speaker: narrator
帳面の男は、丁寧に頭を下げて出ていった。足音が遠くなるまで、ハーゼムは柱の陰から出てこなかった。
# speaker: heroine
# emotion: worried
……今の人は？
# speaker: eg_hazem
友だち。……たぶん、カイロでいちばん熱心な
# speaker: narrator
ハーゼムが帰った後、ロビーには扇風機の音だけが戻った。
# speaker: narrator
{heroine_name}は長椅子で、膝の上の舟を、そっと耳の横で振った。
# speaker: heroine
# emotion: serious
……音、しないね
# speaker: heroine
# emotion: smile
十二艘のうちの、一艘。……わたし、すごいのを買っちゃったのかな。それとも、ただの、いちばんきれいな舟なのかな
# speaker: heroine
どっちでもいいや。きれいなのは、ほんとだから
-> END

// ───── 【宿・起きた後】サイードのパン（毎朝ひとつずつ、5回。今の稿の「ナビールの朝の一言」と置き換えた）。
// 設計 6章「宿の朝」。どれも短い。毎朝、ギザのふもとから自転車でダウンタウンの宿々へパンを届ける。
// 種明かしの手がかりを一つずつ積む（どれも、言い切らない）：パンの印（舳先の目）・ギザのふもと・手の傷・印は昔の仕事場の印・結び目。
// サイードはナビーラとの約束（孫が自分で働き出すまで黙っている）を守るので、自分からは何も話さない。ヒロインが話しかけ続ける。
// パン1・3は、会話の手がかり（推理クイズCの資料 eg_clue_cairo_bread_mark・eg_clue_cairo_said_scar）を # on_done: clue で渡す
// （Cの場所の記録 cairo_nazlet_el_samman ができる SCENE_PLAN.md 11章の3で付ける。手がかりは観光地の資料として登録するため）。パン5の「ほどくのは、自分で決めてから」は、ギザで彼女が舟を開ける時の言葉の種。
=== eg_cairo_bread_1 ===
# scene: talk
# at: hotel cairo_hotel
# priority: +6
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# ambience: eg_amb_tahrir_traffic
# speaker: narrator
朝の食堂に、焼きたての匂いが入ってきた。
# speaker: narrator
戸口で、日焼けした男が、自転車の荷台から大きな籠を下ろしている。籠の中は、平たく丸いパンの山だった。
# speaker: eg_said_baker
# unnamed
# local_word: eg_cairo_word_sabah_el_kheir
サバーフ・イル＝ヘール
# speaker: heroine
# local_word: eg_cairo_word_sabah_el_nour
# emotion: smile
え、えっと……サバーフ・インヌール？
# speaker: narrator
男は、返事が返ってきたことに少し驚いた顔をして、それから、籠のいちばん上の一枚を彼女の皿に置いた。
# speaker: eg_said_baker
焼きたては、熱いうちに。冷めたら、それはもう昨日のパンだ
# speaker: narrator
パンは、指で押すと、ふくらんだ中の空気が抜けた。表に、小さな焼き印が押してある。
# speaker: heroine
# emotion: surprised
……あ。この印
# speaker: narrator
細い線で描いた、舟の舳先。その先に、目が一つ。
# speaker: heroine
目がある。……昨日の舟にも、舳先に目が描いてあったよね
# speaker: narrator
振り返ると、男はもう自転車にまたがっていた。籠はまだ、半分以上残っている。次の宿へ行くのだろう。
# speaker: heroine
# emotion: happy
……おいしい。外がぱりっとして、中が、空っぽで
# speaker: heroine
# emotion: teasing
空っぽなのが、おいしいって、変かな
-> END

=== eg_cairo_bread_2 ===
# scene: talk
# sources: none
# at: hotel cairo_hotel
# priority: +5
# when: seen eg_cairo_bread_1
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# speaker: narrator
今朝も、同じ時間に、同じ自転車のベルが鳴った。
# speaker: narrator
{heroine_name}は、今日は戸口で待っていた。
# speaker: heroine
# emotion: smile
おはようございます。……あの、このパン、どこのパンですか
# speaker: eg_said_baker
ギザだ
# speaker: heroine
# emotion: surprised
ギザ……ピラミッドの？
# speaker: eg_said_baker
ふもとの町だ。毎朝、焼いて、積んで、来る
# speaker: heroine
自転車で？　……遠くないですか
# speaker: eg_said_baker
遠い。だから、早く起きる
# speaker: heroine
このパン、なんていう名前ですか
# speaker: eg_said_baker
# local_word: eg_cairo_word_aish
アエーシ
# speaker: heroine
# emotion: smile
アエーシ。……覚えた
# speaker: narrator
それで話は終わりだ、という顔で、男は籠を下ろした。けれど、立ち去る前に、彼女の方へ振り返った。
# speaker: eg_said_baker
# cutin: name
サイードだ
# speaker: heroine
# emotion: happy
サイードさん。……わたしは、{heroine_name}です
# speaker: narrator
サイードはうなずいただけだった。それでも、昨日より一枚多く、彼女の皿にパンを置いていった。
-> END

=== eg_cairo_bread_3 ===
# scene: talk
# sources: none
# at: hotel cairo_hotel
# priority: +4
# when: seen eg_cairo_bread_2
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# speaker: narrator
サイードが、宿の分のパンを紙に包んでいる。指の動きが速い。
# speaker: narrator
{heroine_name}が、その手を見ていた。親指の付け根から手首へ、白い古い線が一本走っている。
# speaker: heroine
# emotion: worried
その傷……痛くないですか
# speaker: eg_said_baker
昔のだ
# speaker: heroine
パンを焼いてて？
# speaker: eg_said_baker
いや。……木を削っていた
# speaker: narrator
サイードはそれ以上言わずに、紙の端を折りこんだ。折り目が、定規を当てたようにまっすぐだった。
# speaker: heroine
# emotion: serious
……木を
# speaker: narrator
自転車が角を曲がって見えなくなってから、{heroine_name}は、自分の舟の舳先を、指でそっとなでた。
-> END

=== eg_cairo_bread_4 ===
# scene: talk
# sources: none
# at: hotel cairo_hotel
# priority: +3
# when: seen eg_cairo_bread_3
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# speaker: narrator
今朝のパンにも、舳先の目の印があった。
# speaker: heroine
# emotion: smile
サイードさん。この印、目ですよね。なんの印ですか
# speaker: eg_said_baker
昔の仕事場の印だ
# speaker: heroine
パン屋さんの前の？
# speaker: eg_said_baker
……もう、ない仕事場の
# speaker: narrator
サイードは、少しだけ黙った。それから、籠のパンを一枚取って、印を指さした。
# speaker: eg_said_baker
舟の目だ。舟が、道を間違えないように
# speaker: heroine
# emotion: surprised
パンにも、道があるんですか
# speaker: eg_said_baker
ある。窯から、口まで
# speaker: narrator
それが冗談だったのかどうか、{heroine_name}には分からなかった。サイードは、もう自転車のベルを鳴らしていた。
-> END

=== eg_cairo_bread_5 ===
# scene: talk
# sources: none
# at: hotel cairo_hotel
# priority: +2
# when: seen eg_cairo_bread_4
# person: eg_said_baker
# background: eg_bg_cairo_hotel
# speaker: narrator
{heroine_name}は、今朝は舟を持って食堂に下りてきた。置いていくと、誰かが来そうな気がする、と言って。
# speaker: narrator
籠を下ろしたサイードの手が、途中で止まった。
# speaker: narrator
彼は、舟を見ていた。長いこと。帆の綱の、小さな結び目を。
# speaker: heroine
# emotion: surprised
……サイードさん？
# speaker: eg_said_baker
いい結び目だ
# speaker: narrator
サイードは、舟には触れなかった。触れそうになった指を、パンの籠の縁へ戻した。
# speaker: eg_said_baker
この結び目は、ほどくな
# speaker: eg_said_baker
ほどくときは、自分で決めてからにしろ。誰かに言われてじゃなく
# speaker: heroine
# emotion: serious
……はい
# speaker: narrator
返事をしてから、{heroine_name}は、自分がなぜ「はい」と言ったのか、考えているようだった。
# speaker: heroine
# emotion: smile
変なの。パン屋さんに、舟のことで、まじめな返事しちゃった
-> END

// 【宿・起きた後】告白のデート（ギザ）で「待って」と言われた後、宿で一度眠った朝。
// 彼女の返事のデート（このファイルの最後）を開けるフラグを立てる。保留は、告白のデートで書いた（eg_cairo_wrote_stele）のに、
// 交際も断りもない状態として読む（ギザの担当の告白のデートは、返事にかかわらず eg_cairo_wrote_stele を立てる）。
// エピローグの机で書いたとき（eg_cairo_wrote_at_desk）は告白ではないので読まない（エピローグの後は旅が終わるので、本当は来ない）。
=== eg_cairo_hotel_morning_after_deferral ===
# scene: talk
# at: hotel cairo_hotel
# priority: +1
# when: flag eg_cairo_wrote_stele
# when: not flag eg_cairo_wrote_at_desk
# when: not couple
# when: not rejected
# on_done: set eg_cairo_slept_after_deferral
# sources: none
# background: eg_bg_cairo_hotel
# bgm: morning
# speaker: narrator
# local_word: eg_cairo_word_shai
朝の受付の台に、湯気の立つシャイのグラスが二つ置いてあった。
# speaker: eg_nabil
お連れさまが、早くに降りてこられて。お二人分、と
# speaker: narrator
グラスの下に、小さな紙がはさんである。彼女の字だった。
# speaker: narrator
# letter: note
話したいことがある。屋上で。わたしから言う。
# speaker: narrator
ギザのスフィンクスの前で、彼女は絵はがきを胸に当てて、「少しだけ、待ってて」と言っていた。
-> END

// エピローグ。progression/journey.json のカイロのフィナーレの epilogueStoryId がこの knot を指す。読むと旅が終わる。
// 題：わざと置いていくもの。ナビールの最後の勤めの日。引き出しはほとんど空。
// 彼女は絵はがきを、書いた言葉ごと持って帰る（引き出しに返さない）。代わりに、ルクソールの神さまの舟の模型を「次の、誰かのために」置く
// （なければ北行きの切符の半券、それもなければ何も置かず「次は、わたしが忘れ物を取りに来る」）。忘れ物の引き出しに、初めてわざと置かれた物。
// 告白のデートで書いていなければ（eg_cairo_wrote_stele がない）、ここで、受付の台で書く。中身は見せない（告白ではない）。
// 関係の状態で終わり方を分ける：交際（ナビールの「マブルーク」）・断られた・保留のまま・告白していない。
// お金の支払いは書かない（ゲームが自分で始めるエピローグ）。
// 品物：船の模型・北行きの半券（ルクソールの担当）、カルトゥーシュ（ギザの担当）は、どれも設計 6章の名前で読む。
=== eg_cairo_epilogue ===
# scene: epilogue
# person: eg_nabil
# background: eg_bg_cairo_hotel
# bgm: inner_light
# tint: off
# speaker: narrator
旅の最後の日。荷造りは、もう終わっていた。
{ cond("item eg_cairo_cartouche held"):
    # speaker: narrator
    部屋の鏡の端に、パピルスのカルトゥーシュが立てかけてある。
    # speaker: narrator
    ギザの台地の下の店で、シャイマーに二人の名前を書いてもらった一枚だ。
    # speaker: heroine
    # emotion: smile
    明日には外すけど。今夜だけは、ここが二人の部屋だって、飾っておきたかったの
}
# speaker: narrator
受付へ降りると、ナビールが台の下の忘れ物の引き出しを、底が見えるまで空けていた。
# speaker: eg_nabil
今日が、わたくしの最後の勤めです。お二人が、最後のお客さまになりました
{ cond("flag eg_cairo_wrote_stele"):
    -> written_at_giza
- else:
    -> write_now
}
= written_at_giza
# speaker: narrator
{heroine_name}は絵はがきを出した。余白には、ギザで彼女が書いた字が並んでいる。
# speaker: heroine
返そうかと、ちょっと思ったんです。引き出しに
# speaker: narrator
言いながら、はがきは彼女の手から離れなかった。
-> take_it_home
= write_now
# speaker: narrator
{heroine_name}は絵はがきを出した。余白は、来た夜のまま白い。
# speaker: heroine
# emotion: serious
ナビールさん。ペン、お借りしてもいいですか
# speaker: narrator
彼女は台にはがきを置き、余白に、ゆっくり何かを書きはじめた。
* [のぞかずに、書き終わるのを待つ # option: wait_unseen]
    # set: eg_cairo_wrote_stele
    # set: eg_cairo_wrote_at_desk
    # speaker: heroine
    # emotion: smile
    見ないでいてくれて、ありがとう。……書けた
* [何を書いたのか聞く # option: ask_what]
    # set: eg_cairo_wrote_stele
    # set: eg_cairo_wrote_at_desk
    # speaker: heroine
    # reaction: heroine,teasing,music
    内緒。聞かれると、書いたのを消したくなるから
* [ナビールと並んで、台帳の最後の頁を眺める # option: watch_ledger]
    # set: eg_cairo_wrote_stele
    # set: eg_cairo_wrote_at_desk
    # speaker: narrator
    台帳の最後の頁には、二人の名前と、「ルクソール」の行が何本か並んでいた。
    # speaker: heroine
    # emotion: smile
    書けた。……二人とも、こっちを見ないようにしてたでしょ
-
-> take_it_home
= take_it_home
# speaker: heroine
これは、持って帰ります。引き出しには、返さない
# speaker: eg_nabil
それがよろしい。はがきは、ふさわしい方の所へ行きました
{
- cond("item eg_luxor_boat_model held"):
    -> leave_boat
- cond("item eg_luxor_ticket_stub held"):
    -> leave_stub
- else:
    -> leave_nothing
}
= leave_boat
# speaker: narrator
# item_show: eg_luxor_boat_model
彼女は鞄から、小さな木の舟を出した。ルクソールで、ザイナブにもらった神さまの舟だ。
# speaker: heroine
代わりに、これを置いていってもいいですか。次の、誰かのために
* [「いいと思う」 # option: leave_boat_yes]
    # use: eg_luxor_boat_model
    # speaker: heroine
    # emotion: smile
    うん。……持って帰りたい気持ちも、ちょっとあるけどね
* [「持って帰らなくていいの？」 # option: leave_boat_ask]
    # use: eg_luxor_boat_model
    # speaker: heroine
    # emotion: serious
    いいの。神さまだって、年に一度は出かけたんだって。ずっと同じ鞄の中にいるより、次の誰かのところへ行くほうがいい
-
# speaker: narrator
空の引き出しの真ん中に、舟がひとつ置かれた。
-> ledger
= leave_stub
# speaker: narrator
# item_show: eg_luxor_ticket_stub
彼女は手帳から、北行きの夜の列車の半券を抜いた。
# speaker: heroine
代わりに、これを置いていってもいいですか。次に来た誰かが、南へ行きたくなるように
* [「いいと思う」 # option: leave_stub_yes]
    # use: eg_luxor_ticket_stub
    # speaker: heroine
    # emotion: smile
    うん。半券って、片道の半分だもんね。残りの半分は、誰かが使えばいい
* [「持って帰らなくていいの？」 # option: leave_stub_ask]
    # use: eg_luxor_ticket_stub
    # speaker: heroine
    # emotion: serious
    いいの。帰りの列車のことは、ちゃんと覚えてるから
-
# speaker: narrator
空の引き出しの真ん中に、半券が一枚置かれた。
-> ledger
= leave_nothing
# speaker: heroine
# reaction: heroine,exasperated,sweat
代わりに置いていける物、何もないや
# speaker: heroine
# emotion: smile
じゃあ、次は、わたしが忘れ物を取りに来ます。ナビールさんがいなくても
-> ending
= ledger
# speaker: narrator
# se: pen_click
ナビールは台帳を開き、最後の行に、何か書き足した。
# speaker: eg_nabil
わざと置いていかれた忘れ物は、四十年で初めてです
-> ending
= ending
{
- ending_reached:
    # speaker: eg_nabil
    # local_word: eg_cairo_word_mabrouk
    それから……マブルーク。おめでとうございます、と申し上げてよろしいのでしょうね
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……はい。人に言われると、まだ照れますね
    # speaker: heroine
    # emotion: smile
    帰ったら、はがきの続き、もう一枚書こうかな。今度は、二人の分
- cond("rejected"):
    # speaker: heroine
    # emotion: smile
    わたしたち、旅の連れなんです。最後まで、いい連れでした
    # speaker: heroine
    ここまで一緒に来てくれて、ありがとう。……帰る前に、シャイをもう一杯だけ付き合って
- cond("flag eg_cairo_wrote_at_desk"):
    { romance_stage >= 3:
        # speaker: heroine
        # emotion: serious
        はがきに何を書いたか、いつか、声で言うね。……今日じゃないけど
    - else:
        # speaker: heroine
        # emotion: smile
        旅のはじめに、どこでもいいよって言ったでしょ。次の旅は、行き先から、わたしが決める
    }
- cond("flag eg_cairo_wrote_stele"):
    # speaker: heroine
    # emotion: serious
    返事、まだだったね。……帰りの飛行機で言う。ちゃんと、わたしから
- else:
    # speaker: heroine
    # emotion: smile
    旅のはじめに、どこでもいいよって言ったでしょ。次の旅は、行き先から、わたしが決める
}
# speaker: narrator
# se: switch_clunk
ナビールが、台の明かりを消した。
# speaker: narrator
# se: car_horn
窓の下では、来た夜と同じように、クラクションが鳴っていた。
-> END

::: date eg_cairo_date_answer
kind: answer
title: 光の朝を
description: 「待って」と言った次の朝。宿の屋上で、彼女が先に待っている。
min_romance_stage: 2
min_affection: 0
reward_only_once: true
background: eg_bg_cairo_islamic_cairo
repeatable: false
needs_deferred: true
choice_count: 1
effect_count: 1
:::

::: memory eg_cairo_date_answer_memory
title: 光の朝を
description: カイロの宿の屋上で、朝。絵はがきに足した一行を読んでから、彼女が声で言った返事。
:::

// 彼女の返事（kind: answer。needsDeferred）。告白のデート（ギザの担当、eg_cairo_giza_pyramids.ink の eg_cairo_date_confession）で
// 「待って」と言われ、宿で一度眠った朝から（eg_cairo_slept_after_deferral）、昼のうち。場所は宿の屋上。
// 返事は、場面を始めたときの関係の状態で決まる（confession_result：accepted か rejected。もう一度の保留にはならない）。乱数で決めない。
// ギザで書いて読まなかった文の中身は、ここでも言わない（ギザの担当の文と食い違わないように）。彼女は「今朝、一行だけ足した」と言い、
// 足した一行だけを読む（成立のとき）。断るときは「足そうとして、足せなかった」。
// 「サバーフ・イル＝ヘール」は、ナビールの朝の一言の1回目を見ていれば「返事、覚えてる？」で受ける。
// 選択は、返事の後の主人公の返し（1回。choiceCount）。成立の道だけ思い出を残す。
=== eg_cairo_date_answer ===
# scene: date
# title: 光の朝を
# when: flag eg_cairo_slept_after_deferral
# when: time day
# background: eg_bg_cairo_hotel_rooftop
# bgm: morning
# speaker: narrator
宿の屋上には、干した敷布と、古いアンテナと、朝の光があった。
# speaker: narrator
# term: eg_term_minaret
手すりのそばで、{heroine_name}が先に待っていた。屋根の向こうに、ミナレットが何本も立っている。
# speaker: heroine
# emotion: smile
サバーフ・イル＝ヘール
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # reaction: heroine,teasing,music
    返事、覚えてる？　光の朝を、ってやつ
- else:
    # speaker: heroine
    おはよう、って意味。返すときは、サバーフ・インヌール。光の朝を、だって。宿の朝に教わったの
}
# speaker: heroine
# emotion: serious
ギザでは、読まないでって言ったよね。待たせて、ごめん
# speaker: heroine
# reaction: heroine,exasperated,sweat
ピラミッドの前だと、何を言っても大げさになりそうで。だから、洗濯物の横にしたの
# speaker: narrator
彼女は絵はがきを出した。ギザで書いた字の下に、まだ新しいインクの一行がある。
# speaker: heroine
あの続きに、今朝、一行だけ足したの
{ confession_result == "accepted":
    -> yes
- else:
    -> not_now
}

= yes
# speaker: heroine
# quiet: scene
読むね
# speaker: narrator
# letter: note
わたしの望むことは、わたしが言う。あなたの隣で、この先も旅をしたい。
# speaker: heroine
# emotion: serious
好き。……読むだけだと、ずるい気がしたから
# speaker: narrator
屋根の下で、朝のクラクションが一つ鳴った。彼女は笑わずに、こちらを見たまま待っている。
* [「好きだ。ずっと、言いたかった」 # option: say_it_back]
    # memory: eg_cairo_date_answer_memory
    # speaker: heroine
    # reaction: heroine,shy_deep,heart
    知ってた。……うそ、知らなかった。ずっと、だったんだ。待たせたの、わたしだけじゃなかったんだね
* [「その一行、もらってもいい？」 # option: ask_for_the_line]
    # memory: eg_cairo_date_answer_memory
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    だめ。これは、わたしの字だもん。……あなたには、声のほうをあげる。好き。はい、二回目
* [黙って、うなずく # option: nod]
    # memory: eg_cairo_date_answer_memory
    # speaker: heroine
    # reaction: heroine,shy,blush
    うなずくだけ？　……ふふ、いいよ。顔に全部、書いてある
-
# speaker: heroine
# emotion: smile
……ねえ、下に行こう。安心したら、お腹すいちゃった
-> END

= not_now
# speaker: heroine
# quiet: scene
一行、足そうとしたの。……でも、足せなかった
# speaker: heroine
# emotion: serious
好きって書けば、きれいに終わる。でも、それは、わたしの本当の続きじゃなかった
# speaker: heroine
恋人としては、今は、一緒にいられない。これが、わたしの答え
# speaker: narrator
彼女は目をそらさなかった。屋根の向こうで、ミナレットの影が少しずつ短くなっていく。
# speaker: heroine
この旅で隣にいてくれたのは、本当にうれしかった。それは、答えとは別に、ちゃんと本当
* [「言ってくれて、ありがとう」 # option: thank_her]
    # speaker: heroine
    うん。……ここに来るまで、階段、三回くらい引き返したんだ
* [「その余白、まだ空いてるね」 # option: the_space_left]
    # speaker: heroine
    # emotion: smile
    うん。空けておく。急いで埋めるものじゃないから
* [「残りの旅も、いつもどおりで」 # option: as_usual]
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    それ、わたしが言おうと思ってたのに。……うん。いつもどおり、朝のシャイから
-
# speaker: narrator
下の通りで、パンを積んだ自転車が、ベルを鳴らして通っていった。
-> END
