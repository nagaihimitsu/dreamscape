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
// 展示は6つ。ジェセル王の座像の古い絵葉書（トリノ・エジプト博物館の写真アーカイブ）／ピラミッドの地下の青い板の壁（メトロポリタン美術館）／
//   周りの壁と入口・葦の束の柱の廊下（Jorge Láscar）／南の墓のコブラの飾り（Nate Loper）／丸太の形の天井（Kurohito。柱の廊下に残る天井）。
// 囲む所（# exhibit_focus:）：座像＝顔 0.41 0.09 0.18 0.11、台の前の面の字 0.26 0.87 0.48 0.11／青い板＝板の並び 0.4 0.45 0.2 0.12／
//   周りの壁＝壁の出っ張り 0.6 0.24 0.28 0.41、入口 0.46 0.43 0.09 0.23／柱の廊下＝右の柱 0.55 0.02 0.22 0.96／天井＝丸太の形の石 0.39 0.28 0.19 0.38。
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
サッカラ？　遠いよ。でも、俺はいい道を知ってるんだ。ヤッラ！　さあ、行こう
# speaker: narrator
車が走り出すと、運転手は道の話を始めた。どの橋が混むのか、どの抜け道を自分が最初に見つけたのか。
# speaker: eg_ashraf
# cutin: name
俺はアシュラフ。タクシーを運転して二十年だ。カイロの渋滞なら、どれも顔見知りだよ
# speaker: heroine
# reaction: heroine,smile
# voice: eg_cairo_trip_saqqara_taxi_001
渋滞と、顔見知りなんですね……
# speaker: narrator
# photo: eg_album_c093 # photo_caption: ダッシュボードの上の、油の染みた紙袋
ダッシュボードの上で、油の染みた紙袋が揺れていた。袋から、揚げた豆の匂いがする。
# speaker: eg_ashraf
# local_word: eg_cairo_word_itfaddal
# local_word: eg_cairo_word_taameya
俺の昼めしだ。ターメイヤだよ。……食べるか？　イトファッダル、どうぞ
* [ありがとうございます。いただきます。 # option: taameya_yes]
    # item: eg_cairo_taameya
    # speaker: narrator
    # photo: eg_album_c094 # photo_caption: 運転手さんの昼ごはん
    # term: eg_term_taameya
    薄いパンに、揚げた豆の団子と野菜がはさんである。{heroine_name}は両手で受け取って、ひと口かじった。
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_cairo_trip_saqqara_taxi_002
    あつっ……。でも、おいしい。豆の味がしっかりする
    # speaker: eg_ashraf
    だろう？　もう一つ包んでやる。あとで腹が減ったら食べな
    # speaker: narrator
    断る間もなく、紙に包んだもう一つが、こちらの膝の上に置かれた。
* [いえ、さっき食べたので、大丈夫です。 # option: taameya_no]
    # speaker: eg_ashraf
    そうか。じゃあ、俺が食べる
    # speaker: narrator
    # photo: eg_album_c095 # photo_caption: 片手で食べる運転手
    アシュラフは片手でハンドルを切りながら、もう片方の手で器用に食べはじめた。
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_trip_saqqara_taxi_003
    あの、前……前を見てください！
    # speaker: eg_ashraf
    見てる見てる。二十年、ずっとこうやって食べてるんだ
* [それ、何でできているんですか？ # option: taameya_what]
    # item: eg_cairo_taameya
    # speaker: eg_ashraf
    そら豆だ。よその国の豆の揚げ団子は、ひよこ豆で作るのが多いだろう？
    # speaker: eg_ashraf
    # term: eg_term_taameya
    でも、エジプトのターメイヤは、たいていそら豆なんだ
    # speaker: narrator
    そう言いながら、アシュラフは紙袋ごとこちらへ差し出した。
    # speaker: eg_ashraf
    説明するより、食べたほうが早い。一つは今食べて、もう一つは後で食べな
    # speaker: heroine
    # emotion: happy
    # photo: eg_album_c094 # photo_caption: 運転手さんの昼ごはん
    # voice: eg_cairo_trip_saqqara_taxi_004
    じゃあ、いただきます。……そら豆って、こんなに香ばしくなるんだ
-
# speaker: narrator
# se: phone_ring
# photo: eg_album_c096 # photo_caption: 携帯の画面に、息子の写真
信号で止まったとき、アシュラフの携帯が鳴った。画面には、若い男の写真が出ている。
# speaker: eg_ashraf
息子だ。十七歳になる。……なんだ、今は仕事中だぞ
# speaker: narrator
電話の向こうの早口が、車の中まで聞こえてくる。アシュラフの眉が、だんだん寄っていった。
# speaker: eg_ashraf
橋の上でトラックが止まってる？　……誰に聞いた。……自分で見た？　学校の時間に、なんで橋の上にいるんだ
# speaker: narrator
アシュラフは電話を切ると、黙ってハンドルを切った。
# speaker: narrator
車は、さっき自慢していた道ではなく、別の細い道へ入っていく。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_trip_saqqara_taxi_007
今のは、息子さんに教わった道ですか
# speaker: eg_ashraf
俺の道だ。あいつは、俺の隣に乗って覚えただけだ
# speaker: narrator
# photo: eg_album_c097 # photo_caption: バックミラーに映った、うれしそうな顔
そう言いながらも、口の端がどうしても上がってしまうらしい。
# speaker: narrator
バックミラーに映った顔は、怒っている人の顔ではなかった。
# speaker: eg_ashraf
ヤッラ、さあ行くぞ。この話は、ここまでだ
# speaker: narrator
窓の外の建物が、少しずつまばらになっていった。
-> END

::: exhibit eg_exhibit_cairo_saqqara_djoser_statue
name: ジェセル王の座像
place: カイロのエジプト考古学博物館（もとはサッカラのセルダブ）
description: 1924〜25年の発掘で、階段ピラミッドの北のセルダブ（像の小部屋）から見つかった、石灰岩の王の座像です。高さは142センチ。エジプトの等身大の像としては、知られているかぎりいちばん古いもので、もとは色が塗られていました。
description: 目には水晶と黒曜石がはめこまれていましたが、昔の泥棒がえぐり取りました。台の前の面には、王の称号と、王の名の一つであるホルス名「ネチェリケト（神の体）」が彫られています。
description: 今、セルダブの中に座っているのは、石膏で作った写しの像です。
photo_note: トリノ・エジプト博物館の写真アーカイブが公開している、カイロの博物館の古い絵葉書です（Album3_039）
image: eg_img_cairo_saqqara_djoser_statue
:::

::: exhibit eg_exhibit_cairo_saqqara_blue_tiles
name: 地下の部屋の、青い板の壁
place: ニューヨークのメトロポリタン美術館（もとはサッカラの、ジェセル王の地下の部屋）
description: 階段ピラミッドの地下の部屋の壁を飾っていた、青いファイアンスの板です。ファイアンスは、砕いた石英を練って焼き、表面をガラス質で光らせた焼き物です。縦に長い小さな板が、白い横の帯をはさんで、何段も並んでいます。
description: ピラミッドを囲む壁（周壁）の南の端にある「南の墓」の地下にも、同じ青い板で飾った部屋が三つあります。
description: 高さ113センチ、幅73.7センチ。メトロポリタン美術館が、1948年にほかの品との交換で手に入れました。
photo_note: メトロポリタン美術館が公開している写真です（48.160.1）
image: eg_img_cairo_saqqara_blue_tiles
:::

::: exhibit eg_exhibit_cairo_saqqara_enclosure_wall
name: 周りの壁と、ただ一つの入口
place: サッカラ（ジェセル王の階段ピラミッドを囲む壁の、東の面の南の端）
description: ジェセル王のピラミッドのまわりは、高さ10.5メートル、長さ1.6キロより長い壁で囲まれています。中は石を積んだ芯で、外側は、トゥーラの白っぽい石灰岩で、すっかり包んでありました。
description: 壁の外の面には、4.1メートルおきに出っ張りがあり、縦に長いくぼみが彫られています。そのくぼみは、全部で1680。出っ張りのうち十四は大きく、閉じた両開きの扉が彫ってあります。
description: 十五番目の出っ張りが、東の面の南の端にあり、そこにだけ本当の入口があります。写真のまん中の暗い口が、その入口です。両わきの塔のような出っ張りの間を抜けると、細い通路から、柱の並ぶ廊下へ続きます。
photo_note: Jorge Láscar さんが2012年に撮った写真です（Flickr、CC BY 2.0）
image: eg_img_cairo_saqqara_enclosure_wall
:::

::: exhibit eg_exhibit_cairo_saqqara_colonnade
name: 葦の束の形の柱の廊下
place: サッカラ（ジェセル王の階段ピラミッドの、入口の廊下）
description: 入口の細い通路を抜けると、東西に長い廊下になります。両側の壁から突き出した柱が二本ずつ組になって並び、柱は全部で四十本。高さは6メートル近くあります。
description: 柱は、葦の束をまとめた形に彫られています。表面の縦の筋は、一本の柱に十七から十九本。柱の後ろの壁は、小さな部屋のようなくぼみを作っていて、くぼみの奥の壁の天井近くには、光を入れる細い切れ目があります。
description: くぼみは二十四あり、王の像が置かれていたという説もありますが、像の跡は見つかっていません。
photo_note: Jorge Láscar さんが2012年に撮った写真です（Flickr、CC BY 2.0）
image: eg_img_cairo_saqqara_colonnade
:::

::: exhibit eg_exhibit_cairo_saqqara_cobra_frieze
name: 南の墓の、コブラの飾り
place: サッカラ（ジェセル王の階段ピラミッドを囲む壁の南の端、南の墓）
description: 南の墓は、地上に四角い石の建物があり、地下に墓の部屋があります。1928年に、イギリスの考古学者セシル・ファースが見つけて、「南の墓」と呼ばれるようになりました。
description: 地上の建物の壁には、出入り口のような形のくぼみが並び、その上の縁を、コブラの頭の列が飾っています。鎌首をもたげたコブラは、守りと力のしるしです。
photo_note: Nate Loper さんが2023年に撮った写真です（Flickr、CC BY 4.0）。奥に、階段ピラミッドが見えます
image: eg_img_cairo_saqqara_cobra_frieze
:::

::: exhibit eg_exhibit_cairo_saqqara_log_ceiling
name: 丸太の形の、石の天井
place: サッカラ（ジェセル王の階段ピラミッドの、入口の廊下）
description: 入口の細い通路の天井の石は、木の幹の形に彫られています。その先の柱の廊下でも、天井の石は、ヤシの幹を並べた形に彫ってありました。
description: 写真は、柱の廊下で、二本の柱の間を下から見上げたところです。柱の奥のくぼみの上に、もとの天井の一部が残っていて、丸く彫った石が横に並んでいます。
photo_note: Kurohito さんが2010年に撮った写真です（Wikimedia Commons、CC BY-SA 3.0）。細い通路の天井ではなく、その先の柱の廊下に残る天井です
image: eg_img_cairo_saqqara_log_ceiling
:::

::: observation cairo_saqqara
name: サッカラ
description: 階段ピラミッドの南の中庭で、誰もいないのに日本語で観光案内をしている女の人に出会う。手に持った手帳は、父親の字でいっぱいだ。
image_asset: eg_img_cairo_saqqara
clues: eg_obs_cairo_saqqara_six_steps eg_obs_cairo_saqqara_limestone eg_obs_cairo_saqqara_scaffold eg_clue_cairo_saqqara_vessels
:::

::: clue eg_obs_cairo_saqqara_six_steps
observation: cairo_saqqara
kind: hotspot
title: 六つの段
description: 階段ピラミッドは、台地の上に6つの段を重ねて建っている。エジプトでいちばん古い、石造りの巨大な建物とされる。
:::

::: clue eg_obs_cairo_saqqara_limestone
observation: cairo_saqqara
kind: hotspot
title: むき出しの石積み
description: それまでの墓は、日干しれんがで造られていた。ジェセル王の墓は、石灰岩をたくさん使って建てた最初の建物で、昔は表面を磨いた白い石灰岩で覆っていた。
:::

::: clue eg_obs_cairo_saqqara_scaffold
observation: cairo_saqqara
kind: hotspot
title: 下の段の足場
description: 写真に写っている足場は、修復のためのものだ。修復は2006年に始まり、14年かかって、2020年3月にまた見学できるようになった。
:::

::: clue eg_clue_cairo_saqqara_vessels
observation: cairo_saqqara
kind: document
title: ピラミッドの下の、4万個の器
description: 階段ピラミッドの地下、東側の回廊から、石の器・鉢・壺が4万個以上見つかった。多くはジェセル王より前の時代の物で、第1・第2王朝の王たち（デン、セメルケト、ニネチェル、セケムイブ）の名が刻まれていた。ジェセルは、荒らされた先祖の墓を直し、その副葬品を守るために、自分の地下の回廊へ移してしまいこんだと、今は考えられている。――サッカラで、マルワの父の手帳に書いてあった。
:::

// ───── 観光案内（頭の札のない普通の knot。本筋の場面が最初に呼ぶ）。周壁、細い通路、葦の束の柱の廊下、南の中庭。
// クイズの答え（境の石・セルダブの穴・青い壁・王の名）は言わない。
=== eg_cairo_saqqara_guide ===
# background: eg_bg_cairo_saqqara
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall
台地の上には、砂と石の色しかなかった。その中を、白っぽい石の壁がどこまでも続いている。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall # exhibit_focus: 0.6 0.24 0.28 0.41
壁の表面は平らではなかった。出っ張りと引っこみが縦の溝になって、波のように繰り返している。
# speaker: narrator
# term: eg_term_false_door
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall
壁のところどころに、閉じた扉の形が彫ってあった。
# speaker: heroine
# emotion: surprised
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall
また扉だ。……さっきから、どれも閉まってる
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall # exhibit_focus: 0.46 0.43 0.09 0.23
彫られた扉は、全部で十四ある。本当に通れる入口は、東の壁の端にある一つだけだ。
# speaker: heroine
# emotion: teasing
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall
十四回ノックして、十五回目でやっと開くんだ。……王さまって、意地悪
* [彼女より先に、本物の入口を見つける # option: saqqara_guide_find_door]
    # speaker: narrator
    # exhibit: eg_exhibit_cairo_saqqara_enclosure_wall # exhibit_focus: 0.46 0.43 0.09 0.23
    壁の端の一か所だけ、影が深く落ちていた。そこを指さすと、{heroine_name}が振り向いた。
    # speaker: heroine
    # reaction: heroine,teasing,music
    ずるい。わたしが見つけたかったのに
* [彫られた扉を、ノックしてみる # option: saqqara_guide_knock]
    # speaker: narrator
    石の扉を、こつんと叩いてみた。返事はない。
    # speaker: heroine
    # emotion: teasing
    留守みたい。……それとも、これは王さま専用の扉なのかな
* [彼女がノックするのを見ている # option: saqqara_guide_watch]
    # speaker: narrator
    {heroine_name}は彫られた扉の前で立ち止まり、こぶしでこつんと叩いた。それから、そっと耳を当てた。
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……なに？　一回、やってみたかったの
-
# speaker: narrator
本物の入口をくぐると、すぐに、人がやっとすれちがえるほどの細い通路になった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_log_ceiling # exhibit_focus: 0.39 0.28 0.19 0.38
見上げると、天井の石が、丸太を並べたような形に彫ってあった。
# speaker: heroine
# reaction: heroine,surprised,question
# exhibit: eg_exhibit_cairo_saqqara_log_ceiling # exhibit_focus: 0.39 0.28 0.19 0.38
天井が丸太みたい。……でも、これ、石だよね
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_colonnade
通路の先は、柱の並ぶ薄暗い廊下だった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_colonnade
壁から突き出した柱が二本ずつ組になって、奥へ奥へと続いている。柱は全部で四十本ある。
# speaker: narrator
# term: eg_term_reed
# exhibit: eg_exhibit_cairo_saqqara_colonnade # exhibit_focus: 0.55 0.02 0.22 0.96
柱は、葦の束をまとめて縛ったような形をしていた。表面には、縦の筋が細かく刻んである。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_colonnade # exhibit_focus: 0.55 0.02 0.22 0.96
{heroine_name}は、柱の一本に手のひらを当てた。
# speaker: heroine
# emotion: serious
# exhibit: eg_exhibit_cairo_saqqara_colonnade
……冷たい。草の束にしか見えないのに
# speaker: heroine
# emotion: serious
# exhibit: eg_exhibit_cairo_saqqara_colonnade
石だけで建物を建てるのは、ここが初めてだったんだよね。だから、見慣れた草や木の形を、そのまま石で作ったのかな
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_colonnade
壁の高い所にある細い切れ目から、光が糸のように細く差しこんでいる。
# speaker: narrator
廊下を抜けると、急に目の前が開けて、空が広がった。
# speaker: narrator
まぶしい中庭の向こうに、六つの段を重ねたピラミッドが立っていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……わあ。暗い所から出ると、こんなに大きく見えるんだ
# speaker: heroine
# emotion: happy
階段みたい。ピラミッドって、いちばん最初は階段の形だったんだね
# speaker: narrator
そのとき、中庭のどこかから、張りのある声が響いてきた。
# speaker: eg_marwa
# unnamed
皆さま！　こちらが、世界でいちばん古いピラミッドで、ございます！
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
声の主は、中庭のまん中に一人で立っていた。
# speaker: narrator
# term: eg_term_scarf
二十代半ばくらいの女の人だった。淡い色のスカーフを巻いて、首から名札を下げている。
# speaker: narrator
片手で、角のすり切れた手帳を開いていた。
# speaker: narrator
けれど、彼女の前には誰もいなかった。
# speaker: narrator
# term: eg_term_camel
少し離れた所で、ラクダの横にしゃがんだ男が、退屈そうに彼女を眺めているだけだ。
# speaker: eg_marwa
# unnamed
# term: eg_term_imhotep
# term: eg_term_mummy
このピラミッドを設計したのは、王さまの大臣のイムホテプ。映画に出てくるミイラとは、別の人で、ございます
# speaker: narrator
彼女は手帳に目を落とし、同じ調子のまま続きを読み上げた。
# speaker: eg_marwa
# unnamed
かっこ。ここで、お客さまが笑う。かっこ閉じ
# speaker: narrator
# pause: 600
一拍おいて、{heroine_name}が吹き出した。
# speaker: heroine
# reaction: heroine,teasing_big,music
……ふふっ。ごめんなさい。かっこまで読んじゃうから、つい
# speaker: narrator
女の人がぱっと振り向いた。手帳を胸に抱えて、こちらと、ラクダの男と、空っぽの中庭を順番に見る。
# speaker: eg_marwa
# unnamed
……日本の方ですか？
# speaker: heroine
# emotion: smile
はい。ちゃんと笑いました。……ジョークじゃなくて、かっこのほうに、ですけど
# speaker: eg_marwa
# unnamed
それは……台本に書いてありません
# speaker: eg_marwa
# introduce: eg_marwa
マルワです。ガイドの見習いです。明日、初めて日本からの団体を案内します。二十人です
# speaker: eg_marwa
それで、今日は練習をしていました。……お客さんがいないので、ピラミッドに向かって
# speaker: narrator
マルワは、手帳をこちらへ向けて見せた。
# speaker: narrator
ページの上で、何種類もの字が重なっていた。いちばん下は、色のあせた青いインクの字だ。
# speaker: narrator
その上から、黒いペンで線を引いて直してある。余白には、鉛筆の小さな書きこみがあった。
# speaker: eg_marwa
父の手帳です。父は日本語のガイドでした。一九九四年から、ずっとこれを使って案内していました
# speaker: eg_marwa
わたしの日本語も、半分はこの手帳で覚えました。夕ごはんのとき、父が毎晩これを読み上げるので
# speaker: heroine
# reaction: heroine,surprised,question
毎晩？　家族みんなで、ピラミッドの案内を聞きながら夕ごはんを食べるの？
# speaker: eg_marwa
はい。母は、もう全部そらで言えます。日本語は分からないのに
# speaker: heroine
# reaction: heroine,teasing,music
……お母さんの案内、すごく聞いてみたい
# speaker: narrator
{heroine_name}は手帳とマルワの顔を見くらべてから、ぱっと手を挙げた。
# speaker: heroine
# emotion: teasing
マルワさん。練習のお客さん、わたしたちがやっちゃだめですか
# speaker: heroine
# emotion: teasing
笑う所では、ちゃんと笑います。意地悪な質問をするお客さんの役もできますよ
# speaker: eg_marwa
……いいんですか
# speaker: heroine
# emotion: smile
本物のお客さんより、ちょっとうるさいかもしれないけど
# speaker: narrator
マルワは名札をまっすぐに直して、手帳の最初のページを開いた。それから、深く息を吸った。
# speaker: eg_marwa
……皆さま。本日は、サッカラへようこそおいでくださいました

// ───── 南の中庭。境の石（セド祭）。
# speaker: narrator
マルワが最初に立ち止まったのは、ピラミッドの前に広がる南の中庭だった。
# speaker: narrator
砂の上に、低い石の台がいくつか、間をあけて置かれている。どれも片側がふくらんだ、曲がった形をしていた。
# speaker: eg_marwa
ここで、皆さまに問題で、ございます
# speaker: eg_marwa
……かっこ。ここで、お客さまに問題を出す。かっこ閉じ
# speaker: heroine
# emotion: teasing
今のは、かっこを読まなければ満点だったのに

::: quiz eg_cairo_saqqara_heb_sed
difficulty: easy
question: 階段ピラミッドの南の中庭に、曲がった形の低い石が置かれています。マルワの父の手帳にある問題です。「王さまは、この石のまわりで何をしたでしょう？」
answer: 石のまわりを走って、まだ国を治める力があることを見せた
answer: 石の上に立って、集まった人々に新しい決まりを読み上げた
answer: 石の影の長さを測って、ナイルの水があふれる日を決めた
correct: 1
hint: この中庭は、王さまが自分の体を使って何かをする、お祭りの場所でした。
right: 曲がった形の石は、セド祭（ヘブ・セド）で使う境の印と考えられています。王はこの印のまわりを走り、体の力も、上下エジプトを治める力も衰えていないことを見せました。セド祭は、王の位について三十年ほどたつと行い、その後は三、四年ごとに繰り返す、王を若返らせるための祭りです。第1王朝のデン王の札にも、境の印のまわりを走る王が刻まれています。墓の中に中庭と印を造ったのは、死んだあとも永遠に祭りを続けるためでした。
wrong: 王は、石のまわりを走りました。曲がった石はセド祭（ヘブ・セド）で使う境の印と考えられ、王はそのまわりを走って、国を治める力がまだあることを見せました。セド祭は、王の位について三十年ほどたつと行う、王を若返らせるための祭りです。墓の中に中庭と印を造ったのは、死んだあとも祭りを続けるためでした。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_marwa
    正解で、ございます！　……本物のお客さんが、ちゃんと当てた
    # speaker: heroine
    # emotion: happy
    王さまの体力測定だ
- else:
    # speaker: eg_marwa
    王さまは、この石のまわりを走りました。自分の足で
    # speaker: heroine
    # reaction: heroine,surprised,question
    王さまが自分で？　……体力測定みたい
}
# speaker: eg_marwa
王さまになって三十年たったころに、走るんです。まだ走れるって、みんなに見せるために
# speaker: heroine
# emotion: teasing
三十年がんばったのに、ごほうびじゃなくて、テストなんだ
# speaker: eg_marwa
# term: eg_term_sed
そのお祭りには、もう一つ名前があります。……しっぽの祭り、です
# speaker: heroine
# reaction: heroine,surprised,question
しっぽ？
# speaker: eg_marwa
昔の王さまは、腰の後ろに動物のしっぽを付けていたんです。そこから付いた名前です
# speaker: heroine
# reaction: heroine,teasing_big,music
しっぽを付けて走るんだ……。ちょっとかわいい
# speaker: narrator
マルワは手帳のページをめくって、そこで手を止めた。
# speaker: eg_marwa
……かっこ。ここで、お客さまと一緒に走る。かっこ閉じ
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
走るの？　お客さんも？
# speaker: eg_marwa
父は毎回、お客さんと一緒に走っていたそうです。……日本のお客さんは、みんなまじめに走るって
# speaker: narrator
{heroine_name}は、もう靴のひもを確かめていた。
* [「走ろう」 # option: saqqara_run_together]
    # speaker: narrator
    # se: footsteps_run
    三人で、石のまわりを走った。砂に足を取られて{heroine_name}が笑い、スカーフを押さえながらマルワも笑った。
    # speaker: heroine
    # emotion: happy
    はあ……。王さまは、これを三十年たってからやったの？
* [「しっぽの代わりは？」 # option: saqqara_run_tail]
    # speaker: heroine
    # emotion: teasing
    しっぽの代わり……。じゃあ、これにしよう
    # speaker: narrator
    {heroine_name}はハンカチを腰の後ろにはさんで、マルワと並んで走り出した。
    # speaker: narrator
    # se: footsteps_run
    走るたびに、白いハンカチがぱたぱたと揺れた。
* [走る二人を、写真に撮る # option: saqqara_run_photo]
    # speaker: narrator
    # se: footsteps_run
    並んで石のまわりを走るマルワと{heroine_name}を、携帯で撮った。画面の中の二人は、途中から笑っていた。
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……撮ってたの？　走ってる顔、変じゃなかった？
-
# speaker: narrator
ラクダの横の男が、手を叩いて笑っていた。
# speaker: eg_marwa
はあ、はあ……。明日もやります。二十人のお客さんと
# speaker: heroine
# emotion: smile
絶対、盛り上がるよ。……しっぽも、配ったほうがいいかも

// ───── ピラミッドの裾。建て増しと、4万の器。
# speaker: narrator
ピラミッドのすそに沿って、北の側へ回った。歩きながら、マルワが手帳を読み上げる。
# speaker: eg_marwa
このピラミッドは、最初からこの形では、ございません。はじめは、四角くて平たい、台の形のお墓でした
# speaker: eg_marwa
それを広げて四つの段にして、もう一度広げて、六つの段にしました
# speaker: heroine
# emotion: surprised
二回も建て増ししたお墓なんだ
# speaker: eg_marwa
# term: eg_term_djoser
そして、ピラミッドの下からは、石の器が四万個も出てきました。多くは、ジェセル王より前の、昔の王さまたちの器です
# speaker: heroine
# reaction: heroine,surprised,question
自分のものじゃない器を、四万個も？
# speaker: eg_marwa
昔の王さまたちのお墓が、荒らされていたんです
# speaker: eg_marwa
それでジェセル王がお墓を直して、器を自分のピラミッドの下に移して、しまっておいたと考えられています
# speaker: heroine
# emotion: smile
前の王さまたちの物を、まとめて預かってあげたんだ
# speaker: narrator
{heroine_name}は、マルワの手帳をもう一度のぞきこんだ。青いインクの字の上に黒い字があり、その横に鉛筆の字がある。
# speaker: heroine
# emotion: teasing
この手帳も、二回くらい建て増ししてるね
# speaker: eg_marwa
……ほんとだ。父の字が、三階建てになってる
{ cond("flag eg_letter_read_1"):
    # speaker: heroine
    # emotion: serious
    誰かが手で書いたものを読ませてもらうの、この旅で二度目かも
    # speaker: narrator
    一度目は、お茶でにじんだ、ハーゼムのおばあさんの手紙だった。
}

// ───── セルダブ。
# speaker: narrator
ピラミッドの北の面に、斜めに傾いた石の箱が、寄りかかるように建っていた。
# speaker: narrator
こちらを向いた面に、小さな穴が二つ並んで開いている。
# speaker: eg_marwa
# term: eg_term_serdab
# local_word: eg_cairo_word_serdab
セルダブで、ございます。……アラビア語で「地下室」という意味です
# speaker: heroine
# reaction: heroine,surprised,question
地下室？　……地面の上にあるのに
# speaker: eg_marwa
はい。……父の手帳には、「かっこ。ここで、お客さまがつっこむ」と書いてあります
# speaker: heroine
# reaction: heroine,exasperated,sweat
まんまと、つっこんじゃった……
# speaker: eg_marwa
穴から、中をのぞいてみてください
# speaker: narrator
{heroine_name}は背伸びをして、片方の穴に目を当てた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わっ……！　中に誰か座ってる。……今、目が合った
# speaker: narrator
暗い石の箱の中で、腰かけた王の像が、まっすぐこちらを見返していた。
# speaker: eg_marwa
いま中にいるのは、写しの像です。本物は、カイロの考古学博物館にあります
# speaker: narrator
マルワは手帳の裏表紙のポケットから、古い絵葉書を一枚抜き出した。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_djoser_statue
絵葉書には、ガラスのケースに入った、腰かけた王の像が写っていた。
# speaker: narrator
王は頭に布をかぶり、あごに長いひげを付けて、片腕を胸に当てている。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_djoser_statue # exhibit_focus: 0.41 0.09 0.18 0.11
顔を見ると、目の所だけが暗い穴になっていた。
# speaker: heroine
# reaction: heroine,surprised,question
……目がない？
# speaker: eg_marwa
はじめは、目に水晶と黒い黒曜石がはめてあったそうです。昔の泥棒が、えぐって持っていきました
# speaker: heroine
# emotion: serious
目がないのに、さっき目が合った気がした
# speaker: eg_marwa
父の手帳にも、同じことが書いてあります。「かっこ。ここで、お客さまが、目が合ったと言う」
# speaker: heroine
# reaction: heroine,exasperated,sweat
……台本どおりのこと、言っちゃった
# speaker: eg_marwa
ここで問題です。……かっこは、もう読みません

::: quiz eg_cairo_saqqara_serdab_holes
difficulty: medium
question: 階段ピラミッドの北側にある、セルダブ（像の小部屋）。閉じた部屋の中に王の像が座っていて、北の壁に小さな穴が二つ開いています。マルワの父の手帳にある問題です。「この穴は、何のための穴でしょう？」
answer: 像に宿った王が、外の儀式を見て、香や供え物の匂いを受け取るため
answer: 中の像が湿気で傷まないように、風を通すため
answer: 神官が、穴から中の像に、毎朝あいさつの声をかけるため
correct: 1
hint: 部屋の中の王は、像の姿になって、まだそこで暮らしていると考えられていました。
right: 王のカー（生きる力）は像に宿り、北の壁の二つの穴から、外で行われる儀式を見ていたと考えられています。死んだ王が息をして食べられるようにする「口開け」の儀式や、香をたく儀式です。穴は、供え物の匂いを中の像へ届ける道でもありました。セルダブはアラビア語で「地下室」という意味で、もとはペルシア語で「冷たい水」という意味の言葉です。
wrong: 穴は、像に宿った王が、外で行われる「口開け」の儀式や、香をたく儀式を見るためのものと考えられています。供え物の匂いを、中の像へ届ける道でもありました。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_marwa
    正解です。……外を見るための穴で、匂いをかぐための穴でもあります
    # speaker: heroine
    # emotion: smile
    お供えの匂いが、ちゃんと中まで届くようになってるんだ
- else:
    # speaker: eg_marwa
    王さまが、外の儀式を見るための穴です。それに、お供えの匂いが中に届くようにするための穴でもあります
}
# speaker: heroine
# emotion: teasing
じゃあ、さっきのぞいてたのは、わたしじゃなくて王さまのほうだったんだ
# speaker: eg_marwa
父の手帳だと、ここでお客さまは、もう一回のぞくことになっています
# speaker: narrator
{heroine_name}は言われたとおりに、もう一度背伸びをして、穴をのぞいた。
# speaker: heroine
# reaction: heroine,shy,blush
……やっぱり、見られてる

// ───── 南の墓。
# speaker: narrator
セルダブを離れてピラミッドを回りこみ、さっき走った中庭を、南の端まで横切った。
# speaker: narrator
ピラミッドを囲む壁の南の端に、もう一つ墓があった。
# speaker: narrator
# term: eg_term_cobra
# exhibit: eg_exhibit_cairo_saqqara_cobra_frieze
墓の石の壁の上の縁に、鎌首をもたげたコブラの頭が、ずらりと並んで彫られている。
# speaker: eg_marwa
# exhibit: eg_exhibit_cairo_saqqara_cobra_frieze
南の墓で、ございます。ここは……
# speaker: narrator
マルワは手帳を読み上げかけて、口を閉じた。
# speaker: eg_marwa
……「修復中。中には入れません」。二〇〇六年の書きこみです
# speaker: eg_marwa
すみません。ここは飛ばします
# speaker: narrator
そのとき、墓のわきの地面から、帽子をかぶった家族連れが一人ずつ上がってきた。
# speaker: narrator
よく見ると、地面に、下へ続く階段の入口が開いている。
# speaker: heroine
# reaction: heroine,surprised,question
……今、下から人が出てきましたよね
# speaker: narrator
マルワは、階段の入口と手帳を見くらべた。それから携帯で何かを調べて、目を丸くした。
# speaker: eg_marwa
二〇二一年に修復が終わって……また入れるようになってる
# speaker: eg_marwa
父の手帳は、二〇一一年で終わってるんです
# speaker: eg_marwa
その年からお客さんががくっと減って、父はそのまま案内の仕事をやめました
# speaker: eg_marwa
今は毎晩、家で母に案内してます
# speaker: heroine
# emotion: smile
……お母さん、ベテランのお客さんだ
# speaker: narrator
マルワは「入れません」の行を指でなぞった。その指が、行のすぐ下で止まる。
# speaker: narrator
黒いペンの字の下に、鉛筆で書いた薄い字があった。
# speaker: narrator
# letter: note
直ったら、青い壁を必ず見せること。
# speaker: eg_marwa
……知らなかった。こんなことが書いてあったんだ
# speaker: heroine
# emotion: smile
お父さんに、直りましたよって教えてあげなきゃ
# speaker: eg_marwa
……行きます。皆さま、こちらへ。足もとに、お気をつけて、ございます

# speaker: narrator
階段は、地面の下へまっすぐ降りていた。一段一段が高く、手すりにつかまらないと足がすべる。
# speaker: narrator
降りても降りても、階段はまだ続く。振り返ると、地上の入口の光が、小さな四角になっていた。
# speaker: heroine
# emotion: worried
……どこまで降りるの？
# speaker: eg_marwa
三十メートルくらいです。……今のは、手帳を見ないで言えました
# speaker: narrator
# term: eg_term_granite
いちばん下には、桃色の花崗岩の大きな塊を組んで造った、石の棺の部屋があった。
# speaker: narrator
その先の低い通路を抜けたとき、電灯の光が壁に当たって、青く光った。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_blue_tiles
壁一面に、小さな青い板がびっしりと並んでいた。縦に長い板が、白い横の帯をはさんで、何段も重なっている。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
……青い
# speaker: narrator
しばらく、誰も何も言わなかった。
# speaker: eg_marwa
……ピラミッドの下にも、同じ青い部屋があります。でも、そこには今は入れません
# speaker: eg_marwa
その部屋の壁の一部は、ニューヨークの美術館に運ばれて、飾ってあります
# speaker: eg_marwa
でも、ここの青い板は、今も元の壁にあるんです
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_blue_tiles # exhibit_focus: 0.4 0.45 0.2 0.12
近くで見ると、一枚一枚、青さがちがっていた。濃い青もあれば、緑がかった青や、白っぽくなった青もある。
# speaker: eg_marwa
……問題です。これは父の手帳の問題じゃなくて、わたしが考えた問題です

::: quiz eg_cairo_saqqara_blue_walls
difficulty: medium
question: 南の墓の地下の部屋では、壁一面に、青いファイアンス（焼き物）の小さな板が並んでいます。マルワが自分で考えた問題です。「この青い壁は、何をまねて作られたのでしょう？」
answer: ナイルの水面。死んだ王の魂が、舟で渡っていけるように
answer: 王宮の壁に掛けた、葦で編んだむしろ
answer: 夜の空。青い地に、星の代わりの白い帯を入れた
correct: 2
hint: 地下の部屋は、死んだ王が暮らすための、もう一つの住まいでした。
right: 青い板の壁は、王宮の壁に掛けた葦のむしろ（ござ）をまねたものです。ピラミッドと南の墓の地下の部屋は、死んだ王が暮らす地下の王宮で、壁は王宮の正面の形にならっています。ファイアンスは、砕いた石英を練って焼き、表面をガラス質で光らせた焼き物です。そして、いちばん腕のいい職人がいちばん細かい仕事を残したのは、この暗くて誰も入らない場所でした。生きている人に見せるためではなく、王があの世で暮らすための壁だったのです。
wrong: 青い壁は、王宮の壁に掛けた葦のむしろ（ござ）をまねたものです。地下の部屋は、死んだ王が暮らす地下の王宮でした。いちばん腕のいい職人が、いちばん暗くて誰も入らない場所に、いちばん細かい仕事を残しています。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_marwa
    正解です。……わたしの問題も、当ててもらえました
    # speaker: heroine
    # emotion: smile
    草で編んだござを、焼き物で作ったんだ。……入口の廊下の柱と同じだね
- else:
    # speaker: eg_marwa
    # term: eg_term_reed
    むしろです。葦で編んだござを、王宮の壁に掛けていたんです
    # speaker: heroine
    # reaction: heroine,surprised,question
    ござを焼き物で？　……入口の廊下の柱と同じだ。あれも、草の形を石で作ってた
}
# speaker: heroine
# emotion: serious
こんなに暗い所なのに、こんなに丁寧に作ってある
# speaker: eg_marwa
いちばん腕のいい職人が、いちばん暗い所で、いちばん細かい仕事をしたんです。生きている人は誰も見に来ないのに
# speaker: heroine
# emotion: serious
見るのは、王さまだけなんだね
# speaker: narrator
青い壁の途中に、扉の形をした枠が三つ並んでいた。その中の一つに、王の姿が浮き彫りにしてある。
# speaker: narrator
# term: eg_term_crowns
王は背の高い白い冠をかぶり、あごにひげを付けて、大きく足を開いて走っていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
走ってる……！　さっきのお祭りだ
# speaker: eg_marwa
三十年がんばった王さまが、ここでずっと走ってるんですね
# speaker: heroine
# emotion: teasing
しっぽは付いてる？
# speaker: eg_marwa
……明日までに、確かめておきます
# speaker: narrator
マルワは携帯を取り出した。でも、画面の電波の印は、一本も立っていない。
# speaker: eg_marwa
父に見せたかったのに
# speaker: heroine
# emotion: smile
写真を撮っておこう。地上に出たら、見せてあげればいいよ
# speaker: narrator
マルワは、青い壁と走る王を何枚も撮った。撮るたびに画面を確かめては、また撮った。

// ───── 地上へ。ターメイヤ。
# speaker: narrator
三十メートルの階段を上りきるころには、三人とも息が切れていた。
# speaker: narrator
地上に出ると、マルワのおなかが小さく鳴った。
# speaker: eg_marwa
……朝からずっと練習してたので、お昼を食べるのを忘れていました
{ cond("item eg_cairo_taameya held"):
    -> taameya
}
-> call

= taameya
# speaker: heroine
# reaction: heroine,surprised,exclamation
あ。……ねえ、あれがあるよ
# speaker: narrator
# local_word: eg_cairo_word_taameya
# term: eg_term_taameya
{heroine_name}が、こちらの鞄を指さした。鞄には、タクシーの運転手に持たされたターメイヤが入っている。
* [ターメイヤの包みを、マルワに渡す # option: give_taameya]
    # give: eg_cairo_taameya eg_marwa
    # speaker: narrator
    包みを鞄から出すと、揚げた豆の匂いがした。マルワが目を丸くする。
    # speaker: eg_marwa
    # local_word: eg_cairo_word_taameya
    ターメイヤ……。いいんですか
    # speaker: heroine
    # emotion: happy
    タクシーの運転手さんにもらったおすそわけを、またおすそわけです
    # speaker: eg_marwa
    ガイドが、お客さんにお昼をもらってしまいました。……これは、手帳に書いてありません
* [ターメイヤのことは、言わずにおく # option: keep_taameya]
    # speaker: narrator
    マルワは鞄から水を出して、ひと口だけ飲んだ。
- -> call

// ───── 電話の父。
= call
# speaker: narrator
# se: phone_ring
マルワは日陰の石に腰かけて、父に電話をかけた。
# speaker: narrator
スピーカーにすると、電話の向こうでテレビの音がしている。
# speaker: eg_youssef
# unnamed
# local_word: eg_cairo_word_alo
アロー？　マルワか。どうした。案内は明日だろう
# speaker: eg_marwa
お父さん。今、サッカラにいるの。日本の人が二人、練習のお客さんになってくれてる
# speaker: eg_youssef
# unnamed
日本の人？　……ちょっと待て。テレビを消すから
# speaker: narrator
テレビの音が消えて、代わりに、ゆっくりした日本語が聞こえてきた。
# speaker: eg_youssef
# cutin: name
皆さま。ユースフで、ございます。娘が、たいへんお世話になって、ございます
# speaker: heroine
# reaction: heroine,teasing_big,music
……ほんとに、手帳に書いてあるとおりの話し方だ
# speaker: eg_marwa
お父さん。南の墓、開いてたよ。二〇二一年から
# speaker: eg_youssef
……開いてた？
# speaker: eg_marwa
中に入ってきたの。……今、写真を送るね
# speaker: narrator
マルワが写真を送ると、電話の向こうが静かになった。
# speaker: narrator
# pause: 800
長いあいだ、何も聞こえなかった。
# speaker: eg_youssef
……青いな
# speaker: eg_youssef
十七年間、お客さんに言ってきた。「地下の部屋は、青い板でいっぱいで、ございます」
# speaker: eg_youssef
……でも、自分の目で見たことは、一度もなかった
# speaker: eg_youssef
本の写真で見たのより、ちょっと青い
# speaker: heroine
# emotion: smile
本物は、もっと青かったです
# speaker: eg_youssef
走ってる王さまも、いたか？
# speaker: eg_marwa
いたよ。白い冠をかぶってた
# speaker: eg_youssef
……よし。じゃあ、お父さんからも、お客さんに問題を出していいか
# speaker: eg_marwa
え？
# speaker: eg_youssef
手帳には、ずっと書かずにいた問題だ
# speaker: eg_youssef
皆さま。あの王さまの名前は、ジェセル王。……と、わたしは十七年間、言ってきました
# speaker: eg_youssef
でも本当は、ちょっとちがいます

::: quiz eg_cairo_saqqara_netjerikhet
difficulty: hard
question: 階段ピラミッドの王は、ふつう「ジェセル王」と呼ばれます。けれど、この墓の中では、王の名は「ネチェリケト」と書かれています。電話の向こうから、マルワの父が出す問題です。「では、『ジェセル』は、誰が呼んだ名前でしょう？」
answer: 王が死んだあと、息子が、あの世で使う名前として贈った
answer: 千年以上あとの時代に、ここを訪れた人たち
answer: ギリシャ人の歴史家が、ギリシャ語に直して付けた
correct: 2
hint: このピラミッドは、古代エジプトの人たちにとっても、もう大昔の建物でした。
right: この墓の中で、王は、ホルス名（王の名の一つ）の「ネチェリケト」（神の体）で呼ばれています。「ジェセル」は、千年以上あとの新王国の時代に、ここを訪れた人たちが呼んだ名だとされます。カイロの博物館にある座像の台にも、ネチェリケトの名が彫られています。ネチェリケトの「神」の字は、棒に付けた旗の形です。「体」の字は、動物のおなかを下から見た形で、しっぽが付いています。
wrong: 「ジェセル」は、千年以上あとの新王国の時代に、ここを訪れた人たちが呼んだ名だとされます。この墓の中で、王は、ホルス名（王の名の一つ）の「ネチェリケト」（神の体）で呼ばれています。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_youssef
    正解で、ございます。……日本のお客さんは、やっぱりまじめだ
- else:
    # speaker: eg_youssef
    残念で、ございます。……でも、わたしも最初は知りませんでした
}
# speaker: eg_youssef
千年あとにここへ来た人たちが、そう呼んだんです。……つまり、観光客ですな
# speaker: eg_youssef
マルワが明日案内するお客さんの、ずっと先輩だ
# speaker: heroine
# reaction: heroine,surprised,question
じゃあ、ジェセルって、お客さんが付けた呼び名？
# speaker: eg_youssef
そういうことで、ございます
# speaker: eg_marwa
……お父さん。知ってて、手帳に書かなかったの？
# speaker: eg_youssef
お客さんは、ジェセルという名前で覚えてくる。ネチェリケトと言うと、みんなぽかんとする。……だから、書かなかった
# speaker: narrator
マルワは、さっきの絵葉書をもう一度取り出した。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_djoser_statue # exhibit_focus: 0.26 0.87 0.48 0.11
像が座っている台の前の面に、小さな字が並んでいる。
# speaker: eg_marwa
この台にも、王さまの称号と、ネチェリケトの名前が彫ってあるんです
# speaker: eg_marwa
# local_word: eg_cairo_word_netjerikhet
「神」の字は、棒に付けた旗の形。「体」の字は、動物のおなかを下から見た形です。……しっぽも付いてます
# speaker: heroine
# reaction: heroine,teasing_big,music
名前にも、しっぽがあるんだ
# speaker: eg_youssef
マルワ。明日のお客さんがぽかんとしても、いい。……お前の字で、手帳に書き足しなさい
# speaker: eg_youssef
鉛筆じゃなくて、ペンでな
# speaker: eg_youssef
お父さんみたいに、行の下に小さく書いて、何年も気づかれないのは、だめだ
# speaker: eg_marwa
……うん
# speaker: eg_youssef
それから、お客さんと走るのは、絶対にやめるなよ
# speaker: narrator
電話が切れたあとも、マルワはしばらく携帯の画面を見ていた。
{
- quiz_score >= 4:
    # speaker: eg_marwa
    明日のお客さんが皆さまくらい当てたら、困ります。……わたしの出番がなくなっちゃいます
- quiz_score >= 2:
    # speaker: eg_marwa
    お客さんが半分くらい当てるのが、いちばん案内しやすいんです。……本当です
- else:
    # speaker: eg_marwa
    外れるたびに説明が長くなったので、いい練習になりました。……本当です
}

// ───── 書き足し。
# speaker: narrator
マルワは鞄からペンを出して、手帳を開いた。
# speaker: narrator
「修復中。中には入れません」の行に、まっすぐ線を引く。それから、その下にゆっくりと書きこんだ。
# speaker: narrator
# letter: note
入れます。青い壁は必ず見せること。王さまの名前は、ネチェリケト。ジェセルは、千年あとのお客さんが呼んだ名前。
# speaker: narrator
それからページを戻して、最初のジョークの所を開いた。「（ここで、お客さまが笑う）」と書いてあるページだ。
# speaker: eg_marwa
お客さま。ここに一行、書いてもらえますか。最初のお客さんの字で、残しておきたいんです
# speaker: heroine
# reaction: heroine,surprised,question
わたしが？
# speaker: narrator
{heroine_name}はペンを受け取って、少し考えてから、かっこの下に書いた。
# speaker: narrator
# letter: note
笑いました。ジョークじゃなくて、このかっこのほうに。
# speaker: eg_marwa
……これ、明日、お客さんの前で読み上げます
# speaker: heroine
# reaction: heroine,exasperated,sweat
読まないで！　……かっこも、読まないでね
# speaker: narrator
マルワが、手帳とペンをこちらへ差し出した。
# speaker: eg_marwa
お連れの方も、一行どうぞ
* [彼女の書いた行の下に、自分の名前を書く # option: saqqara_sign_names]
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……わたしの字と並んじゃった。千年あとに誰かが読んだら、二人で来たってばれちゃうね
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
    そうだね。ここから先は、マルワさんが書く番だもんね
    # speaker: eg_marwa
    ……はい。父の字に、わたしの字を書き足していきます
-
# speaker: narrator
マルワは手帳を閉じて、胸の前に抱えた。それから、名札をもう一度まっすぐに直した。
# speaker: eg_marwa
皆さま。本日は、サッカラへようこそおいでくださいました。……明日、もう一回言います
# speaker: narrator
マルワはお辞儀をして、駐車場のほうへ歩いていった。途中で一度振り返って、手帳を高く掲げた。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: teasing
    ねえ。わたしたちも千年あとには、誰かにちがう名前で呼ばれてるかもね
    # speaker: heroine
    # emotion: shy
    ……そのときは、二人まとめて呼ばれたいな
- else:
    # speaker: heroine
    # emotion: smile
    明日のお客さんたち、いいなあ。……わたしたちより、上手に笑うかな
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
# photo: eg_album_c125 # photo_caption: セルダブの穴の向こうから、外を見ている王
斜めに傾いた石の箱に、穴が二つ開いている。{heroine_name}は背伸びをして、片方の穴に目を当てた。
# speaker: narrator
王の像は、さっきと同じ顔で外を見ていた。
# speaker: heroine
# voice: eg_cairo_saqqara_serdab_001
毎日、誰かがここに来て、香をたいて、お供えをしていたんだよね。王さまは、この穴からそれを見てたんだ
# speaker: heroine
# emotion: serious
# voice: eg_cairo_saqqara_serdab_002
でも、お供えに来る人たちからは、王さまの顔は見えなかったはず。……見られてるって、知ってたのかな
# speaker: heroine
# voice: eg_cairo_saqqara_serdab_003
見えない所から、ずっと見てる人もいるんだね
{ cond("seen eg_cairo_bread_2"):
    # speaker: heroine
    # voice: eg_cairo_saqqara_serdab_004
    そういえば、サイードさんも、毎朝帰る前に、一度だけ振り返るの。……誰を見てるんだろう
    # speaker: narrator
    サイードは、ギザのふもとから毎朝、宿にパンを届けに来る人だ。
}
# speaker: narrator
# photo: eg_album_c126 # photo_caption: バッグから出した舟の、舳先の目
{heroine_name}は穴から目を離して、バッグから舟を出した。舟の舳先に描かれた目が、こちらを向いていた。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_saqqara_serdab_005
……この子の目は、ただ前を向いてるだけ。……たぶんね
-> END
