INCLUDE modules.ink
-> DONE

// ハトシェプスト女王葬祭殿の場所のファイル。観光案内・推理クイズC「九歳の仮説」（相手ワーエル、娘ヌール）・デート「付けひげの命令」。
// 設計：authoring/journeys/egypt/drafts/EXPANSION_DESIGN.md 2.3（推理クイズC）、STORY_DESIGN.md 5章（デート）、
// drafts/REWRITE_20261130.md（2026-11-30 の書き直し。推理クイズもデートも一から作り直した）。
// プントへの船旅と、像の壊され方の2025年の研究（ルクソール A4-1【解釈】）は推理クイズの答えなので、デートでは言わない。
// デートの芯は「付けひげ」（文化 S16）と「自分こそ正しい王だと語る壁」（A4-2 の後半）。
// - 「憎しみはなかった」と言い切らない（研究は迫害を否定していない。少なくとも一部は女王の遺したものを傷つけるためだったとも言う）。
// - 女王の名が削られた話は使わない。ヌールとワーエルは架空の親子（実在の人の家族にしない）。

// ───── 観光案内。tourism/catalog.json の luxor_hatshepsut の guideStoryId がこの knot を指す。
// 推理クイズの答え（設計はセンエンムト・プントへの船旅・割れ方）を先に言わない。
// 彼女はここで「女王の像は次の王に壊された」というよく聞く話を、自分の知識として持っている（推理クイズで、それが揺らぐ）。
// 坂の上から、女の子の怒った声がして、対決へ続く。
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
王さまになった、女王さま。……次の王さまに、像を壊されちゃった人だよね
{ cond("episode eg_luxor_main_karnak"):
    # speaker: heroine
    # emotion: teasing
    アブドゥさんも、声をひそめて言ってた。……あの人の話は、ちょっと盛ってあるけど
}
# speaker: narrator
坂の下で、{heroine_name}は手で日差しをよけて、上の段を見上げた。白い柱の列が、一本ずつ光っている。
# speaker: narrator
坂を上りはじめたとき、上の段から、女の子の怒った声が降ってきた。
# speaker: eg_nour
# unnamed
パパ、最後まで聞いてってば！
-> END

// ───── 推理クイズC（証拠連結）。battles/catalog.json の eg_luxor_special_c_hatshepsut の storyId がこの knot を指す。
// 地図に出る条件は頭の # when:（デートと同じ）。progression/journey.json の storyBattles に登録。
// 反転の型（書き直し）：1「相手の方が正しかった」。ただし正しかったのは九歳のヌールで、間違っていたのは大人たち（ワーエルと、彼女）。
// - 出会い方：親子の英語のクイズ。ワーエルは問題を最後まで読む前に答える癖があり、娘の話も最後まで聞かない。
//   彼女が自分から「ヌールちゃんの組に入ってもいい？」と言い、ヌールの助手になる（審判・判事・書記のような中立の役にはしない。
//   インド編のシティ・パレスの「審判が笑うなんて」と重なるので、2026-11-30 の3回目で審判から替えた）。
// - ヌールの仮説：「本当に怒ったら、あんなにきれいに割れない」（弟の砂の城を怒って壊したときは、ぐちゃぐちゃになった）。
//   大人は笑う。彼女も「でも、壊されたのは本当だし」と、よく聞く話の側に立って笑ってしまう（彼女の間違い）。
// - 主張（ワーエル）：首・腰・ひざで割れているのは、憎んだ証拠。資料2枚（割れた所＋力を止める扱い）を合わせると、ヌールが正しい。
//   資料には問いの答えをそのまま書かない（「割れた所」は首・腰・ひざだけ、「扱い」は「折れやすい所で割って働かなくする」だけ）。
// - 結末：謝る拍は置かない。助手のくせに父の側に立って笑ったことを、ヌールに「助手は、パパの味方をした」と突かれ、
//   「隊長が、正しかったです」と気持ちよく言い負かされる（点を引く形にはしない）。
//   ワーエルは、悪い人の話にする理由を、聞かれて正直に言う（「悪いやつがいたせい、なら、話に終わりがあるから」）。隠していた本音の白状にはしない。
//   研究も迫害は否定していないことを、彼女が一言添える（言い切らない。ヌール「それは、四十三問目」）。
//   四十二問目は、答えの頁のないヌール自身の問題「女の子は、王さまになれ——」。ワーエルは答えかけて口をふさぎ、最後まで聞く。答えは書かない。
// - 使わないこと：「……知ってた」（相手が最初から知っていた型）、先生からの電話の白状（隠していた本音の型）。
=== eg_luxor_special_c_hatshepsut ===
# scene: battle
# when: episodes luxor >= 1
# person: eg_nour
# background: eg_bg_luxor_hatshepsut
# bgm: eg_expeditionary
# speaker: narrator
中段のテラスに着くと、柱の陰で、女の子が腕を組んで立っていた。
# speaker: narrator
その前で、ポロシャツの男の人が、身ぶりを大きくして話している。
# speaker: enemy
# cutin: name
……だからね、ヌール。次の王さまが女王さまを憎んで、像をばらばらにしたんだ。悪いのは、あの王さま。それで、おしまい
# speaker: eg_nour
おしまいじゃない。わたし、まだ言い終わってない
# speaker: enemy
言わなくても分かるよ。パパは——
# speaker: eg_nour
分かってない！
# speaker: narrator
女の子が、腕を組んだまま、こちらを振り向いた。その目が、こちらで止まる。助けを探している目だった。
# speaker: enemy
え？　あ、すみません。娘が、じろじろと
# speaker: enemy
ワーエルです。アレクサンドリアから。こっちは娘のヌール、九歳
# speaker: enemy
旅の間、二人で英語のクイズを出し合ってるんです。今日までで四十一問。娘が二十一、わたしが二十
# speaker: eg_nour
パパは、問題を最後まで読む前に答えるから、ずるい
# speaker: enemy
速いのは、ずるいとは言わないんだよ
# speaker: heroine
# emotion: teasing
ふふ。……ねえ、ヌールちゃん。わたしたち、ヌールちゃんの組に入ってもいい？　パパ、速すぎるもん
# speaker: eg_nour
……助手なら、いい
# speaker: enemy
三対一ですか。……いいでしょう。この案内書の後ろの三問で、答え合わせです
# speaker: narrator
ワーエルは案内書を裏返し、最後の頁を指でたどりはじめた。
# speaker: enemy
さて、問題。この神殿を設計したのは——女王！
# speaker: eg_nour
まだ読み終わってない！
-> quiz(1) ->
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
ワーエルが、答えの頁をのぞいて、眉を上げた。
{ quiz_correct:
    # speaker: enemy
    正解。センエンムト。……王さまじゃなく、家来が？
- else:
    # speaker: enemy
    答えは、センエンムト。アメンの家令。……王さまじゃなく、家来が？
}
# speaker: eg_nour
パパは「女王」って言った。パパの点、なし
# speaker: enemy
問題を出す側は、数えないんだよ。ね、助手さん？
# speaker: heroine
# emotion: teasing
助手なので、ヌールちゃんの味方です。今のは、数えます
# speaker: enemy
# reaction: enemy,sweat
助手が、身内びいきだ
# speaker: eg_nour
次は、わたしが読む。パパは、しゃべらないで
# speaker: narrator
ヌールが案内書を取り上げて、ゆっくり読みはじめた。ワーエルの口が、二度、開きかけた。二度とも、娘の手のひらがそれをふさいだ。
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
ヌールが柱廊の壁へ駆けていった。舟と、見たことのない家と、人と動物が彫られている。
# speaker: eg_nour
女王さまは、こんな遠くまで船を出したんだ
# speaker: enemy
そう、立派な女王さまだった。……それなのに、次の王さまに、ばらばらにされた
-> eg_luxor_special_c_hatshepsut_claim ->
# speaker: eg_nour
ちがう。……怒ってたら、あんなに、きれいに割れない
# speaker: enemy
# reaction: enemy,sweat
ヌール、それは……
# speaker: eg_nour
弟の砂の城、怒って壊したことある。ぐちゃぐちゃになった。首とか、ひざとか、選んでない
# speaker: enemy
……それは、あとでまた別の話をしなきゃいけないな
# speaker: narrator
ワーエルが笑った。{heroine_name}も、つられて笑ってしまった。
# speaker: heroine
# emotion: smile
ふふ。……でも、ヌールちゃん、女王さまの像が壊されたのは、本当のことだし
# speaker: narrator
ヌールは笑わなかった。唇をかんで、こちらを見ている。自分の助手を見る目だった。
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_luxor_hatshepsut
    # speaker: enemy
    それも面白い。でも、わたしが言ったのは三か所です。首、腰、ひざ。その三か所の話を
    # speaker: eg_nour
    どこで割ったかと、なんでそこで割ったか。……助手なら、二つ見て
    -> stop
}
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
二枚の資料を柱の台に並べると、ヌールが背伸びをして、のぞきこんだ。ワーエルは、腕を組んだまま上からのぞく。
# speaker: eg_nour
首と、腰と、ひざ。……折れやすい所
# speaker: enemy
像を、働かなくする扱い……？　ほかの王さまの像にも？
# speaker: eg_nour
ほら！
# speaker: enemy
待って、ヌール。まだ問題が——
-> quiz(3) ->
# background: eg_bg_luxor_hatshepsut
{ quiz_correct:
    # speaker: enemy
    ……像の力を止めるため。ほかの王さまの像にも、同じことをした。憎かったから、とは限らない、か
- else:
    # speaker: eg_nour
    力を止めたの。ほかの王さまの像にも、した。……怒ってたからじゃない
    # speaker: enemy
    ……憎かったから、とは限らない、か
}
# speaker: narrator
ワーエルは、案内書の答えの頁と、娘の顔を、交互に見た。
# speaker: enemy
砂の城の話のほうが、合ってたのか
# speaker: eg_nour
最初から、そう言おうとしてた。……パパは、なんでいつも、悪い人の話にするの
# speaker: narrator
ワーエルは、すぐには答えなかった。案内書を閉じて、親指で表紙の角をなでる。
# speaker: enemy
……悪いやつがいたせい、なら、話に終わりがあるから
# speaker: eg_nour
終わらなくていい
# speaker: narrator
ヌールは、それから{heroine_name}の方へ向き直った。腕を組んだまま、九歳とは思えない顔で。
# speaker: eg_nour
助手は、さっき、パパの味方をした。一緒に笑った
# speaker: heroine
# reaction: heroine,exasperated,sweat
……しました
# speaker: eg_nour
砂の城の話も、ちゃんと合ってた
# speaker: heroine
# emotion: teasing
はい。隊長が、正しかったです
# speaker: narrator
ヌールは、鼻を少しだけ上げた。九歳の、いちばんいい顔だった。
# speaker: enemy
助手が、戻ってきた
# speaker: heroine
でも、女王さまが、ひどい扱いをされたことは、研究も否定してないんだって。割れ方だけでは、どっちとも言えないってこと
# speaker: eg_nour
それは、四十三問目
{ cond("episode eg_luxor_main_karnak"):
    # speaker: heroine
    カルナックでも、女王さまのオベリスクは、倒されないで、囲まれて残ってました
    # speaker: enemy
    消したいなら、倒せばいいのに。……割り切れないな
    # speaker: eg_nour
    割り切れない数、好き
}
{
- battle_score == 3:
    # speaker: enemy
    三問とも。……助手さんが、いちばん当ててましたね
- battle_score == 2:
    # speaker: enemy
    二問。……今日のわたしは、零点です
- else:
    # speaker: enemy
    答えの頁がなかったら、わたしも同じでした。……ヌールは、頁がなくても分かってたけど
}
# speaker: narrator
ワーエルは、案内書を娘に渡した。
# speaker: enemy
四十二問目からは、ヌールが読む係。パパは、最後まで聞く係
# speaker: narrator
ヌールは案内書を開かなかった。答えの頁のない、自分の問題らしかった。
# speaker: eg_nour
四十二問目。……女の子は、王さまに、なれ——
# speaker: enemy
なれ——
# speaker: narrator
ワーエルは、自分の口を自分の手でふさいだ。ヌールが、目を細めて父親を見上げる。
# speaker: eg_nour
……最後まで
# speaker: enemy
最後まで
# speaker: narrator
# leave: enemy
二人の声が、坂の下へ遠ざかっていった。問題は、まだ一文目の途中だった。上の段では、ひげを着けた女王の像が、崖を背にして並んでいる。
# speaker: heroine
# emotion: smile
九歳の隊長に、言い負かされちゃった
* [「口答え、すればよかったのに」 # option: held_back]
    # rel: trust +1
    # speaker: heroine
    # emotion: teasing
    できないよ。笑ったのは、本当だもん。……あんなふうに言い負かされるの、ちょっと気持ちいいね
* [「砂の城の話、よかったね」 # option: could_have]
    # rel: affection +1
    # speaker: heroine
    # emotion: happy
    ね！　九歳の仮説。……わたしの「ひどい話だよね」より、ずっとちゃんとしてた
* [「君も、砂の城を壊したことある？」 # option: ask_what]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing
    あるよ。……どっちの割り方だったかは、内緒
-
# speaker: narrator
{heroine_name}は、上の段の女王の像を、もう一度だけ見上げた。
# speaker: heroine
四十二問目、あの子は、最後まで言えたかな
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_luxor_special_c_hatshepsut_claim ===
# background: eg_bg_luxor_hatshepsut
# speaker: enemy
見つかった女王の像は、首も、腰も、ひざも、ばらばらだった。次の王さまが、女王を憎んでいた証拠だよ
# speaker: enemy
悪いのは、あの王さま。それで、この話はおしまい
->->

// ───── デート（2026-11-29 単位7b、2026-11-30 の書き直しで一から作り直した。同日の2回目で、付けひげの出どころを替えた）。題「付けひげの命令」。
// 噛み合いの選択は2回。選択肢の ID・# profile: の組は前のまま使った（first_*：bold・honest・attentive、second_*：provocative・honest・playful）。
// 第三者：坂の下の土産物屋（ひげを売りたい）と、隣の飲み物の店の男（「外国の人は着けても上に着く前に外す」と笑う）。
//   賭けは、彼女が自分から言い出す（「着けたまま上まで行って、戻ってきたら？」）。インド編のジャーマー・マスジドの
//   「地元の男どうしの賭けの客にされる」と重ならないように、2026-11-30 の3回目で、賭けの言い出し手を彼女に替えた。
//   賞品は、隣の店の冷たいカルカデ。小話（付けひげは王の力の印・文化 S16、壁で女王が自分の正しさを語る・A4-2）は、土産物屋の売り込みから出す。
// 1回目の選択が後に効く：彼女が言い出した賭けを続ける（フラグ eg_luxor_beard_dare）か、やめてひげを買うか。
// 2回目の選択（ひげのまま／ひげなしで言う／主人公に着けさせる）と組み合わせて、帰り道の土産物屋の賭けの結末が変わる。
//   賭けを続けて着けたまま戻れば、賞品のカルカデで彼女の「王の命令」がかなう。外せば、隣の男が自慢し、彼女は自分で注文する。人が替われば、店どうしで言い合いになる。
// 体の動き：彼女が自分でひげの紐を耳にかける。長い坂を上り、上の段の女王の像の前で、像と同じに腕を組む。
// 芯：ひげを着けると、彼女は芝居の「王の命令」で、小さな望み（冷たいカルカデ）を口にする。ひげなしでも言うかは、2回目の選択で。
//   「わたしも付けひげを着けてた」とは言わない。意味は、行為で見せる。
// 推理クイズを遊んでいれば、ヌールの一言から一つ足す。カルナックを遊んでいれば、アブドゥの一言。どの選択も正解にしない。
=== eg_luxor_date_hatshepsut ===
# scene: date
# when: episodes luxor >= 1
# hint: ルクソールの観光を一つ終えてから
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
坂の下に、土産物の店が並んでいた。いちばん手前の店先に、籠が一つ。紐の付いた、細く編んだ黒いひげが、何本も入っている。
# speaker: eg_luxor_beard_seller
ファラオのひげ、どう。着ければ、十秒で王さま
# speaker: heroine
# reaction: heroine,surprised,question
ひげ……？
# speaker: eg_luxor_beard_seller
# term: eg_term_false_beard
女王さまも、着けてた。上の段の像を見てきな。ちゃんと、あごに着けてる
# speaker: heroine
# emotion: teasing
売り込み、上手ですね
# speaker: eg_luxor_beard_seller
# term: eg_term_amun
上の壁の女王さまには、かなわないよ。父さんに跡継ぎに選ばれた、そのうえ本当の父さんは神さまだって、壁いっぱいに書いてある
# speaker: eg_luxor_beard_seller
わたしより、売り込みがうまい
{ cond("episode eg_luxor_main_karnak"):
    # speaker: heroine
    # emotion: teasing
    アブドゥさんなら、このひげの話、三倍の長さにするね
}
# speaker: narrator
隣の店の男が、冷たい飲み物の瓶を並べながら、鼻で笑った。外国の人はひげを買っても着けない、着けても上に着く前に外す、と言う。
# speaker: narrator
彼女は、ひげと、隣の店の瓶を順番に見た。口もとが、もう半分笑っている。
# speaker: heroine
# emotion: teasing
……じゃあ、着けたまま上まで行って、着けたまま戻ってきたら？
# speaker: narrator
隣の男が、瓶を一本持ち上げてみせた。そのときは冷たいカルカデを一杯、ただで出す、ということらしい。
# speaker: eg_luxor_beard_seller
乗るなら、ひげは貸してやる。……おもしろくなってきた
{ romance_stage >= 3:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    言っちゃった。……止めないの？
- else:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    言っちゃった……。ほんとに、やる？
}
* [「言ったなら、やろう」 # option: first_wanted]
    # profile: bold
    # set: eg_luxor_beard_dare
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        押すんだ……。押されると、逆に照れちゃうんだけど
        # speaker: narrator
        そう言いながら、彼女はひげの紐を耳にかけた。少し、曲がった。
        # speaker: eg_luxor_beard_seller
        いい！　曲がってるのが、本物っぽい
    - else:
        # speaker: heroine
        # emotion: happy
        言ったね？　じゃあ、やる。言い出したの、わたしだし
        # speaker: narrator
        彼女はひげの紐を自分で耳にかけ、あごの下で、きゅっと位置を直した。
    }
* [「賭けはやめて、ひげは買おう」 # option: first_made]
    # profile: honest
    # money: -50
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        やめるの？　……言い出したの、わたしなのに。五十ポンドのひげ、旅の後、どこに飾るんだろう
        # speaker: narrator
        それでも彼女は、受け取ったひげを、そっとあごに当ててみた。
    - else:
        # speaker: heroine
        # emotion: smile
        うん、それがいい。言ってはみたけど、上まで着けっぱなしは、ちょっと荷が重いもん
        # speaker: narrator
        彼女はひげを受け取って、鞄の口からのぞくように差しこんだ。
    }
    # speaker: eg_luxor_beard_seller
    買う人は、たいてい着けない。……まあ、いい
* [「本当に、やりたい？」 # option: first_ask]
    # profile: attentive
    # set: eg_luxor_beard_dare
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        聞かれると、迷う……。止めてくれるかと思ったのに
        # speaker: narrator
        そう言いながら、彼女はひげの紐を耳にかけた。言ってしまった分は、引っこめないらしい。隣の店の男が、指を一本立てて笑った。
    - else:
        # speaker: heroine
        やりたい。……着けたまま、上まで
        # speaker: heroine
        # reaction: heroine,shy,blush
        言っちゃった
        # speaker: narrator
        彼女は自分でひげの紐を耳にかけた。隣の店の男が、指を一本立てて笑った。
    }
-
# speaker: narrator
坂を上る。長い、まっすぐな坂だ。崖に照り返した日差しが、横からも来る。
{ cond("flag eg_luxor_beard_dare"):
    # speaker: narrator
    すれ違う団体の何人かが、彼女のあごを二度見した。彼女はひげを押さえて、まっすぐ前を見て上っていく。
    # speaker: heroine
    これ、編んだ毛のところが、ちくちくする。……でも、外したら、カルカデがなくなる
- else:
    # speaker: narrator
    彼女は鞄からひげを出して、手に持ったまま上っていた。ときどき、あごに当てては、また外す。
    # speaker: heroine
    これ、編んだ毛のところが、ちくちくする。……女王さまのも、ちくちくしたのかな
}
# speaker: narrator
中段の柱廊の壁に、人の姿と文字が、びっしり彫られていた。
# speaker: heroine
# emotion: teasing
あれが、土産物屋さんの言ってた「売り込みの壁」だね。選ばれて、そのうえ神さまの子。……念には念を、だ
# speaker: narrator
いちばん上の段まで上ると、柱の前に、女王の像が並んでいた。腕を胸の前で組み、あごの先に、細く長いひげ。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ほんとだ。着けてる
{ cond("flag eg_luxor_beard_dare"):
    # speaker: narrator
    彼女は、ひげを着けたまま、像と同じように腕を組んだ。
- else:
    # speaker: narrator
    彼女は、像と同じように腕を組み、手の中のひげを、そっとあごに当てた。
}
# speaker: narrator
通りかかった年配の女の人が、それを見て、声を出して笑った。それから自分のあごを指でつまんで、大きくうなずいてみせた。
{ cond("battle eg_luxor_special_c_hatshepsut"):
    # speaker: heroine
    # emotion: teasing
    ヌールちゃんに見られたら、四十四問目にされそう
}
# speaker: heroine
# emotion: teasing
# local_word: eg_cairo_word_karkade
……こほん。王の命令です。帰りに、冷たいカルカデを飲みます
# speaker: narrator
言ってから、彼女は腕をほどいた。耳が、少し赤い。
# speaker: heroine
ねえ。今の、ひげを外しても、言ったほうがいい？
* [「ひげのままでいい」 # option: second_decide]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        それだと、ずっと、ひげに言わせることになっちゃう。……ちょっと、ずるくない？
        # speaker: narrator
        そう言いながらも、彼女はひげを外さなかった。
    - else:
        # speaker: heroine
        # emotion: teasing
        じゃあ、今日は一日、王さま。命令がたまっても、知らないよ
    }
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、土産物屋が、両手を空へ突き上げた。
        # speaker: eg_luxor_beard_seller
        着けたまま！　ほら、見たか
        # speaker: narrator
        隣の店の男が、苦い顔で瓶の栓を抜いた。赤いカルカデが、氷の入ったグラスに注がれる。一杯、それから、もう二杯。
        # speaker: eg_luxor_beard_seller
        王さまの分と、家来の分と、わたしの分。……あいつ、三杯って言ったことにしとく
        # speaker: heroine
        # reaction: heroine,happy,music
        王の命令、かなっちゃった
    - else:
        # speaker: narrator
        坂の下に戻ると、土産物屋が、ひげのあごを見て目を丸くした。
        # speaker: eg_luxor_beard_seller
        買った人が、本当に着けて下りてきた。……初めてだ
    }
* [「ひげなしで聞きたい」 # option: second_unknown]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        ……今それ言われると、言いにくいな
        # speaker: narrator
        彼女はひげをあごから離して、手の中に握った。
        # speaker: heroine
        冷たいの。……飲みたい。小さい声だけど、ひげなし
    - else:
        # speaker: narrator
        彼女はひげをあごから離して、手の中に握った。
        # speaker: heroine
        # emotion: smile
        冷たいカルカデ、飲みたい。……あなたと
        # speaker: heroine
        # reaction: heroine,shy,blush
        ひげなしだと、最後の一言が、勝手に増えちゃった
    }
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、隣の店の男が、こちらのあごを見るなり手を叩いた。土産物屋は、天を仰いだ。
        # speaker: eg_luxor_beard_seller
        上で外したな。……あいつ、一日じゅう自慢するよ
        # speaker: heroine
        # emotion: teasing
        いいんです。ひげなしで、自分で注文しますから
        # speaker: narrator
        彼女は隣の店の前に立ち、指を二本立てて、カルカデを頼んだ。土産物屋は、彼女の手の中のひげを指さして、それは持っていけ、と手を振った。
    - else:
        # speaker: narrator
        坂の下の店で、彼女は自分から指を二本立てて、冷たいカルカデを頼んだ。
    }
* [「僕にも、何か命令して」 # option: second_doubt]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        命令されたいの？　……変なの。じゃあ、帰りの坂は、このひげを着けて
    - else:
        # speaker: heroine
        # emotion: happy
        じゃあ、命令。帰りの坂は、あなたがこのひげを着けて。……わたし、後ろから見てる
    }
    # speaker: narrator
    彼女は、自分のあごから外したひげの紐を、こちらの耳にかけた。
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、土産物屋と隣の店の男が、同時にこちらのあごを指さした。
        # speaker: eg_luxor_beard_seller
        着けたまま戻った！
        # speaker: narrator
        隣の男が、人が替わっている、と言い返す。二人の言い合いは、すぐに店の奥まで広がっていった。
        # speaker: heroine
        # reaction: heroine,teasing,music
        ……知らないふりして、カルカデ買いに行こう
    - else:
        # speaker: narrator
        坂の下に戻ると、土産物屋が、こちらのあごを見て、腹を抱えた。
        # speaker: eg_luxor_beard_seller
        女の人が買ったひげを、男の人が着けて下りてくるとはね
    }
-
{ romance_stage >= 3:
    # speaker: narrator
    冷たいグラスを手に、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: smile
    カイロに戻ったら、最初の夕ごはん、わたしが決めてもいい？　……ひげなしで言ってるからね
- else:
    # speaker: narrator
    冷たいグラスを手に、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: smile
    このひげ、旅の終わりまで持っていこうかな。……使い道は、まだないけど
}
-> END
