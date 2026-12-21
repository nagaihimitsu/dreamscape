INCLUDE modules.ink
-> DONE

// ハーン・ハリーリの場所のファイル。2026-12-20 に短くした。
// 2026-12-21 に、市場の案内に作り替えた：入口の案内（ここが何か・ガウリー門・香りの油の店・エル・フィシャウィ）→ 露店のアドリー（娘の宿題のクイズ1問。礼に船長の名前と居場所。値切りのコツ）→ 観察 → ランタンの屋台（eg_cairo_khan_fanous）。
// 「金の舟」の噂で品物が売り切れる話はやめた。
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

// 市場の入口の案内（本編の場面から呼ぶ）。ここが何か（六百年以上前から続く市場）→ ①ガウリー門 → ②香りの油の店（頼まなくても手首に付けてくる）→ ③エル・フィシャウィ（二百年以上続く、一日じゅう開いているアフワ）。
// 案内はハーゼム（半分くらい本当）。間違えたら、彼女がその場で正す。値切りのコツは、本編の露店でアドリーが言う。
// 実在のエル・フィシャウィの店員・家族は作らない。
=== eg_cairo_khan_el_khalili_guide ===
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
石の門をくぐると、路地の上に屋根がかかっていた。屋根の下に、店がすき間なく続いている。
# speaker: eg_hazem
ようこそ、ハーン・ハリーリへ。六百年以上前から続く市場だよ
# speaker: eg_hazem
名前は、ここに旅の商人の宿を建てた、ハリーリって人から。ぼくの案内は、だいたい本当だよ
# speaker: heroine
# emotion: teasing
だいたい、なんだ
# speaker: eg_hazem
# term: eg_term_sultan
今くぐった門は、千年前のスルタンが建てたんだ
# speaker: heroine
# emotion: teasing
# term: eg_term_ghuri
……ガイドブックだと、五百年くらい前。ガウリーっていうスルタンが建てたから、ガウリー門
# speaker: eg_hazem
……五百年も千年も、ぼくから見たら、どっちも大昔だよ
# speaker: narrator
真鍮の皿、色ガラスのランタン、刺繍の布。奥の店では、男が小さな槌で真鍮の皿を叩いていた。この辺りには、売り物を自分の手で作る職人の工房が多い。
# speaker: heroine
# emotion: surprised
あのお皿の模様、ああやって叩いて作ってるんだ……
# speaker: narrator
次の路地は、甘い匂いがした。棚という棚に、首の細いガラスの小瓶が並んでいる。香りの油を売る店だ。
# speaker: narrator
店の人がにこにこしながら小瓶のふたを開けて、{heroine_name}の手首に、すっと一滴つけた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
あっ……。頼んでないのに、もうついてる
# speaker: eg_hazem
この市場の香りの店は、みんなこうするんだ。つけたら、次は「どれにする？」って来るよ
# speaker: heroine
# emotion: smile
いい香りですね。でも、今はいいです。……帰りに、また寄るかもしれません
# speaker: narrator
店の人は気を悪くしたふうもなく、次の客の手首に向き直った。
# speaker: heroine
# emotion: teasing
断るときも、にっこりすればいいんだね。……手首は、しばらくいい匂い
# speaker: narrator
# term: eg_term_ahwa
# local_word: eg_cairo_word_ahwa
路地の角に、人でいっぱいのアフワがあった。ミントの匂いと、水たばこの甘い煙が流れてくる。
# speaker: eg_hazem
エル・フィシャウィ。二百年以上、同じ一家がやってるアフワだ。昼も夜も、一日じゅう開いてる
# speaker: eg_hazem
昔から、作家や学者が集まる店でね。ノーベル賞の作家も、ここの客だった
# speaker: heroine
# emotion: happy
一日じゅう？　じゃあ、夜中に迷っても、ここに来ればいいんだ
# speaker: heroine
# emotion: smile
その作家さんも、どれかの椅子に座ってたのかな
->->

// ───── 本編。案内 → 露店のアドリー（娘の宿題のクイズ1問）→ 礼に、もう一艘の舟を買った船長の名前と居場所 → 値切りのコツ → 主人公の選択 → 観察。
// 本筋の出来事は、船長の名前と居場所（マフムード。ルクソール神殿の前の岸）を聞くことだけ。ルクソールの到着は、これを知らなくても通る。
// 主人公の3択はどれも正解にしない。
=== eg_cairo_main_khan_el_khalili_battle ===
# scene
# title: 墓の上の市場
# when: flag eg_letter_read_1
# on_done: count cairo_stories
# person: eg_adly
# person: eg_hazem
# observe: cairo_khan_el_khalili
-> eg_cairo_khan_el_khalili_guide ->
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
着いた晩に舟を買った露店は、明るい所で見ると、ずいぶん小さかった。
# speaker: eg_hazem
ルクソールに船長は山ほどいる。もう一艘をだれが買ったか、アドリーに聞いてみよう
# speaker: narrator
奥の椅子で、アドリーが顔を上げた。膝の上に、表紙のよれた薄い本を広げている。
# speaker: eg_adly
# term: eg_term_haggling
おう、ハーゼム。今日はちゃんと案内か
# speaker: eg_hazem
ちゃんと仕事中なんだよ、アドリー
# speaker: eg_adly
……そっちは、あの晩の値切り上手か。あの舟、大事にしてるか
# speaker: heroine
# emotion: smile
してます。……あの、もう一艘の舟を買った船長さんの名前を、教えてもらえませんか
# speaker: eg_adly
客の名前は、売り物じゃない
# speaker: narrator
アドリーは膝の本を閉じかけて、手を止めた。表紙には、子どもの字で「わたしたちの町カイロ」と書いてある。
# speaker: eg_adly
# introduce: eg_adly
……と言いたいところだが、取引しよう。おれはアドリー。品物が全部売れる店の主だ
# speaker: eg_adly
娘の宿題だ。最後の一問だけ、どうしても分からない。今夜までに埋めないと、娘がおれを見る目が変わっちまう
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
right: 1380年代、厩舎長のハリーリが、ファーティマ朝のカリフたちの墓を壊して、その跡に隊商宿を建てました。値切り合う路地の下は、王たちの墓の跡です。
wrong: ここにあったのは、ファーティマ朝のカリフたちの墓でした。厩舎長のハリーリがそれを壊して隊商宿を建て、その名が市場の名になりました。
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
毎晩、王さまの墓の上で値切ってたわけだ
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
# speaker: eg_hazem
マフムード、ルクソール神殿の前の岸……。よし、覚えた
# speaker: heroine
# emotion: teasing
わたしが書いたから、大丈夫。ハーゼムさんの「覚えた」は、だいたい、でしょ
# speaker: eg_adly
おまけも付けよう。この市場で値切るなら、言い値の四割くらいから始めな。そこから少しずつ上げて、間で決める
# speaker: eg_adly
怒った顔はだめだ。笑って、話して、決める。値切りは、店と客のおしゃべりなんだ
# speaker: heroine
# emotion: surprised
四割から……。あの晩のわたし、そんなの知らないで、ずっと粘ってた
# speaker: eg_adly
知らないで、あそこまで下げたんだ。だから値切り上手だと言ってる
# speaker: eg_hazem
ぼくも、ちょうど今、それを教えようと思ってたんだよ
# speaker: heroine
# emotion: teasing
さっき、門の年を五百年まちがえた人が？
# speaker: narrator
路地の奥の、どの店先からも、値段を話す声が聞こえてくる。{heroine_name}は手首の香りをかいで、こちらを見た。
* [「次は、二人で値切ってみよう」 # option: haggle_together]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    うん。四割から、笑顔でね。……あなたは、横で「高いなあ」って顔をする係
* [「あの晩の値切り、すごかったんだね」 # option: praise_first_night]
    # speaker: heroine
    # emotion: shy
    ……今聞くと、ちょっと恥ずかしい。何も知らなかったんだもん
    # speaker: heroine
    # emotion: smile
    でも、あの舟を選んだのは、ちゃんとわたしだよ
* [「ランタンの路地を見に行こう」と先に歩き出す # option: lead_on]
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    あ、待って。……ふふ。今日の案内人は、あなたなんだ
-
# speaker: narrator
路地の向こうに、色ガラスのランタンを鈴なりに吊るした屋台が見えた。
# speaker: heroine
# emotion: happy
あのランタン、灯ったところを見てみたいな
-> observe ->
-> END

// ───── ランタンの屋台（観察の後。本筋の後に来る）。ラマダンの灯りのファヌースを、一年中の飾りとして売っている（文化 A1 の注意）。
// 電池式の小さな物（安全。設計 6章）。カリフを迎えたランタンの話は「言われている」伝説（S47）、語はギリシア語から（W17）。
// 売り子は、アドリーの露店の向かいの屋台の人（本筋の場面を始めていれば、宿題の噂を最初にひと言。観察は本筋の場面の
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
これが全部灯ったら、すごそう……
{ cond("started eg_cairo_main_khan_el_khalili_battle"):
    # speaker: eg_cairo_fanous_seller
    アドリーの娘の宿題を解いたの、あんたたちだろ。路地じゅうの噂だよ
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    もう噂に……。さっきのことなのに
    # speaker: eg_cairo_fanous_seller
    ここは市場だからね。品物より先に、話が売れるんだ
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
    壁が模様でいっぱい……。ありがとうございます
    -> END
-
# speaker: narrator
# item_show: eg_cairo_fanous
売り子は、ランタンを薄い紙で包んで渡してくれた。
# speaker: heroine
# emotion: happy
夜に部屋で灯したら、壁じゅうが模様になりそう
-> END

// ───── ランタンの屋台の、壁の模様探し（2026-11-30）。ミニゲーム「ランタンの模様」（# minigame: fanous_glow）。
// 売り子が灯した色ガラスの窓の模様が、路地の板壁に映る。彼女が自分から「あの星の模様、どれから出てるの？」と聞き、
// 壁の模様を映しているランタンを、彼女より先に探す（1つ目は八つ角の星、2つ目は向きのある三日月。売り子がランタンを順に揺らし、壁の模様は同じランタンと一緒に揺れる）。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、売り子の「その模様が好きなら」へ合流し、買い物の3択へ戻る。おまかせは found。
=== eg_cairo_khan_fanous_glow ===
# speaker: eg_cairo_fanous_seller
話すより、灯して見せたほうが早い。見ていきな
# speaker: narrator
# se: switch_clunk
# photo: eg_album_c303 # photo_caption: 板壁に浮かぶ白い模様
売り子は、手近なランタンのスイッチを次々に入れた。路地の板壁に、白い模様がいくつも浮かぶ。
# speaker: heroine
# emotion: happy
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
    角の数も向きも、ちゃんと見てたんだ。……わたし、まだ星の角を指で数えてたのに
* [模様探し：迷いながら二つとも見つけた # option: found_slow]
    # speaker: narrator
    似た形の窓が付いたランタンが、いくつもあった。
    # speaker: narrator
    手を伸ばしては引っこめ、揺れる壁の模様と見比べて、ようやく二つとも当てた。
    # speaker: heroine
    # emotion: smile
    星の角が六つか八つか、間違えるよね。三日月も、向きが逆なだけで別の模様だし
    # speaker: heroine
    # emotion: smile
    ……わたしも、最初は六つだと思った
* [模様探し：彼女が先に見つけた # option: pointed]
    # speaker: narrator
    {heroine_name}が先に、一つのランタンを指さした。そのランタンは、壁の模様と同じように揺れていた。
    # speaker: heroine
    # emotion: teasing
    ほら、揺れ方を見てれば分かるよ。……当てずっぽうじゃないよ。ちゃんと見てただけ
-
# speaker: eg_cairo_fanous_seller
その模様が好きなら、同じ模様のランタンを売ってるよ。家の壁にも、ちゃんと映る
->->
