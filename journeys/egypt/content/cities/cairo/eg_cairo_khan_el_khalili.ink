INCLUDE modules.ink
-> DONE

// ハーン・ハリーリの場所のファイル。2026-12-20 に短くした。
// 観光案内 → 本筋（露店の主アドリーの、娘の宿題のクイズ1問と、「金の舟」の噂）→ 観察 → 観察の後のランタンの屋台（eg_cairo_khan_fanous）。
// 帳面の推理クイズと、路地のアフワ（屋根の追いかけっこ）の話はやめた。
// 本筋は手紙を初めて読んだ夜の後（場面の頭の # when: flag eg_letter_read_1）。前の晩の値切りは、到着の差しこみ（eg_cairo_hotel.ink の eg_cairo_arrival_stall）。
// 実在のエル・フィシャウィ・カフェの店員・家族は作らない。アドリーと娘は架空。

::: observation cairo_khan_el_khalili
name: ハーン・ハリーリ
description: 屋根のかかった路地に、店がずらりと続く古い市場。着いた晩に舟を値切って買った露店も、この路地にある。
image_asset: eg_img_cairo_khan_el_khalili
clues: eg_obs_cairo_khan_el_khalili_shops eg_obs_cairo_khan_el_khalili_roof eg_obs_cairo_khan_el_khalili_alley
:::

::: clue eg_obs_cairo_khan_el_khalili_shops
observation: cairo_khan_el_khalili
kind: hotspot
title: 店先の飾り
description: この市場の辺りには、伝統工芸品や土産物を作る職人の工房が多い。
:::

::: clue eg_obs_cairo_khan_el_khalili_roof
observation: cairo_khan_el_khalili
kind: hotspot
title: 屋根のある路地
description: 16世紀のはじめ、スルタン・ガウリーは、もとの隊商宿（旅の商人たちの宿）を壊して1511年に建て直し、そのそばに石の門のある市場を造った。その市場と二つの門は、今も残っている。
:::

::: clue eg_obs_cairo_khan_el_khalili_alley
observation: cairo_khan_el_khalili
kind: hotspot
title: 路地の奥
description: 市場の名は、1380年代にここに隊商宿を建てた、マムルーク朝の厩舎長ジャハルカス・アル＝ハリーリの名から来ている。彼は、ファーティマ朝のカリフたちの墓所を壊して、その跡に隊商宿を建てた。
:::

// 観光案内。年配の旅行者の「聞いて、歩き去る」値切りを、彼女はここで見る（着いた晩に自分も値切ったので、比べて笑う）。
=== eg_cairo_khan_el_khalili_guide ===
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
石の門をくぐると、路地の上に屋根がかかっていた。着いた晩はランタンの灯りばかり見ていて、屋根があることに気づかなかった。
# speaker: narrator
# term: eg_term_sultan
# term: eg_term_ghuri
この門を建てたのは、五百年ほど前のスルタン、ガウリーだ。その名を取って、ガウリー門と呼ばれている。
# speaker: narrator
屋根の下には、店がすき間なく続いていた。真鍮の皿、色ガラスのランタン、刺繍の布、首の細いガラスの瓶が並んでいる。
# speaker: heroine
# emotion: surprised
あの晩は、ランタンしか見てなかったな。……どのお店の人も、こっちを見てる
# speaker: narrator
奥の店では、男が小さな槌で真鍮の皿を叩いていた。この辺りには、売り物を自分の手で作る職人の工房が多い。
# speaker: narrator
# local_word: eg_cairo_word_kam
前を歩いていた年配の旅行者が、ランタンを指さして「カーム？」と値段を聞いた。
# speaker: narrator
店の人が答えた値段に首を振って、旅行者はすたすたと歩き出す。
# speaker: narrator
三歩、五歩と歩くうちに、店の人が、さっきより安い値段を叫びながら追いかけてくる。
# speaker: narrator
七歩目で、旅行者はくるりと振り返った。
# speaker: heroine
# reaction: heroine,surprised,exclamation
今の、見た？　歩いて離れただけで、値段が下がった
# speaker: heroine
# emotion: teasing
あの晩のわたし、ずっとお店の前に立ったまま粘ってた。……歩いて離れればよかったんだ。次は歩くね。七歩
# speaker: narrator
# term: eg_term_ahwa
# local_word: eg_cairo_word_ahwa
どこかのアフワから、ラジオの歌が流れてくる。ミントの匂いと、水たばこの甘い煙が漂ってきた。
->->

// ───── 本筋。1本の流れ（クイズは1問。娘の問題集の、アドリーが解けない最後の一問）。場面の中の順は 案内 → クイズ → 観察。
// 2026-12-20 に短くした：帳面の推理クイズと、娘の舟の包みはやめた（舟は二艘だけ。もう一艘はルクソールの船長が買った）。
// 意図：①宿題の礼に、アドリーが船長の名前と居場所（マフムード。ルクソール神殿の前の岸）を教える（ルクソールの到着は、これを知らなくても通る）
//       ②ハーゼムが「舟の腹に金が」と大声で口走り、路地じゅうに「金の舟」の噂が広がる
//       ③アドリーは噂に乗って、棚のピラミッドを売り切る（題「全部売れる店」）。
// 主人公の3択はどれも正解にしない。
=== eg_cairo_main_khan_el_khalili_battle ===
# scene
# title: 全部売れる店
# when: flag eg_letter_read_1
# on_done: count cairo_stories
# person: eg_adly
# person: eg_hazem
# observe: cairo_khan_el_khalili
-> eg_cairo_khan_el_khalili_guide ->
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
着いた晩に舟を買った露店は、改めて見ると、ずいぶん小さかった。あの舟が置いてあった場所には、今は樹脂のピラミッドが三つ並んでいる。
# speaker: narrator
露店の前では、ハーゼムが先に来て待っていた。
# speaker: eg_hazem
ルクソールの船長って言っても、ルクソールに船長は山ほどいるだろ。アドリーに、名前を聞いておこうと思ってさ
# speaker: heroine
# emotion: teasing
……案内人らしいことも、するんですね
# speaker: eg_hazem
カイロ一の案内人だからね
# speaker: narrator
奥の椅子で、アドリーが顔を上げた。膝の上に、表紙のよれた薄い本を広げている。
# speaker: eg_adly
# term: eg_term_haggling
おう、あの晩の値切り上手か。あの舟、まさか、もう割っちゃいないだろうな
# speaker: heroine
# emotion: smile
割ってません。……あの、もう一艘の舟を買った船長さんの名前を、教えてもらえませんか
# speaker: eg_adly
客の名前は、売り物じゃない
# speaker: narrator
アドリーは膝の本を閉じかけて、手を止めた。表紙には、子どもの字で「わたしたちの町カイロ」と書いてある。
# speaker: eg_adly
# introduce: eg_adly
……と言いたいところだが、取引しよう。おれはアドリー。品物が全部売れる店の主だ
# speaker: eg_adly
娘の宿題だ。最後の一問だけ、どうしても分からない。今夜までに答えを埋めておかないと、娘がおれを見る目が変わっちまう
# speaker: heroine
# emotion: teasing
今は、どんな目なんですか
# speaker: eg_adly
「お父さんは何でも知ってる」って目だ。……今夜まではな
# speaker: eg_adly
問題は、こうだ。この市場が建つ前、ここには何があったか

::: quiz eg_cairo_khan_tombs_below
difficulty: medium
question: 露店の主アドリーが、娘の宿題の問題集を読み上げます。「ハーン・ハリーリの市場が建てられる前、ここには何があったでしょう？」
answer: カイロの昔の支配者だった、ファーティマ朝のカリフたちの墓。
answer: 昔、川の渡り場を守るために築かれた、ローマの砦。
answer: スルタンたちが王の船を置いていた、大きな湖。
correct: 1
hint: 市場の名前のもとになったハリーリは、隊商宿を建てるために、そこにあった物を壊した。壊されたのは、誰のための物だったか。
right: 1380年代、マムルーク朝の厩舎長ジャハルカス・アル＝ハリーリが、ファーティマ朝のカリフたちの霊廟を壊して、その跡に隊商宿を建てました。市場の名前は、この人の名から来ています。いま人々が値切り合っている路地の下は、王たちの墓の跡なのです。
wrong: ここにあったのは砦や湖ではなく、ファーティマ朝のカリフたちの墓所でした。厩舎長のハリーリがそれを壊して隊商宿を建て、その名前が市場の名になりました。
:::

# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: eg_adly
    # reaction: enemy,surprised
    # term: eg_term_caliph
    カリフの墓か。……おれの店の下が、王さまの墓だったとはな
- else:
    # speaker: eg_adly
    # term: eg_term_caliph
    カリフの墓だそうだ。……おれの店の下が、王さまの墓だったとはな
}
# speaker: eg_adly
毎晩、王さまの墓の上で値切ってたわけだ。……王さまのほうは、一度も値切ったことなんかないんだろうな
# speaker: heroine
# emotion: teasing
王さまは、言われた値段のまま買いそう
# speaker: eg_adly
そういう客ばかりなら、おれは今ごろ、宮殿に住んでる
# speaker: narrator
アドリーは問題集に太い字で答えを書きこんでから、こちらを見た。
# speaker: eg_adly
宿題の礼だ。船長の名は、マフムード。ルクソール神殿の前の岸に、帆舟をつないでる。「北へ帰る舟は縁起がいい」と言って、帆を下ろしたほうを買っていった
# speaker: narrator
{heroine_name}は手帳に、名前と場所を書きとめた。
# speaker: eg_adly
で、なんでそんなに、あの舟の行き先を知りたいんだ
# speaker: eg_hazem
# reaction: heroine,surprised_big,sweat
ばあちゃんの金が、舟の腹に入ってるかもしれないんだよ！
# speaker: narrator
その声は、大きすぎた。路地じゅうの槌の音が、一度に止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
ハーゼムさん……！
# speaker: narrator
{heroine_name}が両手でハーゼムの口をふさいだが、もう遅かった。向かいの屋台でランタンを磨いていた売り子が、ゆっくり振り返った。
# speaker: eg_cairo_fanous_seller
……金の舟だってさ
# speaker: narrator
その言葉は、隣の店へ、そのまた隣の店へと伝わって、路地の奥まで広がっていった。
# speaker: eg_adly
# reaction: enemy,sigh
……おまえは昔から、声のでかさだけは一流だな、ハーゼム
# speaker: narrator
路地の奥から、人が集まってきた。真鍮の皿を持ったままの職人。買い物かごを下げたおばさん。どこかの子ども。みんなが、露店の棚をのぞきこんでいる。
# speaker: narrator
「金の舟は、どれだい」と、だれかが聞いた。
# speaker: eg_adly
舟は売り切れだ。……だが、同じ棚に並んでたピラミッドなら、まだある
# speaker: heroine
# reaction: heroine,exasperated,sweat
アドリーさん……
# speaker: eg_adly
金が入ってるとは、おれは言ってない。入ってないとも、言ってない
# speaker: narrator
樹脂のピラミッドは、三つとも、あっという間に売れた。アドリーは、空になった棚を満足そうに眺めた。
# speaker: eg_adly
ほらな。うちは、品物が全部売れる店だ
# speaker: narrator
人だかりの目が、今度は{heroine_name}の胸のバッグに集まった。バッグの口から、白い帆の先がのぞいている。
# speaker: heroine
# emotion: worried
……みんな、こっちを見てる
* [彼女の前に立って、人だかりからバッグを隠す # option: stand_front]
    # rel: trust +1
    # speaker: heroine
    # emotion: shy
    ……ありがと。背中、借りるね
* [「金なんて入ってませんよ」と、みんなに言う # option: deny]
    # speaker: narrator
    「入ってないってさ」という声が、また隣の店へ、そのまた隣の店へと伝わっていった。
    # speaker: heroine
    # reaction: heroine,teasing,music
    ……今度は「金の入ってない舟」の噂になっちゃった
* [「走ろう」と、彼女の手を取る # option: run]
    # rel: spark +1
    # speaker: narrator
    # se: footsteps_run
    二人で角を二つ曲がって、布の店の陰に入った。少しして、二人でそっと露店へ戻ると、人だかりはもう散っていた。
    # speaker: heroine
    # emotion: happy
    ……市場で走ったの、初めて。ちょっと楽しかった
-
# speaker: narrator
ハーゼムは、アドリーの問題集を借りて、その陰に顔を隠していた。
# speaker: heroine
# emotion: teasing
ハーゼムさん。問題集、逆さまだよ
# speaker: eg_hazem
……読んでるふりをするだけなら、向きは関係ないんだ
# speaker: heroine
# emotion: serious
次に大きな声を出すときは、舟の話じゃなくて、案内の話にしてくださいね
# speaker: eg_hazem
……はい
# speaker: narrator
路地の奥から、まだ「金の舟」という声が、ときどき聞こえてくる。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……「金の舟」って、わたしの舟のことだよね。たぶん
-> observe ->
-> END

// ───── ランタンの屋台（観察の後。本筋の後に来る）。ラマダンの灯りのファヌースを、一年中の飾りとして売っている（文化 A1 の注意）。
// 電池式の小さな物（安全。設計 6章）。カリフを迎えたランタンの話は「言われている」伝説（S47）、語はギリシア語から（W17）。
// 売り子は、アドリーの露店の向かいの屋台の人。本筋で「金の舟」の噂を路地に転がした人（本筋を見ていれば、最初にひと言。観察は本筋の場面の
// 終わりで開くので、条件は started <本筋の場面>）。
=== eg_cairo_khan_fanous ===
# scene
# title: 一年中のランタン
# at: observe cairo_khan_el_khalili
# priority: +1
# person: eg_cairo_fanous_seller
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
# photo: eg_album_c302 # photo_caption: 屋台に鈴なりのランタン
路地の角の屋台に、ランタンが鈴なりに吊るしてあった。金属の枠に、赤や青の色ガラスがはめてある。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_khan_fanous_001
これが全部灯ったら、すごそう……
{ cond("started eg_cairo_main_khan_el_khalili_battle"):
    # speaker: eg_cairo_fanous_seller
    おっ、金の舟の人だ
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_khan_fanous_007
    違います……。金なんて、入ってません
    # speaker: eg_cairo_fanous_seller
    うちのランタンにも、金なんか入ってないよ。入ってるのは電池だけ。安心して買っていきな
}
# speaker: eg_cairo_fanous_seller
# term: eg_term_fanous
# local_word: eg_cairo_word_fanous
ファヌース。ランタンのことだよ。ラマダンの月には、この市場じゅうに灯るんだ
# speaker: heroine
# voice: eg_cairo_khan_fanous_002
# term: eg_term_ramadan
今は、ラマダンじゃないですよね
# speaker: eg_cairo_fanous_seller
うちは一年中売ってる。きれいな物が好きな人は、一年中いるからね
# speaker: eg_cairo_fanous_seller
# term: eg_term_caliph
昔、ラマダンの夜にカリフがカイロへ着いたとき、町の人たちがランタンを持って迎えた……って言われてるんだ
# speaker: eg_cairo_fanous_seller
ファヌースって言葉は、ギリシアの言葉の「ランタン」から来たそうだ。あんたたちみたいに、遠くから来た言葉だよ
-> eg_cairo_khan_fanous_glow ->
* [この小さいのをください。 # option: small]
    # money: -250
    # item: eg_cairo_fanous
    # speaker: narrator
    # se: switch_clunk
    売り子は小さなランタンの底のスイッチを入れて、屋台の陰にかざした。
    # speaker: narrator
    # photo: eg_album_c305 # photo_caption: 彼女の頬に映った、色ガラスの模様
    色ガラスの模様が屋台の板壁に映って、彼女の頬にまで広がった。
    # speaker: eg_cairo_fanous_seller
    電池だから、火は使わない。どこで灯しても大丈夫だ
* [色のきれいなのをください。 # option: colorful]
    # money: -250
    # item: eg_cairo_fanous
    # speaker: narrator
    {heroine_name}が指さしたのは、屋台のいちばん上の、大きな色ガラスのランタンだった。
    # speaker: eg_cairo_fanous_seller
    あの大きいのは、ろうそくを入れるやつだ。旅に持っていくなら、こっちがいい
    # speaker: narrator
    # se: switch_clunk
    売り子は同じ模様の小さなランタンを出し、底のスイッチを入れた。
    # speaker: narrator
    # photo: eg_album_c305 # photo_caption: 彼女の頬に映った、色ガラスの模様
    赤と青の模様が屋台の板壁に映って、彼女の頬にまで広がった。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_khan_fanous_003
    大きいのと同じ色だ。……小さいのに、ちゃんと全部の色が入ってる
* [見ているだけです。 # option: just_looking]
    # speaker: eg_cairo_fanous_seller
    見るだけでもいいよ。灯して見せてあげる
    # speaker: narrator
    # se: switch_clunk
    # photo: eg_album_c306 # photo_caption: 路地の壁に揺れる、色ガラスの模様
    売り子は、手近なランタンのスイッチを一つ入れた。色ガラスの模様が、路地の壁に映って揺れた。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_khan_fanous_004
    壁が模様でいっぱい……。ありがとうございます
    -> END
-
# speaker: narrator
# item_show: eg_cairo_fanous
売り子は、ランタンを薄い紙で包んで渡してくれた。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_khan_fanous_005
夜に部屋で灯したら、壁じゅうが模様になりそう
-> END

// ───── ランタンの屋台の、壁の模様探し（2026-11-30）。ミニゲーム「ランタンの模様」（# minigame: fanous_glow）。
// 売り子が灯した色ガラスの窓の模様が、路地の板壁に映る。彼女が自分から「あの星の模様、どれから出てるの？」と聞き、
// 壁の模様を映しているランタンを、彼女より先に探す（1つ目は八つ角の星、2つ目は向きのある三日月。売り子がランタンを順に揺らし、壁の模様は同じランタンと一緒に揺れる）。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、売り子の「その模様が好きなら」へ合流し、英語の3択へ戻る。おまかせは found。
=== eg_cairo_khan_fanous_glow ===
# speaker: eg_cairo_fanous_seller
話すより、灯して見せたほうが早い。見ていきな
# speaker: narrator
# se: switch_clunk
# photo: eg_album_c303 # photo_caption: 板壁に浮かぶ白い模様
売り子は、手近なランタンのスイッチを次々に入れた。路地の板壁に、白い模様がいくつも浮かぶ。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_khan_fanous_glow_001
あ、星……。ねえ、あの星の模様、どのランタンから出てるの？
# speaker: eg_cairo_fanous_seller
当ててみな。わたしは、ランタンを揺らしてやるだけだ
# speaker: narrator
# minigame: fanous_glow auto found art.alley eg_img_cairo_khan_el_khalili
売り子が、吊るしたランタンを一つずつ、指の先で揺らしはじめた。壁の模様も、いっしょに揺れる。
* [模様探し：二つとも、こちらが先に見つけた # option: found]
    # speaker: narrator
    星の模様も三日月の模様も、映しているランタンを先に見つけた。
    # speaker: narrator
    ランタンが揺れるたびに、壁の白い形も同じ向きに動く。
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_khan_fanous_glow_002
    角の数も向きも、ちゃんと見てたんだ。……わたし、まだ星の角を指で数えてたのに
* [模様探し：迷いながら二つとも見つけた # option: found_slow]
    # speaker: narrator
    似た形の窓が付いたランタンが、いくつもあった。
    # speaker: narrator
    手を伸ばしては引っこめ、揺れる壁の模様と見比べて、ようやく二つとも当てた。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_khan_fanous_glow_003
    星の角が六つか八つか、間違えるよね。三日月も、向きが逆なだけで別の模様だし
    # speaker: heroine
    # emotion: smile
    ……わたしも、最初は六つだと思った
* [模様探し：彼女が先に見つけた # option: pointed]
    # speaker: narrator
    {heroine_name}が先に、一つのランタンを指さした。そのランタンは、壁の模様と同じように揺れていた。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_khan_fanous_glow_004
    ほら、揺れ方を見てれば分かるよ。……当てずっぽうじゃないよ。ちゃんと見てただけ
-
# speaker: eg_cairo_fanous_seller
その模様が好きなら、同じ模様のランタンを売ってるよ。家の壁にも、ちゃんと映る
->->
