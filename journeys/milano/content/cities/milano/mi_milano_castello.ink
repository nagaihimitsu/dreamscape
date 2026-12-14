INCLUDE modules.ink
-> DONE

// スフォルツェスコ城の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、通常戦と出会いの場面（バトルの後の「弦を一本、余らせて」）。

::: observation milano_castello_sforzesco
name: スフォルツェスコ城
description: 城の中庭で、父親が自分の鼻をかばっている。
image_asset: mi_milano_castello_courtyard_photo
clues: mi_milano_castello_bona_tower mi_milano_castello_public_courtyard mi_milano_castello_sala_asse mi_milano_castello_court_reception mi_milano_castello_pieta_hospital mi_milano_castello_pieta_rework
:::

::: clue mi_milano_castello_bona_tower
observation: milano_castello_sforzesco
kind: hotspot
title: 中庭に立つ高い塔
description: 中庭の写真では、煉瓦の壁から高い塔が突き出している。これはボーナ・ディ・サヴォイアの塔。防御を思わせる姿だけで城の歴史を決めつけず、宮廷の住まいや、後の博物館としての役割も合わせて考えたい。
:::

::: clue mi_milano_castello_public_courtyard
observation: milano_castello_sforzesco
kind: hotspot
title: 壁の内側を歩く人たち
description: 写真の中庭では、人が門や案内表示の間を行き交っている。かつての城は、現在は博物館や文化施設を収める場所でもある。建物の外形が残っていても、訪れる理由や使い方は変わってきた。
:::

::: clue mi_milano_castello_sala_asse
observation: milano_castello_sforzesco
kind: document
title: 壁から天井へ広がる木陰
description: アッセの間には、レオナルドによる枝や結び紐のあずまやのような装飾が、壁から天井へ広がる。本物の木を植えたのではなく、描かれた空間だ。この室内は中庭の写真には写っていないため、公式資料をもとにしたカードで確認する。
:::

::: clue mi_milano_castello_court_reception
observation: milano_castello_sforzesco
kind: document
title: 客を迎えるための絵
description: アッセの間は、スフォルツァ家が客や大使を迎える場だった。ルドヴィーコに招かれたレオナルドが装飾した部屋で、人と人が会っていた。絵の題材に加えて部屋の用途を見ると、宮廷と芸術のつながりがわかる。
:::

::: clue mi_milano_castello_pieta_hospital
observation: milano_castello_sforzesco
kind: document
title: 資料：ピエタの部屋の、前の姿
description: 城の美術館によると、ロンダニーニのピエタが置かれた展示室は、もとはスペイン病院で、病気の兵士もここで療養した。中庭の写真には写っていない。
:::

::: clue mi_milano_castello_pieta_rework
observation: milano_castello_sforzesco
kind: document
title: 資料：作り変え続けた像
description: 城の美術館によると、ミケランジェロは晩年の約十年、この像を繰り返し作り変えた。今の展示では、像の周りを歩いて多方向から見られる。
:::

::: person mi_milano_davide
name: ダヴィデ
title: 顔を取り戻したい父
description: 娘の作る粘土の自分が妙に気に入った。娘は飽きて次の顔を作りたい。
:::

// 観光案内。
=== mi_milano_castello_sforzesco_guide ===
# background: mi_milano_castello
# speaker: narrator
スフォルツェスコ城の中庭で、小さな女の子が父親の横顔をじっと見ている。父はくしゃみをこらえていた。
# speaker: heroine
絵のモデルかな
# speaker: narrator
子が手を開くと、粘土で作った親指ほどの頭が出てきた。
# speaker: narrator
父がくしゃみをした。驚いた子の指に力が入り、粘土の鼻がひしゃげた。
# speaker: player
今のはどっちが謝るんだろう
# speaker: heroine
# emotion: happy
わたしなら、くしゃみした顔のほうが欲しいです
->->

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== mi_milano_castello_01 ===
# scene
# title: 鼻がなくなる前に
# on_done: count milano_stories
# person: mi_milano_davide
# observe: milano_castello_sforzesco
-> mi_milano_castello_sforzesco_guide ->
-> observe ->
# background: mi_milano_castello
# speaker: mi_milano_davide
# introduce: mi_milano_davide
# reaction: heroine,smile
鼻だけ戻せないかな、鼻だけ。今の、俺の親父にそっくりだった
# speaker: narrator
娘は、鼻のひしゃげた粘土の頭に親指を入れ、もう一つ穴を開けた。
# speaker: mi_milano_castello_daughter
じゃあおじいちゃんの貯金箱
# speaker: heroine
# emotion: happy
それ、いくら貯まる？
# speaker: narrator
娘は自分の指先を見た。
# speaker: mi_milano_castello_daughter
砂なら
# speaker: mi_milano_davide
写真、一枚でよかったんだ。新しい顔を作るのは待ってくれよ
# speaker: narrator
城の展示に入るため、粘土は小箱にしまわれた。父だけが、閉じたふたを見ていた。

::: quiz mi_milano_castello_q1
difficulty: easy
question: 現在《ロンダニーニのピエタ》がある部屋を、かつて必要としたのは誰ですか。
answer: 宮廷演奏会を待つ楽師。
answer: 手当てが必要な兵士。
answer: 石の彫り方を学ぶ彫刻家。
correct: 2
hint: 今の展示室になる前の用途を考えよう。
right: 現在の展示室は旧スペイン病院で、病気の兵士もここで療養した。
wrong: ここで示されるかつての使用者は演奏者や彫刻学生ではない。 現在の展示室は旧スペイン病院で、病気の兵士もここで療養した。
:::

# background: mi_milano_castello
{ quiz_correct:
# speaker: mi_milano_davide
ここで以前、誰が横になってたのか。部屋の見え方が変わるな
- else:
# speaker: mi_milano_davide
城と聞くと偉い人ばかり浮かんだけど、ここに寝かされてたのは病気の兵士だった
}
# speaker: narrator
旧病院だった展示室の天井を見上げてから、娘は部屋の中ほどの石の像を見た。
# speaker: mi_milano_castello_daughter
寝てたら、天井がいちばんよく見えるね
# speaker: mi_milano_davide
父さんが入院してたときも、天井のしみの話ばっかりでな。俺は毎回、外の天気を教えてた
# speaker: heroine
しみの形、聞いたことあります？
# speaker: mi_milano_davide
……聞けばよかったな

::: quiz mi_milano_castello_q2
difficulty: medium
question: ミケランジェロが最後のピエタを制作する過程には、どんな特徴がありましたか。
answer: 何年もかけて形を変え続けた。
answer: 完成模型を変えずに写した。
answer: 病院のベッドごとに新しい像を彫った。
correct: 1
hint: 最終形の前にはどんな時間があっただろう。
right: 晩年の約十年間に繰り返し作り変えた彫刻だと城の美術館は説明する。
wrong: 固定模型の忠実な複製でも、病床ごとの連作でもない。 晩年の約十年間に繰り返し作り変えた彫刻だと城の美術館は説明する。
:::

# background: mi_milano_castello
{ quiz_correct:
# speaker: mi_milano_davide
作り直した時間も、今の形に入ってるんだな
- else:
# speaker: mi_milano_davide
ひと彫りであの形、じゃなかった。ミケランジェロだって晩年まで変え続けたんだ
}
# speaker: narrator
娘は一歩ずつ像のまわりを歩いた。父は動かない。いま立っている側から見た形が、気に入ったらしい。
# speaker: heroine
わたしは、こっちの横顔が好き。そっちからはどうですか？
# speaker: mi_milano_davide
ここから動いたら、好きだった形を忘れそうでね

::: quiz mi_milano_castello_q3
difficulty: easy
question: 現在のピエタの展示で、来館者にできることはどれですか。
answer: 作品本来の石の一部を手に取る。
answer: ベッドの上で像が回るのを見る。
answer: さまざまな方向から像を見る。
correct: 3
hint: 展示台の仕掛けより、見る人の位置に注目。
right: 現展示では像の周囲から多方向で見られる。正面の写真一枚だけがその姿とは限らない。
wrong: 原石に触れたり病床上で回転展示したりする説明はない。 現展示では像の周囲から多方向で見られる。正面の写真一枚だけがその姿とは限らない。
:::

# background: mi_milano_castello
{ quiz_correct:
# speaker: mi_milano_davide
横へ一歩行けば、同じ像がまた違う
- else:
# speaker: mi_milano_davide
俺が回れば、あの像の後ろも見えるのか。向きが一つだと思い込んでたよ
}
# speaker: narrator
中庭に戻ると、娘が小箱から粘土を出した。ダヴィデは、見ていた携帯を伏せた。
# speaker: mi_milano_davide
もう一度、俺が座る。次の顔に、親父がいたら教えてくれ
# speaker: narrator
娘は彼の眉を指で上げた。
# speaker: mi_milano_castello_daughter
笑わないで。かわいくなっちゃう
# speaker: mi_milano_davide
そこは似せてくれていいんだけど
# speaker: narrator
父が笑うたび、娘の作る眉が険しくなった。{heroine_name}は二人のそばを、そっと通り過ぎた。
-> END

// 出会いの場面「弦を一本、余らせて」（knot の名前 mi_milano_castello_pick が場面のID）。
// スフォルツェスコ城の訪問の本筋の後（# priority: +1）：城のバトルの結果を閉じた後。条件はない（城にはデートがないので「また今度」もない）。
// 青いピック（ドゥオモの「切れた三本目」でもらう）を持っていれば、ティノに渡すか、持っておく（どちらも完了）。
// 持っていなければ、聴く・尋ねる・通り過ぎる（どれも完了し、フラグ mi_milano_tino_needs_pick を立てる。後でピックをもらったら、フィナーレの前のダルセナで渡せる）。
// 城が砦から宮廷の住まいへ、今は博物館や図書館の入る場所になったことは scenes/catalog.json の出典。
=== mi_milano_castello_pick ===
# scene
# title: 弦を一本、余らせて
# at: scene mi_milano_castello_01
# priority: +1
# person: mi_milano_tino
# background: mi_milano_castello
# speaker: narrator
城の中庭の端で、少年が小さなギターを抱えていた。親指に絆創膏を巻き直しては、同じ和音を弾く。
# speaker: mi_milano_tino
# cutin: name
ここ、音が壁に当たって返ってくるんだ。家だと、隣の人が壁を叩き返してくるけど
# speaker: heroine
お城の中で練習していいの？
# speaker: mi_milano_tino
もとは砦で、そのあと宮廷の住まいだったんだって
# speaker: mi_milano_tino
今は博物館と図書館が入ってるから、中庭は誰でも歩ける。ぼくみたいなのでも
# speaker: narrator
開いたケースに、青い三角の跡だけが残っていた。
{ cond("item mi_milano_blue_pick held"):
    # speaker: heroine
    # item_out: mi_milano_blue_pick
    ……ノラさんのピック、あの跡と同じ形だ
    -> mi_milano_castello_pick_with_pick
- else:
    # speaker: heroine
    あの跡、何が入ってたんだろう。……聞きすぎかな
    -> mi_milano_castello_pick_without_pick
}

// ピックを持っているとき（渡す・一音を頼む・持っておく）。
=== mi_milano_castello_pick_with_pick ===
* [このピック、手に合いそう？ # option: give]
    # give: mi_milano_blue_pick mi_milano_tino
    # speaker: narrator
    ティノはピックを受け取り、弦を一本だけ弾いた。
    # speaker: mi_milano_tino
    うわ。自分の指だと、こんなに強く弾けなかった
    # speaker: narrator
    中庭の壁から、細く音が返ってきた。
    # speaker: heroine
    最初に鳴らしたのが一音なの、いいね
    -> END

* [これで一音弾いてくれる？ # option: ask]
    # give: mi_milano_blue_pick mi_milano_tino
    # speaker: mi_milano_tino
    曲じゃなくて一音なら、外しようがないね
    # speaker: narrator
    ティノはピックを受け取って構え、豪快に隣の弦をはじいた。本人がいちばん驚いた。
    # speaker: heroine
    いまのでお願いします。二回目は、違う音になっちゃうから
    # speaker: narrator
    ピックは、そのままティノの指に残った。
    -> END

* [今は自分で持っておくよ。 # option: keep]
    # speaker: narrator
    彼女はケースの青い跡に落ちた葉を払い、ティノに目で挨拶した。ピックは、まだ手元にある。
    # speaker: heroine
    渡すなら、あの子が欲しいって言ってからでもいいよね
    -> END

// ピックを持っていないとき（聴く・尋ねる・通り過ぎる）。どれも、後でダルセナで渡せるようにフラグを立てる。
=== mi_milano_castello_pick_without_pick ===
* [しばらく聴いていてもいい？ # option: listen]
    # set: mi_milano_tino_needs_pick
    # speaker: narrator
    少年は同じ和音を三回弾いた。三回目だけ、壁からの返事が少し遅れた。
    # speaker: mi_milano_tino
    今の、聞こえた？　お城が一拍おくれて弾くんだ
    # speaker: heroine
    聞こえた。……壁が相棒なんだね
    -> END

* [そのケース、何か入ってたの？ # option: wonder]
    # set: mi_milano_tino_needs_pick
    # speaker: mi_milano_tino
    青いピック。ドゥオモの前で弾いてる人にもらったんだけど、どこかに落とした。親指でも弾けるし
    # speaker: narrator
    絆創膏の下の親指は、少し赤かった。
    # speaker: heroine
    ……そっか。見かけたら、覚えておくね
    -> END

* [邪魔しないでおこう。 # option: pass]
    # set: mi_milano_tino_needs_pick
    # speaker: narrator
    二人は中庭の反対側を回った。背中のほうで、和音が一つ、壁に当たって返ってきた。
    -> END
