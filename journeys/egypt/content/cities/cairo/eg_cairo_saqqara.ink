INCLUDE modules.ink
-> DONE

// サッカラ（ジェセル王の階段ピラミッド）の場所のファイル（2026-12-14 に、本筋の場面を一から書き直した。前の版「にわか案内人」の筋・人物・声・写真には合わせていない）。
// 流れ：（初めてタクシーでサッカラへ向かうとき）運転手アシュラフの昼ごはん → 観光案内 → 本筋の場面「書き足しの手帳」（2026-12-15 に題を変えた。前の題「千年あとの客」はクイズ4の答えを言っていたため）。
// マルワ：日本語のガイドの見習い。明日、初めて日本からの団体（二十人）を案内する。父ユースフの手書きの台本の手帳で、誰もいない中庭に向かって練習している。
//   手帳は1994年からの青いインクの字に、黒いペンの直しと、鉛筆の書き足しが重なっている。かっこの中に「（ここで、お客さまが笑う）」のような、ト書きが書いてある。
// ユースフ：マルワの父。もと日本語のガイド。2011年から案内をしていない。電話の声だけで出る。南の墓の青い壁を、自分では一度も見たことがない。
// 主題は「書き足し」。ピラミッドは平たい墓から二度広げて六段になり、下に前の王たちの器を4万個しまった。王の名「ジェセル」は、千年あとに訪れた人たちの呼び名。
//   父の手帳にも、娘の字と、最初の客の字が足される。
// クイズ：1 南の中庭の境の石（セド祭）／2 セルダブの二つの穴／3 青い壁がまねた物（葦のむしろ）／4 「ジェセル」は誰が呼んだ名か（父が電話で出す）。
// 展示は2つ。ジェセル王の座像の古い絵葉書（トリノ・エジプト博物館の写真アーカイブ）／ピラミッドの地下の青い板の壁（メトロポリタン美術館）。
// 囲む所（# exhibit_focus:）：座像＝顔 0.41 0.09 0.18 0.11、台の前の面の字 0.26 0.87 0.48 0.11／青い板＝板の並び 0.4 0.45 0.2 0.12。
// アシュラフにもらったターメイヤ（品物 eg_cairo_taameya）を持っていれば、南の墓から上がった後にマルワへ渡せる（その品物のただ一つの使い道）。
// 終えると、手がかり eg_clue_cairo_saqqara_vessels（ピラミッドの下の4万の器）を記録する。
// 事実の元：クイズ・展示・手がかり・場面の出典（cairo.data.json）。調べの資料は authoring/research/egypt-myth-20261213/sites/cairo_giza_saqqara_dahshur.md の SQ1〜SQ8。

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

::: exhibit eg_exhibit_cairo_saqqara_djoser_statue
name: ジェセル王の座像
place: カイロのエジプト考古学博物館（もとはサッカラのセルダブ）
description: 階段ピラミッドの北のセルダブ（像の小部屋）で、1924〜25年の発掘で見つかった、石灰岩の王の座像です。高さ142センチ。人と同じ大きさのエジプトの像では、知られているかぎりいちばん古いもので、もとは色が塗られていました。
description: 目には水晶と黒曜石がはめこまれていましたが、昔の泥棒がえぐり取りました。台の前の面には、王の称号と、ホルスの名「ネチェリケト（神の体）」が彫られています。
description: 今、セルダブの中に座っているのは、石膏で作った写しです。
photo_note: トリノ・エジプト博物館の写真アーカイブが公開している、カイロの博物館の古い絵葉書です（Album3_039）
image: eg_img_cairo_saqqara_djoser_statue
:::

::: exhibit eg_exhibit_cairo_saqqara_blue_tiles
name: 地下の部屋の、青い板の壁
place: ニューヨークのメトロポリタン美術館（もとはサッカラの、ジェセル王の地下の部屋）
description: 階段ピラミッドの地下の部屋の壁を飾っていた、青いファイアンスの板です。ファイアンスは、砕いた石英を練って焼き、表面をガラス質で光らせた焼き物。縦に長い小さな板が、白い横の帯をはさんで、何段も並んでいます。
description: 周壁の南の端の「南の墓」の地下にも、同じ青い板の壁の部屋が三つあります。
description: 高さ113センチ、幅73.7センチ。1948年に、美術館が交換で手に入れました。
photo_note: メトロポリタン美術館が公開している写真です（48.160.1）
image: eg_img_cairo_saqqara_blue_tiles
:::

::: observation cairo_saqqara
name: サッカラ
description: 階段ピラミッドの南の中庭で、誰もいない所へ日本語で案内をしている女の人に会う。手にした手帳は、父親の字でいっぱいだ。
image_asset: eg_img_cairo_saqqara
clues: eg_obs_cairo_saqqara_six_steps eg_obs_cairo_saqqara_limestone eg_obs_cairo_saqqara_scaffold eg_clue_cairo_saqqara_vessels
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

::: clue eg_clue_cairo_saqqara_vessels
observation: cairo_saqqara
kind: document
title: ピラミッドの下の、4万の器
description: 階段ピラミッドの地下の、東の側の回廊から、石の器・鉢・壺が4万個以上見つかった。多くはジェセル王より前の物で、第1・第2王朝の王たち（デン、セメルケト、ニネチェル、セケムイブ）の名が刻まれていた。ジェセルは荒らされた先祖の墓を直し、その副葬品を守るために、自分の地下の回廊へ移して封じた、と今は考えられている。――サッカラで、マルワの父の手帳に書いてあった。
:::

// ───── 観光案内（頭の札のない普通の knot。本筋の場面が最初に呼ぶ）。周壁、細い通路、葦の束の柱の廊下、南の中庭。
// クイズの答え（境の石・セルダブの穴・青い壁・王の名）は言わない。
=== eg_cairo_saqqara_guide ===
# background: eg_bg_cairo_saqqara
# speaker: narrator
台地の上は、砂と石の色しかなかった。その中に、白っぽい石の壁が、どこまでも続いている。
# speaker: narrator
壁は、まっすぐではなかった。出っ張りと引っこみが縦の溝になって、波のように繰り返している。
# speaker: narrator
ところどころに、閉じた扉が彫ってあった。
# speaker: heroine
# emotion: surprised
また扉。……さっきから、全部、閉まってる
# speaker: narrator
彫られた扉は、十四。本当に通れる入口は、東の面の端に、一つだけだ。
# speaker: heroine
# emotion: teasing
十四回ノックして、十五回目で、やっと開くんだ。……王さま、意地悪
* [本物の入口を、先に見つける # option: saqqara_guide_find_door]
    # speaker: narrator
    壁の端の一か所だけ、影が深く落ちている。指さすと、{heroine_name}が振り向いた。
    # speaker: heroine
    # reaction: heroine,teasing,music
    ずるい。わたしが見つけたかったのに
* [閉じた扉を、ノックしてみる # option: saqqara_guide_knock]
    # speaker: narrator
    石の扉を、こつ、と叩く。返事はない。
    # speaker: heroine
    # emotion: teasing
    留守みたい。……それとも、こっちは、王さま専用の扉なのかな
* [彼女がノックするのを、見ている # option: saqqara_guide_watch]
    # speaker: narrator
    {heroine_name}は、閉じた扉の前で立ち止まって、こぶしで、こつ、と叩いた。それから、そっと耳を当てた。
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……なに？　一回、やってみたかったの
-
# speaker: narrator
本当の入口をくぐると、すぐに、人がやっとすれちがえるほどの細い通路になった。
# speaker: narrator
見上げると、天井の石が、丸太を並べた形に彫ってある。
# speaker: heroine
# reaction: heroine,surprised,question
天井が、丸太。……でも、石だよね、これ
# speaker: narrator
通路の先は、柱の並ぶ、薄暗い廊下だった。壁から突き出した柱が、二本ずつ組になって、奥へ奥へと続いている。全部で、四十本。
# speaker: narrator
柱は、葦の束をまとめて縛った形をしていた。縦の筋が、細かく刻んである。
# speaker: narrator
{heroine_name}は、柱の一本に、手のひらを当てた。
# speaker: heroine
# emotion: serious
……冷たい。草の束にしか、見えないのに
# speaker: heroine
# emotion: serious
石だけで建てるのは、ここが初めてだったんだよね。だから、見慣れた草や木の形を、そのまま石で作ったのかな
# speaker: narrator
壁の高い所の細い切れ目から、光が、糸のように差しこんでいる。
# speaker: narrator
廊下を抜けると、急に、空が開けた。
# speaker: narrator
まぶしい中庭の向こうに、六つの段を重ねたピラミッドが立っていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……わあ。暗い所から出ると、こんなに大きく見えるんだ
# speaker: heroine
# emotion: happy
階段だ。ピラミッドって、いちばん最初は、階段だったんだね
# speaker: narrator
そのとき、中庭のどこかから、張りのある声が響いてきた。
# speaker: eg_marwa
# unnamed
皆さま！　こちらが、世界でいちばん古い、ピラミッドで、ございます！
# speaker: heroine
# reaction: heroine,surprised,question
……日本語？
->->

// ───── 本筋の場面（地図から行く。地図の出来事と同じID）。
// 場面の意図：
// - 出会い：マルワが、誰もいない中庭に向かって、父の手帳を読み上げている。ジョークのあとのト書き「かっこ。ここで、お客さまが笑う。かっこ閉じ」まで読んでしまい、彼女がそこで笑う。
// - 彼女が、練習の客を買って出る。手帳の問題が、クイズになる（1・2は父の問題、3はマルワの問題、4は電話の父の問題）。
// - 手帳の「（ここで、お客さまと一緒に、走る）」で、三人がセド祭の境の石のまわりを走る。
// - 南の墓：手帳は「修復中。中には、入れません。二〇〇六年」。でも人が下から上がってくる。2021年に開いていた。
//   「入れません」の行の下に、鉛筆の薄い字「直ったら、青い壁を、必ず見せること」。父は自分で見たことがないまま、それを書いていた。
// - 地上で、電話の父に写真を見せる。父は長く黙ってから「……青いな」。それから、手帳に書かなかった問題（ジェセルの名）を出す。
// - 結び：マルワが手帳に自分の字で書き足し、彼女は最初のト書きの下に「笑いました」と書く。主人公の一行は選択。
=== eg_cairo_main_saqqara_battle ===
# scene
# title: 書き足しの手帳
# on_done: count cairo_stories
# on_done: clue eg_clue_cairo_saqqara_vessels
# person: eg_marwa
# person: eg_youssef
# observe: cairo_saqqara
-> eg_cairo_saqqara_guide ->
# background: eg_bg_cairo_saqqara
# speaker: narrator
声の主は、中庭のまん中に、一人で立っていた。
# speaker: narrator
二十代の半ばくらいの女の人。淡い色のスカーフに、首から下げた名札。片手に、角のすり切れた手帳を開いている。
# speaker: narrator
彼女の前には、誰もいなかった。少し離れた所で、ラクダの横にしゃがんだ男が、退屈そうにそれを眺めているだけだ。
# speaker: eg_marwa
# unnamed
# term: eg_term_imhotep
このピラミッドを設計したのは、王さまの大臣、イムホテプ。映画に出てくるミイラとは、別の人で、ございます
# speaker: narrator
彼女は手帳に目を落とし、同じ調子のまま、続きを読み上げた。
# speaker: eg_marwa
# unnamed
かっこ。ここで、お客さまが笑う。かっこ閉じ
# speaker: narrator
# pause: 600
一拍おいて、{heroine_name}が吹き出した。
# speaker: heroine
# reaction: heroine,teasing_big,music
……ふふっ。ごめんなさい。かっこまで、読んじゃうから
# speaker: narrator
女の人が、ぱっと振り向いた。手帳を胸に抱えて、こちらと、ラクダの男と、空っぽの中庭を、順番に見る。
# speaker: eg_marwa
# unnamed
……日本の、かた？
# speaker: heroine
# emotion: smile
はい。ちゃんと笑いました。……ジョークじゃなくて、かっこのほうで
# speaker: eg_marwa
# unnamed
それは……台本に、ない
# speaker: eg_marwa
# introduce: eg_marwa
マルワです。ガイドの見習いです。明日、初めて、日本からの団体を案内します。二十人
# speaker: eg_marwa
それで、今日は練習。……お客さんがいないので、ピラミッドに向かって
# speaker: narrator
マルワは、手帳をこちらへ向けて見せた。
# speaker: narrator
ページの上で、何種類もの字が重なっていた。色のあせた青いインクの字。
# speaker: narrator
その上から引かれた、黒いペンの線と直し。余白には、鉛筆の小さな書きこみ。
# speaker: eg_marwa
父の手帳です。父は、日本語のガイドでした。一九九四年から、ずっと、これで案内してた
# speaker: eg_marwa
わたしの日本語も、半分は、この手帳で覚えました。夕ごはんのとき、父が毎晩、読み上げるので
# speaker: heroine
# reaction: heroine,surprised,question
毎晩？　家族みんなで、ピラミッドの案内を聞きながら、夕ごはん？
# speaker: eg_marwa
はい。母は、もう全部、言えます。日本語は、分からないのに
# speaker: heroine
# reaction: heroine,teasing,music
……それ、すごく聞いてみたい
# speaker: narrator
{heroine_name}は、手帳とマルワの顔を見くらべて、それから、ぱっと手を挙げた。
# speaker: heroine
# emotion: teasing
マルワさん。練習のお客さん、わたしたちじゃ、だめですか
# speaker: heroine
# emotion: teasing
笑う所では、ちゃんと笑います。意地悪な質問をするお客さんも、できますよ
# speaker: eg_marwa
……いいんですか
# speaker: heroine
# emotion: smile
本物のお客さんより、ちょっと、うるさいかもしれないけど
# speaker: narrator
マルワは名札をまっすぐに直して、手帳の最初のページを開いた。それから、深く息を吸った。
# speaker: eg_marwa
……皆さま。本日は、サッカラへ、ようこそ、おいでくださいました

// ───── 南の中庭。境の石（セド祭）。
# speaker: narrator
マルワが最初に立ち止まったのは、ピラミッドの前に広がる、南の中庭だった。
# speaker: narrator
砂の上に、低い石の台が、間をあけて置かれている。どれも、片側がふくらんだ、曲がった形をしていた。
# speaker: eg_marwa
ここで、皆さまに、問題で、ございます
# speaker: eg_marwa
……かっこ。ここで、お客さまに、問題を出す。かっこ閉じ
# speaker: heroine
# emotion: teasing
今度は、かっこを読まずに言えたら、満点だったのに

::: quiz eg_cairo_saqqara_heb_sed
difficulty: easy
question: 階段ピラミッドの南の中庭に、曲がった形の低い石が置かれています。マルワの父の手帳の問題です。「王さまは、この石のまわりで、何をしたでしょう？」
answer: 石のまわりを走って、まだ国を治める力があることを見せた
answer: 石の上に立って、集まった人々に、新しい決まりを読み上げた
answer: 石の影の長さを測って、ナイルの水があふれる日を決めた
correct: 1
hint: 中庭は、王さまが自分の体を使う、お祭りの場所でした。
right: 曲がった形の石は、セド祭（ヘブ・セド）の境の印と考えられています。王は境の印のまわりを走り、体の力と、上下エジプトを治める力が衰えていないことを見せました。セド祭は、王の位について三十年ほどで行い、そのあとは三、四年ごとに繰り返す、王を若返らせる祭りです。第1王朝のデン王の札にも、境の印のまわりを走る王が刻まれています。墓の中に中庭と印を造ったのは、死んだあとも、永遠に祭りを続けるためでした。
wrong: 王は、石のまわりを走りました。曲がった石はセド祭（ヘブ・セド）の境の印と考えられ、王はそのまわりを走って、国を治める力がまだあることを見せました。王の位について三十年ほどで行う、王を若返らせる祭りです。墓の中に造ったのは、死んだあとも祭りを続けるためでした。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_marwa
    正解で、ございます！　……本当のお客さんに、当てられた
    # speaker: heroine
    # emotion: happy
    王さまの、体力測定だ
- else:
    # speaker: eg_marwa
    走りました。この石のまわりを。王さまが、自分で
    # speaker: heroine
    # reaction: heroine,surprised,question
    王さまが、自分で？　……体力測定みたい
}
# speaker: eg_marwa
三十年、王さまをやったあとで、です。まだ走れるって、みんなに見せる
# speaker: heroine
# emotion: teasing
三十年がんばったのに、ごほうびじゃなくて、テストなんだ
# speaker: eg_marwa
そのお祭りには、もう一つ、名前があります。……しっぽの祭り
# speaker: heroine
# reaction: heroine,surprised,question
しっぽ？
# speaker: eg_marwa
昔の王さまは、腰の後ろに、動物のしっぽを付けていたんです。そこから
# speaker: heroine
# reaction: heroine,teasing_big,music
しっぽを付けて、走るの……。ちょっと、かわいい
# speaker: narrator
マルワは手帳のページをめくって、そこで、手を止めた。
# speaker: eg_marwa
……かっこ。ここで、お客さまと一緒に、走る。かっこ閉じ
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
走るの？　お客さんも？
# speaker: eg_marwa
父は、毎回、走ってたそうです。お客さんと一緒に。……日本のお客さんは、みんな、まじめに走るって
# speaker: narrator
{heroine_name}は、もう、靴のひもを確かめていた。
* [「走ろう」 # option: saqqara_run_together]
    # speaker: narrator
    # se: footsteps_run
    三人で、石のまわりを走った。砂に足を取られて{heroine_name}が笑い、スカーフを押さえながらマルワが笑った。
    # speaker: heroine
    # emotion: happy
    はあ……。王さま、これを、三十年たってから、やったの？
* [「しっぽの代わりは？」 # option: saqqara_run_tail]
    # speaker: heroine
    # emotion: teasing
    しっぽ……。じゃあ、これ
    # speaker: narrator
    {heroine_name}は、ハンカチを腰の後ろにはさんだ。それから、マルワと並んで走り出した。
    # speaker: narrator
    # se: footsteps_run
    白いハンカチが、走るたびに、ぱたぱたと揺れた。
* [走る二人を、写真に撮る # option: saqqara_run_photo]
    # speaker: narrator
    # se: footsteps_run
    マルワと{heroine_name}が、並んで石のまわりを走る。画面の中で、二人とも、途中から笑っていた。
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……撮ってたの？　走ってる顔、変じゃなかった？
-
# speaker: narrator
ラクダの横の男が、手を叩いて笑っていた。
# speaker: eg_marwa
はあ、はあ……。明日も、やります。二十人と
# speaker: heroine
# emotion: smile
絶対、盛り上がるよ。……しっぽは、配ったほうがいいかも

// ───── ピラミッドの裾。建て増しと、4万の器。
# speaker: narrator
ピラミッドの裾に沿って、北の側へ回る。歩きながら、マルワが手帳を読んだ。
# speaker: eg_marwa
このピラミッドは、最初から、この形では、ございません。はじめは、四角くて平たい台の形のお墓
# speaker: eg_marwa
それを広げて四つの段にして、もう一度広げて、六つの段にしました
# speaker: heroine
# emotion: surprised
二回も、建て増ししたお墓なんだ
# speaker: eg_marwa
# term: eg_term_djoser
そして、ピラミッドの下からは、石の器が、四万個も出てきました。多くは、ジェセル王より前の、昔の王さまたちの器です
# speaker: heroine
# reaction: heroine,surprised,question
自分のじゃない器を、四万個？
# speaker: eg_marwa
昔の王さまたちのお墓が、荒らされていたので
# speaker: eg_marwa
ジェセル王がお墓を直して、器を、自分のピラミッドの下に移して、しまっておいた、と考えられています
# speaker: heroine
# emotion: smile
前の人たちの物を、まとめて預かったんだ
# speaker: narrator
{heroine_name}は、マルワの手帳を、もう一度のぞきこんだ。青いインクの字の上に、黒い字。その横に、鉛筆の字。
# speaker: heroine
# emotion: teasing
この手帳も、二回くらい、建て増ししてるね
# speaker: eg_marwa
……ほんとだ。父の字が、三階建て
{ cond("flag eg_letter_read_1"):
    # speaker: heroine
    # emotion: serious
    誰かの手書きを、続きから読ませてもらうの、この旅で、二度目かも
    # speaker: narrator
    一度目は、お茶でにじんだ、ハーゼムのおばあさんの手紙だ。
}

// ───── セルダブ。
# speaker: narrator
ピラミッドの北の面に、斜めに傾いた石の箱が、寄りかかるように建っていた。
# speaker: narrator
こちらを向いた面に、小さな穴が二つ、並んで開いている。
# speaker: eg_marwa
# term: eg_term_serdab
セルダブ、で、ございます。……アラビア語で、「地下室」という意味です
# speaker: heroine
# reaction: heroine,surprised,question
地下室？　……地面の上に、あるのに
# speaker: eg_marwa
はい。……父の手帳には、「かっこ。ここで、お客さまが、つっこむ」と書いてあります
# speaker: heroine
# reaction: heroine,exasperated,sweat
つっこまされた……
# speaker: eg_marwa
穴から、のぞいてみてください
# speaker: narrator
{heroine_name}は背伸びをして、片方の穴に、目を当てた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わっ……！　中に、誰か座ってる。……目が、合った
# speaker: narrator
暗い石の箱の中で、腰かけた王の像が、まっすぐこちらを見返していた。
# speaker: eg_marwa
いま中にいるのは、写しです。本物は、カイロの考古学博物館に
# speaker: narrator
マルワは手帳の裏表紙のポケットから、古い絵葉書を一枚、抜き出した。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_djoser_statue
ガラスのケースの中に、腰かけた王の像が写っている。頭に布をかぶり、あごに長いひげ。片腕を、胸に当てていた。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_djoser_statue # exhibit_focus: 0.41 0.09 0.18 0.11
顔のまん中で、目の所だけが、暗い穴になっている。
# speaker: heroine
# reaction: heroine,surprised,question
……目が、ない？
# speaker: eg_marwa
はじめは、水晶と、黒い黒曜石が、はめてあったそうです。昔の泥棒が、えぐって持っていきました
# speaker: heroine
# emotion: serious
目がないのに、さっき、目が合った気がした
# speaker: eg_marwa
父も、同じことを書いてます。「かっこ。ここで、お客さまが、目が合ったと言う」
# speaker: heroine
# reaction: heroine,exasperated,sweat
……言っちゃった。台本どおりに
# speaker: eg_marwa
ここで、問題です。……かっこは、もう読みません

::: quiz eg_cairo_saqqara_serdab_holes
difficulty: medium
question: 階段ピラミッドの北の、セルダブ（像の小部屋）。閉じた部屋の中に王の像が座り、北の壁に、小さな穴が二つ開いています。マルワの父の手帳の問題です。「この穴は、何のための穴でしょう？」
answer: 像に宿った王が、外の儀式を見て、香や供え物の匂いを受け取るため
answer: 中の像が湿気で傷まないように、風を通すため
answer: 神官が、穴から中の像に、毎朝あいさつの声をかけるため
correct: 1
hint: 部屋の中の王は、像の姿で、まだ暮らしていることになっていました。
right: 王のカー（生きる力）は像に宿り、北の壁の二つの穴から、外で行われる儀式を見ていたと考えられています。死んだ王が息をし、食べられるようにする「口開け」の儀式や、香をたく儀式です。穴は、供え物の匂いを、中の像へ届ける道でもありました。セルダブはアラビア語で「地下室」。もとはペルシア語で「冷たい水」という意味の言葉です。
wrong: 穴は、像に宿った王が、外の儀式を見るためのものと考えられています。「口開け」の儀式や、香をたく儀式。穴は、供え物の匂いを、中の像へ届ける道でもありました。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_marwa
    正解です。……見るためと、匂いをかぐための、穴
    # speaker: heroine
    # emotion: smile
    お供えの匂いが、ちゃんと届くように、なんだ
- else:
    # speaker: eg_marwa
    王さまが、外の儀式を見るための穴です。それと、お供えの匂いが、中に届くように
}
# speaker: heroine
# emotion: teasing
じゃあ、さっきのぞいてたのは、わたしじゃなくて、王さまのほうだったんだ
# speaker: eg_marwa
父の手帳だと、ここで、お客さまは、もう一回、のぞきます
# speaker: narrator
{heroine_name}は、言われたとおりに、もう一度、背伸びをした。
# speaker: heroine
# reaction: heroine,shy,blush
……やっぱり、見られてる

// ───── 南の墓。
# speaker: narrator
セルダブを離れ、ピラミッドを回りこんで、さっき走った中庭を、南の端まで横切った。
# speaker: narrator
周壁の南の端に、もう一つ、墓があった。石の壁の上の縁に、鎌首をもたげたコブラの頭が、ずらりと並んで彫られている。
# speaker: eg_marwa
南の墓、で、ございます。ここは……
# speaker: narrator
マルワは手帳を読み上げかけて、口を閉じた。
# speaker: eg_marwa
……「修復中。中には、入れません」。二〇〇六年
# speaker: eg_marwa
すみません。ここは、飛ばします
# speaker: narrator
そのとき、墓の脇の地面から、帽子をかぶった家族連れが、一人ずつ上がってきた。地面に、下へ続く階段の口が開いている。
# speaker: heroine
# reaction: heroine,surprised,question
……今、下から、人が出てきましたよね
# speaker: narrator
マルワは、階段の口と手帳とを見くらべた。それから、携帯で何かを調べて、目を丸くした。
# speaker: eg_marwa
二〇二一年に……開いてる。修復が、終わって
# speaker: eg_marwa
父の手帳は、二〇一一年で終わってるんです。その年から、お客さんが、がくっと減って。父は、そのまま、案内をやめました
# speaker: eg_marwa
今は、家で、母に案内してます。毎晩
# speaker: heroine
# emotion: smile
……お母さん、ベテランのお客さんだ
# speaker: narrator
マルワは、「入れません」の行を、指でなぞった。その指が、行の下で止まった。
# speaker: narrator
黒いペンの字の下に、鉛筆の、薄い字があった。
# speaker: narrator
# letter: note
直ったら、青い壁を、必ず見せること。
# speaker: eg_marwa
……知らなかった。こんなの、書いてあったんだ
# speaker: heroine
# emotion: smile
直りましたよ、って、教えてあげなきゃ
# speaker: eg_marwa
……行きます。皆さま、こちらへ。足もとに、お気をつけて、ございます

# speaker: narrator
階段は、地面の下へ、まっすぐに降りていた。段は高く、手すりにつかまらないと、足がすべる。
# speaker: narrator
降りても、降りても、まだ続く。地上の光が、背中のほうで、小さな四角になった。
# speaker: heroine
# emotion: worried
……どこまで、降りるの
# speaker: eg_marwa
三十メートルくらい、です。……今のは、手帳を見ないで言えました
# speaker: narrator
いちばん下に、桃色の花崗岩の大きな塊を組み上げた、石の棺の部屋があった。
# speaker: narrator
その先の、低い通路を抜けたとき、電灯の光が壁に当たって、青く跳ね返った。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_blue_tiles
壁一面に、小さな青い板が、びっしりと並んでいた。縦に長い板が、白い横の帯をはさんで、何段も、何段も。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
……青い
# speaker: narrator
誰も、しばらく、何も言わなかった。
# speaker: eg_marwa
……ニューヨークの美術館にも、同じ青い壁が、運ばれて飾ってあります。ピラミッドの下のほうの青い部屋は、今は入れないので
# speaker: eg_marwa
でも、ここのは、まだ、壁にある
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_blue_tiles # exhibit_focus: 0.4 0.45 0.2 0.12
近くで見ると、一枚一枚、青さがちがう。濃い青、緑がかった青、白っぽくなった青。
# speaker: eg_marwa
……問題です。これは、父の手帳じゃなくて、わたしの問題

::: quiz eg_cairo_saqqara_blue_walls
difficulty: medium
question: 南の墓の地下の部屋。壁一面に、青いファイアンスの小さな板が並んでいます。マルワが、自分で考えた問題です。「この青い壁は、何をまねて作られたのでしょう？」
answer: ナイルの水面。死んだ王の魂が、舟で渡っていけるように
answer: 王宮の壁に掛けた、葦で編んだむしろ
answer: 夜の空。青い地に、星の代わりの白い帯
correct: 2
hint: 地下の部屋は、死んだ王が暮らすための、もう一つの住まいでした。
right: 青い板の壁は、王宮の壁に掛けた葦のむしろ（ござ）をまねたものです。ピラミッドと南の墓の地下の部屋は、死んだ王が暮らす地下の王宮で、壁は王宮の正面の形にならっています。ファイアンスは、砕いた石英を練って焼き、表面をガラス質で光らせた焼き物です。そして、いちばん腕のいい職人が、いちばん細かい仕事を残したのは、この、いちばん暗くて誰も入らない場所でした。生きている人に見せるためではなく、王があの世で暮らすための壁だったのです。
wrong: 青い壁は、王宮の壁に掛けた葦のむしろ（ござ）をまねたものです。地下の部屋は、死んだ王が暮らす地下の王宮でした。いちばん腕のいい職人が、いちばん暗くて誰も入らない場所に、いちばん細かい仕事を残しています。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_marwa
    正解です。……わたしの問題でも、当たった
    # speaker: heroine
    # emotion: smile
    草のござを、焼き物で作ったんだ。……入口の柱と、同じだね
- else:
    # speaker: eg_marwa
    むしろ、です。葦で編んだ、ござ。王宮の壁に掛けてあった物
    # speaker: heroine
    # reaction: heroine,surprised,question
    ござを、焼き物で？　……入口の柱と、同じだ。草を、石で作ってた
}
# speaker: heroine
# emotion: serious
こんなに暗い所なのに、こんなに、丁寧
# speaker: eg_marwa
いちばん上手な職人が、いちばん暗い所に、いちばん細かい仕事をしたんです。生きている人は、誰も見に来ないのに
# speaker: heroine
# emotion: serious
見るのは、王さまだけ
# speaker: narrator
青い壁の途中に、扉の形の枠が三つ、並んでいた。その一つの上に、浮き彫りの王がいる。
# speaker: narrator
背の高い白い冠をかぶり、あごにひげを付けて、大きく足を開いて、走っていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
走ってる……！　さっきの、お祭りだ
# speaker: eg_marwa
三十年がんばった王さまが、ここで、ずっと走ってる
# speaker: heroine
# emotion: teasing
しっぽは、付いてる？
# speaker: eg_marwa
……明日までに、確かめておきます
# speaker: narrator
マルワは、携帯を取り出した。画面の上で、電波の印が、一本も立っていない。
# speaker: eg_marwa
父に、見せたかったのに
# speaker: heroine
# emotion: smile
写真、撮っておこう。上に出たら、見せればいいよ
# speaker: narrator
マルワは、青い壁と、走る王を、何枚も撮った。撮るたびに画面を確かめて、また撮った。

// ───── 地上へ。ターメイヤ。
# speaker: narrator
三十メートルの階段を上りきるころには、三人とも、息が切れていた。
# speaker: narrator
地上の光の中で、マルワのおなかが、小さく鳴った。
# speaker: eg_marwa
……朝から、練習してたので。お昼を、忘れました
{ cond("item eg_cairo_taameya held"):
    -> taameya
}
-> call

= taameya
# speaker: heroine
# reaction: heroine,surprised,exclamation
あ。……ねえ、あれ
# speaker: narrator
{heroine_name}が、こちらの鞄を指さした。タクシーの運転手に持たされた、ターメイヤが入っている。
* [包みを、マルワに渡す # option: give_taameya]
    # give: eg_cairo_taameya eg_marwa
    # speaker: narrator
    鞄から出すと、揚げた豆の匂いがした。マルワが、目を丸くする。
    # speaker: eg_marwa
    # local_word: eg_cairo_word_taameya
    ターメイヤ……。いいんですか
    # speaker: heroine
    # emotion: happy
    タクシーの運転手さんの、おすそわけの、おすそわけです
    # speaker: eg_marwa
    ガイドが、お客さんに、お昼をもらってしまいました。……これは、手帳に書いてない
* [包みのことは、言わずにおく # option: keep_taameya]
    # speaker: narrator
    マルワは鞄から水を出して、ひと口だけ飲んだ。
- -> call

// ───── 電話の父。
= call
# speaker: narrator
# se: phone_ring
マルワは日陰の石に腰かけて、電話をかけた。スピーカーにすると、向こうで、テレビの音がしている。
# speaker: eg_youssef
# unnamed
アロー？　マルワか。どうした。明日は、明日だろう
# speaker: eg_marwa
お父さん。今、サッカラ。日本の人が二人、練習のお客さんになってくれてる
# speaker: eg_youssef
# unnamed
日本の？　……ちょっと待て。テレビを消す
# speaker: narrator
テレビの音が消えて、代わりに、ゆっくりした日本語が聞こえてきた。
# speaker: eg_youssef
# cutin: name
皆さま。ユースフで、ございます。娘が、たいへん、お世話になって、ございます
# speaker: heroine
# reaction: heroine,teasing_big,music
……ほんとに、手帳と同じ話し方
# speaker: eg_marwa
お父さん。南の墓、開いてたよ。二〇二一年から
# speaker: eg_youssef
……開いてた？
# speaker: eg_marwa
入ってきた。……今、写真、送る
# speaker: narrator
マルワが写真を送ると、電話の向こうが、静かになった。
# speaker: narrator
# pause: 800
長いあいだ、何も聞こえなかった。
# speaker: eg_youssef
……青いな
# speaker: eg_youssef
十七年、口で言ってきた。「地下の部屋は、青い板で、いっぱいで、ございます」。……自分の目で見たことは、一度もなかった
# speaker: eg_youssef
本の写真より、ちょっと、青い
# speaker: heroine
# emotion: smile
本物のほうが、青かったです
# speaker: eg_youssef
走ってる王さまも、いたか
# speaker: eg_marwa
いた。白い冠で
# speaker: eg_youssef
……よし。じゃあ、お客さんに、問題を出してもいいか。お父さんから
# speaker: eg_marwa
え？
# speaker: eg_youssef
手帳には、ずっと書かなかった問題だ
# speaker: eg_youssef
皆さま。あの王さまの名前は、ジェセル王。……と、わたしは、十七年、言ってきました。でも、本当は、ちょっと、ちがいます

::: quiz eg_cairo_saqqara_netjerikhet
difficulty: hard
question: 階段ピラミッドの王は、ふつう「ジェセル王」と呼ばれます。けれど、この墓の中では、王は「ネチェリケト」と書かれています。電話の向こうの、マルワの父の問題です。「では、『ジェセル』は、誰が呼んだ名前でしょう？」
answer: 王が死んだあと、息子が、あの世で使う名として贈った
answer: 千年以上あとの時代に、ここを訪れた人たち
answer: ギリシャ人の歴史家が、ギリシャ語に直して付けた
correct: 2
hint: このピラミッドは、昔のエジプトの人にとっても、もう古い物でした。
right: この墓の中で、王は、ホルスの名「ネチェリケト」（神の体）で呼ばれています。「ジェセル」は、千年以上あとの新王国の時代に、ここを訪れた人たちが呼んだ名だとされます。カイロの博物館にある座像の台にも、ネチェリケトの名が彫られています。ネチェリケトの「神」の字は、棒に付けた旗の形。「体」の字は、動物のおなかを下から見た形で、しっぽが付いています。
wrong: 「ジェセル」は、千年以上あとの新王国の時代に、ここを訪れた人たちが呼んだ名だとされます。この墓の中で、王は、ホルスの名「ネチェリケト」（神の体）で呼ばれています。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_youssef
    正解で、ございます。……日本のお客さんは、やっぱり、まじめだ
- else:
    # speaker: eg_youssef
    残念で、ございます。……でも、わたしも、最初は知らなかった
}
# speaker: eg_youssef
千年あとに、ここへ来た人たちが、そう呼んだんです。……観光客ですな。マルワの明日のお客さんの、ずっと先輩だ
# speaker: heroine
# reaction: heroine,surprised,question
じゃあ、ジェセルって、お客さんが付けた呼び名？
# speaker: eg_youssef
そういうことで、ございます
# speaker: eg_marwa
……お父さん。知ってて、手帳に書かなかったの？
# speaker: eg_youssef
お客さんは、ジェセルで覚えてくる。ネチェリケトと言うと、みんな、ぽかんとする。……だから、書かなかった
# speaker: narrator
マルワは、絵葉書を、もう一度取り出した。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_djoser_statue # exhibit_focus: 0.26 0.87 0.48 0.11
像の台の前の面に、小さな字が並んでいる。
# speaker: eg_marwa
この台にも、彫ってあるんです。王さまの称号と、ネチェリケトの名前
# speaker: eg_marwa
「神」の字は、棒に付けた旗の形。「体」の字は、動物のおなかを、下から見た形です。……しっぽ付きの
# speaker: heroine
# reaction: heroine,teasing_big,music
名前にも、しっぽ
# speaker: eg_youssef
マルワ。明日のお客さんが、ぽかんとしても、いい。……書き足しなさい。お前の字で
# speaker: eg_youssef
鉛筆じゃなくて、ペンでな。お父さんみたいに、下に小さく書いて、何年も気づかれないのは、だめだ
# speaker: eg_marwa
……うん
# speaker: eg_youssef
それから、走るのは、絶対に、やめるな
# speaker: narrator
電話が切れたあとも、マルワは、しばらく画面を見ていた。
{
- quiz_score >= 4:
    # speaker: eg_marwa
    明日のお客さんが、皆さまくらい当てたら、困ります。……わたしの出番が、なくなる
- quiz_score >= 2:
    # speaker: eg_marwa
    半分くらい当たるのが、いちばん案内しやすいです。……本当です
- else:
    # speaker: eg_marwa
    外れるたびに説明が長くなって、いい練習になりました。……本当です
}

// ───── 書き足し。
# speaker: narrator
マルワは鞄からペンを出して、手帳を開いた。
# speaker: narrator
「修復中。中には、入れません」の行に、まっすぐ線を引く。その下に、ゆっくりと書いた。
# speaker: narrator
# letter: note
入れます。青い壁は、必ず見せること。王さまの名前は、ネチェリケト。ジェセルは、千年あとのお客さんが呼んだ名前。
# speaker: narrator
それからページを戻して、最初のジョークの所を開いた。「（ここで、お客さまが笑う）」。
# speaker: eg_marwa
お客さま。ここに、一行、書いてもらえますか。最初のお客さんの字で
# speaker: heroine
# reaction: heroine,surprised,question
わたしが？
# speaker: narrator
{heroine_name}はペンを受け取って、少し考えてから、かっこの下に書いた。
# speaker: narrator
# letter: note
笑いました。ジョークじゃなくて、このかっこで。
# speaker: eg_marwa
……これ、明日、読み上げます
# speaker: heroine
# reaction: heroine,exasperated,sweat
読まないで！　……かっこも、読まないでね
# speaker: narrator
マルワが、手帳とペンを、こちらへ差し出した。
# speaker: eg_marwa
お連れの方も。一行
* [彼女の字の下に、自分の名前を並べて書く # option: saqqara_sign_names]
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……並んじゃった。千年あとに誰かが読んだら、二人で来たって、ばれるね
* [「ここで、走った」とだけ書く # option: saqqara_write_ran]
    # rel: spark +1
    # speaker: heroine
    # emotion: happy
    走ったね。……明日の二十人も、ちゃんと走らせてあげてね
    # speaker: eg_marwa
    走らせます。しっぽも、配ります
* [何も書かずに、ペンを返す # option: saqqara_return_pen]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    そうだね。ここから先は、マルワさんの字の番だもんね
    # speaker: eg_marwa
    ……はい。父の字の上に、わたしの字
-
# speaker: narrator
マルワは手帳を閉じて、胸の前に抱えた。名札を、もう一度まっすぐに直す。
# speaker: eg_marwa
皆さま。本日は、サッカラへ、ようこそ、おいでくださいました。……明日、もう一回、言います
# speaker: narrator
マルワはお辞儀をして、駐車場のほうへ歩いていった。途中で一度振り返って、手帳を高く掲げた。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: teasing
    ねえ。わたしたちも、千年あとには、誰かに、ちがう名前で呼ばれてるかもね
    # speaker: heroine
    # emotion: shy
    ……そのときは、二人まとめて、呼ばれたいな
- else:
    # speaker: heroine
    # emotion: smile
    明日のお客さん、いいなあ。……最初のお客さんより、上手に笑うかな
}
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
    # speaker: narrator
    ギザのふもとから、毎朝、宿にパンを届けに来る人だ。
}
# speaker: narrator
# photo: eg_album_c126 # photo_caption: 舳先の目は、前を向いてるだけ
彼女は穴から目を離し、バッグから舟を出した。舳先の目が、こちらを向いていた。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_saqqara_serdab_005
……この子の目は、前を向いてるだけ。……たぶんね
-> END
