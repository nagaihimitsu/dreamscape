INCLUDE modules.ink
-> DONE

// ルクソール神殿の場所のファイル：フィナーレの前の会話・ルクソールのフィナーレ・フィナーレの後の竜骨の場面。
// 2026-12-14に、フィナーレの前の会話とフィナーレを一から書き直した（案Bの書く順の18番目）。竜骨の場面も、同じ日に本筋の書き直しで一から書き直した。
// ルクソール神殿は本筋の観光地ではない（地図の出来事はフィナーレだけ）ので、神殿の前の岸の会話を
// フィナーレの場面の前（# at: scene eg_luxor_finale_battle、-1）に置いた。出典は scenes/catalog.json の eg_luxor_temple_walk と eg_luxor_finale_battle。
//
// 筋：夕方、神殿の前の岸のマフムード船長のファルーカ。ラシードもハーゼムも、下りの舟の話をしに来ている。
// 船長は「舟の話は、この町の話が分かる客にだけする」と、神殿を歩きながら5問を出す。芯は「川には岸が二つある。話も、二つある」。
//   第1問：二本のオベリスクの高さ（背の低いほうを高い台に載せ、門から離して立てた。パリへ行ったのは、背の低いほう）。
//   第2問：パリへ運ばれた台座のヒヒが、広場に飾られなかったわけ（男の印が、はしたないとされた。今はルーヴル）。
//   第3問：塔門のカデシュの戦い。のちにラムセス2世がヒッタイトの王に書いた手紙は、「勝った」という言い分への文句への返事。
//   第4問：ラムセスの名の意味（ラーが、彼を生んだ）。ヒエログリフは母音を書かず、ヒッタイトの手紙では「リアメセサ」。
//   第5問：神殿の上のモスクの聖者の誕生祭で、担いで回るのは舟（オペト祭の舟の行列に似ている。名残かどうかは確かめられていない）。
// モスクは今も使われている。礼拝の場面は書かない。
// フィナーレの後（+1）：二艘の竜骨の彫りを鉛筆でこすって写し、重ねると「フルン」（窯）の字になる（keel_match）。
// 下りの舟は、買う（EGP 300）・譲られる・二艘そろえて船長に残す、の3つ。どれでも竜骨の写しは手に入る。

// 【フィナーレの前】夕方、神殿の前の岸の、船長のファルーカ。
// 彼女が先に気づく二つ（一本だけのオベリスク・神殿の上のモスク）が、フィナーレの第1問と第5問の入口になる。
=== eg_luxor_temple_walk ===
# scene
# at: scene eg_luxor_finale_battle
# priority: -1
# person: eg_captain_mahmoud
# person: eg_rashid
# person: eg_hazem
# background: eg_bg_luxor_temple
# ambience: amb_crowd_outdoor
# speaker: narrator
町の真ん中の神殿の前の岸に、見覚えのある日よけの屋根の船がつないであった。
# speaker: narrator
屋根の縁に、帆を下ろした小さな舟が二艘、結んである。
# speaker: narrator
船べりに、白い口ひげの老人が、もう腰かけていた。
# speaker: eg_rashid
遅かったな
# speaker: heroine
# reaction: heroine,surprised,exclamation
ラシードさん……！　どうして、ここに
# speaker: eg_rashid
帆を下ろした舟が二艘、この船にある、と町で聞いた。……わたしの棚の下りの舟は、まだ二つだ。あと二つで、四つになる
# speaker: eg_hazem
# se: footsteps_run
待って！　ぼくも！
# speaker: narrator
ハーゼムが、岸の階段を一段とばしで駆け下りてきた。息が切れている。
# speaker: eg_hazem
下りの舟、ここ？　……腹を、一回だけ開けさせて。一回だけ
# speaker: eg_captain_mahmoud
そろって、舟の話か
# speaker: narrator
船長は、日よけの下で帽子をかぶり直した。
# speaker: eg_captain_mahmoud
着いた朝に、言ったな。舟の話は、この町の話が分かる客にだけする
# speaker: eg_captain_mahmoud
川には、岸が二つある。……話も、たいてい二つある。片方の岸の話しか知らない客に、舟の話はできない
# speaker: narrator
岸から見上げると、塔門の前に、先のとがった細い石の柱が一本、立っていた。
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_obelisk
オベリスク……。一本だけ？　門の前って、ふつう二本で一組じゃない？
# speaker: eg_captain_mahmoud
片割れは、パリだ。そこまでは、船頭でも知ってる
{ cond("done eg_cairo_main_citadel_battle"):
    # speaker: heroine
    シタデルの時計の話。……時計のお返しに渡したっていう、あの片割れ
    # speaker: eg_rashid
    そうだ。そして、渡さなかったほうが、ここだ
}
# speaker: heroine
# emotion: serious
片割れが、ずっと遠い所に立ってるんだ
# speaker: narrator
{heroine_name}は、胸のバッグの上から、白い帆の舟に手を当てた。それから、首をそらしたまま、塔門の上へ目を移して、ぴたりと止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……待って。神殿の上に、モスクが乗ってる
# speaker: narrator
古い石の壁の上から、モスクの塔が一本、空へ伸びていた。三千年以上前の神殿と、ひとつの建物のようにくっついている。
{ cond("time night"):
    # speaker: narrator
    空はもう暗い。神殿の壁だけが、下から照らされて、明るく浮かんでいた。
- else:
    # speaker: narrator
    日の光が、石の壁に、塔の影をくっきり落としていた。
}
# speaker: eg_captain_mahmoud
行こう。神殿の話は、神殿の中でする。……船は、ここで待ってる
-> END

// ───── ルクソールのフィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
// 相手はマフムード船長。ラシードとハーゼムは、聞く側に回される。
// 船長は、神殿の話を川と舟の話に結んで返す。題は「両岸の言い分」。
// オペト祭の舟（レバノン杉に金を張った「舳先の力強いアメン」）に、ハーゼムが「腹に金を入れた舟」を思う（本筋とのつながり）。
// 時計に頼らない：神殿の営業時間の中ならいつでも遊べるので、閉門を急ぐ理由にしない。
=== eg_luxor_finale_battle ===
# scene
# title: 両岸の言い分
# when: done eg_luxor_main_karnak_battle
# when: done eg_luxor_main_valley_of_kings_battle
# on_done: count luxor_stories
# then: eg_luxor_epilogue
# person: eg_captain_mahmoud
# background: eg_bg_luxor_temple
# speaker: narrator
入場券は、ラシードが自分の分だけ、ちょうどの小銭で払った。
# speaker: eg_rashid
正しい値段だった
# speaker: eg_hazem
船長、ぼくも答えていい？　ルクソールでも一番の案内人として
# speaker: eg_captain_mahmoud
# introduce: eg_captain_mahmoud
マフムード。船長だ。……案内人は、答えを知ってる。知ってる者に聞いても、退屈だ。あんたは、舟を漕ぐ係だ。黙って歩け
# speaker: eg_hazem
……漕ぐ係
# speaker: narrator
塔門の前で、船長は足を止めた。一本だけのオベリスクを見上げて、それから、何もない左の台を、あごで指した。
# speaker: eg_captain_mahmoud
二本は、遠くから歩いてくると、同じ高さに見えた。……だが、同じじゃなかった

::: quiz eg_luxor_temple_obelisk_heights
difficulty: easy
question: 「同じ高さに見えた。だが、同じじゃなかった」と船長が言います。塔門の前の二本のオベリスクは、高さが少し違いました。背の低いほうは、どう据えられていたでしょう？
answer: 高い台の上に載せ、門から少し離して立てた。
answer: 先に、金をかぶせた石の帽子を継ぎ足した。
answer: 背の高いほうを、地面に少し埋めた。
correct: 1
hint: 遠くから歩いてくる人の目には、門の壁を背にして、二本がどう見える？
right: 背の低いほうは、高い台に載せ、門から少し離して立てられました。歩いてくる人の目には、二本が同じ高さに見えたと考えられています。その背の低い一本が、今パリのコンコルド広場に立っています。ここに残ったのは、背の高いほうです。
wrong: 帽子を足したのでも、埋めたのでもありません。背の低いほうを高い台に載せ、門から少し離して立てたので、二本は同じ高さに見えたと考えられています。パリへ行ったのは、その背の低いほうです。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # emotion: smile
    背の低いほうを、背伸びさせたんだ。台に乗せて、ちょっと後ろに下がらせて
    # speaker: eg_captain_mahmoud
    そうだ。……で、パリへ行ったのは、背伸びしてたほうだ
- else:
    # speaker: eg_captain_mahmoud
    台だ。背の低いほうを高い台に乗せて、少し後ろに下げた。……で、パリへ行ったのは、その背伸びしてたほうだ
}
# speaker: eg_captain_mahmoud
フランスの人には、言うなよ
# speaker: eg_hazem
# reaction: heroine,teasing,music
言いたい。すごく言いたい
# speaker: eg_captain_mahmoud
しかも、パリの一本は、足もとの連れと、離された
# speaker: heroine
連れ？
# speaker: eg_captain_mahmoud
元の台には、ヒヒが彫ってあった。朝日に、両手を上げてるヒヒだ
{ cond("done eg_luxor_date_balloon"):
    # speaker: heroine
    # emotion: smile
    知ってる。気球の上で、マナールさんが教えてくれた。……朝日が出たら、わたしの手も、勝手に上がってた
}
# speaker: narrator
{heroine_name}は、両手を、肩の高さまで上げてみせた。
# speaker: heroine
こう？
* [同じように、両手を上げる # option: raise_too]
    # speaker: narrator
    二人で、塔門に向かって両手を上げた。通りかかった家族連れの子どもが、まねをした。
    # speaker: heroine
    # reaction: heroine,smile,music
    ヒヒが、三匹
* [その姿を、写真に撮る # option: take_photo]
    # speaker: heroine
    # reaction: heroine,teasing,anger
    撮らないで。……撮るなら、ヒヒの顔をする
    # speaker: narrator
    彼女は、本当に、ヒヒの顔をした。
* [「ヒヒより、ちょっと上品」と言う # option: more_elegant]
    # speaker: heroine
    # emotion: teasing
    ちょっと、だけ？
-
# speaker: eg_captain_mahmoud
そのヒヒの台は、オベリスクと一緒に、パリまで運ばれた。……なのに、広場には出してもらえなかった。なんでだと思う

::: quiz eg_luxor_temple_baboons
difficulty: medium
question: 「広場には出してもらえなかった」と船長が言います。オベリスクの元の台座には、昇る朝日に両手を上げるヒヒたちが彫られていました。オベリスクと一緒にパリへ運ばれた台座のヒヒは、なぜ広場に飾られなかったのでしょう？
answer: 重すぎて、広場の石畳が割れるおそれがあったから。
answer: 男の印がはっきり彫られていて、人前に出すには、はしたないとされたから。
answer: エジプトが、台座だけは返してほしいと頼んだから。
correct: 2
hint: ヒヒたちは、服を着ていない。
right: 台座のヒヒたちは、男の印をはっきり見せて、昇る朝日に両手を上げています。オベリスクと一緒にパリへ運ばれ、並べて飾るつもりでしたが、人前に出すにはみだらだとされ、ルーヴル美術館のエジプトの部屋へ送られました。広場のオベリスクは、今は、のちに作られた別の台の上に立っています。
wrong: 重さでも、返してほしいと頼まれたからでもありません。ヒヒたちは男の印をはっきり見せていたので、人前に出すにはみだらだとされ、ルーヴル美術館へ送られました。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……はしたない、って。三千年、朝日を拝んできたのに
    # speaker: eg_captain_mahmoud
    パリの人は、朝日より、自分たちの目を気にした
- else:
    # speaker: eg_captain_mahmoud
    はしたない、だ。ヒヒは、服を着ないからな。……三千年、朝日を拝んできたのに、パリでは、博物館の奥にしまわれた
}
# speaker: eg_rashid
連れと離された片割れが、さらに足もとまで離された。……わたしなら、まとめてでなければ買わない
# speaker: narrator
船長は、もう塔門の前を歩きだしていた。
# speaker: narrator
塔門の正面の壁に、浮彫がびっしり並んでいる。馬が駆け、戦車と戦車がぶつかり合っている。
# speaker: eg_captain_mahmoud
カデシュの戦いだ。この王さま、ラムセス2世が、北のヒッタイトの国と戦った。壁は、王さまの大勝利の話だ
# speaker: eg_captain_mahmoud
……大勝利の話を、相手の国の王が聞いたら、どうなると思う

::: quiz eg_luxor_temple_kadesh_letter
difficulty: medium
question: 「大勝利の話を、相手の国の王が聞いたら」と船長が言います。塔門には、ラムセス2世がヒッタイトと戦ったカデシュの戦いが彫られています。のちにラムセス2世がヒッタイトの王に書いた手紙が残っています。何への返事だったでしょう？
answer: ヒッタイトの王が、エジプトの勝利をたたえて送った贈り物。
answer: 「勝った」という言い分への、ヒッタイトの王の文句。
answer: ヒッタイトの王が、もう一度戦おうと送った果たし状。
correct: 2
hint: 同じ戦いの話を、向こうの岸から聞いたら？
right: ラムセス2世は、ヒッタイトの王ハットゥシリ3世への手紙で、戦いに勝ったという自分の言い分への文句に答えています。この戦いは、古代の中東のどの戦いよりも多くの文と壁の絵が残りますが、ほとんどがエジプトの側から見たものです。両方が勝ったと言った、と書く学者もいます。のちに結ばれた和平の条約も、ヒッタイトの版では「エジプトが和平を求めてきた」、エジプトの版ではその逆に書かれています。
wrong: 贈り物でも、果たし状でもありません。ヒッタイトの王ハットゥシリ3世が、ラムセス2世の「勝った」という言い分に文句を言い、ラムセス2世が手紙で答えたのです。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # emotion: teasing
    文句、言われたんだ。……そりゃそうだよね。こんなに大きく彫られたら
    # speaker: eg_captain_mahmoud
    言われた。王さまは、手紙で言い返した。……壁は、言い返さないがね
- else:
    # speaker: eg_captain_mahmoud
    文句だ。向こうの王さまが「勝ったのは、そっちじゃない」と言ってきた。王さまは、手紙で言い返した
}
# speaker: eg_captain_mahmoud
仲直りの約束を結んだときも、向こうの版には「エジプトが頼んできた」、こっちの版には「向こうが頼んできた」と書いてある
# speaker: eg_rashid
両方が「得をした」と言える取引は、いい取引だ
# speaker: heroine
# emotion: smile
ラシードさん、それ、ちょっといい話にしすぎ
# speaker: eg_captain_mahmoud
川には、岸が二つある。……話も、二つある
# speaker: narrator
壁の王の姿のそばに、角の丸い細長い輪が彫ってあった。輪の中に、小さな字が詰まっている。
# speaker: eg_captain_mahmoud
あの輪の中が、王さまの名前だ。太陽の丸と、お産の字が並んでる。……自分で彫って、自分で読ませてる名前だ

::: quiz eg_luxor_temple_ramesses_name
difficulty: medium
question: 「自分で彫って、自分で読ませてる名前だ」と船長が言います。王の名を囲む輪（カルトゥーシュ）には、太陽の円盤と、お産を表す字が並んでいます。ラムセスという名は、どういう意味でしょう？
answer: 「ラーが、彼を生んだ」
answer: 「ラーの息子は、強い」
answer: 「太陽のように、長く生きる」
correct: 1
hint: 太陽の円盤は、太陽の神ラー。そこに、お産の字が続く。
right: ラムセス（ラー・メス・ス）は「ラーが、彼を生んだ者」という意味で、続けて「アメンに愛された者」とも書かれます。ヒエログリフはふつう母音を書かないので、ラムセスという読み方は、今の人がつけたものです。母音まで書く楔形文字で、ヒッタイトの都ハットゥシャで見つかった手紙には、当時の名が「リアメセサ」に近い音で書かれています。
wrong: 強い息子でも、長生きの名でもありません。ラムセスは「ラーが、彼を生んだ者」。ヒッタイトの手紙には「リアメセサ」に近い音で書かれ、当時の呼び方が分かります。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    ラーが、彼を生んだ。……太陽の神さまが、お母さん、みたいな名前
    # speaker: eg_captain_mahmoud
    生んだ、のほうが、王さまには大事だったんだろう
- else:
    # speaker: eg_captain_mahmoud
    「ラーが、彼を生んだ」。太陽の丸がラーで、その横の字が、生む
}
# speaker: eg_captain_mahmoud
しかも、当時は、ラムセスとは呼んでなかったかもしれない。ヒッタイトの手紙には、リアメセサ、とある
# speaker: heroine
# reaction: heroine,surprised,exclamation
リアメセサ。……急に、知らない人みたい
# speaker: eg_hazem
文句の手紙にも、ちゃんと名前は書いたんだ
# speaker: eg_captain_mahmoud
名前を間違えたら、文句がもう一つ増える
# speaker: eg_captain_mahmoud
この王さまには、子どもが百人近くいた。跡を継いだのは、十三番目の息子だ
# speaker: eg_captain_mahmoud
上の兄さんたちは、父さんより先に死んだ。……王さまが、長生きしすぎた
# speaker: eg_hazem
十三番目……。ぼくなら、待ちくたびれる
# speaker: eg_rashid
待つ者に、店は回ってくる。……ただし、店が残っていれば、だ
# speaker: narrator
柱の並ぶ中庭に入ると、柱のずっと上に、古い木の扉が見えた。宙に浮いたような高さ。扉の上には、さっき岸から見たモスクの塔。
# speaker: eg_captain_mahmoud
この町の者は、何百年も、神殿の上で暮らしてた。家も、店も、積もった土と瓦礫の上だ
# speaker: eg_captain_mahmoud
百何十年か前に掘りはじめたら、下から神殿が出てきた
# speaker: eg_captain_mahmoud
モスクだけは、そのまま残った。だから扉が、あんな所にある
# speaker: eg_captain_mahmoud
……その前は、教会だった。その前は、神殿だった。同じ場所で、三千年以上、誰かが祈ってる
# speaker: narrator
中庭の奥の、柱の並ぶ廊下の壁に、長い行列の浮彫が続いていた。舟の形の神輿を、たくさんの人が肩に担いでいる。
# speaker: eg_captain_mahmoud
# term: eg_term_amun
オペトの祭りだ。年に一度、カルナックのアメンの像が、奥さんのムトと、息子のコンスと一緒に、舟に乗って、ここまで来た
# speaker: eg_captain_mahmoud
ここに、しばらく泊まっていく
# speaker: eg_captain_mahmoud
本物の舟は、レバノン杉に、金を張った。名前は「舳先の力強いアメン」。舳先にも艫にも、羊の頭
# speaker: eg_hazem
# reaction: heroine,surprised,question
金を張った舟！　……じゃあ、腹に金を入れた舟だって、きっと
# speaker: eg_rashid
外に張るのと、中に隠すのとは、違う商売だ
# speaker: eg_captain_mahmoud
祭りは、王さまが替わるたびに長くなった。十一日だったのが、二十七日まで。……休みを長くする王さまは、いい王さまだ
# speaker: eg_captain_mahmoud
最後だ。……古い神さまは、今も、この町を回ってる。あのモスクに眠る聖者の祭りで、担いで回るのは、何だ

::: quiz eg_luxor_temple_mawlid_boat
difficulty: hard
question: 「古い神さまは、今も、この町を回ってる」と船長が言います。神殿の上のモスクには、聖者アブー・ル・ハッガーグが眠っています。その聖者の誕生祭で、モスクのまわりを担いで練り歩くのは、何でしょう？
answer: 金色に塗った、牛の像。
answer: 舟。
answer: 大きな木の、スカラベ。
correct: 2
hint: オペトの祭りで、アメンの像は、何に乗って運ばれた？
right: 聖者アブー・ル・ハッガーグの誕生祭では、舟がモスクのまわりを練り歩きます。三千年以上前のオペト祭でも、アメンの像は舟の形の神輿に乗って、カルナックからこの神殿まで運ばれました。今の祭りはオペト祭によく似ていて、その名残だと書く本もあります。ただ、昔の祭りがそのまま続いてきたと確かめられているわけではありません。
wrong: 牛でもスカラベでもなく、舟です。オペト祭の神さまの舟の行列とよく似ていて、その名残だと言う人もいます（そのまま続いてきたと確かめられてはいません）。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # emotion: smile
    舟。……神さまが替わっても、舟は替わらなかったんだ
    # speaker: eg_captain_mahmoud
    名残かどうかは、誰にも分からない。……だが、担いでる者の肩は、同じ重さを知ってる
- else:
    # speaker: eg_captain_mahmoud
    舟だ。聖者の祭りでも、舟を担いで回る。名残かどうかは、誰にも分からない。……だが、担いでる者の肩は、同じ重さを知ってる
}
# speaker: narrator
塔門を出ると、神殿の前から北へ、まっすぐな石の道が延びていた。両側に、スフィンクスの像が並んでいる。
# speaker: eg_captain_mahmoud
あの道は、カルナックまで続いてる。昔の名は、「神の道」
# speaker: heroine
# emotion: smile
神さまは、行きは舟で、帰りも舟。……二つの神殿で、一組なんだね
{
- quiz_score == 5:
    # speaker: eg_captain_mahmoud
    五つとも。……分かる客だ。こういう客には、話が長くなる。覚悟しな
- quiz_score >= 3:
    # speaker: eg_captain_mahmoud
    半分より多く、分かってた。残りは、今日分かった。分かる客っていうのは、そういう客のことだ
- else:
    # speaker: eg_captain_mahmoud
    ほとんど、わたしがしゃべった。……それでいい。聞きながら、顔がずっと動いてた。両方の岸の話を、面白がれる客は、分かる客だ
}
# speaker: eg_captain_mahmoud
さて。舟の話をしよう。……川の上で
-> END

// ───── 【フィナーレの後】竜骨の写し（手紙の三度の読みの3の材料）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 南行きの夜行でラシードが置いていったナビーラのなぞなぞ（答えは太陽）に、彼女が答える。答えはラシードの答えと同じで、ラシードは約束どおり腹を立てる。
// ハーゼムは「先に答えたのはラシードさんじゃない」と、ばあちゃんの勝ちに数える。
// 船長は、値段の話から始めたラシードには売らず、神殿の話から始めた二人に舟を見せる（ラシード「……正しい順番だ」）。
// 腹は開けない（船長の帰り道。ハーゼムの「開けさせて」は断られる）。彼女が竜骨の彫りに気づき、自分の舟の竜骨にもあると確かめる。
// ラシードの手帳の紙と鉛筆でこすって写す。重ねると「フルン」（窯）。何を焼く窯かは、ここでは誰も分からない（読み3はカイロ）。
// ラシードは、それをナビーラの「次のなぞなぞ」と受け取る。
// ミニゲーム keel_match の結果の選択肢に関係値は付けない（docs/13 4.4）。おまかせは matched。
// 下りの舟（下り4）は、船長が「一艘なら帰れる。片割れは片割れのところへ」と差し出す。買う（EGP 300）・譲られる・二艘そろえて残す。
// どれも正解にしない（持っていれば、告白の場面の一行が変わる）。竜骨の写しは、どの道でも on_done で手に入る。
=== eg_luxor_finale_keel ===
# scene
# at: scene eg_luxor_epilogue
# priority: -1
# sources: none
# on_done: item eg_luxor_keel_rubbing
# person: eg_captain_mahmoud
# person: eg_rashid
# person: eg_hazem
# background: eg_bg_luxor_temple
# speaker: narrator
ファルーカは、神殿の前の岸につながれたまま、ゆっくり揺れていた。
# speaker: narrator
ラシードは船べりに腰かけて、口ひげをなでている。{heroine_name}が、その前に立った。
# speaker: heroine
# emotion: teasing
ラシードさん。カイロの夜行のホームで、なぞなぞ、もらいましたよね。ナビーラさんの、今年の分
# speaker: heroine
# item_out: eg_cairo_riddle_notes
毎晩、門をくぐって十二の時を渡って、朝には生まれたての顔で出てくる旅人。……答え、言っていいですか
# speaker: eg_rashid
……言いなさい。わたしと同じ答えなら、腹が立つ。違っていたら、もっと腹が立つ。どちらの用意も、できている
# speaker: heroine
# emotion: teasing_big
太陽に決まってるじゃないですか
# speaker: narrator
ラシードは、しばらく黙って彼女を見ていた。それから、口ひげの下で、長く息を吐いた。
# speaker: eg_rashid
……同じだ。わたしの答えと
# speaker: eg_rashid
腹が立つ
# speaker: eg_hazem
じゃあ、ばあちゃんの勝ちだ。今年も、ラシードさんの負け
# speaker: eg_rashid
なぜ、わたしの負けになる。答えは合っていた
# speaker: eg_hazem
先に答えたの、ラシードさんじゃないもん
# speaker: eg_rashid
……あれの孫は、だんだん、あれに似てくる
# speaker: eg_captain_mahmoud
夜の舟の話か
{ cond("time night"):
    # speaker: eg_captain_mahmoud
    その太陽なら、さっき、向こうの岸に沈んだ。今ごろ、一つ目の門の前だ
- else:
    # speaker: eg_captain_mahmoud
    その太陽なら、今は空の上だ。向こうの岸に沈んだら、一つ目の門だ
}
# speaker: narrator
船長は日よけの屋根の縁から、帆を下ろした舟を一艘ほどいて、甲板の上に置いた。
# speaker: narrator
ハーンの露店から、この船に来た舟。ナビーラの十二艘のうちの、下りの一艘だ。
# speaker: eg_hazem
じゃあ、腹を——
# speaker: eg_captain_mahmoud
開けない。わたしの帰り道だ
# speaker: eg_rashid
では、わたしが買おう。値段を言ってくれ。それより一ポンドも高くは払わないが
# speaker: eg_captain_mahmoud
売らない。……あんたは、値段の話から始めた
# speaker: narrator
船長は、帆を下ろした舟を、{heroine_name}の前へ押しやった。
# speaker: eg_captain_mahmoud
この人たちは、神殿の話から始めた。見るのは、この人たちだ
# speaker: narrator
ラシードは、何か言い返しかけて、口ひげをなでた。
# speaker: eg_rashid
……正しい順番だ。今日は、二度も負けた
# speaker: narrator
{heroine_name}は、帆を下ろした舟を両手で持ち上げて、そっと裏返した。
# speaker: heroine
# emotion: surprised
……あ。竜骨に、何か彫ってある
# speaker: narrator
舟の底の、背骨のようにまっすぐな木に、細い線がいくつも刻まれていた。字の、半分のように見える。
# speaker: heroine
# emotion: serious
もしかして
# speaker: narrator
彼女は胸のバッグから白い帆の舟を出して、同じように裏返した。そちらの竜骨にも、細い線。形は、違う。
# speaker: heroine
手紙の「上りと下り、二つそろえて」って……これのことかも
# speaker: eg_rashid
紙と鉛筆なら、ある。値段の書き留めに、いつも持っている
# speaker: narrator
ラシードの手帳から破った紙を竜骨に当てて、鉛筆の横腹でこする。
# speaker: narrator
白い紙に、彫りの線が灰色に浮かび上がった。一艘に一枚、二枚。
# speaker: heroine
# emotion: smile
重ねてみよう。舳先の向きを、そろえて
# speaker: narrator
# minigame: keel_match auto matched
甲板の上で、二枚の紙が、川風に端をめくられた。
* [拓本：すぐに重ねられた # option: matched]
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    ……ぴったり。一つになった
* [拓本：何度か試して重ねた # option: matched_slow]
    # speaker: heroine
    # reaction: heroine,teasing,music
    くるくる回して、やっと。……川風が、いじわるするから
* [拓本：彼女が重ねた # option: her_match]
    # speaker: heroine
    # emotion: teasing
    貸して。……ほら、舳先と舳先を、同じ向きに。一つになった
-
# speaker: narrator
二つの半分が重なって、一つの字になっていた。
# speaker: eg_captain_mahmoud
# local_word: eg_luxor_word_furn
……フルン
# speaker: heroine
フルン？
# speaker: eg_captain_mahmoud
窯だ。パンを焼く窯も、焼き物を焼く窯も、フルンという
# speaker: eg_hazem
窯！　……手紙には「金は、舟の腹」って。じゃあ、金は窯？　どこの窯？
# speaker: narrator
ラシードが、重なった二枚の紙を、長いこと見下ろしていた。
# speaker: eg_rashid
……ナビーラめ。一つ解かせてやったと思ったら、もう次を出す
# speaker: eg_rashid
四十年、毎年一つだった。今年の分で、しまいだと思っていた。……あれは、もういないのだから
# speaker: eg_rashid
四十一年目の、なぞなぞだ
# speaker: heroine
# emotion: smile
今度のは、みんなで解く番ですね。ラシードさんが答えても、勝ちは勝ちです
# speaker: eg_rashid
……その言い方も、あれに似ている
# speaker: heroine
# emotion: serious
上りの舟と下りの舟で、一つの字。……二つそろえないと、読めないようになってたんだ
# speaker: eg_captain_mahmoud
……一艘、持っていきな
# speaker: heroine
# emotion: surprised
えっ。でも、船長さんの帰り道でしょう。それに、一艘だと、すねたときに困るって
# speaker: eg_captain_mahmoud
すねる相手がいなくなるな。……まあいい。わたしは、すねずに帰る
# speaker: eg_captain_mahmoud
二艘とも行ってしまったら、わたしが帰れない。一艘なら、帰れる。……片割れは、片割れのところへ行くのがいい
* [「三百ポンドで、譲ってください」 # option: buy_boat]
    # money: -300
    # item: eg_luxor_down_boat
    # speaker: eg_captain_mahmoud
    ただでいいと言ってるのに。……なら、三百。縁起の分は、おまけだ
    # speaker: eg_rashid
    三百。……正しい値段だ。今日はじめて、わたしの思ったとおりになった
* [「ありがとうございます」と受け取る # option: take_gift]
    # item: eg_luxor_down_boat
    # speaker: eg_captain_mahmoud
    分かる客への、話の駄賃だ。大事にしな
    # speaker: eg_rashid
    ただ、か。……ただより正しい値段は、あまりない
* [「二艘、並べておいてください」と返す # option: leave_pair]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    ……ううん。字は、もう写させてもらったから。それに、二艘いないと、船長さんがすねたとき、連れて帰ってもらえないでしょう
    # speaker: eg_captain_mahmoud
    欲のない客だ。……写しは、持っていきな
-
{ cond("item eg_luxor_down_boat held"):
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    帆を下ろした舟が、こちらの手のひらにのった。思っていたより、軽い。
    # speaker: heroine
    # emotion: shy
    あなたの舟だね。わたしのは上りで、あなたのは下り。……昼の舟と、夜の舟みたい
- else:
    # speaker: narrator
    船長は、ほどいた舟を、日よけの屋根の縁の、もとの場所に結び直した。二艘が、また並んだ。
}
# speaker: narrator
# item_show: eg_luxor_keel_rubbing
{heroine_name}は、二枚の写しを重ねたまま、手帳に挟んだ。
-> END
