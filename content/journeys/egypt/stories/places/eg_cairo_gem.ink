INCLUDE modules.ink
-> DONE

// 大エジプト博物館の場所のファイル（2026-11-30 に作り直した。REWRITE_20261130 4章：型 14「口論の審判」＋ 8「言い過ぎて嫌われる」）。
// 流れ：案内（外の広場から入口まで）→ 観察（正面の壁・入口の屋根）→ クイズ（大階段の像の前で、修復家ヤヒヤと若い同僚ハディール）。
// 場面の意図：
// - 入り方（2回目の直し）：判事・審判の枠はやめた（インド編のシティ・パレスなどと重なるため）。言い合う二人の紙挟みが落ち、
//   彼女が受け止めて「一本なら、貸せますよ」と手を貸す。明かりと紙挟みを持たされているうちに、気づけば口を出している。見物の拍手は置かない。
// - 驚かせたい所は二つ。①明かりを持つだけの彼女が、指の跡に心を持っていかれて、聞かれてもいないのに「消しゴムみたい」と言い過ぎる所
//   （それがハディールのここでのあだ名だった）。②像の裏に、六十年前の修理の人の鉛筆の字「仮に留めた。外してくれ。耳を落とすな」が出る所。
// - 結論は二人のどちらの案でもない。ヤヒヤの「残す」は、跡の本人が外せと書いていたので外れる。ハディールの「ただの古い糊」も、
//   次の人を待っていた仕事だったので外れる。答えは二人の外（六十年前の人）から来る。二人は外し、新しい糊の裏にも「仮」と書く。
// - 彼女の代償：謝るが、許されない。ハディールは返事をせず、最後に鏡を持とうとする申し出も断る。
//   結末は、彼女が一人で言った言葉を抱えて階段を上る形（ほかの3本の「つれなくして半分許す」とは違う形にした）。
//   仲直りを贈り物で済ませない（バイブル 10）。最後の「お菓子を渡すのは違うよね」で、それを彼女自身が言う。
// - 謎として残すもの：「M」が誰だったか。名前は出さない。
// - 【仮定】1958年の修理の糊と、耳の裏の鉛筆の書き込み「仮に留めた……M」は、この場面のための作り話（像も架空）。
//   実在の修理の記録や、GEM の展示品の来歴として書かない。
// - クイズは、二人がそれぞれ呼ぶ「証人」。1（ラムセス2世は六つに割れて見つかった）はヤヒヤの、2（隕石の鉄）はハディールの、
//   3（クフ王の船は、昔の造り方を学んでから組み直した）は二人が裏を見ていないと気づく一手。
// - ヤヒヤの「動かした人の手も、像の一部です」は、文明博物館のデートが呼び返す（残す）。案内の「運んだ人たち」も同じ。
// - ヤヒヤ・ハディール・名前の欠けた役人の像・「M」は架空。実在の修復家とつながない。修復室の中は描かない（展示の前で話す）。
//   呪いの話はここでは出さない（タハリールの推理クイズB）。
// 事実の元：クイズの出典（main M1・M5・M6、Statue of Ramesses II の「2006年に汚染と振動を避けて移した」）と、
//   Wikipedia「Grand Egyptian Museum」（ガラスの屋根の大広間、大階段に60を超える展示、大階段の上からピラミッドが見える、正門の吊り下げオベリスク）。

// ───── 観光案内（tourism/catalog.json の cairo_gem の guideStoryId）。外の広場。
=== eg_cairo_gem_guide ===
# scene: guide
# background: eg_bg_cairo_gem
# speaker: narrator
ギザのピラミッドから2キロほど。砂色の土地に、巨大な建物が斜めに横たわっていた。
# speaker: narrator
大エジプト博物館。正面の壁一面に、三角の模様が細かく並んでいる。
# speaker: heroine
# emotion: surprised
わ……。ピラミッドの隣に、もう一つ大きいのを建てちゃったんだね
# speaker: narrator
# term: eg_term_obelisk
正門の前には、一本のオベリスクが、台の上に少し浮かせて据えてあった。
# speaker: narrator
{heroine_name}は台の脇にしゃがみこみ、首をかしげて、下をのぞいた。
# speaker: heroine
# emotion: smile
やっぱり、のぞける。……三千年ぶんの石の、おなか
# speaker: narrator
入口の長い屋根の下を、人の列がゆっくり進んでいく。団体の小旗、制服の子どもたち、ベビーカー。
# speaker: heroine
ここにある物って、みんな、どこかから運ばれてきたんだよね。古い博物館とか、遠くの遺跡の倉とか
# speaker: narrator
彼女は立ち上がって、膝の砂を払った。列の先の、光を通す石の壁を見上げる。
# speaker: heroine
# emotion: smile
運んだ人たち、大変だったろうな。……中、早く見たい
-> END

// ───── クイズ（本筋。battles/catalog.json の eg_cairo_main_gem_battle の storyId）。1本の流れ。
// ハディールは名乗るまで呼び名（# unnamed）。ヤヒヤが彼女の名を呼んでからは eg_hadeel。
=== eg_cairo_main_gem_battle ===
# scene: battle
# background: eg_bg_cairo_gem
# speaker: narrator
# leave: enemy
入口の大広間は、ガラスの屋根から光が落ちて、外と変わらないほど明るかった。
# speaker: narrator
# term: eg_term_ramesses_ii
その真ん中に、石の王が立っている。ラムセス2世。見上げると、首の後ろが痛くなる高さだ。
# speaker: heroine
# emotion: surprised_big
大きい……。三階建ての家くらい、ありそう
# speaker: narrator
王の背中の向こうから、広い階段が何層も上へ続いていた。段の脇に、像や石の棺が、上る人を見送るように並んでいる。
# speaker: narrator
階段の中ほどで、一体の像のまわりにだけ、低い綱が張ってあった。腰かけた役人の像だ。名前を彫った所が、欠けている。
# speaker: narrator
綱の内側で、白衣の二人が像の頭のあたりをのぞきこんでいた。小声のアラビア語が、だんだん早口になっていく。
# speaker: narrator
年上の男は、細い明かりを像の耳に当てたまま、ゆっくり首を振っている。若い女性は、片手に拡大鏡、片手に紙挟み、脇に携帯を挟んで、何かを言い返していた。
# speaker: narrator
# se: paper_drop
紙挟みが、若い女性の手から滑った。
# speaker: narrator
{heroine_name}は思わず手すりから身を乗り出して、綱の外で、それを受け止めた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
わっ……と。セーフ
# speaker: eg_hadeel
# unnamed
……ありがとう。手が、三本あればいいのに
# speaker: heroine
# emotion: smile
一本なら、貸せますよ
# speaker: narrator
言ってから、{heroine_name}は自分で少し驚いた顔をした。若い女性は、彼女の顔と、自分の両手を見比べた。
# speaker: eg_hadeel
# unnamed
じゃあ、それを持っていてください。綱の外から。……息は、像にかけないで
# speaker: enemy
# reaction: enemy,sigh
ハディール。お客さまの手を、借りない
# speaker: eg_hadeel
借ります。三週間、二人の手で足りなかったんですから
# speaker: narrator
年上の男は、困った顔でこちらに頭を下げた。まくった袖の下の腕に、細かい傷が白く残っている。
# speaker: enemy
# cutin: name
ヤヒヤといいます。ここで、古い物の修理をしています。彼女はハディール。三か月前に来ました
# speaker: eg_hadeel
三か月と、四日です
# speaker: narrator
紙挟みには、書類が一枚。四角が二つ。「外す」と「残す」。どちらにも、まだ印はない。
# speaker: eg_hadeel
明日の朝、この像を修復室へ運ぶ。その前に、どちらかに印を付けないといけない
# speaker: narrator
ハディールが、拡大鏡で像の左の耳を示した。耳のつけ根に、茶色い筋が一本、ぐるりと走っている。筋のまわりの石だけが、白く粉を吹いていた。
# speaker: eg_hadeel
六十年くらい前の、修理の糊です。硬くなって、まわりの石を引っぱっている。このままだと、十年で耳が落ちます
# speaker: enemy
外す前に、よく見てください。糊の中を
# speaker: narrator
ヤヒヤが、明かりの向きを少し変えた。{heroine_name}は紙挟みを胸に抱えたまま、つま先で伸び上がって、茶色い筋をのぞいた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
……指の跡。親指、かな。途中で、すべってる
# speaker: enemy
誰かが、糊が固まるまで、この耳を押さえていた。すべったのは、たぶん、腕がしびれたからです
# speaker: heroine
# emotion: serious
どれくらい、押さえてたんだろう
# speaker: enemy
分かりません。名前も、どこにも書いていない
# speaker: eg_hadeel
明かりを持っていて。わたしは、糊の厚さを測るので
# speaker: narrator
ヤヒヤの明かりが、{heroine_name}の手に移った。気がつくと、紙挟みは脇に、明かりは右手に。彼女の手は二本とも、ふさがっていた。
# speaker: narrator
ヤヒヤは手すりに手を置いて、下の広間の、石の王を見下ろした。今度は、ハディールではなく、明かりを持つ{heroine_name}のほうへ話しはじめた。
# speaker: enemy
あの王は、最初、どこで、どんな姿で見つかったと思いますか
-> quiz(1) ->
# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: enemy
    そうです。古い都の、メンフィスで。六つに割れて、土の中にいました
    # speaker: heroine
    # emotion: surprised
    割れてたんですか。あんなに、まっすぐ立ってるのに
- else:
    # speaker: enemy
    古い都の、メンフィスです。六つに割れて、土の中にいました
    # speaker: heroine
    # emotion: surprised
    六つに……。あんなに、まっすぐ立ってるのに
}
# speaker: enemy
割れた石をつないだ人がいる。立たせた人がいる。ここまで運んだ人がいる
# speaker: enemy
動かした人の手も、像の一部です。あの王の継ぎ目を、きたないと言う人はいません
# speaker: eg_hadeel
それ、ずるいです。外の人を味方に付けるのは
# speaker: narrator
ハディールは、測るのをやめて、こちらへ向き直った。
# speaker: eg_hadeel
あの王は、町の広場に五十年立っていました。車の煙と、地下鉄の揺れで、傷みはじめた。だから、ここへ引っ越させた
# speaker: eg_hadeel
広場の思い出のために、煙の中に置いておこう、とは、誰も言わなかった
# speaker: heroine
# emotion: worried
……どっちも、正しく聞こえる
# speaker: eg_hadeel
明かり、下がってます
# speaker: heroine
# reaction: heroine,exasperated,sweat
あっ、ごめんなさい
# speaker: eg_hadeel
この館の、ツタンカーメンの展示室に、金の柄の短剣が一本あります。あの王の時代、鉄はとても珍しかった
# speaker: eg_hadeel
その刃の鉄は、どこから来たと思いますか
-> quiz(2) ->
# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_hadeel
    はい。空からです。落ちてきた石の鉄を、誰かが叩いて、刃にした
    # speaker: heroine
    # emotion: happy
    空から来た物で、刃を……。作った人、どきどきしただろうな
- else:
    # speaker: eg_hadeel
    空からです。隕石の鉄。落ちてきた石を、誰かが叩いて、刃にした
    # speaker: heroine
    # emotion: surprised
    空から……。作った人、何を考えながら叩いたんだろう
}
# speaker: eg_hadeel
その時代の人は、手に入るいちばんいい物を使ったんです。六十年前の、この糊も同じ。あのころの、いちばんいい物
# speaker: eg_hadeel
今は、もっといい物がある。それだけの話です
# speaker: narrator
ヤヒヤは何も言わずに、手帳を開いた。頁には、手の絵ばかりが並んでいる。筆を持つ指。継ぎ目を押さえる親指。
# speaker: narrator
{heroine_name}は明かりを、もう一度、耳のつけ根へ向けた。すべった親指の跡が、光の輪の中に浮かんだ。
# speaker: heroine
# emotion: serious
……わたしなら、残します
# speaker: narrator
二人が、同時にこちらを見た。誰も、彼女に聞いてはいなかった。
# speaker: heroine
だって、この人、腕がしびれるまで耳を押さえてたんですよ
# speaker: heroine
それを、新しく来た人が、きれいにしたいからって外しちゃうのは……消しゴムみたいで、悲しいです
# speaker: narrator
# pause: 800
階段を上っていく人たちの足音だけが、しばらく続いた。
# speaker: narrator
ヤヒヤが、目を閉じた。ハディールは手袋を、片方ずつ、ゆっくり外した。
# speaker: eg_hadeel
……消しゴム
# speaker: eg_hadeel
その呼び方、ここの廊下で聞くのは五回目です。三か月で。外の人からは、初めて
# speaker: eg_hadeel
明かりを、ありがとうございました。もう、いいです
# speaker: narrator
ハディールは{heroine_name}の手から紙挟みを抜き取ると、綱をくぐって、階段の大きな窓のほうへ歩いていった。
* [「……今のは」と、小さく言う # option: gem_say_too_much]
    # speaker: heroine
    # emotion: worried
    うん。……言ってから、気づいた
* [彼女の手から、明かりをそっと取る # option: gem_take_brush]
    # speaker: narrator
    明かりを受け取ると、彼女の指先が冷たかった。
    # speaker: heroine
    # emotion: worried
    ありがとう。……持ってるだけのつもりだったのに、口まで出しちゃった
* [何も言わずに、待つ # option: gem_wait]
    # speaker: narrator
    彼女はしばらく、窓のほうの背中を見ていた。それから、手すりを離れた。
-
# speaker: narrator
一段、二段。階段を上りかけて、足がもつれた。{heroine_name}は手すりにつかまって、そのままハディールの背中まで歩いた。
# speaker: heroine
# emotion: serious
ハディールさん。さっきのは、意見じゃなくて、ただの悪口でした。ごめんなさい
# speaker: heroine
ハディールさんがどんな人か、知らないのに。新しい人だから、って決めつけました
# speaker: narrator
ハディールは振り向かなかった。ガラスの向こうの、砂色の地平を見ていた。
# speaker: narrator
# pause: 800
返事は、来なかった。
# speaker: narrator
ハディールが抱えた紙挟みの四角は、二つとも白いままだった。
# speaker: enemy
ハディール。書類は、残っています
# speaker: narrator
ハディールが、ようやく振り返った。目は{heroine_name}ではなく、ヤヒヤの手帳を見ていた。
# speaker: eg_hadeel
最後の証拠です。……明かりの人も、答えたければ、どうぞ
# speaker: eg_hadeel
この館に、千二百二十四の部品で見つかった船があります。組み立て方は、どこにも残っていなかった。修復長は、どうやって組み直したと思いますか
-> quiz(3) ->
# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: eg_hadeel
    そう。壁の絵と、昔の船の模型を見て、造り方を一から学んだ。手をつけたのは、それから
- else:
    # speaker: eg_hadeel
    壁の絵と、昔の船の模型です。造り方を一から学んで、手をつけたのは、それから
}
# speaker: narrator
言ってから、ハディールは少し黙った。
# speaker: eg_hadeel
わたしたち、三週間、言い合ってましたよね。外すか、残すか
# speaker: eg_hadeel
でも、この糊を付けた人が、どうやって付けたのか。ちゃんと見ていない。……裏を
# speaker: enemy
裏は、壁に近すぎます。わたしの肩は入らない
# speaker: eg_hadeel
わたしの頭も、入りません
# speaker: narrator
二人の目が、同時に{heroine_name}を見た。
# speaker: heroine
# reaction: heroine,surprised,question
……わたし？
# speaker: narrator
ハディールが白衣のポケットから、柄の長い小さな鏡と、ペンの形の明かりを出した。
# speaker: eg_hadeel
歯医者さんの鏡です。像には、絶対に触らないで。息も、かけないで
# speaker: narrator
綱の内側へ招き入れられた{heroine_name}は、像と壁の隙間に、横向きに肩を差しこんだ。
# speaker: narrator
鏡を傾ける。小さな光の輪が、耳の裏の、茶色い糊の上をゆっくり動いた。
# speaker: heroine
# emotion: surprised
何か、書いてある。鉛筆の字……。数字と、くねくねした字
# speaker: heroine
# reaction: heroine,exasperated,sweat
それと、あの……出られないかもしれません
# speaker: eg_hadeel
出られます。来たときと、同じ角度で
# speaker: narrator
出てきた{heroine_name}の袖は、肩まで白い粉だらけだった。ハディールが鏡を受け取り、柄だけを隙間に差しこんで、映った字に顔を寄せた。
# speaker: narrator
長いあいだ、黙っていた。
# speaker: eg_hadeel
……千九百五十八年。それから
# speaker: narrator
ハディールは、一語ずつ、ゆっくり読んだ。
# speaker: eg_hadeel
『仮に留めた。もっといい糊ができたら、外してくれ。耳を落とすな。M』
# speaker: narrator
# pause: 800
階段の上のほうで、子どもの笑い声がした。
# speaker: enemy
……耳を、落とすな
# speaker: narrator
ヤヒヤが、先に笑った。声を出さない笑い方だった。ハディールは笑わなかった。けれど、紙挟みを持つ指から、力が抜けた。
# speaker: eg_hadeel
外せ、って。本人が
# speaker: enemy
残せ、とは、書いていませんね
# speaker: eg_hadeel
わたしの言った、それだけの話、でもなかった。……仮、って書いてある。この人、次の誰かが来るのを待ってたんだ
# speaker: narrator
ハディールは紙挟みを開くと、二つの四角の下に、ボールペンで三つ目の四角を描き足した。
# speaker: eg_hadeel
『前の人の頼みにより、外す』
# speaker: enemy
そんな欄は、ありません
# speaker: eg_hadeel
今、作りました。それから、新しい糊の裏にも書きます。仮に留めた、って
# speaker: enemy
それは、規則に……
# speaker: eg_hadeel
記録にも書きます。両方に。次の人が、三週間けんかしなくて済むように
# speaker: narrator
ヤヒヤは手帳の新しい頁を開いて、鏡に映った鉛筆の字を、一画ずつ写しはじめた。
# speaker: enemy
わたしは、字は描けません。でも、これは、手です
{
- battle_score == 3:
    # speaker: enemy
    明かりの人は、証拠を三つとも正しく読めました。口を出した所だけ、まちがえた
- battle_score == 2:
    # speaker: enemy
    証拠を二つ読んで、口を出してまちがえた。わたしたちと、だいたい同じです
- else:
    # speaker: enemy
    証拠は、外れのほうが多かった。でも、裏をのぞいたのは、あなたです
}
# speaker: narrator
ハディールが、字の写真を撮るために、片手で鏡を、片手で携帯を構えた。腕が、少し震えている。
# speaker: heroine
# emotion: serious
鏡、持ちましょうか
# speaker: eg_hadeel
いいえ。自分で持てます
# speaker: narrator
ハディールは、もう{heroine_name}のほうを見なかった。ヤヒヤと二人で、隙間の前に並んでかがみこむ。
# speaker: narrator
# quiet: line
シャッターの音が三度した。綱の内側は、もう二人の仕事場に戻っていた。
# speaker: narrator
{heroine_name}は、もう一度だけ像の耳を見てから、綱の外へ出た。
# speaker: narrator
階段を上りきると、大きなガラスの向こうに、ギザのピラミッドが並んで見えた。
{ cond("episode eg_cairo_main_great_sphinx"):
    # speaker: heroine
    # emotion: smile
    スフィンクスのいた台地。ここから見ると、近いね
- else:
    # speaker: heroine
    # emotion: smile
    ピラミッド。ここまで上ると、ちゃんと見えるんだ
}
# speaker: narrator
彼女は、肩まで白くなった袖の粉を払った。払いながら、手が止まった。
# speaker: heroine
# emotion: serious
……消しゴム、って言っちゃった。ハディールさん、今夜も思い出すよね、きっと
# speaker: heroine
帰りに、売店のお菓子を渡す……のは、違うよね。それで済ませたら、わたしが楽になるだけ
# speaker: narrator
ガラスの向こうで、ピラミッドの肩が、白く光っていた。
# speaker: heroine
あの耳、落ちないといいね
-> END
