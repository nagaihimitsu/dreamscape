INCLUDE modules.ink
-> DONE

// ガッレリアの場所のファイル。
// 観光案内、通常戦、道中交流と会話、デート（告白を除く特別なデートも、地図の出来事がガッレリアにある）。
// 訪問の流れ（案内・観察・バトルはバトルの場面の中。段階3b）：案内 → 観察 → 「回らない願掛け」 → 「券を一枚」 → バトル → 「リナの紋章室」。
// 観察の後の場面は、終わると次の場面か観察へ戻る。

::: observation milano_galleria_vittorio_emanuele_ii
name: ヴィットーリオ・エマヌエーレ2世のガッレリア
description: 二人の後ろで、見知らぬ人が同じ動きを繰り返している。
image_asset: mi_milano_galleria_photo
clues: mi_milano_galleria_roof_light mi_milano_galleria_bull_card mi_milano_galleria_shopfronts mi_milano_galleria_city_link
:::

::: clue mi_milano_galleria_roof_light
observation: milano_galleria_vittorio_emanuele_ii
kind: hotspot
title: 空を区切る細い線
description: 頭上の明るい面はガラス、それを区切る骨組みは鉄。華やかな壁の装飾から視線を上げると、光を取り込みながら通路を覆う構造が見える。
:::

::: clue mi_milano_galleria_bull_card
observation: milano_galleria_vittorio_emanuele_ii
kind: document
title: 資料：雄牛の出身地
description: 床の雄牛はトリノの紋章。この写真では雄牛の細部は確認できないため、資料カードで紹介する。雄牛の上で回ると幸運が来るという言い伝えもあるが、その効き目が確認された史実ではない。
:::

::: clue mi_milano_galleria_shopfronts
observation: milano_galleria_vittorio_emanuele_ii
kind: hotspot
title: 椅子が道へ向く
description: 通路の両側には店やカフェ。写真の店先には椅子も見える。買い物だけでなく、一杯を飲みながら街を眺める時間も、この通りの風景に加わっている。
:::

::: clue mi_milano_galleria_city_link
observation: milano_galleria_vittorio_emanuele_ii
kind: hotspot
title: 店の先にも続く道
description: 中央の通路は店舗の入口だけで終わらない。ガッレリアはドゥオモ広場とスカラ広場をつなぐ屋根付きの道でもある。写真で見える通路の先を、街の動線としてたどってみよう。
:::

::: person mi_milano_sandro
name: サンドロ
title: 笑顔を借りる広告屋
description: ガッレリアを背景に商品の撮影をする。通行人の都合より、次の注文を優先する。
:::

// 観光案内。
=== mi_milano_galleria_vittorio_emanuele_ii_guide ===
# background: mi_milano_galleria
# speaker: narrator
ガッレリアのガラス屋根に、靴の音がいくつも返る。{heroine_name}が十秒録る間、こちらは息まで止めていた。
# speaker: heroine
# emotion: smile
そんなに頑張らなくても。息くらい、入っていいですよ
# speaker: player
じゃあ、息もミラノの音ってことで
# speaker: narrator
目の前を通った赤い鞄が、引き返してもう一度同じ速さで通った。
# speaker: heroine
今の、巻き戻したのわたしじゃないよね
->->

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== mi_milano_galleria_01 ===
# scene
# title: そこ、映っています
# on_done: count milano_stories
# person: mi_milano_sandro
# observe: milano_galleria_vittorio_emanuele_ii
-> mi_milano_galleria_vittorio_emanuele_ii_guide ->
-> observe ->
# background: mi_milano_galleria
# speaker: mi_milano_sandro
# introduce: mi_milano_sandro
# reaction: heroine,serious
そのまま、そのまま。今度は初めて会った感じで、こっちに笑って
# speaker: heroine
初めて会ったんですけど
# speaker: narrator
男は足もとのケースから香水瓶を取り、二人の顔に重ねて画面を確認した。
# speaker: narrator
赤い鞄の女は、さっきから三度目の往復に入っている。
# speaker: mi_milano_sandro
瓶だけじゃ客は買わない。後ろに恋人がいれば、続きが気になる
# speaker: player
誰が撮っていいって？
# speaker: mi_milano_sandro
ガッレリアを歩いてて、背景になるなって方が難しいよ

::: quiz mi_milano_galleria_q1
difficulty: easy
question: この屋根付き通路では、どの場所の間を歩けますか。
answer: 城から旧港まで。
answer: ドゥオモからスカラ座まで。
answer: ブレラから旧食堂まで。
correct: 2
hint: 一方の出口では教会に、もう一方では舞台芸術に出合う。
right: ガッレリアは大聖堂側とスカラ座側をつなぐ。店に用がなくても、人がここを通る理由がある。
wrong: 城と港、ブレラと旧食堂はこの通路の両端ではない。 ガッレリアは大聖堂側とスカラ座側をつなぐ。店に用がなくても、人がここを通る理由がある。
:::

# background: mi_milano_galleria
{ quiz_correct:
# speaker: heroine
二つの出口の用事は違っても、途中まで同じ道なんだ
- else:
# speaker: heroine
ここをまっすぐ行った人、買い物じゃなくてスカラ座に用があったのかも
}
# speaker: heroine
通り抜ける道で待っていれば、人はそりゃ映ります。でも、この人の顔はあなたの商品じゃないです
# speaker: mi_milano_sandro
# reaction: heroine,worried
君の手にも録音機があるけどね
# speaker: narrator
彼女の親指が止まった。再生すると、鞄の女が息を切らして値段を交渉する声まで入っていた。
# speaker: heroine
# emotion: serious
……ほんとだ。これはわたしが消します

::: quiz mi_milano_galleria_q2
difficulty: medium
question: なぜガッレリアを街の客間と呼ぶのでしょう。
answer: 人々がそこで会い、時間を過ごすから。
answer: 画家が肖像を描くために借りるから。
answer: かつて家具だけを売っていたから。
correct: 1
hint: drawing room は家の中で人を迎える部屋。
right: 立ち話や散策、食事を楽しむ場所として街の暮らしに組み込まれている。
wrong: drawing の一語から画室を連想する読みや、家具販売に限定する説明では、愛称を説明できない。 立ち話や散策、食事を楽しむ場所として街の暮らしに組み込まれている。
:::

# background: mi_milano_galleria
{ quiz_correct:
# speaker: heroine
座らなくても、ここが誰かの客間になるのか
- else:
# speaker: heroine
客間って呼ぶの、立ち話をしてるあの二人を見ると分かる気がする
}
# speaker: narrator
彼女は削除を押し、今度はレンズの前に立った。
# speaker: mi_milano_sandro
いい顔。そのまま香水持って
# speaker: heroine
持ちません。今撮ってるぶんを見せてください
# speaker: narrator
サンドロは画面を胸に伏せ、床のモザイクへ顎をしゃくった。雄牛の上で、また誰かがかかとで回っている。
# speaker: mi_milano_sandro
次はあれだ。「ミラノの幸運の香り」。回る人と、この街の牛。説明いらずだろ
# speaker: mi_milano_galleria_bag_woman
その牛、ほんとにミラノの牛？

::: quiz mi_milano_galleria_bull_city
difficulty: easy
question: ガッレリアの雄牛のモザイクが表す都市はどこ？
answer: ミラノ。
answer: ヴェネツィア。
answer: トリノ。
correct: 3
hint: 観察の資料『雄牛の出身地』を思い出そう。
right: 雄牛はトリノの紋章。ミラノの床で、別の街の印の上に人が集まっている。
wrong: 床がある都市はミラノ。描かれた雄牛が表す都市はトリノで、ヴェネツィアでもない。
:::

# background: mi_milano_galleria
{ quiz_correct:
# speaker: heroine
ミラノの真ん中で、みんなトリノの牛の上を回ってたんだ
# speaker: heroine
よその街の印に、ここの人が願掛けしてる。わたし、そういうの好きです
- else:
# speaker: heroine
ミラノの床でも、雄牛はトリノの印。「この街の牛」じゃなかったんですね
}
# speaker: mi_milano_sandro
……コピーは書き直しだ。「よその街の幸運」じゃ、香水は売れない
# speaker: narrator
伏せた画面の端に、鞄の女が手を差し入れた。
# speaker: mi_milano_galleria_bag_woman
私にも
# speaker: narrator
三人に画面を囲まれて、男は二人の映ったテイクを消した。鞄の女は、自分の分の出演料を受け取るまで引かなかった。
# speaker: mi_milano_sandro
次は人形でやるよ。あれは時間単価が安い
# speaker: narrator
ケースにしまった瓶をもう一度出して、男は自分の顔の前に置いた。
# speaker: heroine
……わたし、記録してる側は景色に入ってないと思ってた
# speaker: player
消すとき、手が止まったね
# speaker: heroine
うん。いい音だったから。そこが一番いやだった
-> END

// 道中交流「回らない願掛け」（knot の名前 mi_milano_galleria_fortune が交流のID。2026-11-13 に 1場面1ファイル・encounters/catalog.json から移した）。
// ガッレリアの観察で「進む」を押した後（# at: observe と # priority: の番号の順）に始まり、終わると観察に戻る。どの選択肢でも完了する（「また今度」はない）。
// 観察を開き直すと、また会える（# repeat: always。前のカタログと同じ）。
// 雄牛がどこの紋章かは言わない（観察の資料と、バトルの第3問の答え）。言い伝えは言い伝えとして言う（出典は scenes/catalog.json）。
=== mi_milano_galleria_fortune ===
# scene
# title: 回らない願掛け
# at: observe milano_galleria_vittorio_emanuele_ii
# priority: +1
# repeat: always
# person: mi_milano_galleria_boy
# person: mi_milano_galleria_mother
# background: mi_milano_galleria
# speaker: narrator
ガッレリアの真ん中の床、雄牛のモザイクの前で、少年が靴を脱いでいる。母親が、片足立ちの彼の肩を支えた。
# speaker: mi_milano_galleria_boy
# cutin: name
かかとで回るといいことがあるんでしょ。僕の靴、昨日買ったばっかり。靴だけ良くなったら困る
# speaker: mi_milano_galleria_mother
# cutin: name
そういう言い伝えなの。雄牛の上で、かかとで一回転。効いたかどうかは、誰も確かめてないけどね
# speaker: heroine
ちょっと回ってみたいな……。でも、靴下で回るの、怖くない？

* [回数を数えるよ。 # option: believe]
    # speaker: narrator
    少年は靴を履き直し、かかとで一周だけして、自分で拍手した。
    # speaker: mi_milano_galleria_boy
    一回でやめとく。残りは明日の僕の分
    # speaker: heroine
    いいね。使い切らない運
    -> END

* [運は自分で作りたいな。 # option: doubt]
    # speaker: mi_milano_galleria_mother
    なら、この子が転ばないように一歩あけて。いいこと一個、もうできた
    # speaker: heroine
    いまの一歩、けっこういいご利益ですね
    -> END

* [雄牛はそっとしておくよ。 # option: leave]
    # speaker: mi_milano_galleria_boy
    牛にも休み時間いるもんね
    # speaker: narrator
    少年は靴紐を結び直し、順番を後ろの人へ譲った。
    # speaker: heroine
    ……ほんとは、わたしもちょっと回ってみたかった。次に来たときにしよう
    -> END

// 会話「券を一枚」（knot の名前 mi_milano_galleria_ticket_gift）。願掛けを終えた後、同じ観察から「進む」で始まる。
// 少年の母親が、リナの紋章室の展示券をくれる（くじではなく、子どもの相手をしてくれた人へのお礼。どの選択肢の後でも同じ）。
// 券はバトルの後の「リナの紋章室」（mi_milano_galleria_print）で使う。今の版のセーブで願掛けを終えている人は、この会話に会わずに券を持たない（リナの見本と実演の道がある）。
=== mi_milano_galleria_ticket_gift ===
# scene
# at: observe milano_galleria_vittorio_emanuele_ii
# priority: +2
# when: done mi_milano_galleria_fortune
# person: mi_milano_galleria_mother
# on_done: item mi_milano_galleria_ticket
# sources: none
# background: mi_milano_galleria
# speaker: narrator
柱のそばで、少年の母親が財布から細長い紙を一枚抜いた。
# speaker: mi_milano_galleria_mother
これ、リナの紋章室の券。手回しの版画の出店でね、この子の相手をしてくれた人に渡してって、何枚か預かってるの
# speaker: heroine
わたしたち、靴の話をしてただけですよ？
# speaker: mi_milano_galleria_mother
この子、知らない人とは靴の話しかしないの。それを最後まで聞いてくれたら、十分
# speaker: narrator
# item_show: mi_milano_galleria_ticket
受け取った券の角には、切り込みが一つだけ入っていた。
-> END

// 道中交流「リナの紋章室」（knot の名前 mi_milano_galleria_print が交流のID。2026-11-13 の改稿で「券を一枚、手の中へ」（galleria_ticket_press）をまとめた）。
// ガッレリアの場所（milano_galleria）の本筋の後（# priority: +1）：ガッレリアのバトルの結果を閉じた後と、ガッレリアのデートの後に始まる。願掛けを見た後だけ。
// 券（願掛けの後の会話でもらう）を持っていれば、刷る版を選ぶ：雄牛・屋根・列の少年に譲る（くじの代わりの「候補から選ぶ」。どれも正誤はない）。
// 券がなければ（今の版のセーブで願掛けを終えた人も）、見本を見るか、4ユーロで実演。どちらの道にも「また今度」があり、同じ場所の後の時点（デートの後）にまた会える。
// リナの出店はゲームの中の作り物（本文で実在の店と思わせない）。雄牛がトリノの紋章であること、屋根が鉄とガラスであることは scenes/catalog.json の出典。
// バトルの直後でもデートの後でも読めるように、直前の出来事を前提にしない。
=== mi_milano_galleria_print ===
# scene
# title: リナの紋章室
# at: place milano_galleria
# priority: +1
# when: seen mi_milano_galleria_fortune
# person: mi_milano_rina
# background: mi_milano_galleria
# speaker: narrator
柱の陰に、折り畳みの台が一つ。手回しのプレス機の横で、刷り上がった紙が洗濯ばさみに吊られて揺れている。
# speaker: mi_milano_rina
# cutin: name
紋章室へようこそ。部屋って言っても、この台一つだけどね
# speaker: narrator
吊られた一枚は、床のモザイクと同じ雄牛だった。
# speaker: mi_milano_rina
床の雄牛は、トリノの紋章。ミラノの真ん中に、よその街の牛がいる。私はそういう物を刷るのが好きなの
{ cond("item mi_milano_galleria_ticket held"):
    # speaker: mi_milano_rina
    # item_out: mi_milano_galleria_ticket
    その券、使う？　切り込みを入れる代わりに、好きな版で一枚刷ってあげる
    # speaker: narrator
    台の上の版は二つ。雄牛のほかに、細い線を格子に組んだ版がある。ガラスの面を、鉄の骨が区切っている。頭の上の屋根と同じ形だ。
    # speaker: heroine
    わたしなら屋根かな。床ばっかり見てたから、上のあの線に気づくの、遅くなっちゃった
    # speaker: narrator
    台の前には、短い列ができていた。
    # speaker: narrator
    その一番後ろで、雄牛の前で靴を脱いでいた少年が、券を持たずにつま先立ちしている。
- else:
    # speaker: mi_milano_rina
    見本はただ。実演は一回四ユーロ。紙が出るまで、私が何を刷ったか当てた顔をしないでね
}

* [雄牛でお願いします。 # option: bull]
    # use: mi_milano_galleria_ticket
    # speaker: narrator
    ハンドルを半回転。紙をはがすと、雄牛の腹がいちばん濃く出ていた。
    # speaker: heroine
    床では踏まれてる牛が、紙の上だと胸を張ってる。……うん、こっちも好き
    -> END

* [屋根でお願いします。 # option: roof]
    # use: mi_milano_galleria_ticket
    # speaker: narrator
    刷り上がった紙の上で、細い線が交差していた。リナが光にかざすと、線の間だけが白く抜ける。
    # speaker: heroine
    # emotion: happy
    わたしの言ったの、聞いてたんだ。……これなら、見上げなくても持って帰れるね
    -> END

* [あの子に自分で刷らせてあげて。 # option: boy]
    # give: mi_milano_galleria_ticket mi_milano_galleria_boy
    # speaker: narrator
    少年は券を両手で受け取り、ハンドルに体ごとぶら下がった。出てきた雄牛は、角が片方かすれていた。
    # speaker: mi_milano_galleria_boy
    これ、僕の。一回しか回してないから
    # speaker: heroine
    わたしも一枚ほしかったけど……あの顔は、刷っても出ないもんね
    -> END

* [見本を見てもいい？ # option: sample]
    # requires: not item mi_milano_galleria_ticket held
    # speaker: narrator
    見本には同じ牛が三頭並ぶ。端の一頭だけに、リナの指の跡がついていた。
    # speaker: mi_milano_rina
    それ、いちばん先に売れかけたの。私の指をどこに飾る気か、ちょっと聞きたかった
    # speaker: heroine
    わたしも、その一頭から見ました
    -> END

* [刷りたてを見せてください。 # option: pay]
    # requires: not item mi_milano_galleria_ticket held
    # money: -4
    # speaker: narrator
    リナは版に薄く色を引いた。出てきた牛の片角だけ、インクが足りない。
    # speaker: mi_milano_rina
    角がないのも一回のうち。二度目は請求しないよ
    # speaker: narrator
    二枚目の牛には、ちゃんと角があった。
    # speaker: heroine
    二頭目を見ると、一頭目がかわいくなってきた
    -> END

* [また別のときに来ます。 # option: leave]
    # later
    # speaker: narrator
    リナは手の甲で挨拶した。掌は真っ青だった。
    # speaker: heroine
    あれで握手してたら、立派なお土産ができてたね
    -> END

::: memory mi_milano_memory_invitation_01
title: 片道だけの先導
description: いつもと逆の先導役を選んだ。
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。
=== mi_milano_invitation_01 ===
# scene
# title: 片道だけの先導
# when: count milano_stories >= 1
# when: stage >= 2
# when: not couple
# sources: none
# background: mi_milano_city_date_landmark
# speaker: narrator
ガッレリアの中央で、彼女がこちらの前に回った。手を伸ばし、袖に触れる直前で止める。
# speaker: heroine
今日は片道だけ、わたしが先を歩きたい。振り返ったら、そこにいてくれる？
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
彼女は触れかけた指を自分の袖口に戻した。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
彼女は見失わない距離まで、自分から歩幅を縮めた。
}

* [「一歩後ろにいる」 # option: first_attentive]
    # profile: attentive
    # memory: mi_milano_memory_invitation_01
    { romance_result == "negative":
        # speaker: heroine
        あまり近いと引率みたいだね。見えるくらいにいてくれれば十分
    - else:
        # speaker: heroine
        うん。ついてきてるか、たまに反射で確かめるね
    }
    -> join_1

* [「横顔の見える位置なら」 # option: first_bold]
    # profile: bold
    # memory: mi_milano_memory_invitation_01
    { romance_result == "negative":
        # speaker: heroine
        顔より行き先を見てほしい。わたしがどっちを選ぶか
    - else:
        # speaker: heroine
        # emotion: shy
        それ、わたしは道を見ていられるかな。試してみよう
    }
    -> join_1

* [「到着するまで質問は一つだけ」 # option: first_playful]
    # profile: playful
    # memory: mi_milano_memory_invitation_01
    { romance_result == "negative":
        # speaker: heroine
        質問は聞きたいよ。わたしが先頭でも、二人で歩いてるから
    - else:
        # speaker: heroine
        じゃあ先にわたしから。お腹すいてる？　……そこで行き先が変わります
    }
    -> join_1

= join_1
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
横を向いた彼女の口元に、言いかけた言葉が残った。
}
# speaker: narrator
彼女が選んだのは店ではなく、広場が初めてのぞく柱の間だった。
# speaker: heroine
ここで、今日はわたしが待ってたかったの
-> END

::: memory mi_milano_memory_reassurance_01
title: 今日は返事をしない日
description: 返事を急がずに過ごす時間を選んだ。
:::

// デート（本筋）。
// 「待って」の後に、夜だけ出る（JSON の when の time night。2026-11-13）。「今日は返事をしない」と言った日には返事をせず、次の日以降の昼に、
// ダルセナで彼女から返事をする（mi_milano_darsena.ink の mi_milano_answer_01）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。
=== mi_milano_reassurance_01 ===
# scene
# title: 今日は返事をしない日
# when: count milano_stories >= 1
# when: time night
# when: stage >= 2
# when: deferred
# sources: none
# background: mi_milano_city_date_landmark
# speaker: narrator
ガッレリアの混雑が切れ、二人の前に柱二本ぶんの空間ができた。彼女がその真ん中で止まる。
# speaker: narrator
橋の上で告白してから、彼女の返事は「待って」のままだ。
# speaker: heroine
あの返事、今日はしないって先に言わせて。そうしたら、普通の話をしても逃げてるみたいにならないから
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
彼女は次の柱に向かって息を吐いた。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
彼女は隣を見てから、二人に聞こえる声で話し始めた。
}

* [「じゃあ、夕飯の話がしたい」 # option: first_attentive]
    # profile: attentive
    # memory: mi_milano_memory_reassurance_01
    { romance_result == "negative":
        # speaker: heroine
        いきなり切り替えるの難しいね。もうちょっと並んで歩こう
    - else:
        # speaker: heroine
        いいね。お腹がすいたって、ずっと言いにくかった
    }
    -> join_1

* [「待つのは得意じゃない、と伝える」 # option: first_honest]
    # profile: honest
    # memory: mi_milano_memory_reassurance_01
    { romance_result == "negative":
        # speaker: heroine
        今日はその言葉が、少しだけ急かす音に聞こえた。時間をください
    - else:
        # speaker: heroine
        言ってくれてありがとう。うまく待てなくてもいい。わたしが決めたら、わたしから話す
    }
    -> join_1

* [「普通の話、僕から失敗していい？」 # option: first_playful]
    # profile: playful
    # memory: mi_milano_memory_reassurance_01
    { romance_result == "negative":
        # speaker: heroine
        無理に面白くしなくていいよ。そばにいてくれるだけで
    - else:
        # speaker: heroine
        どうぞ。一つ目の話題に天気を持ってきたら、わたしも盛大に失敗してあげる
    }
    -> join_1

= join_1
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
まだ返事のない二人の靴が、もう一本の柱まで進んだ。
}
# speaker: narrator
次の柱まで歩いて、彼女から「昨日、何食べた？」と尋ねた。その答えだけを、今日はちゃんと待った。
-> END

::: memory mi_milano_memory_city_date_01
title: 帰り道の予約
description: 帰り道を少し延ばした。
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。
=== mi_milano_city_date_01 ===
# scene
# title: 帰り道の予約
# when: count milano_stories >= 1
# when: city milano
# on_done: count dates
# background: mi_milano_city_date_landmark
# speaker: narrator
二つの広場を結ぶガッレリア。その真ん中で、彼女は右でも左でもなく、来た方を向いた。
# speaker: heroine
帰り道って、行きたいところを言っても許される時間かな
# speaker: player
どこへ？
# speaker: heroine
いま通ったところ。あの店の前で話しかけようと思って、通り過ぎちゃった
この通路、ドゥオモ広場とスカラ広場をつないでるんだよね。今日はその途中で戻りたくなっちゃった
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
店の明かりが二人の間を横切った。彼女はまだ半歩先にいる。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
彼女は袖を少し引いて、来た方の柱を指した。
}

* [「じゃあ巻き戻そう」 # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        笑い話にするには、ちょっと勇気を使ったとこ。普通に戻ろう
    - else:
        # speaker: heroine
        足で巻き戻すの初めて。台詞まで同じだとわたしまた言いそびれるから、そこは変えてね
    }
    -> join_1

* [「ここで聞かせて」 # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        場所も一緒に覚えておきたい。もう少しだけ付き合って
    - else:
        # speaker: heroine
        ありがとう。名所とか関係ない話でもいい？
    }
    -> join_1

* [「僕にも言いたいことがある」 # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        先にいい？　いま口を開けたところだから
    - else:
        # speaker: heroine
        それ、先に聞かせて……あっ、またわたしの番を譲っちゃった。今日はわたしから
    }
    -> join_1

= join_1
# speaker: narrator
閉じた店のガラスに二人の像が並ぶ。彼女はガラスの中の自分に、小さく一度うなずいた。
# speaker: heroine
旅が終わったら、用事がない日に会ってみたい。ここみたいに、会うためだけに通る場所がほしい

* [「用事なら僕が作るよ」 # option: second_playful]
    # profile: playful
    # memory: mi_milano_memory_city_date_01
    { romance_result == "negative":
        # speaker: heroine
        なくていいって言ったのに。埋めなくても、会いたいの
    - else:
        # speaker: heroine
        何にする？　あ、いま二人とも予定を作る気でいる
    }
    -> join_2

* [「最寄りの駅で待ち合わせよう」 # option: second_attentive]
    # profile: attentive
    # memory: mi_milano_memory_city_date_01
    { romance_result == "negative":
        # speaker: heroine
        もう決めるのは少し早いかな。でも、聞いてくれたのはうれしい
    - else:
        # speaker: heroine
        いい。どっちが先に見つけるか、それだけ決めよう
    }
    -> join_2

* [「会いたいって言ってくれたら行く」 # option: second_bold]
    # profile: bold
    # memory: mi_milano_memory_city_date_01
    { romance_result == "negative":
        # speaker: heroine
        毎回わたしからは寂しい。半分ずつがいい
    - else:
        # speaker: heroine
        言うよ。その代わり、そっちからも言ってね
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
彼女は店のガラスに映る二人を見てから歩き出した。
}
# speaker: narrator
今度こそ帰る方を向いた。ガラスの二人も、ほとんど同時に向きを変えた。
-> END

::: memory mi_milano_memory_rain_pause_01
title: 雨が決めた相席
description: 屋根の端で雨を待った。
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。
=== mi_milano_rain_pause_01 ===
# scene
# title: 雨が決めた相席
# when: count milano_stories >= 1
# when: done mi_milano_galleria_01
# when: not couple
# until: done mi_milano_last_supper_01
# sources: none
# background: mi_milano_city_date_landmark
# speaker: narrator
ガッレリアの端まで来ると、ガラス屋根の外だけ雨が降っていた。傘を出した彼女は、開く寸前で柄を握り直した。
# speaker: heroine
いま傘を開いたら、せっかくの雨宿りが一秒で終わるんですよね
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
雨粒が線になる向こうを彼女は眺めた。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
彼女は畳んだ傘を、二人から遠いほうの手に持ち替えた。二人の間の手が、空いた。
}

* [「一分だけ傘を預かる」 # option: first_playful]
    # profile: playful
    # memory: mi_milano_memory_rain_pause_01
    { romance_result == "negative":
        # speaker: heroine
        預けなくても開かないよ。わたしが決めたんだから
    - else:
        # speaker: heroine
        はい。利息は一緒に雨音を聞く一分で
    }
    -> join_1

* [「僕はもう少しここにいたい」 # option: first_honest]
    # profile: honest
    # memory: mi_milano_memory_rain_pause_01
    { romance_result == "negative":
        # speaker: heroine
        雨が強くなる前には歩こうね。ずっと、ではないよ
    - else:
        # speaker: heroine
        わたしも。二人とも帰りそびれた顔で、ちゃんと残りたいんだね
    }
    -> join_1

* [「屋根のどの音が好き？」 # option: first_attentive]
    # profile: attentive
    # memory: mi_milano_memory_rain_pause_01
    { romance_result == "negative":
        # speaker: heroine
        今日は比べるより、ぼんやり聴きたいな
    - else:
        # speaker: heroine
        端っこ。ガラスの上と路面で二回鳴るところ
    }
    -> join_1

= join_1
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
開く前の傘の柄に、二人の指の影が重なった。
}
# speaker: narrator
立ち止まる人と追い越す人が分かれていく。彼女が傘を開いたとき、雨はまだ小降りだった。
-> END

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。
=== mi_milano_recovery_01 ===
# scene
# title: 一言ずつ先に言う
# when: count milano_stories >= 1
# when: rejected
# when: date_since_rejection
# when: not couple
# repeat: always
# on_done: count dates
# sources: none
# background: mi_milano_city_date_landmark
# speaker: narrator
ガッレリアの端で彼女が人の流れをよけた。店の窓に、小さな隙間を空けた二人が映っている。
# speaker: narrator
告白への彼女の返事は、断りだった。
# speaker: narrator
ここまで、二人ともほとんど話さずに歩いてきた。
# speaker: heroine
# emotion: serious
今日どうしたいか、片方だけが決めると、もう片方は「いいよ」しか言えなくなるね。ひとつずつ言ってみない？
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
彼女は慌ててこちらの顔色を読もうとして、いったん自分の手を見た。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
彼女は窓に映る二人を指さし、先にこちらの名を呼んだ。
}

* [「先に、君のを聞かせて」 # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        またわたしだけが先？　小さいことでいいから、今日はそちらからも聞きたい
    - else:
        # speaker: heroine
        今日は広場まで歩く。ここで終わり。さあ、そっちの番
    }
    -> join_1

* [「僕の希望は、おやつ」 # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        お腹がすいてるのは分かった。わたしはゆっくり話せる所がいいな
    - else:
        # speaker: heroine
        いい。わたしの希望は、立ち食いしないこと。両方かなう場所を探そう
    }
    -> join_1

* [「さっきの沈黙を急いで埋めたくない」 # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        わたしは今、おしゃべりしたい日みたい。半分ずつにしよう
    - else:
        # speaker: heroine
        わたしも。じゃあ少しだけ、次の柱まで黙ってみようか
    }
    -> join_1

= join_1
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
二人の間で先に伸びたのは、行き先を指す彼女の手だった。
}
# speaker: narrator
柱を一本過ぎたところで、彼女は自分から歩幅を決めた。隣には、一人ぶんの空きがある。
-> END
