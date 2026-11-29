INCLUDE modules.ink
-> DONE

// メンフィスとダハシュールの日帰りツアー（tours/eg_cairo_tour_dahshur.json）の場面。7場面。
// 札の書き方は authoring/CONTENT_GUIDE.md の「ツアー」。手本はインド編の gt_agra_tour_fatehpur_sikri.ink。
// ツアーにはクイズを置かない（2026-11-29、メインの会話の決定）。見学の中身は、区間の後の場面（+1）に書いた。
//   見学の行程（memphis・dahshur）の地図の出来事は、制作中の印（pending_content）のまま。クイズのない見学を開ける仕組みができたら、
//   中身を見学の行程へ移すかを決める（authoring/journeys/egypt/drafts/writers/unit6-saqqara-river.md の「メインの会話へ」）。
// 運転手兼ガイドのターレク（31）。叔父の会社で、初めて一人で客を案内する。番号を振った説明のカードを四十二枚持ち、カードを読む声と素の声がはっきり違う。
// 販売で中を分ける所は cond("tour eg_cairo_tour_dahshur by <販売>")：
//   宿の受付（hotel_desk）：ターレクが行く先々で案内する。
//   予約サイト（web）：車と運転手だけ。案内は英語のカード。それでもターレクは、少しずつ話してしまう。
// 流れ：
//   out の前（-1）eg_cairo_tour_dahshur_morning（宿の前。ターレクとカードの束）
//   → out の語り eg_cairo_tour_dahshur_out_leg（南へ。カードの声と素の声。上エジプトと下エジプト）
//   → out の後（+1）eg_cairo_tour_dahshur_memphis（横たわる巨像・アラバスターのスフィンクス・カード十二番の言い間違い）
//   → memphis（見学の行程）
//   → to_dahshur の語り eg_cairo_tour_dahshur_to_leg（軍の土地だったダハシュール。ターレクがカードを見返す）
//   → to_dahshur の後（+1）eg_cairo_tour_dahshur_bent（屈折ピラミッドと赤いピラミッド。言い間違いを、本人にだけそっと伝えるか）
//   → dahshur（見学の行程）
//   → back の語り eg_cairo_tour_dahshur_back_leg（ターレクが自分の口で言い直す。どの道でも直す）
//   → back の車の中 eg_cairo_tour_dahshur_back_car（How was my tour?。評価の星は、分からないまま）
// 伝えたかは、フラグ eg_cairo_tarek_told_player（主人公が伝えた）・eg_cairo_tarek_told_her（彼女が伝えた）で読む。
// 文の中に時刻と金額は書かない。土地の事実を言う場面は scenes/catalog.json に出典を書く（out_leg・memphis・to_leg・bent・back_leg）。ほかは # sources: none。

// 【ツアー】out の前（-1）：宿の前で待つターレク
=== eg_cairo_tour_dahshur_morning ===
# scene: talk
# at: tour eg_cairo_tour_dahshur out
# priority: -1
# person: eg_tarek
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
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
    渡されたカードには、隅に番号が振ってあった。一から四十二まで。
    # speaker: heroine
    # reaction: heroine,surprised
    四十二枚……。これ、全部、手で書いたんですか？
    # speaker: eg_tarek
    昨日の夜、書き直しました。……あ、いえ。わたしは運転手ですから、話しません。どうぞ、読んでください
- else:
    # speaker: narrator
    宿の入口で、受付のナビールが手を振っていた。ターレクは、深く頭を下げて応える。
    # speaker: eg_tarek
    叔父の会社の車です。……正直に申し上げます。一人でお客さまを案内するのは、今日が初めてです
    # speaker: heroine
    # reaction: heroine,smile
    わたしたちも、ダハシュールは初めてです。おあいこですね
    # speaker: eg_tarek
    ……おあいこ。カードに書いておきます
}
# speaker: narrator
車に乗ると、ターレクはルームミラーの角度を三度直した。
-> END

// 【ツアー】out の語り（宿からメンフィスへ）
=== eg_cairo_tour_dahshur_out_leg ===
# scene: tour_leg
# at: tour eg_cairo_tour_dahshur out
# background: default_scene
# speaker: narrator
車は川を渡り、南へ向かった。
# speaker: narrator
赤信号のたびに、ターレクは膝の上のカードを一枚めくった。
# speaker: eg_tarek
カード三番。メンフィスは、カイロの南、およそ二十キロ。ナイルの西の岸にありました
# speaker: narrator
読むときの声は、少し高くて、平らだった。信号が青になると、ふつうの声に戻る。
# speaker: eg_tarek
……と、書きました。昨日の夜
# speaker: heroine
# reaction: heroine,smile
読む声と、話す声、ぜんぜん違いますね
# speaker: eg_tarek
叔父にも言われます。カードを読むと、テレビのニュースみたいだ、と
# speaker: narrator
次の赤信号で、また一枚。
# speaker: eg_tarek
カード四番。メンフィスは、上エジプトと下エジプトの、境目の町でした
# speaker: heroine
# reaction: heroine,surprised,question
上と下？　地図だと、どっちが上なんですか
# speaker: eg_tarek
南が上です。川上だから。ナイルは、南から北へ流れます
# speaker: eg_tarek
……今のは、カードに書いていません
# speaker: heroine
# emotion: happy
今のは、話す声でした
# speaker: narrator
窓の外で、建物の背が少しずつ低くなっていった。
-> END

// 【ツアー】out の後（+1）：メンフィスの野外博物館
=== eg_cairo_tour_dahshur_memphis ===
# scene: talk
# at: tour eg_cairo_tour_dahshur out
# priority: +1
# person: eg_tarek
# background: eg_bg_cairo_memphis
# speaker: narrator
ミト・ラヒーナの村のはずれで、車が止まった。昔の都の跡に残っているのは、庭のような小さな博物館だった。
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    カード七番から十二番が、メンフィスです。……どうぞ
    # speaker: narrator
    そう言って、ターレクは一歩下がった。下がったのに、目が中の方から離れない。
    # speaker: heroine
    # emotion: teasing
    ターレクさん。……話したいこと、ありそうな顔ですけど
    # speaker: eg_tarek
    運転手は、話しません。……少しだけなら
}
# speaker: narrator
屋根の下に、石の王が一人、仰向けに横たわっていた。足の先から頭まで、歩いて何歩もかかる。
# speaker: eg_tarek
ラムセス2世です。もとは二体で一組の像でした。こちらは、見つかった所の近くで、ずっと横になっている
{ cond("episode eg_cairo_main_gem"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    二体で一組……？　じゃあ、もう一体って
    # speaker: eg_tarek
    大エジプト博物館の、大広間に立っています
    # speaker: heroine
    # emotion: happy
    会ってきました。入ってすぐの所で、ずっと見上げてた。……あの王の、相棒なんだ
- else:
    # speaker: eg_tarek
    もう一体は、いま、大エジプト博物館の大広間に立っています。片方は立って、片方は寝ている
    # speaker: heroine
    じゃあ、博物館に行ったら、相棒に会えるんだ
}
# speaker: eg_tarek
見つかったのは、二百年ほど前です。この寝ている方は、イギリスの博物館に贈ろう、という話もあったそうです
# speaker: eg_tarek
でも、断られた。重すぎて、船で運べないから
# speaker: heroine
# emotion: teasing
大きすぎて、もらい手がいなかった王さま……
# speaker: eg_tarek
おかげで、ここにいられます。……これは、カードにありません。叔父に聞いた話です
# speaker: narrator
庭の奥に、白っぽい石のスフィンクスがいた。顔はおだやかで、前足をそろえている。
# speaker: eg_tarek
カード十一番。アラバスターのスフィンクスです
# speaker: eg_tarek
アメンヘテプ2世か、トトメス4世の時代に彫られたものだろう、と言われています
{ cond("episode eg_cairo_main_great_sphinx"):
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    トトメス4世って……夢の碑文の王子？
    # speaker: eg_tarek
    はい。ギザの大きなスフィンクスの足もとに、夢の石を建てた王です
- else:
    # speaker: heroine
    トトメス4世？
    # speaker: eg_tarek
    ギザの大きなスフィンクスの足もとに、夢の石を建てた王です。夢を見て、王になったと書かせた
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    あ、宿でもらった絵はがきの……
}
# speaker: heroine
夢を見た王子が、王になってから、ここで彫らせたのかもしれないんだ
# speaker: eg_tarek
かもしれない、です。カードにも、「と言われています」と書きました
# speaker: narrator
ターレクは次のカードをめくり、少し背筋を伸ばした。読む声になる。
# speaker: eg_tarek
カード十二番。メンフィスという名前は、この町の大神殿、プタハの神殿の名前から生まれました
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: narrator
    手元のカードの十二番を見ると、最初の一語は Memphis ではなく、Egypt だった。
- else:
    # speaker: narrator
    カードの文字が、こちらからも見えた。最初の一語は Memphis ではなく、Egypt だった。
}
# speaker: narrator
{heroine_name}も見ていた。目が合うと、彼女は小さく首を振った。今は、言わないで、と。
# speaker: eg_tarek
……では、次へ。日が高くなる前に、ダハシュールへ参りましょう
-> END

// 【ツアー】to_dahshur の語り（メンフィスからダハシュールへ）
=== eg_cairo_tour_dahshur_to_leg ===
# scene: tour_leg
# at: tour eg_cairo_tour_dahshur to_dahshur
# background: default_scene
# speaker: narrator
村を抜けると、道の片側から緑が消えた。西に、砂の台地が続いている。
# speaker: eg_tarek
カード二十番。ダハシュールは、長いあいだ軍の土地で、旅行者は入れませんでした。開いたのは、一九九六年です
# speaker: eg_tarek
ですから、ギザより、ずっと静かです
# speaker: narrator
それきり、ターレクは黙った。信号のない道なのに、彼は何度か、膝の上の束をめくり返していた。
# speaker: narrator
同じ所で、指が止まる。十二番のあたりだった。
# speaker: narrator
{heroine_name}が、こちらにだけ聞こえる声で言った。
# speaker: heroine
# emotion: worried
……気づいたのかな、ターレクさん
-> END

// 【ツアー】to_dahshur の後（+1）：屈折ピラミッドと赤いピラミッド。言い間違いを、本人にだけ伝えるか
=== eg_cairo_tour_dahshur_bent ===
# scene: talk
# at: tour eg_cairo_tour_dahshur to_dahshur
# priority: +1
# person: eg_tarek
# background: eg_bg_cairo_dahshur
# speaker: narrator
車を降りると、風の音しかしなかった。砂の上に、形の変わったピラミッドが一つ立っている。
# speaker: narrator
下の方は急な坂。途中から、角度がふっとゆるくなる。肩をすくめたような形だった。
# speaker: heroine
# reaction: heroine,surprised,question
……途中で、折れてる？
# speaker: eg_tarek
屈折ピラミッド。スネフェル王のピラミッドです
# speaker: eg_tarek
急な角度で積み始めて、石の重さで危うくなった。それで途中から、角度をゆるめた
# speaker: eg_tarek
ほかの説もあります。カードには、いちばん多い説を書きました
# speaker: heroine
失敗したところを、そのまま残したんだ
# speaker: eg_tarek
はい。そして王は、すぐ近くに、もう一つ造らせた。初めから、ゆるい角度で
# speaker: narrator
ターレクが北を指さした。砂の向こうに、赤みがかった、低く広いピラミッドが見える。
# speaker: eg_tarek
赤いピラミッドです。土地の人は、コウモリのピラミッド、とも呼びます
# speaker: heroine
# emotion: smile
コウモリ……。中に住んでるのかな
# speaker: eg_tarek
……それは、カードにありません
{ cond("episode eg_cairo_main_saqqara"):
    # speaker: eg_tarek
    スネフェル王は、ここに、サッカラの階段ピラミッドに負けないものを、と考えたそうです
    # speaker: heroine
    サッカラの階段、見てきました。あの次が、これなんだ。階段から、まっすぐな坂へ
- else:
    # speaker: eg_tarek
    北のサッカラに、もっと古い、階段のピラミッドがあります。スネフェル王は、あれに負けないものを、と考えたそうです
}
# speaker: narrator
近づくと、下の方の表面は、思ったよりなめらかだった。白っぽい石が、まだ多く残っている。
# speaker: eg_tarek
外を覆っていた化粧石です。ギザでは、ほとんど剥がされてしまった石
# speaker: eg_tarek
ここは角度が急すぎて、盗みに登るのが危なかった。……そう考えられています
# speaker: heroine
# emotion: teasing
困った角度のおかげで、きれいなまま残ったんだ
# speaker: narrator
車へ戻る前、ターレクは一人で、カードの束を見下ろしていた。輪ゴムを外して、また掛けて。
# speaker: heroine
……さっきの、メンフィスの名前のこと
# speaker: heroine
# emotion: worried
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
    ありがとう。わたしも、どう言おうか考えてたところ
* [「言うなら、君から言ってあげて」 # option: her_tells]
    # set: eg_cairo_tarek_told_her
    # speaker: narrator
    彼女は一度うなずいて、ターレクのそばへ歩いていった。
    # speaker: heroine
    ターレクさん。カードの十二番、最初の一語……Egypt、でしたよね
    # speaker: eg_tarek
    ……はい。車の中で、気づいていました。言い出せなくて
    # speaker: heroine
    わたしも、よく読み間違えます。声に出すと、目が先に行っちゃうから
    # speaker: eg_tarek
    ……ありがとうございます
    # speaker: narrator
    戻ってきた彼女は、少しだけ得意そうで、少しだけ照れていた。
* [「言わないでおこう。たぶん、もう気づいてる」 # option: let_him]
    # speaker: heroine
    ……うん。そうかもしれない。さっきから、何度もカードを見返してたし
    # speaker: heroine
    自分で気づいたなら、自分で言いたいよね
- -> END

// 【ツアー】back の語り（ダハシュールから宿へ）。ターレクは、どの道でも自分の口で言い直す
=== eg_cairo_tour_dahshur_back_leg ===
# scene: tour_leg
# at: tour eg_cairo_tour_dahshur back
# background: default_scene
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
    言い直さなくても、よかったのに
    # speaker: eg_tarek
    言われたから、ではありません。カードの声じゃなくて、自分の声で言いたかった
- cond("flag eg_cairo_tarek_told_player"):
    # speaker: eg_tarek
    教えていただいたので。……でも、言い直すのは、自分の口でしたかった
    # speaker: heroine
    # emotion: smile
    今の、ちゃんと話す声でした
- else:
    # speaker: heroine
    # reaction: heroine,surprised
    ……自分で、気づいてたんですね
    # speaker: eg_tarek
    気づいたのは、ダハシュールへ向かう車の中です。言えたのは、今です。遅いガイドです
    # speaker: heroine
    遅くないです。わたしたち、まだ車の中にいるもん
}
# speaker: narrator
ターレクは前を向いたまま、少しだけ笑った。それから、膝の上の束から一枚を抜いて、ダッシュボードに伏せた。
-> END

// 【ツアー】back の車の中の交流（語りの後、着く前）
=== eg_cairo_tour_dahshur_back_car ===
# scene: encounter
# title: 星はいくつ
# at: tour eg_cairo_tour_dahshur back
# priority: after leg
# person: eg_tarek
# sources: none
# background: default_scene
# speaker: narrator
宿が近づくと、ターレクはカードの束を、助手席に置いた。
# speaker: eg_tarek
最後に一つだけ、英語で聞いてもいいですか。叔父に、必ず聞けと言われています
# speaker: eg_tarek
How was my tour?
* [You fixed your own mistake. That's what I'll remember. # option: fixed_it # translation: 自分の間違いを、自分で直した。そこを覚えていると思う。]
    # speaker: eg_tarek
    ……間違えたところを、覚えられるんですか
    # speaker: heroine
    # emotion: smile
    間違えたところと、直したところ。二つで一組です
* [Honestly? Fewer cards, more of you. # option: fewer_cards # translation: 正直に言うと？　カードは少なめで、あなたの話をもっと。]
    # speaker: eg_tarek
    カードにないことを話すと、また間違えるかもしれません
    # speaker: heroine
    # reaction: heroine,smile,music
    間違えたら、また直せばいいと思う。今日みたいに
* [We'll give you five stars. # option: five_stars # translation: 星を五つ、つけます。]
    # speaker: eg_tarek
    ……まだ、つけないでください。宿に着くまでが、ツアーです
    # speaker: heroine
    # emotion: teasing
    ふふ。じゃあ、降りてから考えます
-
# speaker: narrator
宿の前で車を降りると、ターレクは深く頭を下げた。評価の星がいくつになるのか、彼は聞かないまま帰っていった。
# speaker: heroine
次のツアーまでに、カード、何枚に減らすかな
-> END
