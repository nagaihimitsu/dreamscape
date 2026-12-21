INCLUDE modules.ink
-> DONE

// ナイルのファルーカのデート（eg_cairo_date_nile_felucca）と、告白の場面（eg_cairo_date_confession）。2026-12-21 にデートを書き直した（告白の場面は変えていない）。
// ここが何か：帆だけで走る、昔からの木の舟。風は北から吹き、川は南から流れるので、行きは帆で上り、帰りは帆を下ろして流れで下る。
// 見どころ：川の真ん中から見る、中州の細い塔（カイロタワー）と岸の灯り。船頭が話す、いちばん古い船頭の神さまネムティの話（金の指輪で女神を渡し、罰に足の指を失った）。
// コツ：決まった値段はないので、乗る前に船頭と値段を決め、払うのは降りてから。
// 噛み合いは2回、間に風のミニゲーム。降りるとき、足りない分は「南の風の話」で払え、と言われる（告白の場面で回収する）。

::: memory eg_cairo_date_nile_felucca_memory
title: 渡し賃は、南の風
description: ナイルのファルーカで、船頭アッバースから、金の指輪をもらって女神を渡し、罰に足の指を失った渡し守の神さまの話を聞いた。降りるとき、足りない渡し賃は、ルクソールの風の話で払うことになった。
:::

=== eg_cairo_date_nile_felucca ===
# scene
# title: 渡し賃は、南の風
# when: count cairo_stories >= 1
# when: not done eg_cairo_date_confession
# hint: カイロの観光を一つ終えてから
# person: eg_abbas
# person: eg_cairo_felucca_boy
# on_done: count dates
# background: eg_bg_cairo_nile_felucca
# speaker: narrator
# term: eg_term_felucca
川岸の石段の下で、木の帆船が一艘、波に揺れていた。大きな三角の帆は、まだ畳んである。
# speaker: heroine
# emotion: happy
ファルーカだ。エンジンのない、帆だけで走る舟。ずっと昔から、ナイルを行き来してるんだって
# speaker: narrator
舳先に座っていた年配の船頭に、{heroine_name}が値段を聞いた。船頭は指を何本か立て、それから二人の足もとを指さした。
# speaker: heroine
# emotion: smile
一時間で、この値段。払うのは、降りてからでいいって
# speaker: heroine
# emotion: teasing
ファルーカは、決まった値段がないの。乗る前に船頭さんと値段を決めて、払うのは降りてから。ガイドブックに書いてあったとおり
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    乗っていいんですよね。……お邪魔します
- else:
    # speaker: heroine
    # emotion: teasing
    先に乗って。落ちたら、ちゃんと引き上げてあげるから。……ちょっと笑ってからね
}
# speaker: narrator
竿で岸をひと突きして船が川へ出ると、船頭はようやく口を開いた。
# speaker: eg_abbas
# cutin: name
アッバースだ。陸の上ではしゃべらない。川の上ではしゃべる。……女房は、逆ならいいのにと言う
# speaker: narrator
船の後ろで、十歳くらいの男の子が、紐の先に小さな木の舟をつないで、川に浮かべていた。その舟は、帆をたたんでいる。
# speaker: eg_abbas
見習いのヤーシーンだ。泳ぐのは、わたしより速い。口は、もっと速い
# speaker: narrator
{heroine_name}が、露店で買った模型の舟をバッグから出して見せた。彼女の舟は、白い帆を上げている。
# speaker: eg_cairo_felucca_boy
# cutin: name
そっちは帆を上げてるから、川を上る舟。おれのは川を下る舟だから、帆はたたむんだ
# speaker: heroine
# emotion: smile
くわしいね
# speaker: eg_cairo_felucca_boy
見習いだから
# speaker: narrator
# se: cloth_flap
帆が上がった。風を受けた布が、ばんと鳴る。
# speaker: eg_abbas
# local_word: eg_cairo_word_yalla
ヤッラ。……さあ、行くぞ
# speaker: eg_abbas
風は北から吹く。川は南から流れてくる。帆を張れば南へ上れて、帆を畳めば、流れに乗って北へ下れる
# speaker: eg_abbas
ナイルは、行きの力も帰りの力も、両方くれる。だから、この舟には帆しかいらない
# speaker: narrator
川の真ん中に出ると、町の音が遠くなった。中州の上に、細い塔が一本、空へ伸びている。両岸には、高い建物がずらりと並んでいた。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
あの塔、カイロタワーだ。……川の上から見ると、町が全部、岸に並んで見えるね
# speaker: heroine
アッバースさんは、いつから船頭なんですか？
# speaker: eg_abbas
父の代からだ。父は、祖父から継いだ。……いちばん古い船頭は、神さまだった
# speaker: eg_abbas
# term: eg_term_nemty
# term: eg_term_falcon
ネムティという、ハヤブサの神さまだ。舟の上に止まって、人を向こう岸へ渡した
# speaker: eg_abbas
# term: eg_term_osiris
昔、神さまたちが裁判をした。死んだ王さまオシリスの跡を、だれが継ぐかの裁判だ
# speaker: eg_abbas
# term: eg_term_horus
息子のホルスか、王さまの弟のセトか。八十年たっても決まらなかった
# speaker: eg_abbas
# term: eg_term_set
# term: eg_term_isis
セトは、魔法を使うホルスの母イシスがこわかった。それで裁判を川の中の島で開いて、ネムティに言いつけた。「イシスに似た女は、一人も渡すな」
# speaker: eg_abbas
イシスは、おばあさんに化けて岸に来た。渡し賃に、まずおかゆを一杯出した。ネムティは断った。……次に、金の指輪を出した
# speaker: heroine
# emotion: teasing
……それは、受け取ったんでしょう
# speaker: eg_abbas
受け取って、渡した。島に着いたイシスは、魔法で裁判をひっかき回した。その罰に、ネムティは足の指を切られた
# speaker: heroine
# emotion: surprised
足の指を！？
# speaker: eg_abbas
ハヤブサは、足の指でつかんで舟に止まる。指がなければ、もう舟に止まれない
# speaker: eg_abbas
それでネムティは金を呪った。だから、船頭は、金を見たら、自分の足を見る
# speaker: narrator
アッバースは、サンダルの足の指を一本ずつ動かしてみせた。{heroine_name}が吹き出した。
# speaker: narrator
川の真ん中あたりで、風が止んだ。帆がしぼんで、船がその場でゆっくり回りだす。アッバースは舵の柄から手を放して、帆の綱をたぐりはじめた。
# speaker: heroine
……あの。わたし、舵を持ってみてもいいですか
# speaker: eg_abbas
いいよ。まっすぐ持っているだけでいい
* [「やってみて。ここで見てる」 # option: first_watch]
    # profile: attentive
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        わっ、重い……！　見てないで、なんか言って。応援とか
        # speaker: narrator
        横を向いた船首は、アッバースが後ろから柄に指を一本添えただけで、すっと元に戻った。
    - else:
        # speaker: narrator
        彼女は両手で柄を握り、川上をにらんだ。船首が少しずつ、川上へまっすぐ向いていく。
        # speaker: heroine
        # emotion: happy
        見てて。……ほら、まっすぐになった。わたし、今、船を動かしてるよ
    }
* [「一緒に持とう」と手を添える # option: first_together]
    # profile: bold
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        ……あ、待って。最初の一回は、ひとりでやらせて
        # speaker: heroine
        # emotion: teasing
        ……ほら、できた。二回目からなら、手伝わせてあげる
    - else:
        # speaker: narrator
        舵の柄の上で、手が重なった。彼女は一瞬だけこちらを見て、すぐ前を向いた。
        # speaker: heroine
        # emotion: shy
        ……二人で持つと、軽いね。軽すぎて、どっちが動かしてるのか分からない
    }
* [「アッバースさんに、持ち方を教わろう」 # option: first_learn]
    # profile: honest
    # memory: eg_cairo_date_nile_felucca_memory
    { romance_result == "negative":
        # speaker: narrator
        アッバースの説明は短かった。どこを握るか。どこで力を抜くか。彼女は聞きながら、ちらちらと柄のほうを見ていた。
        # speaker: heroine
        # emotion: exasperated
        分かった、分かったから。……説明が終わる前に、風が来ちゃう
    - else:
        # speaker: eg_abbas
        柄の端を握る。力は入れない。船は、柄を押したのと逆のほうへ向く
        # speaker: heroine
        # reaction: heroine,surprised_big,exclamation
        ほんとに逆に向いた……！　面白い。もう一回やらせて
    }
-
-> eg_cairo_nile_felucca_wind ->
# speaker: heroine
それで、裁判はどうなったんですか？
# speaker: eg_abbas
まだ続いた。セトが言いだした。「石の舟で競争しよう。勝ったほうが王だ」
# speaker: eg_abbas
セトは、本物の石で舟を作った。……沈んだ。ホルスは、木の舟に、石に見えるように色を塗った。……浮いた
# speaker: heroine
# emotion: surprised
ずるい！
# speaker: eg_abbas
ずるい。でも、浮いた
# speaker: eg_cairo_felucca_boy
おれの舟も、木だよ！
# speaker: narrator
しばらく川を上ったところで、アッバースは帆を下ろした。船は向きを変えて、流れに乗って北へ下りはじめた。水が船の腹をなでる音だけが残った。
# speaker: heroine
# emotion: smile
帆を下ろしたら、今度は川が運んでくれるんだ。……ナイルって、親切だね
# speaker: narrator
{heroine_name}は船べりにもたれて、少し考えてから、こちらを見た。
# speaker: heroine
# emotion: teasing
ねえ。わたしがイシスみたいに、おばあさんに化けて、渡してって頼んだら、渡してくれる？
* [「指輪がなくても、渡す」 # option: second_free]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        即答……。ネムティより、だまされやすいかも。気をつけてね
    - else:
        # speaker: heroine
        # emotion: shy
        ……じゃあ、指輪は取っておくね。別のことに使うから
    }
* [「化けても、すぐ分かる」 # option: second_know]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        えー。わたしの変装、そんなに下手？　……練習してくる
    - else:
        # speaker: heroine
        # emotion: shy
        ……分かっちゃうんだ。じゃあ、化けないで、このまま頼むね
    }
* [「足の指が惜しいから、断る」 # option: second_toes]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        ひどい。……じゃあ、泳いで渡る。ヤーシーンと一緒に、この船を追い越してやるんだから
    - else:
        # speaker: heroine
        # reaction: heroine,teasing,music
        正直！　……いいよ。断られたら、おかゆを出すね。ネムティだって、二回目は断れなかったでしょ
    }
-
# speaker: narrator
船が岸の石段に着いた。{heroine_name}が、乗る前に決めたとおりのお札を出すと、アッバースは受け取って、空にすかして見た。
# speaker: eg_abbas
紙のお札だ。金じゃない。足の指は、無事だ。……お金は、決めたとおりでいい。ただ、もう一つ払ってほしいものがある。話だ
# speaker: heroine
# reaction: heroine,surprised,question
話……？
# speaker: eg_cairo_felucca_boy
おれ、大きくなったら、帆だけでルクソールまで川を上るんだ
# speaker: eg_abbas
わたしの父も、祖父も、そう言った。言っただけで、誰も行かなかった
# speaker: eg_cairo_felucca_boy
おれは、行く
# speaker: eg_abbas
……だから、向こうの風の話が要るんだ。風は北から吹くのか。どれくらい強いのか。この子に、聞かせてやってくれ
{ cond("city luxor"):
    # speaker: heroine
    わたしたち、ルクソールから戻ってきたところなんです
    # speaker: eg_abbas
    そうか、もう行ってきたのか。……この子に聞かせるなら、ちゃんと時間がいる。今度もう一度乗りに来て、それで払ってくれ
- else:
    # speaker: eg_abbas
    ルクソールへ行くなら、向こうの風を見てきてくれ。……話の分は、それで払え
}
# speaker: heroine
# emotion: smile
# local_word: eg_cairo_word_shukran
じゃあ、渡し賃は、南の風の話ですね。シュクラン、アッバースさん
# speaker: narrator
石段を上がって振り返ると、ヤーシーンが小さな舟を高く上げて振っていた。アッバースは舳先に座って、また黙っている。陸の上では、話すことがないらしい。
-> END

// 風のミニゲーム（# minigame: felucca_wind）。水面を渡ってくる風が船に届いた瞬間に、主人公が帆の綱を引く。どの結果でも帆に風が入る。おまかせは caught。
=== eg_cairo_nile_felucca_wind ===
# speaker: eg_abbas
綱は、あんたが持ちな。舵はお嬢さんのままだ。……風は、先に水の上に来る。水が暗くなった所が、風だ
# speaker: narrator
# minigame: felucca_wind auto caught art.river eg_img_cairo_nile_felucca
川の北のほうで、水面がところどころ暗くなって、さざ波が立ちはじめた。
* [風：届いた瞬間に綱を引いて、帆が一度で風をつかんだ # option: caught]
    # speaker: narrator
    綱を引いた瞬間、帆が風をいっぱいに受けて、ばんと鳴った。
    # speaker: heroine
    # emotion: happy
    わたしも、舵で合わせたんだよ。……二人で風をつかまえたね
* [風：少し早く引いて、張りすぎた帆に船が傾いた # option: heeled]
    # speaker: narrator
    引くのが少し早かった。ぴんと張った帆に風がぶつかって、船がぐらりと傾き、アッバースが綱をゆるめてようやく戻った。
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    ……舵、離さなかったよ。えらいでしょ
* [風：引くのが遅れて、帆がばたついた # option: flapped]
    # speaker: narrator
    引くのが遅れた。ゆるんだ帆がばたばたと暴れて、両手で引き直すと、ようやく静かにふくらんだ。
    # speaker: heroine
    # emotion: teasing
    帆が、怒ってるみたいだった。……次は、わたしが「今」って言ってあげようか
* [風：アッバースが綱を取って引いた # option: abbas]
    # speaker: narrator
    アッバースの手が、横から綱をつかんだ。ひと引きで、帆がふくらんだ。
    # speaker: heroine
    # emotion: teasing
    取られちゃったね。……でも、わたしの舵は、ちゃんと合ってたでしょ？
-
# speaker: narrator
帆に風を受けて、船はまた南へ走りだした。
->->

// 告白の場面（彼女から。乱数なし。噛み合いとミニゲームは置かない）。ルクソールのクリアの後、カイロのファルーカで。
// 芯：彼女は舟のたとえ話で言いかけて、たとえ話をやめる。成立・保留・断りの3つの道。前のファルーカのデートを終えていれば、南の風の話を返す。
=== eg_cairo_date_confession ===
# scene
# title: 行きは風、帰りは
# confession
# when: city luxor
# when: seen eg_cairo_hazem_swap
# when: not couple
# person: eg_abbas
# sources: none
# background: eg_bg_cairo_nile_felucca
# bgm: immersed
{ cond("done eg_cairo_date_nile_felucca"):
    # speaker: narrator
    川岸の石段に、見覚えのある帆船がつながれていた。舳先に、アッバースが座っている。
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_date_confession_036
    今日は、わたしが誘ったんだからね。……あの船に、もう一回乗りたかったの
    # speaker: eg_abbas
    来たな。……南の風の話を、聞かせてくれ
    # speaker: heroine
    # emotion: smile
    見てきました。ルクソールでも、風は北から吹いてました。向こうの船長さんは、『行きは風に頼め、帰りは川に頼め』って
    # speaker: eg_abbas
    そうか。……川で働く者は、どこでも同じことを言うな
    # speaker: narrator
    # photo: eg_album_c422 # photo_caption: アッバースに、ルクソールの風の話を届けた
    アッバースは、それ以上は聞かなかった。ただ、帆の綱をほどく手が、いつもより少し丁寧だった。
- else:
    # speaker: narrator
    川岸の石段に、木の帆船が一艘つながれていた。舳先に、年配の船頭が座っている。
    # speaker: heroine
    # emotion: shy
    今日は、わたしが誘ったんだからね。……カイロに帰ってきたら、一度、川の上に出てみたかったの
    # speaker: eg_abbas
    # cutin: name
    アッバースだ。この船は、父の船だった。……乗りな
}
# speaker: narrator
# se: cloth_flap
帆が上がった。北から来た風が布をふくらませ、船は流れに逆らって、南へ走りだした。
# speaker: eg_abbas
# local_word: eg_cairo_word_yalla
ヤッラ。……行くぞ
# speaker: narrator
アッバースが、帆の綱をこちらへ差し出した。舵の柄のほうは、何も言わずに彼女に渡した。
* [帆の綱を、ゆるめずにしっかり持つ # option: hold_rope]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    あなたが綱で、わたしが舵。……ほら、ちゃんとまっすぐ走ってる
* [「舵、似合ってるね」と言う # option: tease_tiller]
    # rel: spark +1
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_cairo_date_confession_040
    でしょ。……でも、今日は、舵のことで褒められに来たんじゃないんだけどな
* [綱を持ったまま、彼女の隣に座る # option: sit_close]
    # rel: affection +1
    # speaker: narrator
    肩が触れそうで触れない所に、並んで座った。彼女は前を見たまま、舵の柄を握り直した。
-
# speaker: narrator
しばらく川を上ったところで、アッバースが帆を下ろした。船は向きを変えて、流れに乗って北へ戻りはじめた。水が船の腹をなでる音だけが残った。
# speaker: narrator
{heroine_name}が、胸のバッグから白い帆の舟を出して、膝の上にのせた。
{ cond("item eg_luxor_down_boat held"):
    # speaker: heroine
    # voice: eg_cairo_date_confession_041
    ねえ。あなたの舟も、出して
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    船べりの板の上に、二艘の舟を並べた。帆を上げた舟と、帆を下ろした舟だ。
    # speaker: heroine
    # emotion: serious
    わたしのは、南へ行く舟。あなたのは、北へ帰る舟。……二つそろうと、行って帰ってこられるんだって
- else:
    # speaker: heroine
    # emotion: serious
    わたしのは、南へ行く舟。帰りの舟は、持ってないの。……でも、帰り道に、誰かが一緒にいてくれたらいいなって
}
{
- confession_result == "accepted":
    -> said_it
- confession_result == "deferred":
    -> not_yet
- else:
    -> not_love
}

// 成立：たとえ話をやめて、彼女から言う。交際開始の画面はゲームが出す。
= said_it
# speaker: heroine
# quiet: line
# voice: eg_cairo_date_confession_044
……ううん。舟の話じゃなくて
# speaker: heroine
# pause: 600
# voice: eg_cairo_date_confession_045
あなたが好き。たとえ話でごまかさないで、ちゃんと、わたしから言いたかった
* [「僕も、好きだ」と言う # option: me_too]
    # speaker: heroine
    # emotion: shy_deep
    ……うん。『知ってた』って言いたいけど。ちゃんと聞けて、よかった。言うのが怖かったのは、本当だから
* [黙って、舵の柄の上の彼女の手に、手を重ねる # option: reach_hand]
    # speaker: narrator
    舵の柄の上で、手が重なった。彼女は手を引かずに、柄といっしょに、少しだけ握り返してきた。
    # speaker: heroine
    # emotion: shy
    ……今、どっちが舵を持ってるのか、分からないね。……分からなくても、いいか
* [「帰りの舟は、僕が持つ」と言う # option: carry_return]
    # speaker: heroine
    # emotion: teasing
    また舟の話。……ずるい。わたしは、たとえ話をやめたのに
    # speaker: heroine
    # emotion: shy_deep
    ……でも、うれしい。ちゃんと、わたしのところに帰ってきてね
-
# speaker: narrator
アッバースは、何も聞いていないという顔で、ずっと岸のほうを見ていた。
# speaker: eg_abbas
ヤッラ
# speaker: narrator
帆にでも風にでもなく、二人に向けたような、いちばんやわらかい言い方だった。
-> END

// 保留：言いかけて、まだ言葉にならない。逃げているのではなく、自分で決めてから言いたい。宿で一度眠った朝に書き置き、屋上で返事（eg_cairo_date_answer）。
= not_yet
# speaker: heroine
# quiet: line
# voice: eg_cairo_date_confession_049
……ううん。舟の話で、ごまかしたくない
# speaker: heroine
# emotion: serious
でも、まだ、ちゃんとした言葉にならないの。逃げてるんじゃないよ。決めたら、自分で言うから。……だから、少しだけ、待ってて
* [「待ってる」と言う # option: will_wait]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_026
    うん。……ありがとう。待たせるのに、ありがとうって、変だね
* [「舟の話でも、少し分かった気がする」と言う # option: kind_of_know]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_confession_027
    分かった気になってるでしょ。……当たってるかどうかは、教えない
* [「決めるのは、君だから」と言う # option: your_call]
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_date_confession_028
    うん。……そう言ってくれるから、ちゃんと決めたくなる
-
# speaker: narrator
# photo: eg_album_c431 # photo_caption: 降りる前に、一度だけ川上の南を見ていた
船が岸の石段に着いた。彼女は舟を胸のバッグにしまって、降りる前に一度だけ、川上の南のほうを見た。
-> END

// 断り：恋かどうか分からないまま、好きとは言わない。言葉の重さを大事にする彼女の答え（バイブル 03）。主人公の返しは、どれも受け止める言葉。
= not_love
# speaker: heroine
# quiet: line
# voice: eg_cairo_date_confession_052
……舟の話なら、いくらでもできるのにね
# speaker: heroine
# emotion: serious
あなたと旅をするのは好き。でも、恋人になりたいのかどうかは、今のわたしにはまだ分からない
# speaker: heroine
# voice: eg_cairo_date_confession_031
分からないまま、好きって言いたくないの。その言葉は、軽くしたくないから
* [「言ってくれて、うれしい」と言う # option: glad_you_said]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_053
    うん。言うの、ちょっと勇気がいった。聞いてくれて、ありがとう
* [「旅の続きも、一緒に行こう」と言う # option: keep_traveling]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_confession_033
    うん。それは、迷わないで言える。……行きたい所、もう一個あるんだ
* [「舟は、二艘じゃなくても浮く」と言う # option: one_boat]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_confession_054
    なにそれ。……でも、ちょっと元気出た。一艘でも、ちゃんと浮くもんね
-
# speaker: narrator
船が岸の石段に着いた。アッバースは綱を杭に掛けて、二人が降りるのを、手を差し出して待っていた。
-> END
