INCLUDE modules.ink
-> DONE

// メンフィスとダハシュールの日帰りツアー（cairo.data.json の tours の eg_cairo_tour_dahshur）の行程の場面。7場面。
// 札の書き方は authoring/CONTENT_GUIDE.md の「ツアー」。手本はインド編の gt_agra_tour_fatehpur_sikri.ink。
// 見学の行程は dahshur の一つだけ（地図の出来事 eg_cairo_main_dahshur_battle。案内とクイズは eg_cairo_dahshur.ink）。
// メンフィスは見学の行程にせず、行きの区間（out）の後と、次の区間（to_dahshur）の語りで語る（2026-11-29、メインの会話の決定）。
// 運転手兼ガイドのターレク（31）。カードを持たない古株の社長の会社で、初めて一人で客を案内する。番号を振った説明のカードを三十七枚持ち、カードを読む声と素の声がはっきり違う。
// 販売で中を分ける所は cond("tour eg_cairo_tour_dahshur by <販売>")：
//   宿の支配人（hotel_desk）：ターレクが行く先々で案内する。
//   予約サイト（web）：車と運転手だけ。案内は英語のカード。それでもターレクは、少しずつ話してしまう。
// 流れ：
//   out の前（-1）eg_cairo_tour_dahshur_morning（宿の前。ターレクとカードの束）
//   → out の語り eg_cairo_tour_dahshur_out_leg（南へ。カードの声と素の声。上エジプトと下エジプト）
//   → out の後（+1）eg_cairo_tour_dahshur_memphis（メンフィスの野外博物館。横たわる巨像・アラバスターのスフィンクス・カード十二番の言い間違い）
//   → to_dahshur の語り eg_cairo_tour_dahshur_to_leg（石切り場になった都。軍の土地だったダハシュール。ターレクがカードを見返す）
//   → dahshur（見学の行程：案内 → クイズ → 観察。eg_cairo_dahshur.ink）
//   → dahshur の後（+1）eg_cairo_tour_dahshur_to_car（車へ戻る道。赤いピラミッド。言い間違いを、本人にだけ伝えるか）
//   → back の語り eg_cairo_tour_dahshur_back_leg（ターレクが自分の口で言い直す。どの道でも直す）
//   → back の車の中 eg_cairo_tour_dahshur_back_car（How was my tour?。評価の星は、分からないまま）
// 伝えたかは、フラグ eg_cairo_tarek_told_player（主人公が伝えた）・eg_cairo_tarek_told_her（彼女が伝えた）で読む。
// 文の中に時刻と金額は書かない。土地の事実を言う場面は scenes/catalog.json に出典を書く（out_leg・memphis・to_leg・to_car・back_leg）。ほかは # sources: none。

// 【ツアー】out の前（-1）：宿の前で待つターレク
=== eg_cairo_tour_dahshur_morning ===
# scene
# at: tour eg_cairo_tour_dahshur out
# priority: -2
# person: eg_tarek
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
# photo: eg_album_c156 # photo_caption: 白い車の横の、背の高い男
宿の前に、白い車が一台止まっていた。その横に、背の高い男がまっすぐ立っている。
# speaker: narrator
手には、輪ゴムでまとめた分厚いカードの束。
# speaker: eg_tarek
# cutin: name
おはようございます。本日、運転と案内を務めます、ターレクです。どうぞよろしくお願いいたします
# speaker: narrator
読み上げるような声だった。言い終えると、彼は小さく息を吐いた。
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ご予約は、車と運転手だけ、でしたね。説明は、こちらのカードをどうぞ。英語ですが
    # speaker: narrator
    渡されたカードには、隅に番号が振ってあった。一から三十七まで。
    # speaker: heroine
    # reaction: heroine,surprised
    # voice: eg_cairo_tour_dahshur_morning_003
    三十七枚……。これ、全部、手で書いたんですか？
    # speaker: eg_tarek
    昨日の夜、書き直しました。……ご予約は車だけなので、わたしの口の分は、料金に入っていません。どうぞ、読んでください
    # speaker: narrator
    # photo: eg_album_c157 # photo_caption: 同じ番号の束が、もう一つ
    そう言う彼の手には、同じ番号の束が、もう一つ残っていた。
- else:
    # speaker: narrator
    # photo: eg_album_c158 # photo_caption: おあいこ
    宿の入口で、支配人が手を振っていた。ターレクは、深く頭を下げて応える。
    # speaker: eg_tarek
    会社の車です。……正直に申し上げます。一人でお客さまを案内するのは、今日が初めてです
    # speaker: heroine
    # reaction: heroine,smile
    # voice: eg_cairo_tour_dahshur_morning_002
    わたしたちも、ダハシュールは初めてです。おあいこですね
    # speaker: eg_tarek
    ……おあいこ。カードに書いておきます
}
# speaker: narrator
# photo: eg_album_c159 # photo_caption: ルームミラーを三度
車に乗ると、ターレクはルームミラーの角度を三度直した。
-> END

// 【ツアー】out の語り（宿からメンフィスへ）
=== eg_cairo_tour_dahshur_out_leg ===
# scene
# priority: -1
# at: tour eg_cairo_tour_dahshur out
# background: default_scene
# ambience: eg_amb_taxi_traffic
# speaker: narrator
車は川を渡り、南へ向かった。
# speaker: narrator
# photo: eg_album_c160 # photo_caption: 赤信号ごとに一枚
赤信号のたびに、ターレクは膝の上のカードを一枚めくった。
# speaker: eg_tarek
カード三番。メンフィスは、カイロの南、およそ二十キロ。ナイルの西の岸にありました
# speaker: narrator
読むときの声は、少し高くて、平らだった。信号が青になると、ふつうの声に戻る。
# speaker: eg_tarek
……と、書きました。昨日の夜
# speaker: heroine
# reaction: heroine,smile
# voice: eg_cairo_tour_dahshur_out_leg_001
読む声と、話す声、ぜんぜん違いますね
# speaker: eg_tarek
社長にも言われます。カードを読むと、テレビのニュースみたいだ、と
# speaker: narrator
次の赤信号で、また一枚。
# speaker: eg_tarek
カード四番。メンフィスは、上エジプトと下エジプトの、境目の町でした
{
- cond("done eg_luxor_special_b_train"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_tour_dahshur_out_leg_005
    上と下……。あ、知ってます。南が上、なんですよね。川上だから。ルクソールの駅で、問題に出されました
    # speaker: eg_tarek
    ……そうです。ナイルは、南から北へ流れます
- cond("flag eg_letter_read_1"):
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: eg_cairo_tour_dahshur_out_leg_004
    上と下？　……あ、待って。上る舟は、南へ行くんだった。じゃあ、南が上？
    # speaker: eg_tarek
    そうです。川上だから。ナイルは、南から北へ流れます
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: eg_cairo_tour_dahshur_out_leg_002
    上と下？　地図だと、どっちが上なんですか
    # speaker: eg_tarek
    南が上です。川上だから。ナイルは、南から北へ流れます
}
# speaker: eg_tarek
……今のは、カードに書いていません
# speaker: heroine
# emotion: happy
# voice: eg_cairo_tour_dahshur_out_leg_003
今のは、話す声でした
# speaker: narrator
窓の外で、建物の背が少しずつ低くなっていった。
-> END

// 【ツアー】out の後（+1）：メンフィスの野外博物館
// 終えると eg_cairo_tarek_upper_egypt を立てる。行きの車でターレクが「南が上」を教えたことを、北行きの推理クイズBの彼女の一言が読む（2026-12-08 の二度目の点検 R2-02）。
=== eg_cairo_tour_dahshur_memphis ===
# scene
# at: tour eg_cairo_tour_dahshur out
# priority: +1
# on_done: set eg_cairo_tarek_upper_egypt
# person: eg_tarek
# background: eg_bg_cairo_memphis
# speaker: narrator
ミト・ラヒーナの村のはずれで、車が止まった。昔の都の跡に残っているのは、庭のような小さな博物館だった。
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    カード七番から十二番が、メンフィスです。……どうぞ
    # speaker: narrator
    # photo: eg_album_c161 # photo_caption: 料金に入っていない分
    そう言って、ターレクは一歩下がった。下がったのに、目が中の方から離れない。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_tour_dahshur_memphis_001
    ターレクさん。……話したいこと、ありそうな顔ですけど
    # speaker: eg_tarek
    料金に入っていない分を、……少しだけなら
}
# speaker: narrator
# photo: eg_album_c162 # photo_caption: 寝ている王
屋根の下に、石の王が一人、仰向けに横たわっていた。足の先から頭まで、歩いて何歩もかかる。
# speaker: eg_tarek
# term: eg_term_ramesses_ii
ラムセス2世です。もとは二体で一組の像でした。こちらは、見つかった所の近くで、ずっと横になっている
{ cond("done eg_cairo_main_gem_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: eg_cairo_tour_dahshur_memphis_002
    二体で一組……？　じゃあ、もう一体って
    # speaker: eg_tarek
    大エジプト博物館の、大広間に立っています
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_tour_dahshur_memphis_003
    会ってきました。入ってすぐの所で、ずっと見上げてた。……あの王の、相棒なんだ
- else:
    # speaker: eg_tarek
    もう一体は、いま、大エジプト博物館の大広間に立っています。片方は立って、片方は寝ている
    # speaker: heroine
    # voice: eg_cairo_tour_dahshur_memphis_004
    じゃあ、博物館に行ったら、相棒に会えるんだ
}
# speaker: eg_tarek
見つかったのは、二百年ほど前です。この寝ている方は、イギリスの博物館に贈ろう、という話もあったそうです
# speaker: eg_tarek
でも、断られた。重すぎて、船で運べないから
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_tour_dahshur_memphis_005
大きすぎて、もらい手がいなかった王さま……
# speaker: eg_tarek
おかげで、ここにいられます。……これは、カードにありません。社長に聞いた話です
# speaker: narrator
# photo: eg_album_c163 # photo_caption: アラバスターのスフィンクス
庭の奥に、白っぽい石のスフィンクスがいた。顔はおだやかで、前足をそろえている。
# speaker: eg_tarek
# term: eg_term_alabaster
カード十一番。アラバスターのスフィンクスです
# speaker: eg_tarek
# term: eg_term_thutmose_iv
アメンヘテプ2世か、トトメス4世の時代に彫られたものだろう、と言われています
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    # voice: eg_cairo_tour_dahshur_memphis_006
    トトメス4世って……夢の碑文の王子？
    # speaker: eg_tarek
    # term: eg_term_dream_stele
    はい。ギザの大きなスフィンクスの足もとに、夢の石を建てた王です
- else:
    # speaker: heroine
    # voice: eg_cairo_tour_dahshur_memphis_007
    トトメス4世？
    # speaker: eg_tarek
    # term: eg_term_dream_stele
    ギザの大きなスフィンクスの足もとに、夢の石を建てた王です。夢を見て、王になったと書かせた
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: eg_cairo_tour_dahshur_memphis_010
    夢で、王さまに……？　夢って、そんなに頼りになるの
}
# speaker: heroine
# voice: eg_cairo_tour_dahshur_memphis_009
夢を見た王子が、王になってから、ここで彫らせたのかもしれないんだ
# speaker: eg_tarek
かもしれない、です。カードにも、「と言われています」と書きました
# speaker: narrator
ターレクは次のカードをめくり、少し背筋を伸ばした。読む声になる。
# speaker: eg_tarek
# term: eg_term_ptah
カード十二番。メンフィスという名前は、この町の大神殿、プタハの神殿の名前から生まれました
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: narrator
    手元のカードの十二番を見ると、最初の一語は Memphis ではなく、Egypt だった。
- else:
    # speaker: narrator
    # photo: eg_album_c164 # photo_caption: Memphis ではなく、Egypt
    カードの文字が、こちらからも見えた。最初の一語は Memphis ではなく、Egypt だった。
}
# speaker: narrator
{heroine_name}も見ていた。目が合うと、彼女は小さく首を振った。今は、言わないで、と。
# speaker: eg_tarek
……では、次へ。日が高くなる前に、ダハシュールへ参りましょう
-> END

// 【ツアー】to_dahshur の語り（メンフィスからダハシュールへ）
=== eg_cairo_tour_dahshur_to_leg ===
# scene
# priority: -1
# at: tour eg_cairo_tour_dahshur to_dahshur
# background: default_scene
# speaker: narrator
車がミト・ラヒーナの村を離れていく。振り返っても、昔の都らしいものは、何も見えなかった。
# speaker: heroine
# emotion: neutral
# voice: eg_cairo_tour_dahshur_to_leg_001
都だったのに、残ってるもの、少なかったですね。神殿とか、王さまの宮殿とか
# speaker: eg_tarek
石が、引っ越したんです。都が寂れると、神殿も墓も、石切り場になった
# speaker: eg_tarek
その石で、近くにフスタートの町が建った。のちには、カイロの町も
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_cairo_tour_dahshur_to_leg_002
じゃあ、カイロの街を歩いてたら、メンフィスを踏んでたかもしれないんだ
# speaker: eg_tarek
かもしれない、です
# speaker: narrator
# photo: eg_album_c166 # photo_caption: 緑が消えて、砂の台地
やがて、道の片側から緑が消えた。西に、砂の台地が続いている。
# speaker: eg_tarek
カード二十番。ダハシュールは、長いあいだ軍の土地で、旅行者は入れませんでした。開いたのは、一九九六年です
# speaker: eg_tarek
ですから、ギザより、ずっと静かです
# speaker: narrator
それきり、ターレクは黙った。信号のない道なのに、彼は何度か、膝の上の束をめくり返していた。
# speaker: narrator
# photo: eg_album_c167 # photo_caption: 十二番のあたりで止まる指
同じ所で、指が止まる。十二番のあたりだった。
# speaker: narrator
{heroine_name}が、こちらにだけ聞こえる声で言った。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_tour_dahshur_to_leg_003
……気づいたのかな、ターレクさん
-> END

// 【ツアー】dahshur の後（+1）：見学を終えて車へ戻る道。言い間違いを、本人にだけ伝えるか
=== eg_cairo_tour_dahshur_to_car ===
# scene
# at: tour eg_cairo_tour_dahshur dahshur
# priority: +1
# person: eg_tarek
# background: eg_bg_cairo_dahshur
# speaker: narrator
# photo: eg_album_c168 # photo_caption: 振り返る赤いピラミッド
車へ戻る道で、{heroine_name}は何度も北を振り返った。赤いピラミッドが、砂の向こうで低く光っている。
# speaker: heroine
# voice: eg_cairo_tour_dahshur_to_car_001
あっちも、近くで見たかったな
# speaker: eg_tarek
あのピラミッドを、土地の人は、コウモリのピラミッド、とも呼びます
# speaker: heroine
# emotion: smile
# voice: eg_cairo_tour_dahshur_to_car_002
コウモリ……。中に住んでるのかな
# speaker: eg_tarek
……それは、カードにありません
# speaker: narrator
# photo: eg_album_c169 # photo_caption: 一人で束を見下ろす
車の横まで来ると、ターレクは少し離れて、一人でカードの束を見下ろしていた。輪ゴムを外して、また掛けて。
# speaker: heroine
# voice: eg_cairo_tour_dahshur_to_car_003
……さっきの、メンフィスの名前のこと
# speaker: heroine
# emotion: worried
# voice: eg_cairo_tour_dahshur_to_car_004
言った方がいいのかな。でも、人前で言われたら、わたしならつらい
* [「ターレクさんに、そっと伝えてくる」 # option: player_tells]
    # set: eg_cairo_tarek_told_player
    # speaker: narrator
    ターレクのそばへ行き、カードの番号と、最初の一語のことだけを伝えた。
    # speaker: eg_tarek
    ……やっぱり。車の中で、気づいていました。言い出せなくて
    # speaker: eg_tarek
    ありがとうございます。お二人だけのときで、よかった
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_tour_dahshur_to_car_005
    ありがとう。わたしも、どう言おうか考えてたところ
* [「言うなら、君から言ってあげて」 # option: her_tells]
    # set: eg_cairo_tarek_told_her
    # speaker: narrator
    彼女は一度うなずいて、ターレクのそばへ歩いていった。
    # speaker: heroine
    # voice: eg_cairo_tour_dahshur_to_car_006
    ターレクさん。カードの十二番、最初の一語……Egypt、でしたよね
    # speaker: eg_tarek
    ……はい。車の中で、気づいていました。言い出せなくて
    # speaker: heroine
    # voice: eg_cairo_tour_dahshur_to_car_007
    わたしも、よく読み間違えます。声に出すと、目が先に行っちゃうから
    # speaker: eg_tarek
    ……ありがとうございます
    # speaker: narrator
    # photo: eg_album_c171 # photo_caption: 少し得意で、少し照れて
    戻ってきた彼女は、少しだけ得意そうで、少しだけ照れていた。
* [「言わないでおこう。たぶん、もう気づいてる」 # option: let_him]
    # speaker: heroine
    # voice: eg_cairo_tour_dahshur_to_car_008
    ……うん。そうかもしれない。さっき、「それでも」って言いかけてたし
    # speaker: heroine
    # voice: eg_cairo_tour_dahshur_to_car_009
    自分で気づいたなら、自分で言いたいよね
- -> END

// 【ツアー】back の語り（ダハシュールから宿へ）。ターレクは、どの道でも自分の口で言い直す
=== eg_cairo_tour_dahshur_back_leg ===
# scene
# priority: -2
# at: tour eg_cairo_tour_dahshur back
# background: default_scene
# ambience: eg_amb_taxi_traffic
# speaker: narrator
帰りの道で、ターレクは信号のたびに、ルームミラーの中のこちらを見た。三つ目の信号で、口を開いた。
# speaker: eg_tarek
お二人に、訂正があります。カード十二番です
# speaker: eg_tarek
メンフィスで、わたしは、メンフィスの名はプタハの神殿から、と言いました。間違いです
# speaker: eg_tarek
神殿の名から生まれたのは、エジプトという、国の名前のほうです。そう考えられています
# speaker: eg_tarek
メンフィスの名は、ペピ1世という王の、ピラミッドの名から。メン・ネフェル。……永く、美しい、という意味です
{
- cond("flag eg_cairo_tarek_told_her"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_tour_dahshur_back_leg_001
    言い直さなくても、よかったのに
    # speaker: eg_tarek
    言われたから、ではありません。カードを書いたのも、わたしなので
- cond("flag eg_cairo_tarek_told_player"):
    # speaker: eg_tarek
    教えていただいたので。……でも、今度は、カードを見ないで言いたかった
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_tour_dahshur_back_leg_002
    今の、ちゃんと話す声でした
- else:
    # speaker: heroine
    # reaction: heroine,surprised
    # voice: eg_cairo_tour_dahshur_back_leg_003
    ……自分で、気づいてたんですね
    # speaker: eg_tarek
    気づいたのは、ダハシュールへ向かう車の中です。言えたのは、今です。遅いガイドです
    # speaker: heroine
    # voice: eg_cairo_tour_dahshur_back_leg_004
    遅くないです。わたしたち、まだ車の中にいるもん
}
# speaker: narrator
# photo: eg_album_c172 # photo_caption: ダッシュボードに伏せた一枚
ターレクは前を向いたまま、少しだけ笑った。それから、膝の上の束から一枚を抜いて、ダッシュボードに伏せた。
-> END

// 【ツアー】back の車の中の交流（語りの後、着く前）
=== eg_cairo_tour_dahshur_back_car ===
# scene
# title: 星はいくつ
# at: tour eg_cairo_tour_dahshur back
# priority: -1
# person: eg_tarek
# sources: none
# background: default_scene
# speaker: narrator
# photo: eg_album_c173 # photo_caption: How was my tour?
宿が近づくと、ターレクはカードの束を、助手席に置いた。
# speaker: eg_tarek
最後に一つだけ、英語で聞いてもいいですか。社長に、必ず聞けと言われています
# speaker: eg_tarek
How was my tour?
* [自分の間違いを、自分で直した。そこを覚えていると思う。 # option: fixed_it]
    # speaker: eg_tarek
    ……間違えたところを、覚えられるんですか
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_tour_dahshur_back_car_001
    間違えたところと、直したところ。二つで一組です
* [正直に言うと？　カードは少なめで、あなたの話をもっと。 # option: fewer_cards]
    # speaker: eg_tarek
    カードにないことを話すと、また間違えるかもしれません
    # speaker: heroine
    # reaction: heroine,smile,music
    # voice: eg_cairo_tour_dahshur_back_car_002
    間違えたら、また直せばいいと思う。今日みたいに
* [星を五つ、つけます。 # option: five_stars]
    # speaker: eg_tarek
    ……まだ、つけないでください。宿に着くまでが、ツアーです
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_tour_dahshur_back_car_003
    ふふ。じゃあ、降りてから考えます
-
# speaker: narrator
# photo: eg_album_c174 # photo_caption: 星を聞かずに
宿の前で車を降りると、ターレクは深く頭を下げた。評価の星がいくつになるのか、彼は聞かないまま帰っていった。
# speaker: heroine
# voice: eg_cairo_tour_dahshur_back_car_004
次のツアーまでに、カード、何枚に減らすかな
-> END
