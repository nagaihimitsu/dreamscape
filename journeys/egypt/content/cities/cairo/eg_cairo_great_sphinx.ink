INCLUDE modules.ink
-> DONE

// 大スフィンクスの場所のファイル（2026-12-07 に作り直した：remake_20261207/DESIGN.md 6章「大スフィンクス」・7章「スフィンクスとのなぞなぞ対決」、SCENE_PLAN.md 7章・8章）。
// 案内（ハーゼムの盛りすぎる案内を、彼女が見抜く）→ 本筋（ラシードが「スフィンクスに代わって」三つ問う）
// → 寄り道（台地の下の町のパピルスの店のシャイマー、+1）→ 入口の向かいのパン屋の看板（+2）。
// 物語の芯：手紙の最後の行は、ナビーラが四十年前にラシードに出したなぞなぞ。答え「アエーシ」（パン。もとは「暮らし・命」の言葉）が、
// 手紙の三度目の読みに欠かせない（# on_done: clue eg_clue_cairo_aish）。
// スフィンクスがなぞを出すのはギリシアの言い伝え（テーバイのスフィンクス）で、ギザの大スフィンクスの話ではない、とラシード自身が最初に言う。
// スフィンクスの足もとまで近づけるかは未確認（カイロ README）なので、見物の台から石板が見える、までにした。

::: observation cairo_great_sphinx
name: 大スフィンクス
description: ギザの台地の東の端に横たわる像。収集家のラシードが、スフィンクスに代わって、ナビーラのなぞを問う。
image_asset: eg_img_cairo_great_sphinx
clues: eg_obs_cairo_great_sphinx_nose eg_obs_cairo_great_sphinx_beard eg_obs_cairo_great_sphinx_erosion eg_obs_cairo_great_sphinx_khafre_casing eg_clue_cairo_aish
:::

::: clue eg_obs_cairo_great_sphinx_nose
observation: cairo_great_sphinx
kind: hotspot
title: 欠けた鼻
description: スフィンクスの顔には鼻がない。鼻の付け根と鼻の下に、棒かのみを打ち込んだ跡が残る。わざと壊されたらしい。
:::

::: clue eg_obs_cairo_great_sphinx_erosion
observation: cairo_great_sphinx
kind: hotspot
title: 削れた首と胴
description: 頭は固い石の層から彫られて形が残ったが、胴の中ほどはまわりより柔らかい石なので、風と砂で大きく削れた。同じ一つの岩でも、層ごとに傷み方が違う。
:::

::: clue eg_obs_cairo_great_sphinx_khafre_casing
observation: cairo_great_sphinx
kind: hotspot
title: 頂上の白い化粧石
description: 後ろのカフラー王のピラミッドは、上の三分の一ほどに、表面を覆っていた化粧石が残る。下の化粧石がいつ剥がされたかは分かっていない。
:::

::: clue eg_clue_cairo_aish
observation: cairo_great_sphinx
kind: document
title: 手紙の最後のなぞ
description: 「毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの」。答えは、アエーシ。エジプトでパンのこと。もとは「暮らし・命」の言葉。――大スフィンクスの前で、ラシードに問われた。ナビーラが四十年前に彼に出して、彼が解けなかったなぞ。
:::

::: clue eg_obs_cairo_great_sphinx_beard
observation: cairo_great_sphinx
kind: hotspot
title: ひげのないあご
description: あごの下には、もとはひげが付いていた。前脚の間で見つかったひげのかけらの一部は、いまロンドンの大英博物館にある。
:::

// 観光案内。ハーゼムが「カイロ一の案内人」として、盛りすぎる案内をする。彼女は、一つを見抜き、一つは本筋まで持ち越す。
// 事実：第18王朝にスフィンクスは地平線のホルス（ホルエムアケト）と見なされた（観光・考古省）。頭と胴の傷み方の違いは観察（eg_obs_cairo_great_sphinx_erosion）に任せる。
// ハーゼムの「鼻はナポレオンの大砲で」は俗説のまま言わせ、ここでは正さない（本筋の第1問の入口。答えは言わない）。
// 「この見物の台を見つけたのはぼく」は、彼女が看板で見抜く（作り話の笑い。事実としては言わない）。
=== eg_cairo_great_sphinx_guide ===
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
ギザの台地の東の端。観光バスが何台も並び、乾いた風が、砂を細かく巻き上げていた。
# speaker: narrator
# photo: eg_album_c037 # photo_caption: 顔、こっちを見てるみたい
柵の向こうに、スフィンクスが横たわっている。後ろには、カフラー王のピラミッドがそびえていた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_great_sphinx_guide_001
わ……。顔、こっちを見てるみたい
# speaker: eg_hazem
見てるんだよ。顔は東。毎朝、ナイルの向こうから上る太陽を待ってる
# speaker: narrator
# photo: eg_album_c038 # photo_caption: 字の太くなった名刺
ハーゼムは、いつの間にか横に立っていた。今日の名刺を、もう差し出している。「カイロ一の」の字が、前のより太い。
# speaker: eg_hazem
# term: eg_term_horus
昔の王さまの時代には、太陽の神さまだと思われてた。地平線のホルス。地平線から上る、太陽の神さま
# speaker: heroine
# emotion: smile
# voice: eg_cairo_great_sphinx_guide_007
……今のは、ちゃんとした案内っぽかった
# speaker: eg_hazem
# photo: eg_album_c039 # photo_caption: 鼻はナポレオンの大砲？
ぜんぶ、ちゃんとした案内だよ。……鼻がないだろ？　あれは、ナポレオンの兵隊が、大砲で撃ち落としたんだ
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_great_sphinx_guide_008
大砲で……ほんとに？
# speaker: eg_hazem
ほんと。カイロじゅうの案内人が、そう言ってる
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_great_sphinx_guide_009
みんなが言ってると、ほんとになるの？
# speaker: eg_hazem
カイロでは、なる
# speaker: narrator
ハーゼムは見物の台の柵に手をかけて、胸を張った。
# speaker: eg_hazem
それから、この台。スフィンクスとピラミッドが一枚に入る、カイロ一の写真の場所だ。ぼくが見つけた
# speaker: narrator
{heroine_name}は黙って、ハーゼムの肩の後ろを指さした。
# speaker: narrator
# photo: eg_album_c040 # photo_caption: 看板が、ぼくのまねをした
柵に、大きな看板が付いていた。カメラの絵と、矢印と、何か国語もの「写真の場所」。
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_great_sphinx_guide_010
……見つけたの、ハーゼムさんだけじゃないみたい
# speaker: eg_hazem
看板が、ぼくのまねをしたんだ
# speaker: narrator
風がまた砂を運んできて、{heroine_name}は帽子を押さえた。
# speaker: narrator
# photo: eg_album_c041 # photo_caption: ここからでは、読めない
スフィンクスの首から胴のあたりは、顔よりもずっと荒れて見える。前脚の間には、石板が一枚立っていた。ここからでは、字までは読めない。
# speaker: narrator
ハーゼムの目が、ときどき、観光客の人ごみを端から端まで確かめていた。帳面を抱えた、きちんとした髪の男を探すように。
->->

// ───── 本筋。1本の流れ（「::: quiz」の欄でクイズ）。設計 7章。
// 1 冒頭：見物の台の前の砂の上に、ラシードが立っている（歩いて来た。靴が白い）。「スフィンクスがなぞを出すのはギリシアの話だ。本物は黙っておられる。
//   だから、代わりにわたしが問う」。ギリシアのなぞ（テーバイのスフィンクスが足の数を問い、オイディプスが「人」と答えた）は、彼の口から一度だけ【伝説：ギリシアの話】。
//   出典：Wikipedia「Sphinx」（https://en.wikipedia.org/wiki/Sphinx、2026-11-30 に確認。アポロドーロス『ビブリオテーケー』3.5.8 による）。クイズには使わない。
// 2 第1問（鼻）：案内でハーゼムが言った「ナポレオンの大砲」を、ラシードが問いにする。第2問（碑文の石）：扉の上の石の使い回し。「借りてきた石に、夢を書いた」。
// 3 第3問：ナビーラのなぞ。答えると、四十年前に出されて解けなかったなぞだと明かす（「あの人は、答えを教えずに逝った。……パンか。毎朝食べていたのにな」）。
//   笑いと、少しの静けさ。毎朝のパンを見ていれば、彼女が「目の印のパン」と言い、ラシードが「舟の目か」と首をかしげる（言い切らない）。
// 4 ハーゼムは、人ごみに帳面の男を見つけて逃げる。
// 5 主人公の3択はどれも正解にしない。# rel: は別々の軸に1つずつ。
// クイズの結果がどうでも話は進み、答えは手がかり帳に入る（頭の # on_done: clue）。
=== eg_cairo_main_great_sphinx_battle ===
# scene
# title: スフィンクスに代わって
# when: flag eg_letter_read_1
# on_done: count cairo_stories
# on_done: clue eg_clue_cairo_aish
# person: eg_rashid
# person: eg_hazem
# observe: cairo_great_sphinx
-> eg_cairo_great_sphinx_guide ->
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
見物の台の階段を下りた所、柵の手前の砂の上に、白い口ひげの老人が立っていた。
{ cond("city luxor"):
    # speaker: narrator
    背広の肩に、うっすら砂。杖の先も靴も、膝のあたりまで白い。右の足首には、まだ白い布が巻いてある。
- else:
    # speaker: narrator
    # photo: eg_album_c042 # photo_caption: 膝まで白い靴
    背広の肩に、うっすら砂。靴は、膝のあたりまで白い。
}
# speaker: eg_hazem
ラシードさん……まさか、ダウンタウンから歩いて
# speaker: eg_rashid
# introduce: eg_rashid
タクシーは、百五十と言った。正しい値段は百だ。……途中で、少し後悔した
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_main_great_sphinx_battle_007
少し、なんですね
# speaker: eg_rashid
来たな。約束どおり、スフィンクスの前だ
# speaker: eg_rashid
先に言っておく。スフィンクスが旅人になぞを出すのは、ギリシアの言い伝えだ
# speaker: eg_rashid
テーバイのスフィンクスが、足の数を問うた。答えたのは、オイディプスという男だ
// 写真（eg_album_c043）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: eg_rashid
    ギザのこの方は、なぞなど出さない。本物は、黙っておられる。……だから、代わりに、わたしが問う
- else:
    # speaker: eg_rashid
    # photo: eg_album_c043 # photo_caption: 本物は、黙っておられる
    ギザのこの方は、なぞなど出さない。本物は、黙っておられる。……だから、代わりに、わたしが問う
}
# speaker: heroine
# emotion: serious
# voice: eg_cairo_main_great_sphinx_battle_008
……はい
# speaker: eg_rashid
三つだ。最初の二つは、この方の話。最後の一つが、ナビーラのなぞだ。あの人の問いは、いつも最後に来る
# speaker: eg_rashid
一つ目。さっき、そこの案内人が、鼻はナポレオンの大砲だと言っていたな
# speaker: eg_hazem
……聞こえてた？
# speaker: eg_rashid
カイロじゅうの案内人が、そう言う。だから、聞こえる

::: quiz eg_cairo_great_sphinx_nose
difficulty: hard
question: 「スフィンクスの鼻は、ナポレオンの兵が大砲で撃ち落とした、とカイロじゅうの案内人が言う」とラシードが言います。証拠は何を示しているでしょう？
answer: フランス人が来た直後の地震で、鼻が落ちた。
answer: フランス人が鼻を取り外し、調べるためにパリへ持っていった。
answer: ナポレオンが来る前の1737年の絵に、すでに鼻がない。
correct: 3
hint: ナポレオンがエジプトに来たのは1798年。鼻がいつなくなったかは、どんな物で確かめられる？
right: ナポレオンが来る60年ほど前、1737年のノルデンの絵で、もう鼻はありません。顔には、鼻の付け根と鼻の下に棒かのみを打ち込んだ跡があり、わざとこじり取られたと考えられています。15世紀の歴史家マクリーズィーは、1378年にスーフィーのサーイム・アッ＝ダフルが偶像として顔を壊したと書きました（ほかの時代とする書き手もいます）。
wrong: 地震でも、フランスが持ち去ったのでもありません。ナポレオンが来る前、1737年のノルデンの絵で、もう鼻はありませんでした。顔には、のみを打ち込んだような跡が残っています。
:::

# background: eg_bg_cairo_great_sphinx
// 写真は、ルクソールより前に来た道（eg_album_c044）とルクソールの後に来た道（杖。eg_album_c044b）で分ける。行の文は同じ。
{ quiz_correct:
    { cond("city luxor"):
        # speaker: eg_rashid
        # photo: eg_album_c044b # photo_caption: 鼻の跡は、のみ
        そう。ナポレオンが来る六十年ほど前の絵で、もう鼻はない。顔には、のみの跡がある
    - else:
        # speaker: eg_rashid
        # photo: eg_album_c044 # photo_caption: 鼻の跡は、のみ
        そう。ナポレオンが来る六十年ほど前の絵で、もう鼻はない。顔には、のみの跡がある
    }
- else:
    { cond("city luxor"):
        # speaker: eg_rashid
        # photo: eg_album_c044b # photo_caption: 鼻の跡は、のみ
        地震でも、パリへの持ち出しでもない。ナポレオンより前の絵で、もう鼻はない。顔には、のみの跡が残っている
    - else:
        # speaker: eg_rashid
        # photo: eg_album_c044 # photo_caption: 鼻の跡は、のみ
        地震でも、パリへの持ち出しでもない。ナポレオンより前の絵で、もう鼻はない。顔には、のみの跡が残っている
    }
}
# speaker: eg_hazem
でも、大砲のほうが、話としては……
# speaker: eg_rashid
話としては、上等だ。値段としては、間違っている
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_main_great_sphinx_battle_009
みんなが言ってても、ほんとにはならないね
# speaker: eg_hazem
……カイロ以外では、ね
# speaker: eg_rashid
二つ目。この方の前脚の間に、石板が立っている。王子が見た夢が彫ってあるから、夢の碑文と呼ばれる
# speaker: eg_rashid
# term: eg_term_dream_stele
だが、あの石には、夢を書かれる前に、別の仕事があった

::: quiz eg_cairo_great_sphinx_stele_reused
difficulty: medium
question: 「スフィンクスの前脚の間の石板には、王子の夢が彫ってある。だが、それよりずっと前、あの石には別の仕事があった」とラシードが言います。人はその下を歩き、石の裏には、かつて何かが回っていた穴があります。あの石は何だったのでしょう？
answer: 近くにあるカフラー王の神殿の、扉の上の石。
answer: ピラミッドで働く人たちが食事をした広間の、屋根の石。
answer: 道ばたに立ち、旅人に道を示した背の高い石。
correct: 1
hint: 裏の穴の中で回っていたのは、何だろう。人がその下をくぐった、という話と合わせて考える。
right: 石板の裏の、扉の軸を受ける穴が、カフラー王の葬祭殿の入口の敷居の穴と合います。もとはその神殿の入口のまぐさ石（扉の上に渡す石）でした。夢のお告げは、千年以上前の王の神殿の扉の石に彫られたのです。
wrong: 屋根の石でも、道しるべでもありません。裏の扉の軸受けの穴がカフラー王の葬祭殿の敷居の穴と合うので、その神殿の入口のまぐさ石（扉の上に渡す石）を使い回したものと分かりました。
:::

# background: eg_bg_cairo_great_sphinx
// 写真は、ルクソールより前に来た道（eg_album_c045・c046）とルクソールの後に来た道（杖。eg_album_c045b・c046b）で分ける。行の文は同じ。
{ quiz_correct:
    # speaker: eg_rashid
    そう。扉の上の石だった
    { cond("city luxor"):
        # speaker: heroine
        # emotion: surprised
        # photo: eg_album_c045b # photo_caption: 借りてきた石に、夢
        # voice: eg_cairo_main_great_sphinx_battle_010
        借りてきた石に、夢を書いたんだ
    - else:
        # speaker: heroine
        # emotion: surprised
        # photo: eg_album_c045 # photo_caption: 借りてきた石に、夢
        # voice: eg_cairo_main_great_sphinx_battle_010
        借りてきた石に、夢を書いたんだ
    }
- else:
    # speaker: eg_rashid
    扉の上の石だった。裏の穴が、古い王の神殿の敷居の穴と合う
    { cond("city luxor"):
        # speaker: heroine
        # emotion: surprised
        # photo: eg_album_c045b # photo_caption: 借りてきた石に、夢
        # voice: eg_cairo_main_great_sphinx_battle_011
        じゃあ、借りてきた石に、夢を書いたの？
    - else:
        # speaker: heroine
        # emotion: surprised
        # photo: eg_album_c045 # photo_caption: 借りてきた石に、夢
        # voice: eg_cairo_main_great_sphinx_battle_011
        じゃあ、借りてきた石に、夢を書いたの？
    }
}
# speaker: eg_rashid
扉だったものに、夢を書いた。……使い回しは、悪いことではない。いい石なら、なおさらだ
{ cond("city luxor"):
    # speaker: narrator
    # photo: eg_album_c046b # photo_caption: 角のやわらかい紙
    ラシードは、ポケットから小さな紙を出した。何度も折りたたんで、角がやわらかくなっている。開いても、すぐには読まなかった。
- else:
    # speaker: narrator
    # photo: eg_album_c046 # photo_caption: 角のやわらかい紙
    ラシードは、ポケットから小さな紙を出した。何度も折りたたんで、角がやわらかくなっている。開いても、すぐには読まなかった。
}
# speaker: eg_rashid
三つ目。……四十年前、あの人の工房で、わたしが舟を一艘、値切ろうとしたときだ
# speaker: eg_rashid
あの人は、一ポンドも引かなかった。代わりに、このなぞを出した。「解けたら、値引きしてあげる」と
# speaker: eg_rashid
わたしは、解けなかった。あの人は、答えを教えずに逝った
# speaker: narrator
手紙のにじんだ最後の行と、同じ形の字が、紙に書いてあった。ラシードは、それを声に出して読んだ。
# speaker: eg_rashid
毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの

::: quiz eg_cairo_great_sphinx_aish
difficulty: medium
question: ラシードが、ナビーラの手紙の最後の行のなぞを読みます。「毎朝生まれ、毎朝食べられ、それでも毎朝帰ってくる。名を呼べば、命と答えるもの」。エジプトの朝の食卓に出る三つのうち、名を呼べば「命」と答えるのはどれでしょう？
answer: アエーシ。平たく丸いパン。
answer: フール。豆を煮た料理。
answer: シャイ。お茶。
correct: 1
hint: アラビア語で「生きる」は「アーシュ」。三つの名前のうち、その音にいちばん近いのは？
right: エジプトでパンは「アエーシ（عيش）」。アラビア語の「暮らし・命（アイシュ）」から来た言葉で、人がパンに頼って生きてきたから意味が移った、と辞書は説明します（「おそらく」という書き方です）。毎朝焼かれ、毎朝食べられ、次の朝また焼かれる。名を呼べば、命。今のアエーシ・バラディは、古代エジプトの人々が焼いた平たく丸いパンの今の姿だとも言われます。
wrong: 豆もお茶も毎朝の食卓に出ますが、名を呼んで「命」と答えるのはパンでした。エジプトでパンは「アエーシ」。アラビア語の「暮らし・命」から来た言葉です。
:::

# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_rashid
    ……アエーシ
    # speaker: narrator
    ラシードは、その言葉をもう一度、口の中で言った。
- else:
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_great_sphinx_battle_012
    ……アエーシ、なんだ。パンのこと。名前が、命
    # speaker: narrator
    ラシードは、紙から目を上げなかった。
}
# speaker: eg_rashid
パンか
# speaker: eg_rashid
……毎朝、食べていたのにな
// 写真は、ルクソールより前に来た道（eg_album_c047）とルクソールの後に来た道（杖。eg_album_c047b）で分ける。行の文は同じ。
{ cond("city luxor"):
    # speaker: narrator
    # photo: eg_album_c047b # photo_caption: 毎朝、食べていたのにな
    口ひげの下から、短い笑いが漏れた。一度、二度。それから、ラシードは笑うのをやめて、スフィンクスの方を向いた。
- else:
    # speaker: narrator
    # photo: eg_album_c047 # photo_caption: 毎朝、食べていたのにな
    口ひげの下から、短い笑いが漏れた。一度、二度。それから、ラシードは笑うのをやめて、スフィンクスの方を向いた。
}
# speaker: narrator
# pause: 800
風が、砂を運んでいった。
# speaker: eg_rashid
四十年、毎朝、答えを食べていた。……あの人は、わたしが朝食をとるたびに、笑っていたのだろう
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_main_great_sphinx_battle_013
    わたしも、毎朝、宿で食べてます。……舳先に、目の印が押してあるパン
    # speaker: eg_rashid
    目の印？
    # speaker: narrator
    ラシードの眉が、少し寄った。
    # speaker: eg_rashid
    ナビーラの工房の舟は、舳先に目を入れる。道を間違えないように、と。……それを、パンに？
    // 写真（eg_album_c048）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
    { cond("city luxor"):
        # speaker: narrator
        ラシードはそれ以上は言わず、紙を、元の折り目どおりにたたんだ。
    - else:
        # speaker: narrator
        # photo: eg_album_c048 # photo_caption: 目の印のパン？
        ラシードはそれ以上は言わず、紙を、元の折り目どおりにたたんだ。
    }
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_main_great_sphinx_battle_014
    明日の朝のパン、なんだか、ちゃんと味わわなきゃって気がしてきた
}
{
- quiz_score == 3:
    # speaker: eg_rashid
    三つとも。……わたしが四十年かかったのを、ひと息で
- quiz_score == 2:
    # speaker: eg_rashid
    二つ。わたしよりは、だいぶ上等だ。わたしは、最後の一つに四十年かかった
- else:
    # speaker: eg_rashid
    一つか。かまわない。わたしなど、四十年で、ゼロだ
}
# speaker: eg_hazem
待って。パン？　ばあちゃんの金が、パン？　どういうこと？
# speaker: eg_rashid
なぞの答えは、答えだ。手紙の続きを読むのは、君たちだ
# speaker: narrator
そのとき、ハーゼムの顔色が変わった。階段の上の人ごみの中に、きちんと分けた髪と、わきに抱えた分厚い帳面が見えた。
# speaker: eg_hazem
用事！　用事を思い出した！
// 写真（eg_album_c049）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: narrator
    ハーゼムは、団体の帽子の波にまぎれて、見えなくなった。ラシードは、それを見送りもしなかった。
- else:
    # speaker: narrator
    # photo: eg_album_c049 # photo_caption: 用事を思い出した！
    ハーゼムは、団体の帽子の波にまぎれて、見えなくなった。ラシードは、それを見送りもしなかった。
}
# speaker: eg_rashid
あれも、四十年後には、なぞが解けるかもしれん。……わたしよりは、早く
// 写真（eg_album_c050）は杖のない絵なので、ルクソールより前に来た道だけに付ける。行の文は両方同じ。
{ cond("city luxor"):
    # speaker: narrator
    # leave: enemy
    ラシードは軽く帽子に手をやり、砂の上を、また歩いて帰っていった。
- else:
    # speaker: narrator
    # leave: enemy
    # photo: eg_album_c050 # photo_caption: 砂の上を、また歩いて
    ラシードは軽く帽子に手をやり、砂の上を、また歩いて帰っていった。
}
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_main_great_sphinx_battle_015
……ねえ。毎朝食べてたものが、なぞの答えだったんだね
* [「明日の朝、パン屋さんに聞いてみる？」 # option: ask_said]
    # rel: trust +1
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_main_great_sphinx_battle_016
    うん。……でも、聞いても、たぶん「焼きたては、熱いうちに」しか言わないよ、あの人
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_main_great_sphinx_battle_017
    だから、先に、パンをちゃんと見る
* [「四十年も、なぞを持ってたんだね」 # option: forty_years]
    # rel: affection +1
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_main_great_sphinx_battle_018
    うん。……解けなくても、捨てなかったんだよね。あの紙、角がやわらかくなってた
    # speaker: heroine
    # voice: eg_cairo_main_great_sphinx_battle_019
    わたしも、解けないまま大事にしたいもの、あるかも
* [黙って、スフィンクスの顔を見る # option: look_at_sphinx]
    # rel: spark +1
    # speaker: narrator
    柵の向こうで、スフィンクスは、さっきと同じ顔をしていた。黙っている。
    # speaker: narrator
    {heroine_name}も何も言わずに、同じ所を見た。肩が触れそうで、触れない距離のまま。
    # speaker: heroine
    # voice: eg_cairo_main_great_sphinx_battle_020
    本物は、黙っておられる。……ほんとだね
-
# speaker: narrator
# photo: eg_album_c052 # photo_caption: 帆の結び目をなぞる
{heroine_name}は、バッグの舟を出して、帆の結び目を指でなぞった。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_main_great_sphinx_battle_022
行こっか。……帰りは、少し歩きたいな。ラシードさんみたいに歩いたら、道の値段、分かるかも
-> observe ->
-> END

// ───── 寄り道（本筋の後、+1）。台地の下の町のパピルスの店。設計 6章 eg_cairo_sphinx_papyrus。出典は scenes/catalog.json（文化 S52・S55）。
// シャイマーは店主に「古代と同じ紙」と言わされている。英語の3択のどれでも、一度絶えて1962年に作り直された紙だと分かる（言い方と、分かり方が違う）。
// 正誤はない。名前のカルトゥーシュ（eg_cairo_cartouche。エピローグで彼女が宿の部屋に飾る：単位1）を買うかは、その後の日本語の選択。
// 払えないときは、買う選択肢を出さずに話を閉じる（cond("money >= 400") で先に分ける）。値段 400 は【仮定】（設計 6章）。
=== eg_cairo_sphinx_papyrus ===
# scene
# title: 取り戻された紙
# at: scene eg_cairo_main_great_sphinx_battle
# priority: +1
# person: eg_shaimaa
# background: default_scene
# speaker: narrator
台地を下りた町の通りに、パピルスの店が何軒も並んでいた。
# speaker: narrator
# photo: eg_album_c053 # photo_caption: 緑の茎を切る手
一軒の店先で、若い女性が作業台に向かっている。緑の茎を、刃物で薄く切り分けていた。
# speaker: eg_shaimaa
# unnamed
いらっしゃい。見ていって。……古代と同じ紙です
# speaker: narrator
言い終わるとき、女性は一度だけ、店の奥をちらりと見た。
* [古代の紙と、同じなんですか。 # option: same_as_ancient]
    # rel: trust +1
    # speaker: narrator
    # photo: eg_album_c054 # photo_caption: 店主には、内緒ね
    女性の手が止まった。刃物を置いて、声を落とす。
    # speaker: eg_shaimaa
    # cutin: name
    シャイマーです。……作り方は同じ。でも、ずっと続いてきたわけじゃないの
    # speaker: eg_shaimaa
    安い紙に押されて、エジプトでは一度、作る人がいなくなった。二百年以上前にね
    # speaker: eg_shaimaa
    それを1962年に、ハッサン・ラガブっていう技師が作り直したの。フランスに渡っていた株を使って
    # speaker: eg_shaimaa
    だから、これはね、取り戻された紙なの
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_sphinx_papyrus_001
    取り戻された……。受け継がれた、じゃなくて
    # speaker: eg_shaimaa
    そう。わたしは、そっちのほうが好き。……店主には、内緒ね
* [作り方を見せてもらえますか。 # option: show_us]
    # rel: affection +1
    # speaker: eg_shaimaa
    # cutin: name
    もちろん。シャイマーです。ほら、手を出して
    # speaker: narrator
    薄く切った芯を縦に並べ、その上に、横向きにもう一層。
    # speaker: narrator
    # photo: eg_album_c055 # photo_caption: 叩くと、一枚になる
    シャイマーは{heroine_name}の手を取って、重ねた芯の上を、軽く叩かせた。
    # speaker: eg_shaimaa
    湿っているうちに叩くと、一枚になるの。あとは押して、乾かして、磨くだけ
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_sphinx_papyrus_002
    わ、本当に一枚になってく。……これ、ずっとこうやって作ってきたんですか
    # speaker: narrator
    シャイマーの手が止まった。声が、少し低くなる。
    # speaker: eg_shaimaa
    ずっと、じゃないの。エジプトでは一度、作る人がいなくなった。1962年に、一人の技師が作り直したの
    # speaker: eg_shaimaa
    だから、これは取り戻された紙。……店主には、古代と同じって言えって言われてるけど
* [見ているだけにします。 # option: just_watch]
    # speaker: narrator
    女性は肩の力を抜いて、作業に戻った。売り込みの言葉は、もう出てこなかった。
    # speaker: narrator
    しばらくして、店の奥から男の声がした。
    # speaker: eg_cairo_papyrus_owner
    シャイマー！ 古代と同じ紙だと、ちゃんと言ったか
    # speaker: eg_shaimaa
    # cutin: name
    # photo: eg_album_c056 # photo_caption: さっき、一回
    言ったよ！ ……さっき、一回
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_sphinx_papyrus_003
    一回は、言ってましたね
    # speaker: eg_shaimaa
    一回でいいの。本当のことは、見ててくれる人にだけ言うことにしてる
    # speaker: eg_shaimaa
    これはね、一度なくなって、1962年に取り戻された紙。……見ててくれた、お礼
-
# speaker: eg_shaimaa
名前、書いていかない？ カルトゥーシュ。王さまの名前を囲む輪
# speaker: eg_shaimaa
悪いものから名前を守る輪だった、って言われてる
# speaker: eg_shaimaa
カルトゥーシュって呼んだのは、フランスの兵隊。鉄砲の弾の紙の包みに、形が似てたからって
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_sphinx_papyrus_004
守りの輪なのに、弾の包みの名前……。ちょっと、ひどくない？
# speaker: eg_shaimaa
ひどいでしょ。でも、その名前のまま、世界中に通じちゃった
{ cond("money >= 400"):
    -> offer
- else:
    -> short
}

= offer
# speaker: heroine
# emotion: smile
# voice: eg_cairo_sphinx_papyrus_005
名前を、守ってもらう輪か。……ちょっと、いいね
* [「二人分、お願いしよう」 # option: buy_cartouche]
    # money: -400
    # item: eg_cairo_cartouche
    -> written
* [「どうしたい？」と彼女に聞く # option: ask_her_cartouche]
    # money: -400
    # item: eg_cairo_cartouche
    # rel: trust +1
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_sphinx_papyrus_006
    わたし？ ……書いてもらいたい。頼むのは、わたしからね
    # speaker: heroine
    # voice: eg_cairo_sphinx_papyrus_007
    シャイマーさん。二人の名前、一つずつ、お願いします
    -> written
* [「今日は、見せてもらうだけにしよう」 # option: no_cartouche]
    # speaker: heroine
    # voice: eg_cairo_sphinx_papyrus_008
    うん。いい話、聞けたしね
    -> farewell

= written
# speaker: narrator
# item_show: eg_cairo_cartouche
シャイマーは乾いた一枚に、細い筆で字を二つ置いた。片方に{player_name}、もう片方に{heroine_name}。
# speaker: eg_shaimaa
音を一つずつ、絵の字に置きかえただけ。日本の名前は初めて。……読める人が見たら、笑うかもね
# speaker: heroine
# emotion: happy
# voice: eg_cairo_sphinx_papyrus_009
# photo: eg_album_c057 # photo_caption: 読めないのに、自分の名前
ふふ。読めないのに、ちゃんと自分の名前に見える
# speaker: eg_shaimaa
輪は、自分で描くといい。守ってほしい名前を、囲むの
# speaker: narrator
{heroine_name}がシャイマーから筆を借りて、{player_name}の名前のまわりに、先に輪を描いた。
# speaker: narrator
迷いのない、ひと筆だった。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_sphinx_papyrus_011
次はそっちの番。わたしの名前、はみ出さないようにね
-> eg_cairo_sphinx_papyrus_ring ->
# speaker: eg_shaimaa
輪は、ちゃんと守るから。……乾くまで、折らないでね
-> END

= short
# speaker: heroine
# emotion: smile
# voice: eg_cairo_sphinx_papyrus_010
書いてもらうのも、いいね。……でも今日は、見せてもらえただけで十分
-> farewell

= farewell
# speaker: eg_shaimaa
# photo: eg_album_c060 # photo_caption: 手が止まってたら、本気の話
また台地に来たら、寄って。手が止まってたら、本気の話をしてあげる
-> END

// ───── パピルスの店の、名前の輪（2026-11-30）。ミニゲーム「名前の輪」（# minigame: cartouche_ring）。
// シャイマーが細い筆を渡し、彼女が先に主人公の名前の輪を描く。次に主人公が、彼女の名前の輪を描く（紙の上の板に彼女の名前が書いてある）。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、輪が描かれて乾くのを待つ流れへ戻る（変わるのは数行だけ）。おまかせは closed_ring。
=== eg_cairo_sphinx_papyrus_ring ===
# speaker: eg_shaimaa
筆は細いから、力を入れないで。広げたいほうへ、すっとなぞって
# speaker: narrator
# minigame: cartouche_ring auto closed_ring
{heroine_name}の名前は、輪のないまま、乾いた紙の真ん中で待っている。
* [輪：名前のまわりに、余白をあけて輪が閉じた # option: closed_ring]
    # speaker: narrator
    名前の四つの角が、輪の中にゆったり収まった。シャイマーが、筆の先で輪の端を少しだけ揃える。
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_sphinx_papyrus_ring_001
    ……名前が、囲まれてるだけなのに、ちょっと守られてる気がする
* [輪：名前に輪がくっついて閉じた # option: wobbly_ring]
    # speaker: narrator
    輪は閉じた。ただ、名前の端が、輪の線にぎゅっと寄っている。
    # speaker: eg_shaimaa
    狭い輪も、守りは守り。名前のほうが、少し窮屈なだけ
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_sphinx_papyrus_ring_002
    窮屈でも、守られてるなら、いいかな
* [輪：名前が輪からはみ出した # option: open_ring]
    # speaker: narrator
    名前の端が、輪の外に出てしまった。シャイマーは笑って、筆の先でもうひと筆、輪を足した。
    # speaker: eg_shaimaa
    最初はみんなそう。足りなければ、足せばいいの
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_sphinx_papyrus_ring_003
    足してもらえてよかった。名前だけ置いていかれるところだった
-
->->

// ───── 入口の向かいの町のパン屋の看板（本筋の後、+2。SCENE_PLAN.md 7章、DESIGN 6章「大スフィンクス」）。
// 台地の入口の向かいの町（ナズレット・エル＝サンマン）で、閉まりかけたパン屋の看板に、舳先の目の印と創業の年（2011）。
// 推理クイズCの資料 eg_clue_cairo_bakery_sign を # on_done: clue で渡す（Cの場所の記録 cairo_nazlet_el_samman の資料。eg_cairo_nazlet_el_samman.ink）。
// 創業の年は、北行きの寝台で見る工房の注文帳の「上り1の船体を弟子が修理」の年と同じにする（Cで二つを並べる）。
// 毎朝のパンを見ていれば、彼女は宿のパンの印と気づく。見ていなければ、自分の舟の舳先の目と気づく（どちらでも、言い切らない）。
// 町とパン屋は実在の町の中の架空の店。看板の字は、彼女が携帯の訳で読む。
=== eg_cairo_sphinx_bakery_sign ===
# scene
# at: scene eg_cairo_main_great_sphinx_battle
# priority: +2
# when: flag eg_letter_read_1
# on_done: clue eg_clue_cairo_bakery_sign
# sources: none
# background: eg_bg_cairo_great_sphinx
# speaker: narrator
台地の入口の向かいは、もう町だった。土産物の店と、ラクダ引きと、洗濯物の干された窓。
# speaker: narrator
角の小さな店が、ちょうど鉄の戸を半分下ろしたところだった。戸の上に、色のはげた看板。
# speaker: narrator
{heroine_name}が、足を止めた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_sphinx_bakery_sign_001
……あ
# speaker: narrator
# photo: eg_album_c062 # photo_caption: 看板の端の目
看板のいちばん端に、細い線で描いた、舟の舳先。その先に、目が一つ。
{ cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # voice: eg_cairo_sphinx_bakery_sign_007
    宿の朝のパンの印と、同じ……
- else:
    # speaker: heroine
    # voice: eg_cairo_sphinx_bakery_sign_003
    わたしの舟の、舳先の目と同じ……
}
# speaker: narrator
# photo: eg_album_c063 # photo_caption: 「目の舟の、パン」
彼女は携帯をかざして、看板のアラビア語を訳させた。画面に、ぎこちない日本語が並ぶ。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_sphinx_bakery_sign_004
「目の舟の、パン」。……それと、数字。創業、二〇一一
# speaker: narrator
半分下りた戸の向こうから、まだ温かい窯の匂いがした。中に、人の気配はない。
# speaker: heroine
# voice: eg_cairo_sphinx_bakery_sign_005
朝しか、焼かないのかな。……毎朝、焼いて、積んで、来る
# speaker: narrator
# photo: eg_album_c064 # photo_caption: これは、載せない
{heroine_name}は、看板を一枚、写真に撮った。今度は、どこにも載せなかった。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_sphinx_bakery_sign_006
これは、載せない。……まだ、わたしたちだけのなぞにしとく
-> END
