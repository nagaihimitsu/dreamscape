INCLUDE modules.ink
-> DONE

// ハーン・ハリーリの場所のファイル（2026-11-29。2026-11-30 に本筋とアフワを作り直した：REWRITE_20261130.md 4章）。
// 観光案内 → クイズ（真鍮の工房のマフムード）→ 観察 → 観察の後のランタンの屋台（eg_cairo_khan_fanous）→ 本筋の後の路地のアフワ（カリーム）。
// 順は tourism/catalog.json の order（guide・battle・observe）。だから屋台とアフワは、本筋の値切りを見た後に来る。
// 値切りは当たり前で、言い値の約4割から始める書き手がいる（文化 S58）。
// 実在のエル・フィシャウィ・カフェの店員・家族は作らない。カリームは一本入った路地の、別の小さなアフワの給仕（架空）。
// 前の稿の香油の店（手首に香油・老いた香油商・小瓶・同情の金を拒む）は、インド編のジャーマー・マスジドと重なるので使わない。
// 2026-11-30 の3回目で、店を真鍮の皿を打つ工房に替えた（この辺りに職人の工房が多い：観察 eg_obs_cairo_khan_el_khalili_shops）。
// マフムードの「一人で店にいる昼は長い」、カリームの「言う相手がいない」も使わない（「実は寂しかった」型を使わない：REWRITE 2章）。

::: landmark cairo_khan_el_khalili
name: ハーン・ハリーリ
description: 屋根のある路地に店が続く古い市場。真鍮の工房で、自分で値切ってみる。
image_asset: eg_img_cairo_khan_el_khalili
battle: eg_cairo_main_khan_el_khalili_battle
clues: eg_obs_cairo_khan_el_khalili_shops eg_obs_cairo_khan_el_khalili_roof eg_obs_cairo_khan_el_khalili_alley
order: guide battle observe
:::

::: clue eg_obs_cairo_khan_el_khalili_shops
landmark: cairo_khan_el_khalili
kind: hotspot
title: 店先の飾り
description: 市場の地区には、伝統工芸や土産物を作る職人と工房が多い。
:::

::: clue eg_obs_cairo_khan_el_khalili_roof
landmark: cairo_khan_el_khalili
kind: hotspot
title: 屋根のある路地
description: 16世紀のはじめ、スルタン・ガウリーは最初の隊商宿を壊して1511年に建て直し、そばに石の門を持つ市場を造った。今もその市場と二つの門が残る。
:::

::: clue eg_obs_cairo_khan_el_khalili_alley
landmark: cairo_khan_el_khalili
kind: hotspot
title: 路地の奥
description: 市場の名は、1380年代にここに隊商宿を建てたマムルークの厩舎長、ジャハルカス・アル＝ハリーリから。彼はファーティマ朝のカリフたちの墓所を壊して建てた。
:::

::: episode eg_cairo_main_khan_el_khalili
kind: episode
landmark: cairo_khan_el_khalili
battle: eg_cairo_main_khan_el_khalili_battle
title: 下がりすぎた値段
description: ハーン・ハリーリの真鍮の工房で、自分で値切ってみる。
clear_title: 逆の値切り
clear_description: {heroine_name}が黙っているあいだに、マフムードの値段は仕入れより下がってしまった。その値で買うか、どうするか。決めたのは、彼女だった。
:::

// 観光案内。
// 市場の下の墓（クイズ1）・宮殿の町（クイズ2）・カフェの客（クイズ3）は言わない。
// 年配の旅行者の「聞いて、歩き去る」値切りを、彼女はここで見て覚える（本筋で、彼女がまねて引き返せなくなる伏線）。
=== eg_cairo_khan_el_khalili_guide ===
# scene: guide
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
石の門をくぐると、路地に屋根がかかっていた。
# speaker: narrator
門を建てたのは、五百年ほど前のスルタン、ガウリー。その名を取って、ガウリー門と呼ばれている。
# speaker: narrator
屋根の下に、店がすき間なく続く。真鍮の皿、色ガラスのランタン、刺繍の布、細い首のガラスの瓶。
# speaker: heroine
# emotion: surprised
わ……。全部のお店が、こっちを見てる気がする
# speaker: narrator
奥の店では、男が小さな槌で真鍮の皿を叩いていた。この辺りには、売り物を自分の手で作る職人の工房が多い。
# speaker: narrator
# local_word: eg_cairo_word_kam
前を歩く年配の旅行者が、ランタンを指さして「カーム？」と聞いた。いくら、という意味らしい。
# speaker: narrator
返ってきた値段に、旅行者は首を振った。そのまま、すたすたと歩き出す。
# speaker: narrator
三歩、五歩。後ろから、さっきより安い値段が追いかけてくる。七歩目で、旅行者はくるりと振り返った。
# speaker: heroine
# reaction: heroine,surprised,exclamation
今の、見た？　歩いただけで、値段が下がった
# speaker: heroine
# emotion: teasing
カームって聞いて、歩く。……覚えた。使う勇気は、まだないけど
# speaker: narrator
# term: eg_term_ahwa
どこかのアフワから、ラジオの歌が流れてくる。ミントの匂いと、甘い煙。
-> END

::: battle eg_cairo_main_khan_el_khalili_battle
title: 下がりすぎた値段
description: ハーン・ハリーリの真鍮の工房で、自分で値切ってみる。言葉に詰まって黙っただけなのに、主人の値段がどんどん下がっていく。
landmark: cairo_khan_el_khalili
enemy_name: マフムード
enemy_title: 半値より下げたことのない真鍮の職人
enemy_description: ひげが黒かったころから、市場で真鍮の皿を打っている。客が来ても槌を止めない。値切られても言い値の半分より下では売らないのが、路地での自慢。一度「ハラース」と言った値段は引っこめない。
quiz: eg_cairo_main_khan_el_khalili_quiz
background: eg_bg_cairo_khan_el_khalili
portrait: abstract
enemy_quote: 「言ったら、もう動かない」
:::

// ───── クイズ（本筋）。
// 題「下がりすぎた値段」。型は REWRITE 3章の 4「正解したせいで困る」（値切りに勝ちすぎる）。
// 出会い方：彼女が自分で工房を選び、壁に掛かった小皿を自分で一枚選び、自分で「カーム？」と聞く。マフムードは槌を打っていて、売り込まない。
// マフムードの欲しいもの：若いころから言い値の半分より下げたことがない、という路地での評判を守ること（口上と見栄の人）。
// 彼女は言い値の約4割（240。文化 S58）を言ったところで、怖くて言葉が出なくなる。マフムードはその沈黙を「手ごわい客」と読み違えて、自分で値を下げる。
// クイズは、マフムードが値を守るための口上。どれも、話すほど自分の値を下げる話になる（王の墓は捨てられた・昔は誰も入れなかった・考える客の椅子）。
// 正解なら下げ幅が大きく、不正解でも話は進む（値の行は合流するように書いた）。
// 最後は、案内で見た「歩き去る」を彼女がまねて、恥ずかしくて振り返れず、路地の端のカフェまで歩いてしまう。追いかける値段が 150 まで落ちる。
// 第三者：卸の店の息子ハムザ（17。架空）。先月の分の代金を取りに来て、仕入れ値（200）を路地じゅうに口走る。損が本物だと、白状でなく乱入で分かる。
// 野次：向かいのランタン屋（eg_cairo_khan_fanous の売り子と同じ人。屋台の場面で、この値切りを覚えている）。
// どうするかは彼女が決める。主人公の言葉はきっかけで、主人公が代わりに値切る選択肢は置かない。
//   keep_price  言った値段は言った値段。150 で買う。マフムードは口をきかなくなる（代償：勝ったまま嫌われる）
//   pay_full    （option の ID は前のまま）勝ったまま買わずに返し、「売れなかった男」にしたと言われ、店の前で値切るなと言われる（代償：嫌われる。謝る拍にしない。品物なし。払わない）
//   インド編ジャーマー・マスジドの「同情で買うなら出ていけ」と重ならないよう、施しを断られる形はやめた（2026-11-30 の3回目）
//   her_call    彼女が決める：客が値を上げ、店が下げる「逆の値切り」。300 で決まる（笑い）。フラグ eg_cairo_haggled_up
// どの道でも彼女は自分で値切った（eg_cairo_haggled はいつも立つ。布の店とカイロの地点のひと言が読む）。
// 品物 eg_cairo_brass_dish（誰の注文でもなく主人が勝手に打った模様の、手のひらほどの真鍮の小皿）。前の稿の香油の小瓶（eg_cairo_perfume_vial）から替えた。
// フラグ eg_cairo_declined_perfume は ID のまま「買わずに返した」印（ギザの告白のデートが、持っていれば皿のひと言を出す）。
=== eg_cairo_main_khan_el_khalili_battle ===
# scene: battle
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
路地の途中で、{heroine_name}が急に足を止めた。
# speaker: heroine
# emotion: serious
決めた。今日は、言われた値段のままじゃ買わない。……止めないでね
# speaker: narrator
選んだのは、間口が人ひとり分しかない真鍮の工房だった。壁一面に、手のひらほどの小皿から盆まで、打ち出しの真鍮が掛かっている。
# speaker: narrator
# se: impact_thud
店の奥では、白いひげの老人が、膝の上の盆を小さな槌で打っていた。とん、とん、とん。客が来ても、顔を上げない。
# speaker: heroine
# emotion: worried
……売り込まれない。それはそれで、困る
# speaker: narrator
彼女は壁の小皿を、一枚ずつのぞいていった。どれも、槌の跡で模様が打ってある。四枚目で、手が止まった。
# speaker: heroine
# emotion: smile
これ、好きかも。……線が、ちょっとだけ曲がってるところ
# speaker: eg_mahmoud
# unnamed
それは誰の注文でもない。わたしが勝手に打った
# speaker: narrator
老人は槌を止めずに言った。彼女は小皿を両手で包むように持って、息を吸った。
# speaker: heroine
# local_word: eg_cairo_word_kam
カ……カーム？
# speaker: eg_mahmoud
# unnamed
六百
# speaker: narrator
とん。槌が、一つ打たれた。
# speaker: heroine
# emotion: serious
に、二百四十
# speaker: narrator
槌の音が、止まった。
# speaker: enemy
# cutin: name
二百四十。……マフムードだ。ひげが黒かったころからこの槌を握って、言い値の半分より下で売ったことは、一度もない
# speaker: enemy
値切りは会話だよ、お嬢さん。数字を一つ投げて終わりじゃない。さあ、話そう
# speaker: narrator
向かいの屋台で、ランタンを磨いていた売り子が顔を上げた。
# speaker: eg_cairo_fanous_seller
おっ、マフムードが立ったぞ
# speaker: enemy
いいか、お嬢さん。この店の床の下に、昔、誰が眠っていたか。それを知っていて、その値段を言ったのか

::: quiz eg_cairo_khan_tombs_below
difficulty: medium
question: 「二百四十？」と真鍮の老職人が声を上げます。「この床の下に、昔、誰が眠っていたか知っているのか？」。市場が建てられる前、ここには何があったのでしょう？
answer: カイロの昔の支配者、ファーティマ朝のカリフたちの墓。
answer: 昔、川の渡り場を守るために築かれた、ローマの砦。
answer: スルタンたちが王の船を置いていた、大きな湖。
correct: 1
hint: 市場の名になったハリーリは、隊商宿を建てるために、そこにあった物を壊した。マフムードの「眠っていた」という言い方に気をつけて。
right: 1380年代、マムルークの厩舎長ジャハルカス・アル＝ハリーリが、ファーティマ朝のカリフたちの霊廟を壊して隊商宿を建てました。市場の名はこの人から来ています。カリフ一族の骨は町の東のごみの丘へ捨てられた、とも伝えられます。いま値切り合う市場の下は、王たちの墓の跡です。
wrong: ここにあったのは砦や湖ではなく、ファーティマ朝のカリフたちの墓所でした。ハリーリはそれを壊して隊商宿を建て、骨を町の東のごみの丘へ捨てた、とも伝えられます。
:::

# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: enemy
    # reaction: enemy,surprised
    ……答えたか。そう、カリフたちの墓だ。市場の名になった男が、その墓を壊して隊商宿を建てた
- else:
    # speaker: enemy
    カリフたちだよ。千年前の、この町の主だ。市場の名になった男が、その墓を壊して隊商宿を建てた
}
# speaker: enemy
骨は捨てられた。町の東の、ごみの丘へ——と伝わっている。王の墓の上の店だ。安く売るわけには……
# speaker: narrator
言いかけて、マフムードは口をつぐんだ。
# speaker: eg_cairo_fanous_seller
王さまでも、ここじゃ、ごみの丘行きだってさ！
# speaker: narrator
路地のあちこちで、笑い声が上がった。マフムードは咳払いをした。
# speaker: enemy
……五百五十
# speaker: narrator
彼女は何か言おうとして、口を開けた。言葉が、出てこなかった。小皿を持ったまま、まっすぐマフムードの顔を見ている。
# speaker: narrator
# pause: 800
路地の音だけが、しばらく続いた。
# speaker: enemy
# reaction: enemy,sigh
……会話だと言ったのに、黙るか。黙る客がいちばん手ごわいと、わたしは昔から言ってきた。五百
# speaker: narrator
彼女の口が、小さく動いた。まだ何も言ってない、と言ったように見えた。
# speaker: enemy
それなら、こうだ。千年前なら、あんたはこの路地に、足を入れることもできなかった。値切れるだけ、ありがたいと思いなさい

::: quiz eg_cairo_khan_closed_city
difficulty: medium
question: 「千年前なら、あんたはこの通りに足を踏み入れることさえできなかったぞ！」と彼は言います。彼は正しいでしょうか？　ファーティマ朝の時代、ふつうの人々はここを歩けたのでしょうか？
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
    # speaker: enemy
    そう、入れなかった。カリフの一族のための、宮殿の町だった。ふつうの者は、門の外だ
    # speaker: eg_cairo_fanous_seller
    で、今は誰でも入れて、誰でも値切る、と
    # speaker: enemy
    ……だから困っている。四百
- else:
    # speaker: enemy
    入れなかったんだよ。宮殿の町だ。ふつうの者は、門の外だった。町が皆に開かれたのは、サラディンの後だ
    # speaker: enemy
    今は誰でも入れて、誰でも値切る。……だから困っている。四百五十
}
# speaker: narrator
彼女がこちらを見た。目が、どうしよう、と言っている。
# speaker: narrator
それから、何を思ったのか、小皿をそっと壁の釘に戻して、くるりと背を向けた。
# speaker: heroine
# emotion: serious
……考えます
# speaker: narrator
# se: footstep
歩き出した。さっき門の下で見た、あの旅行者と同じだ。三歩、五歩——
# speaker: enemy
三百五十！
# speaker: narrator
彼女は振り返らなかった。背中がこわばって、耳まで赤い。
# speaker: enemy
三百！
# speaker: narrator
# se: footsteps_run
路地の店から、一人、また一人と顔が出る。マフムードは店を空けたまま、彼女の後ろを追いかけてきた。
# speaker: enemy
二百五十！　待ちなさい、その先はもうカフェだ！
# speaker: narrator
路地の端で、ようやく彼女の足が止まった。古いカフェの前だった。店の外の路地まで、椅子が並んでいる。
# speaker: narrator
マフムードは肩で息をしながら、その椅子を指さした。
# speaker: enemy
あの店は、1797年から開いている。あの椅子に、どんな客が座ってきたか、知っているか

::: quiz eg_cairo_khan_fishawy_guests
difficulty: easy
question: 息を切らしながら、真鍮の老職人は古いカフェを指さします。「あの店は1797年から開いている。あの椅子に誰が座ってきたか知っているか？」。長年のあいだ、あの店の席に座ってきたのは誰でしょう？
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
    # speaker: enemy
    そうだ。作家や学者だ。ノーベル賞の作家も、あそこで考えた。あれは、考える客の椅子だ
- else:
    # speaker: enemy
    作家や学者だよ。ノーベル賞の作家も、あそこで考えた。あれは、考える客の椅子だ
}
# speaker: enemy
# reaction: enemy,exclamation
あんたは、ここに来る前から考えすぎだ！　百五十！　ハラース！
# speaker: narrator
# local_word: eg_cairo_word_khalas
路地じゅうに響く声だった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
ひゃ……百五十！？
# speaker: enemy
ハラース。決まり、ということだ。言ったら、もう動かない。わたしは、ずっとそういう商売をしてきた
// 野次馬の点数の一言（クイズの成績）。マフムードは息を切らしているので、ランタン屋が言う。
{
- battle_score == 3:
    # speaker: eg_cairo_fanous_seller
    三つとも答えて、あとは黙って歩く。あれじゃあ、マフムードでも下がるよ
- battle_score == 2:
    # speaker: eg_cairo_fanous_seller
    二つ答えて、あとは黙って歩く。……真似しよう、今度
- else:
    # speaker: eg_cairo_fanous_seller
    答えは外しても、黙って歩けば下がるのか。子どものころから見てて、初めて知った
}
# speaker: eg_hamza
# unnamed
マフムードおじさん！
# speaker: narrator
人の間を縫って、真鍮の板の束を肩にかついだ少年が走ってきた。板どうしが触れ合って、しゃらしゃら鳴る。
# speaker: eg_hamza
# cutin: name
ハムザです、真鍮の板の卸の。……おじさん、先月の分、今日こそ払ってもらうからね
# speaker: eg_hamza
で、なに、百五十？　その皿、うちの板だけで二百かかってるやつだよね
# speaker: narrator
路地が、しんとした。
# speaker: enemy
黙れ、ハムザ。商売の話をしている
# speaker: eg_hamza
僕も商売の話をしてるんだけど
# speaker: enemy
ハラースと言った。この路地の全員の前で言った。言った値段を引っこめる男から、誰が皿を買う
# speaker: narrator
マフムードは工房から取ってきた小皿を、彼女の手に押しつけた。指の先が、少し震えていた。走ったせいか、ほかのせいかは、分からない。
# speaker: heroine
# emotion: worried
……どうしよう。わたし、こんなに下げたかったわけじゃ……
# speaker: narrator
彼女は、こちらを見た。
* [「言った値段は、言った値段だよ」 # option: keep_price]
    # money: -150
    # item: eg_cairo_brass_dish
    # set: eg_cairo_haggled
    # speaker: heroine
    ……うん。マフムードさんが、みんなの前で決めた値段だもんね
    # speaker: narrator
    彼女は財布から百五十を数えて、両手で差し出した。
    # speaker: enemy
    ……毎度
    # speaker: narrator
    # item_show: eg_cairo_brass_dish
    マフムードは小皿を薄い紙で包んだ。そのあいだ、一言も話さなかった。
    # speaker: heroine
    # emotion: worried
    あの、こんなに下げるつもりじゃ——
    # speaker: enemy
    言うな。それを言われたら、本当に下げられたことになる
    # speaker: narrator
    マフムードは自分のポケットから札を出して、ハムザの手に押しつけた。壁には、小皿のあった釘が一本、空いたまま残った。マフムードは、そこだけを見ないようにしていた。
    # speaker: eg_hamza
    ……毎度。おじさん、来月はふつうに払ってね
    # speaker: narrator
    # leave: enemy
    店を離れても、彼女は包みを開けなかった。
    # speaker: heroine
    # emotion: serious
    安く買えたのに、ぜんぜんうれしくない。……でも、返さない。あの人が、自分で言った値段だから
* [「買わなくても、いいんだよ」 # option: pay_full]
    # set: eg_cairo_haggled
    # set: eg_cairo_declined_perfume
    # speaker: heroine
    ……うん。こんな値段で買うの、なんだか違う気がする
    # speaker: narrator
    彼女は小皿を、マフムードの手に、両手でそっと返した。
    # speaker: heroine
    # emotion: serious
    やっぱり、今日は買いません。これで帰れば、マフムードさんは損をしないから
    # speaker: narrator
    路地が、さっきとは別の静けさになった。マフムードは、返された小皿を見下ろしていた。
    # speaker: enemy
    ……値切って、わたしの評判を下げさせて、買わない
    # speaker: eg_hamza
    おじさん、それ、いちばん格好つかないやつだ
    # speaker: enemy
    黙れ、ハムザ。……お嬢さん。損をしないのは、わたしの財布だけだ。路地じゅうが見ていた。明日から、わたしは「百五十と言って、売れなかった男」だ
    # speaker: enemy
    もう、この路地で値切るな。少なくとも、わたしの店の前では
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    ……はい
    # speaker: narrator
    # leave: enemy
    小皿は、壁の元の釘に戻された。線の少し曲がった一枚は、ほかの皿の列にまぎれて、どれだったか分からなくなった。
    # speaker: heroine
    # emotion: worried
    いちばんきれいなほうを選んだつもりだったのに。……いちばん、あの人を困らせたのかも
* [「どうしたい？」 # option: her_call]
    # money: -300
    # item: eg_cairo_brass_dish
    # set: eg_cairo_haggled
    # set: eg_cairo_haggled_up
    # speaker: heroine
    ……わたし？
    # speaker: narrator
    彼女は、小皿とマフムードの顔を何度か見比べた。それから、背筋を伸ばした。
    # speaker: heroine
    # emotion: serious
    マフムードさん。三百五十
    # speaker: enemy
    # reaction: enemy,exclamation
    ……は？
    # speaker: heroine
    三百五十で、買います。百五十は、安すぎます
    # speaker: enemy
    百五十と言った！　ハラースと言った！
    # speaker: heroine
    じゃあ、四百
    # speaker: enemy
    上げるな！　値切りは、下げるものだ！　……二百！
    # speaker: eg_cairo_fanous_seller
    客が上げて、店が下げてる……。何だこれ、逆だ
    # speaker: heroine
    # emotion: teasing
    三百五十
    # speaker: enemy
    二百五十。これ以上上げたら、あんたをこの路地から追い出す
    # speaker: heroine
    三百
    # speaker: narrator
    マフムードは天を仰いだ。屋根の隙間から、細い光が落ちていた。
    # speaker: enemy
    ……三百。ハラース
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    ハラース
    # speaker: narrator
    # item_show: eg_cairo_brass_dish
    マフムードは小皿を紙で包むと、受け取った三百から二百を抜いて、そのままハムザの手に乗せた。
    # speaker: eg_hamza
    先月の分の、残り半分ね。毎度
    # speaker: enemy
    # reaction: enemy,sigh
    わたしの手に残ったのは、百。……妙な会話だった。だが、会話だった
    # speaker: heroine
    # emotion: smile
    でも、最後まで下げたのは、マフムードさんですよ
    # speaker: enemy
    ……そうだ。最後まで、わたしが下げた。次に来たら、六百からだ。最初から
    # speaker: narrator
    # leave: enemy
    店を離れてから、彼女は包みを少しだけ開いて、曲がった線を指でなぞり、小さく笑った。
    # speaker: heroine
    # emotion: happy
    値段を上げて値切ったの、たぶん、この市場でわたしだけだと思う
-
-> END

// ───── ランタンの屋台（観察の後。本筋の後に来る）。ラマダンの灯りのファヌースを、一年中の飾りとして売っている（文化 A1 の注意）。
// 電池式の小さな物（安全。設計 6章）。カリフを迎えたランタンの話は「言われている」伝説（S47）、語はギリシア語から（W17）。
// 売り子は、本筋の値切りで野次を飛ばしていた向かいの屋台の人。値切りを見ていれば、最初にひと言（2026-11-30）。
=== eg_cairo_khan_fanous ===
# scene: encounter
# title: 一年中のランタン
# at: visit cairo_khan_el_khalili
# priority: after observe
# person: eg_cairo_fanous_seller
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
路地の角の屋台に、ランタンが鈴なりに吊るしてあった。金属の枠に、赤や青の色ガラス。
# speaker: heroine
# emotion: happy
全部灯ったら、すごそう……
{ cond("episode eg_cairo_main_khan_el_khalili"):
    # speaker: eg_cairo_fanous_seller
    おっ、マフムードを歩かせた人だ
    # speaker: eg_cairo_fanous_seller
    先に言っとくよ。うちは、黙って歩かれても下げないからね
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    歩きません……。今度は、ちゃんと口で言います
}
# speaker: eg_cairo_fanous_seller
# term: eg_term_fanous
# local_word: eg_cairo_word_fanous
ファヌース。ランタンのことだよ。ラマダンの月には、この市場じゅうに灯るんだ
# speaker: heroine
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
    赤と青の模様が、屋台の板壁と、彼女の頬にまで広がった。
    # speaker: heroine
    # emotion: smile
    同じ色だ。……小さいのに、ちゃんと全部ある
* [見ているだけです。 # option: just_looking]
    # speaker: eg_cairo_fanous_seller
    見るだけでも、灯してあげるよ
    # speaker: narrator
    # se: switch_clunk
    売り子は手近な一つのスイッチを入れた。色ガラスの模様が、路地の壁に揺れた。
    # speaker: heroine
    # emotion: happy
    壁が、模様になった……。ありがとうございます
    -> END
-
# speaker: narrator
# item_show: eg_cairo_fanous
売り子は、ランタンを薄い紙で包んで渡してくれた。
# speaker: heroine
# emotion: happy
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
売り子は、手近なランタンのスイッチを次々に入れた。路地の板壁に、白い模様がいくつも浮かぶ。
# speaker: heroine
# emotion: happy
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
    角の数も、向きも、見てたんだ。……わたし、星の角を指で数えてたのに
* [模様探し：迷いながら二つとも見つけた # option: found_slow]
    # speaker: narrator
    似た窓が、いくつもあった。手を伸ばしては引っこめ、揺れる壁の模様と見比べて、ようやく二つとも当てた。
    # speaker: heroine
    # emotion: smile
    六つと八つ、間違えるよね。三日月も、向きが逆なだけで別の模様だし。……わたしも、最初は六つだと思った
* [模様探し：彼女が先に見つけた # option: pointed]
    # speaker: narrator
    彼女が先に、一つのランタンを指さした。揺れる壁の模様と、同じ動きだった。
    # speaker: heroine
    # emotion: teasing
    ほら、揺れるのを見てれば分かるよ。……当てずっぽうじゃないよ、見てただけ
-
# speaker: eg_cairo_fanous_seller
その模様が好きなら、同じのが手に入るよ。壁にも、ちゃんと映る
->->

// ───── 本筋の後の寄り道（路地のアフワのカリーム）。題「先に着いていた話」（2026-11-30 に作り直した）。
// 「アフワ」はコーヒーとカフェの両方（文化 W18・S45）。ウンム・クルスームの毎月第一木曜の演奏会（S32）。曲名は出さない。
// シーシャは隣の卓の客だけ（彼女もカリームも吸わない）。出典は scenes/catalog.json。
// 笑いの芯：二人より先に、さっきの値切りの噂がアフワに着いていて、しかも尾ひれが付いている。彼女が訂正すると、訂正したことで噂が確かになる。
// カリームの欲しいもの：ラジオの曲の歌い出しを、客より早く当てること（前の稿のまま）。客の話を短くまとめて返す癖も、そのまま。
// カリームの「言う相手がいない」「ぼくの話は誰も聞かない」は使わない（REWRITE 2章）。
// 噂の中身は本筋の道で変わる：150 で買った（haggled だけ）・値を上げた（eg_cairo_haggled_up）・売ってもらえなかった（eg_cairo_declined_perfume）。
=== eg_cairo_khan_ahwa ===
# scene: encounter
# title: 先に着いていた話
# at: visit cairo_khan_el_khalili
# priority: +1
# person: eg_karim
# background: eg_bg_cairo_khan_el_khalili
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
    細いグラスのお茶が二つ来た。グラスの向こうの路地が、少し赤く見える。
* [アフワ（コーヒー）をください。 # option: ahwa]
    # money: -150
    # speaker: narrator
    小さなカップのコーヒーが二つ来た。
    # speaker: heroine
    # emotion: smile
    お店の名前を注文したみたいで、ちょっと楽しい
* [カルカデをください。 # option: karkade]
    # money: -150
    # speaker: narrator
    赤いカルカデが二つ来た。
    { cond("seen eg_cairo_citadel_karkade"):
        # speaker: heroine
        # emotion: shy
        お城の坂の下で飲んだのと、同じ色。……乾杯は、しないけど
    }
* [お水だけ、お願いします。 # option: water]
    # speaker: eg_karim
    水は、ただです。ラジオも、ただです
    # speaker: narrator
    カリームは、水のグラスを二つ置いた。
-
{ cond("episode eg_cairo_main_khan_el_khalili"):
    -> eg_cairo_khan_ahwa_rumor ->
}
# speaker: narrator
ラジオから、長い前奏が流れはじめた。隣の卓の客が、目を閉じた。
# speaker: eg_karim
ウンム・クルスームです。この前奏で、ぼくのほうが一秒早く当てました
# speaker: heroine
# emotion: surprised
誰と競争してるの？
# speaker: eg_karim
お客さんとです。……今日は、ぼくが先でした
-> eg_cairo_khan_ahwa_intro ->
# speaker: eg_karim
この人は、毎月第一木曜の夜に、演奏会で歌ったんです。一回の演奏会が、何時間も続いたそうです
# speaker: heroine
何時間も？　……一曲が終わらないうちに、夜が明けちゃいそう
# speaker: heroine
# emotion: surprised
カリームさん、人の話をまとめるの、うまいね。……カリームさん自身の話は？
# speaker: narrator
カリームは、盆を持ち直した。初めて、少し困った顔をした。
# speaker: eg_karim
ぼくの話は……用意がありません。次に来るまでに、作っておきます
# speaker: heroine
# emotion: teasing
じゃあ、また来なきゃ。作ってなかったら、まとめてあげる
# speaker: narrator
飲んでいるあいだに、次はどこへ行くかの話が、行ったり来たりした。
# speaker: narrator
ラジオの曲は、まだ終わらない。二人が飲み終えて立ち上がると、カリームがこちらを見た。
# speaker: eg_karim
次はどこへ行くか、さっきから二回、話が変わりました。……つまり、お二人は、まだ決めていない、と
# speaker: heroine
# emotion: shy
……まとめなくていいから、そこは
-> END

// ───── アフワに先に着いていた噂（手伝いの knot。本筋を終えていれば、注文の後に来る）。
// 隣の卓の客は、マフムードと同じ市場の古なじみ（架空）。噂は一段だけ大げさにする。彼女の訂正が、噂をかえって確かにする。
=== eg_cairo_khan_ahwa_rumor ===
# speaker: eg_cairo_ahwa_regular
あんたか。マフムードを、路地の端まで歩かせた娘は
# speaker: heroine
# reaction: heroine,surprised,interrobang
えっ……どうして知ってるんですか
# speaker: eg_karim
ここは、市場のいちばん奥です。話は、お客さんより先に着きます
{
- cond("flag eg_cairo_declined_perfume"):
    # speaker: eg_cairo_ahwa_regular
    マフムードを百まで値切って、皿を投げ返して帰ったそうだな
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    百五十です！　投げてません、両手で返しました！　……買わなかったのは、ほんとですけど
    # speaker: eg_karim
    つまり、百五十まで値切って、両手で返して、買わなかった、と
- cond("flag eg_cairo_haggled_up"):
    # speaker: eg_cairo_ahwa_regular
    客のほうが値を吊り上げて、千で買ったそうだな
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    三百です！　千なんて言ってません！
    # speaker: eg_karim
    つまり、三百で、値を吊り上げた、と
- else:
    # speaker: eg_cairo_ahwa_regular
    マフムードが、あの皿を百で売ったそうだな
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    百五十です！
    # speaker: eg_karim
    つまり、百五十。……百五十だそうです
    # speaker: narrator
    カリームが隣の卓に言い直すと、隣の客は、もう一人の客に言い直した。
}
# speaker: narrator
彼女は、グラスで顔を半分隠した。
# speaker: heroine
# emotion: shy
訂正したら、もっと本当っぽくなっちゃった……
# speaker: eg_karim
はい。次のお客さんには、正しいほうを伝えます
# speaker: heroine
伝えなくていいです……
->->

// ───── 路地のアフワの、歌い出し当て（2026-11-30）。ミニゲーム「歌い出し」（# minigame: ahwa_intro）。
// 前奏の長い曲（曲名・歌の中身は出さない）。彼女が自分から「わたしたちも、やっていい？」と言い出し、カリームと彼女と主人公が、歌が入る瞬間に手を上げる。
// 前奏の休み・彼女の手・隣の卓の咳払いに釣られない。噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、カリームの一言の後、「この人は、毎月第一木曜の夜に」へ戻る。おまかせは with_karim。
=== eg_cairo_khan_ahwa_intro ===
# speaker: heroine
# emotion: teasing
まだ前奏、続いてるよね。……わたしたちも、やっていい？　歌が入る瞬間に、手を上げるの
# speaker: eg_karim
どうぞ。つまり、歌が入る瞬間に、手を上げる。それだけです
# speaker: narrator
# minigame: ahwa_intro auto with_karim art.lane eg_img_cairo_khan_el_khalili
カリームは盆を卓に置いて、片手を肩の高さに構えた。隣の卓の客は、まだ目を閉じている。
* [歌い出し：カリームと同時に手を上げた # option: with_karim]
    # speaker: narrator
    歌が入った。三つの手が、ほとんど同時に上がった。
    # speaker: heroine
    # emotion: happy
    そろった！　……今の、ちょっと気持ちよかった
    # speaker: eg_karim
    同時、ですね。今日は、どちらが先かは、数えないことにします
* [歌い出し：歌より先に手を上げた # option: before_karim]
    # speaker: narrator
    手が先に上がった。歌は、まだ入っていない。少しして、歌が入り、カリームの手が上がった。
    # speaker: heroine
    # emotion: surprised
    早い！　歌より先に、手が出てた
    # speaker: eg_karim
    歌より先に、ですか。それは、ぼくの記録にもありません
* [歌い出し：カリームより遅れて手を上げた # option: after_karim]
    # speaker: narrator
    歌が入って、カリームの手が上がり、そのあとに二つの手が続いた。
    # speaker: heroine
    # emotion: shy
    遅れた……。耳より先に、目で追っちゃった
    # speaker: eg_karim
    今日は、ぼくが先でした。……いつもどおりです
* [歌い出し：手を上げなかった # option: none]
    # speaker: narrator
    歌が入った。カリームの手と、彼女の手が上がる。こちらの手は、卓の上のままだった。
    # speaker: heroine
    # emotion: smile
    聞いてただけ？　……歌、聞き入っちゃうよね
    # speaker: eg_karim
    聞くのも、お客さんの仕事です
-
->->
