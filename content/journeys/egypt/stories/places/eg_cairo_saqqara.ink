INCLUDE modules.ink
-> DONE

// サッカラ（ジェセル王の階段ピラミッド）の場所のファイル（2026-11-30 に作り直した。REWRITE_20261130 4章：型 11「役割の交換」＋ 10「計画が成功しすぎて困る」）。
// 流れ：（初めてタクシーでサッカラへ向かうとき）運転手アシュラフの昼ごはん → 観光案内 → クイズ（大学院生のハーテム）。
// 案内では、クイズの答え（本物のイムホテプ・入れない礼拝堂・呪いの文の宛て先）を先に言わない。
// アシュラフにもらったターメイヤ（品物 eg_cairo_taameya）を持っていれば、クイズの後にハーテムへ渡せる（その品物のただ一つの使い道）。
// クイズを終えると、手がかり eg_clue_cairo_saqqara_curse（本物の呪いの文）と eg_clue_cairo_horemheb（王家の谷へ移った将軍の墓）を記録する。
// 土地の事実を言う寄り道は scenes/catalog.json に出典を書く（eg_cairo_trip_saqqara_taxi）。

// 【寄り道】サッカラへのタクシー（初めてタクシーでサッカラへ向かうとき。動く前）
// 意図：アシュラフの「息子が運転手を継ぎたい」は台詞で白状させない。息子からの電話の道案内に、文句を言いながら従う姿で見せる。
=== eg_cairo_trip_saqqara_taxi ===
# scene: encounter
# title: 運転手の昼ごはん
# at: trip taxi to cairo_saqqara
# priority: -1
# person: eg_ashraf
# background: default_scene
# ambience: eg_amb_taxi_traffic
# speaker: narrator
タクシーの運転手は、こちらが乗り込む前から喋っていた。
# speaker: eg_ashraf
# unnamed
# local_word: eg_cairo_word_yalla
サッカラ？　遠いよ。でも、いい道を知ってる。ヤッラ！
# speaker: narrator
走り出すと、話は道のことになった。どの橋が混むか。どの抜け道を、自分が最初に見つけたか。
# speaker: eg_ashraf
# cutin: name
アシュラフ。運転して二十年だ。カイロの渋滞とは、全部、顔見知りだよ
# speaker: heroine
# reaction: heroine,smile
渋滞と、顔見知り……
# speaker: narrator
ダッシュボードの上で、油の染みた紙袋が揺れている。揚げた豆の匂いがした。
# speaker: eg_ashraf
# local_word: eg_cairo_word_itfaddal
# local_word: eg_cairo_word_taameya
俺の昼めしだ。ターメイヤ。……食べるか？　イトファッダル
* [Thank you. I'd love some. # option: taameya_yes # translation: ありがとう。ぜひ。]
    # item: eg_cairo_taameya
    # speaker: narrator
    薄いパンに、揚げた豆の団子と野菜がはさんである。{heroine_name}は両手で受け取って、ひと口かじった。
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    あつっ……。でも、おいしい。豆の味が、ちゃんとする
    # speaker: eg_ashraf
    だろう。もう一つ、包んでおく。腹が減ったら食べな
    # speaker: narrator
    断る間もなく、紙に包んだもう一つが、こちらの膝にのった。
* [No thanks, we just ate. # option: taameya_no # translation: いえ、さっき食べたので。]
    # speaker: eg_ashraf
    そうか。じゃあ、俺が食べる
    # speaker: narrator
    アシュラフは片手でハンドルを切りながら、片手で器用に食べはじめた。
    # speaker: heroine
    # emotion: worried
    あの、前……前、見てください
    # speaker: eg_ashraf
    見てる見てる。二十年、こうして食べてる
* [What is it made of? # option: taameya_what # translation: 何でできているんですか？]
    # item: eg_cairo_taameya
    # speaker: eg_ashraf
    そら豆だ。よその国の豆の揚げ団子は、ひよこ豆が多いだろう。エジプトのターメイヤは、たいていそら豆
    # speaker: narrator
    言いながら、彼は袋ごとこちらへ差し出した。
    # speaker: eg_ashraf
    説明より、食べた方が早い。一つは今、一つは後で
    # speaker: heroine
    # emotion: happy
    じゃあ、いただきます。……そら豆って、こんなに香ばしくなるんだ
-
# speaker: narrator
# se: phone_ring
信号で止まったとき、彼の携帯が鳴った。画面に、若い男の写真が出ている。
# speaker: eg_ashraf
息子だ。十七。……なんだ、今、仕事中だぞ
# speaker: narrator
電話の向こうの早口が、車の中まで漏れてきた。アシュラフの眉が、だんだん寄っていく。
# speaker: eg_ashraf
橋の上で、トラックが止まってる？　……誰に聞いた。……自分で見た？　なんで学校の時間に、橋の上にいるんだ
# speaker: narrator
アシュラフは電話を切ると、何も言わずにハンドルを切った。車は、さっき自慢した道とは別の、細い道へ入っていく。
# speaker: heroine
# emotion: teasing
今の、息子さんの道ですか
# speaker: eg_ashraf
俺の道だ。あいつは、俺の横に乗って覚えただけだ
# speaker: narrator
言いながら、口の端が、どうしても上がってしまうらしかった。バックミラーの中の顔は、怒っている人の顔ではなかった。
# speaker: eg_ashraf
ヤッラ。この話は、ここまでだ
# speaker: narrator
窓の外で、建物が少しずつまばらになっていった。
-> END

// 【観光案内】tourism/catalog.json の cairo_saqqara の guideStoryId がこの knot を指す。クイズの答えは言わない。
=== eg_cairo_saqqara_guide ===
# scene: guide
# background: eg_bg_cairo_saqqara
# speaker: narrator
台地の上は、砂と石の色しかなかった。その中に、長い石の壁が続いている。
# speaker: narrator
壁には縦の溝が並び、ところどころに、閉じた扉が彫ってある。
# speaker: heroine
扉、いっぱいあるね。……どこから入るんだろう
# speaker: narrator
彫られた扉は十四。本当の入口は、東の面の端に一つだけだ。
# speaker: heroine
# reaction: heroine,surprised,question
十四回まちがえて、十五回目で入れるの？　……誰のための扉なんだろう
# speaker: narrator
入口の細い通路を抜けると、石の柱が二列に並ぶ廊下になった。
# speaker: narrator
柱は、束ねた葦の形に彫ってある。見上げると、天井の石は丸太の形だった。
# speaker: heroine
石なのに、草と木のふりをしてる
# speaker: heroine
# emotion: serious
石で建てるのに、まだ慣れてなかったのかな。それとも、慣れた形のまま建てたかったのかな
# speaker: narrator
廊下の先で、空が開けた。中庭の向こうに、六つの段を重ねたピラミッドが立っている。
# speaker: heroine
# reaction: heroine,happy,sparkle
階段だ……。ピラミッドって、最初は階段だったんだ
# speaker: narrator
# term: eg_term_serdab
ピラミッドの北の側に回ると、斜めに傾いた石の箱があった。こちらを向いた壁に、小さな穴が二つ。
# speaker: narrator
{heroine_name}は背伸びをして、片方の穴に目を当てた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わっ……！　誰か座ってる。目が、合った
# speaker: narrator
穴の向こうで、腰かけた王の像が、まっすぐこちらを見返していた。いま置かれているのは、写しだという。
# speaker: narrator
王の魂はこの像に宿り、二つの穴から、毎日の儀式を見ていたと考えられている。
# speaker: heroine
ずっと、ここから外を見てたんだ。……今日は、わたしたちが見られてるね
# speaker: narrator
来た道を戻るころには、日の傾きが少し変わっていた。周壁の溝に、細い影ができている。
# speaker: heroine
あ、今の光、きれい。帰る前に、あの扉の写真を撮っておきたいな
-> END

// 【クイズ】battles/catalog.json の eg_cairo_main_saqqara_battle の storyId がこの knot を指す。1本の流れ（-> quiz(n) -> でクイズ）。
// 場面の意図：
// - 出会い：周壁の前の砂の上に、うつぶせに倒れている男。駆け寄ると「来ないで、影が」。壁の低い所の彫りを、寝そべって真横から写していた。
// - 役割の交換：映画『ハムナプトラ』の悪役の墓を聞きに来る団体から、彼のスケッチを守るために、彼女が案内役を買って出る
//   （旗は水のペットボトル）。クイズの3問は、団体からの質問に彼女が答える形。正解なら客は彼女に夢中になり、不正解ならハーテムが
//   砂の上から叫んで線を崩す。どちらの道でも、最後には団体を彼の壁の前へ連れ戻してしまう（成功しすぎて、光の真ん中に人が並ぶ）。
// - 笑いの山：「掃除当番への張り紙」で団体が爆笑し、隣の団体まで寄ってくる。ハーテムは「解釈です」と言うが誰も聞かない。
//   「助手かい」と聞かれて、彼は「助手、です」と答える。最後は「明日は、あなたは来ないでください」。
// - 彼女の代償：光を守るはずが、いちばん邪魔をした。謝る拍は置かない（編全体で、謝る代償はGEM・コプト・ルクソール神殿・メムノンの4つ）。代償は「明日は来ないでください」で受ける。案内のお礼のお札を握らされる（選択で、彼の鉛筆の箱へ返すか、持っておく）。
// - ハーテムのきっかけ（映画）は、本人に白状させない。客の女の子が「映画を見てエジプト学者になる」と言い、彼は鉛筆を一本渡す。
//   それ以上は書かない（謎として残す）。耳の鉛筆が一本足りない、で終える。
// - スケッチは光に間に合わない（明日もう一度来る）。ホルエムヘブの話は、彼が客に言わなかった「あなただけの案内」として渡す。
=== eg_cairo_main_saqqara_battle ===
# scene: battle
# on_done: clue eg_clue_cairo_saqqara_curse
# on_done: clue eg_clue_cairo_horemheb
# background: eg_bg_cairo_saqqara
# speaker: narrator
周壁の前の砂の上に、男が一人、うつぶせに倒れていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
えっ……！　だ、大丈夫ですか！
# speaker: narrator
# se: footsteps_run
{heroine_name}が駆け寄ろうとした、そのとき。
# speaker: eg_hatem
# unnamed
来ないで！　……影が
# speaker: narrator
男は倒れたまま、片腕だけを上げてこちらを止めた。顔の前に画板。耳に鉛筆が二本。
# speaker: narrator
寝そべって、壁のいちばん低い所の彫りを、真横から見上げていたのだった。
# speaker: eg_hatem
# unnamed
すみません。生きてます。この扉の縁は、光が斜めのうちしか、深さが見えないので
# speaker: heroine
# emotion: exasperated
よかった……。倒れてるのかと思いました
# speaker: enemy
# cutin: name
ハーテムです。大学院で、碑文や壁の彫りを写しています。日が回りきる前に、この扉を写し終えたい
# speaker: enemy
写真だと平らになる。鉛筆で写すと、手が深さを覚えるんです
# speaker: enemy
この写しは、論文に載ります。書き上げても、読むのは、たぶん三人
# speaker: heroine
# reaction: heroine,surprised,question
三人しか読まないのに、こんなに？
# speaker: enemy
三人が読めば、四人目が来るかもしれない
# speaker: heroine
# emotion: teasing
四人目、わたしじゃだめですか
# speaker: enemy
日本語に訳すほうが、論文より時間がかかります
# speaker: narrator
そこまで言ったとき、ハーテムの顔が、砂地の向こうを見て曇った。
# speaker: narrator
十人ほどの団体が、話しながらこちらへ歩いてくる。先頭の大柄な男のTシャツには、包帯を巻いたミイラの絵が描いてあった。
# speaker: enemy
# reaction: enemy,sigh
来た。……あの人たちは、必ず聞きます。映画の悪役の墓はどこか、って。そして、必ず、ここに立つ
# speaker: heroine
ガイドさんは？
# speaker: narrator
団体のガイドは、入口の小屋で、切符の枚数を数え直しているらしかった。客だけが、ゆるく砂の上に広がってくる。
# speaker: heroine
# emotion: serious
……わたしが、あっちへ連れていきます
# speaker: enemy
何も知らないでしょう
# speaker: heroine
# emotion: teasing
知らないけど、案内してる顔なら、できます
# speaker: narrator
言うが早いか、{heroine_name}は鞄から水のペットボトルを出して、頭の上に高く掲げた。旗のつもりらしい。
# speaker: heroine
はーい、こちらでーす！
# speaker: narrator
団体の何人かが、つられるように、ペットボトルのほうへ向きを変えた。先頭のTシャツの男が、ぱっと顔を明るくする。
# speaker: eg_cairo_saqqara_shirt_man
ガイドさん？　助かった。イムホテプの墓はどこだい。ほら、映画の、あの悪役の
# speaker: narrator
砂の上から、ハーテムの低い声がした。
# speaker: enemy
……撮ったのは、モロッコなのに
# speaker: narrator
誰にも聞こえていなかった。{heroine_name}はペットボトルを掲げたまま、にっこり笑った。笑顔の下で、目が泳いでいる。
-> quiz(1) ->
# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: heroine
    本物のイムホテプは、悪役じゃないんです。王さまの大臣で、この階段のピラミッドを設計した、って考えられてる人
    # speaker: narrator
    団体から、おお、と声が上がった。{heroine_name}の背筋が、少し伸びた。
    # speaker: heroine
    # emotion: teasing
    映画は、石で建てることを始めた人の名前を、ミイラに付けちゃったんです
    # speaker: eg_cairo_saqqara_shirt_man
    なんてこった。悪役じゃなくて、建築家か
- else:
    # speaker: narrator
    {heroine_name}が言いかけた答えに、砂の上から、こらえきれない声が飛んだ。
    # speaker: enemy
    # reaction: enemy,exclamation
    大臣です！　ジェセル王の大臣！　この階段を設計した人！
    # speaker: narrator
    叫んだ拍子に、ハーテムの鉛筆が、紙の上で大きく滑った。
    # speaker: enemy
    # reaction: enemy,sigh
    ……線が
    # speaker: eg_cairo_saqqara_shirt_man
    あっちの人も、ガイドかい
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    え、ええと……見習いの人です
}
# speaker: narrator
Tシャツの男の後ろから、九つか十くらいの女の子が顔を出した。娘らしい。帽子のつばの下で、目が光っている。
# speaker: eg_cairo_saqqara_girl
# term: eg_term_imhotep
じゃあ、イムホテプって、いい人？
# speaker: heroine
# term: eg_term_djoser
ジェセル王のために、すごくがんばった人。……たぶん、いい人
# speaker: heroine
じゃあ、次は中庭へ！　こちらでーす
# speaker: narrator
ペットボトルが動くと、団体はちゃんとついてきた。振り返ると、砂の上のハーテムが、画板の陰から親指を一本立てていた。
# speaker: narrator
ピラミッドの東の中庭に、小さな礼拝堂が並んでいる。どの壁にも扉が彫ってあるのに、入る口が一つもない。
# speaker: eg_cairo_saqqara_girl
ねえ、なんで、開かないドアばっかりなの？
-> quiz(2) ->
# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: heroine
    生きてる人のための建物じゃないんだって。王さまが死んだあとも、ずっと、若返りのお祭りをするための……舞台
    # speaker: heroine
    # emotion: serious
    それにね、ここの職人さんは、誰も見に来ない所を、いちばん丁寧に作ったの
    # speaker: narrator
    団体が、しんとした。Tシャツの男が、帽子を取って、礼拝堂の扉を見直した。
    # speaker: eg_cairo_saqqara_girl
    じゃあ、本物の呪いは？　本物の呪いは、どこにあるの？
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    の、呪いは……。ちょっと、確認してきます
    # speaker: narrator
    # se: footsteps_run
    {heroine_name}はペットボトルを掲げたまま、周壁のほうへ小走りに戻った。ハーテムの横にしゃがみこんで、小声で聞く。
    # speaker: enemy
    それは、あとで。……いいから、早く戻って。客が、こっちを見てる
- else:
    # speaker: eg_cairo_saqqara_girl
    ……ちがうと思う
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ……ちょっと、確認してきます
    # speaker: narrator
    # se: footsteps_run
    {heroine_name}はペットボトルを掲げたまま、周壁のほうへ小走りに戻った。ハーテムの横にしゃがみこんで、小声で聞く。
    # speaker: enemy
    見せかけの建物です。死んだ王が、あの世でも祭りをするための。……いいから、早く戻って
}
# speaker: heroine
# reaction: heroine,worried,sweat
わ、分かった……
# speaker: narrator
立ち上がって、振り返った。
# speaker: narrator
# pause: 600
団体が、ペットボトルの後ろに、ぞろぞろとついてきていた。
# speaker: narrator
十人が、周壁の前に半円を作って並ぶ。斜めの光の、ちょうど真ん中に。
# speaker: enemy
……影
# speaker: heroine
# reaction: heroine,surprised_big,sweat
あ……。連れていくはずが、連れてきちゃった
# speaker: narrator
Tシャツの男が、砂の上の画板をのぞきこんだ。それから、寝そべったままのハーテムを見下ろした。
# speaker: eg_cairo_saqqara_shirt_man
あんたは、ガイドさんの助手かい
# speaker: narrator
ハーテムの鉛筆が、止まった。
# speaker: enemy
……助手、です
# speaker: eg_cairo_saqqara_girl
# term: eg_term_tutankhamun
ねえ、呪い！　ツタンカーメンの呪いみたいな、本物のやつ
# speaker: narrator
{heroine_name}が、助けを求めるように砂の上を見た。助手は、画板から目を上げずに言った。
# speaker: enemy
……本物の呪いの文は、あっちの、古い役人たちの墓にあります。ツタンカーメンの墓じゃなくて
# speaker: eg_cairo_saqqara_shirt_man
泥棒に向けてかい？　入ったら死ぬぞ、ってやつだ
-> quiz(3) ->
# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: heroine
    泥棒じゃなくて、お墓の世話をする神官さんに、なんだって。墓を大事にして、清らかに保ちなさい、って
- else:
    # speaker: narrator
    砂の上から、ハーテムが、ほとんど唇を動かさずに言った。
    # speaker: enemy
    神官です。墓の世話をする神官に。……清らかに保て、と
    # speaker: heroine
    神官さんに、なんだって。墓を大事にして、清らかに保ちなさい、って
}
# speaker: heroine
# emotion: teasing
それって……「ちゃんと掃除しないと、たたります」？
# speaker: heroine
掃除当番への、張り紙みたいなものかな
# speaker: narrator
# pause: 600
一拍おいて、団体が爆笑した。
# speaker: eg_cairo_saqqara_girl
掃除当番！　掃除当番の呪い！
# speaker: narrator
女の子が、跳びはねながら繰り返した。笑い声を聞きつけて、隣の団体まで、こちらへ流れてくる。
# speaker: enemy
……らしい、です。そう考えられている、です。解釈です
# speaker: narrator
誰も聞いていなかった。Tシャツの男は周壁の前で、ほうきで掃く真似をしながら、仲間に写真を撮らせている。
# speaker: narrator
ハーテムは画板を膝に伏せて、空を見上げた。
# speaker: enemy
わたしが三年かけて調べた話を、あなたは一行で、わたしより面白くした
# speaker: narrator
# se: whistle
入口のほうで、笛が鳴った。切符を数え終えたガイドが、手を振っている。
# speaker: narrator
団体が引き上げていく。Tシャツの男が、すれちがいざまに、{heroine_name}の手に折りたたんだお札を握らせた。
# speaker: eg_cairo_saqqara_shirt_man
最高のツアーだったよ
# speaker: heroine
# reaction: heroine,surprised,exclamation
え、ちが、わたし、ガイドじゃ……
# speaker: narrator
男はもう行ってしまった。最後に、女の子が一人だけ戻ってきて、寝そべったままのハーテムの前にしゃがんだ。
# speaker: eg_cairo_saqqara_girl
わたし、エジプト学者になる。映画を見て、決めたの
# speaker: narrator
# pause: 800
ハーテムは、しばらく女の子の顔を見ていた。
# speaker: narrator
それから、耳の鉛筆を一本抜いて、女の子の手にのせた。
# speaker: enemy
鉛筆は、HB。……名前は、正しく覚えて。イムホテプは、大臣
# speaker: narrator
女の子は鉛筆を握りしめて、団体のほうへ走っていった。
# speaker: heroine
# emotion: teasing
四人目、来ちゃったね
# speaker: enemy
……まだ九つか十です。読めるようになるまで、十年はかかる
# speaker: narrator
ハーテムは、もう壁のほうを向いていた。鉛筆の先を、紙の上でとんとんと二度叩いた。
# speaker: enemy
それまでに、書き上げておきます
{
- battle_score == 3:
    # speaker: enemy
    あなたの客は、三つとも、正しい話を持って帰りました。……わたしの線は、一本も増えなかったけど
- battle_score == 2:
    # speaker: enemy
    三つのうち二つは、あなたが答えた。一つは、助手が答えました
- else:
    # speaker: enemy
    助手のほうが、よく答えましたね。……助手って、わたしですけど
}
# speaker: narrator
周壁の彫りの影は、もう浅くなっていた。扉の縁が、平らな石に戻っていく。
# speaker: enemy
# reaction: enemy,sigh
……間に合わなかった。明日、もう一度来ます
# speaker: heroine
# emotion: worried
……光、なくなっちゃった
# speaker: enemy
ええ。いちばんいい所で
# speaker: narrator
{heroine_name}の手の中には、折りたたんだお札が残っていた。
* [お札を、ハーテムの鉛筆の箱に、そっと入れる # option: tip_to_hatem]
    # speaker: narrator
    ハーテムが壁を見ているうちに、{heroine_name}はお札を、画板の脇の鉛筆の箱へ滑りこませた。
    # speaker: heroine
    # emotion: teasing
    助手さんの、取り分
    # speaker: narrator
    小さな声だった。ハーテムは、気づかなかったふりをした。たぶん、ふりだった。
* [お札は、彼女に持たせておく # option: tip_keep]
    # money: +50
    # speaker: heroine
    # emotion: shy
    ……わたしの、初めてのお給料、かな
    # speaker: narrator
    彼女は少し困った顔で、お札を財布の奥にしまった。ハーテムは、鉛筆を削る手を止めなかった。
-
# speaker: narrator
ハーテムがポケットから、半分に折ったパンを出した。乾いて、端が丸まっている。それが昼ごはんらしい。
{ cond("item eg_cairo_taameya held"):
    -> taameya
}
-> horemheb

= taameya
# speaker: heroine
# reaction: heroine,exclamation
あ。……ねえ、あれ
# speaker: narrator
彼女が、こちらの鞄を指さした。タクシーの運転手に持たされた、紙の包みが入っている。
* [包みを、ハーテムに差し出す # option: give_taameya]
    # give: eg_cairo_taameya eg_hatem
    # speaker: narrator
    ハーテムが包みを開けると、揚げた豆の匂いがした。彼の手が止まる。
    # speaker: enemy
    # reaction: enemy,surprised
    # local_word: eg_cairo_word_taameya
    ……ターメイヤ。いいんですか
    # speaker: heroine
    # emotion: happy
    タクシーの運転手さんの、おすそわけの、おすそわけです。……光のおわびも、少し
    # speaker: narrator
    ハーテムは乾いたパンをポケットに戻し、画板を膝にのせたまま、ひと口で半分を食べた。
    # speaker: enemy
    おわびとしては、足りません。……昼ごはんとしては、足ります
* [包みのことは言わずにおく # option: keep_taameya]
    # speaker: narrator
    彼女も、包みには触れなかった。ハーテムは乾いたパンをかじり、また壁を見た。
- -> horemheb

= horemheb
# speaker: enemy
……帰る前に、一つだけ。さっきの客には、言わなかった話です
# speaker: heroine
# reaction: heroine,surprised,question
わたしだけの案内？
# speaker: enemy
あなたが、今日いちばん質問しなかったので
# speaker: enemy
このサッカラには、王になった将軍の墓もあるんです。将軍のうちに、ここに立派な墓を造った
# speaker: enemy
ところが本当に王になったので、王家の谷に、王にふさわしい墓を造り直した。ここの墓は、使われなかった
{ cond("episode eg_luxor_main_valley_of_kings"):
    # speaker: heroine
    # reaction: heroine,surprised
    王家の谷……。行ったのに、気づかなかった。あの谷のどこかに、その人の墓もあるんだ
- else:
    # speaker: heroine
    王家の谷って、ルクソールの？　夜行列車で行ける、あの谷
}
# speaker: enemy
# term: eg_term_horemheb
ホルエムヘブ。行くなら、名前を覚えておいてください。ここに、空いた墓を残していった人です
# speaker: narrator
ハーテムは画板を抱えて、壁の前に寝そべり直した。それから、首だけをこちらへ向けた。
# speaker: enemy
明日は、もう一度来ます。……あなたは、来ないでください
# speaker: heroine
# reaction: heroine,exasperated,sweat
……来ないで、って言われちゃった
# speaker: narrator
ハーテムは、もう彫りのほうを見ていた。耳の鉛筆が、一本足りなかった。
-> END
