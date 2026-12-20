INCLUDE modules.ink
-> DONE

// ルクソールの市場の布屋（話して買う店）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 衣装は仮：白いガラベーヤの衣装の絵がまだないので、shop/catalog.json の eg_galabeya_white はインド編の衣装 salwar_kameez_01 を使う
// （カイロのお店と同じ扱い。絵が届いたら costume を替える）。背景 eg_bg_luxor_cloth_shop は写真なしの neutral。
//
// 布屋の主人（eg_luxor_cloth_seller、60代の男）は、値切られるのが何より好き。大きなため息はわざと、小さなため息が本物
// （ミニゲーム galabeya_haggle の前振り）。白は、女の人はふつう選ばない色。彼女はそれでも白を選ぶ。値段 EGP 900 はゲーム用の仮。
// 交渉の分かれ方：pay_asking 900（主人は「楽しみを値切られた」と嘆く）／haggle 700・spark +1（二人で主人のため息を読む）／
//   ask_her 800・trust +1（彼女が自分で「白がいい」と言う）／think_later「また今度」。

::: shop eg_luxor_cloth_shop
name: 市場の布屋
description: ルクソールの市場の奥にある、布の棚に囲まれた細い店。主人は、値切られるのが何より好き。
heroine_line: わたしの背より高い棚に、布がぎっしり詰まってる。……奥から、誰かの大きなため息が聞こえるね
outfits: eg_galabeya_white
:::

::: outfit eg_galabeya_white
costume: salwar_kameez_01
name: 白い綿のガラベーヤ
description: エジプトの国民服といわれる、ゆったりした長い服。これは白い綿の一着で、首回りに、同じ白い糸で細かな刺繍が入っている。
price: 900
bought_line: 白は、汚したら目立つよね。……だから、ちゃんと前を見て歩くことにする。たぶんね
:::

// 初めて店に入ったときだけ。常連の女の人と主人の値切り合いを見て、ため息の見分け方を教わる。この後に、交渉の場面が続く。
=== eg_luxor_cloth_shop_intro ===
# scene
# at: shop eg_luxor_cloth_shop
# priority: -2
# person: eg_luxor_cloth_seller
# background: eg_bg_luxor_cloth_shop
# speaker: narrator
市場の奥の布屋は、店というより、布の棚にはさまれた細い通路のようだった。その奥から、深いため息が聞こえてきた。
# speaker: eg_luxor_cloth_seller
……三百？　三百だって？　そんな値段じゃ、うちの孫は明日から裸で歩くことになる
# speaker: narrator
白いひげの主人が、胸に手を当てて天井を仰いでいた。その向かいで、黒い服の女の人が腕を組んで立っている。一歩も引く気はないようだ。
# speaker: narrator
主人が、もう一度ため息をついた。今度のは、さっきよりずっと小さかった。女の人の口の端が、少し上がった。
# speaker: eg_luxor_cloth_seller
……三百五十。孫には、わたしから謝っておく
# speaker: narrator
女の人は布を受け取ると、主人の肩をぽんとたたいて帰っていった。主人は、なぜかうれしそうに手をもんでいる。
# speaker: heroine
# reaction: heroine,surprised,question
……今の、けんかしてたんじゃないんですか？
# speaker: eg_luxor_cloth_seller
# local_word: eg_cairo_word_umm
# term: eg_term_pound
# term: eg_term_haggling
けんか？　あれは隣の通りのウンム・アフマドだよ。三十年、毎週ああやって、わたしから五十ポンドずつ値切っていく。いい客さ
# speaker: heroine
# emotion: teasing
さっきの大きなため息って、わざとですか？
# speaker: eg_luxor_cloth_seller
大きいほうはわざとだ。小さいほうが本物のため息だよ。……覚えておくといい。この店で値切るときに役に立つ
# speaker: narrator
# local_word: eg_cairo_word_galabeya
棚には、色とりどりのガラベーヤが並んでいた。エジプトの人が着る、ゆったりした長い服だ。その端に、一着だけ白いのがある。
# speaker: heroine
あの白いガラベーヤ、見せてもらってもいいですか？
# speaker: eg_luxor_cloth_seller
いいよ。ただ、女の人はたいてい、色のついた服を選ぶけどね
# speaker: narrator
主人が広げると、首回りに、同じ白い糸で細かな刺繍が入っていた。光に向けたときだけ、模様が浮かんで見える。
# speaker: heroine
# emotion: happy
白い布に、白い糸で刺繍してある。……近くで見ないと、分からないね
# speaker: eg_luxor_cloth_seller
近くで見る客には、ちゃんと見えるのさ。……さて、値段の話をしようか
-> END

// 交渉の場面。何度でも入れる（# repeat: always）。服を買うと、もう流れない（# when:）。
=== eg_luxor_cloth_shop_haggle ===
# scene
# title: 白いガラベーヤの値段
# at: shop eg_luxor_cloth_shop
# priority: -1
# repeat: always
# when: not outfit eg_galabeya_white
# person: eg_luxor_cloth_seller
# background: eg_bg_luxor_cloth_shop
{ cond("seen eg_luxor_cloth_shop_haggle"):
    # speaker: eg_luxor_cloth_seller
    # local_word: eg_cairo_word_galabeya
    # term: eg_term_haggling
    戻ってきたね。白いガラベーヤは、まだここにあるよ。……さあ、値切りの続きをやろう
- else:
    # speaker: narrator
    # local_word: eg_cairo_word_galabeya
    主人は白いガラベーヤを台の上に置いて、両手をもみ合わせた。
}
# speaker: eg_luxor_cloth_seller
# term: eg_term_pound
# term: eg_term_haggling
九百ポンドだ。……さあ、次はそっちが値段を言う番だ。値切りは、この店でいちばん楽しい時間だからね
* [九百ポンド、そのまま払います。 # option: pay_asking]
    # outfit: eg_galabeya_white
    # money: -900
    # speaker: eg_luxor_cloth_seller
    ……え？　値切らないのかい
    # speaker: narrator
    主人は胸に手を当てて、天井を仰いだ。今度のため息は、さっきのどれよりも大きかった。
    # speaker: eg_luxor_cloth_seller
    これじゃあ、わたしの楽しみのほうを、まるごと値切られたようなもんだ
    # speaker: heroine
    # reaction: heroine,teasing_big,sweat
    楽しみのほうを値切ったことになっちゃうんだ……
* [七百ポンドではどうですか？ # option: haggle]
    # outfit: eg_galabeya_white
    # money: -700
    # rel: spark +1
    # speaker: eg_luxor_cloth_seller
    七百！　……いい数字を出すね。腹が立つ。八百五十だ
    # speaker: heroine
    # emotion: teasing
    本物は、小さいほうのため息だったよね。……わたしが目で合図するから、そこで「七百」って言って
    -> eg_luxor_cloth_shop_haggle_play ->
    # speaker: eg_luxor_cloth_seller
    # local_word: eg_cairo_word_umm
    七百だ。……いい値切りだった！　今日の客の中で、ウンム・アフマドの次にうまかったよ
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    二番！　……一番になるには、三十年かかりそう
* [君が決めていいよ。白にする？ # option: ask_her]
    # outfit: eg_galabeya_white
    # money: -800
    # rel: trust +1
    # speaker: narrator
    彼女は色のついた棚を一度見て、それから白い一着に目を戻した。
    # speaker: heroine
    # emotion: serious
    白がいいです。色のついた服じゃなくて、この一着が。……汚すのは、ちょっとこわいけど
    # speaker: eg_luxor_cloth_seller
    たいていの人は、迷ったあげく色のついたほうにする。迷って白にした人には、八百でいいよ
    # speaker: heroine
    # emotion: happy
    迷ったの、ばれてた……
* [少し考えさせてください。 # option: think_later]
    # later
    # speaker: eg_luxor_cloth_seller
    白いのは逃げないよ。逃げるのは、値切りの機会だけだ。……また来な
    # speaker: heroine
    # emotion: smile
    じゃあ、それまで売れ残っててくださいね。また来ます
    -> END
-
# speaker: narrator
白いガラベーヤを受け取ると、思っていたより少しだけ重かった。
-> END

// ───── 白いガラベーヤの値切り（ミニゲーム「白いガラベーヤの値段」。# minigame: galabeya_haggle）。
// 上の knot の haggle（七百では？）の選択肢の中から呼ぶ手伝いの knot。払う金額（七百）と品物・関係値は選択肢の札のままで、
// ゲームの結果では変えない。結果で変わるのは、値切りの運びと主人・彼女の数行だけ。どの結果でも、主人は値切りを楽しむ。
// この後は、上の knot の「七百。……いい値切りだった！」へ戻る。結果の選択肢に関係値は付けない（docs/13 4.4）。おまかせは clean_deal。
=== eg_luxor_cloth_shop_haggle_play ===
# speaker: narrator
# minigame: galabeya_haggle auto clean_deal
主人は布の端をつまんだまま、天井近くまで積まれた反物を見上げた。値段は、まだ下がらない。
* [値切り：彼女の目配せの後、小さいため息に合わせて言うと、七百まで下がった # option: clean_deal]
    # speaker: narrator
    {heroine_name}が目で合図した、すぐ後だった。主人が小さく息を吐いたところへ「七百」と言うと、値段はすんなり下がっていった。
    # speaker: eg_luxor_cloth_seller
    ……見抜かれたか。小さいほうのため息を
    # speaker: heroine
    # emotion: teasing
    ね。小さいため息の前には、肩が下がるの。……ずっと見てたら分かったんだ
* [値切り：何度かうまくいかなかったが、粘って七百まで下げた # option: ground_deal]
    # speaker: narrator
    わざとの大きなため息につられて値段を言いかけるたびに、主人はうれしそうに首を振る。それでも粘るうちに、値段は少しずつ下がった。
    # speaker: eg_luxor_cloth_seller
    大きいほうのため息に三回も釣られる客は、久しぶりだよ。……楽しかった
    # speaker: heroine
    # emotion: smile
    わたしたち、楽しまれてたんだ……
* [値切り：主人が聞こえないふりをしたので、彼女が代わりに値切った # option: she_closed]
    # speaker: narrator
    # local_word: eg_cairo_word_galabeya
    こちらが「七百」と言うと、主人はわざと耳をふさいでみせた。{heroine_name}が白いガラベーヤを抱えたまま一歩前へ出て、にこっと笑う。
    # speaker: heroine
    # emotion: smile
    七百で、お願いします。……このガラベーヤ、大事に着ますから
    # speaker: eg_luxor_cloth_seller
    # term: eg_term_haggling
    ……そんな顔で言われたら、値切り合いにならん。ずるい客だ
-
->->
