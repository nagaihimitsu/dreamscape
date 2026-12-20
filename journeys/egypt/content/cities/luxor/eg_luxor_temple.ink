INCLUDE modules.ink
-> DONE

// ルクソール神殿の場所のファイル：フィナーレの前の会話・ルクソールのフィナーレ・フィナーレの後の、舟の底の字の場面。2026-12-20 に短くした。
// ルクソール神殿は本筋の観光地ではない（地図の出来事はフィナーレだけ）ので、神殿の前の岸の会話を
// フィナーレの場面の前（# at: scene eg_luxor_finale_battle、-1）に置いた。出典は scenes/catalog.json の eg_luxor_temple_walk と eg_luxor_finale_battle。
//
// 筋：夕方、神殿の前の岸のマフムード船長のファルーカ。屋根に、帆を下ろした舟（下り舟）が一艘。ラシードもハーゼムも来ている。
// 船長は「舟は、この町の話が分かる客にだけ見せる」と、神殿を歩きながら問題を出す。芯は「川には岸が二つある。話も、二つある」。
//   会話：二本のオベリスクの高さ（背の低いほうを高い台に載せた。パリへ行ったのは、背の低いほう。「フランスの人には、言うなよ」）。
//   第1問：パリへ運ばれた台座のヒヒが、広場に飾られなかったわけ（男の印が、はしたないとされた。今はルーヴル）。
//   第2問：塔門のカデシュの戦い。のちにラムセス2世がヒッタイトの王に書いた手紙は、「勝った」という言い分への文句への返事。
//   第3問：神殿の上のモスクの聖者の誕生祭で、担いで回るのは舟（オペト祭の舟の行列に似ている。名残かどうかは確かめられていない）。
// モスクは今も使われている。礼拝の場面は書かない。
// フィナーレの後：二艘の舟の底の彫りを鉛筆でこすって写し、重ねると「フルン」（窯）の字になる（keel_match）。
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
// 彼女が先に気づく二つ（一本だけのオベリスク・神殿の上のモスク）が、フィナーレの最初の話と最後の問題の入口になる。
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
# term: eg_term_felucca
町の真ん中にある神殿の前の岸に、見覚えのある船がつないであった。日よけの屋根の縁に、帆を下ろした小さな舟が結びつけてある。
# speaker: narrator
その船べりに、白い口ひげの老人が先に来て、腰かけていた。
# speaker: eg_rashid
遅かったな
# speaker: heroine
# reaction: heroine,surprised,exclamation
ラシードさん……！　どうして、ここにいるんですか
# speaker: eg_rashid
二艘がそろう所を、この目で見たい。買えなくても、見るのに金はかからん
# speaker: eg_hazem
# se: footsteps_run
待って！　ぼくも混ぜて！
# speaker: narrator
ハーゼムが、岸の階段を一段とばしで駆け下りてきた。息が切れている。
# speaker: eg_hazem
下り舟って、あれ？　……舟の腹を、一回だけ開けさせて。一回だけでいいから
# speaker: eg_captain_mahmoud
そろいもそろって、舟の話か
# speaker: eg_captain_mahmoud
着いた朝に言っただろう。舟は、この町の話が分かる客にしか見せない
# speaker: eg_captain_mahmoud
川には、岸が二つある。話も同じで、たいてい言い分が二つある。片方の岸の話しか知らない客には、舟は見せられない
# speaker: narrator
# term: eg_term_pylon
岸から見上げると、神殿の大きな門（塔門）の前に、先のとがった細い石の柱が一本立っていた。
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_obelisk
オベリスク……。一本だけ？　門の前って、ふつう二本で一組じゃない？
# speaker: eg_captain_mahmoud
片割れは、パリにある
# speaker: narrator
{heroine_name}は、胸のバッグの上から、中の白い帆の舟に手を当てた。それから、塔門の上へ目を移して、ぴたりと動きを止めた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……待って。神殿の上に、モスクが乗ってる
# speaker: narrator
神殿の古い石の壁の上から、モスクの塔が一本、空へ伸びている。三千年以上前の神殿とモスクが、一つの建物のようにくっついていた。
# speaker: eg_captain_mahmoud
行こう。神殿の話は、神殿の中でする。……船は、ここで待たせておく
-> END

// ───── ルクソールのフィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
// 相手はマフムード船長。ラシードとハーゼムは、聞く側に回される。題は「両岸の言い分」。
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
# speaker: eg_hazem
船長、ぼくも答えていい？　ルクソールでも一番の案内人だからね
# speaker: eg_captain_mahmoud
# introduce: eg_captain_mahmoud
案内人は、答えを知ってるだろう。知ってる者に聞いても退屈だ。あんたは舟を漕ぐ係だ。黙ってついてきな
# speaker: eg_hazem
……漕ぐ係って
# speaker: narrator
# term: eg_term_obelisk
# term: eg_term_pylon
船長は塔門の前で足を止めた。一本だけ残ったオベリスクを見上げてから、何も立っていない左の台を、あごで指した。
# speaker: eg_captain_mahmoud
昔ここに二本立ってたころ、二本は同じ高さに見えた。だが、本当は同じじゃなかった。背の低いほうを高い台に乗せて、同じ高さに見せた、と言われてる
# speaker: eg_captain_mahmoud
パリへ行ったのは、その背伸びしてたほうだ。……フランスの人には、言うなよ
# speaker: eg_hazem
# reaction: heroine,teasing,music
言いたい。すごく言いたい
# speaker: eg_captain_mahmoud
# term: eg_term_baboon
# exhibit: eg_exhibit_luxor_temple_baboons
もとの台座には、ヒヒが彫ってあった。朝日に向かって、両手を上げてるヒヒだ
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
hint: ヒヒたちは、服を着ていません。
right: 台座のヒヒたちは、男の印をはっきり見せて、朝日に両手を上げています。パリでオベリスクと並べて飾るつもりでしたが、人前に出すにはみだらだとされ、ルーヴル美術館へ送られました。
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
right: ラムセス2世は、ヒッタイトの王への手紙で、「勝った」という自分の言い分への文句に答えています。この戦いの記録は、ほとんどがエジプトの側から見たものです。両方の国が自分の勝ちだと言った、と書く学者もいます。
wrong: 贈り物でも、果たし状でもありません。ヒッタイトの王が、ラムセス2世の「勝った」という言い分に文句を言い、ラムセス2世が手紙で答えたのです。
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
あとで仲直りの約束を結んだときも、同じだ。向こうの版には「エジプトが頼んできた」、こっちの版には「向こうが頼んできた」と書いてある
# speaker: eg_rashid
両方が「得をした」と言える取引は、いい取引だ
# speaker: eg_captain_mahmoud
川には、岸が二つある。……話にも、言い分が二つある
# speaker: narrator
柱の並ぶ中庭に入ると、柱のずっと上のほうに、古い木の扉が見えた。扉の上には、さっき岸から見たモスクの塔が立っている。
# speaker: eg_captain_mahmoud
この町の者は、何百年も、神殿に積もった土の上で暮らしてた。百何十年か前に、その土を掘ったら、下から神殿が出てきた。モスクだけは、そのまま残った。だから、扉があんな高い所にあるんだ
# speaker: narrator
中庭の奥の壁には、長い行列の浮彫が続いていた。舟の形の神輿を、たくさんの人が肩に担いでいる。
# speaker: eg_captain_mahmoud
# term: eg_term_amun
# term: eg_term_opet
オペトの祭りだ。年に一度、カルナックの神殿のアメンの神さまが、舟に乗ってここまで来て、しばらく泊まっていった
# speaker: eg_captain_mahmoud
川を行く本物の舟は、レバノン杉で造って、金を張ってあった
# speaker: eg_hazem
# reaction: heroine,surprised,question
金を張った舟！　……じゃあ、腹に金を入れた舟だって、きっとあるよね
# speaker: eg_rashid
外に張るのと、中に隠すのとは、違う商売だ
# speaker: eg_captain_mahmoud
最後の問題だ。……古い神さまは、今も、この町を回ってる。あのモスクに眠る聖者の祭りで、みんなが担いで回るのは、何だ？

::: quiz eg_luxor_temple_mawlid_boat
difficulty: hard
question: 「古い神さまは、今も、この町を回ってる」と船長が言います。神殿の上のモスクには、聖者アブー・ル・ハッガーグが眠っています。その聖者の誕生祭で、モスクのまわりを担いで練り歩くのは、何でしょう？
answer: 金色に塗った、牛の像。
answer: 舟。
answer: 大きな木の、スカラベ。
correct: 2
hint: オペトの祭りで、アメンの神さまは、何に乗って運ばれたでしょう？
right: 聖者の誕生祭では、舟がモスクのまわりを練り歩きます。三千年以上前のオペト祭でも、アメンの像は舟の形の神輿で運ばれました。今の祭りはその名残だと書く本もあります。ただ、昔の祭りがそのまま続いてきたと確かめられているわけではありません。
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
{
- quiz_score >= 3:
    # speaker: eg_captain_mahmoud
    三つとも正解か。……分かる客だ
- quiz_score >= 2:
    # speaker: eg_captain_mahmoud
    半分より多く、答えが分かってた。残りも、今日分かった。分かる客っていうのは、そういう客のことだ
- else:
    # speaker: eg_captain_mahmoud
    ほとんど、わたしがしゃべったな。……それでいい。両方の岸の話を面白がれる客は、分かる客だ
}
# speaker: eg_captain_mahmoud
さて、約束だ。屋根の舟を、下ろしてやる
-> END

// ───── 【フィナーレの後】舟の底の字（エピローグの前の差しこみ）。
// 船長は、値段の話から始めたラシードには売らず、神殿の話から始めた二人に舟を見せる（ラシード「……正しい順番だ」）。
// 腹は開けない（船長の舟。ハーゼムの「開けさせて」は断られる）。手紙の「並べて」「底を見なさい」のとおりに、二艘の底を並べる。
// ラシードの手帳の紙と鉛筆でこすって写す。重ねると「フルン」（窯）。何を焼く窯かは、ここでは誰も分からない。
// ミニゲーム keel_match の結果の選択肢に関係値は付けない。おまかせは matched。
// 下り舟は、船長が「片割れは、片割れのそばに」と差し出す。買う（EGP 300）・譲られる・船長に残す。どれも正解にしない
// （持っていれば、告白の場面とカイロのエピローグの一行が変わる）。写しは、どの道でも on_done で手に入る。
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
神殿の前の岸に戻ると、船長は日よけの屋根の縁から、帆を下ろした舟をほどいて、甲板の上に置いた。
# speaker: eg_hazem
じゃあ、舟の腹を――
# speaker: eg_captain_mahmoud
開けない。これは、わたしの舟だ
# speaker: eg_rashid
# term: eg_term_pound
では、わたしが買おう。値段を言ってくれ。それより一ポンドも高くは払わないが
# speaker: eg_captain_mahmoud
売らない。……あんたは、値段の話から始めたからな。この人たちは、神殿の話から始めた。舟を見ていいのは、この人たちだ
# speaker: eg_rashid
……正しい順番だ
# speaker: narrator
{heroine_name}は、胸のバッグから白い帆の舟を出して、帆を下ろした舟の隣に置いた。
# speaker: heroine
# emotion: serious
手紙には、「二つそろえて」「並べて」「底を見なさい」。……裏返しますね
# speaker: narrator
二艘を並べて、そっと裏返した。どちらの底にも、細い線がいくつも彫ってある。字を半分だけ彫ったように見えた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
……あった。二艘とも、底に何か彫ってある
# speaker: eg_rashid
紙と鉛筆なら、ある。値段を書き留めるのに、いつも持ち歩いている
# speaker: narrator
ラシードの手帳から紙を破って舟の底に当て、鉛筆を寝かせてこすった。白い紙に、彫りの線が灰色に浮かび上がる。一艘に一枚ずつ、写しが二枚できた。
# speaker: heroine
# emotion: smile
二枚を重ねてみよう。舳先の向きをそろえて
# speaker: narrator
# minigame: keel_match auto matched
甲板の上で、川風が二枚の紙の端をめくった。
* [写し：すぐに重ねられた # option: matched]
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    ……ぴったり重なった。一つの字になったよ
* [写し：何度か試して重ねた # option: matched_slow]
    # speaker: heroine
    # reaction: heroine,teasing,music
    くるくる回して、やっと重なった。……川風がいじわるするんだもん
* [写し：彼女が重ねた # option: her_match]
    # speaker: heroine
    # emotion: teasing
    貸して。……ほら、舳先と舳先を同じ向きにすれば。一つの字になった
-
# speaker: eg_captain_mahmoud
# local_word: eg_luxor_word_furn
……フルン。窯のことだ。パンを焼く窯も、焼き物を焼く窯も、フルンという
# speaker: eg_hazem
窯！　……じゃあ、金は窯の中？　どこの窯？
# speaker: eg_rashid
……ナビーラめ。なぞなぞを、もう一つ増やしおった
# speaker: heroine
# emotion: serious
上り舟と下り舟で、一つの字になる。……二つそろえないと、読めないようになってたんだ
# speaker: narrator
{heroine_name}は手帳を開いて、「一、もう一艘の舟を見つけて、二つそろえる。」の行に線を引いた。その横に、「窯」と書く。
# speaker: eg_captain_mahmoud
……その舟、持っていきな。片割れは、片割れのそばにいるのがいい。帰り道のお守りは、また別のを探すさ
* [「三百ポンドで、譲ってください」 # option: buy_boat]
    # money: -300
    # item: eg_luxor_down_boat
    # speaker: eg_captain_mahmoud
    ただでいいと言ってるのに。……なら、三百ポンドだ。縁起の分は、おまけしとく
    # speaker: eg_rashid
    三百。……正しい値段だ
* [「ありがとうございます」と受け取る # option: take_gift]
    # item: eg_luxor_down_boat
    # speaker: eg_captain_mahmoud
    分かる客への、ごほうびだ。大事にしな
    # speaker: eg_rashid
    ただ、か。……ただより正しい値段は、あまりない
* [「北へ帰る舟は、屋根にいてください」と返す # option: leave_pair]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    ……うん。字は、もう写させてもらったから。この舟は、船長さんの帰り道にいてあげて
    # speaker: eg_captain_mahmoud
    欲のない客だ。……写しは、持っていきな
-
{ cond("item eg_luxor_down_boat held"):
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    帆を下ろした舟が、こちらの手のひらにのった。思っていたより、軽い。
    # speaker: heroine
    # emotion: shy
    これが、あなたの舟だね。わたしのは上り舟で、あなたのは下り舟
- else:
    # speaker: narrator
    船長は、ほどいた舟を、日よけの屋根の縁のもとの場所に結び直した。
}
# speaker: narrator
# item_show: eg_luxor_keel_rubbing
{heroine_name}は、二枚の写しを重ねたまま、手帳に挟んだ。
-> END
