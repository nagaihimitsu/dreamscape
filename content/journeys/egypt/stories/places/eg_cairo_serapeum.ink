INCLUDE modules.ink
-> DONE

// サッカラのセラペウム（聖なる牛アピスの地下の墓）の場所のファイル（拡張の単位 U3、2026-11-30）。
// 観光案内・推理クイズC（証拠連結。相手ペトラ）。観察はない（写真が届くまで。tourism/catalog.json の observation: false）。
// 設計：authoring/journeys/egypt/drafts/EXPANSION_DESIGN.md 2.2（主題「書いたのに、残らなかった記録」）。
// 事実の元：Wikipedia「Serapeum of Saqqara」「Auguste Mariette」、観光・考古省 egymonuments.gov.eg「Saqqara」（2026-11-30 に開いた）。
// クイズの出典は quizzes/eg_cairo_special_c_serapeum_quiz.json、ケース資料の出典は tourism/catalog.json の各資料。
// - 「古代人には作れない謎の箱」の話は持ち込まない。相手の主張は「記録の有無」だけ。
// - 回廊の長さ・棺の数・マリエットの人物評（「国外に流さず守った」）は言わない。
// - 場面の芯：「書かなかったことは、なかったのと同じ」に、ヒロインが「わたしは、そう思いたくない」と自分の考えを言い、
//   言い張るだけでなく確かめに行く（段階2）。絵はがきの余白を見るが、書くとは言わない（ギザまで取っておく）。
//   ペトラは夫の書類の箱を開けていないと白状し、その場では決めない。マリエットの日誌は今も戻らない（苦い）。

// ───── 観光案内。tourism/catalog.json の guideStoryId がこの knot を指す。
// クイズの答え（マリエットが来た目的・砂から出たスフィンクスの頭）を先に言わない。彼女の問い「誰が、どうやって」で止める。
=== eg_cairo_serapeum_guide ===
# scene: guide
# background: eg_bg_cairo_serapeum
# speaker: narrator
砂の上を、足首まで沈みながら歩いた。
# speaker: narrator
道はゆるく下っていき、その先の岩に、四角い入口が口を開けていた。
# speaker: heroine
# emotion: surprised
ここから、地面の下に入るんだ……
# speaker: narrator
入口の前に立つと、中から、ひんやりした空気が流れてきた。日の熱は、背中のほうに残っている。
# speaker: heroine
聖なる牛の、お墓なんだって。アピスっていう牛
# speaker: heroine
牛のために、こんなに大きなお墓。……どんな牛だったんだろう
# speaker: narrator
入口の先は暗く見えた。日に慣れた目には、奥の形がまだ分からない。
# speaker: heroine
# emotion: serious
でも、上から見たら、ただの砂だったよね。こんな所、誰が、どうやって見つけたんだろう
-> END

// ───── 推理クイズC（証拠連結）。battles/catalog.json の eg_cairo_special_c_serapeum の storyId がこの knot を指す。
// 地図に出る条件は頭の # when:（同じ台地のサッカラの本筋を先に終えた後。設計 2.5）。progression/journey.json の storyBattles に登録。
// 出会い方は「灯りを貸す」：入口の内側で手帳を読みにくそうにしているペトラに、ヒロインが頼まれる前に携帯の灯りを向ける。
// 第1問・第2問は入口で、第2問の後に回廊の奥の石の棺の前へ移って、主張と資料と第3問。資料は第2問の後に2枚をつなぐ。
// 結末の選択（ペトラへ）は効果なし。最後の選択（ヒロインへ）は、どれか1つが得にならないよう別々の軸にした。
=== eg_cairo_special_c_serapeum ===
# scene: battle
# when: episode eg_cairo_main_saqqara
# background: eg_bg_cairo_serapeum
# ambience: stop
# speaker: narrator
階段を下りきったところで、足が止まった。
# speaker: narrator
入口のすぐ内側に、白い髪の女性が立っている。小さな手帳を顔に近づけて、目を細めていた。
# speaker: narrator
外の光に慣れた目には、ここはまだ暗い。手帳の細かい字は、なおさらだろう。
# speaker: heroine
あの……よかったら
# speaker: narrator
{heroine_name}は携帯の灯りをつけて、女性の手もとへ向けた。頼まれる前だった。
# speaker: enemy
# cutin: name
あら。……ありがとう。助かるわ
# speaker: enemy
ペトラです。ドイツから。四十年、図書館で、人の探す本を探してきたの
# speaker: enemy
自分の探し物となると、このとおり。灯りも持たずに来てしまった
# speaker: heroine
# emotion: smile
ここ、日本の案内の本にも載ってました
# speaker: enemy
何ページ？
# speaker: heroine
# emotion: surprised
えっ
# speaker: enemy
……ごめんなさい、癖なの。誰かが何か言うと、『その話、どこに書いてあるの？』って聞いてしまう
# speaker: heroine
何を、探してるんですか
# speaker: enemy
この回廊を見つけた人の日誌。マリエットという人の。初めてここに入った日に、何を書いたか
{ cond("visited cairo_egyptian_museum"):
    # speaker: heroine
    # emotion: surprised
    マリエットさん……。博物館の庭の、お墓の人だ
    # speaker: enemy
    そう。お墓の場所なら、どの本にも書いてある。……なのに
- else:
    # speaker: heroine
    マリエットさん……
    # speaker: enemy
    タハリールの博物館のもとを作った人。お墓のことまで、どの本にも書いてある。……なのに
}
# speaker: narrator
ペトラは手帳を一枚めくり、また一枚戻した。
# speaker: enemy
ここに入った日のことは、彼自身の言葉では、どこにもない。三冊読んで、写して、まだ見つからない
# speaker: heroine
ずっと、その日誌を探してるんですか
# speaker: enemy
探しているのは、夫。……夫が、読みたがっていたの
# speaker: enemy
この旅は、夫が決めた旅。去年、夫が亡くなって、わたし一人で来た
# speaker: heroine
# emotion: worried
……そうだったんですか
# speaker: enemy
お悔やみは、いいの。もう、たくさんもらったから
# speaker: enemy
それより……あなたたち、この人のこと、どのくらい知ってる？
# speaker: heroine
ほとんど、知らないです。……ここを掘りに、エジプトへ来た人なんですか
# speaker: enemy
それなら、書いてある。……当ててみる？
-> quiz(1) ->
# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: enemy
    そう。本を探しに来た人が、牛のお墓を見つけてしまったの
- else:
    # speaker: enemy
    本よ。コプト語の古い写本を探しに来た人が、牛のお墓を見つけてしまったの
}
# speaker: enemy
目的と違うものを見つけたのね。……夫と同じ
# speaker: enemy
パンを買いに出て、古本を三冊抱えて帰ってくる人だった。パンは忘れて
# speaker: heroine
# emotion: happy
ふふ。パン、忘れちゃうんだ
# speaker: enemy
毎回よ。困った人。……だった
# speaker: narrator
言い直して、ペトラは手帳に目を落とした。
# speaker: heroine
でも、本を探してた人が、どうして地面の下に
# speaker: enemy
それも、書いてある。ここからが、いちばん好きな所
-> quiz(2) ->
# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: enemy
    砂から、頭が一つ。払って、払って、並んだ道をたどったら、ここに着いた
- else:
    # speaker: enemy
    砂から突き出た、スフィンクスの頭よ。砂を払って、並んだ道をたどったら、ここに着いた
}
{ cond("episode eg_cairo_main_great_sphinx"):
    # speaker: heroine
    # emotion: happy
    また、砂から出てくるスフィンクスだ
    # speaker: narrator
    ギザで見た大きな顔を、{heroine_name}は思い出しているらしかった。
- else:
    # speaker: heroine
    # emotion: surprised
    砂の上に、顔だけ出てたんだ……
}
# speaker: narrator
ペトラのあとについて、回廊の奥へ歩いた。
# speaker: narrator
天井の高い通路が、まっすぐ続いている。両脇に部屋が並び、その一つに、大きな石の棺が置かれていた。
# speaker: heroine
# emotion: surprised
わ……。これ、全部、一つの石……？
# speaker: enemy
ふたを除いて、四十トンほど。……これも、書いてある
# speaker: enemy
でもね。こんなものを見つけた人が、その日の気持ちを、一行も残していないの
-> eg_cairo_special_c_serapeum_claim ->
# speaker: heroine
# emotion: serious
……わたしは、そう思いたくないです
# speaker: enemy
思いたくない、では、本にならないわ
# speaker: heroine
はい。だから、確かめたい
# speaker: heroine
書かなかったのか、書いたのに残らなかったのか。マリエットさんの言葉がどこへ行ったのか、分かれば
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_serapeum
    # speaker: enemy
    それは、ここに何があるかの話。わたしが知りたいのは、彼の言葉の行き先
    # speaker: heroine
    言葉の、行き先……。もう一度、並べてみます
    -> stop
}
# background: eg_bg_cairo_serapeum
# speaker: narrator
ペトラは二枚の資料を受け取ると、灯りの下で、端から端まで読んだ。
# speaker: enemy
洪水。……それから、日誌は、借りた人が返さなかった
# speaker: narrator
彼女は二枚を棺の縁に並べて、しばらく黙っていた。
# speaker: enemy
……Ach so
# speaker: enemy
ごめんなさい、ドイツ語。『なるほど』って意味
# speaker: enemy
なら、聞くわ。彼の記録が、こんなに少ないのは、なぜ？
-> quiz(3) ->
# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: enemy
    書かなかったんじゃない。書いて、二つの道で、なくなった
- else:
    # speaker: enemy
    ……書いたのよ、彼は。それが、洪水と、返されなかった日誌の、二つの道でなくなった
}
{
- battle_score == 3:
    # speaker: enemy
    三つとも。……あなたたち、いい司書になれるわ
- battle_score == 2:
    # speaker: enemy
    二つ。出典を確かめる人の答え方ね
- else:
    # speaker: enemy
    結局、わたしの手帳が答えてたわね。……でも、灯りがなければ読めなかった
}
# speaker: narrator
ペトラは手帳を最初の頁まで戻し、指で一行をなぞった。
# speaker: enemy
『メンフィスのセラペウム』。読んだ本の後ろから、写しておいた題
# speaker: enemy
彼が亡くなった次の年に出た本。残った原稿を、別の人がまとめた。……ずっと、ここに写してあったのに
# speaker: narrator
手帳を閉じて、彼女はしばらく、石の棺の角を見ていた。
# speaker: enemy
……うちの机の下に、箱が一つあるの。夫の書類の箱
# speaker: enemy
まだ、開けていない。開けて、旅のことが何も書いてなかったら……本気じゃなかったことに、なるでしょう
# speaker: heroine
# emotion: worried
ペトラさん……
# speaker: enemy
書いたのに、どこかへ行ったのかもしれない。書いて、箱の中で待っているのかもしれない。どっちも、まだ分からない
* [「開けてみたら、何か入っているかもしれません」 # option: maybe_inside]
    # speaker: enemy
    『かもしれない』。司書が、いちばん信用しない言葉
    # speaker: enemy
    ……でも、いちばんよく調べる言葉でもあるわね
* [「急がなくて、いいと思います」 # option: no_hurry]
    # speaker: enemy
    四十年、返却の期限を守らせてきた人に、それを言うの
    # speaker: narrator
    ペトラは、ここへ来て初めて、少し笑った。
* [黙って、うなずく # option: nod]
    # speaker: narrator
    ペトラはこちらを見て、それから、同じようにうなずいた。
    # speaker: enemy
    ……そうね。ここで決めることじゃない
-
# speaker: enemy
帰ったら、箱を開ける。……たぶん
# speaker: enemy
『たぶん』は、出典にならないけれど
# speaker: narrator
# leave: enemy
ペトラは灯りの礼を言って、回廊の奥へ歩いていった。足音が、石の壁に長く残った。
# speaker: narrator
マリエットの日誌は、今も戻っていない。
# speaker: narrator
# item_out: eg_cairo_postcard_dream_stele 3
{heroine_name}が鞄から、宿でもらった絵はがきを出した。表は、砂から顔を出したスフィンクス。
# speaker: narrator
# item_out: eg_cairo_postcard_dream_stele 3
裏を返して、鉛筆の英語の下の余白を、しばらく見ている。
# speaker: narrator
何も言わずに、彼女は絵はがきを鞄に戻した。
* [「何か、書きたくなった？」 # option: ask_write]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing
    ……まだ、内緒
    # speaker: heroine
    でも、書かなかったから、なかったことになるのは、いやだなって
* [「表の顔も、砂から出てきたところだね」 # option: front_sphinx]
    # rel: affection +1
    # speaker: heroine
    # emotion: smile
    ほんとだ。……マリエットさんが見つけた頭も、こんなふうだったのかな
* [彼女が鞄を閉じるまで、待つ # option: wait]
    # rel: trust +1
    # speaker: narrator
    鞄の留め金が、小さく鳴った。{heroine_name}は顔を上げて、こちらを見た。
    # speaker: heroine
    待っててくれて、ありがと
-
# speaker: narrator
# ambience: default
階段を上ると、砂の照り返しが目にしみた。
# speaker: heroine
ねえ。壁の彫りを写してたハーテムさんに話したら、日誌の続き、知りたがりそう
# speaker: heroine
# emotion: teasing
探しに行っちゃいそうだね。論文、そっちのけで
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_serapeum_claim ===
# background: eg_bg_cairo_serapeum
# speaker: enemy
この回廊を見つけた人は、自分のことを、ほとんど書き残さなかった
# speaker: enemy
だから、ここで何があったかは、誰にも分からない。書かなかったことは、なかったのと同じよ
->->
