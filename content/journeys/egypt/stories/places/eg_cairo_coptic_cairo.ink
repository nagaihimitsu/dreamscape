INCLUDE modules.ink
-> DONE

// オールド・カイロのコプト地区（吊り下げ教会）の場所のファイル（2026-11-30 に作り直した。REWRITE_20261130 4章：型 2「彼女のしくじり、謝る」＋ 8「嫌われて残る」）。
// 観光案内・本筋（相手デミアナ）・地下鉄に初めて乗るときの会話。
// - 言い伝え（モカッタムの山）は「言い伝えとして」語り、論破しない（設計 0章の4）。続き（カリフの改宗など）は使わない（調査 main P2 の注）。
//   この場面では、言い伝えの結末を、彼女は聞けない。デミアナは彼女を下で待たせ、主人公にだけ結末を話す。
// - 聖画を値段で語らない。ゲニザの見つかった年・点数・聖画の古さ・柱の数は台詞に使わない。
// - 祈る人を笑いにしない。笑いは、金箔を追いかける冒頭だけに置く。

// ───── 観光案内。tourism/catalog.json の guideStoryId がこの knot を指す。
// クイズ1の答え（要塞の門の塔の上）を先に言わない。彼女の「上に答えがある気がする」は、クイズの後の
// デミアナの「上じゃなくて、足の下」で返す。黒い服の女性（ウンム・ミーナ）は、本筋で祈っている人。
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
入口へは、細い階段が一本、上へ続いている。
# speaker: narrator
上り口で、黒い服の年配の女性が胸の前で十字を切り、一段ずつ、ゆっくり上っていった。手に、細いろうそくを一本持っている。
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
// 場面の意図：
// - 出会い：彼女の感嘆の息で、デミアナの金箔が一枚飛ぶ。彼女は階段を三段駆け下りて追いかけ、人さし指で受け止めてしまう
//   （指に付いた金は、もう貼れない）。ここだけ笑い。指先の金は、場面の最後まで彼女の指に残る。
// - クイズ1（要塞の門の塔）で打ち解け、デミアナは父に言われた用事（金の色を中の古い聖画と見比べる）で一緒に中へ入る。
// - クイズ2（ノアの方舟の天井）で、彼女は見上げて口を開け、夢中で天井を撮りはじめる。その勢いのまま、デミアナが父の口まねで
//   モカッタムの言い伝えを語っている最中に、ろうそくの前で祈るウンム・ミーナへ携帯を向けてしまう。日本の携帯の消せないシャッターの音。
//   その直前、彼女は「おとぎ——」と言いかけて言い直し、デミアナに「言い直した人は、はじめて」と言われている（打ち解けた直後に、しくじる）。
//   ウンム・ミーナは祈りの途中で帰る。言い伝えは「片目の男をお探し」の先で止まる。
// - しくじり（型2）：彼女は最初に「顔は写ってない」と言い訳をしてしまい、「後ろ姿なら、いいの？」で気づく。写真を、ごみ箱からも消す。
//   謝り方は具体的に（「きれいだと思ったら、祈ってる人だってことを忘れてました」）。
// - 取り返せない所（型8）：追いかけて謝ることは止められる（謝られたら、あの人は許すしかなくなる）。明日の朝また来られるかは、
//   約束できない。言い伝えの続きは、彼女には話してもらえない。
// - クイズ3（ゲニザ）は、デミアナが自分から始める。捨てられなかった紙が、今は外国で知らない人に読まれている。「すごいことだと思う」
//   とだけ言い、その先は言わない（説教にしない）。彼女は、撮っていたデミアナの手の写真を、初めて「消したほうがいいですか」と聞く。
//   「手だけなら、いい。顔は、だめ」。
// - 結末の形：デミアナは主人公にだけシモンの話の結末を話し、「あの子に話すかどうかは、あなたが決めて」と言う。選択で、主人公が
//   話す・話さない・ごまかす。どれでも、彼女はデミアナの声では聞けなかった（代償は消えない）。
// - 謎として残すもの：ウンム・ミーナは毎朝、誰のために来るのか（息子さん、とだけ）。
=== eg_cairo_main_coptic_cairo_battle ===
# scene: battle
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
二十九段。最後の段で、{heroine_name}は振り返って、肩で一つ息をした。
# speaker: narrator
入口の脇の、日の当たる壁ぎわに、低い腰掛けが一つ。若い女性が膝に板をのせ、身をかがめている。
# speaker: narrator
板に描かれた聖人の後ろで、地の半分だけが、金色に光っていた。
# speaker: heroine
# emotion: surprised
わあ……
# speaker: narrator
感嘆の息が、まっすぐ板にかかった。
# speaker: narrator
金の一枚が、ふわりと浮いた。日の光の中を、ひらひらと階段の下へ舞っていく。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
あっ、待って……！
# speaker: narrator
# se: footsteps_run
{heroine_name}は両手を伸ばして金を追った。一段下り、二段下り、三段目で、指先がやっと追いついた。
# speaker: narrator
金は、人さし指の腹に、ぺたりと貼りついた。
# speaker: eg_demiana
# unnamed
……動かないで
# speaker: narrator
若い女性は、板を膝にのせたまま言った。顔は上げない。
# speaker: eg_demiana
# unnamed
指に付いた金は、もう貼れません。そのまま持っていって
# speaker: heroine
# reaction: heroine,worried,sweat
ご、ごめんなさい。弁償します、あの……
# speaker: enemy
# cutin: name
いいの。息は、横に向けてください。金は、ため息でも飛ぶので
# speaker: enemy
デミアナです。下の路地の、聖画の店の娘。父が描いて、金はわたしが貼る。父が戻るまでに
# speaker: narrator
デミアナが、ようやく顔を上げた。{heroine_name}の金色の指先を見て、口の端を少しだけ上げる。
# speaker: enemy
上ってきた人は、みんな最後の段で振り返るの。それから首をかしげる。吊り下がってないじゃない、って
# speaker: heroine
# emotion: shy
……それ、さっき下で言いました
-> quiz(1) ->
# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: enemy
    # reaction: enemy,surprised
    そう。答えは、上じゃなくて、足の下。……当てた人、今週は二人目
- else:
    # speaker: enemy
    答えは、上じゃなくて、足の下。ローマの時代の、要塞の門の塔
}
# speaker: enemy
まわりの地面のほうが、ずっと高くなってしまったの。だから、今は吊り下がって見えない
# speaker: heroine
# emotion: surprised
足の下……。わたし、上に答えがあると思って、一生懸命上ってきちゃった
# speaker: narrator
デミアナは金の箱のふたを閉めて、板を胸に抱えて立ち上がった。
# speaker: enemy
中を見るなら、一緒に。父に言われてるの。金の色を、中の古い聖画と見比べてこいって
# speaker: enemy
それと、入ったら、上を見て
# speaker: narrator
扉をくぐると、外の光が、すっと遠のいた。
# speaker: narrator
燭台の火が、あちこちで小さく揺れている。木の仕切りの向こうに、古い聖画が並んでいた。
# speaker: narrator
{heroine_name}は言われたとおり、上を見た。見上げたまま、口が開いた。
# speaker: narrator
木の天井が、ゆるい弧を描いて、両側へ下りていく。板と板の継ぎ目が、肋骨のように並んでいた。
# speaker: enemy
……この天井、何に似せて造ったと思う？
-> quiz(2) ->
# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: enemy
    そう。ノアの方舟。洪水を渡る舟の、おなかの中
    # speaker: heroine
    # emotion: happy
    やっぱり……。外は町なのに、ここだけ、水の上みたい
- else:
    # speaker: enemy
    ノアの方舟よ。洪水を渡る舟の、おなかの中に、わたしたちはいるの
    # speaker: heroine
    # emotion: happy
    舟の中……。外は町なのに、ここだけ、水の上みたい
}
# speaker: narrator
{heroine_name}は携帯を出して、天井を一枚撮った。もう一枚。少し向きを変えて、もう一枚。
# speaker: narrator
デミアナは古い聖画の前に立ち、自分の板を、その横にかざした。金と金を見比べる目は、真剣だった。
# speaker: enemy
父はね、筆を洗いながら、この教会の話をするの。いつも同じ節で
# speaker: narrator
デミアナの声が、ひとつ低くなった。ゆっくりで、節のついた話し方。父親の口まねらしい。
# speaker: enemy
むかし、カリフが総主教さまに言いました。信仰があれば山も動くと書いてあるなら、動かしてみせよ、と
# speaker: enemy
総主教さまは、三日のあいだ祈りました。三日目の朝、この教会で、聖母さまが現れて、言いました
# speaker: enemy
市場へお行き。水がめを担いだ、片目の男をお探し
# speaker: heroine
# emotion: smile
片目の、水がめの人……。なんだか、おとぎ——
# speaker: narrator
# pause: 600
そこで、{heroine_name}は口を閉じた。デミアナの手が、板の上で止まっていた。
# speaker: heroine
# emotion: serious
……ううん。今の、なし
# speaker: heroine
ほんとうかどうかより、ずっと話し続けられてきたことのほうが、すごいと思う。お父さんも、そのまたお父さんも
# speaker: narrator
デミアナは、しばらく{heroine_name}の顔を見ていた。
# speaker: enemy
……言い直した人は、はじめて
# speaker: enemy
それでね、総主教さまは、市場で——
# speaker: narrator
そのとき、{heroine_name}の目が、別の所で止まった。
# speaker: narrator
奥の聖画の前に、黒い服の年配の女性がひざまずいていた。階段を一段ずつ上っていった、あの人だった。
# speaker: narrator
ろうそくの火が、女性の横顔と、聖画の金を、同じ色に照らしている。
# speaker: narrator
{heroine_name}の携帯が、そちらを向いた。
# speaker: narrator
# pause: 600
# shake: window
カシャ。
# speaker: narrator
日本で買った携帯の、消せないシャッターの音が、舟の腹の中に響いた。
# speaker: narrator
女性の肩が、びくりと跳ねた。
# speaker: narrator
女性は黒い布で顔の横を覆い、祈りの途中のまま立ち上がった。燭台に、火のついたろうそくを一本残して。
# speaker: narrator
こちらを見ないまま、扉の外へ出ていった。
# speaker: enemy
……消して
# speaker: heroine
# emotion: worried
あ……顔は、写ってないです。後ろ姿で、ろうそくが、きれいで——
# speaker: enemy
後ろ姿なら、いいの？
# speaker: narrator
デミアナの声は、大きくなかった。けれど、天井の舟の腹に、はっきり響いた。
# speaker: narrator
# pause: 600
{heroine_name}の口が、言い訳の続きの形のまま、止まった。
# speaker: heroine
# emotion: serious
……よくないです
# speaker: narrator
彼女はデミアナに画面を向けたまま、写真を消した。それから、ごみ箱を開いて、そこからも消した。
# speaker: narrator
何も残っていない画面を、デミアナに見せた。
# speaker: heroine
ごめんなさい。わたし、きれいだと思ったら、あの人が祈ってる人だってことを、忘れてました
# speaker: enemy
ウンム・ミーナ。毎朝、来るの。息子さんのために
# speaker: narrator
デミアナは、それ以上は言わなかった。燭台に残ったろうそくを、しばらく見ていた。
# speaker: heroine
追いかけて、謝ってきます
# speaker: enemy
やめて
# speaker: enemy
あの人は、日本語も英語も分からない。あなたが頭を下げたら、あの人は笑って、いいのよ、って言うしかなくなる
# speaker: enemy
それは、あの人の朝の仕事じゃない
# speaker: narrator
{heroine_name}は、扉のほうへ向けかけた足を止めた。こちらを見た。
* [「デミアナさんの言うとおりかもしれない」 # option: coptic_she_is_right]
    # speaker: heroine
    # emotion: serious
    うん。……今行っても、あの人を困らせるだけだよね
    # speaker: heroine
    でも、それでも、謝りたいの。いつか、あの人が困らない形で
* [「謝りたいなら、一緒に考える」 # option: coptic_think_together]
    # speaker: heroine
    # emotion: serious
    ……ありがとう。でも、今すぐじゃないね。今行ったら、デミアナさんの言うとおりになる
    # speaker: heroine
    いつか、あの人が困らない形で、謝りたい
* [何も言わずに、彼女の隣に立つ # option: coptic_stand_by]
    # speaker: narrator
    {heroine_name}は、しばらく扉を見ていた。それから、デミアナに向き直った。
    # speaker: heroine
    # emotion: serious
    ……分かりました。今は、追いかけません。でも、いつか、謝りたいです
-
# speaker: enemy
明日の朝も、あの人は来る。あなたは、来られる？
# speaker: narrator
# pause: 800
答えは出なかった。明日の朝、自分がどこにいるか、{heroine_name}には約束できなかった。
# speaker: enemy
……外に出ましょう。金が乾く
# speaker: narrator
外の踊り場には、風が出ていた。デミアナは腰掛けに戻り、板を膝にのせた。金の箱のふたを開けると、薄い一枚が、もう震えている。
# speaker: narrator
{heroine_name}は、黙ってデミアナの風上に回った。上着の前を広げて、風をさえぎる。
# speaker: enemy
……そこに立つなら、息は横
# speaker: heroine
はい
# speaker: narrator
# quiet: scene
しばらく、誰も話さなかった。筆の先で、金が一枚、また一枚、板に伏せられていった。
# speaker: narrator
{heroine_name}は、自分の人さし指を見た。さっきの金が、まだ貼りついたまま光っている。
# speaker: narrator
先に口を開いたのは、デミアナだった。板から目を上げずに。
# speaker: enemy
この先の、シナゴーグにね。何百年も、紙を一枚も捨てなかった物置があったの
-> quiz(3) ->
# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: enemy
    そう。神さまの名前が書いてあるかもしれない紙は、捨てられなかった。祈りの本も、帳簿も、子どもの書き取りも、全部
- else:
    # speaker: enemy
    神さまの名前が書いてあるかもしれない紙は、捨てられなかったの。だから、祈りの本も、帳簿も、子どもの書き取りも、全部残った
}
# speaker: enemy
今は、イギリスの大学や、世界の図書館に散らばってる。誰かの手紙も、商人の帳簿も、外国の人が読んで、たくさんのことが分かった
# speaker: enemy
すごいことだと思う。本当に
# speaker: narrator
筆が、少しのあいだ止まって、また動きだした。デミアナは、それ以上は言わなかった。
# speaker: narrator
{heroine_name}は答えなかった。上着を広げた腕が、少し下がって、また上がった。
# speaker: narrator
しばらくして、彼女は片手で携帯を出した。さっき撮った天井の写真を、一枚ずつ送っていく。三枚目で、指が止まった。
# speaker: narrator
天井の舟の端に、聖画の横へ板をかざす、デミアナの手が写っていた。
# speaker: heroine
# emotion: serious
デミアナさん。これ……手が、写ってます。消したほうが、いいですか
# speaker: narrator
デミアナは画面を見た。長いあいだ見てから、言った。
# speaker: enemy
……手だけなら、いい。顔は、だめ
# speaker: heroine
はい。顔は、撮りません
{
- battle_score == 3:
    # speaker: enemy
    三つとも、当たり。父が帰ったら、天井を当てた人がいたって言っておく
- battle_score == 2:
    # speaker: enemy
    二つ、当たり。天井を見上げてたときの顔は、いい顔だった
- else:
    # speaker: enemy
    外れのほうが、多かった。父の話は、問題より長いの。いつも
}
# speaker: narrator
デミアナは、金の箱から次の一枚を出した。
# speaker: heroine
あの……さっきのお話の続き。片目の男の人は、どうなったんですか
# speaker: narrator
デミアナの筆が、金の上で止まった。
# speaker: enemy
あなたには、今日は、しない
# speaker: heroine
# emotion: worried
……はい
# speaker: enemy
下で待っていて。……この人に、用があるの
# speaker: narrator
デミアナは筆の先で、こちらを指した。{heroine_name}は一度だけこちらを見て、うなずき、一人で階段を下りていった。
# speaker: narrator
足音が遠くなるのを待ってから、デミアナは、さっきの低い節で話しだした。
# speaker: enemy
片目の男は、皮をなめす職人で、シモンといいました
# speaker: enemy
シモンの言うとおり、みんなで三度、主よあわれみたまえ、と唱えた。すると、東のモカッタムの山が持ち上がった
# speaker: enemy
そして、シモンはいなくなった。……父の話は、ここで終わり
# speaker: narrator
デミアナの声が、もとの高さに戻った。
# speaker: enemy
わたしは、こう思うの。山を動かしたのは、市場で誰も気にとめない人だった。そこが好き
# speaker: enemy
あの子に話すかどうかは、あなたが決めて。わたしからは、今日は話さない
# speaker: narrator
デミアナは、金の箱から次の一枚を出した。
# speaker: narrator
二十九段を下りると、{heroine_name}は上り口の脇で、人さし指の金を見ていた。
# speaker: heroine
# emotion: worried
……何の用だったの？
* [聞いた話を、そのまま話す # option: coptic_tell_legend]
    # speaker: narrator
    {heroine_name}は、黙って最後まで聞いた。シモンがいなくなった所で、小さく息をついた。
    # speaker: heroine
    # emotion: serious
    市場で、誰も気にとめない人……
    # speaker: heroine
    デミアナさんの声で、聞きたかったな。……自分のせいだけど
* [「いつか、デミアナさんから聞いて」と言う # option: coptic_keep_legend]
    # speaker: heroine
    # emotion: serious
    ……うん。そうする。わたしが聞いていいって、思ってもらえたら
    # speaker: narrator
    彼女は階段の上を見上げた。デミアナの姿は、壁の陰になって見えなかった。
* [何も言わずに、首を振る # option: coptic_shake_head]
    # speaker: heroine
    ……そっか。秘密なんだね
    # speaker: narrator
    彼女は少し笑おうとして、うまくいかなかった。
-
# speaker: narrator
最後に、彼女は人さし指の金を見た。拭こうとして、やめた。
# speaker: heroine
# emotion: serious
明日の朝、あの人、どのくらい早く来るんだろう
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
    決めた。真ん中に乗ってみたい。中がどうなってるか、見てみたいの
    # speaker: heroine
    # emotion: smile
    降りたら、何があったか話すね
- -> END
