INCLUDE modules.ink
-> DONE

::: memory eg_luxor_date_memnon_memory
title: 聞こえなかった、と書いた
description: メムノンの巨像の前で、茶売りのガマールのノートに一行書いた。聞こえなかった。スプーンを鳴らしたのは、{heroine_name}だった。
:::

// メムノンの巨像のデート（2026-11-30 作り直し。W3）。設計：drafts/REWRITE_20261130.md の2章・4章、STORY_DESIGN.md の5章。
// 芯：道の向かいの木の下でお茶を売るガマールは、客に「石の声が聞こえたか、聞こえなかったか」を、名前・国・日付と一緒にノートに書かせる。
//   巨像の足に旅人が字を刻んだ続きを、紙でやっているつもりの、決まりにうるさい人（自分の欲：ノートを正しく続けること）。
//   書く前に「黙って聞く」のが彼の決まり。その沈黙の中で、彼女がお茶のグラスをスプーンで鳴らす（茶目っ気・体を動かす。
//   ストラボンの「近くの誰かが鳴らしたのかもしれない」を、彼女がやってみせる形）。ガマールに見つかり、本気で叱られて、謝る（代償）。
//   二度目の沈黙は本当に何も鳴らない（その場所ならではの体験）。最後に、二人でノートに一行書く。
// 小話の出どころ（ルクソール A5）：アメンヘテプ3世の二体の像【事実】。ストラボンは朝に音を聞いたと書き、近くの人が鳴らしたかもしれないと疑った【事実】。
//   地震で上が崩れた像が声を出した（ストラボンの記述）。ユリア・バルビッラは皇后サビナのお供で来て、石の声を聞いたと詩にし、
//   ハドリアヌスの何年目・何月何日まで添えて左足に刻んだ【事実】（詩の文は個人の古典ブログの訳で読んだ。ここでは「聞いた」「お妃さまと一緒に来た」「日付」だけを使う）。
//   後に上を積み直してから黙った（音が止んだ理由は【仮説】、直した皇帝は【伝説】なので、ガマールに「誰が直したかは、人によって言うことが違う」と言わせる）。
//   小話はガマールの口から出す。地の文で講義しない。彼女は足もとまで歩いていって、自分の目で字を見る。
// 噛み合い1回目：スプーンの「カン」に「聞こえた！」と乗る／「スプーンでしょ」と見抜く／黙ってもう一度耳をすます。
// 噛み合い2回目：ガマールの「一行か、二行か。二人連れは一行で書く者が多い」。一行で／二行で／ペンを彼女に置き直す。
//   どの道でも彼女が自分で書き、行の終わりに「スプーンは、わたし」と書き足す（行為で見せる。主題を台詞で言わない）。
// 「寂しい」「旅が終わる」の一言は使わない（2章の「実は寂しかった」型を避ける）。段階3以上は、次に来たらこのページを自分が探す、と彼女から言う。
// 反転は使わない（ガマールは「知っていた」にならない。目を閉じていたが、音がしたから片目を開けただけ）。
=== eg_luxor_date_memnon ===
# scene
# title: 聞こえた人のノート
# when: count luxor_stories >= 1
# hint: ルクソールの観光を一つ終えてから
# person: eg_gamal
# on_done: count dates
# background: eg_bg_luxor_memnon
# speaker: narrator
# term: eg_term_amenhotep_iii
畑の中を抜ける道のわきに、石の巨人が二人、並んで座っていた。どちらも、アメンヘテプ3世の像だという。
# speaker: narrator
荷台を山にしたトラックが、すぐそばを通り過ぎていった。巨人の膝にも届かない。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    # emotion: surprised
    # voice: eg_luxor_date_memnon_021
    大きい……。座ってるだけなのに、こっちが見下ろされてるみたいです
- else:
    # speaker: heroine
    # emotion: surprised
    # voice: eg_luxor_date_memnon_022
    大きい……。この人たち、道ばたで何千年も、車を見送ってるんだね
}
# speaker: narrator
道の向かいの木の下に、プラスチックの椅子が一つ。小さな火の上でやかんが鳴っている。
# speaker: narrator
その横で、日に焼けた老人が分厚いノートを膝にのせていた。
# speaker: eg_gamal
# unnamed
お茶。それから、ノート
# speaker: narrator
# photo: eg_album_l107 # photo_caption: お茶と、ノート
老人は、お茶のグラスとノートを、同じくらい大事なもののように差し出した。
# speaker: eg_gamal
# cutin: name
ガマール。ここで、お茶を売っている。……ノートは売り物じゃない。書いてもらうものだ
# speaker: narrator
# photo: eg_album_l108 # photo_caption: テープで貼り直した表紙
表紙は、何度もテープで貼り直してあった。めくると、いろいろな国の字で、名前と、日付と、短い一言が並んでいる。
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_date_memnon_023
すごい、いろんな字……。あ、これは読める。『聞こえなかった。暑かった』。……正直な人
# speaker: eg_gamal
みんな、書く。名前、国、日付。それから、聞こえたか、聞こえなかったか
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_luxor_date_memnon_024
聞こえたか……？　何が、ですか
// ここから小話。ガマールの言い分として、短く。彼女の相づちと笑いをはさんで、講義にしない。
# speaker: eg_gamal
石の声だ。昔、地震で上が崩れたほうの、あっちの像が、朝になると声を出した。遠くから、みんな聞きに来た
# speaker: eg_gamal
# term: eg_term_strabo
ストラボンという学者も、二千年前に来た。聞いた、と書いた。それから、近くにいた誰かが鳴らしたのかもしれない、とも書いた
# speaker: eg_gamal
それ以来、ここに座っている人間は、みんな疑われる。……わしも、毎日だ
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_luxor_date_memnon_025
ふふっ……。二千年分の、とばっちり
# speaker: eg_gamal
あそこ。左の足を見てごらん。昔の人は、ノートじゃなくて、石に書いた
# speaker: narrator
# photo: eg_album_l109 # photo_caption: 足に、字がある
{heroine_name}は、お茶のグラスを持ったまま、道を渡っていった。巨像の足もとの近くまで行って、背伸びをする。
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: eg_luxor_date_memnon_026
……字だ。ほんとに、足に字がある。細かいのが、びっしり
# speaker: eg_gamal
皇帝のお妃さまのお供で来た女の人が、詩を刻んだ。わたしは石の声を聞いた。お妃さまと一緒に来た
# speaker: eg_gamal
それから、皇帝の何年目の、何月何日。……そう書いてある、と案内の人たちは言う
# speaker: heroine
# voice: eg_luxor_date_memnon_027
日付まで……。ガマールさんのノートと、同じ書き方だ
# speaker: eg_gamal
同じだ。わしのノートは、あの足の続きだ
# speaker: narrator
# photo: eg_album_l110 # photo_caption: 聞こえた、が三人
戻ってきた彼女に、ガマールはノートの最初のページを開いて見せた。太い字で、数が二つ書いてある。
# speaker: eg_gamal
聞こえた、が三人。一人は、わしのいとこ。一人は、耳の遠い人。一人は、うそつきだ。……残りは、みんな、聞こえなかった
# speaker: heroine
# emotion: smile
# voice: eg_luxor_date_memnon_028
今は、鳴らないんですか？
# speaker: eg_gamal
あとで、崩れた上を積み直した。それから、黙った。誰が積んだのかは、人によって言うことが違う
# speaker: eg_gamal
書く前に、聞く。それが決まりだ。……黙って、しばらく
// 一度目の沈黙。彼女がいたずらをする。こちらは目を閉じているので、音だけが先に来る。
# speaker: narrator
ガマールが目を閉じた。二人も、なんとなく目を閉じた。
# speaker: narrator
# quiet: line
トラックの音が遠ざかる。畑の水路で、何かがはねた。風が、巨像の膝のあたりで低くこすれる。
# speaker: narrator
……カン。
# speaker: narrator
すぐ近くで、澄んだ、軽く打つような音がした。
# speaker: narrator
# photo: eg_album_l111 # photo_caption: ……カン。
目を開けると、{heroine_name}が、何もしていないような顔で、お茶のグラスとスプーンを持っていた。
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_date_memnon_029
……今、聞こえなかった？
* [「聞こえた！　石の声だ」 # option: first_heard]
    # profile: playful
    # memory: eg_luxor_date_memnon_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: eg_luxor_date_memnon_030
        えっ……信じちゃったの？
        # speaker: heroine
        # voice: eg_luxor_date_memnon_031
        ごめん、今の、わたし。そんなにまっすぐ信じられると、こっちが困る
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: eg_luxor_date_memnon_032
        でしょ！　聞こえたよね！　じゃあノートには、『聞こえた気がする。隣の人も、そう言った』
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_memnon_033
        証人がいると、安心でしょ？　……ふふっ、だめ、顔が笑っちゃう
    }
* [「今の、スプーンでしょ」 # option: first_spoon]
    # profile: honest
    # memory: eg_luxor_date_memnon_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        # voice: eg_luxor_date_memnon_034
        ……ばれるの、早すぎ。ちょっとくらい、乗ってくれてもいいのに
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_memnon_035
        ばれた。……でも、ストラボンさんなら、疑いながら『聞いた』って書いてくれたと思うな
    }
* [黙って、もう一度耳をすます # option: first_listen_again]
    # profile: attentive
    # memory: eg_luxor_date_memnon_memory
    { romance_result == "negative":
        # speaker: narrator
        返事をしないでいると、もう一度、カン、と鳴った。さっきより大きい。
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_memnon_036
        ……今のは？　今のは、聞こえたでしょ？
    - else:
        # speaker: narrator
        返事をしないで目を閉じていると、隣で、そっとスプーンを置く音がした。
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: eg_luxor_date_memnon_037
        ……ごめん。ちゃんと聞いてる人の隣で、やることじゃなかった
    }
-
// 代償。ガマールは本気で怒る。笑って許す人にしない。彼女は自分の言葉で謝り、二度目の沈黙を守る。
# speaker: narrator
# photo: eg_album_l112 # photo_caption: 片目だけ
ガマールが、片目だけを開けていた。
# speaker: eg_gamal
……ストラボンの書いたとおりだ。近くにいた誰かが、鳴らした
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: eg_luxor_date_memnon_038
あ……
# speaker: eg_gamal
グラスとスプーンを返しなさい。それは、わしのお茶の道具だ。石の声の道具じゃない
# speaker: narrator
ガマールは、本当に怒っているようだった。差し出しかけていたノートを、膝の上に引っこめる。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_date_memnon_039
……ごめんなさい。ガマールさんのノートは、本当にあったことを書くためのものなのに。わたし、ふざけました
# speaker: narrator
# photo: eg_album_l113 # photo_caption: 両手で返して、頭を下げる
彼女はグラスとスプーンを両手で返して、頭を下げた。ガマールは、しばらく何も言わなかった。
# speaker: eg_gamal
……もう一度、聞きなさい。今度は、何も鳴らさずに
# speaker: narrator
二度目の沈黙は、さっきより長かった。彼女は両手を膝の上で組んで、一度もほどかなかった。
# speaker: narrator
# quiet: line
トラックが一台。鳥が一羽。それきり、何も鳴らなかった。
# speaker: eg_gamal
# local_word: eg_luxor_word_aywa
アイワ。それでいい。……書きなさい
# speaker: narrator
ガマールはノートの新しいページを開いて、ペンを一本、二人の間に置いた。それから、二人の顔を順に見た。
# speaker: eg_gamal
一行か、二行か。……二人連れは、一行で書く者が多い
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_luxor_date_memnon_040
    い、一行……？　あの、わたしたちは、その……
- else:
    # speaker: heroine
    # reaction: heroine,shy,blush
    # voice: eg_luxor_date_memnon_041
    い、一行……？　ガマールさん、ノートのことになると、急に踏みこんでくるんですね
}
* [「一行で」 # option: second_one_line]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_luxor_date_memnon_042
        ……そっちが決めちゃうの？　書くの、わたしなのに
        # speaker: narrator
        彼女は少し考えてから、ペンを取った。一行の真ん中に短い線を一本引いて、その両側に、一人ずつ名前を書いた。
        # speaker: heroine
        # voice: eg_luxor_date_memnon_043
        一行だけど、二つに分けた。……今日は、これで
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: eg_luxor_date_memnon_044
        ……うん。一行で
        # speaker: narrator
        彼女はペンを取って、ゆっくり書いた。自分の名前と、今日の日付。少し迷ってから、『{player_name}と来た』。
    }
* [「二行で」 # option: second_two_lines]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # voice: eg_luxor_date_memnon_045
        ……そうだね。二行。そのほうが、ちゃんとしてる
        # speaker: narrator
        彼女は自分の行に名前と日付を書いて、ペンをこちらへ渡した。いつもより、少しだけ字が小さかった。
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_memnon_046
        二行ね。じゃあ、わたしの行は、わたしが好きに書く
        # speaker: narrator
        彼女は自分の行を書きおえると、ペンをこちらに渡して、下の行を指でとんとんと叩いた。
        # speaker: heroine
        # voice: eg_luxor_date_memnon_047
        あなたの行。……何て書くか、ちゃんと見てるからね
    }
* [ペンを、彼女の前に置き直す # option: second_her_pen]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_luxor_date_memnon_048
        え、わたしが決めるの？　……今、うまく逃げたでしょ
        # speaker: narrator
        それでも彼女はペンを取って、しばらくノートの上で手を止めていた。
        # speaker: narrator
        結局、一行に二人の名前を並べた。あいだを、少しだけあけて。
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_luxor_date_memnon_049
        ……うん。じゃあ、わたしが決める
        # speaker: narrator
        彼女は一行で書いた。名前と、今日の日付と、『{player_name}と来た』。
    }
-
// どの道でも、聞こえなかったと書き、行の終わりに自分のいたずらを書き足す。ガマールはそこで初めて笑う。
# speaker: narrator
彼女の字で、聞こえたか、聞こえなかったかの所には『聞こえなかった』。
# speaker: narrator
行の終わりには、小さな字で、もう一言書き足してあった。
# speaker: narrator
# photo: eg_album_l117 # photo_caption: スプーンは、わたし
『スプーンは、わたし』。
# speaker: narrator
ガマールはノートを受け取って、行を指でたどった。名前。国。日付。聞こえなかった。……スプーン。
# speaker: eg_gamal
……スプーン、と書いたのか
# speaker: narrator
# photo: eg_album_l118 # photo_caption: 初めて声を立てて笑う
彼は、初めて声を立てて笑った。最初のページを開いて、「聞こえなかった」の数に、線を一本足す。
# speaker: eg_gamal
いい行だ。ストラボンより、正直だ
{ cond("stage >= 3"):
    # speaker: narrator
    # photo: eg_album_l119 # photo_caption: 木の下を離れるとき
    道へ戻りかけて、彼女は木の下のノートのほうを、何度か振り返った。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_date_memnon_050
    次に来たとき、あのページ、探そうね。ガマールさんのノート、何冊目になってるかな
    # speaker: heroine
    # voice: eg_luxor_date_memnon_051
    探すのは、わたし。あなたは、お茶を二つ頼んでおいて
- else:
    # speaker: narrator
    # photo: eg_album_l119 # photo_caption: 木の下を離れるとき
    木の下を離れるとき、巨像は、トラックをまた一台見送った。
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_date_memnon_052
    聞こえなかった、って書いたのに。なんだか、ちゃんと来たって気がする
}
-> END
