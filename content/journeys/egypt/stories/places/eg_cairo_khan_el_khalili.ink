INCLUDE modules.ink
-> DONE

// ハーン・ハリーリの場所のファイル（2026-11-29）。
// 観光案内 → 観察 → 観察の後のランタンの屋台（eg_cairo_khan_fanous）→ クイズ（香油の店のマフムード）→ 本筋の後の路地のアフワ（カリーム）。
// 店の人が頼まなくても手首に香油を付けてくるのは文化 S58。値切りは言い値の約4割から（S58）。
// 実在のエル・フィシャウィ・カフェの店員・家族は作らない。カリームは一本入った路地の、別の小さなアフワの給仕（架空）。
// 香油の店の値切り（クイズの後の選択。どれでも話は終わる）：
//   her_price    彼女が自分で値段を言う。360（品物 eg_cairo_perfume_vial、フラグ eg_cairo_haggled）
//   asking_price 言い値 600。言うのは彼女。おまけに名前を言わない香りの小さな瓶（話の中だけ。品物にしない）
//   no_need      彼女が自分で「いまはいいです」（フラグ eg_cairo_declined_perfume）
// 主人公が代わりに値切る選択肢は置かない（設計 3章）。

// 観光案内。tourism/catalog.json の guideStoryId がこの knot を指す。
// 市場の下の墓（クイズ1）・宮殿の町（クイズ2）は言わない。
=== eg_cairo_khan_el_khalili_guide ===
# scene: guide
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
石の門をくぐると、路地に屋根がかかっていた。
# speaker: narrator
門を建てたのは、五百年ほど前のスルタン、ガウリー。その名を取って、ガウリー門と呼ばれている。
# speaker: narrator
屋根の下に、店がすき間なく続く。真鍮の皿、色ガラスのランタン、刺繍の布、細いガラスの小瓶。
# speaker: heroine
# emotion: surprised
わ……。全部のお店が、こっちを見てる気がする
# speaker: narrator
奥の店では、男が小さな槌で真鍮の皿を叩いていた。この辺りには、売り物を自分の手で作る職人の工房が多い。
# speaker: narrator
# local_word: eg_cairo_word_kam
前を歩く年配の旅行者が、ランタンを指さして「カーム？」と聞いた。いくら、という意味らしい。
# speaker: heroine
カーム。……覚えた。使う勇気は、まだないけど
# speaker: narrator
# term: eg_term_ahwa
どこかのアフワから、ラジオの歌が流れてくる。ミントの匂いと、甘い煙。
# speaker: heroine
# emotion: happy
五百年前の門の下で、今日の値段の話をしてるんだね。なんか、いいな
-> END

// 観察の後。ランタンの屋台。ラマダンの灯りのファヌースを、一年中の飾りとして売っている（文化 A1 の注意）。
// 電池式の小さな物（安全。設計 6章）。カリフを迎えたランタンの話は「言われている」伝説（S47）、語はギリシア語から（W17）。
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
* [This small one. # option: small # translation: この小さいのを。]
    # money: -250
    # item: eg_cairo_fanous
    # speaker: narrator
    # se: switch_clunk
    売り子は小さなランタンの底のスイッチを入れて、屋台の陰にかざした。
    # speaker: narrator
    色ガラスの模様が、屋台の板壁と、彼女の頬にまで広がった。
    # speaker: eg_cairo_fanous_seller
    電池だから、火は使わない。どこで灯しても大丈夫だ
* [The colorful one. # option: colorful # translation: 色のきれいなのを。]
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
* [Just looking. # option: just_looking # translation: 見ているだけです。]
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
    ほら、揺れるのを見てれば分かるよ。……ずるじゃないよ、見てただけ
-
# speaker: eg_cairo_fanous_seller
その模様が好きなら、同じのが手に入るよ。壁にも、ちゃんと映る
->->

// ───── クイズ（本筋）。battles/catalog.json の eg_cairo_main_khan_el_khalili_battle の storyId がこの knot を指す。
// 出会い方：手首に勝手に香油（S58）。マフムードは名乗るまで呼び名「香油の店の主人」（# unnamed）。
// 彼女の見せ場：香りを名前でなく自分の鼻で選ぶ（「これ、好きかも」）。断るなら自分で「いまはいいです」。
=== eg_cairo_main_khan_el_khalili_battle ===
# scene: battle
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
香油の店の前を通りかかったとき、奥から白いひげの男が出てきた。手に、細いガラスの棒を持っている。
# speaker: narrator
止める間もなかった。棒の先が、彼女の手首に、すっと触れた。
# speaker: eg_mahmoud
# unnamed
ジャスミン
# speaker: heroine
# reaction: heroine,surprised,sweat
えっ、あ、あの……
# speaker: narrator
返事を待たずに、反対の手首にもう一つ。最初の手首の少し上に、もう一つ。
# speaker: eg_mahmoud
# unnamed
白檀。それから、これは名前を言わない。当ててごらん
# speaker: heroine
# emotion: worried
いい匂い……です。でも、わたし、買うつもりじゃ——
# speaker: eg_mahmoud
# unnamed
三つとも入れた小瓶なら、千
# speaker: heroine
# emotion: worried
せ、千……。えっと、じゃあ、それで——
# speaker: enemy
# cutin: name
言い値で買う？　つまらない。……マフムードだ。この店の主人を、四十年やっている
# speaker: enemy
値切らない客は、話をしない客だ。話をしない客には、わたしも何も話さない
# speaker: heroine
# reaction: heroine,exasperated,question
話をするために、値切るんですか？
# speaker: enemy
値切りは会話だよ、お嬢さん。……まずは、足もとの話からだ。この市場の下に、何があるか知っているかね
-> quiz(1) ->
# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: enemy
    そう。カリフたちの墓だ。市場の名になった男が墓所を壊して、隊商宿を建てた
- else:
    # speaker: enemy
    カリフたちの墓だよ。市場の名になった男が墓所を壊して、隊商宿を建てた
}
# speaker: enemy
骨は、町の東のごみの丘へ捨てた——と伝わっている
# speaker: enemy
値切り合う客の足の下は、王たちの墓だ。だから、ここでは誰も偉くない
# speaker: heroine
# emotion: smile
怖い話なのか、楽しい話なのか、分からなくなってきました
# speaker: narrator
マフムードは声を上げて笑い、そばの棚を手のひらで叩いた。
# speaker: narrator
並んだ小瓶が、かすかに触れ合って鳴った。
# speaker: enemy
もう一つ聞こう。千年前、あんたはここで値切れたか
-> quiz(2) ->
# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: enemy
    そうだ。カリフのための宮殿の町。わたしらのような者は、門の外だった
- else:
    # speaker: enemy
    値切るどころか、入れなかった。カリフのための宮殿の町で、わたしらのような者は、門の外だった
}
# speaker: enemy
町が皆に開かれたのは、その後だ。開かれた町では、値切るのは権利だよ
# speaker: enemy
さあ、お嬢さん。権利を使いなさい。いくらなら買う？
# speaker: heroine
# emotion: worried
え、わたしが？　……えっと
# speaker: narrator
彼女は口を開きかけて、閉じた。手首の三つの匂いが、混ざって立ちのぼる。
# speaker: heroine
# emotion: worried
すみません。ちょっと……考えさせてください
# speaker: enemy
考えるなら、座る所がいる。疲れたら、あのカフェへ行くといい
# speaker: narrator
マフムードは、路地の先の古いカフェをあごで示した。店の外の路地まで、椅子が並んでいる。
-> quiz(3) ->
# background: eg_bg_cairo_khan_el_khalili
{ quiz_correct:
    # speaker: enemy
    そう。ノーベル賞をもらった作家も、あそこの椅子で考えた
- else:
    # speaker: enemy
    作家や学者だよ。ノーベル賞をもらった作家も、あそこの椅子で考えた
}
# speaker: enemy
あそこで決めてもいい。わたしは、待つのは得意だ。一人で店にいる昼は、長いからね
# speaker: narrator
彼女は自分の手首を、順に鼻に近づけた。ジャスミン。白檀。それから、名前を言われなかった一つ。
# speaker: narrator
三つ目のところで、手が止まった。
# speaker: heroine
# emotion: smile
……これ、好きかも。名前は、知らないけど
# speaker: enemy
名前で選ばない客は、久しぶりだ。……それだけを入れよう。一つの香りの小瓶なら、六百
# speaker: narrator
彼女は、こちらを見た。
* [「君の値段を、言ってみて」 # option: her_price]
    # money: -360
    # item: eg_cairo_perfume_vial
    # set: eg_cairo_haggled
    # speaker: narrator
    彼女は小さく息を吸って、マフムードに向き直った。
    # speaker: heroine
    # emotion: serious
    ……二百四十
    # speaker: enemy
    # reaction: enemy,exclamation
    二百四十！　泥棒の値段だ。……五百
    # speaker: heroine
    三百
    # speaker: enemy
    四百五十。これ以上下げたら、女房に店を追い出される
    # speaker: heroine
    ……三百五十
    # speaker: enemy
    # local_word: eg_cairo_word_khalas
    三百六十。ハラース
    # speaker: heroine
    # emotion: surprised
    ハラース……？
    # speaker: enemy
    決まり、ということだ。もう動かない
    # speaker: narrator
    # item_show: eg_cairo_perfume_vial
    マフムードは、彼女が選んだ一つの香りを、小さな瓶に詰めて差し出した。
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    値切っちゃった。……わたし、値切った
    # speaker: enemy
    会話だったよ。いい会話だった
* [「気に入ったなら、言い値でいいよ」 # option: asking_price]
    # money: -600
    # item: eg_cairo_perfume_vial
    # speaker: heroine
    ……ありがとう。でも、言うのは、わたしにさせて
    # speaker: heroine
    # emotion: serious
    六百で、お願いします
    # speaker: enemy
    # reaction: enemy,sigh
    つまらない。……つまらないが、自分の口で言ったな
    # speaker: narrator
    # item_show: eg_cairo_perfume_vial
    マフムードは小瓶を詰めると、棚から指の先ほどの瓶をもう一つ取って、袋に落とした。
    # speaker: enemy
    話をしなかった客への、話の代わりだ。中身は、わたしの好きな香り。名前は教えない
    # speaker: heroine
    # emotion: smile
    また、名前を言わない香り……
* [「買わなくても、いいんだよ」 # option: no_need]
    # set: eg_cairo_declined_perfume
    # speaker: heroine
    ……うん
    # speaker: narrator
    彼女は少し考えてから、マフムードに向き直った。
    # speaker: heroine
    # emotion: serious
    いまは、いいです。匂いは、もう覚えたので
    # speaker: enemy
    # reaction: enemy,exclamation
    断るのも会話だ。今日いちばんの会話だったかもしれない
    # speaker: enemy
    手首の分は、ただだ。持って帰りなさい
-
{
- battle_score == 3:
    # speaker: enemy
    市場の下も、昔の宮殿の町も、カフェの客も。あんたたちは、値切る前に、ちゃんとこの町を知っていた
- battle_score == 2:
    # speaker: enemy
    二つも当てたか。値切りなら、上出来の数だ
- else:
    # speaker: enemy
    知らないことは、値切れない。だから、また来なさい
}
# speaker: narrator
# leave: enemy
店を離れて振り返ると、マフムードはもう、次の通りがかりの手首を狙っていた。
# speaker: heroine
# emotion: smile
手首、まだ三つ混ざってる。……でも、どれが好きだったかは、ちゃんと分かる
-> END

// ───── 本筋の後の寄り道（路地のアフワのカリーム）。
// 「アフワ」はコーヒーとカフェの両方（文化 W18・S45）。ウンム・クルスームの毎月第一木曜の演奏会（S32）。曲名は出さない。
// シーシャは隣の卓の客だけ（彼女もカリームも吸わない）。出典は scenes/catalog.json。
=== eg_cairo_khan_ahwa ===
# scene: encounter
# title: 終わらない一曲
# at: visit cairo_khan_el_khalili
# priority: +1
# person: eg_karim
# background: eg_bg_cairo_khan_el_khalili
# speaker: narrator
# term: eg_term_ahwa
有名なカフェの前は、席が空くのを待つ人でいっぱいだった。一本入った路地に、小さなアフワがある。
# speaker: narrator
椅子が四つ、ラジオが一つ。隣の卓では、年配の客が水たばこの煙をゆっくり吐いていた。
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
* [Shai, please. # option: shai # translation: シャイ（お茶）をください。]
    # money: -150
    # speaker: narrator
    # local_word: eg_cairo_word_shai
    細いグラスのお茶が二つ来た。グラスの向こうの路地が、少し赤く見える。
* [Ahwa, please. # option: ahwa # translation: アフワ（コーヒー）をください。]
    # money: -150
    # speaker: narrator
    小さなカップのコーヒーが二つ来た。
    # speaker: heroine
    # emotion: smile
    お店の名前を注文したみたいで、ちょっと楽しい
* [Karkade, please. # option: karkade # translation: カルカデをください。]
    # money: -150
    # speaker: narrator
    赤いカルカデが二つ来た。
    { cond("seen eg_cairo_citadel_karkade"):
        # speaker: heroine
        # emotion: shy
        お城の坂の下で飲んだのと、同じ色。……乾杯は、しないけど
    }
* [Just some water, please. # option: water # translation: お水だけ、お願いします。]
    # speaker: eg_karim
    水は、ただです。ラジオも、ただです
    # speaker: narrator
    カリームは、水のグラスを二つ置いた。
-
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
# speaker: narrator
カリームは盆を抱えたまま、二人の話を黙って聞いていた。
{ cond("flag eg_cairo_haggled"):
    # speaker: heroine
    # emotion: happy
    さっきね、生まれて初めて値切ったの。香油の小瓶。……まだ、手が少しふるえてる
    # speaker: eg_karim
    つまり、今日は、初めての日、と
- else:
    { cond("flag eg_cairo_declined_perfume"):
        # speaker: heroine
        さっき、香油のお店で、いりません、って言えたの。自分で
        # speaker: eg_karim
        つまり、断れた日、と
    - else:
        # speaker: heroine
        市場の人たち、みんな話が長いね。でも、聞いてると時間を忘れる
        # speaker: eg_karim
        つまり、時間を忘れた日、と
    }
}
# speaker: heroine
# emotion: surprised
カリームさん、人の話をまとめるの、うまいね
# speaker: eg_karim
ここで聞いた話は、全部覚えています。言う相手がいないので
# speaker: heroine
カリームさんの話は？　自分の話も、聞いてみたい
# speaker: narrator
カリームは、盆を持ち直した。初めて、少し困った顔をした。
# speaker: eg_karim
ぼくの話は……誰も聞かないので、用意がありません。次に来るまでに、作っておきます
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
