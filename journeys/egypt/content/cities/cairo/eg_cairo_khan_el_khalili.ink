INCLUDE modules.ink
-> DONE

// ハーン・ハリーリの場所のファイル（2026-12-07 に作り直した：remake_20261207/DESIGN.md 6章「ハーン・ハリーリ」・8章、SCENE_PLAN.md 6章・7章）。
// 観光案内 → 推理クイズB（露店の主アドリー）→ 観察 → 観察の後のランタンの屋台（eg_cairo_khan_fanous）→ 本筋の後の路地のアフワ（カリーム。天井の下り3と、屋根の追いかけっこ）。
// 案内と観察は、推理クイズの場面の中（頭の札の後の -> 案内の knot -> と、終わりの -> observe ->）。
// 本筋は手紙の一度目の読みの後（場面の頭の # when: flag eg_letter_read_1）。前の晩の値切りは、到着の差しこみ（eg_cairo_hotel.ink の eg_cairo_arrival_stall）。
// 2026-12-14：観光案内と本筋を一から書き直した（ハーゼムへの疑いを彼女の探偵ごっこに。カリフの骨の話はアズハル公園に任せた）。ランタンの屋台とアフワは変えていない。
// 実在のエル・フィシャウィ・カフェの店員・家族は作らない。カリームは一本入った路地の、別の小さなアフワの給仕（架空）。アドリーと娘も架空。

::: observation cairo_khan_el_khalili
name: ハーン・ハリーリ
description: 屋根のかかった路地に、店がずらりと続く古い市場。着いた晩に舟を値切って買った露店で、ほかの舟がどこへ売れたのかを聞く。
image_asset: eg_img_cairo_khan_el_khalili
clues: eg_clue_cairo_adly_ledger eg_clue_cairo_adly_price_tag eg_clue_cairo_adly_shelf eg_obs_cairo_khan_el_khalili_shops eg_obs_cairo_khan_el_khalili_roof eg_obs_cairo_khan_el_khalili_alley
:::

// ───── 推理クイズBのケース資料（3枚）。正しい資料は帳面（売り先の行は十。十二艘とも売った、とは言えない）。
// 値札「売約済み」は、売れたと読める（主張を崩さない）。崩れた後で、娘の贈り物の札だと分かる。棚は、主張を支える側の資料。
::: clue eg_clue_cairo_adly_ledger
observation: cairo_khan_el_khalili
kind: document
title: 露店の帳面
description: アドリーの帳面の、「ナビーラの工房の舟」のページ。舟を売った相手が、一行ずつ書いてある。ラシード（四艘）。ダウンタウンの宿の支配人（一艘）。路地のアフワ（一艘）。ルクソールの船長（下りの舟を二艘。「北へ帰る舟は縁起がいい」とのこと）。船頭アッバース（一艘。見習いの子にあげる分）。値切りの娘さん（一艘）。
:::

::: clue eg_clue_cairo_adly_price_tag
observation: cairo_khan_el_khalili
kind: document
title: 裏の棚の札
description: 露店の裏の棚に、古い新聞でくるんだ細長い包みが一つ置いてある。包みの紐に、アドリーの字で「売約済み」と書いた札が下がっている。
:::

::: clue eg_clue_cairo_adly_shelf
observation: cairo_khan_el_khalili
kind: document
title: 店先の棚
description: 着いた晩に舟が置いてあった店先の真ん中には、今は樹脂のピラミッドが三つ並んでいる。舟は一艘も見えない。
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

// 観光案内。2026-12-14 に本筋と一緒に書き直した。
// 市場の下の墓（クイズ1）・宮殿の町（クイズ2）・カフェの客（クイズ3）は言わない。
// 年配の旅行者の「聞いて、歩き去る」値切りを、彼女はここで見る（着いた晩に自分も値切ったので、比べて笑う）。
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

// ───── 推理クイズB・矛盾追及（資料と正解は、データファイルの scenes/catalog.json の、この場面の reasoning。資料を選ぶ所は -> reasoning ->）。
// 2026-12-14：一から書き直した（REDESIGN_20261213.md 2-5「ハーゼムへの疑い」・2-4 のカリフの骨）。声と写真は付けていない。
// 設計 8章「露店の主アドリー：娘の宿題（観光の問題集）を手伝ってくれたら、帳面を見せる」。3問は娘の問題集の問い。
// - ハーゼムへの疑いは、彼女の探偵ごっこにした。ハーゼムが目をそらすたびに、彼女が手帳に一つずつ書く（「目をそらした所」）。
//   終わりに読み上げると、三つとも舟。暗い疑いでなく、明日も追いかける好奇心で閉じる。
// - カリフの骨とごみの丘は、アズハル公園の場面に任せて、ここでは言わない（2-4 の「1回にする案」）。
// 第1問（市場の下の墓）→ 礼に帳面を開く → 主張「十二艘、全部売った」と資料 → 崩れる（売り先の行は十）
// → 一艘は娘の誕生日の贈り物（上り5。札の「売約済み」は、代金が娘のほっぺたに一回）、もう一艘は、ハーゼムが持ってこなかった（北行きの寝台の推理クイズBの種）
// → ハーゼムが「舟の腹に金が」と口走り、路地じゅうに聞こえる（「金の舟」の噂。ランタンの屋台とアフワと、サラーハの甥の追いかけっこの種）
// → 第2問（宮殿の町）→ 第3問（カフェの客）→ 娘の舟は開けない（決めるのは彼女）。
// 主人公の3択はどれも正解にしない（選択肢の ID は前のまま）。どれでも、包みを開けないと決めるのは彼女。
// 帳面の行き先（ラシード・支配人・アフワ・ルクソールの船長・船頭アッバース・彼女）は、ほかの場面で見つかる舟の場所と同じ（DESIGN 5章の表）。
// 頭の # on_done: clue で、帳面を手がかり帳に残す（北行きの寝台の推理クイズBで、売り先の数を読む）。
// 北行きの推理クイズBでハーゼムが白状した後に遊ぶ道は、ハーゼムの台詞と探偵ごっこを cond("done eg_luxor_special_b_train") で分ける
// （腹を確かめたがらない・上り6は鞄の中と認める。噂の「金の舟」は残す。2026-12-07 の点検 G1-01）。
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
着いた晩に舟を買った露店は、改めて見ると、ずいぶん小さかった。
# speaker: narrator
店先の真ん中の、あの舟が置いてあった場所には、今は樹脂のピラミッドが三つ並んでいる。
# speaker: narrator
露店の前では、ハーゼムが先に来て待っていた。
# speaker: narrator
今日の名刺には、「カイロ一の」の上に、さらに「たぶん」と書き足してある。
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    アドリーは、売った客の名前を全部帳面につけてるんだ
    # speaker: eg_hazem
    ……ばあちゃんの舟がどこへ行ったのか、一度ちゃんと書き写しておきたくて
    # speaker: heroine
    # emotion: smile
    うん。今度は、舟の腹を確かめるためじゃないんだね
    # speaker: eg_hazem
    見るだけだよ。……ほんとに、帳面を見るだけ
- else:
    # speaker: eg_hazem
    アドリーは、売った客の名前を全部帳面につけてるんだ。十二艘の行き先が分かれば、舟の腹を確かめられる
    # speaker: heroine
    # emotion: serious
    確かめるって……もう、買った人の舟だよ
    # speaker: eg_hazem
    ちょっと見るだけだよ。見るだけ
    # speaker: narrator
    ハーゼムは、{heroine_name}の胸のバッグに入った舟をちらりと見て、すぐ隣の店のランタンへ目をそらした。
    # speaker: narrator
    {heroine_name}は、胸のバッグから手帳を出して、何か一行書きこんだ。
    # speaker: heroine
    # emotion: teasing
    ……気にしないで。ただのメモだから
}
# speaker: narrator
奥の椅子で、アドリーが顔を上げた。膝の上に、表紙のよれた薄い本を広げている。
# speaker: eg_adly
# term: eg_term_haggling
おう、あの晩の値切り上手か。あの舟、まさか、もう割っちゃいないだろうな
# speaker: heroine
# emotion: smile
割ってません。……あの、あの工房の舟をほかに誰が買ったのか、教えてもらえませんか
# speaker: eg_adly
客の名前は、売り物じゃない
# speaker: narrator
アドリーは膝の本を閉じかけて、手を止めた。それから、その本の表紙をこちらへ向けた。
# speaker: narrator
表紙には、子どもの字で「わたしたちの町カイロ」と書いてある。
# speaker: eg_adly
# introduce: eg_adly
……と言いたいところだが、取引しよう。おれはアドリー。全部売れる店の主だ
# speaker: eg_adly
娘の宿題だ。問題が三つある。今夜までに答えを埋めておかないと、娘がおれを見る目が変わっちまう
# speaker: heroine
# emotion: teasing
今は、どんな目なんですか
# speaker: eg_adly
「お父さんは何でも知ってる」って目だ。……今夜まではな
# speaker: eg_adly
手伝ってくれたら、帳面を見せてやる。……一問目。この市場が建つ前、ここには何があったか、だ

::: quiz eg_cairo_khan_tombs_below
difficulty: medium
question: 露店の主アドリーが、娘の宿題の問題集を読み上げます。「問一。ハーン・ハリーリの市場が建てられる前、ここには何があったでしょう？」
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
アドリーは問題集に、太い字で答えを書きこんだ。それから、椅子の下から油じみた帳面を引っぱり出した。
# speaker: eg_adly
一問目の礼だ。見ていいぞ。……ただし、先に言っとく
-> eg_cairo_main_khan_el_khalili_battle_claim ->
# speaker: heroine
# emotion: serious
……一艘も残ってないんですか？　ほんとに、全部？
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
    ……違う。舟の数を数えられるものが、どこかにあったはず
    -> stop
}
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
{heroine_name}は帳面のページに人さし指を置いて、一行ずつ声に出して数えていった。
# speaker: heroine
# local_word: eg_cairo_word_ahwa
ラシードさん、四艘。宿の支配人さん、一艘。路地のアフワ、一艘
# speaker: heroine
ルクソールの船長さん、二艘。船頭のアッバースさん、一艘。……値切りの娘さん、一艘。これ、わたしね
# speaker: heroine
# emotion: serious
全部で十。……十二艘じゃなくて、十艘です
# speaker: eg_adly
# reaction: enemy,sweat
……十？
# speaker: narrator
アドリーは帳面を自分の方へ引き寄せて、太い指で数え直した。二度数えて、三度目は途中でやめた。
# speaker: narrator
その目が、ほんの一瞬、露店の裏の棚へ向いた。
# speaker: narrator
棚には、古い新聞でくるんだ細長い包みが一つ置いてある。紐に、札が下がっていた。
# speaker: heroine
# emotion: surprised
……「売約済み」って書いてある
# speaker: eg_adly
それは売れたんだよ。売約済みだ。売れた舟は、売れた舟だ
# speaker: heroine
誰に売ったんですか
# speaker: narrator
アドリーはしばらく黙っていた。それから、問題集の表紙を指でとんとんと叩いた。
# speaker: eg_adly
……娘にだ。来週、十歳になる。あの子は、店先に置いてた白い帆の舟ばかり見てたんだ
# speaker: eg_adly
代金は、誕生日の朝に払ってもらう。ほっぺたにキス一回だ。……売れ残りじゃない。売約済みだ
# speaker: heroine
# reaction: heroine,smile,music
……それは、この市場でいちばん高い値段ですね
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    十艘と、娘さんの一艘で、十一艘。……十二艘目のことは、ぼくが言うよ
- else:
    # speaker: eg_hazem
    じゃあ、残りの一艘は？　十艘と娘さんの一艘で、十一艘。十二艘目はどこへ行ったんだ
}
# speaker: eg_adly
そもそも、おまえが持ってきたのは十一艘だ
# speaker: narrator
アドリーは、ハーゼムを見もしないで言った。
# speaker: eg_adly
「一艘は、あとで持ってくる」と言ってな。ちゃんと数えたよ。仕入れた品は、おれは必ず数えるんだ
# speaker: eg_adly
……十二艘で一そろいの舟だから、「十二艘、全部売れた」と言っただけだ
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    ……うん。その一艘は、ぼくの鞄の中にある。はじめから、ずっと
    # speaker: heroine
    # emotion: smile
    # term: eg_term_sleeper
    知ってる。……寝台列車で聞いたもん
- else:
    # speaker: eg_hazem
    ……数え間違いだよ、アドリー
    # speaker: narrator
    ハーゼムは、ランタンの屋台のほうへ目をそらした。
    # speaker: narrator
    {heroine_name}が、手帳にまた一行書きこんだ。今度は、その行をこちらに見せて、ペンの先で軽く叩いた。
    # speaker: heroine
    # emotion: teasing
    これで、二つ目
}
# speaker: eg_adly
で、なんでそんなに、あの舟の行き先を知りたいんだ
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    # reaction: heroine,surprised_big,sweat
    ばあちゃんの舟だからだよ！　金の舟だろうと、そうじゃなかろうと！
- else:
    # speaker: eg_hazem
    # reaction: heroine,surprised_big,sweat
    ばあちゃんの金が、舟の腹に入ってるかもしれないんだよ！
}
# speaker: narrator
その声は、大きすぎた。
# speaker: narrator
路地じゅうの槌の音が、一度に止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
ハーゼムさん……！
# speaker: narrator
{heroine_name}が両手でハーゼムの口をふさいだが、もう遅かった。
# speaker: narrator
向かいの屋台でランタンを磨いていた売り子が、ゆっくり振り返った。
# speaker: eg_cairo_fanous_seller
……金の舟だってさ
# speaker: narrator
その言葉は、隣の店へ、そのまた隣の店へと伝わって、路地の奥まで広がっていった。
# speaker: narrator
槌の音が、一つずつ戻ってくる。さっきより、少しにぎやかになっていた。
# speaker: eg_adly
# reaction: enemy,sigh
……おまえは昔から、声のでかさだけは一流だな、ハーゼム
# speaker: eg_adly
宿題は、まだ二問残ってる。取引は取引だ。……問二。千年前、この路地をふつうの人は歩けたか

::: quiz eg_cairo_khan_closed_city
difficulty: medium
question: 「問二」とアドリーが読み上げます。「千年前のファーティマ朝の時代、ふつうの人々は、この市場の通りを歩くことができたでしょうか？」
answer: はい。そのころから、町でいちばんにぎやかな市場だった。
answer: はい。門で少しお金を払えば、歩けた。
answer: いいえ。ふつうの人は入れない、宮殿の町だった。
correct: 3
hint: ファーティマ朝のカイロは、誰が住むために造られた町だったか。
right: ファーティマ朝のカイロ（969年に都として造られた）は、ふつうの人々は入れない「宮殿の町」でした。町が誰にでも開かれたのは、サラディンがファーティマ朝を終わらせた後のことです。宮殿の跡に店と隊商宿が建ち、町は商いの中心になりました。
wrong: ファーティマ朝のころのカイロは、ふつうの人々は入れない「宮殿の町」で、ここを歩くことはできませんでした。誰にでも開かれて市場の町になったのは、サラディンがファーティマ朝を終わらせた後です。
:::

# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: eg_adly
    歩けなかった。宮殿の町だったんだ。……千年前なら、おれの店もなかったわけだ
- else:
    # speaker: eg_adly
    # term: eg_term_saladin
    歩けなかったんだとさ。宮殿の町で、誰でも入れるようになったのはサラディンの後だ
    # speaker: eg_adly
    ……千年前なら、おれの店もなかったわけだ
}
# speaker: eg_adly
今は誰でも入れて、誰でも値切って、誰でも噂する。……「金の舟」だとよ
# speaker: narrator
路地の奥から、まだ「金の舟」という言葉が、ときどき聞こえてくる。
# speaker: narrator
ハーゼムは、アドリーの膝から問題集を取って、その陰に顔を隠していた。
# speaker: heroine
# emotion: teasing
ハーゼムさん。問題集、逆さまだよ
# speaker: eg_hazem
……読んでるふりをするだけなら、向きは関係ないんだ
# speaker: narrator
アドリーが、問題集を取り返した。
# speaker: eg_adly
問三。あの角の古いカフェは、1797年から開いてる。あの店の椅子に、どんな客が座ってきたか

::: quiz eg_cairo_khan_fishawy_guests
difficulty: easy
question: 「問三」とアドリーが、路地の角の古いカフェを指さします。「あの店は1797年から開いている。あの椅子に、どんな客が座ってきたでしょう？」
answer: 1990年に誰でも入れるようになるまでは、王とその客だけ。
answer: 作家や知識人。たとえば、ノーベル賞を受けたナギーブ・マフフーズ。
answer: おもに船乗り。昔は、店がナイルの岸にあったから。
correct: 2
hint: 町なかで、夜通し開いている店。そこに長く座りこんで、何かを書いたり話したりしそうなのは、どんな仕事の人だろう。
right: エル・フィシャウィ・カフェは1797年に開き、少なくとも七代にわたって、同じ一家が営んできました。20世紀には作家や学者が集まり、ノーベル文学賞のナギーブ・マフフーズや、ノーベル化学賞のアフメド・ズウェイルも客でした。いまも24時間、毎日開いているそうです。
wrong: このカフェに集まったのは、王族や船乗りではなく、作家や学者たちでした。ノーベル文学賞のナギーブ・マフフーズや、ノーベル化学賞のアフメド・ズウェイルも客だったと伝えられます。
:::

# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: eg_adly
    作家に学者だ。ノーベル賞の作家も、あそこで考えごとをしてた。……おれは毎朝あの前を通るのに、一度も座ったことがない
- else:
    # speaker: eg_adly
    作家に学者だとさ。ノーベル賞の作家も、あそこで考えごとをしてた。……おれは毎朝あの前を通るのに、一度も座ったことがない
}
# speaker: heroine
# emotion: smile
娘さんの誕生日に、二人で座ってみたらどうですか
# speaker: eg_adly
……あそこのお茶は、高いんだ
# speaker: eg_adly
……まあ、一年に一回くらいなら、いいか
{
- quiz_score == 3:
    # speaker: eg_adly
    三問とも正解か。……娘が満点を取っちまう。おれが全部解いたと思われたら、次の宿題で困るじゃないか
- quiz_score == 2:
    # speaker: eg_adly
    二問か。娘には、ちょうどいい。満点だと、おれが解いてないのがばれるからな
- else:
    # speaker: eg_adly
    ……まあ、答えが埋まってりゃいい。宿題ってのは、埋まってることが大事なんだ
}
# speaker: narrator
アドリーは問題集を閉じると、裏の棚から、あの細長い包みを下ろした。そして、新聞の端を少しだけめくった。
# speaker: narrator
中から白い帆がのぞいた。舳先には、目が描いてある。帆の綱は、帆に絵で描いてあるだけだった。
# speaker: heroine
# emotion: smile
……これも、同じ工房の舟だ。舳先の目が同じだもん
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    ……それも、ばあちゃんの舟だ。いい舟だよ
- else:
    # speaker: eg_hazem
    舟の腹の継ぎ目を開けて、ちょっと中を見て、また閉じれば——
    # speaker: narrator
    アドリーが、問題集でハーゼムの手の甲をぽんと叩いた。
}
# speaker: eg_adly
娘の舟だ
# speaker: narrator
アドリーの声は低かった。{heroine_name}が、こちらを見た。
* [「振って、中の音を聞くだけなら」 # option: just_shake]
    # speaker: heroine
    # emotion: serious
    ……音を聞くのも、やめとこう
    # speaker: heroine
    誕生日の朝に、娘さんがいちばん最初に振ってみるんだと思う。その楽しみを取っちゃだめだよ
    -> decided
* [「娘さんの舟だね」 # option: daughters_boat]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    うん。……先に言ってくれて、ありがと。わたしも、そう言おうと思ってた
    -> decided
* [黙って、彼女の答えを待つ # option: her_call]
    # speaker: heroine
    # emotion: serious
    ……わたしが決めていいなら
    -> decided
= decided
# speaker: heroine
# emotion: serious
アドリーさん。その舟は、誕生日の朝まで、そのまま包んでおいてください
# speaker: heroine
中に何が入ってても、入ってなくても、それは娘さんへの贈り物だから
# speaker: narrator
アドリーはしばらく{heroine_name}の顔を見ていた。それから、舟を新聞で包み直して、紐を前よりきつく結んだ。
# speaker: eg_adly
……あの晩、どうしてあんたに値切り負けたのか、少し分かった気がする
# speaker: eg_adly
帳面のページは、写していっていい。客の名前は売り物じゃないが、……これは宿題の礼だ
{ cond("done eg_luxor_special_b_train"):
    # speaker: narrator
    {heroine_name}が手帳に売り先を写していく。
    # speaker: narrator
    その横で、ハーゼムが、おばあさんの舟の今の行き先を、一つずつ読み上げた。
    # speaker: eg_hazem
    ……思ったより、どの舟もいい所にいるな
    # speaker: heroine
    # emotion: smile
    ね。路地のアフワとか、船長さんの船とか。お店の棚に並んでるより、ずっと舟らしいよ
- else:
    # speaker: narrator
    {heroine_name}が手帳に売り先を写しているあいだ、ハーゼムは帳面ではなく、裏の棚の細長い包みのほうを見ていた。
    # speaker: narrator
    {heroine_name}は売り先の下に、もう一行書き足した。それから、手帳をこちらへ傾けて見せた。
    # speaker: heroine
    # emotion: teasing
    ハーゼムさんが目をそらした所のメモ。わたしの舟、十二艘目の話、娘さんの舟
    # speaker: heroine
    三つとも、舟のこと。……なんだか探偵みたいで、ちょっと楽しくなってきた
    # speaker: heroine
    四つ目が出たら、ハーゼムさんに聞いてみる。何を見ないようにしてるのか
}
# speaker: narrator
路地の奥から、また「金の舟」「金の舟」という声が聞こえてきた。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……「金の舟」って、わたしの舟のことだよね。たぶん
-> observe ->
-> END

=== eg_cairo_main_khan_el_khalili_battle_claim ===
# background: eg_bg_cairo_khan_el_khalili
# speaker: eg_adly
あの工房の舟は十二艘。全部売った。あの晩あんたが買ったのが、最後の一艘だ
# speaker: eg_adly
うちの棚は毎晩空っぽになる。売れ残りは一艘もない。帳面を見たって、同じことさ
->->

=== eg_cairo_main_khan_el_khalili_battle_press ===
# background: eg_bg_cairo_khan_el_khalili
# speaker: eg_adly
店先を見な。舟を置いてた所には、もうピラミッドが並んでる。舟が売れたから、並べ替えたんだ
# speaker: eg_adly
売れ残りを店先から下げる店は、二流だ。うちは、売れ残りを出さない店だ
# speaker: heroine
# emotion: serious
店先には、もう舟はない。……でも、店先にないことと、全部売れたことは、同じなのかな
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
# local_word: eg_cairo_word_ahwa
有名なカフェの前は、席が空くのを待つ人でいっぱいだった。そこから一本入った路地に、小さなアフワがあった。
# speaker: narrator
# term: eg_term_shisha
椅子が四つと、ラジオが一つだけの店だ。隣の卓では、年配の客が二人、水たばこの煙をゆっくり吐いていた。
# speaker: eg_karim
# unnamed
# local_word: eg_cairo_word_ahwa
アフワへようこそ
# speaker: heroine
# voice: eg_cairo_khan_ahwa_001
アフワ？　コーヒーのこと？
# speaker: eg_karim
# unnamed
コーヒーのことです。それから、こういう店のこともアフワと言います。同じ言葉です
# speaker: eg_karim
# cutin: name
# local_word: eg_cairo_word_karkade
# term: eg_term_karkade
カリームです。お茶も、ハイビスカスのお茶のカルカデもあります。ご注文は？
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
        お城の坂の下で飲んだのと、同じ色だね。……乾杯は、しないけどね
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
# term: eg_term_umm_kulthum
ウンム・クルスームです。今の前奏、隣のお客さんより、ぼくのほうが一秒早く当てました
# speaker: eg_karim
……毎月第一木曜の夜に、何時間も歌った歌手です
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
# photo: eg_album_c311 # photo_caption: 天井の梁から下がる、帆を下ろした舟
天井の梁から、細い紐で木の舟が一艘下がっていた。
# speaker: narrator
手のひらほどの大きさで、帆は下ろしてたたんである。舳先には、目が描いてあった。
# speaker: heroine
# voice: eg_cairo_khan_ahwa_013
下りの舟だ。……帆を下ろして、北へ帰る舟
# speaker: eg_karim
店の主人が、先月、市場の露店で買いました
# speaker: eg_karim
帆を下ろした舟を店の天井に飾ると、縁起がいいそうです。お客さんが帰り道を忘れないって
# speaker: heroine
# emotion: serious
# voice: eg_cairo_khan_ahwa_014
カリームさん。あの舟、振ったら、中で音がしますか
# speaker: eg_karim
しません。毎朝ほこりを払うときに揺れますが、音がしたことは一度もありません
# speaker: eg_karim
つまり、空っぽの舟が毎朝揺れている、と
# speaker: narrator
# photo: eg_album_c312 # photo_caption: 自分の舟の、本物の縄の結び目をなぞる
天井の舟の綱は、帆に描いてあるだけだった。
# speaker: narrator
{heroine_name}は、膝の上の自分の舟の、本物の縄の結び目を指でなぞった。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_khan_ahwa_015
あの舟も、十二艘のうちの一艘なんだ。……よかったね、仲間に会えて
# speaker: narrator
路地の入口に、若い男が立っていた。
# speaker: narrator
# photo: eg_album_c313 # photo_caption: 舟を見つけた、若い男の目
男は少し息を切らしていた。アフワの中を一人ずつ見ていって、その目が{heroine_name}の膝の上で止まった。
# speaker: eg_musa
# unnamed
……あった。金の舟だ
# speaker: eg_karim
あれは、ムーサです。サラーハさんの甥っ子ですよ。帳面を持って歩いてる、あのサラーハさんの
{ cond("seen eg_cairo_depart_first"):
    # speaker: narrator
    # term: eg_term_sleeper
    南行きの寝台列車の通路で会って、頭を下げて去っていった、あの若い男だった。
    # speaker: eg_musa
    あっ……寝台列車の
}
# speaker: eg_musa
# cutin: name
あの、すみません！　その舟、ちょっとだけ見せてもらえませんか！　叔父に、見てこいって言われて——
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
    あの人、悪い人じゃないと思う。でも、この舟は、まだ誰にも渡したくない
}
# speaker: eg_karim
裏の階段から、屋根に出られます。この路地の屋根は、端までつながってます
# speaker: eg_karim
つまり、逃げられます。お代は、次に来たときでいいです。……つまり、また来てくれる、と
# speaker: narrator
# se: footsteps_run
# minigame: rooftop_chase auto clean_escape
# term: eg_term_minaret
裏の階段を駆け上がって屋根に出ると、干した敷布と古いアンテナが並び、その向こうにミナレットの先が見えた。
* [屋根の追いかけっこ：一度も跳びそこねずに、ムーサを引き離した # option: clean_escape]
    # speaker: narrator
    # leave: eg_karim
    屋根から屋根へ跳び移った。すき間を跳ぶたびに、後ろの足音が遠くなる。
    # speaker: narrator
    三つ目の屋根で振り返ると、もう誰もいなかった。
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_khan_ahwa_018
    ……跳べた。わたし、屋根と屋根の間を跳べたよ
* [屋根の追いかけっこ：一度つまずいて、ぎりぎりで逃げきった # option: close_call]
    # speaker: narrator
    # leave: eg_karim
    敷布を干す紐に足を取られた。すぐ後ろで、ムーサの手が空を切る。
    # speaker: narrator
    二人で転がるように次の屋根へ跳び移り、階段を駆け下りた。
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_cairo_khan_ahwa_019
    今の、危なかった……！　敷布、ごめんなさい……
* [屋根の追いかけっこ：彼女が近道の階段を見つけた # option: her_shortcut]
    # speaker: narrator
    # leave: eg_karim
    {heroine_name}が、給水塔の陰にある細い階段を指さした。
    # speaker: narrator
    階段を下りた先は、別の路地だった。頭の上の屋根を、ムーサの足音がまっすぐ通り過ぎていく。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_khan_ahwa_020
    上ばっかり見てると、下の階段は見えないんだよ。……さっき屋根に出たとき、見つけておいたの
-
# speaker: narrator
# term: eg_term_ghuri
下りた所は、ガウリー門の近くの路地だった。ランタンの屋台の売り子が、二人を見て、黙って口笛を吹いた。
# speaker: narrator
{heroine_name}は壁にもたれて、しばらく息を整えていた。それから、急に笑いだした。
# speaker: heroine
# reaction: heroine,happy,music
# voice: eg_cairo_khan_ahwa_021
屋根の上を走っちゃった。……旅行に来て、屋根の上を走るなんて
# speaker: heroine
# emotion: smile
# voice: eg_cairo_khan_ahwa_022
ムーサさん、見せてって言っただけなのにね
# speaker: heroine
# emotion: smile
……あとで、ちゃんと見せてあげてもいいかな。もう追いかけないって、約束してくれたら
# speaker: narrator
# photo: eg_album_c317 # photo_caption: ほどけていなかった、帆の結び目
{heroine_name}は舟を両手で持ち上げて、帆の結び目を確かめた。結び目は、ほどけていなかった。
-> END

// ───── アフワに先に着いていた噂（手伝いの knot。本筋を終えていれば、注文の後に来る）。
// 隣の卓の客は、市場の古なじみ（架空）。噂は一段だけ大げさにする。彼女の訂正が、噂をかえって確かにする。
=== eg_cairo_khan_ahwa_rumor ===
# speaker: eg_cairo_ahwa_regular
あんたかい。金の舟を持って歩いてる娘さんってのは
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: eg_cairo_khan_ahwa_rumor_001
えっ……どうして知ってるんですか
# speaker: eg_karim
ここは市場のいちばん奥です。噂話は、お客さんより先に着くんです
# speaker: eg_cairo_ahwa_regular
舟の腹に、金の延べ棒が三本入ってるそうだな
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_khan_ahwa_rumor_002
入ってません！　振っても、音もしないし……たぶん、入ってないです
# speaker: eg_karim
つまり、金の舟を持っていて、振っても音がしない、と
# speaker: narrator
# photo: eg_album_c310 # photo_caption: 訂正したら、噂がもっと本当っぽくなった
カリームが隣の卓にそう伝えると、隣の客は、もう一人の客にこう言い直した。
# speaker: narrator
「音もしないほど、金がぎっしり詰まってるそうだ」
# speaker: heroine
# emotion: shy
# voice: eg_cairo_khan_ahwa_rumor_003
違うって言ったのに、噂がもっと本当っぽくなっちゃった……
# speaker: eg_karim
はい。次のお客さんには、正しいほうを伝えます
# speaker: heroine
# voice: eg_cairo_khan_ahwa_rumor_004
伝えなくていいです……
->->
