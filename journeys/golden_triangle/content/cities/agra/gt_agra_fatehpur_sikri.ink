INCLUDE modules.ink
-> DONE

// ファテープル・シークリーの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark agra_fatehpur_sikri
name: ファテープル・シークリー
description: 尾根の上に残る赤い石の都。巨大な門の石段で、碑文を読んだ男が崩れ落ちている。
image_asset: gt_img_agra_fatehpur_sikri
battle: gt_agra_main_fatehpur_sikri_battle
observation: false
clues:
:::

::: episode gt_agra_main_fatehpur_sikri
kind: episode
landmark: agra_fatehpur_sikri
battle: gt_agra_main_fatehpur_sikri_battle
title: 橋の上の家
description: 大門の碑文を読んで崩れ落ちた建設業者に、人生の決断を迫られる。
clear_title: 決めてくれなかった人
clear_description: 代わりに決めなかったことに、お礼を言われた。四時のミキサー車は予定どおり。二階の奥に、本を読む部屋が増える。
:::

// 観光案内。
=== gt_agra_fatehpur_sikri_guide ===
# scene: guide
# background: gt_bg_agra_fatehpur_sikri
# weather: dust
# speaker: narrator
# photo: gt_album_a049 # photo_caption: 尾根の上に、町が丸ごと
下の町から坂を上りきると、尾根の上に、赤い石の町が丸ごと載っていた。
# speaker: heroine
# reaction: heroine,surprised,interrobang
# voice: gt_agra_fatehpur_sikri_guide_001
町が、まるごと？　お城じゃなくて、町なの？
# speaker: narrator
# photo: gt_album_a050 # photo_caption: 暮らしの音だけが抜けた町
宮殿、広場、柱廊。どこまでも赤い砂岩。けれど、洗濯物も、呼び込みの声もない。
# speaker: narrator
人の暮らしの音だけが、すっぽり抜けている。
# speaker: heroine
# emotion: neutral
# voice: gt_agra_fatehpur_sikri_guide_002
きれいなのに、ちょっと不思議。お店も家もあるのに、誰も住んでないみたい
# speaker: narrator
# term: gt_term_buland_darwaza
町の一角に、巨大な門がそびえていた。見上げるほど高いアーチ。その下へ、急な石段が延々と続く。
# speaker: heroine
# reaction: heroine,exasperated,dizzy
# voice: gt_agra_fatehpur_sikri_guide_003
# photo: gt_album_a051 # photo_caption: 門って、登るものだった
この階段を、上るの……？　門って、くぐるものじゃなくて、登るものだったんだ
# speaker: narrator
# term: gt_term_calligraphy_band
途中で三回休み、{heroine_name}はやっとアーチの真下にたどり着いた。
# speaker: narrator
見上げると、石の表面に、流れるような文字が帯になって刻まれている。
# speaker: heroine
# voice: gt_agra_fatehpur_sikri_guide_004
何て書いてあるんだろう。……文字が読めなくても、何か大事なことが書いてあるのは分かるね
# speaker: narrator
同じ段に、男の人が一人座っていた。携帯を碑文に向けたまま、肩を震わせている。笑っているのか、泣いているのか。
# speaker: heroine
# reaction: heroine,worried,question
# voice: gt_agra_fatehpur_sikri_guide_005
……あの人、大丈夫かな
-> END

::: battle gt_agra_main_fatehpur_sikri_battle
title: 橋の上の家
description: ファテープル・シークリーの大門の碑文を読んだ建設業者が、石段で崩れ落ちた。午後四時、彼の家の屋根を流すミキサー車が来る。
landmark: agra_fatehpur_sikri
enemy_name: ムケーシュ
enemy_title: 自分の家だけ建てられない建設業者
enemy_description: 人の家を三十年建ててきた。三年前から、息子夫婦と暮らすための自分の家を建てている。決断を他人に任せたがるのは、自分の現場だけだ。
quiz: gt_agra_main_fatehpur_sikri_quiz
background: gt_bg_agra_fatehpur_sikri
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_agra_main_fatehpur_sikri_battle ===
# scene: battle
# background: gt_bg_agra_fatehpur_sikri
# speaker: narrator
# photo: gt_album_a052 # photo_caption: アーチの真下、文字の帯
# term: gt_term_buland_darwaza
# term: gt_term_calligraphy_band
{heroine_name}は息を整えながら、同じ段の男の様子をうかがった。五十過ぎ。ヘルメットの跡がついた髪。
# speaker: narrator
携帯の翻訳アプリを碑文に向けたまま、笑っているのか泣いているのか分からない声を出している。
# speaker: gt_agra_fatehpur_man
# unnamed
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_001
家を、建てるな……だと
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_agra_main_fatehpur_sikri_001
だ、大丈夫ですか？
# speaker: enemy
# cutin: name
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_002
大丈夫に見えますか。ムケーシュ、建設業です。人の家を三十年建ててきて、三年前から、自分の家を建てている
# speaker: narrator
アーグラの郊外。二階建て。貯金と借金で四百万ルピー。
# speaker: narrator
今日の午後四時に、屋根のコンクリートを流すミキサー車が来るという。
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_025
この町の聖者の墓に、しるしをくださいと頼みに来たんです
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_026
そしたら門に、これだ。世界は橋だ、家を建てるな
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_027
……しるし、来ちゃったでしょう
# speaker: narrator
ムケーシュは携帯を突き出した。現場監督の番号が表示されている。
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_004
止めるべきですか、ミキサー車。あなたが決めてください。外国の人は、しがらみがない。正しいことが言える
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_agra_main_fatehpur_sikri_002
# photo: gt_album_a053 # photo_caption: 碑文に携帯を向ける男 # photo_with: gt_agra_fatehpur_man
えっ、わたしが？　む、無理です。それは、ムケーシュさんが決めることです
# speaker: enemy
# reaction: enemy,anger
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_005
冷たいな。人生相談に来た男に
# speaker: heroine
# emotion: worried
# voice: gt_agra_main_fatehpur_sikri_003
人生相談、されてたんですね……。でも、家のことは、やっぱり
# speaker: narrator
ムケーシュは鼻を鳴らし、もう一度アーチを見上げた。翻訳の続きを、指で追う。
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_006
だいたい、誰が言ったんだ、こんなこと。皇帝か？　自分は町ごと建てたくせに

::: quiz gt_agra_fatehpur_bridge_words
difficulty: medium
question: 大門の碑文には「世界は橋である。渡りなさい、だがその上に家を建ててはならない」とあります。これは誰の言葉の引用ですか？
answer: マリアの子、イエス。
answer: 結婚式の日に書かれた、アクバル帝の言葉。
answer: 門を建てた人が、後の世の建設者への冗談として書いた言葉。
correct: 1
hint: イスラームの皇帝の門に刻まれたのは、別の宗教でも大切にされる人物の言葉だった。
right: 門のアーチの碑文には「マリアの子イエス（彼に平安あれ）は言った。世界は橋である。渡りなさい、だがその上に家を建ててはならない」とあります。イスラームでもイエスは預言者イーサーとして敬われています。
wrong: 碑文が引用しているのは、マリアの子イエスの言葉です。皇帝の冗談でも、職人の落書きでもありません。
:::

# background: gt_bg_agra_fatehpur_sikri
{ quiz_correct:
    # speaker: enemy
    # em: イエス
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_007
    イエス……？　キリストの？　イスラームの皇帝の門に？
    # speaker: heroine
    # voice: gt_agra_main_fatehpur_sikri_004
    はい。マリアの子イエスの言葉、って書いてあるそうです
- else:
    # speaker: enemy
    # em: イエス
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_008
    ……待て。翻訳の続きに出てる。『マリアの子イエスは言った』。キリストの言葉だ。イスラームの皇帝の門に？
}
# speaker: narrator
ムケーシュは、しばらく口を開けたままだった。それから、変なところに感心し始めた。
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_028
皇帝ってのは、度量が大きいんだな
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_029
よその宗教の言葉を、自分の勝ちを祝う門に刻むなんて
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_030
……うちの施主なら、絶対に許さない
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_main_fatehpur_sikri_005
施主さん、厳しいんですね
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_010
# photo: gt_album_a054 # photo_caption: 「施主は自分です」 # photo_with: gt_agra_fatehpur_man
施主は自分です。だから一番厳しい
# speaker: narrator
彼は石段の上の、赤い石の町並みを見渡した。宮殿、広場、柱廊。人の住まない町が、どこまでも続いている。
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_011
でも、変じゃないですか。家を建てるなと刻んだ皇帝が、そもそも、なんでこんな所に町を一つ建てたんです

::: quiz gt_agra_fatehpur_saint_for_heir
difficulty: easy
question: アクバル帝が初めてシークリーの村を訪れたのは、なぜですか？
answer: 湖の周りの森で虎を狩るため。
answer: アーグラの宮殿を焼いた火事から逃れるため。
answer: 跡継ぎを授かるよう、スーフィーの聖者シャイフ・サリーム・チシュティーの祝福を求めるため。
correct: 3
hint: 皇帝には、まだ跡継ぎがいなかった。生まれた皇子は、ある人の名前をもらっている。
right: 跡継ぎのいなかったアクバルは、シークリー村の聖者シャイフ・サリーム・チシュティーに助言を求めました。1569年、皇子が生まれ、聖者の名を取ってサリームと名付けられます。後の皇帝ジャハーンギールです。
wrong: アクバルが訪ねたのは、跡継ぎを願って聖者サリーム・チシュティーに会うためでした。生まれた皇子サリームの名は、この聖者にちなみます。
:::

# background: gt_bg_agra_fatehpur_sikri
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_012
    跡継ぎが欲しくて、聖者に会いに来た。それで息子が生まれて、町を建てた。……息子のために、町を一つ
- else:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_013
    跡継ぎ、か。聖者に会いに来て、息子が生まれて、それで町を建てた。……息子のために、町を一つ
}
# speaker: narrator
# term: gt_term_salim_chishti
ムケーシュの声の調子が変わった。携帯を膝に置き、画面を伏せる。
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_014
# term: gt_term_kite
わたしの家もね、息子のためなんです。二階は全部、息子夫婦の部屋。孫ができたら、屋上で凧を揚げる
# speaker: enemy
# photo: gt_album_a055 # photo_caption: 伏せた携帯、誰も住まない二階 # photo_with: gt_agra_fatehpur_man
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_031
先週、息子が言いました。ベンガルールで仕事が決まった。向こうで暮らすって
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_032
……誰も住まない二階に、今日、屋根を流すんです
# speaker: narrator
{heroine_name}は何も言えなかった。慰める言葉なら、いくらでも浮かぶ。どれも、この人の四百万ルピーには軽すぎた。
# speaker: heroine
# emotion: serious
# voice: gt_agra_main_fatehpur_sikri_006
……ごめんなさい。気の利いたことが、言えません
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_016
いいんです。言われたら、たぶん怒ってた
# speaker: narrator
ムケーシュは鼻をすすり、町並みを顎で示した。
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_017
で、皇帝は、息子のために建てたこの町に、何年住んだんです

::: quiz gt_agra_fatehpur_short_capital
difficulty: medium
question: ファテープル・シークリーは、どれくらいの期間ムガルの都でしたか？
answer: 200年以上。
answer: 1585年まで。築かれてからおよそ15年だけ。
answer: 一度もない。建物が一つも完成しないうちに、宮廷は去った。
correct: 2
hint: 壮大な町を築いた皇帝は、意外なほど早く、ここを後にした。
right: 1569年に築かれたこの町は1585年まで首都の役目を果たし、その後宮廷は去りました。十五年ほどで主を失った町が、今もほぼそのまま残っています。
wrong: 首都だったのは1585年までの十五年ほどです。建物は完成し、宮廷も暮らしましたが、皇帝はやがてこの町を後にしました。
:::

# background: gt_bg_agra_fatehpur_sikri
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_018
    十五年……。皇帝でさえ、出ていったのか
- else:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_019
    十五年ほど。……皇帝でさえ、出ていったのか
}
# speaker: heroine
# voice: gt_agra_main_fatehpur_sikri_007
でも、町は残ってます。四百年以上たっても、こうやって人が来て、上まで石段を上って
# speaker: heroine
# voice: gt_agra_main_fatehpur_sikri_battle_001
この門、家を建てるなとは書いてあるけど、橋を渡るな、とは書いてないです
# speaker: heroine
# voice: gt_agra_main_fatehpur_sikri_battle_002
……ムケーシュさんの家も、誰かが渡ってくる橋みたいなものじゃないかなって
# speaker: narrator
# emotion: shy
言ってから、{heroine_name}は赤くなった。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_agra_main_fatehpur_sikri_009
# photo: gt_album_a056 # photo_caption: 「橋を渡るな、とは書いてないです」 # photo_with: gt_agra_fatehpur_man
い、今のは感想です。決めたわけじゃないです
# speaker: narrator
# pause: 900
ムケーシュは長いあいだ黙っていた。それから携帯を表に返し、現場監督の番号を押した。
# speaker: enemy
# photo: gt_album_a057 # photo_caption: 「四時、予定どおり屋根を流せ」 # photo_with: gt_agra_fatehpur_man
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_033
わたしだ。四時、予定どおり屋根を流せ。……それと、図面の変更だ
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_034
二階の奥に一部屋、わたしの部屋を作る。本を読む部屋だ
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_035
息子が帰ってきたら、そこで一緒に茶を飲む
# speaker: narrator
電話を切ると、彼は立ち上がり、ズボンの埃を払った。
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_021
    あなたは全部、正しく読んだ。それなのに、わたしの代わりには決めなかった。……そういう人に、家の鍵を預けたい
- battle_score == 2:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_022
    二つ正解。一つは、この門と同じで、わたしにも読めなかった。おあいこです
- else:
    # speaker: enemy
    # voice: gt_agra_main_fatehpur_sikri_battle_mukesh_023
    あなたもわたしも、碑文は読めなかった。でも、決めることだけは、自分でできた
}
# speaker: enemy
# voice: gt_agra_main_fatehpur_sikri_battle_mukesh_024
あなた、最後まで決めてくれませんでしたね。……ありがとう。人に決めてもらった家には、住めないところでした
# speaker: narrator
# leave: enemy
# photo: gt_album_a058 # photo_caption: 現場の方角へ下りていく背中 # photo_with: gt_agra_fatehpur_man
彼は石段を、一段ずつ下りていった。現場の方角へ。四時まで、まだ少し時間がある。
# speaker: heroine
# emotion: smile
# voice: gt_agra_main_fatehpur_sikri_010
……わたし、何もしてないのに、お礼を言われちゃった
-> END
