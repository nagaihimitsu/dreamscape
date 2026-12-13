INCLUDE modules.ink
-> DONE

// オールド・カイロのコプト地区（吊り下げ教会）の場所のファイル（2026-11-30 に作り直した。REWRITE_20261130 4章：型 2「彼女のしくじり、謝る」＋ 8「嫌われて残る」）。
// 観光案内・本筋（相手デミアナ）・地下鉄に初めて乗るときの会話。
// - 言い伝え（モカッタムの山）は「言い伝えとして」語り、論破しない（設計 0章の4）。続き（カリフの改宗など）は使わない（調査 main P2 の注）。
//   この場面では、言い伝えの結末を、彼女は聞けない。デミアナは彼女を下で待たせ、主人公にだけ結末を話す。
// - 聖画を値段で語らない。ゲニザの見つかった年・点数・聖画の古さ・柱の数は台詞に使わない。
// - 祈る人を笑いにしない。笑いは、金箔を追いかける冒頭だけに置く。

::: observation cairo_coptic_cairo
name: オールド・カイロのコプト地区
description: 吊り下げ教会の階段の上で、若い女性が聖画に金を貼っている。
image_asset: eg_img_cairo_coptic_cairo
clues: eg_obs_cairo_coptic_cairo_bell_towers eg_obs_cairo_coptic_cairo_stairs eg_obs_cairo_coptic_cairo_raised_church
:::

::: clue eg_obs_cairo_coptic_cairo_bell_towers
observation: cairo_coptic_cairo
kind: hotspot
title: 二つの鐘楼
description: 鐘楼が二つ並ぶ正面は19世紀のもの。通りの鉄の門をくぐり、狭い中庭の先に見える。
:::

::: clue eg_obs_cairo_coptic_cairo_stairs
observation: cairo_coptic_cairo
kind: hotspot
title: 入口へ上る階段
description: 教会へは29段の階段を上る。昔の旅人は「階段の教会」と呼んだ。
:::

::: clue eg_obs_cairo_coptic_cairo_raised_church
observation: cairo_coptic_cairo
kind: hotspot
title: 高い所の教会
description: 吊り下げ教会の名は、ローマの要塞バビロンの門の上に建ち、身廊が通路の上に架かっていることから。
:::

// ───── 観光案内。
// クイズ1の答え（要塞の門の塔の上）を先に言わない。彼女の「上に答えがある気がする」は、クイズの後の
// デミアナの「上じゃなくて、足の下」で返す。黒い服の女性（ウンム・ミーナ）は、本筋で祈っている人。
=== eg_cairo_coptic_cairo_guide ===
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
とがった石のアーチの下で、鉄の門が半分だけ開いていた。
# speaker: narrator
くぐると、狭い中庭。その先に、鐘楼を二つ並べた白い正面が見える。
# speaker: heroine
# voice: eg_cairo_coptic_cairo_guide_001
ここが、吊り下げ教会……
# speaker: narrator
# photo: eg_album_c326 # photo_caption: 見上げて、左右を見て、もう一度
{heroine_name}は正面を見上げ、左右を見て、もう一度見上げた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_coptic_cairo_guide_002
どこも吊り下がってないね。ちゃんと地面に建ってるように見えるけど
# speaker: narrator
入口へは、細い階段が一本、上へ続いている。
# speaker: narrator
上り口で、黒い服の年配の女性が胸の前で十字を切り、一段ずつ、ゆっくり上っていった。手に、細いろうそくを一本持っている。
# speaker: narrator
{heroine_name}は、声を落とした。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_coptic_cairo_guide_003
祈りに来る人の場所なんだね。……静かに行こう
# speaker: narrator
女性が上りきるのを待ってから、二人も一段目に足をかけた。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_coptic_cairo_guide_004
数えながら上ってもいい？　名前の謎、上に答えがある気がする
->->

// ───── 本筋。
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
// - しくじりの後、彼女はすぐ外で待たされる（GEM と同じ「手伝いを申し出る」拍は置かない。「息は横」はこの場面だけ）。
// - クイズ3（ゲニザ）は、残った主人公に、デミアナがろうそくの前で自分から始める。こぼれたろうの粒を捨てずに拾いながら
//   「書いた物を、捨てないでいるのも、信じることなのかもね」。説教は重ねない。
// - 下の段で待つ彼女は、白い帆の舟を膝にのせている（2026-12-07 に絵はがきから替えた）。自分から階段を半分上り、写っていたデミアナの手の写真を
//   「消したほうがいいですか」と聞く。「手だけなら、いい。顔は、だめ」。
// - 結末の形：デミアナは主人公にだけシモンの話の結末を話し、「あの子に話すかどうかは、あなたが決めて」と言う。選択で、主人公が
//   話す・話さない・ごまかす。どれでも、彼女はデミアナの声では聞けなかった（代償は消えない）。
// - 謎として残すもの：ウンム・ミーナは毎朝、誰のために来るのか（息子さん、とだけ）。
=== eg_cairo_main_coptic_cairo_battle ===
# scene
# title: 消した一枚
# on_done: count cairo_stories
# person: eg_demiana
# observe: cairo_coptic_cairo
-> eg_cairo_coptic_cairo_guide ->
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
二十九段。最後の段で、{heroine_name}は振り返って、肩で一つ息をした。
# speaker: narrator
入口の脇の、日の当たる壁ぎわに、低い腰掛けが一つ。若い女性が膝に板をのせ、身をかがめている。
# speaker: narrator
# photo: eg_album_c328 # photo_caption: 地の半分だけ金色の聖画
板に描かれた聖人の後ろで、地の半分だけが、金色に光っていた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_coptic_cairo_battle_014
わあ……
# speaker: narrator
感嘆の息が、まっすぐ板にかかった。
# speaker: narrator
# photo: eg_album_c329 # photo_caption: 階段の下へ舞う金
金の一枚が、ふわりと浮いた。日の光の中を、ひらひらと階段の下へ舞っていく。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_main_coptic_cairo_battle_015
あっ、待って……！
# speaker: narrator
# se: footsteps_run
{heroine_name}は両手を伸ばして金を追った。一段下り、二段下り、三段目で、指先がやっと追いついた。
# speaker: narrator
# photo: eg_album_c330 # photo_caption: 人さし指の腹に、ぺたり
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
# voice: eg_cairo_main_coptic_cairo_battle_016
ご、ごめんなさい。弁償します、あの……
# speaker: eg_demiana
# introduce: eg_demiana
いいの。息は、横に向けてください。金は、ため息でも飛ぶので
# speaker: eg_demiana
デミアナです。下の路地の、聖画の店の娘。父が描いて、金はわたしが貼る。父が戻るまでに
# speaker: narrator
# photo: eg_album_c331 # photo_caption: 金色の指先に、口の端
デミアナが、ようやく顔を上げた。{heroine_name}の金色の指先を見て、口の端を少しだけ上げる。
# speaker: eg_demiana
上ってきた人は、みんな最後の段で振り返るの。それから首をかしげる。吊り下がってないじゃない、って
# speaker: heroine
# emotion: shy
# voice: eg_cairo_main_coptic_cairo_battle_005
……それ、さっき下で言いました

::: quiz eg_cairo_coptic_hanging_on
difficulty: easy
question: 「いま、29段を上ってきましたね」と若い女性が言います。吊り下げ教会は、実は何の上に建っているのでしょう？
answer: 昔の川床に深く打ち込まれた木の杭。
answer: バビロンと呼ばれるローマの要塞の、門の塔。
answer: 砂に埋もれた、もっと古い教会の屋根。
correct: 2
hint: この地区には、教会より古い、ローマの時代の石の壁が、いまも地面から顔を出している。
right: 吊り下げ教会は、ローマ時代の要塞「バビロン」の門の塔の上に建ち、身廊が通路の上に架かっています。29段の階段から、昔の旅人は「階段の教会」とも呼びました。ローマ時代から地面が高くなったので、塔の多くは土に埋まり、今は「吊り下がって」いるようには見えにくくなっています。エジプトの「バビロン」の名は、前6世紀にペルシア人が築いた砦の集落がそう呼ばれたことに始まります。
wrong: 教会が乗っているのは杭や古い教会ではなく、ローマ時代の要塞「バビロン」の門の塔です。身廊が通路の上に架かっているので「吊り下げ」と呼ばれます。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    # reaction: enemy,surprised
    そう。答えは、上じゃなくて、足の下。……当てた人、今週は二人目
- else:
    # speaker: eg_demiana
    答えは、上じゃなくて、足の下。ローマの時代の、要塞の門の塔
}
# speaker: eg_demiana
まわりの地面のほうが、ずっと高くなってしまったの。だから、今は吊り下がって見えない
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_coptic_cairo_battle_017
足の下……。わたし、上に答えがあると思って、一生懸命上ってきちゃった
# speaker: narrator
デミアナは金の箱のふたを閉めて、板を胸に抱えて立ち上がった。
# speaker: eg_demiana
中を見るなら、一緒に。父に言われてるの。金の色を、中の古い聖画と見比べてこいって
# speaker: eg_demiana
それと、入ったら、上を見て
# speaker: narrator
扉をくぐると、外の光が、すっと遠のいた。
# speaker: narrator
燭台の火が、あちこちで小さく揺れている。木の仕切りの向こうに、古い聖画が並んでいた。
# speaker: narrator
{heroine_name}は言われたとおり、上を見た。見上げたまま、口が開いた。
# speaker: narrator
# photo: eg_album_c333 # photo_caption: 肋骨のような天井
木の天井が、ゆるい弧を描いて、両側へ下りていく。板と板の継ぎ目が、肋骨のように並んでいた。
# speaker: eg_demiana
……この天井、何に似せて造ったと思う？

::: quiz eg_cairo_coptic_ark_ceiling
difficulty: easy
question: 「上を見て」と彼女が静かに言います。「この木の天井は、あるものに似せて造られたの」。何に似せて造られたのでしょう？
answer: ノアの方舟。洪水の物語に出てくる大きな舟。
answer: 砂漠の夜空。暗く、果てしない。
answer: テントの内側。砂漠の旅人が使ったような。
correct: 1
hint: 天井の板は、ゆるい弧を描いて、両側へ下りていく。その形を、上下さかさまにして思い浮かべて。
right: 観光考古省の案内によれば、吊り下げ教会の木の天井は、ノアの方舟に似せて造られました。人々を乗せて洪水を渡った舟の腹の中で、人々が祈っていることになります。
wrong: 天井は夜空でも、テントの内側でもありません。観光考古省の案内では、吊り下げ教会の木の天井は、ノアの方舟に似せて造られた、とされています。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    そう。ノアの方舟。洪水を渡る舟の、おなかの中
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_main_coptic_cairo_battle_018
    やっぱり……。外は町なのに、ここだけ、水の上みたい
- else:
    # speaker: eg_demiana
    ノアの方舟よ。洪水を渡る舟の、おなかの中に、わたしたちはいるの
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_main_coptic_cairo_battle_019
    舟の中……。外は町なのに、ここだけ、水の上みたい
}
# speaker: narrator
# photo: eg_album_c334 # photo_caption: 方舟の天井を、もう一枚
{heroine_name}は携帯を出して、天井を一枚撮った。もう一枚。少し向きを変えて、もう一枚。
# speaker: narrator
# photo: eg_album_c335 # photo_caption: 金と金を見比べる
デミアナは古い聖画の前に立ち、自分の板を、その横にかざした。金と金を見比べる目は、真剣だった。
# speaker: eg_demiana
父はね、筆を洗いながら、この教会の話をするの。いつも同じ節で
# speaker: narrator
デミアナの声が、ひとつ低くなった。ゆっくりで、節のついた話し方。父親の口まねらしい。
# speaker: eg_demiana
むかし、カリフが総主教さまに言いました。信仰があれば山も動くと書いてあるなら、動かしてみせよ、と
# speaker: eg_demiana
総主教さまは、三日のあいだ祈りました。三日目の朝、この教会で、聖母さまが現れて、言いました
# speaker: eg_demiana
市場へお行き。水がめを担いだ、片目の男をお探し
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_coptic_cairo_battle_020
片目の、水がめの人……。なんだか、おとぎ——
# speaker: narrator
# pause: 600
# photo: eg_album_c336 # photo_caption: 言い直した人は、はじめて
そこで、{heroine_name}は口を閉じた。デミアナの手が、板の上で止まっていた。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_coptic_cairo_battle_010
……ううん。今の、なし
# speaker: heroine
# voice: eg_cairo_main_coptic_cairo_battle_021
ほんとうかどうかより、ずっと話し続けられてきたことのほうが、すごいと思う。お父さんも、そのまたお父さんも
# speaker: narrator
デミアナは、しばらく{heroine_name}の顔を見ていた。
# speaker: eg_demiana
……言い直した人は、はじめて
# speaker: eg_demiana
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
# photo: eg_album_c337 # photo_caption: 燭台に残された一本
女性は黒い布で顔の横を覆い、祈りの途中のまま立ち上がった。燭台に、火のついたろうそくを一本残して。
# speaker: narrator
こちらを見ないまま、扉の外へ出ていった。
# speaker: eg_demiana
……消して
# speaker: heroine
# emotion: worried
# voice: eg_cairo_main_coptic_cairo_battle_022
あ……顔は、写ってないです。後ろ姿で、ろうそくが、きれいで——
# speaker: eg_demiana
後ろ姿なら、いいの？
# speaker: narrator
デミアナの声は、大きくなかった。けれど、天井の舟の腹に、はっきり響いた。
# speaker: narrator
# pause: 600
{heroine_name}の口が、言い訳の続きの形のまま、止まった。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_coptic_cairo_battle_023
……よくないです
# speaker: narrator
# photo: eg_album_c338 # photo_caption: ごみ箱からも消す
彼女はデミアナに画面を向けたまま、写真を消した。それから、ごみ箱を開いて、そこからも消した。
# speaker: narrator
何も残っていない画面を、デミアナに見せた。
# speaker: heroine
# voice: eg_cairo_main_coptic_cairo_battle_024
ごめんなさい。わたし、きれいだと思ったら、あの人が祈ってる人だってことを、忘れてました
# speaker: eg_demiana
ウンム・ミーナ。毎朝、来るの。息子さんのために
# speaker: narrator
デミアナは、それ以上は言わなかった。燭台に残ったろうそくを、しばらく見ていた。
# speaker: heroine
# voice: eg_cairo_main_coptic_cairo_battle_025
追いかけて、謝ってきます
# speaker: eg_demiana
やめて
# speaker: eg_demiana
あの人は、日本語も英語も分からない。あなたが頭を下げたら、あの人は笑って、いいのよ、って言うしかなくなる
# speaker: eg_demiana
それは、あの人の朝の仕事じゃない
# speaker: narrator
{heroine_name}は、扉のほうへ向けかけた足を止めた。こちらを見た。
* [「デミアナさんの言うとおりかもしれない」 # option: coptic_she_is_right]
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_coptic_cairo_battle_026
    うん。……今行っても、あの人を困らせるだけだよね
    # speaker: heroine
    # voice: eg_cairo_main_coptic_cairo_battle_027
    でも、それでも、謝りたいの。いつか、あの人が困らない形で
* [「謝りたいなら、一緒に考える」 # option: coptic_think_together]
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_coptic_cairo_battle_028
    ……ありがとう。でも、今すぐじゃないね。今行ったら、デミアナさんの言うとおりになる
    # speaker: heroine
    # voice: eg_cairo_main_coptic_cairo_battle_029
    いつか、あの人が困らない形で、謝りたい
* [何も言わずに、彼女の隣に立つ # option: coptic_stand_by]
    # speaker: narrator
    {heroine_name}は、しばらく扉を見ていた。それから、デミアナに向き直った。
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_coptic_cairo_battle_030
    ……分かりました。今は、追いかけません。でも、いつか、謝りたいです
-
# speaker: eg_demiana
明日の朝も、あの人は来る。あなたは、来られる？
# speaker: narrator
# pause: 800
答えは出なかった。明日の朝、自分がどこにいるか、{heroine_name}には約束できなかった。
# speaker: eg_demiana
……外で、待っていて。ここは、今は、あの人の場所だから
# speaker: narrator
{heroine_name}は、一度だけこちらを見た。それから、うなずいて、一人で扉の外へ出ていった。
# speaker: narrator
デミアナは燭台の前へ行き、ウンム・ミーナの残していったろうそくを、傾かないように砂に差し直した。こちらには、出ていけとは言わなかった。
# speaker: narrator
# quiet: scene
しばらく、誰も話さなかった。ろうそくの火が、舟の腹の天井に、小さな影を揺らしていた。
# speaker: narrator
先に口を開いたのは、デミアナだった。火から目を上げずに。
# speaker: eg_demiana
この先の、シナゴーグにね。何百年も、紙を一枚も捨てなかった物置があったの

::: quiz eg_cairo_coptic_geniza
difficulty: medium
question: 「この近くのシナゴーグに、誰も紙を一枚も捨てなかった物置があったの」と彼女は顔を上げずに言います。古い書き物が、何世紀もそこにしまわれていたのはなぜでしょう？
answer: ラビたちが町からお金をもらって、税の書類をすべて保管していた。
answer: その乾いた部屋は、戦争の間、お金や金を隠すのに使われた。
answer: 神の名が書かれているかもしれない紙は、捨てられなかった。
correct: 3
hint: しまわれていたのは、祈りの本だけではなかった。大事にされたのは、紙の値打ちではなかった。
right: 近くのベン・エズラ・シナゴーグの物置（ゲニザ）は、神の名が書かれているかもしれない古い書き物をしまう場所でした。捨てることができなかったので、祈りの本も、商人の帳簿も、手紙も、子どもの練習帳も、850年分積み重なりました。いまは約40万点がケンブリッジ大学にあり、中にはイタリアより早い複式簿記の帳簿もありました。
wrong: 町がお金を払ったのでも、隠し場所だったのでもありません。神の名が書かれているかもしれない書き物は、捨てることができなかった。だから祈りの本も、商人の帳簿も、手紙も、子どもの練習帳も、850年分ここに積み重なりました。
:::

# background: eg_bg_cairo_coptic_cairo
{ quiz_correct:
    # speaker: eg_demiana
    そう。神さまの名前が書いてあるかもしれない紙は、捨てられなかった。祈りの本も、帳簿も、子どもの書き取りも、全部
- else:
    # speaker: eg_demiana
    神さまの名前が書いてあるかもしれない紙は、捨てられなかったの。だから、祈りの本も、帳簿も、子どもの書き取りも、全部残った
}
# speaker: eg_demiana
今は、イギリスの大学や、世界の図書館に散らばってる
# speaker: eg_demiana
誰かの手紙も、商人の帳簿も、外国の人が読んで、たくさんのことが分かった
# speaker: narrator
デミアナは、燭台の下にこぼれたろうの粒を、指で一つずつ拾った。捨てずに、手のひらに集めていく。
# speaker: eg_demiana
書いた物を、捨てないでいるのも、信じることなのかもね
{
- quiz_score == 3:
    # speaker: eg_demiana
    三つとも、当たり。父が帰ったら、天井を当てた人がいたって言っておく
- quiz_score == 2:
    # speaker: eg_demiana
    二つ、当たり。天井を見上げてたときのあの子の顔は、いい顔だった
- else:
    # speaker: eg_demiana
    外れのほうが、多かった。父の話は、問題より長いの。いつも
}
# speaker: narrator
デミアナは、手のひらのろうの粒を燭台の脇に置いた。それから、さっきの低い節で話しだした。
# speaker: eg_demiana
片目の男は、皮をなめす職人で、シモンといいました
# speaker: eg_demiana
シモンの言うとおり、みんなで三度、主よあわれみたまえ、と唱えた。すると、東のモカッタムの山が持ち上がった
# speaker: eg_demiana
そして、シモンはいなくなった。……父の話は、ここで終わり
# speaker: narrator
デミアナの声が、もとの高さに戻った。
# speaker: eg_demiana
わたしは、こう思うの。山を動かしたのは、市場で誰も気にとめない人だった。そこが好き
# speaker: eg_demiana
あの子に話すかどうかは、あなたが決めて。わたしからは、今日は話さない
# speaker: narrator
外の踊り場に出ると、{heroine_name}の姿はなかった。後から出てきたデミアナは、黙って腰掛けに戻り、板を膝にのせた。
# speaker: narrator
# photo: eg_album_c342 # photo_caption: いちばん下の段で、膝に舟
二十九段の、いちばん下の段に、彼女は座っていた。膝の上に、白い帆の舟をのせて。帆の綱に指先の金が付かないように、少し浮かせて持っている。
# speaker: narrator
こちらに気づくと、{heroine_name}は携帯を出して、画面を見せた。天井の写真の端に、聖画の横へ板をかざす、デミアナの手が写っていた。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_coptic_cairo_battle_031
これ……手が、写ってたの。聞いてくる
# speaker: narrator
# photo: eg_album_c343 # photo_caption: 階段の半ばで掲げた携帯
返事を待たずに、彼女は立ち上がって、階段を上りはじめた。半分まで上った所で止まり、踊り場のデミアナに向かって、携帯を掲げた。
# speaker: heroine
# voice: eg_cairo_main_coptic_cairo_battle_032
デミアナさん。これ、手が写ってます。消したほうが、いいですか
# speaker: narrator
踊り場の上で、デミアナが画面を見下ろした。長いあいだ見てから、言った。
# speaker: eg_demiana
……手だけなら、いい。顔は、だめ
# speaker: heroine
# voice: eg_cairo_main_coptic_cairo_battle_033
はい。顔は、撮りません
# speaker: narrator
{heroine_name}は階段を下りてきた。それから、こちらの顔を見上げた。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_main_coptic_cairo_battle_034
……中で、何を話してたの？
* [聞いた話を、そのまま話す # option: coptic_tell_legend]
    # speaker: narrator
    {heroine_name}は、黙って最後まで聞いた。シモンがいなくなった所で、小さく息をついた。
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_coptic_cairo_battle_035
    市場で、誰も気にとめない人……
    # speaker: heroine
    # voice: eg_cairo_main_coptic_cairo_battle_036
    デミアナさんの声で、聞きたかったな。……自分のせいだけど
* [「いつか、デミアナさんから聞いて」と言う # option: coptic_keep_legend]
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_coptic_cairo_battle_037
    ……うん。そうする。わたしが聞いていいって、思ってもらえたら
    # speaker: narrator
    彼女は階段の上を見上げた。デミアナの姿は、壁の陰になって見えなかった。
* [何も言わずに、首を振る # option: coptic_shake_head]
    # speaker: heroine
    # voice: eg_cairo_main_coptic_cairo_battle_038
    ……そっか。秘密なんだね
    # speaker: narrator
    彼女は少し笑おうとして、うまくいかなかった。
-
# speaker: narrator
# photo: eg_album_c345 # photo_caption: 拭こうとして、やめた金
彼女は舟を胸のバッグに戻し、人さし指の金を見た。拭こうとして、やめた。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_coptic_cairo_battle_039
明日の朝、あの人、どのくらい早く来るんだろう
-> observe ->
-> END

// ───── 【差しこみ・訪問の後】閉じた祖母の工房（SCENE_PLAN 7章。読み1の後、ギザのフィナーレの前だけ。2026-12-07）。
// 教会の帰りに路地を一つ曲がりそこね、ナビーラの工房の前で、注文帳の束を抱えたハーゼムに会う。
// 看板の、舳先の目の印（推理クイズCの資料 eg_clue_cairo_workshop_mark。Cの場所の記録 cairo_nazlet_el_samman の資料）を # on_done: clue で渡す。
// 注文帳は、北行きの夜のホームでハーゼムが開く物の前触れ。ルクソールから戻って初めて来た道（北行きのBの後）では、
// もう頁を繰った注文帳として受ける（cond。2026-12-07の点検 G2-03）。
// 方舟の天井の事実は、クイズ2（eg_cairo_coptic_ark_ceiling）の出典と同じ（scenes/catalog.json）。工房・看板・注文帳は架空。
=== eg_cairo_coptic_workshop ===
# scene
# at: scene eg_cairo_main_coptic_cairo_battle
# priority: +1
# when: flag eg_letter_read_1
# until: done eg_cairo_finale_battle
# on_done: clue eg_clue_cairo_workshop_mark
# person: eg_hazem
# background: eg_bg_cairo_coptic_cairo
# speaker: narrator
教会の通りを出て、路地を二つ曲がった。{heroine_name}は、さっきから人さし指の先の金ばかり見ている。三つ目で、たぶん曲がる方を間違えた。
# speaker: narrator
# photo: eg_album_c347 # photo_caption: シャッターの前の段の背中
シャッターの下りた小さな店の前の段に、見覚えのある背中が座っていた。膝の上に、紐でくくった古い冊子の束。
{ cond("done eg_luxor_special_b_train"):
    # speaker: narrator
    北行きのホームで、頁を繰った注文帳だ。
}
{ cond("seen eg_cairo_hazem_swap"):
    # speaker: narrator
    ハーゼムは、こちらに気づくと、先に{heroine_name}の胸のバッグを見た。それから、ばつが悪そうに笑った。
}
# speaker: eg_hazem
あれ。……なんで、ここが分かったの
# speaker: heroine
# voice: eg_cairo_coptic_workshop_001
……分かってないよ。曲がる角を、一つ間違えただけ
# speaker: eg_hazem
カイロ一の案内人の前で、それを言う？　……まあいいや。ようこそ。ばあちゃんの工房
# speaker: narrator
# photo: eg_album_c348 # photo_caption: 看板の端の舳先の目
シャッターの上に、木の看板が掛かっていた。字は日に焼けて、ほとんど読めない。はっきり残っているのは、端に描かれた絵だけだった。
# speaker: narrator
細い線で描いた、舟の舳先。その先に、目が一つ。
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_coptic_workshop_002
    ……あ。この目
    # speaker: heroine
    # voice: eg_cairo_coptic_workshop_003
    宿の朝のパンにも、同じ印が押してあった。舟の舳先に、目が一つ
    # speaker: eg_hazem
    パンに？　カイロじゅうのパン屋が、ばあちゃんの真似をしてるってこと？　ないない。ばあちゃん、パンは焼けなかったし
    # speaker: narrator
    # photo: eg_album_c349 # photo_caption: 笑わずに、もう一度見上げる
    ハーゼムは笑って手を振った。{heroine_name}は笑わずに、看板の目を、もう一度見上げた。
- else:
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_coptic_workshop_004
    舳先に、目。……わたしの舟と、同じ
}
# speaker: eg_hazem
じいちゃんの印だよ。舟が、ちゃんと前を見て進むように。十二艘の舳先にも、全部描いてある
# speaker: heroine
# voice: eg_cairo_coptic_workshop_005
さっきの教会の天井、舟の形だったの。ノアの方舟。……舟のおなかの中で、みんな、静かに祈ってた
# speaker: heroine
# voice: eg_cairo_coptic_workshop_006
そこから角を三つ曲がったら、舟の工房。……この辺、舟に縁があるんだね
# speaker: eg_hazem
縁があるのは、ばあちゃんだけだよ。……工房は、今月の終わりに大家に返す
# speaker: narrator
# photo: eg_album_c350 # photo_caption: 冊子の束を一度だけ叩く
ハーゼムは、膝の冊子の束を、指で一度だけ叩いた。
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    ばあちゃんの注文帳。サラーハさんには、売れる物に入らないって言われた。紙くず屋なら、三ポンド
- else:
    # speaker: eg_hazem
    これは、ばあちゃんの注文帳。四十年ぶん。紙くず屋に持っていけば、三ポンドになる
}
* [「売るの？」 # option: sell_ledger]
    # speaker: eg_hazem
    ……売らないよ。さすがに。重いから、抱えて歩いてるだけ
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_coptic_workshop_007
    抱えて歩くほうが、重いと思うけど
    # speaker: eg_hazem
    うん。……そうなんだよね
* [「お祖母さまの話、聞かせて」 # option: ask_nabila]
    # speaker: eg_hazem
    ばあちゃんの話？　……そうだな。ラシードさんに、四十年、一度も値引きしなかった
    # speaker: eg_hazem
    ラシードさんも、一度も、言い値より上は払わなかった。二人とも、一ポンドも動かないの。それで、四十年、客と店
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_coptic_workshop_008
    ……すごく、仲よしだったんだね
    # speaker: eg_hazem
    本人たちに言ったら、二人とも怒るよ
* [看板の目を、写真に撮る # option: photo_sign]
    # speaker: narrator
    # photo: eg_album_c351 # photo_caption: 目が合うと、撮りにくい
    {heroine_name}は携帯を構え、看板の目に合わせて、少しかがんだ。
    # speaker: heroine
    # voice: eg_cairo_coptic_workshop_009
    目が合うと、撮りにくいね。……ちゃんと、こっちを見てる
    # speaker: eg_hazem
    じいちゃんの目は、どこから撮っても、こっちを見るんだって。ばあちゃんの自慢
-
# speaker: narrator
路地の先で、誰かの足音がした。きちんとした、急がない足音。
{ cond("done eg_luxor_special_b_train"):
    # speaker: eg_hazem
    # se: footsteps_run
    ……帳面の人だ。ぼくは、まだルクソールにいるって言っておいて
- else:
    # speaker: eg_hazem
    # se: footsteps_run
    ……帳面の人だ。ぼくは、ルクソールへ行ったって言っておいて
}
# speaker: narrator
# photo: eg_album_c352 # photo_caption: 反対側の路地へ消える
ハーゼムは注文帳の束を抱え、反対側の路地へ消えた。足音の主は、角を曲がらずに、そのまま遠ざかっていった。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_coptic_workshop_010
……違う人だったね
# speaker: narrator
# photo: eg_album_c353 # photo_caption: 看板の上の目だけが
看板の上で、舳先の目だけが、まだこちらを見ていた。
-> END

// ───── 会話（時点：地下鉄に初めて乗るとき。設計 6章の eg_cairo_trip_metro。2026-11-30 に作り直した。W7 の持ち物）。
// どこから乗っても、カイロで初めて地下鉄に乗る前に一度だけ（行き先・駅の名前は言わない）。効果はない。
// 前の稿の「女性専用の車両」は、インド編のデリーのフィナーレ（女性車両）と重なるのでやめた。
// 拍：切符の値段は、乗る駅の数で決まる（2026年3月からの運賃。出典は scenes/catalog.json）。彼女が壁の路線図を指でたどって、駅を数える。
// 今いる駅を数に入れるかで、九と十の境目に立ってしまう（数え方の決まりは調べていないので、場面でも決めない。彼女の迷いのまま）。
// （前の稿にあった「呪いの猫」の地下鉄の回は、2026-11-30 の作り直しでなくした。）
=== eg_cairo_trip_metro ===
# scene
# title: 九つ目の駅
# at: trip metro
# priority: -1
# when: not rides metro >= 1
# speaker: narrator
改札の手前の壁に、路線図が貼ってあった。線の上に、駅の丸がずらりと並んでいる。
# speaker: heroine
# voice: eg_cairo_trip_metro_009
切符の値段、乗る駅の数で変わるんだって。九駅までなら、一人十ポンド。十六駅までなら、十二ポンド
# speaker: heroine
# emotion: serious
# voice: eg_cairo_trip_metro_010
……数えてみる
# speaker: narrator
# photo: eg_album_c354 # photo_caption: 路線図の丸をたどる指
{heroine_name}は人さし指を、今いる駅の丸に置いた。それから、一つずつ、行き先のほうへずらしていく。
# speaker: heroine
# voice: eg_cairo_trip_metro_011
いち、に、さん、し……ご、ろく、なな、はち。……く
# speaker: narrator
指は、行き先の丸の上で止まった。彼女は首をかしげて、指を最初の丸に戻した。
# speaker: heroine
# emotion: worried
# voice: eg_cairo_trip_metro_012
待って。今いる駅は、数に入るのかな。入れたら、十。……十だと、十二ポンドの側だ
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_trip_metro_013
九と十の、ちょうど境目にいる……
* [「今いる駅は、数えないんじゃないかな」]
    # speaker: heroine
    # voice: eg_cairo_trip_metro_014
    だよね。まだ乗ってないもん。じゃあ、九つ
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_trip_metro_015
    ふふ。九で止まると、なんだか得した気分。……一駅ぶん、ぎりぎりで
* [「窓口で、行き先を言えば分かるよ」]
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_cairo_trip_metro_016
    あ。……そっか。それが、いちばん早いね
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_trip_metro_017
    でも、窓口に着く前に、自分の答えを出しておきたいの。答え合わせしたいから
    # speaker: narrator
    彼女は、もう一度、最初の丸から数え直した。今度は声を出さずに、唇だけ動かして。
* [「もう一回、一緒に数えよう」]
    # speaker: narrator
    今度は二本の指で、両側から数えた。彼女は今いる駅から、こちらは行き先から。
    # speaker: narrator
    真ん中あたりの丸の上で、指先がぶつかった。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_trip_metro_018
    ぶつかった。……ここで会うなら、どっちから数えても同じ数なんだね。たぶん
-
# speaker: narrator
後ろで、小さな男の子が母親の手を引いて、路線図の前に割りこんできた。男の子は、{heroine_name}の指の先をじっと見て、自分も人さし指を丸に置いた。
# speaker: narrator
# photo: eg_album_c356 # photo_caption: 男の子の指のほうが速い
二本の指が、並んで、一つずつ丸をたどっていく。男の子のほうが、少し速い。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_trip_metro_019
……負けた。この子、もう行き先に着いてる
-> END
