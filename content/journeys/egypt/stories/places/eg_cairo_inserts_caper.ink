INCLUDE modules.ink
-> DONE

// 通し線「心臓のスカラベ」（2026-11-30 に作り直した。REWRITE_20261130 8章「役は演じきる。笑いは話から出す」）。
// 前の稿（呪いの猫：代金を払う怪盗・ボトルから逃げる冒険家・外れる探偵）は、役を崩して笑いを取っていたのでやめた。
// 今の稿は、三人とも役を本気で生きる。笑いは、本気の三人がぶつかる状況と、計画の狂いから出す。
//
// 狙う物：緑の石の、心臓のスカラベ（手のひらほど）。西岸の崖の谷あいの、新しい盗掘の穴から持ち出された物（架空の出来事。実在の墓・人と結び付けない）。
// 国の外の買い手（名前も国も出さない）のために、薄い色のスーツの運び屋の男（せりふなし）が、偽の書類（「無地の石の写し。土産品」）を付けて国の外へ運ぼうとしている。
// 運び屋も買い手も、エジプトの人ではない。警察・役所・博物館は出さない（出すときも、ふつうに働く所として）。盗む・運び出す手口は書かない。腕前は、結果と一瞬で見せる。
//
// 三人（progression/story.json の people）。三人がそろうのは、山場（カイロの宿のロビー）の一回だけ。ほかの回は一人か二人。
// - オットー・ベルク（eg_otto、61）：怪盗紳士。盗むのは、盗まれた物だけ。返す先は、持ち主の土地。名刺「持ち主のもとへ。——O.B.」を残す。
//   変装（ギザでは写真屋、ルクソールでは外国人の団体の添乗員）。弱さ（美学）：返すのは自分の手と自分の名刺で、劇的に。物がどこから出たかは「帰れば分かる」と軽く見る。
//   声：丁寧で軽い。古風。ヒロインを「お嬢さん」と呼ぶ。怪盗ものへの目くばせ（名刺・変装・片眼鏡・白いカーネーション）。
// - マーガレット・ドーズ（eg_margaret、54）：保険の調査員（どこにも属さない。依頼ごとに雇われる）。本当に鋭い。観察から、一瞬で正しく言い当てる。
//   倫理が危うい：運び屋の荷の「輸送保険」の依頼で、書類どおりの物を書類どおりの所へ戻せば報酬が出る。書類が怪しいことに、見ないふりができる。
//   声：短く、順番に言う。料金を言う。探偵ものへの目くばせ（鹿撃ち帽・拡大鏡・「初歩的なことです」）。
// - ハリソン・オコーネル（eg_harrison、41）：冒険家。どこかの調査隊の測量係（名前は出さない）。崖の谷あいで新しい盗掘の穴を見つけ、夜に一人で下りて測った。
//   欲しいもの：物を、出た穴の記録と一緒に帰すこと（どこから出たか分からない物は、半分しか帰っていない）。弱さ：蛇が大嫌い（それでも下りる）。手順を飛ばして一人で突っこむ。
//   声：ぶっきらぼうで、数字が正確。冒険映画への目くばせ（つば広の帽子・革の上着・鞭・蛇・名前のもじり）。
//
// 筋の骨組み：
// 1 ギザ（オットーとマーガレット）：写真屋に化けたオットーが、二人の写真を撮る間に、運び屋のかばんからスカラベを抜く。マーガレットは一瞬で、それを見抜く。
// 2 大エジプト博物館へのタクシー（マーガレット）：彼女が、怪盗から連絡が来たら知らせてくれと、二人を雇おうとする。偽の書類を見せる。
// 3 ルクソールの宿のテラス（ハリソンとオットー。ギザの後だけ）：ハリソンが添乗員に化けたオットーを追いつめる。二人の「返し方」の違いがぶつかる。
//   オットーは、近くの卓の運び屋を盾にして動けなくし、カイロの宿へ皆を呼ぶ。
// 4 カイロの宿のロビー（三人）：三人が手を組み、それぞれが小さく裏切る。最後の一手は、オットーがスカラベを、いちばん正直な運び手（ヒロイン）に預けていたこと。
//   ヒロインが、さっき見た裏の字がないことで偽物を見抜き、誰に託すかを決める。託した理由は、写真の裏にオットーの字で書いてある（どの道でも読む）。
// 2章の決まり：「知っていた」型・白状の反転を使わない（オットーの最後の一手は、隠していた本音ではなく、その場の手）。主題を台詞で言い切らない。インド編の筋と重ねない。

// 【1】大スフィンクス（本筋の後。観察を進めたとき。案内の「初めて見る」一言を先に通す）
// 意図：オットーとマーガレットの初めての顔。写真屋（オットー）が、二人に「スフィンクスを手のひらに載せる」写真を撮らせる。その間に、柵のそばの運び屋のかばんが軽くなる。
// オットーは、彼女のかばんの紐を一度直した（運ぶ道具にした。行きも帰りも）。結果だけ見せる。手口は書かない。
// マーガレットは、紐の穴の位置の違いから、一瞬で言い当てる。かばんの中には名刺だけが残っている。
// 彼女の判断（選択）：写真屋がどちらへ行ったかを、マーガレットに言うか、黙るか、持ち主は誰かを聞くか（フラグ eg_caper_covered_otto：黙った。山場が読む）。
// 笑い：彼女が、写真屋のノートに自分で宿の名前を書いてしまったと気づく締め。
=== eg_cairo_caper_sphinx ===
# scene: encounter
# title: 手のひらのスフィンクス
# at: visit cairo_great_sphinx
# priority: after observe
# person: eg_otto
# person: eg_margaret
# sources: none
# background: eg_bg_cairo_great_sphinx
# speaker: narrator
見物の台から下りる石段の途中に、三脚を立てた男がいた。麻の白い上着。胸に白いカーネーション。首から、古いカメラを下げている。
# speaker: eg_otto
# unnamed
お二人で、一枚いかがです。スフィンクスを、お嬢さんの手のひらに載せてさしあげましょう
# speaker: heroine
# reaction: heroine,surprised,sparkle
あ、それ、見たことある。手の上に、スフィンクスが乗ってる写真
# speaker: eg_otto
# unnamed
お代は、お写真がお気に召したら。……はい、一歩だけ右へ。かばんが写りますので、紐を少し
# speaker: narrator
男の指が、{heroine_name}の肩のかばんの紐に触れ、すぐ離れた。何をしたのか、分からないくらいの短さだった。
# speaker: narrator
少し離れた柵のそばで、薄い色のスーツの男が、黒い書類かばんを足もとに置いて、電話をしていた。
# speaker: narrator
そのさらに向こうで、鹿撃ち帽の女の人が、日よけの下から、スーツの男だけを見ている。
# speaker: eg_otto
# unnamed
手のひらを、上に。指は、少しだけ丸めて。……もう少し。はい、王さまが乗りました
# speaker: heroine
# emotion: happy
乗った？　わたしから見えないのが、くやしい
# speaker: narrator
シャッターの音が三回。男は三脚を畳みながら、スーツの男の後ろを「失礼」と一声かけて通り、こちらへ戻ってきた。
# speaker: eg_otto
# unnamed
お写真は、お宿へお届けします。お名前と、お宿を、こちらに
# speaker: narrator
差し出された手帳に、{heroine_name}が宿の名前を書く。男は帽子のつばに指を当て、団体客の流れの中へ入っていった。
# speaker: narrator
スーツの男が電話を切り、書類かばんを持ち上げた。三歩歩いて、止まった。もう一度、持ち上げ直す。
# speaker: narrator
男はかばんを開け、中を見て、顔の色を変えた。それから誰とも目を合わせずに、台地の出口のほうへ足早に去っていった。
# speaker: narrator
鹿撃ち帽が、日よけから出た。まっすぐ、こちらへ来る。
# speaker: eg_margaret
# cutin: name
マーガレット・ドーズ。保険の調査をしています。……かばんを、見せていただけますか
# speaker: heroine
# reaction: heroine,surprised_big,question
え、わたしの？
# speaker: eg_margaret
三分前、あの写真屋は、あなたのかばんの紐を直しました。左の肩。紐の留め金の位置が、今、二つ穴ずれています
# speaker: eg_margaret
重い物を一度入れると、紐はこうなる。出した後に、元の穴へ戻すほどの時間は、彼にもなかった
# speaker: narrator
{heroine_name}がかばんの口を開ける。財布も、水も、そのままだった。そのいちばん上に、見覚えのない小さな名刺が一枚、のっていた。
# speaker: heroine
「持ち主のもとへ。——O.B.」
# speaker: eg_margaret
オットー・ベルク。名刺を残す泥棒です。盗まれた物しか盗まない、と本人は言っている
# speaker: eg_margaret
あなたのかばんは、今、二回運び屋をしました。行きと、帰り。スーツの男のかばんから、写真屋のポケットまで。……初歩的なことです
# speaker: heroine
# emotion: serious
何を、運んだんですか
# speaker: eg_margaret
石のスカラベが一つ。わたしの依頼人が、その輸送に保険をかけています
# speaker: narrator
{heroine_name}は、写真屋が入っていった団体客の流れを見た。赤い旗の団体が、バスの列のほうへ向かっている。白いカーネーションが一つ、その中で揺れていた。
* [She's looking at the red-flag group. # option: tell_margaret # translation: 彼女、赤い旗の団体のほうを見てます。]
    # speaker: heroine
    # emotion: serious
    ……赤い旗の団体です。カーネーションの人、あの中に
    # speaker: eg_margaret
    ありがとう。協力費は、のちほど
    # speaker: narrator
    マーガレットは帽子を押さえ、バスの列へ走った。バスが一台、出ていく。彼女はその前で止まり、ナンバーを手帳に書きつけて、戻ってこなかった。
    # speaker: heroine
    一台、間に合わなかった……
* [We didn't see where he went. # option: cover_otto # translation: どっちへ行ったか、見てません。]
    # set: eg_caper_covered_otto
    # speaker: narrator
    {heroine_name}は、赤い旗から目を離さないまま、何も言わなかった。
    # speaker: eg_margaret
    ……そうですか
    # speaker: narrator
    マーガレットは{heroine_name}の目の向きを、ほんの一瞬だけ見た。それから、何も言わずに、赤い旗の団体のほうへ歩きだした。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    見られた。……言わなくても、見てる方向で分かっちゃうんだ
* [Who does it really belong to? # option: whose_is_it # translation: 本当は、誰の物なんですか。]
    # speaker: eg_margaret
    書類の上では、買い手の物です
    # speaker: heroine
    # emotion: serious
    書類の上じゃなかったら？
    # speaker: narrator
    マーガレットは答えなかった。手帳を閉じ、名刺を指でつまんで、もう一度読んだ。
    # speaker: eg_margaret
    その質問には、料金表がありません。……失礼
    # speaker: narrator
    鹿撃ち帽は、団体客の間をまっすぐ抜けていった。迷いのない歩き方だった。
-
# speaker: narrator
二人だけが残った。台地の風が、名刺を{heroine_name}の指の間でぱたぱたと鳴らした。
# speaker: heroine
# reaction: heroine,surprised,sweat
……待って。わたし、あの人の手帳に、宿の名前を書いた
-> END

// 【2】大エジプト博物館へのタクシー（ギザの後。宿から乗るときだけ。動く前。山場の後は起きない）
// 意図：マーガレットの本気。宿の前で待っていて、二人のタクシーに乗りこむ。彼女は二人を、怪盗の連絡を知らせる協力者として雇おうとする。
// 偽の書類を見せる。「無地の石の写し。土産品」なのに、輸送保険の額が桁ちがいに高い。彼女自身は、そのずれを見ないふりをしている。
// 彼女の判断（選択）：前金を受け取る（フラグ eg_caper_took_fee）／断る／書類が嘘だったらどうするのかを問う（フラグ eg_caper_margaret_doubt）。
// 締め：降りるとき、彼女が運転手のタイヤの空気の少なさを言い当てる（本当に鋭いことの笑い）。運転手は普通の人。
=== eg_cairo_caper_taxi ===
# scene: encounter
# title: 書類どおりの物
# at: trip taxi from cairo_hotel to cairo_gem
# priority: -1
# when: seen eg_cairo_caper_sphinx
# until: seen eg_cairo_caper_lobby
# person: eg_margaret
# sources: none
# background: default_scene
# ambience: eg_amb_taxi_traffic
# speaker: narrator
タクシーが宿の前を出ようとしたとき、後ろの扉が開いた。
# speaker: narrator
鹿撃ち帽が、{heroine_name}の隣に滑りこんでくる。膝の上に、薄い書類ばさみ。
# speaker: eg_margaret
大エジプト博物館まで、ご一緒します。料金は、わたしが半分持ちます
# speaker: eg_cairo_caper_driver
……お知り合い？
# speaker: heroine
# emotion: exasperated
ギザで、知り合いました。たぶん
# speaker: eg_margaret
宿は、あなたが写真屋の手帳に書いたので、わたしにも読めました。字が大きかった
# speaker: heroine
# reaction: heroine,surprised_big,sweat
読めたんですか、あの距離で
# speaker: eg_margaret
逆さの字を読む練習を、少し。……本題です
# speaker: narrator
マーガレットは書類ばさみを開き、一枚を{heroine_name}の膝に置いた。英語の、きちんとした書式の書類だった。
# speaker: eg_margaret
運び屋の荷の書類の写しです。「石のスカラベ。無地の写し。土産品」。その輸送に、わたしの依頼人が保険をかけた
# speaker: narrator
{heroine_name}は書類を上から下まで読み、いちばん下の数字で、指を止めた。
# speaker: heroine
# emotion: serious
……土産の写しに、この保険の額？　桁が、三つくらい多いです
# speaker: eg_margaret
保険は、物にかけるものではありません。書類にかけるものです
# speaker: eg_margaret
わたしの仕事は、書類どおりの物を、書類どおりの所へ戻すこと。戻せば、回収額の一割が、わたしに入る
# speaker: eg_margaret
怪盗は、必ずあなたがたに連絡してくる。写真を届けると言ったでしょう。あの男は、約束は守る。……連絡が来たら、わたしに知らせてください。前金を、二百ポンド
# speaker: narrator
マーガレットは、紙幣を二枚、書類の上に重ねた。
* [All right. We'll let you know. # option: take_fee # translation: 分かりました。知らせます。]
    # money: +200
    # set: eg_caper_took_fee
    # speaker: narrator
    紙幣は、こちらの手に移った。マーガレットは小さくうなずき、領収書を一枚ちぎった。
    # speaker: heroine
    # emotion: worried
    ……受け取っちゃったね。これで、わたしたち、あの人の側なんだ
    # speaker: eg_margaret
    書類の上では、そうです
* [No. We won't sell anyone out. # option: refuse_fee # translation: いいえ。誰かを売るようなことはしません。]
    # speaker: heroine
    # emotion: serious
    お断りします。あの写真屋さんが何をしたにしても、わたしたちが売る話じゃないです
    # speaker: eg_margaret
    売る、ではなく、知らせる、です。……でも、いいでしょう。断る人の顔は、覚えておきます。後で役に立つので
* [What if the papers are lying? # option: papers_lie # translation: もし、書類が嘘だったら？]
    # set: eg_caper_margaret_doubt
    # speaker: narrator
    マーガレットの指が、紙幣の上で止まった。
    # speaker: eg_margaret
    書類が嘘なら、依頼人は依頼人ではなくなる。嘘の書類の物を回収しても、わたしには一ポンドも入りません
    # speaker: heroine
    # emotion: serious
    それって、困るのは、お金の話だけですか
    # speaker: narrator
    マーガレットは紙幣を引っこめ、書類ばさみを閉じた。しばらく、窓の外の車の列を見ていた。
    # speaker: eg_margaret
    ……だから、嘘でないことを、祈っています。祈るのは、仕事に入っていませんが
-
# speaker: narrator
博物館の前で、タクシーが止まった。マーガレットは料金の半分をきっちり数えて、運転手の肩ごしに差し出した。
# speaker: eg_margaret
それから。左の後ろのタイヤ、空気が少ない。曲がるたびに、車が左へ沈んでいました
# speaker: narrator
鹿撃ち帽は、それだけ言って降りていった。運転手は黙って車を降り、左の後ろのタイヤを、靴の先で一度蹴った。
# speaker: eg_cairo_caper_driver
……本当だ。今朝、入れたのに
# speaker: heroine
# emotion: teasing
わたしたちも、宿の名前から読まれました
-> END

// 【4】山場：カイロの宿のロビー（ルクソールをクリアした後の夜。ギザを見ていて、タクシーかルクソールの宿のテラスのどちらかも見ていれば）
// 意図：三人が、初めてそろう。オットーは自分で皆を呼び、ロビーの窓ぎわの椅子で新聞を読んで待っている（怪盗ものの登場への目くばせ）。
// 1 オットーがスカラベを受付の台に置き、「明朝、三人で、しかるべき所へ。わたしの名刺を添えて」と持ちかける。
//   ハリソンは穴の記録を、マーガレットは書類が嘘だという報告書を、オットーは名刺を、それぞれ添えることで手を組む（思わぬ形で手を組む）。
//   マーガレットの報酬は、書類が偽物だと示せば、依頼人の保険会社から出る（払わずに済んだ保険金の分）。
// 2 オットーは箱を開けたとき、ハリソンに言われて裏の字を見せている。ナビールが金庫に箱をしまう。オットーが帰る。マーガレットがすぐ「金庫を開けて」。
//   箱の石には、さっきの裏の字がない（別の石）。心臓のスカラベを知っていれば彼女が裏を見て言い、知らなければマーガレットが色で気づく。「字がない＝偽物」とは言い切らない。
// 3 本物は、ヒロインのかばんの中にあった。オットーが出ていく前に、彼女の横で長いお辞儀をしたとき、入れていた（ギザと同じ手。マーガレットが言い当てる）。名刺「持ち主のもとへ。お嬢さんの手で。——O.B.」。
//   オットーの裏切りは、マーガレットとハリソンへのもの（二人とも、明朝、それぞれ自分の段取りで持っていくつもりだったことが、その場で分かる）。
// 4 彼女の判断（選択）：誰に託すか。自分たちで持っていく（代償：自分の名前が記録に残る。明日の予定はなくなる）／ハリソン／マーガレット。
// 理由：写真の裏のオットーの字。泥棒の手から返れば泥棒の話になる。だから、三人のどの話にも加わっていない手で（ハリソンの「記録と一緒に」に半分だけ折れた形）。
// テラスで彼女が「運び屋のことも教えて」と頼んでいれば（eg_caper_asked_otto）、追伸があり、ハリソンの帽子の中に受け渡しの場所と日の紙。
// 5 締め：通りの向こうの街灯の下に、白いカーネーション。オットーは、自分の仕事の終わりを見に来ている。マーガレットは、追わない（報告書を書くから）。
// 推理クイズにはしない（時点の場面に置けるのは推理クイズだけで、推理クイズは足さない方針）。彼女の判断と知識で書いた。
=== eg_cairo_caper_lobby ===
# scene: encounter
# title: 持ち主のもとへ
# at: hotel cairo_hotel
# priority: -2
# when: city luxor
# when: time night
# when: condition eg_caper_two_seen
# person: eg_otto
# person: eg_margaret
# person: eg_harrison
# background: eg_bg_cairo_hotel
# speaker: narrator
宿に戻ると、受付のナビールが、白い封筒を一通差し出した。
# speaker: eg_nabil
お写真が届いております。お届けの方は、まだロビーに
# speaker: narrator
封筒の中には、写真が一枚。ギザの台地で撮った一枚だった。{heroine_name}の手のひらの上に、スフィンクスがちょうど乗っている。
# speaker: heroine
# reaction: heroine,happy,sparkle
わ……本当に乗ってる。上手
# speaker: narrator
窓ぎわの椅子で、新聞が一枚、下ろされた。白いカーネーション。片目に、片眼鏡。
# speaker: eg_otto
お気に召しましたか、お嬢さん。お代は、それで十分です
{ cond("seen eg_luxor_caper_terrace"):
    # speaker: heroine
    # emotion: teasing
    ルクソールの宿の、添乗員さんでもありますよね
    # speaker: eg_otto
    旗は、オコーネルさまにお預けしたままです。あれは、よい旗でした
}
# speaker: narrator
宿の扉が二度開いた。一度目は鹿撃ち帽。二度目は、つば広の帽子と、腰の鞭。
{ cond("seen eg_cairo_caper_taxi"):
    # speaker: eg_margaret
    連絡は、いただけませんでしたね。……いえ。こちらで読みました。この宿の名前は、もう二度読んでいる
- else:
    # speaker: eg_margaret
    ギザでは、どうも。宿の名前は、あの手帳から読みました
}
{ cond("seen eg_luxor_caper_terrace"):
    # speaker: eg_harrison
    来てやったぞ、ベルク。名刺に「皆さまの宿にて」と書いてあったからな
- else:
    # speaker: eg_harrison
    # cutin: name
    ハリソン・オコーネル。測量をしている。……崖の谷あいの穴を測った者だ。名刺で呼ばれた
    # speaker: heroine
    # reaction: heroine,surprised,question
    ハリソン……オコーネル……
    # speaker: eg_harrison
    よく言われる。誰に似てるのかは、誰も最後まで言わない
}
{ cond("not seen eg_cairo_caper_taxi"):
    # speaker: eg_margaret
    先に申し上げておきます。運び屋の荷の書類には「無地の石の写し。土産品」とありました。わたしは、その輸送に保険をかけた会社に雇われています
}
# speaker: narrator
オットーは立ち上がり、上着の内から小さな箱を出して、受付の台に置いた。蓋を開ける。
# speaker: narrator
中には、手のひらほどの、緑の石のスカラベ。照明の下で、背中のつやが、ゆっくり動いた。
# speaker: eg_harrison
裏を見せろ
# speaker: narrator
オットーは指先で、スカラベを返した。平らな裏に、細かい字が何行も彫ってある。行の終わり近くに、ほかより丁寧に彫った、ひとまとまりの字。
# speaker: eg_harrison
……名前だ。これで、穴の主が分かる
# speaker: narrator
オットーは、スカラベを元の向きに戻し、箱の中に収めた。
# speaker: eg_otto
皆さまを、お呼びだてしたのは、ほかでもありません。明朝、これを、しかるべき所へ。三人で
# speaker: eg_harrison
三人で、だと
# speaker: eg_otto
オコーネルさまは、穴の記録を。どこから出たかが、お望みでしょう。ドーズさまは、報告書を。書類が嘘だと書けば、保険会社から報酬が出る。払わずに済んだ保険金の、一割
# speaker: eg_otto
わたくしは、名刺を一枚、添えるだけ
# speaker: narrator
マーガレットの眉が、ほんの少し上がった。自分の報酬の計算を、先にされた人の顔だった。
{ cond("flag eg_caper_margaret_doubt"):
    # speaker: eg_margaret
    ……その計算は、タクシーの中で、わたしもしました。この人に、問われたので
- else:
    # speaker: eg_margaret
    ……計算は、合っています。腹が立つほど
}
# speaker: eg_harrison
いいだろう。記録は、ここにある
# speaker: narrator
ハリソンは、汗で角の丸くなった方眼紙を、箱の横に広げた。穴の形と、深さと、底の土の色が、細かい字で書きこんである。
# speaker: narrator
穴の底の図の真ん中に、親指ほどの楕円が一つ、鉛筆で囲んであった。
# speaker: eg_harrison
棺の、胸の上だった場所だ。埃に、これの形の跡が残ってた
# speaker: narrator
三人が、同じ台の上に手を置いた。誰も、握手はしなかった。
# speaker: eg_nabil
では、お品は、朝まで当宿の金庫に。鍵は、わたくしが
# speaker: narrator
ナビールが箱を金庫に納め、鍵を回した。オットーは帽子を取って一礼し、扉の向こうの夜へ出ていった。
# speaker: eg_margaret
ナビールさん。金庫を、開けてください
# speaker: eg_harrison
……やっぱりか
# speaker: eg_margaret
箱を置くとき、あの男の右手は、一度だけ台から離れて、また戻りました。戻った手は、さっきより、ほんの少し低かった
# speaker: narrator
ナビールは黙って、もう一度鍵を回した。箱の中のスカラベは、さっきと同じに見えた。
{ cond("condition eg_caper_knows_belly"):
    # speaker: narrator
    {heroine_name}が、スカラベを指でつまんで、ひっくり返した。心臓のスカラベなら、裏を見る。それだけは、もう知っていた。
    # speaker: heroine
    # emotion: serious
    ……字が、ない。さっきは何行もあったのに。ハリソンさんが、名前だって言った字も
    # speaker: heroine
    同じ石じゃないです
    # speaker: eg_harrison
    よく見てた。……そうだ。これは、別の石だ
- else:
    # speaker: eg_margaret
    色が、一段明るい。照明のせいではありません
    # speaker: narrator
    マーガレットがスカラベをひっくり返した。平らな裏は、つるりとしていた。
    # speaker: eg_harrison
    さっきの字が、ない。……別の石だ
}
# speaker: eg_margaret
無地の石。書類どおりの物、ですね。……書類のほうに、合わせてきた
# speaker: narrator
ハリソンが帽子を床に叩きつけかけて、やめた。マーガレットは、もう扉のほうを見ている。
# speaker: eg_margaret
追っても無駄です。あの男が出ていったのは、もう三分前。それに、出ていくとき、両手は空でした
# speaker: eg_harrison
空？　じゃあ、本物はどこに
# speaker: eg_margaret
出ていく前に、あの男は、この人の横で一度だけ、深くお辞儀をしました。……あのお辞儀は、長すぎた
# speaker: narrator
{heroine_name}の手が、肩のかばんに触れた。紐の留め金が、二つ穴ずれていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……あ
# speaker: narrator
かばんの中の、財布の下に、白いハンカチの包みがあった。ほどくと、緑の石のスカラベ。ひっくり返すと、裏の平らな所に、細かい字が何行も彫ってあった。
# speaker: narrator
その上に、名刺が一枚。
# speaker: heroine
「持ち主のもとへ。お嬢さんの手で。——O.B.」
# speaker: eg_harrison
ギザと同じ手か
# speaker: eg_margaret
ええ。あのとき、あなたは写真を見ていた。今夜は、箱を見ていた
{ cond("seen eg_luxor_caper_terrace"):
    # speaker: eg_harrison
    ルクソールでは「わたくしの手で」と言ったんだぞ、あいつは
- else:
    # speaker: eg_margaret
    名刺を残す泥棒が、自分の手で返さない。……らしくない
}
# speaker: narrator
{heroine_name}は、もう片方の手の写真を見た。お代は、それで十分です、と言われた写真。……裏返した。
# speaker: narrator
裏に、細い万年筆の字が並んでいた。
# speaker: heroine
「泥棒の手から返れば、この石は、泥棒の話と一緒に帰ります。冒険家の手からなら冒険の話に、調査員の手からなら保険の話に」
# speaker: heroine
「この石には、持ち主の話だけを持たせて帰したい。ですから、どの話にも加わっていない方の手で。——O.B.」
# speaker: eg_harrison
……半分は、ぼくの言ったことだ。半分は、あいつの美学だ
{ cond("flag eg_caper_covered_otto"):
    # speaker: eg_margaret
    それに、あなたはギザで、あの男の行き先を黙った。あの男は、それも見ていた
}
{ cond("flag eg_caper_asked_otto"):
    # speaker: heroine
    # emotion: surprised
    下に、小さく。「追伸。テラスでのお尋ねに。オコーネルさまの帽子の中を」
    # speaker: narrator
    ハリソンが帽子を脱いだ。内側の帯に、折りたたんだ紙が一枚、挟まっていた。日付と、場所と、手渡した人の背格好。運び屋の手帳の一頁を、そのまま写したものだった。
    # speaker: eg_harrison
    ……受け渡しの場所だ。穴から、ここまでが、つながる。いつ入れた。握手もしてないのに
}
# speaker: narrator
ロビーが静かになった。ハリソンが、ゆっくりと上着のポケットから、折りたたんだ紙を一枚出して、台に置いた。夜明け前の時刻が書かれた、タクシーの予約票だった。
# speaker: eg_harrison
……朝まで待つ気は、なかった。三人のうちの一人だと言って金庫を開けてもらって、一人で届けるつもりだった。記録と一緒に
# speaker: narrator
マーガレットは、何も出さなかった。ただ、携帯の画面を伏せた。最後に開いていたのは、依頼人への短い文だった。「回収しました」。まだ、送られていない。
{ cond("flag eg_caper_took_fee"):
    # speaker: eg_margaret
    あなたがたは、二百ポンド分、わたしの側です。……書類の上では
}
# speaker: narrator
三人の大人が、それぞれの段取りを台の上に置いたまま、こちらを見ていた。スカラベは、{heroine_name}の手の中にある。
# speaker: heroine
# emotion: serious
……わたしの手で、って書いてあります
* [We'll take it ourselves, with both of your papers. # option: we_take_it # translation: わたしたちで持っていきます。二人の書類と一緒に。]
    # rel: trust +1
    # speaker: heroine
    # emotion: serious
    わたしが持っていきます。ハリソンさんの記録と、マーガレットさんの報告書を、一緒に
    # speaker: heroine
    たぶん、わたしの名前も、どこかの書類に残る。……ちょっと怖い。でも、そうしたい
    # speaker: eg_harrison
    明日の予定は、全部つぶれるぞ。待たされて、同じことを何度も聞かれる
    # speaker: heroine
    # emotion: smile
    じゃあ、待ってる間に、ハリソンさんの穴の話を聞きます。蛇のところから
    # speaker: eg_harrison
    ……そこからは、話さない
* [Harrison, it should go back with your record. # option: harrison_takes # translation: ハリソンさん、記録と一緒に、あなたが返してください。]
    # speaker: narrator
    {heroine_name}は、スカラベをハリソンの方眼紙の、楕円の上に置いた。親指ほどの楕円に、石はちょうど収まった。
    # speaker: eg_harrison
    …………
    # speaker: narrator
    ハリソンは長いあいだ、それを見ていた。それから、台の上の予約票を、二つに破った。
    # speaker: eg_harrison
    一人では行かない。朝、二人とも付いてきてくれ。……証人が要る。ぼくが手順を飛ばさないように
* [Ms. Dawes, write the report that the papers lie. # option: margaret_takes # translation: マーガレットさん、書類が嘘だと、報告書に書いてください。]
    # speaker: heroine
    # emotion: serious
    マーガレットさんに、お願いします
    { cond("flag eg_caper_margaret_doubt"):
        # speaker: heroine
        書類が嘘なら、依頼人は依頼人じゃない。……タクシーで、そう言いましたよね
    - else:
        # speaker: heroine
        書類が嘘なら、あなたの依頼人は、もう依頼人じゃないはずです
    }
    # speaker: narrator
    マーガレットは、伏せた携帯を手に取った。画面の「回収しました」を、一文字ずつ消していく。
    # speaker: eg_margaret
    報酬は、払わずに済んだ保険金の一割。……あの男の計算どおりになるのは、癪ですが
    # speaker: eg_margaret
    明朝、わたしが報告書を持って、ご一緒します。スカラベは、あなたの手で
-
# speaker: narrator
ナビールが、本物のスカラベを、今度は自分の手で金庫に納めた。鍵を回し、その鍵を、自分の胸のポケットにしまう。
# speaker: eg_nabil
朝まで、わたくしがここにおります。仕事ですので
# speaker: narrator
マーガレットが、ふと窓の外を見た。通りの向こうの街灯の下に、白いものが一つ、ぽつんと浮いていた。カーネーションだった。
# speaker: narrator
カーネーションの男は、帽子のつばに指を当てると、街灯の輪の外へ一歩出て、見えなくなった。
# speaker: eg_margaret
自分の仕事の終わりを、見に来たんです。あの男は、必ず見る
# speaker: eg_harrison
追わないのか
# speaker: eg_margaret
追いません。今夜は、報告書を書くので。……一枚目は、あの男が写真の裏に書いてしまいましたが
# speaker: heroine
# emotion: teasing
じゃあ二枚目からですね。……わたしの名前、字、大きく書きます。読みやすいように
-> END
