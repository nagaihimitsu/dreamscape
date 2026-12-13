INCLUDE modules.ink
-> DONE

// ルクソールの市場の布屋（話して買う店。2026-11-29、単位7b が書き、ルクソールの編集の担当が本番へ置いた）。
// 下書き：journeys/egypt/authoring/drafts/writers/unit7b-eg_luxor_cloth_shop.ink。
// 衣装は仮：白いガラベーヤの衣装の絵がまだないので、shop/catalog.json の eg_galabeya_white はインド編の衣装 salwar_kameez_01 を使う
// （カイロのお店と同じ扱い。絵が届いたら costume を替える）。背景 eg_bg_luxor_cloth_shop は写真なしの neutral。
//
// 布屋の主人（eg_luxor_cloth_seller、60代の男）は、値段より先に布の重さを言う。重さの数はこの店の主人の言うことで、事実の話ではない。
// 白は、女の人はふつう選ばない色（女性のガラベーヤは柄や明るい色が多い：文化 S51）。彼女はそれでも白を、自分で選ぶ。
// 値段 EGP 900 はゲーム用の仮（服の相場の資料は開いていない：文化 A6）。
// 交渉の分かれ方（どれにも得と損）：
//   pay_asking  900（主人がたたみ方を教える。布の話の続きが聞ける）
//   haggle      700・spark +1（安いが、主人は黙って包む）
//   ask_her     800・trust +1（彼女が自分で「白がいい」と言う）
//   think_later 「また今度」

::: shop eg_luxor_cloth_shop
name: 市場の布屋
description: ルクソールの市場の奥の、布の棚でできた細い店。主人は値段より先に、布の重さを言う。
heroine_line: わたしの背より高い棚に、布がぎっしり。……奥まで、ずっと布だね
outfits: eg_galabeya_white
:::

::: outfit eg_galabeya_white
costume: salwar_kameez_01
name: 白い綿のガラベーヤ
description: エジプトの国民服とされる、ゆったりした長い服。白い綿の一着で、首回りに同じ白い糸の細かな刺繍が入っている。
price: 900
bought_line: 白って、汚したらどうしようって思っちゃう。……でも、今日は汚してもいい日にする
:::

// 初めて店に入ったときだけ。この後に、交渉の場面（eg_luxor_cloth_shop_haggle）が続く。
=== eg_luxor_cloth_shop_intro ===
# scene
# at: shop eg_luxor_cloth_shop
# priority: -2
# person: eg_luxor_cloth_seller
# background: eg_bg_luxor_cloth_shop
# speaker: narrator
市場の奥へ入ると、布屋は店というより、布の棚でできた細い通路だった。
# speaker: narrator
# photo: eg_album_l130 # photo_caption: 六百グラム
天井まで積んだ反物のあいだで、白いひげの主人が、一枚の布を両手にのせていた。重さを確かめるように、少し上げ下げする。
# speaker: eg_luxor_cloth_seller
六百グラム
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_luxor_cloth_shop_intro_001
……重さ？　値段じゃなくて？
# speaker: eg_luxor_cloth_seller
布は、持てば分かる。軽すぎる綿は、すぐ破れる。重すぎる綿は、昼に暑い
# speaker: eg_luxor_cloth_seller
六百グラムの綿は、ちょうどいい。……値段は、その後だ
# speaker: narrator
棚には、色のついたガラベーヤが並んでいた。エジプトの、ゆったりした長い服だ。
# speaker: narrator
刺繍の赤、深い青、黒。その端に、一着だけ白がある。
# speaker: heroine
# voice: eg_luxor_cloth_shop_intro_002
あの白いの、見てもいいですか
# speaker: eg_luxor_cloth_seller
いいよ。ただ、女の人は、たいてい色のを選ぶ
# speaker: narrator
# photo: eg_album_l131 # photo_caption: 白の上に、白の刺繍
主人が広げた白い綿の首回りに、同じ白い糸で、細かな刺繍が入っていた。光に向けたときだけ、模様が浮かぶ。
# speaker: heroine
# emotion: happy
# voice: eg_luxor_cloth_shop_intro_003
白の上に、白で刺繍してある。……近くで見ないと、分からないね
# speaker: eg_luxor_cloth_seller
分からなくていい。着る人が知っていれば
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
# sources: none
# background: eg_bg_luxor_cloth_shop
{ cond("seen eg_luxor_cloth_shop_haggle"):
    # speaker: eg_luxor_cloth_seller
    また来たね。白いのは、まだここにある。白は、売れ残る色だ
- else:
    # speaker: narrator
    主人は白いガラベーヤを、台の上に静かに置いた。
}
# speaker: eg_luxor_cloth_seller
六百グラム。……九百
# speaker: heroine
# emotion: worried
# voice: eg_luxor_cloth_shop_haggle_001
九百……。きれいだけど、白は汚しそうで、ちょっとこわい
# speaker: eg_luxor_cloth_seller
値切るなら、そっちの番だ
* [それだけの値打ちがあります。九百払います。 # option: pay_asking]
    # outfit: eg_galabeya_white
    # money: -900
    # speaker: eg_luxor_cloth_seller
    値切らないのか。……なら、たたみ方を教えよう
    # speaker: narrator
    # photo: eg_album_l132 # photo_caption: 見えるように、たたむ
    主人は袖を内側へ折り、すそを三つに折って、刺繍の首回りがいちばん上に来るようにたたんだ。
    # speaker: eg_luxor_cloth_seller
    刺繍を内側にしまうと、しわになる。見せるために縫ったものは、見えるようにしまう
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_cloth_shop_haggle_002
    見せるために縫ったものは、見えるように。……覚えておきます
* [七百では？ # option: haggle]
    # outfit: eg_galabeya_white
    # money: -700
    # rel: spark +1
    # speaker: eg_luxor_cloth_seller
    七百？　……八百五十
    # speaker: narrator
    # photo: eg_album_l133 # photo_caption: 横目で、じっと
    彼女は白いのを胸に当てたまま、主人の顔を、横目でじっと見ている。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_cloth_shop_haggle_008
    ……カイロの露店で舟を値切ったときより、こっちのおじさんのほうが、手ごわそう
    -> eg_luxor_cloth_shop_haggle_play ->
    # speaker: eg_luxor_cloth_seller
    七百。白は売れ残る色だからな
    # speaker: narrator
    # photo: eg_album_l135 # photo_caption: 黙って、紙に包む
    主人は黙って、白いガラベーヤを紙に包んだ。布の重さの話は、もう出てこなかった。
    # speaker: heroine
    # emotion: worried
    # voice: eg_luxor_cloth_shop_haggle_003
    安くなって、うれしい。……でも、布の話、もう少し聞きたかったかも
* [君が決めて。白いのがいい？ # option: ask_her]
    # outfit: eg_galabeya_white
    # money: -800
    # rel: trust +1
    # speaker: heroine
    # reaction: heroine,surprised,question
    # voice: eg_luxor_cloth_shop_haggle_004
    わたし？
    # speaker: narrator
    # photo: eg_album_l136 # photo_caption: 白がいいです
    彼女は色のついた棚を一度見て、それから白い一着に目を戻した。
    # speaker: heroine
    # emotion: serious
    # voice: eg_luxor_cloth_shop_haggle_005
    白がいいです。色のじゃなくて、これが
    # speaker: eg_luxor_cloth_seller
    たいていの人は、迷ってから色にする。……迷って白にした人は、八百でいい
    # speaker: heroine
    # emotion: happy
    # voice: eg_luxor_cloth_shop_haggle_006
    迷ったの、ばれてた
* [少し考えさせてください。 # option: think_later]
    # later
    # speaker: eg_luxor_cloth_seller
    白は逃げない。売れ残る色だからね
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_cloth_shop_haggle_007
    ふふ。じゃあ、売れ残っててください。また来ます
    -> END
-
# speaker: narrator
白いガラベーヤを受け取ると、主人の言ったとおりの重さが、手のひらに残った。
-> END

// ───── 白いガラベーヤの値切り（2026-11-30）。ミニゲーム「白いガラベーヤの値段」（# minigame: galabeya_haggle）。
// 上の knot の haggle（Seven hundred?）の選択肢の中から呼ぶ手伝いの knot。払う金額（七百）と品物・関係値は選択肢の札のままで、
// ゲームの結果では変えない。結果で変わるのは、値切りの運びと主人・彼女の態度の数行だけ。この後は、上の knot の「七百。白は売れ残る色だからな」へ戻る。
// 彼女が主人の顔を横から見て、主人のため息の前に目配せをする（結果の選択肢に関係値は付けない：docs/13 4.4）。おまかせは clean_deal。
=== eg_luxor_cloth_shop_haggle_play ===
# speaker: narrator
# minigame: galabeya_haggle auto clean_deal
主人は布の端をつまんだまま、天井の反物を見上げた。数字は、まだ下がらない。
* [値切り：目配せの後のため息に合わせて、七百まで下がった # option: clean_deal]
    # speaker: narrator
    彼女の目配せの、すぐ後だった。主人が小さく息を吐いたところへ「七百」を重ねる。
    # speaker: narrator
    数字は音もなく、八百、七百五十と下がっていった。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_cloth_shop_haggle_play_001
    ね。息を吐く前に、肩が下がるの。……見てて分かった
* [値切り：何度か空振りして、粘って七百まで下げた # option: ground_deal]
    # speaker: narrator
    何度か、空振りした。たたむ手の動きにつられ、大げさなため息に乗りかけては、主人に首を振られる。
    # speaker: narrator
    それでも粘るうちに、数字は八百、七百五十と下がった。
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_cloth_shop_haggle_play_002
    粘ったね。……主人、最初より、ちょっと顔が硬い
* [値切り：主人が話を聞かなくなり、彼女が代わった # option: she_closed]
    # speaker: narrator
    主人の眉が寄って、布をたたむ手が止まった。こちらの声は、もう聞いてもらえない。
    # speaker: narrator
    彼女は白いのを抱えたまま、一歩前へ出て、にこっと笑った。
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_cloth_shop_haggle_play_003
    七百で、お願いします。……白、大事に着ますから
    # speaker: narrator
    主人は肩をすくめて、紙を取った。数字を、七百まで下げながら。
-
->->
