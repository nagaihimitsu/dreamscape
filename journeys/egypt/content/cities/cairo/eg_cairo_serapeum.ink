INCLUDE modules.ink
-> DONE

// サッカラのセラペウム（聖なる牛アピスの地下の墓）の場所のファイル（拡張の単位 U3、2026-11-30）。
// 観光案内・推理クイズC（証拠連結。相手ペトラ）。観察はない（写真が届くまで。場面の頭に # observe: を書かない。下の ::: observation の欄は手がかりをまとめるだけ）。
// 設計：journeys/egypt/authoring/drafts/EXPANSION_DESIGN.md 2.2（主題「書いたのに、残らなかった記録」）。
// 2026-11-30 に作り直した（REWRITE_20261130.md 4章。反転の型 13「物の来歴が分かって、意味がひっくり返る」）。
// 事実の元：Wikipedia「Serapeum of Saqqara」「Auguste Mariette」「Aida」、観光・考古省 egymonuments.gov.eg「Saqqara」（2026-11-30 に開いた）。
// クイズの出典は quizzes/eg_cairo_special_c_serapeum_quiz.json、ケース資料の出典は tourism/catalog.json の各資料。
// - 「古代人には作れない謎の箱」の話は持ち込まない。相手の主張は「記録の有無」だけ。
// - 回廊の長さ・棺の数・マリエットの人物評（「国外に流さず守った」）は言わない。
// - 推理の一段：資料の2枚は、どちらも「書いた」とは書いていない。洪水で「失われた」メモと、人が「借りていった」日誌。
//   失われる物、借りられる物は、その前にそこにあった——で、「書かなかった」の主張が崩れる（第3問）。ヒントも「借りる」に目を向けさせるだけ。
// - 反転（物の来歴）：ペトラが持ってきた、四十年分の「返却本に挟まっていた物の箱」（彼女自身の物。3回目の書き直しで、インド編のデリーの
//   亡夫の地図と重ならないよう、亡き夫の箱をやめた）。最後に勤めた日に古い案内の本から出た、持ち主の分からない予定表と、そこに留めた
//   「…IDA」しか読めない切符。ペトラは持ち主を「イダ（推定）」と呼び、知らない人の予定表どおりに旅をしている。
//   予定表は「セラペウム」に線が三本、理由は書いていない。回廊の奥で、知らない客がアイーダの行進曲を口笛で吹き、同じ所で外す。
//   アイーダの短い筋書きを書いたのは、この回廊を見つけたマリエット（異説もある）。最後の幕は、暗い地下の部屋に閉じこめられて終わる。
//   予定表の線三本の意味がひっくり返る。ペトラは線の横に「理由：アイーダ（推定）」と書く。「夫の箱の打ち明け」はしない。隠していた本音の白状にもしない。
// - 彼女のしくじり（謝る拍にはしない）：「イダさん」を出典なしに「新婚旅行」と決めて、ペトラに仮説の札へ書かされ、署名までさせられる。
//   アイーダと分かった後、ペトラは自分の「イダ（推定）」にも、彼女の札にも線を引く（外れた推定も箱に残る）。
// - 笑い：「何ページ？」、パンを忘れて古本を買うペトラ、同じ所で外す口笛、二人で作った「イダさん」、口笛の客に「本を返したことがないか」聞きに行く。
// - マリエットの日誌は、今も戻らない（苦い一行は残す）。
// アイーダの事実：Wikipedia「Auguste Mariette」（1869年、総督の求めで、オペラの短い筋書きを書いた。ヴェルディがそれを受けて『アイーダ』に。
//   初演は1871年12月24日）、Wikipedia「Aida」（筋書きは「often attributed to」マリエット、異説あり。カイロの総督の歌劇場で初演。
//   第4幕の終わりは、ラダメスが暗い地下の部屋に封じられ、そこにアイーダが隠れている。第2幕に行進曲）。返却本の箱・予定表・切符は、ゲームの架空【仮定】。

::: observation cairo_serapeum
name: セラペウム
description: サッカラの砂の下の、聖なる牛アピスの墓の回廊。入口で、ドイツから来た女性が手帳をめくっている。
image_asset: eg_img_cairo_saqqara
clues: eg_clue_cairo_serapeum_flood eg_clue_cairo_serapeum_diary_lent eg_clue_cairo_serapeum_apis eg_clue_cairo_serapeum_coffins eg_clue_cairo_serapeum_mariette_grave
:::

::: clue eg_clue_cairo_serapeum_flood
observation: cairo_serapeum
kind: document
title: ブーラークの洪水
description: 1878年、ナイルの水が、ブーラークの博物館にあふれた。マリエットがまだ本にしないまま置いていたメモと絵の多くが、そのとき失われた。
:::

::: clue eg_clue_cairo_serapeum_diary_lent
observation: cairo_serapeum
kind: document
title: 返されなかった日誌
description: セラペウムの発掘の日誌の原本は、エジプト学者のウジェーヌ・グレボーが借りていった。返されることは、なかった。
:::

::: clue eg_clue_cairo_serapeum_apis
observation: cairo_serapeum
kind: document
title: アピスの牛
description: この地下の回廊に葬られたのは、聖なる牛アピス。メンフィスの神プタハの化身とされ、アピスはいつも1頭だけだった。死ぬと手厚く葬られ、次のアピスが探された。
:::

::: clue eg_clue_cairo_serapeum_coffins
observation: cairo_serapeum
kind: document
title: 石の棺
description: 回廊の脇の部屋に置かれた石の棺は、ふたを除いても、一つ約40トンある。
:::

::: clue eg_clue_cairo_serapeum_mariette_grave
observation: cairo_serapeum
kind: document
title: マリエットの墓
description: マリエットは、生涯をかけて集めた品々のそばに葬られることを望んだ。いまはタハリールのエジプト考古学博物館の庭に眠る。
:::

// ───── 観光案内。
// クイズの答え（マリエットが来た目的・砂から出たスフィンクスの頭）を先に言わない。彼女の問い「誰が、どうやって」で止める。
=== eg_cairo_serapeum_guide ===
# background: eg_bg_cairo_serapeum
# speaker: narrator
砂の上を、足首まで沈みながら歩いた。
# speaker: narrator
道はゆるく下っていき、その先の岩に、四角い入口が口を開けていた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_serapeum_guide_001
ここから、地面の下に入るんだ……
# speaker: narrator
入口の前に立つと、中から、ひんやりした空気が流れてきた。日の熱は、背中のほうに残っている。
# speaker: heroine
# voice: eg_cairo_serapeum_guide_002
聖なる牛の、お墓なんだって。アピスっていう牛
# speaker: heroine
# voice: eg_cairo_serapeum_guide_003
牛のために、こんなに大きなお墓。……どんな牛だったんだろう
# speaker: narrator
入口の先は暗く見えた。日に慣れた目には、奥の形がまだ分からない。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_serapeum_guide_004
でも、上から見たら、ただの砂だったよね。こんな所、誰が、どうやって見つけたんだろう
->->

// ───── 推理クイズC（証拠連結）。
// 地図に出る条件は頭の # when:（同じ台地のサッカラの本筋を先に終えた後。設計 2.5）。地図から行く場面（地図の出来事と同じID。地図から行くと始まる）。
// 出会い方は「灯りを貸す」：入口の内側で手帳を読みにくそうにしているペトラに、ヒロインが頼まれる前に携帯の灯りを向ける。
// 第1問・第2問は入口で、第2問の後に回廊の奥の石の棺の前へ移って、主張と資料と第3問。資料は第2問の後に2枚をつなぐ。
// 途中の選択（予定表の前）は効果なし。最後の選択（ヒロインへ）は、どれか1つが得にならないよう別々の軸にした。
=== eg_cairo_special_c_serapeum ===
# scene
# title: 日誌のない回廊
# when: done eg_cairo_main_saqqara_battle
# person: eg_petra
-> eg_cairo_serapeum_guide ->
# background: eg_bg_cairo_serapeum
# ambience: stop
# speaker: narrator
階段を下りきったところで、足が止まった。
# speaker: narrator
入口のすぐ内側に、白い髪の女性が立っている。小さな手帳を顔に近づけて、目を細めていた。
# speaker: narrator
外の光に慣れた目には、ここはまだ暗い。手帳の細かい字は、なおさらだろう。
# speaker: heroine
# voice: eg_cairo_special_c_serapeum_001
あの……よかったら
# speaker: narrator
# photo: eg_album_c128 # photo_caption: 頼まれる前の灯り
{heroine_name}は携帯の灯りをつけて、女性の手もとへ向けた。頼まれる前だった。
# speaker: eg_petra
# introduce: eg_petra
あら。……ありがとう。助かるわ
# speaker: eg_petra
ペトラです。ドイツから。三十八年、図書館で、人の探す本を探してきたの
# speaker: eg_petra
自分の探し物となると、このとおり。灯りも持たずに来てしまった
# speaker: heroine
# emotion: smile
# voice: eg_cairo_special_c_serapeum_002
ここ、日本の案内の本にも載ってました
# speaker: eg_petra
# photo: eg_album_c129 # photo_caption: 何ページ？
何ページ？
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: eg_cairo_main_saqqara_battle_001
えっ
# speaker: eg_petra
……ごめんなさい、癖なの。誰かが何か言うと、『その話、どこに書いてあるの？』って聞いてしまう
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_special_c_serapeum_003
たしか、百……何ページかでした
# speaker: eg_petra
『たしか』と『何』が入った出典は、初めて聞いたわ
# speaker: heroine
# voice: eg_cairo_special_c_serapeum_004
何を、探してるんですか
# speaker: eg_petra
この回廊を見つけた人の日誌。マリエットという人の。初めてここに入った日に、何を書いたか
{ cond("started eg_cairo_special_b_egyptian_museum"):
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_special_c_serapeum_005
    マリエットさん……。博物館の庭の、お墓の人だ
    # speaker: eg_petra
    そう。お墓の場所なら、どの本にも書いてある。……なのに
- else:
    # speaker: heroine
    # voice: eg_cairo_special_c_serapeum_006
    マリエットさん……
    # speaker: eg_petra
    タハリールの博物館のもとを作った人。お墓のことまで、どの本にも書いてある。……なのに
}
# speaker: narrator
ペトラは手帳を一枚めくり、また一枚戻した。
# speaker: eg_petra
ここに入った日のことは、彼自身の言葉では、どこにもない。三冊読んで、写して、まだ見つからない
# speaker: eg_petra
この旅はね、知らない人が決めた旅なの
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_c_serapeum_007
知らない人……？
# speaker: narrator
ペトラは脇に抱えていた平たい紙の箱を、階段の段に下ろした。角のすり切れた、靴の箱ほどの大きさ。十字に掛けた紐を、指でほどく。
# speaker: eg_petra
返ってきた本に、挟まっていた物の箱。勤めはじめた年からの分
# speaker: eg_petra
……旅に持ってくるものじゃないけれど、図書館に置いてくるのも違う気がして
# speaker: narrator
# photo: eg_album_c130 # photo_caption: 返ってきた本に挟まっていた物
中には、紙がぎっしり立ててあった。しおり代わりのバスの切符。古本屋の領収書。誰かの買い物の控え。押し花が一つ。どれも、挟んだ人の名前は書いていない。
# speaker: narrator
いちばん手前の一枚を、ペトラは灯りの下に出した。誰かの手書きの、旅の予定表だった。
# speaker: eg_petra
最後に勤めた日に、エジプトの古い案内の本から出てきたの。持ち主は分からない。……それで、来てみた
# speaker: eg_petra
ずっと、人の探す本を探してきたのよ。最後くらい、人の探してた場所を探したっていいでしょう
# speaker: narrator
# letter: note
ギザ。ルクソール。セラペウム。
# speaker: narrator
# photo: eg_album_c131 # photo_caption: セラペウムに、線が三本
「セラペウム」の下にだけ、線が三本、引いてあった。ほかには、何も書いていない。
# speaker: eg_petra
理由を書かない人ね。結論だけ書いて、線を引く。図書館の目録なら、落第よ
# speaker: narrator
# photo: eg_album_c132 # photo_caption: 錆びたクリップの「…IDA」
予定表の裏に、色のあせた小さな切符が、錆びたクリップで留めてあった。印刷は半分すれて、端の文字しか残っていない。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_c_serapeum_008
……IDA？
# speaker: eg_petra
持ち主の名前でしょうね。わたしは、イダさん、と呼んでいるの
# speaker: narrator
箱のふたの裏に、ペトラの几帳面な字で「持ち主：イダ（推定）」と書いてあった。
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_special_c_serapeum_009
イダさん、きっと若い女の人で、新婚旅行の予定だったんですよ
# speaker: eg_petra
出典は？
# speaker: heroine
# reaction: heroine,shy,sweat
# voice: eg_cairo_special_c_serapeum_010
……ありません
# speaker: narrator
ペトラは手帳の後ろから、名刺ほどの白い札を一枚抜いて、ペンと一緒に差し出した。
# speaker: eg_petra
なら、ここに。仮説の札。出典のない話は、図書館では札に書いて、仮の棚に置くの
# speaker: narrator
{heroine_name}は灯りを口にくわえかけて、やめて、こちらに渡した。札の上で、ペンが小さく迷った。
* [灯りを受け取って、札を照らす # option: hold_light]
    # speaker: narrator
    照らされた札に、{heroine_name}は丁寧な字で書いた。
* [札をのぞきこむ # option: read_note]
    # speaker: narrator
    のぞきこむと、{heroine_name}は札を手で隠した。それから、あきらめて見せた。
-
# speaker: narrator
# letter: card
イダさん＝新婚旅行（仮説）
# speaker: eg_petra
署名も
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_cairo_special_c_serapeum_011
署名も……
# speaker: narrator
# photo: eg_album_c134 # photo_caption: 署名も
ペトラは署名入りの札を受け取ると、箱の、切符の隣に立てた。紐は、まだ結ばなかった。
# speaker: eg_petra
……それより。あなたたち、マリエットのこと、どのくらい知ってる？
# speaker: heroine
# voice: eg_cairo_special_c_serapeum_012
ほとんど、知らないです。……ここを掘りに、エジプトへ来た人なんですか
# speaker: eg_petra
それなら、書いてある。……当ててみる？

::: quiz eg_cairo_serapeum_coptic
difficulty: easy
question: 「あの人は、掘るためにエジプトへ来たんじゃないの」と、女性は手帳を軽くたたきながら言います。1850年、マリエットは何をしにエジプトへ来ていたのでしょう？
answer: ルーヴル美術館のために、古いコプト語の写本を探して買うため。
answer: 聖なる牛アピスの、失われた墓を探すため。
answer: エジプトについての本のために、階段ピラミッドを描くため。
correct: 1
hint: 彼が探しに来たのは、地面の下の物ではなかった。図書館の棚に収まるような物だった。
right: マリエットは、ルーヴル美術館のために、質のよいコプト語の写本を探して買い集める役目を受け、1850年に初めてエジプトへ来ました。サッカラの墓地に心を引かれたのは、その後のことです。
wrong: アピスの墓を探しに来たのでも、ピラミッドを描きに来たのでもありません。マリエットは、ルーヴル美術館のためにコプト語の写本を買い集める役目で、1850年にエジプトへ来ていました。
:::

# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: eg_petra
    そう。本を探しに来た人が、牛のお墓を見つけてしまったの
- else:
    # speaker: eg_petra
    本よ。コプト語の古い写本を探しに来た人が、牛のお墓を見つけてしまったの
}
# speaker: eg_petra
目的と違うものを見つけたのね。……わたしと同じ
# speaker: eg_petra
パンを買いに出て、古本を三冊抱えて帰ってくるの。パンは忘れて
# speaker: heroine
# emotion: happy
# voice: eg_cairo_special_c_serapeum_013
ふふ。パン、忘れちゃうんだ
# speaker: eg_petra
毎回よ。それで夕食は、古本と水
# speaker: heroine
# voice: eg_cairo_special_c_serapeum_014
でも、本を探してた人が、どうして地面の下に
# speaker: eg_petra
それも、書いてある。ここからが、いちばん好きな所

::: quiz eg_cairo_serapeum_sphinx_head
difficulty: medium
question: 「じゃあ、本を探していた人が、どうして砂の下に行き着くの？」と彼女は尋ねます。マリエットをこの地下の回廊へ導いたものは何でしょう？
answer: コプト語の写本の一つの中で見つけた地図。
answer: 大雨の後に地面に開いた穴。
answer: 砂の中のスフィンクスの頭と、その後ろに並ぶスフィンクスの列。
correct: 3
hint: 砂の上に、何かが少しだけ出ていた。この回廊の入口まで、何が道しるべになった？
right: 1850年、マリエットは、動く砂丘から突き出たスフィンクスの頭を一つ見つけました。砂を払い、スフィンクスの並ぶ参道をたどっていくと、アピスの牛を葬った地下の回廊に着いたのです。初めて地下の墓に入ったのは、翌年の11月でした。
wrong: 写本の中の地図や、雨で開いた穴ではありません。砂丘から突き出たスフィンクスの頭を見つけたマリエットが、砂を払い、スフィンクスの並ぶ参道をたどって、この回廊に着きました。
:::

# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: eg_petra
    砂から、頭が一つ。払って、払って、並んだ道をたどったら、ここに着いた
- else:
    # speaker: eg_petra
    砂から突き出た、スフィンクスの頭よ。砂を払って、並んだ道をたどったら、ここに着いた
}
{ cond("done eg_cairo_main_great_sphinx_battle"):
    # speaker: heroine
    # emotion: happy
    # voice: eg_cairo_special_c_serapeum_015
    また、砂から出てくるスフィンクスだ
    # speaker: narrator
    ギザで見た大きな顔を、{heroine_name}は思い出しているらしかった。
- else:
    # speaker: heroine
    # emotion: surprised
    # voice: eg_cairo_special_c_serapeum_016
    砂の上に、顔だけ出てたんだ……
}
# speaker: narrator
箱を抱え直したペトラのあとについて、回廊の奥へ歩いた。
# speaker: narrator
# photo: eg_album_c135 # photo_caption: 一つの石の棺
天井の高い通路が、まっすぐ続いている。両脇に部屋が並び、その一つに、大きな石の棺が置かれていた。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_special_c_serapeum_017
わ……。これ、全部、一つの石……？
# speaker: eg_petra
ふたを除いて、四十トンほど。……これも、書いてある
# speaker: eg_petra
でもね。こんなものを見つけた人が、その日の気持ちを、一行も残していないの
-> eg_cairo_special_c_serapeum_claim ->
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_c_serapeum_018
……わたしは、そう思いたくないです
# speaker: eg_petra
思いたくない、では、本にならないわ
# speaker: heroine
# voice: eg_cairo_special_c_serapeum_019
はい。だから、確かめさせてください。今度は、出典つきで
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_cairo_serapeum
    # speaker: eg_petra
    それは、ここに何があるかの話。わたしが知りたいのは、彼の言葉の行き先
    # speaker: heroine
    # voice: eg_cairo_special_c_serapeum_020
    言葉の、行き先……。どこかへ出ていった跡が、残ってる紙は
    -> stop
}
# background: eg_bg_cairo_serapeum
# speaker: narrator
ペトラは二枚を棺の縁に並べ、灯りをもう少し近くへ、と指で示した。{heroine_name}が携帯を傾ける。
# speaker: eg_petra
洪水で、失われた。……日誌は、借りていかれた
# speaker: narrator
# photo: eg_album_c136 # photo_caption: 「借りて」の字の上の指
ペトラの指が、「借りて」の字の上で止まった。
# speaker: eg_petra
借りられるのは、棚にある本だけ。……貸出のカウンターで、毎日、そう言ってきたのに
# speaker: eg_petra
……Ach so
# speaker: eg_petra
ごめんなさい、ドイツ語。『なるほど』って意味
# speaker: eg_petra
なら、聞くわ。彼の記録が、こんなに少ないのは、なぜ？

::: quiz eg_cairo_serapeum_lost_notes
difficulty: hard
question: 「書き留めていたなら、読めるはずでしょう」と彼女は言い張ります。二つの記録を合わせてください。マリエット自身の記録が、これほど少ししか残っていないのはなぜでしょう？
answer: 何も書き留めなかった。棺のことしか気にかけていなかった。
answer: 記録は書いたが、洪水が多くを失わせ、日誌は返されなかった。
answer: コプト語でしか書かなかったので、誰も記録を読めずにいる。
correct: 2
hint: 「失われた」「借りていった」という言葉に目を向ける。失われる物、借りられる物は、その前に、どこにあった？
right: 二つの資料を合わせると、マリエットの記録が少ない理由が見えます。彼は記録を書いていましたが、その多くを本にしないまま残しました。その多くは1878年、ナイルの水がブーラークの博物館にあふれたときに失われ、発掘の日誌の原本は、エジプト学者のグレボーが借りたまま返しませんでした。書かなかったのではなく、書いたものが、二つの道で消えたのです。彼が亡くなった翌年の1882年には、マスペロが、残った原稿をもとに『メンフィスのセラペウム』を一冊出しています。
wrong: マリエットは記録を書かなかったわけでも、コプト語でしか書かなかったわけでもありません。書いた記録の多くは1878年の洪水で失われ、発掘の日誌の原本は、借りた人が返さないままになりました。
:::

# background: eg_bg_cairo_serapeum
{ quiz_correct:
    # speaker: eg_petra
    書かなかったんじゃない。書いて、水と、返さない人の、二つの道でなくなった
- else:
    # speaker: eg_petra
    ……書いたのよ、彼は。それが、洪水と、返されなかった日誌の、二つの道でなくなった
}
{
- quiz_score == 3:
    # speaker: eg_petra
    満点。……閲覧室の机に、あなたたちの席を作っておきたいわ
- quiz_score == 2:
    # speaker: eg_petra
    二つ。出典を確かめる人の答え方ね
- else:
    # speaker: eg_petra
    一つ……。いいの。わたしも最初の年は、目録を間違えてばかりだった
}
# speaker: eg_petra
借りたまま返さなかった、グレボーさん。……わたしの図書館なら、とうに催促の手紙を三通、出しているわ
# speaker: narrator
そのとき、回廊のずっと奥から、口笛が聞こえてきた。
# speaker: narrator
どこかの客が、のんきに行進曲を吹いている。石の壁に跳ね返って、音は二重、三重になって届いた。
# speaker: narrator
そして、ある所で、ぴょこんと外れた。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_special_c_serapeum_021
……今、外しましたね
# speaker: eg_petra
外したわね。……しかも、堂々と
# speaker: narrator
# photo: eg_album_c137 # photo_caption: 同じ所で外れる口笛
口笛は、もう一度、頭から始まった。また同じ所で外れる。{heroine_name}が、こらえきれずに小さく噴き出し、慌てて口を押さえた。
# speaker: eg_petra
アイーダ。第二幕の、行進曲
# speaker: narrator
# photo: eg_album_c138 # photo_caption: 予定表と、石の棺と
言ってから、ペトラは箱から予定表を抜き出した。それから、目の前の石の棺を見た。それから、また予定表を見た。
# speaker: eg_petra
……アイーダの筋書きを、最初に書いたのが誰か、知ってる？
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_special_c_serapeum_022
え……
# speaker: eg_petra
マリエット。エジプトの総督に頼まれて、短い筋を書いた。1869年
# speaker: eg_petra
……と、されているの。別の人だという説もある。出典は、二つ見ないと
# speaker: eg_petra
最後の幕はね。暗い地下の部屋に閉じこめられて、終わるの。恋人と、二人で
# speaker: heroine
# emotion: serious
# voice: eg_cairo_special_c_serapeum_023
……ここ、みたい
# speaker: narrator
# photo: eg_album_c139 # photo_caption: 消せるように、薄く
ペトラは答えなかった。予定表を棺の縁に置き、鉛筆を出した。消せるように、薄く。
# speaker: narrator
三本の線の横に、小さな字で、一行。
# speaker: narrator
# letter: note
理由：アイーダ（推定）
# speaker: eg_petra
推定。……出典にはならない。でも、目録の備考には書ける
# speaker: narrator
# photo: eg_album_c140 # photo_caption: イダさんじゃなくて、アイーダ
ペトラは箱の中から、すれた切符を抜き出した。……IDA。灯りに近づけると、その前に、もう一文字ぶんの、かすれた跡があった。
# speaker: eg_petra
A。……イダさんじゃなくて、アイーダ
# speaker: narrator
# photo: eg_album_c141 # photo_caption: 外れた推定に、線を一本
ペトラは箱のふたを裏返し、自分の「持ち主：イダ（推定）」の上に、細い線を一本引いた。それから、{heroine_name}の札を抜いて、「新婚旅行」の上にも、同じ線を引いた。
# speaker: eg_petra
わたしの推定も、外れ。……二人そろって、イダさんを一人作ってしまったわね
# speaker: eg_petra
札に書いておくと、外れたことも、ちゃんと残るのよ
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_special_c_serapeum_024
……イダさん、ちょっと会ってみたかったな
# speaker: narrator
# photo: eg_album_c142 # photo_caption: 少しきつい結び目
ペトラは予定表と、切符と、線を引いた札を重ねて箱に戻し、紐を十字に掛け直した。結び目は、来たときより少しきつかった。
# speaker: narrator
奥の口笛が、三度目の頭に戻った。また同じ所で外れる。ペトラは箱を抱え上げた。
# speaker: eg_petra
念のため。あの人に、ドイツの小さな図書館に本を返したことがないか、聞いてくる
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_special_c_serapeum_025
えっ。あの人が、持ち主かもって……
# speaker: eg_petra
出典は、ないわ。だから、聞きに行くの
# speaker: narrator
# leave: enemy
# photo: eg_album_c143 # photo_caption: 口笛の主に聞きに行く
ペトラは灯りの礼を言い、箱を脇に抱え直して、回廊の奥へ歩いていった。足音と、口笛の主に何か問いかける声が、石の壁に長く残った。
# speaker: narrator
マリエットの日誌は、今も戻っていない。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_special_c_serapeum_026
新婚旅行の仮説、外れて、ちょっと残念。……でも、アイーダのほうが、いい話かも
# speaker: narrator
# item_out: eg_cairo_up_boat
{heroine_name}が胸のバッグから、白い帆の舟を出した。灯りの下で、舳先の目がこちらを見ている。
# speaker: narrator
# item_out: eg_cairo_up_boat
帆の結び目を、指でしばらくなぞっている。
# speaker: narrator
# photo: eg_album_c144 # photo_caption: 灯りの下の舟
何も言わずに、彼女は舟をバッグに戻した。
* [「何か、考えてる？」 # option: ask_write]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_special_c_serapeum_027
    ……まだ、内緒
    { cond("flag eg_letter_read_1"):
        # speaker: heroine
        # voice: eg_cairo_special_c_serapeum_033
        でも、手紙の分からない所も、推定でいいから、考えてみたくなった。外れても、札に残せばいいんだもんね
    - else:
        # speaker: heroine
        # voice: eg_cairo_special_c_serapeum_029
        でも、この舟がどこから来たのかも、推定でいいから、考えてみたくなった。外れても、札に残せばいいんだもんね
    }
* [「舟の目も、こっちを見てるね」 # option: front_sphinx]
    # rel: affection +1
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_special_c_serapeum_030
    ほんとだ。……マリエットさんの日誌も、どこかで、誰かをこんなふうに見てるのかな
* [彼女がバッグを閉じるまで、待つ # option: wait]
    # rel: trust +1
    # speaker: narrator
    バッグの留め金が、小さく鳴った。{heroine_name}は顔を上げて、こちらを見た。
    # speaker: heroine
    # voice: eg_cairo_special_c_serapeum_031
    待っててくれて、ありがと
-
# speaker: narrator
# ambience: default
階段を上ると、砂の照り返しが目にしみた。回廊の口から、まだかすかに、二人分の口笛が聞こえていた。
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_special_c_serapeum_032
ねえ。壁の彫りを写してたハーテムさんに日誌の話をしたら、探しに行っちゃいそうだね。論文、そっちのけで
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。
=== eg_cairo_special_c_serapeum_claim ===
# background: eg_bg_cairo_serapeum
# speaker: eg_petra
この回廊を見つけた人は、自分のことを、ほとんど書き残さなかった
# speaker: eg_petra
だから、ここで何があったかは、誰にも分からない。書かなかったことは、なかったのと同じよ
->->
