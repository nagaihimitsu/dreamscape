INCLUDE modules.ink
-> DONE

// サッカラ（ジェセル王の階段ピラミッド）の場所のファイル。設計：authoring/journeys/egypt/drafts/STORY_DESIGN.md の3章「サッカラ」・4章・6章。
// 流れ：（初めてタクシーでサッカラへ向かうとき）運転手アシュラフの昼ごはん → 観光案内 → クイズ（大学院生のハーテム）。
// 案内では、クイズの答え（本物のイムホテプ・入れない礼拝堂・呪いの文の宛て先）を先に言わない。
// アシュラフにもらったターメイヤ（品物 eg_cairo_taameya）を持っていれば、クイズの後にハーテムへ渡せる（その品物のただ一つの使い道）。
// クイズを終えると、手がかり eg_clue_cairo_saqqara_curse（本物の呪いの文）と eg_clue_cairo_horemheb（王家の谷へ移った将軍の墓）を記録する。
// 土地の事実を言う寄り道は scenes/catalog.json に出典を書く（eg_cairo_trip_saqqara_taxi）。

// 【寄り道】サッカラへのタクシー（初めてタクシーでサッカラへ向かうとき。動く前）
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
息子だ。……あとで、かけ直す
# speaker: narrator
電話を伏せると、アシュラフは少し黙った。乗ってから、初めての沈黙だった。
# speaker: eg_ashraf
十七だ。大学へ行けと言ってるのに、運転手になりたいって言うんだ。俺の横に乗って、道を全部覚えちまった
# speaker: heroine
反対、してるんですか？
# speaker: eg_ashraf
してる。……してるけど、言われるたびに、顔が笑っちまう。困るよ
# speaker: heroine
# emotion: smile
困ってる顔には、見えないです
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
{heroine_name}が、片方の穴をのぞいた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わっ……！　誰か座ってる。目が、合った
# speaker: narrator
穴の向こうにいるのは、腰かけた王の像だ。いま置かれているのは、写しだという。
# speaker: narrator
王の魂はこの像に宿り、二つの穴から、毎日の儀式や、焚かれる香を見ていたと考えられている。
# speaker: heroine
ずっと、ここから外を見てたんだ。……今日は、わたしたちが見られてるね
# speaker: narrator
来た道を戻るころには、日の傾きが少し変わっていた。周壁の溝に、細い影ができている。
# speaker: heroine
あ、今の光、きれい。帰る前に、あの扉の写真を撮っておきたいな
-> END

// 【クイズ】battles/catalog.json の eg_cairo_main_saqqara_battle の storyId がこの knot を指す。1本の流れ（-> quiz(n) -> でクイズ）。
// ハーテムは名乗るまで、人物 eg_hatem の呼び名（# unnamed）で話し、名乗ってからは相手（enemy）。
// 反転：ハーテムがエジプト学を志したきっかけは『ハムナプトラ』だった。スケッチは光に間に合わない（明日もう一度来る）。
=== eg_cairo_main_saqqara_battle ===
# scene: battle
# on_done: clue eg_clue_cairo_saqqara_curse
# on_done: clue eg_clue_cairo_horemheb
# background: eg_bg_cairo_saqqara
# speaker: narrator
周壁の前で、{heroine_name}が携帯を構えた。斜めの光で、彫った扉の縁がくっきり浮いている。
# speaker: eg_hatem
# unnamed
待って。そこに立たないで
# speaker: heroine
# reaction: heroine,surprised,exclamation
えっ
# speaker: eg_hatem
# unnamed
……光が、変わるので
# speaker: narrator
壁の影に、男が一人しゃがんでいた。膝に画板、耳に鉛筆。紙の上で、扉の彫りが半分だけ線になっている。
# speaker: heroine
# emotion: worried
ごめんなさい。影、入っちゃいました？
# speaker: eg_hatem
# unnamed
少しだけ。まだ大丈夫です。この彫りは、光が斜めのうちしか、深さが見えないんです
# speaker: heroine
写真じゃなくて、描いてるんですね
# speaker: enemy
# cutin: name
ハーテムです。大学院で、碑文や壁の彫りを写しています。写真だと平らになる。鉛筆で写すと、手が深さを覚えるんです
# speaker: narrator
そこから、説明が止まらなくなった。紙の選び方。鉛筆の硬さ。影が指一本ぶん動くまでに、何本の線を引けるか。
# speaker: narrator
通りがかった団体の男が、彼に英語で声をかけた。映画の悪役、イムホテプの墓はどこか、と。
# speaker: enemy
# reaction: enemy,sigh
……知りません
# speaker: narrator
男が行ってしまうと、ハーテムは鉛筆を耳に戻した。
# speaker: enemy
今日、三人目です。あの映画、撮ったのはモロッコですよ。エジプトじゃない。なのに名前だけ、ここへ探しに来る
# speaker: heroine
# emotion: teasing
じゃあ、本物のイムホテプのこと、教えてもらえますか。映画じゃないほう
-> quiz(1) ->
# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: enemy
    # reaction: enemy,surprised
    # term: eg_term_djoser
    # term: eg_term_imhotep
    ……そうです。石で建てることを始めた、と伝えられる人。映画は、その人の名前を、ミイラにつけたんです
- else:
    # speaker: enemy
    # term: eg_term_djoser
    # term: eg_term_imhotep
    本物は、ジェセル王の大臣です。この階段を設計したと、多くの学者が考えている人
}
# speaker: heroine
映画のおかげで、名前だけは世界中に知られてるんだ
# speaker: enemy
最悪の知られ方です
# speaker: narrator
言ってから、ハーテムは少し考える顔をした。
# speaker: enemy
……最悪、とまでは、言いませんけど
# speaker: narrator
理由は言わなかった。代わりに、空を見上げて、日の高さを確かめた。
# speaker: enemy
光が動く。中庭へ行きます。一緒に来るなら、影に気をつけてください
# speaker: narrator
ピラミッドの東の中庭に、小さな礼拝堂が並んでいた。どの壁にも扉が彫ってあるのに、入る口が一つもない。
# speaker: heroine
ここも、入れない扉だ
# speaker: enemy
入れません。何のための建物だと思います？
-> quiz(2) ->
# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: enemy
    そう。……ここの職人は、見せる相手のいない仕事を、いちばん丁寧にやったんです
- else:
    # speaker: enemy
    生きている客のための建物じゃないんです。ここの職人は、見せる相手のいない仕事を、いちばん丁寧にやった
}
# speaker: enemy
わたしの論文と同じです。書き上げても、読むのは、たぶん三人
# speaker: heroine
# reaction: heroine,surprised,question
三人しか読まないのに、書くの？
# speaker: enemy
三人が読めば、四人目が来るかもしれない
# speaker: heroine
# emotion: smile
四人目、わたしじゃだめですか。日本語に訳してくれたら
# speaker: enemy
……訳す方が、論文より時間がかかります
# speaker: narrator
中庭を出ると、ハーテムは砂地の向こうを鉛筆で指した。低い四角い墓が、いくつも砂に埋もれている。
# speaker: enemy
# term: eg_term_tutankhamun
呪いの話をしに来る人も多いんです。ツタンカーメンの呪い、ってやつ
# speaker: heroine
あ、聞いたことある。墓に入った人が、次々に……っていう
# speaker: enemy
その話は、ここでは置いておきます。本物の呪いの文なら、あっちにある。古い役人たちの墓に
-> quiz(3) ->
# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: enemy
    そうです。泥棒より、墓の世話をする神官に。墓を大事にしろ、清らかに保て、と
- else:
    # speaker: enemy
    泥棒より、墓の世話をする神官に宛てたものらしい。墓を大事にしろ、清らかに保て、と
}
# speaker: heroine
# emotion: teasing
それって……「ちゃんと掃除しないと、たたります」？
# speaker: heroine
掃除当番への張り紙みたい
# speaker: narrator
ハーテムは、こらえようとして、こらえきれなかった。笑うと、急に子どもっぽい顔になった。
# speaker: enemy
# reaction: enemy,smile
論文に、その一文を書きたい。……書けませんけど
# speaker: narrator
笑いがおさまると、彼は画板の端を指でこすった。
# speaker: enemy
……白状します。わたしがこの道に来たきっかけ、あの映画なんです。十二のとき、いとこの家のテレビで観た
# speaker: enemy
さっきの人たちに怒る資格は、ないんですよね
# speaker: heroine
# emotion: smile
わたしも、きっかけは軽いよ。宿で絵はがきを一枚もらっただけで、その続きが気になって仕方ないんだから
{ cond("city luxor"):
    # speaker: heroine
    ……それで、王家の谷まで行っちゃったし
}
# speaker: heroine
軽くても、ここまで来たのは本当でしょ？
# speaker: narrator
ハーテムは答えずに、壁を振り返った。扉の彫りの影は、もう浅くなっていた。
# speaker: enemy
# reaction: enemy,sigh
……間に合わなかった。明日、もう一度来ます
# speaker: narrator
彼はポケットから、半分に折ったパンを出した。乾いて、端が丸まっている。それが昼ごはんらしい。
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
    タクシーの運転手さんの、おすそわけの、おすそわけです
    # speaker: narrator
    ハーテムは乾いたパンをポケットに戻し、画板を膝にのせたまま、ひと口で半分を食べた。
    # speaker: enemy
    明日は、もう少し早く来ます。……光にも、昼ごはんにも
* [包みのことは言わずにおく # option: keep_taameya]
    # speaker: narrator
    彼女も、それ以上は言わなかった。ハーテムは乾いたパンをかじり、また壁を見た。
- -> horemheb

= horemheb
# speaker: enemy
そうだ。帰る前に、一つだけ。このサッカラには、王になった将軍の墓もあるんです
# speaker: enemy
将軍のうちに、ここに立派な墓を造った。ところが本当に王になったので、王家の谷に、王にふさわしい墓を造り直した
# speaker: enemy
ここの墓は、使われなかった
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
ハーテムは画板を抱えて、まだ影の残る壁の方へ戻っていった。
# speaker: heroine
明日は、間に合うといいね
-> END
