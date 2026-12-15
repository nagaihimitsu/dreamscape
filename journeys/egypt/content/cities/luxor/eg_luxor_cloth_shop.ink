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
description: ルクソールの市場の奥の、布の棚でできた細い店。主人は、値切られるのが何より好き。
heroine_line: わたしの背より高い棚に、布がぎっしり。……奥から、誰かの大きなため息が聞こえる
outfits: eg_galabeya_white
:::

::: outfit eg_galabeya_white
costume: salwar_kameez_01
name: 白い綿のガラベーヤ
description: エジプトの国民服とされる、ゆったりした長い服。白い綿の一着で、首回りに同じ白い糸の細かな刺繍が入っている。
price: 900
bought_line: 白は、汚したら目立つ。……だから、ちゃんと前を見て歩く。たぶん
:::

// 初めて店に入ったときだけ。この後に、交渉の場面（eg_luxor_cloth_shop_haggle）が続く。
=== eg_luxor_cloth_shop_intro ===
# scene
# at: shop eg_luxor_cloth_shop
# priority: -2
# person: eg_luxor_cloth_seller
# background: eg_bg_luxor_cloth_shop
# speaker: narrator
市場の奥へ入ると、布屋は店というより、布の棚でできた細い通路だった。その奥から、深いため息が聞こえた。
# speaker: eg_luxor_cloth_seller
……三百？　三百だって？　それじゃ、うちの孫が、明日から裸で歩く
# speaker: narrator
白いひげの主人が、胸に手を当てて天井を仰いでいた。向かいでは、黒い服の女の人が、腕を組んで動かない。
# speaker: narrator
主人が、もう一度ため息をついた。今度は、さっきよりずっと小さい。女の人の口の端が、少し上がった。
# speaker: eg_luxor_cloth_seller
……三百五十。孫には、わたしから謝っておく
# speaker: narrator
女の人は布を受け取ると、主人の肩をぽんとたたいて帰っていった。主人は、うれしそうに手をもんでいる。
# speaker: heroine
# reaction: heroine,surprised,question
……けんか、してたんじゃないんですか？
# speaker: eg_luxor_cloth_seller
けんか？　あれは隣の通りのウンム・アフマドだ。三十年、毎週ああやって、わたしから五十ポンドずつ取っていく
# speaker: eg_luxor_cloth_seller
いい客だよ。値切りのうまい客は、布をちゃんと見てる
# speaker: heroine
# emotion: teasing
今の大きなため息、わざとですか
# speaker: eg_luxor_cloth_seller
大きいのは、わざとだ。小さいのが、本物だ。……覚えておくといい。この店では役に立つ
# speaker: narrator
棚には、色のついたガラベーヤが並んでいた。エジプトの、ゆったりした長い服だ。
# speaker: narrator
刺繍の赤、深い青、黒。その端に、一着だけ白がある。
# speaker: heroine
あの白いの、見てもいいですか
# speaker: eg_luxor_cloth_seller
いいよ。ただ、女の人は、たいてい色のを選ぶ
# speaker: narrator
主人が広げた白い綿の首回りに、同じ白い糸で、細かな刺繍が入っていた。光に向けたときだけ、模様が浮かぶ。
# speaker: heroine
# emotion: happy
白の上に、白で刺繍してある。……近くで見ないと、分からないね
# speaker: eg_luxor_cloth_seller
近くで見る客には、見える。……この国の綿も、そうやって見つかった
# speaker: heroine
# reaction: heroine,surprised,question
綿が、見つかった？
# speaker: eg_luxor_cloth_seller
二百年ほど前、カイロの庭に、飾りとして植えてある木があった。誰も、ただの庭木だと思っていた
# speaker: eg_luxor_cloth_seller
ジュメルというフランス人が、その木の綿を、近くで見た。……毛が、長かった。長い毛は、細くて強い糸になる
# speaker: eg_luxor_cloth_seller
それが、エジプトの綿の始まりだ。庭の飾りが、そのうち、国じゅうの畑になった
# speaker: heroine
# emotion: smile
飾りだと思われてたのに。……近くで見た人が、一人いたんだ
# speaker: eg_luxor_cloth_seller
続きは、値切りが済んでからだ。いい値切りには、いい話がつく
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
    戻ってきたね。白いのは、まだここだ。……さあ、続きをやろう
- else:
    # speaker: narrator
    主人は白いガラベーヤを台の上に置いて、両手をもみ合わせた。
}
# speaker: eg_luxor_cloth_seller
九百。……さあ、どうぞ。そっちの番だ
# speaker: heroine
# emotion: teasing
……すごく、うれしそう
# speaker: eg_luxor_cloth_seller
うれしいとも。値切りは、この店でいちばん楽しい時間だ
* [九百、払います。 # option: pay_asking]
    # outfit: eg_galabeya_white
    # money: -900
    # speaker: eg_luxor_cloth_seller
    ……え？
    # speaker: narrator
    主人は胸に手を当てて、天井を仰いだ。今度のため息は、さっきのどれよりも大きかった。
    # speaker: eg_luxor_cloth_seller
    値切らないのか。……わたしの楽しみを、まるごと値切られた
    # speaker: heroine
    # reaction: heroine,teasing_big,sweat
    そっちを値切ったことになるんだ……
    # speaker: eg_luxor_cloth_seller
    いい。負けた。負けた客には、たたみ方を教える
    # speaker: narrator
    主人は袖を内側へ折り、すそを三つに折って、刺繍の首回りがいちばん上に来るようにたたんだ。
    # speaker: eg_luxor_cloth_seller
    刺繍を内側にしまうと、しわになる。見せるために縫ったものは、見えるようにしまう
    # speaker: heroine
    # emotion: smile
    見せるために縫ったものは、見えるように。……覚えておきます
* [七百では？ # option: haggle]
    # outfit: eg_galabeya_white
    # money: -700
    # rel: spark +1
    # speaker: eg_luxor_cloth_seller
    七百！　……いい数字だ。腹が立つ。八百五十
    # speaker: narrator
    主人の目が、楽しそうに光った。{heroine_name}は白いのを胸に当てたまま、主人の肩を、横目でじっと見ている。
    # speaker: heroine
    # emotion: teasing
    小さいため息、だよね。……わたしが目で合図するから、そこで言って
    -> eg_luxor_cloth_shop_haggle_play ->
    # speaker: eg_luxor_cloth_seller
    七百。……いい値切りだった！　今日は、ウンム・アフマドの次にうまい
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    二番！　……一番になるには、三十年かかりそう
* [君が決めて。白いのがいい？ # option: ask_her]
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
    白がいいです。色のじゃなくて、これが。……汚すのは、ちょっとこわいけど
    # speaker: eg_luxor_cloth_seller
    たいていの人は、迷ってから色にする。迷って白にした人は、八百でいい
    # speaker: heroine
    # emotion: happy
    迷ったの、ばれてた
    # speaker: eg_luxor_cloth_seller
    値切りは、なしか。……まあいい。客が自分で決めた顔は、値切りの次に好きだ
* [少し考えさせてください。 # option: think_later]
    # later
    # speaker: eg_luxor_cloth_seller
    白は逃げない。逃げるのは、値切りの機会だけだ。……また来な。話の続きも、取っておく
    # speaker: heroine
    # emotion: smile
    じゃあ、売れ残っててください。また来ます
    -> END
-
# speaker: eg_luxor_cloth_seller
さて、約束の続きだ
# speaker: eg_luxor_cloth_seller
庭の木の綿は、よく売れた。それから四十年ほどして、アメリカで大きな戦争が起きた。アメリカの綿が、海を渡ってこなくなった
# speaker: eg_luxor_cloth_seller
世界じゅうの機屋が、エジプトの綿を欲しがった。わたしのひいじいさんは、畑を全部、綿にした
# speaker: eg_luxor_cloth_seller
ひいばあさんは、豆も植えろ、と怒った。……どっちが正しかったかは、うちでは今も言い合いだ
# speaker: heroine
# reaction: heroine,teasing_big,music
ひいおじいさんの代から、ずっとですか
# speaker: eg_luxor_cloth_seller
値切りと同じだ。終わらないほうが、楽しい
# speaker: narrator
白いガラベーヤを受け取ると、思っていたより、少しだけ重かった。
-> END

// ───── 白いガラベーヤの値切り（ミニゲーム「白いガラベーヤの値段」。# minigame: galabeya_haggle）。
// 上の knot の haggle（七百では？）の選択肢の中から呼ぶ手伝いの knot。払う金額（七百）と品物・関係値は選択肢の札のままで、
// ゲームの結果では変えない。結果で変わるのは、値切りの運びと主人・彼女の数行だけ。どの結果でも、主人は値切りを楽しむ。
// この後は、上の knot の「七百。……いい値切りだった！」へ戻る。結果の選択肢に関係値は付けない（docs/13 4.4）。おまかせは clean_deal。
=== eg_luxor_cloth_shop_haggle_play ===
# speaker: narrator
# minigame: galabeya_haggle auto clean_deal
主人は布の端をつまんだまま、天井の反物を見上げた。数字は、まだ下がらない。
* [値切り：目配せの後のため息に合わせて、七百まで下がった # option: clean_deal]
    # speaker: narrator
    彼女の目配せの、すぐ後だった。主人が小さく息を吐いたところへ「七百」を重ねる。
    # speaker: narrator
    数字は音もなく、八百、七百五十と下がっていった。
    # speaker: eg_luxor_cloth_seller
    ……見抜かれた。小さいほうを
    # speaker: heroine
    # emotion: teasing
    ね。小さいため息の前に、肩が下がるの。……見てて分かった
* [値切り：何度か空振りして、粘って七百まで下げた # option: ground_deal]
    # speaker: narrator
    何度か、空振りした。大きなため息に乗りかけるたびに、主人が、うれしそうに首を振る。
    # speaker: narrator
    それでも粘るうちに、数字は八百、七百五十と下がった。
    # speaker: eg_luxor_cloth_seller
    大きいほうに、三回も釣られる客は久しぶりだ。……楽しかった
    # speaker: heroine
    # emotion: smile
    楽しまれてた……
* [値切り：主人が話を聞かなくなり、彼女が代わった # option: she_closed]
    # speaker: narrator
    主人は、こちらの「七百」に、わざと耳をふさいでみせた。
    # speaker: narrator
    彼女は白いのを抱えたまま、一歩前へ出て、にこっと笑った。
    # speaker: heroine
    # emotion: smile
    七百で、お願いします。……白、大事に着ますから
    # speaker: eg_luxor_cloth_seller
    ……その顔で言われると、値切りにならん。ずるい客だ
    # speaker: narrator
    主人は笑いながら、紙を取った。数字を、七百まで下げながら。
-
->->
