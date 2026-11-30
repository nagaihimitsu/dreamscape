INCLUDE modules.ink
-> DONE

// カルナック神殿の場所のファイル（2026-11-29、単位7b）。
// 観光案内 → 観察 → 本筋（番人アブドゥ）→ 本筋の後の寄り道（心臓のスカラベの屋台）。
// 本筋の芯：7回まわる習わしは新しい（ルクソール A1-1）。アブドゥはそれを知っていて、それでも娘のために毎朝歩く。
// 古い物に新しい願いを重ねる。彼女は歩くか歩かないかを自分で決める（歩いたらフラグ eg_luxor_scarab_walked。ギザの告白のデートで読む）。
// 願いの中身は誰も言わない（言わない決まり。何がかなうとされるかは未確認なので、台詞にしない）。
// 心づけ（バクシーシ）は払っても払わなくても話は続く。額 EGP 50 はゲーム用の仮。

// 観光案内。tourism/catalog.json の guideStoryId がこの knot を指す。
// クイズの答え（習わしの古さ・オベリスクの足もと・中庭の下）を先に言わない。
=== eg_luxor_karnak_guide ===
# scene: guide
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_ram_sphinx
羊の頭のスフィンクスが二列に並び、門までの道の両側から、こちらを見下ろしていた。
# speaker: heroine
# emotion: surprised
スフィンクスって、顔は人だと思ってた。ここのは、羊なんだね
# speaker: narrator
門をくぐると、また門がある。その奥に、まだ門がある。
# speaker: narrator
古代の人は、ここをイペト・スウトと呼んだ。いちばん選ばれた場所、という意味だ。
# speaker: heroine
# emotion: teasing
いちばん選ばれた場所。……選ばれ続けて、こんなに大きくなっちゃったんだ
# speaker: narrator
見上げるほどの柱のあいだを抜けると、急に空が広くなった。
# speaker: narrator
四角い大きな池が、水をたたえている。聖なる池。神官たちが、神殿の儀式の前に身を清めた池だ。
# speaker: heroine
神さまに会う前に、まずここで身支度したんだ。……毎日、仕事の前に
# speaker: narrator
# term: eg_term_scarab
池のほとりに、石でできた大きなスカラベがのっていた。
# speaker: narrator
そのまわりを、何人もの人が、同じ向きにぐるぐると歩いている。
# speaker: narrator
誰も話さない。口の中で、何かを数えているように見えた。
# speaker: heroine
# emotion: surprised
みんな、何してるんだろう。……指、折ってる？
-> END

// ───── 本筋。battles/catalog.json の eg_luxor_main_karnak_battle の storyId がこの knot を指す。
// クイズ1：習わしは新しい／2：女王のオベリスクは倒されず包まれた／3：中庭の下の七百の像（ルグランの日誌は見つかっていない）。
// アブドゥは話の途中で一度だけ声をひそめる（クイズ2の前）。同じ話を少し盛る（「世界でいちばん、と言う客もいる」）。
=== eg_luxor_main_karnak_battle ===
# scene: battle
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_galabeya
# term: eg_term_scarab
スカラベの台座のまわりを、灰色のガラベーヤの老人が歩いていた。一周ごとに、指を一本折る。
# speaker: narrator
七本目を折り終えると、老人はこちらに気づき、当たり前のように台座を指さした。
# speaker: enemy
# cutin: name
アブドゥ。ここの番人だ。さあ、あなたも七回。願いごとは、口に出さずに
# speaker: heroine
# reaction: heroine,surprised,question
えっ、わたしも？　七回って、決まってるんですか
# speaker: enemy
決まってる。ここ、ここを見なさい
# speaker: narrator
台座の側面に、ひざまずいた人の姿が彫られていた。何かを差し出している。
# speaker: enemy
王さまだ。神さまの前で、ひざをついてる。三千年前の王さまだよ
# speaker: heroine
三千年前……。じゃあ、こうして歩くのも、そのころから？
-> quiz(1) ->
# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: narrator
    アブドゥは、少しだけ眉を上げた。
    # speaker: enemy
    新しいよ。知ってる。案内の本にも、そう書いてある
- else:
    # speaker: narrator
    アブドゥは、喉の奥で笑った。
    # speaker: enemy
    古いのは、像だけだ。歩くのは、新しい。……知ってて、歩いてる
}
# speaker: heroine
知ってて、毎朝？
# speaker: enemy
毎朝。七回
# speaker: narrator
それ以上は言わずに、アブドゥはこちらの袖を引いた。
# speaker: narrator
# term: eg_term_obelisk
柱のあいだを抜けると、空を刺すような石の柱が立っていた。オベリスクだ。
# speaker: enemy
ハトシェプスト女王のオベリスク。この神殿で、いちばん高い
# speaker: enemy
世界でいちばん、と言う客もいる。わたしも、たまにそう言う
# speaker: heroine
# emotion: teasing
今、さらっと盛りましたね
# speaker: narrator
アブドゥは聞こえないふりをして、あたりを見回した。それから、声を落とした。
# speaker: enemy
次の王さまはね、女王さまを消そうとした、と言われてる
# speaker: heroine
消そうとしたのに、まだ立ってる……
-> quiz(2) ->
# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: enemy
    そう。倒さなかった。足もとを、石で包んだんだ
- else:
    # speaker: enemy
    倒してないよ。足もとを、石の柱で包んだ。上には、自分の字を足した
}
# speaker: narrator
{heroine_name}は、オベリスクの根もとを包む石を見つめたまま、しばらく動かなかった。
# speaker: heroine
隠したものって、残っちゃうんだね。……隠した人より、長く
# speaker: enemy
残っちゃうんだ。……次。もっと何もない所を見せる
# speaker: narrator
連れていかれたのは、がらんとした中庭だった。乾いた土と、石のかけら。
# speaker: narrator
観光客は、誰も足を止めずに通り過ぎていく。
# speaker: enemy
ここ。何も見えないだろう
# speaker: heroine
# emotion: worried
……正直に言うと、はい
-> quiz(3) ->
# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: enemy
    そう。像が、土の下にぎっしり。何もない所に、いちばんたくさんあった
- else:
    # speaker: enemy
    像だよ。石の像が七百あまり。青銅の物が一万七千。何もない所に、いちばんたくさんあった
}
# speaker: enemy
掘った人の日誌は、どこかへ消えた。……わたしは、まだこの下に埋まってると思うね
# speaker: heroine
# emotion: teasing
それも、盛ってます？
# speaker: enemy
これは本気だ
{
- battle_score == 3:
    # speaker: enemy
    三つとも知ってたか。……案内の本、わたしより読んでるね
- battle_score >= 1:
    # speaker: enemy
    少しは知ってた。残りは、今日知った。それでいい
- else:
    # speaker: enemy
    一つも知らなかった？　いい客だ。話しがいがある
}
# speaker: narrator
アブドゥは、手のひらを上にして、こちらへ差し出した。
# speaker: enemy
見せたのは三つ。王さまのひざと、女王さまの石と、何もない所
# speaker: heroine
これ、心づけ……だよね。見せてもらったお礼の
* [五十ポンドを渡す # option: tip]
    # money: -50
    # speaker: narrator
    札を受け取ると、アブドゥはそれを丁寧にたたんで、胸のポケットにしまった。
    # speaker: enemy
    # local_word: eg_cairo_word_shukran
    シュクラン。……あなたたち、いい客だ
* [「シュクラン」と、お礼の言葉だけ言う # option: thanks_only]
    # speaker: narrator
    # local_word: eg_cairo_word_shukran
    アブドゥは手を引っこめて、声を上げて笑った。
    # speaker: enemy
    言葉だけか。いいよ。次は、見せるだけにする
-
# speaker: narrator
池のほとりへ戻ると、アブドゥはまた、スカラベのまわりを歩きはじめた。
# speaker: heroine
アブドゥさん。新しい習わしだって知ってて、どうして毎朝歩くんですか
# speaker: enemy
娘のためだ。カイロの病院で、夜の番をしてる。看護師だ
# speaker: enemy
何を願ってるかは、言わない。言わない決まりだからね
# speaker: enemy
古い物に、新しい願いを重ねたっていいだろう。石は、文句を言わない
# speaker: narrator
{heroine_name}はスカラベを見て、それから、黙って歩く人たちの背中を見た。
# speaker: heroine
……どうしよう
* [「一緒に歩こう」 # option: walk_together]
    # set: eg_luxor_scarab_walked
    # speaker: heroine
    ううん、一人で歩きたい。……願いごとって、一人のものでしょ？
    # speaker: narrator
    彼女は台座の前に立ち、アブドゥの後ろについて歩きだした。指を、一本ずつ折りながら。
    -> eg_luxor_karnak_seven ->
    # speaker: narrator
    七本目の指を折ったところで、彼女は立ち止まり、こちらを振り返った。
    # speaker: heroine
    # emotion: shy
    七回目、なんだか照れちゃった。何を願ったかは、内緒
* [「歩くかどうか、君が決めて」 # option: her_call]
    # set: eg_luxor_scarab_walked
    # rel: trust +1
    # speaker: heroine
    わたしが？　……うん。じゃあ、歩く。七回目で照れても、笑わないでね
    # speaker: narrator
    彼女は台座の前に立ち、アブドゥの後ろについて歩きだした。指を、一本ずつ折りながら。
    -> eg_luxor_karnak_seven ->
    # speaker: narrator
    七本目の指を折ったところで、彼女は立ち止まった。耳まで少し赤い。
    # speaker: heroine
    # emotion: shy
    笑わなかったね。……ありがとう。何を願ったかは、内緒
* [「習わしが新しいなら、歩かなくてもいいかも」 # option: dont_walk]
    # speaker: heroine
    うん。今日は、見てるだけにする
    # speaker: heroine
    # emotion: serious
    でも、新しいからじゃないよ。願いごとが、まだ決まってないの
    # speaker: heroine
    決まってないのに歩いたら、石に悪い気がして
    # speaker: enemy
    それもいい。石は待つ。三千年、待ってる
-
# speaker: narrator
アブドゥは七回目を歩き終えると、指を開いて、何もなかったように持ち場へ戻っていった。
-> END

// ───── 本筋の後の寄り道。心臓のスカラベの屋台（設計 6章 eg_luxor_karnak_scarab_stall）。
// 心臓のスカラベは、死後に心臓を量られるとき、心臓が持ち主に不利な証言をしないように願うお守り（文化 S56）。
// 品物 eg_luxor_scarab_amulet（旅の間持ち歩く。ギザの告白のデートで、彼女が主人公に預ける）。値段 EGP 150 はゲーム用の仮。
// 彼女が自分で選んで買う。断っても話は終わる。出典は scenes/catalog.json。
=== eg_luxor_karnak_scarab_stall ===
# scene: encounter
# title: 黙っていて、のお守り
# at: visit luxor_karnak
# priority: +1
# person: eg_luxor_scarab_seller
# background: eg_bg_luxor_karnak
# speaker: narrator
出口へ向かう道ばたに、小さなスカラベを並べた台があった。青、緑、灰色の石。どれも手のひらに収まる。
{ cond("flag eg_luxor_scarab_walked"):
    # speaker: eg_luxor_scarab_seller
    池で歩いてたね。大きいのは持って帰れない。小さいのを、どうぞ
- else:
    # speaker: eg_luxor_scarab_seller
    池のスカラベは大きすぎる。こっちは小さい。持って帰れるよ
}
# speaker: heroine
# emotion: happy
かわいい。……あ、裏に字が彫ってある
# speaker: eg_luxor_scarab_seller
# term: eg_term_heart_scarab
字のあるのは、心臓のスカラベ。昔は、死んだ人のためのお守りだった
* [What does it mean? # option: ask_meaning # translation: どういう意味があるんですか？]
    # money: -150
    # item: eg_luxor_scarab_amulet
    # speaker: eg_luxor_scarab_seller
    死んだら、心臓を天秤で量られる。そう考えられてた
    # speaker: eg_luxor_scarab_seller
    そのときに、心臓が持ち主に不利なことを言わないように。黙っていて、とお願いする石だよ
    # speaker: heroine
    # emotion: teasing
    自分の心臓に、黙っててってお願いするの？　ちょっと、ずるいお守りだね
    # speaker: heroine
    でも、分かる気もする。言わなくていいって、言ってもらえるの
    # speaker: narrator
    # item_show: eg_luxor_scarab_amulet
    彼女は灰色のひとつを手に取り、裏の字を指でなぞってから、台の上の値札を指さした。
    # speaker: heroine
    これにします。……わたしが選んだの、これ
* [We'll take one. # option: buy_now # translation: ひとつください。]
    # money: -150
    # item: eg_luxor_scarab_amulet
    # speaker: narrator
    # item_show: eg_luxor_scarab_amulet
    屋台の女は、彼女が見ていた灰色のひとつを、迷わず紙に包んだ。
    # speaker: heroine
    # reaction: heroine,surprised,question
    あ、それ。……どうして、わたしが見てたのが分かったんですか
    # speaker: eg_luxor_scarab_seller
    指が、三回それに戻った。……心臓を量られるときに、黙っていてくれる石だよ
    # speaker: eg_luxor_scarab_seller
    心臓が、持ち主に不利なことを言わないように
    # speaker: heroine
    # emotion: smile
    知らないうちに、黙っていての石を選んでたんだ。……大事にするね
* [No, thank you. # option: no_thanks # translation: いえ、けっこうです。]
    # speaker: eg_luxor_scarab_seller
    いいよ。心臓は、自分でしゃべらせるのがいちばんだ
    # speaker: heroine
    # emotion: smile
    ふふ。それ、お守りより効きそう
-
# speaker: narrator
台の上で、残ったスカラベたちが、日を受けて小さく光っていた。
-> END

// ───── 彼女が歩く七回を、口に出さずに数える所（2026-11-30）。ミニゲーム「七回を数える」（# minigame: karnak_seven）。
// 彼女が歩いたとき（walk_together・her_call）だけ。彼女が歩きだした後に呼ぶ。歩かない選択肢（dont_walk）では遊ばない。
// 彼女がスカラベの頭の前を通るたびに数える。ほかの人が通るとき、団体客が横切って彼女が立ち止まるときは数えない。七回目は彼女が少しゆっくりになる。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。フラグ eg_luxor_scarab_walked は変えない。
// どの結果でも、「七本目の指を折ったところで、彼女は……」へ戻る（変わるのは、その前の一行だけ）。願いの中身は言わない。おまかせは counted_seven。
=== eg_luxor_karnak_seven ===
# speaker: narrator
こちらは池のほとりに立って、口に出さずに数えはじめた。池のまわりには、ほかにも歩く人がいる。
# speaker: narrator
# minigame: karnak_seven auto counted_seven art.temple eg_img_luxor_karnak
彼女がスカラベの頭の前を通るたびに、指が一本、折れていく。
* [数え：七回、彼女の指と同じに数えた # option: counted_seven]
    # speaker: narrator
    数えた数は、七。……彼女の七本目の指と、同じだった。
* [数え：どこかで、彼女の数とずれた # option: miscounted]
    # speaker: narrator
    数えた数は、どこかで彼女とずれた。……それでも、七本目の指だけは、はっきり見えた。
-
->->
