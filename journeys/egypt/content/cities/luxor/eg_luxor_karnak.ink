INCLUDE modules.ink
-> DONE

// カルナック神殿の場所のファイル（2026-11-29、単位7b。2026-11-30 の書き直しで、本筋を一から作り直した。同じ日の4回目で、骨組みから替えた）。
// 観光案内 → 観察 → 本筋（番人アブドゥ）→ 本筋の後の寄り道（心臓のスカラベの屋台）。
//
// 【4回目の書き直しの理由】3回目までは、団体客の前で彼女が番人の話を正し、番人がそれを口上に取り込んで客を増やす形だった。
// インド編アーグラのフィナーレ（名物ガイドのアンワルが、ヒロインに正された話を口上に取り込む）と重なる。
// 団体も、口上も、話を正す型も捨てた。アブドゥは七回を数える番人でもなくした（「数える人」はエジプト編にもう何人もいる）。
//
// 本筋の芯：反転の型 16「相手が勝つ」（＋ 数えがずれた道は 12「噂の出どころが自分たち」）。運びは「賭け」。
// - アブドゥ（63、番人）は、スカラベのそばの日陰で、奥さんの作ったフールのサンドイッチを膝にのせている。
//   「七回。願いごとは口に出さずに」と言われた彼女は、「今は願いごとがない」と断る（言われて歩くのはいや、という彼女の境界）。
//   アブドゥ「ここへ来て、ない人はいない」。賭けになる：彼女がここを出る前に歩けばアブドゥの勝ち、歩かずに出れば、サンドイッチは彼女のもの。
//   彼女は、そら豆の匂いに負けて受ける（食べ物に正直な彼女）。
// - クイズは、アブドゥが彼女を「歩きたくさせる」ための三つの手。驚かせれば、彼の一歩。当てられれば、空振り。
//   1：習わしは新しい（当てられたら「新しいなら、なおさら言われて歩かなくていい」と返される）
//   2：女王のオベリスクは倒されず包まれた（ここで彼女は、答えとは別の所で本当に心を動かされる。「隠したものって……」。
//      アブドゥはそれを自分の手柄にしない。「石を見てた顔だ。わたしを見てた顔じゃない」）
//   3：何もない中庭の下に七百の像（「あなたの『ない』も、同じだ」という、反則すれすれの最後の手）
// - 歩くかは主人公の選択と彼女の答え。歩けば七回のミニゲーム。歩かなければ、彼女がサンドイッチを勝ち取る。
// - 結末は、三つの選択で分かれる（2026-11-30 の5回目。年配の人が決まりで小さな物を渡す形が編で続くので、勝った番人はふるまわない）：
//   lose_the_bet：歩く。アブドゥが勝ち、サンドイッチを抱えて昼を待つ（「負けた者は、匂いだけ覚えて帰る」）。相手が勝って、気持ちよく負ける。
//   her_call    ：彼女が決めて歩く。ただし「賭けた人も一緒に」とアブドゥを歩かせる。二人とも歩いて、賭けは流れ、パンを三つにちぎって分ける。
//   take_the_food：歩かない。彼女が勝ち、アブドゥは悔しそうに包みを渡す。
// - 七回まわるミニゲーム（karnak_seven）の結果で、場面が変わる：
//   七回が合えば、二人の指がそろう。ずれれば、彼女が自分で八回目を歩き、それを見た家族連れと次の客が八回まわりはじめる
//   （新しい習わしが、目の前で、自分たちのせいで生まれる。フラグ eg_luxor_scarab_eight。屋台の人が読む）。
// - 使わないこと：「新しいよ。知ってる」の反転、「娘のため」の白状、団体・見物の拍手・口上。アブドゥの家の事情は書かない。
//   願いの中身は誰も言わない（何がかなうとされるかは未確認なので、台詞にしない）。
// - 遺跡の中では食べない（アブドゥが「外で」と言う）。フールは煮たそら豆（文化 S39）。
// 歩いたらフラグ eg_luxor_scarab_walked（ギザの告白のデートと、屋台が読む）。歩くかは彼女が決める。

::: landmark luxor_karnak
name: カルナック神殿
description: ナイルの東岸の、アメン神の大神殿。古代の名はイペト・スウト（いちばん選ばれた場所）。奥に聖なる池がある。
image_asset: eg_img_luxor_karnak
battle: eg_luxor_main_karnak_battle
clues: eg_obs_luxor_karnak_rams eg_obs_luxor_karnak_pylon eg_obs_luxor_karnak_axis
:::

::: clue eg_obs_luxor_karnak_rams
landmark: luxor_karnak
kind: hotspot
title: 羊の頭のスフィンクス
description: 入口の両側に並ぶ羊の頭のスフィンクスは、もとは船着き場から第2塔門へ続く道に並んでいた。今の第1塔門を建てたときに、脇へ移された。
:::

::: clue eg_obs_luxor_karnak_pylon
landmark: luxor_karnak
kind: hotspot
title: 未完成の塔門
description: 今の第1塔門は第30王朝に建て始めたが、最後まで完成しなかった。幅113m、厚さ15m。内側に積まれた日干しれんがが、どう建てたかの手がかりになっている。
:::

::: clue eg_obs_luxor_karnak_axis
landmark: luxor_karnak
kind: hotspot
title: 門の奥へ続く道
description: アメン大神殿は、東西の軸に沿って建つ。けれど例外的に、南北の軸も持っている。
:::

::: episode eg_luxor_main_karnak
kind: episode
landmark: luxor_karnak
battle: eg_luxor_main_karnak_battle
title: 歩かない賭け
description: 「いちばん選ばれた場所」と呼ばれた神殿。聖なる池のスカラベのまわりを、人が黙って歩いている。そばの日陰に、番人が一人。
clear_title: 古い石に、新しい習わし
clear_description: 番人アブドゥは、三つの場所で、彼女を歩きたくさせようとした。賭けたのは、奥さんのフールのサンドイッチ。何を願うかは、誰も口にしなかった。
:::

// 観光案内。
// クイズの答え（習わしの古さ・オベリスクの足もと・中庭の下）を先に言わない。地の文で講義をしない。
// 聖なる池の身清め（ルクソール A1-2、観光・文化省）は、彼女が一行で言う。
=== eg_luxor_karnak_guide ===
# scene: guide
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_ram_sphinx
門までの道の両側に、羊の頭のスフィンクスが並んでいた。どれも同じ向きで、同じ顔で、道を見張っている。
# speaker: heroine
# emotion: surprised
スフィンクスって、顔は人だと思ってた。ここのは、羊なんだね
# speaker: heroine
# emotion: teasing
一頭くらい、よそ見してる子がいてもいいのに。……みんな、まじめ
# speaker: narrator
門をくぐると、また門がある。その奥に、まだ門がある。
# speaker: heroine
奥に行くほど、えらい人の部屋、みたいな感じ？　……わたしたち、どこまで入っていいんだろう
# speaker: narrator
見上げるほどの柱のあいだを抜けると、急に空が広くなった。四角い大きな池が、平らに水をたたえている。
# speaker: heroine
ここで神官さんたちが体を清めてから、神さまに会いに行ったんだって。……毎日の、仕事の前に
# speaker: narrator
# term: eg_term_scarab
池のほとりに、石でできた大きなスカラベがのっていた。そのまわりを、何人もの人が、同じ向きにぐるぐる歩いている。
# speaker: narrator
# term: eg_term_galabeya
そばの日陰の石に、灰色のガラベーヤの老人が腰かけていた。膝の上に、新聞紙の包み。歩く人たちを、包みも開けずに眺めている。
# speaker: heroine
# reaction: heroine,surprised,question
……みんな、同じ向きに回ってる。何かの、おまじない？
-> END

::: battle eg_luxor_main_karnak_battle
title: 歩かない賭け
description: 聖なる池のスカラベのそばで、番人が新聞紙の包みを膝にのせている。七回、願いごとは口に出さずに、と言われて、彼女は断る。
landmark: luxor_karnak
enemy_name: アブドゥ
enemy_title: カルナック神殿の番人
enemy_description: 聖なる池のスカラベのそばの日陰にいる番人。ここへ来て願いごとのない人はいない、と言い張る。昼は、奥さんのフールのサンドイッチ。
quiz: eg_luxor_main_karnak_quiz
background: eg_bg_luxor_karnak
portrait: abstract
:::

// ───── 本筋。
// クイズ1：習わしは新しい／2：女王のオベリスクは倒されず包まれた／3：中庭の下の七百の像（ルグランの日誌は見つかっていない）。
// アブドゥは話の途中で一度だけ声をひそめる（クイズ2の前）。口ぐせ「ここ、ここを見なさい」。
// 女王自身が囲った説（Digital Karnak の仮説）は、彼女が遠慮がちに一行で言う。
// 賭けの品のサンドイッチは、場面の中の物（品物の札は付けない。もらったら、その場で食べてしまう）。
=== eg_luxor_main_karnak_battle ===
# scene: battle
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_scarab
スカラベの台座のそばの日陰で、灰色のガラベーヤの老人が、膝の上の新聞紙の包みを、ちょうど開けようとしていた。
# speaker: narrator
こちらに気づくと、老人は包みを閉じた。まるで、見られてはいけない物みたいに。
# speaker: enemy
# cutin: name
アブドゥ。ここの番人だ。……さあ、あなたたちも七回。願いごとは、口に出さずに
# speaker: heroine
# emotion: smile
あ、わたしは、いいです。……願いごと、今は思いつかなくて
# speaker: enemy
# reaction: enemy,surprised
ない？
# speaker: narrator
アブドゥは、聞いたことのない言葉を聞いたような顔をした。
# speaker: enemy
ここへ来て、ない人はいない。みんな、ないと言う。それで、帰りに歩く
# speaker: heroine
# emotion: teasing
じゃあ、わたしは、歩かないで帰る人かもしれません
# speaker: enemy
賭けるかい
# speaker: narrator
アブドゥは、新聞紙の包みを持ち上げてみせた。
# speaker: enemy
あなたがこの神殿を出る前に歩いたら、わたしの勝ち。歩かずに出たら、これをやる。妻のフールのサンドイッチ。ルクソールで、いちばんだ
# speaker: heroine
# reaction: heroine,surprised,question
フールって、煮たそら豆の？
# speaker: narrator
{heroine_name}は、包みのほうへ、ほんの少し首を伸ばした。くんくん、と鼻が動く。
# speaker: heroine
# reaction: heroine,happy,music
……いい匂い。受けます。フールのために
# speaker: enemy
そら豆に負ける願いごとは、ない。……三つ、見せる。見たら、あなたは歩きたくなる
# speaker: heroine
見るだけなら
# speaker: enemy
ここ、ここを見なさい
# speaker: narrator
台座の側面に、ひざまずいた人の姿が彫られていた。両手で、何かを差し出している。
# speaker: enemy
王さまだ。三千年前の王さまが、ここで、ひざをついてる。……あなたは、立ったままでいい。歩くだけでいい
# speaker: enemy
さて。七回まわって願う、この習わし。この石と、同じくらい古いと思うかい

::: quiz eg_luxor_karnak_scarab_walk
difficulty: easy
question: 「さあ、スカラベのまわりを7回歩きなさい。願いごとは口に出さずに」とアブドゥが言います。この習わしは、石のスカラベと同じくらい古いのでしょうか？
answer: はい。ファラオの時代の神官たちは、祭りのたびにその前で、まわりを7回歩いた。
answer: いいえ。習わしは新しいが、像はアメンヘテプ3世の時代の本物である。
answer: いいえ。習わしも像も、20世紀に訪れる人のために作られた。
correct: 2
hint: 台座の王さまは、ひざまずいている。まわりを歩く人の姿は、どこかに彫られているだろうか。
right: 7回まわって願う習わしは新しいものだと、ルクソールの観光案内のサイトは書いています。一方、像は本物の古代の物で、台座にはケプリ神に捧げ物をする、ひざまずいたアメンヘテプ3世が彫られています。もとは西岸の王の葬祭殿にあり、のちに（おそらくタハルカ王の時代に）聖なる池のそばへ移されました。三千年前の像のまわりで、今の人が自分の願いを重ねています。
wrong: 観光案内のサイトは、この習わしを新しいものだと書いています。ただし像のほうは本物で、アメンヘテプ3世の時代に作られ、西岸の葬祭殿から運ばれてきた物です。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    歩く習わしのほうは、新しいんですよね。像は本物で、王さまの時代のものだけど
    # speaker: enemy
    # reaction: enemy,exclamation
    ……驚かないのかい
    # speaker: heroine
    # emotion: teasing
    新しいなら、なおさら、言われて歩かなくてもいいですよね
    # speaker: narrator
    アブドゥは、むう、と唸って、包みを膝に戻した。
    # speaker: enemy
    一つ目は、空振りだ
- else:
    # speaker: enemy
    新しいんだよ。石は三千年、ここにいる。まわって願うのは、つい近ごろ始まったことだ
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    えっ、そうなんですか
    # speaker: enemy
    驚いた顔だ。驚いた顔は、歩きたい顔の、一つ手前の顔だ
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ……その理屈、ちょっと強引です
}
# speaker: enemy
古い石に、新しい願いを載せたって、石は怒らない。……次だ
# speaker: narrator
アブドゥは包みを脇に抱えて立ち上がった。歩くと、新聞紙がかさかさ鳴る。{heroine_name}の目が、ときどき、そっちへ行く。
# speaker: narrator
# term: eg_term_obelisk
柱のあいだを抜けると、空を刺すような石の柱が立っていた。オベリスクだ。
# speaker: enemy
ハトシェプスト女王のオベリスク。この神殿で、いちばん高い
# speaker: narrator
アブドゥは、あたりを見回した。それから、声を落とした。
# speaker: enemy
次の王さまはね、女王さまを消そうとした、と言われてる
# speaker: heroine
消そうとしたのに、まだ立ってる……

::: quiz eg_luxor_karnak_hatshepsut_obelisk
difficulty: medium
question: アブドゥが声をひそめます。「次の王は、女王の記憶を消し去ろうとしたと言われている」。では、なぜハトシェプスト女王の高いオベリスクは今も立っているのでしょうか？
answer: 一度も引き倒されなかった。下の部分は後の門の石の中に収まることになり、トトメス3世がそこに自分の言葉を書き足した。
answer: 女王の神官たちが砂の奥深くに埋め、王の死後になってやっと再び掘り出された。
answer: 昔に倒れ、20世紀に考古学者たちが立て直した。
correct: 1
hint: 「消す」には、倒す以外のやり方もある。
right: トトメス3世はオベリスクを倒さず、新しい門を建てて、その石の柱の中に足もとを包み込みました。見えている上の部分には、女王の文の横に自分の文を書き足しています。なぜそうしたのかは分かっていません。新しい研究には、囲ったのは女王自身だったかもしれない、という仮説もあります。消すつもりが、守ることになったのかもしれません。
wrong: このオベリスクは倒されていません。足もとが後の門の石の柱に包まれ、上の部分にトトメス3世の文が足されました。倒れたのは対になるもう1本で、その先の部分は聖なる池の近くに置かれています。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    倒されてないんです。足もとを、新しい門の石で包まれて……上に、次の王さまの文字が足されて
- else:
    # speaker: enemy
    倒してないよ。足もとを、新しい門の石の柱で包んだ。上には、自分の字を足した。……なぜかは、誰にも分からない
}
# speaker: heroine
# emotion: worried
……囲ったのは、女王さま自身だったかもしれない、っていう説もあるそうです
# speaker: enemy
消したい人が囲ったのか、消されたくない人が囲ったのか。……どっちにしても、まだ立ってる
# speaker: narrator
{heroine_name}は、オベリスクの根もとを包む石の前まで歩いていって、手を後ろに組んだまま、見上げた。
# speaker: heroine
# emotion: serious
隠したものって、残っちゃうんだね。……隠した人より、長く
# speaker: narrator
アブドゥが、彼女の横顔を見た。口を開きかけて、閉じる。
# speaker: heroine
# reaction: heroine,surprised,question
……今の、アブドゥさんの勝ちに入れないんですか。わたし、たぶん、すごい顔してました
# speaker: enemy
石を見てた顔だ。わたしを見てた顔じゃない
# speaker: enemy
人の顔で賭けに勝っても、サンドイッチがまずくなる
# speaker: heroine
# emotion: smile
……もっと、手段を選ばない番人さんだと思ってたのに
# speaker: enemy
選ばないのは、次だ
# speaker: narrator
連れていかれたのは、がらんとした中庭だった。乾いた土と、石のかけら。日差しだけが、たっぷりある。
# speaker: enemy
最後の手だ。ここ。何も見えないだろう
# speaker: heroine
正直に言うと……はい

::: quiz eg_luxor_karnak_cachette
difficulty: medium
question: アブドゥは広くて何もない中庭を指さします。「ここには何も見えないだろう」と彼は言います。1903年、この地面の下から何が見つかったのでしょうか？
answer: 王の死後の暮らしのための、金で満たされた秘密の部屋。
answer: 閉じられたままの、大神官とその家族全員の墓。
answer: 700体を超える石の像と、およそ1万7千の青銅の品。
correct: 3
hint: この中庭の発掘は、1903年から1907年まで続いた。一つの部屋や一つの墓なら、そんなにかかるだろうか。
right: 1903年、フランスのルグランが第7塔門の前の中庭で、石の像を700体あまり、青銅の物を1万7千ほど掘り出しました。新王国からプトレマイオス朝の終わりまでの、神官たちを表す像です。作業は1907年まで続き、像の多くはカイロの博物館へ運ばれました。出土品の一覧を書いた発掘日誌は、今も見つかっていません。何もないように見える広場の下に、いちばんたくさんの物が眠っていたのです。
wrong: 中庭の下から出たのは、石の像700体あまりと青銅の物1万7千ほどでした。神官たちを表す像で、のちに「カルナックの隠し場所」と呼ばれます。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    像です。石の像が七百あまり。青銅のものが、一万七千くらい。……何もない所に、いちばんたくさん
- else:
    # speaker: enemy
    像だよ。石の像が七百あまり。青銅の物が一万七千。何もない所に、いちばんたくさんあった
}
# speaker: enemy
掘った人の日誌は、どこかへ消えた。何が出たか、全部は、もう分からない
# speaker: enemy
……何もない、と言う所にかぎって、いちばんたくさん入ってる。あなたの「ない」も、同じだ
# speaker: heroine
# reaction: heroine,exasperated,sweat
それ、反則です。今のは、本当に反則
# speaker: enemy
番人は、人の反則を見張る係だ。自分のは、見張らない
{
- battle_score == 3:
    # speaker: enemy
    三つとも、驚かなかった。手ごわい客だ。……包みが、だんだん軽く感じる
- battle_score >= 1:
    # speaker: enemy
    半分は驚いて、半分は驚かなかった。半分、歩きたい顔だ
- else:
    # speaker: enemy
    三つとも、驚いた。もう、歩く顔をしてる
}
# speaker: narrator
池のほとりへ戻ると、台座のまわりを、知らない人が三人、黙って歩いていた。アブドゥは日陰の石に腰を下ろし、包みを膝にのせた。
# speaker: enemy
さあ。どうする
# speaker: narrator
{heroine_name}はスカラベを見て、包みを見て、それから、こちらを見た。
# speaker: heroine
……どうしよう
* [「賭けは、負けてもいいと思う」 # option: lose_the_bet]
    # set: eg_luxor_scarab_walked
    # speaker: heroine
    # emotion: smile
    ……うん。フールより、こっち。……一人で歩くね。数えるのは、お願い
    # speaker: narrator
    彼女は台座の前に立ち、知らない人たちの後ろについて歩きだした。指を、一本ずつ折りながら。
    -> eg_luxor_karnak_seven ->
    # speaker: narrator
    日陰に戻ると、アブドゥが、新聞紙の包みを両手で胸に抱えていた。
    # speaker: enemy
    勝った。……昼の休みに、ゆっくりいただく
    # speaker: narrator
    包みの端から、そら豆の匂いが、まだ漂ってくる。{heroine_name}の鼻が、また動いた。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ……目の前で、しまうんですね
    # speaker: enemy
    勝った者は、包みを抱いて昼を待つ。負けた者は、匂いだけ覚えて帰る。昔からの決まりだ
    # speaker: heroine
    # emotion: teasing
    それも、つい近ごろ始まった習わしですよね
    # speaker: enemy
    ……今日、始まった
    # speaker: heroine
    # reaction: heroine,happy,music
    ふふっ。……負けるって、おなかがすくんだね。でも、歩いてよかった
* [「歩くかどうか、君が決めて」 # option: her_call]
    # set: eg_luxor_scarab_walked
    # rel: trust +1
    # speaker: heroine
    わたしが？　……うん。じゃあ、歩く。そのかわり、アブドゥさんも一緒に
    # speaker: enemy
    # reaction: enemy,surprised
    番人が？
    # speaker: heroine
    # emotion: teasing
    賭けた人が日陰で見てるだけなんて、不公平です。……七回、一緒に
    # speaker: narrator
    アブドゥは、膝の包みと、彼女の顔を見比べた。それから、包みを日陰の石の上にそっと置いて、立ち上がった。
    # speaker: enemy
    ……膝が、文句を言う
    # speaker: narrator
    彼女が先に、アブドゥがその後ろについて、知らない人たちの列に入った。彼女は指を一本ずつ折り、アブドゥは、何も折らずに歩いた。
    -> eg_luxor_karnak_seven ->
    # speaker: narrator
    七回目を終えて、アブドゥは日陰の石に、どさりと腰を下ろした。息が、少し上がっている。
    # speaker: enemy
    二人とも歩いた。……この賭けは、どっちの勝ちだ
    # speaker: heroine
    # emotion: smile
    どっちも負け、ってことにしません？
    # speaker: enemy
    負けた者どうしは、分けて食べる。それが、いちばん、けんかにならない
    # speaker: narrator
    アブドゥは包みを開き、丸いパンを、太い指で三つにちぎった。いちばん小さいのを、自分の手に残した。
    # speaker: enemy
    ここでは食べるな。外でだ。……わたしは、あとで食べる
    # speaker: narrator
    門の外の日陰で、ちぎったパンをかじった。まだ少しあたたかくて、そら豆がこぼれそうに詰まっている。
    # speaker: heroine
    # reaction: heroine,happy,music
    ……おいしい。誰も勝ってないのに、いちばん得した気がする
* [「サンドイッチ、もらって帰ろう」 # option: take_the_food]
    # speaker: heroine
    # reaction: heroine,happy,music
    うん。今日は、歩かないで帰る人になる
    # speaker: heroine
    # emotion: serious
    ……願いごとがないからじゃないよ。まだ、言葉になってないの。なってないのを持って歩くの、なんだか、嘘をつくみたいで
    # speaker: narrator
    アブドゥは、長いこと包みを見つめてから、両手で、うやうやしく差し出した。
    # speaker: enemy
    負けた。……負けたのは、初めてかもしれない。持っていけ。ここでは食べるな。外でだ
    # speaker: heroine
    # emotion: teasing
    すごく悔しそうな顔で渡すんですね
    # speaker: enemy
    悔しいからだ。……スカラベは、ここから動かない。西の岸から、一回、引っ越してきただけだ
    # speaker: heroine
    # emotion: smile
    一回は、引っ越したんだ
    # speaker: narrator
    門の外の日陰で包みを開けると、まだ少しあたたかかった。丸いパンの中に、そら豆がたっぷり詰まっている。
    # speaker: heroine
    # reaction: heroine,happy,music
    ……おいしい。勝って、よかった。たぶん
-
# speaker: narrator
スカラベのまわりを、知らない人がまた一人、黙って歩きはじめていた。
-> END

// ───── 本筋の後の寄り道。心臓のスカラベの屋台（設計 6章 eg_luxor_karnak_scarab_stall）。
// 心臓のスカラベは、死後に心臓を量られるとき、心臓が持ち主に不利な証言をしないように願うお守り（文化 S56）。
// 品物 eg_luxor_scarab_amulet（旅の間持ち歩く。ギザの告白のデートで、彼女が主人公に預ける）。値段 EGP 150 はゲーム用の仮。
// 彼女が自分で選んで買う。断っても話は終わる。出典は scenes/catalog.json。
// 八回まわった道（フラグ eg_luxor_scarab_eight）なら、屋台の女が「八回の人」と呼ぶ（本筋の噂の続き）。
=== eg_luxor_karnak_scarab_stall ===
# scene: encounter
# title: 黙っていて、のお守り
# at: visit luxor_karnak
# priority: +1
# person: eg_luxor_scarab_seller
# background: eg_bg_luxor_karnak
# speaker: narrator
出口へ向かう道ばたに、小さなスカラベを並べた台があった。青、緑、灰色の石。どれも手のひらに収まる。
{
- cond("flag eg_luxor_scarab_eight"):
    # speaker: eg_luxor_scarab_seller
    あ、八回の人だ。さっきから、池のまわりで八回まわる人が増えてる。あなたが始めたんでしょう
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ……始めたのは、たぶん、わたしです
- cond("flag eg_luxor_scarab_walked"):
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
* [どういう意味があるんですか？ # option: ask_meaning]
    # money: -150
    # item: eg_luxor_scarab_amulet
    # speaker: eg_luxor_scarab_seller
    死んだら、心臓を天秤で量られる。そう考えられてた
    # speaker: eg_luxor_scarab_seller
    そのときに、心臓が持ち主に不利なことを言わないように。黙っていて、とお願いする石だよ
    # speaker: heroine
    # emotion: teasing
    自分の心臓に、黙っててってお願いするの？　ちょっと、虫のいいお守りだね
    # speaker: heroine
    でも、分かる気もする。言わなくていいって、言ってもらえるの
    # speaker: narrator
    # item_show: eg_luxor_scarab_amulet
    彼女は灰色のひとつを手に取り、裏の字を指でなぞってから、台の上の値札を指さした。
    # speaker: heroine
    これにします。……わたしが選んだの、これ
* [ひとつください。 # option: buy_now]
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
* [いえ、けっこうです。 # option: no_thanks]
    # speaker: eg_luxor_scarab_seller
    いいよ。心臓は、自分でしゃべらせるのがいちばんだ
    # speaker: heroine
    # emotion: smile
    ふふ。それ、お守りより効きそう
-
# speaker: narrator
台の上で、残ったスカラベたちが、日を受けて小さく光っていた。
-> END

// ───── 彼女が歩く七回を、口に出さずに数える所。ミニゲーム「七回を数える」（# minigame: karnak_seven）。
// 彼女が歩いたとき（lose_the_bet・her_call）だけ。歩かない選択肢（take_the_food）では遊ばない。
// 結果の選択肢に関係値は付けない（docs/13 4.4）。フラグ eg_luxor_scarab_walked は変えない。願いの中身は言わない。
// 結果で場面が分かれる：
// - counted_seven：こちらの七と彼女の七が合う。二人の指がそろう。
// - miscounted：数えが割れる。彼女が自分で八回目を歩く
//   （その場で決まりを作る後出しは、タワーのデートと重なるので使わない）。
//   それを見た家族連れと次の客が八回まわり、アブドゥは「明日から聞かれる。七か八か」と頭を抱える（噂の出どころが自分たち）。
//   アブドゥが見ているか、一緒に歩いたかは、呼んだ側で決まるので、ここでは彼の居場所を書かない。
//   フラグ eg_luxor_scarab_eight（屋台の人が読む）。
// 結果の後の賭けの決着は、呼んだ側の選択肢（lose_the_bet・her_call）に書く。
// おまかせは counted_seven。
=== eg_luxor_karnak_seven ===
# speaker: narrator
こちらは池のほとりに立って、口に出さずに数えはじめた。
# speaker: narrator
# minigame: karnak_seven auto counted_seven art.temple eg_img_luxor_karnak
台座のまわりには、ほかにも歩く人がいる。彼女がスカラベの頭の前を通るたびに、指が一本、折れていく。
* [数え：七回、彼女の指と同じに数えた # option: counted_seven]
    # speaker: narrator
    七。……彼女の七本目の指と、こちらの七が、同じ所で止まった。
    # speaker: narrator
    彼女が振り返った。こちらが指を七本立てて見せると、彼女も、折った七本の指を、そのまま見せた。
    # speaker: heroine
    # emotion: happy
    同じだ
    # speaker: heroine
    # emotion: shy
    ……願いごとは、内緒。数えてもらったけど、中身までは、あげない
* [数え：どこかで、彼女の数とずれた # option: miscounted]
    # set: eg_luxor_scarab_eight
    # speaker: narrator
    こちらの数は、彼女の指と合わなかった。どこかで一つ、ずれていた。
    # speaker: narrator
    彼女が振り返り、こちらの指を見て、目を丸くした。
    # speaker: heroine
    # reaction: heroine,surprised,interrobang
    えっ。……わたし、七回、歩いたよね？
    # speaker: heroine
    # emotion: serious
    ……じゃあ、もう一回、歩く。七か六か分からないままは、いやだから
    # speaker: narrator
    彼女は口をとがらせて、もう一周した。八回目。
    # speaker: narrator
    近くで見ていた家族連れの父親が、子どもたちに何か言った。子どもたちも、八回まわりはじめた。次に来た二人連れも、八回まわった。
    # speaker: enemy
    # reaction: enemy,sigh
    ……明日から、聞かれる。七か、八か
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    新しい習わしが、今、できるところ、見ちゃった。……わたしのせいで
    # speaker: heroine
    # emotion: shy
    願いごとは、八回分。……どれも、内緒
-
->->
