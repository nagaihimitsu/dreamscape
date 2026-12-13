INCLUDE modules.ink
-> DONE

// サッカラ（ジェセル王の階段ピラミッド）の場所のファイル（2026-11-30 に作り直した。REWRITE_20261130 4章：型 11「役割の交換」＋ 10「計画が成功しすぎて困る」）。
// 流れ：（初めてタクシーでサッカラへ向かうとき）運転手アシュラフの昼ごはん → 観光案内 → クイズ（大学院生のハーテム）。
// 案内では、クイズの答え（本物のイムホテプ・入れない礼拝堂・呪いの文の宛て先）を先に言わない。
// アシュラフにもらったターメイヤ（品物 eg_cairo_taameya）を持っていれば、クイズの後にハーテムへ渡せる（その品物のただ一つの使い道）。
// クイズを終えると、手がかり eg_clue_cairo_saqqara_curse（本物の呪いの文）と eg_clue_cairo_horemheb（王家の谷へ移った将軍の墓）を記録する。
// 土地の事実を言う寄り道は scenes/catalog.json に出典を書く（eg_cairo_trip_saqqara_taxi）。

// 【寄り道】サッカラへのタクシー（初めてタクシーでサッカラへ向かうとき。動く前）
// 意図：アシュラフの「息子が運転手を継ぎたい」は台詞で白状させない。息子からの電話の道案内に、文句を言いながら従う姿で見せる。
=== eg_cairo_trip_saqqara_taxi ===
# scene
# title: 運転手の昼ごはん
# at: trip taxi to cairo_saqqara
# priority: -1
# person: eg_ashraf
# background: default_scene
# ambience: eg_amb_taxi_traffic
# speaker: narrator
タクシーの運転手は、こちらが乗り込む前から喋っていた。
# speaker: eg_ashraf
# unnamed
# local_word: eg_cairo_word_yalla
サッカラ？　遠いよ。でも、いい道を知ってる。ヤッラ！
# speaker: narrator
走り出すと、話は道のことになった。どの橋が混むか。どの抜け道を、自分が最初に見つけたか。
# speaker: eg_ashraf
# cutin: name
アシュラフ。運転して二十年だ。カイロの渋滞とは、全部、顔見知りだよ
# speaker: heroine
# reaction: heroine,smile
# voice: eg_cairo_trip_saqqara_taxi_001
渋滞と、顔見知り……
# speaker: narrator
# photo: eg_album_c093 # photo_caption: 油の染みた紙袋
ダッシュボードの上で、油の染みた紙袋が揺れている。揚げた豆の匂いがした。
# speaker: eg_ashraf
# local_word: eg_cairo_word_itfaddal
# local_word: eg_cairo_word_taameya
俺の昼めしだ。ターメイヤ。……食べるか？　イトファッダル
* [ありがとう。ぜひ。 # option: taameya_yes]
    # item: eg_cairo_taameya
    # speaker: narrator
    # photo: eg_album_c094 # photo_caption: 運転手さんの昼ごはん
    薄いパンに、揚げた豆の団子と野菜がはさんである。{heroine_name}は両手で受け取って、ひと口かじった。
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_cairo_trip_saqqara_taxi_002
    あつっ……。でも、おいしい。豆の味が、ちゃんとする
    # speaker: eg_ashraf
    だろう。もう一つ、包んでおく。腹が減ったら食べな
    # speaker: narrator
    断る間もなく、紙に包んだもう一つが、こちらの膝にのった。
* [いえ、さっき食べたので。 # option: taameya_no]
    # speaker: eg_ashraf
    そうか。じゃあ、俺が食べる
    # speaker: narrator
    # photo: eg_album_c095 # photo_caption: 片手で食べる運転手
    アシュラフは片手でハンドルを切りながら、片手で器用に食べはじめた。
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_trip_saqqara_taxi_003
    あの、前……前、見てください
    # speaker: eg_ashraf
    見てる見てる。二十年、こうして食べてる
* [何でできているんですか？ # option: taameya_what]
    # item: eg_cairo_taameya
    # speaker: eg_ashraf
    そら豆だ。よその国の豆の揚げ団子は、ひよこ豆が多いだろう。エジプトのターメイヤは、たいていそら豆
    # speaker: narrator
    言いながら、彼は袋ごとこちらへ差し出した。
    # speaker: eg_ashraf
    説明より、食べた方が早い。一つは今、一つは後で
    # speaker: heroine
    # emotion: happy
    # photo: eg_album_c094 # photo_caption: 運転手さんの昼ごはん
    # voice: eg_cairo_trip_saqqara_taxi_004
    じゃあ、いただきます。……そら豆って、こんなに香ばしくなるんだ
-
# speaker: narrator
# se: phone_ring
# photo: eg_album_c096 # photo_caption: 画面に、息子の写真
信号で止まったとき、彼の携帯が鳴った。画面に、若い男の写真が出ている。
# speaker: eg_ashraf
息子だ。十七。……なんだ、今、仕事中だぞ
# speaker: narrator
電話の向こうの早口が、車の中まで漏れてきた。アシュラフの眉が、だんだん寄っていく。
# speaker: eg_ashraf
橋の上で、トラックが止まってる？　……誰に聞いた。……自分で見た？　なんで学校の時間に、橋の上にいるんだ
# speaker: narrator
アシュラフは電話を切ると、何も言わずにハンドルを切った。車は、さっき自慢した道とは別の、細い道へ入っていく。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_trip_saqqara_taxi_007
今の、息子さんの道ですか
# speaker: eg_ashraf
俺の道だ。あいつは、俺の横に乗って覚えただけだ
# speaker: narrator
# photo: eg_album_c097 # photo_caption: バックミラーの中の顔
言いながら、口の端が、どうしても上がってしまうらしかった。バックミラーの中の顔は、怒っている人の顔ではなかった。
# speaker: eg_ashraf
ヤッラ。この話は、ここまでだ
# speaker: narrator
窓の外で、建物が少しずつまばらになっていった。
-> END

::: observation cairo_saqqara
name: サッカラ
description: 階段ピラミッドの周壁の前で、寝そべって彫られた扉を写す大学院生に会う。映画の悪役の墓を探す団体が、こちらへ来る。
image_asset: eg_img_cairo_saqqara
clues: eg_obs_cairo_saqqara_six_steps eg_obs_cairo_saqqara_limestone eg_obs_cairo_saqqara_scaffold eg_clue_cairo_saqqara_curse eg_clue_cairo_horemheb
:::

::: clue eg_obs_cairo_saqqara_six_steps
observation: cairo_saqqara
kind: hotspot
title: 六つの段
description: 階段ピラミッドは台地から6段で立ち上がる。エジプトで最も古い巨大な石の建物とされる。
:::

::: clue eg_obs_cairo_saqqara_limestone
observation: cairo_saqqara
kind: hotspot
title: むき出しの石積み
description: それまでの墓は日干しれんがで造られていた。ジェセル王の墓は、石灰岩をたくさん使った最初の建物で、かつては磨いた白い石灰岩で覆われていた。
:::

::: clue eg_obs_cairo_saqqara_scaffold
observation: cairo_saqqara
kind: hotspot
title: 下の段の足場
description: この写真の足場は修復のためのもの。修復は2006年に始まり、14年かけて、2020年3月に見学が再開された。
:::

::: clue eg_clue_cairo_saqqara_curse
observation: cairo_saqqara
kind: document
title: 本物の呪いの文
description: サッカラの古い役人の墓には、本物の墓の呪いの文が、まれに残っている。墓を荒らす泥棒より、墓を世話する神官に宛てて、墓を大切に、清らかに保てと求めたものらしい。ツタンカーメンの墓には、呪いの文は彫られていなかった。――サッカラで、碑文を写す大学院生のハーテムに聞いた。
:::

::: clue eg_clue_cairo_horemheb
observation: cairo_saqqara
kind: document
title: 使われなかった将軍の墓
description: 将軍ホルエムヘブは、サッカラに自分の墓を造った。けれど本当に王になると、王家の谷に王の格にふさわしい新しい墓を造り、サッカラの墓には葬られなかった。――サッカラで、ハーテムに聞いた。
:::

// 【観光案内】クイズの答えは言わない。
=== eg_cairo_saqqara_guide ===
# background: eg_bg_cairo_saqqara
# speaker: narrator
台地の上は、砂と石の色しかなかった。その中に、長い石の壁が続いている。
# speaker: narrator
# photo: eg_album_c098 # photo_caption: 十四の閉じた扉
壁には縦の溝が並び、ところどころに、閉じた扉が彫ってある。
# speaker: heroine
# voice: eg_cairo_saqqara_guide_001
扉、いっぱいあるね。……どこから入るんだろう
# speaker: narrator
彫られた扉は十四。本当の入口は、東の面の端に一つだけだ。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_saqqara_guide_002
十四回まちがえて、十五回目で入れるの？　……誰のための扉なんだろう
# speaker: narrator
入口の細い通路を抜けると、石の柱が二列に並ぶ廊下になった。
# speaker: narrator
# photo: eg_album_c099 # photo_caption: 草と木のふりをした石
柱は、束ねた葦の形に彫ってある。見上げると、天井の石は丸太の形だった。
# speaker: heroine
# voice: eg_cairo_saqqara_guide_003
石なのに、草と木のふりをしてる
# speaker: heroine
# emotion: serious
# voice: eg_cairo_saqqara_guide_004
石で建てるのに、まだ慣れてなかったのかな。それとも、慣れた形のまま建てたかったのかな
# speaker: narrator
# photo: eg_album_c100 # photo_caption: 最初は、階段だった
廊下の先で、空が開けた。中庭の向こうに、六つの段を重ねたピラミッドが立っている。
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: eg_cairo_saqqara_guide_005
階段だ……。ピラミッドって、最初は階段だったんだ
# speaker: narrator
# term: eg_term_serdab
ピラミッドの北の側に回ると、斜めに傾いた石の箱があった。こちらを向いた壁に、小さな穴が二つ。
# speaker: narrator
{heroine_name}は背伸びをして、片方の穴に目を当てた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_saqqara_guide_006
わっ……！　誰か座ってる。目が、合った
# speaker: narrator
穴の向こうで、腰かけた王の像が、まっすぐこちらを見返していた。いま置かれているのは、写しだという。
# speaker: narrator
王の魂はこの像に宿り、二つの穴から、毎日の儀式を見ていたと考えられている。
# speaker: heroine
# voice: eg_cairo_saqqara_guide_007
ずっと、ここから外を見てたんだ。……今日は、わたしたちが見られてるね
# speaker: narrator
# photo: eg_album_c102 # photo_caption: 溝の細い影
来た道を戻るころには、日の傾きが少し変わっていた。周壁の溝に、細い影ができている。
# speaker: heroine
# voice: eg_cairo_saqqara_guide_008
あ、今の光、きれい。帰る前に、あの扉の写真を撮っておきたいな
->->

// 【クイズ】1本の流れ（「::: quiz」の欄でクイズ）。
// 場面の意図：
// - 出会い：周壁の前の砂の上に、うつぶせに倒れている男。駆け寄ると「来ないで、影が」。壁の低い所の彫りを、寝そべって真横から写していた。
// - 役割の交換と伝言の笑い（4回目の直し。インド編のレッド・フォートの「団体の質問に彼女が答え、子どもの見せ場、人数で締める」形と
//   重ならないようにした）：彼女が団体の相手を買って出て、ハーテムが壁の角の陰から答えをささやき、彼女がそれを伝える。
//   ささやきは警笛やラクダの鈴で途中から消え、クイズはその続きを彼女が埋める所。正解なら学者の言い方が彼女の言い方に崩れて伝わり
//   （「すごく偉い部下」「舞台のセット」）、不正解ならハーテムが叫んで線を崩す。声の主を見に、団体が光の真ん中へ回りこんでしまう。
//   目の前に十人いても、ハーテムは彼女の耳にささやき、彼女が言い直す。
// - 笑いの山：「掃除当番への張り紙」（ハーテム「そこまでは、言ってません」）。人違いの笑い（助手）は置かない。子どもの見せ場も置かない。
// - 彼女の代償：光を守るはずが、いちばん邪魔をした。謝る拍は置かない（編全体で、謝る代償はGEM・コプト・ルクソール神殿・メムノンの4つ）。
//   代償は「明日は来ないでください」で受ける。結末は仕事に戻る背中ではなく、「明後日は、雨です」の言い合いで締める。
// - ハーテムのきっかけは、本人に白状させない。Tシャツの男が「映画のせいで来た。軽いだろ」と言い、彼女が露店の舟の話で
//   「軽くても、ここまで来たのは本当でしょ？」と返す。ハーテムは答えない（謎として残す）。
// - スケッチは光に間に合わない（明日もう一度来る）。ホルエムヘブの話は、伝言係への「取り分」として渡す。
=== eg_cairo_main_saqqara_battle ===
# scene
# title: にわか案内人
# on_done: count cairo_stories
# on_done: clue eg_clue_cairo_saqqara_curse
# on_done: clue eg_clue_cairo_horemheb
# person: eg_hatem
# observe: cairo_saqqara
-> eg_cairo_saqqara_guide ->
# background: eg_bg_cairo_saqqara
# speaker: narrator
周壁の前の砂の上に、男が一人、うつぶせに倒れていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_main_saqqara_battle_020
えっ……！　だ、大丈夫ですか！
# speaker: narrator
# se: footsteps_run
{heroine_name}が駆け寄ろうとした、そのとき。
# speaker: eg_hatem
# unnamed
来ないで！　……影が
# speaker: narrator
# photo: eg_album_c103 # photo_caption: 来ないで！　……影が
男は倒れたまま、片腕だけを上げてこちらを止めた。顔の前に画板。耳に鉛筆が二本。
# speaker: narrator
寝そべって、壁のいちばん低い所の彫りを、真横から見上げていたのだった。
# speaker: eg_hatem
# unnamed
すみません。生きてます。この扉の縁は、光が斜めのうちしか、深さが見えないので
# speaker: heroine
# emotion: exasperated
# voice: eg_cairo_main_saqqara_battle_021
よかった……。倒れてるのかと思いました
# speaker: eg_hatem
# introduce: eg_hatem
ハーテムです。大学院で、碑文や壁の彫りを写しています。日が回りきる前に、この扉を写し終えたい
# speaker: eg_hatem
写真だと平らになる。鉛筆で写すと、手が深さを覚えるんです
# speaker: eg_hatem
この写しは、論文に載ります。書き上げても、読むのは、たぶん三人
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_main_saqqara_battle_022
三人しか読まないのに、こんなに？
# speaker: eg_hatem
三人が読めば、四人目が来るかもしれない
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_main_saqqara_battle_023
四人目、わたしじゃだめですか
# speaker: eg_hatem
日本語に訳すほうが、論文より時間がかかります
# speaker: narrator
そこまで言ったとき、ハーテムの顔が、砂地の向こうを見て曇った。
# speaker: narrator
# photo: eg_album_c104 # photo_caption: ミイラのTシャツの団体
十人ほどの団体が、話しながらこちらへ歩いてくる。先頭の大柄な男のTシャツには、包帯を巻いたミイラの絵が描いてあった。
# speaker: eg_hatem
# reaction: enemy,sigh
来た。……あの人たちは、必ず聞きます。映画の悪役の墓はどこか、って。そして、必ず、ここに立つ
# speaker: heroine
# voice: eg_cairo_main_saqqara_battle_024
ガイドさんは？
# speaker: narrator
団体のガイドは、入口の小屋で、切符の枚数を数え直しているらしかった。客だけが、ゆるく砂の上に広がってくる。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_saqqara_battle_025
……わたしが、あっちで相手をします。壁から離れた所で
# speaker: eg_hatem
何も知らないでしょう
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_main_saqqara_battle_026
知らないけど、案内してる顔なら、できます。……答えは、ハーテムさんが下から教えて
# speaker: narrator
ハーテムは、しばらく彼女を見上げていた。それから、壁の角の陰まで、腹ばいのまま少しずれた。
# speaker: eg_hatem
……小さい声で言います。そのまま、伝えてください。そのまま、ですよ
# speaker: narrator
# photo: eg_album_c105 # photo_caption: ペットボトルの旗
{heroine_name}は鞄から水のペットボトルを出して、頭の上に高く掲げた。旗のつもりらしい。壁の角から三歩だけ離れた所に立つ。
# speaker: heroine
# voice: eg_cairo_main_saqqara_battle_027
はーい、こちらでーす！
# speaker: narrator
団体が、つられるように、ペットボトルのほうへ集まってきた。先頭のTシャツの男が、ぱっと顔を明るくする。
# speaker: eg_cairo_saqqara_shirt_man
ガイドさん？　助かった。イムホテプの墓はどこだい。ほら、映画の、あの悪役の
# speaker: narrator
壁の角の陰から、ハーテムのささやきが聞こえてきた。
# speaker: eg_hatem
まず、史料の性格から言うと、像の台座に残る称号と、二千年あとの時代の記述とでは、重みがちがって——
# speaker: narrator
# se: car_horn
駐車場のほうで、バスの警笛が長く鳴った。前置きのまま、ささやきは消えた。
# speaker: narrator
# photo: eg_album_c106 # photo_caption: 笑顔の下で、目が泳ぐ
{heroine_name}はペットボトルを掲げたまま、にっこり笑った。笑顔の下で、目が泳いでいる。

::: quiz eg_cairo_saqqara_real_imhotep
difficulty: medium
question: ミイラのTシャツを着た客が、あなたに聞きます。「イムホテプはどこに葬られてるんだい？　映画の悪役の！」本物のイムホテプは、どんな人だったのでしょう？
answer: ジェセル王の大臣で、多くの学者がこのピラミッドを設計したと考える人。
answer: 最初の医学の本を書き、のちに王にされた医者。
answer: 墓泥棒たちを呪い、その罰として生き埋めにされた神官。
correct: 1
hint: 神としてまつられたのは、死んでずっと後のこと。生きていたころの彼の仕事は、いまあなたが立っている台地に残っている。
right: イムホテプはジェセル王の大臣（宰相）で、多くの学者がこの階段ピラミッドの設計者と考えています（像の台座の称号と、「石で建てることを発明した」という後の伝えが根拠）。死後に少しずつ神としてまつられ、医の神アスクレピオスと同じだと見なされましたが、本人が医者だった証拠はありません。映画の悪役の名は、石で建てることを始めた人の名でした。
wrong: 本物のイムホテプは、ジェセル王の大臣で、この階段ピラミッドを設計したと多くの学者が考える人です。のちに医の神としてまつられましたが、医者だった証拠はなく、呪いをかけた神官でもありません。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: heroine
    # voice: eg_cairo_main_saqqara_battle_028
    本物のイムホテプは、悪役じゃないんです。王さまの、すごく偉い部下で、たぶん、この階段のピラミッドを建てた人！
    # speaker: narrator
    # photo: eg_album_c107 # photo_caption: 悪役じゃなくて、建築家
    団体から、おお、と声が上がった。壁の角の陰から、小さな声がした。
    # speaker: eg_hatem
    ……「たぶん」の場所が、ちがう
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_main_saqqara_battle_029
    映画は、石で建てることを始めた人の名前を、ミイラに付けちゃったんです
    # speaker: eg_cairo_saqqara_shirt_man
    なんてこった。悪役じゃなくて、建築家か
- else:
    # speaker: narrator
    {heroine_name}が言いかけた答えに、壁の角の陰から、こらえきれない声が飛んだ。
    # speaker: eg_hatem
    # reaction: enemy,exclamation
    大臣です！　ジェセル王の大臣！　この階段を設計した人！
    # speaker: narrator
    # photo: eg_album_c108 # photo_caption: 叫んだ拍子に、線が
    叫んだ拍子に、ハーテムの鉛筆が、紙の上で大きく滑った。
    # speaker: eg_hatem
    # reaction: enemy,sigh
    ……線が
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_main_saqqara_battle_030
    ……だ、そうです！　大臣で、設計した人！
}
# speaker: eg_cairo_saqqara_girl
# term: eg_term_imhotep
じゃあ、イムホテプって、いい人？
# speaker: narrator
Tシャツの男の後ろから、娘らしい女の子が顔を出していた。{heroine_name}は、壁の角のほうへ、ちらりと耳を向けた。
# speaker: eg_hatem
……人柄までは、記録がありません
# speaker: heroine
# term: eg_term_djoser
# voice: eg_cairo_main_saqqara_battle_031
ジェセル王のために、すごくがんばった人。……たぶん、いい人！
# speaker: narrator
# photo: eg_album_c109 # photo_caption: 砂に額をつける
壁の角の陰で、ハーテムが砂に額をつけた。
# speaker: eg_cairo_saqqara_girl
ねえ、あっちの小さい建物、なんで、開かないドアばっかりなの？
# speaker: narrator
# photo: eg_album_c110 # photo_caption: 開かないドアの礼拝堂
女の子が指さしたのは、ピラミッドの東の中庭だった。小さな礼拝堂が並び、どの壁にも扉が彫ってあるのに、入る口が一つもない。
# speaker: eg_hatem
あれは、まず前提として、古王国の王権というものの——
# speaker: narrator
# se: old_bell
ラクダの首の鈴が、すぐそばで鳴った。客を乗せたラクダが、団体の横をのんびり通っていく。ささやきは、鈴の音に吸いこまれた。

::: quiz eg_cairo_saqqara_dummy_chapels
difficulty: medium
question: 「どうして、開かないドアばっかりなの？」と女の子が聞きます。この礼拝堂には扉が彫ってあるのに、中には入れません。何のために建てられたのでしょう？
answer: 訪れた家族が王への贈り物を買う店として。
answer: 死んだ王の若返りの祭りの舞台として、永遠に。
answer: ピラミッドが建てられる間の、働き手の家族の家として。
correct: 2
hint: 扉は彫ってあるのに、奥に部屋はない。この中庭を使う者は、扉を開ける必要がなかった。
right: 中庭の礼拝堂の多くは、中身のない見せかけの建物です。王が長く治めたときに行う若返りの祭り（ヘブ・セド）を、死んだ後もあの世で行うための舞台だったと考えられています。南の墓では、いちばん腕のよい青いタイルの装飾が、いちばん暗くて誰も入らない場所にありました。生きている人に見せるためではなかったのです。
wrong: 店でも、働き手の家でもありません。多くは中身のない見せかけの建物で、死んだ王があの世で若返りの祭り（ヘブ・セド）を行うための舞台だったと考えられています。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: heroine
    # voice: eg_cairo_main_saqqara_battle_032
    生きてる人のための建物じゃないんだって。王さまが死んだあとも、ずっと、若返りのお祭りをするための……舞台のセット！
    # speaker: eg_hatem
    ……セット。……まあ、セット
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_saqqara_battle_033
    それにね、ここの職人さんは、誰も見に来ない所を、いちばん丁寧に作ったの
    # speaker: narrator
    # photo: eg_album_c111 # photo_caption: 帽子を取って、扉を見直す
    団体が、しんとした。Tシャツの男が、帽子を取って、礼拝堂の扉を見直した。
- else:
    # speaker: eg_cairo_saqqara_girl
    # photo: eg_album_c112 # photo_caption: ……ちがうと思う
    ……ちがうと思う
    # speaker: narrator
    壁の角の陰から、今度は、ささやきとは言えない声がした。
    # speaker: eg_hatem
    見せかけの建物です！　死んだ王が、あの世でも祭りをするための！
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_main_saqqara_battle_034
    ……だ、そうです！
}
# speaker: eg_cairo_saqqara_shirt_man
……なあ。さっきから、どこから声がしてるんだ
# speaker: narrator
# pause: 600
団体の目が、いっせいに壁の角へ向いた。
# speaker: narrator
誰かが角をのぞきこみ、誰かがそれに続いた。十人が、ぞろぞろと周壁の前へ回りこむ。斜めの光の、ちょうど真ん中に。
# speaker: eg_hatem
……影
# speaker: heroine
# reaction: heroine,surprised_big,sweat
# voice: eg_cairo_main_saqqara_battle_035
あ……。離しておくはずが、連れてきちゃった
# speaker: narrator
# photo: eg_album_c113 # photo_caption: 十人に見下ろされる
腹ばいのハーテムを、十人が見下ろした。ハーテムは画板を抱えたまま、動けなくなった。
# speaker: eg_cairo_saqqara_shirt_man
# term: eg_term_tutankhamun
じゃあ、あんたに聞くよ。本物の呪いってのは、あるのかい。ツタンカーメンみたいな
# speaker: narrator
# photo: eg_album_c114 # photo_caption: それでも、耳にささやく
ハーテムは、男を見なかった。{heroine_name}を手招きして、その耳にささやいた。
# speaker: narrator
目の前に十人が立っているのに。
# speaker: heroine
# voice: eg_cairo_main_saqqara_battle_036
……本物の呪いの文は、あっちの古い役人たちのお墓にあるそうです。ツタンカーメンのお墓じゃなくて
# speaker: eg_cairo_saqqara_shirt_man
泥棒に向けてかい？　入ったら死ぬぞ、ってやつだ

::: quiz eg_cairo_saqqara_curse_for_priests
difficulty: hard
question: 「ツタンカーメンみたいな、本物の呪い？」と女の子が聞きます。本物の呪いの文は、ツタンカーメンの墓ではなく、ここサッカラにあります。専門家は、この古い呪いが主に誰に向けたものだと考えているのでしょう？
answer: 墓泥棒。すぐにも死ぬぞと警告した。
answer: 王の敵。決して安らかに眠れないように。
answer: 墓の神官。墓を清潔で清らかに保てと告げた。
correct: 3
hint: 怖がらせたい相手と、守ってほしい相手は、同じとはかぎらない。
right: 本物の墓の呪いの文はごくまれで、多くは古王国時代の私人の墓にあります。サッカラのケンティカ・イケヒの墓の文もその一つ。泥棒への警告というより、墓を世話する神官（カーの神官）に向けて、墓を大切に守り、清らかに保てと求めたものらしい、と考えられています。ツタンカーメンの墓には、呪いの文は彫られていませんでした。
wrong: 古い墓の呪いの文は、泥棒や王の敵より、墓を世話する神官に向けて、墓を守り清らかに保てと求めたものらしい、と考えられています。サッカラのケンティカ・イケヒの墓の文がその例です。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: heroine
    # voice: eg_cairo_main_saqqara_battle_037
    泥棒じゃなくて、お墓の世話をする神官さんに、なんだって。墓を大事にして、清らかに保ちなさい、って
- else:
    # speaker: narrator
    ハーテムが、ほとんど唇を動かさずに、彼女の耳に言った。
    # speaker: heroine
    # voice: eg_cairo_main_saqqara_battle_038
    ……あ、神官さんに、なんだって。墓を大事にして、清らかに保ちなさい、って
}
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_main_saqqara_battle_010
それって……「ちゃんと掃除しないと、たたります」？
# speaker: heroine
# voice: eg_cairo_main_saqqara_battle_039
掃除当番への、張り紙みたいなものかな
# speaker: eg_hatem
そこまでは、言ってません
# speaker: narrator
# pause: 600
一拍おいて、団体が爆笑した。
# speaker: eg_cairo_saqqara_girl
掃除当番！　掃除当番の呪い！
# speaker: narrator
女の子が、跳びはねながら繰り返した。笑い声を聞きつけて、隣の団体まで、こちらへ流れてくる。
# speaker: eg_hatem
……らしい、です。そう考えられている、です。解釈です
# speaker: narrator
# photo: eg_album_c115 # photo_caption: 掃除当番の呪い！
誰も聞いていなかった。Tシャツの男は周壁の前で、ほうきで掃く真似をしながら、仲間に写真を撮らせている。
# speaker: narrator
# photo: eg_album_c116 # photo_caption: わたしより面白くした
ハーテムは画板を膝に伏せて、空を見上げた。
# speaker: eg_hatem
わたしが三年かけて調べた話を、あなたは一行で、わたしより面白くした
# speaker: narrator
# se: whistle
入口のほうで、笛が鳴った。切符を数え終えたガイドが、手を振っている。
# speaker: narrator
# photo: eg_album_c117 # photo_caption: 折りたたんだお札
団体が引き上げていく。Tシャツの男が、すれちがいざまに、{heroine_name}の手に折りたたんだお札を握らせた。
# speaker: eg_cairo_saqqara_shirt_man
二人で分けな。……俺がここへ来たのは、あの映画のせいなんだ。軽いだろ？
# speaker: narrator
男は笑って手を振り、団体の後ろについていった。
# speaker: eg_hatem
……軽い
{ cond("flag eg_letter_read_1"):
    { cond("done eg_cairo_finale_battle"):
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_main_saqqara_battle_052
        わたしも、きっかけは軽いよ。夜の露店で、小さな舟を一艘買っただけ
        # speaker: heroine
        # voice: eg_cairo_main_saqqara_battle_053
        それで、知らないおばあさんの手紙を追いかけて、ルクソールまで行って。……とうとう、舟のおなかまで開けちゃった
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_main_saqqara_battle_040
        わたしも、きっかけは軽いよ。夜の露店で、小さな舟を一艘買っただけ。それで、知らないおばあさんの手紙の続きを追いかけてる
        { cond("city luxor"):
            # speaker: heroine
            # voice: eg_cairo_main_saqqara_battle_041
            ……それで、ルクソールまで行っちゃったし
        }
    }
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_main_saqqara_battle_042
    わたしも、きっかけは軽いよ。夜の露店で、小さな舟を一艘、なんとなく買っちゃったし
    # speaker: heroine
    # voice: eg_cairo_main_saqqara_battle_043
    ……なんとなくって、けっこう大事だと思う
}
# speaker: heroine
# voice: eg_cairo_main_saqqara_battle_014
軽くても、ここまで来たのは本当でしょ？
# speaker: narrator
# photo: eg_album_c118 # photo_caption: 途中で止まった線
ハーテムは答えなかった。画板の上の、途中で止まった線を見ていた。
{
- quiz_score == 3:
    # speaker: eg_hatem
    伝言は、三つとも届きました。……途中で、だいぶ形が変わったけど
- quiz_score == 2:
    # speaker: eg_hatem
    三つのうち二つは、届いた。一つは、わたしが叫ぶはめになった
- else:
    # speaker: eg_hatem
    伝言より、わたしの叫び声のほうが多かった
}
# speaker: narrator
# photo: eg_album_c119 # photo_caption: 光、なくなっちゃった
周壁の彫りの影は、もう浅くなっていた。扉の縁が、平らな石に戻っていく。
# speaker: eg_hatem
# reaction: enemy,sigh
……間に合わなかった。明日、もう一度来ます
# speaker: heroine
# emotion: worried
# voice: eg_cairo_main_saqqara_battle_044
……光、なくなっちゃった
# speaker: eg_hatem
ええ。いちばんいい所で
# speaker: narrator
{heroine_name}の手の中には、折りたたんだお札が残っていた。
* [お札を、ハーテムの鉛筆の箱に、そっと入れる # option: tip_to_hatem]
    # speaker: narrator
    # photo: eg_album_c120 # photo_caption: 答えた人の、取り分
    ハーテムが壁を見ているうちに、{heroine_name}はお札を、画板の脇の鉛筆の箱へ滑りこませた。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_main_saqqara_battle_045
    答えた人の、取り分
    # speaker: narrator
    小さな声だった。ハーテムは、気づかなかったふりをした。たぶん、ふりだった。
* [お札は、彼女に持たせておく # option: tip_keep]
    # money: +50
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_main_saqqara_battle_046
    ……わたしの、初めてのお給料、かな。半分は、声の分だけど
    # speaker: narrator
    # photo: eg_album_c121 # photo_caption: 初めてのお給料
    彼女は少し困った顔で、お札を財布の奥にしまった。ハーテムは、鉛筆を削る手を止めなかった。
-
# speaker: narrator
# photo: eg_album_c122 # photo_caption: 乾いて端の丸まったパン
ハーテムがポケットから、半分に折ったパンを出した。乾いて、端が丸まっている。それが昼ごはんらしい。
{ cond("item eg_cairo_taameya held"):
    -> taameya
}
-> horemheb

= taameya
# speaker: heroine
# reaction: heroine,exclamation
# voice: eg_cairo_main_saqqara_battle_015
あ。……ねえ、あれ
# speaker: narrator
彼女が、こちらの鞄を指さした。タクシーの運転手に持たされた、紙の包みが入っている。
* [包みを、ハーテムに差し出す # option: give_taameya]
    # give: eg_cairo_taameya eg_hatem
    # speaker: narrator
    ハーテムが包みを開けると、揚げた豆の匂いがした。彼の手が止まる。
    # speaker: eg_hatem
    # reaction: enemy,surprised
    # local_word: eg_cairo_word_taameya
    ……ターメイヤ。いいんですか
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_main_saqqara_battle_047
    タクシーの運転手さんの、おすそわけの、おすそわけです。……光のおわびも、少し
    # speaker: narrator
    # photo: eg_album_c123 # photo_caption: おすそわけの、おすそわけ
    ハーテムは乾いたパンをポケットに戻し、画板を膝にのせたまま、ひと口で半分を食べた。
    # speaker: eg_hatem
    おわびとしては、足りません。……昼ごはんとしては、足ります
* [包みのことは言わずにおく # option: keep_taameya]
    # speaker: narrator
    彼女も、包みには触れなかった。ハーテムは乾いたパンをかじり、また壁を見た。
- -> horemheb

= horemheb
# speaker: eg_hatem
……帰る前に、一つだけ。さっきの客には、言わなかった話です
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_main_saqqara_battle_048
わたしだけの案内？
# speaker: eg_hatem
伝言係の、取り分です
# speaker: eg_hatem
このサッカラには、王になった将軍の墓もあるんです。将軍のうちに、ここに立派な墓を造った
# speaker: eg_hatem
ところが本当に王になったので、王家の谷に、王にふさわしい墓を造り直した。ここの墓は、使われなかった
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # reaction: heroine,surprised
    # voice: eg_cairo_main_saqqara_battle_017
    王家の谷……。行ったのに、気づかなかった。あの谷のどこかに、その人の墓もあるんだ
- else:
    # speaker: heroine
    # voice: eg_cairo_main_saqqara_battle_018
    王家の谷って、ルクソールの？　夜行列車で行ける、あの谷
}
# speaker: eg_hatem
# term: eg_term_horemheb
ホルエムヘブ。名前を、覚えておいてください。ここに、空いた墓を残していった人です
# speaker: narrator
# photo: eg_album_c124 # photo_caption: 明後日は、雨です
ハーテムは画板を抱えて、壁の前に寝そべり直した。それから、首だけをこちらへ向けた。
# speaker: eg_hatem
明日は、もう一度来ます。……あなたは、来ないでください
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_main_saqqara_battle_049
……来ないで、って言われちゃった
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_main_saqqara_battle_050
じゃあ、明後日なら？
# speaker: eg_hatem
明後日は、雨です
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_main_saqqara_battle_051
サッカラに？
# speaker: eg_hatem
……降るかもしれない
-> observe ->
-> END

// ───── 【差しこみ・訪問の後】のぞき穴の王（SCENE_PLAN 7章。読み1の後、ギザのフィナーレの前だけ。2026-12-07）。
// 「見えない所から、ずっと見てる人もいるんだね」は、サイード（ナビーラとの約束で、孫を遠くから見守る人）の予告。言い切らない。
// のぞき穴の事実は案内で言った（main Q2）。ここでは繰り返さず、供える側と見る側の向きだけを彼女が言う。
// パン2を見ていれば、サイードの名で一言（毎朝、帰る前に一度だけ振り返る）。出典は scenes/catalog.json（Wikipedia「Pyramid of Djoser」）。
=== eg_cairo_saqqara_serdab ===
# scene
# at: scene eg_cairo_main_saqqara_battle
# priority: +1
# when: flag eg_letter_read_1
# until: done eg_cairo_finale_battle
# background: eg_bg_cairo_saqqara
# speaker: narrator
帰りぎわ、{heroine_name}は、もう一度ピラミッドの北の側へ回った。
# speaker: narrator
# term: eg_term_serdab
# photo: eg_album_c125 # photo_caption: 見えない所から、見てる人
斜めの石の箱の、二つの穴。背伸びをして、片方に目を当てる。王の像は、さっきと同じ顔で、外を見ていた。
# speaker: heroine
# voice: eg_cairo_saqqara_serdab_001
毎日、誰かが来て、香をたいて、お供えをして。王さまは、この穴から、それを見てたんだよね
# speaker: heroine
# emotion: serious
# voice: eg_cairo_saqqara_serdab_002
でも、お供えに来る人のほうからは、王さまの顔は見えなかった。……見られてるって、知ってたのかな
# speaker: heroine
# voice: eg_cairo_saqqara_serdab_003
見えない所から、ずっと見てる人もいるんだね
{ cond("seen eg_cairo_bread_2"):
    # speaker: heroine
    # voice: eg_cairo_saqqara_serdab_004
    そういえば、サイードさん。毎朝、帰る前に、一度だけ振り返るの。……誰を見てるんだろう
}
# speaker: narrator
# photo: eg_album_c126 # photo_caption: 舳先の目は、前を向いてるだけ
彼女は穴から目を離し、バッグから舟を出した。舳先の目が、こちらを向いていた。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_saqqara_serdab_005
……この子の目は、前を向いてるだけ。……たぶんね
-> END
