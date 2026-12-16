INCLUDE modules.ink
-> DONE

// ルクソールの宿の場所のファイル：到着・2回目からの到着・宿の朝・エピローグ（2026-12-07、作り直し「上り舟と下り舟」の段2）。
// 出発（北行きの寝台列車）は eg_luxor_depart.ink、フィナーレは eg_luxor_temple.ink。
// 筋の決まり（SCENE_PLAN.md 2章）：ルクソールに着くのは、いつも手紙の読み2（「上りと下り／二つそろえて」）の後。
// 舟は彼女の胸のバッグにある（手紙と一緒。南行きの寝台で、そこにしまった）。

// 到着。ルクソールに着いた時点の場面（# at: arrive luxor・# priority: +1。都市の名前の絵の後に出る）。一度きりの場面なので、初めて着いたときだけ流れる（行き来の2回目からは流れない）。
// 2026-12-14 に一から書き直した（声・写真の札は付けていない）。南行きの夜行の場面（eg_cairo_depart_first）の続き。
// - 朝の駅前。彼女は、ゆうべラシードに出されたなぞなぞ（答えは太陽）の答え方を、一晩で三通り考えてきた。
// - 河岸。マフムード船長のファルーカの日よけの縁に、帆を下ろした舟が二艘（下り4・下り5）。「北へ帰る舟」。二艘なのは「片方がすねても、もう片方が連れて帰る」から。
// - 夜行の寝る前の、なぞなぞの「朝には生まれたての顔で出てくる」太陽の話（2026-12-16 のテンポの見直しで、12時間目の大蛇の話から変えた）で、彼女が子ども料金を聞く。船長は「大人一人と、子ども一人」と、彼女だけを子どもにする。
// - 船長は舟を売らない。舟の話は、この町の話が分かる客にだけ（フィナーレの5問の前振り）。夕方は神殿の前の岸にいる。東の岸は生きる人の岸、西の岸は墓の岸、谷へは渡し船で西へ。
// - 彼女は自分の舟を見せない（出しかけて、やめる）。ハーンの帳面を手がかり帳に持っていれば、船長がその「ルクソールの船長」だと気づく。
=== eg_luxor_arrival ===
# scene
# at: arrive luxor
# priority: +1
# person: eg_captain_mahmoud
# background: eg_bg_luxor_station
# speaker: narrator
ルクソール駅を出ると、昇ったばかりの朝日の、乾いた光がまっすぐ顔に当たった。
# speaker: narrator
夜行列車に一晩じゅう揺られていたせいで、足もとがまだ少し揺れている気がする。
# speaker: heroine
# emotion: smile
……出てきた。生まれたての顔だね
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: heroine
    # emotion: teasing
    太陽の話だよ。わたしの顔には、窓ガラスにもたれて寝たあとがついてるだけ
- else:
    # speaker: heroine
    # emotion: teasing
    太陽の話だよ。わたしの顔には、枕のあとがついてるだけ
}
# speaker: narrator
{heroine_name}は胸のバッグに手を当てて、舟と手紙が両方あるのを確かめた。それから、やっと大きく息を吸った。
# speaker: heroine
ゆうべラシードさんに出されたなぞなぞ、答えの言い方を一晩で三通り考えたの
# speaker: heroine
「太陽です」「太陽ですよ」「太陽に決まってるじゃないですか」
# speaker: heroine
# emotion: teasing_big
……三つ目にする。ラシードさんが、いちばん腹を立てそうだから
# speaker: heroine
# emotion: smile
宿は川沿いなんだって。歩いて行ってみない？　川が見たいの
# background: eg_bg_luxor_hotel
# speaker: narrator
川沿いの道に出た。ここのナイルは、カイロで見たときより広くて、静かだった。
# speaker: narrator
向こう岸の、草木のない茶色の山並みが、朝日を受けて赤く光っている。
# speaker: narrator
# term: eg_term_felucca
岸には、帆を畳んだ帆掛け舟、ファルーカが何艘もつないであった。そのうちの一艘から、声が飛んできた。
# speaker: eg_captain_mahmoud
# unnamed
# local_word: eg_cairo_word_sabah_el_kheir
サバーフ・イル＝ヘール！　乗っていくかい
# speaker: eg_captain_mahmoud
# unnamed
朝の川は、まだ誰のものでもない。早く来た者のものだ
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # local_word: eg_cairo_word_sabah_el_nour
    # emotion: smile
    サバーフ・インヌール！
    # speaker: eg_captain_mahmoud
    # unnamed
    # term: eg_term_haggling
    おっ。返事の仕方を知ってる客だ。……そういう客は、たいてい値切るんだよな
- else:
    # speaker: heroine
    # emotion: smile
    お、おはようございます
    # speaker: eg_captain_mahmoud
    # unnamed
    # local_word: eg_cairo_word_sabah_el_nour
    返事は「サバーフ・インヌール」。「光の朝を」って意味だ
    # speaker: eg_captain_mahmoud
    # unnamed
    この町じゃ、一日でいちばん長いのが朝だ。覚えときな
}
# speaker: heroine
# emotion: teasing
……あの。子ども料金って、ありますか
# speaker: eg_captain_mahmoud
# unnamed
子ども？
# speaker: heroine
# emotion: teasing_big
ゆうべ、夜行列車で、夜をひと晩渡ってきたんです
# speaker: heroine
# emotion: teasing_big
夜を渡りきった太陽は、朝、生まれたての顔で出てくるんですよね
# speaker: narrator
船の男は、彼女の顔と、こちらの顔を、順に見た。
# speaker: eg_captain_mahmoud
# unnamed
……王家の谷の墓の壁の話を、夜行で読んできた客が、たまにそれを言う
# speaker: eg_captain_mahmoud
# unnamed
太陽は夜を渡って、朝には若返る。そういう話だろう
# speaker: eg_captain_mahmoud
# unnamed
いいだろう。大人一人と、子ども一人だ
# speaker: narrator
男は、こちらを指さして「大人」、彼女を指さして「子ども」と言った。
# speaker: heroine
# reaction: heroine,exasperated,anger
……子どもは、わたしだけ？　一緒に夜を渡ってきたのに
# speaker: eg_captain_mahmoud
# unnamed
ちゃんと若返るのは、それを信じてる者だけだ
# speaker: narrator
言い返そうとした{heroine_name}の目が、船の上の何かを見て、ふっと止まった。
# speaker: narrator
船尾の日よけの屋根の縁に、手のひらほどの木の舟が二艘、並べて結びつけてあった。
# speaker: narrator
どちらも帆を畳んで、小さな櫂を下ろした形だ。舳先には、目が描いてある。
# speaker: heroine
# emotion: surprised
……帆を下ろした舟が、二艘
# speaker: narrator
彼女の手が、胸のバッグの口を開けかけて、止まった。
# speaker: narrator
中の舟を出す代わりに、バッグの上からそっと押さえた。
# speaker: heroine
あの、屋根の上の舟……
# speaker: eg_captain_mahmoud
# cutin: name
わたしはマフムード。この船の船長だ。……あれは、北へ帰る舟だよ。帆を下ろしてるだろう
# speaker: eg_captain_mahmoud
この川は、南から北へ流れてる
# speaker: eg_captain_mahmoud
南へ行くときは、北から吹く風を帆に受けて上る。北へ行くときは、帆を畳んで、流れに乗って下る
# speaker: eg_captain_mahmoud
行きは風に頼め。帰りは川に頼め。……船頭は、そう教わる
# speaker: eg_captain_mahmoud
朝は風で上って、夕方は流れに乗って帰ってくる
# speaker: eg_captain_mahmoud
帰ってこられない日がないように、屋根に「帰る舟」を飾っておくのさ
# speaker: heroine
# emotion: teasing
どうして、二艘なんですか？
# speaker: eg_captain_mahmoud
一艘だけだと、その舟がすねたときに困る。二艘いれば、片方がすねても、もう片方が連れて帰ってくれる
# speaker: heroine
# reaction: heroine,teasing_big,music
……舟って、すねるんですか？
# speaker: eg_captain_mahmoud
うちの女房に聞いてみな。わたしが何回すねて、何回連れて帰られたか
# speaker: heroine
# emotion: smile
あの舟、どこで見つけたんですか？
# speaker: eg_captain_mahmoud
先月、カイロのハーン・ハリーリの露店で買った
# speaker: eg_captain_mahmoud
店の主人が、十二艘で一そろいだから全部まとめて買え、とうるさくてな
# speaker: eg_captain_mahmoud
二艘でいい、と言い張ったら、最後には二艘でも売ってくれた。あそこは、とにかく売る店だよ
{ cond("clue eg_clue_cairo_adly_ledger"):
    # speaker: narrator
    {heroine_name}が、こちらにだけ聞こえる声で言った。
    # speaker: heroine
    # emotion: surprised
    ……アドリーさんの帳面に書いてあった、「ルクソールの船長」だ。本当にいた
}
# speaker: heroine
# emotion: serious
その舟、譲ってもらえたりは……しませんか
# speaker: eg_captain_mahmoud
売らない
# speaker: narrator
即答だった。
# speaker: eg_captain_mahmoud
帰り道を売る船頭が、どこにいる。……それにな、あの舟の話は、誰にでもするわけじゃない
# speaker: eg_captain_mahmoud
この町の話が分かる客にだけ、ゆっくり話す。神殿の話でも、川の話でもな
# speaker: heroine
# emotion: teasing
分かる客かどうかって、どうやって決めるんですか？
# speaker: eg_captain_mahmoud
わたしが問題を出す。客が答える。……客を退屈させないのが、船長の仕事だ
# speaker: heroine
# reaction: heroine,happy,sparkle
……その問題、受けて立ちます。ゆうべ、なぞなぞを一つ解いたばかりなので
# speaker: eg_captain_mahmoud
夕方は、たいてい町の真ん中の、神殿の前の岸にいる。この町を少し歩いてから、来な
# speaker: eg_captain_mahmoud
こっちの岸は、生きてる人の岸だ。神殿と、町と、駅がある
# speaker: eg_captain_mahmoud
向こうの岸は、王さまたちの墓の岸だ。日が沈むほうだからな
# speaker: eg_captain_mahmoud
# term: eg_term_ferry
王家の谷へ行くなら、渡し船で西へ渡りな
# speaker: narrator
# leave: eg_captain_mahmoud
宿は、通りの角にあった。振り返ると、船長はもう、次の客に同じ挨拶をしていた。
# speaker: narrator
その客にも子ども料金の話をしているかどうかは、聞こえなかった。
# speaker: heroine
# emotion: smile
手紙に書いてあった「上りと下り、二つそろえて」。……舟の片割れが、こんな所にいたんだ
# speaker: heroine
# emotion: teasing
ハーゼムさんたち、今ごろまだ夜行の座席で揺られてるかな
# speaker: heroine
# emotion: teasing
……わたしたちが先に見つけちゃった。なぞなぞの答えも、舟の片割れも
-> END

// 【到着】行き来で、2回目からルクソールに着いた朝（到着の会話は初めてのときだけなので、ここで迎える）。短く。
// 一度ルクソールを発った後（eg_luxor_depart_first を見た後）の、次の到着で一度だけ流れる。
// ルクソールのフィナーレ（竜骨の字）の後なら、船長が「窯」の続きを聞く。カイロで読み3を見ていれば、彼女は答えを言い切らずに笑う。
=== eg_luxor_arrive_again ===
# scene
# at: arrive luxor
# priority: -1
# when: seen eg_luxor_depart_first
# person: eg_captain_mahmoud
# sources: none
# background: eg_bg_luxor_hotel
# speaker: narrator
朝の川沿いの道に出ると、見覚えのある、日よけの屋根の船が岸につないであった。
# speaker: eg_captain_mahmoud
帰ってきたな。北へ帰った舟は、また南へ来る
# speaker: eg_captain_mahmoud
舟の縁起がいいのは、そうやって行ったり来たりするからだ
{
- cond("flag eg_letter_read_3"):
    # speaker: eg_captain_mahmoud
    竜骨に彫ってあった「窯」の字。何を焼く窯か、分かったかい
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_arrive_again_002
    分かりました。……毎朝、焼いてる窯です
    # speaker: eg_captain_mahmoud
    毎朝？　……なら、うまいものが焼ける窯だ
- cond("city luxor"):
    # speaker: eg_captain_mahmoud
    竜骨に彫ってあった「窯」の字。何を焼く窯か、分かったかい
    # speaker: heroine
    # emotion: serious
    # voice: eg_luxor_arrive_again_003
    まだです。……でも、答えは、カイロのほうにある気がするんです
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_arrive_again_005
    ただいま、です。また、神殿の前の岸に行きますね
    # speaker: eg_captain_mahmoud
    来な。屋根の二艘も待ってるぞ
}
-> END

// 【宿・起きた後】ルクソールの宿で初めて眠った翌朝（一度だけ）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 屋上の朝食。籠のパンは、上エジプトのアエーシ・シャムシ（太陽のパン）。名は、生地を日に当ててふくらませることから、と言われる。
// 針で入れる切れ目の入れ方で、丸にも三角にもなり、墓の壁に描かれた供え物のパンに似ている（出典は scenes/catalog.json）。夜行の夜の舟の話（生まれ直す太陽）を受ける。
// カイロの宿でサイードのパン（eg_cairo_bread_1）を見ていれば、焼き印がないことに気づく（印は、宿に届くあのパン屋のパンだけ。すり替えの種明かしの手がかりの一つ）。
// 西の岸が墓の岸なのは、日の沈む方だから。王家の谷の後なら、谷の上の峰を探す（宿から峰が見えるかは確かめていないので、見つけたとは言わせない）。
=== eg_luxor_hotel_first_morning ===
# scene
# at: hotel luxor_hotel
# priority: +1
# background: eg_bg_luxor_hotel
# speaker: narrator
宿の屋上で、朝ごはんを食べた。川の向こうの西の岸に、草木のない茶色の山並みが続いている。
# speaker: narrator
籠に、ふっくらと厚いパンが積んであった。丸いパンと、三角のパンがある。
# speaker: narrator
丸いほうは、縁にぐるりと細い切れ目が並んでいる。
# speaker: heroine
# reaction: heroine,surprised,question
……カイロのパンより、ずっと厚い。カイロのは中が空っぽだったけど、これは詰まってる
# speaker: narrator
{heroine_name}は携帯を出して、しばらく画面を指でたどった。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# local_word: eg_cairo_word_aish
# local_word: eg_cairo_word_aish_shamsi
「アエーシ・シャムシ」。……太陽のパン、っていう意味だって
# speaker: heroine
# term: eg_term_aish
# term: eg_term_upper_egypt
上エジプト、つまりエジプトの南のほうのパンみたい
# speaker: heroine
生地をお日さまに当ててふくらませるから、その名前がついた、って言われてるんだって
# speaker: heroine
# emotion: teasing_big
ゆうべ蛇のおなかを通って生まれ直したお日さまで、ふくらませたパンだよ。……縁起、よすぎない？
# speaker: heroine
切れ目は、針で入れるの。入れ方で、丸くなったり三角になったりするんだって
# speaker: heroine
……お墓の壁に描かれた、お供えのパンの形に似てるらしいよ
# speaker: heroine
# emotion: smile
じゃあ、これから行くお墓の壁の絵で、このパンに会えるかもしれないね
{ cond("seen eg_cairo_bread_1"):
    # speaker: narrator
    彼女は丸いパンを一枚取って、表を見て、裏を見て、また表に返した。
    # speaker: heroine
    # emotion: surprised
    ……でも、印は押してない。切れ目だけ
    # speaker: heroine
    カイロの宿のパンには、目の印が押してあったよね。舟の舳先に描いてあるのと同じ目
    # speaker: heroine
    # emotion: serious
    パンって、どれにも何か印が押してあるものだと思ってた
    # speaker: heroine
    # emotion: serious
    ……あの印は、カイロの宿に届く、あのパン屋さんのパンだけなんだ
}
# speaker: heroine
# emotion: teasing
三角のほう、あげる。……ピラミッドの形のほうね
# speaker: narrator
彼女は三角のパンをこちらの皿に置いて、自分は丸いほうを半分にちぎった。
# speaker: heroine
# emotion: happy
……ほんのり、すっぱいね。お日さまの味かどうかは、分からないけど
# speaker: heroine
# term: eg_term_caleche
向こうの岸は、朝なのに静かだね。こっちの岸は、もう馬車の鈴が鳴ってるのに
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    王家の谷の上にそびえていた、ピラミッドみたいな形の峰。ここから見えるかな。……あれかな。違うかも
- else:
    # speaker: heroine
    # emotion: smile
    # term: eg_term_ferry
    日が沈むほうに、お墓があるんだね。あの山の奥に、王家の谷があるんでしょう。渡し船で西へ渡って
}
-> END

// エピローグ。ルクソールのフィナーレの場面（eg_luxor_temple.ink の eg_luxor_finale_battle）の頭の # then: がこの場面を開き、終えると都市クリア（# on_done: clear）。
// 2026-12-14 に一から書き直した（声・写真の札は付けていない）。フィナーレの後の竜骨の場面（eg_luxor_finale_keel）の続き。夜の宿の屋上。
// - 竜骨の写しを手帳に挟む。字は「フルン」（窯）。何を焼く窯かは、まだ分からない（読み3はカイロの宿）。彼女は、分からないのを楽しんでいる。
// - ハーゼムが「金は窯にある！」と騒ぐ。今月の末の約束（借金）に間に合う、と一言だけ。
// - ラシードは神殿から宿まで歩いて帰ると言い張り、足をくじいた（北行きの寝台の前振り）。中庭から「くじいたのではない。足が、値切りに抗議しておるだけだ」と言い返す。
// - 借金取りを減らすため（2026-12-13 のユーザー判断）、サラーハはこの場面に出さない。北行きの駅で初めて追いつく。
// - 下り舟を持っていれば、二艘を並べる。終わりは関係の段階で一言変える。旅は続く（カイロのエピローグで旅が終わる）。
=== eg_luxor_epilogue ===
# scene
# on_done: clear
# person: eg_hazem
# person: eg_rashid
# bgm: touching_moments_four
# background: eg_bg_luxor_hotel
# speaker: narrator
その夜、二人は宿の屋上にいた。川の向こうには、黒い山の影がぼんやり見えるだけだった。
# speaker: narrator
# item_show: eg_luxor_keel_rubbing
{heroine_name}は手帳を開いた。二艘の舟の竜骨を鉛筆でこすって写した紙が、二枚重ねて挟んである。
# speaker: heroine
# emotion: serious
# local_word: eg_luxor_word_furn
「フルン」。……窯、っていう意味
{ cond("seen eg_luxor_hotel_first_morning"):
    # speaker: heroine
    # emotion: teasing
    何を焼く窯なんだろう。お皿？　れんが？　……パンだったりして。宿で食べた、太陽のパンみたいに
- else:
    # speaker: heroine
    # emotion: teasing
    何を焼く窯なんだろう。お皿？　れんが？　……パンだったりして
}
# speaker: heroine
# emotion: smile
答えが分からないのって、ちょっと楽しいね。まだ誰も、なぞなぞの答えを知らない時間
{ cond("item eg_luxor_down_boat held"):
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    テーブルの上に、白い帆の舟と、帆を下ろした舟が並んでいる。二艘の舳先の目は、同じ方向を見ていた。
    # speaker: heroine
    # emotion: smile
    並べると、ほんとに一組だね。……行く舟と、帰る舟
- else:
    # speaker: narrator
    テーブルの上には、白い帆の舟が一艘だけ置いてある。舳先の目は、川のほうを見ていた。
    # speaker: heroine
    # emotion: smile
    この舟の片割れは、今夜も船長さんの船の屋根の上。……すねてないといいけど
}
# speaker: eg_hazem
# se: footsteps_run
窯だよ！
# speaker: narrator
階段を駆け上がってきたハーゼムが、屋上じゅうに聞こえる声で言った。
# speaker: eg_hazem
金は窯にあるんだ。ばあちゃんは、どこかの窯に金を隠したんだよ
# speaker: eg_hazem
それが見つかれば、今月の末までに借金を返す約束にも間に合う。……で、どこの窯？
# speaker: heroine
# reaction: heroine,exasperated,sweat
それを、今、楽しく考えてたところなんです
# speaker: eg_hazem
ラシードさんにも聞こうと思ったのに、あの人、神殿から宿まで歩くって言い張って、足をくじいちゃった
# speaker: eg_hazem
今、下の中庭で、足をたらいの水につけてるよ
# speaker: heroine
# emotion: worried
……大丈夫なのかな
# speaker: eg_rashid
# leave: eg_rashid
くじいたのではない！
# speaker: narrator
中庭のほうから、よく通る声が上がってきた。
# speaker: eg_rashid
# leave: eg_rashid
# term: eg_term_haggling
わたしがタクシー代を値切って歩いたことに、足が抗議しておるだけだ。……一晩たてば、話はつく
# speaker: eg_hazem
……聞こえてたみたい
# speaker: heroine
# reaction: heroine,teasing_big,music
自分の足と、交渉中なんだ
# speaker: eg_rashid
# leave: eg_rashid
それから、ハーゼム。窯の話は、宿じゅうに聞こえておるぞ
# speaker: eg_rashid
金の話を大声でする者のところに、金は寄ってこない
# speaker: eg_hazem
……ぼく、もう寝る。窯の夢を見るよ。小さい声で
# speaker: narrator
# leave: eg_hazem
ハーゼムが階段を下りていくと、屋上には、川の風の音だけが残った。
# speaker: heroine
# emotion: smile
四十年間なぞなぞを出し続けたナビーラさんと、四十年間答えを外し続けたラシードさん。……ちょっと、うらやましいな
# speaker: heroine
# emotion: teasing
答えを言い合える相手が、ずっといるって
{
- romance_stage >= 3:
    # speaker: heroine
    # emotion: shy
    ねえ。カイロに戻ったら、舟で川に出たいな。今度は、わたしから誘うから
    # speaker: heroine
    # emotion: teasing
    どこの川かは、着くまで内緒。……ナイルしかないけど
- romance_stage == 2:
    { cond("item eg_luxor_down_boat held"):
        # speaker: heroine
        船長さんの二艘のうち、片方はわたしの舟の隣に来ちゃったね
        # speaker: heroine
        ……片割れって、いいね。離れても、片割れのままでいられるの
    - else:
        # speaker: heroine
        船長さんの二艘、離れずに並んでたでしょ
        # speaker: heroine
        ……片割れって、いいね。ずっと片割れのままでいられるの
    }
    # speaker: heroine
    # emotion: shy
    ……舟の話だよ？
- else:
    # speaker: heroine
    カイロに戻ったら、窯のこと、ちゃんと考えるね
    # speaker: heroine
    ……一緒に考えてくれるよね。なぞなぞは、二人のほうが楽しいから
}
# speaker: narrator
手帳を閉じると、中の二枚の紙が、かさりと小さく鳴った。
-> END
