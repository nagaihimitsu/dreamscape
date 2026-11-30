INCLUDE modules.ink
-> DONE

// オールド・カイロのコプト地区（吊り下げ教会）の場所のファイル（単位5、2026-11-29）。
// 観光案内・本筋（相手デミアナ）・地下鉄に初めて乗るときの会話。
// 設計：authoring/journeys/egypt/drafts/STORY_DESIGN.md 3章「オールド・カイロのコプト地区」・4章・6章。
// - 言い伝え（モカッタムの山・モーセの井戸）は「言い伝えとして」語り、論破しない（設計 0章の4）。
//   モカッタムの話の続き（カリフの改宗など）は使わない（調査 main P2 の注）。
// - 聖画を値段で語らない。ゲニザの見つかった年・聖画の古さ・柱の数は台詞に使わない。
// - 場面の芯：「書いた物を、捨てないでいるのも、信じること」。ヒロインは「いいえ」を笑って受け取り、
//   「おとぎ話」と言いかけて言い直す。デミアナは祖母の口調で語りだし、最後に自分の言葉で終える。

// ───── 観光案内。tourism/catalog.json の guideStoryId がこの knot を指す。
// クイズ1の答え（要塞の門の塔の上）を先に言わない。彼女の「上に答えがある気がする」は、クイズの後の
// デミアナの「上じゃなくて、足の下」で返す。
=== eg_cairo_coptic_cairo_guide ===
# scene: guide
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
とがった石のアーチの下で、鉄の門が半分だけ開いていた。
# speaker: narrator
くぐると、狭い中庭。その先に、鐘楼を二つ並べた白い正面が見える。
# speaker: heroine
ここが、吊り下げ教会……
# speaker: narrator
{heroine_name}は正面を見上げ、左右を見て、もう一度見上げた。
# speaker: heroine
# emotion: surprised
どこも吊り下がってないね。ちゃんと地面に建ってるように見えるけど
# speaker: narrator
入口へは、細い階段がまっすぐ上っている。
# speaker: narrator
上り口で、黒い服の年配の女性が胸の前で十字を切り、一段ずつ、ゆっくり上っていった。
# speaker: narrator
{heroine_name}は、声を落とした。
# speaker: heroine
# emotion: serious
祈りに来る人の場所なんだね。……静かに行こう
# speaker: narrator
女性が上りきるのを待ってから、二人も一段目に足をかけた。
# speaker: heroine
# emotion: teasing
数えながら上ってもいい？　名前の謎、上に答えがある気がする
-> END

// ───── 本筋。battles/catalog.json の eg_cairo_main_coptic_cairo_battle の storyId がこの knot を指す。
// 出会い方：断られる。階段の上で金箔を貼るデミアナに、ヒロインが聖画を譲ってほしいと頼む。
// クイズ1（要塞の門の塔）→ 祖母の口調でモカッタムの話を始め、途中で止める → クイズ2（ゲニザ）→ クイズ3（モーセの井戸）
// → ヒロインが「おとぎ話」と言いかけて言い直す → デミアナが話の続きを自分の言葉で終え、金を一枚貼るところを見せる。
// 絵はがき（宿でもらう夢の碑文の絵はがき。カイロ到着で必ず手に入る）は、品物の札を使わずに地の文で一行だけ触れる。
=== eg_cairo_main_coptic_cairo_battle ===
# scene: battle
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
二十九段。最後の段で、{heroine_name}が振り返って小さく息をついた。
# speaker: narrator
入口の脇、日の当たる壁ぎわに、低い腰掛けが一つ。
# speaker: narrator
若い女性が膝に板をのせ、身をかがめている。板の聖人の後ろで、地の半分だけが金色に光っていた。
# speaker: heroine
# emotion: surprised
わ……きれい
# speaker: narrator
思わずのぞきこんだ{heroine_name}の息が、板にかかった。
# speaker: narrator
女性の指先で、薄い金の一枚がふわりと浮いた。
# speaker: narrator
女性は動かずに、金が板へ戻るのを待った。それから、顔を上げずに言った。
# speaker: enemy
# cutin: name
息は、横に向けてください。金は、ため息でも飛ぶので
# speaker: heroine
# emotion: worried
ご、ごめんなさい
# speaker: narrator
{heroine_name}は口もとを手で押さえた。それでも、板から目を離さない。
# speaker: heroine
あの……これ、譲ってもらうことはできますか。手もとで、ずっと見ていたくて
# speaker: enemy
まだ終わっていないので
# speaker: narrator
すぐの返事だった。冷たくはない。けれど、少しも迷わない声だった。
# speaker: enemy
終わっても、売り物じゃないんです。父が描いて、金はわたしが貼る。父が戻るまでに
# speaker: enemy
デミアナです。下の路地の、聖画の店の娘
# speaker: enemy
店の中は暗くて、金の色がよく見えないの。だから、ここで
# speaker: heroine
# emotion: smile
そうでしたか。急に、すみません。見せてもらえただけで、うれしいです
# speaker: narrator
デミアナが、ようやく顔を上げた。こちらの足もとを見て、口の端を少しだけ上げる。
# speaker: enemy
上ってきた人は、みんな最後の段で振り返るの。それから首をかしげる。吊り下がってないじゃない、って
# speaker: heroine
# emotion: shy
……それ、さっき下で言いました
-> quiz(1) ->
# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: enemy
    知ってたんですね。答えは、上じゃなくて、足の下
- else:
    # speaker: enemy
    答えは、上じゃなくて、足の下。まわりの地面のほうが、ずっと高くなってしまったの
}
# speaker: heroine
# emotion: surprised
足の下……。わたし、上にあると思って、一生懸命上ってきちゃった
# speaker: enemy
祖母は、ここを『階段の教会』って呼ぶの。それから、決まってこう始める
# speaker: narrator
デミアナの声が、ひとつ低くなった。ゆっくりで、節のついた話し方だった。
# speaker: enemy
むかし、カリフが総主教さまに言いました。信仰があれば山も動くと書いてあるなら、動かしてみせよ、と
# speaker: enemy
総主教さまは、この教会で三日のあいだ祈りました。三日目の朝、聖母さまが現れて、言いました
# speaker: enemy
市場へお行き。水がめを担いだ、片目の男をお探し
# speaker: narrator
そこで、デミアナの手が止まった。金の端が、風にめくれかけている。
# speaker: enemy
……続きは、あとで。どうせ旅の人は、最後にみんな『おとぎ話ね』って言うから
# speaker: narrator
金を押さえる指に、さっきまでなかった力が入っていた。
# speaker: narrator
押さえ終えると、デミアナは金と金の間に挟まっていた薄い紙を、膝の上の缶にしまった。
# speaker: narrator
缶の中には、同じ紙が何枚も重なっている。
# speaker: heroine
その紙、取っておくんですか
# speaker: enemy
祖母が、捨てさせないの。理由を聞いても、笑うだけ
# speaker: enemy
でもこの地区には、もっとすごい物置があったんですよ。……捨てられない紙の話、しましょうか
-> quiz(2) ->
# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: enemy
    そう。だから祈りの本と一緒に、子どもの書き取りまで残った
- else:
    # speaker: enemy
    神さまの名前が書いてあるかもしれない紙は、捨てられなかったの。帳簿も、子どもの書き取りも、一緒に
}
# speaker: enemy
祖母の缶も、たぶん同じ。理由を言わないのは、言わなくても分かると思ってるから
# speaker: narrator
デミアナは缶のふたを閉め、膝の上で一度だけ撫でた。
# speaker: enemy
書いた物を、捨てないでいるのも、信じることなのかもね
# speaker: narrator
{heroine_name}の手が、鞄の口で止まった。宿でもらった絵はがきが入っている所だった。
# speaker: heroine
……分かる気がします。わたしも、捨てられない紙を一枚、持ってるので
# speaker: enemy
じゃあ、祖母の仲間ね
# speaker: enemy
紙の話のついでに、もう一つ。その物置があったシナゴーグの、裏の話
-> quiz(3) ->
# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: enemy
    そう。一つの井戸に、二つの物語
- else:
    # speaker: enemy
    赤ちゃんのモーセと、マリアさま。一つの井戸に、二つの物語が重なってるの
}
# speaker: heroine
二つのお話が、一つの井戸に……。なんだか、おとぎ——
# speaker: narrator
# pause: 600
そこで、{heroine_name}は口を閉じた。デミアナの手が、止まっていた。
# speaker: heroine
# emotion: serious
……ううん。今の、なし
# speaker: heroine
ほんとうかどうかより、ずっと語られてきたことのほうが、すごいと思う。誰かが、誰かに、話し続けてきたんだよね
# speaker: narrator
デミアナは、しばらく{heroine_name}の顔を見ていた。それから、板に目を戻した。
# speaker: enemy
……言い直した人は、はじめて
{
- battle_score == 3:
    # speaker: enemy
    三つとも知ってたなんて。祖母に話したら、自分の出番がないって、すねるかも
- battle_score == 2:
    # speaker: enemy
    二つ。祖母の話を一度聞いたら、残りの一つもきっと忘れないわ
- else:
    # speaker: enemy
    いいの。知らない人に話すのが、いちばん楽しいから
}
# speaker: enemy
さっきの続き。片目の男は、皮をなめす職人で、シモンといいました
# speaker: enemy
シモンの言うとおり、みんなで三度、主よあわれみたまえ、と唱えた。すると、東のモカッタムの山が持ち上がった
# speaker: enemy
そして、シモンはいなくなった。……祖母の話は、ここで終わり
# speaker: narrator
デミアナは、息を一つ吸った。声が、もとの高さに戻っていた。
# speaker: enemy
わたしは、こう思うの。山を動かしたのは、市場で誰も気にとめない人だった。そこが好き
# speaker: enemy
聖画も同じ。金を貼った人の名前なんて、誰も覚えてない。でも、光ってるのは、ここ
# speaker: enemy
一枚だけ、見ていきますか。……息は、止めて
# speaker: narrator
# quiet: line
二人が息を止めると、デミアナは筆の先で金を一枚すくい、聖人の肩の後ろへ運んだ。
# speaker: narrator
# quiet: line
金は一度だけふるえて、それから、音もなく板に伏せた。
# speaker: heroine
# emotion: happy
……はあっ。止めてたの、忘れてた
# speaker: enemy
最初は、みんなそう
# speaker: narrator
デミアナは板を少し傾けて、光の具合を確かめた。金を待つ地は、まだ半分残っている。
# speaker: enemy
終わったら、店の奥に掛けておきます。売らないけど、見るのは、ただ
# speaker: heroine
# emotion: smile
譲ってもらえなかったけど……今の一枚は、ずっと覚えてると思います
# speaker: narrator
デミアナは返事の代わりに、缶から次の一枚を出した。
-> END

// ───── 会話（時点：地下鉄に初めて乗るとき。設計 6章の eg_cairo_trip_metro）。
// どこから乗っても、カイロで初めて地下鉄に乗る前に一度だけ（行き先は言わない）。中ほどの2両が女性専用（交通 B1、Wikivoyage）。
// 彼女が、女性専用の車両に乗るか、二人で一般の車両に乗るかを決める。「どっちでもいいよ」を選ぶと、彼女が自分の口ぐせに
// 気づいて、自分で決める。効果はない。出典は scenes/catalog.json。
=== eg_cairo_trip_metro ===
# scene: talk
# title: 真ん中の車両
# at: trip metro
# priority: -1
# when: not rides metro >= 1
# speaker: narrator
改札を抜けてホームに出ると、少し鉄の匂いがした。
# speaker: narrator
並ぶ人の列が、ホームの真ん中あたりだけ、女の人ばかりになっている。
# speaker: heroine
あ、ガイドブックに書いてあった。真ん中の二両は、女性専用なんだって
# speaker: heroine
# emotion: worried
……どうしよう。一緒の車両がいいかな。それとも
# speaker: narrator
言いかけて、{heroine_name}はこちらを見た。続きは言わずに、返事を待っている。
* [「一緒の車両にしよう」 # option: together]
    # speaker: heroine
    # emotion: smile
    うん。知らない駅で一人になるの、ちょっと心細かったし
    # speaker: narrator
    遠くで、電車の明かりが近づいてくる。二人は、端に近い扉の前に並んだ。
* [「女性専用のほうが、楽かもしれないよ」 # option: suggest_women]
    # speaker: heroine
    楽、かあ。……うん、そうかも。一回、乗ってみる
    # speaker: heroine
    降りたら、ホームの同じあたりで待ってるね
    # speaker: narrator
    {heroine_name}は小さく手を振って、真ん中の列の最後に並んだ。
* [「どっちでもいいよ」 # option: either]
    # speaker: heroine
    # emotion: teasing
    ふふ。それ、わたしがいつも言うやつ
    # speaker: narrator
    彼女は笑って、それから真ん中の列のほうを見た。
    # speaker: heroine
    じゃあ、わたしが決める。真ん中に乗ってみたい。中がどうなってるか、見てみたいの
    # speaker: heroine
    # emotion: smile
    降りたら、何があったか話すね
- -> END
