INCLUDE modules.ink
-> DONE

// 【下書き。まだ本番の場所に置いていない】ルクソールの市場の布屋（話して買う店。2026-11-29、単位7b）。
// 置き場所：content/journeys/egypt/stories/places/eg_luxor_cloth_shop.ink。
// 置けない理由：服 eg_galabeya_white の衣装の絵（characters.json のヒロインの衣装）がまだない。
// 衣装のない服は shop/catalog.json に書けず（content:build が止める）、店がないと # at: shop eg_luxor_cloth_shop も止まる。
// 衣装の絵が届いたら、このファイルを places/ へ移し、unit7b-shop-catalog.json の中身を shop/catalog.json と scenes/catalog.json に足す。
//
// 布屋の主人（eg_luxor_cloth_seller、60代の男）は、値段より先に布の重さを言う。重さの数はこの店の主人の言うことで、事実の話ではない。
// 白は、女の人はふつう選ばない色（女性のガラベーヤは柄や明るい色が多い：文化 S51）。彼女はそれでも白を、自分で選ぶ。
// 背景 eg_bg_luxor_cloth_shop はまだない（romance/presentation.json に、市場の写真か neutral で足す）。intro の出典は scenes/catalog.json（文化 S51）。
// 値段 EGP 900 はゲーム用の仮（服の相場の資料は開いていない：文化 A6）。
// 交渉の分かれ方（どれにも得と損）：
//   pay_asking  900（主人がたたみ方を教える。布の話の続きが聞ける）
//   haggle      700・spark +1（安いが、主人は黙って包む）
//   ask_her     800・trust +1（彼女が自分で「白がいい」と言う）
//   think_later 「また今度」

// 初めて店に入ったときだけ。この後に、交渉の場面（eg_luxor_cloth_shop_haggle）が続く。
=== eg_luxor_cloth_shop_intro ===
# scene: talk
# at: shop eg_luxor_cloth_shop
# priority: -2
# person: eg_luxor_cloth_seller
# background: eg_bg_luxor_cloth_shop
# speaker: narrator
市場の奥へ入ると、布屋は店というより、布の棚でできた細い通路だった。
# speaker: narrator
天井まで積んだ反物のあいだで、白いひげの主人が、一枚の布を両手にのせていた。重さを確かめるように、少し上げ下げする。
# speaker: eg_luxor_cloth_seller
六百グラム
# speaker: heroine
# reaction: heroine,surprised,question
……重さ？　値段じゃなくて？
# speaker: eg_luxor_cloth_seller
布は、持てば分かる。軽すぎる綿は、すぐ破れる。重すぎる綿は、昼に暑い
# speaker: eg_luxor_cloth_seller
六百グラムの綿は、ちょうどいい。……値段は、その後だ
# speaker: narrator
棚には、色のついたガラベーヤが並んでいた。刺繍の赤、深い青、黒。その端に、一着だけ白がある。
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
分からなくていい。着る人が知っていれば
-> END

// 交渉の場面。何度でも入れる（# repeat: always）。服を買うと、もう流れない（# when:）。
=== eg_luxor_cloth_shop_haggle ===
# scene: encounter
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
九百。白って、汚したらどうしようって、先に思っちゃう
# speaker: eg_luxor_cloth_seller
値切るなら、そっちの番だ
* [It's worth it. We'll pay nine hundred. # option: pay_asking # translation: それだけの値打ちがあります。九百払います。]
    # outfit: eg_galabeya_white
    # money: -900
    # speaker: eg_luxor_cloth_seller
    値切らないのか。……なら、たたみ方を教えよう
    # speaker: narrator
    主人は袖を内側へ折り、すそを三つに折って、刺繍の首回りがいちばん上に来るようにたたんだ。
    # speaker: eg_luxor_cloth_seller
    刺繍を内側にしまうと、しわになる。見せるために縫ったものは、見えるようにしまう
    # speaker: heroine
    # emotion: smile
    見せるために縫ったものは、見えるように。……覚えておきます
* [Seven hundred? # option: haggle # translation: 七百では？]
    # outfit: eg_galabeya_white
    # money: -700
    # rel: spark +1
    # speaker: eg_luxor_cloth_seller
    七百？　……八百五十
    # speaker: narrator
    こちらが首を振るたびに、数字が下がった。八百。七百五十。主人は天井の反物を見上げて、息を吐いた。
    # speaker: eg_luxor_cloth_seller
    七百。白は売れ残る色だからな
    # speaker: narrator
    主人は黙って、白いガラベーヤを紙に包んだ。布の重さの話は、もう出てこなかった。
    # speaker: heroine
    # emotion: worried
    安くなって、うれしい。……でも、たたみ方くらい、聞いておけばよかったかな
* [You decide. Do you want the white one? # option: ask_her # translation: 君が決めて。白いのがいい？]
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
    白がいいです。色のじゃなくて、これが
    # speaker: eg_luxor_cloth_seller
    たいていの人は、迷ってから色にする。……迷って白にした人は、八百でいい
    # speaker: heroine
    # emotion: happy
    迷ったの、ばれてた
* [Let us think about it. # option: think_later # translation: 少し考えさせてください。]
    # later
    # speaker: eg_luxor_cloth_seller
    白は逃げない。売れ残る色だからね
    # speaker: heroine
    # emotion: smile
    ふふ。じゃあ、売れ残っててください。また来ます
    -> END
-
# speaker: narrator
包みを受け取ると、主人の言ったとおりの重さが、手のひらに残った。
-> END
