INCLUDE modules.ink
-> DONE

// ギザの三大ピラミッドの場所のファイル（ギザのフィナーレ）。2026-12-21 に、観光の案内を足して書き直した。
// ここは何か：クフ王・カフラー王・メンカウラー王の、三つのピラミッド（王の墓）。四千五百年ほど前のもの。
// 見どころ（歩く順）：カフラー王のピラミッドの頂上に残る白い化粧石 → 台地の南の、造った人たちの墓（クイズ1）
//   → 大ピラミッドの北の面の、もとの入口と、その奥の何も書いていない王の間・上の部屋の赤い字（クイズ2）→ 今の観光客の入口（盗掘の穴。クイズ3）。
// 旅のコツ：ギザ台地の券では、ピラミッドの中には入れない（中は別の券。ハーゼムが言う）。
// 1. フィナーレ eg_cairo_finale_battle（題「積む前に、書いた」）：台地を歩いたあと、サイードが台地の端で待っている。
//    サイードは、ハーゼムの祖父の弟子だった（十五年前まで舟を彫っていた）。手紙の「窯」は自分の窯だと認めるが、その先は「舟の腹に入っている」としか言わない。
//    彼女が、縫い目のほどき方を教えてほしいと頼み、サイードは、師匠の決まり（手を教える前に、問いを三つ出す）で3問を出す。
//    問いは、どれも目の前のピラミッドの見どころ：1 造った人の墓（パンとビール）／2 王の間の上の部屋の赤い字（働き手の組の名）／3 観光客の入口の穴と金貨。
//    サイードは、金のことは言わない。ほどき方だけを教えて、窯へ戻る。
// 2. その後 eg_cairo_finale_hull（エピローグの前の差しこみ）：彼女が自分で決めて、舟の腹の縫い目をほどく。中は、金ではなく、書き付け。
// 事実の出典：クイズは cairo.data.json の sources、会話の小話（ピラミッドの町のパン焼き場）は scenes/catalog.json。
// 四十分・サイードの結び目の教え方は、場面のための【仮定】。
// 展示は1つ。王の間の上の部屋の赤い字（ヴァイスの本の石版画）。クイズ2の答えを言うので、答えの後の行から出す。
// 囲む所（# exhibit_focus:）：下の段の王の名前の輪 0.53 0.7 0.15 0.11。

::: exhibit eg_exhibit_cairo_giza_gang_marks
name: 王の間の上の部屋の、組の名前（1837年の写し）
place: ギザの大ピラミッドの中（王の間の上の、レディ・アーバスノットの間）
description: 大ピラミッドの王の間の天井の上には、低い部屋が五つ重なっています。上の四つには通じる道がなく、1837年に、イギリスの軍人ハワード・ヴァイスたちが、火薬と掘り棒で道を開けて入りました。この絵は、下から四つ目の「レディ・アーバスノットの間」の、北と南の壁と西の端の石を、1837年5月10日に写したものです。
description: 壁の字は、もとは赤い顔料で書かれています。石を運んだ働き手の組の名前で、「クフは愛を呼び起こす」組のように、組の名前に王の名前が入っています。細長い輪で囲んである字が、王の名前です。クフの名前は、これらの部屋の壁に、十回以上書かれています。
description: 字は、石を積む前に書かれました。そのため、隣の石に隠れた字や、横倒し・逆さまの字があります。ここで見つかった王の名前から、大ピラミッドがクフ王の時代のものだと確かめられました。
photo_note: 写真ではなく、ヴァイスの本『Operations Carried on at the Pyramids of Gizeh in 1837』1巻（1840年）の石版画です（インターネット・アーカイブ）。赤い字を、黒い線で写しています
image: eg_img_cairo_giza_gang_marks
:::

// ───── フィナーレ。台地の案内 → サイード → 3問。
=== eg_cairo_finale_battle ===
# scene
# title: 積む前に、書いた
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
# background: eg_bg_cairo_giza_pyramids
# weather: dust
# speaker: narrator
# term: eg_term_khufu
砂の坂を上りきると、三つのピラミッドが斜めに並んでいた。いちばん手前の大きいのが、クフ王のピラミッドだ。
# speaker: heroine
# emotion: surprised
……大きい。三つとも、王さまのお墓なんだよ。四千五百年くらい前の
# speaker: heroine
# term: eg_term_khafre
クフ王、カフラー王、いちばん小さいのがメンカウラー王。……見て、カフラー王のだけ、てっぺんが白い
# speaker: heroine
あれが、表面を包んでた石の残り。昔は三つとも、白くてつるつるのピラミッドだったんだって
# speaker: narrator
大ピラミッドの北の面の前で、ハーゼムが手を振っていた。少し離れた石の上には、ラシードが腰かけて、靴の砂を落としている。
# speaker: eg_hazem
ラシードさんには、ぼくが知らせたんだ。ばあちゃんのことなら、この人にも聞く権利があると思って
# speaker: eg_rashid
権利ではない。四十年分の興味だ
# speaker: narrator
# term: eg_term_bread_bicycle
台地の端に、パンの籠を積んだ自転車が止めてあった。崖の下の町を背に、サイードが腕を組んで待っていた。
# speaker: eg_said_baker
# introduce: eg_said_baker
目は、師匠に似ている。……口は、ナビーラさんだな
# speaker: eg_hazem
師匠……？
# speaker: eg_said_baker
おれは、おまえのじいさんの弟子だった。十五年前まで、あの工房で舟を彫っていた
# speaker: eg_rashid
……思い出した。工房の奥で、いつも黙って木を削っていた若いのがいた
# speaker: heroine
# emotion: serious
サイードさん。手紙の「窯」は、サイードさんの窯なんですね
# speaker: eg_said_baker
そうだ。……だが、その先は、おれの口からは言わない。舟の腹に入っている。ナビーラさんが、そう決めた
# speaker: narrator
{heroine_name}は、胸のバッグから白い帆の舟を出した。腹の板は、髪の毛ほどの細い縄で縫いつけてある。
# speaker: eg_hazem
ナイフなら、ぼくが持ってるよ。端っこの縫い目を、一目だけ――
# speaker: eg_said_baker
縫い目は、刃物で切るものじゃない。ほどくものだ
# speaker: heroine
# emotion: serious
……ほどき方を、教えてもらえますか。開けるなら、自分の手で開けたいんです
# speaker: eg_said_baker
師匠は、手仕事を教える前に、いつも問いを三つ出した。答えた者にだけ、教えた
# speaker: eg_said_baker
窯のパンが焼き上がるまで、四十分ある。……問いは、あれを造った者たちのことだ
# speaker: narrator
サイードは、台地の南のほうを指さした。低い砂の丘が、ゆるやかに続いている。
# speaker: eg_said_baker
最初の問いだ。あれを造った者たちは、どこで眠っている

::: quiz eg_cairo_finale_builders_tombs
difficulty: medium
question: 「あれを造った者たちは、どこで眠っている」とサイードは言います。1990年、観光客を乗せた馬が、台地の南で、砂に埋もれた低い壁につまずきました。その壁は、何だったのでしょう？
answer: 奴隷を閉じこめておく、牢屋の壁。
answer: 砂漠を見張るために築かれた、ナポレオンの陣地の壁。
answer: ピラミッドを造った人々の、墓の壁。
correct: 3
hint: 壁は、ピラミッドのすぐ近くの砂の下にありました。造った人たちは、死んだあと、どこにいたかったでしょう？
right: 壁は、ピラミッドを造った人々の墓でした。あの世で食べるパンとビールの壺が添えられた墓もありました。発掘を率いたハワースは「奴隷だったら、こんなに丁重に葬られるはずがない」と言っています。
wrong: 牢屋でも陣地でもなく、ピラミッドを造った人々の墓でした。パンとビールの壺が添えられた墓もあり、発掘を率いたハワースは「奴隷なら、こんなに丁重に葬られない」と言いました。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    # term: eg_term_beer
    墓だ。あの世で食べるパンとビールまで、添えてあった
- else:
    # speaker: eg_said_baker
    # term: eg_term_beer
    牢屋でも、陣地でもない。造った者たちの墓だ。パンとビールの壺まで、添えてあった
}
# speaker: eg_said_baker
スフィンクスの南には、造った者たちの町の跡もある。パン焼き場が、何十も並んで見つかった
# speaker: heroine
# emotion: happy
ピラミッドのすぐ隣に、パン屋さんの町があったんだ
# speaker: eg_said_baker
石を引く者がいれば、その者たちのために窯の番をする者もいる。……今も、同じだ
# speaker: narrator
サイードは、大ピラミッドの北の面を見上げた。高い所に、大きな石を山の形に組んだ、四角い入口がある。
# speaker: eg_said_baker
あれが、もとの入口だ。奥の通路を上ると、王の間に出る。花崗岩の部屋で、壁には字も絵もない
# speaker: heroine
# emotion: surprised
いちばん大きなピラミッドの真ん中なのに、何も書いてないんだ
# speaker: eg_said_baker
その天井の上に、低い部屋がいくつも重ねてある。次の問いだ。その壁に、赤い字が書いてあった。誰が、何を書いた

::: quiz eg_cairo_finale_gang_names
difficulty: medium
question: 「誰が、何を書いた」とサイードは言います。王の間の上にある、入り口のない四つの部屋。1837年、イギリスの軍人ヴァイスが、火薬で道を開けて、初めて人が入りました。壁には、赤い字が、横倒しや逆さまのまま残っていました。誰が、何を書いたのでしょう？
answer: 墓を守る神官たちが、入る者にかける呪いの言葉を書いた。
answer: 石を運んだ働き手の組が、王の名を入れた、自分たちの組の名前を書いた。
answer: 王の書記たちが、王の成しとげたことを、たたえる言葉を書いた。
correct: 2
hint: 横倒しや逆さまの字は、部屋ができあがった後に、部屋の中で書いた字でしょうか。
right: 赤い字は、石を運んだ働き手の組の名前でした。「クフは愛を呼び起こす」組のように、王の名前を組の名前に入れています。石を積む前に書いたので、横倒しや逆さまの字もあります。誰かに読ませるための字ではなかったのです。
wrong: 呪いでも、たたえる言葉でもありません。赤い字は、石を運んだ働き手の組の名前でした。石を積む前に書いたので、横倒しや逆さまの字もあります。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    # exhibit: eg_exhibit_cairo_giza_gang_marks
    石を運んだ者たちの、組の名前だ
- else:
    # speaker: eg_said_baker
    # exhibit: eg_exhibit_cairo_giza_gang_marks
    呪いでも、たたえる言葉でもない。石を運んだ組の名前だ
}
# speaker: eg_said_baker
# exhibit: eg_exhibit_cairo_giza_gang_marks
石を積む前に書く。積んでしまえば、誰にも見えない。どの石をどの組が運んだか、自分たちで分かればいい
# speaker: eg_hazem
# exhibit: eg_exhibit_cairo_giza_gang_marks # exhibit_focus: 0.53 0.7 0.15 0.11
この輪の中が、クフ王の名前か。「クフは愛を呼び起こす」組……ぼくの「カイロ一」より、ずっと大きく出たな
# speaker: eg_said_baker
舟の底の字も、同じだ。水に浮かべてしまえば、誰にも見えない
# speaker: heroine
# emotion: smile
……「窯」の字ですね。二艘を並べないと読めない字
# speaker: eg_said_baker
……あれを彫ったのは、師匠じゃない
# speaker: narrator
もとの入口の少し下に、ぎざぎざの穴がもう一つ開いていた。観光客が列を作って、その穴へ次々に入っていく。
# speaker: eg_hazem
今の入口は、あっちなんだ。でも、中に入るなら券がもう一枚いるよ。台地の券じゃ、ピラミッドの中には入れないんだ
# speaker: eg_said_baker
最後の問いだ。……あの穴は、金を探して掘られたという

::: quiz eg_cairo_finale_gold_tunnel
difficulty: hard
question: 「あの穴は、金を探して掘られたという」とサイードは言います。今、観光客が大ピラミッドに入る穴は、9世紀にカリフのマアムーンが掘らせたと伝えられます。10世紀のマスウーディーが書いた話では、中で、金貨が千枚入った壺が見つかりました。その金貨は、どんな額だったでしょう？
answer: ピラミッドを造った王の、一年分の税とちょうど同じ額。
answer: 穴を開ける工事にかかった費用と、ちょうど同じ額。
answer: カリフの都の宮殿一つ分と、ちょうど同じ額。
correct: 2
hint: 出来すぎた話だ、と疑う人がいます。その額なら、誰の文句が消えるでしょう？
right: マスウーディーの話では、千枚の金貨は、穴を開ける工事にかかった費用と、ちょうど同じ額でした。出来すぎた話なので、宝が出ずに不満だった働き手をなだめるために、カリフが自分で金貨を置かせたのでは、と考える人もいます。どちらも言い伝えです。
wrong: 王の税や宮殿の値段ではありません。マスウーディーの話では、千枚の金貨は、穴を開ける工事の費用とちょうど同じ額でした。カリフが働き手をなだめるために、自分で置かせたのでは、と考える人もいる言い伝えです。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    穴を掘った工事の費用と、同じ額が出てきた。……と、言われている
- else:
    # speaker: eg_said_baker
    穴を掘った工事の費用と、ちょうど同じ額だ。……と、言われている
}
# speaker: eg_hazem
# term: eg_term_caliph
カリフが自分で置いたんだろ。……ずるいな
# speaker: eg_rashid
値段というのは、約束だ。働いた分は払う。カリフにしては、まっとうなやり方だ
# speaker: heroine
# emotion: serious
宝を探しに来て、出てきたのは、働いた分のお金だったんだ……
{
- quiz_score == 3:
    # speaker: eg_said_baker
    三つとも当てたな。……師匠なら、褒美にのみを二本、持たせてくれただろう
- quiz_score == 2:
    # speaker: eg_said_baker
    よく答えた。外れた問いは、帰り道で考えろ
- else:
    # speaker: eg_said_baker
    外れが多い。……だが、最後まで答えた。それでいい
}
# speaker: narrator
サイードは、{heroine_name}の前にしゃがんだ。舟には触れずに、舳先の側の縫い目の端を指さした。
# speaker: eg_said_baker
結び目は、ここだ。帆の綱と、同じ結び方をしてある
# speaker: eg_said_baker
引くな。引けば、締まる。押して、ゆるめてから、抜け
# speaker: heroine
# emotion: serious
……押して、ゆるめて、抜く
# speaker: eg_said_baker
開けるかどうかは、持ち主が決めろ。おれが教えるのは、ほどき方だけだ
# speaker: eg_said_baker
そろそろパンが焼き上がる。……開けたら、明日の夜明け前に、おれの窯へ来い。崖の下の、舳先の目の印の店だ
# speaker: narrator
サイードは自転車を押して、砂の坂を下りていった。途中で一度だけ振り返って、{heroine_name}の手の中の舟を見た。
-> END

// ───── フィナーレの後（エピローグの前の差しこみ。-2）。彼女が自分で決めて、サイードに教わったとおりに、舟の腹の縫い目をほどく。
// 最初の夜の「手紙がちゃんと読めるまで開けない」を受ける（手紙は読めた。だから、自分で決めて開ける）。
// 主人公の3択は、どれも彼女の決めたことを代わりに決めない（縄を巻く・手元に影を作る・ハーゼムを隣に呼ぶ）。
// 中は、金ではなく、書き付け。「確かに預かりました。毎朝、お返しします」。署名の代わりに舳先の目の絵（手がかり eg_clue_cairo_receipt）。
// 翌朝のパン屋の推理クイズ（ナズレット・エル＝サンマンのファイル）とエピローグ（宿のファイル）へ続く。
=== eg_cairo_finale_hull ===
# scene
# at: scene eg_cairo_epilogue
# priority: -2
# on_done: clue eg_clue_cairo_receipt
# person: eg_rashid
# person: eg_hazem
# sources: none
# background: eg_bg_cairo_giza_pyramids
# speaker: narrator
自転車のベルの音が、坂の下へ遠ざかっていった。
# speaker: heroine
# emotion: serious
……開けるね
# speaker: eg_hazem
え。……いいの？
# speaker: heroine
# emotion: serious
うん。手紙は、もう読めたから。わたしが決めて、わたしが開ける
{ cond("seen eg_cairo_bread_3"):
    # speaker: heroine
    サイードさんに言われたの。ほどくときは、自分で決めてからにしろって。……今、決めた
}
# speaker: narrator
彼女は舟を膝にのせて、舳先の側の結び目に親指を当てた。引かずに押す。もう一度、押す。
# speaker: narrator
かたく締まっていた結び目が、ほんの少しゆるんで、ふくらんだ。
* [ほどけていく縄を、受け取って巻いていく # option: wind_rope]
    # rel: trust +1
    # speaker: heroine
    ありがとう。……縄を持っててくれると、手が震えない
* [黙って、手元に影を作る # option: light_hands]
    # rel: affection +1
    # speaker: narrator
    手をかざして日をさえぎると、彼女は小さくうなずいた。指の動きが、少しだけ速くなった。
* [ハーゼムに、隣へ来るよう目で合図する # option: call_hazem]
    # speaker: heroine
    # emotion: smile
    そうだね。……ハーゼムさん、隣に来て。おじいさまの舟だもん
    # speaker: narrator
    ハーゼムは、砂の上に膝をついた。手は出さずに、縫い目だけを見ていた。
-
# speaker: narrator
縄が、するすると抜けていく。最後の一目がほどけると、舟の腹の板が少しだけ浮いた。彼女が、板を持ち上げた。
# speaker: narrator
……金は、なかった。
# speaker: narrator
舟の腹の中には、四つにたたんだ紙が一枚入っていた。
# speaker: eg_hazem
……紙だ
# speaker: narrator
彼女は紙を広げた。アラビア語の短い文の下に、署名の代わりに、小さな絵が描いてある。舟の舳先と、目が一つ。
# speaker: narrator
ハーゼムが紙を受け取って、声に出して読んだ。それから、二人に分かるように訳してくれた。
# speaker: narrator
# letter: note
確かに預かりました。
# letter: note
毎朝、お返しします。
# speaker: eg_hazem
預かった？　……何を預かったんだよ。毎朝、何を返すって？
# speaker: eg_rashid
受け取りだ。物を預かった者が、預けた者に渡す紙だ。……ナビーラは、この印の主に、何かを預けたのだな
# speaker: heroine
# emotion: surprised
この印……サイードさんのパンの印と同じ
# speaker: eg_hazem
じゃあ、金はサイードさんが預かってるんだ！　明日、返してもらおう。ぜんぶ！
# speaker: heroine
# emotion: serious
……でも、「毎朝、お返しします」って書いてあるよ。金を毎朝返すって、どういうこと？
# speaker: eg_hazem
……分割払い？
# speaker: eg_rashid
四十年取引したが、あの人が分割払いを認めたことは、一度もない
# speaker: narrator
{heroine_name}は書き付けをたたんで、手帳にはさんだ。舟の腹の板は、まだ閉じなかった。
# speaker: heroine
# emotion: smile
金は入ってなかったね。……でも、なんでかな。がっかりしてないんだ
# speaker: heroine
続きは、明日の夜明け前。サイードさんの窯で聞こう
-> END
