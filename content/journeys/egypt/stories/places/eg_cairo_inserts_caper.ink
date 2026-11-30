INCLUDE modules.ink
-> DONE

// 「呪いの猫」の通し線（2026-11-30。REWRITE_20261130 8章「突飛な人物を足す」の、盗掘の泥棒と刑事。冒険家を足して三つどもえ）。
// カイロの側の寄り道：地下鉄（2回目から）・大エジプト博物館へのタクシー・カイロの宿の眠る前（ルクソールの後。ぶつかる場面）。
// ルクソールの側：eg_luxor_inserts_caper.ink（ハトシェプスト女王葬祭殿の本筋の後）。
//
// 人物（progression/story.json の people）：
// - オットー・ベルク（eg_otto、66）。自称「怪盗紳士」。長いあいだ、よその国の美術館の売店で、名品の写しを売ってきた。
//   欲しいもの：自分だけの話のある物を、一つ。弱さ：書いてある字を、そのまま信じる（札・ラベル・張り紙）。
//   それに、お金を払わずに物を持っていけない（売店の癖。盗むたびに、ちょうどの代金と手書きのレシートを置いていく。これが彼の予告状の代わり）。
//   膝が悪くて走れない。声：売店の言葉づかいが抜けない「お客さま」「お預かりいたします」。片目に、値札を見るための小さな拡大鏡。
// - マーガレット・ドーズ（eg_margaret、61）。「ドーズ損害調査事務所（ベイカー通り支店）」の調査員を名乗る。事務所は彼女一人で、どの会社にも役所にも属さない。
//   欲しいもの：手数料。何にでも請求書を書く（保管料・証人料・相乗りの協力費）。汚職の役回りはこの人が持つ（架空の、どこにも属さない人）。
//   弱さ：事件を閉じられない。捕まえられる所まで来ると、書類が足りないと言って止まる。オットーに回収費を請求し、オットーは必ず払う。
//   声：早口で、項目と金額を並べる。推理はよく外れる。鹿撃ち帽と、格子柄のケープ（探偵ものへの目くばせ）。
// - ハリソン・オコーネル（eg_harrison、39）。冒険家を名乗る。本業は測量士（ルクソールのファイルの頭も見る）。
//   冒険映画へのオマージュの人物（名前も二つの映画のもじり。つば広の帽子・腰に巻いた革の上着・鞭の代わりの巻き尺・絵の蛇が怖い・転がる物から逃げる）。
//
// 呪いの猫：手のひらほどの、黒く塗った石膏の猫。底に手書きの札「GENUINE CURSE」。本当は、ハーン・ハリーリの土産の屋台で一つ30ポンドの品で、
// 札を書いたのはマーガレット（ぶつかる場面で、彼女の請求書の字と並べて分かる）。仕組み（ロビーで彼女が三つに分けて言う）：
// ①マーガレットが屋台で一匹30ポンドで買い、札を書いて、オットーの通り道に置く。②オットーが持っていき、その場に30ポンドを置く（その金は、マーガレットが「拾得物」として拾う）。
// ③マーガレットが猫を取り戻し、オットーに回収費を請求する。オットーは払う。彼女は同じ猫を何匹も持っている。
// だから、どの場面にも猫が「新しく」出てくる。どの順に回っても、場面ごとに一匹ずつ。前に会っていれば cond("seen …") で一言変わる。
//
// 守ること（8章）：
// - 三人ともエジプトの人ではない。エジプトの警察・役所・博物館の人を出さない（運転手と宿のナビールは、普通の人のまま）。
// - オットーは本物の古い物には決して触らない（「触るな」の札を信じるから）。盗む手口は書かない。盗んだ物は、どれも土産の猫で、代金も払ってある。
// - 「知っていた」型・白状の反転を使わない。マーガレットは札を書いたことを認めない（「鑑定書です」と言い張る）。
// - 宗教を小道具にしない。猫は古代の神の名で呼ばない（ただの「呪いの猫」）。
// - 本筋（都市のクリア・告白）の条件にしない。土地の事実を言わないので、どの場面も # sources: none。

// 【寄り道1】地下鉄（2回目から。動く前のホーム）
// 意図：オットーの初めての顔。ホームで、新聞紙の包み（呪いの猫）を彼女のかばんに預けて逃げる。主人公たちが、うっかり運び屋になる。
// 包みの中のレシートが、彼の予告状。マーガレットは遠くの声だけ（タクシーの場面で会っていれば、帽子で分かる）。
// 選択はどれも、猫はかばんに残る（フラグ eg_caper_cat_in_bag。葬祭殿の寄り道とぶつかる場面が読む）。
// 彼女の見せ場：包みを抱えて、階段を駆け上がって追いかける（追いつけない）か、底の札を読んで、底を叩いてみる。
=== eg_cairo_caper_metro ===
# scene: encounter
# title: 新聞紙の包み
# at: trip metro
# priority: -2
# when: rides metro >= 1
# person: eg_otto
# sources: none
# background: default_scene
# speaker: narrator
ホームに降りると、電車はまだ来ていなかった。
# speaker: narrator
柱の陰に、灰色のカーディガンの老人が立っている。胸に、新聞紙の包みを抱いていた。両手で、底を支えるように。
# speaker: narrator
老人は、包みを抱いたまま、三回ふり返った。片方の目に、宝石屋が使うような小さな拡大鏡をはめている。
# speaker: heroine
# emotion: teasing
ねえ、あの人。片めがね……？　片めがねの人って、本当にいるんだ
{ cond("seen eg_cairo_caper_taxi"):
    # speaker: narrator
    階段の上から、鹿撃ち帽が一つ、のぞいた。格子柄のケープ。タクシーに乗りこんできた、あの人だ。
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    あっ、あの帽子。タクシーの……！
- else:
    # speaker: narrator
    階段の上で、鹿撃ち帽をかぶった女の人が、ホームを見下ろしていた。この街で鹿を撃つ予定は、たぶん、ない。
}
# speaker: eg_margaret
# unnamed
オットー・ベルク！　そこを動かないで！
# speaker: narrator
老人はびくりとして、それから、まっすぐこちらへ歩いてきた。走らない。膝をかばう、速い早歩きだ。
{ cond("seen eg_luxor_caper_terrace"):
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    え、ハトシェプストの神殿にいた、あのおじいさん……！
}
# speaker: eg_otto
# unnamed
失礼いたします、お客さま。こちら、少しのあいだ、お預かりを
# speaker: narrator
包みは、{heroine_name}の肩のかばんの口に、するりと収まった。ずしりと重い。
# speaker: eg_otto
お代は、置いてまいりました。レシートは、袋の中に。……では
# speaker: narrator
老人は会釈を一つして、反対の階段へ早歩きで消えた。鹿撃ち帽が、ケープをひるがえして、その後を追っていく。
# speaker: eg_margaret
# unnamed
その包み、証拠品です。動かさないで。保管料は、後で請求します！
# speaker: narrator
声だけが、階段の上から落ちてきた。
# speaker: heroine
# reaction: heroine,surprised_big,question
……預かっちゃった。今の、何？
# speaker: narrator
新聞紙を少しめくると、黒い猫がこちらを見上げた。手のひらほどの、石膏の像だ。黄色い目が、少しずれて塗ってある。
# speaker: narrator
底に、手書きの札が貼ってあった。「GENUINE CURSE」。それに、丁寧に折った紙が一枚。
# speaker: heroine
# emotion: serious
「呪いの猫　一点　三十ポンド。代金は、置いてあった所に置きました。——怪盗紳士オットー」
# speaker: heroine
# reaction: heroine,exasperated,sweat
……怪盗なのに、レシート切ってる
* [Excuse me! You forgot your cat! # option: chase_him # translation: すみません！　猫、忘れてますよ！]
    # set: eg_caper_cat_in_bag
    # speaker: narrator
    {heroine_name}は包みを抱えて、階段を一段飛ばしに駆け上がった。
    # se: footsteps_run
    # speaker: narrator
    上の改札の前で、彼女は立ち止まり、左右を見て、それから、ゆっくり戻ってきた。息が上がっている。
    # speaker: heroine
    # emotion: happy
    いなかった。早歩きなのに、速いの。……あと、帽子の人もいなかった
    # speaker: heroine
    # emotion: teasing
    追いかけっこの、真ん中だけ通ってきちゃったみたい
* [Is it really cursed? # option: is_it_cursed # translation: 本当に呪われてるのかな。]
    # set: eg_caper_cat_in_bag
    # speaker: heroine
    どうだろう。……呪いって、こんなに軽いのかな。中、空っぽみたい
    # speaker: narrator
    {heroine_name}は猫の頭を、指の背で二回、こんと叩いた。安い音がした。
    # speaker: heroine
    # reaction: heroine,smile
    あ、今、ちょっと呪われたかも。……ううん、何も起きないね
    # speaker: heroine
    # emotion: teasing
    でも、三十ポンドの呪いなら、わたしでも払えそう
* [Let's leave it on the bench. # option: leave_on_bench # translation: ベンチに置いていこう。]
    # set: eg_caper_cat_in_bag
    # speaker: narrator
    {heroine_name}は包みをベンチに置きかけて、手を止めた。
    # speaker: heroine
    # emotion: serious
    だめ。ここに置いたら、次の人が預かることになっちゃう。それに、あの帽子の人に「動かした」って言われそう
    # speaker: narrator
    包みは、また、かばんの中に戻った。
    # speaker: heroine
    # emotion: exasperated
    ……わたし、今日いちばん重い物、猫だ
-
# se: whistle
# speaker: narrator
トンネルの奥から、風と一緒に電車が入ってきた。
# speaker: narrator
扉が開くと、隣に並んでいた男の人が、かばんの口からのぞく「GENUINE CURSE」の札に目を留めた。それから黙って、一つ隣の扉へ移っていった。
# speaker: heroine
# emotion: teasing
……効いてる。三十ポンドの呪い、ちゃんと効いてる
-> END

// 【寄り道2】大エジプト博物館へのタクシー（動く前）
// 意図：マーガレットの初めての顔。走りだしたタクシーに勝手に乗りこみ「あのバスを追って」。
// 前のバスの後ろの窓に、オットーが猫を抱いて会釈している（彼も同じ博物館へ向かう団体のバスにいる）。
// 推理は外れる（彼女の観察の拍）。それから、主人公たちに「相乗りの協力費」の請求書を書く（汚職の役回り。どこにも属さない人の手数料）。
// 彼女の見せ場：請求を、はっきり断る。言われた推理を、一つずつ訂正する。
// 運転手は普通の人（黙って、自分の道で運転する）。笑いは三人の会話で出す。
=== eg_cairo_caper_taxi ===
# scene: encounter
# title: あのバスを追って
# at: trip taxi to cairo_gem
# priority: -1
# person: eg_margaret
# sources: none
# background: default_scene
# ambience: eg_amb_taxi_traffic
# speaker: narrator
タクシーが走りだして、三つ目の角で止まったときだった。
# speaker: narrator
後ろの扉が外から開いて、格子柄のケープが、{heroine_name}の隣に滑りこんできた。鹿撃ち帽が、天井につかえて斜めになる。
# speaker: eg_margaret
# unnamed
あの青いバスを追って。見失わないで。料金は、後で精算します
# speaker: eg_cairo_caper_driver
……お客さん、お知り合い？
# speaker: heroine
# reaction: heroine,surprised_big,sweat
い、いえ。初めて見る人です
# speaker: narrator
前の青いバスの、いちばん後ろの窓に、灰色のカーディガンの老人が座っていた。膝の上に、黒い猫の像を抱いている。
# speaker: narrator
老人はこちらに気づくと、窓ごしに、深々と会釈をした。
{ cond("seen eg_cairo_caper_metro"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    あっ、地下鉄の……！　また猫を抱いてる。わたしのかばんにも、一匹いるのに
    # speaker: eg_margaret
    # unnamed
    二匹目。……あなたが、保管している側ですね。保管料の件は、別紙で
}
{ cond("seen eg_luxor_caper_terrace"):
    # speaker: heroine
    # emotion: teasing
    あの人、ルクソールの神殿にもいました。猫を、いちばん奥の部屋に返そうとしてた
    # speaker: eg_margaret
    # unnamed
    神殿にまで。……出張費が、また増える
}
# speaker: eg_margaret
# cutin: name
失礼。名乗るのが遅れました
# speaker: narrator
差し出された名刺には、こう刷ってあった。「ドーズ損害調査事務所　調査員　マーガレット・ドーズ（ベイカー通り支店）」
# speaker: heroine
# emotion: surprised
ベイカー通り……
# speaker: eg_margaret
郵便受けを一つ、借りています。住所は大事ですから
# speaker: eg_margaret
保険の調査です。依頼主は、守秘義務。追っているのは、あのバスの後ろの窓の男。オットー・ベルク。呪いの猫の窃盗、三か国目です
# speaker: narrator
彼女は帽子のひさしを指で上げ、{heroine_name}の顔と靴を、上から下まで見た。
# speaker: eg_margaret
あなたは、昨夜よく眠れなかった。靴の砂はギザの台地。それから、お連れの方とは、喧嘩をしたばかり
# speaker: heroine
# emotion: teasing
よく眠れました。砂は、宿の玄関のです。喧嘩も、まだしてません
# speaker: eg_margaret
……「まだ」。そこだけは当たりですね
# speaker: narrator
バスが車線を変えた。タクシーは、その後ろの荷台の車につかまって、動かなくなった。
# speaker: narrator
マーガレットはケープの内から薄い冊子を出し、ペンで何か書きつけて、一枚ちぎった。
# speaker: eg_margaret
どうぞ。相乗りの協力費、百五十ポンド。追跡の車両を提供していただいたので
# speaker: heroine
# reaction: heroine,surprised_big,question
わたしたちが、払うんですか？　乗ってきたのは、そっちなのに
# speaker: eg_margaret
提供していただいた、という形にすると、書類がきれいなんです
* [This is our taxi. You should pay. # option: you_pay # translation: これはわたしたちのタクシーです。払うのはそっちでしょう。]
    # rel: trust +1
    # speaker: heroine
    # emotion: serious
    そうです。払いません。わたしたちのタクシーです
    # speaker: narrator
    {heroine_name}は請求書を、元の折り目のとおりにたたんで、マーガレットのケープの合わせ目に差しこんだ。
    # speaker: eg_margaret
    ……相乗り割引、ということにしましょう。今回だけ
    # speaker: narrator
    マーガレットは小銭を数えて、運転手の肩ごしに差し出した。運転手は、黙って受け取った。
* [Why are you chasing him? # option: why_chase # translation: どうしてあの人を追ってるんですか。]
    # speaker: eg_margaret
    回収です。彼が猫を持っていく。わたしが取り戻す。回収費を、彼に請求する
    # speaker: narrator
    めくれた冊子の控えには、同じ宛名が何枚も並んでいた。「オットー・ベルク様　回収費」。どの控えにも、「受領」の判が押してある。
    # speaker: heroine
    # reaction: heroine,surprised,question
    ……追いかけてる相手に、請求してるんですか？　それで、あの人、払うんですか？
    # speaker: eg_margaret
    払いますよ。必ず、期日の前に。あの人のいいところは、それだけです
    # speaker: heroine
    # emotion: teasing
    それだけ、って言いながら、ちょっとうれしそう
    # speaker: eg_margaret
    請求書が通るのは、うれしいものです
* [Driver, could you stop here? # option: stop_here # translation: 運転手さん、ここで止めてもらえますか。]
    # speaker: eg_cairo_caper_driver
    はいよ
    # speaker: narrator
    タクシーが路肩に寄ると、マーガレットは扉を開けて、渋滞の車の間へ降りた。
    # speaker: eg_margaret
    ちょうどよかった。ここからは徒歩で追います。……協力費は、宿に送ります
    # speaker: heroine
    # emotion: exasperated
    宿、教えてません！
    # speaker: narrator
    返事はなかった。鹿撃ち帽は、車の屋根の間を、バスのほうへ遠ざかっていった。
-
# speaker: narrator
バスの後ろの窓で、オットーが猫の前足を持ち上げて、こちらへ小さく振らせた。
# speaker: narrator
博物館の前で降りるとき、運転手が、後ろの座席から紙を一枚つまみ上げた。マーガレットの冊子の、ちぎった一枚だった。
# speaker: narrator
宛名は「運転手様」。「追跡の運転についての助言料　五十ポンド（相乗り割引後）」
# speaker: eg_cairo_caper_driver
……俺が、払う側なのか
# speaker: heroine
# reaction: heroine,exasperated,sweat
払わないでくださいね
# speaker: eg_cairo_caper_driver
払うもんか。……割引って、いくら引いてあるんだ
-> END

// 【ぶつかる場面】カイロの宿、眠る前（ルクソールから戻った後の夜。三人の寄り道のうち二つ以上を見ていれば）
// 意図：マーガレットが「関係者を全員、ロビーに集めました」（探偵ものの山場への目くばせ）。犯人は、と言う前に、オットーが手を挙げてしまう。
// ハリソンは巻き尺でオットーの手首を「確保」する。ナビールは普通の人のまま、受付で台帳を閉じるだけ。
// マーガレットのかばんが倒れて、同じ猫が受付の台に何匹も転がり出る。
// 彼女の見せ場（型 11 役割の交換）：彼女が探偵の役を取る。猫の底の札の字と、マーガレットの請求書の字を並べる。
// それから、オットーのレシートを並べて「これ、泥棒じゃなくて、お買い物です」。
// 反転：オットーは、札を書いたのがマーガレットだと分かっても、「でも、書いてありますから」と猫を信じたまま。マーガレットは認めず「鑑定書です」と言い張る。
// ハリソンは「冒険の終わりは、宝を元の場所に返すことだ」と、屋台に返しに行きたがる。
// 結末（主人公の選択）：屋台に返す（三人が一列になって夜の街へ）／一匹をオットーのものにする（追う物がなくなったマーガレットが、新しい請求書を書く）／
// マーガレットに返して事件を閉じる（閉じられない。彼女はこっそり一匹をオットーのポケットに戻す。それを彼女だけが見る）。三人は、どれでも互いがいないと困る。
// 推理クイズにはしない（推理クイズは6本ある。時点の場面に置けるのは推理クイズだけなので、クイズを入れずに、彼女の推理として書いた）。
=== eg_cairo_caper_lobby ===
# scene: encounter
# title: 全員、ロビーへ
# at: hotel cairo_hotel
# priority: -2
# when: city luxor
# when: time night
# when: condition eg_caper_two_seen
# person: eg_margaret
# person: eg_otto
# person: eg_harrison
# sources: none
# background: eg_bg_cairo_hotel
# speaker: narrator
宿の扉を押すと、ロビーの椅子が、いつもと違う並び方をしていた。半円に、受付の台のほうを向いて。
# speaker: narrator
その真ん中に、鹿撃ち帽の女の人が立っていた。
{ cond("seen eg_cairo_caper_taxi"):
    # speaker: eg_margaret
    お待ちしていました。タクシーではどうも。協力費の件は、のちほど
- else:
    # speaker: eg_margaret
    # cutin: name
    マーガレット・ドーズ。損害の調査をしています。同じ宿でした。お待ちしていました
}
# speaker: eg_margaret
関係者を、全員、ロビーに集めました。お座りください。そちらの二つが、あなたがたの席です
# speaker: narrator
半円の椅子には、もう二人が座っていた。
# speaker: narrator
灰色のカーディガンの老人が、膝の上で、黒い猫の像を両手で包んでいる。
{ cond("seen eg_cairo_caper_metro"):
    # speaker: eg_otto
    これは、地下鉄のお客さま。お預けしたものは、お変わりなく？
- else:
    # speaker: eg_otto
    # cutin: name
    オットー・ベルクと申します。怪盗紳士を、しております
}
# speaker: narrator
その隣で、つば広の帽子の男が、椅子に浅く腰かけていた。腰に革の上着を巻き、ベルトには鉄の巻き尺。いつでも立てるように、片足を前に出している。
{ cond("seen eg_luxor_caper_terrace"):
    # speaker: eg_harrison
    また会ったな。葬祭殿の坂で、猫を止めてくれた人だ
    # speaker: heroine
    # emotion: teasing
    蛇の絵、まだ怖いですか
    # speaker: eg_harrison
    ここには描いてない。さっき、全部の壁を見て回った
- else:
    # speaker: eg_harrison
    # cutin: name
    ハリソン・オコーネル。冒険家だ。この人を、ルクソールから追ってきた
    # speaker: heroine
    # reaction: heroine,surprised,question
    ハリソン……オコーネル……？　どこかで、聞いたような
    # speaker: eg_harrison
    よく言われる。誰に似てるのかは、誰も最後まで言わない
}
# speaker: narrator
受付の台の向こうで、ナビールが台帳を閉じた。
# speaker: eg_nabil
ドーズさまが、皆さまをお呼びになりました。わたくしは呼ばれておりませんが、ここにおります。仕事ですので
# speaker: eg_margaret
では。呪いの猫事件。カイロで、ルクソールで、また、カイロで。この猫を持ち去った犯人は——
# speaker: eg_otto
はい。わたくしです
# speaker: narrator
オットーが、まっすぐに手を挙げていた。
# speaker: eg_margaret
……まだ、言っていません
# speaker: eg_otto
お呼びがかかる前に、お返事をする癖がございまして
# speaker: eg_harrison
よし。確保だ
# speaker: narrator
ハリソンが立ち上がり、ベルトの巻き尺を、鞭のように引き出した。鉄の帯が、しゃっと鳴って、オットーの両手首に一周、巻きつく。
# speaker: eg_harrison
手首まわり、十六センチ。……細いな。ちゃんと食べてるのか
# speaker: eg_otto
おかげさまで、三食
# speaker: eg_margaret
確保は、わたしの書類がそろってからです。勝手に巻かないで。……巻くなら、巻き尺の使用料を
# speaker: narrator
マーガレットは足もとの大きな布のかばんを持ち上げようとして、持ち手の片方を取り落とした。
# se: impact_thud
# speaker: narrator
かばんが倒れた。口から、黒い猫が転がり出た。一匹、二匹、三匹。受付の台の前の床で、四匹目が、くるりと回って止まった。
# speaker: narrator
どれも、同じ顔をしていた。黄色い目が、同じだけずれている。
{ cond("flag eg_caper_cat_in_bag"):
    # speaker: narrator
    {heroine_name}は、自分のかばんから新聞紙の包みを出して、ほどいた。五匹目。やはり、同じ顔だ。
    # speaker: heroine
    # reaction: heroine,surprised_big,sweat
    ……この子、一人っ子じゃなかったんだ
}
# speaker: narrator
ナビールが台の向こうから出てきて、黙って猫を拾い、台の上に一列に並べた。頭の向きを、そろえて。
# speaker: eg_nabil
お忘れ物は、このように並べるのが、この宿のやり方です
# speaker: narrator
並んだ猫を、{heroine_name}は一匹ずつ見ていった。それから、いちばん端の一匹を取って、ひっくり返した。
# speaker: heroine
# emotion: serious
……ちょっと、いいですか
# speaker: narrator
底の「GENUINE CURSE」の札の端が、少しめくれている。下から、もう一枚の小さなシールがのぞいていた。
# speaker: heroine
シールの下に、もう一枚。「ハーン・ハリーリ　三十ポンド」。……お土産の値札です
# speaker: heroine
それと、マーガレットさん。請求書を、一枚、見せてもらえますか
{ cond("seen eg_cairo_caper_taxi"):
    # speaker: heroine
    # emotion: teasing
    タクシーのときの、百五十ポンドのでいいです。まだ、持ってますから
}
# speaker: narrator
差し出された請求書の、いちばん下の署名を、彼女は猫の底の札の隣に置いた。
# speaker: narrator
「Dawes」の D と、「GENUINE」の G。どちらも、書きはじめに、同じ小さな輪を一つ作ってから、線を引いている。
# speaker: heroine
同じ字です。この札を書いたのは、マーガレットさん
# speaker: eg_margaret
鑑定書です
# speaker: heroine
# emotion: serious
鑑定書。……それから、オットーさん。レシート、全部持ってますか
# speaker: eg_otto
もちろんでございます。控えは、すべて
# speaker: narrator
巻き尺を手首に巻いたまま、オットーは胸のポケットから、輪ゴムでとめたレシートの束を出した。どの紙にも、同じ丁寧な字。「呪いの猫　一点　三十ポンド。代金は、置いてあった所に置きました」
# speaker: heroine
……整理しますね
# speaker: heroine
マーガレットさんが、ハーン・ハリーリの屋台で、猫を一匹三十ポンドで買う。底に札を書いて、オットーさんの通る所に置いておく
# speaker: heroine
オットーさんが、それを持っていく。持っていくときに、そこへ三十ポンドを置いていく
# speaker: heroine
それから、マーガレットさんが猫を取り戻して、オットーさんに回収費を請求する。オットーさんは、払う
# speaker: narrator
彼女は指を三本立てたまま、首をかしげた。
# speaker: heroine
……置いてあった三十ポンドは、誰が拾ってるんですか
# speaker: eg_margaret
拾得物として、わたしが預かっています
# speaker: heroine
……そもそも、どうして猫を置くんですか
# speaker: eg_margaret
事件が閉じたら、支店も閉じます。ベイカー通り支店の調査員は、わたし一人ですので
# speaker: heroine
# emotion: teasing
じゃあ、猫の代金は、ちゃんと払われてます。オットーさん。これ、泥棒じゃなくて、お買い物です
# speaker: narrator
ロビーが静かになった。ナビールが、台帳を開いて、また閉じた。
# speaker: eg_otto
……でも、書いてあります
# speaker: narrator
オットーは、手首の巻き尺ごと、端の猫を引き寄せた。
# speaker: eg_otto
「GENUINE」と。誰が書いたかは、存じませんでしたが、書いてある以上、そう読むのが、礼儀でございます
# speaker: heroine
# reaction: heroine,surprised,sweat
そこは、変わらないんだ……
# speaker: eg_harrison
待て。じゃあ、ぼくが三日追いかけた事件は
# speaker: narrator
ハリソンの手の中で、巻き尺が、しゅるしゅると元に戻っていった。帽子のつばが、少し下がる。
# speaker: narrator
それから、つばが、また上がった。
# speaker: eg_harrison
いや。なら、話は簡単だ。冒険の終わりは、いつも一つしかない。宝を、元の場所に返す
# speaker: eg_harrison
ハーン・ハリーリの、その屋台だ。五匹……いや、何匹でも。ぼくが、返しに行く
# speaker: eg_margaret
返されると、事件が閉じてしまうのですが
# speaker: eg_otto
返されると、また買いに行かねばなりませんが
# speaker: narrator
三人が、そろって、こちらを見た。並んだ猫も、ずれた目で、こちらを見ている。
# speaker: eg_margaret
では、お二人に決めていただきましょう。証人料は、決めた後で
# speaker: heroine
# emotion: teasing
払いません。……運んだのは、わたしたちのほうです。運び賃をいただきたいくらい
# speaker: eg_margaret
……検討します
* [Return them to the shop. # option: return_to_shop # translation: お店に返そう。]
    # speaker: eg_harrison
    聞いたか。返還だ。ぼくの初めての、本物の返還だ
    # speaker: narrator
    ハリソンは猫を一匹ずつ、革の上着にくるんで抱えた。
    # speaker: eg_nabil
    市場は、明日の朝になさってはいかがでしょう
    # speaker: eg_harrison
    冒険は、朝を待たない。……いや、待つか。待とう。開く時刻を、教えてもらえるか
    # speaker: narrator
    結局、ハリソンは上着の包みを抱えたまま、ロビーの椅子で朝を待つことにした。
    # speaker: narrator
    オットーは、その隣の椅子に移った。屋台が開いたら、一匹、自分で買うのだという。札は、ドーズさまに書いていただきます、と言っている。マーガレットは、その隣に。書き賃を請求できるように。
    # speaker: heroine
    # emotion: smile
    三人とも、朝まで並んで待つんだ。……ねえ、なんだか、ちょっと楽しそう
* [Let Mr. Berg keep one. He paid for it. # option: let_him_keep # translation: オットーさんに一匹あげよう。お金、払ってるんだし。]
    # speaker: narrator
    {heroine_name}は、端の一匹をオットーの手のひらに載せた。ハリソンが、黙って巻き尺をほどく。
    # speaker: eg_otto
    わたくしの、もの……
    # speaker: narrator
    オットーは、拡大鏡をはめた目で、猫をいつまでも見ていた。底の札も、ずれた目も、全部。
    # speaker: narrator
    マーガレットは、しばらく、何も持たずに立っていた。追う物がなくなった人の立ち方だった。
    # speaker: narrator
    それから、冊子を出して、一枚書いた。
    # speaker: eg_margaret
    オットー・ベルク様。所持の確認費。毎月
    # speaker: eg_otto
    お預かりいたします。期日の前に、必ず
    # speaker: heroine
    # emotion: teasing
    ……毎月、会う約束になっちゃった
* [Ms. Dawes, take them back. Case closed. # option: case_closed # translation: マーガレットさん、引き取ってください。これで解決です。]
    # speaker: eg_margaret
    解決……は、書類がそろってからです。報告書と、受領書と、関係者の署名と
    # speaker: narrator
    マーガレットは猫を一匹ずつ、布のかばんに戻していった。オットーが、それを名残惜しそうに見ている。
    # speaker: narrator
    最後の一匹をしまうとき、マーガレットの手が、すっと横へ流れた。
    # speaker: narrator
    猫は、オットーのカーディガンのポケットに、するりと入っていった。オットーは気づいていない。ハリソンは、天井の高さを測っていた。
    # speaker: narrator
    見ていたのは、{heroine_name}と、こちらだけだった。目が合うと、マーガレットは帽子のひさしを、指で少し下げた。
    # speaker: heroine
    # emotion: smile
    ……書類、そろわないといいですね
    # speaker: eg_margaret
    そろいませんよ。そろったことが、ないんです
-
# speaker: narrator
部屋へ上がる階段の途中で、{heroine_name}は一度だけふり返った。
# speaker: narrator
ロビーでは、ハリソンが猫の数をもう一度数え、オットーがレシートの束を数え、マーガレットが請求書を数えていた。
# speaker: heroine
# emotion: happy
怪盗と、探偵と、冒険家。……エジプトに来て、いちばん知らない種類の人たちだった
-> END
