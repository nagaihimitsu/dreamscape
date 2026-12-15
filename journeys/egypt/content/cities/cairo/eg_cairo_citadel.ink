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
description: 丘の上の城塞と、オスマン朝風のモスク。中庭の止まった時計塔の下で、収集家のラシードが、腕時計と文字盤を見比べている。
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
丘のいちばん高い所に、丸屋根をいくつも重ねたモスクが立っている。両わきに、細くとがった塔が二本。
# speaker: heroine
# emotion: surprised
塔、鉛筆みたい。……ねえ、来る途中に見たモスクと、形が違わない？
# speaker: narrator
来る途中の塔は、四角や八角の段を積み上げて、てっぺんに小さな飾りを載せていた。
# speaker: narrator
ここの二本は、削りたての鉛筆のように、すうっと空を刺している。
# speaker: narrator
入口で靴を脱いで、中へ入った。
# speaker: narrator
# term: eg_term_alabaster
壁も四本の太い柱も、床から十一メートルほどの高さまで、乳白色の石に覆われていた。アラバスターだ。
# speaker: heroine
# emotion: happy
石なのに、ろうそくの色。……触ったら、温かそう
# speaker: narrator
大理石より柔らかく、それまでは壺のような小さな物に使われることの多い石だった。
# speaker: narrator
建てさせた人は、衰えていた国の石の仕事を盛り返そうと、この石を使うと言って譲らなかったという。
# speaker: narrator
見上げると、真ん中の大きな丸屋根に、半分の丸屋根が四つ寄りかかり、四隅にまた小さな丸屋根が載っている。
# speaker: narrator
大きな丸屋根の内側は、金の模様で埋まっていた。
# speaker: narrator
天井から何本もの鎖が下りてきて、輪になった灯りを低く吊っている。
# speaker: heroine
# reaction: heroine,smile,music
大きい丸屋根に、小さいのがみんなで寄りかかってる。……家族写真みたい
# speaker: narrator
# term: eg_term_muhammad_ali
祈りの間の隅に、青銅の透かしの柵がある。その奥に、このモスクを建てたムハンマド・アリーが眠っている。
# speaker: narrator
外の中庭へ出ると、真ん中に、木の屋根をかぶった清めの泉。
# speaker: narrator
その向こうの壁の上に、時計塔が立っていた。塔は工事の足場に囲まれている。
# speaker: heroine
# emotion: surprised
モスクに、時計塔？　……あれだけ、なんだか、ヨーロッパの駅みたい
# speaker: narrator
足場の隙間から、大きな文字盤が見えた。針は、さっきから同じ所を指したままだった。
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
時計塔の下の日陰のベンチに、白い口ひげの老人が座っていた。膝に、パンの包み紙を広げている。
# speaker: narrator
左の手首の腕時計と、足場の中の文字盤を、かわるがわる見比べていた。
{ cond("city luxor"):
    # speaker: narrator
    ベンチの端に、杖が一本、立てかけてある。右の足首には、まだ白い布が巻いてあった。
}
# speaker: heroine
# emotion: surprised
……ラシードさん？
# speaker: eg_rashid
# introduce: eg_rashid
静かに。……あと、十秒だ
# speaker: narrator
ラシードは腕時計から目を離さない。{heroine_name}も、つられて息を止めた。
# speaker: eg_rashid
……今だ。あの針と、わたしの針が、ぴたりと重なった
# speaker: heroine
# reaction: heroine,surprised,exclamation
合ってる！
# speaker: eg_rashid
止まった時計も、一日に二度は正しい。わたしは年に一度、その二度のうちの一度を、見に来る
# speaker: heroine
# emotion: teasing
……それ、わざわざ坂を上って見に来るほどのことですか
# speaker: eg_rashid
馬鹿を言いなさい。あれは、この国でいちばん高くついた時計だ
# speaker: narrator
言ってから、ラシードは口ひげの下で、むっと口を結んだ。財布を出して、一ポンドの硬貨を一枚、{heroine_name}の手のひらに置く。
# speaker: heroine
# reaction: heroine,surprised,question
……これは？
# speaker: eg_rashid
「馬鹿」の分だ。言いすぎた。言いすぎた分は、払う
# speaker: heroine
# reaction: heroine,smile,music
……まいど、ありがとうございます
# speaker: eg_rashid
わたしは、ものを知らぬ者とは取引をしない
# speaker: eg_rashid
……あの時計は、フランスの王からの贈り物だ。ただでもらったわけではない。エジプトは、お返しに何を渡したか

::: quiz eg_cairo_citadel_clock_exchange
difficulty: easy
question: 収集家のラシードが、足場の中の止まった時計塔を見上げます。「あれは、この国でいちばん高くついた時計だ。フランスの王からの贈り物だがな」。エジプトは、お返しにフランスへ何を贈ったと言われているでしょう？
answer: フランス軍のための、200頭のアラブ馬。
answer: 城塞の金の玉座。いまはパリの博物館にある。
answer: ルクソール神殿のオベリスク。いまはパリに立っている。
correct: 3
hint: エジプトは、時計よりずっと古い時代の物を差し出した。
right: 時計は1846年ごろ、フランス王ルイ・フィリップから贈られました。その代わりにエジプトが渡したのが、ルクソール神殿のオベリスク。いまパリのコンコルド広場に立っています。時計は長く動かず、後にファルーク王が修理させました。三千年の石の柱と、時計の取り替えっこです。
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
三千年の石と、長いこと動かなかった時計。わたしの店でこんな取引をした者がいたら、その日のうちに暇を出す
# speaker: heroine
# emotion: teasing
じゃあ、ラシードさんなら、オベリスクにいくらつけます？
# speaker: eg_rashid
つけられん。……値段のつけられない物を、取引に出してはいけない。商人の、最初の決まりだ
# speaker: eg_rashid
しかも、あの柱には片割れがいる。神殿の門の前に、二本で一対で立っていた
# speaker: eg_rashid
片方だけが海を渡って、もう片方は、今もルクソールに立っている
# speaker: heroine
# emotion: surprised
二本で、一対……
# speaker: narrator
{heroine_name}が、バッグの上から舟に触れた。
# speaker: narrator
ハーゼムの祖父が彫った十二艘の舟も、そうだった。上りの舟と、下りの舟。二つで一組。
{
- cond("done eg_cairo_finale_battle"):
    # speaker: heroine
    # emotion: serious
    台地では、ありがとうございました。……ラシードさんの四艘、ずっと、割らずにいてくれたんですね
    # speaker: eg_rashid
    あれは、舟大工の腕だ。人の腕を割って、中を確かめる者がいるかね
- else:
    { cond("done eg_cairo_main_great_sphinx_battle"):
        # speaker: heroine
        # emotion: serious
        ラシードさんの四艘の舟のこと、聞いてもいいですか
        # speaker: eg_rashid
        なぞは、もう出した。……舟の話なら、少しだけだ
    - else:
        # speaker: heroine
        # emotion: serious
        手紙の最後の行の、なぞなぞのこと……それと、ラシードさんの四艘の舟のこと、聞いてもいいですか
        # speaker: eg_rashid
        なぞは、スフィンクスの前で、と言った。約束は、場所ごと守る。……舟の話なら、少しだけだ
    }
    # speaker: narrator
    ナビーラの手紙で、にじまずに読めた三つの言葉。「金は」「舟の腹」「十二」。
    # speaker: narrator
    その十二艘のうち、四艘を、ラシードはもう買い集めている。
    # speaker: heroine
    四艘は……振ってみましたか
    # speaker: eg_rashid
    振った。音はしない。四艘とも
    # speaker: heroine
    割って、確かめたりは
    # speaker: eg_rashid
    馬鹿を——
    # speaker: narrator
    ラシードはそこで口を閉じた。{heroine_name}は、もう手のひらを上に向けて差し出している。
    # speaker: eg_rashid
    ……まだ、言い終わっておらん
    # speaker: heroine
    # emotion: teasing
    「馬鹿を」までは、言いました
    # speaker: narrator
    ラシードは財布をのぞいて、五十ピアストルの硬貨を一枚つまみ出した。一ポンドの、ちょうど半分だ。
    # speaker: eg_rashid
    半分しか言っていない。半分だ
    # speaker: eg_rashid
    ……あれは、舟大工の腕だ。人の腕を割って、中を確かめる者がいるかね
    # speaker: heroine
    # reaction: heroine,teasing,music
    ハーゼムさんなら、割りそう
    # speaker: eg_rashid
    だから、あの男には見せん
}
# speaker: narrator
ラシードは膝の上のパンの紙を、きちんと四つに畳んで立ち上がった。
{ cond("city luxor"):
    # speaker: narrator
    杖を取って、中庭の回廊のほうへ歩いていく。足首をかばいながら、歩幅は変えなかった。
- else:
    # speaker: narrator
    中庭の回廊のほうへ、まっすぐ歩いていく。
}
# speaker: eg_rashid
塔の形には、気づいたか
# speaker: heroine
はい。鉛筆みたいだなって。町の塔と、ぜんぜん違う
# speaker: eg_rashid
鉛筆は、イスタンブールの形だ。丸屋根の重ね方も、この中庭も、向こうの都の、スルタンの大モスクにならった
# speaker: eg_rashid
わたしは四十年、外国から品物を入れて商売をしてきた。……よそから入れた形には、必ず、入れた者の言い分がある
# speaker: eg_rashid
ムハンマド・アリーは、形の上では、オスマンのスルタンの家来だ。エジプトを任された総督にすぎん
# speaker: eg_rashid
最初の設計は、フランスの技師が引いた、カイロの昔ながらの形だった
# speaker: eg_rashid
それを退けて、家来が、主君の都の形で、町のいちばん高い所に建て直させた
# speaker: eg_rashid
……さて、そのころ、家来と主君は、どういう間柄だったか

::: quiz eg_cairo_citadel_ottoman_form
difficulty: medium
question: ムハンマド・アリーは、形の上ではオスマン帝国のスルタンに仕えるエジプト総督でした。フランス人技師のカイロ風の設計を退け、1832年、イスタンブールの大モスクの形で工事をやり直させます。そのころ、彼と主君のスルタンは、どんな間柄だったでしょう？
answer: シリアをめぐって、戦争をしていた。
answer: スルタンが、彼の娘を妃に迎えたばかりだった。
answer: スルタンが、モスクの工事の費用を出していた。
correct: 1
hint: 彼は、スルタンを助けて戦った見返りに、ある土地をほしがっていた。
right: ムハンマド・アリーは、ギリシャ独立戦争でスルタンを助けた見返りにシリアを求め、1831年から1833年まで主君のオスマン帝国と戦いました。モスクの工事が、イスタンブールのシェフザーデ・モスクやスルタン・アフメト・モスクと同じ配置でやり直されたのは、そのさなかの1832年です。それまでのカイロのオスマン時代の建物は、オスマン風とマムルーク風を混ぜていましたが、このモスクはすっかりオスマンの形です。主君の都の形を選んだ意味は、主君に挑む野心の印、エジプトを越えたイスラーム世界とのつながり、古いマムルークの時代との決別など、学者の読み方が分かれます。
wrong: 婚礼でも、費用の援助でもありません。ムハンマド・アリーは、ギリシャ独立戦争でスルタンを助けた見返りにシリアを求め、1831年から1833年まで主君と戦っていました。モスクの工事がイスタンブールの形でやり直されたのは、そのさなかの1832年です。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: eg_rashid
    そう。主君と戦争をしながら、主君の都の形で建てさせた
- else:
    # speaker: eg_rashid
    戦争だ。主君と戦いながら、主君の都の形で建てさせたのだ
}
# speaker: eg_rashid
手伝った代金に、シリアをくれと言った。くれなかったから、取りに行った
# speaker: eg_rashid
……払われない代金を、取り立てに行ったわけだ。商人としては、気持ちが分からんでもない
# speaker: heroine
# emotion: teasing
けんかの相手の服を着て、けんかしに行ったみたい
# speaker: narrator
ラシードの眉が、ぴくりと上がった。財布が、また出てきた。
# speaker: eg_rashid
うまいことを言う。……一ポンド
# speaker: heroine
# reaction: heroine,surprised,question
え、ほめても払うんですか
# speaker: eg_rashid
いい言葉には、値段がある。値段のある物には、払う
# speaker: eg_rashid
旅行の案内には、もっと威勢のいい話が書いてある
# speaker: eg_rashid
スルタンでなければ、二本のミナレットを建ててはいけない決まりがあった。だから二本建てたのは、主君への挑戦だった、と
# speaker: heroine
# reaction: heroine,smile,exclamation
かっこいい
# speaker: eg_rashid
かっこいい話ほど、証文がない
# speaker: eg_rashid
昔のイスタンブールで、ミナレットの数や中庭が、建てた者の位を表したのは本当らしい
# speaker: eg_rashid
だが、この時代に二本が禁じられていたという書きつけは、まだ誰も見せてくれん。……証文のない話は、買わん
{ cond("city luxor"):
    # speaker: narrator
    ラシードは、杖の先で、中庭の石の床を、とん、と叩いた。
- else:
    # speaker: narrator
    ラシードは、靴の先で、中庭の石の床を、とん、と叩いた。
}
# speaker: eg_rashid
それと、足もとだ。ここには、十四世紀のはじめに、マムルークのスルタンが建てた宮殿があった
# speaker: eg_rashid
赤と黒の石を縞に積んだ、縞の宮殿だ
# speaker: eg_rashid
ムハンマド・アリーは、それを壊して、瓦礫で台をこしらえて、その上にこれを建てた
# speaker: eg_rashid
古い家の上に、よそから入れた形の、新しい家を
# speaker: heroine
# emotion: surprised
この下に、縞の宮殿……
# speaker: narrator
{heroine_name}は、自分の足もとを、そっと見下ろした。白い石の床は、何も言わなかった。
{
- quiz_score == 2:
    # speaker: eg_rashid
    二つとも。……ものを知らぬ相手では、なかったな
- quiz_score == 1:
    # speaker: eg_rashid
    一つ。取引の相手としては、まあ、足りる
- else:
    # speaker: eg_rashid
    外したな。だが、問いから逃げなかった。それも、値段のうちだ
}
# speaker: narrator
帰りぎわ、{heroine_name}は手のひらを開いた。今日もらった硬貨が、日に光っている。
# speaker: heroine
# emotion: smile
これ、お返しします
# speaker: eg_rashid
受け取った物は、受け取った物だ
# speaker: heroine
今日のは、取引じゃなくて、おしゃべりなので。……おしゃべりに値段をつけたら、続かなくなりそうだから
# speaker: narrator
ラシードは、差し出された硬貨を、しばらく黙って見ていた。
# speaker: eg_rashid
……ナビーラと、同じことを言う
# speaker: heroine
# reaction: heroine,surprised,question
ナビーラさんも？
# speaker: eg_rashid
舟の値段は、四十年、一ポンドも引かなかった。わたしも、一ポンドも上乗せしなかった
# speaker: eg_rashid
……だが、工房でしゃべった分には、一度も請求が来なかった
# speaker: eg_rashid
値段のある話と、ない話がある。あの人は、その区別のつく人だった
# speaker: narrator
ラシードは硬貨を一枚ずつ受け取って、財布にしまった。口ひげの下で、何かが少しだけ笑った。
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: eg_rashid
    では。……あの時計が次に正しくなるのは、十二時間後だ。それまでは、待たん
- else:
    # speaker: eg_rashid
    なぞは、スフィンクスの前で出す。……来るときは、時刻を守りなさい。あの時計より、正確に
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
もう、ずれてる。……あの人、年に一度って言ってたけど、明日も見比べに来そう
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
