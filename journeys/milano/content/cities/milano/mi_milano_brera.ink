INCLUDE modules.ink
-> DONE

// ブレラ絵画館の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、特殊戦C、出会いの場面とデート。

::: observation milano_brera_case
name: ブレラ絵画館
description: ブレラで衣装係と演出家が、同じ布の端を持っている。
image_asset: mi_milano_brera_courtyard_case_photo
clues: mi_milano_brera_original_altar mi_milano_brera_collection_transfer mi_milano_brera_distributed_panels mi_milano_brera_collection_origins mi_milano_brera_mantegna_purchase mi_milano_brera_colours mi_milano_brera_show mi_milano_brera_view mi_milano_brera_legacy
:::

::: clue mi_milano_brera_original_altar
observation: milano_brera_case
kind: document
title: 記録１：カメリーノの祭壇
description: クリヴェッリのカメリーノ祭壇画は、もともとカメリーノのサン・ドメニコ教会の主祭壇に置かれていた。ブレラ宮殿中庭の写真に、この絵は写っていない。
:::

::: clue mi_milano_brera_collection_transfer
observation: milano_brera_case
kind: document
title: 記録２：ミラノへ届いた箱
description: 公式の作品解説によると、カメリーノの祭壇画は1811年にブレラへ届いた。ナポレオン政権下、委員は各地の絵を学生が学べる収集を目指し、マルケの教会などから作品を徴発した。
:::

::: clue mi_milano_brera_distributed_panels
observation: milano_brera_case
kind: document
title: 別々の場所に残る板絵
description: 作品解説では、三つの主要画面はブレラに残り、上部の三点は取引を経てフランクフルトとベルンに分かれたと説明される。中庭の写真からは板絵の細部を確かめられない。
:::

::: clue mi_milano_brera_collection_origins
observation: milano_brera_case
kind: document
title: 別の収集：絵画館の始まり
description: ブレラ絵画館は1809年に正式に設立された。その前にも、学校の学生が作品を学べるよう収集があった。この一般的な沿革だけでは、個別の作品の元の場所はわからない。
:::

::: clue mi_milano_brera_mantegna_purchase
observation: milano_brera_case
kind: document
title: 別の作品：ローマから来た絵
description: 公式解説によると、マンテーニャの《死せるキリスト》はボッシがローマの美術商のもとで見つけ、1824年にブレラに入った。カメリーノの祭壇画とは別の作品。
:::

::: clue mi_milano_brera_colours
observation: milano_brera_case
kind: document
title: 画面の内側・衣装
description: 美術館は赤と緑、青と白などの衣装の配色を、イタリアとフランスの旗への暗示と解説している。
:::

::: clue mi_milano_brera_show
observation: milano_brera_case
kind: document
title: 画面の外側・最初の観客
description: 1859年、統一運動の進展を祝うブレラの展覧会で《接吻》が発表された。
:::

::: clue mi_milano_brera_view
observation: milano_brera_case
kind: document
title: 別作品の視点
description: マンテーニャ《死せるキリスト》では身体の短縮表現が鑑賞者を場面に引き込む。
:::

::: clue mi_milano_brera_legacy
observation: milano_brera_case
kind: document
title: 収蔵のきっかけ
description: 《接吻》は発注者の遺贈で1886年に絵画館の所蔵になった。これは公開当時とは別の出来事。
:::

::: person mi_milano_mina
name: ミーナ
title: 衣装を一色にしたい演出家
description: 弟と小劇場を切り盛りする。遠くの客にも別れが伝わる衣装を選びたい。
:::

// 観光案内。
=== mi_milano_brera_case_guide ===
# background: mi_milano_brera_case
# speaker: narrator
ブレラ宮殿の中庭で、赤と青の布を肩にかけた男が歩幅を測っていた。四歩で立ち止まり、一歩だけ戻る。
# speaker: heroine
道に迷ってるんだったら、ずいぶん小さい範囲ですね
# speaker: narrator
そばで見ていた女が、男の肩の布の一方を引いた。
# speaker: mi_milano_brera_woman
その三歩で、客はあんたを忘れるのよ
# speaker: narrator
二人はこちらを見ず、そのまま絵画館へ入った。
->->

// ───── 特殊戦C（証拠連結）。1本の流れ（「::: quiz」の欄でクイズ）。主張は手伝いの knot mi_milano_brera_c01_claim（knot の名前＋_claim）。
=== mi_milano_brera_c01 ===
# scene
# title: 青い布をほどくまで
# person: mi_milano_mina
# observe: milano_brera_case
-> mi_milano_brera_case_guide ->
-> observe ->
# background: mi_milano_brera_date
# speaker: narrator
《接吻》の前に、赤と青の布を肩にかけた二人がいた。中庭で歩幅を測っていた男女だ。
# speaker: mi_milano_mina
# introduce: mi_milano_mina
舞台が暗いの。青い布は沈む。別れの場面は真っ赤一色。客席の後ろまで見える
# speaker: narrator
話しているのは姉のほうだ。隣の弟は、借り物の青い布を畳もうとしなかった。
# speaker: narrator
姉弟の前には、ハイエツの《接吻》がある。
# speaker: heroine
弟さんは、どういう色にしたいんです？
# speaker: mi_milano_brera_brother
俺、衣装係なのに聞かれたの、今日それが初めてです
# speaker: mi_milano_mina
# reaction: heroine,serious
時間がない。最後列の客が何を拾うか、絵に聞きに来たの
# speaker: narrator
姉は《接吻》の前を離れ、マンテーニャの絵のほうへ歩いた。弟も布を抱えてついていく。

::: quiz mi_milano_brera_c_q1
difficulty: easy
question: マンテーニャの《死せるキリスト》で、見る人を近くへ引き込む表現は何ですか。
answer: 遠くまで続く長い行列。
answer: 身体の長さに沿って見通す極端な構図。
answer: 嘆く人々の隣に描かれた鑑賞者の肖像。
correct: 2
hint: 身体と鑑賞者の立つ場所の関係を考えよう。
right: 館は極端な短縮法が見る人を場面の中心へ引き込むと解説する。
wrong: 奥へ続く行列でも、鑑賞者を画中に描き込む手法でもない。 館は極端な短縮法が見る人を場面の中心へ引き込むと解説する。
:::

# background: mi_milano_brera_date
{ quiz_correct:
# speaker: mi_milano_mina
見る位置で、布の色より強く人を引き寄せられるのね
- else:
# speaker: mi_milano_mina
ずらっと奥に続く感じとは逆ね。身体を足もとから見通すから、むしろこちらへ迫る
}
# speaker: narrator
マンテーニャの絵の前で、姉弟は少し立ち止まった。近づいて見えるのは、赤く目立つからではなかった。
# speaker: mi_milano_mina
そうか、客の立つ位置まで絵に決められるのか
# speaker: player
舞台なら、見る向きは選べますね
# speaker: narrator
弟は布を胸に当てたまま《接吻》へ戻った。

::: quiz mi_milano_brera_c_q2
difficulty: medium
question: 1859年のブレラの展覧会は何を祝うものでしたか。
answer: 中世ミラノの王家の結婚。
answer: オペラシーズンの開幕。
answer: イタリア統一をめぐる闘いの進展。
correct: 3
hint: 画中の衣装が属する時代と、絵を見た人々の時代は違う。
right: 独立戦争と統一運動の進展を祝う展覧会に《接吻》が出品された。
wrong: 中世風の衣装は王家の結婚の証拠ではなく、この展覧会もオペラ行事ではない。 独立戦争と統一運動の進展を祝う展覧会に《接吻》が出品された。
:::

# background: mi_milano_brera_date
{ quiz_correct:
# speaker: mi_milano_mina
お客さんも、自分の時代と一緒に絵を見てたんだ
- else:
# speaker: mi_milano_mina
中世の二人に見えても、それを見たのは統一の闘いの進展を祝う人々。そこを取り違えてた
}
# speaker: mi_milano_mina
昔のお客さんが、この二人を見て恋の話をした。そこまでは私にも見える。その先は？
# speaker: heroine
絵の中にあるものと、その外で起きてたこと。両方持ってきます
-> mi_milano_brera_c01_claim ->
# background: mi_milano_brera_case
# speaker: heroine
布だけ見て分かることと、当時の人だから分かったこと。分けてからつなげよう
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: mi_milano_brera_date
    # speaker: mi_milano_mina
    片方だけでは、色選びを政治の話につなげられない。何が見えるかと、誰がいつ見たか。それぞれ知りたい
    -> stop
}
# background: mi_milano_brera_date
# speaker: heroine
二国の旗を思わせる衣装と、統一をめぐる闘いを祝った展覧会
# speaker: heroine
組み合わせれば、抱き合う二人を見ながら当時の国のことも考えられます

::: quiz mi_milano_brera_c_q3
difficulty: easy
question: 《接吻》の衣装と最初の公開時の事情を結び付けると、どんな読みができますか。
answer: 二人の恋に愛国的な意味も重なっている。
answer: 二人はオペラ衣装を着た歌手である。
answer: 恋人たちは一つの軍隊の制服を示している。
correct: 1
hint: 画面の色と、それを見た人の時代を重ねよう。
right: 館の解説では衣装にイタリアとフランスの旗の色が重なり、当時の人は恋とともに愛国的な意味も受け取った。
wrong: 衣装を役者の配役や単一の軍の制服と断定する根拠は二資料にない。 館の解説では衣装にイタリアとフランスの旗の色が重なり、当時の人は恋とともに愛国的な意味も受け取った。
:::

# background: mi_milano_brera_date
{ quiz_correct:
# speaker: mi_milano_mina
二枚を重ねると、この青から聞こえる話が増える
- else:
# speaker: mi_milano_mina
国旗を思わせる色を、当時のお客は見た。恋の場面で、国のことまで思えたのね
}
# speaker: narrator
弟は布を肩から外し、向かい合う姉の腕にその端をかぶせた。片足だけ先に出口へ向けている。
# speaker: mi_milano_mina
……そっちへ行くんだ
# speaker: mi_milano_brera_brother
うん。今、最後列の人にも分かった？
# speaker: mi_milano_mina
色は残す。別れを見せるのは、あんたのその足に任せる
# speaker: narrator
弟が歩き出し、姉だけが布を持ったまま残った。稽古の続きだと分かるまで、{heroine_name}も少し息を止めた。
-> END

=== mi_milano_brera_c01_claim ===
# background: mi_milano_brera_date
# speaker: mi_milano_mina
この衣装の色が、どうして二人だけの事情より大きな話になる？　画面の中と外から一枚ずつ、根拠を借りたい
->->

// 出会いの場面「モデルは五秒」（knot の名前 mi_milano_brera_sitter が場面のID）。
// ブレラ絵画館の観察で「進む」を押した後（# at: observe と # priority: の番号の順）に始まり、終わると観察に戻る。条件はない。どの選択肢でも完了する。
// 絵画館の絵が、正式な設立の前から美術学校の学生が学べるように集められたことは scenes/catalog.json の出典。
// 観察の後に流れるので、推理クイズの答え（《接吻》の衣装と1859年の展覧会、マンテーニャの視点）には触れない。
=== mi_milano_brera_sitter ===
# scene
# title: モデルは五秒
# at: observe milano_brera_case
# priority: +1
# person: mi_milano_brera_student
# background: mi_milano_brera_case
# speaker: narrator
ブレラ宮殿の中庭で、画板を抱えた学生がこちらに声をかけた。柱の陰にも、座り込んで描いている学生が何人かいる。
# speaker: mi_milano_brera_student
# cutin: name
五秒だけモデル、お願いしていいですか。動き出す直前の膝が、どうしても描けなくて
# speaker: heroine
みんな、ここで描いてるんだね
# speaker: mi_milano_brera_student
ここの絵画館の絵、もとは美術学校の学生が見て学べるように集められたんです。絵画館として開く前から
# speaker: mi_milano_brera_student
だから僕ら、ここに来ると、ちょっとだけ自分の分もある気がして
# speaker: heroine
五秒なら。……あ、わたし、もう動くつもりで膝を固めちゃった

* [出ていく直前の役をやるよ。 # option: pose]
    # speaker: narrator
    こちらが一歩を宙に止めると、学生は鉛筆を下ろした。
    # speaker: mi_milano_brera_student
    もう残る人の膝です。帰っていいですよ
    # speaker: narrator
    歩き出した瞬間だけ、鉛筆が動いた。
    -> END

* [五秒数えるよ。 # option: count]
    # speaker: narrator
    五、と言ったところで、彼女は肩を下ろした。
    # speaker: mi_milano_brera_student
    その後の六秒目、いまの膝です
    # speaker: heroine
    延長は一度だけですよ
    -> END

* [絵には入らないでおきます。 # option: decline]
    # speaker: narrator
    学生はすぐ画板を閉じた。
    # speaker: mi_milano_brera_student
    了解。今日いちばん早く立ち去れそうな膝だったから、惜しいけど
    # speaker: heroine
    断ったあとの足が、いちばん描きたい足だったんだ
    -> END

::: memory mi_milano_memory_brera_date_01
title: 振り返る前のひとこと
description: 絵の前で別れの挨拶を考えた。
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。
=== mi_milano_brera_date_01 ===
# scene
# title: 振り返る前のひとこと
# when: done mi_milano_last_supper_01
# on_done: count dates
# background: mi_milano_brera_date
# speaker: narrator
ブレラの《接吻》の前。彼女は抱き合う二人を見て、片手を自分の背中へ回した。
# speaker: heroine
二人の足元、片方だけ階段にかかってる。先に行ってしまいそうで気になる
# emotion: serious
この後にひとことだけ言えるとして。「気をつけて」と「行かないで」、どっちがその人のためになるんだろ
# speaker: player
二つとも言うのは？
# speaker: heroine
わたし、たぶん長く話すと最後を「じゃあね」でごまかす
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
絵を見る人が動くまで、彼女は隣を一歩あけた。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
彼女はこちらの肩のすぐ横から、画面の端を指した。
}

* [「行かないで、と言ってみて」 # option: first_bold]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        今日は言ってみるだけでも重いな。絵の二人に借りておく
    - else:
        # speaker: heroine
        行かないで。……あ、言ったほうが、ちゃんと送り出せそう
    }
    -> join_1

* [「黙って見送るのもありかな」 # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        それを選べる人は強いね。わたしは、今日は何か言いたい
    - else:
        # speaker: heroine
        うん。でもわたしは、何も言わなかった日のことばかり覚えてる
    }
    -> join_1

* [「じゃあね、にも続きがあるよ」 # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        本当は続いてほしいときほど、軽く聞こえちゃう気がする
    - else:
        # speaker: heroine
        次がある言い方だもんね。それなら、少し好きかも
    }
    -> join_1

= join_1
# speaker: narrator
衣装の色に国旗を読む人もいるという。絵の二人には街の事情もあったのかも、と彼女はつぶやいた。
# speaker: heroine
理由をみんな知ったら、言える言葉が増えるかな。それとも減る？

* [「僕なら、聞いてから決めたい」 # option: second_attentive]
    # profile: attentive
    # memory: mi_milano_memory_brera_date_01
    { romance_result == "negative":
        # speaker: heroine
        答えるまで待たせるのも難しいよね。聞かれなくても言えるようになりたい
    - else:
        # speaker: heroine
        わたしもそうしてほしい。事情があるなら、遠回りでも聞いて
    }
    -> join_2

* [「一言なら「またね」にする」 # option: second_honest]
    # profile: honest
    # memory: mi_milano_memory_brera_date_01
    { romance_result == "negative":
        # speaker: heroine
        「またね」って約束かな。わたしはたまに、軽く言われると迷う
    - else:
        # speaker: heroine
        いい。短いのに、もう一回分ある
    }
    -> join_2

* [「次に会った時の一言も予約する」 # option: second_playful]
    # profile: playful
    # memory: mi_milano_memory_brera_date_01
    { romance_result == "negative":
        # speaker: heroine
        予約すると、違う言葉が出た日に困るよ。空けておきたい
    - else:
        # speaker: heroine
        じゃあわたしから。「遅い」。待ってたって伝わるでしょ
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
台詞を選び終えたこちらの口元を、彼女がそっと見た。
}
# speaker: narrator
次の絵に移るとき、彼女は《接吻》にだけ聞こえる声で「じゃあね」と言った。
-> END
