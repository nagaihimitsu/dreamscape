INCLUDE modules.ink
-> DONE

// ナイルのファルーカの場所のファイル。デート（eg_cairo_date_nile_felucca）と、告白の場面（eg_cairo_date_confession）。
// デートは 2026-12-14 に一から書き直した（前の題は「行きは風、帰りは川」）。噛み合いは2回。クイズはない。出典は scenes/catalog.json。
// 船頭アッバース：陸では話さず、川の上でだけ話す。見習いの少年ヤーシーン（十歳）：親方が露店で買った「下り」の舟を、紐につけて川に浮かべている。
//   アドリーの帳面の「船頭アッバース（一艘。見習いの子に）」の一艘。読み1の後なら、彼女は十二艘の一艘だと気づき、軽く浮いているのを見る
//   （中に金はなさそう。北行きの寝台の推理クイズBの、ハーゼムの「全部確かめた」と食い違わない）。読み1の前なら、自分の舟と似ている、とだけ。
// 芯：いちばん古い船頭は神さまだった。渡し守ネムティは、老婆に化けたイシスから金の指輪を受け取って渡し、罰に足の指を切られ、金を呪った
//   （ホルスとセトの争い）。アッバースの冗談「船頭は、金を見たら、自分の足を見る」。石の舟の競争（セトの本物の石の舟は沈み、
//   石に見せた木のホルスの舟は浮いた）。帰りの流れで、ギリシアの人の書いた話（オシリスの箱、魚が食べた一つ）を、ヤーシーンが口をすべらせて始める。
// 終わり：渡し賃を払うと、足りない分は「南の風の話」で払え、と言われる（ヤーシーンがいつか帆だけでルクソールまで上りたいから）。
//   告白の場面の「南の風の話を、聞かせてくれ」と、ルクソールの出発の「アッバースさんに言わなきゃ」は、この頼みを回収する。
// 昼でも夜でも遊べる（岸の景色だけ cond("time night") で書き分ける）。

::: memory eg_cairo_date_nile_felucca_memory
title: 渡し賃は、南の風
description: ナイルのファルーカで、船頭アッバースから、金の指輪をもらって女神を渡し、罰に足の指を失った渡し守の神さまの話を聞いた。降りるとき、足りない渡し賃は、ルクソールの風の話で払うことになった。
:::

=== eg_cairo_date_nile_felucca ===
# scene
# title: 渡し賃は、南の風
# when: count cairo_stories >= 1
# when: not done eg_cairo_date_confession
# hint: カイロの観光を一つ終えてから
# person: eg_abbas
# person: eg_cairo_felucca_boy
# on_done: count dates
# background: eg_bg_cairo_nile_felucca
# speaker: narrator
# term: eg_term_felucca
川岸の石段の下で、木の帆船が一艘、波に揺れていた。大きな三角の帆は、まだ畳んである。
# speaker: narrator
舳先に座っていた年配の船頭が、二人を見て、黙って手を差し出した。乗れ、ということらしい。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    乗っていいんですよね。……お邪魔します
- else:
    # speaker: heroine
    # emotion: teasing
    先に乗って。落ちたら、ちゃんと引き上げてあげるから。……ちょっと笑ってからね
}
# speaker: heroine
あの、おいくらですか？
# speaker: narrator
船頭は川を指さして、それから二人の足もとを指さした。お金は降りるときでいい、ということらしい。
# speaker: narrator
陸の上では、船頭はそれ以上何も言わなかった。
# speaker: narrator
船頭が竿で岸をひと突きして、船が川へ出ると、ようやく口を開いた。
# speaker: eg_abbas
# cutin: name
アッバースだ。陸の上ではしゃべらない。川の上ではしゃべる。……女房は、逆ならいいのにと言う
# speaker: narrator
船の後ろのほうで、ぱしゃんと水の音がした。
# speaker: narrator
十歳くらいの男の子が、船べりから身を乗り出している。
# speaker: narrator
男の子が持っている紐の先には、小さな木の舟がつないであって、波に揺れていた。帆をたたんだ舟だった。
# speaker: eg_cairo_felucca_boy
# unnamed
見て。帆を張らなくても、ちゃんと北へ流れていくよ
# speaker: eg_abbas
見習いのヤーシーンだ。泳ぐのは、わたしより速い。口は、もっと速い
{ cond("flag eg_letter_read_1"):
    # speaker: narrator
    {heroine_name}が息をのんだ。紐の先の舟の舳先に、小さな目が描いてある。彼女の舟に描いてあるのと同じ目だ。
    # speaker: heroine
    # emotion: surprised
    ……その舟、もしかして、ハーン・ハリーリの露店で買ったもの？
    # speaker: eg_cairo_felucca_boy
    # cutin: name
    親方が買ってくれたんだ。見習いには舟がいるけど、本物はまだ早いって
    # speaker: heroine
    十二艘のうちの、一艘……。こんな所で、川を泳いでたんだね
    # speaker: narrator
    ハーゼムのおじいさんが彫って、先月ハーゼムが露店に売ってしまった十二艘。その中の一艘だ。
- else:
    # speaker: heroine
    # emotion: surprised
    あ、わたしの舟とそっくり。舳先に目が描いてある
    # speaker: narrator
    {heroine_name}は、バッグから自分の舟を出して、ヤーシーンに見せた。
    # speaker: eg_cairo_felucca_boy
    # cutin: name
    そっちは帆を上げてるから、川を上る舟。こっちは川を下る舟だから、帆はたたむんだ
    # speaker: heroine
    # emotion: smile
    くわしいね
    # speaker: eg_cairo_felucca_boy
    見習いだから
}
# speaker: narrator
# se: cloth_flap
帆が上がった。風を受けた布が、ばんと鳴る。
# speaker: eg_abbas
# local_word: eg_cairo_word_yalla
ヤッラ。……さあ、行くぞ
# speaker: narrator
帆に言ったのか、風に言ったのか、分からない言い方だった。
# speaker: eg_abbas
風は北から吹く。川は南から流れてくる。帆を張れば川を上れて、帆を畳めば下れる
# speaker: eg_abbas
……ナイルは、行きの力も帰りの力も、両方くれるんだ
# speaker: heroine
アッバースさんは、いつから船頭なんですか？
# speaker: eg_abbas
父の代からだ。父は、祖父から継いだ。……いちばん古い船頭は、神さまだった
# speaker: heroine
# emotion: surprised
神さまが、船頭をしてたんですか？
# speaker: eg_abbas
# term: eg_term_nemty
# term: eg_term_falcon
ネムティという、ハヤブサの神さまだ。舟の上に止まって、人を向こう岸へ渡した
# speaker: eg_abbas
# term: eg_term_horus
# term: eg_term_osiris
昔、神さまたちが裁判をした。死んだ王オシリスの跡を、息子のホルスが継ぐか、オシリスの弟のセトが継ぐか
# speaker: eg_abbas
# term: eg_term_set
八十年たっても、決まらなかった
# speaker: heroine
# reaction: heroine,surprised,sweat
八十年……
# speaker: eg_abbas
# term: eg_term_isis
セトは、ホルスの母のイシスがこわかった。イシスは魔法を使うからだ
# speaker: eg_abbas
それで、裁判を川の中の島で開くことにして、渡し守のネムティに言いつけた。「イシスに似た女は、一人も渡すな」
# speaker: eg_abbas
イシスは、おばあさんに化けて岸に来た。渡し賃に、まずおかゆを一杯出した。ネムティは断った
# speaker: eg_abbas
次に、金の指輪を出した
# speaker: heroine
# emotion: teasing
……それは、受け取ったんでしょう
# speaker: eg_abbas
受け取って、島へ渡した。島に着いたイシスは、魔法で裁判をひっかき回した
# speaker: eg_abbas
その罰に、ネムティは足の指を切られた
# speaker: heroine
# emotion: surprised
足の指を！？
# speaker: eg_abbas
ハヤブサは、足の指でつかんで舟に止まる。指がなければ、もう舟に止まれない
# speaker: heroine
……それじゃ、指輪もはめられないじゃない
# speaker: eg_abbas
そうだ。何のためにもらったのか、分からない
# speaker: eg_abbas
それで、ネムティは金を呪った。ネムティを祀る町では、それから金がきらわれるようになった
# speaker: heroine
# emotion: smile
船頭さんの、いちばん古い失敗だね
# speaker: eg_abbas
だから、船頭は、金を見たら、自分の足を見る
# speaker: narrator
アッバースは、サンダルをはいた足の指を、一本ずつ動かしてみせた。{heroine_name}が吹き出した。
# speaker: narrator
川の真ん中あたりで、風が止んだ。帆がしぼんで、船はゆっくりとその場で回りはじめた。
# speaker: eg_abbas
ヤッラ……
# speaker: narrator
今度は、風に頼むような声だった。アッバースは舵の柄から手を放して、帆の綱をたぐりはじめた。
# speaker: narrator
{heroine_name}は、誰も握っていない舵の柄を、じっと見ていた。
# speaker: heroine
……あの。わたし、舵を持ってみてもいいですか
# speaker: eg_abbas
いいよ。まっすぐ持っているだけでいい。風が来たら、教える
* [「やってみて。ここで見てる」 # option: first_watch]
    # profile: attentive
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: narrator
        彼女が柄を握ると、船首がぐらりと横を向いた。
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        わっ、重い……！　見てないで、なんか言って。応援とか
        # speaker: narrator
        アッバースが後ろから、柄の端に指を一本だけ添えた。船首がすっと元に戻った。
        # speaker: heroine
        # emotion: teasing
        ……今のは、指一本ぶんだけ、アッバースさんの手柄ね
    - else:
        # speaker: narrator
        彼女は両手で柄を握り、川上をにらんだ。船首が少しずつ、川上へまっすぐ向いていく。
        # speaker: heroine
        # emotion: happy
        見てて。……ほら、まっすぐになった。わたし、今、船を動かしてるよ
    }
* [「一緒に持とう」と手を添える # option: first_together]
    # profile: bold
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        ……あ、待って。最初の一回は、ひとりでやらせて
        # speaker: narrator
        こちらが手を引くと、彼女は柄を握り直した。ぎこちない手つきだったが、船首はちゃんと川上を向いた。
        # speaker: heroine
        # emotion: teasing
        ほら、できた。……二回目からなら、手伝わせてあげる
    - else:
        # speaker: narrator
        舵の柄の上で、手が重なった。彼女は一瞬だけこちらを見て、すぐ前を向いた。
        # speaker: heroine
        # emotion: shy
        ……二人で持つと、軽いね。軽すぎて、どっちが動かしてるのか分からない
    }
* [「アッバースさんに、持ち方を教わろう」 # option: first_learn]
    # profile: honest
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: narrator
        アッバースの説明は短かった。どこを握るか。どこで力を抜くか。彼女は聞きながら、ちらちらと柄のほうを見ていた。
        # speaker: heroine
        # emotion: exasperated
        分かった、分かったから。……説明が終わる前に、風が来ちゃう
    - else:
        # speaker: eg_abbas
        柄の端を握る。力は入れない。船は、柄を押したのと逆のほうへ向く
        # speaker: narrator
        彼女は言われたとおりに柄の端を持って、そっと押した。船首が、押したのと反対のほうへ向いた。
        # speaker: heroine
        # reaction: heroine,surprised_big,exclamation
        ほんとに逆に向いた……！　面白い。もう一回やらせて
    }
-
-> eg_cairo_nile_felucca_wind ->
# speaker: eg_abbas
ヤッラ！
# speaker: narrator
三度目の「ヤッラ」は、短くて、明るかった。
# speaker: heroine
それで、裁判はどうなったんですか？　ネムティが足の指を切られた後
# speaker: eg_abbas
まだ続いた。セトが言いだした。「石の舟で競争しよう。勝ったほうが王だ」
# speaker: heroine
# reaction: heroine,surprised,question
石の舟って……浮くんですか？
# speaker: eg_abbas
セトは、本物の石で舟を作った。……沈んだ
# speaker: heroine
# emotion: teasing
当たり前です……！
# speaker: eg_abbas
ホルスは、木で舟を作って、石に見えるように色を塗った。……浮いた
# speaker: heroine
# emotion: surprised
ずるい！
# speaker: eg_abbas
ずるい。でも、浮いた
# speaker: heroine
アッバースさんは、どっちの味方なんですか
# speaker: eg_abbas
浮くほうだ
{ cond("flag eg_letter_read_1"):
    # speaker: narrator
    船の後ろでは、ヤーシーンの紐の先の小さな舟が、波のたびに軽く跳ねていた。水を吸って沈みそうな様子は、少しもない。
    # speaker: narrator
    「金は、舟の腹」。ハーゼムのおばあさんの、にじんだ手紙の中で読めた言葉だ。
    # speaker: heroine
    # emotion: teasing
    ……ぷかぷか浮いてる。舟の腹に金が入ってたら、こんなに軽くは浮かないよね
    # speaker: eg_cairo_felucca_boy
    金？　入ってないよ。入ってたら、親方がとっくに売ってる
    # speaker: eg_abbas
    売らん。……足の指が惜しいからな
- else:
    # speaker: narrator
    船の後ろでは、ヤーシーンの紐の先の小さな舟が、波のたびに軽く跳ねていた。
    # speaker: heroine
    # emotion: smile
    あの子の舟、ちゃんと浮いてる。……石じゃなくて、よかったね
    # speaker: eg_cairo_felucca_boy
    木だよ！
}
# speaker: narrator
しばらく川を上ったところで、アッバースは帆を下ろした。船は向きを変えて、今度は流れに乗って北へ下りはじめた。
# speaker: narrator
帆の音も、風の音もしない。水が船の腹をなでる音だけが残った。
{ cond("time night"):
    # speaker: narrator
    岸の灯りが、ゆっくり後ろへ流れていく。川の真ん中では、小舟に乗った漁師が、ランプの灯りの下で網を打っていた。
- else:
    # speaker: narrator
    岸の建物が、ゆっくり後ろへ流れていく。川の真ん中では、小舟に乗った漁師が網を打っていた。
}
# speaker: narrator
網の中で、ひげのある魚が跳ねた。
# speaker: eg_cairo_felucca_boy
親方。あの魚、昔は食べちゃだめだったやつ？
# speaker: eg_abbas
……昔は、な。あれを食べない人たちがいた
# speaker: heroine
どうしてですか？
# speaker: narrator
アッバースが答える前に、ヤーシーンが言った。
# speaker: eg_cairo_felucca_boy
オシリスの、大事なところを食べたから！
# speaker: heroine
# reaction: heroine,surprised,sweat
……大事な、ところ
# speaker: eg_abbas
な、口はもっと速いだろう。……今のは、ギリシアの人が書いた話だ
# speaker: eg_abbas
セトは、兄のオシリスの体の寸法を、こっそり測った。その寸法に合わせて、きれいな箱を作らせた
# speaker: eg_abbas
それから宴を開いて、言った。「この箱にぴったり入れた者に、この箱をやろう」
# speaker: eg_abbas
みんな入ってみたが、誰も合わない。オシリスが横になると、ぴったりだった
# speaker: eg_abbas
すぐにセトの仲間がふたを閉めて、釘を打ち、溶かした鉛で封をした。それから、この川に流した
# speaker: heroine
# emotion: exasperated
体の寸法を測られた時点で、気づいてよ、オシリス……
# speaker: eg_abbas
イシスが、やっとその箱を見つけた。ところがセトがそれを奪って、オシリスの体をばらばらにして、あちこちにまいた
# speaker: eg_abbas
イシスは、舟に乗って体を探して回った。一つ見つけるたびに、その場所で弔った
# speaker: eg_abbas
一つだけ、見つからなかった。それはすぐに川に投げこまれて、魚が食べてしまったんだ
# speaker: eg_cairo_felucca_boy
だから、その魚は食べないの
# speaker: heroine
# emotion: teasing
……説明、ありがとう
# speaker: eg_abbas
イシスは、見つからなかった所の代わりを作って祀った。それを祝う祭りが、ずっと後の時代まであった、と書いてある
# speaker: heroine
# emotion: smile
……イシス、強い
# speaker: eg_cairo_felucca_boy
強い
# speaker: eg_abbas
エジプトの古い文書には、箱の話は出てこない。大事なところも、ちゃんと見つかっている
# speaker: eg_abbas
……魚の話は、ギリシアの人が書いた話だ
# speaker: heroine
# reaction: heroine,smile,sweat
よかった……のかな。オシリスさんにとっては
# speaker: eg_abbas
でも、舟の客には、ギリシアの話のほうがよくうける
# speaker: narrator
{heroine_name}は船べりにもたれて、少し考えてから、こちらを見た。
# speaker: heroine
# emotion: teasing
ねえ。わたしがイシスみたいに、おばあさんに化けて、渡してって頼んだら、渡してくれる？
* [「指輪がなくても、渡す」 # option: second_free]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        即答……。ネムティより、だまされやすいかも。気をつけてね
    - else:
        # speaker: heroine
        # emotion: shy
        ……じゃあ、指輪は取っておくね。別のことに使うから
    }
* [「化けても、すぐ分かる」 # option: second_know]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        えー。わたしの変装、そんなに下手？　……練習してくる
    - else:
        # speaker: heroine
        # emotion: shy
        ……分かっちゃうんだ。じゃあ、化けないで、このまま頼むね
    }
* [「足の指が惜しいから、断る」 # option: second_toes]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        ひどい。……じゃあ、泳いで渡る。ヤーシーンと一緒に、この船を追い越してやるんだから
        # speaker: eg_cairo_felucca_boy
        おれ、速いよ
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        正直！　……いいよ。断られたら、おかゆを出すね。ネムティだって、二回目は断れなかったでしょ
    }
-
# speaker: narrator
船が岸の石段に着いた。アッバースは綱を杭に掛けて、二人が降りるのを、手を差し出して待っている。
# speaker: narrator
ヤーシーンは紐をたぐって小さな舟を引き上げ、濡れた舟をシャツの裾で拭いていた。
# speaker: narrator
{heroine_name}が財布からお札を出すと、アッバースはそれを受け取って、空にすかして見た。
# speaker: eg_abbas
紙のお札だ。金じゃない。……足の指は、無事だ
# speaker: heroine
# emotion: smile
よかった
# speaker: eg_abbas
でも、足りない
# speaker: heroine
# reaction: heroine,surprised,question
え？　足りないんですか？
# speaker: eg_cairo_felucca_boy
おれ、大きくなったら、帆だけでルクソールまで川を上るんだ
# speaker: eg_abbas
わたしの父も、祖父も、そう言った。言っただけで、誰も行かなかった
# speaker: eg_cairo_felucca_boy
おれは、行く
# speaker: eg_abbas
……だから、向こうの風の話が要るんだ。風は北から吹くのか。どれくらい強いのか。この子に、聞かせてやってくれ
{ cond("city luxor"):
    # speaker: heroine
    わたしたち、ルクソールから戻ってきたところなんです
    # speaker: eg_abbas
    そうか、もう行ってきたのか。……じゃあ、残りは今度、ゆっくり話して払ってくれ。風のある日に、また来な
- else:
    # speaker: eg_abbas
    ルクソールへ行くなら、向こうの風を見てきてくれ。……足りない分は、それで払え
}
# speaker: heroine
# emotion: smile
じゃあ、渡し賃は、南の風の話ですね
# speaker: eg_abbas
そうだ。金はいらない
# speaker: heroine
# emotion: smile
# local_word: eg_cairo_word_shukran
シュクラン、アッバースさん。ヤーシーンも、ありがとう
# speaker: narrator
石段を上がって振り返ると、アッバースは舳先に座って、また黙っていた。陸の上では、話すことがないらしい。
# speaker: narrator
ヤーシーンだけが、小さな舟を高く上げて、二人に振っていた。
-> END

// ───── 1回目の噛み合いの後、風が戻ってくる所（2026-11-30）。ミニゲーム「風をつかむ」（# minigame: felucca_wind）。
// アッバースが帆の綱を主人公に渡し、舵は彼女のまま。水面を渡ってくる風の影が船に届く瞬間に、主人公が綱を引く。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも帆に風が入り、船は南へ走りだす（変わるのは、その数行だけ）。おまかせは caught。
=== eg_cairo_nile_felucca_wind ===
# speaker: narrator
アッバースが、たぐっていた帆の綱を、こちらの手に押しつけた。
# speaker: eg_abbas
持ってな。舵はお嬢さんに任せて、綱はあんたが持つ。……風は、先に水の上に来る。水が暗くなった所が、風だ
# speaker: narrator
# minigame: felucca_wind auto caught art.river eg_img_cairo_nile_felucca
川の北のほうで、水面がところどころ暗くなって、さざ波が立ちはじめた。
* [風：届いた瞬間に綱を引いて、帆が一度で風をつかんだ # option: caught]
    # speaker: narrator
    綱を引いた瞬間、帆が風をいっぱいに受けて、ばんと鳴った。
    # speaker: heroine
    # emotion: happy
    わたしも、舵で合わせたんだよ。……二人で風をつかまえたね
* [風：少し早く引いて、張りすぎた帆に船が傾いた # option: heeled]
    # speaker: narrator
    引くのが少し早かった。ぴんと張った帆に風がぶつかって、船がぐらりと傾いた。
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    ……舵、離さなかったよ。えらいでしょ
    # speaker: narrator
    アッバースが綱を少しゆるめると、船はゆっくりとまっすぐに戻った。
* [風：引くのが遅れて、帆がばたついた # option: flapped]
    # speaker: narrator
    引くのが遅れた。風が先に届いて、ゆるんだ帆がばたばたと暴れる。綱が手の中で跳ねた。
    # speaker: narrator
    両手で引き直すと、帆はようやく静かにふくらんだ。
    # speaker: heroine
    # emotion: teasing
    帆が、怒ってるみたいだった。……次は、わたしが「今」って言ってあげようか
* [風：アッバースが綱を取って引いた # option: abbas]
    # speaker: narrator
    アッバースの手が、横から綱をつかんだ。ひと引きで、帆がふくらんだ。
    # speaker: eg_abbas
    風は、待てば来る。来てから、引けばいい
    # speaker: heroine
    # emotion: teasing
    取られちゃったね。……でも、わたしの舵は、ちゃんと合ってたでしょ？
-
# speaker: narrator
帆に風を受けて、船はまた南へ走りだした。
->->

// ───── 告白のデート（場面の頭の # confession。彼女から。DESIGN 6章「告白のデート」・11章、SCENE_PLAN 7章）。場面 eg_cairo_date_confession。
// 地図に出るのは、ルクソールのクリアの後、すり替えの朝を見た後、まだ恋人でないとき（頭の # when:）。一度だけ（repeatable: false）。
// 場所は、帰りのカイロのナイルのファルーカ。北風で帆が南へふくらむ（行き）、帆を下ろして流れで北へ戻る（帰り）。
// 返事（confession_result）は、デートを始めたときの関係の状態で決まる（乱数なし）。告白のデートなので # profile: とミニゲームを書かない。決まった増減 # rel: は書ける。
// 芯：彼女は舟のたとえ話で言いかけて、たとえ話をやめる。「ううん、舟の話じゃなくて。あなたが好き」（成立の道）。
//   成立：二艘（主人公が下り舟を持っていれば）か一艘で言いかけて、やめて、声で言う。保留：言いかけて、まだ言葉にならない、と待ってもらう
//   （宿で一度眠った朝に書き置き → 宿の屋上の返事のデート）。断り：舟の話ならいくらでもできるのに、と、恋かどうか分からないまま言わない。
// 前のファルーカのデートを遊んでいれば、アッバースに頼まれたルクソールの風の話を返す（遊んでいなければ、初めて乗る船として書く）。
// ふつうのファルーカのデートは、告白の後には地図に出ない（頭の # when:）。ヤーシーンは出さない（二人と船頭だけの船）。
// 選択は、どの道も2回（帆の綱の時に1回、返事の後に1回。choiceCount）。
=== eg_cairo_date_confession ===
# scene
# title: 行きは風、帰りは
# confession
# when: city luxor
# when: seen eg_cairo_hazem_swap
# when: not couple
# person: eg_abbas
# sources: none
# background: eg_bg_cairo_nile_felucca
# bgm: immersed
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: narrator
    川岸の石段に、見覚えのある帆船がつながれていた。舳先に、年配の船頭が座っている。
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_date_confession_036
    今日は、わたしが誘ったんだからね。……あの船に、もう一回乗りたかったの
- else:
    # speaker: narrator
    川岸の石段に、木の帆船が一艘つながれていた。舳先に、年配の船頭が座っている。
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_date_confession_037
    今日は、わたしが誘ったんだからね。……カイロに帰ってきたら、一度、川の上に出てみたかったの
}
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: narrator
    前にこの船を降りるとき、足りない渡し賃は、ルクソールの風の話で払え、と言われていた。
    # speaker: eg_abbas
    来たな。……南の風の話を、聞かせてくれ
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_038
    見てきました。ルクソールでも、風は北から吹いてました
    # speaker: heroine
    # emotion: smile
    向こうの船長さんは、『行きは風に頼め、帰りは川に頼め』って言ってました
    # speaker: eg_abbas
    そうか。……川で働く者は、どこでも同じことを言うな
    # speaker: narrator
    # photo: eg_album_c422 # photo_caption: アッバースに、ルクソールの風の話を届けた
    アッバースは、それ以上は聞かなかった。ただ、帆の綱をほどく手が、いつもより少し丁寧だった。
- else:
    # speaker: eg_abbas
    # cutin: name
    アッバースだ。この船は、父の船だった。……乗りな
}
# speaker: narrator
# se: cloth_flap
帆が上がった。北から来た風が布をふくらませ、船は流れに逆らって、南へ走りだした。
# speaker: eg_abbas
# local_word: eg_cairo_word_yalla
ヤッラ。……行くぞ
# speaker: narrator
アッバースが、帆の綱をこちらへ差し出した。舵の柄のほうは、何も言わずに彼女に渡した。
* [帆の綱を、ゆるめずにしっかり持つ # option: hold_rope]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_039
    あなたが綱で、わたしが舵。……ほら、ちゃんとまっすぐ走ってる
* [「舵、似合ってるね」と言う # option: tease_tiller]
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_date_confession_040
    でしょ。……でも、今日は、舵のことで褒められに来たんじゃないんだけどな
* [綱を持ったまま、彼女の隣に座る # option: sit_close]
    # rel: affection +1
    # speaker: narrator
    肩が触れそうで触れない所に、並んで座った。彼女は前を見たまま、舵の柄を握り直した。
-
# speaker: narrator
しばらく川を上ったところで、アッバースが帆を下ろした。船は向きを変えて、今度は流れに乗って北へ戻りはじめた。
# speaker: narrator
風の音が消えて、水が船の腹をなでる音だけが残った。
# speaker: narrator
{heroine_name}が、胸のバッグから白い帆の舟を出して、膝の上にのせた。
{ cond("item eg_luxor_down_boat held"):
    # speaker: heroine
    # voice: eg_cairo_date_confession_041
    ねえ。あなたの舟も、出して
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    船べりの板の上に、二艘の舟を並べた。帆を上げた舟と、帆を下ろした舟だ。
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_date_confession_042
    わたしのは、南へ行く舟。あなたのは、北へ帰る舟。……二つそろうと、行って帰ってこられるんだって
- else:
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_date_confession_043
    わたしのは、南へ行く舟。帰りの舟は、持ってないの。……でも、帰り道に、誰かが一緒にいてくれたらいいなって
}
{
- confession_result == "accepted":
    -> said_it
- confession_result == "deferred":
    -> not_yet
- else:
    -> not_love
}

// 成立：たとえ話をやめて、彼女から言う。交際開始の画面はゲームが出す。
= said_it
# speaker: heroine
# quiet: line
# voice: eg_cairo_date_confession_044
……ううん。舟の話じゃなくて
# speaker: heroine
# pause: 600
# voice: eg_cairo_date_confession_045
あなたが好き。たとえ話でごまかさないで、ちゃんと、わたしから言いたかった
* [「僕も、好きだ」と言う # option: me_too]
    # speaker: heroine
    # emotion: shy_deep
    # voice: eg_cairo_date_confession_016
    ……うん。『知ってた』って言いたいけど。ちゃんと聞けて、よかった
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_017
    言うのが怖かったのは、本当だから
* [黙って、舵の柄の上の彼女の手に、手を重ねる # option: reach_hand]
    # speaker: narrator
    舵の柄の上で、手が重なった。彼女は手を引かずに、柄といっしょに、少しだけ握り返してきた。
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_date_confession_046
    ……今、どっちが舵を持ってるのか、分からないね。……分からなくても、いいか
* [「帰りの舟は、僕が持つ」と言う # option: carry_return]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_confession_047
    また舟の話。……ずるい。わたしは、たとえ話をやめたのに
    # speaker: heroine
    # emotion: shy_deep
    # voice: eg_cairo_date_confession_048
    ……でも、うれしい。ちゃんと、わたしのところに帰ってきてね
-
# speaker: narrator
アッバースは、何も聞いていないという顔で、ずっと岸のほうを見ていた。
# speaker: eg_abbas
ヤッラ
# speaker: narrator
帆にでも風にでもなく、二人に向けたような、いちばんやわらかい言い方だった。
-> END

// 保留：言いかけて、まだ言葉にならない。逃げているのではなく、自分で決めてから言いたい。宿で一度眠った朝に書き置き、屋上で返事（eg_cairo_date_answer）。
= not_yet
# speaker: heroine
# quiet: line
# voice: eg_cairo_date_confession_049
……ううん。舟の話で、ごまかしたくない
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_confession_050
でも、まだ、ちゃんとした言葉にならないの。言いたいことは、もう喉まで出かかってるのに
# speaker: heroine
# emotion: shy
# voice: eg_cairo_date_confession_051
逃げてるんじゃないよ。決めたら、自分で言うから。……だから、少しだけ、待ってて
* [「待ってる」と言う # option: will_wait]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_026
    うん。……ありがとう。待たせるのに、ありがとうって、変だね
* [「舟の話でも、少し分かった気がする」と言う # option: kind_of_know]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_confession_027
    分かった気になってるでしょ。……当たってるかどうかは、教えない
* [「決めるのは、君だから」と言う # option: your_call]
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_date_confession_028
    うん。……そう言ってくれるから、ちゃんと決めたくなる
-
# speaker: narrator
# photo: eg_album_c431 # photo_caption: 降りる前に、一度だけ川上の南を見ていた
船が岸の石段に着いた。彼女は舟を胸のバッグにしまって、降りる前に一度だけ、川上の南のほうを見た。
-> END

// 断り：恋かどうか分からないまま、好きとは言わない。言葉の重さを大事にする彼女の答え（バイブル 03）。主人公の返しは、どれも受け止める言葉。
= not_love
# speaker: heroine
# quiet: line
# voice: eg_cairo_date_confession_052
……舟の話なら、いくらでもできるのにね
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_confession_030
あなたと旅をするのは好き。でも、恋人になりたいのかどうかは、今のわたしにはまだ分からない
# speaker: heroine
# voice: eg_cairo_date_confession_031
分からないまま、好きって言いたくないの。その言葉は、軽くしたくないから
* [「言ってくれて、うれしい」と言う # option: glad_you_said]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_053
    うん。言うの、ちょっと勇気がいった。聞いてくれて、ありがとう
* [「旅の続きも、一緒に行こう」と言う # option: keep_traveling]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_033
    うん。それは、迷わないで言える。……行きたい所、もう一個あるんだ
* [「舟は、二艘じゃなくても浮く」と言う # option: one_boat]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_confession_054
    なにそれ。……でも、ちょっと元気出た。一艘でも、ちゃんと浮くもんね
-
# speaker: narrator
船が岸の石段に着いた。アッバースは綱を杭に掛けて、二人が降りるのを、手を差し出して待っていた。
-> END
