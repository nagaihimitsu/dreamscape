INCLUDE modules.ink
-> DONE

// ルクソールの宿の場所のファイル：到着・2回目からの到着・宿の朝・エピローグ。2026-12-20 に短くした。
// 出発（北行きの夜行列車）は eg_luxor_depart.ink、フィナーレは eg_luxor_temple.ink。
// 筋の決まり：ルクソールに着くのは、いつも南行きの夜行列車の夜（手紙の「並べて」「底を見なさい」）の後。
// 舟と手紙は、彼女の胸のバッグにある。

// 到着。ルクソールに着いた時点の場面（# at: arrive luxor・# priority: +1）。初めて着いたときだけ流れる。
// - 河岸。マフムード船長の帆舟（ファルーカ）の日よけの屋根に、帆を下ろした舟が一艘。「北へ帰る舟」のお守り。
// - 船長は舟を売らないし、屋根から下ろさない。「この町の話が分かる客になら、下ろして見せる」。夕方は神殿の前の岸にいる。
//   その前にカルナックと王家の谷を見てこい、と言う（フィナーレが地図に出る条件と同じ）。東の岸は生きる人の岸、西の岸は墓の岸。
=== eg_luxor_arrival ===
# scene
# at: arrive luxor
# priority: +1
# person: eg_captain_mahmoud
# background: eg_bg_luxor_station
# speaker: narrator
ルクソール駅を出ると、昇ったばかりの朝日の、乾いた光がまっすぐ顔に当たった。
# speaker: narrator
{heroine_name}は胸のバッグに手を当てて、舟と手紙が両方あるのを確かめた。それから、大きく息を吸った。
{ cond("done eg_cairo_main_khan_el_khalili_battle"):
    # speaker: heroine
    # emotion: smile
    「並べて、底を見なさい」。……まずは、もう一艘を買った船長のマフムードさんだね。アドリーさんは、神殿の前の岸にいるって言ってた
- else:
    # speaker: heroine
    # emotion: smile
    「並べて、底を見なさい」。……まずは、もう一艘を持ってる船長さんを探さなきゃね
}
# speaker: heroine
宿は川沿いなんだって。歩いて行ってみない？　船長さんなら、川にいるはずだから
# background: eg_bg_luxor_hotel
# speaker: narrator
川沿いの道に出た。ここのナイルは、カイロで見たときより広くて、静かだった。向こう岸の茶色の山並みが、朝日を受けて赤く光っている。
# speaker: narrator
# term: eg_term_felucca
岸には、帆を畳んだ帆舟、ファルーカが何艘もつないであった。そのうちの一艘から、声が飛んできた。
# speaker: eg_captain_mahmoud
# unnamed
# local_word: eg_cairo_word_sabah_el_kheir
サバーフ・イル＝ヘール！　乗っていくかい。朝の川は、早く来た者のものだ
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
    返事は「サバーフ・インヌール」。「光の朝を」って意味だ。覚えときな
}
# speaker: narrator
返事をしかけた{heroine_name}の目が、船の上の何かを見て、ふっと止まった。
# speaker: narrator
日よけの屋根の縁に、手のひらほどの木の舟が一艘、縄で結びつけてあった。帆を畳んだ形で、舳先には、目が描いてある。
# speaker: heroine
# reaction: heroine,surprised,exclamation
……帆を下ろした舟。舳先に、同じ目
# speaker: heroine
あの、屋根の上の舟……どこで見つけたんですか？
# speaker: eg_captain_mahmoud
# cutin: name
わたしはマフムード。この船の船長だ。……あれは先週、カイロのハーン・ハリーリの露店で買った。北へ帰る舟だよ
{ cond("done eg_cairo_main_khan_el_khalili_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    マフムードさん……！　アドリーさんに聞いた、船長さんだ
}
# speaker: eg_captain_mahmoud
この川は、南から北へ流れてる。南へ行くときは、北風を帆に受けて上る。北へ帰るときは、帆を畳んで、流れに乗って下る
# speaker: eg_captain_mahmoud
行きは風に頼め。帰りは川に頼め。……船頭は、そう教わる。帰ってこられない日がないように、屋根に「帰る舟」を結んであるのさ
# speaker: heroine
# emotion: serious
その舟の底を、見せてもらえませんか。……できれば、譲ってほしいんです
# speaker: eg_captain_mahmoud
売らない。帰り道を売る船頭が、どこにいる
# speaker: eg_captain_mahmoud
屋根から下ろすのも、縁起が悪い。……だが、この町の話が分かる客になら、下ろして見せてやってもいい
# speaker: heroine
# emotion: teasing
分かる客かどうかって、どうやって決めるんですか？
# speaker: eg_captain_mahmoud
わたしが問題を出す。客が答える。……客を退屈させないのが、船長の仕事だ
# speaker: heroine
# reaction: heroine,happy,sparkle
……その問題、受けて立ちます
# speaker: eg_captain_mahmoud
夕方は、町の真ん中の、神殿の前の岸にいる。その前に、カルナックの神殿と、西の岸の王家の谷を見てきな。あの二つを見てない客には、わたしの問題は難しすぎる
# speaker: eg_captain_mahmoud
# term: eg_term_ferry
こっちの岸は、生きてる人の岸だ。神殿と、町と、駅がある。向こうの岸は、王さまたちの墓の岸だ。日が沈むほうだからな。渡し船で渡りな
# speaker: narrator
# leave: eg_captain_mahmoud
宿は、通りの角にあった。振り返ると、船長はもう、次の客に同じ挨拶をしていた。
# speaker: heroine
# emotion: smile
手紙の「二つ、そろえて」。……もう一艘が、こんな所にいたんだ
# speaker: heroine
# emotion: teasing
ハーゼムさんたち、今ごろまだ夜行の座席で揺られてるかな。……わたしたちが先に見つけちゃったね
-> END

// 【到着】行き来で、2回目からルクソールに着いた朝（一度だけ）。短く。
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
帰ってきたな。北へ帰った舟は、また南へ来る。舟の縁起がいいのは、そうやって行ったり来たりするからだ
{ cond("city luxor"):
    # speaker: eg_captain_mahmoud
    舟の底の「窯」の字。何を焼く窯か、分かったかい
    { cond("flag eg_letter_read_3"):
        # speaker: heroine
        # emotion: teasing
        分かりました。……毎朝、焼いてる窯です
        # speaker: eg_captain_mahmoud
        毎朝？　……なら、うまいものが焼ける窯だ
    - else:
        # speaker: heroine
        # emotion: serious
        まだです。……でも、答えは、カイロのほうにある気がするんです
    }
- else:
    # speaker: heroine
    # emotion: smile
    ただいま、です。また、神殿の前の岸に行きますね
    # speaker: eg_captain_mahmoud
    来な。問題は、まだ取ってある
}
-> END

// 【宿・起きた後】ルクソールの宿で初めて眠った翌朝（一度だけ）。屋上の朝食。
// 籠のパンは、上エジプトのアエーシ・シャムシ（太陽のパン）。名は、生地を日に当ててふくらませることから、と言われる（出典は scenes/catalog.json）。
=== eg_luxor_hotel_first_morning ===
# scene
# at: hotel luxor_hotel
# priority: +1
# background: eg_bg_luxor_hotel
# speaker: narrator
宿の屋上で、朝ごはんを食べた。川の向こうの西の岸に、草木のない茶色の山並みが続いている。
# speaker: narrator
籠に、ふっくらと厚いパンが積んであった。丸いパンと、三角のパンがある。
# speaker: heroine
# reaction: heroine,surprised,question
……カイロのパンより、ずっと厚い。カイロのは中が空っぽだったけど、これは詰まってる
# speaker: narrator
{heroine_name}は携帯を出して、しばらく画面を指でたどった。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# local_word: eg_cairo_word_aish_shamsi
# term: eg_term_upper_egypt
「アエーシ・シャムシ」。太陽のパン、っていう意味だって。エジプトの南のほうのパンみたい
# speaker: heroine
生地をお日さまに当ててふくらませるから、その名前がついた、って言われてるんだって
# speaker: heroine
# emotion: teasing
三角のほう、あげる。……ピラミッドの形のほうね
# speaker: narrator
彼女は三角のパンをこちらの皿に置いて、自分は丸いほうを半分にちぎった。
# speaker: heroine
# emotion: happy
……ほんのり、すっぱいね。お日さまの味かどうかは、分からないけど
# speaker: heroine
# emotion: smile
# term: eg_term_ferry
日が沈むほうに、お墓があるんだね。あの山の奥に、王家の谷があるんでしょう。渡し船で西へ渡って
-> END

// エピローグ。ルクソールのフィナーレの場面（eg_luxor_temple.ink の eg_luxor_finale_battle）の頭の # then: がこの場面を開き、終えると都市クリア（# on_done: clear）。
// フィナーレの後の、舟の底の字の場面（eg_luxor_finale_keel）の続き。夜の宿の屋上。
// - 舟の底の字の写しを手帳に挟む。字は「フルン」（窯）。何を焼く窯かは、まだ分からない。彼女は、分からないのを楽しんでいる。
// - ハーゼムが「金は窯にある！」と騒ぐ。ラシードは神殿から宿まで歩いて足をくじいた（北行きの駅で、はじめて寝台を買う前振り）。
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
{heroine_name}は手帳を開いた。二艘の舟の底を鉛筆でこすって写した紙が、二枚重ねて挟んである。
# speaker: heroine
# emotion: serious
# local_word: eg_luxor_word_furn
「フルン」。……窯、っていう意味
# speaker: heroine
# emotion: teasing
何を焼く窯なんだろう。お皿？　れんが？　……それとも、パン？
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
    この舟の片割れは、今夜も船長さんの船の屋根の上だね
}
# speaker: eg_hazem
# se: footsteps_run
窯だよ！
# speaker: narrator
階段を駆け上がってきたハーゼムが、屋上じゅうに聞こえる声で言った。
# speaker: eg_hazem
金は窯にあるんだ。ばあちゃんは、どこかの窯に金を隠したんだよ。……で、どこの窯？
# speaker: heroine
# reaction: heroine,exasperated,sweat
それを、今、楽しく考えてたところなんです
# speaker: eg_hazem
ラシードさんにも聞こうと思ったのに、あの人、神殿から宿まで歩くって言い張って、足をくじいちゃった。今、下の中庭で、足をたらいの水につけてるよ
# speaker: eg_rashid
# leave: eg_rashid
くじいたのではない！
# speaker: narrator
中庭のほうから、よく通る声が上がってきた。
# speaker: eg_rashid
# leave: eg_rashid
# term: eg_term_haggling
わたしがタクシー代を値切って歩いたことに、足が抗議しておるだけだ。……一晩たてば、話はつく
# speaker: heroine
# reaction: heroine,teasing_big,music
自分の足と、交渉中なんだ
# speaker: eg_rashid
# leave: eg_rashid
それから、ハーゼム。窯の話は、宿じゅうに聞こえておるぞ。金の話を大声でする者のところに、金は寄ってこない
# speaker: eg_hazem
……ぼく、もう寝る。窯の夢を見るよ。小さい声で
# speaker: narrator
# leave: eg_hazem
ハーゼムが階段を下りていくと、屋上には、川の風の音だけが残った。
{
- romance_stage >= 3:
    # speaker: heroine
    # emotion: shy
    ねえ。カイロに戻ったら、舟で川に出たいな。今度は、わたしから誘うから
- romance_stage == 2:
    # speaker: heroine
    片割れって、いいね。離れてても、片割れのままでいられるの
    # speaker: heroine
    # emotion: shy
    ……舟の話だよ？
- else:
    # speaker: heroine
    カイロに戻ったら、窯のこと、一緒に考えてね。なぞなぞは、二人のほうが楽しいから
}
# speaker: narrator
手帳を閉じると、中の二枚の紙が、かさりと小さく鳴った。
-> END
