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

// 【ツアー】out の前（-2）：宿の前の白い車と、数取器
=== eg_cairo_tour_dahshur_morning ===
# scene
# at: tour eg_cairo_tour_dahshur out
# priority: -2
# person: eg_tarek
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
宿の前に、白い古い車が止まっていた。運転席の窓から、男の人がダッシュボードを布で拭いている。
# speaker: narrator
こちらに気づくと、彼は急いで降りてきて、胸に手を当てた。
# speaker: eg_tarek
# introduce: eg_tarek
おはようございます。運転手の、ターレクです。今日は、南へ、ご一緒します
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ご予約は、車と運転手だけ、ですね。案内は、ついていません。……ですから、わたしは、運転だけ
- else:
    # speaker: narrator
    宿の入口で、支配人が小さく手を振っていた。ターレクは、深く頭を下げて応える。
    # speaker: eg_tarek
    支配人から、案内も、と頼まれています。行く先々で、お話しします
}
# speaker: narrator
後ろの席に乗りこむと、ダッシュボードの真ん中に、銀色の小さな器械が置いてあった。数字の窓が四つ。0000。
# speaker: heroine
# reaction: heroine,surprised,question
それ……交通量の調査の人が、手に持ってるやつですか？　カチカチ数える
# speaker: eg_tarek
数取器です。……あくびを、数えます
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
あくび？
# speaker: eg_tarek
お客さまの、あくびです。一回出たら、カチ。……そして、話を一つ、します
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: heroine
    # emotion: teasing
    でも、ターレクさんは、運転だけなんですよね
    # speaker: eg_tarek
    はい。ですから、それは案内ではありません。運転手の、ひとり言です
    # speaker: heroine
    # reaction: heroine,happy,music
    ひとり言、なんだ
}
# speaker: heroine
# emotion: teasing
今までの、いちばんいい記録は？
# speaker: eg_tarek
三回です。……ゼロの日は、まだ、ありません
# speaker: narrator
ターレクは、まじめな顔で数取器の向きを直した。数字の窓が、こちらを向く。
# speaker: heroine
# emotion: smile
あくび一回で、話が一つ……。自動販売機みたい
# speaker: eg_tarek
……自動販売機。初めて言われました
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
車は川を渡り、南へ向かった。窓の外を、ロバの荷車と、新しいビルが、交互に流れていく。
# speaker: narrator
三つ目の信号で、{heroine_name}が、こちらに目くばせをした。それから、口に手を当てて、大きく息を吸った。
# speaker: heroine
# emotion: teasing
ふわぁ……
# speaker: narrator
カチ。
# speaker: narrator
数取器の窓が、0001になった。ターレクは前を見たまま、ルームミラーの中で、まばたきを一つした。
# speaker: narrator
そのとき、つられて、こちらまで本当にあくびが出た。
# speaker: narrator
カチ。0002。
# speaker: heroine
# reaction: heroine,surprised_big,sweat
あっ、今のは、ちがうんです。わたしのが、うつっただけで
# speaker: eg_tarek
あくびは、あくびです。……二回。まだ、町も出ないうちに
# speaker: heroine
# reaction: heroine,shy,sweat
……ごめんなさい。試してみたくて
# speaker: eg_tarek
では、話を一つ
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ……運転手の、ひとり言です
}
# speaker: narrator
ターレクの声が、少し低くなった。運転するときの声と、話すときの声は、ちがうらしい。
# speaker: eg_tarek
むかし、クフ王という王さまがいました。ギザの、いちばん大きなピラミッドの王です
# speaker: eg_tarek
王さまの前に、息子たちが一人ずつ進み出て、昔の王さまの時代の、不思議な話をしました。父の王さまを、楽しませるために
# speaker: eg_tarek
……三千年以上前に、その話を書いた巻物が、残っています
# speaker: eg_tarek
# term: eg_term_westcar_papyrus
ウェストカー・パピルス。今は、ベルリンの博物館にあります
# speaker: heroine
# reaction: heroine,surprised,question
ウェストカー……。西の、車？
# speaker: eg_tarek
エジプトから持ち帰った、イギリスの人の名前です。……でも、今日は、西の岸を、この車で走ります
# speaker: heroine
# reaction: heroine,happy,music
ふふ。じゃあ、今日は、西の車のパピルスだ
# speaker: eg_tarek
いちばん好きなのは、三つ目の話です。クフ王のお父さん、スネフェル王の話
# speaker: eg_tarek
スネフェル王は、ダハシュールにピラミッドを建てました
# speaker: eg_tarek
……ですから、三つ目は、お父さんの家に着いてから話します。それが、筋です
# speaker: heroine
# emotion: teasing
えー。続きが気になって、あくび、出なくなっちゃう
# speaker: eg_tarek
それが、ねらいです
# speaker: narrator
車は、ナイルの西の岸に沿って、南へ走った。椰子の林と、緑の畑が続く。
# speaker: eg_tarek
ナイルは、南から北へ流れます。ですから、南へ行くことを、ここでは「上る」と言います
# speaker: eg_tarek
南が、上エジプト。北の海の方が、下エジプト。わたしたちは、今、川を上っています
{
- cond("done eg_luxor_special_b_train"):
    # speaker: heroine
    # emotion: smile
    それ、ルクソールの駅でも聞きました。地図だと下なのに、上エジプト
    # speaker: eg_tarek
    では、二回聞いたので、もう忘れません
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    地図だと、南は下なのに？
    # speaker: eg_tarek
    川の地図では、上です。水の来る方が、上
}
# speaker: narrator
{heroine_name}は、胸のバッグから、白い帆の舟を出した。手のひらの上で、帆を窓の方へ向ける。
# speaker: eg_tarek
北の風を帆に受けて、南へ上る。帆を下ろして、流れで北へ下る。……ナイルの舟は、ずっとそうです
# speaker: heroine
# emotion: smile
この舟も、上りの舟。帆を上げて、南へ行く方
# speaker: heroine
じゃあ、今日のこの車も、上りの舟だね
# speaker: narrator
ターレクは答えなかった。でも、ルームミラーの中で、口のはしが少し上がった。
-> END

// 【ツアー】out の後（+1）：メンフィスの野外博物館。寝ている王、名前のないスフィンクス、心と舌の神
=== eg_cairo_tour_dahshur_memphis ===
# scene
# at: tour eg_cairo_tour_dahshur out
# priority: +1
# person: eg_tarek
# background: eg_bg_cairo_memphis
# speaker: narrator
椰子の林の中の村で、車が止まった。ミト・ラヒーナ。昔、ここに都があった。今は、庭のような小さな博物館がある。
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    運転手は、車で待つ決まりです。どうぞ、ごゆっくり
    # speaker: heroine
    # emotion: teasing
    一緒に来てください。ひとり言、聞きたいので
    # speaker: eg_tarek
    ……では、車の鍵を、持っていきます
}
# speaker: narrator
入口の脇の、細長い建物に入る。階段を上がると、手すりのついた通路が、ぐるりと回っていた。
# speaker: narrator
下を見ると、石の王が一人、仰向けに寝ていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わ……。上から、見下ろすんだ
# speaker: eg_tarek
# term: eg_term_ramesses_ii
ラムセス2世です。長さは、十メートルくらい。二百年ほど前に、この近くの神殿の跡で見つかりました
# speaker: eg_tarek
足の先と台が、折れてなくなっています。立てないので、寝ています
{ cond("done eg_cairo_main_gem_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    ラムセスさん……。大エジプト博物館の、入ってすぐの所に立ってた王さまと、同じ人？
    # speaker: eg_tarek
    はい。あれも、ここで見つかった一体です。もとは二体で、神殿の入口に並んでいた
    # speaker: heroine
    # emotion: smile
    片方は、みんなに見上げられて、片方は、上から見下ろされてる
- else:
    # speaker: eg_tarek
    もとは、二体で一組でした。もう一体は、立てられて、今は大エジプト博物館の入ってすぐの所にいます
    # speaker: heroine
    # emotion: smile
    片方は見上げられて、片方は、上から見下ろされてるんだ
}
# speaker: narrator
王の顔は、目を閉じてはいないのに、眠っているように見えた。腕の線、胸の厚み、膝の丸み。石なのに、やわらかい。
# speaker: heroine
あ……。肩に、名前の輪がある
# speaker: eg_tarek
胸にも、あります
# speaker: heroine
# emotion: teasing
肩と、胸。……念入りですね
# speaker: eg_tarek
この王は、名前を書くのが、好きでした。……とても
# speaker: narrator
建物を出て、庭の奥へ歩く。木の影の向こうに、白っぽい石のスフィンクスが、前足をそろえて座っていた。
# speaker: heroine
# reaction: heroine,smile,sparkle
きれい……。さっきの王さまより、肌が明るい
# speaker: eg_tarek
# term: eg_term_alabaster
アラバスター。ろうそくのような色の石です。長さは八メートル
# speaker: eg_tarek
百年と少し前、砂の山から、何かが突き出ているのを、掘りに来た人が見つけました。次の年に掘ったら、スフィンクスの尻尾でした
# speaker: heroine
# reaction: heroine,happy,music
尻尾から、見つかったんだ
# speaker: heroine
それで、これは、誰なんですか？
# speaker: eg_tarek
分かりません
# speaker: heroine
# reaction: heroine,surprised,question
えっ
# speaker: eg_tarek
名前が、どこにも書いてないんです。ですから、顔で当てるしかない
# speaker: eg_tarek
# term: eg_term_thutmose_iv
ハトシェプスト女王だ、という本。アメンヘテプ2世だ、という本。トトメス4世だ、という本
# speaker: eg_tarek
……みんな、顔を見て、自分の好きな王さまにしています
# speaker: narrator
{heroine_name}は、スフィンクスの顔の正面に回って、しばらく見ていた。
# speaker: heroine
# emotion: teasing
さっきの王さまは、肩にも胸にも名前を書いたのに、この子は一つも書かなかった
# speaker: heroine
でも、書かなかった方が、ずっと噂してもらえるんだね
# speaker: eg_tarek
……それは、どの本にも書いていません
# speaker: narrator
ターレクは、スフィンクスの向こうの、何もない草地を指さした。
# speaker: eg_tarek
# term: eg_term_ptah
このあたりに、プタハという神さまの、大きな神殿がありました。職人の神さまです。石を彫る人、金属を打つ人、家を建てる人
# speaker: eg_tarek
その神殿の名前が、ギリシアの言葉で「アイギュプトス」と書かれて、エジプトという国の名前になった、と考えられています
# speaker: heroine
# reaction: heroine,surprised,exclamation
国の名前が、ここの神殿から……
# speaker: eg_tarek
プタハは、世界を作った神さまでもあります。作り方が、少し変わっています
# speaker: eg_tarek
まず、心臓で考えた。それから、舌で、言葉にした。……言ったものが、そのとおりに、できた
# speaker: heroine
考えて、言っただけで？
# speaker: eg_tarek
そう書いた石が、残っています。その石には、「虫に食われた古い巻物を見つけて、写しました」とも書いてある
# speaker: eg_tarek
でも、今の学者の多くは、古く見えるように、あとの時代に書いた文だろう、と言います
# speaker: heroine
# reaction: heroine,happy,music
ふふっ。虫食いの巻物で、箔をつけたんだ
# speaker: eg_tarek
語り手は、みんな、少しは、やります
# speaker: narrator
ターレクは、携帯電話を出して、写真を一枚、こちらに向けた。指の先ほどの、青い小さなお守りだった。
# speaker: eg_tarek
メンフィスという名前は、昔の「メン・ネフェル」から来ています。「いつまでも、美しい」
# speaker: eg_tarek
……その「ネフェル」、よい、美しい、という字が、これです
# speaker: narrator
# exhibit: eg_exhibit_cairo_dahshur_nefer_amulet
細い棒の上に横木が一本。下に、ふくらんだ実のような形。
# speaker: heroine
# reaction: heroine,surprised,question
楽器？　ギターみたい
# speaker: eg_tarek
昔の学者も、そう思いました。でも、今は、心臓と、気管だと考えられています
# speaker: narrator
# exhibit: eg_exhibit_cairo_dahshur_nefer_amulet # exhibit_focus: 0.27 0.53 0.46 0.40
下のふくらみが、心臓。上にのびる管が、のど。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
心臓と、のど……。さっきのプタハさんと、同じ道具だ。考える所と、声の出る所
# speaker: eg_tarek
……それは、わたしも、気がつきませんでした
# speaker: eg_tarek
考えて、声に出す。それが、「よい」の字。……わたしの、勝手な読み方ですが
# speaker: heroine
# emotion: smile
いい読み方だと思います。語り手の字だ
# speaker: narrator
車へ戻る道で、ターレクは数取器を見た。0002のまま、動いていない。
# speaker: eg_tarek
……メンフィスで、あくびが出なかった客は、初めてです
-> END

// 【ツアー】to_dahshur の語り（-1）：メンフィスからダハシュールへ。軍の土地だった砂の台地と、数取器の持ち主
=== eg_cairo_tour_dahshur_to_leg ===
# scene
# priority: -1
# at: tour eg_cairo_tour_dahshur to_dahshur
# person: eg_tarek
# background: default_scene
# speaker: narrator
村を抜けると、道の片側から、ふっと緑が消えた。西に、砂の台地が、低く長く続いている。
# speaker: eg_tarek
ダハシュールは、長いあいだ、軍の土地でした。旅行者が入れるようになったのは、一九九六年です
# speaker: eg_tarek
ですから、ギザやサッカラより、ずっと人が少ない
# speaker: narrator
{heroine_name}が、ダッシュボードの数取器を、前の席のすき間からのぞきこんだ。
# speaker: heroine
これ、ずいぶん古そうですね。角が、すり減ってる
# speaker: eg_tarek
父のです
# speaker: eg_tarek
父は、若いころ、ここの入口で、兵隊をしていました。この数取器で、通る車を数えていた
# speaker: heroine
# reaction: heroine,surprised,question
一日に、何台くらい？
# speaker: eg_tarek
多い日で、七台
# speaker: heroine
# reaction: heroine,surprised_big,sweat
七台……
# speaker: eg_tarek
わたしは、ここが開いた年に、生まれました
# speaker: heroine
# emotion: smile
じゃあ、ターレクさんと、ダハシュールの観光は、同い年なんだ
# speaker: eg_tarek
……そういう数え方は、したことがありませんでした
# speaker: heroine
# emotion: teasing
それで、お父さんが車を数えてたのが、どうして、あくびになったんですか？
# speaker: eg_tarek
その話は……
# speaker: narrator
ルームミラーの中で、ターレクは数取器を見た。0002。
# speaker: eg_tarek
次に、あくびが出たときに
# speaker: heroine
# reaction: heroine,exasperated,sweat
ずるい。……あくび、出そうとすると、出ないのに
# speaker: narrator
彼女は口を開けてみて、すぐに閉じた。窓の向こうで、台地の上に、角の折れたような三角が見えてきた。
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
しばらく、誰も話さなかった。ターレクの指が、ハンドルの上で、落ちつかずに動いている。
# speaker: heroine
ターレクさん。……もう一つ、話をお願いしてもいいですか
# speaker: eg_tarek
あくびが、まだ……
# speaker: heroine
# emotion: smile
あくびの、前払いです
# speaker: eg_tarek
では、四つ目の話を。今度は、クフ王の時代の、本物の魔術師が……
# speaker: heroine
ううん。王さまの話じゃなくて
# speaker: heroine
# emotion: teasing
ターレクさんの話がいいです。代わりの話より、ターレクさんのがいい
# speaker: narrator
ルームミラーの中で、ターレクが、少し目を見開いた。それから、短く笑った。
# speaker: eg_tarek
……漕ぎ手と、同じことを言いますね
# speaker: eg_tarek
父の話です。父は十九で、ダハシュールの入口の番になりました
# speaker: eg_tarek
車が、一日に七台。残りの時間は、ずっと、砂とピラミッドを見ていた
# speaker: eg_tarek
あんまり退屈なので、父は、自分のあくびを、この数取器で数えはじめました
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
自分のを？
# speaker: eg_tarek
いちばん多い日で、百十二回
# speaker: heroine
# reaction: heroine,happy,music
ひゃく……っ
# speaker: eg_tarek
ダハシュールが開いた年に、父は兵隊を辞めて、運転手になりました。ここへ旅行者を乗せてくる、運転手に
# speaker: eg_tarek
父の決まりは、一つだけです。「お客さんに、あくびをさせるな。あくびは、わたしが一生分した」
# speaker: heroine
# emotion: smile
それで、話を一つ
# speaker: eg_tarek
はい。わたしが一人で車に乗った日に、この数取器をもらいました。0000にして
# speaker: narrator
{heroine_name}は、くすくす笑った。笑いながら、目じりをこすった。
# speaker: heroine
いいお父さん……。百十二回のあくびが、ちゃんと、仕事になったんだ
# speaker: narrator
そう言った口の形が、そのまま、ゆっくり大きくなった。
# speaker: heroine
# emotion: shy
ふ……ぁ
# speaker: narrator
本当のあくびだった。ターレクの手が、数取器の方へ動いて、止まった。
# speaker: heroine
# reaction: heroine,shy,sweat
……今の、数えていいですよ。……ちゃんと、楽しかったので……
# speaker: narrator
言い終わらないうちに、彼女の頭が、こちらの肩に、こつん、とのった。
# speaker: narrator
すぐに、静かな寝息が聞こえてきた。
# speaker: eg_tarek
……父が、言っていました
# speaker: eg_tarek
退屈した客は、あくびをして、窓の外を見る。安心した客は、あくびをして、眠る
# speaker: narrator
ターレクは数取器に触れないまま、ラジオの音を、いちばん小さくした。
* [肩を動かさずに、じっとしている # option: stay_still]
    # rel: affection +1
    # speaker: narrator
    車が揺れるたびに、肩の上の重さが、少しだけずれて、また戻った。窓の外を、椰子の林と畑が、ゆっくり流れていく。
    # speaker: eg_tarek
    ……いい乗せ方です。わたしより、うまい
* [窓の日よけを下ろして、彼女の顔に日が当たらないようにする # option: shade]
    # rel: trust +1
    # speaker: narrator
    日よけを下ろすと、彼女の顔から、まぶしい筋が消えた。眉のあいだが、ふっとゆるむ。
    # speaker: eg_tarek
    ……父も、よく、そうしていました。眠った客の、窓に
* [「少しだけ、ゆっくり走ってもらえますか」と小声で頼む # option: slow_down]
    # rel: spark +1
    # speaker: eg_tarek
    ……分かりました。今日は、道が、少し混んでいることにします
    # speaker: narrator
    車の速度が、目に見えて落ちた。後ろの車に、一台、追い越された。
-
# speaker: narrator
ナイルの近くまで来ると、また緑が戻ってきた。肩の上で、彼女は、まだ眠っていた。
-> END

// 【ツアー】back の後（+1）：宿の前。数取器の数と、彼女の判定。四つ目の話は、次の客に
=== eg_cairo_tour_dahshur_back_hotel ===
# scene
# at: tour eg_cairo_tour_dahshur back
# priority: +1
# person: eg_tarek
# background: eg_bg_cairo_hotel
# speaker: narrator
車が止まる、小さな揺れで、{heroine_name}が目を開けた。
# speaker: heroine
# reaction: heroine,surprised,question
……あれ。ここ、宿……？
# speaker: narrator
彼女は、自分の頭がどこにのっていたかに気づいて、ぱっと体を起こした。
# speaker: heroine
# reaction: heroine,shy_deep,blush
ご、ごめんね。肩、重かったよね。……ずっと？
# speaker: narrator
返事を待たずに、彼女は前の席へ身をのり出して、話をそらした。
# speaker: heroine
# emotion: shy
ターレクさん、結果は？
# speaker: narrator
ターレクは、数取器をこちらに向けた。0002。
# speaker: eg_tarek
二回。……今までで、いちばん少ない
# speaker: heroine
# emotion: teasing
でも、一回目は、わたしのわざとです。わざとのあくびは、あくびじゃないです
# speaker: heroine
二回目は、それがうつっただけ。うつったあくびも、あくびじゃないです
# speaker: eg_tarek
……車の中の、最後のは
# speaker: heroine
# reaction: heroine,shy,sweat
あれは……寝る前の、あいさつ
# speaker: heroine
# emotion: happy
だから、今日は、ゼロ
# speaker: narrator
ターレクは、しばらく数取器を見ていた。それから、親指で、横のつまみを回した。数字が、0000に戻った。
# speaker: eg_tarek
……ゼロ。父に、言ってもいいですか
# speaker: heroine
# emotion: smile
はい。お客さんの判定です、って
# speaker: narrator
降りるとき、ターレクは、窓から身をのり出した。
# speaker: eg_tarek
四つ目の話は、パンを五百個食べる、百十歳の魔術師の話です
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
えっ、五百個……！　それ、今——
# speaker: eg_tarek
次のお客さまの分に、取っておきます。……あくびが出たら、話します
# speaker: narrator
# leave: eg_tarek
白い車は、角を曲がって見えなくなった。{heroine_name}は、まだ車の消えた方を見ていた。
# speaker: heroine
# reaction: heroine,exasperated,sweat
五百個……。気になって、今夜、眠れないかも
# speaker: heroine
# emotion: teasing
……さっき、あんなに寝たのにね
-> END
