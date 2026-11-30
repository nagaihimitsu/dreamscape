INCLUDE modules.ink
-> DONE

// ハトシェプスト女王葬祭殿の場所のファイル。観光案内・推理クイズC「割れた女王」（相手ワーエル、娘ヌール）・デート。
// 設計：authoring/journeys/egypt/drafts/EXPANSION_DESIGN.md 2.3（推理クイズC。2026-11-30、単位U4）、STORY_DESIGN.md 5章（デート）。
// プントへの船旅と、像の壊され方の2025年の研究（ルクソール A4-1【解釈】）は推理クイズの答えなので、デートでは言わない。
// デートの芯は「付けひげ」（文化 S16）と「自分こそ正しい王だと語る壁」（A4-2 の後半）。
// - 「憎しみはなかった」と言い切らない（研究は迫害を否定していない。少なくとも一部は女王の遺したものを傷つけるためだったとも言う）。
// - 女王の名が削られた話は使わない。ヌールとワーエルは架空の親子（実在の人の家族にしない）。

// ───── 観光案内。tourism/catalog.json の luxor_hatshepsut の guideStoryId がこの knot を指す。
// 推理クイズの答え（設計はセンエンムト・プントへの船旅・割れ方）を先に言わない。坂の上から子どもの声がして、対決へ続く。
=== eg_luxor_hatshepsut_guide ===
# scene: guide
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
西岸の乾いた平地を進むと、道が崖に突き当たった。
# speaker: narrator
切り立った茶色の崖の前に、白い神殿が段になって重なっている。真ん中を、長い坂がまっすぐ上っていく。
# speaker: heroine
# emotion: surprised
わ……。崖まで、神殿の一部みたい
{ cond("date eg_luxor_date_hatshepsut"):
    # speaker: heroine
    # emotion: smile
    二回目なのに、また「わ」って言っちゃった
}
# speaker: narrator
ハトシェプスト女王葬祭殿。女王でありながら、ファラオになった人の神殿だ。
# speaker: heroine
王さまになった、女王さま
# speaker: heroine
……女の人が王さまになるのって、そのころ、どのくらい大変だったんだろう
# speaker: narrator
坂の下で、{heroine_name}は手で日差しをよけて、上の段を見上げた。白い柱の列が、一本ずつ光っている。
# speaker: heroine
# emotion: teasing
上まで行ったら、女王さまに聞いてみようか。大変でしたか、って
# speaker: narrator
坂を上りはじめたとき、上の段から、子どもの声が降ってきた。泣くのをこらえているような声だった。
-> END

// ───── 推理クイズC（証拠連結）。battles/catalog.json の eg_luxor_special_c_hatshepsut の storyId がこの knot を指す。
// 地図に出る条件は頭の # when:（デートと同じ）。progression/journey.json の storyBattles に登録。
// 出会い方：親子の英語のクイズの審判を頼まれる。英語の3問は、ワーエルの案内書の後ろのクイズ（第2問はヌールが読む）。
// 第2問の後に主張と資料（2枚）、第3問が結論。反転：ヌールが聞きたかったのは「女の子は王さまになれないの？」。
// ヒロインはワーエルに「最後まで、聞いてあげてください」と言い、ヌールに答えを渡さない（段階2〜3）。
=== eg_luxor_special_c_hatshepsut ===
# scene: battle
# when: episodes luxor >= 1
# person: eg_nour
# background: eg_bg_luxor_hatshepsut
# bgm: eg_expeditionary
# speaker: narrator
中段のテラスに着くと、柱の陰に、女の子がしゃがみこんでいた。
# speaker: narrator
その前で、ポロシャツの男の人が、身ぶりを大きくして話している。
# speaker: enemy
# cutin: name
……だからね、ヌール。次の王さまが女王さまを憎んで、像をばらばらにしたんだ。ひどい話だろう？
# speaker: narrator
女の子は答えずに、口をぎゅっと結んだ。目のふちが赤い。
# speaker: enemy
でも、もう三千五百年も前の話だ。だから、泣くことは——
# speaker: eg_nour
泣いてない
# speaker: narrator
女の子が顔を上げた。その目が、こちらで止まる。
# speaker: eg_nour
この人たちに聞く
# speaker: enemy
え？　あ、すみません。娘が急に
# speaker: enemy
ワーエルです。アレクサンドリアから。こっちは娘のヌール、九歳
# speaker: enemy
旅の間、二人で英語のクイズを出し合ってるんです。今日までで四十一問。娘が二十一、わたしが二十
# speaker: eg_nour
パパは、問題を最後まで読む前に答えるから、ずるい
# speaker: enemy
速いのは、ずるいとは言わないんだよ
# speaker: heroine
# emotion: smile
ふふ。それで、わたしたちに何を？
# speaker: eg_nour
しんぱん
# speaker: enemy
審判、だそうです。ご迷惑でなければ、ここの三問だけ。一緒に答えてもらっても、かまいません
# speaker: narrator
ワーエルは案内書を裏返した。最後の頁に、英語のクイズが並んでいる。
# speaker: enemy
さて、問題
-> quiz(1) ->
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
ワーエルが、答えの頁を指でたどった。
{ quiz_correct:
    # speaker: enemy
    正解。センエンムト。……王さまじゃなく、家来が？
- else:
    # speaker: enemy
    答えは、センエンムト。アメンの家令。……王さまじゃなく、家来が？
}
# speaker: narrator
ヌールが、少しだけ笑った。父親の驚いた顔がおかしかったらしい。
# speaker: eg_nour
パパも、知らなかった。パパの点、なし
# speaker: enemy
問題を出す側は、数えないんだよ。ね、審判？
# speaker: heroine
# emotion: teasing
じゃあ、今のは数えないことにします
# speaker: eg_nour
次は、わたしが読む
-> quiz(2) ->
# background: eg_bg_luxor_hatshepsut
{ quiz_correct:
    # speaker: eg_nour
    ……正解。プント
- else:
    # speaker: eg_nour
    答えは、プント。……すごく遠いところ
}
# speaker: narrator
# term: eg_term_punt
ヌールが柱廊の壁へ駆けていった。舟と、見たことのない家と、人と動物が彫られている。プントへの船旅だ。
# speaker: eg_nour
女王さまは、冒険したんだ
# speaker: heroine
# emotion: happy
うん。船で、こんなに遠くまで
# speaker: enemy
そう、冒険した。立派な女王さまだった。……それなのに
# speaker: narrator
ワーエルは娘の肩に手を置いた。声が、さっきの調子に戻っていく。
-> eg_luxor_special_c_hatshepsut_claim ->
# speaker: heroine
# emotion: serious
待ってください。首と、腰と、ひざ。……割れた所が、そろいすぎてる気がします
# speaker: heroine
どこで、何のために割られたのか。それが分かれば……
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_luxor_hatshepsut
    # speaker: enemy
    それも面白い。でも、わたしが言ったのは三か所です。首、腰、ひざ。その三か所の話を
    # speaker: heroine
    割れ方の話を、二つ。……もう一度、並べてみます
    -> stop
}
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
ワーエルは二枚の資料を、柱の台に並べた。ヌールが背伸びをして、のぞきこむ。
# speaker: enemy
折れやすい所で、割った。……像の力を止める、昔の儀式？　ほかの王さまの像にも？
# speaker: enemy
じゃあ、どうしてわざわざ、そんな割り方を
-> quiz(3) ->
# background: eg_bg_luxor_hatshepsut
{ quiz_correct:
    # speaker: enemy
    ……像の力を止めるため。憎かったから、とは限らない、か
- else:
    # speaker: enemy
    ……力を止める割り方。憎かったから、とは限らない、か
}
# speaker: enemy
でも、女王さまの扱いがひどかったのは、本当なんでしょう？
# speaker: heroine
はい。それは、研究も否定してないそうです
# speaker: enemy
全部が憎しみでもない。全部が儀式でもない。……割り切れない数だな
{ cond("episode eg_luxor_main_karnak"):
    # speaker: heroine
    カルナックでも、女王さまのオベリスクは、倒されないで、囲まれて残ってました
    # speaker: enemy
    消したいなら、倒せばいいのに。……ますます割り切れない
}
{
- battle_score == 3:
    # speaker: enemy
    三問とも。四十一問やってきて、こんなにきれいな審判は初めてです
- battle_score == 2:
    # speaker: enemy
    二問。わたしより一問多い。……ヌールには内緒で
- else:
    # speaker: enemy
    答えの頁がなかったら、わたしも同じでした。審判、ありがとう
}
# speaker: narrator
ヌールは壁の前に立ったまま、まだ動かない。
# speaker: eg_nour
パパ。わたしが聞きたかったのは、そうじゃなくて……
# speaker: enemy
分かってる、分かってる。女王さまは悪くない。次の王さまも、たぶん、そんなに悪くない。だから、もう——
# speaker: heroine
# emotion: serious
ワーエルさん
# speaker: narrator
ワーエルが、口を開けたまま止まった。
# speaker: heroine
……最後まで、聞いてあげてください
# speaker: narrator
柱廊を、風が一度だけ通った。ワーエルはゆっくりしゃがんで、娘と目の高さを合わせた。
# speaker: eg_nour
……女の子は、王さまになれないの？
# speaker: eg_nour
クラスの男の子が、そう言った。女王さまも、みんなに消されたんだって
# speaker: narrator
ワーエルは、すぐには答えなかった。案内書のどこにも、答えの頁はなかった。
# speaker: enemy
……知ってた。先生から、電話があったから
# speaker: enemy
どう言えばいいか分からなくて、悪い王さまの話にした。悪いやつがいたせい、なら、話に終わりがあるから
# speaker: enemy
……かえって、怖がらせたね
# speaker: narrator
{heroine_name}の口が、一度だけ動いた。けれど、声にはしなかった。
# speaker: enemy
ヌール。その答えは、パパにも分からない。……ヌールは、どう思う？
# speaker: narrator
ヌールは、上の段を見上げた。柱の前に、女王の像が並んでいる。
# speaker: eg_nour
……考えとく
# speaker: narrator
# leave: enemy
ワーエルは案内書を閉じた。娘が歩きだすのを待ってから、隣に並ぶ。
# speaker: enemy
四十二問目は、ヌールが出す問題にしよう。答えは、急がないから
# speaker: narrator
二人の声が、坂の下へ遠ざかっていった。
# speaker: heroine
……わたし、さっき「なれるよ」って言いそうになった
* [「言わなかったね」 # option: held_back]
    # rel: trust +1
    # speaker: heroine
    うん。言ったら、あの子の答えを、わたしが先に書いちゃう気がして
* [「言ってもよかったのに」 # option: could_have]
    # speaker: heroine
    # emotion: serious
    そうかな。……ううん、今日は、あれでよかったと思う。あの子の問題だもん
* [「何て言いたかった？」 # option: ask_what]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing
    それは、内緒。あの子が自分で答えを出したら、そのとき教える
-
# speaker: narrator
{heroine_name}は、上の段の女王の像を、もう一度だけ見上げた。
# speaker: heroine
# emotion: smile
四十二問目、どんな問題になるんだろうね
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_luxor_special_c_hatshepsut_claim ===
# background: eg_bg_luxor_hatshepsut
# speaker: enemy
見つかった女王の像は、首も、腰も、ひざも、ばらばらだった。次の王さまが、女王を憎んでいた証拠だよ
# speaker: enemy
悪いのは、あの王さま。だから、ヌールが泣くことはないんだ
->->

// ───── デート（2026-11-29 単位7b、2026-11-30 単位U4 で直した）。噛み合いの選択は2回（選択肢の ID・# profile: は直す前のまま）。
// 小話：女王が自分こそ正しい王だと語る壁（ルクソール A4-2 の後半）、王の力の印の付けひげ（文化 S16）。
// 芯：壁でも、あごでも「わたしは王です」と言い続けた女王。そこから「女王を消した王」という分かりやすい悪者の物語を、
// 彼女が自分で疑ってみる。壊された理由の中身（研究）は言わない（推理クイズの答え）。推理クイズを遊んでいればヌールの一言から入る。
// 段階3以上では、彼女自身の「付けひげ」（「どこでもいいよ」と言ってきたこと）を一つだけ話す。どの選択も正解にしない。
=== eg_luxor_date_hatshepsut ===
# scene: date
# when: episodes luxor >= 1
# hint: ルクソールの観光を一つ終えてから
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
ハトシェプスト女王葬祭殿。切り立った崖の前に、白い段が三つ重なっていた。
# speaker: narrator
まっすぐな長い坂が、真ん中を上っていく。
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: teasing
    坂、長いね。途中で休みたいって先に言った方が、帰りの水をおごる、ね
- else:
    # speaker: heroine
    崖を背中にして建ってる。……逃げ場がないくらい、まっすぐだね
}
# speaker: narrator
坂を上りきると、中段の柱廊の壁に、文字と人の姿がびっしり彫られていた。
# speaker: narrator
# term: eg_term_amun
壁の上で、女王が自分の生まれを語っている。父の王に跡継ぎに選ばれた。そのうえ、本当の父はアメン神だ、と。
# speaker: heroine
# emotion: teasing
選ばれたうえに、神さまの子。念には念を、だね
# speaker: heroine
……そこまで念を押さないと、王さまだって認めてもらえなかったのかな
{ cond("episode eg_luxor_main_karnak"):
    # speaker: heroine
    カルナックのオベリスクの女王さまだよね。池の番人のアブドゥさんが、声をひそめてた人
}
# speaker: narrator
# term: eg_term_false_beard
柱の前に、女王の像が並んでいた。あごの先に、細く長い付けひげ。
# speaker: narrator
付けひげは、王の力の印だった。女王の公式の像も、それを着けている。
# speaker: heroine
壁にも、あごにも、「わたしは王です」って書いてあるみたい
# speaker: heroine
付けひげ、着けてまで王でいたかったのかな
* [「着けたかったんだと思う」 # option: first_wanted]
    # profile: bold
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        そうかな。わたしは、そこまで言い切れないな。……着けないと、王だって言わせてもらえなかったのかもしれないし
    - else:
        # speaker: heroine
        # emotion: smile
        うん。わたしも、そう思いたい。似合うかどうかより、着けるって自分で決めた人
    }
* [「着けさせられたのかも」 # option: first_made]
    # profile: honest
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        させられた、かあ。……それだと、女王さまがちょっと、かわいそうな人になっちゃう
    - else:
        # speaker: heroine
        そうかも。王の形に合わせないと、王になれなかった。……合わせるの、きっと疲れたよね
    }
* [「君はどう思う？」 # option: first_ask]
    # profile: attentive
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        わたし？　……先に聞いたの、わたしなんだけどな
    - else:
        # speaker: heroine
        # emotion: smile
        わたしは、半分ずつ。着けたかったし、着けなきゃいけなかった。……両方って、ずるい答え？
    }
-
# speaker: narrator
坂を下りる途中で、彼女が一度、足を止めた。
{ cond("battle eg_luxor_special_c_hatshepsut"):
    # speaker: narrator
    中段のテラスで審判をした、親子の英語のクイズ。父親のワーエルは、娘のヌールに「悪い王さま」の話をしていた。
    # speaker: heroine
    ヌールちゃん、まだ考えてるかな
    # speaker: heroine
    # emotion: worried
    ワーエルさんのこと、笑えないんだ
- else:
    # speaker: heroine
    女王さまの後の王さまが、女王さまを消そうとした、ってよく言われてるんだって
    # speaker: heroine
    でも、どうしてそうしたのか、本当のところは分かってないらしいの
}
# speaker: heroine
# emotion: worried
わたし、すぐ悪者を決めちゃう。女王さまを消した王さま、って
* [「決めてもいいと思う」 # option: second_decide]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        決めちゃったら、楽だよね。……でも、今日はそれ、やめておきたいな
    - else:
        # speaker: heroine
        # emotion: teasing
        いいの？　じゃあ、とりあえず悪者。あとで違ってたら、一緒に謝ってね
    }
* [「分からないままでいい」 # option: second_unknown]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        分からないまま、かあ。……わたし、そういうの、ちょっと落ち着かないんだ
    - else:
        # speaker: heroine
        # emotion: smile
        うん。分からないままで、ここに立ってるの、悪くない。女王さまも、王さまも、両方いる感じ
    }
* [「一緒に疑ってみよう」 # option: second_doubt]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        二人で疑うの？　なんだか、探偵ごっこみたい。……わたし、すぐ犯人を決めちゃう探偵だけど
    - else:
        # speaker: heroine
        # emotion: happy
        うん。疑うの、一人だと意地悪な気がするけど、二人だと、ちょっと楽しいね
    }
-
{ romance_stage >= 3:
    # speaker: narrator
    坂の下で、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: serious
    わたしもね、付けひげ、着けてたことある。『どこでもいいよ』って
    # speaker: heroine
    ほんとは行きたい所があるのに、そう言うの。……あれ、けっこう重いんだよ
    # speaker: heroine
    # emotion: smile
    少しずつ、外してるところ。……外したら、また言うね
- else:
    # speaker: narrator
    坂の下で、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: smile
    付けひげを外した女王さまって、どんな顔だったんだろう。……ちょっと、見てみたかったな
}
-> END
