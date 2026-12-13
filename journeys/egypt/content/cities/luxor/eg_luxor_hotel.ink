INCLUDE modules.ink
-> DONE

// ルクソールの宿の場所のファイル：到着・2回目からの到着・宿の朝・エピローグ（2026-12-07、作り直し「上り舟と下り舟」の段2）。
// 出発（北行きの寝台列車）は eg_luxor_depart.ink、フィナーレは eg_luxor_temple.ink。
// 筋の決まり（SCENE_PLAN.md 2章）：ルクソールに着くのは、いつも手紙の読み2（「上りと下り／二つそろえて」）の後。
// 舟は彼女の胸のバッグにある（手紙と一緒。南行きの寝台で、そこにしまった）。

// 到着。ルクソールに着いた時点の場面（# at: arrive luxor・# priority: +1。都市の名前の絵の後に出る）。一度きりの場面なので、初めて着いたときだけ流れる（行き来の2回目からは流れない）。
// 意図（設計 6章）：朝の河岸。マフムード船長のファルーカの日よけの縁に、帆を下ろした舟が二艘（下り4・下り5）。
// 「北へ帰る舟は縁起がいい」。売る気はない。舟の話は、町の話が分かる客にだけする（フィナーレの5問の前振り）。
// 夕方は神殿の前の岸にいる、と言わせて、フィナーレの場所を渡す。東の岸は生きる人の岸、西の岸は墓の岸、谷へは渡し船で西へ、もここで渡す。
// 彼女は自分の舟を見せない（出しかけて、やめる）。ハーンの帳面を手がかり帳に持っていれば、船長がその「ルクソールの船長」だと気づく。
=== eg_luxor_arrival ===
# scene
# at: arrive luxor
# priority: +1
# person: eg_captain_mahmoud
# background: eg_bg_luxor_station
# speaker: narrator
朝のルクソール駅を出ると、乾いた光がまっすぐ顔に当たった。一晩じゅう揺れていた足もとが、まだ少し揺れている。
# speaker: heroine
# emotion: smile
# voice: eg_luxor_arrival_007
着いた。……ルクソール
# speaker: narrator
# photo: eg_album_l002 # photo_caption: 胸のバッグに手を当てて
{heroine_name}は胸のバッグに手を当てた。中に、舟と、手紙。両方あるのを確かめてから、やっと大きく息を吸った。
# speaker: heroine
# voice: eg_luxor_arrival_008
宿、川沿いなんだって。歩いて行ってみない？　川、見たいの
# background: eg_bg_luxor_hotel
# speaker: narrator
川沿いの道に出ると、ナイルは、カイロで見たのより広く、静かに見えた。岸に、帆を畳んだ小舟が何艘もつないである。
# speaker: narrator
{heroine_name}の足が、一艘の前で止まった。
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_arrival_009
……ねえ。あれ
# speaker: narrator
# photo: eg_album_l004 # photo_caption: 屋根の二艘
船尾の日よけの屋根の縁に、手のひらほどの木の舟が二艘、並べて結びつけてあった。
# speaker: narrator
どちらも帆を畳み、小さな櫂を下ろしている。舳先に、目が描いてある。
# speaker: heroine
# voice: eg_luxor_arrival_010
帆を下ろした舟。……二艘
# speaker: narrator
# photo: eg_album_l005 # photo_caption: バッグの上から、そっと
彼女はバッグの口に手をかけて、やめた。代わりに、バッグの上から、そっと押さえた。
# speaker: eg_captain_mahmoud
# unnamed
# local_word: eg_cairo_word_sabah_el_kheir
# photo: eg_album_l006 # photo_caption: 朝の川は、まだ誰のものでもない
サバーフ・イル＝ヘール！　乗るかい。朝の川は、まだ誰のものでもない
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # local_word: eg_cairo_word_sabah_el_nour
    # emotion: smile
    # voice: eg_luxor_arrival_021
    サバーフ・インヌール。……カイロで、パン屋さんに返したら、通じたんです
    # speaker: eg_captain_mahmoud
    # unnamed
    通じたなら、もう使える。朝の言葉は、朝の仕事の人に返すのがいちばんだ
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_arrival_012
    お、おはようございます
    # speaker: eg_captain_mahmoud
    # unnamed
    # local_word: eg_cairo_word_sabah_el_nour
    返事は「サバーフ・インヌール」。光の朝を、だ。覚えておきな。この町じゃ、朝がいちばん長い
}
# speaker: heroine
# voice: eg_luxor_arrival_013
あの……屋根の舟、かわいいですね
# speaker: eg_captain_mahmoud
# cutin: name
マフムード。この船の船長だ。……かわいいだけじゃない。縁起がいいんだ
# speaker: eg_captain_mahmoud
帆を下ろした舟は、北へ帰る舟だ。この川は、南から北へ流れてる。帆を畳んでも、川が北へ運んでくれる
# speaker: eg_captain_mahmoud
# photo: eg_album_l007 # photo_caption: 行きは風に頼め、帰りは川に頼め
行きは風に頼め。帰りは川に頼め。人間に頼るのは、そのあとだ
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_arrival_014
人間は、いちばん最後なんですね
# speaker: eg_captain_mahmoud
いちばん当てにならないからね。船頭は、毎日、北から帰ってこなきゃならない。だから、北へ帰る舟を二艘だ
# speaker: heroine
# voice: eg_luxor_arrival_015
どこで、見つけたんですか
# speaker: eg_captain_mahmoud
先月、カイロのハーン・ハリーリの露店で
# speaker: eg_captain_mahmoud
……主が、十二艘で一式だから一式で買え、と、うるさかった。二艘でいい、と言って、二艘だけ
{ cond("clue eg_clue_cairo_adly_ledger"):
    # speaker: narrator
    {heroine_name}が、こちらにだけ聞こえる声で言った。
    # speaker: heroine
    # emotion: surprised
    # voice: eg_luxor_arrival_016
    ……帳面の、ルクソールの船長さんだ
}
# speaker: heroine
# voice: eg_luxor_arrival_017
その舟……譲ってもらえたりは、しませんか
# speaker: eg_captain_mahmoud
売らない
# speaker: narrator
答えは、早かった。
# speaker: eg_captain_mahmoud
帰り道を売る船頭が、どこにいる。……それに、舟の話は、誰にでもはしない
# speaker: eg_captain_mahmoud
この町の話が分かる客にだけ、ゆっくりする。神殿の話でも、川の話でも。客を退屈させないのが、船長の仕事だからね
# speaker: heroine
# emotion: serious
# voice: eg_luxor_arrival_018
分かる客に、なれたら。……もう一度、来てもいいですか
# speaker: eg_captain_mahmoud
たいてい、町の真ん中の神殿の前の岸にいる。来な。分かる客かどうかは、そのときだ
# speaker: eg_captain_mahmoud
# photo: eg_album_l009 # photo_caption: 生きてる人の岸、墓の岸
こっちの岸は、生きてる人の岸。神殿と、町と、駅。向こうの岸は、王さまたちの墓の岸だ。谷へ行くなら、渡し船で西へ
# speaker: narrator
# photo: eg_album_l010 # photo_caption: 次の客に、同じ挨拶
宿は、通りの角だった。振り返ると、船長はもう、次の客に同じ挨拶をしていた。
# speaker: heroine
# emotion: smile
# voice: eg_luxor_arrival_022
上りと下り、二つそろえて。……片割れ、こんな所にいた
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_arrival_020
ハーゼムさんたち、今ごろ、あとの夜行に揺られてるころかな。……先に、見つけちゃった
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

// 【宿・起きた後】ルクソールの宿で初めて眠った翌朝（一度だけ）。
// 屋上の朝食。ルクソールのパンには、焼き印がない（物語の上の設定。実在の店の話にしない：設計 15章）。
// カイロの宿でサイードのパン（eg_cairo_bread_1）を見ていなければ、印の一言を出さない（SCENE_PLAN 7章）。
// 西の岸が墓の岸なのは、日の沈む方だから（出典は scenes/catalog.json）。王家の谷の後なら、谷の上の峰を探す
// （宿から峰が見えるかは確かめていないので、見つけたとは言わせない）。
=== eg_luxor_hotel_first_morning ===
# scene
# at: hotel luxor_hotel
# priority: +1
# background: eg_bg_luxor_hotel
# speaker: narrator
宿の屋上で、朝ごはんになった。川の向こうに、草木のない茶色の山並みが続いている。西の岸だ。
# speaker: heroine
# voice: eg_luxor_hotel_first_morning_007
日が沈むほうに、お墓。……昔の人は、毎晩、お日さまが向こうの岸へ帰っていくのを見てたんだね
# speaker: narrator
# photo: eg_album_l014 # photo_caption: 印のないパン
籠に、平たく丸いパンが積んであった。{heroine_name}は一枚取って、表を見て、裏を見て、また表に返した。
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_luxor_hotel_first_morning_008
    ……印が、ない
    # speaker: heroine
    # voice: eg_luxor_hotel_first_morning_014
    カイロの宿のパンには、目の印があったよね。舳先の目
    # speaker: heroine
    # emotion: serious
    # voice: eg_luxor_hotel_first_morning_015
    パンって、どれにも何か押してあるものだと思ってた。……あれは、宿に届く、あのパン屋さんのパンだけなんだ
    # speaker: narrator
    彼女は印のないパンを半分にちぎって、片方をこちらの皿に置いた。
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_hotel_first_morning_011
    おいしいよ。……おいしいけど、ちょっとだけ、さみしい
- else:
    # speaker: heroine
    # emotion: happy
    # voice: eg_luxor_hotel_first_morning_012
    いただきます。……ふくらんでる。中、空っぽだ
    # speaker: narrator
    彼女はパンを半分にちぎって、片方をこちらの皿に置いた。
}
# speaker: heroine
# voice: eg_luxor_hotel_first_morning_004
向こうの岸、朝なのに静かだね。こっちは、もう馬車の鈴が鳴ってるのに
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # voice: eg_luxor_hotel_first_morning_005
    谷の上の、ピラミッドみたいな峰。ここから見えるかな。……あれかな。違うかも
- else:
    # speaker: heroine
    # voice: eg_luxor_hotel_first_morning_013
    あの山の奥に、王さまたちの谷があるんだよね。渡し船で、西へ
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
# voice: eg_luxor_epilogue_024
ムーサさんの言ってたとおり。……叔父さんも、帳面に書くだけだった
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
