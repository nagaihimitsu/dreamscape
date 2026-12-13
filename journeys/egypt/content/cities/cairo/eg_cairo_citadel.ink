INCLUDE modules.ink
-> DONE

// シタデルとムハンマド・アリー・モスクの場所のファイル（2026-12-07 に本筋を作り直した：remake_20261207/DESIGN.md 6章「シタデル」・8章）。
// 観光案内 → クイズ（収集家ラシード）→ 観察 → 本筋の後の寄り道（坂の下のカルカデ売り）。
// 事実は調査 main C1〜C3 と観察の3点。時計は「長く動かなかった」まで（「一度も動かなかった」は言い切らない：main C3 の注）。
// 時計塔の針が今日動いていないのは、写真の足場から書いた場面の上の仮定（【仮定】）。
// 1811年の門の話（main C1）は重い話として、冗談や軽口を置かない（その前後に笑いを置かない）。
// 案内では、彼女にガイドブックを読み上げさせない。アラバスターの理由とオスマン風の形は、図鑑の言葉と観察に任せる。

::: observation cairo_citadel
name: シタデルとムハンマド・アリー・モスク
description: 丘の上の城塞と、オスマン朝風のモスク。中庭の止まった時計塔の下で、収集家のラシードが、値段を間違えた取引を眺めている。
image_asset: eg_img_cairo_citadel
clues: eg_obs_cairo_citadel_clock eg_obs_cairo_citadel_minarets eg_obs_cairo_citadel_dome
:::

::: clue eg_obs_cairo_citadel_clock
observation: cairo_citadel
kind: hotspot
title: 足場の中の時計塔
description: 中庭の時計塔の時計は、1846年ごろフランス王ルイ・フィリップが贈ったもの。お返しにエジプトが渡したのは、ルクソール神殿のオベリスクだった。のちにファルーク王が、長く動かなかった時計を直させた。
:::

::: clue eg_obs_cairo_citadel_minarets
observation: cairo_citadel
kind: hotspot
title: 細い鉛筆のようなミナレット
description: モスクはすべてオスマン朝の形で、イスタンブールのシェフザーデ・モスクやスルタン・アフメト・モスクと同じ配置に倣った。それまでのカイロのマムルーク風とは違う。
:::

::: clue eg_obs_cairo_citadel_dome
observation: cairo_citadel
kind: hotspot
title: 壁の向こうのドーム
description: 大きな中央のドームは、重さを支える石が傷んだため、1935年2月に取り壊しが始まり、建て直された。
:::

// 観光案内。
=== eg_cairo_citadel_guide ===
# background: eg_bg_cairo_citadel
# speaker: narrator
城塞へ上る坂は、思ったより長かった。振り返るたびに、町の屋根が少しずつ低くなる。
# speaker: narrator
# photo: eg_album_c240 # photo_caption: 鉛筆みたいな塔
丘の上のいちばん高い所に、丸屋根と、細い二本の塔のモスクが立っている。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_citadel_guide_001
塔、鉛筆みたい。……ねえ、来る途中に見たモスクと、形が違わない？
# speaker: narrator
# photo: eg_album_c241 # photo_caption: 靴を胸に抱えて、つま先立ち
靴は入口で脱ぐ。{heroine_name}は脱いだ靴を胸に抱えて、つま先立ちで敷物の上を進んだ。
# speaker: narrator
# term: eg_term_alabaster
壁も柱も、乳白色の石でできていた。アラバスターだ。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_citadel_guide_007
石なのに、ろうそくの色みたい。……靴を抱えてる人、ほかにもいる。よかった
# speaker: heroine
# voice: eg_cairo_citadel_guide_008
この石、わざと使わせたんだって。弱ってた国の石の仕事を、立て直すために
# speaker: narrator
# term: eg_term_muhammad_ali
# photo: eg_album_c243 # photo_caption: 青銅の透かしの柵
祈りの間の隅に、青銅の透かしの柵がある。奥に眠るのは、このモスクを建てたムハンマド・アリーだ。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_citadel_guide_009
自分のお墓のある建物で、国の仕事まで立て直そうとしたんだ。……欲ばりな人だね
# speaker: narrator
外の中庭には、木の屋根をかぶった泉がある。手と足を清めるための泉だ。
# speaker: narrator
# photo: eg_album_c244 # photo_caption: 木の屋根の泉と、足場の時計塔
その向こうに、鉄の時計塔が立っていた。塔は工事の足場に囲まれている。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_citadel_guide_006
あれ、時計だよね。モスクに、時計塔？
# speaker: narrator
# photo: eg_album_c245 # photo_caption: 止まったままの針
足場の隙間から、大きな文字盤が見えた。針は、さっきから同じ所を指したままだった。
# speaker: heroine
# voice: eg_cairo_citadel_guide_010
止まってる……。いつから、あの時刻のままなんだろう
->->

// ───── クイズ（本筋）。設計 8章「ラシード：ものを知らぬ者とは取引しない。舟の値段の話の前に、その場所の話を問う」。
// 場面の意図：
// - 出会い：止まった時計塔の下のベンチで、ラシードが持ってきたパンを食べている。年に一度、「値段を間違えた取引の見本」を見に来る。
//   彼女が舟（ラシードの四艘）となぞなぞのことを聞くと、「ものを知らぬ者とは取引しない」と問いが始まる。
// - 第1問（時計とオベリスク）の後：「三千年の石と、止まった時計」。片割れのオベリスクは、ルクソール神殿の門の前に、まだ一本立っている
//   （設計 6章：対のものが離ればなれ。ルクソールの予告。手紙の「上りと下り／二つそろえて」の前振り）。
// - 彼の四艘：振ってみたが、音はしない。割って確かめはしない（「あれは舟大工の腕だ。腕を割る者はいない」）。ハーゼムとの対比。
// - 第2問（1811年の門）は、見晴らしの台から坂を見下ろして、重い話として置く。笑いを近くに置かない。ラシードの言葉は「約束の形をした嘘」まで。
// - 第3問（一人だけ逃げた男）は、警備の老人の劇的な語り。ラシードの「劇的な話は、皆が覚える。地味な話は、たぶん本当だ」。
//   老人の話の代金を、ラシードは「正しい値段」で払う（頑固者の癖。笑いは第3問の後にだけ置く）。
// - 結び：ナビーラは四十年、一度もラシードに値引きしなかった。「値引きは、相手を下に見ることだ」。なぞは、スフィンクスの前で。
// - 主人公には選択肢を置かない（問いを立てるのは彼女）。
// - 順で分ける所（2026-12-07 の点検）：スフィンクスの本筋の後に来た道は、なぞなぞを頼まず、結びの「なぞは、スフィンクスの前で」を言わない
//   （cond("done eg_cairo_main_great_sphinx_battle")。G1-02）。ルクソールの後は、ラシードが杖をついている（cond("city luxor")。G1-11）。
//   ギザのフィナーレの後に来た道は、四艘の舟のことをたずねない（cond("done eg_cairo_finale_battle")。2026-12-08 の二度目の点検 R1-01）。
=== eg_cairo_main_citadel_battle ===
# scene
# title: 値段を間違えた取引
# when: flag eg_letter_read_1
# on_done: count cairo_stories
# person: eg_rashid
# observe: cairo_citadel
-> eg_cairo_citadel_guide ->
# background: eg_bg_cairo_citadel
// 写真は、ルクソールより前に来た道（eg_album_c246）とルクソールの後に来た道（杖。eg_album_c246b）で分ける。最初の行の文は同じ。
{ cond("city luxor"):
    # speaker: narrator
    # photo: eg_album_c246b # photo_caption: 時計塔の下でパンをちぎる老人
    時計塔の下の日陰のベンチに、白い口ひげの老人が座っていた。膝の上に紙を広げて、平たいパンを、端から小さくちぎって食べている。
    # speaker: narrator
    ベンチの端に、杖が一本、立てかけてある。右の足首には、まだ白い布が巻いてあった。
- else:
    # speaker: narrator
    # photo: eg_album_c246 # photo_caption: 時計塔の下でパンをちぎる老人
    時計塔の下の日陰のベンチに、白い口ひげの老人が座っていた。膝の上に紙を広げて、平たいパンを、端から小さくちぎって食べている。
}
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_citadel_battle_013
……ラシードさん？
# speaker: eg_rashid
# introduce: eg_rashid
来たか。……わたしの後をつけたのではあるまいな
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_main_citadel_battle_014
つけてません。観光です
# speaker: eg_rashid
ならいい。わたしは、年に一度、ここへ来る。値段を間違えた取引の見本を、眺めに
// 写真（eg_album_c247）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: narrator
    ラシードは、パンを持った手で、足場の中の止まった文字盤を指した。
- else:
    # speaker: narrator
    # photo: eg_album_c247 # photo_caption: パンを持った手で、止まった文字盤を
    ラシードは、パンを持った手で、足場の中の止まった文字盤を指した。
}
# speaker: eg_rashid
坂の下から歩いてきた。タクシーは、六十ポンドと言った。あの坂は、四十が正しい値段だ
{ cond("city luxor"):
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_main_citadel_battle_025
    ……その足で、歩いて
- else:
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_main_citadel_battle_015
    ……それで、歩いて
}
# speaker: eg_rashid
約束より一ポンドでも高いなら、歩く。わたしの足は、ただだ
// 写真（eg_album_c248）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: narrator
    {heroine_name}は、胸のバッグの上から、舟を押さえた。それから、思いきったように一歩前へ出た。
- else:
    # speaker: narrator
    # photo: eg_album_c248 # photo_caption: 舟を押さえて、一歩前へ
    {heroine_name}は、胸のバッグの上から、舟を押さえた。それから、思いきったように一歩前へ出た。
}
{
- cond("done eg_cairo_finale_battle"):
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_citadel_battle_026
    あの、ラシードさん。台地では、ありがとうございました
    # speaker: eg_rashid
    礼を言われる取引は、していない。……舟の話は、もう済んだ
- cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_citadel_battle_027
    あの、ラシードさん。ラシードさんの四艘の舟のこと、聞いてもいいですか
    # speaker: eg_rashid
    なぞは、もう出した。……舟の話は、また別の取引だ
- else:
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_citadel_battle_016
    あの、ラシードさん。手紙の最後の行の、なぞなぞのこと……それと、ラシードさんの四艘の舟のこと、聞いてもいいですか
    # speaker: eg_rashid
    スフィンクスの前で、と言った。約束は、場所ごと守る
}
# speaker: eg_rashid
それに、わたしは、ものを知らぬ者とは取引をしない。舟の話がしたいなら、まず、この場所の話だ
# speaker: eg_rashid
あの時計は、フランスの王からの贈り物だ。ただでもらったわけではない。エジプトは、お返しに何を渡したか

::: quiz eg_cairo_citadel_clock_exchange
difficulty: easy
question: 収集家のラシードが、足場の中の止まった時計塔を見上げます。「この時計は、フランス王からの贈り物だ」と言います。エジプトは、お返しにフランスへ何を贈ったと言われているでしょう？
answer: フランス軍のための、200頭のアラブ馬。
answer: 城塞の金の玉座。いまはパリの博物館にある。
answer: ルクソール神殿のオベリスク。いまはパリに立っている。
correct: 3
hint: エジプトは、時計よりずっと古い時代の物を差し出した。
right: 時計は1846年ごろ、フランス王ルイ・フィリップから贈られました。その代わりにエジプトが渡したのが、ルクソール神殿のオベリスク。いまパリのコンコルド広場に立っています。時計は長く動かず、後にファルーク王が修理させました。三千年の石の柱と、止まった時計の取り替えっこです。
wrong: エジプトが渡したのは馬でも玉座でもなく、ルクソール神殿のオベリスクでした。いまパリのコンコルド広場に立っています。時計は長く動かず、後にファルーク王が直させました。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: eg_rashid
    # term: eg_term_obelisk
    そう。ルクソールの神殿の、石の柱だ。今は、パリの広場に立っている
- else:
    # speaker: eg_rashid
    # term: eg_term_obelisk
    オベリスクだ。ルクソールの神殿の石の柱を一本、パリへ。今も、向こうの広場に立っている
}
# speaker: eg_rashid
三千年の石と、長いこと動かなかった時計。……値段を間違えた取引の、見本だ
# speaker: eg_rashid
しかも、あのオベリスクには、片割れがいる。神殿の門の前に、二本で一対で立っていた
# speaker: eg_rashid
片方だけが海を渡って、もう片方は、今もルクソールに立っている
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_citadel_battle_017
二本で、一対……
// 写真（eg_album_c249）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: narrator
    {heroine_name}が、バッグの上から舟に触れた。上りの舟と、下りの舟。二つで一組。
- else:
    # speaker: narrator
    # photo: eg_album_c249 # photo_caption: 二本で一対
    {heroine_name}が、バッグの上から舟に触れた。上りの舟と、下りの舟。二つで一組。
}
{ cond("done eg_cairo_finale_battle"):
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_citadel_battle_028
    ……ラシードさんの四艘、ずっと、割らずにいてくれたんですね
    # speaker: eg_rashid
    あれは、舟大工の腕だ。人の腕を割って、中を確かめる者がいるかね
- else:
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_citadel_battle_018
    ラシードさんの四艘は……振ってみましたか
    # speaker: eg_rashid
    振った。音はしない。四艘とも
    # speaker: heroine
    # voice: eg_cairo_main_citadel_battle_019
    割って、確かめたりは
    # speaker: eg_rashid
    馬鹿を言いなさい。あれは、舟大工の腕だ。人の腕を割って、中を確かめる者がいるかね
}
// 写真（eg_album_c250）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: narrator
    ラシードはパンの最後のひとかけを口に入れ、膝の紙をきちんと四つに畳んだ。
- else:
    # speaker: narrator
    # photo: eg_album_c250 # photo_caption: 膝の紙を、きちんと四つに
    ラシードはパンの最後のひとかけを口に入れ、膝の紙をきちんと四つに畳んだ。
}
# speaker: eg_rashid
……あのハーゼムなら、やりかねんがね
# speaker: narrator
ラシードについて、城壁の上の見晴らしの台へ回った。眼下に、カイロの屋根が、霞の果てまで続いていた。
// 写真は、ルクソールより前に来た道（eg_album_c252）とルクソールの後に来た道（杖。eg_album_c252b）で分ける。行の文は同じ。
{ cond("city luxor"):
    # speaker: narrator
    # photo: eg_album_c252b # photo_caption: 高い壁にはさまれた細い道
    城壁沿いに歩いていくと、壁の切れ目から、下へ折れ曲がっていく細い道が見えた。両側を、高い壁にはさまれている。
- else:
    # speaker: narrator
    # photo: eg_album_c252 # photo_caption: 高い壁にはさまれた細い道
    城壁沿いに歩いていくと、壁の切れ目から、下へ折れ曲がっていく細い道が見えた。両側を、高い壁にはさまれている。
}
# speaker: narrator
ラシードは、そこで足を止めた。
# speaker: eg_rashid
あの下の門へ下りる道を、わたしは、一度も歩いたことがない
# speaker: eg_rashid
千八百十一年。祝いの式に、マムルークの長たちが招かれた。コーヒーでもてなされて、列を作って、あの坂を下りていった
# speaker: eg_rashid
門に着いたとき、何が起きたか

::: quiz eg_cairo_citadel_closed_gate
difficulty: medium
question: 「1811年、マムルークの長たちが、式に招かれてここへ来た」とラシードは静かに言います。「彼らはコーヒーを飲み、細い道を下りていった」。門で、何が起きたのでしょう？
answer: 門が閉められ、兵が壁の上から彼らを撃った。
answer: 新しい称号を与えられ、贈り物を持たされて家に帰された。
answer: 立ち去るのを拒み、1週間、城塞を乗っ取った。
correct: 1
hint: 式は、もてなしの形をしていた。長たちが坂を下りきった所で、それが変わった。
right: 1811年3月1日、ムハンマド・アリーは、息子の出陣を祝う式にマムルークの長たちを城塞へ招きました。長たちはコーヒーでもてなされ、列を作って細い坂道を下りました。門に着いたとき門が閉められ、両側の壁と屋根の上から兵が撃ちました。逃れた者は、ほとんどいなかったと伝えられます。
wrong: 長たちは、称号や贈り物を受け取って帰ったのでも、城塞に立てこもったのでもありません。坂を下りて門に着いたとき、門が閉められ、壁と屋根の上から撃たれました。逃れた者は、ほとんどいなかったと伝えられます。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: eg_rashid
    ……そうだ。門が閉められて、壁と屋根の上から撃たれた
- else:
    # speaker: eg_rashid
    門が閉められて、壁と屋根の上から撃たれたのだ
}
# speaker: eg_rashid
逃れた者は、ほとんどいなかった
# speaker: eg_rashid
もてなしの形をした、約束だった。……約束の形をした嘘ほど、高くつくものはない
# speaker: narrator
ラシードはそれきり黙った。{heroine_name}も、口を開かなかった。
# speaker: narrator
# se: pigeon_flutter
城壁の上から、鳩が一羽、飛び立った。
# speaker: narrator
しばらく、誰も、細い坂から目を離さなかった。
# speaker: narrator
# photo: eg_album_c254 # photo_caption: 折りたたみの椅子の警備の老人
見晴らしの台の端に、紺の制服の老人が、折りたたみの椅子を出して座っていた。足もとに、湯気の立つお茶のコップと、小さなラジオ。
# speaker: narrator
老人は、こちらの視線に気づくと、椅子から立ち上がった。外国の客を見つけた顔だった。
# speaker: eg_cairo_citadel_guard
外国の人。この城には、もっとすごい話がある。あの坂でな、一人だけ、助かった男がいるんだ
# speaker: narrator
# photo: eg_album_c255 # photo_caption: 見えない手綱
老人はお茶のコップを地面に置いた。両手で、見えない手綱を握る。
# speaker: eg_cairo_citadel_guard
どうやって逃げたと思う？

::: quiz eg_cairo_citadel_one_survivor
difficulty: medium
question: 「一人だけ、逃げた男がいる！」と警備の老人が、見えない手綱を握って言います。有名な話では、彼はどうやって逃げたと語られているでしょう？
answer: 暗くなるまで、モスクの中に隠れていた。
answer: 馬に乗ったまま、城壁から跳び下りた。
answer: 持っていた金で、見張りの兵を買収した。
correct: 2
hint: 心づけをもらう話し手が好むのは、聞いた人が忘れられない話。
right: 言い伝えでは、一人のマムルークが馬ごと城壁から跳び下り、馬は死んだが本人は助かった、と語られます。けれど別の話では、彼は遅れて門の外で待っていて、裏切りに気づいて逃げ、シリアへ渡りました。劇的な方が覚えられ、地味な方が本当かもしれません。
wrong: よく語られる言い伝えでは、彼は馬ごと城壁から跳び下りて助かりました。ただ別の話では、門の外で待っていて、異変に気づいて逃げた、とも伝わります。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: eg_cairo_citadel_guard
    そのとおり！　馬ごと、この壁から跳んだ。馬は死んで、男は助かった！
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: eg_cairo_main_citadel_battle_020
    ……あの高さから
- else:
    # speaker: eg_cairo_citadel_guard
    馬ごとだ！　馬ごと、この壁から跳んだ。馬は死んで、男は助かった！
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: eg_cairo_main_citadel_battle_021
    ……あの高さから
}
# speaker: narrator
老人は手綱を放して、得意そうに胸を張った。この話を、もう何百回も、人に聞かせてきた顔だった。
# speaker: eg_rashid
別の話もある。その男は遅れて、門の外で待っていた。様子がおかしいと気づいて、逃げた。シリアまで
# speaker: eg_cairo_citadel_guard
そっちの話じゃ、誰も壁を見上げんよ
# speaker: eg_rashid
劇的な話は、皆が覚える。地味な話は、たぶん本当だ
# speaker: narrator
老人は、手のひらを上に向けて、そっと差し出した。話の代金、という手だった。
// 写真（eg_album_c256）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: narrator
    ラシードは財布を出し、中を指でたしかめて、硬貨を一枚、きっちり置いた。
- else:
    # speaker: narrator
    # photo: eg_album_c256 # photo_caption: 話の値段、一枚きっちり
    ラシードは財布を出し、中を指でたしかめて、硬貨を一枚、きっちり置いた。
}
# speaker: eg_rashid
話の値段は、これが正しい
# speaker: eg_cairo_citadel_guard
……馬の分は？
# speaker: eg_rashid
跳んだかどうか分からん馬には、払わん
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_main_citadel_battle_022
ふふっ……
// 写真（eg_album_c257）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: narrator
    {heroine_name}が、自分の財布から、もう一枚出して置いた。老人は、ラシードに見せつけるように、その一枚を高く掲げた。
- else:
    # speaker: narrator
    # photo: eg_album_c257 # photo_caption: 高く掲げた一枚
    {heroine_name}が、自分の財布から、もう一枚出して置いた。老人は、ラシードに見せつけるように、その一枚を高く掲げた。
}
{
- quiz_score == 3:
    # speaker: eg_rashid
    三つとも。……ものを知らぬ相手では、なかったな
- quiz_score == 2:
    # speaker: eg_rashid
    二つ。取引の相手としては、まあ、足りる
- else:
    # speaker: eg_rashid
    一つか。だが、問いから逃げなかった。それも、値段のうちだ
}
# speaker: narrator
帰りぎわ、ラシードは中庭のほうを振り返った。モスクの屋根の向こうに、足場の時計塔の先が、少しだけのぞいている。
# speaker: eg_rashid
ナビーラは、四十年、わたしに一度も値引きをしなかった
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_citadel_battle_023
……一度も、ですか。四十年のお客さんなのに
# speaker: eg_rashid
対等の相手には、値引きはしない。値引きは、相手を下に見ることだ。……わたしも、あの人に、一ポンドも上乗せしなかった
# speaker: eg_rashid
だから、四十年、続いた
// 写真（eg_album_c258）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: narrator
    口ひげの下で、何かが少しだけ笑った。それから、いつもの顔に戻った。
- else:
    # speaker: narrator
    # photo: eg_album_c258 # photo_caption: 口ひげの下の笑い
    口ひげの下で、何かが少しだけ笑った。それから、いつもの顔に戻った。
}
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: eg_rashid
    どこへ行くにも、歩きなさい。歩けば、道の値段が分かる
- else:
    # speaker: eg_rashid
    なぞは、スフィンクスの前で出す。……来るときは、歩いてきなさい。歩けば、道の値段が分かる
}
// 写真は、ルクソールより前に来た道（eg_album_c259）とルクソールの後に来た道（杖。eg_album_c259b）で分ける。行の文は同じ。
{ cond("city luxor"):
    # speaker: narrator
    # leave: enemy
    # photo: eg_album_c259b # photo_caption: 「五十！」に首を振って
    ラシードは、坂のほうへ下りていった。坂の途中で、タクシーの運転手が声をかける。「五十！」。ラシードは首を振って、そのまま歩いていった。
- else:
    # speaker: narrator
    # leave: enemy
    # photo: eg_album_c259 # photo_caption: 「五十！」に首を振って
    ラシードは、坂のほうへ下りていった。坂の途中で、タクシーの運転手が声をかける。「五十！」。ラシードは首を振って、そのまま歩いていった。
}
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_citadel_battle_024
四十が、正しい値段なんだよね。……あの人、ずっと、ああなんだ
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
# photo: eg_album_c260 # photo_caption: 赤い水の大きなガラスの壺
城塞の坂を下りきった道ばたに、赤い水をなみなみと入れた、大きなガラスの壺の屋台が出ていた。
# speaker: eg_cairo_karkade_seller
# local_word: eg_cairo_word_karkade
カルカデ！　冷たいのがあるよ。温かいのもある
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_citadel_karkade_001
すごい色……。赤いジュース？
* [二つください。 # option: two]
    # money: -40
    # speaker: narrator
    # photo: eg_album_c261 # photo_caption: 注がれる赤
    売り子は器の口をひねり、氷の入ったコップに赤い水を注いだ。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_citadel_karkade_002
    甘い。……あと、少し酸っぱい。坂のあとに、ちょうどいい
    # speaker: eg_cairo_karkade_seller
    ハイビスカスの花だよ。暑い日は冷たく、寒い日は温かく
    # speaker: eg_cairo_karkade_seller
    それにね、結婚のお祝いのときは、これで乾杯するんだ
* [何でできているんですか。 # option: made_of]
    # set: eg_cairo_karkade_paper_cup
    # speaker: eg_cairo_karkade_seller
    ハイビスカスの花から作るんだ。氷で冷やしてね
    # speaker: narrator
    売り子は小さな紙コップに少しだけ注いで、差し出した。代金はいらない、と手を振る。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_citadel_karkade_003
    いいんですか？　……甘くて、少し酸っぱい
    # speaker: eg_cairo_karkade_seller
    うまいだろう。結婚のお祝いのときは、みんなでこれを乾杯するんだよ
* [お祝いの飲み物ですか。 # option: celebrations]
    # money: -40
    # speaker: heroine
    # voice: eg_cairo_citadel_karkade_004
    お祭りの飲み物みたいな色だもんね
    # speaker: eg_cairo_karkade_seller
    よく分かったね。結婚のお祝いのときは、これで乾杯するんだ
    # speaker: narrator
    # photo: eg_album_c261 # photo_caption: 注がれる赤
    売り子は笑って、二つのコップに注いだ。氷が鳴った。
    # speaker: eg_cairo_karkade_seller
    今日は結婚じゃなくても、乾杯していい
-
# speaker: heroine
# emotion: smile
# voice: eg_cairo_citadel_karkade_005
乾杯の色、なんだね
// 写真は、透明なコップ（eg_album_c262）と紙コップ（eg_album_c262b）で分ける。行の文は同じ。
{ cond("flag eg_cairo_karkade_paper_cup"):
    # speaker: narrator
    # photo: eg_album_c262b # photo_caption: 乾杯の色
    彼女はコップの中の赤を、日に透かして見た。それから口を開いて、また閉じた。
- else:
    # speaker: narrator
    # photo: eg_album_c262 # photo_caption: 乾杯の色
    彼女はコップの中の赤を、日に透かして見た。それから口を開いて、また閉じた。
}
# speaker: heroine
# emotion: shy
# voice: eg_cairo_citadel_karkade_006
……ううん。何でもない。おいしいね、って言おうとしただけ
-> END
