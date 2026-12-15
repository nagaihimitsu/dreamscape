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
description: ナイルのファルーカで、船頭アッバースから、金の指輪で女神を渡して足の指を失った渡し守の話を聞いた。降りるとき、渡し賃の残りは、ルクソールの風の話で払うことになった。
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
川岸の石段の下で、木の帆船が一艘、波に揺れていた。大きな三角の帆は、まだ畳んだまま。
# speaker: narrator
舳先に座っていた年配の船頭が、二人を見て、黙って手を差し出した。乗れ、ということらしい。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    乗っていいんですよね。……お邪魔します
- else:
    # speaker: heroine
    # emotion: teasing
    先に乗って。落ちたら、ちゃんと引き上げてあげる。……笑ってから
}
# speaker: heroine
あの、おいくらですか？
# speaker: narrator
船頭は川を指さして、それから二人の足もとを指さした。降りるとき、ということらしい。陸の上では、それ以上何も言わなかった。
# speaker: narrator
竿で岸をひと突きして、船が川へ出たところで、ようやく口が開いた。
# speaker: eg_abbas
# cutin: name
アッバース。陸では、しゃべらない。川の上では、しゃべる。……女房は、逆ならいいと言う
# speaker: narrator
艫のほうで、ぱしゃん、と水の音がした。
# speaker: narrator
十歳くらいの男の子が、船べりから身を乗り出している。
# speaker: narrator
手に持った紐の先で、小さな木の舟が、波に揺れていた。帆をたたんだ舟だった。
# speaker: eg_cairo_felucca_boy
# unnamed
見て。帆がなくても、ちゃんと北へ流れてく
# speaker: eg_abbas
見習いのヤーシーン。泳ぐのは、わたしより速い。口は、もっと速い
{ cond("flag eg_letter_read_1"):
    # speaker: narrator
    {heroine_name}が、息をのんだ。紐の先の舟の舳先に、小さな目が一つ、描いてある。彼女の舟と、同じ目だ。
    # speaker: heroine
    # emotion: surprised
    ……その舟。もしかして、ハーン・ハリーリの露店の
    # speaker: eg_cairo_felucca_boy
    # cutin: name
    親方が買ってくれた。見習いには舟がいる、本物はまだ早いって
    # speaker: heroine
    十二艘のうちの、一艘……。こんな所で、泳いでた
    # speaker: narrator
    ハーゼムのおじいさんが彫って、先月ハーゼムが露店に売ってしまった、あの十二艘だ。
- else:
    # speaker: heroine
    # emotion: surprised
    あ、わたしの舟と、そっくり。舳先に、目があって
    # speaker: narrator
    {heroine_name}は、バッグから自分の舟を出して、ヤーシーンに見せた。
    # speaker: eg_cairo_felucca_boy
    # cutin: name
    そっちは帆を上げてる。上る舟。こっちは下る舟。帆はたたむ
    # speaker: heroine
    # emotion: smile
    くわしいね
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
風は北から来る。流れは南から来る。帆を張れば上り、帆を畳めば下る。……ナイルは、行きと帰りを、両方くれる
# speaker: heroine
アッバースさんは、いつから船頭なんですか？
# speaker: eg_abbas
父から。父は、祖父から。……いちばん古い船頭は、神さまだ
# speaker: heroine
# emotion: surprised
神さまが、船頭？
# speaker: eg_abbas
ネムティ。ハヤブサの神さまで、舟の上に止まって、人を渡した
# speaker: eg_abbas
昔、神さまたちが、裁判をした。死んだ王の跡を、息子のホルスが継ぐか、弟のセトが継ぐか。八十年たっても、決まらなかった
# term: eg_term_horus
# speaker: heroine
# reaction: heroine,surprised,sweat
八十年……
# speaker: eg_abbas
セトは、ホルスの母のイシスがこわかった。魔法を使うから
# speaker: eg_abbas
それで、裁判を川の中の島でやって、ネムティに言った。「イシスに似た女は、一人も渡すな」
# speaker: eg_abbas
イシスは、おばあさんに化けて、岸に来た。最初に、おかゆを一椀出した。ネムティは、断った
# speaker: eg_abbas
次に、金の指輪を出した
# speaker: heroine
# emotion: teasing
……受け取ったんでしょう
# speaker: eg_abbas
受け取った。渡した。島に着いたイシスは、魔法で裁判をかき回した
# speaker: eg_abbas
罰に、ネムティは、足の指を切られた
# speaker: heroine
# emotion: surprised
指！？
# speaker: eg_abbas
ハヤブサは、指で、舟に止まる。指がなければ、もう舟に止まれない
# speaker: heroine
……指輪も、はめられないじゃない
# speaker: eg_abbas
そうだ。何のために、もらったのか
# speaker: eg_abbas
それで、ネムティは金を呪った。あの神さまの町では、金はきらわれるものになった
# speaker: heroine
# emotion: smile
船頭さんの、いちばん古い失敗だ
# speaker: eg_abbas
だから、船頭は、金を見たら、自分の足を見る
# speaker: narrator
アッバースは、サンダルの中の足の指を、一本ずつ動かしてみせた。{heroine_name}が、吹き出した。
# speaker: narrator
川の真ん中あたりで、風が止んだ。帆がしぼみ、船はゆっくりと回りはじめる。
# speaker: eg_abbas
ヤッラ……
# speaker: narrator
今度は、頼むような声だった。アッバースは舵の柄から手を放し、帆の綱をたぐる。
# speaker: narrator
{heroine_name}が、空いた舵の柄を、じっと見ていた。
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
        わっ、重い……！　見てないで、なんか言って。応援とか
        # speaker: narrator
        アッバースが、後ろから柄の端に指を一本だけ添えた。船首が、すっと戻る。
        # speaker: heroine
        # emotion: teasing
        ……今の、指一本ぶんは、アッバースさんの手柄ね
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
        ……あ、待って。最初の一回は、ひとりでやらせて
        # speaker: narrator
        こちらが手を引くと、彼女は柄を握り直した。ぎこちないが、船首は川上を向いた。
        # speaker: heroine
        # emotion: teasing
        ほら、できた。……二回目からなら、手伝わせてあげる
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
        # emotion: exasperated
        分かった、分かったから。……説明が終わる前に、風が来ちゃう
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
# speaker: heroine
それで、裁判は、どうなったんですか？　ネムティの指の後
# speaker: eg_abbas
まだ続いた。セトが言った。「石の舟で、競争しよう。勝ったほうが、王だ」
# speaker: heroine
# reaction: heroine,surprised,question
石の舟って……浮くんですか？
# speaker: eg_abbas
セトは、本物の石で舟を作った。……沈んだ
# speaker: heroine
# emotion: teasing
当たり前……！
# speaker: eg_abbas
ホルスは、木で舟を作って、石に見えるように、色を塗った。浮いた
# speaker: heroine
# emotion: surprised
ずるい！
# speaker: eg_abbas
ずるい。でも、浮いた
# speaker: heroine
アッバースさんは、どっちの味方なんですか
# speaker: eg_abbas
浮くほう
{ cond("flag eg_letter_read_1"):
    # speaker: narrator
    艫の紐の先で、ヤーシーンの小さな舟が、波のたびに軽く跳ねていた。水を吸って沈む気配は、少しもない。
    # speaker: narrator
    金は、舟の腹。ハーゼムの祖母の、にじんだ手紙で、読めた言葉だ。
    # speaker: heroine
    # emotion: teasing
    ……ぷかぷか。おなかに金が入ってたら、こんなに軽く浮かないよね
    # speaker: eg_cairo_felucca_boy
    金？　入ってないよ。入ってたら、親方が売ってる
    # speaker: eg_abbas
    売らん。……足の指が惜しい
- else:
    # speaker: narrator
    艫の紐の先で、ヤーシーンの小さな舟が、波のたびに軽く跳ねていた。
    # speaker: heroine
    # emotion: smile
    あの子の舟、ちゃんと浮いてる。……石じゃなくて、よかったね
    # speaker: eg_cairo_felucca_boy
    木だよ！
}
# speaker: narrator
しばらく上ったところで、アッバースは帆を下ろした。船の向きが変わり、今度は流れに乗って、北へ下りはじめる。
# speaker: narrator
帆の音も、風の音もしない。水が船の腹をなでる音だけが残った。
{ cond("time night"):
    # speaker: narrator
    岸の灯りが、ゆっくり後ろへ流れていく。川の真ん中で、小舟の漁師が、ランプの下で網を打っていた。
- else:
    # speaker: narrator
    岸の建物が、ゆっくり後ろへ流れていく。川の真ん中で、小舟の漁師が、網を打っていた。
}
# speaker: narrator
網の中で、ひげのある魚が跳ねた。
# speaker: eg_cairo_felucca_boy
親方。あの魚、昔は食べちゃだめだったやつ？
# speaker: eg_abbas
……昔は、な。食べない人がいた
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
口は、もっと速い。……ギリシアの人が、書いた話だ
# speaker: eg_abbas
セトは、兄のオシリスの体の寸法を、こっそり測った。それに合わせて、きれいな箱を作らせた
# speaker: eg_abbas
宴の席で言った。「この箱にぴったり入った者に、やろう」
# speaker: eg_abbas
みんな入ってみたが、合わない。オシリスが横になると、ぴったりだった
# speaker: eg_abbas
仲間がふたを閉めて、釘を打って、溶かした鉛で封をした。それから、この川に流した
# speaker: heroine
# emotion: exasperated
体の寸法を測られた時点で、気づいてよ、オシリス……
# speaker: eg_abbas
イシスが、やっと箱を見つけた。それをセトが奪って、体をばらばらにして、まいた
# speaker: eg_abbas
イシスは、舟で探して回った。見つけるたびに、そこで弔った
# speaker: eg_abbas
見つからなかったのが、一つだけ。すぐに川に投げこまれて、魚が食べた
# speaker: eg_cairo_felucca_boy
だから、その魚は食べないの
# speaker: heroine
# emotion: teasing
……説明、ありがとう
# speaker: eg_abbas
イシスは、代わりを作って、祀った。それを祝う祭りが、ずっと後まであった、と書いてある
# speaker: heroine
# emotion: smile
……イシス、強い
# speaker: eg_cairo_felucca_boy
強い
# speaker: eg_abbas
エジプトの古い文書には、箱は出てこない。大事なところも、ちゃんと見つかっている。……魚の話は、ギリシアの人の話だ
# speaker: heroine
# reaction: heroine,smile,sweat
よかった……のかな。オシリスさん的には
# speaker: eg_abbas
でも、川の上では、ギリシアの話のほうが、よく売れる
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
        ……じゃあ、指輪は、取っておく。別のことに使うから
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
        ひどい。……じゃあ、泳いで渡る。ヤーシーンと一緒に、追い越してやる
        # speaker: eg_cairo_felucca_boy
        おれ、速いよ
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        正直！　……いいよ。断られたら、おかゆを出す。二回目は、断れないでしょ
    }
-
# speaker: narrator
船が岸の石段に寄った。アッバースは綱を杭に掛け、二人が降りるのを、手を差し出して待っている。
# speaker: narrator
ヤーシーンが紐をたぐり、濡れた小さな舟を、シャツの裾で拭いていた。
# speaker: narrator
{heroine_name}が財布からお札を出すと、アッバースはそれを受け取って、空にすかして見た。
# speaker: eg_abbas
紙だ。金じゃない。……足の指は、無事だ
# speaker: heroine
# emotion: smile
よかった
# speaker: eg_abbas
でも、足りない
# speaker: heroine
# reaction: heroine,surprised,question
え？　足りないんですか？
# speaker: eg_cairo_felucca_boy
おれ、大きくなったら、帆だけでルクソールまで上る
# speaker: eg_abbas
わたしの父も、祖父も、そう言った。言っただけで、誰も行かなかった
# speaker: eg_cairo_felucca_boy
おれは、行く
# speaker: eg_abbas
……だから、向こうの風の話がいる。北から来るか。どれくらい強いか。この子に、聞かせてやってくれ
{ cond("city luxor"):
    # speaker: heroine
    わたしたち、ルクソールから戻ってきたところなんです
    # speaker: eg_abbas
    そうか、戻ったのか。……じゃあ、今度、ゆっくり払ってくれ。風の日に、また来な
- else:
    # speaker: eg_abbas
    ルクソールへ行くなら、見てきてくれ。……残りは、それで払え
}
# speaker: heroine
# emotion: smile
渡し賃は、南の風、ですね
# speaker: eg_abbas
そうだ。金は、いらない
# speaker: heroine
# emotion: smile
# local_word: eg_cairo_word_shukran
シュクラン、アッバースさん。ヤーシーンも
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
船はまた南へ傾いて、走りだした。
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
    今日は、わたしが誘ったんだからね。……帰ってきたら、川の上に出てみたかったの
}
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: narrator
    前にこの船を降りるとき、足りない渡し賃は、ルクソールの風の話で払え、と言われていた。
    # speaker: eg_abbas
    来たな。……南の風の話を、聞かせてくれ
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_038
    見てきました。ルクソールでも、風は北から来てました。船長さんが、行きは風に頼め、帰りは川に頼めって
    # speaker: eg_abbas
    そうか。……川の上の者は、どこでも同じことを言う
    # speaker: narrator
    # photo: eg_album_c422 # photo_caption: 南の風の報告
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
ヤッラ
# speaker: narrator
アッバースが、帆の綱をこちらへ差し出した。舵は、何も言わずに、彼女に渡す。
* [綱を、ゆるめずに持っている # option: hold_rope]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_039
    あなたが綱で、わたしが舵。……ほら、ちゃんとまっすぐ
* [「舵、似合ってるね」と言う # option: tease_tiller]
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_date_confession_040
    でしょ。……でも、今日は、舵のことで褒められに来たんじゃないんだけどな
* [綱を持ったまま、彼女の隣に座る # option: sit_close]
    # rel: affection +1
    # speaker: narrator
    肩が、触れそうで触れない所に座った。彼女は前を見たまま、舵の柄を握り直した。
-
# speaker: narrator
しばらく上ったところで、アッバースが帆を下ろした。船の向きが変わり、今度は流れに乗って、北へ戻りはじめる。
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
    船べりの板の上に、二艘を並べた。帆を上げた舟と、帆を下ろした舟。
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_date_confession_042
    わたしのは、南へ行く舟。あなたのは、北へ帰る舟。……二つそろうと、行って、帰ってこられるんだって
- else:
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_date_confession_043
    わたしのは、南へ行く舟。帰りの舟は、持ってないの。……でも、帰り道に、誰かがいてくれたらいいなって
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
    ……うん。知ってた、って言いたいけど。聞けて、よかった
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_017
    怖かったの、本当だから
* [黙って、舵の柄の上の彼女の手に、手を重ねる # option: reach_hand]
    # speaker: narrator
    舵の柄の上で、手が重なった。彼女は手を引かずに、柄ごと、少しだけ握り返した。
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_date_confession_046
    ……今、どっちが舵を持ってるのか、分からないね。分からなくていいか
* [「帰りの舟は、僕が持つ」と言う # option: carry_return]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_confession_047
    また舟の話。……ずるい。わたしが、やめたのに
    # speaker: heroine
    # emotion: shy_deep
    # voice: eg_cairo_date_confession_048
    ……でも、うれしい。ちゃんと、帰ってきてね。わたしのところに
-
# speaker: narrator
アッバースは、何も聞いていないという顔で、ずっと岸のほうを見ていた。
# speaker: eg_abbas
ヤッラ
# speaker: narrator
帆に言ったのでも、風に言ったのでもない、いちばんやわらかい言い方だった。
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
でも、まだ、ちゃんとした言葉にならないの。言いたいことは、ここまで来てるのに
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
# photo: eg_album_c431 # photo_caption: 川上の南を、一度だけ
船が岸の石段に寄った。彼女は舟を胸のバッグにしまい、降りる前に一度だけ、川上の南のほうを見た。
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
あなたといる旅が好き。でも、恋人かどうかは、今のわたしには、まだ分からない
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
船が岸の石段に寄った。アッバースは綱を杭に掛け、二人が降りるのを、手を差し出して待っていた。
-> END
