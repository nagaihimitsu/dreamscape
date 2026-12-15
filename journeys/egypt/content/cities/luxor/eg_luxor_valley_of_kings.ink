INCLUDE modules.ink
-> DONE

// 王家の谷の場所のファイル（2026-12-14 に一から書き直した。前の版「言った言葉、書いた言葉」の筋・声・写真には合わせていない）。
// 本筋の題「黙って、見とれた」。入る墓は、ラムセス6世の墓（KV9）とセティ1世の墓（KV17）。クイズは6問。
// 墓の番ハサン：毎日、谷の墓の湿り気の数字を記録簿に写す。人の息で壁が濡れるのを知っていて、墓の口の前と中では口をきかず、記録簿に書いて話す。
// ラシード：墓を掘った手（名の残らない職人）を見に来た収集家。終わりに、ナビーラの工房の舟を直していた若い弟子の名を、四十年聞きもしなかったと言う（サイードの前触れ。名は出さない）。
// 主題は「名前と、黙ること」。
//   KV9：古代の旅人の落書き（いちばん多いのは名前。「ヒエログリフが読めない！」。医者ダドゥキオスの「松明を持って、黙って見とれた」）。門の書の門と蛇には名前がある。峰の女神メレトセゲル（沈黙を愛する女）。玄室の天井の二人のヌト。奥の柱は彫りかけ。
//   KV17：見つけたベルツォーニは字が読めず、牛の墓と呼び、門の書の世界の人々を捕虜の行列と思った。井戸（縦穴）と鉄砲水。ハトホルの首飾りの場面（後に読める人が壁から切り取った）。天の牝牛の書の赤いビール。奥のトンネルの、半分だけ彫った最後の一段と、壁に残った工事の指示。
//   外：職人の出勤簿（サソリ）。KV9 を掘った職人の小屋が、ツタンカーメンの墓の入口を三千年隠していた。
// 噛み合いの選択は1回：KV9 の玄室で、彼女がこちらの手のひらに指で字を書く。何と書いたかは、終わりに関係の段階で少しだけ明かす。
// 展示は2つ（ベルツォーニの図版。1820年）。門の書の世界の人々／ハトホルとセティ1世。
// 囲む所（# exhibit_focus:）：人々＝ヌビアの人たち 0.01 0.24 0.55 0.72、リビアの人たち 0.56 0.27 0.43 0.72、上の字の帯 0 0 1 0.3／ハトホル＝冠 0.12 0.03 0.36 0.23、首飾り 0.3 0.3 0.22 0.13、つないだ手 0.38 0.56 0.14 0.13。

::: exhibit eg_exhibit_luxor_kv17_peoples
name: 門の書の、世界の人々
place: 王家の谷（セティ1世の墓）
description: セティ1世の墓の、柱の広間の壁。冥界の門を描いた「門の書」の一場面です。服も髪も肌の色もちがう人たちが、四人ずつ並んで歩いています。この図版には、赤い帯をかけたヌビアの人たちと、羽を挿し、入れ墨と模様の衣のリビアの人たちが写されています。
description: 同じ段には「一生」を意味する字が書かれています。
description: 1817年にこの墓に入ったベルツォーニは、まだ字が読めませんでした。図版には「英雄が連れ帰った、エチオピア人とバビロニア人の捕虜」と題を付けています。
photo_note: ベルツォーニが1820年に出した図版です（壁を写した色刷りの版画）
image: eg_img_luxor_kv17_peoples
:::

::: exhibit eg_exhibit_luxor_kv17_hathor
name: 首飾りを差し出す女神
place: 王家の谷（セティ1世の墓）
description: 牛の角と日輪の冠をかぶった女神が、セティ1世の片手を取り、もう片方の手で、メナトという首飾りを差し出しています。メナトは、女神ハトホルが持つ、守りと恵みのしるしです。
description: ベルツォーニはこの図に「イシスが英雄を迎える」と題を付けました。今は、ハトホルの場面と見られています。
description: この墓の、玄室へ下りる通路には、ハトホルが王の前でメナトを差し出す場面がいくつもありました。その壁の多くは、1828〜29年に、ヒエログリフの読み方を見つけたシャンポリオンと、仲間のロッセリーニが切り取り、今はパリとフィレンツェの博物館にあります。
photo_note: ベルツォーニが1820年に出した図版です（壁を写した色刷りの版画）
image: eg_img_luxor_kv17_hathor
:::

// ───── 本筋の前の寄り道。
// 墓の口の前で、ラシードが三十分、ハサンに話しかけている。ハサンは口をきかず、記録簿に「静かに」と書いて見せるだけ。
// 3択に正誤はない。どれでも、ハサンは墓の口から離れてから口を開き、なぜ黙るか（息の湿り気）を話して名のる。
// ハサンは名のるまで `# unnamed`（呼び名は luxor.ink の call）。
=== eg_luxor_valley_rashid ===
# scene
# title: 声は、中まで届く
# at: scene eg_luxor_main_valley_of_kings_battle
# priority: -1
# person: eg_rashid
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
日ざしが強く、谷の底は、もう白く焼けていた。
# speaker: narrator
谷の道を少し歩いた所で、聞き覚えのある声がした。
# speaker: eg_rashid
……だから、わたしは中で騒ぐつもりはない。ここで、ひとつ聞きたいだけだ
# speaker: narrator
岩をくりぬいた墓の口の横に、日よけが張ってある。
# speaker: narrator
その下で、白い口ひげの老人が、折りたたみの椅子に座って、誰かに話しかけていた。
# speaker: narrator
相手は、作業着の男だった。しゃがんで、墓の口の横の壁に掛けた小さな計器を見ている。
# speaker: narrator
男は返事をしない。かわりに、膝の上の記録簿を、くるりと老人のほうへ向けた。
# speaker: narrator
# letter: note
静かに。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ラシードさん！
# speaker: narrator
作業着の男が、鉛筆の尻で、記録簿の「静かに」を二度たたいた。今度は、こちらに向けて。
# speaker: eg_rashid
……君たちもか
# speaker: narrator
ラシードは声を落とした。
# speaker: eg_rashid
この人は、墓の口の前では、ひと言もしゃべらんのだ。わたしは、もう三十分、こうしている
# speaker: narrator
{heroine_name}は、口に手を当てて、ささやき声にした。
# speaker: heroine
# emotion: smile
……ラシードさんは、どうして、ここに？
# speaker: eg_rashid
墓を掘った手を、見に来た
# speaker: eg_rashid
王の墓なら、壁に王の名がいくらでもある。掘った者の名は、どこにもない
# speaker: eg_rashid
……その者たちの話を、谷のことならこの人だと村で聞いて、来たのだが
# speaker: narrator
男は計器の数字を記録簿に写して、鉛筆の先をなめた。それから、もう一行書いた。
# speaker: narrator
# letter: note
外で。あとで。
# speaker: eg_rashid
外で、と言われても。ここは外だ
# speaker: narrator
男は首を振って、墓の口を指さした。それから、自分の口を指さした。
* [小声で「何を書いてるんですか」と聞く # option: whisper]
    # speaker: heroine
    何を、書いてるんですか
    # speaker: narrator
    男は少し考えて、記録簿の頁をこちらに向けた。日付と時刻のとなりに、よく似た数字が、何十行も並んでいる。
    # speaker: narrator
    # letter: note
    湿り気。
* [黙って、記録簿の数字をのぞきこむ # option: peek]
    # speaker: narrator
    {heroine_name}は口を閉じたまま、記録簿の数字の列をのぞきこんだ。
    # speaker: narrator
    男は、記録簿を少し傾けて、見やすくしてくれた。日付と時刻のとなりに、よく似た数字が、何十行も並んでいる。
    # speaker: narrator
    # letter: note
    湿り気。毎日、写す。
* [身ぶりで「おはようございます」と伝える # option: gesture]
    # speaker: narrator
    {heroine_name}は胸に手を当てて、小さく頭を下げた。
    # speaker: narrator
    男は一度まばたきをして、同じように胸に手を当てた。それから、記録簿の数字の列を、指でとんとたたいた。
    # speaker: narrator
    # letter: note
    湿り気。
-
# speaker: narrator
男は立ち上がり、記録簿を脇にはさんで、日よけを出た。墓の口から、二十歩ほど離れる。
# speaker: narrator
そこで、初めて口を開いた。
# speaker: eg_hasan
# unnamed
人の息は、濡れてる
# speaker: eg_hasan
# unnamed
しゃべれば、もっと濡れる。客が千人来て、千人しゃべれば、壁の前の数字が上がる
# speaker: eg_hasan
# unnamed
濡れて、乾いて、また濡れて。それで、三千年もった色が、はがれる
# speaker: heroine
# emotion: serious
だから、お墓の前では、しゃべらないんですか
# speaker: eg_hasan
# unnamed
俺一人が黙っても、数字はたいして変わらん
# speaker: eg_hasan
# unnamed
……でも、変わらんわけじゃない
# speaker: eg_rashid
律儀なことだ
# speaker: eg_hasan
# cutin: name
ハサン。墓の番だ。……中に入るなら、俺の書くのを読め。声は、中まで届く
# speaker: narrator
それだけ言うと、ハサンは谷の奥へ歩いていった。次の墓の数字を写しに行くのだろう。
# speaker: eg_rashid
聞いたかね。三十分待って、ようやく名前だ
# speaker: heroine
# emotion: teasing
名前を教えてもらえたなら、いいほうですよ。きっと
# speaker: eg_rashid
……そうかもしれん。名前というのは、思ったより、教えてもらえないものだ
# speaker: narrator
ラシードは椅子をたたんで、脇にかかえた。
# speaker: eg_rashid
わたしも、ついていく。膝が文句を言いだしたら、置いていってくれ
-> END

::: observation luxor_valley_of_kings
name: 王家の谷
description: ナイルの西岸の乾いた谷。新王国の王たちが、ピラミッドではなく、岩を掘った地下の墓に葬られた。
image_asset: eg_img_luxor_valley_of_kings
clues: eg_obs_luxor_valley_of_kings_tombs eg_obs_luxor_valley_of_kings_cliffs eg_obs_luxor_valley_of_kings_entrance eg_clue_luxor_kv9_dadouchios
:::

::: clue eg_obs_luxor_valley_of_kings_tombs
observation: luxor_valley_of_kings
kind: hotspot
title: 谷の底の墓の入口
description: 新王国の第18〜20王朝の王たちが、この乾いた谷の地下の墓に葬られた。墓は60を超え、ほかに未完成のものもある。
:::

::: clue eg_obs_luxor_valley_of_kings_cliffs
observation: luxor_valley_of_kings
kind: hotspot
title: 人里離れた崖
description: まわりを崖に囲まれた、人里離れた谷。トトメス1世の墓を掘らせた高官イネニは、その仕事を「誰にも見られず、誰にも聞かれず」と記した。
:::

::: clue eg_obs_luxor_valley_of_kings_entrance
observation: luxor_valley_of_kings
kind: hotspot
title: 谷の入口
description: 谷の入口の券売所には、その日に開いている墓の掲示がある。ふつうの券でいくつかの墓に入れ、ラムセス6世の墓やセティ1世の墓は、別の券が要る。
:::

::: clue eg_clue_luxor_kv9_dadouchios
observation: luxor_valley_of_kings
kind: document
title: 松明を持った医者の落書き
description: ラムセス6世の墓の壁の上のほうに残る、ギリシャ語の落書き。「わたし、ダドゥキオス、学者にして医者は、来て、松明を持って、黙って見とれた」。名前のダドゥキオスは、「松明を持つ人」という言葉にかけてある。
:::

// 観光案内。
// 券売所の掲示（開いている墓は日ごとの掲示）。ふつうの券のほかに、ラムセス6世の墓とセティ1世の墓の別の券（二人で EGP 440 と 4,000。出来事の入場料に入れた）。
// 谷の上の峰クルンと、峰の女神メレトセゲル（沈黙を愛する女）。ラシードが話す。
=== eg_luxor_valley_of_kings_guide ===
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
墓に入るには、墓ごとの券が要る。ラシードと三人で、谷の入口の券売所まで戻った。
# speaker: narrator
券売所の横に、その日に開いている墓の名前を書いた掲示があった。
# speaker: narrator
彼女は掲示の前で、名前を指で一つずつたどった。上から下まで。もう一度、上から。
# speaker: heroine
# emotion: surprised
開いてるお墓、毎日ちがうんだ。……お墓にも、お休みの日があるんだね
# speaker: narrator
ふつうの券のほかに、別の券を二種類、二枚ずつ買った。ラムセス6世の墓と、セティ1世の墓。
# speaker: narrator
セティ1世の墓の券は、一人二千ポンドだった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
二千……！　ふつうの券より、ずっと高い
# speaker: eg_rashid
高い墓ほど、黙って見る値打ちがある。……と、自分に言い聞かせている
# speaker: narrator
谷の上に、ピラミッドのような形の峰が、ひとつそびえていた。
# speaker: heroine
あの山、ピラミッドみたい。……あれも、誰かが作ったのかな
# speaker: eg_rashid
あれは、神が作ったほうだ。今の名はクルン。角、という意味だ
# speaker: eg_rashid
昔は、あの峰に女神が住んでいた。コブラの姿の、メレトセゲル。……「沈黙を愛する女」という名だ
# speaker: heroine
# emotion: teasing
沈黙を愛する……。ハサンさんの、守り神みたい
# speaker: eg_rashid
墓を掘った村の者たちが、拝んでいた女神だ。悪いことをした者には毒をくれて、謝れば、許してもくれたそうだ
# speaker: eg_rashid
……あの男が峰の下で黙っているのも、案外、そのへんの縁かもしれん
->->

// ───── 本筋。
// クイズ：1 KV9 の旅人の落書き／2 KV9 の天井のヌト／3 KV17 の井戸と鉄砲水／4 KV17 の門の書の世界の人々／5 KV17 の天の牝牛の書の赤いビール／6 外で、職人の出勤簿。
// 墓の中では、ハサンの言葉は記録簿に書いた字（# letter: note）。外では話す。ラシードは、墓の中でときどき声が大きくなり、記録簿の「静かに」を見せられる。
// 頭の # on_done: で、会話の手がかり eg_clue_luxor_kv9_dadouchios を渡す。
=== eg_luxor_main_valley_of_kings_battle ===
# scene
# title: 黙って、見とれた
# on_done: count luxor_stories
# on_done: clue eg_clue_luxor_kv9_dadouchios
# person: eg_hasan
# observe: luxor_valley_of_kings
-> eg_luxor_valley_of_kings_guide ->
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
ラムセス6世の墓の入口は、谷の道に向かって、大きく口を開けていた。隠すつもりなど、少しもない入口だった。
# speaker: narrator
# term: eg_term_scarab
入口の上に、大きな太陽の円盤。中に、フンコロガシと、羊の頭の太陽神がいる。その両側に、ひざまずいた二人の女神。
# speaker: narrator
入口から少し離れた日よけの下に、ハサンがいた。こちらを見て、小さくうなずく。
# speaker: eg_hasan
# introduce: eg_hasan
来たか。ここは、墓の口から離れてるから、話せる
# speaker: eg_hasan
この墓は、ラムセス6世の墓だ。でも、掘り始めたのは5世だ。5世がここに葬られて、そのあと、叔父の6世が、自分の墓にした
# speaker: eg_rashid
甥の墓を、叔父が使い直した。……つまり、中古だな
{ cond("done eg_cairo_date_nmec"):
    # speaker: heroine
    # emotion: teasing
    文明博物館のアズィーザさんが言ってた。ラムセス2世の棺も、借り物だったって。……王さまって、意外と、お下がりを使うんだね
}
# speaker: eg_hasan
中に入ったら、俺は書く。読めない字は、聞くな。見ろ
# speaker: narrator
ハサンは記録簿を脇にはさんで、先に階段を下りていった。

# speaker: narrator
# quiet: line
中に入ると、音が消えた。
# speaker: narrator
まっすぐな通路が、ずっと奥まで下っていく。左の壁にも、右の壁にも、天井にも、すきまなく絵と字が描かれていた。
# speaker: narrator
黄色。赤。青。黒。……色が、きのう塗ったみたいに、強い。
# speaker: narrator
ハサンが、記録簿をこちらに向けた。
# speaker: narrator
# letter: note
塗り直してない。三千年前の色。
# speaker: narrator
{heroine_name}は、声を出さずに、口だけで「うそ」と言った。
# speaker: narrator
片側の壁には、蛇が門の前でとぐろを巻いている絵が、何度も出てくる。ハサンが、その一つを鉛筆で指してから、書いた。
# speaker: narrator
# letter: note
冥界の門。どの門にも、どの蛇にも、名前がある。
# speaker: narrator
# letter: note
名前を知らないと、通れない。
# speaker: narrator
彼女はしばらく蛇の絵を見て、それから、ハサンの記録簿を指さし、自分の胸を指さして、にっこりした。
# speaker: narrator
……ハサンさんの名前は、もう知ってるから、通れる。たぶん、そう言いたいのだと思う。
# speaker: narrator
ハサンは、少しだけ口の端を動かした。それから、鉛筆で、壁のずっと上のほうを指した。
# speaker: narrator
絵の上に、黒いインクで、細い字がいくつも走り書きされていた。この墓の字とは、形がまるでちがう。
# speaker: narrator
# letter: note
ギリシャの字。二千年くらい前の、旅人の落書き。
# speaker: narrator
# letter: note
そのころは、通路が途中まで埋まってた。床が高かった。だから、落書きは上にある。
# speaker: eg_rashid
二千年前の、観光客か
# speaker: narrator
ラシードの声が、通路の奥まで響いた。ハサンが、記録簿の最初の頁を開いて、黙ってラシードに向けた。
# speaker: narrator
# letter: note
静かに。
# speaker: narrator
ハサンは、もう一枚頁をめくって、こちらに向けた。
# speaker: narrator
# letter: note
旅人が書いた言葉。一つ、当ててみろ。

::: quiz eg_luxor_valley_of_kings_kv9_graffiti
difficulty: easy
question: ラムセス6世の墓の壁の上のほうに、二千年ほど前の旅人たちが、ギリシャ語などで落書きを残しています。この墓に本当に書かれている一文は、どれでしょう？
answer: 「ここは偉大なラムセス6世の墓。その名を覚えて帰れ」
answer: 「ヒエログリフが読めない！」
answer: 「王の呪いがこわいので、ここで引き返した」
correct: 2
hint: 旅人たちは、この墓が誰の墓なのか、ちゃんと分かっていませんでした。
right: ラムセス6世の墓には、紀元前1世紀から紀元4世紀ごろの、千ほどの落書きが残っています（数えた資料では995）。多くはギリシャ語で、ラテン語やエジプトの民衆文字、コプト語のものもあります。その中に「ヒエログリフが読めない！」と書いた人がいます。そのころの旅人は、この墓を、トロイア戦争の英雄メムノンの墓だと思っていました。いちばん多い落書きは、旅人の名前です。「石棺のほかは、何も気に入らなかった！」と書いた人もいました。
wrong: 本当に書かれているのは「ヒエログリフが読めない！」です。そのころの旅人は、この墓をトロイア戦争の英雄メムノンの墓だと思っていて、ラムセス6世の名は知りませんでした。呪いをこわがる話も、ずっと後の時代のものです。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: narrator
    ハサンが、記録簿の端に、小さく丸を描いた。
- else:
    # speaker: narrator
    ハサンは首を振って、壁の上の、短い一行を鉛筆で指した。
}
# speaker: narrator
# letter: note
「ヒエログリフが読めない！」
# speaker: narrator
彼女は口を押さえて、肩をふるわせた。二千年前の誰かと、今、まったく同じ顔をしていたのだと思う。
# speaker: narrator
ハサンは、少し奥の壁の、もう一つの落書きを指した。それから、ゆっくり、長めに書いた。
# speaker: narrator
# letter: note
「わたし、ダドゥキオス、学者にして医者は、来て、松明を持って、黙って見とれた」
# speaker: narrator
# letter: note
名前が「松明を持つ人」という言葉にかけてある。しゃれだ。
# speaker: narrator
# letter: note
いちばん好きな落書きだ。
# speaker: narrator
彼女は、その一行を、しばらく見上げていた。
# speaker: narrator
二千年前の医者が、松明を持って、ここで黙って立っていた。たぶん、今の自分たちと、同じ所で。
# speaker: eg_rashid
……二千年前の医者に、黙れと言われるとはな
# speaker: narrator
今度はラシードも、ちゃんと、ささやき声だった。

# speaker: narrator
通路の終わりの広間には、王が神々の前に立つ絵がいくつもあった。その中に、コブラの姿の女神がいた。
# speaker: narrator
ハサンが、女神を指して、それから、真上を指した。天井のずっと向こう、峰のほうを。
# speaker: narrator
# letter: note
メレトセゲル。上の峰の女神。
# speaker: narrator
彼女は、さっきラシードから聞いた名前を思い出したらしい。壁の女神と、ハサンの顔を、見比べていた。
# speaker: narrator
広間の天井には、体を長く長く伸ばした女神が、天井の端から端まで横たわっていた。
# speaker: narrator
その体の中に、太陽と星と舟が、びっしり描かれている。
# speaker: narrator
次の通路を下り、また下りて、いちばん奥の部屋に出た。
# speaker: narrator
# quiet: line
天井が、丸く高い。
# speaker: narrator
見上げると、その天井いっぱいに、さっきと同じ女神が、二人並んで、弓なりに体を伸ばしていた。
# speaker: narrator
手の先と足の先で、天井の端と端に触れている。
# speaker: narrator
二人の体の中を、小さな赤い円が、点々と進んでいく。
# speaker: narrator
# letter: note
空の女神、ヌト。
# speaker: narrator
# letter: note
口のところを見ろ。足のところを見ろ。

::: quiz eg_luxor_valley_of_kings_nut_ceiling
difficulty: medium
question: ラムセス6世の玄室の天井いっぱいに、空の女神ヌトが二人並んで、弓なりに体を伸ばしています。体の中には、太陽が点々と描かれています。ヌトは、夕方の太陽をどうすると考えられていたでしょう？
answer: 口から飲み込み、夜のあいだ体の中を旅させて、朝にまた産む
answer: 腕に抱いて天の果てまで運び、朝まで眠らせる
answer: 細かく砕いて夜空にまき、それが星になる
correct: 1
hint: 太陽は、毎朝、生まれたてでした。
right: 空の女神ヌトは、夕方に太陽を飲み込み、夜のあいだ体の中を通らせて、朝に産むと考えられていました。日の入りはヌトに飲み込まれること、日の出はヌトから生まれることです。ラムセス6世の玄室の丸い天井には、昼の書と夜の書が描かれ、それを二人のヌトが囲んでいます。王も、太陽と同じように、夜明けに生まれ変わることを願いました。
wrong: ヌトは、夕方に太陽を飲み込み、夜のあいだ体の中を通らせて、朝に産むと考えられていました。玄室の天井の二人のヌトは、昼の書と夜の書を囲んでいます。王も、太陽と同じように、夜明けに生まれ変わることを願いました。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: narrator
    ハサンが、また小さく丸を描いた。
- else:
    # speaker: narrator
    ハサンは鉛筆で、女神の口から、体の中の赤い円をたどって、足の先までなぞってみせた。
}
# speaker: narrator
# letter: note
夕方に飲む。朝に産む。毎日。
# speaker: narrator
彼女は、天井の女神の口のあたりから、足の先まで、ゆっくり目でたどった。
# speaker: narrator
それから、両手を口の前で開いて、ぱくっと閉じてみせた。夕日を飲むまね。……真顔で。
# speaker: narrator
ラシードが、天井ではなく、いちばん奥の壁を見ていた。
# speaker: narrator
奥の壁の前に、柱が二本ある。でも、柱は壁から離れきっていない。半分、壁にくっついたままだった。
# speaker: narrator
ラシードは、杖がわりの傘で柱を指し、声を出さずに、口だけで言った。
# speaker: narrator
……彫りかけだ。
# speaker: narrator
掘りきる前に、王が死んだのか。仕事が間に合わなかったのか。ハサンは何も書かなかった。

# speaker: narrator
玄室を出る前に、{heroine_name}が、こちらの袖を引いた。
# speaker: narrator
声を出さずに、手のひらを上にして、と身ぶりで言う。差し出すと、彼女は人さし指で、こちらの手のひらに字を書きはじめた。
# speaker: narrator
一画。二画。三画。……くすぐったい。何の字か、さっぱり分からない。
# speaker: narrator
彼女は書き終えると、首をかしげて、こちらの顔をのぞきこんだ。読めた？　と目が言っている。
* [「もう一回」と、手のひらを差し出す # option: palm_again]
    # profile: attentive
    { romance_result == "negative":
        # speaker: narrator
        彼女は少しむっとした顔で、さっきより速く書いた。……ますます読めない。
        # speaker: narrator
        最後に、手のひらをぺちんとたたかれた。
    - else:
        # speaker: narrator
        彼女は、ゆっくり、もう一度書いた。さっきより、ていねいに。一画ずつ、こちらの目を見ながら。
        # speaker: narrator
        ……それでも、読めない。読めないまま、手のひらだけが熱くなった。
    }
* [彼女の手を取って、手のひらに書き返す # option: palm_back]
    # profile: bold
    { romance_result == "negative":
        # speaker: narrator
        彼女はくすぐったそうに手を引っこめて、こちらをにらんだ。……お墓の中で、ずるい。そういう顔だった。
    - else:
        # speaker: narrator
        彼女の手のひらに、一文字だけ書く。
        # speaker: narrator
        彼女は目を丸くして、それから口を押さえて、肩をふるわせた。……声を出さずに笑うのは、難しいらしい。
    }
* [分かったふりをして、深くうなずく # option: palm_nod]
    # profile: playful
    { romance_result == "negative":
        # speaker: narrator
        彼女は、ぜったい読めてない、という目で、こちらをじっと見た。それから、そっぽを向いた。
    - else:
        # speaker: narrator
        彼女はうたがわしそうに目を細めて、それから、こちらの手のひらに、大きく「？」を書いた。
        # speaker: narrator
        今度のは、読めた。
    }
-
# speaker: narrator
ハサンは、見なかったことにするように、天井のヌトを見上げていた。それから、記録簿に一行だけ書いて、こちらに向けた。
# speaker: narrator
# letter: note
出る。

# speaker: narrator
外に出ると、光が白く、まぶしかった。
# speaker: heroine
# emotion: smile
……ぷはっ。もう、声、出していいんだよね？
# speaker: heroine
# reaction: heroine,happy,sparkle
すごかった。色も、天井も。……あと、二千年前の人が、わたしと同じこと思ってた
# speaker: heroine
# emotion: teasing
……さっきの字、読めなかったでしょ
# speaker: heroine
# emotion: teasing
いいの。ヒエログリフと同じ。読めなくても、ちゃんと書いてあるの

// ───── セティ1世の墓（KV17）へ。
# speaker: narrator
ハサンについて、谷の奥の、細い枝道へ入った。
# speaker: eg_hasan
次は、セティ1世の墓だ。この谷でいちばん長い。入口から奥まで、百三十七メートルある
# speaker: eg_hasan
見つけたのは、ベルツォーニというイタリアの男だ。一八一七年。雨が降ると水が集まる窪みを、勘で掘らせた
# speaker: eg_rashid
もとは、ロンドンの見世物小屋や大通りで、力自慢の芸をしていた男だ。二メートルを超える大男でな
# speaker: heroine
# reaction: heroine,surprised,question
力持ちの人が、お墓を見つけたんですか
# speaker: eg_hasan
ベルツォーニは、字が読めなかった。……誰も読めなかった。読み方が分かるのは、五年あとだ
# speaker: eg_hasan
だから、読めないまま、壁の絵を写して、本にした
# speaker: eg_hasan
……中には、自分で勝手に付けた名前が、いろいろある。見れば、分かる
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # emotion: teasing
    サッカラでも、そうでした。階段のピラミッドの王さまの「ジェセル」って名前、千年あとに来た人たちの呼び名なんだって
    # speaker: eg_hasan
    名前は、あとから来た者が付ける。……王でも、墓でもな
}
# speaker: narrator
セティ1世の墓の口の前で、ハサンは、もう何も言わなくなった。

# speaker: narrator
# quiet: line
階段を下りると、空気がひやりとした。
# speaker: narrator
壁の絵は、彩色した浮き彫りだった。王の顔の線、神々の指の一本一本まで、石から浮き上がっている。
# speaker: narrator
階段の天井に、名前のついた神々が、ずらりと並んでいた。
# speaker: narrator
# letter: note
全部、太陽。太陽の、別の名前。七十いくつある。
# speaker: narrator
彼女は指を折って数えはじめ、十を過ぎたところで、あきらめた。
# speaker: narrator
通路を下りきった所で、足もとが、急になくなった。
# speaker: narrator
深い縦穴が、通路をふさいでいた。今は渡し板がかかっているが、のぞくと、底が暗い。
# speaker: narrator
# letter: note
井戸。

::: quiz eg_luxor_valley_of_kings_well_flood
difficulty: medium
question: セティ1世の墓の通路の途中に、深い縦穴（「井戸」と呼ばれます）が口を開けています。盗人を止めるためのほかに、この穴が、もともと防ぐためのものだったと考えられているのは、何でしょう？
answer: 王の名を消しに来る、次の王の職人たち
answer: 夏の暑さで、壁の色があせること
answer: まれな大雨のとき、谷に流れ込む鉄砲水
correct: 3
hint: この墓は、雨が降ると水の集まる窪みで見つかりました。
right: 王家の谷のたいていの墓には、この「井戸」があります。初めは、まれな大雨で谷に流れ込む鉄砲水を、墓の奥へ入れないための本当の堰だったのかもしれない、と考えられています。後の時代には、魔法の意味を持つ穴になったようです。1817年、ベルツォーニはこの井戸で足を止めました。古代の盗人が残した縄が、さわっただけで粉になったと言います。盗人は、縄で井戸を越えていたのです。ベルツォーニは次の日、長い材木を渡して、向こう側へ進みました。
wrong: もともとは、まれな大雨のときに谷へ流れ込む鉄砲水を、墓の奥へ入れないための堰だったのかもしれない、と考えられています。後には、魔法の意味を持つ穴になったようです。ベルツォーニは、ここで古代の盗人の縄を見つけました。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: narrator
    ハサンが、記録簿の端に、また丸を描いた。
- else:
    # speaker: narrator
    ハサンは、記録簿に、波の線を何本か引いてみせた。
}
# speaker: narrator
# letter: note
水。この谷の、いちばんの敵。
# speaker: narrator
# letter: note
ベルツォーニが、水を止めてた瓦礫をどけた。あとで、水が入った。
# speaker: narrator
ハサンは、壁の計器を指でたたいて、そこに出ている数字を写した。それが自分の仕事だと言うように。
# speaker: narrator
井戸の部屋の天井は、深い青に、黄色い星がいくつも散っていた。
# speaker: narrator
壁には、王が神々の前に立つ絵。その中に、さっきの峰の女神もいた。
# speaker: narrator
彼女はコブラの女神を見つけると、指でさして、それからハサンを指して、こっそり笑った。

# speaker: narrator
渡し板を越えると、四本の柱の広間に出た。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_peoples # exhibit_focus: 0.01 0.24 0.55 0.72
壁の下の段に、人の行列が描かれていた。四人ずつ組になって、同じ向きに歩いていく。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_peoples # exhibit_focus: 0.56 0.27 0.43 0.72
組ごとに、服も、髪も、肌の色もちがう。赤い帯を肩にかけた人たち。頭に羽を挿して、腕に入れ墨をした、模様の衣の人たち。
# speaker: narrator
# letter: note
ベルツォーニは、これを、王が連れて帰った捕虜の行列だと思った。
# speaker: narrator
# letter: note
本の題にも、そう書いた。
# speaker: narrator
ハサンは、行列の先頭を鉛筆で指した。ハヤブサの頭の神が、行列を導いている。

::: quiz eg_luxor_valley_of_kings_four_peoples
difficulty: hard
question: 柱の広間の壁に、服も髪も肌の色もちがう人たちが、四人ずつ組になって歩いています。見つけたベルツォーニは「王が連れ帰った捕虜の行列」だと考えました。「門の書」のこの場面に、本当に描かれているのは何でしょう？
answer: 王に貢ぎ物を届けに来た、よその国の使いたちの列
answer: 神ホルスに導かれて、あの世へ向かう、エジプトの人・アジアの人・ヌビアの人・リビアの人
answer: 王の墓を掘るために集められた、外国の職人たちの列
correct: 2
hint: 行列の先頭にいるのは、王ではなく、ハヤブサの頭の神です。
right: 「門の書」の第5時間の、下の段の場面です。ハヤブサの頭の神ホルスが、四人ずつの組を、あの世へ導いていきます。組は、エジプトの人、アジアの人、ヌビアの人、リビアの人。そのころのエジプトの人が知っていた、この世のすべての人です。同じ段には「一生」を意味する字が書かれていて、どの人も、あの世へ迎えられ、その旅をすると考えられていました。字が読めなかったベルツォーニは、図版に「ユダヤ人の行列」「エチオピア人とバビロニア人の捕虜」と題を付けました。
wrong: 描かれているのは、神ホルスに導かれてあの世へ向かう、エジプトの人・アジアの人・ヌビアの人・リビアの人です。そのころのエジプトの人が知っていた、この世のすべての人が、あの世へ迎えられると考えられていました。捕虜の行列だと思ったのは、字が読めなかったころのベルツォーニです。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: narrator
    ハサンが、丸を描いた。今度の丸は、少し大きかった。
- else:
    # speaker: narrator
    ハサンは、行列の先頭の神と、うしろの人たちを、鉛筆で線につないでみせた。
}
# speaker: narrator
# letter: note
捕虜じゃない。みんな、あの世へ行く。エジプト人も、よその国の人も。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_peoples # exhibit_focus: 0 0 1 0.3
彼女は、行列の上の字の帯を、端から端まで、ゆっくり見ていた。読めない字を、読めないまま。
# speaker: narrator
それから、こちらの手のひらに、また指で何か書いた。今度は短い。二画くらい。
# speaker: narrator
……やっぱり、読めない。でも、たぶん、いい意味だと思う。

# speaker: narrator
広間から、さらに下る通路に入った。
# speaker: narrator
壁に、ところどころ、四角くえぐられた跡があった。絵の途中で、壁が、きれいな四角に切り取られている。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_hathor # exhibit_focus: 0.12 0.03 0.36 0.23
残っている壁に、牛の角と日輪の冠をかぶった女神が描かれていた。王の前に立ち、片手で、王の手を取っている。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_hathor # exhibit_focus: 0.3 0.3 0.22 0.13
もう片方の手で、王に、何か首飾りのような物を差し出していた。
# speaker: narrator
# letter: note
ハトホル。首飾りは、メナト。守りのしるし。
# speaker: narrator
# letter: note
ベルツォーニは、「イシスが英雄を迎える」と題を付けた。
# speaker: narrator
彼女は、女神と王のつないだ手を、じっと見ていた。
# speaker: narrator
# exhibit: eg_exhibit_luxor_kv17_hathor # exhibit_focus: 0.38 0.56 0.14 0.13
……手、つないでる。声を出さずに、唇がそう動いた。
# speaker: narrator
ラシードが、四角くえぐられた跡の前で、足を止めていた。
# speaker: narrator
ハサンが書いて、ラシードに見せた。ラシードはそれを読んで、こちらにも見せてくれた。
# speaker: narrator
# letter: note
シャンポリオン。字を読めるようにした男。この通路の女神を、壁ごと切って、持っていった。
# speaker: narrator
# letter: note
今は、パリと、フィレンツェにある。
# speaker: narrator
ラシードは、えぐられた跡の縁を、指でなぞるようにした。さわりはしなかった。
# speaker: narrator
読めなかった男は、壁を写して帰った。読めた男は、壁を切って帰った。……ラシードの顔は、そう考えているように見えた。

# speaker: narrator
通路のいちばん奥に、玄室があった。
# speaker: narrator
丸い天井は、黒に近い青だった。そこに、星をつないだ動物たちが描かれている。カバ。ワニ。ハヤブサの頭の人。牛。
# speaker: narrator
天井の下の、床の真ん中に、何もない場所があった。
# speaker: narrator
# term: eg_term_alabaster
ハサンが書いた。
# speaker: narrator
# letter: note
王の石棺が、あった所。白いアラバスター。光を当てると透けた。
# speaker: narrator
# letter: note
今は、ロンドン。ベルツォーニが運んだ。縁に、自分の名前を彫った。Nの字が、裏返し。
# speaker: narrator
彼女は思わず吹き出しかけて、両手で口を押さえた。ハサンが、記録簿の「静かに」の頁を、そっと開いた。
{ cond("done eg_cairo_date_nmec"):
    # speaker: narrator
    彼女が、ハサンの記録簿の余白を指で借りて、何か書いた。ハサンがうなずいて、こちらに見せてくれた。
    # speaker: narrator
    # letter: note
    ラムセス2世も、ここにいた？
    # speaker: narrator
    # letter: note
    いた。墓が荒らされたあと、神官が、息子を父の墓に移した。しばらく、親子で。
    # speaker: narrator
    彼女は、文明博物館で聞いた話を、ここで確かめたのだと思う。天井の星の動物たちを見上げて、小さくうなずいた。
}
# speaker: narrator
玄室の脇に、小さな部屋が口を開けていた。中の四方の壁いっぱいに、字と絵が書かれている。
# speaker: narrator
壁に、大きな牛の絵があった。体に星をちりばめた牛の腹を、一人の神が、両腕を上げて支えている。
# speaker: narrator
# letter: note
天の牝牛の書。人間が、滅ぼされかけた話。
# speaker: narrator
# letter: note
太陽の神ラーが年をとって、人間たちが言うことを聞かなくなった。ラーは、娘の女神を送った。
# speaker: narrator
# letter: note
女神は、止まらなかった。

::: quiz eg_luxor_valley_of_kings_red_beer
difficulty: medium
question: 玄室の脇の小部屋の壁いっぱいに、「天の牝牛の書」が書かれています。年老いた太陽神ラーに人間たちが背き、ラーは娘の女神を送って罰させました。ところが女神は、人を襲うのをやめません。ラーは、どうやって女神を止めたでしょう？
answer: ビールに赤い土を混ぜて血に見せ、夜のうちに野にまいて、女神を酔わせた
answer: ナイルの流れを逆にして、女神の行く道を水でふさいだ
answer: 夜を一晩だけ長くして、女神が眠っているあいだに隠れた
correct: 1
hint: 女神は、人の血を求めていました。
right: ラーは、ビールに赤い土を混ぜて血のように見せ、夜のうちにエジプトじゅうにまかせました。朝、女神はそれを見つけて飲み、酔って、おとなしく帰っていきました。人間は救われましたが、ラーは地上を離れ、空の女神ヌトの姿である天の牝牛の背に乗って、天へ去ります。それから、神と人は離れて暮らすことになりました。この話のいちばん完全な写しが、このセティ1世の墓の小部屋にあります。いちばん古い写しは、ツタンカーメンの金張りの厨子の内側です。
wrong: ラーは、ビールに赤い土を混ぜて血に見せ、夜のうちに野にまかせました。女神はそれを飲んで酔い、おとなしく帰っていきました。そのあとラーは、天の牝牛の背に乗って天へ去り、神と人は離れて暮らすことになりました。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: narrator
    ハサンが、記録簿の端に、丸を一つ足した。
- else:
    # speaker: narrator
    ハサンは、記録簿に、ジョッキのような形を描いて、赤い色鉛筆はないので、鉛筆で塗りつぶした。
}
# speaker: narrator
# letter: note
ビールで、人間が助かった。
# speaker: narrator
ラシードが、ハサンの鉛筆を借りて、その下に書き足した。
# speaker: narrator
# letter: note
乾杯の理由として、これ以上のものはない。
# speaker: narrator
彼女は、二人の書いた行を見比べて、声を出さずに、おなかを抱えた。
# speaker: narrator
牛の腹を支える神の絵を、彼女はもう一度見上げた。天へ去っていく神さまを、下から、ずっと支えている。
# speaker: heroine
# emotion: serious
……
# speaker: narrator
何か言いかけて、彼女は、口をつぐんだ。ここでは、言わないことにしたらしい。

# speaker: narrator
玄室の奥の床に、暗い穴が、さらに下へ口を開けていた。柵がしてあって、その先は入れない。
# speaker: narrator
ハサンが、少し長く書いた。
# speaker: narrator
# letter: note
トンネル。玄室の下を、もっと奥へ。百七十四メートル。
# speaker: narrator
# letter: note
何十年も、宝の部屋があると思われてた。掘りきったら、何もなかった。
# speaker: narrator
# letter: note
最後の一段は、半分だけ彫ってある。王が死んで、工事が止まったらしい。
# speaker: narrator
ハサンは、一度鉛筆を止めて、それから、もう一行書いた。
# speaker: narrator
# letter: note
途中の扉の柱に、字が書いてあった。「扉の柱を上げよ。通路を広げよ」。
# speaker: narrator
ラシードが、その行を、長いこと見ていた。
# speaker: narrator
王の名でもない。神の名でもない。現場の誰かが、次に来る誰かに書いた、仕事の指示。
# speaker: narrator
ラシードは、柵の向こうの暗がりに向かって、帽子を少し持ち上げた。
# speaker: narrator
ハサンが、記録簿を閉じた。

// ───── 外へ。職人の出勤簿、ラシードの弟子の話、ツタンカーメンの墓の入口。
# speaker: narrator
長い階段を上って、外に出た。谷の光が、まぶしい。
# speaker: eg_rashid
……ふう。百三十七メートル、下りて、上った。膝が、値上げを言いだしている
# speaker: heroine
# emotion: smile
聞かなかったことに、しておきます
# speaker: eg_rashid
助かる
# speaker: narrator
ラシードは日よけの下の石に腰を下ろして、ハサンを見上げた。
# speaker: eg_rashid
さて。外だ。……今度こそ、聞かせてもらおう。あの扉に字を書いた者たちは、どこの誰だった
# speaker: eg_hasan
峰の向こうに、村があった。墓を掘る職人と、その家族だけの村だ
# speaker: eg_hasan
峰を越えて、この谷に通う。仕事が終われば、また峰を越えて、村に帰る
# speaker: eg_hasan
そいつらの出勤簿が、残ってる。石のかけらに、インクで書いたやつだ

::: quiz eg_luxor_valley_of_kings_scorpion_sting
difficulty: medium
question: 王の墓を掘った職人たちの村から、3000年以上前の、40人の職人の出勤簿が見つかっています。石灰岩のかけらに、インクで書かれたものです。この出勤簿には、職人たちが休んだ日について、何が書かれているでしょう？
answer: どの休みの日にも、同じ一つの理由。王の墓の呪いがこわかった、と書かれている
answer: 誰が来たかだけ。休んだ理由は、一度も書かれていない
answer: 休んだ理由。サソリに刺された、目が悪い、といった、毎日の暮らしの理由
correct: 3
hint: 王の永遠の墓を作ったのも、毎日の暮らしを持つ人たちでした。
right: 大英博物館にある石灰岩のかけら（EA 5634）は、40人の職人の出勤簿です。ラムセス2世の治世39〜40年、前1250年ごろのもので、休んだ日に理由が書き込まれています。「目の病」が2人、「サソリにひどく刺された」が1人。家族の女性の月のものも、何人もの記録に繰り返し出てきます。紹介の記事は「ビールを造っていた」などの理由も挙げています。王の永遠の墓は、ふつうの暮らしを持つ人たちが作りました。
wrong: 出勤簿には、休んだ日の理由が書かれています。サソリにひどく刺された、目の病、家族の事情など、毎日の暮らしの理由です。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: eg_hasan
    サソリに刺された。だから休んだ。……三千年前も、同じだ
- else:
    # speaker: eg_hasan
    休んだ理由が書いてある。目の病。サソリにひどく刺された。……三千年前も、同じだ
}
# speaker: eg_rashid
サソリに刺されて、休んだ。……それでも、墓は仕上がった
# speaker: eg_rashid
その男の名は、残っているのか
# speaker: eg_hasan
出勤簿には、ある。墓の壁には、ない
# speaker: eg_rashid
……そういうものだ
# speaker: narrator
ラシードは、杖がわりの傘の先で、足もとの砂を一度だけつついた。
# speaker: eg_rashid
四十年、舟を買い付けてきた。ナビーラの工房の舟もだ
# speaker: narrator
ハーゼムの亡くなった祖母の工房だ。{heroine_name}の舟も、もとは、そこの棚にあった。
# speaker: eg_rashid
彫ったのは、ナビーラの亭主だった。だが、傷んだ舟を直していたのは、若い弟子だった
# speaker: eg_rashid
……その弟子の名を、わたしは四十年、聞きもしなかった
# speaker: heroine
# emotion: surprised
お弟子さんが、いたんですか
# speaker: eg_rashid
いた。口数の少ない若いのが。亭主が死んでからは、見なくなった
# speaker: eg_rashid
わたしは、彫った者の名だけを覚えて、舟の値をつけてきた
# speaker: eg_rashid
……さっきの扉の字を書いた者の名を知りたがる資格は、本当は、あまりない
# speaker: narrator
ハサンは何も言わずに、記録簿に、次の数字を書き込んだ。それから、ふと顔を上げた。
# speaker: eg_hasan
名前は、今から聞けばいい。生きてる者の名なら、聞ける
# speaker: narrator
ラシードは、少し驚いた顔でハサンを見て、それから、小さく笑った。
# speaker: eg_rashid
……墓の番に、言われるとはな
{
- quiz_score >= 5:
    # speaker: eg_hasan
    丸が、ほとんど埋まった。……歩いて谷を回る客でも、こうはいかない
- quiz_score >= 2:
    # speaker: eg_hasan
    知らなかったことは、覚えて帰れ。それでいい
- else:
    # speaker: eg_hasan
    ほとんど知らなかったか。……それでいい。知ってると思って来る客より、ずっといい
}
# speaker: narrator
谷の入口へ戻る途中、ハサンが、ラムセス6世の墓の口の、すぐ下の窪みを指さした。
# speaker: narrator
# term: eg_term_tutankhamun
低い石垣に囲まれた、小さな入口があった。
# speaker: eg_hasan
ツタンカーメンの墓だ
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
えっ。……こんなに、すぐ近くに？
# speaker: eg_hasan
さっきの6世の墓を掘った職人たちが、このすぐ上に、小屋を建てた。寝泊まりして、道具を置く小屋だ
# speaker: eg_hasan
ツタンカーメンの墓の入口は、その小屋の下に埋もれた。だから、そのあとの盗人には見つからなかった
# speaker: eg_hasan
# term: eg_term_howard_carter
三千年あとに、カーターが、小屋の跡をどけて掘った。それで、最初の一段が出た
# speaker: heroine
# emotion: serious
……名前の残らない人たちの小屋が、いちばん有名な王さまを、ずっと隠してたんだ
# speaker: eg_rashid
そういうものだ。……いちばん大事な仕事は、たいてい、誰の名もつかずに終わる
# speaker: narrator
{heroine_name}は、谷の上の峰を見上げた。それから、胸のバッグの上から、舟を押さえた。
# speaker: heroine
# emotion: serious
わたしの舟も、誰かが彫って、誰かが直したんだよね。……その人の名前、どこかに残ってるのかな
# speaker: narrator
ハサンは、記録簿を脇にはさんで、次の墓のほうへ歩いていった。日よけの下で、また何時間も、黙って数字を写すのだろう。
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……さっき、手のひらに書いた字。ヒント、ほしい？
    # speaker: heroine
    # emotion: teasing
    二文字。……それ以上は、言わない。お墓の中で書いたことは、お墓の中のことだから
- else:
    # speaker: heroine
    # emotion: teasing
    さっき手のひらに書いた字？　……教えない。ダドゥキオスさんだって、何を見とれたかまでは書いてないでしょ
}
-> observe ->
-> END
