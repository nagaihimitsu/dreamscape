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
// 展示：台座のヒヒ（ルーヴル）。クイズの前は「朝日を拝むヒヒ」、答えの後は「広場に出せなかったヒヒ」（同じ写真。答えは後のほうにだけ書いた）。

::: exhibit eg_exhibit_luxor_temple_baboons
name: 朝日を拝むヒヒ
place: ルーヴル美術館（パリ）
description: ルクソール神殿のオベリスクの台座に彫られていた、四匹のヒヒです。赤みがかった花崗岩でできていて、重さは6トンあります。
description: ヒヒたちは、昇る朝日に向かって、両手を上げています。ルーヴル美術館は、この四匹を「太陽を拝む四匹」と呼んでいます。
description: 1836年に、オベリスクと一緒にフランスへ運ばれ、ルーヴル美術館に入りました。長いあいだ、北フランスのルーヴル＝ランス（ルーヴルの分館）に置かれたあと、2024年に、パリのルーヴルの神殿の部屋の入口に戻りました。
photo_note: 2018年、ルーヴル＝ランスで撮られた写真です
image: eg_img_luxor_temple_baboons
:::

::: exhibit eg_exhibit_luxor_temple_baboons_naked
name: 広場に出せなかったヒヒ
place: ルーヴル美術館（パリ）
description: 台座のヒヒたちは、男の印をはっきり見せて彫られています。オベリスクと並べて飾るつもりでしたが、人前に出すにはみだらだとされ、ルーヴル美術館に送られました。
description: ルーヴル美術館の記事は、国王が、裸のヒヒをパリの通りや広場で見せたくなかったのだ、と書いています。
description: パリのコンコルド広場のオベリスクは、今は、のちに作られた別の台の上に立っています。
photo_note: 2018年、ルーヴル＝ランスで撮られた写真です。腰から下は写っていません
image: eg_img_luxor_temple_baboons
:::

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
町の真ん中にある神殿の前の岸に、見覚えのある船がつないであった。
# speaker: narrator
# term: eg_term_felucca
ルクソールに着いた朝に声をかけてきた、船長の日よけの屋根のファルーカだ。
# speaker: narrator
日よけの屋根の縁には、帆を下ろした小さな木の舟が二艘、結びつけてある。
# speaker: narrator
その船べりに、白い口ひげの老人が先に来て、腰かけていた。
# speaker: eg_rashid
遅かったな
# speaker: heroine
# reaction: heroine,surprised,exclamation
ラシードさん……！　どうして、ここにいるんですか
# speaker: eg_rashid
帆を下ろした舟が二艘、この船にあると町で聞いてな
# speaker: eg_rashid
……わたしの棚にある下りの舟は、まだ二つだ。ここの二艘がそろえば、四つになる
# speaker: eg_hazem
# se: footsteps_run
待って！　ぼくも混ぜて！
# speaker: narrator
ハーゼムが、岸の階段を一段とばしで駆け下りてきた。息が切れている。
# speaker: eg_hazem
下りの舟って、ここにあるの？　……舟の腹を、一回だけ開けさせて。一回だけでいいから
# speaker: eg_captain_mahmoud
そろいもそろって、舟の話か
# speaker: narrator
船長は、日よけの下で帽子をかぶり直した。
# speaker: eg_captain_mahmoud
着いた朝に言っただろう。舟の話は、この町の話が分かる客にしかしない
# speaker: eg_captain_mahmoud
川には、岸が二つある。……話も同じで、たいてい言い分が二つある。片方の岸の話しか知らない客には、舟の話はできない
# speaker: narrator
# term: eg_term_pylon
岸から見上げると、神殿の大きな門（塔門）の前に、先のとがった細い石の柱が一本立っていた。
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_obelisk
オベリスク……。一本だけ？　門の前って、ふつう二本で一組じゃない？
# speaker: eg_captain_mahmoud
片割れは、パリにある。そのくらいは、船頭でも知ってる
{ cond("done eg_cairo_main_citadel_battle"):
    # speaker: heroine
    シタデルで聞いた、時計の話だ。……フランスの時計のお返しにエジプトが渡したっていう、オベリスクの片割れだね
    # speaker: eg_rashid
    そうだ。渡さずに残ったほうが、ここに立っている
}
# speaker: heroine
# emotion: serious
片割れは、ずっと遠い所に立ってるんだね
# speaker: narrator
{heroine_name}は、胸のバッグの上から、中の白い帆の舟に手を当てた。
# speaker: narrator
それから、オベリスクを見上げていた目を塔門の上へ移して、ぴたりと動きを止めた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……待って。神殿の上に、モスクが乗ってる
# speaker: narrator
神殿の古い石の壁の上から、モスクの塔が一本、空へ伸びている。
# speaker: narrator
三千年以上前の神殿とモスクが、一つの建物のようにくっついていた。
{ cond("time night"):
    # speaker: narrator
    空はもう暗かった。神殿の壁だけが、下から照らされて、明るく浮かび上がっている。
- else:
    # speaker: narrator
    日の光で、石の壁に塔の影がくっきり落ちていた。
}
# speaker: eg_captain_mahmoud
行こう。神殿の話は、神殿の中でする。……船は、ここで待たせておく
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
神殿の入場券を、ラシードは自分の分だけ、ちょうどの小銭で買った。
# speaker: eg_rashid
……正しい値段だった
# speaker: eg_hazem
船長、ぼくも答えていい？　ルクソールでも一番の案内人だからね
# speaker: eg_captain_mahmoud
# introduce: eg_captain_mahmoud
マフムード。船長だ
# speaker: eg_captain_mahmoud
……案内人は、答えを知ってるだろう。知ってる者に聞いても退屈だ。あんたは舟を漕ぐ係だ。黙ってついてきな
# speaker: eg_hazem
……漕ぐ係って
# speaker: narrator
# term: eg_term_obelisk
# term: eg_term_pylon
船長は塔門の前で足を止めた。一本だけ残ったオベリスクを見上げてから、何も立っていない左の台を、あごで指した。
# speaker: eg_captain_mahmoud
昔ここに二本立ってたころ、遠くから歩いてくると、二本は同じ高さに見えた。……だが、本当は同じじゃなかった

::: quiz eg_luxor_temple_obelisk_heights
difficulty: easy
question: 「同じ高さに見えた。だが、本当は同じじゃなかった」と船長が言います。塔門の前の二本のオベリスクは、高さが少し違いました。背の低いほうは、どう立てられていたでしょう？
answer: 高い台の上に載せ、門から少し離して立てた。
answer: 先端に、金をかぶせた石の帽子を継ぎ足した。
answer: 背の高いほうを、地面に少し埋めた。
correct: 1
hint: 遠くから歩いてくる人の目には、門の壁を背にして、二本がどう見える？
right: 背の低いほうは、高い台に載せ、門から少し離して立てられました。そうすると、歩いてくる人の目には、二本が同じ高さに見えたと考えられています。その背の低い一本が、今パリのコンコルド広場に立っています。ここに残ったのは、背の高いほうです。
wrong: 帽子を足したのでも、埋めたのでもありません。背の低いほうを高い台に載せ、門から少し離して立てたので、二本は同じ高さに見えたと考えられています。パリへ行ったのは、その背の低いほうです。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # emotion: smile
    背の低いほうに、背伸びをさせたんだね。台に乗せて、ちょっと後ろに下がらせて
    # speaker: eg_captain_mahmoud
    そうだ。……それで、パリへ行ったのは、その背伸びしてたほうだ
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
しかも、パリへ行った一本は、足もとにいた連れとまで、引き離された
# speaker: heroine
連れ？
# speaker: eg_captain_mahmoud
# term: eg_term_baboon
# exhibit: eg_exhibit_luxor_temple_baboons
もとの台座には、ヒヒが彫ってあった。朝日に向かって、両手を上げてるヒヒだ
{ cond("done eg_luxor_date_balloon"):
    # speaker: heroine
    # emotion: smile
    知ってる。気球の上で、マナールさんが教えてくれたの。……朝日が出たとき、わたしも、つい両手を上げちゃった
}
# speaker: narrator
{heroine_name}は、両手を肩の高さまで上げてみせた。
# speaker: heroine
こう？
* [同じように、両手を上げる # option: raise_too]
    # speaker: narrator
    二人で、塔門に向かって両手を上げた。通りかかった家族連れの子どもが、まねをした。
    # speaker: heroine
    # reaction: heroine,smile,music
    ヒヒが、三匹になったね
* [両手を上げた彼女を、写真に撮る # option: take_photo]
    # speaker: heroine
    # reaction: heroine,teasing,anger
    撮らないで。……撮るなら、ヒヒの顔をしちゃうから
    # speaker: narrator
    彼女は、本当にヒヒの顔をしてみせた。
* [「ヒヒより、ちょっと上品」と言う # option: more_elegant]
    # speaker: heroine
    # emotion: teasing
    ちょっとだけ？
-
# speaker: eg_captain_mahmoud
# exhibit: eg_exhibit_luxor_temple_baboons
そのヒヒの台座も、オベリスクと一緒にパリまで運ばれた。……なのに、広場には出してもらえなかった。なんでだと思う？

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
    # exhibit: eg_exhibit_luxor_temple_baboons_naked
    ……はしたない、だなんて。三千年も、朝日を拝んできたのに
    # speaker: eg_captain_mahmoud
    # exhibit: eg_exhibit_luxor_temple_baboons_naked
    パリの人は、ヒヒが拝んでる朝日より、自分たちの目に入るもののほうを気にしたのさ
- else:
    # speaker: eg_captain_mahmoud
    # exhibit: eg_exhibit_luxor_temple_baboons_naked
    はしたない、とさ。ヒヒは服を着ないからな。……三千年も朝日を拝んできたのに、パリでは博物館の奥にしまわれた
}
# speaker: eg_rashid
片割れと引き離されたうえに、足もとの台座とまで離されたわけだ。……わたしなら、まとめてでなければ買わない
# speaker: narrator
船長は、もう塔門の前を歩きだしていた。
# speaker: narrator
塔門の正面の壁には、浮彫がびっしり並んでいた。馬が駆け、戦車と戦車がぶつかり合っている。
# speaker: eg_captain_mahmoud
# term: eg_term_ramesses_ii
# term: eg_term_kadesh
カデシュの戦いだ。この王さま、ラムセス2世が、北のヒッタイトの国と戦った。壁は全部、王さまの大勝利の話だ
# speaker: eg_captain_mahmoud
# term: eg_term_hittite
……大勝利の話を、相手の国の王が聞いたら、どうなると思う？

::: quiz eg_luxor_temple_kadesh_letter
difficulty: medium
question: 「大勝利の話を、相手の国の王が聞いたら」と船長が言います。塔門には、ラムセス2世がヒッタイトと戦ったカデシュの戦いが彫られています。のちにラムセス2世がヒッタイトの王に書いた手紙が残っています。何への返事だったでしょう？
answer: ヒッタイトの王が、エジプトの勝利をたたえて送った贈り物。
answer: 「勝った」という言い分への、ヒッタイトの王の文句。
answer: ヒッタイトの王が、もう一度戦おうと送った果たし状。
correct: 2
hint: 同じ戦いの話を、相手の国の側から聞いたら？
right: ラムセス2世は、ヒッタイトの王ハットゥシリ3世への手紙で、戦いに勝ったという自分の言い分への文句に答えています。この戦いは、古代の中東のどの戦いよりも多くの文と壁の絵が残っていますが、ほとんどがエジプトの側から見たものです。両方の国が自分の勝ちだと言った、と書く学者もいます。のちに結ばれた和平の条約も、ヒッタイトの版では「エジプトが和平を求めてきた」、エジプトの版ではその逆に書かれています。
wrong: 贈り物でも、果たし状でもありません。ヒッタイトの王ハットゥシリ3世が、ラムセス2世の「勝った」という言い分に文句を言い、ラムセス2世が手紙で答えたのです。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # emotion: teasing
    文句を言われたんだ。……そりゃそうだよね。こんなに大きく「勝った」って彫られたら
    # speaker: eg_captain_mahmoud
    言われたとも。王さまは、手紙で言い返した。……壁のほうは、何も言い返さないがね
- else:
    # speaker: eg_captain_mahmoud
    文句だ。向こうの王さまが「勝ったのは、そっちじゃない」と言ってきた。王さまは、手紙で言い返した
}
# speaker: eg_captain_mahmoud
あとで仲直りの約束を結んだときも、同じだ
# speaker: eg_captain_mahmoud
向こうの版には「エジプトが頼んできた」、こっちの版には「向こうが頼んできた」と書いてある
# speaker: eg_rashid
両方が「得をした」と言える取引は、いい取引だ
# speaker: heroine
# emotion: smile
ラシードさん、それはちょっと、いい話にしすぎですよ
# speaker: eg_captain_mahmoud
川には、岸が二つある。……話にも、言い分が二つある
# speaker: narrator
壁の王の姿のそばに、角の丸い細長い輪が彫ってあった。輪の中に、小さな字が詰まっている。
# speaker: eg_captain_mahmoud
あの輪の中が、王さまの名前だ。太陽の丸と、お産の字が並んでる。……王さまが自分で彫らせて、みんなに読ませてる名前だ

::: quiz eg_luxor_temple_ramesses_name
difficulty: medium
question: 「王さまが自分で彫らせて、みんなに読ませてる名前だ」と船長が言います。王の名を囲む輪（カルトゥーシュ）には、太陽の円盤と、お産を表す字が並んでいます。ラムセスという名は、どういう意味でしょう？
answer: 「ラーが、彼を生んだ」
answer: 「ラーの息子は、強い」
answer: 「太陽のように、長く生きる」
correct: 1
hint: 太陽の円盤は、太陽の神ラーを表します。そのあとに、お産の字が続きます。
right: ラムセス（ラー・メス・ス）は「ラーが、彼を生んだ者」という意味で、続けて「アメンに愛された者」とも書かれます。ヒエログリフはふつう母音を書かないので、ラムセスという読み方は、今の人がつけたものです。ヒッタイトの都ハットゥシャで見つかった手紙は、母音まで書く楔形文字で書かれていて、そこには当時の名が「リアメセサ」に近い音で書かれています。
wrong: 強い息子でも、長生きの名でもありません。ラムセスは「ラーが、彼を生んだ者」という意味です。ヒッタイトの手紙には「リアメセサ」に近い音で書かれていて、当時の呼び方が分かります。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # term: eg_term_ra
    # local_word: eg_luxor_word_ra
    「ラーが、彼を生んだ」。……太陽の神さまがお母さん、っていう名前なんだ
    # speaker: eg_captain_mahmoud
    神さまから生まれた、というところが、王さまには大事だったんだろう
- else:
    # speaker: eg_captain_mahmoud
    # term: eg_term_ra
    # local_word: eg_luxor_word_ra
    「ラーが、彼を生んだ」だ。太陽の丸がラーで、その横の字が「生む」だ
}
# speaker: eg_captain_mahmoud
# local_word: eg_luxor_word_mes
しかも、当時はラムセスとは呼んでなかったかもしれない。ヒッタイトの手紙には、「リアメセサ」と書いてある
# speaker: heroine
# reaction: heroine,surprised,exclamation
リアメセサ……。急に、知らない人みたいになっちゃった
# speaker: eg_hazem
文句への返事の手紙にも、ちゃんと自分の名前を書いたんだね
# speaker: eg_captain_mahmoud
名前を間違えたら、文句がもう一つ増えるからな
# speaker: eg_captain_mahmoud
この王さまには、子どもが百人近くいた。跡を継いだのは、十三番目の息子だ
# speaker: eg_captain_mahmoud
上の兄さんたちは、父親より先に死んでしまった。……王さまが、長生きしすぎたんだ
# speaker: eg_hazem
十三番目……。ぼくなら、待ちくたびれる
# speaker: eg_rashid
待っていれば、いつかは店を継げる。……ただし、そのとき店が残っていれば、だ
# speaker: narrator
柱の並ぶ中庭に入ると、柱のずっと上のほうに、古い木の扉が見えた。宙に浮いているような高さだ。
# speaker: narrator
扉の上には、さっき岸から見たモスクの塔が立っている。
# speaker: eg_captain_mahmoud
この町の者は、何百年も、神殿の上で暮らしてた。家も店も、神殿に積もった土と瓦礫の上に建ってたんだ
# speaker: eg_captain_mahmoud
百何十年か前に、その土を掘りはじめたら、下から神殿が出てきた
# speaker: eg_captain_mahmoud
モスクだけは、そのまま残った。だから、モスクの扉が、あんな高い所にあるんだ
# speaker: eg_captain_mahmoud
……モスクの前は、教会だった。その前は、神殿だった。同じ場所で、三千年以上、誰かがずっと祈ってるんだ
# speaker: narrator
中庭の奥の、柱が並ぶ廊下の壁には、長い行列の浮彫が続いていた。舟の形の神輿を、たくさんの人が肩に担いでいる。
# speaker: eg_captain_mahmoud
# term: eg_term_amun
# term: eg_term_opet
オペトの祭りだ。年に一度、カルナックの神殿のアメンの像が、奥さんのムトと息子のコンスと一緒に、舟に乗ってここまで来た
# speaker: eg_captain_mahmoud
# term: eg_term_mut
# term: eg_term_khonsu
そして、この神殿にしばらく泊まっていくんだ
# speaker: eg_captain_mahmoud
川を行く本物の舟は、レバノン杉で造って、金を張ってあった
# speaker: eg_captain_mahmoud
名前は「舳先の力強いアメン」。舳先にも艫にも、羊の頭が付いていた
# speaker: eg_hazem
# reaction: heroine,surprised,question
金を張った舟！　……じゃあ、腹に金を入れた舟だって、きっとあるよね
# speaker: eg_rashid
外に張るのと、中に隠すのとは、違う商売だ
# speaker: eg_captain_mahmoud
祭りは、王さまが替わるたびに長くなった。十一日だったのが、最後は二十七日になった
# speaker: eg_captain_mahmoud
……休みを長くする王さまは、いい王さまだ
# speaker: eg_captain_mahmoud
最後の問題だ。……古い神さまは、今も、この町を回ってる。あのモスクに眠る聖者の祭りで、みんなが担いで回るのは、何だ？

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
    舟なんだ。……祈る相手が替わっても、担ぐのは舟のままなんだね
    # speaker: eg_captain_mahmoud
    昔の祭りの名残かどうかは、誰にも分からない。……だが、担いでる者の肩にかかる重さは、三千年前と同じだ
- else:
    # speaker: eg_captain_mahmoud
    舟だ。聖者の祭りでも、舟を担いで回る。オペトの祭りの名残かどうかは、誰にも分からない
    # speaker: eg_captain_mahmoud
    ……だが、担いでる者の肩にかかる重さは、三千年前と同じだ
}
# speaker: narrator
塔門を出ると、神殿の前から北へ、まっすぐな石の道が延びていた。両側に、スフィンクスの像が並んでいる。
# speaker: eg_captain_mahmoud
あの道は、カルナック神殿まで続いてる。昔は「神の道」と呼ばれてた
# speaker: heroine
# emotion: smile
神さまは、行きも帰りも舟に乗ってたんだね。……二つの神殿で、一組なんだ
{
- quiz_score == 5:
    # speaker: eg_captain_mahmoud
    五つとも正解か。……分かる客だ。こういう客には、話が長くなるぞ。覚悟しな
- quiz_score >= 3:
    # speaker: eg_captain_mahmoud
    半分より多く、答えが分かってた。残りも、今日分かった。分かる客っていうのは、そういう客のことだ
- else:
    # speaker: eg_captain_mahmoud
    ほとんど、わたしがしゃべったな。……それでいい。聞いてるあいだ、あんたたちは、ずっと驚いたり笑ったりしてた
    # speaker: eg_captain_mahmoud
    両方の岸の話を面白がれる客は、分かる客だ
}
# speaker: eg_captain_mahmoud
さて、舟の話をしよう。……続きは、川の上でな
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
# term: eg_term_felucca
船長のファルーカは、神殿の前の岸につながれたまま、ゆっくり揺れていた。
# speaker: narrator
ラシードは船べりに腰かけて、口ひげをなでている。{heroine_name}が、その前に立った。
# speaker: heroine
# emotion: teasing
ラシードさん。カイロで夜行列車に乗るとき、ホームでなぞなぞをもらいましたよね。ナビーラさんの、今年の分
# speaker: heroine
# item_out: eg_cairo_riddle_notes
「毎晩、門をくぐりながら十二の時を渡り、朝には生まれたての顔で出てくる旅人」。……答えを言ってもいいですか
# speaker: eg_rashid
……言いなさい。わたしと同じ答えなら、腹が立つ。違っていたら、もっと腹が立つ。どちらの覚悟も、できている
# speaker: heroine
# emotion: teasing_big
太陽に決まってるじゃないですか
# speaker: narrator
ラシードは、しばらく黙って彼女を見ていた。それから、口ひげの下で、長く息を吐いた。
# speaker: eg_rashid
……わたしの答えと、同じだ
# speaker: eg_rashid
腹が立つ
# speaker: eg_hazem
じゃあ、ばあちゃんの勝ちだ。今年も、ラシードさんの負け
# speaker: eg_rashid
なぜ、わたしの負けになる。答えは合っていた
# speaker: eg_hazem
だって、先に答えたのは、ラシードさんじゃないもん
# speaker: eg_rashid
……孫というのは、だんだん、ばあさんに似てくるものだな
# speaker: eg_captain_mahmoud
太陽の、夜の舟の話か
{ cond("time night"):
    # speaker: eg_captain_mahmoud
    その太陽なら、さっき向こうの岸に沈んだ。今ごろは、夜の一つ目の門の前だ
- else:
    # speaker: eg_captain_mahmoud
    その太陽なら、今はまだ空の上だ。向こうの岸に沈んだら、夜の一つ目の門をくぐる
}
# speaker: narrator
船長は日よけの屋根の縁から、帆を下ろした舟を一艘ほどいて、甲板の上に置いた。
# speaker: narrator
カイロのハーン・ハリーリの露店から、この船に来た舟だ。ナビーラの工房の十二艘のうちの、下りの一艘。
# speaker: eg_hazem
じゃあ、舟の腹を——
# speaker: eg_captain_mahmoud
開けない。これは、わたしの帰り道の舟だ
# speaker: eg_rashid
# term: eg_term_pound
では、わたしが買おう。値段を言ってくれ。それより一ポンドも高くは払わないが
# speaker: eg_captain_mahmoud
売らない。……あんたは、値段の話から始めたからな
# speaker: narrator
船長は、帆を下ろした舟を、{heroine_name}の前へ押しやった。
# speaker: eg_captain_mahmoud
この人たちは、神殿の話から始めた。舟を見ていいのは、この人たちだ
# speaker: narrator
ラシードは何か言い返しかけて、やめて、口ひげをなでた。
# speaker: eg_rashid
……正しい順番だ。今日は、二度も負けた
# speaker: narrator
{heroine_name}は、帆を下ろした舟を両手で持ち上げて、そっと裏返した。
# speaker: heroine
# emotion: surprised
……あ。舟の底の竜骨に、何か彫ってある
# speaker: narrator
舟の底には、背骨のようにまっすぐな木（竜骨）が通っている。
# speaker: narrator
そこに、細い線がいくつも刻まれていた。字を半分だけ彫ったように見える。
# speaker: heroine
# emotion: serious
もしかして……
# speaker: narrator
彼女は胸のバッグから白い帆の舟を出して、同じように裏返した。
# speaker: narrator
そちらの竜骨にも、細い線が刻まれている。でも、線の形は違った。
# speaker: heroine
ナビーラさんの手紙にあった「上りと下り、二つそろえて」って……これのことかも
# speaker: eg_rashid
紙と鉛筆なら、ある。値段を書き留めるのに、いつも持ち歩いている
# speaker: narrator
ラシードの手帳から紙を一枚破って竜骨に当て、鉛筆を寝かせてこすった。
# speaker: narrator
白い紙に、彫りの線が灰色に浮かび上がった。一艘に一枚ずつ、写しが二枚できた。
# speaker: heroine
# emotion: smile
二枚を重ねてみよう。舳先の向きをそろえて
# speaker: narrator
# minigame: keel_match auto matched
甲板の上で、川風が二枚の紙の端をめくった。
* [拓本：すぐに重ねられた # option: matched]
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    ……ぴったり重なった。一つの字になったよ
* [拓本：何度か試して重ねた # option: matched_slow]
    # speaker: heroine
    # reaction: heroine,teasing,music
    くるくる回して、やっと重なった。……川風がいじわるするんだもん
* [拓本：彼女が重ねた # option: her_match]
    # speaker: heroine
    # emotion: teasing
    貸して。……ほら、舳先と舳先を同じ向きにすれば。一つの字になった
-
# speaker: narrator
半分ずつの線が重なって、一つの字になっていた。
# speaker: eg_captain_mahmoud
# local_word: eg_luxor_word_furn
……フルン
# speaker: heroine
フルン？
# speaker: eg_captain_mahmoud
窯のことだ。パンを焼く窯も、焼き物を焼く窯も、フルンという
# speaker: eg_hazem
窯！　……ばあちゃんの手紙には「金は、舟の腹」ってあったよね。じゃあ、金は窯の中？　どこの窯？
# speaker: narrator
ラシードが、重なった二枚の紙を、長いこと見下ろしていた。
# speaker: eg_rashid
……ナビーラめ。なぞなぞを一つ解かせてくれたと思ったら、もう次のなぞなぞを出してくる
# speaker: eg_rashid
四十年、なぞなぞは毎年一つずつだった。今年の分で、しまいだと思っていた。……あれは、もういないのだから
# speaker: eg_rashid
四十一年目の、なぞなぞだ
# speaker: heroine
# emotion: smile
今度のは、みんなで解く番ですね。ラシードさんが先に答えても、ちゃんと勝ちにしましょう
# speaker: eg_rashid
……その言い方も、あれに似ている
# speaker: heroine
# emotion: serious
上りの舟と下りの舟で、一つの字になる。……二つそろえないと、読めないようになってたんだ
# speaker: eg_captain_mahmoud
……その舟、一艘持っていきな
# speaker: heroine
# emotion: surprised
えっ。でも、船長さんの帰り道の舟でしょう？　それに、一艘だけだと、すねたときに困るって言ってたのに
# speaker: eg_captain_mahmoud
片方がすねても、もう連れて帰る相手はいないな。……まあいい。わたしが、すねずに帰ればいいだけだ
# speaker: eg_captain_mahmoud
二艘とも持っていかれたら、わたしが帰れない。でも、一艘残れば帰れる
# speaker: eg_captain_mahmoud
……片割れは、片割れのそばにいるのがいい
* [「三百ポンドで、譲ってください」 # option: buy_boat]
    # money: -300
    # item: eg_luxor_down_boat
    # speaker: eg_captain_mahmoud
    ただでいいと言ってるのに。……なら、三百ポンドだ。縁起の分は、おまけしとく
    # speaker: eg_rashid
    三百。……正しい値段だ。今日はじめて、わたしの思ったとおりになった
* [「ありがとうございます」と受け取る # option: take_gift]
    # item: eg_luxor_down_boat
    # speaker: eg_captain_mahmoud
    分かる客への、ごほうびだ。大事にしな
    # speaker: eg_rashid
    ただ、か。……ただより正しい値段は、あまりない
* [「二艘、並べておいてください」と返す # option: leave_pair]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    ……ううん。字は、もう写させてもらったから
    # speaker: heroine
    # emotion: smile
    それに、二艘いないと、船長さんがすねたときに、連れて帰ってもらえないでしょう？
    # speaker: eg_captain_mahmoud
    欲のない客だ。……写しは、持っていきな
-
{ cond("item eg_luxor_down_boat held"):
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    帆を下ろした舟が、こちらの手のひらにのった。思っていたより、軽い。
    # speaker: heroine
    # emotion: shy
    これが、あなたの舟だね。わたしのは上りで、あなたのは下り。……昼の舟と夜の舟みたい
- else:
    # speaker: narrator
    船長は、ほどいた舟を、日よけの屋根の縁のもとの場所に結び直した。二艘の舟が、また並んだ。
}
# speaker: narrator
# item_show: eg_luxor_keel_rubbing
{heroine_name}は、二枚の写しを重ねたまま、手帳に挟んだ。
-> END
