// 【任意：推理クイズC】【場所のファイル】見本の図書室（cities/<都市ID>/<接頭辞>_<都市ID>_<場所>.ink）。見本の図書室と人物は架空。
// - この1本に、図書室の観光地の場面（案内・観察・推理クイズC（証拠連結））と、その後の場面を書く。書き方は朝市の場所のファイル
//   （cities/mihon/smp_mihon_market.ink）と同じ。knot の名前＝場面のID。場面の knot の頭には # scene と書く（種類は書かない）。
//   1行目は INCLUDE modules.ink、次の行は -> DONE（VAR は書かない）。
// - 地図の出来事と同じIDの場面（smp_mihon_special_c_library）が、地図から図書室へ行くと始まる。頭の # observe: mihon_library で
//   観察の欄を開く（段階3c-2）。案内は頭の札のない普通の knot で、その場面が -> smp_mihon_library_guide -> で呼ぶ（段階3b）。
// - この部分（推理クイズC）を外すときは、このファイルごと外す（README の「任意の部分」）。
INCLUDE modules.ink
-> DONE

::: observation mihon_library
name: 見本の図書室
description: 司書のイオが、記録にない言い伝えは信じないと言う。
image_asset: smp_img_mihon_library
clues: smp_obs_mihon_library_diary smp_obs_mihon_library_letters smp_obs_mihon_library_weather smp_obs_mihon_library_hours
:::

::: clue smp_obs_mihon_library_diary
observation: mihon_library
kind: document
title: 町の日誌
description: 日誌には鐘の修理が何度も書かれているが、時計を直した記録はない。
:::

::: clue smp_obs_mihon_library_letters
observation: mihon_library
kind: document
title: 三時の招待状
description: 『三時に広場で』と書いた古い招待状が、何通も残っている。
:::

::: clue smp_obs_mihon_library_weather
observation: mihon_library
kind: document
title: 天気の記録
description: 時計が止まった年は、雨の多い年だった。
:::

::: clue smp_obs_mihon_library_hours
observation: mihon_library
kind: document
title: 閉館の合図
description: 図書室は今も、司書が手を三度たたいて閉館を知らせる。
:::

::: person smp_mihon_io
name: イオ
title: 記録しか信じない司書
description: 書かれていないことは起きていない、が口癖。本当は、言い伝えを信じて恥をかいた昔の自分が苦手。
:::

// ───── 案内（頭の札のない普通の knot。下の図書室の場面が最初に呼ぶ。段階3b）。
// - 規則は通常の観光案内と同じ：# effect は置かない。選択肢は書ける（段階3a。例は時計塔の案内）。日本語が基本。長さの目安は40行以内（ビルドでは確かめない）。
// - 最初の行の # photo: は、図書室の絵（public/assets/album/smp_album_library.webp）をアルバムに入れる例（説明の札なし）。
=== smp_mihon_library_guide ===
# background: smp_bg_mihon_library
# speaker: narrator
# photo: smp_album_library
図書室の棚には、街の日誌が年ごとに並んでいる。いちばん古い背表紙は、手ずれで丸くなっていた。
# speaker: heroine
時計が止まった年の日誌も、ここにあるのかな
->->

// ───── 図書室の場面：推理クイズC・証拠連結（地図から行く場面。推理の資料は scenes/catalog.json のこの場面の reasoning（kind: "connection"））。
// - knot の名前は場面のID（地図の出来事と同じ）。書き方は朝市の推理クイズBと同じで、C には追及がない（reasoning_action は
//   いつも "evidence"）。ここでは第2問の後・第3問の前に、資料を2枚組み合わせて示す。
//   主張は手伝いの knot <場面>_claim（<場面> は、この knot の名前）。
// - 正しい資料（correctClueIds）は異なる2枚で、順不同。1枚だけでは言えないことが2枚で言えるようにする。
// - 観察できる事実と、そこからの解釈を台詞で区別する。
=== smp_mihon_special_c_library ===
# scene
# title: 記録にない約束
# person: smp_mihon_io
# observe: mihon_library
-> smp_mihon_library_guide ->
-> observe ->
# background: smp_bg_mihon_library
# speaker: smp_mihon_io
# introduce: smp_mihon_io
三時の言い伝え？　記録にないことは、起きていないのと同じです
# speaker: narrator
司書のイオは、日誌の背表紙を指でそろえた。一冊だけ、少し奥に押し込まれている。
# speaker: heroine
記録なら、ここにたくさんありますよね。一緒に読んでもいいですか
# speaker: smp_mihon_io
どうぞ。読めば分かります。言い伝えなんて、あとから付けた飾りだって

::: quiz smp_mihon_library_c_q1
difficulty: easy
question: 町の日誌に何度も書かれているのは？
answer: 時計の修理。
answer: 町長の訪問。
answer: 鐘の修理。
correct: 3
hint: 時計を直した記録は見つからない。
right: 日誌には鐘の修理が何度も書かれている。
wrong: 時計を直した記録はない。何度も書かれているのは鐘の修理。
:::

# background: smp_bg_mihon_library
{ quiz_correct:
    # speaker: smp_mihon_io
    鐘の修理は何度も。……鐘を直す職人は、この街にいたわけですね
- else:
    # speaker: smp_mihon_io
    日誌に何度も出てくるのは、鐘の修理です。時計の修理は……見当たりません
}

::: quiz smp_mihon_library_c_q2
difficulty: easy
question: 古い招待状には何と書いてある？
answer: 三時に、広場で。
answer: 正午に、駅で。
answer: いつでも、家で。
correct: 1
hint: この街の誘いの言葉を思い出す。
right: 招待状には『三時に広場で』と書いてある。
wrong: 古い招待状には『三時に広場で』と書いてある。
:::

# background: smp_bg_mihon_library
{ quiz_correct:
    # speaker: smp_mihon_io
    『三時に広場で』。招待状なんて、ただの私信だと思っていました
- else:
    # speaker: smp_mihon_io
    古い招待状には、『三時に広場で』とあります。何通も、同じ書き方で
}
-> smp_mihon_special_c_library_claim ->
- (stop)
-> reasoning ->
{ evidence_result == "failure":
    # background: smp_bg_mihon_library
    # speaker: smp_mihon_io
    その二枚では、わざとだとは言えませんね。偶然という説明で足ります
    # speaker: heroine
    直せたのに直さなかったこと、それから三時の使われ方。その二つを並べてみよう
    -> stop
}
# background: smp_bg_mihon_library
# speaker: narrator
イオは二枚の資料を並べ、しばらく黙って見比べた。
# speaker: smp_mihon_io
……一枚ずつなら、どちらも偶然で片付けられたのに。では、二枚から何が言えますか

::: quiz smp_mihon_library_c_q3
difficulty: medium
question: 日誌と招待状を合わせると、何が分かる？
answer: 時計は直すには高すぎた。
answer: 街はわざと時計を三時のままにしておいた。
answer: 誰も時計に気づかなかった。
correct: 2
hint: 鐘は直していたのに、時計は直していない。
right: 鐘は直したのに時計は直さず、止まった三時を誘いに使った。わざと残したと考えられる。
wrong: 鐘を直せたのに時計の修理はなく、三時の招待状が残る。わざと止めたままにしたと考えられる。
:::

# background: smp_bg_mihon_library
{ quiz_correct:
    # speaker: smp_mihon_io
    直せたのに直さず、三時を誘いに使った。わざと、と考えるのが自然ですね
- else:
    # speaker: smp_mihon_io
    鐘は直したのに時計は直さず、三時の招待状が残る。わざと止めたままにした、と考えられます
}
{
- quiz_score == 3:
    # speaker: smp_mihon_io
    書かれていないことは起きていない……昔、それで言い伝えを笑われたんです。今日は、わたしが読み落としていました
    # speaker: heroine
    読み落としてたのは、わたしたちも同じです。二枚並べて、やっと見えたので
- quiz_score == 2:
    # speaker: smp_mihon_io
    一問は外れましたね。でも、この二枚は同じ棚に並べ直しておきます
- else:
    # speaker: smp_mihon_io
    記録は逃げません。次に来るときまでに、索引を作っておきます
    # speaker: heroine
    助かります。次は、わたしも最初から一緒に探させてください
}
-> END

=== smp_mihon_special_c_library_claim ===
# background: smp_bg_mihon_library
# speaker: smp_mihon_io
時計が止まったままなのは、ただの偶然です。わざと残したという記録は、一つもありません
->->

// ───── +1：場面の中のクイズと推理クイズ（docs/17 段階2）。種類のない場面（# scene）にも、クイズの欄と推理クイズを書ける。
// - クイズの欄（::: quiz <問題ID> 〜 :::）は、置いた所でクイズの画面を出す（書いた順に1問目・2問目）。戻ると quiz_correct（その問いの
//   正誤）と quiz_score（その場面でここまでに正解した数）が読める。出典はデータファイルの sources に問題IDで書く。
//   問いを出すのは、場面の人物（# person:）。
// - -> reasoning -> は、推理クイズで資料を示す所（場面の knot に1回だけ）。資料と正解は、データファイルの "scenes/catalog.json" の
//   この場面のIDの項目の "reasoning" に書く（kind・caseClueIds・correctClueIds。何問目の後かは、その前のクイズの欄の数で決まる）。
//   主張は手伝いの knot <場面>_claim（人物の台詞だけが主張になる）、追及（矛盾追及 contradiction だけ）は <場面>_press。
//   戻ると reasoning_action（"press" か "evidence"）と evidence_result（"success" か "failure"）が読める。書き方は朝市の推理クイズBと同じ。
// - 結果の画面はない（どの場面も同じ）。相手の紹介の札 # introduce: も、ここでは使っていない。場面は最後の行で終わる。
=== smp_mihon_library_records ===
# scene
# at: scene smp_mihon_special_c_library
# priority: +1
# person: smp_mihon_toma
# speaker: narrator
図書室を出ようとすると、入口でトーマとすれ違った。油の匂いのする手に、時計塔の古い図面を抱えている。
# speaker: smp_mihon_toma
あ、さっきの。時計を直した記録を探しに来たんです。ここの記録が、いちばん詳しいので
# speaker: heroine
司書さんとは、さっきまで話していたんです
# speaker: smp_mihon_toma
じゃあ、図書室のことを一つ。旅の人は、たいてい間違えるんです

::: quiz smp_mihon_library_records_q1
difficulty: easy
question: 見本の図書室は、閉館をどう知らせる？
answer: 塔の鐘を鳴らす。
answer: 司書が手を三度たたく。
answer: 明かりを一つずつ消す。
correct: 2
hint: 塔の鐘は、時刻を知らせない。
right: 図書室は今も、司書が手を三度たたいて閉館を知らせる。
wrong: 鐘でも明かりでもない。図書室は、司書が手を三度たたいて閉館を知らせる。
:::

{ quiz_correct:
    # speaker: smp_mihon_toma
    三度たたく。……よく見ていましたね
- else:
    # speaker: smp_mihon_toma
    手を三度たたくんです。この街の鐘は、時刻を知らせませんから
}
-> smp_mihon_library_records_claim ->
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> smp_mihon_library_records_press ->
    -> stop
}
{ evidence_result == "failure":
    # speaker: smp_mihon_toma
    それで、時計を直した記録がないと言えますか
    # speaker: heroine
    これじゃない。直したことが書いてあるはずの記録を探そう
    -> stop
}
# speaker: heroine
町の日誌には、鐘の修理は何度も書いてありました。でも、時計を直した記録は一つもないんです
# speaker: narrator
トーマは図面を胸に抱えたまま、しばらく黙っていた。
# speaker: smp_mihon_toma
……直してきたのは、鐘だけ。時計は、ずっと止めたままにしてあったんですね

::: quiz smp_mihon_library_records_q2
difficulty: easy
question: 町の日誌に、何度も書かれている修理は？
answer: 鐘の修理。
answer: 時計の針の修理。
answer: 図書室の屋根の修理。
correct: 1
hint: さっき示した資料を思い出す。
right: 日誌に何度も書かれているのは、鐘の修理。時計を直した記録はない。
wrong: 時計でも屋根でもない。日誌に何度も書かれているのは、鐘の修理。
:::

{ quiz_score == 2:
    # speaker: smp_mihon_toma
    二つとも正解です。……止めたままにした理由を、今度は街のみんなに聞いてみます
    # speaker: heroine
    # emotion: happy
    答えが分かったら、また三時に聞きに来ますね
- else:
    # speaker: smp_mihon_toma
    鐘の修理ばかりなんです。……止めたままにした理由を、今度は街のみんなに聞いてみます
}
-> END

=== smp_mihon_library_records_claim ===
# speaker: smp_mihon_toma
時計は止まってからも、何度も直されてきたと聞いています。記録にも、きっと残っているはずです
->->

=== smp_mihon_library_records_press ===
# speaker: smp_mihon_toma
父が、そう言っていたんです。直したのに、なぜかまた止まるんだって
# speaker: heroine
……直したのは、本当に時計だったんでしょうか。記録を確かめてみませんか
->->
