INCLUDE modules.ink
-> DONE

// ギザの三大ピラミッドの場所のファイル（DESIGN 6章「ギザのフィナーレ」、SCENE_PLAN 7章・8章。2026-12-07 の作り直し）。
// 1. フィナーレ eg_cairo_finale_battle：台地の端に、ラシードが集めた舟を並べる。どれも空。パンを届けに来たサイードが、
//    ハーゼムのナイフを見て「しまえ」と言い、工房の決まり（刃物を持つ前に問いに答える）で5問を出す。窯が焼き上がるまでの四十分。
// 2. フィナーレの結果の後 eg_cairo_finale_hull（+1）：サイードが窯へ戻った後、{heroine_name}が自分で決めて、上り1の縫い目をほどく。
//    中は、金ではなく、サイードの受け取りの書き付け（手がかり eg_clue_cairo_receipt）。翌朝のパン屋の推理クイズC（ナズレット・エル＝サンマンの
//    ファイル）とエピローグ（宿のファイル）へ続く。
// フィナーレが地図に出るのは、ルクソールのクリア・大スフィンクスの本筋・手紙の三度目の読み・すり替えの朝の後（下の episode の when）。
// 告白のデートは、ナイルのファルーカのファイルへ移した（SCENE_PLAN 7章）。
// 予備のミニゲーム hull_open は作らなかった（舟を開ける所は、彼女が指で結び目をほどく選択の場面にした。SCENE_PLAN 15章）。

// ───── フィナーレ。5問。問いを出す理由：舟大工の工房の決まり（刃物を持つ前に、師匠の問いに答える。DESIGN 8章）。
// 出会い方：ラシードが台地の端の砂に布を広げ、集めた舟を並べている（自分の四艘・支配人に借りた上り4・ハーゼムの上り6、
// 主人公が下り4を持っていれば、それも）。ハーゼムがナイフを出したところへ、茶屋にパンを届けるサイードが来る。
// サイードは「縫い目は、刃物で切るものじゃない。ほどくものだ」と言い、ラシードが「あの人のご主人の口ぐせだ」と気づく（弟子だと分かる。
// 金のことは、サイードは何も言わない。言うのは、翌朝の推理クイズCで、推理が当たってから）。
// 5問：1 造った人の墓（パンとビール）／2 メレルの日誌（石を運んだ舟）／3 白い化粧石の行方（新。調べ 02 G5。伝えの形で言う）／
//      4 ピラミッドの戦いの場所（名前を借りた話）／5 盗掘者のトンネルの金貨（新。02 G6。千枚の金貨が、ちょうど工事代だった）。
// 3は、イスラーム地区の差しこみ（eg_cairo_islamic_casing）の問いの答え。5は「宝は、働いた分だった」で、C の前触れ。
// 会話の小話：スフィンクスの南のピラミッドの町の跡でパンとビールが作られた（02 G2、AERA）。クイズの事実は各問の sources。
// 台地の茶屋・茶屋へのパンの届け・四十分は、場面のための【仮定】。時刻は言わない（ギザは8:00〜16:00に開いていて、朝にも始められる）。
=== eg_cairo_finale_battle ===
# scene
# title: 窯が焼き上がるまで
# when: city luxor
# when: done eg_cairo_main_great_sphinx_battle
# when: count cairo_stories >= 4
# when: flag eg_letter_read_3
# when: seen eg_cairo_hazem_swap
# on_done: count cairo_stories
# then: eg_cairo_epilogue
# person: eg_said_baker
# person: eg_rashid
# person: eg_hazem
# person: eg_salah
# background: eg_bg_cairo_giza_pyramids
# weather: dust
# speaker: narrator
ギザの台地の端に着いた。三つのピラミッドの影が、砂の上に濃く落ちている。
# speaker: narrator
崖の下は、もう町だった。平らな屋根の上に、洗濯物と、水のタンクと、窯の煙。
# speaker: narrator
# photo: eg_album_c548 # photo_caption: 並べた舟
砂の上に白い布が一枚広げてあって、その上に、木の舟が並んでいた。
# speaker: eg_rashid
来たな。……並べておいた
# speaker: narrator
帆を上げた舟が二艘と、帆を下ろした舟が二艘。ラシードの四艘だ。その隣に、宿のロビーの棚にあった、白い帆の舟。
# speaker: eg_rashid
支配人が貸してくれた。一晩だけです、と言って、泣きそうな顔で
# speaker: narrator
ハーゼムが、鞄から布に包んだ一艘を出して、列の端に置いた。北行きの夜のホームで見せた、上り6。
{ cond("item eg_luxor_down_boat held"):
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    こちらも、ルクソールの船長から受け取った帆を下ろした舟を、その隣に置いた。
    # speaker: eg_rashid
    下り4か。……船長の帰り道を、一艘、借りてきたな
}
# speaker: narrator
少し離れた所に、帳面を抱えたサラーハが立っていた。
# speaker: eg_salah
わたしは、見ているだけです。見たことを、書くだけ
# speaker: eg_rashid
どれも、空だ。四十年、この手で重さを量ってきた。この舟たちの腹には、木と、空気しかない
# speaker: narrator
残る一艘は、{heroine_name}の手の中にあった。白い帆の、上り1。
# speaker: eg_hazem
それを開ければ、分かる。……開ければ、全部分かるんだ
# speaker: narrator
# photo: eg_album_c550 # photo_caption: ナイフと、両手で包んだ舟
ハーゼムが、ポケットから小さなナイフを出した。{heroine_name}は舟を両手で包んだまま、動かなかった。
# speaker: narrator
坂の下から、自転車のベルが鳴った。
# speaker: narrator
# photo: eg_album_c551 # photo_caption: 砂の坂を上ってくるパンの籠
荷台に大きな籠を積んだ自転車が、砂の坂を押し上げられてくる。籠には、布をかけたパンの山。
{ cond("seen eg_cairo_bread_2"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_finale_battle_013
    サイードさん……！
- else:
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_finale_battle_014
    毎朝の、パン屋さん……！
}
# speaker: narrator
# photo: eg_album_c552 # photo_caption: 「しまえ」
台地の茶屋へ、パンを届ける途中らしかった。男は、布の上に並んだ舟を見て、足を止めた。それから、ハーゼムの手のナイフを見た。
{ cond("not seen eg_cairo_bread_2"):
    # speaker: eg_said_baker
    # introduce: eg_said_baker
    サイードだ。……しまえ
- else:
    # speaker: eg_said_baker
    しまえ
}
# speaker: eg_hazem
え
# speaker: eg_said_baker
縫い目は、刃物で切るものじゃない。ほどくものだ
# speaker: narrator
# photo: eg_album_c553 # photo_caption: ほどくものだ
ハーゼムは、ナイフをポケットに戻した。ラシードが、白い口ひげの下で、息を止めた。
# speaker: eg_rashid
……その言い方。あの人のご主人の、口ぐせだ
# speaker: eg_said_baker
師匠の、だ
# speaker: narrator
風が、布の端をめくった。誰も、すぐには話さなかった。
# speaker: eg_hazem
師匠……？　じいちゃんの、弟子……？
# speaker: narrator
# photo: eg_album_c554 # photo_caption: 焼き上がるまで、四十分
サイードは答えなかった。籠を自転車から下ろし、砂の上に腰を下ろす。
# speaker: eg_said_baker
窯に、次の分を入れてきた。焼き上がるまで、四十分ある
# speaker: eg_said_baker
工房の決まりだ。刃物を持つ前に、問いに答える
# speaker: eg_said_baker
師匠は、仕事の合間に、いつも問うた。答えられない者には、のみを持たせなかった
# speaker: heroine
# emotion: serious
# voice: eg_cairo_finale_battle_015
……答えたら、開けていいんですか
# speaker: eg_said_baker
開けるかどうかは、持ち主が決める。おれが決めるのは、刃物を持たせるかどうかだ
# speaker: eg_said_baker
最初だ。ピラミッドを造った者は、どんな者たちだった

::: quiz eg_cairo_finale_builders_tombs
difficulty: medium
question: 「ピラミッドを造った者は、どんな者たちだった」とパン屋は言います。1990年、観光客を乗せた馬が、砂に隠れた壁につまずきました。その壁は何で、造った人々について何を示したのでしょう？
answer: 奴隷の牢屋。ピラミッドが力ずくで造られたことを示した。
answer: 砂漠を見張るために築かれた、ナポレオンの陣地の壁。
answer: 造った人々の墓。あの世のためのパンとビールが添えられたものもあった。
correct: 3
hint: 壁は、ピラミッドのすぐ近くの砂の下にあった。造った人たちは、仕事の後、そして一生の終わりに、どこにいた？
right: 壁は、ピラミッドを造った人々の墓でした。2010年に見つかった墓には、あの世で食べるパンとビールの壺が添えられていました。発掘を率いたハワースは「奴隷だったら、こんなに丁重に葬られるはずがない」と言っています。ただ、発掘に関わった人は、重い仕事だったとも述べています。ベルリンのエジプト博物館の元館長は、奴隷説を「タブロイドとハリウッドのもの」と言っています。
wrong: 壁は牢屋やナポレオンの陣地ではなく、ピラミッドを造った人々の墓でした。パンとビールの壺が添えられ、発掘を率いたハワースは「奴隷なら、こんなに丁重に葬られない」と言いました。ただ、重い仕事だったことも確かなようです。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    墓だ。あの世で食べるパンとビールまで、添えてあった
- else:
    # speaker: eg_said_baker
    牢屋でも、陣地でもない。造った者たちの墓だ。パンとビールの壺が、添えてあった
}
# speaker: eg_said_baker
スフィンクスの南の砂の下からは、造った者たちの町の跡も出た。王の倉の麦が、そこでパンとビールになった
# speaker: eg_said_baker
石を積むのも、パンを焼くのも、毎日だ
# speaker: heroine
# emotion: happy
# photo: eg_album_c555 # photo_caption: ピラミッドのそばの、毎朝のパン
# voice: eg_cairo_finale_battle_016
ピラミッドのそばで、毎朝、パンを焼いてた人がいたんだ
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # voice: eg_cairo_finale_battle_023
    奴隷が造ったって、映画で見た気がする。……サッカラのハーテムさんが聞いたら、またうんざりしそう
}
# speaker: eg_rashid
重い仕事だったという骨も、出ているそうだ。……楽な仕事など、どこにもない
# speaker: eg_said_baker
次だ。石は、どうやって、ここまで来た

::: quiz eg_cairo_finale_merer_diary
difficulty: medium
question: 「石は、どうやって、ここまで来た」とパン屋は言います。2013年、メレルという役人がつけたパピルスの日誌が見つかりました。それには何が記録されているでしょう？
answer: 彼の一隊が、トゥーラからギザへ、白い石灰岩を船で運んだこと。
answer: ピラミッドを造る間に死んだ奴隷たちの名簿。
answer: 内部の隠し部屋についての、王の秘密の計画。
correct: 1
hint: メレルは、王でも神官でもない、中くらいの役人。石の外側の白さは、どこから来た？
right: 2013年に紅海の岸（ワディ・アル・ジャルフ）で見つかった「メレルの日誌」は、文字のある最古のパピルスです。メレルの一隊はトゥーラの石切り場から白い石灰岩を船に積み、ギザへ運んでいました。日誌はその仕事を淡々と書き、大ピラミッドの元の名「アケト・クフ（クフの地平線）」も出てきます。ピラミッドの外側の白い化粧石は、こうして川を来ました。
wrong: 日誌に書かれていたのは、奴隷の名簿や隠し部屋の計画ではなく、トゥーラの石切り場から白い石灰岩を船でギザへ運んだ仕事の記録でした。大ピラミッドの元の名「アケト・クフ」も出てきます。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    石を運んだ仕事の、日誌だ。トゥーラから、白い石を、舟で
- else:
    # speaker: eg_said_baker
    名簿でも、秘密の計画でもない。石を運んだ仕事の、日誌だ。トゥーラから、白い石を、舟で
}
# speaker: eg_said_baker
何日に石を引いて、どこで泊まったか。それだけを書いた
# speaker: heroine
# voice: eg_cairo_finale_battle_018
王さまの言葉じゃなくて、運んだ人の言葉なんだね
# speaker: eg_hazem
四千五百年前の業務日誌……。ぼくの日誌より、ちゃんとしてる
# speaker: eg_salah
# photo: eg_album_c556 # photo_caption: 四千五百年前の業務日誌
ハーゼム様は、日誌をつけておられない
# speaker: eg_hazem
だから、ちゃんとしてるって言ったんだよ
{ cond("seen eg_cairo_gem_hull"):
    # speaker: heroine
    # voice: eg_cairo_finale_battle_019
    大エジプト博物館のクフ王の船も、このピラミッドのそばから出てきたんだよね。草の縄で、板を縫い合わせた船
    # speaker: eg_said_baker
    縫い目は、ほどけば、また組める。……ほどき方を知っていればな
}
# speaker: eg_said_baker
その白い石は、今、どこにある

::: quiz eg_cairo_finale_casing_stones
difficulty: medium
question: 「その白い石は、今、どこにある」とパン屋は言います。大ピラミッドは、もとは白くなめらかな化粧石に覆われていました。その石は、今はほとんど残っていません。どこへ行ったと伝えられているでしょう？
answer: 中世の地震の後に剥がされ、カイロの町の建物に使うために運ばれた。
answer: 長い年月の風と砂に削られて、粉になって消えた。
answer: 後の王が、自分のピラミッドを造るために、そのまま積み直した。
correct: 1
hint: 石は、消えたのではないかもしれない。川向こうの大きな町は、石をいくらでも欲しがっていた。
right: 中世の地震の後、化粧石は剥がされ、1356年にスルタン・ハサンがカイロの建物に使うために運び去った、と伝えられます。同じ1356年に、彼はカイロで大きなモスクを建て始めました。ただ、そのモスクにピラミッドの石が使われたとまで書いた資料は、確かめられていません。今もカフラー王のピラミッドの頂上には、化粧石が少し残っています。
wrong: 風で消えたのでも、別のピラミッドに積み直されたのでもありません。中世の地震の後に剥がされ、1356年にスルタン・ハサンがカイロの建物に使うために運び去った、と伝えられています。どの建物になったかまでは、確かめられていません。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    剥がされて、町へ運ばれた。……と、言われている
- else:
    # speaker: eg_said_baker
    消えたんじゃない。剥がされて、川向こうの町へ運ばれた。……と、言われている
}
{ cond("seen eg_cairo_islamic_casing"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_finale_battle_020
    イスラーム地区で、ずっと気になってたの。なくなったんじゃなくて、どこかで別の物になってるのかもって
    # speaker: eg_said_baker
    どの壁になったかは、誰も知らない。……知らなくても、町は立っている
- else:
    # speaker: heroine
    # voice: eg_cairo_finale_battle_021
    白い石が、どこかの町の壁になってるんだ。……どの壁かは、分からないまま
}
# speaker: narrator
# photo: eg_album_c557 # photo_caption: でこぼこの肌と、平らな屋根
サイードは、ピラミッドのでこぼこの肌を見上げた。それから、崖の下の町の、平らな屋根を見た。
# speaker: eg_rashid
きみは、あの工房を、いつ出た
# speaker: eg_said_baker
……十五年前だ
# speaker: narrator
それ以上は、言わなかった。ラシードも、それ以上は聞かなかった。
# speaker: eg_said_baker
次だ。ナポレオンは、ここで戦ったか

::: quiz eg_cairo_finale_battle_place
difficulty: medium
question: 「ナポレオンは、ここで戦ったか」とパン屋は言います。1798年、ナポレオンは兵たちに、このピラミッドから四十世紀が君たちを見つめている、と言ったとされます。「ピラミッドの戦い」は、実際にはどこで戦われたのでしょう？
answer: まさにここ、大ピラミッドそのもののふもと。
answer: ナイルのそばのエンババ村の近く。遠く離れた所。
answer: 台地の上の、三つのピラミッドのちょうど間。
correct: 2
hint: 戦いに名前を付けたのは、勝った本人。名前のとおりの場所だったとは限らない。
right: 1798年の戦場は、ナイルの岸のエンババ村の近くで、ピラミッドは遠くに見えていただけでした。「ピラミッドの戦い」と名付けたのはナポレオン自身です。「四十世紀が見つめている」という言葉も、兵への「日々の命令」として伝わるものです。言った言葉と、本当の場所は違っていました。
wrong: 戦いはピラミッドの足もとや台地の上ではなく、ナイルの岸のエンババ村の近くで戦われました。ピラミッドは遠くに見えていただけで、名付けたのはナポレオン自身です。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    ナイルの岸の、エンババの近くだ。ピラミッドは、遠くに見えていただけだ
- else:
    # speaker: eg_said_baker
    ここじゃない。ナイルの岸の、エンババの近くだ。ピラミッドは、遠くに見えていただけだ
}
# speaker: eg_said_baker
名前は、勝ったほうが付けた。ピラミッドの名を借りたほうが、遠くまで届く
# speaker: eg_hazem
名前を借りるのは、ぼくも得意だ。「カイロ一」とか
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_finale_battle_022
今日の名刺は、何一？
# speaker: eg_hazem
# photo: eg_album_c558 # photo_caption: 「今日の名刺は、何一？」
……今日は、名刺、刷ってない
# speaker: narrator
サイードが、ちらりとハーゼムを見た。何も言わずに、目を戻す。
# speaker: eg_said_baker
最後だ。……ピラミッドの中で、金が見つかった話がある

::: quiz eg_cairo_finale_gold_tunnel
difficulty: hard
question: 「ピラミッドの中で、金が見つかった話がある」とパン屋は言います。9世紀、カリフのマアムーンが、大ピラミッドの横腹に穴を掘らせたと伝えられます。10世紀のマスウーディーが書いた話では、中で見つかった壺の千枚の金貨は、どんな額だったでしょう？
answer: ピラミッドを造った王の、一年分の税とちょうど同じ額。
answer: 穴を掘る工事にかかった費用と、ちょうど同じ額。
answer: カリフの都の宮殿一つ分と、ちょうど同じ額。
correct: 2
hint: 出来すぎた話だ、と疑う人がいる。その額なら、誰の文句が消える？
right: マスウーディーの話では、千枚の金貨は、穴を掘る工事にかかった費用とちょうど同じ額でした。出来すぎているので、カリフが働き手をなだめるために、自分で金貨を置かせたのでは、と推す人もいます。どちらも言い伝えの中の話です。今、観光客が大ピラミッドに入る入口は、このとき掘られたと伝えられる「盗掘者のトンネル」の方です。
wrong: 王の税や宮殿の値段ではありません。マスウーディーの話では、千枚の金貨は、穴を掘る工事にかかった費用とちょうど同じ額でした。カリフが自分で置かせたのでは、と推す人もいる言い伝えです。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    掘った分と、同じ額が出た。……と、言われている
- else:
    # speaker: eg_said_baker
    掘った工事の分と、ちょうど同じ額だ。……と、言われている
}
# speaker: eg_hazem
カリフが自分で置いたんだろ。……ずるいな
# speaker: eg_said_baker
ずるくても、掘った者は、払われた
# speaker: eg_salah
帳面の上では、たいへん正しい話です。働いた分だけ、受け取る
# speaker: narrator
サイードは立ち上がって、ズボンの砂を払った。
{
- quiz_score == 5:
    # speaker: eg_said_baker
    五つとも答えた。……師匠なら、のみを二本持たせた
- quiz_score >= 3:
    # speaker: eg_said_baker
    答えた。外れた分は、帰りの道で考えろ
- else:
    # speaker: eg_said_baker
    外れが多い。……だが、最後まで答えた。それでいい
}
# speaker: eg_said_baker
焼き上がる。……行く
# speaker: narrator
# photo: eg_album_c560 # photo_caption: 坂の途中で、一度だけ振り返る
サイードは籠を荷台に戻し、自転車を押した。茶屋に寄って、それから窯へ戻るらしい。坂の途中で一度だけ、振り返った。{heroine_name}の手の中の舟を。
-> END

// ───── フィナーレの結果の後（+1）。彼女が自分で決めて、上り1の縫い目をほどく（DESIGN 6章「ギザのフィナーレ」・10章）。
// 宿のパン5（「ほどくときは、自分で決めてからにしろ」）を見ていれば、その言葉を返す。最初の夜に「売ってもいいのでは」を選んでいれば、
// そのときのことに一言返す（設計 10章。どの選択も正解にしない）。
// 主人公の3択は、どれも彼女の決めたことを代わりに決めない（縄を巻く・手元に影を作る・ハーゼムを隣に呼ぶ）。
// 中は、金ではなく、書き付け。「確かに預かりました。毎朝、お返しします」。署名の代わりに舳先の目の絵。日付はない（推理クイズCで、
// 注文帳の年と看板の年をつなぐのは遊ぶ人。書き付けで答えが言えてしまわないように：SCENE_PLAN 6章）。
// サラーハが「明日の朝、舳先の目の印のパン屋へ」と言うので、エピローグの前の推理クイズCが夜明け前のパン屋になる。
=== eg_cairo_finale_hull ===
# scene
# at: scene eg_cairo_epilogue
# priority: -2
# on_done: clue eg_clue_cairo_receipt
# person: eg_rashid
# person: eg_hazem
# person: eg_salah
# sources: none
# background: eg_bg_cairo_giza_pyramids
# speaker: narrator
自転車のベルが、坂の下へ遠ざかっていった。
# speaker: narrator
# photo: eg_album_c561 # photo_caption: 同じ色になった舟たち
布の上の舟たちは、日を受けて、どれも同じ色になっていた。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_finale_hull_001
……開けるね
# speaker: eg_hazem
え
# speaker: heroine
# photo: eg_album_c562 # photo_caption: 「わたしが決めて、わたしが開ける」
# voice: eg_cairo_finale_hull_002
わたしが決めて、わたしが開ける
{ cond("flag eg_cairo_suggested_sale"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_finale_hull_003
    最初の夜、売ってもいいんじゃないって言われたでしょ
    # speaker: heroine
    # voice: eg_cairo_finale_hull_004
    ……あれ、ちょっとだけ、うれしかったんだ。一緒に考えてくれてるんだなって
    # speaker: heroine
    # voice: eg_cairo_finale_hull_005
    だから、決めたことも、ちゃんと言うね。売らない。開ける
}
{ cond("seen eg_cairo_bread_5"):
    # speaker: heroine
    # voice: eg_cairo_finale_hull_006
    サイードさんに言われたの。ほどくときは、自分で決めてからにしろって。……今、決めた
}
# speaker: narrator
彼女は舟を膝にのせ、腹の板の縫い目を探した。細い縄が、板の継ぎ目を小さく何度もくぐっている。端の結び目は、帆の綱と同じ結び方だった。
# speaker: narrator
# photo: eg_album_c563 # photo_caption: 刃物を使わずに、結び目に指を
結び目に、指をかけた。刃物は使わなかった。
* [ほどけていく縄を、受け取って巻いていく # option: wind_rope]
    # rel: trust +1
    # speaker: heroine
    # voice: eg_cairo_finale_hull_007
    ありがとう。……持っててくれると、手が震えない
* [黙って、手元に影を作る # option: light_hands]
    # rel: affection +1
    # speaker: narrator
    手をかざして日をさえぎると、彼女は小さくうなずいた。指の動きが、少しだけ速くなった。
* [ハーゼムに、隣へ来るよう目で合図する # option: call_hazem]
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_finale_hull_008
    そうだね。……ハーゼムさん、隣に来て。お祖父さんの舟だもん
    # speaker: narrator
    ハーゼムは、砂の上に膝をついた。手は出さずに、縫い目だけを見ていた。
-
# speaker: narrator
# photo: eg_album_c565 # photo_caption: 最後の一目
縄が、するすると抜けていく。最後の一目がほどけると、腹の板が、少しだけ浮いた。
# speaker: narrator
彼女が、板を持ち上げた。
# speaker: narrator
……金は、なかった。
# speaker: narrator
# photo: eg_album_c566 # photo_caption: 金の代わりに
腹の中には、四つにたたんだ紙が一枚、入っていた。
# speaker: eg_hazem
……紙
# speaker: narrator
# photo: eg_album_c567 # photo_caption: 署名の代わりの、舳先の目
彼女は紙を広げた。短い、アラビア語の字。いちばん下に、署名の代わりに、小さな絵が描いてある。
# speaker: narrator
細い線で描いた、舟の舳先。その先に、目が一つ。
{
- cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_finale_hull_012
    ……この印。宿の朝のパンの、焼き印と同じ
- cond("seen eg_cairo_sphinx_bakery_sign"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_finale_hull_013
    ……この印。スフィンクスの前の、パン屋さんの看板と同じ
- else:
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_finale_hull_009
    ……この印
}
# speaker: narrator
ハーゼムが紙を読んだ。声に出して読み、それから、二人に分かる言葉で言い直した。
# speaker: narrator
# letter: note
確かに預かりました。
# letter: note
毎朝、お返しします。
# speaker: eg_hazem
預かった？　……何を。毎朝、何を返すって
# speaker: narrator
# photo: eg_album_c568 # photo_caption: 崖の下の、細い煙
誰も答えなかった。崖の下の町で、どこかの煙突から、細い煙が上っていた。
{ cond("done eg_cairo_main_gem_battle"):
    # speaker: heroine
    # voice: eg_cairo_finale_hull_010
    ……大エジプト博物館の像の耳の裏にも、職人さんの書き置きがあったね。開ける人に、ちゃんと話しかけてる
}
# speaker: eg_salah
預かった、と書いてあるのなら。預けたものが、どこかにあります
# speaker: eg_salah
明日の朝、確かめに参ります。舳先の目の印の、パン屋へ
# speaker: eg_rashid
わたしも行こう。……歩いてな
# speaker: narrator
# photo: eg_album_c569 # photo_caption: 空の舟を、一艘ずつ布に
ラシードは、自分の四艘と、支配人に借りた舟を、一艘ずつ布に包みはじめた。どれも空のまま、大事そうに。
# speaker: narrator
# photo: eg_album_c570 # photo_caption: 手のひらに巻いたままの縄
{heroine_name}は、空になった腹の板を、もとの場所に戻した。縄は、まだ縫い直さずに、手のひらに巻いたまま。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_finale_hull_011
空っぽだったね。……でも、なんでかな。がっかりしてない
-> END
