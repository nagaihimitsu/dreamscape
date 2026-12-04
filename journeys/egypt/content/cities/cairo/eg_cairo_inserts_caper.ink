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
// 4 カイロの宿のロビー（三人）：三人が手を組み、それぞれが小さく裏切る。互いを見張る三人の目の外で、ヒロインと主人公が、三人の腕と裏切りを逆に使い、
//   自分たちの手で、今夜のうちに警察へ返す。三人はそれぞれの形で負けを認める。
// 2章の決まり：「知っていた」型・白状の反転を使わない（出し抜きは、隠していた本音ではなく、その場の手と前の回の仕込みで見せる）。主題を台詞で言い切らない。インド編の筋と重ねない。

// 【1】大スフィンクス（本筋の後。観察を進めたとき。案内の「初めて見る」一言を先に通す）
// 意図：オットーとマーガレットの初めての顔。写真屋（オットー）が、二人に「スフィンクスを手のひらに載せる」写真を撮らせる。その間に、柵のそばの運び屋のかばんが軽くなる。
// オットーは、彼女のかばんの紐を一度直した（運ぶ道具にした。行きも帰りも）。結果だけ見せる。手口は書かない。
// マーガレットは、紐の穴の位置の違いから、一瞬で言い当てる。かばんの中には名刺だけが残っている。
// 彼女の判断（選択）：写真屋がどちらへ行ったかを、マーガレットに言うか、黙るか、持ち主は誰かを聞くか（フラグ eg_caper_covered_otto：黙った。山場が読む）。
// 仕込み：マーガレットの「紐の留め金が二つ穴ずれる」（山場で、彼女がそれで気づく）。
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
// 仕込み：「顔ではなく手を見る」（山場で、彼女の肩を見ていない理由になる）。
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
写真屋の手を見ていたら、手帳も見えました。わたしは、顔ではなく手を見ます。顔は、嘘をつくので。……本題です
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
// 意図（2026-11-30 のユーザーの言葉「ヒロインと主人公が3人を出し抜いて返すくらいのほうがよくないか」から作り直した）：
// 本気の三人が、互いを見張り合っている。素人の二人は見られていない。二人が、三人の腕と裏切りを逆に使って、自分たちの手で返す。三人は最後まで間抜けにしない。
// 1 オットーがスカラベを見せる（ハリソンに言われて裏の字と名前も）。「明朝、三人で、しかるべき所へ」。箱をナビールの金庫へ。
// 2 オットーは箱に入れるとき、本物を抜いて偽物を入れる（マーガレットは見抜く。彼女が見ているのは手）。
//   本物は、マーガレットの目が袖を見ている間に、帰りの会釈で、ヒロインのかばんへ（ギザと同じ手。朝食のときに取り戻すつもり）。
// 3 回収する仕込み：
//   - ギザ：マーガレットが教えた「紐の留め金が二つ穴ずれる」。ヒロインは今夜、それで気づく（ギザは必ず見ている）。
//   - タクシー：マーガレットは「顔ではなく手を見る」。だから、ヒロインの肩は見ていない（見ていなければ、地の文で補う）。
//   - テラス：オットーは、出るときも戻るときも厨房の戸口を使う。ハリソンは、いちばん近い道を行く（夜明け前のタクシーの予約）。見ていなければ、彼女の推測を一言補う。
//   - 知識：心臓のスカラベは、裏を見る（カルナックの屋台かテラス）。見ていなくても、この場面でハリソンが「裏を見せろ」と言うので、彼女は裏を見て確かめられる。
// 4 主人公の一手（選択）：留め金に気づいた彼女の合図を受けて、三人の目をこちらに向けさせない手を選ぶ（眠い客を演じる／マーガレットに報酬の額を聞く／オットーに写真のお代を払う）。
// 5 三人が散る：オットーは表から出て、マーガレットはその袖を追う。ハリソンは部屋へ（夜明け前に、金庫の箱を一人で持ち出すつもり。中は偽物）。
// 6 二人は、ナビールに警察を呼んでもらい、ロビーで、自分たちの手で渡す（警察は正しく受け取る側。名前が記録に残る代償）。
//   彼女の選択：どこから来た物かを、どう言うか（三人の誰の顔を立てるか）。
// 7 三人が戻る（オットーは厨房の戸口から、マーガレットはその後ろから、ハリソンは階段から）。受領の控えを見て、それぞれの形で負けを認める。
//   オットー：名刺「お見事。——O.B.」を置く。マーガレット：報告書を、一枚目から書き直す。ハリソン：予約票を破る。
// 白状・知っていた型の反転は使わない（誰も「実は」と言わない。出し抜きは、その場の手と、前の回の仕込みで見せる）。手口は書かない。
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
    ハリソン・オコーネル。測量をしている。……崖の谷あいの、盗掘の穴を測った者だ。名刺で呼ばれた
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
# speaker: eg_otto
皆さまを、お呼びだてしたのは、ほかでもありません。明朝、これを、しかるべき所へ。三人で
# speaker: eg_otto
オコーネルさまは、穴の記録を。ドーズさまは、書類が嘘だという報告書を。そう書けば、保険会社から報酬が出る。払わずに済んだ保険金の、一割。……わたくしは、名刺を一枚、添えるだけ
# speaker: narrator
マーガレットの眉が、ほんの少し上がった。自分の報酬の計算を、先にされた人の顔だった。
{ cond("flag eg_caper_margaret_doubt"):
    # speaker: eg_margaret
    ……その計算は、タクシーの中で、わたしもしました。この人に、問われたので
- else:
    # speaker: eg_margaret
    ……計算は、合っています。腹が立つほど
}
# speaker: narrator
ハリソンが、汗で角の丸くなった方眼紙を、箱の横に広げた。穴の底の図の真ん中に、親指ほどの楕円が一つ、鉛筆で囲んである。
# speaker: eg_harrison
棺の、胸の上だった場所だ。いいだろう。朝まで待つ
# speaker: eg_nabil
では、お品は、朝まで当宿の金庫に。鍵は、わたくしが
# speaker: narrator
オットーがスカラベを箱に戻し、蓋を閉め、ナビールの手に渡した。
# speaker: narrator
マーガレットは、オットーの手だけを見ていた。ハリソンは、箱だけを見ていた。オットーは、マーガレットの目だけを見ていた。
{ cond("seen eg_cairo_caper_taxi"):
    # speaker: narrator
    顔ではなく手を見る、とタクシーでマーガレットは言っていた。だから彼女は、手より上の、こちらの肩を見ていない。
- else:
    # speaker: narrator
    三人とも、互いの手と目のほうが、ずっと気になるらしかった。こちらの二人を見ている人は、一人もいなかった。
}
# speaker: narrator
ナビールが金庫に箱を納め、鍵を回した。オットーは帽子を取って、一人ずつに会釈をしながら、扉のほうへ歩いていく。最後に、{heroine_name}の横で、少し長く頭を下げた。マーガレットの目は、帽子を持つ彼の右手にあった。
# speaker: eg_otto
よい夜を、お嬢さん。お写真、お気に召して何よりでした
# speaker: narrator
肩のかばんが、ほんの少しだけ重くなった。{heroine_name}は顔を上げたまま、指先だけで紐の留め金に触れた。
# speaker: narrator
二つ、穴がずれていた。
# speaker: narrator
彼女は、何も言わなかった。代わりに、こちらの袖を、指で二度、軽く引いた。……合図だった。
* [Yawn, and say we're going to bed. # option: play_sleepy # translation: あくびをして、もう寝ますと言う。]
    # speaker: narrator
    大きなあくびを一つした。{heroine_name}も、つられたように目をこする。
    # speaker: heroine
    # emotion: smile
    ……わたしも、もう限界。明日、朝が早いんですよね。おやすみなさい
    # speaker: narrator
    三人は、こちらに軽くうなずいただけだった。旅の疲れた客を、本気で見る人はいない。
* [Ask Ms. Dawes how much her fee will be. # option: ask_fee # translation: マーガレットさんに、報酬はいくらになるのか聞く。]
    # speaker: eg_margaret
    払わずに済む保険金が、書類の額のとおりなら……
    # speaker: narrator
    マーガレットは手帳を開き、数字を縦に並べはじめた。彼女の目は、手帳と、オットーの手の間だけを行き来した。
    # speaker: eg_margaret
    ……一割で、これだけ。税の前です
    # speaker: heroine
    # emotion: teasing
    すごい。……その数字、わたしが見ても大丈夫ですか
    # speaker: eg_margaret
    見るだけなら、無料です
* [Tip Mr. Berg for the photo. # option: tip_otto # translation: オットーさんに、写真のお代を渡す。]
    # speaker: narrator
    財布から紙幣を一枚出して、オットーに差し出した。
    # speaker: eg_otto
    これは……。お代は結構と申しましたのに
    # speaker: narrator
    オットーは一瞬だけ迷い、それから、きれいな手つきで紙幣を受け取った。紳士は、差し出された礼を断らない。その一瞬、彼の目は、こちらの手の紙幣にあった。
    # speaker: eg_otto
    では、写真屋の稼ぎとして。……よい夜を
-
# speaker: narrator
オットーは表の扉から、夜の通りへ出ていった。
# speaker: eg_margaret
では、わたしも。……おやすみなさい
# speaker: narrator
マーガレットは、オットーが扉を閉めてから三つ数えて、同じ扉を出た。追う人の歩き方だった。袖の中の本物を、追うつもりなのだろう。
# speaker: narrator
ハリソンは、階段の手すりに手をかけた。上着のポケットから、折りたたんだ紙の端がのぞいている。夜明け前の時刻が書かれた、タクシーの予約票。
{ cond("seen eg_luxor_caper_terrace"):
    # speaker: narrator
    橋は遠い、船は近い、とルクソールで言った人だった。いちばん近い道を行く人は、朝まで待たない。
- else:
    # speaker: narrator
    「朝まで待つ」と言った人のポケットに、夜明け前の予約票。
}
# speaker: narrator
階段の上で、扉の閉まる音がした。ロビーには、ナビールと、二人だけが残った。
# speaker: narrator
{heroine_name}は、かばんの中に手を入れた。財布の下に、白いハンカチの包み。ほどくと、緑の石のスカラベが出てきた。
{ cond("condition eg_caper_knows_belly"):
    # speaker: narrator
    彼女は、まず裏を返した。心臓のスカラベなら、裏を見る。それはもう、知っていた。
- else:
    # speaker: narrator
    彼女は、ハリソンがさっきそうさせたように、裏を返した。
}
# speaker: narrator
平らな裏に、細かい字が何行も。行の終わり近くに、丁寧に彫った、ひとまとまりの字。さっき、ハリソンが名前だと言った字だった。
# speaker: heroine
# emotion: serious
……本物。金庫の箱のほうは、たぶん、違う
# speaker: heroine
オットーさんは、朝ごはんのときに、これをわたしのかばんから取り戻すつもり。マーガレットさんは、オットーさんの袖を追ってる。ハリソンさんは、夜明け前に、金庫の箱を持っていく
# speaker: heroine
三人とも、本気で、お互いを見てた。……わたしたちのことは、見てなかった
# speaker: narrator
彼女は、スカラベをハンカチで包み直して、両手で持った。
# speaker: heroine
# emotion: serious
返しに行こう。朝じゃなくて、今夜。わたしたちの手で
# speaker: heroine
ナビールさん。警察を、呼んでいただけますか。……盗まれた物を、お返ししたいんです
# speaker: narrator
ナビールは、台帳から顔を上げ、彼女の手の中のハンカチを見た。それから、何も聞かずに受話器を取った。
# speaker: eg_nabil
すぐに、お見えになるそうです。……お客さまが、ご自分でお渡しになりますか
# speaker: heroine
はい。わたしが
# speaker: narrator
しばらくして、制服の警察の人が二人、ロビーに入ってきた。一人が、ハンカチの包みを両手で受け取り、裏の字を照明にかざして、ゆっくりうなずいた。
# speaker: eg_cairo_caper_officer
お預かりします。どこで、どのように手に入れたのか、お聞かせください。それから、お名前を
# speaker: narrator
差し出された書類の、名前の欄が、空いていた。{heroine_name}は、ペンを持ったまま、一度だけ、こちらを見た。
# speaker: heroine
# emotion: serious
……わたしの名前、ここに残るんだね。ちょっと怖い。でも、書く
# speaker: narrator
彼女は、大きな字で名前を書いた。それから、どこから来た物かを話しはじめた。
* [Tell them about the pit Mr. O'Connell measured. # option: credit_harrison # translation: オコーネルさんが測った穴のことを話す。]
    # set: eg_caper_credited_harrison
    # speaker: heroine
    崖の向こうの谷あいに、新しい盗掘の穴があります。ハリソン・オコーネルさんという人が、測って、記録を持っています。この石は、棺の胸の上にあったそうです
    # speaker: narrator
    警察の人は、その名前を書きとめ、穴の話の所に線を引いた。
* [Tell them the papers that came with it are false. # option: credit_margaret # translation: いっしょにあった書類が嘘だと話す。]
    # set: eg_caper_credited_margaret
    # speaker: heroine
    これを国の外へ運ぶための書類には、「無地の石の写し」と書いてありました。保険の調査員のマーガレット・ドーズさんが、その書類の写しを持っています
    # speaker: narrator
    警察の人は、その名前を書きとめ、書類の話の所に線を引いた。
* [Tell them it came from someone who returns stolen things. # option: credit_otto # translation: 盗まれた物を返す人から来た、と話す。]
    # set: eg_caper_credited_otto
    # speaker: heroine
    盗まれた物しか盗まない人が、運び屋から取り返して、わたしのかばんに入れました。名前は、名刺に。……これです
    # speaker: narrator
    {heroine_name}は、ギザでかばんに残っていた名刺を、書類の上に置いた。「持ち主のもとへ。——O.B.」。警察の人は、少し眉を上げてから、それも書類に留めた。
-
{ cond("flag eg_caper_asked_otto"):
    # speaker: narrator
    写真の裏に、細い万年筆の字があるのに、{heroine_name}が気づいた。テラスで彼女が頼んだことへの、返事だった。運び屋が荷を受け取った日付と場所が、書いてある。
    # speaker: heroine
    これも、お渡しします。運び屋の人のことが、書いてあります
}
# speaker: narrator
警察の人は、受領の控えを一枚、{heroine_name}に渡し、包みを持って出ていった。
# speaker: narrator
ロビーが静かになった。彼女は控えを、受付の台の上ではなく、奥の厨房へ続く戸口の前の小さな卓に置いた。
{ cond("seen eg_luxor_caper_terrace"):
    # speaker: heroine
    # emotion: teasing
    あの人、ルクソールでも厨房の戸口だった。戻ってくるなら、きっと、ここから
- else:
    # speaker: heroine
    # emotion: teasing
    表から出ていった人は、表からは戻ってこない気がする
}
# speaker: narrator
五分もしないうちに、厨房の戸口が、音もなく開いた。白いカーネーション。その後ろに、鹿撃ち帽。
# speaker: eg_margaret
……やはり、戻ってきた。袖は、空だったんですね
# speaker: eg_otto
ドーズさまこそ。表の通りで、まいたつもりでしたのに
# speaker: narrator
オットーは、戸口の前の卓の控えに目を落とした。受領の印。日付。いちばん上に、大きな字の、{heroine_name}の名前。
# speaker: narrator
階段の上から、ハリソンが下りてきた。表に止まった警察の車の明かりで、目が覚めたらしい。
# speaker: eg_harrison
何の騒ぎだ。……おい、それは
# speaker: narrator
ハリソンは控えを読み、金庫のほうを見て、それから{heroine_name}を見た。
# speaker: heroine
# emotion: serious
もう、返しました。今夜、わたしたちで
# speaker: heroine
ギザで、マーガレットさんに教わったんです。紐の留め金が、二つ穴ずれるって
# speaker: narrator
三人は、しばらく、誰も何も言わなかった。
# speaker: narrator
最初に動いたのは、オットーだった。上着の内から名刺を一枚出し、控えの上に、そっと置いた。
# speaker: eg_otto
「お見事。——O.B.」
{ cond("flag eg_caper_credited_otto"):
    # speaker: eg_otto
    わたくしの名刺は、もう向こうの書類に留まっているそうで。……名刺を置くのは、本来、わたくしの仕事なのですが
- else:
    # speaker: eg_otto
    わたくしの手では、半分しか帰らなかったでしょう。お嬢さんの手で、全部帰った
}
{ cond("flag eg_caper_covered_otto"):
    # speaker: eg_otto
    行き先を黙ってくださった方に、出し抜かれるとは。……黙る方は、よく見ている方でもあるのでした
}
# speaker: narrator
マーガレットは、携帯の画面を開いた。依頼人に宛てた「回収しました」の短い文を、一文字ずつ消していく。
# speaker: eg_margaret
報告書を、一枚目から書き直します。回収した人の欄に、あなたがたの名前を。……わたしの講義料は、請求し忘れていました
{ cond("flag eg_caper_took_fee"):
    # speaker: eg_margaret
    タクシーの前金の二百ポンドは、その講義料と相殺にしておきます。知らせてはもらえませんでしたが
}
{ cond("flag eg_caper_credited_margaret"):
    # speaker: eg_margaret
    書類の写しの件も、向こうへ話してくださったなら、報告書は短くて済む。……短い報告書は、いい報告書です
}
# speaker: narrator
ハリソンは、上着のポケットから予約票を出し、二つに破った。
# speaker: eg_harrison
夜明け前に、金庫の箱を持っていくつもりだった。測ってから飛びこむのが、ぼくのやり方だが……
# speaker: eg_harrison
測る前に飛びこんだのは、あんたたちのほうだったな
{ cond("flag eg_caper_credited_harrison"):
    # speaker: eg_harrison
    ……穴の話を、ぼくの名前で、してくれたのか。朝いちばんに、記録を持っていく。今度は、手順どおりに
}
# speaker: narrator
ナビールが金庫を開け、偽物の入った箱を取り出した。少し眺めてから、受付の下の、忘れ物の引き出しにしまう。
# speaker: eg_nabil
持ち主の分からないお品は、こちらに。……この宿のやり方でございます
# speaker: heroine
# emotion: happy
……ねえ。今の、わたしたち、ちょっと格好よかったよね
-> END
