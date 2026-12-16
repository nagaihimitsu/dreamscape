INCLUDE modules.ink
-> DONE

// ハトシェプスト女王葬祭殿の場所のファイル。観光案内・推理クイズC「絵に添えた字」（相手ワーエル、娘ヌール）・デート「付けひげの命令」。
// 推理クイズCは 2026-12-14 に一から書き直した（前の版「四十二問目」の筋・声・アルバムの写真には合わせていない）。デートは前のまま。
// Cの主題は「絵と、絵に添えた字」。
//   南の柱廊（プント）：ロバの上の字は名前ではなく「彼の妻を運ぶロバ」。首長ペレフ、妻エティ、「彼の息子」「彼の娘」。水の帯の魚。
//     カーターが1896年に描いた色つきの図（若いころ、ここで壁の絵を写していた）。香りの木31本。
//   北の柱廊（誕生）：トトがアメンを王妃イアフメスのもとへ案内する。アメンは夫トトメス1世の姿で来て、王妃は神の香りで目を覚ます。香りはどれもプントのもの。
//     ブレステッドの1906年の英訳は、交わりの所だけラテン語（coivit cum ea）。ワーエルは、そこだけ一回しか読まない（「……同業者がいた」）。
//     クヌムのろくろの上の二人（女王とそのカー）は、どちらも男の子の姿。けれど、クヌムが子に呼びかける言葉は、どれも女の形（ブレステッドの注）。
//   推理：級友ユースフの「女王は男のふりをして、女だと隠した」に、字の二つ（クヌムの呼びかけ、シャンポリオンの手紙）で答える。結びは「半分ずつ合ってた」。
//   字：息子はカモ一羽、娘はカモにパン（t の字）。パンの字は、いつも黒か青で塗られたので、始まりの丘だと見る学者もいる。
//     メトロポリタン美術館の座像（ひげのない、女の人の体の王）の字の列で、ヌールが「ラーの娘」のパンを見つける。
//   上の段：ひげのオシリスの姿の像と、まん中の桃色の花崗岩の門（1829年にシャンポリオンが字を読んだ門。同じ門とした）。
//     ヌールのノートの答え「絵では、ひげ。字では、娘。両方で、王さま」。ワーエル「パパの習ったのは、半分だった」。
//     ヌールは、首の銀の名前の札に、パンの字を一つ足してもらう（ヌールは男の人にもある名前なので、字だけでは分からない）。
//   二人が去ったあと、センエンムトの話（扉の陰の姿、恋人だったという一説と職人の休み所の落書き）。「絵はあるのに、字がない」。
// 選択は終わりに1回（センエンムトの一説を信じるか。正誤なし）。
// ヌールとワーエルは架空の親子、ユースフはヌールの級友（出てこない）。声とアルバムの写真の札は付けない。
// デートの芯は「付けひげ」（文化 S16）と「自分こそ正しい王だと語る壁」（A4-2 の後半）。Cの答え（絵は男の子、字は女の形）は、デートでは言わない。
// - 女王の名が削られた話は、2026-12-13の調べにある（authoring/research/egypt-myth-20261213/kawae-checks.md の K21、sites/luxor.md）。
// 囲む所（# exhibit_focus:）：プントの人々＝エティの一団 0.02 0.12 0.31 0.25、魚の帯 0 0.74 1 0.12／プントの家＝柱の上の家 0.04 0.01 0.52 0.5／
//   アメンと王妃＝向かい合う二人 0.03 0.23 0.58 0.29、寝台の女神たち 0 0.52 0.66 0.36／クヌム＝二人の子 0.39 0.46 0.15 0.24、ヘケト 0.64 0.57 0.25 0.32、上の字の列 0.25 0.01 0.72 0.45／
//   座像＝左の列 0.31 0.49 0.1 0.12、右の列のカモと太陽とパン 0.71 0.49 0.11 0.05。
//   ロバ（デュミヒェンの図版。クイズの前と後で展示を分けた）＝ロバと字 0.55 0.25 0.36 0.62、ロバの上の字 0.59 0.25 0.31 0.14。

::: exhibit eg_exhibit_luxor_hatshepsut_punt_people
name: プントの首長の一家
place: ハトシェプスト女王葬祭殿（中段の南の柱廊）
description: プントへの船旅を描いた壁のうち、プントの人たちの所を写した図です。あごひげの男の人が首長のペレフ、そのうしろの大きな体の女の人が、妻のエティです。
description: 下の段には、棒と盾を持った兵士たちが並んでいます。いちばん下の横の帯は水を表していて、大きな魚が泳いでいます。
description: 首長と妻エティを彫った石は、今はカイロのエジプト博物館にあります。
photo_note: 1898年に出た、エドゥアール・ナヴィルの本の図版です
image: eg_img_luxor_hatshepsut_punt_people
:::

::: exhibit eg_exhibit_luxor_hatshepsut_punt_huts
name: プントの家と生き物
place: ハトシェプスト女王葬祭殿（中段の南の柱廊）
description: プントへの船旅を描いた壁のうち、割れて残ったかけらを、色もそのまま写した図です。高い柱の上に家が建ち、はしごが掛かっています。まわりには、木や、四つ足の動物が描かれています。
description: 描いたのは、若いころのハワード・カーターです。カーターはこの神殿で、ナヴィルの下で壁の絵を写す仕事をしていました。のちに、ツタンカーメン王の墓を見つけた人です。
description: 本の図には、「本物の半分の大きさで写した」と書き添えてあります。
photo_note: 1898年に出た、エドゥアール・ナヴィルの本の図版です。図の下に、カーターの署名と、1896年という年が入っています
image: eg_img_luxor_hatshepsut_punt_huts
:::

::: exhibit eg_exhibit_luxor_hatshepsut_amun_ahmose
name: アメンと王妃イアフメス
place: ハトシェプスト女王葬祭殿（中段の北の柱廊）
description: 女王が生まれるまでの話を描いた壁の、一場面です。左がアメン神、右が女王の母の王妃イアフメスです。アメンは、王妃の夫トトメス1世の姿で来た、と壁の文に書かれています。
description: 二人は天の上に向かい合って座り、アメンは命の印を、王妃の顔の前に差し出しています。その下では、寝台に腰かけた二人の女神が、天を支えています。
photo_note: 1896年に出た、エドゥアール・ナヴィルの本の図版です
image: eg_img_luxor_hatshepsut_amun_ahmose
:::

::: exhibit eg_exhibit_luxor_hatshepsut_khnum
name: クヌムのろくろと、二人の子
place: ハトシェプスト女王葬祭殿（中段の北の柱廊）
description: 羊の頭をした神クヌムが、ろくろの上で、二人の子を作っています。クヌムの頭の所は、石が欠けています。
description: 右でひざをついているのは、カエルの頭をした女神ヘケトです。二人に、命の印を差し出しています。
description: ろくろの上の二人は、どちらも男の子の姿で彫られています。
photo_note: 1896年に出た、エドゥアール・ナヴィルの本の図版です
image: eg_img_luxor_hatshepsut_khnum
:::

::: exhibit eg_exhibit_luxor_hatshepsut_seated_statue
name: 女王の座像
place: メトロポリタン美術館（ニューヨーク）
description: 椅子に座ったハトシェプスト女王の像です。高さは197センチ。頭に王のしま模様の頭巾をかぶっています。あごにひげはなく、体は女の人の姿で彫られています。
description: メトロポリタン美術館が1926〜28年に行った発掘で、この神殿の近くの石切り場から見つかった像です。
description: 椅子の脇の字の列には、「善き女神」「二つの国の女主人」という言葉と、王としての名前を囲んだ輪が彫られています。反対側の列には、カモと太陽とパンの字で「ラーの娘」と彫られています。
photo_note: メトロポリタン美術館が公開している写真です
image: eg_img_luxor_hatshepsut_seated_statue
:::

::: exhibit eg_exhibit_luxor_hatshepsut_punt_donkey
name: プントの人たちと、ロバ
place: ハトシェプスト女王葬祭殿（中段の南の柱廊）
description: プントへの船旅を描いた壁の、いちばん下の段の一部を写した図です。三人のプントの男の人が、一頭のロバを追って歩いています。ロバの頭の上には、短い字の列が添えてあります。
description: いちばん下の横の帯は水を表していて、魚が泳いでいます。
description: この辺りの石は、のちに壁から盗まれました。そこに彫られていた字は、それより前に出た古い本でしか読めません。この図も、その一つです。
photo_note: 1869年に出た、ヨハネス・デュミヒェンの本の図版です
image: eg_img_luxor_hatshepsut_punt_donkey
:::

::: exhibit eg_exhibit_luxor_hatshepsut_donkey_label
name: 「彼の妻を運ぶロバ」
place: ハトシェプスト女王葬祭殿（中段の南の柱廊）
description: ロバの頭の上の字は、「彼の妻を運ぶロバ」と読めます。ロバの名前ではなく、何をするロバなのかを書いた字です。
description: この壁では、プントの人たちの一人一人に、短い字が添えてあります。先頭は「プントの首長ペレフ」、次が「彼の妻エティ」。そのうしろに息子二人と娘一人が続き、最後に、三人のプントの人が、このロバを追って歩いています。
description: ロバの背中の鞍には、誰も乗っていません。首長の妻エティは、このロバより前を、自分の足で歩いています。
photo_note: 1869年に出た、ヨハネス・デュミヒェンの本の図版です
image: eg_img_luxor_hatshepsut_punt_donkey
:::

::: observation luxor_hatshepsut
name: ハトシェプスト女王葬祭殿
description: 崖の前に三段に建つ葬祭殿。古代の名はジェセル・ジェセルウ（聖なるものの中の聖なるもの）。中段の柱廊では、九歳の女の子が、ヒエログリフの字の表を片手に、女王が女の人だと書いてある所を探している。
image_asset: eg_img_luxor_hatshepsut
clues: eg_clue_luxor_hatshepsut_wheel_boys eg_clue_luxor_hatshepsut_khnum_words eg_clue_luxor_hatshepsut_champollion eg_clue_luxor_hatshepsut_osiride eg_clue_luxor_hatshepsut_amun_ahmose
:::

::: clue eg_clue_luxor_hatshepsut_wheel_boys
observation: luxor_hatshepsut
kind: document
title: ろくろの上の二人
description: 北の柱廊にある、女王が生まれるまでの話の壁。クヌム神がろくろの上で作っている、生まれてくる女王とそのカーは、二人とも男の子の姿で彫られている。
:::

::: clue eg_clue_luxor_hatshepsut_khnum_words
observation: luxor_hatshepsut
kind: document
title: クヌムの呼びかけ
description: 同じ壁に彫られた、クヌムの言葉。ろくろの上の子に「わたしは、おまえに、すべての命を与えた」と何度も語りかけている。1906年にこの文を英語に訳したブレステッドは、注に「クヌムが子に呼びかける言葉は、すべて女の形！」と書いた。
:::

::: clue eg_clue_luxor_hatshepsut_champollion
observation: luxor_hatshepsut
kind: document
title: シャンポリオンの手紙
description: 1829年、ヒエログリフを読み解いたシャンポリオンが、この神殿の跡で、桃色の花崗岩の門の字を読んだ。王はひげを着けた姿なのに、その王について書いた名詞も動詞も女の形だった。シャンポリオンは、まるで女王の話のようだと驚き、手紙に書いた。
:::

::: clue eg_clue_luxor_hatshepsut_osiride
observation: luxor_hatshepsut
kind: document
title: 上の段の像
description: 上の段の柱の前に並ぶ、オシリス神の姿をした女王の像。高さは5.2メートル。腕を胸の前で組み、あごに長いひげを着けている。
:::

::: clue eg_clue_luxor_hatshepsut_amun_ahmose
observation: luxor_hatshepsut
kind: document
title: 夫の姿の神
description: 北の柱廊の壁に彫られた文。アメン神は、王妃イアフメスの夫トトメス1世の姿になって、眠っている王妃のもとへ来た。
:::

// ───── 観光案内。崖の前の三段の神殿 → 古代の名と今の呼び名 → 南隣の六百年前の神殿 → 坂の下の木の根もと。
// 中段に着いたところで、柱廊から女の子の声がして、推理クイズへ続く。
=== eg_luxor_hatshepsut_guide ===
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
# term: eg_term_west_bank
ナイルの西岸の乾いた平地を進むと、道は崖に突き当たった。
# speaker: narrator
切り立った茶色の崖の前に、白い神殿が三段に重なって建っている。真ん中を、長い坂がまっすぐ上っていく。
# speaker: heroine
# emotion: surprised
わ……。うしろの崖まで、神殿の一部みたいに見える
{ cond("done eg_luxor_date_hatshepsut"):
    # speaker: heroine
    # emotion: smile
    来るのは二回目なのに、また「わ」って言っちゃった
}
# speaker: narrator
# term: eg_term_hatshepsut
ここは、ハトシェプスト女王葬祭殿。王妃から、王（ファラオ）になった女の人の神殿だ。
# speaker: heroine
# mention: off
昔の名前は、ジェセル・ジェセルウ。「聖なるものの中の聖なるもの」って意味なんだって
# speaker: heroine
# emotion: teasing
# local_word: eg_luxor_word_deir_el_bahari
今は、デイル・エル＝バハリって呼ばれてる。「北の修道院」って意味。ずっとあとの時代に、ここに修道院があったからなんだって
# speaker: heroine
# emotion: teasing
神殿の本当の名前より、あとから来た人がつけた呼び名のほうが残っちゃったんだね
# speaker: narrator
左手の崖のくぼみには、もう一つ、崩れた神殿の段の跡があった。
# speaker: heroine
# term: eg_term_mentuhotep2
あっちは、女王さまより六百年くらい前の、メンチュヘテプ2世っていう王さまの神殿
# speaker: heroine
女王さまの神殿は、あれを手本にしたんだって
# speaker: heroine
# emotion: smile
六百年前のお隣さんをまねして、建てたんだ。ふふ、ちゃんとご近所づきあいしてる
# speaker: narrator
坂の下に、枯れた木の根もとが残っていて、低い柵で囲まれていた。
# speaker: heroine
# reaction: heroine,surprised,question
これ、女王さまが遠い国から運ばせた香りの木なんだって。……でも、ペルセアっていう別の木だって書いてあるページもある
# speaker: heroine
どっちにしても、昔はここに木が植わってたんだね。白い神殿の前に、緑があったんだ
# speaker: narrator
長いまっすぐな坂を上った。中段のテラスに着いたとき、左手の柱廊から、女の子の大きな声が聞こえてきた。
# speaker: eg_nour
# unnamed
# term: eg_term_donkey
名前だよ！　ロバの名前！
->->

// ───── 推理クイズC（証拠連結）「絵に添えた字」（2026-12-15 に題を変えた。前の題「カモにパン」はクイズ4の答えを言っていたため）。
// 地図に出る条件は頭の # when:（デートと同じ）。地図から行く場面（地図の出来事と同じID）。
// クイズ1：ロバの上の字／2：神の香り／3：子とそのカー／4：カモにパン。
// 主張はヌールの級友ユースフのもの（ヌールが伝える）。ワーエルは「一理ある」と言う（上の段のひげの像）。
// 推理の答えは、字の二つ（クヌムの呼びかけ、シャンポリオンの手紙）。絵の二つ（ろくろの上の男の子、ひげの像）と、夫の姿の神は外れ。
=== eg_luxor_special_c_hatshepsut ===
# scene
# title: 絵に添えた字
# when: count luxor_stories >= 1
# person: eg_wael
# person: eg_nour
-> eg_luxor_hatshepsut_guide ->
# background: eg_bg_luxor_hatshepsut
# bgm: eg_expeditionary
# speaker: narrator
声のほうへ行くと、柱廊の壁の前で、女の子がノートを抱えて跳びはねていた。首に下げた小さな銀の札が、跳ねるたびに光る。
# speaker: narrator
その横で、ポロシャツの男の人が、案内書を開いて両手で持っている。
# speaker: eg_wael
# introduce: eg_wael
ヌール、パパはまだ問題を半分しか読んでないよ
# speaker: eg_nour
# unnamed
# term: eg_term_donkey
でも、名前だよ。ロバの上に字があるもん。この字の表で、音が二つ読めたよ
# speaker: narrator
# together: enemy eg_nour
男の人がこちらに気づいて、困ったように笑った。
# speaker: eg_wael
# term: eg_term_alexandria
すみません、騒がしくて。ワーエルといいます。アレクサンドリアから来ました。こっちは娘のヌール、九歳です
# speaker: eg_nour
# cutin: name
九歳と四か月
# speaker: eg_wael
旅のあいだ、二人で問題を出し合ってるんです。わたしは問題を二回読むんですが、ヌールは一回目の途中で答えてしまう
# speaker: eg_nour
パパが遅いんだもん
# speaker: heroine
# emotion: smile
今のは、どんな問題ですか？
# speaker: narrator
ワーエルは、案内書をこちらへ傾けた。古い本から写したという、白黒の図が載っている。
# speaker: eg_wael
# term: eg_term_punt
この壁に彫ってあるのは、女王さまがプントという遠い国へ船を出した話です。これは、そのプントの人たちの図
# speaker: eg_wael
この辺りの石は、ずいぶん昔に壁から持ち去られてしまって、もうここにはないそうです
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_punt_people # exhibit_focus: 0.02 0.12 0.31 0.25
図の左上に、あごひげの男の人と、大きな体の女の人が並んでいた。そのうしろに、器を頭の上に掲げた人が続いている。
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_punt_donkey # exhibit_focus: 0.55 0.25 0.36 0.62
その下の小さな図では、ロバが一頭、首を下げて歩いていた。ロバの頭の上に、字がいくつか並んでいる。
# speaker: eg_nour
# exhibit: eg_exhibit_luxor_hatshepsut_punt_donkey # exhibit_focus: 0.59 0.25 0.31 0.14
ね、名前でしょ？
# speaker: eg_wael
では、改めて。問題です
# speaker: narrator
ワーエルは問題を一度読んでから、もう一度、頭から読み直した。そのあいだ、ヌールはその場で足踏みをしていた。

::: quiz eg_luxor_hatshepsut_donkey_label
difficulty: easy
question: ワーエルが、案内書の図を指さして、問題を二回読みます。「プントの首長の家族のうしろを、ロバが歩いている。ロバの上に添えてある字には、何と書いてある？」
answer: ロバの名前。首長の家で、そう呼ばれていた
answer: 「彼の妻を運ぶロバ」。何をするロバなのかの説明
answer: ロバの値段。エジプトの品物と取り替えるときの値うち
correct: 2
hint: ロバの前を歩いているのは、大きな体をした、首長の奥さん。
right: 字は「彼の妻を運ぶロバ」。名前ではなく、何をするロバなのかの説明です。この壁では、人物の一人一人に短い字が添えてあります。先頭は「プントの首長ペレフ」、次が「彼の妻エティ」、そのうしろの子どもたちには「彼の息子」「彼の娘」。そして最後が、奥さんを運ぶロバです。この辺りの石の一部は、のちに壁から持ち去られました。字は、それより前に写された古い本で読まれてきました。首長と妻エティを彫った石は、今はカイロのエジプト博物館にあります。
wrong: 名前でも値段でもなく、「彼の妻を運ぶロバ」と書いてあります。この壁では、首長ペレフ、妻エティ、「彼の息子」「彼の娘」と、人物の一人一人に短い字が添えてあり、ロバには、何をするロバなのかが書かれました。首長と妻エティを彫った石は、今はカイロのエジプト博物館にあります。
:::

# background: eg_bg_luxor_hatshepsut
{ quiz_correct:
    # speaker: eg_wael
    # exhibit: eg_exhibit_luxor_hatshepsut_donkey_label # exhibit_focus: 0.59 0.25 0.31 0.14
    正解です。「彼の妻を運ぶロバ」
    # speaker: eg_nour
    ……名前じゃなかった
- else:
    # speaker: eg_wael
    # exhibit: eg_exhibit_luxor_hatshepsut_donkey_label # exhibit_focus: 0.59 0.25 0.31 0.14
    答えは「彼の妻を運ぶロバ」。名前じゃなくて、ロバの係が書いてあったんだ
    # speaker: eg_nour
    ……係？
}
# speaker: heroine
# emotion: teasing
# exhibit: eg_exhibit_luxor_hatshepsut_donkey_label # exhibit_focus: 0.55 0.25 0.36 0.62
奥さんを運ぶ係のロバかあ。それって、すごく大事な係だよね
# speaker: eg_nour
名前がないなら、わたしがつけてあげる
# speaker: eg_wael
三千五百年たって、やっと名付け親ができたな
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_punt_people # exhibit_focus: 0.02 0.12 0.31 0.25
{heroine_name}は、図の女の人をじっと見た。背中が丸く、腕も脚も、ふくらんだように太い。
# speaker: heroine
この人が、エティさんなんだね
# speaker: eg_wael
病気でこういう体になったんじゃないか、と書いた学者もいるそうです。本当のところは分かりませんが
# speaker: heroine
分からないけど、きれいに直したりしないで、この人のありのままを描いてるんだね
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_punt_people # exhibit_focus: 0 0.74 1 0.12
図のいちばん下を、水の帯が横切っていた。大きな魚が何匹も泳いでいる。
# speaker: eg_nour
魚！
# speaker: eg_wael
この水の帯は、ここが海か港の近くだという印だそうです
# speaker: heroine
ナイル川の魚じゃなくて、海の魚なんだって。何の魚か、一匹ずつ調べた学者さんもいるみたい
# speaker: eg_nour
一匹ずつ？　パパみたい
# speaker: eg_wael
パパなら、一匹を二回ずつ見るよ
# speaker: narrator
ワーエルが頁をめくった。今度は色のついた図で、割れた壁のかけらが、色もそのまま写してあった。
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_punt_huts # exhibit_focus: 0.04 0.01 0.52 0.5
# term: eg_term_date_palm
高い柱の上に家が建っていて、斜めにはしごが掛かっている。下には、ヤシのような木が生えていた。
# speaker: eg_nour
柱の上のおうちだ。……住んでみたい
# speaker: eg_wael
# term: eg_term_howard_carter
この色の図を描いたのは、ハワード・カーター。1896年に、本物の半分の大きさで写した、と書いてありますね
# speaker: heroine
# reaction: heroine,surprised,exclamation
# term: eg_term_tutankhamun
カーターって、ツタンカーメンのお墓を見つけた人？
# speaker: eg_wael
ええ。お墓を見つける二十六年前です。若いころ、ここで壁の絵を写す仕事をしていたそうです
{ cond("done eg_cairo_main_gem_battle"):
    # speaker: narrator
    大エジプト博物館で見た箱を思い出した。巻物だと思ったら、王の下着が入っていた箱だ。あれを見つけたのも、カーターだった。
    # speaker: heroine
    # emotion: teasing
    あの、下着の箱を見つけた人だ
    # speaker: eg_wael
    下着？
    # speaker: heroine
    なんでもないです
}
# speaker: heroine
# emotion: smile
有名になる前は、写す仕事をしてたんだ。かけらの色まで、一つずつ丁寧に写してる
# speaker: eg_wael
船は帰りに、香りの木を三十一本、根っこごと積んで帰った。壁にはそう書いてあるそうです
# speaker: heroine
# emotion: surprised
木を生きたまま？　船で運んだの？
# speaker: eg_nour
木も、船酔いした？
# speaker: eg_wael
それは、二回読んでも書いてないなあ
# speaker: narrator
ヌールは、ノートを胸に抱えたまま、壁を端から端まで見渡した。
# speaker: eg_nour
でも、この壁には、女王さまが出てこない
# speaker: heroine
女王さまを探してるの？
# speaker: eg_wael
ヌールには、探し物があるんです
# speaker: eg_nour
見つけたら、ユースフに見せるの
# speaker: eg_wael
ユースフは、同じクラスの子です。休みに入る前に、その子と言い合いになって
-> eg_luxor_special_c_hatshepsut_claim ->
# speaker: eg_nour
だから、女王さまは女の人だって、ちゃんと書いてある所を探して、ノートに写して帰るの。それをユースフに見せるんだ
# speaker: narrator
# term: eg_term_hieroglyph
ヌールがノートを開いた。最後の頁に、ヒエログリフの字の表が貼ってあり、字の横に鉛筆で読み方が書きこんであった。
# speaker: eg_wael
ただね、ヌール。ユースフくんの言うことにも一理あるんだよ。上の段の女王さまの像は、みんなあごにひげを着けてるからね
# speaker: eg_nour
パパは、ユースフの味方なんだ
# speaker: eg_wael
パパは、どっちの味方でもないよ。パパは、問題を二回読む係
# speaker: narrator
ヌールは、ノートの角をぎゅっと握った。
# speaker: heroine
# emotion: smile
ねえ、ヌールちゃん。それ、わたしも手伝っていい？
# speaker: eg_nour
……ヒエログリフ、読めるの？
# speaker: heroine
ちょっとだけね。それに、携帯で調べられるよ
# speaker: eg_nour
携帯はずるい
# speaker: heroine
# emotion: teasing
じゃあ、携帯を使うのは、困ったときだけにする
# speaker: eg_nour
……いいよ。困ったときだけね
# speaker: eg_wael
では、反対側の柱廊へ行きましょう。あちらに、女王さまが生まれるまでの話の壁があります
# speaker: narrator
坂の上り口をはさんで、テラスの反対側へ移った。右手の柱廊の壁にも、人や神々の姿が並んでいる。
# speaker: eg_wael
# term: eg_term_amun
# term: eg_term_ibis
こっちが、女王さまが生まれるまでの話。まず、トキの頭をした神トトが、アメン神を王妃のところへ案内します
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_amun_ahmose # exhibit_focus: 0.03 0.23 0.58 0.29
# term: eg_term_thoth
その先の壁には、男の神と女の人が、向かい合って座っていた。膝が触れそうなほど近い。
# speaker: narrator
神は、命の印を女の人の顔の前へ差し出している。
# speaker: eg_wael
# term: eg_term_ahmose_queen
アメン神と、王妃イアフメスです。王妃は、女王さまのお母さんです
# speaker: narrator
ワーエルは、案内書の続きを読み上げた。いつもより、ずっと早口だった。
# speaker: eg_wael
# term: eg_term_thutmose1
アメンは、王妃の夫トトメス1世の姿になって、眠っている王妃のところへ行き……。はい、次
# speaker: heroine
# reaction: heroine,surprised,question
今、一回しか読みませんでしたよね？
# speaker: eg_wael
……ここは、一回で足りるところなんです
# speaker: eg_nour
なんで？
# speaker: eg_wael
なんでも
# speaker: narrator
{heroine_name}は、こっそり携帯を出した。百二十年前に英語に訳された、この壁の文を開いている。
# speaker: narrator
画面を送っていた指が、ある所で止まった。彼女は口を押さえて、肩を震わせながら笑いをこらえた。
# speaker: heroine
# emotion: teasing
訳した人も、ここだけ英語じゃなくて、ラテン語にしてる。ワーエルさんが早口で読んだ所
# speaker: eg_wael
……わたしと同じことをした人が、百二十年前にもいたか
# speaker: heroine
# reaction: heroine,shy,sweat
あ。困ってないのに、携帯を使っちゃった
# speaker: eg_nour
ずるい
# speaker: eg_wael
では、問題です。今度はちゃんと、二回読みます

::: quiz eg_luxor_hatshepsut_divine_fragrance
difficulty: medium
question: ワーエルが、今度はきちんと二回読みます。「王妃は、夫の姿で来た神に気づいて、目を覚ました。王妃は、何で気づいた？」
answer: 神の香り
answer: 神の足音
answer: 神が身にまとった光
correct: 1
hint: テラスの反対側の壁を思い出して。船が根っこごと持ち帰った木は、何の木だった？
right: 壁の文には「王妃は、神の香りで目を覚ました」とあります。神は夫トトメス1世の姿で来ましたが、王妃は香りで、神だと分かったのです。文は続けて、神の香りは「どれもプントのもの」だったと書きます。南の柱廊に彫られたプントへの船旅と、北の柱廊に彫られた女王の誕生の話は、香りでつながっています。図では、二人は天の上に向かい合って座り、その天を、寝台に腰かけた二人の女神が支えています。アメンは、命の印を、王妃の顔の前に差し出しています。
wrong: 足音でも光でもなく、香りです。壁の文によると、王妃は「神の香り」で目を覚まし、その香りは「どれもプントのもの」でした。南の柱廊のプントへの船旅と、北の柱廊の誕生の話は、香りでつながっています。
:::

# background: eg_bg_luxor_hatshepsut
{ quiz_correct:
    # speaker: heroine
    # emotion: smile
    香りだ。……船が、プントの香りの木を三十一本も運んできたから
    # speaker: eg_wael
    正解です。反対側の壁で聞いた話から、答えを持ってきましたね
- else:
    # speaker: eg_wael
    答えは香りです。神さまの香りは、どれもプントのものだった、と書いてあるそうです
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    プントって、さっきの香りの木を運んできた国だ
}
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_amun_ahmose # exhibit_focus: 0 0.52 0.66 0.36
二人が座っている天の下では、寝台に腰かけた二人の女神が、天を支えていた。寝台の端には、獣の頭の飾りが付いている。
# speaker: eg_nour
女王さまは、プントの匂いから生まれたの？
# speaker: eg_wael
……壁には、そう書いてあるね
# speaker: heroine
南の壁で船が運んできた香りが、北の壁では、女王さまのお母さんのところに届いてる
# speaker: heroine
テラスの右と左の壁が、香りでつながってるんだね
# speaker: narrator
その少し先に、ろくろの前に座る神の姿があった。頭の所は、石が欠けている。
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_khnum # exhibit_focus: 0.39 0.46 0.15 0.24
ろくろの台の上に、小さな人の姿が二つ、並んで立っていた。神は、その上に両手をかざしている。
# speaker: eg_wael
# term: eg_term_khnum
羊の頭をした神、クヌムです。ろくろで人の体を作る神さまです
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_khnum # exhibit_focus: 0.64 0.57 0.25 0.32
右では、カエルの頭をした女神がひざをついて、小さな二人に命の印を差し出していた。
# speaker: eg_nour
カエル！
# speaker: eg_wael
では、問題です。まず一回目
# speaker: eg_nour
二人は——
# speaker: eg_wael
……はい、二回目

::: quiz eg_luxor_hatshepsut_khnum_ka
difficulty: medium
question: ワーエルが、ヌールに割りこまれながら、二回読みます。「クヌムが、ろくろの上で作っている二つの小さな姿は、誰と誰？」
answer: 双子のきょうだい。女王と、その妹
answer: 生まれてくる子と、その子のカー
answer: 王子と、その家来
correct: 2
hint: カエルの女神は、二人に同じ命の印を差し出している。二人は、別々の人ではないのかもしれない。
right: 作られているのは、生まれてくる女王と、その「カー」です。カーは、人といっしょに生まれてその人の命を支える、もう一人の自分のような力と考えられました。右でひざをついている、カエルの頭をした女神ヘケトが、二人に命の印を差し出しています。上の字の列はクヌムの言葉で、「わたしは、おまえに、すべての命を与えた」「すべての国を与えた」と、同じ言い回しが何度もくり返されます。
wrong: 双子でも家来でもなく、生まれてくる女王と、その「カー」です。カーは、人といっしょに生まれる、もう一人の自分のような命の力と考えられました。カエルの頭をした女神ヘケトが、二人に命の印を差し出しています。
:::

# background: eg_bg_luxor_hatshepsut
{ quiz_correct:
    # speaker: eg_wael
    # term: eg_term_ka
    正解です。女王さまと、そのカー。二人に見えて、本当は一人なんですね
- else:
    # speaker: eg_wael
    # term: eg_term_ka
    答えは、女王さまと、そのカーです。カーは、もう一人の自分のようなものだそうです
}
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_khnum # exhibit_focus: 0.25 0.01 0.72 0.45
図の上の方の、縦に並んだ字の列は、どれも同じ三角の字で始まっていた。
# speaker: eg_wael
案内書によると、上の字はクヌムの言葉だそうです。『わたしは、おまえに、すべての命を与えた』と、くり返しているとか
# speaker: heroine
同じ言い方を、何回もしてるんだ。「おまえに与えた」「おまえに与えた」って
# speaker: narrator
ヌールは、ろくろの上の二人に顔を近づけた。しばらく黙っていたが、やがて小さな声で言った。
# speaker: eg_nour
……男の子だ
# speaker: narrator
小さな二人は、どちらも男の子の姿だった。
# speaker: eg_nour
女王さま、生まれる前から、男の子のふりをしてたの？
# speaker: narrator
ワーエルは、何も言わなかった。案内書を閉じかけて、手を止めた。
# speaker: heroine
# emotion: serious
絵は、男の子だね。……じゃあ、字はどうなってるんだろう？
# speaker: eg_nour
……字？
# speaker: heroine
クヌムさんは、この子にずっと話しかけてるでしょ。どんな言葉で呼びかけてるのか、まだ見てないよね
# speaker: eg_wael
字のことなら、この案内書にも少しは書いてありますよ
# speaker: heroine
わたしの携帯にも、さっきの百二十年前の訳がある。……今って、困ったときかな。使ってもいい？
# speaker: eg_nour
……うん、今は困ってる。使っていいよ
# speaker: narrator
三人は、柱の台の上に、案内書と携帯とノートを並べた。
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_luxor_hatshepsut
    # speaker: eg_wael
    それは、絵の話ですね。ユースフくんは、女だと「隠した」と言ったんです。字が女王さまをどう書いているかを、確かめないと
    # speaker: heroine
    絵じゃなくて、字を見なきゃ。字が、女の人だってことを隠してたかどうか
    -> stop
}
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
選んだ二つを並べると、ヌールが背伸びをしてのぞきこんだ。
# speaker: heroine
# local_word: eg_luxor_word_tje
# local_word: eg_luxor_word_ek
クヌムさんがこの子に呼びかける「おまえ」は、ぜんぶ女の人に向けた言い方なんだって
# speaker: heroine
訳した人も驚いて、注にびっくりマークを付けてる
# speaker: heroine
# term: eg_term_champollion
それから、もう一つ。二百年くらい前に、シャンポリオンっていう人が、ここに来たの
# speaker: heroine
ヒエログリフを、初めて読めるようになった人だよ
# speaker: heroine
その人がこの神殿の跡で、ひげを着けた王さまのことを書いた文を読んだら、名詞も動詞も、ぜんぶ女の形だったの
# speaker: heroine
まるで女王さまの話みたいだって、びっくりして手紙に書いてるんだ
# speaker: eg_nour
……ぜんぶ、女の形
# speaker: heroine
# emotion: smile
絵は、男の子のかっこうをしてる。でも字では、ずっと女の人として書かれてる。字は一度も隠してないんだよ
# speaker: eg_wael
絵のほうは、昔から使ってきた男の子の下絵のとおりに彫ったんだろう。その訳した人は、そう書いているそうです
# speaker: eg_nour
じゃあ、ユースフの言ったことは？
# speaker: eg_wael
半分は合ってたんだ。絵では、男の王さまのかっこうをしてるし、ひげも着けてる
# speaker: eg_wael
でも、女の人だってことは、字が一度も隠してない
# speaker: heroine
ユースフくんも、ヌールちゃんも、半分ずつ合ってたんだね
# speaker: eg_nour
……半分だけ合ってるのが、いちばんずるいよ
# speaker: narrator
ヌールは口をとがらせたまま、字の表の上で、指をあちこちに動かした。
# speaker: eg_nour
女の形って、どの字で書くの？
# speaker: eg_wael
では、問題です
# speaker: eg_nour
今度は、わたしが読む。……ゆっくり読むね

::: quiz eg_luxor_hatshepsut_bread_t
difficulty: hard
question: ヌールが、案内書の字の頁をゆっくり読みます。「ヒエログリフでは、『息子』はカモの字で書く。では『娘』は、カモの字に何を足す？」
answer: 半分に切ったパンのような、小さな半円の字
answer: 長い髪のような、波打つ線の字
answer: 卵のような、丸い字
correct: 1
hint: 女の人を表す言葉の終わりには、「t」の音の字が付く。ヌールの字の表で、「t」の字を探してみよう。
right: 「娘」は、カモの字に、小さな半円の字を足して書きます。カモの字は「サ」（息子）の音で、半円は「t」の音の字です。この字は、女の人や女のものを表す言葉の終わりに付きます。丸いパンを半分にした形だとされ、パンを表す言葉から「t」の音になったと考えられています。ただ、色を塗るときは、パンらしい黄色ではなく、いつも黒か青でした。それで、パンではなく、世界の始まりに水から現れた丘を表しているのでは、と考える学者もいます。息子はカモ一羽、娘はカモにパン。
wrong: 「娘」は、カモの字に、小さな半円の字を足して書きます。半円は「t」の音の字で、女の人や女のものを表す言葉の終わりに付きます。丸いパンを半分にした形だとされますが、色はいつも黒か青なので、世界の始まりの丘を表していると考える学者もいます。息子はカモ一羽、娘はカモにパン。
:::

# background: eg_bg_luxor_hatshepsut
{ quiz_correct:
    # speaker: eg_nour
    ……パンだ。正解！
- else:
    # speaker: eg_nour
    答えは、パン。……パンなんだって
}
# speaker: eg_nour
# local_word: eg_luxor_word_sa
# local_word: eg_luxor_word_sat
カモだけだと息子で、カモにパンを足すと、娘？
# speaker: heroine
# emotion: smile
さっきのロバの壁でも、エティさんの子どもたちに「彼の息子」「彼の娘」って書いてあったでしょ
# speaker: heroine
# emotion: smile
あれも、カモと、カモにパンだったんだね
# speaker: eg_wael
パンなのに、いつも黒か青で塗ってあったそうです。……焦げたのかな
# speaker: heroine
# emotion: teasing
パンじゃなくて、世界の始まりの丘だって言う学者さんもいるんだって。パンなのか、丘なのか
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: heroine
    カルナックの柱の林も、世界の始まりの丘のまわりの沼を写したものだったよね。ここにも、丘が出てきた
}
# speaker: eg_nour
パンでいい。パンのほうがおいしいもん
# speaker: heroine
ねえ。そのパンの字、本物の女王さまの像でも探してみない？
# speaker: narrator
{heroine_name}は、携帯に一枚の写真を出した。椅子に座った女王の、等身大の石の像だ。
# speaker: heroine
この神殿の近くの石切り場から、百年くらい前に掘り出された像なの。今は、ニューヨークの美術館にあるんだ
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_seated_statue
# term: eg_term_nemes
女王は、両手を膝に置いて、四角い椅子に座っていた。頭には、王さまのしま模様の頭巾をかぶっている。
# speaker: narrator
あごにひげはなく、胸はほんの少しふくらんでいる。
# speaker: heroine
この像には、ひげがないね。頭巾は王さまのだけど、体は女の人だ
# speaker: eg_wael
……絵や像のほうも、いつも男のかっこうをしている、というわけじゃないんだな
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_seated_statue # exhibit_focus: 0.31 0.49 0.1 0.12
椅子の脇には、字が縦に一列ずつ彫ってある。ヌールは、字の表と携帯の画面を、何度も見比べた。
# speaker: eg_nour
旗の字。……それから、よく分からない形の字。それから、パン！
# speaker: eg_wael
# local_word: eg_luxor_word_netjeret
旗の字は「神」。パンを付けると「女神」だ。……ここは「善き女神」だね
# speaker: eg_nour
こっちは、かごと、パン。それから……
# speaker: heroine
# local_word: eg_luxor_word_nebet
かごにパンで、「女主人」。「二つの国の女主人」って書いてあるんだ
# speaker: heroine
# term: eg_term_maat
# term: eg_term_ra
その下の輪の中が、女王さまの王さまとしての名前。マアト・カー・ラー。いちばん上の丸は、太陽の字
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: heroine
    # emotion: smile
    この丸、カルナックの女王さまの部屋でも見たよ。あそこでは、名前の中でこの丸だけが、削られずに残ってた
}
# speaker: narrator
# exhibit: eg_exhibit_luxor_hatshepsut_seated_statue # exhibit_focus: 0.71 0.49 0.11 0.05
反対側の列のいちばん上で、ヌールの指が止まった。
# speaker: eg_nour
カモ！　……それから、太陽。それから……
# speaker: narrator
ヌールは、大きく息を吸った。
# speaker: eg_nour
パン
# speaker: heroine
# reaction: heroine,happy,sparkle
# local_word: eg_luxor_word_ra
カモと、太陽と、パン。……「ラーの娘」って書いてある！
# speaker: eg_wael
王さまは、ふつう「ラーの息子」と名乗るんです。それが、ここでは娘になってる
# speaker: eg_nour
パン、付いてた。ちゃんと付いてたよ
# speaker: narrator
みんなで上の段へ上った。柱の前に、女王の大きな像がずらりと並んでいる。
# speaker: narrator
どの像も、腕を胸の前で組み、あごの先に細く長いひげを着けていた。
# speaker: eg_wael
# term: eg_term_false_beard
高さは五メートルあまり。……さっき、ユースフくんにも一理あると言ったのは、この像のことです
# speaker: narrator
# term: eg_term_granite
並んだ像のまん中に、桃色の花崗岩でできた門が立っていた。
# speaker: heroine
シャンポリオンさんが字を読んだ桃色の門って、たぶんこれだよ。ひげの王さまの文なのに女の形だって、びっくりした門
# speaker: narrator
ヌールは門の前に立って、ひげの像を見上げた。それから門の字を見て、ノートを開き、しばらく鉛筆を動かしていた。
# speaker: eg_wael
何て書いた？
# speaker: narrator
ヌールが、ノートをこちらへ向けた。大きな字で書いてある。
# speaker: eg_nour
絵では、ひげ。字では、娘。……両方そろって、王さま
# speaker: narrator
ワーエルは、そのノートを一度読み、それからもう一度、頭から読み直した。
# speaker: eg_wael
……それ、パパの答えより正確だ
# speaker: eg_wael
パパは学校で、女王は男のふりをした、と習ったんだ。……パパが習ったのは、半分だけだったんだな
# speaker: eg_nour
半分だけは、ずるいよ
# speaker: eg_wael
うん。ずるかった
{
- quiz_score >= 4:
    # speaker: eg_wael
    今日の問題、四つとも当てましたね。……いちばん何度も読んだのは、わたしなのに
- quiz_score >= 2:
    # speaker: eg_wael
    今日の問題、半分は当てましたね。答えるのは、ヌールより少し遅くて、わたしよりずっと速かった
- else:
    # speaker: eg_wael
    外れた問題のほうが、よく覚えて帰れますよ。……奥さんを運ぶ係のロバとかね
}
# speaker: narrator
ヌールが、首に下げた銀の札を指でつまんだ。小さな輪の中に、ヌールの名前の字が三つ並んでいる。
# speaker: eg_nour
# local_word: eg_cairo_word_t
パパ。これに、帰りに坂の下の銀屋さんで、パンの字を足してもらえる？
# speaker: eg_wael
ヌールは、男の人にもある名前だからね。……字だけだと、男の子か女の子か分からないな
# speaker: eg_nour
だから、パンを付けたいの
# speaker: eg_wael
……よし、足そう。小さいのを一個
# speaker: eg_nour
大きいのがいい
# speaker: eg_wael
じゃあ、大きいのを一個
# speaker: eg_nour
お姉さん、携帯はずるかったけど、ありがと
# speaker: heroine
# emotion: happy
ユースフくんに、よろしくね
# speaker: eg_nour
半分だけ、よろしくしとく
# speaker: narrator
# leave: eg_nour
ヌールが、父の手を引っぱって、坂のほうへ駆けだした。
# speaker: narrator
# leave: enemy
二人の声が、坂の下へ遠ざかっていった。
# speaker: narrator
二人きりになると、{heroine_name}は門の奥をのぞきこんだ。
# speaker: heroine
# term: eg_term_senenmut
この奥の扉の陰にね、センエンムトさんっていう人の姿が彫ってあるんだって。扉を開けると、ちょうど隠れちゃう所に
# speaker: heroine
女王さまの、いちばん偉い家来だった人。この神殿を建てたのも、たぶんこの人なんだって
# speaker: heroine
# emotion: teasing
それでね。二人は恋人だったんじゃないか、って説もあるの
# speaker: heroine
神殿を建てた職人さんたちの休み場所の壁にね、落書きが残ってるの
# speaker: heroine
男の人と、王さまのかっこうをした人が……その、すごく仲よくしてる絵
# speaker: heroine
# reaction: heroine,shy,blush
……すごく、仲よく
# speaker: heroine
でも、絵があるだけ。二人が恋人だったって書いた字は、どこにもないんだって
# speaker: heroine
今日の反対だね。絵はあるのに、字がない
# speaker: heroine
信じる？
* [「信じたい」 # option: want_to_believe]
    # rel: spark +1
    # speaker: heroine
    # emotion: smile
    ……わたしも、ちょっと信じたい。扉の陰に自分の姿を彫っていいって言われるのは、きっとすごく特別なことだもん
* [「字が見つかるまで、決めないでおく」 # option: wait_for_words]
    # rel: trust +1
    # speaker: heroine
    # emotion: teasing
    ワーエルさんと同じで、二回読むタイプだね。気が合いそう
    # speaker: heroine
    ……でも、そういうところ、ちょっと安心する。うわさにすぐ乗らないところ
* [「職人さんたち、楽しそうだね」 # option: workers_fun]
    # rel: affection +1
    # speaker: heroine
    # reaction: heroine,surprised,question
    そこ？
    # speaker: heroine
    # emotion: happy
    ……でも、そうだね。三千五百年前の人も、お昼休みに偉い人のうわさをしてたんだ
-
# speaker: narrator
{heroine_name}は、上の段から坂の下を見下ろした。土産物の店が並ぶ辺りで、小さな人影がぴょんぴょん跳ねている。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……わたしたちも、誰かに落書きされてたりして。絵だけ描かれて、字はなしで
    # speaker: narrator
    言ってから、彼女は自分で笑って、先に坂を下りはじめた。
- else:
    # speaker: heroine
    # emotion: smile
    ヌールちゃん、大きいパンを付けてもらえたかな。帰りに、銀屋さんをのぞいていこう
}
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。主張はヌールの級友ユースフの言い分を、ヌールが伝える。
=== eg_luxor_special_c_hatshepsut_claim ===
# background: eg_bg_luxor_hatshepsut
# speaker: eg_nour
# term: eg_term_hatshepsut
ユースフが言ったの。ハトシェプストは男のふりをして、女だってことを隠してたって
# speaker: eg_nour
だから、女の子は、女の子のままじゃ王さまになれないんだって
->->

::: memory eg_luxor_date_hatshepsut_memory
title: 付けひげの命令
description: 坂の下の土産物屋で見つけた、紐の付いた付けひげ。上の段の女王の像の前で、像と同じようにひげをあごに当てて、彼女は王として命令を一つ出した。
:::

// ───── デート（2026-11-29 単位7b、2026-11-30 の書き直しで一から作り直した。4回目で、隣の店を外して一対一にした）。題「付けひげの命令」。
// 噛み合いの選択は2回。選択肢の ID・# profile: の組は前のまま使った（first_*：bold・honest・attentive、second_*：provocative・honest・playful）。
// 第三者：坂の下の土産物屋の主人（ひげを売りたい。「外国の人は、買っても着けない。着けても上に着く前に外す」と笑う）。
//   主人の「着けても、上に着く前に外す」に、彼女が自分から言い返す（「わたしが、その初めての人になる」）。賞品はない（意地だけ）。
//   主人はひげを一本、ただで貸す。（インド編のジャーマー・マスジドの「店どうしの賭けに客が使われる」と重ならないように、隣の店を外し、
//   主人との一対一にした。2026-11-30 の5回目で、カルナックの対決（当時はアブドゥの賭け）と続けて読んで同じに見えないよう、賭けと賞品をやめた。
//   着けたまま下りた道では、主人が自分の売り込みのためにひげを持たせる。年配の人が決まりで小さな物を渡す形にはしない）
//   小話（付けひげは王の力の印・文化 S16）は主人の売り込みから。壁の中身（父に選ばれ、本当の父はアメン：A4-2）は、彼女が壁の前で一行だけ言う。
// 1回目の選択が後に効く：彼女が言い出したとおり着けたまま上る（フラグ eg_luxor_beard_dare）か、やめてひげを買うか。
// 2回目の選択（ひげのまま／ひげなしで言う／主人公に着けさせる）と組み合わせて、帰り道の主人とのやりとりが変わる。
// 「王の命令」（冷たいカルカデ）は、帰り道の売店で、2回目の選択ごとに違う形でかなう。最後に彼女が「二つ目の命令」を予告して、命令を後に残す。
// 体の動き：彼女が自分でひげの紐を耳にかける。長い坂を上り、上の段の女王の像の前で、像と同じに腕を組む。
//   「わたしも付けひげを着けてた」とは言わない。意味は、行為で見せる。
// 推理クイズを遊んでいれば、ヌールのノートの答えから一つ足す。カルナックを遊んでいれば、ハーゼムの一言。どの選択も正解にしない。
=== eg_luxor_date_hatshepsut ===
# scene
# title: 付けひげの命令
# when: count luxor_stories >= 1
# hint: ルクソールで観光の話を一つ終えたら
# on_done: count dates
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
# term: eg_term_hatshepsut
ハトシェプスト女王葬祭殿へは、長い坂を上っていく。
# speaker: narrator
# photo: eg_album_l069 # photo_caption: 籠いっぱいの、ファラオの付けひげ
坂の下には、土産物の店が並んでいた。いちばん手前の店先に、籠が一つ置いてある。
# speaker: narrator
籠の中には、紐の付いた、細く編んだ黒いひげが何本も入っていた。
# speaker: eg_luxor_beard_seller
ファラオのひげ、どうだい。着ければ、十秒で王さまになれるよ
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_luxor_date_hatshepsut_027
ひげ……？
# speaker: eg_luxor_beard_seller
# term: eg_term_false_beard
女王さまも着けてたんだ。上の段の像を見てきな。ちゃんと、あごに着けてるから
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_date_hatshepsut_028
売り込みが上手ですね
# speaker: eg_luxor_beard_seller
上の女王さまには、かなわないよ。自分を売り込む文を、壁いっぱいに彫らせた人だからね
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_date_hatshepsut_029
    ハーゼムさんなら、「着けたら、ルクソール一の王さまだ」って言いそう
}
# speaker: eg_luxor_beard_seller
まあ、外国の人は、買っても着けないけどね。着けたとしても、上に着く前に外しちまう
# speaker: narrator
# photo: eg_album_l070 # photo_caption: ひげと坂を見比べて、笑いかけた口もと
彼女は、籠のひげと長い坂を順番に見た。口もとが、もう笑いかけている。
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_date_hatshepsut_030
じゃあ、わたしがその初めての人になる。ひげを着けたまま上まで行って、着けたまま戻ってくるから
# speaker: eg_luxor_beard_seller
おもしろい。一本、貸してやるよ。……どうせ坂の途中で、返しに戻ってくるだろうけどね
{ romance_stage >= 3:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_luxor_date_hatshepsut_031
    言っちゃった。……止めないの？
- else:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_luxor_date_hatshepsut_032
    言っちゃった……。ほんとにやる？
}
* [「言ったんだから、やろう」 # option: first_wanted]
    # profile: bold
    # set: eg_luxor_beard_dare
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_luxor_date_hatshepsut_033
        そこで背中を押すんだ……。押されると、かえって照れちゃうんだけど
        # speaker: narrator
        # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳にかける
        そう言いながら、彼女はひげの紐を耳にかけた。ひげが少し曲がっている。
        # speaker: eg_luxor_beard_seller
        いいね！　曲がってるのが、かえって本物っぽい
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: eg_luxor_date_hatshepsut_034
        言ったね？　じゃあ、やる。言い出したのは、わたしだし
        # speaker: narrator
        # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳にかける
        彼女はひげの紐を自分で耳にかけ、あごの下で、きゅっと位置を直した。
    }
* [「着けて上るのはやめて、ひげは買おう」 # option: first_made]
    # profile: honest
    # money: -50
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_luxor_date_hatshepsut_035
        やめるの？　……言い出したのは、わたしなのに
        # speaker: heroine
        # emotion: worried
        # term: eg_term_pound
        五十ポンドのひげかあ。旅から帰ったら、どこに飾ろう
        # speaker: narrator
        # photo: eg_album_l072 # photo_caption: 五十ポンドで買ったひげ
        それでも彼女は、受け取ったひげを、そっとあごに当ててみた。
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_luxor_date_hatshepsut_036
        うん、それがいい。言ってはみたけど、上までずっと着けてるのは、ちょっと大変だもん
        # speaker: narrator
        彼女はひげを受け取って、鞄の口からのぞくように差しこんだ。
    }
    # speaker: eg_luxor_beard_seller
    買った人は、たいてい着けないんだよな。……まあ、いいさ
* [「本当に、やりたい？」 # option: first_ask]
    # profile: attentive
    # set: eg_luxor_beard_dare
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_luxor_date_hatshepsut_037
        そう聞かれると、迷っちゃう……。止めてくれるかと思ったのに
        # speaker: narrator
        # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳にかける
        そう言いながら、彼女はひげの紐を耳にかけた。一度言ったことは、引っこめないらしい。
        # speaker: narrator
        店の主人が「一人目だ」というように、指を一本立てて笑った。
    - else:
        # speaker: heroine
        # voice: eg_luxor_date_hatshepsut_038
        やりたい。……ひげを着けたまま、上まで行きたい
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: eg_luxor_date_hatshepsut_039
        言っちゃった
        # speaker: narrator
        # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳にかける
        彼女は自分でひげの紐を耳にかけた。店の主人が「一人目だ」というように、指を一本立てて笑った。
    }
-
# speaker: narrator
長いまっすぐな坂を上っていく。崖に照り返した日差しが、横からも当たる。
{ cond("flag eg_luxor_beard_dare"):
    # speaker: narrator
    すれ違う団体の何人かが、彼女のあごを二度見した。彼女はひげを押さえて、まっすぐ前を見て上っていく。
    # speaker: heroine
    # voice: eg_luxor_date_hatshepsut_040
    これ、編んだ毛のところがちくちくする。……でも、ここで外したら、言い出したわたしが格好悪いもん
- else:
    # speaker: narrator
    彼女は、買ったひげを手に持って上っていた。ときどきあごに当てては、また離している。
    # speaker: heroine
    # voice: eg_luxor_date_hatshepsut_041
    これ、編んだ毛のところがちくちくする。……女王さまのひげも、ちくちくしたのかな
}
# speaker: narrator
# photo: eg_album_l074 # photo_caption: 女王が自分を売り込んだ壁
中段の柱廊の壁に、人の姿と文字が、びっしり彫られていた。
# speaker: heroine
# emotion: teasing
# term: eg_term_amun
# voice: eg_luxor_date_hatshepsut_042
あれが、お店の人が言ってた売り込みの壁だね
# speaker: heroine
# emotion: teasing
お父さんに跡継ぎに選ばれて、そのうえ本当のお父さんは神さまだ、って書いてあるんだって
# speaker: heroine
# voice: eg_luxor_date_hatshepsut_043
人間のお父さんと、神さまのお父さん。念には念を入れたんだね
# speaker: narrator
いちばん上の段まで上ると、柱の前に女王の像が並んでいた。腕を胸の前で組み、あごの先に細く長いひげを着けている。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_luxor_date_hatshepsut_044
ほんとだ。ひげ、着けてる
{ cond("flag eg_luxor_beard_dare"):
    # speaker: narrator
    # photo: eg_album_l075 # photo_caption: 像と同じように、腕を組む
    彼女は、ひげを着けたまま、像と同じように腕を組んだ。
- else:
    # speaker: narrator
    # photo: eg_album_l075 # photo_caption: 像と同じように、腕を組む
    彼女は、像と同じように腕を組み、手の中のひげを、そっとあごに当てた。
}
# speaker: narrator
# photo: eg_album_l076 # photo_caption: 自分のあごをつまむ、年配の女の人
通りかかった年配の女の人が、それを見て、声を出して笑った。それから自分のあごを指でつまんで、大きくうなずいてみせた。
{ cond("done eg_luxor_special_c_hatshepsut"):
    # speaker: narrator
    {heroine_name}は腕を組んだまま、まん中の桃色の門を見た。
    # speaker: heroine
    # emotion: teasing
    ヌールちゃんなら、ノートに「絵では、ひげ」って書くね。……今日のわたしは、字では何て書かれるんだろう
}
# speaker: heroine
# emotion: teasing
# local_word: eg_cairo_word_karkade
# voice: eg_luxor_date_hatshepsut_046
# term: eg_term_karkade
……こほん。王の命令です。帰りに、冷たいカルカデを飲みます
# speaker: narrator
# photo: eg_album_l078 # photo_caption: 腕を組んで「王の命令です」
言ってから、彼女は腕をほどいた。耳が少し赤くなっている。
# speaker: heroine
# voice: eg_luxor_date_hatshepsut_047
ねえ。今の命令、ひげを外して、もう一回言ったほうがいい？
* [「ひげのままでいい」 # option: second_decide]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_luxor_date_hatshepsut_048
        それだと、ずっとひげに言わせることになっちゃう。……言いたいことを、ひげのせいにしてるみたい
        # speaker: narrator
        そう言いながらも、彼女はひげを外さなかった。
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_hatshepsut_049
        じゃあ、今日は一日、王さまでいる。命令がどんどん増えても、知らないよ
    }
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、土産物屋の主人が、彼女のあごを見て、両手を空へ突き上げた。
        # speaker: eg_luxor_beard_seller
        着けたまま戻ってきた！　……外国の人では、初めてだ
        # speaker: eg_luxor_beard_seller
        返さなくていいよ。その顔で町を歩いてもらうほうが、うちの売り込みになる
    - else:
        # speaker: narrator
        彼女は、手に持っていたひげの紐を、ようやく耳にかけた。
        # speaker: narrator
        坂の下に戻ると、土産物屋の主人が、彼女のひげを見て目を丸くした。
        # speaker: eg_luxor_beard_seller
        買った人が、本当に着けて下りてきた。……こんなのは初めてだ
    }
    # speaker: narrator
    # photo: eg_album_l080 # photo_caption: ひげの先が、グラスに浸かった
    角の売店で、冷たいカルカデを二つ買った。彼女はひげを着けたまま飲もうとして、ひげの先をグラスに浸してしまった。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_luxor_date_hatshepsut_050
    ……王さまって、不便だね
* [「ひげなしで聞きたい」 # option: second_unknown]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: eg_luxor_date_hatshepsut_051
        ……今それ言われると、言いにくいな
        # speaker: narrator
        # photo: eg_album_l081 # photo_caption: ひげを手の中に握って
        彼女はひげをあごから離して、手の中に握った。
        # speaker: heroine
        # voice: eg_luxor_date_hatshepsut_052
        冷たいカルカデ、飲みたい。……声は小さいけど、ひげなしで言ったよ
    - else:
        # speaker: narrator
        # photo: eg_album_l081 # photo_caption: ひげを手の中に握って
        彼女はひげをあごから離して、手の中に握った。
        # speaker: heroine
        # emotion: smile
        # voice: eg_luxor_date_hatshepsut_053
        冷たいカルカデ、飲みたい。……あなたと
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: eg_luxor_date_hatshepsut_054
        ひげなしで言ったら、最後の一言が勝手に付いちゃった
    }
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、店の主人は、彼女のあごを見るなりにやりとした。手のひらを上にして、差し出してくる。
        # speaker: eg_luxor_beard_seller
        上で外したな。ひげは返してもらうよ
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_hatshepsut_055
        はい。言い出したのは、わたしですから
        # speaker: narrator
        # photo: eg_album_l082 # photo_caption: 指を二本立てて、カルカデを頼む
        ひげを返すと、彼女は角の売店の前に立ち、自分から指を二本立てて、冷たいカルカデを頼んだ。
    - else:
        # speaker: narrator
        # photo: eg_album_l082 # photo_caption: 指を二本立てて、カルカデを頼む
        坂の下の角の売店で、彼女は自分から指を二本立てて、冷たいカルカデを頼んだ。
    }
* [「僕にも、何か命令して」 # option: second_doubt]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_luxor_date_hatshepsut_056
        命令されたいの？　……変なの。じゃあ、帰りの坂は、あなたがこのひげを着けて
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: eg_luxor_date_hatshepsut_057
        じゃあ、命令。帰りの坂は、あなたがこのひげを着けて。……わたしは後ろから見てるから
    }
    # speaker: narrator
    彼女は、そのひげの紐を、こちらの耳にかけてくれた。
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、店の主人は、こちらのあごを指さして、しばらく考えこんだ。
        # speaker: eg_luxor_beard_seller
        着けたまま戻ってはきた。……でも、着けてる人が替わってる。こういうときは、どうなるんだ
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: eg_luxor_date_hatshepsut_058
        王さまの命令で、家来が着けたんです。だから、王さまが着けたのと同じですよね
        # speaker: eg_luxor_beard_seller
        ……口のうまい王さまだ。そのまま家来に着けさせて、町を歩いてくれ。うちの売り込みになる
    - else:
        # speaker: narrator
        坂の下に戻ると、店の主人は、こちらのあごを見て、腹を抱えて笑った。
        # speaker: eg_luxor_beard_seller
        女の人が買ったひげを、男の人が着けて下りてくるとはね
    }
    # speaker: narrator
    角の売店で、彼女は冷たいカルカデを二つ頼んだ。一つを、ひげを着けたこちらの前に置く。家来の分らしい。
-
{ romance_stage >= 3:
    # speaker: narrator
    # photo: eg_album_l085 # photo_caption: 冷たいグラスを手に、葬祭殿を振り返る
    # term: eg_term_mortuary_temple
    冷たいグラスを手に、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_date_hatshepsut_059
    王の命令、一つ目はかなったね。……二つ目は、まだ考えてない
    # speaker: heroine
    # emotion: smile
    次は、ひげなしでも言えるような命令にする
- else:
    # speaker: narrator
    # photo: eg_album_l085 # photo_caption: 冷たいグラスを手に、葬祭殿を振り返る
    # term: eg_term_mortuary_temple
    冷たいグラスを手に、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_date_hatshepsut_060
    王の命令、一つ目はかなったね。……二つ目は、何にしようかな
}
-> END
