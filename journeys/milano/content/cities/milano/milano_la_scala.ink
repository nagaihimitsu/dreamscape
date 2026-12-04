INCLUDE modules.ink
-> DONE

// スカラ座の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、特殊戦B、道中交流（推理クイズの後とデートの後の「喉飴を噛む人」）とデート。

::: landmark la_scala_case
name: スカラ座
description: スカラ座の前に、売り物でも腰掛けでもない椅子が一脚ある。
image_asset: la_scala_date_photo
battle: milano_la_scala_b01
clues: scala_ducal_fire scala_air_raid scala_reopening scala_mobile scala_box scala_light
:::

::: clue scala_ducal_fire
landmark: la_scala_case
kind: document
title: 先代劇場の火災
description: 1776年、火災で失われたのはスカラ座ではなく、その前にあったドゥカーレ劇場。スカラ座はその後に建設された。この写真に火災の様子は写っていない。
:::

::: clue scala_air_raid
landmark: la_scala_case
kind: document
title: 空襲で傷ついた劇場
description: 公式の劇場史には、1943年8月の空襲でスカラ座が大きな被害を受けたとある。現在の外観の写真は当時の被害を示すものではない。
:::

::: clue scala_reopening
landmark: la_scala_case
kind: document
title: 再開の前と、再開の日
description: 記録によると、スカラ座は1946年5月に演奏会とともに再開した。その正式な再開より前、戦災を受けた劇場での演奏では、観客が普通の椅子に座ったという。再開の記念公演とは別の出来事として読み分けたい。日付だけでは、建物が閉じた原因までは特定できない。
:::

::: clue scala_mobile
landmark: la_scala_case
kind: document
title: 平土間の椅子
description: 初期には平土間の椅子を動かせた。座りたい客は椅子を借り、床は舞踏会など別の用途にも使われた。
:::

::: clue scala_box
landmark: la_scala_case
kind: document
title: 桟敷の内装
description: 桟敷を所有する家族は、各々の好みで内装を選ぶことができた。
:::

::: clue scala_light
landmark: la_scala_case
kind: document
title: 客席を照らす灯り
description: 電灯の導入によって客席は明るく照らされた。資料は椅子の固定方法には触れない。
:::

// 観光案内。
=== la_scala_case_guide ===
# scene: guide
# background: milano_la_scala_date
# speaker: narrator
スカラ座の前で、女が椅子を一脚持ち上げている。通りかかった男が腰掛けようとした寸前だった。
# speaker: narrator
女は一度「すみません」と言い、よく考えてもう一度、「私のです」と言った。
# speaker: heroine
座らせてもらえない椅子。劇場の外にもあるんですね
-> END

::: story_battle milano_la_scala_b01
title: 椅子にも身元がある
description: スカラ座の前に、売り物でも腰掛けでもない椅子が一脚ある。
action_label: スカラ座へ行く
:::

::: battle milano_la_scala_b01
title: 椅子にも身元がある
description: スカラ座の前に、売り物でも腰掛けでもない椅子が一脚ある。
enemy_name: アダ
enemy_title: 捨てる日の椅子職人
enemy_description: 修理工房を閉じる朝、祖母の椅子を一脚だけ残したい。来歴より、決める理由が欲しい。
quiz: milano_special_b_la_scala_quiz
format: B
landmark: la_scala_case
background: milano_la_scala_date
:::

// ───── 特殊戦B（矛盾追及）。1本の流れ（「::: quiz」の欄でクイズ）。主張・追及は手伝いの knot milano_la_scala_b01_claim、milano_la_scala_b01_press（knot の名前＋_claim・_press）。
=== milano_la_scala_b01 ===
# scene: battle
# background: milano_la_scala_date
# speaker: enemy
祖母の椅子を片づけに来た。家族の話じゃ「スカラ座の平土間にあった」。買い手は鼻で笑った
# speaker: narrator
椅子を裏返すと、薄緑の塗料が桟に垂れている。祖母が台所を塗った年と同じ色だという。
# speaker: heroine
劇場の椅子だと分かったら、売れるんですか？
# speaker: enemy
# reaction: heroine,worried
高くなる。……そしたら、捨てない口実ができる。持って帰るのに、口実ひとつ要る家なの

::: quiz milano_la_scala_b_q1
difficulty: easy
question: 初期のスカラ座で、家族は所有する桟敷席をどう扱えましたか。
answer: 好みに合わせて飾る。
answer: 公演ごとに指揮者を選ぶ。
answer: 楽屋口を使える人を決める。
correct: 1
hint: 客席の一角が家の部屋に近かった時代の話。
right: 桟敷を所有する家族は内装を自分好みにでき、貸したり譲ったりもできた。
wrong: 内装の自由から公演の指揮者や楽屋の管理権は導けない。 桟敷を所有する家族は内装を自分好みにでき、貸したり譲ったりもできた。
:::

# background: milano_la_scala_date
{ quiz_correct:
# speaker: enemy
客席の壁紙にまで持ち主の好みがあったのね
- else:
# speaker: enemy
桟敷は借りるだけだと思ってた。持ち主が好きなふうに飾れたのね
}
# speaker: narrator
アダは椅子の足を手のひらで払った。縁には、何度も持ち上げられた跡がある。
# speaker: enemy
祖母はここにあったと言う。買い手は、そんなことは絶対にないと言う。どっちかが嘘をついたのかな
# speaker: player
「絶対」のほうから調べてみよう
-> milano_la_scala_b01_claim ->
# background: milano_la_scala_date
# speaker: heroine
触って分かるのはこの椅子のことだけ。他の椅子も全部そうかは、記録を開きましょう
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> milano_la_scala_b01_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: milano_la_scala_date
    # speaker: enemy
    面白い。でも私が知りたいのは、平土間の床から椅子を動かせたかどうか。別の場所の話じゃ、買い手には通じない
    -> stop
}
# background: milano_la_scala_date
# speaker: heroine
平土間では椅子を借りて座った、しかも動かせた。買い手の理由は崩れます
# speaker: heroine
ただ、この一脚がそこから来た証明はまだありません

::: quiz milano_la_scala_b_q2
difficulty: medium
question: 平土間の席はいつも固定されていた、という主張を疑わせる記録はどれですか。
answer: 家族が各自の桟敷を飾った。
answer: 客が平土間で動かせる椅子を借りた。
answer: 電灯が客席全体を照らした。
correct: 2
hint: 主張と同じ場所・同じ物について述べる証拠を探そう。
right: 初期の平土間の椅子は可動式で、座る客が借りた。これだけで「いつも固定」は崩れる。
wrong: 桟敷の所有と客席の照明はどちらも史実だが、平土間の椅子を動かせたかは示さない。 初期の平土間の椅子は可動式で、座る客が借りた。これだけで「いつも固定」は崩れる。
:::

# background: milano_la_scala_date
{ quiz_correct:
# speaker: enemy
違う時代の座り方が一つ見えた
- else:
# speaker: enemy
買い手は平土間の椅子を知らなかった。動かして、客に貸してたのよ
}
# speaker: enemy
動かせた椅子が、うちまで動いてきた。そこをつないでくれる人がいればね
# speaker: heroine
# emotion: serious
わたし、そこの証人にはなれません
# speaker: narrator
アダの手から、椅子を拭いていた布が落ちた。{heroine_name}が拾って、椅子の上に置いた。

::: quiz milano_la_scala_b_q3
difficulty: easy
question: 劇場が本格的に再開する前、人々は廃墟で何をしましたか。
answer: 桟敷を競売にかけた。
answer: 稽古用の第二舞台を建てた。
answer: 普通の椅子を客席にして演奏会を開いた。
correct: 3
hint: 音楽を再開するのに何が必要だったのか。
right: 戦災後、正式再開に先立つ演奏では、観客が普通の椅子に座った。再開記念公演と区別しよう。
wrong: 桟敷の競売や別の稽古場の建設は、この演奏に関する記述ではない。 戦災後、正式再開に先立つ演奏では、観客が普通の椅子に座った。再開記念公演と区別しよう。
:::

# background: milano_la_scala_date
{ quiz_correct:
# speaker: enemy
席を持ち寄ってでも、演奏を聴きたかったのね
- else:
# speaker: enemy
正式な再開を待てない人がいたのね。瓦礫の中、普通の椅子で演奏を聴いた
}
# speaker: narrator
アダは買い手に電話をかけた。
# speaker: enemy
劇場の椅子だとは保証しません。はい。……じゃあ取りやめで
# speaker: narrator
切って、ようやく腰掛けた。背もたれの値札が揺れた。
# speaker: narrator
椅子は、アダの膝の高さにぴったりだった。
# speaker: enemy
子どもの頃ね、足が床につかないから、ばあちゃんがあの桟に板を渡した。いま見たら、傷が両方にある
# speaker: heroine
値札、どうします？
# speaker: enemy
取る。家で文句が出たら、今度は私が座ってるところをどかしてもらう
-> END

=== milano_la_scala_b01_claim ===
# background: milano_la_scala_date
# speaker: enemy
買い手の言い分はこう。「スカラ座の平土間の席は昔から全部固定。家に持って帰れた椅子なんてあるはずない」
->->

=== milano_la_scala_b01_press ===
# background: milano_la_scala_date
# speaker: heroine
この椅子の来歴じゃなくて、「昔から全部」の部分ですね。どの客席のどんな記録なら確かめられるかな
->->

// 道中交流「喉飴を噛む人」（knot の名前 scala_mint が交流のID）。
// スカラ座の場所（p_scala）の本筋の後（# priority: +1）：スカラ座の推理クイズ（特殊戦B）の結果を閉じた後と、スカラ座のデートの後。特殊戦を遊んだ後だけ。
// 「飴は遠慮する」は「また今度」で、スカラ座のデートの後にまた会える。小袋は2ユーロ。
// 前の劇場が焼け、その桟敷の持ち主たちが新しい劇場の建設費を出したことは scenes/catalog.json の出典。推理クイズの答え（桟敷の内装・平土間の椅子・瓦礫の中の演奏）には触れない。
// デートの後にも読めるように、アダの椅子の件を前提にしない。
=== scala_mint ===
# scene: encounter
# title: 喉飴を噛む人
# at: place p_scala
# priority: +1
# when: battle milano_la_scala_b01
# person: milano_la_scala_candy_seller
# background: milano_la_scala_date
# speaker: narrator
スカラ座の前の柵のそばで、年配の客が二人、喉飴をなめながら、袋を挟んで言い合っている。
# speaker: milano_la_scala_regular_man
うちの祖父さんは桟敷を持ってた。だから俺は、この劇場の半分は身内みたいなもんだ
# speaker: milano_la_scala_regular_woman
桟敷なら、うちの祖母だって。あなたのところは、もっと上の階でしょう
# speaker: milano_la_scala_candy_seller
# cutin: name
開演前の名物よ。この二人、毎回これで喉を使うの。だから飴が売れる。小袋なら二ユーロ
# speaker: heroine
桟敷の話なら……この劇場って、前の劇場が火事で焼けたあと、そこの桟敷の持ち主たちがお金を出して建てたんですよね
# speaker: narrator
二人が同時に彼女を見た。
# speaker: milano_la_scala_regular_man
……つまり、祖父さんの前の代から身内ってことだな
# speaker: milano_la_scala_regular_woman
建てたのは、うちの祖母の、そのまた祖母よ
# speaker: heroine
# emotion: teasing
あ。火に油、注いじゃった

* [小袋を一つください。 # option: buy]
    # money: -2
    # speaker: narrator
    受け取った彼女が一粒を口に入れた。かり、と音がして、二人の客が同時に振り向いた。
    # speaker: heroine
    ……三秒、もたなかったです
    -> END

* [いつもは、どっちが最後に言い返すの？ # option: ask]
    # speaker: milano_la_scala_candy_seller
    私。口論が長いと、開演前にもう一袋売れるの
    # speaker: narrator
    客がそろって袋を握りしめた。
    # speaker: heroine
    今日は長くなりそう
    -> END

* [飴は遠慮しておきます。 # option: leave]
    # later
    # speaker: narrator
    菓子売りは、こちらを指さした。
    # speaker: milano_la_scala_candy_seller
    あんたたちも、たまにはこの人を見習って黙ってみたら
    # speaker: narrator
    二人は同時に抗議した。飴が頬の同じ側でふくらんだ。
    -> END

::: destination milano_la_scala
name: スカラ座
description: 開演を待つ人の流れを見ながら、舞台に立つことや言葉を交わす。
background: milano_la_scala_date
:::

::: date milano_la_scala_date_01
kind: normal
destination: milano_la_scala
title: 故意のアンコール
description: スカラ座前で、彼女は子供の頃に言えなかった台詞を練習する。
min_romance_stage: 1
min_affection: 0
when: episode milano_galleria_episode
allow_after_ending: true
reward_only_once: true
background: milano_la_scala_date
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
:::

::: memory sound_memory_la_scala_date_01
title: 故意のアンコール
description: 自分の番を最後まで待った。
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_la_scala_date_01 ===
# scene: date
# title: 故意のアンコール
# background: milano_la_scala_date
# speaker: narrator
スカラ座前の広場で彼女が一礼した。拍手をすると手で制される。
# speaker: heroine
# emotion: teasing
まだ始まってません。お客さん、気が早すぎます
# speaker: player
何が始まるの？
# speaker: heroine
学芸会。台詞ひとつだったのに、前の子と一緒に言っちゃった。その一言の、やり直し
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
彼女は声がどこまで届くか、靴先で距離を測った。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
彼女はこちらの前だけに、小さくお辞儀し直した。
}

* [「客席で黙って待つ」 # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        本当に黙られると、学芸会より緊張する。何か言って
    - else:
        # speaker: heroine
        # emotion: smile
        いいお客さんですね。あ、こうやっておしゃべりしてるの、わたしのほうだ
    }
    -> join_1

* [「前の子の役、やろうか」 # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        その役までいるとあの日そっくりで。今日は一人でやってみる
    - else:
        # speaker: heroine
        うん！　あなたの台詞は「誰かいるのか」。最後までちゃんと言ってね
    }
    -> join_1

* [「途中で笑っても最後まで見る」 # option: first_honest]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        笑われる前提はやっぱり怖い。ちょっと背中向けて
    - else:
        # speaker: heroine
        そっちの方が安心する。笑わせたら二度目もやるかも
    }
    -> join_1

= join_1
# speaker: narrator
彼女は劇場の入口を背に、深く息を吸った。
# speaker: heroine
ここにいるよ
# speaker: narrator
向こうの信号が変わるまで、誰も続きをかぶせなかった。
# speaker: heroine
昔のスカラ座では客が桟敷を好きに飾ったんだって。いまの客席、どこがいい？

* [「もう半歩、前の席」 # option: second_bold]
    # profile: bold
    # memory: sound_memory_la_scala_date_01
    { romance_result == "negative":
        # speaker: heroine
        そこだと顔まで全部見える。今はこのくらいで
    - else:
        # speaker: heroine
        ……近いね。でも今の一言なら、そこに届いたって分かる
    }
    -> join_2

* [「あなたが見える最後列」 # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_la_scala_date_01
    { romance_result == "negative":
        # speaker: heroine
        そんなに下がらなくていいよ。今度は普通の声で話したい
    - else:
        # speaker: heroine
        いいな。いちばん遠くにいた人も待っててくれたって、役者はうれしい
    }
    -> join_2

* [「僕が舞台、そっちが客席」 # option: second_playful]
    # profile: playful
    # memory: sound_memory_la_scala_date_01
    { romance_result == "negative":
        # speaker: heroine
        もう一本だけ、わたしが役者でいたい。いい？
    - else:
        # speaker: heroine
        役者交代！　わたしは拍手しないよ、ちゃんと最後までは
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
最後の礼をしたあとも、彼女は少しの間こちらを見ていた。
}
# speaker: narrator
広場の雑踏の中で、二人分だけの公演が終わった。カーテンの代わりに信号がもう一度変わった。
-> END
