INCLUDE modules.ink
-> DONE

// ナイルのファルーカの場所のファイル。設計：journeys/egypt/authoring/drafts/STORY_DESIGN.md の5章（カイロのデート）。
// 船頭アッバース（63）。陸では口数が少なく、川の上でだけよく話す。「ヤッラ」の言い方が三通りある。
// 欲しいもの（2026-11-30 に替えた。インド編の「息子は外国、店を売るか」と重ねない）：帆と風だけで、ルクソールまで川を上ってみたい。
// 父も祖父も言うだけで行かなかった。陸で言うと女房が笑うので、川の上でだけ言う（隠した本音の白状ではない。女房も知っている）。
// 終わりは、行くとも行かないとも言わずに、南の風の話を二人に頼む（行き先の宿題を渡す余韻）。
// 体験：帆を上げて風で上流（南）へ、帆を下ろして流れで下流（北）へ戻る。小話の出典は、データファイルのこの場面の sources。
// 噛み合いは2回。1回目：風が止み、彼女が自分から「舵を持ってみたい」と言う。2回目：流れに任せて戻る間の「任せるのって、楽で、ちょっと怖い」。
// 昼でも夜でも遊べる（岸の景色だけ cond("time night") で書き分ける）。
// 見習いの少年ヤーシーン（2026-12-07。SCENE_PLAN 7章）：アッバースが露店で買った「下り6」を、紐につけて川に浮かべている。
// アドリーの帳面の「船頭アッバース（一艘。見習いの子に）」の一艘。読み1の後なら、彼女は十二艘の一艘だと気づき、軽く浮いているのを見る
// （中に金はなさそう。北行きの寝台の推理クイズBの、ハーゼムの「全部確かめた」と食い違わない）。読み1の前なら、自分の舟と似ている、とだけ。
// 墓の二つ一組の舟の話は、読み1でハーゼムもしたので、読み1の後は彼女が「同じことを言ってた」と返す。

::: memory eg_cairo_date_nile_felucca_memory
title: 行きは風、帰りは川
description: ナイルのファルーカで、風を受けて上り、流れに任せて戻った。風が止んだとき、{heroine_name}は舵を持ってみたいと自分から言った。
:::

=== eg_cairo_date_nile_felucca ===
# scene
# title: 行きは風、帰りは川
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
    # emotion: worried
    # voice: eg_cairo_date_nile_felucca_001
    けっこう、揺れるんですね。よろしくお願いします
- else:
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_nile_felucca_002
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
# photo: eg_album_c403 # photo_caption: 紐の先の小さな舟
十歳くらいの男の子が、船べりから身を乗り出している。手に持った紐の先で、小さな木の舟が、波に揺れていた。帆をたたんだ舟だった。
# speaker: eg_cairo_felucca_boy
# unnamed
見て。帆がなくても、ちゃんと北へ流れてく
# speaker: eg_abbas
見習いのヤーシーンだ。口より手が早い。……手より口が早い日もある
{ cond("flag eg_letter_read_1"):
    # speaker: narrator
    # photo: eg_album_c404 # photo_caption: 舳先に、目
    {heroine_name}が、息をのんだ。紐の先の舟の舳先に、小さな目が一つ、描いてある。
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_date_nile_felucca_030
    ……その舟。もしかして、ハーン・ハリーリの露店の
    # speaker: eg_cairo_felucca_boy
    # cutin: name
    親方が買ってくれた。見習いには舟がいる、本物はまだ早いって
    # speaker: heroine
    # voice: eg_cairo_date_nile_felucca_031
    十二艘のうちの、一艘……。こんな所で、泳いでた
    # speaker: narrator
    小さな舟は、波のたびに軽く跳ねた。水を吸って沈む気配は、少しもない。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_nile_felucca_032
    ……ぷかぷか。おなかに金が入ってたら、こんなに軽く浮かないよね
    # speaker: eg_cairo_felucca_boy
    金？　入ってないよ。入ってたら、親方が売ってる
    # speaker: eg_abbas
    売らん。……たぶん
- else:
    # speaker: heroine
    # emotion: surprised
    # photo: eg_album_c404 # photo_caption: 舳先に、目
    # voice: eg_cairo_date_nile_felucca_033
    あ、わたしの舟と、そっくり。舳先に、目があって
    # speaker: eg_cairo_felucca_boy
    # cutin: name
    そっちは帆を上げてる。上る舟だ。こっちは下る舟。帆はたたむ
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_nile_felucca_034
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
# voice: eg_cairo_date_nile_felucca_003
流れに逆らって、進むんですか？
# speaker: eg_abbas
# photo: eg_album_c406 # photo_caption: 行きと帰りを、両方くれる
流れは南から北へ。風は北から南へ。ナイルは、行きと帰りを、両方くれる
# speaker: eg_abbas
昔の人は、墓に舟の模型を二つ入れた。帆を張った舟と、帆をたたんで漕ぐ舟。上る舟と、下る舟だ
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_date_nile_felucca_004
あの世でも、行って、帰ってくるんだ
{ cond("flag eg_letter_read_1"):
    # speaker: heroine
    # voice: eg_cairo_date_nile_felucca_035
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
# photo: eg_album_c407 # photo_caption: 舵を持ってみたい
{heroine_name}が、舵の柄をじっと見ていた。
# speaker: heroine
# voice: eg_cairo_date_nile_felucca_005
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
        # voice: eg_cairo_date_nile_felucca_006
        わっ、重い……。見てるだけ？　ちょっとくらい、手伝ってくれてもいいのに
        # speaker: narrator
        # photo: eg_album_c408b # photo_caption: 柄の端に、指を一本
        アッバースが、後ろから柄の端に指を一本だけ添えた。船首が、すっと戻る。
    - else:
        # speaker: narrator
        # photo: eg_album_c408 # photo_caption: 舵の柄を両手で
        彼女は両手で柄を握り、川上をにらんだ。船首が、少しずつまっすぐになっていく。
        # speaker: heroine
        # emotion: happy
        # voice: eg_cairo_date_nile_felucca_007
        見てて。……ほら、まっすぐ。わたし、今、船を動かしてる
    }
* [「一緒に持とう」と手を添える # option: first_together]
    # profile: bold
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_nile_felucca_008
        ……あ、待って。一回、ひとりでやってみたかったの
        # speaker: narrator
        こちらが手を引くと、彼女は小さくうなずいて、柄を握り直した。ぎこちないが、船首は川上を向いた。
        # speaker: heroine
        # voice: eg_cairo_date_nile_felucca_009
        ありがとう。……今の、言えてよかった
    - else:
        # speaker: narrator
        柄の上で、手が重なった。彼女は一瞬だけこちらを見て、すぐ前を向いた。
        # speaker: heroine
        # emotion: shy
        # voice: eg_cairo_date_nile_felucca_010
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
        # voice: eg_cairo_date_nile_felucca_011
        そうだね。いきなり持って、ぐるっと回ったら困るもんね。……早く、持ちたいんだけどな
    - else:
        # speaker: eg_abbas
        握るのは端。力は入れない。船は、押すと逆へ行く
        # speaker: narrator
        # photo: eg_album_c410 # photo_caption: ほんとに逆に行った
        彼女は言われたとおりに柄の端を持ち、そっと押した。船首が、反対へ向く。
        # speaker: heroine
        # reaction: heroine,surprised_big,exclamation
        # voice: eg_cairo_date_nile_felucca_012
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
    # voice: eg_cairo_date_nile_felucca_013
    ヤッラ。……ヤッラ？　ヤッラ！
    # speaker: narrator
    彼女は三通りを、順にまねてみせた。最後の一つで、こちらの肩をつつく。
    # speaker: heroine
    # voice: eg_cairo_date_nile_felucca_036
    ほら、急いで。綱、しっかり持って
    # speaker: eg_abbas
    うまい。三つ目は、女房の言い方にそっくりだ
- else:
    # speaker: heroine
    # voice: eg_cairo_date_nile_felucca_015
    今の「ヤッラ」、さっきのと違いましたね
    # speaker: eg_abbas
    言い方は、三つある。さあ、と、頼むよ、と、急げ。……女房は、三つ目しか使わない
}
# speaker: narrator
# photo: eg_album_c414 # photo_caption: 船べりの色の層
アッバースは、船べりの木を手のひらでなでた。何度も塗り直した跡が、色の層になっている。それから、ずっと南のほうへ顎を向けた。
# speaker: eg_abbas
この風が続けば、どこまで上れると思う？
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_date_nile_felucca_037
どこまで……ですか？
# speaker: eg_abbas
ルクソールまで。帆と風だけで。……父も、祖父も、いつか行くと言った。言っただけで、誰も行かなかった
# speaker: eg_abbas
何日かかるかも、知らない。夜はどこに船をつなぐのかも、知らない。だから、行きたい
# speaker: heroine
# emotion: smile
# voice: eg_cairo_date_nile_felucca_038
奥さんには、話したんですか？
# speaker: eg_abbas
陸で言うと、女房が笑う。川の上で言うと、川は笑わない。……だから、ここで言う
# speaker: narrator
しばらく上ったところで、アッバースは帆を下ろした。船の向きが変わり、今度は流れに乗って、北へ下りはじめる。
# speaker: narrator
帆の音も、風の音もしない。水が船の腹をなでる音だけが残った。
# speaker: narrator
# photo: eg_album_c416 # photo_caption: 同じ向きに流れる小さな舟
艫の紐の先で、ヤーシーンの小さな舟も、同じ向きに流れていた。
{ cond("time night"):
    # speaker: narrator
    岸の灯りが、ゆっくり後ろへ流れていく。
- else:
    # speaker: narrator
    岸の建物が、ゆっくり後ろへ流れていく。
}
# speaker: heroine
# voice: eg_cairo_date_nile_felucca_018
帰りは、何もしなくても帰れるんだね
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_nile_felucca_019
任せるのって、楽で……ちょっと、怖いね
* [「任せていいと思う。川は、北にしか流れないから」 # option: second_trust]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # voice: eg_cairo_date_nile_felucca_020
        北にしか……。うん、そういうことじゃ、なかったんだけどな
        # speaker: heroine
        # voice: eg_cairo_date_nile_felucca_021
        川の話じゃなくて、わたしの話。……ううん、いいの。言い方が下手だった
    - else:
        # speaker: heroine
        # reaction: heroine,smile
        # voice: eg_cairo_date_nile_felucca_022
        北にしか……。ふふ、迷子にならない道なんだ
        # speaker: heroine
        # voice: eg_cairo_date_nile_felucca_023
        じゃあ、今日は任せる。川にも、あなたにも
    }
* [「怖いなら、漕ごうか」 # option: second_row]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_cairo_date_nile_felucca_024
        漕いだら、早く着いちゃう。……もう少し、このままがいい
        # speaker: narrator
        彼女は膝を抱えて、流れていく岸を見ていた。
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: eg_cairo_date_nile_felucca_025
        櫂、どこにあるの。……でも、そう言ってくれるの、ちょっと安心する
        # speaker: eg_abbas
        漕がなくていい。川が漕ぐ
    }
* [「今日は、一緒に流されてみたい」 # option: second_drift]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # voice: eg_cairo_date_nile_felucca_026
        流されるのは、得意なんだよね、わたし
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_nile_felucca_027
        ……だから、ちょっと怖いの。気づいたら、自分で決めてないことが多いから
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: eg_cairo_date_nile_felucca_028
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
# voice: eg_cairo_date_nile_felucca_039
シュクラン、アッバースさん。……さっきの話、陸では言いません。奥さんに笑われないように
{ cond("city luxor"):
    # speaker: eg_abbas
    ルクソールから戻ったのか。……向こうの風の話は、今度、聞かせてくれ
    # speaker: eg_abbas
    風の日に、また来な。……それを聞いてから、決める
- else:
    # speaker: eg_abbas
    ルクソールへ行くなら、向こうの風を見てきてくれ。北から来るか。どれくらい強いか
    # speaker: eg_abbas
    風の日に、また来な。……それを聞いてから、決める
}
# speaker: narrator
# photo: eg_album_c420 # photo_caption: 南を向いたまま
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
    # voice: eg_cairo_nile_felucca_wind_001
    わたしも、舵で合わせたんだよ。……二人で、風をつかまえた
* [風：少し早く引いて、張りすぎた帆に船が傾いた # option: heeled]
    # speaker: narrator
    少し早かった。張りつめた帆に風がぶつかり、船がぐらりと傾く。
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_cairo_nile_felucca_wind_002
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
    # voice: eg_cairo_nile_felucca_wind_003
    帆が、怒ってるみたいだった。……次は、わたしが「今」って言ってあげようか
* [風：アッバースが綱を取って引いた # option: abbas]
    # speaker: narrator
    アッバースの手が、横から綱をつかんだ。ひと引きで、帆がふくらむ。
    # speaker: eg_abbas
    風は、待てば来る。来てから、引けばいい
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_nile_felucca_wind_004
    取られちゃったね。……でも、わたしの舵は、ちゃんと合ってたでしょ？
-
# speaker: narrator
船はまた南へ傾いて走りだす。
->->

// ───── 告白のデート（kind: confession。彼女から。DESIGN 6章「告白のデート」・11章、SCENE_PLAN 7章）。romance/date_catalog.json の eg_cairo_date_confession。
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
