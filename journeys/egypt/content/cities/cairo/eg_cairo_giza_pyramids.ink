INCLUDE modules.ink
-> DONE

// ギザの三大ピラミッドの場所のファイル。2026-12-14 に一から書き直した（ギザのフィナーレ）。
// 1. フィナーレ eg_cairo_finale_battle（題「積む前に、書いた」）：大ピラミッドの北の面の前、台地の端に、ラシードが集めた舟を並べる。どれも空。
//    上り1の腹の縫い目は、ハーゼムには、ほどけなかった。茶屋へパンを届けに来たサイードに、ハーゼムが「パン切りのナイフ、ある？」と聞き、
//    サイードが「縫い目は、刃物で切るものじゃない。ほどくものだ」と言う。ラシードが、ナビーラの夫の口ぐせだと気づく（弟子だと分かる）。
//    {heroine_name}が、ほどき方を教えてほしいと頼み、サイードは、師匠の決まり（手を教える前に問う）で5問を出す。窯が焼き上がるまでの四十分。
//    問いは、どれも、ピラミッドを造った人たちのこと：1 造った人の墓（パンとビール）／2 メレルの日誌（石を運んだ舟）／
//    3 王の間の上の、組の名（新。赤い字は積む前に書かれ、誰にも見せない字だった）／4 白い化粧石の行方（北の足もとに残る数枚）／
//    5 盗掘者のトンネルの金貨（千枚が、ちょうど工事代だった）。
//    3は、舟の腹の中の書き付け（hull）の前触れ。4の「形が変わっても、石は、石だ」と5の「宝は、働いた分だった」は、推理クイズCの前触れ。
//    サイードは、金のことは何も言わない（言うのは、翌朝の推理クイズCで、推理が当たってから）。ほどき方だけを教えて、窯へ戻る。
// 2. その後 eg_cairo_finale_hull（+1）：{heroine_name}が自分で決めて、教わったとおりに上り1の縫い目をほどく。中は、金ではなく、
//    書き付け（手がかり eg_clue_cairo_receipt）。ハーゼムが写真をサラーハに送ると、「明日の朝、舳先の目の印のパン屋へ」と返事が来る。
//    翌朝のパン屋の推理クイズC（ナズレット・エル＝サンマンのファイル）とエピローグ（宿のファイル）へ続く。
// サラーハは台地に来ない（携帯の返事だけ）。
// 事実の出典：クイズは cairo.data.json の sources、会話の小話（ピラミッドの町のパン焼き場・山形の大石・メレルの一隊）は scenes/catalog.json。
// 台地の茶屋・茶屋へのパンの届け・四十分・サイードの結び目の教え方は、場面のための【仮定】。時刻は言わない。
// 展示は1つ。王の間の上の部屋の赤い字（ヴァイスの本の石版画）。クイズ3の答えを言うので、答えの後の行から出す。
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

// ───── フィナーレ。5問。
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
大ピラミッドの北側に回ると、台地の端に出た。見上げると、石の段々が空の半分をふさいでいる。
# speaker: narrator
足もとの崖の下には、もう町が広がっていた。平らな屋根の上に、洗濯物や水のタンクが見える。どこかの窯から、煙も上っていた。
# speaker: narrator
砂の上に白い布が一枚広げてあって、その上に、木の舟が二列に並んでいた。
# speaker: eg_rashid
来たな。……帆を上げた上りの舟は、こっちの列。帆を下ろした下りの舟は、そっちの列だ
# speaker: eg_rashid
舟は、向きをそろえて並べるものだ。……ナビーラが、いつもそうしていた
# speaker: narrator
布の上には、ラシードの四艘が並んでいた。その隣に、宿のロビーの棚に飾ってあった白い帆の舟もある。
# speaker: eg_rashid
支配人が貸してくれた。『一晩だけです』と、三度も念を押された
# speaker: narrator
ハーゼムが、鞄から布の包みを出して、上りの列の端に置いた。北行きの夜のホームで見せてくれた、上り6の舟だ。
{ cond("item eg_luxor_down_boat held"):
    # speaker: narrator
    # item_show: eg_luxor_down_boat
    こちらも、ルクソールのマフムード船長のところから持ってきた、帆を下ろした舟を下りの列に置いた。
    # speaker: eg_rashid
    下り4か。……船長が帰り道のお守りにしていた舟を、一艘借りてきたな
}
# speaker: eg_rashid
どれも、中は空だ。四十年、この手で物の重さを量ってきた。この舟たちの腹には、木と空気しか入っていない
# speaker: narrator
残りの一艘は、{heroine_name}の手の中にあった。白い帆の舟、上り1だ。
# speaker: narrator
舟の腹の板が、髪の毛ほどの細い縄で縫いつけてある。
# speaker: eg_hazem
その舟の縫い目だけは、ぼくにはほどけなかった。……何回やっても、結び目に爪も入らなかったんだ
# speaker: narrator
# term: eg_term_bread_bicycle
坂の下から、自転車のベルの音がした。
# speaker: narrator
荷台に大きな籠を積んだ自転車を、誰かが押して砂の坂を上ってくる。籠には、布をかけたパンが山になっていた。
{ cond("seen eg_cairo_bread_2"):
    # speaker: heroine
    # emotion: surprised
    サイードさん……！
- else:
    # speaker: heroine
    # emotion: surprised
    毎朝、宿にパンを届けてくれるパン屋さん……！
}
# speaker: narrator
台地の上の茶屋へ、パンを届ける途中らしい。男は、坂を上りきった所で足を止めた。
# speaker: eg_hazem
ちょうどいい！　パン屋さん、パン切りのナイフ、持ってない？
# speaker: heroine
# emotion: exasperated
ハーゼムさん、切っちゃだめ
# speaker: eg_hazem
ほんの一目だけだよ。端っこの縫い目を、一目だけ
# speaker: narrator
男は、布の上に並んだ舟を見た。それから、{heroine_name}の手の中の舟の縫い目を見た。
{ cond("not seen eg_cairo_bread_2"):
    # speaker: eg_said_baker
    # introduce: eg_said_baker
    サイードだ。……ナイフは、ない
- else:
    # speaker: eg_said_baker
    ナイフは、ない
}
# speaker: eg_said_baker
縫い目は、刃物で切るものじゃない。ほどくものだ
# speaker: narrator
ラシードが、白い口ひげの下で息をのんだ。
# speaker: eg_rashid
……その言い方は、ナビーラのご主人の口ぐせだ
# speaker: eg_said_baker
師匠の口ぐせだ
# speaker: narrator
風が、布の端をめくった。しばらく、誰も口を開かなかった。
# speaker: eg_hazem
師匠……？　じゃあ、じいちゃんの弟子……？
# speaker: narrator
サイードは答えなかった。籠を自転車から下ろして、砂の上に腰を下ろした。
# speaker: heroine
# emotion: serious
……ほどき方、教えてもらえますか
# speaker: eg_said_baker
開けるのか
# speaker: heroine
# emotion: serious
まだ決めてないです。……でも、開けるって決めたときに、ほどけないのはいやなんです
# speaker: narrator
サイードは、少しのあいだ、彼女の顔を見ていた。
# speaker: eg_said_baker
窯に、次のパンを入れてきた。焼き上がるまで、四十分ある
# speaker: eg_said_baker
師匠は、手仕事を教える前に、いつも問いを出した。答えた者にだけ、教えた
# speaker: eg_hazem
問いって、舟のこと？
# speaker: eg_said_baker
舟のことでも、石のことでもいい。……造った者たちのことだ
# speaker: narrator
サイードは、顎で頭の上のピラミッドを指した。
# speaker: eg_said_baker
最初の問いだ。あれを造った者たちは、どこで眠っている

::: quiz eg_cairo_finale_builders_tombs
difficulty: medium
question: 「あれを造った者たちは、どこで眠っている」とサイードは言います。1990年、観光客を乗せた馬が、台地の南で、砂に埋もれた低い壁につまずきました。その壁は何で、造った人々について何を示したのでしょう？
answer: 奴隷を閉じこめた牢屋。ピラミッドが力ずくで造られたことを示した。
answer: 砂漠を見張るために築かれた、ナポレオンの陣地の壁。
answer: 造った人々の墓。あの世で食べるパンとビールが添えられた墓もあった。
correct: 3
hint: 壁は、ピラミッドのすぐ近くの砂の下にあった。造った人たちは、死んだあと、どこにいたかっただろう？
right: 壁は、ピラミッドを造った人々の墓でした。掘り進むと、斜面の下には石を引いた働き手の墓が、上には腕のいい職人たちの墓が並んでいました。2010年に見つかった墓には、あの世で食べるパンとビールの壺が添えられていました。発掘を率いたハワースは「奴隷だったら、こんなに丁重に葬られるはずがない」と言い、ベルリンのエジプト博物館の元館長も、奴隷が造ったという説は「タブロイド紙とハリウッド映画の中の話」だと言っています。ただ、発掘に関わった人は、重い仕事だったとも述べています。
wrong: 牢屋でもナポレオンの陣地でもなく、ピラミッドを造った人々の墓でした。斜面の下には石を引いた働き手の墓が、上には職人の墓が並んでいました。パンとビールの壺が添えられた墓もあり、発掘を率いたハワースは「奴隷なら、こんなに丁重に葬られない」と言いました。重い仕事だったことも、確かなようです。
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
スフィンクスの南に、ピラミッドを造った者たちの町の跡がある。そこから、パン焼き場が何十も並んで見つかった
# speaker: eg_said_baker
石を引く者がいれば、その者たちのために粉をひく者も、窯の番をする者もいる
# speaker: heroine
# emotion: happy
ピラミッドのすぐ隣に、パン屋さんの町があったんだ
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # emotion: smile
    マルワさんのお父さんの手帳なら、ここにト書きがありそう。『（ここで、お客さまがおなかを鳴らす）』って
}
# speaker: eg_rashid
重い仕事だったという話も、聞く。……楽な仕事など、どこにもない
# speaker: eg_said_baker
ない。……パン焼きもだ
# speaker: eg_said_baker
次の問いだ。石は、どうやってここまで来た

::: quiz eg_cairo_finale_merer_diary
difficulty: medium
question: 「石は、どうやってここまで来た」とサイードは言います。2013年、紅海の岸にある、舟をしまう岩の倉の前から、パピルスの束が見つかりました。メレルという、中くらいの位の役人がつけた日誌です。何が書いてあったでしょう？
answer: メレルの一隊が、トゥーラからギザへ、白い石灰岩を舟で運んだ毎日のこと。
answer: ピラミッドを造る間に死んだ、奴隷たちの名簿。
answer: ピラミッドの中の隠し部屋についての、王の秘密の計画。
correct: 1
hint: メレルは、王でも神官でもない。四十人ほどの舟乗りを率いる、現場の頭だった。
right: 日誌には、メレルの一隊が、トゥーラの石切り場から白い石灰岩を舟に積み、ギザへ運んだ毎日が書かれていました。「石を積んでトゥーラ南を発ち、アケト・クフへ。シェ・クフに泊まる」のように書いてあります。往復は四日ほどで、十日に二、三回行き来しています。一隊の食べ物を取りに、ヘリオポリスへ舟を出した日もありました。字の書かれたパピルスとしては、いちばん古いものです。大ピラミッドのもとの名前「アケト・クフ（クフの地平線）」も出てきます。トゥーラの白い石は、ピラミッドの外側を覆う化粧石になったと考えられています。
wrong: 奴隷の名簿でも、隠し部屋の計画でもありません。メレルの一隊が、トゥーラの石切り場から白い石灰岩を舟でギザへ運んだ、毎日の記録でした。どこに泊まったかや、食べ物を取りに舟を出した日のことまで書いてあります。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    # term: eg_term_tura
    石を運んだ一隊の日誌だ。トゥーラから、白い石を舟で運んだ
- else:
    # speaker: eg_said_baker
    # term: eg_term_tura
    名簿でも、秘密の計画でもない。石を運んだ一隊の日誌だ。トゥーラから、白い石を舟で運んだ
}
# speaker: eg_said_baker
どこで石を積んで、どこで泊まったか。それだけを、毎日書いた
# speaker: heroine
王さまの言葉じゃなくて、運んだ人の言葉なんだね
# speaker: eg_hazem
四千五百年前の業務日誌……。ぼくのより、ちゃんとしてる
# speaker: heroine
# emotion: teasing
ハーゼムさん、日誌つけてるの？
# speaker: eg_hazem
つけてない。だから、ちゃんとしてるって言ったんだよ
# speaker: eg_said_baker
食べ物を取りに舟を出した日のことも、書いてある。……腹が減っては、石は動かせない
{ cond("seen eg_cairo_gem_hull"):
    # speaker: heroine
    # term: eg_term_khufu_boat
    大エジプト博物館で見たクフ王の船も、このピラミッドの脇から出てきたんだよね。板を縄で縫い合わせた船
    # speaker: eg_said_baker
    縫った舟は、ほどけば、また組める。……ほどき方を、知っていればな
}
# speaker: narrator
サイードは、ピラミッドの北の面を見上げた。地面からだいぶ高い所に、大きな石が二枚ずつ、山の形に寄りかかり合っている。
# speaker: narrator
その下に、四角い入口が開いていた。
# speaker: eg_said_baker
あれが、もとの入口だ。山の形に組んだ石が、上からかかる重さを左右へ逃がしている
# speaker: eg_said_baker
ピラミッドの中の、王の間の天井の上にも、重さを逃がすための低い部屋が五つ重ねてある。……上の四つには、入り口がなかった
# speaker: eg_said_baker
その部屋の壁に、字が書いてあった。誰が、何を書いた

::: quiz eg_cairo_finale_gang_names
difficulty: medium
question: 「誰が、何を書いた」とサイードは言います。王の間の上にある、入り口のない四つの部屋。1837年、イギリスの軍人ヴァイスが、割れ目から火薬と掘り棒で道を開けて、初めて人が入りました。壁には、赤い顔料の字が、横倒しや逆さまのまま残っていました。誰が、何を書いたのでしょう？
answer: 墓を守る神官たちが、入る者にかける呪いの言葉を書いた。
answer: 石を運んだ働き手の組が、王の名を入れた、自分たちの組の名前を書いた。
answer: 王の書記たちが、王の成しとげたことを、たたえる言葉を書いた。
correct: 2
hint: 横倒しや逆さまの字は、部屋ができあがった後に、部屋の中で書いた字だろうか。
right: 赤い字は、働き手の組の名前でした。「クフは愛を呼び起こす」組、「クヌム・クフの白い冠は力強い」組、「ホルス・メジェドゥは清らか」組などです。クヌム・クフはクフの生まれたときの名前、メジェドゥはクフの別の王の名前（ホルス名）です。組は、王の名前を自分たちの組の名前に入れていたのです。字は石を積む前に書かれたので、隣の石に隠れた字や、横倒し・逆さまの字があります。誰かに読ませるための字ではなかったのです。この字のおかげで、大ピラミッドがクフの時代のものだと確かめられました。2024年の調べでは、「六回目の数えの年」という日付の字も見つかっています。
wrong: 呪いでも、たたえる言葉でもありません。赤い字は、石を運んだ働き手の組の名前でした。「クフは愛を呼び起こす」組のように、王の名前を組の名前に入れています。石を積む前に書いたので、横倒しや逆さまの字もあります。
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
石を積む前に書く。積んでしまえば、誰にも見えない
# speaker: heroine
# emotion: surprised
# exhibit: eg_exhibit_cairo_giza_gang_marks
じゃあ、誰のために書いたの？
# speaker: eg_said_baker
# exhibit: eg_exhibit_cairo_giza_gang_marks
自分たちのためだ。どの石をどの組が運んだか、分かるようにな
# speaker: eg_rashid
# exhibit: eg_exhibit_cairo_giza_gang_marks
勘定のためか。……それなら、わたしにもよく分かる
# speaker: eg_hazem
# term: eg_term_khufu
# exhibit: eg_exhibit_cairo_giza_gang_marks # exhibit_focus: 0.53 0.7 0.15 0.11
王さまの名前を、自分たちの組の名前に借りて……「クフは愛を呼び起こす」組か。ぼくの「カイロ一」より、ずっと大きく出たな
# speaker: heroine
# emotion: teasing
ハーゼムさんも、組の名前、つけたら？　「カイロ一は愛を呼び起こす」組
# speaker: eg_hazem
……組に入ってくれる人が、いないよ
# speaker: narrator
サイードが、ちらりとハーゼムを見た。でも何も言わずに、また前を向いた。
# speaker: eg_said_baker
師匠も、舟の板の裏に印を書いていた。組み立ててしまえば、誰にも見えない所にな
# speaker: eg_rashid
きみは、いつあの工房を出たんだ
# speaker: eg_said_baker
……十五年前だ
# speaker: narrator
サイードは、それ以上は言わなかった。ラシードも、それ以上は聞かなかった。
# speaker: narrator
サイードは、ピラミッドの足もとを見た。でこぼこの石の段々のいちばん下に、白くなめらかな石が、ほんの数枚並んでいる。
# speaker: eg_said_baker
あれが、ピラミッドのもとの肌だ。……ほかの白い石は、どこへ行った

::: quiz eg_cairo_finale_casing_stones
difficulty: medium
question: 「ほかの白い石は、どこへ行った」とサイードは言います。大ピラミッドは、もとは白くなめらかな化粧石に覆われていました。今は、北の面の足もとなどに、ほんの数枚が残るだけです。残りは、どこへ行ったと伝えられているでしょう？
answer: 中世の地震の後に剥がされ、カイロの町の建物に使うために運ばれた。
answer: 長い年月の風と砂に削られて、粉になって消えた。
answer: 後の王が、自分のピラミッドを造るために、そのまま積み直した。
correct: 1
hint: 石は、消えたのではないかもしれない。川向こうの大きな町は、石をいくらでも欲しがっていた。
right: 中世の地震の後、化粧石は剥がされ、1356年にスルタン・ハサンが、近くのカイロの建物に使うために運び去った、と伝えられます。同じ1356年に、彼はカイロで大きなモスクを建て始めました。ただ、そのモスクにピラミッドの石が使われた、とはっきり書いた資料は確かめられていません。北の面の足もとに残る数枚は、1837年に砂の下から掘り出されたものです。三つのピラミッドのうち、頂上に化粧石が残っているのは、カフラー王のピラミッドだけです。
wrong: 風で消えたのでも、別のピラミッドに積み直されたのでもありません。中世の地震の後に剥がされ、1356年にスルタン・ハサンがカイロの建物に使うために運び去った、と伝えられています。どの建物になったかまでは、確かめられていません。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: eg_said_baker
    剥がされて、川向こうの町へ運ばれた。……と、言われている
- else:
    # speaker: eg_said_baker
    消えたんじゃない。剥がされて、川向こうの町へ運ばれた。……と、言われている
}
{ cond("seen eg_cairo_islamic_casing"):
    # speaker: heroine
    # emotion: smile
    イスラーム地区で、ずっと気になってたの。ピラミッドの石は、なくなったんじゃなくて、どこかの壁になってるのかもって
    # speaker: eg_said_baker
    どの壁になったかは、誰も知らない。……知らなくても、町は立っている
- else:
    # speaker: heroine
    ピラミッドの肌が、町の壁になったんだ。……どの壁になったかは、分からないけど
}
# speaker: eg_said_baker
形が変わっても、石は、石だ
# speaker: narrator
山の形に石を組んだ入口の少し下に、ぎざぎざの穴がもう一つ開いていた。観光客が列を作って、その穴へ次々に入っていく。
# speaker: eg_said_baker
最後の問いだ。……今、みんなが入っていくあの穴は、金を探して掘られたという

::: quiz eg_cairo_finale_gold_tunnel
difficulty: hard
question: 「あの穴は、金を探して掘られたという」とサイードは言います。今、観光客が大ピラミッドに入る入口は、もとの入口の少し下に開いた「盗掘者のトンネル」です。9世紀に、カリフのマアムーンが掘らせたと伝えられます。10世紀のマスウーディーが書いた話では、中で壺が見つかり、金貨が千枚入っていました。その金貨は、どんな額だったでしょう？
answer: ピラミッドを造った王の、一年分の税とちょうど同じ額。
answer: 穴を開ける工事にかかった費用と、ちょうど同じ額。
answer: カリフの都の宮殿一つ分と、ちょうど同じ額。
correct: 2
hint: 出来すぎた話だ、と疑う人がいる。その額なら、誰の文句が消える？
right: マスウーディーの話では、千枚の金貨は、穴を開ける工事にかかった費用と、ちょうど同じ額でした。話が出来すぎているので、宝が見つからずに不満だった働き手をなだめるために、カリフが自分で金貨を置かせたのでは、と考える人もいます。どちらも言い伝えの中の話です。しかも、トンネルそのものが、言い伝えより古いかもしれません。ピラミッドが閉じられて間もなく掘られ、盗掘者に使われた後でふさがれていて、カリフの一行はその詰め物を取りのけただけだ、と考える学者が多くいます。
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
# speaker: eg_said_baker
ずるくても、掘った者たちは、ちゃんと払ってもらえた
# speaker: eg_rashid
値段というのは、約束だ。……働いた分は払う。カリフにしては、まっとうなやり方だ
# speaker: heroine
# emotion: serious
宝を探しに来て、出てきたのは、働いた分のお金だったんだ……
# speaker: narrator
{heroine_name}は、手の中の舟を見下ろした。
# speaker: narrator
サイードは立ち上がって、ズボンの砂を払った。
{
- quiz_score == 5:
    # speaker: eg_said_baker
    五つとも当てたな。……師匠なら、褒美にのみを二本、持たせてくれただろう
- quiz_score >= 3:
    # speaker: eg_said_baker
    よく答えた。外れた問いは、帰り道で考えろ
- else:
    # speaker: eg_said_baker
    外れが多い。……だが、最後まで答えた。それでいい
}
# speaker: narrator
サイードは、{heroine_name}の前にしゃがんだ。舟には触れずに、指で舳先の側の縫い目の端を指した。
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
そろそろパンが焼き上がる。……もう行く
# speaker: narrator
サイードは籠を荷台に戻して、自転車を押しはじめた。茶屋に寄ってから、窯へ戻るらしい。
# speaker: narrator
坂の途中で一度だけ振り返って、{heroine_name}の手の中の舟を見た。
-> END

// ───── フィナーレの後（+1）。彼女が自分で決めて、サイードに教わったとおりに、上り1の縫い目をほどく。
// 宿のパン5（「ほどくときは、自分で決めてからにしろ」）を見ていれば、その言葉を返す。最初の夜に「売ってもいいのでは」を選んでいれば、
// そのときのことに一言返す（どの選択も正解にしない）。
// 主人公の3択は、どれも彼女の決めたことを代わりに決めない（縄を巻く・手元に影を作る・ハーゼムを隣に呼ぶ）。
// 中は、金ではなく、書き付け。「確かに預かりました。毎朝、お返しします」。署名の代わりに舳先の目の絵。日付はない（推理クイズCで、
// 注文帳の年と看板の年をつなぐのは遊ぶ人。書き付けで答えが言えてしまわないように）。
// ハーゼムが写真をサラーハに送り、サラーハの返事「明日の朝、舳先の目の印のパン屋へ」で、エピローグの前の推理クイズCが夜明け前のパン屋になる。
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
# term: eg_term_bread_bicycle
自転車のベルの音が、坂の下へ遠ざかっていった。
# speaker: narrator
布の上に並んだ舟は、日の光を受けて、どれも同じ色に見えた。
# speaker: heroine
# emotion: serious
……開けるね
# speaker: eg_hazem
え
# speaker: heroine
# emotion: serious
わたしが決めて、わたしが開ける
{ cond("flag eg_cairo_suggested_sale"):
    # speaker: heroine
    # emotion: smile
    ラシードさんが舟を買いたいって言った夜、あなたに『売ってもいいんじゃない』って言われたでしょ
    # speaker: heroine
    ……あれ、ちょっとだけ、うれしかったんだ。一緒に考えてくれてるんだなって
    # speaker: heroine
    だから、決めたことも、ちゃんと言うね。売らない。開ける
}
{ cond("seen eg_cairo_bread_5"):
    # speaker: heroine
    サイードさんに言われたの。ほどくときは、自分で決めてからにしろって。……今、決めた
}
# speaker: narrator
彼女は舟を膝にのせて、舳先の側の結び目に親指を当てた。引かずに押す。もう一度、押す。
# speaker: narrator
かたく締まっていた結び目が、ほんの少しゆるんで、ふくらんだ。
# speaker: eg_hazem
……ゆるんだ。ぼくが一晩かけても、爪も入らなかったのに
# speaker: heroine
# emotion: teasing
ハーゼムさん、引っぱったでしょ
# speaker: eg_hazem
……うん。思いきり引っぱった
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
    そうだね。……ハーゼムさん、隣に来て。お祖父さんの舟だもん
    # speaker: narrator
    ハーゼムは、砂の上に膝をついた。手は出さずに、縫い目だけを見ていた。
-
# speaker: narrator
縄が、するすると抜けていく。最後の一目がほどけると、舟の腹の板が少しだけ浮いた。
# speaker: narrator
彼女が、板を持ち上げた。
# speaker: narrator
……金は、なかった。
# speaker: narrator
舟の腹の中には、四つにたたんだ紙が一枚入っていた。
# speaker: eg_hazem
……紙だ
# speaker: narrator
彼女は紙を広げた。アラビア語で、短い文が書いてある。いちばん下には、署名の代わりに、小さな絵が描いてあった。
# speaker: narrator
細い線で描いた舟の舳先だ。舳先には、目が一つ描いてある。
{
- cond("seen eg_cairo_bread_1"):
    # speaker: heroine
    # emotion: surprised
    ……この印、宿で朝に食べるパンの焼き印と同じだ
- cond("seen eg_cairo_sphinx_bakery_sign"):
    # speaker: heroine
    # emotion: surprised
    ……この印、スフィンクスの前にあったパン屋さんの看板と同じだ
- else:
    # speaker: heroine
    # emotion: surprised
    ……この印
}
# speaker: narrator
ハーゼムが紙を受け取って、声に出して読んだ。それから、二人に分かるように訳してくれた。
# speaker: narrator
# letter: note
確かに預かりました。
# letter: note
毎朝、お返しします。
# speaker: eg_hazem
預かった？　……何を預かったんだよ。毎朝、何を返すって？
# speaker: narrator
ラシードが、紙を受け取って、日に透かした。
# speaker: eg_rashid
日付がない。値段も書いていない。……わたしなら、こんな書き付けは受け取らんな
# speaker: eg_rashid
だが、字は落ち着いている。急いで書いた字ではない
{ cond("done eg_cairo_main_gem_battle"):
    # speaker: heroine
    ……大エジプト博物館で見た箱は、巻物だと思ったら王さまの下着だったよね。……こっちは、ちゃんと手紙だった
}
# speaker: heroine
# exhibit: eg_exhibit_cairo_giza_gang_marks
ピラミッドの赤い字と同じだね。縫ってしまう前に、誰にも見えない所に書いたんだ
# speaker: narrator
崖の下の町で、どこかの煙突から、細い煙が上っていた。
# speaker: narrator
ハーゼムが、携帯を出して、紙の写真を撮った。
# speaker: heroine
誰に送るの？
# speaker: eg_hazem
サラーハさんだよ。……舟を開けたら、何が出てきても見せるって約束したんだ。今度は、隠さない
# speaker: narrator
送るとすぐに、携帯が震えた。ハーゼムが、返事を読み上げる。
# speaker: eg_hazem
「拝見しました。『預かった』と書いてあるのなら、預けたものが、どこかにあるはずです」
# speaker: eg_hazem
「この印なら存じております。ふもとの町の、角のパン屋の印です。明日の朝、確かめに参ります」……なんで知ってるんだよ
# speaker: eg_rashid
借金を取り立てる者は、町じゅうの看板を覚えているものだ
# speaker: eg_rashid
わたしも行こう。……歩いてな
# speaker: narrator
ラシードは、自分の四艘と支配人に借りた舟を、一艘ずつ布に包みはじめた。どれも空っぽの舟なのに、大事そうに包んでいる。
# speaker: narrator
{heroine_name}は、空になった舟の腹に、板をもとどおりはめた。縄はまだ縫い直さずに、手のひらに巻いたままだ。
# speaker: heroine
# emotion: smile
金は入ってなかったね。……でも、なんでかな。がっかりしてないんだ
-> END
