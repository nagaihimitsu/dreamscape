INCLUDE modules.ink
-> DONE

// ルクソールの市場の布屋（話して買う店）。2026-12-14 に一から書き直した（声・写真の札は付けていない）。
// 衣装は仮：白いガラベーヤの衣装の絵がまだないので、shop/catalog.json の eg_galabeya_white はインド編の衣装 salwar_kameez_01 を使う
// （カイロのお店と同じ扱い。絵が届いたら costume を替える）。背景 eg_bg_luxor_cloth_shop は写真なしの neutral。
//
// 布屋の主人（eg_luxor_cloth_seller、60代の男）は、値切られるのが何より好き（REDESIGN 2-2・2-6「値切りを楽しむ主人」）。
// 大きなため息はわざと、小さなため息が本物（ミニゲーム galabeya_haggle の、目配せの後の小さなため息の前振り）。
// 布の話は、エジプトの綿の始まり：1820年ごろ、フランス人のジュメルが、カイロの庭に飾りとして植えられていた木の綿の繊維の長さに目をとめ、売り物の綿になった。
// 続き（買った後）は、アメリカの南北戦争でエジプトの綿の求めが増え、作付けが大きく伸びたこと。主人のひいじいさんとひいばあさんの言い合いは架空。出典は scenes/catalog.json。
// 白は、女の人はふつう選ばない色（女性のガラベーヤは柄や明るい色が多い）。彼女はそれでも白を、自分で選ぶ。
// 値段 EGP 900 はゲーム用の仮。
// 交渉の分かれ方（どれにも得と損。どれで買っても、布の話の続きは聞ける）：
//   pay_asking  900（主人は「楽しみを値切られた」と嘆き、たたみ方を教える）
//   haggle      700・spark +1（二人で主人のため息を読む。主人は大喜び）
//   ask_her     800・trust +1（彼女が自分で「白がいい」と言う）
//   think_later 「また今度」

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

// 初めて店に入ったときだけ。この後に、交渉の場面（eg_luxor_cloth_shop_haggle）が続く。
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
白いひげの主人が、胸に手を当てて天井を仰いでいた。
# speaker: narrator
その向かいで、黒い服の女の人が腕を組んで立っている。一歩も引く気はないようだ。
# speaker: narrator
主人が、もう一度ため息をついた。今度のは、さっきよりずっと小さかった。
# speaker: narrator
それを聞いて、女の人の口の端が少し上がった。
# speaker: eg_luxor_cloth_seller
……三百五十。孫には、わたしから謝っておく
# speaker: narrator
女の人は布を受け取ると、主人の肩をぽんとたたいて帰っていった。主人は、なぜかうれしそうに手をもんでいる。
# speaker: heroine
# reaction: heroine,surprised,question
……今の、けんかしてたんじゃないんですか？
# speaker: eg_luxor_cloth_seller
# local_word: eg_cairo_word_umm
けんか？　あれは隣の通りのウンム・アフマドだよ
# speaker: eg_luxor_cloth_seller
# term: eg_term_pound
# term: eg_term_haggling
三十年、毎週ああやって、わたしから五十ポンドずつ値切っていくんだ
# speaker: eg_luxor_cloth_seller
いい客さ。値切りのうまい客は、布をちゃんと見てるからね
# speaker: heroine
# emotion: teasing
さっきの大きなため息って、わざとですか？
# speaker: eg_luxor_cloth_seller
大きいほうはわざとだ。小さいほうが本物のため息だよ
# speaker: eg_luxor_cloth_seller
……覚えておくといい。この店で値切るときに役に立つ
# speaker: narrator
# local_word: eg_cairo_word_galabeya
棚には、色とりどりのガラベーヤが並んでいた。ガラベーヤは、エジプトの人が着る、ゆったりした長い服だ。
# speaker: narrator
赤い刺繍の入ったもの、深い青、黒。その端に、一着だけ白いガラベーヤがある。
# speaker: heroine
あの白いガラベーヤ、見せてもらってもいいですか？
# speaker: eg_luxor_cloth_seller
いいよ。ただ、女の人はたいてい、色のついた服を選ぶけどね
# speaker: narrator
主人が白い綿のガラベーヤを広げると、首回りに、同じ白い糸で細かな刺繍が入っていた。
# speaker: narrator
光に向けたときだけ、模様が浮かんで見える。
# speaker: heroine
# emotion: happy
白い布に、白い糸で刺繍してある。……近くで見ないと、分からないね
# speaker: eg_luxor_cloth_seller
近くで見る客には、ちゃんと見えるのさ。……この国の綿も、そうやって見つかったんだ
# speaker: heroine
# reaction: heroine,surprised,question
綿が見つかった、って？
# speaker: eg_luxor_cloth_seller
二百年ほど前、カイロのある庭に、飾りとして植えてある綿の木があった
# speaker: eg_luxor_cloth_seller
誰もが、ただの庭木だと思っていた
# speaker: eg_luxor_cloth_seller
# term: eg_term_jumel
ジュメルというフランス人が、その木の綿を近くで見てみた。……綿の毛が、長かったんだ
# speaker: eg_luxor_cloth_seller
長い毛からは、細くて強い糸ができる
# speaker: eg_luxor_cloth_seller
それが、エジプトの綿の始まりだ
# speaker: eg_luxor_cloth_seller
庭の飾りだった木が、そのうち国じゅうの畑に植えられるようになった
# speaker: heroine
# emotion: smile
ただの飾りだと思われてたのに。……近くで見た人が、一人だけいたんだね
# speaker: eg_luxor_cloth_seller
話の続きは、値切りが済んでからだ。いい値切りには、いい話がおまけにつくものさ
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
九百ポンドだ。……さあ、どうぞ。次はそっちが値段を言う番だ
# speaker: heroine
# emotion: teasing
……すごく、うれしそうですね
# speaker: eg_luxor_cloth_seller
# term: eg_term_haggling
うれしいとも。値切りは、この店でいちばん楽しい時間だ
* [九百ポンド、そのまま払います。 # option: pay_asking]
    # outfit: eg_galabeya_white
    # money: -900
    # speaker: eg_luxor_cloth_seller
    ……え？
    # speaker: narrator
    主人は胸に手を当てて、天井を仰いだ。今度のため息は、さっきのどれよりも大きかった。
    # speaker: eg_luxor_cloth_seller
    値切らないのかい。……これじゃあ、わたしの楽しみのほうを、まるごと値切られたようなもんだ
    # speaker: heroine
    # reaction: heroine,teasing_big,sweat
    楽しみのほうを値切ったことになっちゃうんだ……
    # speaker: eg_luxor_cloth_seller
    まあいい、わたしの負けだ。負けた相手には、たたみ方を教えてやろう
    # speaker: narrator
    主人は袖を内側へ折り、すそを三つに折って、刺繍の首回りがいちばん上に来るようにたたんだ。
    # speaker: eg_luxor_cloth_seller
    刺繍を内側にしてしまうと、しわになる。見せるために縫ったものは、見えるようにしまっておくんだ
    # speaker: heroine
    # emotion: smile
    見せるために縫ったものは、見えるように。……覚えておきます
* [七百ポンドではどうですか？ # option: haggle]
    # outfit: eg_galabeya_white
    # money: -700
    # rel: spark +1
    # speaker: eg_luxor_cloth_seller
    七百！　……いい数字を出すね。腹が立つ。八百五十だ
    # speaker: narrator
    主人の目が、楽しそうに光った。
    # speaker: narrator
    {heroine_name}は白いガラベーヤを胸に当てたまま、横目で主人の肩をじっと見ている。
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
    # speaker: heroine
    # reaction: heroine,surprised,question
    わたし？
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
    # speaker: eg_luxor_cloth_seller
    値切りはなしか。……まあいい。客が自分で決めたときの顔は、値切りの次に好きなんだ
* [少し考えさせてください。 # option: think_later]
    # later
    # speaker: eg_luxor_cloth_seller
    白いのは逃げないよ。逃げるのは、値切りの機会だけだ。……また来な。綿の話の続きも、取っておくから
    # speaker: heroine
    # emotion: smile
    じゃあ、それまで売れ残っててくださいね。また来ます
    -> END
-
# speaker: eg_luxor_cloth_seller
さて、約束していた話の続きだ
# speaker: eg_luxor_cloth_seller
庭の木から始まった綿は、よく売れた。それから四十年ほどして、アメリカで大きな戦争が起きたんだ
# speaker: eg_luxor_cloth_seller
それで、アメリカの綿が海を渡ってこなくなった
# speaker: eg_luxor_cloth_seller
世界じゅうの布を織る工場が、エジプトの綿を欲しがった
# speaker: eg_luxor_cloth_seller
わたしのひいじいさんは、畑を全部、綿の畑にした
# speaker: eg_luxor_cloth_seller
ひいばあさんは、豆も植えろと怒った。……どっちが正しかったかは、うちでは今でも言い合いになる
# speaker: heroine
# reaction: heroine,teasing_big,music
ひいおじいさんの代から、ずっと言い合ってるんですか？
# speaker: eg_luxor_cloth_seller
値切りと同じさ。終わらないほうが楽しい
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
    {heroine_name}が目で合図した、すぐ後だった。主人が小さく息を吐いたところへ、すかさず「七百」と言った。
    # speaker: narrator
    値段は、八百、七百五十と、すんなり下がっていった。
    # speaker: eg_luxor_cloth_seller
    ……見抜かれたか。小さいほうのため息を
    # speaker: heroine
    # emotion: teasing
    ね。小さいため息の前には、肩が下がるの。……ずっと見てたら分かったんだ
* [値切り：何度かうまくいかなかったが、粘って七百まで下げた # option: ground_deal]
    # speaker: narrator
    何度か、うまくいかなかった。
    # speaker: narrator
    わざとついた大きなため息につられて値段を言いかけるたびに、主人はうれしそうに首を振る。
    # speaker: narrator
    それでも粘るうちに、値段は八百、七百五十と下がった。
    # speaker: eg_luxor_cloth_seller
    大きいほうのため息に三回も釣られる客は、久しぶりだよ。……楽しかった
    # speaker: heroine
    # emotion: smile
    わたしたち、楽しまれてたんだ……
* [値切り：主人が聞こえないふりをしたので、彼女が代わりに値切った # option: she_closed]
    # speaker: narrator
    こちらが「七百」と言うと、主人はわざと耳をふさいでみせた。
    # speaker: narrator
    # local_word: eg_cairo_word_galabeya
    {heroine_name}は白いガラベーヤを抱えたまま一歩前へ出て、にこっと笑った。
    # speaker: heroine
    # emotion: smile
    七百で、お願いします。……このガラベーヤ、大事に着ますから
    # speaker: eg_luxor_cloth_seller
    # term: eg_term_haggling
    ……そんな顔で言われたら、値切り合いにならん。ずるい客だ
    # speaker: narrator
    主人は笑いながら紙を取って、書いてあった値段を七百に書き直した。
-
->->
