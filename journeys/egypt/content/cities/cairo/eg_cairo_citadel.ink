INCLUDE modules.ink
-> DONE

// シタデルとムハンマド・アリー・モスクの場所のファイル。
// ここは何か：サラディンが築いた丘の上の城塞と、その中に19世紀にムハンマド・アリーが建てた、イスタンブール風のモスク。
// 見どころ（歩く順）：中庭の清めの泉と時計塔（クイズ1：オベリスクとの交換）→ 祈りの間のアラバスターの壁 → 丸屋根（クイズ2：主君と戦いながら主君の都の形で）→ 柵の奥の墓。
// コツ：券と時間（外国の大人は550ポンド、最後の入場は16時。値段は約束の人、ラシードが言う）。モスクでは靴を脱ぐ。
// 調べは research/egypt-myth-20261213/sites/cairo_citadel_islamic.md の1章、research/egypt-cairo-20261129/main.md の5章。

::: observation cairo_citadel
name: シタデルとムハンマド・アリー・モスク
description: 丘の上の城塞と、オスマン朝の形のモスク。中庭の時計塔の下で、収集家のラシードが、足場の奥の文字盤を見上げている。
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
line: 1ポンドの半分にあたる金色の硬貨。アラビア数字で「٥٠」と刻まれている。
image: eg_img_term_coin_50_piastres
photo_note: Sara Adel Sayed さんが2019年に撮った写真です（Wikimedia Commons、CC BY-SA 4.0）。並べて撮った何枚かの硬貨のうちの1枚です
:::

// 観光案内（本筋の場面が最初に呼ぶ）。ここは何か（サラディンの城塞と、ムハンマド・アリーのモスク）→ 見たい三つ → 靴を脱いで中庭 → 清めの泉 → 時計塔。
=== eg_cairo_citadel_guide ===
# background: eg_bg_cairo_citadel
# speaker: narrator
長い坂を上りきると、丘のてっぺんに、丸屋根を重ねた大きなモスクが立っていた。両わきに、鉛筆のように細くとがった塔が二本そびえている。
# speaker: heroine
# term: eg_term_muhammad_ali
ここがシタデル。八百年以上前に、サラディンという王さまが築いた、丘の上のお城だよ。あのモスクは、お城の中に、十九世紀にムハンマド・アリーが建てたの
# speaker: heroine
# emotion: teasing
今日見たいのは三つ。中庭の時計塔と、白い石の壁と、大きな丸屋根
# speaker: narrator
# term: eg_term_shoes
モスクの入口で靴を脱いで、手に持って中庭へ入った。回廊に囲まれた広い中庭の真ん中に、木の屋根をかぶった泉がある。
# speaker: heroine
お祈りの前に、体を清めるための泉だよ。屋根の裏にも、絵が描いてあるね
# speaker: narrator
# term: eg_term_clock_tower
中庭の奥の壁の上に、工事の足場に囲まれた時計塔が立っていた。
# speaker: heroine
# emotion: surprised
モスクに時計塔？　あれだけ、ヨーロッパの駅みたい
# speaker: heroine
# emotion: teasing
いちばん上の階は、お茶を飲む部屋になってるんだって。時計の中でお茶なんて、ちょっとうらやましい
->->

// 本筋。時計塔の下のラシード（値段は約束の人）が案内役になる。
// 時計塔（クイズ1：オベリスクとの交換）→ 券と時間のコツ → 祈りの間のアラバスター → 丸屋根とイスタンブールの形（クイズ2）→ 柵の奥の墓 →
// 硬貨を返す → 主人公の選択（いちばんよかった所）。
=== eg_cairo_main_citadel_battle ===
# scene
# title: 高くついた時計
# when: flag eg_letter_read_1
# on_done: count cairo_stories
# person: eg_rashid
# observe: cairo_citadel
-> eg_cairo_citadel_guide ->
# background: eg_bg_cairo_citadel
# speaker: narrator
# term: eg_term_clock_tower
時計塔の下のベンチに、白い口ひげの老人が座っていた。足場の奥の文字盤を、じっと見上げている。
# speaker: heroine
# emotion: surprised
……ラシードさん？
# speaker: eg_rashid
# introduce: eg_rashid
やあ。わたしは坂の下から歩いてきた。車には乗らん
# speaker: heroine
# emotion: teasing
ラシードさんも、時計を見に来たんですか？
# speaker: eg_rashid
年に一度、ここへ来る。あの時計の値段を、思い出しにな
# speaker: heroine
# reaction: heroine,surprised,question
時計の、値段？
# speaker: eg_rashid
そうだ。あれは、この国でいちばん高くついた時計なのだ。フランスの王からの贈り物だが、ただではない。エジプトは、引き換えに何を渡したと思うかね

::: quiz eg_cairo_citadel_clock_exchange
difficulty: easy
question: 中庭の時計塔の時計は、フランスの王からの贈り物でした。エジプトは、引き換えに何を渡したでしょう？
answer: フランス軍のための、200頭のアラブ馬。
answer: 城塞の金の玉座。いまはパリの博物館にある。
answer: ルクソール神殿のオベリスク。いまはパリに立っている。
correct: 3
hint: エジプトが渡したのは、時計よりずっと古い時代の物でした。
right: 時計は1846年ごろ、フランス王ルイ・フィリップから贈られました。引き換えに渡したのは、ルクソール神殿のオベリスク。三千年以上前の石の柱が、今はパリのコンコルド広場に立っています。
wrong: 馬でも玉座でもなく、ルクソール神殿のオベリスクでした。三千年以上前の石の柱が、今はパリのコンコルド広場に立っています。時計のほうは、長いあいだ動きませんでした。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: eg_rashid
    # term: eg_term_obelisk
    そう。ルクソール神殿の、石の柱だ。今はパリの広場に立っている
- else:
    # speaker: eg_rashid
    # term: eg_term_obelisk
    オベリスクだ。ルクソール神殿の石の柱を一本、パリへ渡した
}
# speaker: eg_rashid
三千年以上前の石の柱と、長いこと動かなかった時計の取り替えだ。わたしが商売をしていたころなら、こんな取引をした者は、その日のうちに辞めさせた
# speaker: heroine
# emotion: teasing
じゃあ、ラシードさんなら、オベリスクにいくらつけます？
# speaker: eg_rashid
つけられん。値段のつけられない物を、取引に出してはいけない
# speaker: heroine
ここの券は、ちゃんと値段がついてましたね。けっこう高かったです
# speaker: eg_rashid
# term: eg_term_pound
外国の大人は一人五百五十ポンド。最後に入れるのは、午後四時だ
# speaker: eg_rashid
高いと思うなら、早く来て、四時までたっぷり見ることだ。値段は約束だ。払った分は、見て取り返しなさい
# speaker: narrator
ラシードは立ち上がって、祈りの間の入口へ歩きだした。
# speaker: narrator
# term: eg_term_alabaster
中へ入ると、壁も四本の太い柱も、見上げるほど高い所まで、乳白色の石で覆われていた。
# speaker: eg_rashid
アラバスターだ。それまでは、壺のような小さな物に使われていた、柔らかい石だよ
# speaker: eg_rashid
ムハンマド・アリーは、すたれかけた国の石細工を立て直そうと、わざわざこの石を使わせた
# speaker: eg_rashid
わたしは、人の手で作った物を集めている。この壁は、持って帰れない中では、いちばんいい手仕事だ
# speaker: heroine
# emotion: teasing
持って帰れたら、買うんですか？
# speaker: eg_rashid
言い値が正しければな。わたしは、一ポンドもまけさせないし、一ポンドも多く払わない
# speaker: heroine
# emotion: happy
石なのに、ろうそくみたいな色。触ったら温かそう
# speaker: narrator
見上げると、真ん中の大きな丸屋根に、半分に切ったような丸屋根が四つ寄りかかっていた。内側は一面、金の模様だ。天井からは、大きな輪の形の灯りがいくつも下がっている。
# speaker: heroine
# reaction: heroine,smile,music
大きい丸屋根に、小さい丸屋根がみんなで寄りかかってる。家族写真みたい
# speaker: heroine
# emotion: surprised
灯りが全部ついたら、星空みたいなんだろうな
# speaker: eg_rashid
# term: eg_term_ottoman
あの丸屋根の重ね方も、外の鉛筆の形の塔も、イスタンブールの大モスクの形だ。カイロの昔からのモスクとは、まるで違う
# speaker: eg_rashid
# term: eg_term_sultan
ムハンマド・アリーは、形の上ではオスマン帝国のスルタンの家来だった。……さて、このモスクを主君の都の形で建てさせたころ、家来と主君はどういう間柄だったと思うかね

::: quiz eg_cairo_citadel_ottoman_form
difficulty: medium
question: ムハンマド・アリーは、形の上ではオスマン帝国のスルタンに仕えるエジプトの総督でした。1832年、彼はモスクの工事を、主君の都イスタンブールの大モスクの形でやり直させます。そのころ、彼と主君は、どんな間柄だったでしょう？
answer: シリアをめぐって、戦争をしていた。
answer: スルタンが、彼の娘を妃に迎えたばかりだった。
answer: スルタンが、モスクの工事の費用を出していた。
correct: 1
hint: 彼は、スルタンを助けて戦ったお礼に、ある土地をほしがっていました。
right: ムハンマド・アリーは、スルタンを助けて戦った見返りにシリアを求め、1831年から1833年まで主君と戦いました。工事がイスタンブールの形でやり直されたのは、そのさなかの1832年です。
wrong: 婚礼でも、費用の援助でもありません。ムハンマド・アリーはシリアを求めて、主君と戦っていました。工事がイスタンブールの形でやり直されたのは、その戦争のさなかです。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: eg_rashid
    そう。主君と戦争をしながら、その主君の都の形でモスクを建てさせたのだ
- else:
    # speaker: eg_rashid
    戦争だ。主君と戦いながら、その主君の都の形でモスクを建てさせたのだ
}
# speaker: heroine
# emotion: teasing
けんかの相手の服を着て、けんかしに行ったみたいですね
# speaker: narrator
# term: eg_term_coin_50_piastres
ラシードの眉が、ぴくりと上がった。それから財布を出して、五十ピアストルの硬貨を一枚、{heroine_name}の手のひらに置いた。
# speaker: eg_rashid
うまいことを言う。いい言葉には、値段がある
# speaker: heroine
# reaction: heroine,surprised,question
え、ほめても払うんですか
{
- quiz_score == 2:
    # speaker: eg_rashid
    二問とも正解か。ものを知らぬ相手では、なかったな
- quiz_score == 1:
    # speaker: eg_rashid
    一問正解か。話の相手としては、まあ足りる
- else:
    # speaker: eg_rashid
    二問とも外したな。だが、問いから逃げなかった。それも値段のうちに入れておこう
}
# speaker: eg_rashid
あの丸屋根は、一度ひびが入って傷んだ。壊す前に色と模様を写しておいて、元と同じ形で建て直したものだ
# speaker: narrator
正面の、祈る方角を示すくぼみの両わきに、説教のための高い壇が二つあった。大きいのは緑と金の木の壇、小さいのは白い石の壇だ。
# speaker: eg_rashid
木のほうが、建てたときの物だ。白いほうは、建て直したあとに、ファルーク王が贈った
# speaker: eg_rashid
古い壇は、くぼみから遠すぎる。王はそう言って、もう一つ作らせた。……自分の名前も、ちゃんと扉に入れてな
# speaker: heroine
# emotion: teasing
贈り物に名前を入れるの、ラシードさんなら値段を下げそう
# speaker: eg_rashid
下げん。名前の分だけ、値打ちが上がることもある
# speaker: narrator
# term: eg_term_muhammad_ali
祈りの間の隅に、青銅の透かし彫りの柵がある。その奥に、このモスクを建てたムハンマド・アリーが眠っている。
# speaker: heroine
# emotion: serious
自分で建てたモスクの中で、眠ってるんだね
# speaker: eg_rashid
柵と、背の高い大理石の墓石は、孫が足したものだ。孫の代まで、注文が続いたわけだ
# speaker: narrator
外へ出る前に、{heroine_name}は手のひらの硬貨を、ラシードに差し出した。
# speaker: heroine
# emotion: smile
これ、お返しします。今日のは取引じゃなくて、おしゃべりなので
# speaker: eg_rashid
……ナビーラと、同じことを言うのだな。ハーゼムの祖母だ。あの人も、工房で長話をした分の代金は、一度も取らなかった
# speaker: narrator
# leave: enemy
ラシードは硬貨を財布にしまうと、坂のほうへ歩いて下りていった。口ひげの下で、口もとが少しだけ笑っていた。
# speaker: narrator
二人は、モスクのわきの見晴らし台へ出た。丘の下に町の屋根がどこまでも続き、すぐ下に、大きな石の箱のようなモスクが見える。
# speaker: heroine
# term: eg_term_sultan_hasan
あれが、スルタン・ハサン・モスク。上から見ると、こんなに近いんだね
{ cond("done eg_cairo_main_islamic_cairo_battle"):
    # speaker: heroine
    # emotion: teasing
    あの門の前から、ここを見上げたよね。……ほんとに、お城から丸見えだ
- else:
    # speaker: heroine
    # emotion: teasing
    坂を下りたら、すぐそこだよ。次は、あそこにも行ってみよう
}
# speaker: heroine
ねえ、今日の三つのうち、どれがいちばんよかった？
* [「時計塔」 # option: clock]
    # speaker: heroine
    # emotion: teasing
    いちばん高くついた時計だもんね。……わたしなら、オベリスクは渡さないけど
    # speaker: heroine
    # emotion: smile
    次に来るときは、上の部屋でお茶を飲もうね
* [「アラバスターの壁」 # option: alabaster]
    # speaker: heroine
    # emotion: happy
    わたしも。……こっそり触ったら、ほんとにちょっと温かかったよ
    # speaker: heroine
    # emotion: smile
    ラシードさんの言うとおりだね。持って帰れないから、よく見ておかないと
* [「丸屋根を見上げてる君」 # option: her]
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……それ、三つに入ってないよ。……でも、ありがと
    # speaker: heroine
    # emotion: teasing
    ちゃんと見なかった分は、券の値段を取り返せてないからね。もう一回、中を見てこよう
-
-> observe ->
-> END

// 本筋の後の寄り道（城塞の坂の下のカルカデ売り）。飲み物の案内：ハイビスカスの花の飲み物で、冷たいのも温かいのもある。結婚のお祝いの乾杯にも使う。
// どの選択でも、結婚のお祝いの乾杯の話を聞く（告白のデートが seen で読む）。
// 出典は scenes/catalog.json（この knot の ID）。写真は、透明なコップ（eg_album_c262）と紙コップ（eg_album_c262b）で分ける。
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
すごい色……。赤いジュースかな？
* [二つください。 # option: two]
    # money: -40
    # speaker: eg_cairo_karkade_seller
    # photo: eg_album_c261 # photo_caption: コップに注がれる、赤いカルカデ
    ハイビスカスの花から作るんだ。結婚のお祝いのときは、これで乾杯するんだよ
    # speaker: heroine
    # emotion: happy
    甘い。それに、少し酸っぱい。坂を下りてきたあとに、ちょうどいいね
* [何でできているんですか。 # option: made_of]
    # set: eg_cairo_karkade_paper_cup
    # speaker: narrator
    売り子は「ハイビスカスの花だよ」と言って、紙コップに少しだけ注いでくれた。お金はいらない、と手を振っている。
    # speaker: eg_cairo_karkade_seller
    うまいだろう。結婚のお祝いのときは、みんなでこれで乾杯するんだよ
* [お祝いの飲み物ですか。 # option: celebrations]
    # money: -40
    # speaker: heroine
    # voice: eg_cairo_citadel_karkade_004
    お祭りの飲み物みたいな色だもんね
    # speaker: eg_cairo_karkade_seller
    # photo: eg_album_c261 # photo_caption: コップに注がれる、赤いカルカデ
    よく分かったね。結婚のお祝いのときは、これで乾杯するんだ。……お祝いじゃなくても、乾杯していいんだよ
-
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
