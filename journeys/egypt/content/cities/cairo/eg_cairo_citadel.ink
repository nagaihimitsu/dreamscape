INCLUDE modules.ink
-> DONE

// シタデルとムハンマド・アリー・モスクの場所のファイル。
// 観光案内 → 本筋（収集家ラシード）→ 観察 → 本筋の後の寄り道（坂の下のカルカデ売り）。
// 2026-12-14：観光案内と本筋を一から書き直した（REDESIGN_20261213.md 6章の5のユーザーの答え：ムハンマド・アリー・モスクの観光を主にし、
//   1811年の話は入れない。オスマン朝に張り合って建てたような文化の話。問題は2問）。調べは
//   research/egypt-myth-20261213/sites/cairo_citadel_islamic.md の1章（MA1・MA2・MA4・MA5・MA7）。声と写真は付けていない。
// - ラシードの口の悪さを冗談の型にした：言いすぎたと思うと、その分の一ポンドを払う（「値段とは、約束だ」の人）。
//   「馬鹿を——」で止めたら、半分（五十ピアストル）。うまいことを言われても、一ポンド払う。
//   彼女は終わりに、もらった硬貨を「おしゃべりなので」と返す。ラシードは「ナビーラと、同じことを言う」。
// - ラシードは年に一度、止まった時計の針が自分の腕時計と重なる時刻に、時計塔の下へ来る（止まった時計も一日に二度は正しい）。
//   針が今日止まっているのは、場面の上の仮定。
// - 第1問（時計とオベリスク）は残した。片割れのオベリスクはルクソール神殿の門の前に一本（ルクソールの散歩が done で読む）。
// - 第2問：家臣のムハンマド・アリーが、主君の都イスタンブールのモスクの形で工事をやり直させた1832年、主君とシリアで戦っていた。
//   「スルタンだけが2本のミナレット」という話は、証文が見つからない話として、ラシードが買わない。
// - 順で分ける所は前のとおり：ルクソールの後は杖（cond("city luxor")）。スフィンクスの本筋の後は、なぞを頼まない。
//   ギザのフィナーレの後は、四艘の舟をたずねない。

::: observation cairo_citadel
name: シタデルとムハンマド・アリー・モスク
description: 丘の上の城塞と、オスマン朝の形のモスク。中庭の時計塔は止まっていて、その下で収集家のラシードが、自分の腕時計と時計塔の文字盤を見比べている。
image_asset: eg_img_cairo_citadel
clues: eg_obs_cairo_citadel_clock eg_obs_cairo_citadel_minarets eg_obs_cairo_citadel_dome
:::

::: clue eg_obs_cairo_citadel_clock
observation: cairo_citadel
kind: hotspot
title: 工事の足場に囲まれた時計塔
description: 中庭の時計塔の時計は、1846年ごろにフランス王ルイ・フィリップが贈ったもの。エジプトがフランスに渡した、ルクソール神殿のオベリスクとの交換だった。時計は長いあいだ動かず、のちにファルーク王が直させた。
:::

::: clue eg_obs_cairo_citadel_minarets
observation: cairo_citadel
kind: hotspot
title: 細い鉛筆のようなミナレット
description: このモスクは、どこもオスマン朝の形で作られている。建物の配置は、イスタンブールのシェフザーデ・モスクやスルタン・アフメト・モスクにならった。それまでのカイロのマムルーク風の建物とは、形が違う。
:::

::: clue eg_obs_cairo_citadel_dome
observation: cairo_citadel
kind: hotspot
title: 壁の向こうのドーム
description: 真ん中の大きなドームは、重さを支える石が傷んだため、1935年2月に取り壊しが始まり、建て直された。
:::

// 旅の図鑑の言葉（2026-12-16）。ラシードが払う硬貨。

::: term eg_term_coin_50_piastres
name: 五十ピアストル硬貨
category: thing
line: 1ポンドの半分にあたる、金色の硬貨。片面に、アラビア数字の「٥٠」と、英語の「50 PIASTRES」が刻まれている。
image: eg_img_term_coin_50_piastres
photo_note: Sara Adel Sayed さんが2019年に撮った写真です（Wikimedia Commons、CC BY-SA 4.0）。並べて撮った何枚かの硬貨のうちの1枚です
:::

// 観光案内。
=== eg_cairo_citadel_guide ===
# background: eg_bg_cairo_citadel
# speaker: narrator
城塞へ上る坂は、思ったより長かった。振り返るたびに、町の屋根が少しずつ低くなる。
# speaker: narrator
丘のいちばん高い所に、丸屋根をいくつも重ねたモスクが立っている。その両わきに、細くとがった塔が二本そびえていた。
# speaker: heroine
# emotion: surprised
あの塔、鉛筆みたい。ねえ、来る途中に見たモスクの塔と、形が違わない？
# speaker: narrator
来る途中で見た塔は、四角や八角形の段を積み上げて、てっぺんに小さな飾りを載せていた。
# speaker: narrator
ここの二本は、削りたての鉛筆のように先がとがって、まっすぐ空へ伸びている。
# speaker: narrator
# term: eg_term_shoes
入口で靴を脱いで、中へ入った。
# speaker: narrator
# term: eg_term_alabaster
壁も四本の太い柱も、床から十一メートルほどの高さまで、乳白色の石で覆われていた。アラバスターという石だ。
# speaker: heroine
# emotion: happy
石なのに、ろうそくみたいな色。触ったら温かそう
# speaker: narrator
アラバスターは大理石より柔らかく、それまでは壺のような小さな物に使われることが多かった。
# speaker: narrator
このモスクを建てさせた人は、衰えていたエジプトの石細工の仕事を盛り返そうとして、この石を使うと言って譲らなかったという。
# speaker: narrator
見上げると、真ん中の大きな丸屋根に、半分に切ったような丸屋根が四つ寄りかかっていた。
# speaker: narrator
四隅には、さらに小さな丸屋根が載っている。
# speaker: narrator
大きな丸屋根の内側は、一面に金の模様で飾られていた。
# speaker: narrator
天井から何本もの長い鎖が下がり、輪の形の灯りを低い所に吊るしている。
# speaker: heroine
# reaction: heroine,smile,music
大きい丸屋根に、小さい丸屋根がみんなで寄りかかってる。家族写真みたい
# speaker: narrator
# term: eg_term_muhammad_ali
祈りの間の隅に、透かし模様の青銅の柵がある。その奥に、このモスクを建てたムハンマド・アリーが眠っている。
# speaker: narrator
外の中庭へ出ると、真ん中に、祈りの前に体を清めるための泉があった。木の屋根がついている。
# speaker: narrator
# term: eg_term_clock_tower
その向こうの壁の上に、時計塔が立っていた。塔は工事の足場に囲まれている。
# speaker: heroine
# emotion: surprised
モスクに時計塔？　あれだけ、なんだかヨーロッパの駅みたい
# speaker: narrator
足場のすき間から、大きな文字盤が見えた。針は、さっきからずっと同じ所を指したままだ。
->->

// ───── 本筋。設計の「ラシード：ものを知らぬ者とは取引しない。舟の値段の話の前に、その場所の話を問う」は残した。
// 主人公には選択肢を置かない（問いを立てるのは彼女）。
=== eg_cairo_main_citadel_battle ===
# scene
# title: 時計のお返し
# when: flag eg_letter_read_1
# on_done: count cairo_stories
# person: eg_rashid
# observe: cairo_citadel
-> eg_cairo_citadel_guide ->
# background: eg_bg_cairo_citadel
# speaker: narrator
# term: eg_term_clock_tower
時計塔の下の日陰のベンチに、白い口ひげの老人が座っていた。膝の上に、パンの包み紙を広げている。
# speaker: narrator
老人は左の手首の腕時計と、足場の奥の文字盤を、かわるがわる見比べていた。
{ cond("city luxor"):
    # speaker: narrator
    ベンチの端に、杖が一本立てかけてある。ルクソールでくじいた右の足首には、まだ白い布が巻いてあった。
}
# speaker: heroine
# emotion: surprised
……ラシードさん？
# speaker: eg_rashid
# introduce: eg_rashid
静かに。あと十秒だ
# speaker: narrator
ラシードは腕時計から目を離さない。{heroine_name}も、つられて息を止めた。
# speaker: eg_rashid
……今だ。あの時計の針と、わたしの腕時計の針が、ぴたりと重なった
# speaker: heroine
# reaction: heroine,surprised,exclamation
合ってる！
# speaker: eg_rashid
止まった時計でも、一日に二度は正しい時刻を指す。わたしは年に一度、その瞬間を見に来るのだ
# speaker: heroine
# emotion: teasing
それ、わざわざ坂を上って見に来るほどのことですか？
# speaker: eg_rashid
馬鹿を言いなさい。あれは、この国でいちばん高くついた時計なのだ
# speaker: narrator
言ってから、ラシードは口ひげの下で、むっと口を結んだ。
# speaker: narrator
# term: eg_term_pound
それから財布を出して、一ポンドの硬貨を一枚、{heroine_name}の手のひらに置いた。
# speaker: heroine
# reaction: heroine,surprised,question
……これは？
# speaker: eg_rashid
「馬鹿」と言った分だ。言いすぎた。言いすぎた分は、払うことにしている
# speaker: heroine
# reaction: heroine,smile,music
……まいど、ありがとうございます
# speaker: eg_rashid
わたしは、ものを知らぬ者とは取引をしない
# speaker: eg_rashid
あの時計は、フランスの王からの贈り物だ。だが、ただでもらったわけではない。エジプトは、この時計と引き換えに何を渡したと思うかね

::: quiz eg_cairo_citadel_clock_exchange
difficulty: easy
question: 中庭の時計塔の時計は、フランスの王からエジプトへの贈り物でした。ラシードは「この国でいちばん高くついた時計だ」と言います。エジプトは、この時計と引き換えに、フランスへ何を渡したと言われているでしょう？
answer: フランス軍のための、200頭のアラブ馬。
answer: 城塞の金の玉座。いまはパリの博物館にある。
answer: ルクソール神殿のオベリスク。いまはパリに立っている。
correct: 3
hint: エジプトが渡したのは、時計よりずっと古い時代の物でした。
right: 時計は1846年ごろ、フランス王ルイ・フィリップから贈られました。エジプトがフランスに渡した、ルクソール神殿のオベリスクとの交換です。オベリスクは今、パリのコンコルド広場に立っています。時計は長いあいだ動かず、後にファルーク王が修理させました。三千年以上前の石の柱と、時計を取り替えたことになります。
wrong: エジプトが渡したのは馬でも玉座でもなく、ルクソール神殿のオベリスクでした。今はパリのコンコルド広場に立っています。時計は長いあいだ動かず、後にファルーク王が直させました。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: eg_rashid
    # term: eg_term_obelisk
    そう。ルクソール神殿の、石の柱だ。今はパリの広場に立っている
- else:
    # speaker: eg_rashid
    # term: eg_term_obelisk
    オベリスクだ。ルクソール神殿の石の柱を一本、パリへ渡した。今も向こうの広場に立っている
}
# speaker: eg_rashid
三千年以上前の石の柱と、長いこと動かなかった時計の取り替えだ
# speaker: eg_rashid
わたしの店でこんな取引をした者がいたら、その日のうちに辞めさせる
# speaker: heroine
# emotion: teasing
じゃあ、ラシードさんなら、オベリスクにいくらの値段をつけます？
# speaker: eg_rashid
つけられん。値段のつけられない物を、取引に出してはいけない。それが商人の、いちばん最初の決まりだ
# speaker: eg_rashid
しかも、あの柱には片割れがある。神殿の門の前に、二本で一組になって立っていたのだ
# speaker: eg_rashid
片方だけが海を渡って、もう片方は、今もルクソールに立っている
# speaker: heroine
# emotion: surprised
二本で、一組……
# speaker: narrator
{heroine_name}は、バッグの上から、中に入れた舟にそっと触れた。
# speaker: narrator
ハーゼムの祖父が彫った十二艘の舟も、そうだった。上りの舟と下りの舟が、二艘で一組になっている。
{
- cond("done eg_cairo_finale_battle"):
    # speaker: heroine
    # emotion: serious
    ギザの台地では、ありがとうございました。ラシードさんは、四艘の舟をずっと割らずにいてくれたんですね
    # speaker: eg_rashid
    あの舟は、舟大工の腕そのものだ。人の腕を割って、中を確かめる者がいるかね
- else:
    { cond("done eg_cairo_main_great_sphinx_battle"):
        # speaker: heroine
        # emotion: serious
        ラシードさんが持っている四艘の舟のこと、聞いてもいいですか
        # speaker: eg_rashid
        なぞは、もう出した。舟の話なら、少しだけしよう
    - else:
        # speaker: heroine
        # emotion: serious
        ナビーラさんの手紙の、最後の行のなぞなぞのこと……それと、ラシードさんの四艘の舟のこと、聞いてもいいですか
        # speaker: eg_rashid
        なぞは、スフィンクスの前で出すと言ったはずだ。約束は、場所まで含めて守る
        # speaker: eg_rashid
        舟の話なら、少しだけしよう
    }
    # speaker: narrator
    ナビーラの手紙は、お茶でにじんでいた。にじまずに読めたのは、「金は」「舟の腹」「十二」の三つの言葉だけだ。
    # speaker: narrator
    十二艘の舟のうち、四艘を、ラシードはもう買い集めていた。
    # speaker: heroine
    その四艘の舟、振ってみましたか？　中に何か入っていないか
    # speaker: eg_rashid
    振った。四艘とも、音はしない
    # speaker: heroine
    割って、中を確かめたりは……？
    # speaker: eg_rashid
    馬鹿を——
    # speaker: narrator
    ラシードはそこで口を閉じた。{heroine_name}は、もう手のひらを上に向けて差し出している。
    # speaker: eg_rashid
    ……まだ、言い終わっておらん
    # speaker: heroine
    # emotion: teasing
    「馬鹿を」までは言いました
    # speaker: narrator
    # term: eg_term_coin_50_piastres
    ラシードは財布をのぞいて、五十ピアストルの硬貨を一枚つまみ出した。一ポンドの、ちょうど半分だ。
    # speaker: eg_rashid
    半分しか言っていない。だから、半分だ
    # speaker: eg_rashid
    あの舟は、舟大工の腕そのものだ。人の腕を割って、中を確かめる者がいるかね
    # speaker: heroine
    # reaction: heroine,teasing,music
    ハーゼムさんなら、割りそう
    # speaker: eg_rashid
    だから、あの男には見せん
}
# speaker: narrator
ラシードは膝の上のパンの包み紙を、きちんと四つに畳んで立ち上がった。
{ cond("city luxor"):
    # speaker: narrator
    杖を取って、中庭の回廊のほうへ歩いていく。足首をかばってはいるが、歩幅はいつもと変わらなかった。
- else:
    # speaker: narrator
    中庭の回廊のほうへ、まっすぐ歩いていく。
}
# speaker: eg_rashid
あの塔の形には、気づいたかね
# speaker: heroine
はい。鉛筆みたいだなって思いました。町で見た塔と、ぜんぜん違いますね
# speaker: eg_rashid
あの鉛筆の形は、イスタンブールの塔の形だ
# speaker: eg_rashid
# term: eg_term_sultan
丸屋根の重ね方も、この中庭も、イスタンブールにあるスルタンの大モスクをまねたのだ
# speaker: eg_rashid
わたしは四十年、外国から品物を仕入れて商売をしてきた
# speaker: eg_rashid
よその国の形をわざわざ取り入れるときは、取り入れた者に、必ず何かわけがあるものだ
# speaker: eg_rashid
# term: eg_term_muhammad_ali
# term: eg_term_ottoman
ムハンマド・アリーは、形の上ではオスマン帝国のスルタンの家来だ。エジプトを任された総督にすぎん
# speaker: eg_rashid
このモスクの最初の設計図は、フランスの技師が描いた、カイロの昔ながらの形だった
# speaker: eg_rashid
ムハンマド・アリーはそれをやめさせて、主君の都イスタンブールの形で、町のいちばん高い所に建て直させた
# speaker: eg_rashid
さて、そのころ、家来のムハンマド・アリーと主君のスルタンは、どういう間柄だったと思うかね

::: quiz eg_cairo_citadel_ottoman_form
difficulty: medium
question: ムハンマド・アリーは、形の上ではオスマン帝国のスルタンに仕えるエジプト総督でした。フランス人技師が描いたカイロ風の設計をやめさせ、1832年に、イスタンブールの大モスクの形で工事をやり直させます。そのころ、彼と主君のスルタンは、どんな間柄だったでしょう？
answer: シリアをめぐって、戦争をしていた。
answer: スルタンが、彼の娘を妃に迎えたばかりだった。
answer: スルタンが、モスクの工事の費用を出していた。
correct: 1
hint: 彼は、スルタンを助けて戦ったお礼に、ある土地をほしがっていました。
right: ムハンマド・アリーは、ギリシャ独立戦争でスルタンを助けた見返りにシリアを求め、1831年から1833年まで、主君のオスマン帝国と戦いました。モスクの工事が、イスタンブールのシェフザーデ・モスクやスルタン・アフメト・モスクと同じ配置でやり直されたのは、その戦争のさなかの1832年です。それまでのカイロのオスマン時代の建物は、オスマン風とマムルーク風を混ぜた形でしたが、このモスクはすっかりオスマンの形です。主君の都の形を選んだ意味については、主君に挑む野心の印、エジプトの外のイスラーム世界とのつながり、古いマムルークの時代との決別など、学者によって読み方が分かれます。
wrong: 婚礼でも、費用の援助でもありません。ムハンマド・アリーは、ギリシャ独立戦争でスルタンを助けた見返りにシリアを求め、1831年から1833年まで主君と戦っていました。モスクの工事がイスタンブールの形でやり直されたのは、そのさなかの1832年です。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: eg_rashid
    そう。主君と戦争をしながら、その主君の都の形でモスクを建てさせたのだ
- else:
    # speaker: eg_rashid
    戦争だ。主君と戦いながら、その主君の都の形でモスクを建てさせたのだ
}
# speaker: eg_rashid
戦を手伝った代金に、シリアをくれと言った。くれなかったから、自分で取りに行った
# speaker: eg_rashid
払われない代金を、取り立てに行ったわけだ。商人としては、気持ちが分からんでもない
# speaker: heroine
# emotion: teasing
けんかの相手の服を着て、けんかしに行ったみたいですね
# speaker: narrator
ラシードの眉が、ぴくりと上がった。そして、また財布を出した。
# speaker: eg_rashid
うまいことを言う。……一ポンドだ
# speaker: heroine
# reaction: heroine,surprised,question
え、ほめても払うんですか
# speaker: eg_rashid
いい言葉には、値段がある。値段のある物には、金を払う
# speaker: eg_rashid
旅行のガイドブックには、もっと威勢のいい話が書いてある
# speaker: eg_rashid
# term: eg_term_minaret
スルタンでなければ、ミナレットを二本建ててはいけない決まりがあった
# speaker: eg_rashid
だから、ここに二本建てたのは主君への挑戦だった、とな
# speaker: heroine
# reaction: heroine,smile,exclamation
かっこいい話ですね
# speaker: eg_rashid
かっこいい話ほど、証拠がないものだ
# speaker: eg_rashid
昔のイスタンブールで、ミナレットの数や中庭で、建てた者の位が分かるようになっていたのは本当らしい
# speaker: eg_rashid
だが、この時代に二本が禁じられていたと書いた記録は、まだ誰も見せてくれん。証拠のない話は、買わん
{ cond("city luxor"):
    # speaker: narrator
    ラシードは杖の先で、中庭の石の床をとんと叩いた。
- else:
    # speaker: narrator
    ラシードは靴の先で、中庭の石の床をとんと叩いた。
}
# speaker: eg_rashid
# term: eg_term_mamluk
それと、足もとを見なさい。ここには、十四世紀のはじめにマムルーク朝のスルタンが建てた宮殿があった
# speaker: eg_rashid
# term: eg_term_ablaq
赤と黒の石を縞模様に積んだ、「縞の宮殿」だ
# speaker: eg_rashid
ムハンマド・アリーはそれを壊して、その瓦礫で土台をこしらえ、上にこのモスクを建てた
# speaker: eg_rashid
古い家の上に、よその国の形をした新しい家を建てたわけだ
# speaker: heroine
# emotion: surprised
この下に、縞の宮殿があるんだ……
# speaker: narrator
{heroine_name}は、自分の足もとをそっと見下ろした。白い石の床には、昔の宮殿の跡は何も見えなかった。
{
- quiz_score == 2:
    # speaker: eg_rashid
    二問とも正解か。ものを知らぬ相手では、なかったな
- quiz_score == 1:
    # speaker: eg_rashid
    一問正解か。取引の相手としては、まあ足りる
- else:
    # speaker: eg_rashid
    二問とも外したな。だが、問いから逃げなかった。それも値段のうちに入れておこう
}
# speaker: narrator
別れぎわ、{heroine_name}は手のひらを開いた。今日ラシードからもらった硬貨が、日に光っている。
# speaker: heroine
# emotion: smile
これ、お返しします
# speaker: eg_rashid
一度受け取った物は、返さなくていい
# speaker: heroine
今日のは取引じゃなくて、おしゃべりなので
# speaker: heroine
おしゃべりに値段をつけたら、続けにくくなっちゃいそうだから
# speaker: narrator
ラシードは、差し出された硬貨を、しばらく黙って見ていた。
# speaker: eg_rashid
……ナビーラと同じことを言うのだな
# speaker: heroine
# reaction: heroine,surprised,question
ナビーラさんも、同じことを？
# speaker: eg_rashid
あの人は四十年、舟の値段を一ポンドもまけなかった。わたしも、一ポンドも多く払わなかった
# speaker: eg_rashid
だが、工房で長々としゃべった分の代金は、一度も請求されなかった
# speaker: eg_rashid
話には、値段のある話と、値段のない話がある。あの人は、その区別のつく人だった
# speaker: narrator
ラシードは硬貨を一枚ずつ受け取って、財布にしまった。口ひげの下で、口もとが少しだけ笑っていた。
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: eg_rashid
    では、これで。あの時計が次に正しい時刻を指すのは、十二時間後だ。それまでは待たん
- else:
    # speaker: eg_rashid
    なぞは、スフィンクスの前で出す。来るときは時刻を守りなさい。あの止まった時計より正確にな
}
{ cond("city luxor"):
    # speaker: narrator
    # leave: enemy
    ラシードは杖をついて、坂のほうへ下りていった。途中で一度だけ振り返り、腕時計と時計塔を見比べて、小さく首を振った。
- else:
    # speaker: narrator
    # leave: enemy
    ラシードは坂のほうへ下りていった。途中で一度だけ振り返り、腕時計と時計塔を見比べて、小さく首を振った。
}
# speaker: heroine
# reaction: heroine,teasing,music
もう、針がずれちゃってるね。年に一度って言ってたけど、あの人、明日も見比べに来そう
-> observe ->
-> END

// ───── 本筋の後の寄り道（城塞の坂の下のカルカデ売り）。
// 結婚の祝いはカルカデで乾杯する（文化 S44）。どの道でも乾杯の話を聞く（告白のデートが seen で読む）。
// 出典は scenes/catalog.json（この knot の ID）。
=== eg_cairo_citadel_karkade ===
# scene
# title: 赤い冷たい飲み物
# at: scene eg_cairo_main_citadel_battle
# priority: +1
# person: eg_cairo_karkade_seller
# background: eg_bg_cairo_citadel
# speaker: narrator
# photo: eg_album_c260 # photo_caption: 赤い飲み物が入った、大きなガラスの壺
城塞の坂を下りきった道ばたに、屋台が出ていた。大きなガラスの壺に、赤い飲み物がなみなみと入っている。
# speaker: eg_cairo_karkade_seller
# local_word: eg_cairo_word_karkade
# term: eg_term_karkade
カルカデ！　冷たいのも、温かいのもあるよ
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_citadel_karkade_001
すごい色……。赤いジュースかな？
* [二つください。 # option: two]
    # money: -40
    # speaker: narrator
    # photo: eg_album_c261 # photo_caption: コップに注がれる、赤いカルカデ
    売り子は壺の口の栓をひねって、氷の入ったコップに赤い飲み物を注いだ。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_citadel_karkade_002
    甘い。それに、少し酸っぱい。坂を下りてきたあとに、ちょうどいいね
    # speaker: eg_cairo_karkade_seller
    ハイビスカスの花から作るんだよ。暑い日は冷たくして、寒い日は温かくして飲むんだ
    # speaker: eg_cairo_karkade_seller
    それにね、結婚のお祝いのときは、これで乾杯するんだ
* [何でできているんですか。 # option: made_of]
    # set: eg_cairo_karkade_paper_cup
    # speaker: eg_cairo_karkade_seller
    ハイビスカスの花から作るんだ。氷で冷やしてね
    # speaker: narrator
    売り子は小さな紙コップに少しだけ注いで、差し出した。お金はいらない、と手を振っている。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_citadel_karkade_003
    いいんですか？　……わあ、甘くて、少し酸っぱい
    # speaker: eg_cairo_karkade_seller
    うまいだろう。結婚のお祝いのときは、みんなでこれで乾杯するんだよ
* [お祝いの飲み物ですか。 # option: celebrations]
    # money: -40
    # speaker: heroine
    # voice: eg_cairo_citadel_karkade_004
    お祭りの飲み物みたいな色だもんね
    # speaker: eg_cairo_karkade_seller
    よく分かったね。結婚のお祝いのときは、これで乾杯するんだ
    # speaker: narrator
    # photo: eg_album_c261 # photo_caption: コップに注がれる、赤いカルカデ
    売り子は笑って、二つのコップに注いだ。氷がからんと鳴った。
    # speaker: eg_cairo_karkade_seller
    結婚のお祝いじゃなくても、乾杯していいんだよ
-
# speaker: heroine
# emotion: smile
# voice: eg_cairo_citadel_karkade_005
お祝いの乾杯の色なんだね
// 写真は、透明なコップ（eg_album_c262）と紙コップ（eg_album_c262b）で分ける。行の文は同じ。
{ cond("flag eg_cairo_karkade_paper_cup"):
    # speaker: narrator
    # photo: eg_album_c262b # photo_caption: 日に透かしたカルカデの赤
    彼女はコップの中の赤いカルカデを、日に透かして見た。それから何か言いかけて、口を閉じた。
- else:
    # speaker: narrator
    # photo: eg_album_c262 # photo_caption: 日に透かしたカルカデの赤
    彼女はコップの中の赤いカルカデを、日に透かして見た。それから何か言いかけて、口を閉じた。
}
# speaker: heroine
# emotion: shy
# voice: eg_cairo_citadel_karkade_006
……ううん。何でもない。おいしいね、って言おうとしただけ
-> END
