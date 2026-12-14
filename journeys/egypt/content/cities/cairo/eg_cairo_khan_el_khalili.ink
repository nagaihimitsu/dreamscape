INCLUDE modules.ink
-> DONE

// ハーン・ハリーリの場所のファイル（2026-12-07 に作り直した：remake_20261207/DESIGN.md 6章「ハーン・ハリーリ」・8章、SCENE_PLAN.md 6章・7章）。
// 観光案内 → 推理クイズB（露店の主アドリー）→ 観察 → 観察の後のランタンの屋台（eg_cairo_khan_fanous）→ 本筋の後の路地のアフワ（カリーム。天井の下り3と、屋根の追いかけっこ）。
// 案内と観察は、推理クイズの場面の中（頭の札の後の -> 案内の knot -> と、終わりの -> observe ->）。
// 本筋は手紙の一度目の読みの後（場面の頭の # when: flag eg_letter_read_1）。前の晩の値切りは、到着の差しこみ（eg_cairo_hotel.ink の eg_cairo_arrival_stall）。
// 実在のエル・フィシャウィ・カフェの店員・家族は作らない。カリームは一本入った路地の、別の小さなアフワの給仕（架空）。アドリーと娘も架空。

::: observation cairo_khan_el_khalili
name: ハーン・ハリーリ
description: 屋根のある路地に店が続く古い市場。着いた晩に舟を値切った露店で、売れた舟の行き先を聞く。
image_asset: eg_img_cairo_khan_el_khalili
clues: eg_clue_cairo_adly_ledger eg_clue_cairo_adly_price_tag eg_clue_cairo_adly_shelf eg_obs_cairo_khan_el_khalili_shops eg_obs_cairo_khan_el_khalili_roof eg_obs_cairo_khan_el_khalili_alley
:::

// ───── 推理クイズBのケース資料（3枚）。正しい資料は帳面（売り先の行は十。十二艘とも売った、とは言えない）。
// 値札「売約済み」は、売れたと読める（主張を崩さない）。崩れた後で、娘の贈り物の札だと分かる。棚は、主張を支える側の資料。
::: clue eg_clue_cairo_adly_ledger
observation: cairo_khan_el_khalili
kind: document
title: 露店の帳面
description: 「ナビーラの工房の舟」の頁。売り先が一行ずつ書いてある。ラシード（四艘）。ダウンタウンの宿の支配人（一艘）。路地のアフワ（一艘）。ルクソールの船長（下りの舟を二艘。「北へ帰る舟は縁起がいい」）。船頭アッバース（一艘。見習いの子に）。値切りの娘さん（一艘）。
:::

::: clue eg_clue_cairo_adly_price_tag
observation: cairo_khan_el_khalili
kind: document
title: 裏の棚の札
description: 露店の裏の棚に、古い新聞でくるんだ細長い包みが一つ。紐に、アドリーの字の札が下がっている。「売約済み」。
:::

::: clue eg_clue_cairo_adly_shelf
observation: cairo_khan_el_khalili
kind: document
title: 店先の棚
description: 着いた晩には舟が置いてあった店先の真ん中に、今は樹脂のピラミッドが三つ並んでいる。舟は、一艘も見えない。
:::

::: clue eg_obs_cairo_khan_el_khalili_shops
observation: cairo_khan_el_khalili
kind: hotspot
title: 店先の飾り
description: 市場の地区には、伝統工芸や土産物を作る職人と工房が多い。
:::

::: clue eg_obs_cairo_khan_el_khalili_roof
observation: cairo_khan_el_khalili
kind: hotspot
title: 屋根のある路地
description: 16世紀のはじめ、スルタン・ガウリーは最初の隊商宿を壊して1511年に建て直し、そばに石の門を持つ市場を造った。今もその市場と二つの門が残る。
:::

::: clue eg_obs_cairo_khan_el_khalili_alley
observation: cairo_khan_el_khalili
kind: hotspot
title: 路地の奥
description: 市場の名は、1380年代にここに隊商宿を建てたマムルークの厩舎長、ジャハルカス・アル＝ハリーリから。彼はファーティマ朝のカリフたちの墓所を壊して建てた。
:::

// 観光案内。
// 市場の下の墓（クイズ1）・宮殿の町（クイズ2）・カフェの客（クイズ3）は言わない。
// 年配の旅行者の「聞いて、歩き去る」値切りを、彼女はここで見る（着いた晩に自分も値切ったので、比べて笑う）。
=== eg_cairo_khan_el_khalili_guide ===
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
石の門をくぐると、路地に屋根がかかっていた。着いた晩は、ランタンの灯りばかり見ていて、屋根があるのに気づかなかった。
# speaker: narrator
門を建てたのは、五百年ほど前のスルタン、ガウリー。その名を取って、ガウリー門と呼ばれている。
# speaker: narrator
# photo: eg_album_c286 # photo_caption: すき間なく続く店
屋根の下に、店がすき間なく続く。真鍮の皿、色ガラスのランタン、刺繍の布、細い首のガラスの瓶。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_khan_el_khalili_guide_007
あの晩とは、ぜんぜん違う市場みたい。……全部のお店が、こっちを見てる
# speaker: narrator
# photo: eg_album_c287 # photo_caption: 真鍮の皿を叩く槌
奥の店では、男が小さな槌で真鍮の皿を叩いていた。この辺りには、売り物を自分の手で作る職人の工房が多い。
# speaker: narrator
# local_word: eg_cairo_word_kam
前を歩く年配の旅行者が、ランタンを指さして「カーム？」と聞いた。
# speaker: narrator
返ってきた値段に、旅行者は首を振った。そのまま、すたすたと歩き出す。
# speaker: narrator
# photo: eg_album_c288 # photo_caption: 七歩目で振り返る旅行者
三歩、五歩。後ろから、さっきより安い値段が追いかけてくる。七歩目で、旅行者はくるりと振り返った。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_cairo_khan_el_khalili_guide_005
今の、見た？　歩いただけで、値段が下がった
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_khan_el_khalili_guide_006
あの晩のわたし、ずっと立ったまま粘ってた。……歩けばよかったんだ
# speaker: narrator
# term: eg_term_ahwa
どこかのアフワから、ラジオの歌が流れてくる。ミントの匂いと、甘い煙。
->->

// ───── 推理クイズB・矛盾追及（資料と正解は、データファイルの scenes/catalog.json の、この場面の reasoning。資料を選ぶ所は -> reasoning ->）。knot の名前＝バトルID。
// 設計 8章「露店の主アドリー：娘の宿題（観光の問題集）を手伝ってくれたら、帳面を見せる」。3問は娘の問題集の問い（前の稿の3問の中身のまま）。
// 第1問（市場の下の墓）→ 礼に帳面を開く → 主張「十二艘、全部売った」と資料 → 崩れる（売り先の行は十）
// → 一艘は娘の誕生日の贈り物（上り5。札の「売約済み」は、代金が娘のほっぺたに一回）、もう一艘は、ハーゼムが持ってこなかった（北行きの寝台の推理クイズBの種）
// → ハーゼムが「舟の腹に金が」と口走り、路地じゅうに聞こえる（「金の舟」の噂。アフワとサラーハの甥の追いかけっこの種）
// → 第2問（宮殿の町）→ 第3問（カフェの客）→ 娘の舟は開けない（決めるのは彼女）。
// 主人公の3択はどれも正解にしない。どれでも、包みを開けないと決めるのは彼女。
// 帳面の行き先（ラシード・支配人・アフワ・ルクソールの船長・船頭アッバース・彼女）は、ほかの場面で見つかる舟の場所と同じ（DESIGN 5章の表）。
// 頭の # on_done: clue で、帳面を手がかり帳に残す（北行きの寝台の推理クイズBで、売り先の数を読む）。
// ルクソールの後、北行きの推理クイズBでハーゼムが白状した後（フィナーレの後も）に遊ぶ道は、ハーゼムの台詞だけを
// cond("done eg_luxor_special_b_train") で分ける（腹を確かめたがらない・上り6は鞄の中と認める。噂の「金の舟」は残す。2026-12-07 の点検 G1-01）。
=== eg_cairo_main_khan_el_khalili_battle ===
# scene
# title: 全部売れる店
# when: flag eg_letter_read_1
# on_done: count cairo_stories
# on_done: clue eg_clue_cairo_adly_ledger
# person: eg_adly
# person: eg_hazem
# observe: cairo_khan_el_khalili
-> eg_cairo_khan_el_khalili_guide ->
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
あの晩の露店は、あらためて見ると、ずいぶん小さかった。
# speaker: narrator
# photo: eg_album_c289 # photo_caption: 舟のあった場所に、樹脂のピラミッド
店先の真ん中、舟が置いてあった場所には、樹脂のピラミッドが三つ並んでいる。
# speaker: narrator
露店の前で、ハーゼムが先に待っていた。
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    アドリーは、売った客の名前を全部覚えてる。帳面につけてるんだ
    # speaker: eg_hazem
    ……ばあちゃんの舟の行き先、一度、ちゃんと書き写しておきたい
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_main_khan_el_khalili_battle_039
    ……うん。今度は、確かめるためじゃなくて、だね
    # speaker: eg_hazem
    見るだけだよ。……ほんとに、見るだけ
- else:
    # speaker: eg_hazem
    アドリーは、売った客の名前を全部覚えてる。帳面につけてるんだ。……十二艘の行き先が分かれば、腹を確かめられる
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_khan_el_khalili_battle_020
    確かめるって……買った人の舟だよ
    # speaker: eg_hazem
    見るだけだよ。見るだけ
}
# speaker: narrator
奥の椅子で、アドリーが顔を上げた。膝の上に、表紙のよれた薄い本を広げている。
# speaker: eg_adly
おう、あの晩の値切り上手か。あの舟、もう割ってないだろうな
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_khan_el_khalili_battle_021
割ってません。……あの、あの工房の舟、ほかに誰が買ったか、教えてもらえませんか
# speaker: eg_adly
客の名前は、売り物じゃない
# speaker: narrator
# photo: eg_album_c290 # photo_caption: 娘の宿題を、こちらへ
アドリーは、膝の本を閉じかけて、手を止めた。それから、その本を、こちらへ向けた。
# speaker: eg_adly
# introduce: eg_adly
……と言いたいところだが、取引だ。アドリー。全部売れる店の、主だ
# speaker: eg_adly
娘の宿題だ。「わたしたちの町カイロ」。問題が三つ。おれには、一つも分からない
# speaker: eg_adly
今夜までに埋めておかないと、娘が、おれを見る目が変わる
# speaker: eg_adly
手伝ってくれたら、帳面を見せてやる。……一問目からだ。この市場が建つ前、ここには何があったか

::: quiz eg_cairo_khan_tombs_below
difficulty: medium
question: 露店の主アドリーが、娘の宿題の問題集を読み上げます。「問一。ハーン・ハリーリの市場が建てられる前、ここには何があったでしょう？」。市場が建てられる前、ここには何があったのでしょう？
answer: カイロの昔の支配者、ファーティマ朝のカリフたちの墓。
answer: 昔、川の渡り場を守るために築かれた、ローマの砦。
answer: スルタンたちが王の船を置いていた、大きな湖。
correct: 1
hint: 市場の名になったハリーリは、隊商宿を建てるために、そこにあった物を壊した。壊されたのは、誰のためのものだったか。
right: 1380年代、マムルークの厩舎長ジャハルカス・アル＝ハリーリが、ファーティマ朝のカリフたちの霊廟を壊して隊商宿を建てました。市場の名はこの人から来ています。カリフ一族の骨は町の東のごみの丘へ捨てられた、とも伝えられます。いま値切り合う市場の下は、王たちの墓の跡です。
wrong: ここにあったのは砦や湖ではなく、ファーティマ朝のカリフたちの墓所でした。ハリーリはそれを壊して隊商宿を建て、骨を町の東のごみの丘へ捨てた、とも伝えられます。
:::

# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: eg_adly
    # reaction: enemy,surprised
    カリフの墓。……おれの店の下が、王さまの墓か。毎晩、王さまの上で値切ってたわけだ
- else:
    # speaker: eg_adly
    カリフの墓、だそうだ。……おれの店の下が、王さまの墓か。毎晩、王さまの上で値切ってたわけだ
}
# speaker: eg_adly
骨は、町の東の、ごみの丘へ。……王さまでも、売れ残りは出るんだな
# speaker: narrator
# photo: eg_album_c291 # photo_caption: 油じみた帳面
アドリーは問題集に、太い字で答えを書きこんだ。それから、椅子の下から、油じみた帳面を引っぱり出した。
# speaker: eg_adly
一問の礼だ。見ていい。……ただし、先に言っとく
-> eg_cairo_main_khan_el_khalili_battle_claim ->
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_khan_el_khalili_battle_022
……一艘も？　ほんとに、全部？
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_cairo_main_khan_el_khalili_battle_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_cairo_khan_el_khalili
    # speaker: eg_adly
    それが、売れ残りの証拠かい？　うちの棚が空っぽなのは、見りゃ分かるだろ
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_main_khan_el_khalili_battle_023
    ……違う。数えられるものが、どこかにあったはず
    -> stop
}
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
# photo: eg_album_c292 # photo_caption: 一行ずつ、声に出して
{heroine_name}は帳面の頁に、人さし指を置いた。一行ずつ、声に出して数えていく。
# speaker: heroine
# voice: eg_cairo_main_khan_el_khalili_battle_024
ラシードさん、四艘。宿の支配人さん、一艘。路地のアフワ、一艘
# speaker: heroine
# voice: eg_cairo_main_khan_el_khalili_battle_025
ルクソールの船長さん、二艘。船頭のアッバースさん、一艘。……値切りの娘さん、一艘
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_khan_el_khalili_battle_026
十。……十二艘じゃなくて、十艘です
# speaker: eg_adly
# reaction: enemy,sweat
……十？
# speaker: narrator
# photo: eg_album_c293 # photo_caption: 三度目は、途中でやめた
アドリーは帳面を自分の方へ引き寄せ、太い指で数え直した。二度、数えた。三度目は、途中でやめた。
# speaker: narrator
# photo: eg_album_c294 # photo_caption: 売約済みの札
その目が、ほんの一瞬、露店の裏の棚へ行った。古い新聞でくるんだ細長い包みが一つ。紐に、札が下がっている。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_khan_el_khalili_battle_027
……売約済み
# speaker: eg_adly
売れたんだよ。売約済みだ。売れた舟は、売れた舟だ
# speaker: heroine
# voice: eg_cairo_main_khan_el_khalili_battle_028
誰に、ですか
# speaker: narrator
# photo: eg_album_c295 # photo_caption: 代金は、ほっぺたに一回
アドリーは、しばらく黙っていた。それから、問題集の表紙を、指でとんとんと叩いた。
# speaker: eg_adly
……娘だ。来週、十になる。あの子は、店先のあの白い帆の舟ばかり見てた
# speaker: eg_adly
代金は、誕生日の朝に払ってもらう。ほっぺたに一回だ。……うちは、全部売れる店だ。売れ残りじゃない。売約済みだ
# speaker: heroine
# reaction: heroine,happy,heart
# voice: eg_cairo_main_khan_el_khalili_battle_029
……それは、いちばん高い値段ですね
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    十と、娘さんので、十一。……十二艘目のことは、ぼくが言うよ
- else:
    # speaker: eg_hazem
    じゃあ、残りの一艘は？　十と、娘さんので、十一。十二艘目は
}
# speaker: eg_adly
おまえが持ってきたのは、十一艘だ
# speaker: narrator
アドリーは、ハーゼムを見もしないで言った。
# speaker: eg_adly
「一艘は、あとで持ってくる」と言ってな。数えたよ。おれは、仕入れは数える
# speaker: eg_adly
……あの工房の舟は十二艘で一式だから、十二艘と言っただけだ
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    ……うん。その一艘は、ぼくの鞄の中だ。はじめから
- else:
    # speaker: eg_hazem
    ……数え間違いだよ、アドリー
}
# speaker: narrator
# photo: eg_album_c296 # photo_caption: あの晩と同じ肩の角度
ハーゼムは、ランタンの屋台の方を見ていた。あの晩と同じ肩の角度だった。{heroine_name}が、その横顔を、少し長く見ていた。
# speaker: eg_adly
で、なんでそんなに、あの舟の行き先を知りたい
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    # reaction: heroine,surprised_big,sweat
    ばあちゃんの舟だからだよ！　金の舟だろうと、なかろうと！
- else:
    # speaker: eg_hazem
    # reaction: heroine,surprised_big,sweat
    ばあちゃんの金が、舟の腹に入ってるかもしれないんだよ！
}
# speaker: narrator
声が、大きすぎた。
# speaker: narrator
路地じゅうの槌の音が、一度に止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_main_khan_el_khalili_battle_030
ハーゼムさん……！
# speaker: narrator
# photo: eg_album_c297 # photo_caption: 口をふさいだ両手
{heroine_name}が彼の口を両手でふさいだときには、もう遅かった。向かいの屋台で、ランタンを磨いていた売り子が、ゆっくり振り返った。
# speaker: eg_cairo_fanous_seller
……金の舟、だってさ
# speaker: narrator
その声が、隣の店へ、そのまた隣の店へ、路地の奥へ転がっていった。
# speaker: eg_adly
# reaction: enemy,sigh
……おまえは昔から、売り声だけは一流だな、ハーゼム
# speaker: eg_adly
宿題は、まだ二問ある。取引は取引だ。最後まで頼む。……問二。千年前、この路地を、ふつうの人は歩けたか

::: quiz eg_cairo_khan_closed_city
difficulty: medium
question: 「問二」とアドリーが読み上げます。「千年前、ファーティマ朝の時代。ふつうの人々は、この市場の通りを歩くことができたでしょうか？」。ファーティマ朝の時代、ふつうの人々はここを歩けたのでしょうか？
answer: はい。すでに町でいちばんにぎやかな市場だった。
answer: はい。門で少しの料金を払いさえすれば。
answer: いいえ。ふつうの人には閉じた、宮殿の町だった。
correct: 3
hint: ファーティマ朝のカイロは、誰が住むために造られた町だったか。
right: ファーティマ朝のカイロ（969年に都として造られた）は、庶民には閉じた「宮殿の町」でした。町が皆に開かれたのは、サラディンがファーティマ朝を終わらせた後のこと。宮殿の跡に店と隊商宿が建ち、商いの中心になりました。
wrong: ファーティマ朝のころのカイロは、庶民には閉じた「宮殿の町」で、ふつうの人は歩けませんでした。皆に開かれ、市場の町になったのは、サラディンの後です。
:::

# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: eg_adly
    歩けなかった。宮殿の町だ。……じゃあ、千年前なら、おれの店もなかったわけだ
- else:
    # speaker: eg_adly
    歩けなかったんだとさ。宮殿の町だ。町が皆に開かれたのは、サラディンの後。……千年前なら、おれの店もなかったわけだ
}
# speaker: eg_adly
今は誰でも入れて、誰でも値切って、誰でも噂する。……金の舟、だとよ
# speaker: narrator
# photo: eg_album_c298 # photo_caption: 問題集の陰の顔
路地の奥から、まだ「金の舟」という言葉が、ときどき聞こえてくる。ハーゼムは、問題集の陰に顔を隠していた。
# speaker: eg_adly
問三。あの角の古いカフェだ。1797年から開いてる。あの椅子に、どんな客が座ってきたか

::: quiz eg_cairo_khan_fishawy_guests
difficulty: easy
question: 「問三」とアドリーが、路地の角の古いカフェを指さします。「あの店は1797年から開いている。あの椅子に、どんな客が座ってきたでしょう？」。長年のあいだ、あの店の席に座ってきたのは誰でしょう？
answer: 王とその客だけ。1990年に誰でも入れるようになるまで。
answer: 作家や知識人。たとえばノーベル賞を受けたナギーブ・マフフーズ。
answer: 主に船乗り。かつてナイルの岸にあったから。
correct: 2
hint: 町なかの、夜通し開いている店。そこに長く座り込んで、何かを書いたり話したりしそうなのは、どんな仕事の人だろう。
right: エル・フィシャウィ・カフェは1797年に開き、少なくとも七代、同じ一家が営んできました。20世紀には作家や学者が集まり、ノーベル文学賞のナギーブ・マフフーズや、ノーベル化学賞のアフメド・ズウェイルも客でした。いまも24時間、毎日開いているそうです。
wrong: このカフェに集まったのは、王族や船乗りではなく、作家や学者たちでした。ノーベル文学賞のナギーブ・マフフーズや、ノーベル化学賞のアフメド・ズウェイルも客だったと伝えられます。
:::

# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: eg_adly
    作家に、学者。ノーベル賞の作家も、あそこで考えた。……おれは、あの前を毎朝通って、一度も座ったことがない
- else:
    # speaker: eg_adly
    作家に、学者だとさ。ノーベル賞の作家も、あそこで考えた。……おれは、あの前を毎朝通って、一度も座ったことがない
}
{
- quiz_score == 3:
    # speaker: eg_adly
    三問とも。……娘に満点を取らせちまう。おれが解いたと思われたら、どうする
- quiz_score == 2:
    # speaker: eg_adly
    二問。娘には、ちょうどいい。満点だと、おれが解いてないのがばれる
- else:
    # speaker: eg_adly
    一問か。……まあ、埋まってりゃいい。宿題ってのは、埋まってることが大事なんだ
}
# speaker: narrator
アドリーは問題集を閉じ、裏の棚から、あの細長い包みを下ろした。新聞の端を、少しだけめくる。
# speaker: narrator
# photo: eg_album_c299 # photo_caption: 新聞の端からのぞく白い帆
白い帆がのぞいた。舳先に、目。帆の綱は、帆に描いてあるだけだった。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_khan_el_khalili_battle_031
……これも、同じ工房の舟だ。目が、同じ
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    ……それも、ばあちゃんの舟だ
- else:
    # speaker: eg_hazem
    腹を開けて確かめれば、すぐ分かる。継ぎ目をほどいて、また閉じれば——
}
# speaker: eg_adly
娘の舟だ
# speaker: narrator
アドリーの声は、低かった。ハーゼムは口を閉じた。{heroine_name}が、こちらを見た。
* [「振って、音を聞くだけなら」 # option: just_shake]
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_khan_el_khalili_battle_032
    ……音を聞くのも、やめとこう
    # speaker: heroine
    # voice: eg_cairo_main_khan_el_khalili_battle_033
    誕生日の朝に、娘さんが、最初に振るんだと思う。それ、取っちゃだめだよ
    -> decided
* [「娘さんの舟だね」 # option: daughters_boat]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_main_khan_el_khalili_battle_034
    うん。……先に言ってくれて、ありがと。わたしも、そう言おうと思ってた
    -> decided
* [黙って、彼女の答えを待つ # option: her_call]
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_khan_el_khalili_battle_035
    ……わたしが決めていいなら
    -> decided
= decided
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_khan_el_khalili_battle_036
アドリーさん。それ、そのまま包んでおいてください。誕生日の朝まで
# speaker: heroine
# voice: eg_cairo_main_khan_el_khalili_battle_037
中に何が入ってても、入ってなくても、それは娘さんへの贈り物だから
# speaker: narrator
# photo: eg_album_c300 # photo_caption: 前よりきつく結んだ紐
アドリーは、しばらく{heroine_name}の顔を見ていた。それから、包みを新聞で巻き直し、紐を、前よりきつく結んだ。
# speaker: eg_adly
……あの晩、あんたに負けたのが、少し分かった
# speaker: eg_adly
帳面の頁は、写していけ。行き先が分かれば、あんたらの足で回れる
# speaker: eg_adly
おれの店は、全部売れる店だ。……売り先まで、売り物にはしないがな
# speaker: narrator
# photo: eg_album_c301 # photo_caption: 手帳に写す売り先
{heroine_name}が手帳に売り先を写しているあいだ、ハーゼムは、帳面ではなく、裏の棚の細長い包みのほうを見ていた。
# speaker: narrator
路地の奥から、また聞こえた。金の舟。金の舟。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_main_khan_el_khalili_battle_038
……「金の舟」って、わたしの舟のことだよね。たぶん
-> observe ->
-> END

=== eg_cairo_main_khan_el_khalili_battle_claim ===
# background: eg_bg_cairo_khan_el_khalili
# speaker: eg_adly
あの工房の舟は、十二艘。全部、売った。あの晩のあんたので、最後の一艘だ
# speaker: eg_adly
うちの棚は、毎晩空っぽになる。売れ残りは、一艘もない。帳面を見たって、同じことさ
->->

=== eg_cairo_main_khan_el_khalili_battle_press ===
# background: eg_bg_cairo_khan_el_khalili
# speaker: eg_adly
店先を見な。舟を置いてた所に、もうピラミッドが並んでる。売れたから、並べ替えたんだ
# speaker: eg_adly
売れ残りを店先から下げる店は、二流だ。うちは、売れ残りを出さない店だ
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_khan_el_khalili_battle_press_001
店先には、ない。……でも、店先にないことと、全部売れたことは、同じなのかな
->->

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
# photo: eg_album_c302 # photo_caption: 鈴なりのランタン
路地の角の屋台に、ランタンが鈴なりに吊るしてあった。金属の枠に、赤や青の色ガラス。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_khan_fanous_001
全部灯ったら、すごそう……
{ cond("started eg_cairo_main_khan_el_khalili_battle"):
    # speaker: eg_cairo_fanous_seller
    おっ、金の舟の人だ
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_khan_fanous_007
    違います……。金なんて、入ってません
    # speaker: eg_cairo_fanous_seller
    うちのランタンには、何も入ってないよ。電池だけ。安心して買っていきな
}
# speaker: eg_cairo_fanous_seller
# term: eg_term_fanous
# local_word: eg_cairo_word_fanous
ファヌース。ランタンのことだよ。ラマダンの月には、この市場じゅうに灯るんだ
# speaker: heroine
# voice: eg_cairo_khan_fanous_002
今は、ラマダンじゃないですよね
# speaker: eg_cairo_fanous_seller
うちは一年中売ってる。きれいな物が好きな人は、一年中いるからね
# speaker: eg_cairo_fanous_seller
昔、カリフがラマダンの夜にカイロへ着いたとき、町の人がランタンを持って迎えた——と言われてる
# speaker: eg_cairo_fanous_seller
ファヌースって言葉は、ギリシアの「ランタン」から来たそうだ。遠くから来た言葉だよ。あんたたちみたいに
-> eg_cairo_khan_fanous_glow ->
* [この小さいのを。 # option: small]
    # money: -250
    # item: eg_cairo_fanous
    # speaker: narrator
    # se: switch_clunk
    売り子は小さなランタンの底のスイッチを入れて、屋台の陰にかざした。
    # speaker: narrator
    # photo: eg_album_c305 # photo_caption: 頬の上の模様
    色ガラスの模様が、屋台の板壁と、彼女の頬にまで広がった。
    # speaker: eg_cairo_fanous_seller
    電池だから、火は使わない。どこで灯しても大丈夫だ
* [色のきれいなのを。 # option: colorful]
    # money: -250
    # item: eg_cairo_fanous
    # speaker: narrator
    {heroine_name}が指さしたのは、屋台のいちばん上の、大きな色ガラスのランタンだった。
    # speaker: eg_cairo_fanous_seller
    あの大きいのは、ろうそくを入れるやつだ。旅なら、こっち
    # speaker: narrator
    # se: switch_clunk
    売り子は同じ模様の小さなランタンを出し、底のスイッチを入れた。
    # speaker: narrator
    # photo: eg_album_c305 # photo_caption: 頬の上の模様
    赤と青の模様が、屋台の板壁と、彼女の頬にまで広がった。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_khan_fanous_003
    同じ色だ。……小さいのに、ちゃんと全部ある
* [見ているだけです。 # option: just_looking]
    # speaker: eg_cairo_fanous_seller
    見るだけでも、灯してあげるよ
    # speaker: narrator
    # se: switch_clunk
    # photo: eg_album_c306 # photo_caption: 壁が、模様になった
    売り子は手近な一つのスイッチを入れた。色ガラスの模様が、路地の壁に揺れた。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_khan_fanous_004
    壁が、模様になった……。ありがとうございます
    -> END
-
# speaker: narrator
# item_show: eg_cairo_fanous
売り子は、ランタンを薄い紙で包んで渡してくれた。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_khan_fanous_005
夜、部屋で灯したら、壁が全部、模様になりそう
-> END

// ───── ランタンの屋台の、壁の模様探し（2026-11-30）。ミニゲーム「ランタンの模様」（# minigame: fanous_glow）。
// 売り子が灯した色ガラスの窓の模様が、路地の板壁に映る。彼女が自分から「あの星の模様、どれから出てるの？」と聞き、
// 壁の模様を映しているランタンを、彼女より先に探す（1つ目は八つ角の星、2つ目は向きのある三日月。売り子がランタンを順に揺らし、壁の模様は同じランタンと一緒に揺れる）。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、売り子の「その模様が好きなら」へ合流し、英語の3択へ戻る。おまかせは found。
=== eg_cairo_khan_fanous_glow ===
# speaker: eg_cairo_fanous_seller
言葉より、灯したほうが早い。見ていきな
# speaker: narrator
# se: switch_clunk
# photo: eg_album_c303 # photo_caption: 板壁に浮かぶ白い模様
売り子は、手近なランタンのスイッチを次々に入れた。路地の板壁に、白い模様がいくつも浮かぶ。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_khan_fanous_glow_001
あ、星……。ねえ、あの星の模様、どれから出てるの？
# speaker: eg_cairo_fanous_seller
当ててみな。わたしは、揺らしてやるだけだ
# speaker: narrator
# minigame: fanous_glow auto found art.alley eg_img_cairo_khan_el_khalili
売り子が、吊るしたランタンを一つずつ、指の先で揺らしはじめた。壁の模様も、いっしょに揺れる。
* [模様探し：二つとも、こちらが先に見つけた # option: found]
    # speaker: narrator
    星も、三日月も、壁の模様と同じ窓だった。ランタンが揺れるたび、壁の白い形が同じ向きに動く。
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_khan_fanous_glow_002
    角の数も、向きも、見てたんだ。……わたし、星の角を指で数えてたのに
* [模様探し：迷いながら二つとも見つけた # option: found_slow]
    # speaker: narrator
    似た窓が、いくつもあった。手を伸ばしては引っこめ、揺れる壁の模様と見比べて、ようやく二つとも当てた。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_khan_fanous_glow_003
    六つと八つ、間違えるよね。三日月も、向きが逆なだけで別の模様だし。……わたしも、最初は六つだと思った
* [模様探し：彼女が先に見つけた # option: pointed]
    # speaker: narrator
    彼女が先に、一つのランタンを指さした。揺れる壁の模様と、同じ動きだった。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_khan_fanous_glow_004
    ほら、揺れるのを見てれば分かるよ。……当てずっぽうじゃないよ、見てただけ
-
# speaker: eg_cairo_fanous_seller
その模様が好きなら、同じのが手に入るよ。壁にも、ちゃんと映る
->->

// ───── 本筋の後の寄り道（路地のアフワのカリーム）。題「先に着いていた話」（2026-12-07 に作り直した：DESIGN 6章「ハーン・ハリーリ」）。
// 「アフワ」はコーヒーとカフェの両方（文化 W18・S45）。ウンム・クルスームの毎月第一木曜の演奏会（S32）。曲名は出さない。
// シーシャは隣の卓の客だけ（彼女もカリームも吸わない）。出典は scenes/catalog.json。
// 意図：①二人より先に「金の舟」の噂がアフワに着いている（本筋でハーゼムが口走った）。彼女が訂正すると、訂正したことまで噂になる
//       ②アフワの天井に、帆を下ろした舟（下り3）。主人が先月アドリーの店で買った。振っても音はしない
//       ③サラーハの甥ムーサが、彼女の舟を見つける。逃げると決めるのは彼女。カリームが裏の階段を教え、屋根の上の追いかけっこ（ミニゲーム rooftop_chase）。
// ムーサは乱暴をしない（舟を「見せてほしい」だけ）。サラーハの一家は、追うが、奪わない（DESIGN 3章）。
// カリームの欲しいもの：ラジオの曲の歌い出しを、客より早く当てること。客の話を短くまとめて返す癖も、そのまま。
// 本筋の後（# priority: +1）。本筋がまだなら噂の行を出さない（cond。本筋は手紙の一度目の読みの後なので、この場面も同じ条件にした）。
// 結果の選択肢に関係値は付けない（docs/13 4.4）。おまかせは clean_escape。
// フィナーレの後（エピローグの前の街歩き）は出さない（# until: done eg_cairo_finale_battle。サラーハは台地で舟の中を見ているので、
// ムーサが「金の舟」を追ってくる理由がない。彼女も舟を開けた後。2026-12-07 の点検 G1-01）。
=== eg_cairo_khan_ahwa ===
# scene
# title: 先に着いていた話
# at: scene eg_cairo_main_khan_el_khalili_battle
# priority: +1
# when: flag eg_letter_read_1
# until: done eg_cairo_finale_battle
# person: eg_karim
# background: eg_bg_cairo_khan_el_khalili
{ cond("done eg_cairo_main_khan_el_khalili_battle"):
    # speaker: narrator
    ハーゼムは、アドリーの店を出たところで「用事を思い出した」と言って、人ごみに消えた。
}
# speaker: narrator
# term: eg_term_ahwa
有名なカフェの前は、席が空くのを待つ人でいっぱいだった。一本入った路地に、小さなアフワがある。
# speaker: narrator
椅子が四つ、ラジオが一つ。隣の卓では、年配の客が二人、水たばこの煙をゆっくり吐いていた。
# speaker: eg_karim
# unnamed
# local_word: eg_cairo_word_ahwa
アフワへ、ようこそ
# speaker: heroine
# voice: eg_cairo_khan_ahwa_001
アフワ？　コーヒーのこと？
# speaker: eg_karim
# unnamed
コーヒーのことです。それから、こういう店のことも。同じ言葉です
# speaker: eg_karim
# cutin: name
# local_word: eg_cairo_word_karkade
カリームです。お茶も、カルカデもあります。ご注文は
* [シャイ（お茶）をください。 # option: shai]
    # money: -150
    # speaker: narrator
    # local_word: eg_cairo_word_shai
    # photo: eg_album_c308 # photo_caption: 卓に来た二つの飲み物
    細いグラスのお茶が二つ来た。グラスの向こうの路地が、少し赤く見える。
* [アフワ（コーヒー）をください。 # option: ahwa]
    # money: -150
    # speaker: narrator
    小さなカップのコーヒーが二つ来た。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_khan_ahwa_002
    お店の名前を注文したみたいで、ちょっと楽しい
* [カルカデをください。 # option: karkade]
    # money: -150
    # speaker: narrator
    赤いカルカデが二つ来た。
    { cond("seen eg_cairo_citadel_karkade"):
        # speaker: heroine
        # emotion: shy
        # voice: eg_cairo_khan_ahwa_003
        お城の坂の下で飲んだのと、同じ色。……乾杯は、しないけど
    }
* [お水だけ、お願いします。 # option: water]
    # speaker: eg_karim
    水は、ただです。ラジオも、ただです
    # speaker: narrator
    カリームは、水のグラスを二つ置いた。
-
# speaker: narrator
# photo: eg_album_c309 # photo_caption: 長い前奏に目を閉じる客
ラジオから、長い前奏が流れはじめた。隣の卓の客が、目を閉じた。
# speaker: eg_karim
ウンム・クルスームです。この前奏で、ぼくのほうが一秒早く当てました。……毎月第一木曜の夜に、何時間も歌った人です
{ cond("done eg_cairo_main_khan_el_khalili_battle"):
    -> eg_cairo_khan_ahwa_rumor ->
}
# speaker: narrator
{heroine_name}が、ふと天井を見上げて、グラスを持つ手を止めた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_khan_ahwa_012
……あ
# speaker: narrator
# photo: eg_album_c311 # photo_caption: 梁から下がる、下りの舟
梁から、細い紐で、木の舟が一艘下がっていた。手のひらほどの大きさ。帆は、下ろしてたたんである。舳先に、目。
# speaker: heroine
# voice: eg_cairo_khan_ahwa_013
下りの舟だ。……帆を下ろした、北へ帰る舟
# speaker: eg_karim
主人が、先月、市場の露店で買いました。帆を下ろした舟は、店の天井には縁起がいいそうです。お客さんが、帰り道を忘れない
# speaker: heroine
# emotion: serious
# voice: eg_cairo_khan_ahwa_014
カリームさん。あの舟、振ったら、音、しますか
# speaker: eg_karim
しません。毎朝、ほこりを払うときに揺れますが、一度も
# speaker: eg_karim
つまり、空っぽの舟が、毎朝、揺れている、と
# speaker: narrator
# photo: eg_album_c312 # photo_caption: 本物の縄の結び目をなぞる
帆の綱は、帆に描いてあるだけだった。{heroine_name}は、膝の上の自分の舟の、本物の縄の結び目を、指でなぞった。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_khan_ahwa_015
十二艘のうちの、一艘。……会えたね
# speaker: narrator
路地の入口に、若い男が立っていた。
# speaker: narrator
# photo: eg_album_c313 # photo_caption: 膝の上で止まった目
息が少し上がっている。目が、アフワの中を一つずつ確かめて、{heroine_name}の膝の上で止まった。
# speaker: eg_musa
# unnamed
……あった。金の舟
# speaker: eg_karim
あれは、ムーサです。サラーハさんの甥の。帳面の人の
{ cond("seen eg_cairo_depart_first"):
    # speaker: narrator
    南行きの寝台の通路で、頭を下げて帰っていった顔だった。
    # speaker: eg_musa
    あっ……寝台の
}
# speaker: eg_musa
# cutin: name
あの、すみません！　その舟、ちょっとだけ、見せてもらえませんか！　叔父に、見てこいって言われて——
# speaker: narrator
# photo: eg_album_c314 # photo_caption: 舟を胸に抱えて、立ち上がる
ムーサが一歩、店の中へ入った。{heroine_name}が、舟を胸に抱えて立ち上がった。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_khan_ahwa_016
……逃げよう
{ cond("seen eg_cairo_depart_first"):
    # speaker: heroine
    # voice: eg_cairo_khan_ahwa_023
    ムーサさんは、悪い人じゃない。でも、この舟は、まだ誰にも渡したくない
- else:
    # speaker: heroine
    # voice: eg_cairo_khan_ahwa_017
    悪い人じゃないと思う。でも、この舟は、まだ誰にも渡したくない
}
# speaker: eg_karim
裏の階段から、屋根に出られます。この路地の屋根は、端まで、つながってます
# speaker: eg_karim
つまり、逃げられます。お代は、次に来たときで。……つまり、また来る、と
# speaker: narrator
# se: footsteps_run
# minigame: rooftop_chase auto clean_escape
裏の階段を駆け上がると、屋根の上には、干した敷布と、古いアンテナと、ミナレットの先が並んでいた。
* [屋根の追いかけっこ：跳ぶ時を一度も外さずに、ムーサを引き離した # option: clean_escape]
    # speaker: narrator
    屋根から屋根へ。すき間を跳ぶたびに、後ろの足音が遠くなった。三つ目の屋根で、振り返っても、もう誰もいなかった。
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_khan_ahwa_018
    ……跳べた。わたし、屋根と屋根の間、跳べた
* [屋根の追いかけっこ：一度つまずいて、ぎりぎりで逃げきった # option: close_call]
    # speaker: narrator
    敷布の紐に足を取られた。すぐ後ろで、ムーサの手が空を切った。二人で転がるように次の屋根へ跳び、階段を駆け下りた。
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_cairo_khan_ahwa_019
    今の、近かった……！　敷布、ごめんなさい……
* [屋根の追いかけっこ：彼女が近道の階段を見つけた # option: her_shortcut]
    # speaker: narrator
    彼女が、給水塔の陰の細い階段を指さした。下りた先は、別の路地だった。上の屋根を、ムーサの足音が、まっすぐ通り過ぎていった。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_khan_ahwa_020
    上ばっかり見てると、下の階段は見えないんだよ。……さっき屋根に出た時、見つけといたの
-
# speaker: narrator
下りた路地は、ガウリー門の近くだった。ランタンの屋台の売り子が、二人を見て、黙って口笛を吹いた。
# speaker: narrator
{heroine_name}は壁にもたれて、しばらく息を整えていた。それから、急に笑いだした。
# speaker: heroine
# reaction: heroine,happy,music
# voice: eg_cairo_khan_ahwa_021
屋根の上、走っちゃった。……旅に来て、屋根の上
# speaker: heroine
# emotion: smile
# voice: eg_cairo_khan_ahwa_022
ムーサさん、見せてって言っただけなのにね。……あとで、ちゃんと見せてあげてもいいかな。追いかけないって、約束してくれたら
# speaker: narrator
# photo: eg_album_c317 # photo_caption: ほどけていない結び目
彼女は舟を両手で持ち上げて、帆の結び目を確かめた。ほどけていなかった。
-> END

// ───── アフワに先に着いていた噂（手伝いの knot。本筋を終えていれば、注文の後に来る）。
// 隣の卓の客は、市場の古なじみ（架空）。噂は一段だけ大げさにする。彼女の訂正が、噂をかえって確かにする。
=== eg_cairo_khan_ahwa_rumor ===
# speaker: eg_cairo_ahwa_regular
あんたか。金の舟を持って歩いてる娘は
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: eg_cairo_khan_ahwa_rumor_001
えっ……どうして知ってるんですか
# speaker: eg_karim
ここは、市場のいちばん奥です。話は、お客さんより先に着きます
# speaker: eg_cairo_ahwa_regular
腹に、金の延べ棒が三本だそうだな
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_khan_ahwa_rumor_002
入ってません！　振っても、音もしないし……たぶん、入ってないです
# speaker: eg_karim
つまり、金の舟を持っていて、振っても音がしない、と
# speaker: narrator
# photo: eg_album_c310 # photo_caption: 訂正したら、もっと本当っぽく
カリームが隣の卓に言い直すと、隣の客は、もう一人の客に言い直した。「音がしないほど、ぎっしり詰まってるそうだ」。
# speaker: heroine
# emotion: shy
# voice: eg_cairo_khan_ahwa_rumor_003
訂正したら、もっと本当っぽくなっちゃった……
# speaker: eg_karim
はい。次のお客さんには、正しいほうを伝えます
# speaker: heroine
# voice: eg_cairo_khan_ahwa_rumor_004
伝えなくていいです……
->->
