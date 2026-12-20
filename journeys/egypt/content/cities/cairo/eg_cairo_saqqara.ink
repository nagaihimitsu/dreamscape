INCLUDE modules.ink
-> DONE

// サッカラ（ジェセル王の階段ピラミッド）の場所のファイル。
// 流れ：（初めてタクシーでサッカラへ向かうとき）運転手アシュラフの昼ごはん → 観光案内 → 本筋の場面「書き足しの手帳」。
// 芯：ガイドの見習いマルワが、父ユースフの手書きの台本の手帳で練習している。手帳の鉛筆の書きこみ「直ったら、青い壁を必ず見せること」を見つけ、
//   父が一度も見たことのない青い壁を、写真で見せる。最後に、マルワと彼女が手帳に書き足す。クイズは3問（境の石／セルダブの穴／青い壁）。
// アシュラフにもらったターメイヤ（品物 eg_cairo_taameya）を持っていれば、南の墓から上がった後にマルワへ渡せる（その品物のただ一つの使い道）。
// 事実の元：クイズ・展示・手がかり・場面の出典（cairo.data.json）。調べの資料は authoring/research/egypt-myth-20261213/sites/cairo_giza_saqqara_dahshur.md の SQ1〜SQ8。

// 【寄り道】サッカラへのタクシー（初めてタクシーでサッカラへ向かうとき）。
// 運転手アシュラフが昼ごはんのターメイヤを分けてくれる。息子からの電話の道案内に、文句を言いながら従う。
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
# cutin: name
# local_word: eg_cairo_word_yalla
俺はアシュラフ。運転して二十年だ。サッカラなら、いい抜け道を知ってるよ。ヤッラ、さあ行こう
# speaker: narrator
# photo: eg_album_c093 # photo_caption: ダッシュボードの上の、油の染みた紙袋
ダッシュボードの上で、油の染みた紙袋が揺れていた。揚げた豆の匂いがする。
# speaker: eg_ashraf
# local_word: eg_cairo_word_itfaddal
# local_word: eg_cairo_word_taameya
俺の昼めしだ。ターメイヤだよ。……食べるか？　イトファッダル、どうぞ
* [ありがとうございます。いただきます。 # option: taameya_yes]
    # item: eg_cairo_taameya
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # term: eg_term_taameya
    # photo: eg_album_c094 # photo_caption: 運転手さんの昼ごはん
    # voice: eg_cairo_trip_saqqara_taxi_002
    あつっ……。でも、おいしい。豆の味がしっかりする
    # speaker: eg_ashraf
    だろう？　もう一つ包んでやる。あとで腹が減ったら食べな
* [いえ、さっき食べたので、大丈夫です。 # option: taameya_no]
    # speaker: eg_ashraf
    # photo: eg_album_c095 # photo_caption: 片手で食べる運転手
    そうか。じゃあ、俺が食べる。……片手で運転するのは慣れてるんだ
    # speaker: heroine
    # emotion: worried
    # voice: eg_cairo_trip_saqqara_taxi_003
    あの、前……前を見てください！
* [それ、何でできているんですか？ # option: taameya_what]
    # item: eg_cairo_taameya
    # speaker: eg_ashraf
    # term: eg_term_taameya
    そら豆だ。エジプトのターメイヤは、そら豆で作るんだ。……説明より、食べたほうが早い。二つ持っていきな
-
# speaker: narrator
# se: phone_ring
# photo: eg_album_c096 # photo_caption: 携帯の画面に、息子の写真
信号で止まったとき、アシュラフの携帯が鳴った。画面に、若い男の写真が出ている。
# speaker: eg_ashraf
息子だ。……なんだ、仕事中だぞ。橋でトラックが止まってる？　学校の時間に、なんで橋の上にいるんだ
# speaker: narrator
電話を切ると、アシュラフは黙って、さっき自慢していた道ではない細い道へハンドルを切った。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_trip_saqqara_taxi_007
今のは、息子さんに教わった道ですか
# speaker: eg_ashraf
俺の道だ。あいつは、俺の隣に乗って覚えただけだ
# speaker: narrator
# photo: eg_album_c097 # photo_caption: バックミラーに映った、うれしそうな顔
そう言いながら、バックミラーの中の口の端は、どうしても上がってしまうらしかった。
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

// 観光案内（本筋の場面が最初に呼ぶ）。開かない扉の壁、葦の束の柱の廊下、南の中庭。クイズの答えは言わない。
=== eg_cairo_saqqara_guide ===
# background: eg_bg_cairo_saqqara
# speaker: narrator
# term: eg_term_false_door
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall # exhibit_focus: 0.6 0.24 0.28 0.41
砂と石だけの台地に、白っぽい石の壁がどこまでも続いていた。ところどころに、閉じた扉の形が彫ってある。
# speaker: heroine
# emotion: surprised
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall
また扉。……どれも閉まってる。彫ってあるだけで、開かないんだ
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall # exhibit_focus: 0.46 0.43 0.09 0.23
開かない扉は十四。本当に通れる入口は、東の壁の端に一つだけだ。
# speaker: heroine
# reaction: heroine,teasing,music
# exhibit: eg_exhibit_cairo_saqqara_enclosure_wall
十四回ノックして、十五回目でやっと開くんだ。……王さまって、意地悪
# speaker: narrator
# term: eg_term_reed
# exhibit: eg_exhibit_cairo_saqqara_colonnade # exhibit_focus: 0.55 0.02 0.22 0.96
入口をくぐると、薄暗い廊下に柱が並んでいた。どの柱も、葦の束を縛ったような形に彫ってある。
# speaker: heroine
# emotion: serious
# exhibit: eg_exhibit_cairo_saqqara_colonnade
……冷たい。草の束にしか見えないのに、石なんだ
# speaker: narrator
廊下を抜けると、まぶしい中庭の向こうに、六つの段を重ねたピラミッドが立っていた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わあ……階段みたい。ピラミッドって、最初は階段の形だったんだね
# speaker: eg_marwa
# unnamed
皆さま！　こちらが、世界でいちばん古いピラミッドで、ございます！
# speaker: heroine
# reaction: heroine,surprised,question
……日本語？
->->

// 本筋の場面（地図から行く）。誰もいない中庭で練習するマルワの、客の役を買って出る。
// 境の石のまわりを一緒に走る → セルダブの王と目が合う → 手帳の鉛筆の字で南の墓の青い壁を見に行く → 電話の父に写真を見せる → 手帳に書き足す。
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
# term: eg_term_scarf
# term: eg_term_camel
声の主は、スカーフを巻いた若い女の人だった。角のすり切れた手帳を開いている。でも、前には誰もいない。ラクダを連れた男が、退屈そうに眺めているだけだ。
# speaker: eg_marwa
# unnamed
# term: eg_term_imhotep
# term: eg_term_mummy
このピラミッドを設計したのは、王さまの大臣のイムホテプ。映画に出てくるミイラとは、別の人で、ございます
# speaker: eg_marwa
# unnamed
……かっこ。ここで、お客さまが笑う。かっこ閉じ
# speaker: narrator
# pause: 600
一拍おいて、{heroine_name}が吹き出した。
# speaker: heroine
# reaction: heroine,teasing_big,music
……ふふっ。ごめんなさい。かっこまで読んじゃうから、つい
# speaker: eg_marwa
# unnamed
……日本の方ですか？
# speaker: heroine
# emotion: smile
はい。ちゃんと笑いました。……ジョークじゃなくて、かっこのほうに、ですけど
# speaker: eg_marwa
# introduce: eg_marwa
マルワです。ガイドの見習いです。明日、初めて日本からの団体を案内するので、練習していました。……お客さんがいないので、ピラミッドに向かって
# speaker: narrator
手帳のページには、何種類もの字が重なっていた。色のあせた青いインクの上に、黒いペンの直し。余白には、鉛筆の小さな書きこみ。
# speaker: eg_marwa
父の手帳です。父は日本語のガイドで、一九九四年からずっと、これで案内していました
# speaker: heroine
# emotion: teasing
マルワさん。練習のお客さん、わたしたちがやっちゃだめですか？　笑う所では、ちゃんと笑います
# speaker: eg_marwa
……いいんですか。では……皆さま。本日は、サッカラへようこそおいでくださいました

// 南の中庭。境の石（セド祭）。
# speaker: narrator
マルワは南の中庭で立ち止まった。砂の上に、片側がふくらんだ曲がった形の低い石が、間をあけて置かれている。
# speaker: eg_marwa
ここで、皆さまに問題で、ございます。……かっこ。ここで、お客さまに問題を出す。かっこ閉じ
# speaker: heroine
# emotion: teasing
今のは、かっこを読まなければ満点だったのに

::: quiz eg_cairo_saqqara_heb_sed
difficulty: easy
question: 中庭に置かれた、曲がった形の低い石。マルワの父の手帳の問題です。「王さまは、この石のまわりで何をしたでしょう？」
answer: 石のまわりを走って、まだ国を治める力があることを見せた
answer: 石の上に立って、集まった人々に新しい決まりを読み上げた
answer: 石の影の長さを測って、ナイルの水があふれる日を決めた
correct: 1
hint: この中庭は、王さまが自分の体を使って何かをする、お祭りの場所でした。
right: 曲がった石は、セド祭（ヘブ・セド）の境の印と考えられています。王の位について三十年ほどたつと、王はこの印のまわりを走り、国を治める力がまだあることを見せました。
wrong: 王は、石のまわりを走りました。曲がった石はセド祭（ヘブ・セド）の境の印と考えられ、王の位について三十年ほどたつと、王はここを走って、国を治める力がまだあることを見せました。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_marwa
    正解で、ございます！　……本物のお客さんが、ちゃんと当てた
- else:
    # speaker: eg_marwa
    王さまは、この石のまわりを走りました。自分の足で
}
# speaker: heroine
# emotion: teasing
三十年もがんばったのに、ごほうびじゃなくて、体力テストなんだ
# speaker: eg_marwa
……かっこ。ここで、お客さまと一緒に走る。かっこ閉じ
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
走るの？　お客さんも？
# speaker: eg_marwa
父は毎回、お客さんと一緒に走っていたそうです。日本のお客さんは、みんなまじめに走るって
* [「走ろう」 # option: saqqara_run_together]
    # speaker: narrator
    # se: footsteps_run
    三人で、石のまわりを走った。砂に足を取られて{heroine_name}が笑い、スカーフを押さえながらマルワも笑った。
* [走る二人を、写真に撮る # option: saqqara_run_photo]
    # speaker: narrator
    # se: footsteps_run
    並んで石のまわりを走るマルワと{heroine_name}を、携帯で撮った。
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……撮ってたの？　走ってる顔、変じゃなかった？
-
# speaker: eg_marwa
はあ、はあ……。明日もやります。二十人のお客さんと

// セルダブ。
# speaker: narrator
ピラミッドの北の側に、斜めに傾いた石の箱が寄りかかっていた。正面に、小さな穴が二つ開いている。
# speaker: eg_marwa
# term: eg_term_serdab
# local_word: eg_cairo_word_serdab
セルダブで、ございます。王さまの像を入れておく、小さな部屋です。穴から、のぞいてみてください
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わっ……！　中に誰か座ってる。……今、目が合った
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_djoser_statue
暗い石の箱の中で、腰かけた王の像が、まっすぐこちらを見返していた。
# speaker: eg_marwa
父の手帳にも、書いてあります。「かっこ。ここで、お客さまが、目が合ったと言う」
# speaker: heroine
# reaction: heroine,exasperated,sweat
……台本どおりのこと、言っちゃった
# speaker: eg_marwa
ここで問題です。……かっこは、もう読みません

::: quiz eg_cairo_saqqara_serdab_holes
difficulty: medium
question: 王の像が座る、閉じた小部屋（セルダブ）。壁に小さな穴が二つ開いています。マルワの父の手帳の問題です。「この穴は、何のための穴でしょう？」
answer: 像に宿った王が、外の儀式を見て、香や供え物の匂いを受け取るため
answer: 中の像が湿気で傷まないように、風を通すため
answer: 神官が、穴から中の像に、毎朝あいさつの声をかけるため
correct: 1
hint: 部屋の中の王は、像の姿になって、まだそこで暮らしていると考えられていました。
right: 王のカー（生きる力）は像に宿り、二つの穴から、外で行われる香をたく儀式などを見ていたと考えられています。穴は、供え物の匂いを中の像へ届ける道でもありました。
wrong: 穴は、像に宿った王が、外で行われる香をたく儀式などを見るためのものと考えられています。供え物の匂いを、中の像へ届ける道でもありました。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_marwa
    正解です。外を見る穴で、お供えの匂いをかぐ穴でもあります
- else:
    # speaker: eg_marwa
    王さまが外の儀式を見て、お供えの匂いをかぐための穴です
}
# speaker: heroine
# emotion: teasing
じゃあ、さっきのぞいてたのは、わたしじゃなくて王さまのほうだったんだ

// 南の墓。手帳の鉛筆の字。青い壁。
# speaker: narrator
# term: eg_term_cobra
# exhibit: eg_exhibit_cairo_saqqara_cobra_frieze
中庭を南の端まで横切ると、壁の縁にコブラの頭がずらりと彫られた墓があった。
# speaker: eg_marwa
# exhibit: eg_exhibit_cairo_saqqara_cobra_frieze
南の墓で、ございます。ここは……「修復中。中には入れません」。……すみません、飛ばします
# speaker: narrator
そのとき、墓のわきの地面の階段から、家族連れが一人ずつ上がってきた。
# speaker: heroine
# reaction: heroine,surprised,question
……今、下から人が出てきましたよね
# speaker: eg_marwa
修復が終わって……また入れるようになってる。父の手帳は、二〇一一年で止まってるんです。お客さんが減って、父はその年に案内をやめたから
# speaker: narrator
マルワが「入れません」の行を指でなぞった。すぐ下に、鉛筆の薄い字があった。
# speaker: narrator
# letter: note
直ったら、青い壁を必ず見せること。
# speaker: eg_marwa
……知らなかった。こんな所に書いてあったんだ
# speaker: heroine
# emotion: smile
行こう。お父さんに、直りましたよって教えてあげなきゃ
# speaker: narrator
階段は、地面の下へ三十メートルも続いていた。いちばん下の通路を抜けたとき、電灯の光が壁に当たって、青く光った。
# speaker: narrator
# exhibit: eg_exhibit_cairo_saqqara_blue_tiles # exhibit_focus: 0.4 0.45 0.2 0.12
壁一面に、小さな青い板がびっしりと並んでいた。一枚一枚、青さが少しずつちがう。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
……青い
# speaker: eg_marwa
問題です。これは父の問題じゃなくて、わたしが考えた問題です

::: quiz eg_cairo_saqqara_blue_walls
difficulty: medium
question: 南の墓の地下の部屋の、青い焼き物の小さな板を並べた壁。マルワが考えた問題です。「この青い壁は、何をまねて作られたのでしょう？」
answer: ナイルの水面。死んだ王の魂が、舟で渡っていけるように
answer: 王宮の壁に掛けた、葦で編んだむしろ
answer: 夜の空。青い地に、星の代わりの白い帯を入れた
correct: 2
hint: 地下の部屋は、死んだ王が暮らすための、もう一つの住まいでした。
right: 青い板の壁は、王宮の壁に掛けた葦のむしろ（ござ）をまねたものです。地下の部屋は、死んだ王が暮らす地下の王宮でした。いちばん腕のいい職人が、誰も入らないこの暗い場所に、いちばん細かい仕事を残しています。
wrong: 青い壁は、王宮の壁に掛けた葦のむしろ（ござ）をまねたものです。地下の部屋は、死んだ王が暮らす地下の王宮でした。生きている人に見せるためではない壁だったのです。
:::

# background: eg_bg_cairo_saqqara
{ quiz_correct:
    # speaker: eg_marwa
    正解です。……わたしの問題も、当ててもらえました
- else:
    # speaker: eg_marwa
    # term: eg_term_reed
    むしろです。葦で編んだござを、王宮の壁に掛けていたんです
}
# speaker: heroine
# emotion: smile
草のござを、焼き物で作ったんだ。……入口の柱と同じだね。あれも、草の形を石で作ってた
# speaker: narrator
# term: eg_term_crowns
青い壁の枠の中に、白い冠をかぶった王の姿が浮き彫りにしてあった。大きく足を開いて、走っている。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
走ってる……！　さっきのお祭りだ
# speaker: eg_marwa
三十年がんばった王さまが、ここでずっと走ってるんですね

// 地上へ。ターメイヤ（タクシーでもらっていれば）。
# speaker: narrator
階段を上りきって地上に出ると、マルワのおなかが小さく鳴った。
# speaker: eg_marwa
……朝からずっと練習してて、お昼を忘れていました
{ cond("item eg_cairo_taameya held"):
    -> taameya
}
-> call

= taameya
# speaker: narrator
# local_word: eg_cairo_word_taameya
# term: eg_term_taameya
{heroine_name}が、こちらの鞄を指さした。タクシーの運転手にもらったターメイヤが入っている。
* [ターメイヤの包みを、マルワに渡す # option: give_taameya]
    # give: eg_cairo_taameya eg_marwa
    # speaker: eg_marwa
    # local_word: eg_cairo_word_taameya
    ターメイヤ……。ガイドが、お客さんにお昼をもらってしまいました。これは、手帳に書いてありません
* [ターメイヤのことは、言わずにおく # option: keep_taameya]
    # speaker: narrator
    マルワは鞄から水を出して、ひと口だけ飲んだ。
- -> call

// 電話の父。
= call
# speaker: narrator
# se: phone_ring
マルワは日陰の石に腰かけて、父に電話をかけた。スピーカーから、ゆっくりした日本語が聞こえてくる。
# speaker: eg_youssef
# cutin: name
皆さま。ユースフで、ございます。娘が、たいへんお世話になって、ございます
# speaker: heroine
# reaction: heroine,teasing_big,music
……ほんとに、手帳に書いてあるとおりの話し方だ
# speaker: eg_marwa
お父さん。南の墓、開いてたよ。中に入ってきたの。……今、写真を送るね
# speaker: narrator
# pause: 800
写真を送ると、電話の向こうが、長いあいだ静かになった。
# speaker: eg_youssef
……青いな
# speaker: eg_youssef
十七年間、お客さんに「地下の部屋は青い板でいっぱいで、ございます」と言ってきた。……でも、自分の目で見たことは、一度もなかった
# speaker: heroine
# emotion: smile
本物は、写真より、もっと青かったです
# speaker: eg_youssef
マルワ。手帳に、お前の字で書き足しなさい。鉛筆じゃなくて、ペンでな。お父さんみたいに行の下に小さく書いて、何年も気づかれないのは、だめだ
# speaker: eg_youssef
それから、お客さんと走るのは、絶対にやめるなよ
{
- quiz_score >= 3:
    # speaker: eg_marwa
    明日のお客さんが皆さまくらい当てたら、困ります。……わたしの出番がなくなっちゃいます
- else:
    # speaker: eg_marwa
    外れるたびに説明が長くなったので、いい練習になりました。……本当です
}

// 書き足し。
# speaker: narrator
マルワはペンで「入れません」の行に線を引いて、その下に書きこんだ。
# speaker: narrator
# letter: note
入れます。青い壁は、必ず見せること。
# speaker: eg_marwa
お客さま。最初のジョークのページに、一行書いてもらえますか。最初のお客さんの字で、残しておきたいんです
# speaker: narrator
{heroine_name}はペンを受け取って、「（ここで、お客さまが笑う）」の下に書いた。
# speaker: narrator
# letter: note
笑いました。ジョークじゃなくて、このかっこのほうに。
# speaker: eg_marwa
……これ、明日、お客さんの前で読み上げます
# speaker: heroine
# reaction: heroine,exasperated,sweat
読まないで！　……かっこも、読まないでね
# speaker: eg_marwa
お連れの方も、一行どうぞ
* [彼女の書いた行の下に、自分の名前を書く # option: saqqara_sign_names]
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……わたしの字と並んじゃった。いつか誰かが読んだら、二人で来たってばれちゃうね
* [「ここで、走った」とだけ書く # option: saqqara_write_ran]
    # rel: spark +1
    # speaker: heroine
    # emotion: happy
    走ったね。……明日の二十人も、ちゃんと走らせてあげてね
* [何も書かずに、ペンを返す # option: saqqara_return_pen]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    そうだね。ここから先は、マルワさんが書く番だもんね
-
# speaker: narrator
マルワは手帳を胸に抱えて、お辞儀をした。駐車場へ歩いていく途中で一度振り返って、手帳を高く掲げた。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ねえ。わたしたちの旅も、あとで二人で書き足そうね。……かっこ付きで
- else:
    # speaker: heroine
    # emotion: smile
    明日のお客さんたち、いいなあ。……わたしたちより、上手に笑うかな
}
-> observe ->
-> END

