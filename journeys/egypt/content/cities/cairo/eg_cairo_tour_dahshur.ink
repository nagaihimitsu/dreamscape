INCLUDE modules.ink
-> DONE

// メンフィスとダハシュールの日帰りツアー（cairo.data.json の tours の eg_cairo_tour_dahshur）の行程の場面。6場面。
// 札の書き方は authoring/CONTENT_GUIDE.md の「ツアー」。手本はインド編の gt_agra_tour_fatehpur_sikri.ink。
// 見学の行程は dahshur の一つだけ（地図の出来事 eg_cairo_main_dahshur_battle。案内とクイズは eg_cairo_dahshur.ink）。
// メンフィスは見学の行程にせず、行きの区間（out）の後の場面で歩く（2026-11-29、メインの会話の決定）。
// 2026-12-14 に一から書き直した（前の「カード三十七枚と、十二番の言い間違い」の筋はやめた）。
// 筋：
// - 運転手のターレク（30）は、ダッシュボードの数取器で、客のあくびを数える。あくび一回で、話を一つ。あくびゼロの日は、まだない。
//   数取器は父のもの。父は1996年まで、軍の土地だったダハシュールの検問の番をしていた（全部は帰りの車で話す）。
// - 行き（out_leg）：彼女がわざとあくびをして、主人公にもうつる（二回）。話は、ウェストカー・パピルスの枠
//   （クフ王を楽しませるために、息子たちが不思議な話を語る）。三つ目の話は、お父さんの家（ダハシュール）で。
//   南へ行くのに、川を「上る」（上エジプト）。終えると eg_cairo_tarek_upper_egypt を立てる。
// - メンフィス：横たわるラムセス2世の像（肩と胸に名前の輪）と、名前の書いていないアラバスターのスフィンクス。
//   プタハは、心で考え、舌で言って世界を作った（シャバカ石。「虫に食われた古い巻物を写した」と自分で書く）。
//   メン・ネフェルの「ネフェル（よい）」の字は、心臓と気管の形（メトロポリタン美術館のお守りの写真）。
// - ダハシュールへ（to_leg）：1996年まで軍の土地。数取器は父の物。ターレクは、ここが開いた年に生まれた。
// - 帰り（back_car）：ターレクの話を、と彼女が頼む。父は検問で退屈して、自分のあくびを数えていた。
//   彼女は本当のあくびをして、主人公の肩で眠る。ターレクは押さない。最後の選択（関係の値が1つずつ違う）。
// - 宿（back_hotel）：数取器は「2」。彼女の判定で、今日はゼロ。四つ目の話（パンを五百個食べる百十歳の魔術師）は、次の客に。
// 販売で中を分ける所は cond("tour eg_cairo_tour_dahshur by web")（車と運転手だけ。ターレクの話は「運転手のひとり言」）。
// 事実の元：ウェストカー・パピルス（ペトリ『Egyptian Tales』1895年の英訳、Project Gutenberg。Nederhof の英訳。Wikipedia）、
//   Wikipedia「Memphis, Egypt」「Sphinx of Memphis」「Shabaka Stone」「Nefer」、Wikivoyage「Dahshur」、
//   ブラフトン大学の写真の頁（巨像の名前の輪）、メトロポリタン美術館（ネフェルのお守り 26.7.1095）。
// 架空【仮定】：ターレクとその父、数取器、父のあくびの数、ターレクの車、支配人の見送り。
// 文の中に時刻と金額は書かない。土地の事実を言う場面は scenes/catalog.json に出典を書く（out_leg・memphis・to_leg・back_car・back_hotel）。ほかは # sources: none。
// 展示：シャバカ石（大英博物館。メンフィスの場面で、ターレクが「そう書いてある石」と言う所から）。ネフェルのお守りの展示の定めは eg_cairo_dahshur.ink にある。

::: exhibit eg_exhibit_cairo_memphis_shabaka_stone
name: シャバカ石
place: ロンドンの大英博物館（もとはメンフィスの、プタハの大神殿）
description: 紀元前8世紀の終わりごろ、シャバカ王が、メンフィスのプタハの大神殿に立てた石の板です。幅は約137センチ。表面には、上下エジプトが一つになった話と、プタハがすべての物を作った話が刻まれています。
description: はじめの所で、王は、神殿で虫に食われた古い巻物を見つけて、残っていた所を写した、と述べています。ただ、今の学者の多くは、この文はシャバカの時代に書かれたものだと考えています。
description: まん中の四角い穴と、そこから広がる溝は、のちにこの石が石臼として使われたときの跡です。そのとき、字の多くがすり減ってしまいました。1805年に、スペンサー伯爵が大英博物館に寄贈しました。
photo_note: Gary Todd さんが2017年に大英博物館で撮った写真です（Flickr、CC0）
image: eg_img_cairo_memphis_shabaka_stone
:::

// 【ツアー】out の前（-2）：宿の前の白い車と、数取器
=== eg_cairo_tour_dahshur_morning ===
# scene
# at: tour eg_cairo_tour_dahshur out
# priority: -2
# person: eg_tarek
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
宿の前に、古い白い車が止まっていた。運転席では、男の人がダッシュボードを布で拭いている。
# speaker: narrator
こちらに気づくと、彼は急いで降りてきて、胸に手を当てた。
# speaker: eg_tarek
# introduce: eg_tarek
おはようございます。運転手のターレクです。今日は南のほうへ、ご一緒します
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ご予約は、車と運転手だけですね。案内はついていません。……ですから、わたしは運転だけをします
- else:
    # speaker: narrator
    宿の入口で、支配人が小さく手を振っていた。ターレクは深く頭を下げて、それに応えた。
    # speaker: eg_tarek
    支配人から、案内もしてほしいと頼まれています。行く先々で、お話をします
}
# speaker: narrator
後ろの席に乗りこむと、ダッシュボードの真ん中に、銀色の小さな器械が置いてあった。
# speaker: narrator
数字が四けた並んでいて、「0000」になっている。
# speaker: heroine
# reaction: heroine,surprised,question
それ……交通量を調べる人が、手に持ってカチカチ数えてるのと同じものですか？
# speaker: eg_tarek
数取器です。……これで、あくびを数えます
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
あくび？
# speaker: eg_tarek
お客さまのあくびです。一回出たら、カチ。……そのたびに、お話を一つします
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: heroine
    # emotion: teasing
    でも、ターレクさんは運転だけなんですよね
    # speaker: eg_tarek
    はい。ですから、そのお話は案内ではありません。運転手のひとり言です
    # speaker: heroine
    # reaction: heroine,happy,music
    ふふ、ひとり言なんだ
}
# speaker: heroine
# emotion: teasing
今までで、いちばんいい記録は何回ですか？
# speaker: eg_tarek
三回です。……あくびがゼロの日は、まだありません
# speaker: narrator
ターレクは、まじめな顔で数取器の向きを直した。数字が、こちらから見えるようになった。
# speaker: heroine
# emotion: smile
あくびを一回したら、お話が一つ出てくる……。自動販売機みたい
# speaker: eg_tarek
……自動販売機ですか。初めて言われました
-> END

// 【ツアー】out の語り（-1）：宿からメンフィスへ。わざとのあくびと、退屈した王さまの話の枠。南は「上」
// 終えると eg_cairo_tarek_upper_egypt を立てる。行きの車でターレクが「南が上」を教えたことを、北行きの推理クイズBの彼女の一言が読む。
=== eg_cairo_tour_dahshur_out_leg ===
# scene
# priority: -1
# at: tour eg_cairo_tour_dahshur out
# on_done: set eg_cairo_tarek_upper_egypt
# person: eg_tarek
# background: default_scene
# ambience: eg_amb_taxi_traffic
# speaker: narrator
# term: eg_term_donkey
車はナイル川を渡って、南へ向かった。窓の外を、ロバの荷車と新しいビルが、代わる代わる流れていく。
# speaker: narrator
三つ目の信号で、{heroine_name}がこちらに目くばせをした。
# speaker: narrator
それから口に手を当てて、大きく息を吸った。
# speaker: heroine
# emotion: teasing
ふわぁ……
# speaker: narrator
カチ。
# speaker: narrator
数取器の数字が、0001になった。ターレクは前を見たまま、ルームミラーの中でまばたきを一つした。
# speaker: narrator
そのとき、つられて、こちらまで本当にあくびが出てしまった。
# speaker: narrator
カチ。数字は0002になった。
# speaker: heroine
# reaction: heroine,surprised_big,sweat
あっ、今のは違うんです。わたしのあくびが、うつっただけで
# speaker: eg_tarek
あくびは、あくびです。……これで二回。まだ町も出ていないのに
# speaker: heroine
# reaction: heroine,shy,sweat
……ごめんなさい。本当にお話が始まるのか、試してみたくて
# speaker: eg_tarek
では、お話を一つ
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ……運転手のひとり言です
}
# speaker: narrator
ターレクの声が、少し低くなった。運転しているときと、お話をするときとでは、声が違うらしい。
# speaker: eg_tarek
# term: eg_term_khufu
むかし、クフ王という王さまがいました。ギザで、いちばん大きなピラミッドを建てた王です
# speaker: eg_tarek
ある日、王さまの息子たちが一人ずつ前に進み出て、昔の王さまの時代の、不思議な話をしました
# speaker: eg_tarek
父親の王さまを、楽しませるためです
# speaker: eg_tarek
……その話を書いた三千年以上前の巻物が、今も残っています
# speaker: eg_tarek
# term: eg_term_westcar_papyrus
# term: eg_term_papyrus
ウェストカー・パピルスといいます。今は、ベルリンの博物館にあります
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_ka
ウェストカー……。「ウェスト」は西で、「カー」は車？
# speaker: eg_tarek
その巻物をエジプトから持ち帰った、イギリスの人の名前です
# speaker: eg_tarek
……でも、今日はこの車で、ナイルの西の岸を走ります
# speaker: heroine
# reaction: heroine,happy,music
ふふ。じゃあ今日のお話は、本当に「西の車」のパピルスだね
# speaker: eg_tarek
# term: eg_term_sneferu
わたしがいちばん好きなのは、三つ目の話です。クフ王のお父さん、スネフェル王の話です
# speaker: eg_tarek
スネフェル王は、ダハシュールにピラミッドを建てました
# speaker: eg_tarek
……ですから三つ目は、お父さんの家、ダハシュールに着いてから話します。それが筋です
# speaker: heroine
# emotion: teasing
えー。続きが気になって、あくびが出なくなっちゃう
# speaker: eg_tarek
それが、ねらいです
# speaker: narrator
# term: eg_term_date_palm
車は、ナイルの西の岸に沿って南へ走った。椰子の林と、緑の畑が続いている。
# speaker: eg_tarek
ナイル川は、南から北へ流れます。ですから、ここでは南へ行くことを「上る」と言います
# speaker: eg_tarek
# term: eg_term_upper_egypt
# term: eg_term_lower_egypt
南が上エジプトで、北の海の方が下エジプト。わたしたちは今、川を上っているんです
{
- cond("done eg_luxor_special_b_train"):
    # speaker: heroine
    # emotion: smile
    それ、ルクソールの駅でも聞きました。地図だと南は下なのに、上エジプトなんですよね
    # speaker: eg_tarek
    では、二回聞いたので、もう忘れませんね
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    地図だと、南は下なのに？
    # speaker: eg_tarek
    川を基準にすると、上なんです。水が流れてくる方が、上
}
# speaker: narrator
{heroine_name}は、胸のバッグから白い帆の舟を出した。手のひらにのせて、帆を窓の方へ向ける。
# speaker: eg_tarek
北から吹く風を帆に受けて、南へ上る。帰りは帆を下ろして、川の流れに乗って北へ下る
# speaker: eg_tarek
……ナイルの舟は、昔からずっとそうしてきました
# speaker: heroine
# emotion: smile
この舟も、上りの舟なんです。帆を上げて、南へ行く方の舟
# speaker: heroine
じゃあ、今日のこの車も、上りの舟だね
# speaker: narrator
ターレクは答えなかった。でも、ルームミラーに映った口の端が、少し上がった。
-> END

// 【ツアー】out の後（+1）：メンフィスの野外博物館。寝ている王、名前のないスフィンクス、心と舌の神
=== eg_cairo_tour_dahshur_memphis ===
# scene
# at: tour eg_cairo_tour_dahshur out
# priority: +1
# person: eg_tarek
# background: eg_bg_cairo_memphis
# speaker: narrator
# term: eg_term_date_palm
椰子の林の中にある、ミト・ラヒーナという村で、車が止まった。
# speaker: narrator
# term: eg_term_memphis
昔はここに、エジプトの都メンフィスがあった。今は、庭のような小さな野外博物館がある。
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    運転手は、車で待つ決まりです。どうぞ、ごゆっくり
    # speaker: heroine
    # emotion: teasing
    一緒に来てください。ひとり言が聞きたいので
    # speaker: eg_tarek
    ……では、車の鍵を持っていきます
}
# speaker: narrator
入口の脇にある、細長い建物に入った。
# speaker: narrator
階段を上がると、手すりのついた通路が、建物の中をぐるりと回っていた。
# speaker: narrator
下を見ると、石でできた大きな王の像が、仰向けに横たわっていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わ……。王さまを、上から見下ろすんだ
# speaker: eg_tarek
# term: eg_term_ramesses_ii
ラムセス2世の像です。長さは十メートルくらい
# speaker: eg_tarek
二百年ほど前に、この近くの神殿の跡で見つかりました
# speaker: eg_tarek
足の先と台座が、折れてなくなっています。立てられないので、寝かせてあるんです
{ cond("done eg_cairo_main_gem_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    ラムセス2世……。大エジプト博物館に入ってすぐの所に立ってた王さまと、同じ人ですか？
    # speaker: eg_tarek
    はい。あの像も、ここで見つかったものです。もとは二体で、神殿の入口に並んでいました
    # speaker: heroine
    # emotion: smile
    片方はみんなに見上げられて、もう片方は上から見下ろされてるんだね
- else:
    # speaker: eg_tarek
    もとは、二体で一組でした
    # speaker: eg_tarek
    もう一体は立てられて、今は大エジプト博物館の、入ってすぐの所に立っています
    # speaker: heroine
    # emotion: smile
    片方はみんなに見上げられて、もう片方は上から見下ろされてるんだね
}
# speaker: narrator
王の顔は、目を開けているのに、眠っているように見えた。
# speaker: narrator
腕の線も、胸の厚みも、膝の丸みも、石でできているのに、やわらかそうだった。
# speaker: heroine
あ……。肩に、王さまの名前を囲む輪が彫ってある
# speaker: eg_tarek
胸にもありますよ
# speaker: heroine
# emotion: teasing
肩にも胸にも。……念入りですね
# speaker: eg_tarek
この王は、自分の名前を書くのが好きでした。……とても
# speaker: narrator
建物を出て、庭の奥へ歩いた。
# speaker: narrator
# term: eg_term_memphis
木陰の向こうに、白っぽい石のスフィンクスが、前足をそろえて座っている。
# speaker: heroine
# reaction: heroine,smile,sparkle
きれい……。さっきの王さまより、石の色が明るいね
# speaker: eg_tarek
# term: eg_term_alabaster
アラバスターという、ろうそくのような色の石でできています。長さは八メートルです
# speaker: eg_tarek
百年と少し前に、発掘に来た人が、砂の山から何かが突き出ているのを見つけました
# speaker: eg_tarek
次の年に掘ってみたら、それはスフィンクスの尻尾でした
# speaker: heroine
# reaction: heroine,happy,music
尻尾から見つかったんだ
# speaker: heroine
それで、このスフィンクスは、誰の顔なんですか？
# speaker: eg_tarek
分かりません
# speaker: heroine
# reaction: heroine,surprised,question
えっ
# speaker: eg_tarek
名前が、どこにも書いてないんです。ですから、顔を見て当てるしかありません
# speaker: eg_tarek
# term: eg_term_thutmose_iv
# term: eg_term_hatshepsut
ハトシェプスト女王だという本もあれば、アメンヘテプ2世だという本も、トトメス4世だという本もあります
# speaker: eg_tarek
# term: eg_term_amenhotep2
……みんな、顔を見て、自分の好きな王さまにしています
# speaker: narrator
{heroine_name}は、スフィンクスの顔の正面に回って、しばらく見ていた。
# speaker: heroine
# emotion: teasing
さっきの王さまは、肩にも胸にも名前を書いたのに、この子は名前を一つも書かなかったんだね
# speaker: heroine
でも、名前を書かなかった方が、いつまでも噂してもらえるんだ
# speaker: eg_tarek
……そんなことは、どの本にも書いてありません
# speaker: narrator
ターレクは、スフィンクスの向こうの、何もない草地を指さした。
# speaker: eg_tarek
# term: eg_term_ptah
このあたりに、プタハという神さまの、大きな神殿がありました
# speaker: eg_tarek
プタハは職人の神さまです。石を彫る人や、金属を打つ人、家を建てる人の神さま
# speaker: eg_tarek
# local_word: eg_cairo_word_aigyptos
その神殿の名前が、ギリシアの言葉で「アイギュプトス」と書かれました
# speaker: eg_tarek
それが、エジプトという国の名前になったと考えられています
# speaker: heroine
# reaction: heroine,surprised,exclamation
国の名前が、ここの神殿から来てるんだ……
# speaker: eg_tarek
プタハは、世界を作った神さまでもあります。その作り方が、少し変わっているんです
# speaker: eg_tarek
まず、心臓で考えました。それから、舌で言葉にしました
# speaker: eg_tarek
……すると、言ったものが、そのとおりにできたのです
# speaker: heroine
考えて、言っただけで？
# speaker: eg_tarek
# exhibit: eg_exhibit_cairo_memphis_shabaka_stone
そう書いてある石が、残っているんです
# speaker: eg_tarek
# exhibit: eg_exhibit_cairo_memphis_shabaka_stone
その石には、「虫に食われた古い巻物を見つけて、写しました」とも書いてあります
# speaker: eg_tarek
# exhibit: eg_exhibit_cairo_memphis_shabaka_stone
でも、今の学者の多くは、古く見せるために、あとの時代に書いた文だろう、と言っています
# speaker: heroine
# reaction: heroine,happy,music
# exhibit: eg_exhibit_cairo_memphis_shabaka_stone
ふふっ。虫食いの巻物ってことにして、箔をつけたんだ
# speaker: eg_tarek
# exhibit: eg_exhibit_cairo_memphis_shabaka_stone
語り手なら、みんな少しはやることです
# speaker: narrator
ターレクは携帯電話を出して、写真を一枚こちらに見せた。
# speaker: narrator
指の先ほどの大きさの、青い小さなお守りが写っている。
# speaker: eg_tarek
メンフィスという名前は、昔の「メン・ネフェル」という呼び名から来ています
# speaker: eg_tarek
意味は、「いつまでも美しい」
# speaker: eg_tarek
……その「ネフェル」、「よい」とか「美しい」という意味の字が、これです
# speaker: narrator
# exhibit: eg_exhibit_cairo_dahshur_nefer_amulet
細い棒の上の方に、横木が一本ついている。下の方は、ふくらんだ木の実のような形をしていた。
# speaker: heroine
# reaction: heroine,surprised,question
楽器？　ギターみたいな形
# speaker: eg_tarek
昔の学者も、そう思いました。でも今は、心臓と気管の形だと考えられています
# speaker: narrator
# exhibit: eg_exhibit_cairo_dahshur_nefer_amulet # exhibit_focus: 0.27 0.53 0.46 0.40
下のふくらみが心臓で、上にのびる管が、のどの気管だ。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
心臓と、のど……。さっきのプタハさんが、世界を作るのに使ったのと同じだ
# speaker: heroine
考える所と、声を出す所
# speaker: eg_tarek
……それは、わたしも気がつきませんでした
# speaker: eg_tarek
考えて、声に出す。それが「よい」という字になった。……わたしの勝手な読み方ですが
# speaker: heroine
# emotion: smile
いい読み方だと思います。語り手にぴったりの字ですね
# speaker: narrator
車に戻ると、ターレクは数取器を見た。数字は0002のまま、動いていない。
# speaker: eg_tarek
……メンフィスで一度もあくびをしなかったお客さまは、初めてです
-> END

// 【ツアー】to_dahshur の語り（-1）：メンフィスからダハシュールへ。軍の土地だった砂の台地と、数取器の持ち主
=== eg_cairo_tour_dahshur_to_leg ===
# scene
# priority: -1
# at: tour eg_cairo_tour_dahshur to_dahshur
# person: eg_tarek
# background: default_scene
# speaker: narrator
村を抜けると、道の片側から、ふっと緑が消えた。西の方に、砂の台地が低く長く続いている。
# speaker: eg_tarek
ダハシュールは長いあいだ、軍の土地でした
# speaker: eg_tarek
旅行者が入れるようになったのは、一九九六年からです
# speaker: eg_tarek
ですから、ギザやサッカラより、ずっと人が少ないんです
# speaker: narrator
{heroine_name}が、前の席の間から、ダッシュボードの数取器をのぞきこんだ。
# speaker: heroine
これ、ずいぶん古そうですね。角がすり減ってる
# speaker: eg_tarek
父のものです
# speaker: eg_tarek
父は若いころ、兵隊として、ダハシュールの入口で番をしていました
# speaker: eg_tarek
この数取器で、通る車を数えていたんです
# speaker: heroine
# reaction: heroine,surprised,question
一日に、何台くらい通ったんですか？
# speaker: eg_tarek
多い日で、七台です
# speaker: heroine
# reaction: heroine,surprised_big,sweat
七台……
# speaker: eg_tarek
わたしは、ダハシュールが開いた年に生まれました
# speaker: heroine
# emotion: smile
じゃあ、ターレクさんとダハシュールの観光は、同い年なんだ
# speaker: eg_tarek
……そういう数え方は、したことがありませんでした
# speaker: heroine
# emotion: teasing
それで、お父さんが車を数えてた数取器で、どうしてあくびを数えるようになったんですか？
# speaker: eg_tarek
その話は……
# speaker: narrator
ルームミラーに映ったターレクの目が、数取器の方を見た。数字は0002のままだ。
# speaker: eg_tarek
次に、あくびが出たときにお話しします
# speaker: heroine
# reaction: heroine,exasperated,sweat
ずるい。……あくびって、出そうとすると出ないのに
# speaker: narrator
彼女は口を開けてみて、すぐに閉じた。
# speaker: narrator
窓の向こうの台地の上に、角が折れ曲がったような三角形のピラミッドが見えてきた。
-> END

// 【ツアー】back の車の中（-1）：ダハシュールから宿へ。ターレクの話（父のあくび）と、本当のあくび
// 最後の選択は、関係の値を1つずつ別の軸に（正解は1つにしない）。
=== eg_cairo_tour_dahshur_back_car ===
# scene
# title: あくびの数
# at: tour eg_cairo_tour_dahshur back
# priority: -1
# person: eg_tarek
# background: default_scene
# speaker: narrator
帰りの車の窓に、昼の日が斜めに差しこんでいた。砂の台地が、後ろへ遠ざかっていく。
# speaker: narrator
しばらく、誰も話さなかった。ハンドルを握るターレクの指が、落ち着かなく動いている。
# speaker: heroine
ターレクさん。……もう一つ、お話をお願いしてもいいですか
# speaker: eg_tarek
でも、あくびがまだ……
# speaker: heroine
# emotion: smile
あくびの前払いです
# speaker: eg_tarek
# term: eg_term_khufu
では、四つ目の話を。今度は、クフ王の時代にいた、本物の魔術師の話で……
# speaker: heroine
ううん。王さまの時代の話じゃなくて
# speaker: heroine
# emotion: teasing
ターレクさん自身のお話が聞きたいです。代わりのお話より、ターレクさんのがいい
# speaker: narrator
ルームミラーの中で、ターレクが少し目を見開いた。それから、短く笑った。
# speaker: eg_tarek
# term: eg_term_sneferu
……スネフェル王の湖の、あの漕ぎ手と同じことを言いますね
# speaker: eg_tarek
では、父の話をします。父は十九歳で、ダハシュールの入口の番になりました
# speaker: eg_tarek
通る車は、一日に七台。残りの時間は、ずっと砂とピラミッドを見ていたそうです
# speaker: eg_tarek
あんまり退屈なので、父は自分のあくびを、この数取器で数えはじめました
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
自分のあくびを？
# speaker: eg_tarek
いちばん多い日で、百十二回です
# speaker: heroine
# reaction: heroine,happy,music
ひゃく……っ
# speaker: eg_tarek
ダハシュールが開いた年に、父は兵隊を辞めて、運転手になりました
# speaker: eg_tarek
ここへ旅行者を乗せてくる運転手です
# speaker: eg_tarek
父の決まりは、一つだけです
# speaker: eg_tarek
「お客さんに、あくびをさせるな。あくびなら、わたしが一生分した」
# speaker: heroine
# emotion: smile
それで、あくびが出たら、お話を一つするんですね
# speaker: eg_tarek
はい。わたしが一人でお客さまを乗せるようになった日に、この数取器をもらいました
# speaker: eg_tarek
数字を0000に戻して
# speaker: narrator
{heroine_name}は、くすくす笑った。笑いながら、目じりをこすった。
# speaker: heroine
いいお父さんですね……。百十二回のあくびが、ちゃんと仕事に役立ったんだ
# speaker: narrator
そう言った彼女の口が、そのままゆっくりと大きく開いていった。
# speaker: heroine
# emotion: shy
ふ……ぁ
# speaker: narrator
今度は、本当のあくびだった。ターレクの手が、数取器の方へ動いて、途中で止まった。
# speaker: heroine
# reaction: heroine,shy,sweat
……今のは、数えていいですよ。……ちゃんと、楽しかったので……
# speaker: narrator
言い終わらないうちに、彼女の頭が、こちらの肩にこつんとのった。
# speaker: narrator
すぐに、静かな寝息が聞こえてきた。
# speaker: eg_tarek
……父が、よく言っていました
# speaker: eg_tarek
退屈したお客さんは、あくびをして窓の外を見る。安心したお客さんは、あくびをして眠る、と
# speaker: narrator
ターレクは数取器には触れずに、ラジオの音をいちばん小さくした。
* [肩を動かさずに、じっとしている # option: stay_still]
    # rel: affection +1
    # speaker: narrator
    車が揺れるたびに、肩にのった彼女の頭が少しずれて、また元に戻った。
    # speaker: narrator
    # term: eg_term_date_palm
    窓の外を、椰子の林と畑が、ゆっくり流れていく。
    # speaker: eg_tarek
    ……いい乗せ方です。わたしの車より、乗り心地がよさそうですね
* [窓の日よけを下ろして、彼女の顔に日が当たらないようにする # option: shade]
    # rel: trust +1
    # speaker: narrator
    日よけを下ろすと、彼女の顔に当たっていた日の光が消えた。寄っていた眉が、ふっとゆるむ。
    # speaker: eg_tarek
    ……父もよく、そうしていました。お客さんが眠ると、その窓の日よけを下ろして
* [「少しだけ、ゆっくり走ってもらえますか」と小声で頼む # option: slow_down]
    # rel: spark +1
    # speaker: eg_tarek
    ……分かりました。今日は、道が少し混んでいることにします
    # speaker: narrator
    車の速度が、目に見えて落ちた。後ろから来た車に、一台追い越された。
-
# speaker: narrator
ナイルの近くまで来ると、窓の外にまた緑が戻ってきた。彼女は、まだこちらの肩にもたれて眠っていた。
-> END

// 【ツアー】back の後（+1）：宿の前。数取器の数と、彼女の判定。四つ目の話は、次の客に
=== eg_cairo_tour_dahshur_back_hotel ===
# scene
# at: tour eg_cairo_tour_dahshur back
# priority: +1
# person: eg_tarek
# background: eg_bg_cairo_hotel
# speaker: narrator
車が止まったときの小さな揺れで、{heroine_name}が目を開けた。
# speaker: heroine
# reaction: heroine,surprised,question
……あれ。ここ、もう宿……？
# speaker: narrator
彼女は、自分の頭がどこにのっていたかに気づいて、ぱっと体を起こした。
# speaker: heroine
# reaction: heroine,shy_deep,blush
ご、ごめんね。肩、重かったよね。……もしかして、ずっと？
# speaker: narrator
返事を待たずに、彼女は前の席へ身をのり出して、話をそらした。
# speaker: heroine
# emotion: shy
ターレクさん、あくびの数は？
# speaker: narrator
ターレクは、数取器をこちらに向けた。数字は0002だった。
# speaker: eg_tarek
二回です。……今までで、いちばん少ない
# speaker: heroine
# emotion: teasing
でも、一回目は、わたしがわざとしたあくびです。わざとのあくびは、あくびじゃないです
# speaker: heroine
二回目は、それがうつっただけ。うつったあくびも、あくびじゃないです
# speaker: eg_tarek
……帰りの車の中の、最後のあくびは？
# speaker: heroine
# reaction: heroine,shy,sweat
あれは……寝る前のあいさつです
# speaker: heroine
# emotion: happy
だから、今日はゼロです
# speaker: narrator
ターレクは、しばらく数取器を見ていた。
# speaker: narrator
それから、親指で横のつまみを回した。数字が、0000に戻った。
# speaker: eg_tarek
……ゼロ。父に、そう伝えてもいいですか
# speaker: heroine
# emotion: smile
はい。お客さんの判定です、って伝えてください
# speaker: narrator
二人が車を降りると、ターレクが運転席の窓から身をのり出した。
# speaker: eg_tarek
四つ目の話は、パンを五百個食べる、百十歳の魔術師の話です
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
えっ、五百個……！　その話、今——
# speaker: eg_tarek
それは、次のお客さまの分に取っておきます。……あくびが出たら、話します
# speaker: narrator
# leave: eg_tarek
白い車は、角を曲がって見えなくなった。{heroine_name}は、まだ車の消えた方を見ていた。
# speaker: heroine
# reaction: heroine,exasperated,sweat
パン五百個……。気になって、今夜は眠れないかも
# speaker: heroine
# emotion: teasing
……さっき、あんなに寝たのにね
-> END
