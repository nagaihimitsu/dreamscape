INCLUDE modules.ink
-> DONE

// ハトシェプスト女王葬祭殿の場所のファイル。観光案内・推理クイズC「四十二問目」（相手ワーエル、娘ヌール）・デート「付けひげの命令」。
// 設計：journeys/egypt/authoring/drafts/EXPANSION_DESIGN.md 2.3（推理クイズC）、STORY_DESIGN.md 5章（デート）、
// drafts/REWRITE_20261130.md（2026-11-30 の書き直し。推理クイズもデートも一から作り直した。同日の4回目で、推理クイズの型を替えた）。
// プントへの船旅と、像の壊され方の2025年の研究（ルクソール A4-1【解釈】）は推理クイズの答えなので、デートでは言わない。
// デートの芯は「付けひげ」（文化 S16）と「自分こそ正しい王だと語る壁」（A4-2 の後半）。
// - 「憎しみはなかった」と言い切らない（研究は迫害を否定していない。少なくとも一部は女王の遺したものを傷つけるためだったとも言う）。
// - 女王の名が削られた話は、前の調べになかった。2026-12-13の調べにある（authoring/research/egypt-myth-20261213/kawae-checks.md の K21、sites/luxor.md）。
// - ヌールとワーエルは架空の親子（実在の人の家族にしない）。

::: observation luxor_hatshepsut
name: ハトシェプスト女王葬祭殿
description: 崖の前の段々の葬祭殿。中段のテラスで、九歳の女の子が、女王の像を壊した昔の王さまに怒っている。父親は、本当にそうかな、と言う。
image_asset: eg_img_luxor_hatshepsut
clues: eg_clue_luxor_hatshepsut_break_points eg_clue_luxor_hatshepsut_ritual eg_clue_luxor_hatshepsut_reuse eg_clue_luxor_hatshepsut_found_1920s eg_clue_luxor_hatshepsut_father_amun
:::

::: clue eg_clue_luxor_hatshepsut_break_points
observation: luxor_hatshepsut
kind: document
title: 割れた所
description: トトメス3世の時代に壊された女王の像は、首・腰・ひざで割られている（2025年の研究。1922〜28年の発掘の記録を見直した）。
:::

::: clue eg_clue_luxor_hatshepsut_ritual
observation: luxor_hatshepsut
kind: document
title: 像の力を止める扱い
description: エジプト学で、像の「不活性化」と呼ばれる扱いがある。像を、折れやすい所で割って、像の力を止める（働かなくする）。エジプトの歴史を通じて、多くの王の像に行われた。
:::

::: clue eg_clue_luxor_hatshepsut_reuse
observation: luxor_hatshepsut
kind: document
title: 後の時代のかけら
description: 後の時代、女王の像の多くは、建材や道具として使われた。そのせいで、さらに壊れた。
:::

::: clue eg_clue_luxor_hatshepsut_found_1920s
observation: luxor_hatshepsut
kind: document
title: 1920年代の発掘
description: 1920年代、この葬祭殿のあるデイル・エル＝バハリの発掘で、ばらばらになった女王の像がたくさん見つかった。
:::

::: clue eg_clue_luxor_hatshepsut_father_amun
observation: luxor_hatshepsut
kind: document
title: 女王の生まれの壁
description: 中段の柱廊の壁で、女王は、父トトメス1世に跡継ぎに選ばれたうえに、本当の父はアメン神だと語り、自分こそ正しい王だと示している。
:::

// ───── 観光案内。
// 推理クイズの答え（設計はセンエンムト・プントへの船旅・割れ方）を先に言わない。
// 彼女はここで「女王の像は次の王に壊された」というよく聞く話を、自分の知識として持っている（推理クイズで、それが外れる）。
// 坂の上から、女の子の怒った声がして、対決へ続く。
=== eg_luxor_hatshepsut_guide ===
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
西岸の乾いた平地を進むと、道が崖に突き当たった。
# speaker: narrator
# photo: eg_album_l056 # photo_caption: 崖を背にした段
切り立った茶色の崖の前に、白い神殿が段になって重なっている。真ん中を、長い坂がまっすぐ上っていく。
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_hatshepsut_guide_001
わ……。崖まで、神殿の一部みたい
{ cond("done eg_luxor_date_hatshepsut"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_hatshepsut_guide_005
    二回目なのに、「わ」って言っちゃった
}
# speaker: narrator
ハトシェプスト女王葬祭殿。女王でありながら、ファラオになった人の神殿だ。
# speaker: heroine
# voice: eg_luxor_hatshepsut_guide_003
王さまになった、女王さま。……次の王さまに、像を壊されちゃった人だよね
# speaker: narrator
坂の下で、{heroine_name}は手で日差しをよけて、上の段を見上げた。白い柱の列が、一本ずつ光っている。
# speaker: narrator
坂を上りはじめたとき、上の段から、女の子の怒った声が降ってきた。
# speaker: eg_nour
# unnamed
悪いのは、その王さまでしょ！
->->

// ───── 推理クイズC（証拠連結）。
// 地図に出る条件は頭の # when:（デートと同じ）。地図から行く場面（地図の出来事と同じID。地図から行くと始まる）。
// 反転の型（2026-11-30 の4回目）：1「相手の方が正しかった」。正しかったのは、地味で慎重な父ワーエル。
//   間違っていたのは、分かりやすい悪者の話を持っていた娘ヌールと、彼女（ヒロイン）。
//   （インド編のマリアム廟「自信満々の父が間違え、娘が正しい」、メヘターブ・バーグの仕切り屋の女の子、
//    エジプト編のデイル「大人の話を子どもが正す」と重ならないように、向きを逆にした）
// - 人物：ワーエルは数の好きな銀行員で、問題文を二回読んでから答える。ヌールは九歳で、最後まで聞く前に答える（速いが、よく外す）。
// - 主張はヌールのもの（「首も腰もひざもばらばら。次の王さまが憎んでいた証拠」）。ワーエルは「本当に、そうかな」とだけ言う。
//   ヌールは彼女に「お姉さんも、そう思うでしょ？」と味方を求める。彼女はカルナックでも聞いた話で、しかも女の子が女王のために
//   怒っているので、つい「わたしも、そう聞いてる」と言ってしまう（父の側に付く理由ではなく、娘の側に付く理由）。
// - 資料2枚（割れた所＋力を止める扱い）を合わせると、ワーエルが正しい。彼女は短く認める（謝る拍は長くしない）。
//   ワーエルは勝ち誇らず、研究も迫害は否定していないと添える。「悪いやつがいたせい、なら、話に終わりがあるから」は、
//   悪者を欲しがる娘（と、子どものころの自分）を見て、父が言う。
// - 四十二問目は、答えの頁のないヌール自身の問題「女の子は、王さまになれる？」。今度は父が最後まで待って聞く。答えは書かない。
//   彼女は「なれるよ」と言いそうになって、言わない（「あの子の答えを、わたしが先に書いちゃう気がして」）。
// - 使わないこと：審判・助手などの役を振られる入り方。
=== eg_luxor_special_c_hatshepsut ===
# scene
# title: 四十二問目
# when: count luxor_stories >= 1
# person: eg_wael
# person: eg_nour
-> eg_luxor_hatshepsut_guide ->
# background: eg_bg_luxor_hatshepsut
# bgm: eg_expeditionary
# speaker: narrator
# photo: eg_album_l057 # photo_caption: 腕を組んだ九歳
中段のテラスに着くと、柱の陰で、女の子が腕を組んで立っていた。その前で、ポロシャツの男の人が、案内書を両手で持っている。
# speaker: eg_nour
# unnamed
だから、悪いのは次の王さま。女王さまの像を、ばらばらにしたんだから
# speaker: eg_wael
# introduce: eg_wael
……ばらばら、だったね。でも、それで憎んでたことになるかは、パパには、まだ分からない
# speaker: eg_nour
# unnamed
なるよ！
# speaker: narrator
女の子の声が、柱廊に跳ね返った。男の人はこちらに気づいて、困ったように笑った。
# speaker: eg_wael
すみません、にぎやかで。ワーエルです。アレクサンドリアから。こっちは娘のヌール、九歳
# speaker: eg_wael
旅の間、二人で英語のクイズを出し合ってるんです。今日までで四十一問。娘が二十一、わたしが二十
# speaker: eg_nour
パパは、問題を二回読むから遅いの
# speaker: eg_wael
ヌールは、一回目の途中で答えるから、よく外す。……よかったら、一緒にどうぞ。この案内書の後ろの三問です
# speaker: heroine
# emotion: smile
# voice: eg_luxor_special_c_hatshepsut_001
いいんですか？　じゃあ、少しだけ
# speaker: narrator
ワーエルは案内書を裏返し、最後の頁を指でたどった。一文目を読み、もう一度、頭から読み直す。
# speaker: eg_wael
さて、問題。この神殿を、設計したのは——
# speaker: eg_nour
女王！
# speaker: eg_wael
# photo: eg_album_l058 # photo_caption: まだ、半分
……まだ、半分なんだけどね

::: quiz eg_luxor_hatshepsut_senenmut
difficulty: easy
question: 「第1問！」ワーエルが案内書の後ろの頁を読みます。「この神殿は、崖を背に広いテラスを重ねて立っている。設計したのは誰？」
answer: 女王の父トトメス1世。女王が王座に就くずっと前に。
answer: センエンムト。アメン神の家令を務めた、位の高い役人。
answer: 女王自身。設計図の線を、全部ひとりで引いた。
correct: 2
hint: 建てさせた人と、図面を引いた人は、同じとは限らない。女王のまわりで仕事を支えた人を思い浮かべて。
right: 観光・考古省は、この葬祭殿を設計したのを、アメンの家令（神の財産を預かって管理する役）センエンムトとしています。女王のいちばん高い位の役人で、いちばん近い支え手だったとされる人です。
wrong: 女王の父トトメス1世でも、女王ひとりでもありません。観光・考古省によれば、設計したのはアメンの家令センエンムト。王ではなく、女王に仕えた役人でした。
:::

# background: eg_bg_luxor_hatshepsut
# speaker: narrator
ワーエルが、答えの頁を指でたどった。
{ quiz_correct:
    # speaker: eg_wael
    正解。センエンムト。……女王さまじゃなく、女王さまに仕えた人だ
- else:
    # speaker: eg_wael
    答えは、センエンムト。アメンの家令。……女王さまに仕えた人だ
}
# speaker: eg_nour
……今のは、なし
# speaker: eg_wael
今のは、ありだよ。二十一対二十一
# speaker: eg_nour
次は、わたしが読む。パパより速く読む
# speaker: narrator
# photo: eg_album_l059 # photo_caption: 結局、父と同じ速さ
ヌールが案内書を取り上げた。速く読もうとして、二回つかえて、結局、父と同じ速さになった。

::: quiz eg_luxor_hatshepsut_punt
difficulty: medium
question: ヌールが案内書を受け取って、ゆっくり読みます。「第2問。中段のテラスの壁で、女王の船が遠い国へ向かっている。それは、どの国？」
answer: クレタ。北の海をはるかに越えた島。
answer: ペルシャ。東の砂漠のはるか向こうの王国。
answer: プント。今のエリトリアのあたりにあったかもしれない国。
correct: 3
hint: 壁には、見たことのない家と動物が彫られている。エジプトの人にとって、それが珍しかったのはどこだろう。
right: 中段の柱廊の左側の壁に、プントへの遠征が描かれています。プントは今のエリトリアのあたりと考えられている国で、場所ははっきりしていません。壁には、その土地の人々と住まい、景色、持ち帰った宝と珍しい動物が記録されています。遠征は女王の治世9年（紀元前1471年ごろ）とされ、生きたままの没薬（もつやく）の木を31本持ち帰ったといいます。
wrong: クレタやペルシャではありません。中段の柱廊の壁に描かれた船旅の行き先はプント。今のエリトリアのあたりと考えられていますが、場所ははっきりしていません。
:::

# background: eg_bg_luxor_hatshepsut
{ quiz_correct:
    # speaker: eg_nour
    ……正解。プント
- else:
    # speaker: eg_nour
    答えは、プント。……すごく遠いところ
}
# speaker: narrator
# term: eg_term_punt
# photo: eg_album_l060 # photo_caption: プントへ向かう船の壁
ヌールが柱廊の壁へ駆けていった。舟と、見たことのない家と、人と動物が彫られている。
# speaker: eg_nour
こんな遠くまで船を出した女王さまを、次の王さまは、ばらばらにしたんだよ
-> eg_luxor_special_c_hatshepsut_claim ->
# speaker: eg_nour
お姉さんも、そう思うでしょ？　女の人なら
# speaker: narrator
# photo: eg_album_l061 # photo_caption: 女王のために怒っている目
まっすぐな目だった。女王のために怒っている九歳の目だ。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_c_hatshepsut_002
……うん。わたしも、そう聞いてる
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: heroine
    # voice: eg_luxor_special_c_hatshepsut_003
    カルナックで、ハーゼムさんも、次の王さまが女王さまを消そうとしたって、言ってたし
}
# speaker: narrator
ワーエルは、娘を見て、それから{heroine_name}を見た。反対はしなかった。ただ、案内書を閉じて、こちらに差し出した。
# speaker: eg_wael
割れ方の話なら、この神殿の近くで見つかった像の記録があるはずです。……確かめてから、決めませんか
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: eg_bg_luxor_hatshepsut
    # speaker: eg_wael
    それも面白い。でも、ヌールが言ったのは三か所です。首、腰、ひざ。その三か所の話を
    # speaker: heroine
    # voice: eg_luxor_special_c_hatshepsut_004
    どこで割ったかと、なんでそこで割ったか。……二つ、そろえないと
    -> stop
}
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
二枚の資料を柱の台に並べると、ヌールが背伸びをして、のぞきこんだ。
# speaker: eg_nour
首と、腰と、ひざ。……折れやすい所？
# speaker: narrator
# photo: eg_album_l062 # photo_caption: 腕が、少しほどけた
ヌールの組んでいた腕が、少しほどけた。
# speaker: eg_wael
じゃあ、ヌール。……どうして、そんな割り方をしたんだと思う

::: quiz eg_luxor_hatshepsut_broken_statues
difficulty: hard
question: ワーエルは、二枚の資料を長いあいだ見つめています。「じゃあ、どうして女王の像の多くは、首と腰とひざで割られていたんだ？」
answer: 像の力を止める古い儀式だった。ほかの王の像にもされた。
answer: 次の王が女王をひどく憎み、体のどこもかも粉々にしたかった。
answer: 後の時代に人々が、建物に使う石を運ぶため、そこで切った。
correct: 1
hint: 二枚の資料を重ねて読んで。割れた三か所に、共通することは何だろう。
right: 2025年に発表された研究（トロント大学のジュン・イー・ウォン）は、1922〜28年の発掘の記録を見直しました。トトメス3世の時代に壊された像は、首・腰・ひざという折れやすい所で割られていました。これはエジプト学で像の「不活性化」と呼ばれる扱いで、歴史を通じてほかの多くの王の像にもされたものです。描かれた人への敵意を必ずしも意味しない、と研究は言います。顔がほとんど無傷の像も多く、後の時代に建材や道具に使われて、さらに壊れた像もあります。ただし、女王が迫害を受けたことは研究も否定しておらず、壊し方の少なくとも一部は、女王の残したものを傷つけるためだったともいいます。割れ方だけでは、憎しみの証拠にならない、ということです。
wrong: 決まった所で割れているのは、憎しみや後の再利用のせいとは限りません。2025年の研究は、トトメス3世の時代の首・腰・ひざの割り方を、像の力を止める古代の儀式（ほかの王の像にもされた）と考えています。再利用で、さらに砕けた像もあります。
:::

# background: eg_bg_luxor_hatshepsut
{ quiz_correct:
    # speaker: eg_wael
    ……像の力を止めるため。ほかの王さまの像にも、同じことをした。憎かったから、とは限らない
- else:
    # speaker: eg_wael
    像の力を止める割り方。ほかの王さまの像にも、同じことをしたそうだ。……憎かったから、とは限らない
}
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_c_hatshepsut_005
……ワーエルさんの方が、合ってました
# speaker: eg_wael
合ってた、というほどじゃないです。研究も、女王さまがひどい扱いを受けたことは、否定していないそうだから
# speaker: eg_wael
割れ方だけでは、決められない、というだけで
# speaker: eg_nour
じゃあ、悪い人は、いないの
# speaker: eg_wael
いたかもしれない。いなかったかもしれない
# speaker: narrator
# photo: eg_album_l063 # photo_caption: 答えが、半分だけ
ヌールは口をとがらせた。答えが、半分しか手に入らなかった顔だった。
# speaker: eg_wael
……悪いやつがいたせい、なら、話に終わりがあるからね。パパも、子どものころは、そういう話が好きだった
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: heroine
    # voice: eg_luxor_special_c_hatshepsut_006
    カルナックでも、女王さまのオベリスクは、倒されないで、囲まれて残ってました
    # speaker: eg_wael
    消したいなら、倒せばいいのに。……割り切れないな
}
{
- quiz_score == 3:
    # speaker: eg_wael
    三問とも。……二十一対二十一のまま、お客さんがいちばん、という日ですね
- quiz_score == 2:
    # speaker: eg_wael
    二問。……わたしの二回読みより、速くて正確だ
- else:
    # speaker: eg_wael
    答えの頁がなかったら、わたしも同じでした
}
# speaker: narrator
# photo: eg_album_l064 # photo_caption: 四十二問目
ヌールが、案内書を父の手から取った。開かずに、表紙を胸に当てる。
# speaker: eg_nour
四十二問目。……答えの頁、ない問題
# speaker: eg_wael
いいよ。最後まで、聞く
# speaker: eg_nour
女の子は、王さまに、なれる？
# speaker: narrator
柱廊を、風が一度だけ通った。
# speaker: eg_nour
クラスの子が、なれないって言った。女王さまも、こうやって消されたからって
# speaker: narrator
ワーエルは、すぐには答えなかった。二回読むときの顔で、娘の問題を、頭の中でもう一度読んでいるようだった。
# speaker: narrator
# photo: eg_album_l065 # photo_caption: 声にしなかった
{heroine_name}の口が、一度だけ動いた。けれど、声にはしなかった。
# speaker: eg_wael
……その答えは、パパにも、まだ分からない。ヌールは、どう思う？
# speaker: narrator
# photo: eg_album_l066 # photo_caption: ……考えとく
ヌールは、上の段を見上げた。柱の前に、女王の像が並んでいる。
# speaker: eg_nour
……考えとく
# speaker: eg_wael
じゃあ、四十二問目は、まだ途中。答えは、急がない
# speaker: narrator
# leave: enemy
# photo: eg_album_l067 # photo_caption: 父に合わせて、ゆっくり
二人の声が、坂の下へ遠ざかっていった。今度は、ヌールが父に合わせて、ゆっくり歩いていた。
# speaker: heroine
# voice: eg_luxor_special_c_hatshepsut_007
……わたし、さっき「なれるよ」って言いそうになった
* [「言わなかったね」 # option: held_back]
    # rel: trust +1
    # speaker: heroine
    # voice: eg_luxor_special_c_hatshepsut_008
    うん。言ったら、あの子の答えを、わたしが先に書いちゃう気がして
* [「言ってもよかったのに」 # option: could_have]
    # rel: affection +1
    # speaker: heroine
    # emotion: serious
    # voice: eg_luxor_special_c_hatshepsut_009
    そうかな。……さっき、あの子の悪い王さまの話に、すぐ乗っちゃったばかりだもん。今日は、言わないでよかったと思う
* [「何て言いたかった？」 # option: ask_what]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_special_c_hatshepsut_010
    それは、内緒。あの子が自分で答えを出したら、そのとき教える
-
# speaker: narrator
{heroine_name}は、上の段の女王の像を、もう一度だけ見上げた。
# speaker: heroine
# voice: eg_luxor_special_c_hatshepsut_011
四十二問目、答えの頁がなくて、よかったね
-> END

// 主張（手がかり帳の「主張」に出る）。選択肢・クイズ・推理の呼び口は書けない。主張はヌールの言い分（相手のワーエルのほうが正しい）。
=== eg_luxor_special_c_hatshepsut_claim ===
# background: eg_bg_luxor_hatshepsut
# speaker: eg_nour
見つかった女王さまの像は、首も、腰も、ひざも、ばらばらだった。次の王さまが、女王さまを憎んでた証拠だよ
# speaker: eg_nour
悪いのは、あの王さま。それで、この話はおしまい
->->

::: memory eg_luxor_date_hatshepsut_memory
title: 付けひげの命令
description: 坂の下の土産物屋の、紐の付いた付けひげ。上の段の女王の像と同じあごで、彼女は一つだけ命令を出した。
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
// 推理クイズを遊んでいれば、ヌールの一言から一つ足す。カルナックを遊んでいれば、ハーゼムの一言。どの選択も正解にしない。
=== eg_luxor_date_hatshepsut ===
# scene
# title: 付けひげの命令
# when: count luxor_stories >= 1
# hint: ルクソールの観光を一つ終えてから
# on_done: count dates
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
# photo: eg_album_l069 # photo_caption: 籠いっぱいのファラオのひげ
坂の下に、土産物の店が並んでいた。いちばん手前の店先に、籠が一つ。紐の付いた、細く編んだ黒いひげが、何本も入っている。
# speaker: eg_luxor_beard_seller
ファラオのひげ、どう。着ければ、十秒で王さま
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_luxor_date_hatshepsut_027
ひげ……？
# speaker: eg_luxor_beard_seller
# term: eg_term_false_beard
女王さまも、着けてた。上の段の像を見てきな。ちゃんと、あごに着けてる
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_date_hatshepsut_028
売り込み、上手ですね
# speaker: eg_luxor_beard_seller
上の女王さまには、かなわないよ。自分の売り込みを、壁いっぱいに彫らせた人だ
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_date_hatshepsut_029
    ハーゼムさんなら、「着けたら、ルクソール一の王さまだ」って言いそう
}
# speaker: eg_luxor_beard_seller
まあ、外国の人は、買っても着けないけどね。着けても、上に着く前に外す
# speaker: narrator
# photo: eg_album_l070 # photo_caption: 口もとが、もう半分笑っている
彼女は、籠のひげと、長い坂を順番に見た。口もとが、もう半分笑っている。
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_date_hatshepsut_030
……じゃあ、わたしが、その初めての人になる。着けたまま上まで行って、着けたまま戻ってくる
# speaker: eg_luxor_beard_seller
おもしろい。貸してやるよ、一本。……どうせ、坂の途中で返しに来る
{ romance_stage >= 3:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_luxor_date_hatshepsut_031
    言っちゃった。……止めないの？
- else:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_luxor_date_hatshepsut_032
    言っちゃった……。ほんとに、やる？
}
* [「言ったなら、やろう」 # option: first_wanted]
    # profile: bold
    # set: eg_luxor_beard_dare
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_luxor_date_hatshepsut_033
        押すんだ……。押されると、逆に照れちゃうんだけど
        # speaker: narrator
        # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳に
        そう言いながら、彼女はひげの紐を耳にかけた。少し、曲がった。
        # speaker: eg_luxor_beard_seller
        いい！　曲がってるのが、本物っぽい
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: eg_luxor_date_hatshepsut_034
        言ったね？　じゃあ、やる。言い出したの、わたしだし
        # speaker: narrator
        # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳に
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
        やめるの？　……言い出したの、わたしなのに。五十ポンドのひげ、旅の後、どこに飾るんだろう
        # speaker: narrator
        # photo: eg_album_l072 # photo_caption: 五十ポンドのひげ
        それでも彼女は、受け取ったひげを、そっとあごに当ててみた。
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_luxor_date_hatshepsut_036
        うん、それがいい。言ってはみたけど、上まで着けっぱなしは、ちょっと荷が重いもん
        # speaker: narrator
        彼女はひげを受け取って、鞄の口からのぞくように差しこんだ。
    }
    # speaker: eg_luxor_beard_seller
    買う人は、たいてい着けない。……まあ、いい
* [「本当に、やりたい？」 # option: first_ask]
    # profile: attentive
    # set: eg_luxor_beard_dare
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_luxor_date_hatshepsut_037
        聞かれると、迷う……。止めてくれるかと思ったのに
        # speaker: narrator
        # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳に
        そう言いながら、彼女はひげの紐を耳にかけた。言ってしまった分は、引っこめないらしい。主人が、指を一本立てて笑った。
    - else:
        # speaker: heroine
        # voice: eg_luxor_date_hatshepsut_038
        やりたい。……着けたまま、上まで
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: eg_luxor_date_hatshepsut_039
        言っちゃった
        # speaker: narrator
        # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳に
        彼女は自分でひげの紐を耳にかけた。主人が、指を一本立てて笑った。
    }
-
# speaker: narrator
坂を上る。長い、まっすぐな坂だ。崖に照り返した日差しが、横からも来る。
{ cond("flag eg_luxor_beard_dare"):
    # speaker: narrator
    すれ違う団体の何人かが、彼女のあごを二度見した。彼女はひげを押さえて、まっすぐ前を見て上っていく。
    # speaker: heroine
    # voice: eg_luxor_date_hatshepsut_040
    これ、編んだ毛のところが、ちくちくする。……でも、外したら、言い出したわたしが格好悪いもん
- else:
    # speaker: narrator
    彼女は鞄からひげを出して、手に持ったまま上っていた。ときどき、あごに当てては、また外す。
    # speaker: heroine
    # voice: eg_luxor_date_hatshepsut_041
    これ、編んだ毛のところが、ちくちくする。……女王さまのも、ちくちくしたのかな
}
# speaker: narrator
# photo: eg_album_l074 # photo_caption: 売り込みの壁
中段の柱廊の壁に、人の姿と文字が、びっしり彫られていた。
# speaker: heroine
# emotion: teasing
# term: eg_term_amun
# voice: eg_luxor_date_hatshepsut_042
あれが、売り込みの壁。お父さんに跡継ぎに選ばれて、そのうえ本当のお父さんは神さま、って書いてあるんだって
# speaker: heroine
# voice: eg_luxor_date_hatshepsut_043
……念には念を、だ
# speaker: narrator
いちばん上の段まで上ると、柱の前に、女王の像が並んでいた。腕を胸の前で組み、あごの先に、細く長いひげ。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_luxor_date_hatshepsut_044
ほんとだ。着けてる
{ cond("flag eg_luxor_beard_dare"):
    # speaker: narrator
    # photo: eg_album_l075 # photo_caption: 像と同じに、腕を組む
    彼女は、ひげを着けたまま、像と同じように腕を組んだ。
- else:
    # speaker: narrator
    # photo: eg_album_l075 # photo_caption: 像と同じに、腕を組む
    彼女は、像と同じように腕を組み、手の中のひげを、そっとあごに当てた。
}
# speaker: narrator
# photo: eg_album_l076 # photo_caption: あごをつまむ年配の女の人
通りかかった年配の女の人が、それを見て、声を出して笑った。それから自分のあごを指でつまんで、大きくうなずいてみせた。
{ cond("done eg_luxor_special_c_hatshepsut"):
    # speaker: narrator
    # photo: eg_album_l077 # photo_caption: 四十三問目にされそう
    {heroine_name}が、腕を組んだまま、一つ下の段を見下ろした。
    # speaker: narrator
    中段のテラスで、一緒に問題を解いた親子。娘のヌールは、女王を消した「悪い王さま」に、本気で怒っていた。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_date_hatshepsut_045
    ヌールちゃんに見られたら、四十三問目にされそう
}
# speaker: heroine
# emotion: teasing
# local_word: eg_cairo_word_karkade
# voice: eg_luxor_date_hatshepsut_046
……こほん。王の命令です。帰りに、冷たいカルカデを飲みます
# speaker: narrator
# photo: eg_album_l078 # photo_caption: 王の命令
言ってから、彼女は腕をほどいた。耳が、少し赤い。
# speaker: heroine
# voice: eg_luxor_date_hatshepsut_047
ねえ。今の、ひげを外しても、言ったほうがいい？
* [「ひげのままでいい」 # option: second_decide]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_luxor_date_hatshepsut_048
        それだと、ずっと、ひげに言わせることになっちゃう。……ひげのせいにしてるみたい
        # speaker: narrator
        そう言いながらも、彼女はひげを外さなかった。
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_hatshepsut_049
        じゃあ、今日は一日、王さま。命令がたまっても、知らないよ
    }
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、土産物屋の主人が、彼女のあごを見て、両手を空へ突き上げた。
        # speaker: eg_luxor_beard_seller
        着けたまま！　……外国の人で、初めてだ。返さなくていい。その顔で町を歩いてもらうほうが、うちの売り込みになる
    - else:
        # speaker: narrator
        坂の下に戻ると、土産物屋の主人が、ひげのあごを見て目を丸くした。
        # speaker: eg_luxor_beard_seller
        買った人が、本当に着けて下りてきた。……初めてだ
    }
    # speaker: narrator
    # photo: eg_album_l080 # photo_caption: ひげの先がグラスに
    角の売店で、冷たいカルカデを二つ買った。彼女はひげのまま飲もうとして、ひげの先をグラスに浸した。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_luxor_date_hatshepsut_050
    ……王さまって、不便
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
        冷たいの。……飲みたい。小さい声だけど、ひげなし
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
        ひげなしだと、最後の一言が、勝手に増えちゃった
    }
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、主人が、彼女のあごを見るなり、にやりとした。手のひらを上にして、差し出してくる。
        # speaker: eg_luxor_beard_seller
        上で外したな。ひげは、返してもらう
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_hatshepsut_055
        はい。言い出したのは、わたしですから
        # speaker: narrator
        # photo: eg_album_l082 # photo_caption: 指を二本立てて
        ひげを返すと、彼女は角の売店の前に立ち、自分から指を二本立てて、冷たいカルカデを頼んだ。
    - else:
        # speaker: narrator
        # photo: eg_album_l082 # photo_caption: 指を二本立てて
        坂の下の角の売店で、彼女は自分から指を二本立てて、冷たいカルカデを頼んだ。
    }
* [「僕にも、何か命令して」 # option: second_doubt]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_luxor_date_hatshepsut_056
        命令されたいの？　……変なの。じゃあ、帰りの坂は、このひげを着けて
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: eg_luxor_date_hatshepsut_057
        じゃあ、命令。帰りの坂は、あなたがこのひげを着けて。……わたし、後ろから見てる
    }
    # speaker: narrator
    彼女は、自分のあごから外したひげの紐を、こちらの耳にかけた。
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、主人が、こちらのあごを指さして、しばらく考えこんだ。
        # speaker: eg_luxor_beard_seller
        着けたまま戻った。……人は替わってるけど。こういうときは、どうなるんだ
        # speaker: heroine
        # reaction: heroine,teasing,music
        # voice: eg_luxor_date_hatshepsut_058
        王さまの命令で、家来が着けたんです。だから、王さまが着けたのと同じ
        # speaker: eg_luxor_beard_seller
        ……口のうまい王さまだ。そのまま家来に着けさせて、町を歩いてくれ。うちの売り込みになる
    - else:
        # speaker: narrator
        坂の下に戻ると、主人が、こちらのあごを見て、腹を抱えた。
        # speaker: eg_luxor_beard_seller
        女の人が買ったひげを、男の人が着けて下りてくるとはね
    }
    # speaker: narrator
    角の売店で、彼女が冷たいカルカデを二つ頼んだ。一つは、ひげのこちらの前に置かれた。家来の分らしい。
-
{ romance_stage >= 3:
    # speaker: narrator
    # photo: eg_album_l085 # photo_caption: 冷たいグラスと、振り返る葬祭殿
    冷たいグラスを手に、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_date_hatshepsut_059
    王の命令、一つ目は、かなった。……二つ目は、まだ考えてない。ひげなしでも言えるようなのにする
- else:
    # speaker: narrator
    # photo: eg_album_l085 # photo_caption: 冷たいグラスと、振り返る葬祭殿
    冷たいグラスを手に、彼女は一度だけ、葬祭殿を振り返った。
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_date_hatshepsut_060
    王の命令、一つ目は、かなった。……二つ目は、何にしようかな
}
-> END
