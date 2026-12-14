INCLUDE modules.ink
-> DONE

// ルクソール神殿の場所のファイル：フィナーレの前の会話・ルクソールのフィナーレ・フィナーレの後の竜骨の場面
// （2026-11-29、単位7a。2026-12-07、作り直し「上り舟と下り舟」の段2で、ユースフとザイナブの筋を捨てて書き直した）。
// ルクソール神殿は本筋の観光地ではない（地図の出来事はフィナーレだけ）ので、観光案内は
// フィナーレの場面の前（# at: scene eg_luxor_finale_battle、-1）の会話にした。出典は scenes/catalog.json の eg_luxor_temple_walk。
// クイズの答えを先に言わない：モスクが高い所にある「なぜ」も、残ったオベリスクの持ち主も、奥の部屋の絵も、参道がどこへ続くかも言わない。
//
// 筋（設計 6章・8章）：夕方、神殿の前の岸のマフムード船長のファルーカ。ラシードもハーゼムも、下りの舟の話をしに来ている。
// 船長は「舟の話は、神殿の話が分かる客にだけする」と、神殿を歩きながら5問を出す（問題は今のまま。前置きの言葉だけ替えた）。
// ラシードは値段の話から始めて断られ、二人は神殿の話から始めた（竜骨の場面で、船長がそう言って二人に舟を見せる）。
// フィナーレの後（+1）：二艘の竜骨の彫りを鉛筆でこすって写し、重ねると「フルン」（窯）の字になる（keel_match）。
// 下りの舟は、買う（EGP 300）・譲られる・二艘そろえて船長に残す、の3つ。どれでも竜骨の写しは手に入る。

// 【フィナーレの前】観光案内。夕方、神殿の前の岸の、船長のファルーカ。
// 彼女が先に気づく二つ（一本だけのオベリスク・神殿の上のモスク）が、フィナーレの第2問と第1問の入口になる。
// 一本だけのオベリスクの片割れが遠くにある（パリ）のは、二つ一組の舟が離ればなれなのと重ねる（言い切らない）。
=== eg_luxor_temple_walk ===
# scene
# at: scene eg_luxor_finale_battle
# priority: -1
# person: eg_captain_mahmoud
# person: eg_rashid
# person: eg_hazem
# background: eg_bg_luxor_temple
# ambience: amb_crowd_outdoor
# speaker: narrator
町の真ん中の神殿の前の岸に、見覚えのある日よけの屋根の船がつないであった。
# speaker: narrator
# photo: eg_album_l138 # photo_caption: 船べりの「遅かったな」
船べりに、白い口ひげの老人が、もう腰かけていた。
# speaker: eg_rashid
遅かったな
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_luxor_temple_walk_007
ラシードさん……！　どうして、ここに
# speaker: eg_rashid
帆を下ろした舟が二艘、この船にある、と町で聞いた。下りの二艘だ
# speaker: eg_rashid
……わたしの棚には、下りが二つ、もう並んでいる。あと二つで、四つになる
# speaker: eg_hazem
# se: footsteps_run
待って！　ぼくも！
# speaker: narrator
# photo: eg_album_l139 # photo_caption: 一段とばしのハーゼム
ハーゼムが、岸の階段を一段とばしで駆け下りてきた。息が切れている。
# speaker: eg_hazem
下りの舟、ここ？　……開けさせて。腹を、一回だけ
# speaker: eg_captain_mahmoud
そろって、舟の話か
# speaker: narrator
船長は、日よけの下で帽子をかぶり直した。
# speaker: eg_captain_mahmoud
着いた朝に、言ったな。舟の話は、この町の話が分かる客にだけする
# speaker: eg_captain_mahmoud
……神殿の話は、神殿の中でする。川の話は、川の上で。順番を間違えると、話が濁る
# speaker: narrator
# photo: eg_album_l140 # photo_caption: 一本だけのオベリスク
岸から見上げると、塔門の前に、先のとがった細い石の柱が一本、立っていた。
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_obelisk
# voice: eg_luxor_temple_walk_001
オベリスク……。あれ、一本だけ？　門の前って、ふつう二本で対になってない？
# speaker: eg_captain_mahmoud
片割れは、パリだ。そこまでは、船頭でも知ってる
{ cond("done eg_cairo_main_citadel_battle"):
    # speaker: heroine
    # voice: eg_luxor_temple_walk_008
    シタデルで、ラシードさんが言ってた。片割れは、ルクソールにもう一本残ってる、って
    # speaker: eg_rashid
    言った。……ここだ
}
# speaker: heroine
# emotion: serious
# voice: eg_luxor_temple_walk_009
片割れが、ずっと遠い所に立ってるんだね
# speaker: narrator
# photo: eg_album_l141 # photo_caption: 片割れは、ずっと遠い所に
{heroine_name}は、胸のバッグの上から、舟に手を当てた。それから、首をそらしたまま、塔門の上へ目を移した。そこで、ぴたりと止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_luxor_temple_walk_004
……待って。神殿の上に、モスクが乗ってる
# speaker: narrator
古い石の壁の上から、モスクの塔が一本、空へ伸びていた。三千年以上前の神殿と、ひとつの建物のようにくっついている。
{ cond("time night"):
    # speaker: narrator
    空はもう暗い。神殿の壁だけが、下から照らされて、明るく浮かんでいた。
- else:
    # speaker: narrator
    # photo: eg_album_l142 # photo_caption: 神殿の上のモスク
    石の壁に、塔の影がくっきり落ちている。
}
# speaker: eg_captain_mahmoud
行こう。船は、ここで待ってる
-> END

// ───── ルクソールのフィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
// 相手はマフムード船長。ラシードとハーゼムは、聞く側に回される（ハーゼムは「案内人は答えを知ってるから、聞いても退屈だ」と黙らされる）。
// 船長は、神殿の話を川の話に結んで返す（水が引いた岸・同じ水の上を通る舟・神さまも舟で来た）。
// アブ・ハッガーグ・モスクは今も使われている。礼拝の場面を書かない。建った時代は「何百年も前」より細かく言わない。
// 時計に頼らない：神殿の営業時間（7:00〜20:00）の中ならいつでも遊べるので、閉門を急ぐ理由にしない。
// オペトの祭りで神像が舟の形の輿に乗って運ばれたことは、船長が言う（調査 ルクソール A2。答えの「南北の軸」は言わない）。
=== eg_luxor_finale_battle ===
# scene
# title: 分かる客
# when: done eg_luxor_main_karnak_battle
# when: done eg_luxor_main_valley_of_kings_battle
# on_done: count luxor_stories
# then: eg_luxor_epilogue
# person: eg_captain_mahmoud
# background: eg_bg_luxor_temple
# speaker: narrator
# photo: eg_album_l143 # photo_caption: ちょうどの小銭
船長は先に立って塔門をくぐった。入場券は、ラシードが自分の分だけ、ちょうどの小銭で払った。
# speaker: eg_rashid
正しい値段だった
# speaker: eg_hazem
船長、ぼくも答えていい？　カイロ一の……いや、ルクソール一の案内人として
# speaker: eg_captain_mahmoud
# introduce: eg_captain_mahmoud
マフムード。船長だ。……案内人は、答えを知ってる。知ってる人に聞いても、退屈だ。黙ってな
# speaker: eg_hazem
# photo: eg_album_l144 # photo_caption: 「……書き直したのに」
……書き直したのに
# speaker: narrator
# photo: eg_album_l145 # photo_caption: 宙に浮いた扉
大きな中庭に入ると、柱の並ぶ壁の、ずっと上に、古い木の扉が見えた。宙に浮いたような高さにある。
# speaker: heroine
# voice: eg_luxor_finale_battle_017
あの扉、どうしてあんな高い所に——
# speaker: eg_captain_mahmoud
それを、あんたたちに聞く
# speaker: eg_captain_mahmoud
見上げてごらん。あのモスクの扉。なんで、あんな高さにある

::: quiz eg_luxor_temple_mosque_door
difficulty: easy
question: 「見上げてごらん」と船長が言います。彼は、神殿の床よりずっと高い所にあるモスクの扉を指さします。なぜ、その古い扉はあんなに高いのでしょうか？
answer: 毎年のナイルの増水が決してモスクに届かないように、建てた人たちがわざと高い所に付けた。
answer: モスクは、神殿を覆っていた土と瓦礫の上に建てられた。神殿は1800年代に掘り出された。
answer: 見張り場として作られ、番人がそこに立って川の船を見張れるようにした。
correct: 2
hint: 動いたのは扉のほうではなく、まわりのほうかもしれない。
right: 神殿が瓦礫と土に埋もれていたころ、その上にモスクが建てられました。19世紀にマスペロが神殿を掘り出すと、モスクだけが高い所に残ったのです。今の入口の反対側にある古い木の扉は、神殿を掘り出すのにどれほど深く掘ったかを物語っている、と、エジプトのニュースサイトの記事は書いています。
wrong: 扉が高いのは、モスクが神殿を埋めていた土と瓦礫の上に建ったからです。19世紀に神殿が掘り出され、モスクだけが元の高さに残りました。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # voice: eg_luxor_finale_battle_018
    扉が上がったんじゃなくて、下が掘られたんですよね
    # speaker: heroine
    # voice: eg_luxor_finale_battle_019
    モスクは、土に埋まってた神殿の上に建って……あとから、神殿だけ掘り出された
    # speaker: eg_captain_mahmoud
    # photo: eg_album_l146 # photo_caption: ここは、土が引いた
    そうだ。……川と同じだ。水が引くと、岸の家の戸口が、高い所に残る。ここは、土が引いたんだ
- else:
    # speaker: eg_captain_mahmoud
    洪水よけでも、見張り台でもない。モスクが建ったとき、神殿は土と瓦礫の下だった
    # speaker: eg_captain_mahmoud
    百何十年か前に、掘り出す人が来て、まわりの土だけ掘った
    # speaker: eg_captain_mahmoud
    # photo: eg_album_l146 # photo_caption: ここは、土が引いた
    モスクは残った。……川と同じだ。水が引くと、岸の家の戸口が、高い所に残る
}
# speaker: narrator
船長は、もう歩きだしている。{heroine_name}が小走りで追いつき、振り返って、塔門のほうを指さした。
# speaker: heroine
# voice: eg_luxor_finale_battle_020
さっきの、門の前のオベリスク。片割れがパリなら、ここに残ったほうは——
# speaker: eg_captain_mahmoud
いい所に気がつく。……二本あった。片方は、千八百三十六年からパリに立ってる
# speaker: eg_captain_mahmoud
じゃあ、残ったほうは、千九百八十一年まで、誰の物だった

::: quiz eg_luxor_temple_obelisk_owner
difficulty: hard
question: 「2本あったんだ」と船長が言います。「もう1本は1836年からパリに立っている」。今もここにあるこのオベリスクの、1981年までの正式な持ち主は誰だったでしょうか？
answer: イギリス。1880年代に町から買い取った。
answer: モスク。昔、エジプトの支配者から贈り物として受け取った。
answer: フランス。1981年に、フランスの大統領がついにその権利の主張を手放した。
correct: 3
hint: ここに残った1本も、長いあいだ「旅の途中」だったのかもしれない。
right: ラムセス2世が塔門の前に立てた2本のオベリスクのうち、1本は1836年からパリのコンコルド広場に立っています。1830年にムハンマド・アリーがフランスへ贈ったものです。ここに残った1本についても、1981年にミッテラン大統領が、フランスの所有を最終的に放棄しました。目の前の1本も、長いあいだ、よその国の物とされていたのです。お返しにフランスは時計を贈ったと伝えられ、その時計は今、カイロのシタデルにあります（この「お返し」の位置づけには異論もあります）。
wrong: この1本の所有を正式に手放したのはフランスでした。1981年、ミッテラン大統領が最終的に放棄しています。もう1本は1836年からパリのコンコルド広場に立っています。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # voice: eg_luxor_finale_battle_021
    フランス、ですよね。ここに立ってたのに、ずっとフランスの物で……千九百八十一年に、フランスの大統領が手放した
    # speaker: eg_captain_mahmoud
    # photo: eg_album_l147 # photo_caption: ここに立ってるのに、よその国の物
    そうだ。ここに立ってるのに、よその国の物だった。百五十年近く
- else:
    # speaker: eg_captain_mahmoud
    # photo: eg_album_l147 # photo_caption: ここに立ってるのに、よその国の物
    フランスだ。ここに立ってたのに、百五十年近く、フランスの物だった。千九百八十一年に、フランスの大統領が手放すまで
}
{ cond("done eg_cairo_main_citadel_battle"):
    # speaker: eg_rashid
    お返しの時計の話は、シタデルでしたな。三千年の石と、止まった時計。……値段を間違えた取引の見本だ
- else:
    # speaker: eg_rashid
    片割れを手放して、お返しに時計をもらった、と言われている
    # speaker: eg_rashid
    カイロの城にある。ほとんど動かなかったそうだ。……値段を間違えた取引の見本だ
}
# speaker: eg_hazem
ラシードさんは、値段を間違えたこと、ないの？
# speaker: eg_rashid
ない。間違えそうなときは、買わない
# speaker: narrator
# photo: eg_album_l148 # photo_caption: 着ている物の違う人影
列柱の間を抜けて、さらに奥へ。小さな部屋の壁に、うすい色の人影が並んでいた。古い浮彫とは、着ている物が違う。
# speaker: narrator
{heroine_name}が足を止めた。船長は止まらずに、二歩先で振り返った。
# speaker: eg_captain_mahmoud
止まると思った。……誰だ、この人たち。なんで、エジプトの神さまの部屋にいる

::: quiz eg_luxor_temple_roman_emperors
difficulty: medium
question: 奥の部屋で、船長はローマの服を着た男たちの色あせた絵を指さします。なぜ、エジプトの神殿の壁にローマの皇帝がいるのでしょうか？
answer: 3世紀の終わりに、ローマ人が神殿のまわりに砦を築き、この部屋を自分たちの聖所にした。
answer: 1800年代に、イタリアの画家が訪れる人のために部屋を面白くしようと描いた。
answer: ファラオたちがローマの王をルクソールに招き、客として壁に描いた。
correct: 1
hint: 絵の下には、もっと古いエジプトの浮彫が隠れている。上から描いたのは、いつの、誰だろう。
right: 3世紀の終わり、ローマ人は神殿のまわりに砦を築き、アメンヘテプ3世の多柱室の先の部屋を自分たちの聖所にしました。元の浮彫を漆喰で覆い、ディオクレティアヌス帝（在位284〜305年）と3人の共同統治者を、ギリシア・ローマ風に描いたのです。大部分は消えていましたが、今、修復が進んでいます。この神殿は、何度も別の人たちの祈りの場になってきました。
wrong: ローマの皇帝の絵は、3世紀の終わりにローマ人自身が描かせたものです。神殿のまわりに砦を築き、この部屋を自分たちの聖所にしました。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # voice: eg_luxor_finale_battle_022
    ローマの人たち。神殿のまわりに砦を作って、この部屋を自分たちの祈りの部屋にしたんですよね
    # speaker: heroine
    # voice: eg_luxor_finale_battle_023
    古い浮彫を漆喰で塗りこめて、その上に皇帝を
    # speaker: eg_captain_mahmoud
    三世紀の終わりだ。……分かる客だな
- else:
    # speaker: eg_captain_mahmoud
    ローマだ。三世紀の終わりに、神殿のまわりに砦を作って、この部屋を自分たちの聖所にした
    # speaker: eg_captain_mahmoud
    古い浮彫を漆喰で塗りこめて、皇帝を四人、描いた
}
# speaker: narrator
# photo: eg_album_l149 # photo_caption: 漆喰の下の古い線
塗りこめられた壁の、はがれかけた所から、下の古い彫り物の線がのぞいている。
# speaker: eg_captain_mahmoud
上にはモスク。奥にはローマ。……川も同じだ。いろんな舟が、同じ水の上を通っていく。誰の水でもない
# speaker: narrator
# photo: eg_album_l150 # photo_caption: 王さまの生まれの話
奥の部屋の壁いっぱいに、小さな場面がいくつも続いていた。女の人と、神さまらしい姿。生まれたばかりの子ども。
# speaker: eg_captain_mahmoud
# term: eg_term_amenhotep_iii
王さまの生まれの話だ。アメンヘテプ3世。……この王さまは、自分の父親を誰だと言ってる

::: quiz eg_luxor_temple_divine_birth
difficulty: medium
question: 「これは、ある王の誕生の物語だよ」と、アメンヘテプ3世の絵の前で船長が言います。絵によれば、彼の本当の父は誰だったでしょうか？
answer: 夢の中で彼を選んだ、ギザの大スフィンクス。
answer: 彼の父トトメス4世の姿をとった、アメン・ラー神。
answer: トトメス4世だけ。神ではなく、ふつうの人として描かれている。
correct: 2
hint: 夢の碑文の王子トトメス4世が、息子の物語の中でどんな役をしているかを考えて。
right: 奥の部屋の「神の誕生」と呼ばれる場面は、アメンヘテプ3世の本当の父は、父トトメス4世の姿に化けたアメン・ラー神だった、という話を語っています。王は、神の子であることで自分の正しさを示しました。トトメス4世は、スフィンクスの陰で眠ると神が王国を与えると語りかけた、という夢の碑文を立てた王です。その王が、息子の物語では、神さまに姿を貸しているのです。
wrong: 浮彫が語る本当の父は、トトメス4世の姿に化けたアメン・ラー神です。王は神の子として生まれた、という物語で、自分の正しさを示しました。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # voice: eg_luxor_finale_battle_024
    神さまです。アメン・ラーが、お父さんのトトメス4世の姿に化けて……それが本当の父親だって
    # speaker: eg_captain_mahmoud
    そうだ。神の子だから、王でいていい。そういう話だ
- else:
    # speaker: eg_captain_mahmoud
    神さまだ。アメン・ラーが、父親のトトメス4世の姿に化けた。それが本当の父親。神の子だから、王でいていい、という話だ
}
# speaker: heroine
# emotion: serious
# term: eg_term_thutmose_iv
# voice: eg_luxor_finale_battle_025
……トトメス4世
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: heroine
    # voice: eg_luxor_finale_battle_026
    スフィンクスの前で、ラシードさんに聞かれた、夢の碑文の王子さまだ
    # speaker: eg_rashid
    覚えていたか。……夢で神に選ばれた王子が、息子の話では、神に姿を貸している
    # speaker: eg_rashid
    人の話は、そうやって、次の者の都合で書き足される
- else:
    # speaker: heroine
    # voice: eg_luxor_finale_battle_027
    スフィンクスの前の石板の、夢を見て王さまになった王子さま。……息子の話では、神さまに姿を貸してるんだ
}
# speaker: eg_hazem
ばあちゃんの手紙も、書き足してくれたらよかったのに。お茶で消すんじゃなくて
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_finale_battle_028
# photo: eg_album_l151 # photo_caption: お茶をこぼしたのは
お茶をこぼしたのは、ハーゼムさんですよね
# speaker: eg_hazem
……そうだった
# speaker: narrator
# photo: eg_album_l152 # photo_caption: スフィンクスの並ぶ道
みんなで塔門を出た。神殿の前から北へ、まっすぐな石の道が延びていた。両側に、スフィンクスの像が並んでいる。
# speaker: eg_captain_mahmoud
あの道は、北の大きな神殿につながってた。カルナックだ
# speaker: eg_captain_mahmoud
あっちの神殿は、ふつうは東と西を向いてる。なのに、南北の線も持ってる。……最後だ。なんで

::: quiz eg_luxor_temple_opet_axis
difficulty: hard
question: 「この神殿は、北の大きな神殿とつながっていた」と船長が言います。カルナックの大神殿は東と西を向いていますが、南北の線も持っています。なぜでしょうか？
answer: この神殿の方を向くため。毎年、オペト祭のときに、神々の像がカルナックからここへ運ばれた。
answer: ナイルの流れに沿わせ、船が重い石を建設の現場までまっすぐ運べるようにするため。
answer: 神官たちが暦のために毎晩見ていた明るい星を指すため。
correct: 1
hint: 二つの神殿を「つないでいた」のは、石の道だけだっただろうか。
right: 観光・文化省は、カルナックのアメン大神殿は東西の軸に建つが、例外的に南北の軸も持ち、ルクソール神殿の方を向く、と書いています。年に一度のオペト祭では、アメン・ムト・コンスの神像がカルナックから行列で運ばれ、この神殿に住む別の姿のアメン（アメンエムオペト）を訪ねました。約3km離れた二つの神殿は、スフィンクスの並ぶ参道で結ばれていたのです。神さまも、行き来していました。
wrong: 南北の軸は、南のルクソール神殿の方を向いています。オペト祭のたびに、神像がカルナックから運ばれ、この神殿のアメンを訪ねたからです。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # term: eg_term_amun
    # voice: eg_luxor_finale_battle_029
    お祭りのため。年に一度、神さまの像がカルナックから運ばれて、こっちのアメンに会いに来たんです。だから、こっちを向いてる
    # speaker: eg_captain_mahmoud
    オペトの祭りだ。……神さまの像は、舟の形の輿に乗せられて、担がれて来た
- else:
    # speaker: eg_captain_mahmoud
    # term: eg_term_amun
    オペトの祭りだ。年に一度、神さまの像がカルナックから運ばれて、ここのアメンを訪ねた。三キロくらい。この道を
    # speaker: eg_captain_mahmoud
    神さまの像は、舟の形の輿に乗せられて、担がれて来た
}
# speaker: heroine
# emotion: smile
# photo: eg_album_l153 # photo_caption: 神さまも、舟で来て、舟で帰った
# voice: eg_luxor_finale_battle_030
神さまも、舟で来て、舟で帰ったんだ。……行きと、帰り
# speaker: eg_captain_mahmoud
行きは風に頼め、帰りは川に頼め。……神さまが何に頼ったかは、知らない。船頭は、神さまの船頭をしたことがないからね
{
- quiz_score == 5:
    # speaker: eg_captain_mahmoud
    五つとも。……分かる客だ。こういう客には、話が長くなる。覚悟しな
- quiz_score >= 3:
    # speaker: eg_captain_mahmoud
    半分より多く、分かってた。残りは、今日分かった。分かる客っていうのは、そういう客のことだ
- else:
    # speaker: eg_captain_mahmoud
    ほとんど、わたしがしゃべった。……それでいい。聞きながら、ずっと顔が動いてた。退屈してない客は、分かる客だ
}
# speaker: eg_captain_mahmoud
# photo: eg_album_l154 # photo_caption: 舟の話は、川の上で
さて。舟の話をしよう。……川の上で
-> END

// ───── 【フィナーレの後】竜骨の写し（SCENE_PLAN 7章 eg_luxor_finale_keel。設計 5章「手紙の三度の読み」の3の材料）。
// 船長は、値段の話から始めたラシードには売らず、神殿の話から始めた二人に舟を見せる（ラシード「……正しい順番だ」）。
// 腹は開けない（船長の帰り道。ハーゼムの「開けさせて」は断られる）。彼女が竜骨の彫りに気づき、自分の舟の竜骨にもあると確かめる。
// ラシードの手帳の紙と鉛筆でこすって写す。重ねると「フルン」（窯）。何を焼く窯かは、ここでは誰も分からない（読み3はカイロ）。
// ミニゲーム keel_match の結果の選択肢に関係値は付けない（docs/13 4.4）。おまかせは matched。
// 下りの舟（下り4）は、船長が「一艘なら帰れる。片割れは片割れのところへ」と差し出す。買う（EGP 300）・譲られる・二艘そろえて残す。
// どれも正解にしない（持っていれば、告白の場面の一行が変わる）。竜骨の写しは、どの道でも on_done で手に入る。
=== eg_luxor_finale_keel ===
# scene
# at: scene eg_luxor_epilogue
# priority: -1
# sources: none
# on_done: item eg_luxor_keel_rubbing
# person: eg_captain_mahmoud
# person: eg_rashid
# person: eg_hazem
# background: eg_bg_luxor_temple
# speaker: narrator
ファルーカは、神殿の前の岸につながれたまま、ゆっくり揺れていた。
# speaker: narrator
船長は日よけの屋根の縁から、帆を下ろした舟を一艘ほどいて、甲板の上に置いた。
# speaker: eg_hazem
じゃあ、腹を——
# speaker: eg_captain_mahmoud
開けない。わたしの帰り道だ
# speaker: eg_rashid
では、わたしが買おう。値段を言ってくれ。それより一ポンドも高くは払わないが
# speaker: eg_captain_mahmoud
売らない。……あんたは、値段の話から始めた
# speaker: narrator
# photo: eg_album_l155 # photo_caption: 神殿の話から始めた人に
船長は、帆を下ろした舟を、{heroine_name}の前へ押しやった。
# speaker: eg_captain_mahmoud
この人たちは、神殿の話から始めた。見るのは、この人たちだ
# speaker: narrator
ラシードは、何か言い返しかけて、口ひげをなでた。
# speaker: eg_rashid
……正しい順番だ
# speaker: narrator
{heroine_name}は、帆を下ろした舟を両手で持ち上げて、そっと裏返した。
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_finale_keel_001
……あ。竜骨に、何か彫ってある
# speaker: narrator
# photo: eg_album_l156 # photo_caption: 竜骨に、何か彫ってある
舟の底の、背骨のようにまっすぐな木に、細い線がいくつも刻まれていた。字の、半分のように見える。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_finale_keel_002
もしかして
# speaker: narrator
# photo: eg_album_l157 # photo_caption: 裏返した二艘
彼女は胸のバッグから白い帆の舟を出して、同じように裏返した。そちらの竜骨にも、細い線。形は、違う。
# speaker: heroine
# voice: eg_luxor_finale_keel_003
二つそろえて、って……これのことかも
# speaker: eg_rashid
紙と鉛筆なら、ある。値段の書き留めに、いつも持っている
# speaker: narrator
ラシードの手帳から破った紙を竜骨に当てて、鉛筆の横腹でこする。
# speaker: narrator
# photo: eg_album_l158 # photo_caption: 一艘に一枚
白い紙に、彫りの線が灰色に浮かび上がった。一艘に一枚、二枚。
# speaker: heroine
# emotion: smile
# voice: eg_luxor_finale_keel_004
重ねてみよう。舳先の向きを、そろえて
# speaker: narrator
# minigame: keel_match auto matched
甲板の上で、二枚の紙が、川風に端をめくられた。
* [拓本：すぐに重ねられた # option: matched]
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: eg_luxor_finale_keel_005
    ……ぴったり。一つになった
* [拓本：何度か試して重ねた # option: matched_slow]
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_luxor_finale_keel_006
    くるくる回して、やっと。……でも、一つになった
* [拓本：彼女が重ねた # option: her_match]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_finale_keel_007
    貸して。……ほら、こっち向き。一つになった
-
# speaker: narrator
二つの半分が重なって、一つの字になっていた。
# speaker: eg_captain_mahmoud
# local_word: eg_luxor_word_furn
……フルン
# speaker: heroine
# voice: eg_luxor_finale_keel_008
フルン？
# speaker: eg_captain_mahmoud
# photo: eg_album_l160 # photo_caption: フルン
窯だ。パンを焼く窯も、焼き物を焼く窯も、フルンという
# speaker: eg_hazem
窯！　……金は、窯？　どこの？
# speaker: eg_rashid
……ナビーラめ。四十年なぞなぞを出し続けて、まだ出すか
# speaker: narrator
# photo: eg_album_l161 # photo_caption: 怒っていない「ナビーラめ」
ラシードの声は、怒っているようには聞こえなかった。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_finale_keel_009
上りの舟と下りの舟で、一つの字。……二つそろえないと、読めないようになってたんだ
# speaker: eg_captain_mahmoud
……一艘、持っていきな
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_finale_keel_010
えっ。でも、船長さんの帰り道でしょう
# speaker: eg_captain_mahmoud
# photo: eg_album_l162 # photo_caption: 片割れは、片割れのところへ
二艘とも行ってしまったら、わたしが帰れない。一艘なら、帰れる。……片割れは、片割れのところへ行くのがいい
* [「三百ポンドで、譲ってください」 # option: buy_boat]
    # money: -300
    # item: eg_luxor_down_boat
    # speaker: eg_captain_mahmoud
    ただでいいと言ってるのに。……なら、三百。縁起の分は、おまけだ
    # speaker: eg_rashid
    # photo: eg_album_l163 # photo_caption: 三百、正しい値段
    三百。……正しい値段だ
* [「ありがとうございます」と受け取る # option: take_gift]
    # item: eg_luxor_down_boat
    # speaker: eg_captain_mahmoud
    分かる客への、話の駄賃だ。大事にしな
* [「二艘、並べておいてください」と返す # option: leave_pair]
    # rel: trust +1
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_finale_keel_011
    ……うん。字は、もう写させてもらったから。舟は、二艘で並んでるのがいちばん似合ってる
    # speaker: eg_captain_mahmoud
    欲のない客だ。……写しは、持っていきな
-
{ cond("item eg_luxor_down_boat held"):
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    帆を下ろした舟が、こちらの手のひらにのった。思っていたより、軽い。
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_finale_keel_012
    あなたの舟だね。わたしのは上りで、あなたのは下り
- else:
    # speaker: narrator
    # photo: eg_album_l165 # photo_caption: 二艘が、また並んだ
    船長は、ほどいた舟を、日よけの屋根の縁の、もとの場所に結び直した。二艘が、また並んだ。
}
# speaker: narrator
# item_show: eg_luxor_keel_rubbing
{heroine_name}は、二枚の写しを重ねたまま、手帳に挟んだ。
-> END
