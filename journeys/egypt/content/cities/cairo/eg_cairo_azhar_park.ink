INCLUDE modules.ink
-> DONE

// アズハル公園の場所のファイル（2026-11-29。2026-11-30 に3回作り直した：REWRITE_20261130.md 4章）。デート「がれきに一本」。
// 前の稿（案内の紙の読み上げ）も、その次の稿（婚約写真の代役）も使わない。代役の稿はインド編チーニー・カ・ラウザーの「代役の二人」と重なったため外した。
// インド編のデートと筋を照らした：写真・婚約・代役・恋人のふり・猿・子どもの遊び・食べ物・鳩・噂話は使わない。
// 第三者：公園の年配の庭師（架空）。欲しいもの：城塞の見えるベンチの真ん前に、今日じゅうに苗木を一本植えること。腰が痛くて、穴が手のひらの深さで止まっている。
//   彼女は「いちばんの景色がふさがる」と場所に反対し、反対しながら掘る（ぶつかり）。
//   反転（最後）：庭師は理由を言わない。ベンチで昼のパンを広げ、苗木の影の落ちる所に足を置き直す。日陰の無いベンチの、自分の昼の日陰だった（相手が勝つ）。
// 体験と彼女の体：彼女が自分から「掘ってもいいですか」と言い、シャベルを持つ。少し掘るとすぐ、がれき（割れた煉瓦・石）に当たる。
//   掘る穴が、そのまま丘の中身を見せる（何百年も町のがれきを捨てた丘：sub A1。説明は庭師のひと言だけ。城壁の話は入れない）。
// 1回目の選択で、出来事が変わる（インド編メヘターブの「振らなかった」の形を見本に、選んだやり方がそのまま木の植わり方になる）：
//   lift    大きな石を二人で持ち上げる → 石は抜けるが、彼女が尻もちをつく（謝らない失敗。笑い）。木はまっすぐ植わる
//   around  石をよけて掘る → 穴がいびつになり、木が少し傾いて植わる。庭師は「傾いた木は、風を覚える」と言い張る
//   her     掘る場所を彼女に決めてもらう → 彼女が地面を踏んで音を聞いて選ぶ。結果は噛み合いで変わる（柔らかい土か、もっと硬い所か）
//   どの道でも、穴の底から、模様の残った器のかけらが一つ出る。
// 2回目の選択：そのかけらをどうするか：〈持って帰ろう〉〈木の下に埋め戻そう〉〈庭師さんに渡そう〉。庭師は「丘の物は丘に」と言う人。
//   行き先が分かれる：彼女が断って埋める／庭師に頼んでもらう・埋めて木に名前を付ける／埋めて言いそびれる・庭師が孫に持ち帰る／がれきの山へ戻る。
// 小話：sub A2（公園のお金を出した人は、カイロを造ったファーティマ朝のカリフの子孫）は、苗木を植える庭師の小言から出す。
//   「カリフの骨を捨てた東のごみの丘が、この丘かもしれない」は、ハーン・ハリーリを終えたときだけの、彼女の「もしかして」（sub A2【仮定】。言い切らない）。
// 謝る拍は置かない（2026-11-30 の編全体の決まり）。人前の触れ合いは控えめ（設計 0章の5）：土の付いた手を見せ合うだけ。
// 昼だけのデート（cairo.data.json の出来事の endWindows で18:00までに終わる。種明かしが日の向き・苗木の影・昼のパンなので。2026-12-07 の点検 G3-07）。

::: memory eg_cairo_date_azhar_park_memory
title: がれきに一本
description: 何百年分のがれきの丘を、庭師の代わりに掘った。穴の底から器のかけらが一つ出て、その穴に苗木を一本植えた。
:::

=== eg_cairo_date_azhar_park ===
# scene
# title: がれきに一本
# when: count cairo_stories >= 1
# hint: 昼、カイロの観光を一つ終えてから
# person: eg_cairo_azhar_gardener
# on_done: count dates
# background: eg_bg_cairo_azhar_park
# speaker: narrator
# term: eg_term_minaret
丘の上の公園は、町の音が一段遠かった。芝生の向こうに、城塞の丸屋根と、ミナレットがいくつも並んで見える。
# speaker: narrator
ミナレットの先が、日を受けて白く光っている。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_date_azhar_park_030
きれい……。いつも、あの下を歩いてるんだね
# speaker: narrator
城塞のほうを向いたベンチのすぐ前で、年配の庭師が、地面に座りこんでいた。横に、鉢に入った細い苗木が一本。足もとの穴は、手のひらほどの深さしかない。
# speaker: narrator
# photo: eg_album_c435 # photo_caption: シャベルを杖に
庭師はシャベルを杖にして立ち上がろうとして、腰を押さえて、また座った。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_date_azhar_park_031
……あの。それ、何を植えるんですか
# speaker: eg_cairo_azhar_gardener
木だ。ここに、今日じゅうに、一本。……腰が、言うことを聞かない
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_date_azhar_park_032
ここに？　……このベンチの、真ん前に？
# speaker: narrator
彼女はベンチと、穴と、その向こうの城塞の丸屋根を順に見た。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_azhar_park_033
大きくなったら、ここから城塞が見えなくなりませんか。いちばんの景色なのに
# speaker: eg_cairo_azhar_gardener
なる。それでいい
# speaker: heroine
# voice: eg_cairo_date_azhar_park_034
え、よくないです。……せめて、もう少し横とか
# speaker: eg_cairo_azhar_gardener
景色は、丘のどこからでも見える。木は、ここだ
# speaker: narrator
庭師は一歩も譲らない顔で、浅い穴を指さした。彼女は少しむっとして、それから、苗木と庭師の腰を見比べた。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_azhar_park_035
……掘るのは、手伝います。でも、場所には反対ですからね
# speaker: eg_cairo_azhar_gardener
反対しながら掘れ。この丘は、すぐ固くなるぞ
# speaker: narrator
# photo: eg_album_c436 # photo_caption: 場所には反対ですからね
彼女はシャベルを受け取って、両手で握り直した。最初のひと掘りは、土に軽く入った。
# speaker: narrator
# se: impact_thud
二回目で、がつん、と手に響いた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_cairo_date_azhar_park_036
いった……。今の、石？
# speaker: narrator
# photo: eg_album_c437 # photo_caption: がつん、と煉瓦
土の中から、割れた煉瓦の角がのぞいていた。その横に、白っぽい石のかけら。その下にも、また何か。
# speaker: eg_cairo_azhar_gardener
すぐこれだ。町が何百年も、壊した物を捨ててきた丘だからな
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_date_azhar_park_037
じゃあ、わたしが今、掘ってるのも……
# speaker: eg_cairo_azhar_gardener
町が捨てた物だ。好きなだけ掘れ
# speaker: narrator
彼女は交代でこちらにシャベルを渡し、また受け取り、二人で穴を広げた。手のひらが、すぐに土で白くなる。
# speaker: narrator
膝の深さまで来たところで、シャベルの先が、びくともしない物に当たった。土を払うと、大人の頭ほどの石だった。
# speaker: eg_cairo_azhar_gardener
……そいつは手ごわい。どうする
* [「二人で、持ち上げよう」 # option: first_lift]
    # profile: bold
    # memory: eg_cairo_date_azhar_park_memory
    -> lift
* [石をよけて、横を掘る # option: first_around]
    # profile: honest
    # memory: eg_cairo_date_azhar_park_memory
    -> around
* [「どこを掘るか、決めて」と彼女に言う # option: first_her]
    # profile: attentive
    # memory: eg_cairo_date_azhar_park_memory
    -> her_spot

// 1回目の選択で、木の植わり方が変わる。どの道でも、穴の底から模様の残ったかけらが出て、2回目の選択（find）へ。
= lift
# speaker: narrator
穴のふちに並んでしゃがみ、石の下に指をかけた。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_azhar_park_038
いち、にの……さん！
# speaker: narrator
石は、思ったより素直に抜けた。抜けた勢いで、彼女は石を抱えたまま、後ろの芝生に尻もちをついた。
{ romance_result == "negative":
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_date_azhar_park_039
    ……今、手、先に離したでしょ。わたしだけ持ってたもん
    # speaker: narrator
    石を膝にのせたまま、彼女は少しむくれていた。庭師が、腰を押さえながら笑った。
- else:
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    # voice: eg_cairo_date_azhar_park_040
    抜けた！　……抜けたけど、わたしも抜けた。お尻から
    # speaker: narrator
    彼女は石を抱えたまま、芝生の上で笑い転げた。庭師まで、腰を押さえながら笑っていた。
}
# speaker: eg_cairo_azhar_gardener
その石は、昔、どこかの家の壁だったかもしれんな。……ほら、穴がきれいになった。木は、まっすぐ立つ
-> find

= around
# speaker: narrator
石はそのままにして、その横を掘り進めた。穴は、片側だけ深い、いびつな形になった。
# speaker: narrator
# photo: eg_album_c440 # photo_caption: 傾いた木は、風を覚える
鉢から出した苗木を当ててみると、幹が少しだけ、石のないほうへ傾いた。
{ romance_result == "negative":
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_date_azhar_park_041
    傾いちゃった……。持ち上げてみれば、よかったかな
- else:
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_azhar_park_042
    ちょっと傾いてる。……でも、石をよけて生えてるみたいで、かわいい
}
# speaker: eg_cairo_azhar_gardener
傾いた木は、風を覚える。……と、わたしは言っている
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_date_azhar_park_043
それ、今考えましたよね
-> find

= her_spot
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_date_azhar_park_044
わたしが？　……じゃあ、ちょっと待って
# speaker: narrator
# photo: eg_album_c441 # photo_caption: つま先で、とん、とん
彼女は穴のまわりの地面を、つま先で一歩ずつ踏んでいった。とん、とん、と。三歩目で首をかしげ、五歩目で止まった。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_azhar_park_045
ここ。音が、ちょっとだけ柔らかい
# speaker: eg_cairo_azhar_gardener
……音で選ぶやつは、初めて見た
{ romance_result == "negative":
    # speaker: narrator
    掘りはじめて二回目で、がつん。さっきより大きな石だった。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_date_azhar_park_046
    柔らかかったのは、上のところだけだった……
    # speaker: narrator
    結局、元の穴に戻って、石の横を掘った。当ててみた苗木は、少し傾いた。
    # speaker: eg_cairo_azhar_gardener
    傾いた木は、風を覚える。……と、わたしは言っている
- else:
    # speaker: narrator
    # photo: eg_album_c442 # photo_caption: すっと入る
    シャベルは、すっと入った。石に当たらないまま、膝の深さまで掘れた。
    # speaker: heroine
    # reaction: heroine,happy,sparkle
    # voice: eg_cairo_date_azhar_park_047
    ほら！　当たった。……当たらなかった、のほうが正しいけど
    # speaker: eg_cairo_azhar_gardener
    ……がれきにも、すき間はあるか。今度から、わたしも踏んでみよう
}
-> find

= find
# speaker: narrator
苗木を入れる前に、彼女が穴の底を手でならした。指先に、平たい物が当たった。
# speaker: narrator
# photo: eg_album_c443 # photo_caption: 模様の残った器のかけら
土を払うと、手のひらにのるほどの、器のかけらだった。内側に、線の模様が少しだけ残っている。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_date_azhar_park_048
……誰かが、これでごはんを食べてたんだ。たぶん、ずっと前に
# speaker: eg_cairo_azhar_gardener
割れたから、捨てた。捨てたから、ここにある。……丘の物は、丘にあるのがいちばんいい、と、わたしは思うがね
# speaker: narrator
庭師はそう言って、苗木の根もとに土をかけはじめた。がれきをよけて、少しずつ。
# speaker: eg_cairo_azhar_gardener
この公園の金を出したのは、昔この町を造ったカリフたちの子孫だそうだ
# speaker: eg_cairo_azhar_gardener
……だから、がれきの上でも丁寧に植えろと、うるさく言われる
{ cond("done eg_cairo_main_khan_el_khalili_battle"):
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_date_azhar_park_049
    ……アドリーさんの娘さんの宿題に、あったの。カリフたちの骨は、町の東のごみの丘に捨てられた、って
    # speaker: heroine
    # voice: eg_cairo_date_azhar_park_050
    # photo: eg_album_c444 # photo_caption: もしかして、この丘
    もしかして、この丘だったりして。……そう書いてあるのを見たわけじゃないけど
    # speaker: eg_cairo_azhar_gardener
    骨？　わたしが掘るのは、苗木の穴だけだ
    # speaker: heroine
    # voice: eg_cairo_date_azhar_park_051
    でも、もしそうなら……子孫のお金で、そこに木を植えてることになるね
}
# speaker: narrator
彼女は、かけらを手のひらにのせたまま、こちらを見た。
* [「持って帰ろう。旅の記念に」 # option: second_keep]
    # profile: playful
    { romance_result == "negative":
        // 彼女が断って、自分で埋める（持ち帰りを勧めた主人公と、意見が分かれる）。
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_azhar_park_052
        ……ううん。それは、だめだと思う。この丘の物だもん
        # speaker: narrator
        彼女はかけらを、苗木の根もとの土の中に、そっと押しこんだ。言い方は柔らかかったが、迷いはなかった。
        # speaker: eg_cairo_azhar_gardener
        ……そっちの娘のほうが、わたしと話が合う
    - else:
        // 彼女が自分で庭師に頼んで、かけらを丘の別の花壇まで運ぶ。丘の物は丘から出さない（持ち帰らない）。
        # speaker: heroine
        # emotion: teasing
        # voice: eg_cairo_date_azhar_park_053
        ……庭師さん。これ、わたしに運ばせてもらえませんか。わたし、町のがれきを運んだ人になってみたい
        # speaker: eg_cairo_azhar_gardener
        丘の外には出すなよ。……向こうの端の花壇の縁に、一つ足りない所がある
        # speaker: narrator
        彼女はかけらを両手で持って、芝生の端から端まで歩いた。花壇の縁の隙間にはめると、ちょうどだった。戻ってくる足取りが、行きより少し大きかった。
    }
* [「木の下に、埋め戻そう」 # option: second_bury]
    # profile: attentive
    { romance_result == "negative":
        // 埋めるが、彼女は本当は持っていたかった。言いそびれたまま残る。
        # speaker: heroine
        # emotion: worried
        # voice: eg_cairo_date_azhar_park_054
        うん。……分かってる。分かってるけど、ちょっとだけ、持っていたかったな
        # speaker: narrator
        彼女はかけらを根もとに置いて、上から土をかけた。かけ終わっても、しばらくその場所を見ていた。
    - else:
        // 埋めたあと、庭師が木に名前を付けろと言い、彼女が名前を付ける。
        # speaker: narrator
        二人で、かけらの上に土をかけた。苗木の根もとを、彼女が手のひらで押さえた。
        # speaker: eg_cairo_azhar_gardener
        植えたやつが、名前を付ける。この公園の、わたしの決まりだ
        # speaker: heroine
        # reaction: heroine,surprised,question
        # voice: eg_cairo_date_azhar_park_055
        え、名前？　……じゃあ、「かけら」
        # speaker: eg_cairo_azhar_gardener
        木に「かけら」か。……割れないように、よく育て
    }
* [「庭師さんに、渡そう」 # option: second_gardener]
    # profile: honest
    { romance_result == "negative":
        // 庭師はいらないと言い、手押し車のがれきの山へ放る。かけらは、がれきに戻る。
        # speaker: eg_cairo_azhar_gardener
        いらん。毎日、山ほど出る
        # speaker: narrator
        # photo: eg_album_c447 # photo_caption: 手押し車の山
        庭師はかけらを、ひょいと手押し車の荷台へ放った。割れた煉瓦の山にまぎれて、すぐにどれだか分からなくなった。
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_cairo_date_azhar_park_056
        あ……。わたしの大発見、山ほどの一つに戻っちゃった
    - else:
        // 庭師が受け取って、自分の物入れにしまう。孫に見せるという。
        # speaker: narrator
        庭師はかけらを受け取って、目の高さに持ち上げて眺めた。
        # speaker: eg_cairo_azhar_gardener
        毎日、山ほど出る。……だが、模様が残ってるのは、珍しい。孫に見せてやろう
        # speaker: narrator
        庭師はかけらを、胸の物入れにしまった。それから、そこを軽く叩いた。
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_date_azhar_park_057
        丘の物は丘に、じゃなかったんですか
        # speaker: eg_cairo_azhar_gardener
        わたしも、丘の者だ
    }
-
# speaker: narrator
苗木は、腰の高さもなかった。根もとの土だけが、まわりの芝生より黒い。
# speaker: narrator
庭師は腰を押さえながらベンチに座ると、膝の上で、紙に包んだパンを開いた。それから、苗木の影の落ちるあたりに、自分の足をそろえて置き直した。
# speaker: narrator
指を立てて、日の向きと、苗木の先と、自分の頭を、一本の線で結ぶように確かめている。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_date_azhar_park_058
……庭師さん。もしかして、この木
# speaker: eg_cairo_azhar_gardener
夏は、暑い
# speaker: narrator
# photo: eg_album_c449 # photo_caption: お昼ごはんに負けた
それだけ言って、庭師はパンをかじった。この丘のベンチには、どこにも日陰がなかった。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_date_azhar_park_059
わたしの城塞、庭師さんのお昼ごはんに負けた……
# speaker: eg_cairo_azhar_gardener
十年待て。そのころには、わたしは涼しく食べて、あんたたちは、木の横から城塞を見る
# speaker: narrator
彼女は土で白くなった両手を、こちらに広げて見せた。こちらの手も、同じ色だった。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_date_azhar_park_060
景色をふさぐ木を、自分で植えちゃった。……十年後、ここに座る人に、ちょっとだけ恨まれるね
-> END
