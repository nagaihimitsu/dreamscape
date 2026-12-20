INCLUDE modules.ink
-> DONE

// シタデルとムハンマド・アリー・モスクの場所のファイル。
// 観光案内 → 本筋「時計のお返し」（収集家ラシード）→ 観察 → 本筋の後の寄り道（坂の下のカルカデ売り）。
// 芯：止まった時計が一日に二度だけ正しくなる瞬間を見に来たラシード。値段は約束の人で、言いすぎた分・うまいことを言われた分は硬貨で払う。
//   彼女は終わりに、もらった硬貨を「おしゃべりなので」と返し、ラシードは「ナビーラと同じことを言う」。
// クイズは2問：時計と引き換えのオベリスク／主君と戦いながら主君の都の形で建てたモスク。
// 調べは research/egypt-myth-20261213/sites/cairo_citadel_islamic.md の1章（MA1・MA2・MA4・MA5・MA7）。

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
line: 1ポンドの半分にあたる金色の硬貨。アラビア数字で「٥٠」と刻まれている。
image: eg_img_term_coin_50_piastres
photo_note: Sara Adel Sayed さんが2019年に撮った写真です（Wikimedia Commons、CC BY-SA 4.0）。並べて撮った何枚かの硬貨のうちの1枚です
:::

// 観光案内（本筋の場面が最初に呼ぶ）。鉛筆の形の塔、アラバスターの壁、寄りかかる丸屋根、止まった時計塔。
=== eg_cairo_citadel_guide ===
# background: eg_bg_cairo_citadel
# speaker: narrator
長い坂を上りきると、丘のてっぺんに、丸屋根を重ねたモスクが立っていた。両わきに、細くとがった塔が二本そびえている。
# speaker: heroine
# emotion: surprised
あの塔、鉛筆みたい。来る途中に見たモスクの塔と、形が違うね
# speaker: narrator
# term: eg_term_shoes
# term: eg_term_alabaster
靴を脱いで中へ入ると、壁も太い柱も、乳白色の石で覆われていた。アラバスターという石だ。
# speaker: heroine
# emotion: happy
石なのに、ろうそくみたいな色。触ったら温かそう
# speaker: narrator
見上げると、真ん中の大きな丸屋根に、半分に切ったような丸屋根が四つ寄りかかっていた。内側は一面、金の模様だ。
# speaker: heroine
# reaction: heroine,smile,music
大きい丸屋根に、小さい丸屋根がみんなで寄りかかってる。家族写真みたい
# speaker: narrator
# term: eg_term_muhammad_ali
祈りの間の隅の、青銅の柵の奥に、このモスクを建てたムハンマド・アリーが眠っている。
# speaker: narrator
# term: eg_term_clock_tower
外の中庭へ出ると、壁の上に、工事の足場に囲まれた時計塔が立っていた。
# speaker: heroine
# emotion: surprised
モスクに時計塔？　あれだけ、ヨーロッパの駅みたい
# speaker: narrator
足場のすき間から、大きな文字盤が見えた。針は、さっきからずっと同じ所を指したままだ。
->->

// 本筋。止まった時計の前のラシード。時計と引き換えのオベリスク（二本で一組）→ 彼女の舟と「馬鹿を——」の半分の硬貨 →
// 塔の形とムハンマド・アリー → 硬貨を返す。主人公の選択は置かない（問いを立てるのは彼女）。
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
時計塔の下のベンチに、白い口ひげの老人が座っていた。左の手首の腕時計と、足場の奥の文字盤を、かわるがわる見比べている。
# speaker: heroine
# emotion: surprised
……ラシードさん？
# speaker: eg_rashid
# introduce: eg_rashid
静かに。あと十秒だ
# speaker: narrator
{heroine_name}も、つられて息を止めた。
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
# term: eg_term_pound
言ってから、ラシードはむっと口を結んだ。それから財布を出して、一ポンドの硬貨を一枚、{heroine_name}の手のひらに置いた。
# speaker: heroine
# reaction: heroine,surprised,question
……これは？
# speaker: eg_rashid
「馬鹿」と言った分だ。言いすぎた分は、払うことにしている
# speaker: heroine
# reaction: heroine,smile,music
……まいど、ありがとうございます
# speaker: eg_rashid
あの時計は、フランスの王からの贈り物だ。だが、ただではない。エジプトは、この時計と引き換えに何を渡したと思うかね

::: quiz eg_cairo_citadel_clock_exchange
difficulty: easy
question: 中庭の時計塔の時計は、フランスの王からの贈り物でした。ラシードは「この国でいちばん高くついた時計」だと言います。エジプトは、引き換えに何を渡したと言われているでしょう？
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
三千年以上前の石の柱と、長いこと動かなかった時計の取り替えだ。わたしの店でこんな取引をした者がいたら、その日のうちに辞めさせる
# speaker: heroine
# emotion: teasing
じゃあ、ラシードさんなら、オベリスクにいくらつけます？
# speaker: eg_rashid
つけられん。値段のつけられない物を、取引に出してはいけない
# speaker: eg_rashid
しかも、あの柱は、神殿の門の前に二本で一組で立っていたのだ。片方だけが海を渡って、もう片方は、今もルクソールにある
# speaker: heroine
# emotion: surprised
二本で、一組……
# speaker: narrator
{heroine_name}は、バッグの上から、中の舟にそっと触れた。ハーゼムのおじいさんが彫った舟も、帆を上げた上り舟と、帆を下ろした下り舟の、二艘で一組だ。
# speaker: eg_rashid
あんたの舟だな。……わたしが十倍出すと言っても、売らなかった舟だ
# speaker: heroine
# emotion: smile
初めて自分で値切って買った舟ですから。ハーゼムさんは、すぐ開けたがるけど
# speaker: heroine
# emotion: teasing
手紙がちゃんと読めるまでは、開けません。……ラシードさんなら、割って中を確かめます？
# speaker: eg_rashid
馬鹿を——
# speaker: narrator
ラシードはそこで口を閉じた。{heroine_name}は、もう手のひらを上に向けて差し出している。
# speaker: heroine
# emotion: teasing
「馬鹿を」までは言いました
# speaker: narrator
# term: eg_term_coin_50_piastres
ラシードは財布をのぞいて、五十ピアストルの硬貨をつまみ出した。一ポンドの、ちょうど半分だ。
# speaker: eg_rashid
半分しか言っていない。だから、半分だ
# speaker: eg_rashid
あの舟は、舟大工の腕そのものだ。人の腕を割って、中を確かめる者がいるかね
# speaker: heroine
# reaction: heroine,teasing,music
今の、ハーゼムさんに聞かせたいな
# speaker: eg_rashid
あの男は、聞いても割る
# speaker: heroine
# reaction: heroine,exasperated,sweat
……それは、否定できないです
# speaker: narrator
ラシードはベンチから立ち上がって、中庭の回廊のほうへ歩きだした。
# speaker: eg_rashid
あの塔の形には、気づいたかね
# speaker: heroine
はい。鉛筆みたいだなって。町で見た塔と、ぜんぜん違いますね
# speaker: eg_rashid
# term: eg_term_sultan
あの鉛筆の形も、丸屋根の重ね方も、イスタンブールにあるスルタンの大モスクの形だ
# speaker: eg_rashid
# term: eg_term_muhammad_ali
# term: eg_term_ottoman
ムハンマド・アリーは、形の上ではオスマン帝国のスルタンの家来だ。エジプトを任された総督にすぎん
# speaker: eg_rashid
最初の設計図は、カイロの昔ながらの形だった。彼はそれをやめさせて、主君の都の形で建て直させた。……さて、そのころ、家来と主君はどういう間柄だったと思うかね

::: quiz eg_cairo_citadel_ottoman_form
difficulty: medium
question: ムハンマド・アリーは、形の上ではオスマン帝国のスルタンに仕えるエジプト総督でした。1832年、彼はモスクの工事を、主君の都イスタンブールの大モスクの形でやり直させます。そのころ、彼と主君は、どんな間柄だったでしょう？
answer: シリアをめぐって、戦争をしていた。
answer: スルタンが、彼の娘を妃に迎えたばかりだった。
answer: スルタンが、モスクの工事の費用を出していた。
correct: 1
hint: 彼は、スルタンを助けて戦ったお礼に、ある土地をほしがっていました。
right: ムハンマド・アリーは、スルタンを助けて戦った見返りにシリアを求め、1831年から1833年まで主君と戦いました。モスクの工事がイスタンブールの形でやり直されたのは、そのさなかの1832年です。
wrong: 婚礼でも、費用の援助でもありません。ムハンマド・アリーはシリアを求めて、1831年から1833年まで主君と戦っていました。工事がイスタンブールの形でやり直されたのは、そのさなかの1832年です。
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
戦を手伝った代金に、シリアをくれと言った。くれなかったから、自分で取りに行った。商人としては、気持ちが分からんでもない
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
# speaker: narrator
別れぎわ、{heroine_name}は手のひらを開いた。今日ラシードからもらった硬貨が、日に光っている。
# speaker: heroine
# emotion: smile
これ、お返しします。今日のは取引じゃなくて、おしゃべりなので
# speaker: eg_rashid
一度受け取った物は、返さなくていい
# speaker: heroine
おしゃべりに値段をつけたら、続けにくくなっちゃいそうだから
# speaker: narrator
ラシードは、差し出された硬貨を、しばらく黙って見ていた。
# speaker: eg_rashid
……ナビーラと同じことを言うのだな
# speaker: heroine
# reaction: heroine,surprised,question
ナビーラさんも？
# speaker: eg_rashid
あの人は四十年、舟の値段を一ポンドもまけなかった。わたしも、一ポンドも多く払わなかった
# speaker: eg_rashid
だが、工房で長々としゃべった分の代金は、一度も請求されなかった。話には、値段のある話と、値段のない話がある
# speaker: eg_rashid
あの人は、その区別のつく人だった
# speaker: narrator
ラシードは硬貨を一枚ずつ受け取って、財布にしまった。口ひげの下で、口もとが少しだけ笑っていた。
# speaker: eg_rashid
では、これで。あの時計が次に正しい時刻を指すのは、十二時間後だ。それまでは待たん
# speaker: narrator
# leave: enemy
ラシードは坂のほうへ、歩いて下りていった。途中で一度だけ振り返り、腕時計と時計塔を見比べて、小さく首を振った。
# speaker: heroine
# reaction: heroine,teasing,music
もう、針がずれちゃってるね。年に一度って言ってたけど、あの人、明日も見比べに来そう
-> observe ->
-> END

// 本筋の後の寄り道（城塞の坂の下のカルカデ売り）。どの選択でも、結婚のお祝いの乾杯の話を聞く（告白のデートが seen で読む）。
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
# voice: eg_cairo_citadel_karkade_001
すごい色……。赤いジュースかな？
* [二つください。 # option: two]
    # money: -40
    # speaker: eg_cairo_karkade_seller
    # photo: eg_album_c261 # photo_caption: コップに注がれる、赤いカルカデ
    ハイビスカスの花から作るんだ。結婚のお祝いのときは、これで乾杯するんだよ
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_citadel_karkade_002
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
