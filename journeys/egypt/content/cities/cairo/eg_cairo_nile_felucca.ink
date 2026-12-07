INCLUDE modules.ink
-> DONE

// ナイルのファルーカの場所のファイル。設計：journeys/egypt/authoring/drafts/STORY_DESIGN.md の5章（カイロのデート）。
// 船頭アッバース（63）。陸では口数が少なく、川の上でだけよく話す。「ヤッラ」の言い方が三通りある。
// 欲しいもの（2026-11-30 に替えた。インド編の「息子は外国、店を売るか」と重ねない）：帆と風だけで、ルクソールまで川を上ってみたい。
// 父も祖父も言うだけで行かなかった。陸で言うと女房が笑うので、川の上でだけ言う（隠した本音の白状ではない。女房も知っている）。
// 終わりは、行くとも行かないとも言わずに、南の風の話を二人に頼む（行き先の宿題を渡す余韻）。
// 体験：帆を上げて風で上流（南）へ、帆を下ろして流れで下流（北）へ戻る。小話は行き先の facts（romance/date_destinations.json の cairo_nile_felucca）。
// 噛み合いは2回。1回目：風が止み、彼女が自分から「舵を持ってみたい」と言う。2回目：流れに任せて戻る間の「任せるのって、楽で、ちょっと怖い」。
// 昼でも夜でも遊べる（岸の景色だけ cond("time night") で書き分ける）。
// 見習いの少年ヤーシーン（2026-12-07。SCENE_PLAN 7章）：アッバースが露店で買った「下り6」を、紐につけて川に浮かべている。
// アドリーの帳面の「船頭アッバース（一艘。見習いの子に）」の一艘。読み1の後なら、彼女は十二艘の一艘だと気づき、軽く浮いているのを見る
// （中に金はなさそう。北行きの寝台の推理クイズBの、ハーゼムの「全部確かめた」と食い違わない）。読み1の前なら、自分の舟と似ている、とだけ。
// 墓の二つ一組の舟の話は、読み1でハーゼムもしたので、読み1の後は彼女が「同じことを言ってた」と返す。

::: destination cairo_nile_felucca
name: ナイルのファルーカ
description: 一枚か二枚の大きな三角の帆で走る、ナイルの木の帆船。ガーデン・シティの川岸などから乗れる。
background: eg_bg_cairo_nile_felucca
:::

::: date eg_cairo_date_nile_felucca
kind: normal
title: 行きは風、帰りは川
description: ナイルの帆船ファルーカで、風を受けて川を上り、帆を下ろして流れで戻る。船頭は、川の上でだけよく話す。
destination: cairo_nile_felucca
background: eg_bg_cairo_nile_felucca
choice_count: 2
effect_count: 2
clear_title: 川の上だけの話
clear_description: 風で川を上り、流れに乗って戻ってきた。船頭のアッバースは、帆と風だけでルクソールまで上ってみたいと、川の上でだけ言った。
:::

::: memory eg_cairo_date_nile_felucca_memory
title: 行きは風、帰りは川
description: ナイルのファルーカで、風を受けて上り、流れに任せて戻った。風が止んだとき、{heroine_name}は舵を持ってみたいと自分から言った。
:::

=== eg_cairo_date_nile_felucca ===
# scene: date
# title: 行きは風、帰りは川
# when: episodes cairo >= 1
# hint: カイロの観光を一つ終えてから
# person: eg_abbas
# person: eg_cairo_felucca_boy
# background: eg_bg_cairo_nile_felucca
# speaker: narrator
# term: eg_term_felucca
川岸の石段の下で、木の帆船が一艘、波に揺れていた。大きな三角の帆は、まだ畳んだまま。
# speaker: narrator
舳先に座っていた年配の船頭が、二人を見て、黙って手を差し出した。乗れ、ということらしい。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    # emotion: worried
    けっこう、揺れるんですね。よろしくお願いします
- else:
    # speaker: heroine
    # emotion: teasing
    先に乗って。落ちたら、ちゃんと笑ってあげるから
}
# speaker: narrator
船頭は返事をしなかった。竿で岸をひと突きし、船が川へ出たところで、ようやく口を開いた。
# speaker: eg_abbas
# cutin: name
アッバース。この船は、父の船だった。……陸では、話すことがない。川の上なら、ある
# speaker: narrator
艫のほうで、ぱしゃん、と水の音がした。
# speaker: narrator
十歳くらいの男の子が、船べりから身を乗り出している。手に持った紐の先で、小さな木の舟が、波に揺れていた。帆をたたんだ舟だった。
# speaker: eg_cairo_felucca_boy
# unnamed
見て。帆がなくても、ちゃんと北へ流れてく
# speaker: eg_abbas
見習いのヤーシーンだ。口より手が早い。……手より口が早い日もある
{ cond("flag eg_letter_read_1"):
    # speaker: narrator
    {heroine_name}が、息をのんだ。紐の先の舟の舳先に、小さな目が一つ、描いてある。
    # speaker: heroine
    # emotion: surprised
    ……その舟。もしかして、ハーン・ハリーリの露店の
    # speaker: eg_cairo_felucca_boy
    # cutin: name
    親方が買ってくれた。見習いには舟がいる、本物はまだ早いって
    # speaker: heroine
    十二艘のうちの、一艘……。こんな所で、泳いでた
    # speaker: narrator
    小さな舟は、波のたびに軽く跳ねた。水を吸って沈む気配は、少しもない。
    # speaker: heroine
    # emotion: teasing
    ……ぷかぷか。おなかに金が入ってたら、こんなに軽く浮かないよね
    # speaker: eg_cairo_felucca_boy
    金？　入ってないよ。入ってたら、親方が売ってる
    # speaker: eg_abbas
    売らん。……たぶん
- else:
    # speaker: heroine
    # emotion: surprised
    あ、わたしの舟と、そっくり。舳先に、目があって
    # speaker: eg_cairo_felucca_boy
    # cutin: name
    そっちは帆を上げてる。上る舟だ。こっちは下る舟。帆はたたむ
    # speaker: heroine
    # emotion: smile
    くわしいんだね
    # speaker: eg_cairo_felucca_boy
    見習いだから
}
# speaker: narrator
# se: cloth_flap
帆が上がった。風を受けた布が、ばん、と鳴る。
# speaker: eg_abbas
ヤッラ
# speaker: narrator
帆に言ったのか、風に言ったのか、分からない言い方だった。
# speaker: eg_abbas
風は北から来る。たいていはね。だから帆を張れば、南へ、川を上れる
# speaker: heroine
# reaction: heroine,surprised,question
流れに逆らって、進むんですか？
# speaker: eg_abbas
流れは南から北へ。風は北から南へ。ナイルは、行きと帰りを、両方くれる
# speaker: eg_abbas
昔の人は、墓に舟の模型を二つ入れた。帆を張った舟と、帆をたたんで漕ぐ舟。上る舟と、下る舟だ
# speaker: heroine
# emotion: surprised
あの世でも、行って、帰ってくるんだ
{ cond("flag eg_letter_read_1"):
    # speaker: heroine
    ……ハーゼムさんも、同じことを言ってた
    # speaker: eg_abbas
    川の上の者は、みんな知ってる。舟の話だからな
}
# speaker: narrator
川の真ん中あたりで、風が止んだ。帆がしぼみ、船はゆっくりと回りはじめる。
# speaker: eg_abbas
ヤッラ……
# speaker: narrator
今度は、頼むような声だった。アッバースは舵の柄から手を放し、帆の綱をたぐる。
# speaker: narrator
{heroine_name}が、舵の柄をじっと見ていた。
# speaker: heroine
……あの。わたし、舵を持ってみてもいいですか
# speaker: eg_abbas
いいよ。まっすぐ持つだけだ。風が来たら、教える
* [「やってみて。ここで見てる」 # option: first_watch]
    # profile: attentive
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: narrator
        彼女が柄を握ると、船首がぐらりと横を向いた。
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        わっ、重い……。見てるだけ？　ちょっとくらい、手伝ってくれてもいいのに
        # speaker: narrator
        アッバースが、後ろから柄の端に指を一本だけ添えた。船首が、すっと戻る。
    - else:
        # speaker: narrator
        彼女は両手で柄を握り、川上をにらんだ。船首が、少しずつまっすぐになっていく。
        # speaker: heroine
        # emotion: happy
        見てて。……ほら、まっすぐ。わたし、今、船を動かしてる
    }
* [「一緒に持とう」と手を添える # option: first_together]
    # profile: bold
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        ……あ、待って。一回、ひとりでやってみたかったの
        # speaker: narrator
        こちらが手を引くと、彼女は小さくうなずいて、柄を握り直した。ぎこちないが、船首は川上を向いた。
        # speaker: heroine
        ありがとう。……今の、言えてよかった
    - else:
        # speaker: narrator
        柄の上で、手が重なった。彼女は一瞬だけこちらを見て、すぐ前を向いた。
        # speaker: heroine
        # emotion: shy
        ……二人で持つと、軽いね。軽すぎて、どっちが動かしてるのか分からない
    }
* [「アッバースさんに、持ち方を教わろう」 # option: first_learn]
    # profile: honest
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: narrator
        アッバースの説明は、短かった。握る場所。力を抜く場所。彼女は聞きながら、何度も柄を見た。
        # speaker: heroine
        # emotion: worried
        そうだね。いきなり持って、ぐるっと回ったら困るもんね。……早く、持ちたいんだけどな
    - else:
        # speaker: eg_abbas
        握るのは端。力は入れない。船は、押すと逆へ行く
        # speaker: narrator
        彼女は言われたとおりに柄の端を持ち、そっと押した。船首が、反対へ向く。
        # speaker: heroine
        # reaction: heroine,surprised_big,exclamation
        ほんとに逆に行った……！　面白い。もう一回
    }
-
-> eg_cairo_nile_felucca_wind ->
# speaker: eg_abbas
ヤッラ！
# speaker: narrator
三度目の「ヤッラ」は、短くて、明るかった。
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    ヤッラ。……ヤッラ？　ヤッラ！
    # speaker: narrator
    彼女は三通りを、順にまねてみせた。最後の一つで、こちらの肩をつつく。
    # speaker: heroine
    ほら、急いで。綱、しっかり持って
    # speaker: eg_abbas
    うまい。三つ目は、女房の言い方にそっくりだ
- else:
    # speaker: heroine
    今の「ヤッラ」、さっきのと違いましたね
    # speaker: eg_abbas
    言い方は、三つある。さあ、と、頼むよ、と、急げ。……女房は、三つ目しか使わない
}
# speaker: narrator
アッバースは、船べりの木を手のひらでなでた。何度も塗り直した跡が、色の層になっている。それから、ずっと南のほうへ顎を向けた。
# speaker: eg_abbas
この風が続けば、どこまで上れると思う？
# speaker: heroine
# reaction: heroine,surprised,question
どこまで……ですか？
# speaker: eg_abbas
ルクソールまで。帆と風だけで。……父も、祖父も、いつか行くと言った。言っただけで、誰も行かなかった
# speaker: eg_abbas
何日かかるかも、知らない。夜はどこに船をつなぐのかも、知らない。だから、行きたい
# speaker: heroine
# emotion: smile
奥さんには、話したんですか？
# speaker: eg_abbas
陸で言うと、女房が笑う。川の上で言うと、川は笑わない。……だから、ここで言う
# speaker: narrator
しばらく上ったところで、アッバースは帆を下ろした。船の向きが変わり、今度は流れに乗って、北へ下りはじめる。
# speaker: narrator
帆の音も、風の音もしない。水が船の腹をなでる音だけが残った。
# speaker: narrator
艫の紐の先で、ヤーシーンの小さな舟も、同じ向きに流れていた。
{ cond("time night"):
    # speaker: narrator
    岸の灯りが、ゆっくり後ろへ流れていく。
- else:
    # speaker: narrator
    岸の建物が、ゆっくり後ろへ流れていく。
}
# speaker: heroine
帰りは、何もしなくても帰れるんだね
# speaker: heroine
# emotion: serious
任せるのって、楽で……ちょっと、怖いね
* [「任せていいと思う。川は、北にしか流れないから」 # option: second_trust]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        北にしか……。うん、そういうことじゃ、なかったんだけどな
        # speaker: heroine
        川の話じゃなくて、わたしの話。……ううん、いいの。言い方が下手だった
    - else:
        # speaker: heroine
        # reaction: heroine,smile
        北にしか……。ふふ、迷子にならない道なんだ
        # speaker: heroine
        じゃあ、今日は任せる。川にも、あなたにも
    }
* [「怖いなら、漕ごうか」 # option: second_row]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        漕いだら、早く着いちゃう。……もう少し、このままがいい
        # speaker: narrator
        彼女は膝を抱えて、流れていく岸を見ていた。
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        櫂、どこにあるの。……でも、そう言ってくれるの、ちょっと安心する
        # speaker: eg_abbas
        漕がなくていい。川が漕ぐ
    }
* [「今日は、一緒に流されてみたい」 # option: second_drift]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        流されるのは、得意なんだよね、わたし
        # speaker: heroine
        # emotion: serious
        ……だから、ちょっと怖いの。気づいたら、自分で決めてないことが多いから
    - else:
        # speaker: heroine
        # emotion: shy
        うん。たまには、流されるのもいいね。一緒なら
        # speaker: narrator
        彼女は船べりにもたれて、目を細めた。
    }
-
# speaker: narrator
船が岸の石段に寄ると、アッバースはまた黙った。綱を杭に掛け、二人が降りるのを、手を差し出して待っている。
# speaker: narrator
ヤーシーンが紐をたぐり、濡れた小さな舟を、シャツの裾で拭いていた。
# speaker: heroine
# emotion: smile
# local_word: eg_cairo_word_shukran
シュクラン、アッバースさん。……さっきの話、陸では言いません。奥さんに笑われないように
# speaker: eg_abbas
ルクソールへ行くなら、向こうの風を見てきてくれ。北から来るか。どれくらい強いか
# speaker: eg_abbas
風の日に、また来な。……それを聞いてから、決める
# speaker: narrator
いつ南へ行くのか、行かないのか、彼は言わなかった。畳んだ帆の下で、船は南を向いたまま、小さく揺れていた。
-> END

// ───── 1回目の噛み合いの後、風が戻ってくる所（2026-11-30）。ミニゲーム「風をつかむ」（# minigame: felucca_wind）。
// アッバースが帆の綱を主人公に渡し、舵は彼女のまま。水面を渡ってくる風の影が船に届く瞬間に、主人公が綱を引く。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも帆に風が入り、船は南へ走りだす（変わるのは、その数行だけ）。おまかせは caught。
=== eg_cairo_nile_felucca_wind ===
# speaker: narrator
アッバースが、たぐっていた帆の綱を、こちらの手に押しつけた。
# speaker: eg_abbas
持ってな。舵はそっち、綱はあんた。……風は、先に水に来る。暗くなった所が、風だ
# speaker: narrator
# minigame: felucca_wind auto caught art.river eg_img_cairo_nile_felucca
川の北のほうで、水面が、ところどころ暗くさざめきはじめた。
* [風：届いた瞬間に綱を引いて、帆が一度で風をつかんだ # option: caught]
    # speaker: narrator
    綱を引いた瞬間、帆が風を抱えこんで、ばん、と鳴った。
    # speaker: heroine
    # emotion: happy
    わたしも、舵で合わせたんだよ。……二人で、風をつかまえた
* [風：少し早く引いて、張りすぎた帆に船が傾いた # option: heeled]
    # speaker: narrator
    少し早かった。張りつめた帆に風がぶつかり、船がぐらりと傾く。
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    ……舵、離さなかったよ。えらいでしょ
    # speaker: narrator
    アッバースが綱を少しゆるめると、船はゆっくり起き上がった。
* [風：引くのが遅れて、帆がばたついた # option: flapped]
    # speaker: narrator
    遅れた。先に届いた風に、ゆるんだ帆がばたばたと暴れ、綱が手の中で跳ねる。
    # speaker: narrator
    両手で引き直すと、帆はようやく静かにふくらんだ。
    # speaker: heroine
    # emotion: teasing
    帆が、怒ってるみたいだった。……次は、わたしが「今」って言ってあげようか
* [風：アッバースが綱を取って引いた # option: abbas]
    # speaker: narrator
    アッバースの手が、横から綱をつかんだ。ひと引きで、帆がふくらむ。
    # speaker: eg_abbas
    風は、待てば来る。来てから、引けばいい
    # speaker: heroine
    # emotion: teasing
    取られちゃったね。……でも、わたしの舵は、ちゃんと合ってたでしょ？
-
# speaker: narrator
船はまた南へ傾いて走りだす。
->->
