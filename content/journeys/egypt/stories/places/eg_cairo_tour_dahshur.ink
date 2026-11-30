INCLUDE modules.ink
-> DONE

// メンフィスとダハシュールの日帰りツアー（tours/eg_cairo_tour_dahshur.json）の行程の場面。7場面。
// 札の書き方は authoring/CONTENT_GUIDE.md の「ツアー」。手本はインド編の gt_agra_tour_fatehpur_sikri.ink。
// 見学の行程は dahshur の一つだけ（エピソード eg_cairo_main_dahshur。案内とクイズは eg_cairo_dahshur.ink）。
// メンフィスは見学の行程にせず、行きの区間（out）の後と、次の区間（to_dahshur）の語りで語る（2026-11-29、メインの会話の決定）。
// 運転手兼ガイドのターレク（31）。カードを持たない古株の社長の会社で、初めて一人で客を案内する。番号を振った説明のカードを三十七枚持ち、カードを読む声と素の声がはっきり違う。
//
// ───── 相乗りの客イルマ（2026-11-30、REWRITE_20261130 8章「突飛な人物」のマッドサイエンティスト）
// イルマ（71、女。架空。国は言わない）。乳製品の工場の検査室で二十六年、牛乳が傷む速さを量ってきた。工場が閉まった後、
// 自宅の車庫に「ピラミッド形態エネルギー研究所」を作り、所長は自分一人。ギザの大ピラミッドの角度（51度50分40秒）に曲げた
// 銅の枠を持ち歩き、「この形の下では、物が傷みにくい」と信じている（ピラミッド・パワー。疑似科学：Wikipedia「Pyramid power」）。
// 欲しいもの：本物のピラミッドの前で、自分の実験をすること。先駆者と仰ぐボヴィ（1930年代、段ボールのピラミッドで食べ物の保存を
// 言いだした人）は、エジプトに行ったとは一度も書いていない。だから自分が来た。屈折ピラミッドは「一つのピラミッドに角度が二つある、
// 古代人が作ってくれた対照実験」。
// 弱さ：測り方は本物の検査員（対照の検体・温度・記録）なのに、仮説には甘い。結果がどちらに出ても「力」の証にしてしまう。
// 声：単位と数字をつけて話す。バナナを「検体一号・二号」と呼ぶ。素の声ではなく、ターレクのカードを読む声を好む（ほかの誰とも逆）。
// オマージュの目くばせ：砂漠の風に白衣、雲のない空を見上げて「雷の一本でもあれば、話は早いのに」。名前・台詞・筋は写さない。
// 流れの中のイルマ：
//   morning   車の後ろの席に、白衣と銅の枠とバナナの箱。社長の頼みの相乗り。
//   out_leg   カードを読む声でもう一度、と頼む。ボヴィとギザの角度。枠は日の当たるダッシュボードへ、対照の一本は座席の下の箱へ。
//   memphis   寝ている王は「零度」。数字のないカード（十二番）は読まないので、言い間違いに気づかない（ターレクの筋はそのまま）。
//   (dahshur) 案内で枠を折れ目の下に立て、クイズの合間に「力が強すぎたから弱めた」と言い張る（eg_cairo_dahshur.ink）。
//   to_car    検体を開ける。予想が外れる（枠の下の一本のほうが茶色い）。彼女が日なたのことと「どっちが出たら違うことになるのか」を言い、
//             イルマに冷たくされる（ヒロインが代償を払う場面の一つ）。その後、ターレクの言い間違いを伝えるかの選択（元のまま）。
//   back_leg  ターレクが自分の口で言い直す（元のまま）。それを聞いたイルマが、目隠しの試し方を彼女に頼む（イルマの本気の場面）。
//             反転の型は 11「役割の交換」：彼女が実験をする側になり、どちらが枠の下かを知っているのは彼女だけになる。
//             ターレクが三十八枚目の白いカードを出し、彼女がそこに印を書いて封をする。
//   back_car  How was my tour?（元のまま）。イルマは彼女の顔を読もうとし、彼女はわざと違う方のバナナを見る。結果は分からないまま。
// ピラミッド・パワーを正しいことのように言わせたまま終わらせないが、論破もしない：イルマは信じたまま、試し方だけを正直にする。
// 地の文と台詞で「ピラミッド・パワーは疑似科学だ」と言い切らない。彼女の問いと、外れた結果と、イルマが自分で選んだ試し方で見せる。
// 販売で中を分ける所は cond("tour eg_cairo_tour_dahshur by <販売>")：
//   宿の受付（hotel_desk）：ターレクが行く先々で案内する。
//   予約サイト（web）：車と運転手だけ。案内は英語のカード。それでもターレクは、少しずつ話してしまう。イルマはどちらでも相乗りする。
// 流れ：
//   out の前（-1）eg_cairo_tour_dahshur_morning（宿の前。ターレクとカードの束。後ろの席のイルマ）
//   → out の語り eg_cairo_tour_dahshur_out_leg（南へ。カードの声と素の声。上エジプトと下エジプト。イルマの研究所）
//   → out の後（+1）eg_cairo_tour_dahshur_memphis（メンフィスの野外博物館。横たわる巨像・アラバスターのスフィンクス・カード十二番の言い間違い）
//   → to_dahshur の語り eg_cairo_tour_dahshur_to_leg（石切り場になった都。軍の土地だったダハシュール。ターレクがカードを見返す）
//   → dahshur（見学の行程：案内 → クイズ → 観察。eg_cairo_dahshur.ink）
//   → dahshur の後（+1）eg_cairo_tour_dahshur_to_car（車へ戻る道。赤いピラミッド。検体を開ける。言い間違いを、本人にだけ伝えるか）
//   → back の語り eg_cairo_tour_dahshur_back_leg（ターレクが自分の口で言い直す。どの道でも直す。イルマの頼み）
//   → back の車の中 eg_cairo_tour_dahshur_back_car（How was my tour?。評価の星も、バナナの結果も、分からないまま）
// 伝えたかは、フラグ eg_cairo_tarek_told_player（主人公が伝えた）・eg_cairo_tarek_told_her（彼女が伝えた）で読む。
// 文の中に時刻と金額は書かない。土地の事実を言う場面は scenes/catalog.json に出典を書く（out_leg・memphis・to_leg・to_car・back_leg）。ほかは # sources: none。

// 【ツアー】out の前（-1）：宿の前で待つターレクと、後ろの席のイルマ
=== eg_cairo_tour_dahshur_morning ===
# scene: talk
# at: tour eg_cairo_tour_dahshur out
# priority: -1
# person: eg_tarek
# person: eg_irma
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
宿の前に、白い車が一台止まっていた。その横に、背の高い男がまっすぐ立っている。
# speaker: narrator
手には、輪ゴムでまとめた分厚いカードの束。
# speaker: eg_tarek
# cutin: name
おはようございます。本日、運転と案内を務めます、ターレクです。どうぞよろしくお願いいたします
# speaker: narrator
読み上げるような声だった。言い終えると、彼は小さく息を吐いた。
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ご予約は、車と運転手だけ、でしたね。説明は、こちらのカードをどうぞ。英語ですが
    # speaker: narrator
    渡されたカードには、隅に番号が振ってあった。一から三十七まで。
    # speaker: heroine
    # reaction: heroine,surprised
    三十七枚……。これ、全部、手で書いたんですか？
    # speaker: eg_tarek
    昨日の夜、書き直しました。……ご予約は車だけなので、わたしの口の分は、料金に入っていません。どうぞ、読んでください
    # speaker: narrator
    そう言う彼の手には、同じ番号の束が、もう一つ残っていた。
- else:
    # speaker: narrator
    宿の入口で、受付のナビールが手を振っていた。ターレクは、深く頭を下げて応える。
    # speaker: eg_tarek
    会社の車です。……正直に申し上げます。一人でお客さまを案内するのは、今日が初めてです
    # speaker: heroine
    # reaction: heroine,smile
    わたしたちも、ダハシュールは初めてです。おあいこですね
    # speaker: eg_tarek
    ……おあいこ。カードに書いておきます
}
# speaker: narrator
後ろの席の窓が、内側から二度たたかれた。
# speaker: narrator
窓の向こうに、白衣の女の人が座っていた。白い髪を後ろでひとつにまとめ、膝の上に靴の箱を抱えている。
# speaker: eg_tarek
……それと、もう一つ、申し上げることがあります。相乗りのお客さまが、お一人
# speaker: eg_tarek
ほかの会社を、三つ、断られた方です。荷物のせいで。社長が、うちなら乗せる、と
# speaker: narrator
窓が下がった。白衣の人は、名刺を一枚、指で挟んで差し出した。
# speaker: eg_irma
# cutin: name
イルマ。ピラミッド形態エネルギー研究所の、所長です。所員はいません。研究所は、うちの車庫です
# speaker: heroine
# reaction: heroine,surprised,question
ピラミッド……形態？
# speaker: eg_irma
形の研究。説明すると長いので、車の中で。……あなた、その箱を持ってくださる？　水平に。中は検体なの
# speaker: narrator
渡された靴の箱は、思ったより軽かった。ふたの隙間から、甘い匂いがした。
# speaker: heroine
# reaction: heroine,surprised,sweat
……バナナの匂いがします
# speaker: eg_irma
検体二号。対照群です。揺らさないで
# speaker: narrator
後ろの荷台では、折りたたんだ銅の棒の束が、朝の光を返していた。ターレクがルームミラーの角度を三度直し、四度目に、少しだけイルマの方へ向けた。
-> END

// 【ツアー】out の語り（宿からメンフィスへ）
// イルマだけが、カードを読む声を好む（彼女が「今のは、話す声でした」と喜ぶ拍の、逆向き）。
// ボヴィの話は Wikipedia「Pyramid power」、ギザの角度は Wikipedia「Great Pyramid of Giza」（scenes/catalog.json）。
=== eg_cairo_tour_dahshur_out_leg ===
# scene: tour_leg
# at: tour eg_cairo_tour_dahshur out
# background: default_scene
# ambience: eg_amb_taxi_traffic
# speaker: narrator
車は川を渡り、南へ向かった。
# speaker: narrator
赤信号のたびに、ターレクは膝の上のカードを一枚めくった。
# speaker: eg_tarek
カード三番。メンフィスは、カイロの南、およそ二十キロ。ナイルの西の岸にありました
# speaker: narrator
読むときの声は、少し高くて、平らだった。信号が青になると、ふつうの声に戻る。
# speaker: eg_tarek
……と、書きました。昨日の夜
# speaker: heroine
# reaction: heroine,smile
読む声と、話す声、ぜんぜん違いますね
# speaker: eg_irma
今の「およそ」は、どのくらいの「およそ」？
# speaker: eg_tarek
……カードには、二十、とだけ
# speaker: eg_irma
では、カードの声で、もう一度。そちらの声のほうが、誤差が小さく聞こえる
# speaker: narrator
ターレクがルームミラーの中で目を丸くした。カードの声を頼まれたのは、初めてらしかった。
# speaker: eg_tarek
カード三番。メンフィスは、カイロの南、およそ二十キロ
# speaker: eg_irma
ありがとう。記録しました
# speaker: heroine
# emotion: teasing
……わたし、さっき、話す声のほうがいいって言っちゃった
# speaker: eg_irma
好みの問題ね。わたしは、数字の言える声が好き
# speaker: narrator
次の赤信号で、また一枚。
# speaker: eg_tarek
カード四番。メンフィスは、上エジプトと下エジプトの、境目の町でした
# speaker: heroine
# reaction: heroine,surprised,question
上と下？　地図だと、どっちが上なんですか
# speaker: eg_tarek
南が上です。川上だから。ナイルは、南から北へ流れます
# speaker: eg_tarek
……今のは、カードに書いていません
# speaker: eg_irma
数字がないもの。書かなくて正解
# speaker: narrator
信号が青になると、イルマは後ろの荷台から銅の棒を一本引き抜いた。棒の両端に、小さな蝶番がついている。
# speaker: eg_irma
組み立てると、四角すいになるの。ギザの大ピラミッドと同じ傾き。五十一度、五十分、四十秒
# speaker: heroine
秒まで……
# speaker: eg_irma
この形の下では、物が傷みにくい。わたしは、それを確かめに来たの
# speaker: eg_irma
九十年くらい前に、フランスの金物屋さんが、段ボールでピラミッドを作って、食べ物を入れてみた人がいてね。ボヴィさん。わたしの先輩
# speaker: eg_irma
でも、あの人は、エジプトに来たとは、一度も書いていないの。段ボールと、自分の家の台所だけ
# speaker: eg_irma
だから、わたしが来た。本物の前で量るために
# speaker: heroine
# emotion: neutral
……それで、バナナなんですか
# speaker: eg_irma
バナナは正直なの。傷めば、皮に出る。牛乳みたいに、においを嗅がなくていい
# speaker: eg_irma
わたし、乳製品の工場の検査室に、二十六年いたの。牛乳が傷む速さを、毎日、量ってた
# speaker: narrator
イルマは組み立てた小さな四角すいを、運転席と助手席の間のダッシュボードに置いた。その下に、もう一本のバナナを寝かせる。
# speaker: eg_irma
検体一号は、枠の下。検体二号は、箱の中。同じ日に、同じ市場の同じ房から取ったの。ギザに着いた朝から、三日目
# speaker: narrator
フロントガラスから差し込む朝日が、銅の枠を照らしていた。{heroine_name}は膝の上の箱を、言われたとおり水平に抱え直した。
# speaker: heroine
# emotion: teasing
わたし、今日、助手なんですね
# speaker: eg_irma
今日の、唯一の所員よ
# speaker: narrator
窓の外で、建物の背が少しずつ低くなっていった。車の中は、ずっと、少しだけバナナの匂いがした。
-> END

// 【ツアー】out の後（+1）：メンフィスの野外博物館
// イルマは数字のあるカードだけを聞く。十二番には数字がないので、言い間違いに気づかない（ターレクの筋はそのまま残す）。
=== eg_cairo_tour_dahshur_memphis ===
# scene: talk
# at: tour eg_cairo_tour_dahshur out
# priority: +1
# person: eg_tarek
# person: eg_irma
# background: eg_bg_cairo_memphis
# speaker: narrator
ミト・ラヒーナの村のはずれで、車が止まった。昔の都の跡に残っているのは、庭のような小さな博物館だった。
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    カード七番から十二番が、メンフィスです。……どうぞ
    # speaker: narrator
    そう言って、ターレクは一歩下がった。下がったのに、目が中の方から離れない。
    # speaker: heroine
    # emotion: teasing
    ターレクさん。……話したいこと、ありそうな顔ですけど
    # speaker: eg_tarek
    料金に入っていない分を、……少しだけなら
}
# speaker: narrator
屋根の下に、石の王が一人、仰向けに横たわっていた。足の先から頭まで、歩いて何歩もかかる。
# speaker: eg_tarek
# term: eg_term_ramesses_ii
ラムセス2世です。もとは二体で一組の像でした。こちらは、見つかった所の近くで、ずっと横になっている
# speaker: narrator
イルマが、手すりから身を乗り出して、親指を王の体の線に合わせた。片目をつぶっている。
# speaker: eg_irma
傾き、零度
# speaker: heroine
# reaction: heroine,surprised,sweat
……寝てるので
# speaker: eg_irma
零度の形には、力はないわね。ゆっくり休んでいただきましょう
{ cond("episode eg_cairo_main_gem"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    二体で一組……？　じゃあ、もう一体って
    # speaker: eg_tarek
    大エジプト博物館の、大広間に立っています
    # speaker: heroine
    # emotion: happy
    会ってきました。入ってすぐの所で、ずっと見上げてた。……あの王の、相棒なんだ
- else:
    # speaker: eg_tarek
    もう一体は、いま、大エジプト博物館の大広間に立っています。片方は立って、片方は寝ている
    # speaker: heroine
    じゃあ、博物館に行ったら、相棒に会えるんだ
}
# speaker: eg_tarek
見つかったのは、二百年ほど前です。この寝ている方は、イギリスの博物館に贈ろう、という話もあったそうです
# speaker: eg_tarek
でも、断られた。重すぎて、船で運べないから
# speaker: heroine
# emotion: teasing
大きすぎて、もらい手がいなかった王さま……
# speaker: eg_tarek
おかげで、ここにいられます。……これは、カードにありません。社長に聞いた話です
# speaker: eg_irma
重さは？
# speaker: eg_tarek
……社長は、「船が泣くほど」と
# speaker: eg_irma
単位として、使えないわね
# speaker: narrator
庭の奥に、白っぽい石のスフィンクスがいた。顔はおだやかで、前足をそろえている。
# speaker: eg_tarek
# term: eg_term_alabaster
カード十一番。アラバスターのスフィンクスです
# speaker: eg_tarek
# term: eg_term_thutmose_iv
アメンヘテプ2世か、トトメス4世の時代に彫られたものだろう、と言われています
{ cond("episode eg_cairo_main_great_sphinx"):
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    トトメス4世って……夢の碑文の王子？
    # speaker: eg_tarek
    # term: eg_term_dream_stele
    はい。ギザの大きなスフィンクスの足もとに、夢の石を建てた王です
- else:
    # speaker: heroine
    トトメス4世？
    # speaker: eg_tarek
    # term: eg_term_dream_stele
    ギザの大きなスフィンクスの足もとに、夢の石を建てた王です。夢を見て、王になったと書かせた
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    あ、宿でもらった絵はがきの……
}
# speaker: heroine
夢を見た王子が、王になってから、ここで彫らせたのかもしれないんだ
# speaker: eg_tarek
かもしれない、です。カードにも、「と言われています」と書きました
# speaker: narrator
イルマはもう、スフィンクスの前足の前にしゃがみこんでいた。巻き尺を伸ばしかけて、近くの番の人に首を振られ、指の幅で測りはじめる。
# speaker: narrator
ターレクは次のカードをめくり、少し背筋を伸ばした。読む声になる。
# speaker: eg_tarek
# term: eg_term_ptah
カード十二番。メンフィスという名前は、この町の大神殿、プタハの神殿の名前から生まれました
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: narrator
    手元のカードの十二番を見ると、最初の一語は Memphis ではなく、Egypt だった。
- else:
    # speaker: narrator
    カードの文字が、こちらからも見えた。最初の一語は Memphis ではなく、Egypt だった。
}
# speaker: narrator
{heroine_name}も見ていた。目が合うと、彼女は小さく首を振った。今は、言わないで、と。
# speaker: narrator
スフィンクスの前で、イルマが顔を上げた。
# speaker: eg_irma
今の十二番、数字はあった？
# speaker: eg_tarek
……いいえ
# speaker: eg_irma
では、聞かなかったことにします。前足は、指で七本と半分
# speaker: eg_tarek
……では、次へ。日が高くなる前に、ダハシュールへ参りましょう
-> END

// 【ツアー】to_dahshur の語り（メンフィスからダハシュールへ）
=== eg_cairo_tour_dahshur_to_leg ===
# scene: tour_leg
# at: tour eg_cairo_tour_dahshur to_dahshur
# background: default_scene
# speaker: narrator
車がミト・ラヒーナの村を離れていく。振り返っても、昔の都らしいものは、何も見えなかった。
# speaker: heroine
# emotion: neutral
都だったのに、残ってるもの、少なかったですね。神殿とか、王さまの宮殿とか
# speaker: eg_tarek
石が、引っ越したんです。都が寂れると、神殿も墓も、石切り場になった
# speaker: eg_tarek
その石で、近くにフスタートの町が建った。のちには、カイロの町も
# speaker: heroine
# reaction: heroine,surprised,exclamation
じゃあ、カイロの街を歩いてたら、メンフィスを踏んでたかもしれないんだ
# speaker: eg_tarek
かもしれない、です
# speaker: narrator
やがて、道の片側から緑が消えた。西に、砂の台地が続いている。
# speaker: eg_tarek
カード二十番。ダハシュールは、長いあいだ軍の土地で、旅行者は入れませんでした。開いたのは、一九九六年です
# speaker: eg_irma
一九九六。いい数字。もう一度
# speaker: eg_tarek
……一九九六年です
# speaker: eg_tarek
ですから、ギザより、ずっと静かです
# speaker: narrator
後ろの席で、イルマがダッシュボードの方へ手を伸ばし、銅の枠の下のバナナを、そっと指でつついた。
# speaker: eg_irma
まだ、黄色い。……いい子
# speaker: narrator
それきり、ターレクは黙った。信号のない道なのに、彼は何度か、膝の上の束をめくり返していた。
# speaker: narrator
同じ所で、指が止まる。十二番のあたりだった。
# speaker: narrator
{heroine_name}が、こちらにだけ聞こえる声で言った。
# speaker: heroine
# emotion: worried
……気づいたのかな、ターレクさん
-> END

// 【ツアー】dahshur の後（+1）：見学を終えて車へ戻る道。
// 前半：検体を開ける。予想が外れる（枠の下の一号のほうが茶色い。日なたのダッシュボードに一日置いたため）。
//   イルマは「力が強すぎて、熟れを早めた」と言い張る。彼女が二つ言う：日なたのこと、そして「どっちが出たら、違うことになるのか」。
//   二つ目でイルマが冷たくなり、黙って車に入る（彼女が言ったことで嫌われる、代償）。謝る拍は置かない。彼女は言ったことを引っこめない。
// 後半：ターレクの言い間違いを、本人にだけ伝えるか（元の選択肢のまま）。
=== eg_cairo_tour_dahshur_to_car ===
# scene: talk
# at: tour eg_cairo_tour_dahshur dahshur
# priority: +1
# person: eg_tarek
# person: eg_irma
# background: eg_bg_cairo_dahshur
# speaker: narrator
車へ戻る道で、{heroine_name}は何度も北を振り返った。赤いピラミッドが、砂の向こうで低く光っている。
# speaker: heroine
あっちも、近くで見たかったな
# speaker: eg_tarek
あのピラミッドを、土地の人は、コウモリのピラミッド、とも呼びます
# speaker: heroine
# emotion: smile
コウモリ……。中に住んでるのかな
# speaker: eg_tarek
……それは、カードにありません
# speaker: narrator
車の前で、イルマが待っていた。白衣のポケットから温度計を出し、扉を開ける前に、深く息を吸う。
# speaker: eg_irma
開封します。所員、箱を
# speaker: narrator
{heroine_name}が靴の箱のふたを取り、イルマがダッシュボードの枠の下からバナナを取り出した。二本が、白衣の上に並べられる。
# speaker: narrator
箱の中の二号は、まだ黄色かった。枠の下の一号は、皮の半分が茶色くなっていた。
# speaker: heroine
# reaction: heroine,surprised,sweat
……あ
# speaker: narrator
イルマは、しばらく二本を見下ろしていた。それから、ゆっくりうなずいた。
# speaker: eg_irma
熟れが、早まった
# speaker: eg_irma
力が、強すぎたのね。急な角度で、王さまが積むのをためらったのと同じ。この形の下では、何もかもが速く進む
# speaker: heroine
# emotion: neutral
……でも、イルマさん。枠を置いたダッシュボード、ずっと日が当たってました。箱は、わたしの膝の上と、座席の下の陰で
# speaker: eg_irma
温度は、記録してある。差は、許せる範囲
# speaker: heroine
# emotion: serious
じゃあ、もし一号が黄色いままだったら？
# speaker: eg_irma
傷みにくくする力。ボヴィさんのとおり
# speaker: heroine
茶色くなったら、熟れを早める力。黄色いままなら、傷みにくくする力
# speaker: heroine
……どっちが出たら、違ったってことになるんですか
# speaker: narrator
イルマの手が止まった。白衣の裾が、風にはためいた。
# speaker: eg_irma
あなた、うちの検査室にいたら、嫌われたでしょうね
# speaker: narrator
イルマは二本のバナナを箱に戻し、ふたを閉め、車の後ろの席に入って、扉を閉めた。窓は上がったままだった。
# speaker: narrator
{heroine_name}は、閉まった窓を見ていた。口を開きかけて、閉じる。
# speaker: heroine
# emotion: worried
言い方、きつかったかな。……でも、聞きたかったのは、ほんとだから
# speaker: narrator
少し離れた所で、ターレクが一人、カードの束を見下ろしていた。輪ゴムを外して、また掛けて。
# speaker: heroine
……それと、さっきの、メンフィスの名前のこと
# speaker: heroine
# emotion: worried
言った方がいいのかな。でも、人前で言われたら、わたしならつらい
* [「ターレクさんに、そっと伝えてくる」 # option: player_tells]
    # set: eg_cairo_tarek_told_player
    # speaker: narrator
    ターレクのそばへ行き、カードの番号と、最初の一語のことだけを伝えた。
    # speaker: eg_tarek
    ……やっぱり。車の中で、気づいていました。言い出せなくて
    # speaker: eg_tarek
    ありがとうございます。お二人だけのときで、よかった
    # speaker: heroine
    # emotion: smile
    ありがとう。わたしも、どう言おうか考えてたところ
* [「言うなら、君から言ってあげて」 # option: her_tells]
    # set: eg_cairo_tarek_told_her
    # speaker: narrator
    彼女は一度うなずいて、ターレクのそばへ歩いていった。
    # speaker: heroine
    ターレクさん。カードの十二番、最初の一語……Egypt、でしたよね
    # speaker: eg_tarek
    ……はい。車の中で、気づいていました。言い出せなくて
    # speaker: heroine
    わたしも、よく読み間違えます。声に出すと、目が先に行っちゃうから
    # speaker: eg_tarek
    ……ありがとうございます
    # speaker: narrator
    戻ってきた彼女は、少しだけ得意そうで、少しだけ照れていた。
    # speaker: heroine
    # emotion: teasing
    今日、言いにくいことを言うの、二回目
* [「言わないでおこう。たぶん、もう気づいてる」 # option: let_him]
    # speaker: heroine
    ……うん。そうかもしれない。さっき、「それでも」って言いかけてたし
    # speaker: heroine
    自分で気づいたなら、自分で言いたいよね
- -> END

// 【ツアー】back の語り（ダハシュールから宿へ）。ターレクは、どの道でも自分の口で言い直す。
// 後半はイルマの本気の場面：ターレクが客の前で自分の間違いを直すのを聞いて、イルマは自分の試し方を直す。
// 「自分では見ないようにする」目隠しの試し方を、彼女に頼む。検査員として数字をごまかさなかった人の誇りで、白状ではない
// （「実は寂しかった」型にしない。工場が閉まったことは、もう out_leg で本人が言っている）。
// ターレクが三十八枚目の白いカードを出す（三十七枚のカードに、一枚足される）。彼女が印を書き、イルマに見せずに封をする。
=== eg_cairo_tour_dahshur_back_leg ===
# scene: tour_leg
# at: tour eg_cairo_tour_dahshur back
# background: default_scene
# ambience: eg_amb_taxi_traffic
# speaker: narrator
帰りの道で、ターレクは信号のたびに、ルームミラーの中のこちらを見た。三つ目の信号で、口を開いた。
# speaker: eg_tarek
お客さまに、訂正があります。カード十二番です
# speaker: eg_tarek
メンフィスで、わたしは、メンフィスの名はプタハの神殿から、と言いました。間違いです
# speaker: eg_tarek
神殿の名から生まれたのは、エジプトという、国の名前のほうです。そう考えられています
# speaker: eg_tarek
メンフィスの名は、ペピ1世という王の、ピラミッドの名から。メン・ネフェル。……永く、美しい、という意味です
{
- cond("flag eg_cairo_tarek_told_her"):
    # speaker: heroine
    # emotion: smile
    言い直さなくても、よかったのに
    # speaker: eg_tarek
    言われたから、ではありません。カードを書いたのも、わたしなので
- cond("flag eg_cairo_tarek_told_player"):
    # speaker: eg_tarek
    教えていただいたので。……でも、今度は、カードを見ないで言いたかった
    # speaker: heroine
    # emotion: smile
    今の、ちゃんと話す声でした
- else:
    # speaker: heroine
    # reaction: heroine,surprised
    ……自分で、気づいてたんですね
    # speaker: eg_tarek
    気づいたのは、ダハシュールへ向かう車の中です。言えたのは、今です。遅いガイドです
    # speaker: heroine
    遅くないです。わたしたち、まだ車の中にいるもん
}
# speaker: narrator
後ろの席で、ずっと窓の外を見ていたイルマが、こちらを向いた。
# speaker: eg_irma
訂正の前と後で、カードの声は変わらなかった。……数字のないカードにも、間違いはあるのね
# speaker: narrator
イルマは膝の上の靴の箱を開け、まだ黄色い二号と、茶色くなりかけた一号を見下ろした。それから、鞄の中から、新しいバナナを二本出した。
# speaker: heroine
# reaction: heroine,surprised,sweat
……まだ、あったんですか
# speaker: eg_irma
毎朝、市場で十本買うの。検体は、余分に持つものよ
# speaker: eg_irma
所員。お願いがあります
# speaker: eg_irma
この二本の、どちらかを枠の下に、どちらかを箱に入れて。どっちをどっちにしたか、わたしには言わないで
# speaker: eg_irma
枠も箱も、二つとも座席の下の陰に置く。日なたは、なし
# speaker: heroine
# reaction: heroine,surprised,question
イルマさんには、教えないんですか
# speaker: eg_irma
わたしは、見れば、見たいほうを見てしまうの。今日、それが分かった
# speaker: eg_irma
二十六年、牛乳の数字を、一度もごまかしたことはなかった。……自分の仮説の分も、ごまかさないでおきたいの
# speaker: narrator
イルマは目を閉じ、白衣の両手を膝の上で組んだ。
# speaker: narrator
{heroine_name}が、こちらに顔を寄せた。声を出さずに、指を二本立てて、右と左を順に指す。どっちにする、と目で聞いている。
# speaker: narrator
こちらが右を指すと、彼女は首を横に振って、目を閉じて、と口の形だけで言った。
# speaker: narrator
目を閉じているあいだに、座席の下で、銅の枠と箱が、こそこそと動く音がした。
# speaker: heroine
# emotion: teasing
……これで、あなたも、どっちが正しいか分からないでしょ
# speaker: narrator
ルームミラーの中で、ターレクが前を向いたまま、カードの束から一枚を抜いた。何も書いていないカードだった。
# speaker: eg_tarek
三十八枚目です。今朝、余分に切っておきました。……何に使うかは、決めていませんでした
# speaker: narrator
{heroine_name}は、そのカードに小さく印を書いた。それから二つに折って、ターレクの輪ゴムを一本借りて、留めた。
# speaker: heroine
イルマさん。封、しました。開けるのは、三日後ですよね
# speaker: eg_irma
三日後。……所員の字は、わたしの字より信用できるわ
# speaker: narrator
イルマは折ったカードを、目を閉じたまま白衣の胸のポケットに入れた。それから、ゆっくり目を開けた。
-> END

// 【ツアー】back の車の中の交流（語りの後、着く前）
// イルマは彼女の顔を読もうとし、彼女はわざと違う方のバナナを見る（たまに、正しい方も見る）。結果は分からないまま終える。
=== eg_cairo_tour_dahshur_back_car ===
# scene: encounter
# title: 星はいくつ
# at: tour eg_cairo_tour_dahshur back
# priority: after leg
# person: eg_tarek
# person: eg_irma
# sources: none
# background: default_scene
# speaker: narrator
宿が近づくと、ターレクはカードの束を、助手席に置いた。
# speaker: eg_tarek
最後に一つだけ、英語で聞いてもいいですか。社長に、必ず聞けと言われています
# speaker: eg_tarek
How was my tour?
* [You fixed your own mistake. That's what I'll remember. # option: fixed_it # translation: 自分の間違いを、自分で直した。そこを覚えていると思う。]
    # speaker: eg_tarek
    ……間違えたところを、覚えられるんですか
    # speaker: heroine
    # emotion: smile
    間違えたところと、直したところ。二つで一組です
* [Honestly? Fewer cards, more of you. # option: fewer_cards # translation: 正直に言うと？　カードは少なめで、あなたの話をもっと。]
    # speaker: eg_tarek
    カードにないことを話すと、また間違えるかもしれません
    # speaker: heroine
    # reaction: heroine,smile,music
    間違えたら、また直せばいいと思う。今日みたいに
* [We'll give you five stars. # option: five_stars # translation: 星を五つ、つけます。]
    # speaker: eg_tarek
    ……まだ、つけないでください。宿に着くまでが、ツアーです
    # speaker: heroine
    # emotion: teasing
    ふふ。じゃあ、降りてから考えます
-
# speaker: eg_irma
わたしからも、評価を。カードは、減らさないで。三十八枚にしなさい
# speaker: eg_tarek
……一枚は、もう、お渡ししました
# speaker: eg_irma
だから、三十八枚目を、また書くの
# speaker: narrator
それからしばらく、イルマは座席の下の靴の箱と、{heroine_name}の顔を、交互に見ていた。
# speaker: narrator
{heroine_name}は、すまして窓の外を見ていた。ときどき、座席の下の左の方に、ちらりと目をやる。三回に一回は、右の方に。
# speaker: eg_irma
……所員。あなた、目で嘘をつけるのね
# speaker: heroine
# emotion: teasing
答え合わせは、三日後のイルマさんに、です
# speaker: narrator
宿の前で車を降りると、ターレクは深く頭を下げた。イルマは靴の箱を水平に抱えて、銅の棒を肩にかつぎ、別の宿へ歩いていった。白衣の背中が、角を曲がるまで、まっすぐだった。
# speaker: heroine
どっちだったら、イルマさん、うれしいんだろう
# speaker: heroine
# emotion: smile
……答え、聞けないの、ちょっと悔しいな
-> END
