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
// - 夜行の寝る前の「12時間目の大蛇の口から、子どもになって出る」話で、彼女が子ども料金を聞く。船長は「大人一人と、子ども一人」と、彼女だけを子どもにする。
// - 船長は舟を売らない。舟の話は、この町の話が分かる客にだけ（フィナーレの5問の前振り）。夕方は神殿の前の岸にいる。東の岸は生きる人の岸、西の岸は墓の岸、谷へは渡し船で西へ。
// - 彼女は自分の舟を見せない（出しかけて、やめる）。ハーンの帳面を手がかり帳に持っていれば、船長がその「ルクソールの船長」だと気づく。
=== eg_luxor_arrival ===
# scene
# at: arrive luxor
# priority: +1
# person: eg_captain_mahmoud
# background: eg_bg_luxor_station
# speaker: narrator
ルクソール駅を出ると、東の空の低い所から、乾いた光がまっすぐ顔に当たった。一晩じゅう揺れていた足もとが、まだ少し揺れている。
# speaker: heroine
# emotion: smile
……出てきた。生まれたての顔
{ cond("flag eg_cairo_train_class_seat"):
    # speaker: heroine
    # emotion: teasing
    太陽の話だよ。わたしの顔は、窓ガラスのあとがついてるだけ
- else:
    # speaker: heroine
    # emotion: teasing
    太陽の話だよ。わたしの顔は、枕のあとがついてるだけ
}
# speaker: narrator
{heroine_name}は胸のバッグに手を当てた。舟と、手紙。両方あるのを確かめてから、やっと大きく息を吸った。
# speaker: heroine
ラシードさんに言う答え、一晩で三通り考えたの。「太陽です」。「太陽ですよ」。「太陽に決まってるじゃないですか」
# speaker: heroine
# emotion: teasing_big
……三つ目にする。いちばん腹を立てそうだから
# speaker: heroine
# emotion: smile
宿、川沿いなんだって。歩いて行ってみない？　川、見たいの
# background: eg_bg_luxor_hotel
# speaker: narrator
川沿いの道に出ると、ナイルは、カイロで見たのより広く、静かだった。向こう岸の、草木のない茶色の山並みが、朝日を受けて赤く光っている。
# speaker: narrator
岸には、帆を畳んだファルーカが何艘もつないであった。そのうちの一艘から、声が飛んできた。
# speaker: eg_captain_mahmoud
# unnamed
# local_word: eg_cairo_word_sabah_el_kheir
サバーフ・イル＝ヘール！　乗るかい。朝の川は、まだ誰のものでもない。早い者のものだ
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # local_word: eg_cairo_word_sabah_el_nour
    # emotion: smile
    サバーフ・インヌール！
    # speaker: eg_captain_mahmoud
    # unnamed
    おっ。返しを知ってる客だ。……返しを知ってる客は、たいてい値切る
- else:
    # speaker: heroine
    # emotion: smile
    お、おはようございます
    # speaker: eg_captain_mahmoud
    # unnamed
    # local_word: eg_cairo_word_sabah_el_nour
    返事は「サバーフ・インヌール」。光の朝を、だ。この町じゃ、朝がいちばん長い。覚えときな
}
# speaker: heroine
# emotion: teasing
……あの。子ども料金って、ありますか
# speaker: eg_captain_mahmoud
# unnamed
子ども？
# speaker: heroine
# emotion: teasing_big
ゆうべ、夜行で、大きな蛇のおなかを通ってきたんです。しっぽから入って、口から出ると、子どもになるんですよね
# speaker: narrator
船の男は、彼女の顔と、こちらの顔を、順に見た。
# speaker: eg_captain_mahmoud
# unnamed
……王家の谷の本を、夜行で読んできた客は、たまにそれを言う。夜の、十二番目の時だろう
# speaker: eg_captain_mahmoud
# unnamed
いいだろう。大人一人と、子ども一人だ
# speaker: narrator
男の指が、こちらを「大人」、彼女を「子ども」と指した。
# speaker: heroine
# reaction: heroine,exasperated,anger
……わたしだけ？　一緒に通ってきたのに
# speaker: eg_captain_mahmoud
# unnamed
蛇の中で、ちゃんと若返るのは、信じてる者だけだ
# speaker: narrator
言い返そうとした{heroine_name}の目が、ふっと、船の上で止まった。
# speaker: narrator
船尾の日よけの屋根の縁に、手のひらほどの木の舟が二艘、並べて結びつけてあった。どちらも帆を畳み、小さな櫂を下ろしている。舳先に、目が描いてある。
# speaker: heroine
# emotion: surprised
……帆を下ろした舟。二艘
# speaker: narrator
彼女の手が、胸のバッグの口にかかって、止まった。代わりに、バッグの上から、そっと押さえた。
# speaker: heroine
あの、屋根の舟……
# speaker: eg_captain_mahmoud
# cutin: name
マフムード。この船の船長だ。……あれは、北へ帰る舟だ。帆を下ろしてるだろう
# speaker: eg_captain_mahmoud
この川は、南から北へ流れてる。南へは、北から吹く風で上る。北へは、帆を畳んで、流れに乗って下る
# speaker: eg_captain_mahmoud
船頭は、朝は風で上って、夕方は流れで帰ってくる。帰ってこない日がないように、屋根に、帰る舟を飾っておく
# speaker: heroine
# emotion: teasing
どうして、二艘なんですか？
# speaker: eg_captain_mahmoud
一艘だと、すねたときに困る。二艘いれば、片方がすねても、もう片方が連れて帰ってくる
# speaker: heroine
# reaction: heroine,teasing_big,music
……舟って、すねるんですか
# speaker: eg_captain_mahmoud
女房に聞いてみな。わたしが何回すねて、何回、連れて帰られたか
# speaker: heroine
# emotion: smile
どこで、見つけたんですか
# speaker: eg_captain_mahmoud
先月、カイロのハーン・ハリーリの露店でだ。主が、十二艘で一式だから一式で買え、と、うるさくてな
# speaker: eg_captain_mahmoud
二艘でいい、と言い張ったら、最後は二艘でも売った。あれは、売る店だ
{ cond("clue eg_clue_cairo_adly_ledger"):
    # speaker: narrator
    {heroine_name}が、こちらにだけ聞こえる声で言った。
    # speaker: heroine
    # emotion: surprised
    ……帳面の、ルクソールの船長さんだ。本当に、いた
}
# speaker: heroine
# emotion: serious
その舟、譲ってもらえたりは……しませんか
# speaker: eg_captain_mahmoud
売らない
# speaker: narrator
答えは、早かった。
# speaker: eg_captain_mahmoud
帰り道を売る船頭が、どこにいる。……それにな、舟の話は、誰にでもはしない
# speaker: eg_captain_mahmoud
この町の話が分かる客にだけ、ゆっくりする。神殿の話でも、川の話でも
# speaker: heroine
# emotion: teasing
分かる客かどうかって、どうやって決めるんですか
# speaker: eg_captain_mahmoud
わたしが問題を出す。客が答える。……客を退屈させないのが、船長の仕事だ
# speaker: heroine
# reaction: heroine,happy,sparkle
……受けます。ゆうべ、なぞなぞを一つ解いたばかりなので
# speaker: eg_captain_mahmoud
夕方は、たいてい、町の真ん中の神殿の前の岸にいる。この町を少し歩いてから、来な
# speaker: eg_captain_mahmoud
こっちの岸は、生きてる人の岸。神殿と、町と、駅。向こうの岸は、王さまたちの墓の岸だ。日が沈むほうだからな。谷へ行くなら、渡し船で西へ
# speaker: narrator
宿は、通りの角だった。振り返ると、船長はもう、次の客に同じ挨拶をしていた。子ども料金の話をしているかは、聞こえなかった。
# speaker: heroine
# emotion: smile
上りと下り、二つそろえて。……片割れ、こんな所にいた
# speaker: heroine
# emotion: teasing
ハーゼムさんたち、今ごろ、まだ座席の夜行で揺られてるかな。……先に見つけちゃった。なぞなぞの答えも、片割れも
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
朝の川沿いの道。見覚えのある日よけの屋根の船が、岸につないであった。
# speaker: eg_captain_mahmoud
帰ってきたな。北へ帰った舟は、また南へ来る。縁起がいいのは、行ったり来たりするからだ
{
- cond("flag eg_letter_read_3"):
    # speaker: eg_captain_mahmoud
    竜骨の字の窯。何を焼く窯か、分かったかい
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_arrive_again_002
    分かりました。……毎朝、焼いてる窯です
    # speaker: eg_captain_mahmoud
    毎朝？　……なら、うまい窯だ
- cond("city luxor"):
    # speaker: eg_captain_mahmoud
    竜骨の字の窯。何を焼く窯か、分かったかい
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
    来な。屋根の二艘も、待ってる
}
-> END

// 【宿・起きた後】ルクソールの宿で初めて眠った翌朝（一度だけ）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 屋上の朝食。籠のパンは、上エジプトのエイシ・シャムシ（太陽のパン）。名は、生地を日に当ててふくらませることから、と言われる。
// 針で入れる切れ目の入れ方で、丸にも三角にもなり、墓の壁に描かれた供え物のパンに似ている（出典は scenes/catalog.json）。夜行の夜の舟の話（生まれ直す太陽）を受ける。
// カイロの宿でサイードのパン（eg_cairo_bread_1）を見ていれば、焼き印がないことに気づく（印は、宿に届くあのパン屋のパンだけ。すり替えの種明かしの手がかりの一つ）。
// 西の岸が墓の岸なのは、日の沈む方だから。王家の谷の後なら、谷の上の峰を探す（宿から峰が見えるかは確かめていないので、見つけたとは言わせない）。
=== eg_luxor_hotel_first_morning ===
# scene
# at: hotel luxor_hotel
# priority: +1
# background: eg_bg_luxor_hotel
# speaker: narrator
宿の屋上で、朝ごはんになった。川の向こうに、草木のない茶色の山並みが続いている。西の岸だ。
# speaker: narrator
籠に、ふっくらと厚いパンが積んであった。丸いのと、三角のと。丸いほうは、縁にぐるりと、細い切れ目が並んでいる。
# speaker: heroine
# reaction: heroine,surprised,question
……カイロのパンより、ずっと厚い。中、空っぽじゃない
# speaker: narrator
{heroine_name}は携帯を出して、しばらく画面を指でたどった。
# speaker: heroine
# reaction: heroine,surprised,exclamation
「エイシ・シャムシ」。……太陽のパン、だって。上エジプトのパン
# speaker: heroine
生地を、お日さまに当てて、ふくらませるから。……そう言われてるんだって
# speaker: heroine
# emotion: teasing_big
ゆうべ、蛇のおなかを通って生まれ直したお日さまで、ふくらんだパン。……縁起、よすぎない？
# speaker: heroine
切れ目は、針で入れるの。入れ方で、丸くなったり、三角になったり。……お墓の壁に描かれた、お供えのパンの形に似てるって
# speaker: heroine
# emotion: smile
じゃあ、これから行くお墓で、このパンに会えるかもしれないね。壁の中で
{ cond("seen eg_cairo_bread_1"):
    # speaker: narrator
    彼女は丸いパンを一枚取って、表を見て、裏を見て、また表に返した。
    # speaker: heroine
    # emotion: surprised
    ……でも、印は、ない。切れ目だけ
    # speaker: heroine
    カイロの宿のパンには、目の印があったよね。舳先の目
    # speaker: heroine
    # emotion: serious
    パンって、どれにも何か押してあるものだと思ってた。……あれは、宿に届く、あのパン屋さんのパンだけなんだ
}
# speaker: heroine
# emotion: teasing
三角のほう、あげる。……ピラミッドのほう
# speaker: narrator
彼女は三角のパンをこちらの皿に置いて、自分は丸いほうを半分にちぎった。
# speaker: heroine
# emotion: happy
……ほんのり、すっぱい。お日さまの味かは、分からないけど
# speaker: heroine
向こうの岸、朝なのに静かだね。こっちは、もう馬車の鈴が鳴ってるのに
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    谷の上の、ピラミッドみたいな峰。ここから見えるかな。……あれかな。違うかも
- else:
    # speaker: heroine
    # emotion: smile
    日が沈むほうに、お墓。あの山の奥に、王さまたちの谷があるんだよね。渡し船で、西へ
}
-> END

// エピローグ。ルクソールのフィナーレの場面（eg_luxor_temple.ink の eg_luxor_finale_battle）の頭の # then: がこの場面を開き、終えると都市クリア（# on_done: clear）。
// 題「窯、と聞こえましたが」。フィナーレの後の竜骨の場面（eg_luxor_finale_keel）の続き。夜の宿の屋上。
// - 竜骨の写しを手帳に挟む。字は「フルン」（窯）。何を焼く窯かは、まだ分からない（読み3はカイロの宿）。
// - ハーゼムが「金は窯にある！」と騒ぐ。そこへ、サラーハが礼儀正しく現れる。カイロから追ってきていた。「切符は、わたしは寝台で来ました」。
//   帳面に書く。彼女の舟には手を出さない（借りたのはハーゼム。決まりは守る）。明日の夜の北行きに、同じく寝台で乗る。
// - ラシードは神殿から宿まで歩いて帰ると言い張り、足を痛めた（北行きの寝台の前振り）。
// - 下り舟を持っていれば、二艘を並べる。終わりは関係の段階で一言変える。旅は続く（カイロのエピローグで旅が終わる）。
=== eg_luxor_epilogue ===
# scene
# on_done: clear
# person: eg_hazem
# person: eg_salah
# bgm: touching_moments_four
# background: eg_bg_luxor_hotel
# speaker: narrator
その夜の、宿の屋上。川の向こうは、黒い山の影が、ぼんやり見えるだけだった。
# speaker: narrator
# item_show: eg_luxor_keel_rubbing
{heroine_name}は手帳を開いた。重ねたまま挟んでおいた、鉛筆でこすった二枚の紙。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_epilogue_010
フルン。……窯
# speaker: heroine
# voice: eg_luxor_epilogue_011
何を焼く窯なんだろう。お皿？　れんが？　それとも……
# speaker: narrator
# photo: eg_album_l167 # photo_caption: まだ言葉にしたくない顔
言いかけて、彼女は口を閉じた。考えていることを、まだ言葉にしたくない顔だった。
{ cond("item eg_luxor_down_boat held"):
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    テーブルの上に、白い帆の舟と、帆を下ろした舟が、並んでいる。舳先の目が、同じ向きを見ていた。
    # speaker: heroine
    # emotion: smile
    # photo: eg_album_l168 # photo_caption: 同じ向きを見る舳先の目
    # voice: eg_luxor_epilogue_012
    並べると、ほんとに一組だね。……行く舟と、帰る舟
- else:
    # speaker: narrator
    # photo: eg_album_l168b # photo_caption: 川のほうを見る舳先の目
    テーブルの上に、白い帆の舟が一艘。舳先の目が、川のほうを見ていた。
}
# speaker: eg_hazem
# se: footsteps_run
窯だよ！
# speaker: narrator
# photo: eg_album_l169 # photo_caption: 窯だよ！
階段を駆け上がってきたハーゼムが、屋上じゅうに聞こえる声で言った。
# speaker: eg_hazem
金は、窯にあるんだ。ばあちゃんは、どこかの窯に金を隠した。……で、どこの窯？
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_luxor_epilogue_013
それを、今、考えてたんです
# speaker: eg_hazem
ラシードさんにも聞こうと思ったのに、あの人、神殿から宿まで歩いて帰るって言い張って、足をくじいた
# speaker: eg_hazem
今、下で、足を水につけて怒ってる
# speaker: heroine
# emotion: worried
# voice: eg_luxor_epilogue_014
……大丈夫なのかな
# speaker: eg_hazem
本人いわく、タクシー代を払うよりは大丈夫だって
# speaker: eg_salah
# unnamed
こんばんは。ハーゼム様
# speaker: narrator
ハーゼムが、動かなくなった。
# speaker: narrator
# photo: eg_album_l170 # photo_caption: ボタンを一番上まで留めた男
屋上の入口に、背広の男が立っていた。この暑さに、上着のボタンを一番上まで留めている。胸に、分厚い帳面を抱えていた。
# speaker: narrator
カイロで、ハーゼムを探して丁寧に頭を下げていった、あの帳面の男だった。
# speaker: eg_salah
# cutin: name
サラーハです。カイロからまいりました
# speaker: eg_hazem
……どうやって。あとの夜行には、いなかった
# speaker: eg_salah
切符は、わたしは寝台で来ました。眠らずに追いかける方とは、着く顔が違います
# speaker: narrator
# photo: eg_album_l171 # photo_caption: 窯、と聞こえましたが
サラーハは帳面を開き、細い鉛筆で何か書きつけた。
# speaker: eg_salah
窯、と聞こえましたが
# speaker: eg_hazem
聞こえてない！
# speaker: eg_salah
では、聞こえなかったことにいたします。帳面には、書いておきますが
# speaker: narrator
# photo: eg_album_l172 # photo_caption: 舟の上に、手をかぶせる
サラーハの目が、テーブルの上へ行った。{heroine_name}が、舟の上に手をかぶせた。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_epilogue_015
これは、わたしの舟です
# speaker: eg_salah
承知しております。お金を借りたのは、ハーゼム様です。お嬢様の舟には、手を出しません。……決まりですから
# speaker: eg_salah
借りたものは返す。それだけのことです。ハーゼム様が北へ戻る夜に、わたしも乗ります。寝台で
# speaker: narrator
# photo: eg_album_l173 # photo_caption: 足音まで、規則正しく
サラーハは小さく頭を下げて、階段を下りていった。足音まで、規則正しかった。
# speaker: eg_hazem
……ぼくは、もう寝る。窯の夢を見る
# speaker: narrator
ハーゼムもいなくなると、屋上には、川の風の音だけが残った。
# speaker: heroine
……本当に、帳面に書くだけだった
# speaker: heroine
# emotion: smile
# voice: eg_luxor_epilogue_017
怖い人のはずなのに、ちょっとだけ、感心しちゃった
{
- romance_stage >= 3:
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_epilogue_025
    ねえ。カイロに戻ったら、川に出たいな。今度は、わたしから誘うから
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_epilogue_019
    どこの川かは、着くまで内緒。……ナイルしかないけど
- romance_stage == 2:
    { cond("item eg_luxor_down_boat held"):
        # speaker: heroine
        # voice: eg_luxor_epilogue_020
        船長さんの二艘、片方はわたしの舟の隣に来ちゃったね。……片割れって、いいね。離れても、片割れのままでいられるの
    - else:
        # speaker: heroine
        # voice: eg_luxor_epilogue_021
        船長さんの二艘、離れずに並んでたでしょ。……片割れって、いいね。ずっと、片割れのままでいられるの
    }
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_epilogue_022
    ……舟の話だよ？
- else:
    # speaker: heroine
    # voice: eg_luxor_epilogue_023
    カイロに戻ったら、窯のこと、ちゃんと考える。……時間、ちょっとちょうだいね
}
# speaker: narrator
# photo: eg_album_l175 # photo_caption: 手帳の中で、二枚の紙が鳴る
手帳を閉じると、二枚の紙が、中で小さく鳴った。
-> END
