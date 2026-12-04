INCLUDE modules.ink
-> DONE

// ルクソールの宿の場所のファイル：到着・2回目からの到着・宿の朝・エピローグ（2026-11-29、単位7a）。
// 出発（北行きの寝台列車）は eg_luxor_depart.ink、フィナーレは eg_luxor_temple.ink。
// 筋の決まり（設計 1章）：ルクソールの場面は、カイロで何を見たかに頼らない。絵はがき（夢の碑文）は
// カイロ到着で必ず手に入るので、ここでは地の文で見せるだけにする（品物の札は単位1の登録の後で足せる）。

// 到着。cities/luxor/luxor.data.json の city の arrivalStoryId がこの knot を指す。初めて着いたときだけ流れる（行き来の2回目からは流れない）。
// 意図：夜行列車を降りた朝。御者ユースフの「馬の名前はカーター」で彼女が笑い、乗せたがる彼に「歩きたい」と自分で言う。
// ルクソールの軸（東は生きる人の岸、西は死者の岸）と、「谷へは渡し船で西へ」「入れる墓はその日の掲示しだい」をここで渡す。
// フィナーレ（ルクソール神殿「おうちまで」）の前振りを二つ置く：ユースフの姉は神殿で働いていて説明が長いこと、
// 「そのうち、うちで母さんの鳩を」という誘い（彼女の「そのうちね」を、ユースフは約束として覚えている）。
// 「今日だけ、ただ」は、彼が思いこみで先に走る癖の前振り。
=== eg_luxor_arrival ===
# scene: arrival
# person: eg_yusuf
# background: eg_bg_luxor_station
# speaker: narrator
朝のルクソール駅を出ると、乾いた光がまっすぐ顔に当たった。駅前に、馬車が何台も並んでいる。
# speaker: eg_yusuf
# unnamed
# local_word: eg_cairo_word_sabah_el_kheir
サバーフ・イル＝ヘール！　宿まで？　乗って乗って
# speaker: eg_yusuf
# unnamed
馬の名前はカーター。ツタンカーメンの墓を掘り当てた、あのカーター。よく掘ります、砂を
# speaker: heroine
# reaction: heroine,happy,music
ふふっ……カーターって。その名前だから、掘るようになっちゃったんじゃない？
{ cond("seen eg_cairo_hotel_morning_greeting"):
    # speaker: heroine
    # emotion: smile
    あ、それ、カイロで教わった。……サバーフ・インヌール
    # speaker: eg_yusuf
    # unnamed
    おっ、知ってる人だ。笑って、返事もできる人は、乗る決まり
- else:
    # speaker: eg_yusuf
    # unnamed
    # local_word: eg_cairo_word_sabah_el_nour
    笑ったね。笑った人は、乗る決まり。……あ、返事は「サバーフ・インヌール」。光の朝を、って意味
    # speaker: heroine
    サバーフ・インヌール
}
# speaker: heroine
……でも、地図だと、宿はすぐそこですよね
# speaker: heroine
わたし、歩きたいな。一晩、列車に揺られてたから
# speaker: eg_yusuf
# cutin: name
ユースフ。歩く客からは、お金を取らない主義なんだ。……今日だけね
# speaker: narrator
ユースフは馬の手綱を引いたまま、二人と並んで、川沿いの道を歩きだした。
# speaker: eg_yusuf
こっちの岸は、生きてる人の岸。神殿と、町と、駅。向こうの岸は、王さまたちの墓ばかり。死んだ人の岸だよ
# speaker: eg_yusuf
町の真ん中の神殿には、姉さんがいる。神殿の係。……会ったら気をつけて。説明が、長いから
# speaker: narrator
# item_out: eg_cairo_postcard_dream_stele
{heroine_name}が鞄から、カイロの宿でもらった絵はがきを出して、ユースフに見せた。
# speaker: narrator
# term: eg_term_dream_stele
表はスフィンクス。裏には、夢の碑文の一節と、何も書いていない余白。
# speaker: narrator
夢を見た王子のお墓を探している、と{heroine_name}が言った。
# speaker: eg_yusuf
夢の王さまの墓？　なら谷だ。渡し船で西へ渡って、そのまた奥。……中に入れるかは、その日の掲示しだい
# speaker: heroine
# emotion: smile
その日しだい、か。……入れるといいな。続きの手がかり、谷にあるかもしれないし
# speaker: eg_yusuf
宿はそこの角。次は乗ってよ。カーターが泣くから
# speaker: eg_yusuf
それと、そのうち、うちで食べてってよ。母さんの鳩の詰め物。……本気だよ。僕はいつも本気
# speaker: heroine
# emotion: smile
ふふ。そのうちね
-> END

// 【到着】行き来で、2回目にルクソールへ着いた朝（到着の会話は初めてのときだけなので、ここで迎える）。
// 一度ルクソールを発った後（eg_luxor_depart_first を見た後）の、次の到着で一度だけ流れる。
// 彼女が先に立って歩く（道を覚えている）のが、初めの朝との違い。
// ルクソールのフィナーレの後なら、ユースフが「おうち」の取り違えを笑い話にする。
=== eg_luxor_arrive_again ===
# scene: talk
# at: arrive luxor
# priority: -1
# when: seen eg_luxor_depart_first
# person: eg_yusuf
# sources: none
# background: eg_bg_luxor_station
# speaker: narrator
朝のルクソール駅。馬車の列のいちばん手前で、御者が帽子を持ち上げた。見覚えのある顔だ。
# speaker: eg_yusuf
おかえり！　カーターが覚えてたよ。……うそ。覚えてたのは僕
{ cond("city luxor"):
    # speaker: eg_yusuf
    母さんが、また鳩を詰めたいって。……今度は、「おうち」がどっちのおうちか、ちゃんと聞いてから呼ぶよ
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ……あれは、わたしの言い方も悪かったから
    # speaker: eg_yusuf
    で、今日も歩く？　だと思った
- else:
    # speaker: eg_yusuf
    今度こそ乗る？　……歩く？　だと思った
}
# speaker: heroine
# emotion: teasing
うん、歩く。今日は、わたしが先を歩くね。宿までの道、もう覚えてるから
# speaker: narrator
{heroine_name}は振り返らずに角を曲がった。ユースフが、手綱を持ったまま笑っていた。
-> END

// 【宿・起きた後】ルクソールの宿で初めて眠った翌朝（一度だけ）。
// 屋上から西岸の山を見る。夢の碑文の続きが気になっている彼女。王家の谷の後なら、谷の上の峰を探す
// （宿から峰が見えるかは確かめていないので、見つけたとは言わせない）。
=== eg_luxor_hotel_first_morning ===
# scene: talk
# at: hotel luxor_hotel
# priority: +1
# background: eg_bg_luxor_hotel
# speaker: narrator
宿の屋上に上がると、川の向こうに、草木のない茶色の山並みが続いていた。西の岸だ。
# speaker: heroine
# emotion: smile
サバーフ・イル＝ヘール。……覚えたら、使いたくなっちゃって。返事は？
* [「サバーフ・インヌール」 # option: answer_light]
    # speaker: heroine
    # reaction: heroine,happy,music
    光の朝を。……ふふ、ちゃんと覚えてた。えらい
* [「おはよう」と日本語で返す # option: answer_plain]
    # speaker: heroine
    # emotion: teasing
    もう。せっかく練習したのに。……光の朝を、って返すんだよ
-
# speaker: heroine
向こうの岸、朝なのに静かだね。こっちは、もう馬車の鈴が鳴ってるのに
{ cond("episode eg_luxor_main_valley_of_kings"):
    # speaker: heroine
    谷の上の、ピラミッドみたいな峰。ここから見えるかな。……あれかな。違うかも
- else:
    # speaker: heroine
    あの山の奥に、谷があるんだよね。夢の王子の、お墓がある谷
}
# speaker: narrator
{heroine_name}は手すりにもたれて、しばらく西の岸を見ていた。
-> END

// エピローグ。progression/journey.json のルクソールのフィナーレの epilogueStoryId がこの knot を指す。
// 題「おうちの鳩」。フィナーレ（ルクソール神殿「おうちまで」）の続き。ユースフの家の戸口から、夕食の後の馬車の帰り道まで。
// ルクソールを閉じるだけで、旅は続く（カイロのエピローグで旅が終わる）。北行きの列車はこの後の出発の時点。
// 2026-11-30 の4回目の書き直しで、祖母ザイナブの見送りと渡し船の夕日を捨て、新しい神殿の結末に合わせて書き直した。
// - 戸口で靴を脱ぎ、手みやげの焼き菓子を渡す（家に招かれたときの作法：文化 S59）。鳩の詰め物は客をもてなす日の料理（文化 S41）。
// - 神殿で彼女がザイナブを遅らせた道（フラグ eg_luxor_temple_stayed）：彼女は戸口で、ユースフの母に自分から謝る。代償の続き。
//   ザイナブが待つ間に説明した道（eg_luxor_temple_lectured）では、ザイナブも一緒に謝る。
//   遅らせなかった道：母は娘が時間どおりに帰ったことに驚く。代わりに、帰りの馬車で、彼女が主人公にだけ「言えばよかった」と言う。
// - ザイナブは見張りと言って、帰りの馬車に乗ってくる（弟がまた別の「おうち」へ連れていかないように）。説明は、弟に止められる。
// - 主題は台詞で言い切らない。絵はがきの続きは「うちの神殿の壁にはない」とザイナブが言うだけ。
// - 終わりは、カーターが言われる前に宿の前で止まる所（人が仕事に戻る背中で終えない）。
=== eg_luxor_epilogue ===
# scene: epilogue
# person: eg_yusuf
# background: eg_bg_luxor_temple
# speaker: narrator
神殿の裏の路地を少し入った家の戸口で、ユースフの母が待っていた。前かけの端で、手を拭いている。
# speaker: narrator
戸口の内側に、靴が何足も並んでいた。{heroine_name}は、角の店で選んだ焼き菓子の箱を両手で持ったまま、片足ずつ、急いで靴を脱いだ。
{ cond("flag eg_luxor_temple_stayed"):
    # speaker: heroine
    # emotion: serious
    遅くなって、ごめんなさい。ザイナブさんが遅れたのは、わたしが神殿で、あと少しって頼んだからです
    # speaker: narrator
    母は、娘の顔を見て、息子の顔を見て、最後に彼女の顔を見た。
    { cond("flag eg_luxor_temple_lectured"):
        # speaker: eg_zaynab
        わたしも。神の誕生の壁を、端から端まで説明した
        # speaker: eg_luxor_yusuf_mother
        ……端から端まで。おかげで、鳩も端から端まで詰め終わったよ
    }
    # speaker: eg_luxor_yusuf_mother
    ……鳩は、待てる。待てないのは、ユースフだけだよ
    # speaker: eg_yusuf
    なんで僕？
    # speaker: eg_zaynab
    今日、二回目
- else:
    # speaker: eg_luxor_yusuf_mother
    ザイナブが、ちゃんとした時間に帰ってきた。……あんたたち、神殿で何をしたの
    # speaker: heroine
    # emotion: teasing
    説明を、させなかっただけです
    # speaker: eg_zaynab
    こらえたの。何回も
}
# speaker: narrator
{heroine_name}が箱を差し出すと、母はその場でふたを開けて、一つ口に入れた。
# speaker: eg_luxor_yusuf_mother
手みやげ、持ってきたね
# speaker: eg_zaynab
……賭けなくて、よかった
# speaker: narrator
鳩の中には、米がぎっしり詰まっていた。シナモンの匂いがする。お客さんをもてなす日の料理だと、ザイナブが言った。説明は、それだけで止まった。
# speaker: narrator
ユースフがいちばん早く食べ終わり、母がいちばん多く皿に足し、{heroine_name}は三回、もう入りません、と言った。三回とも、聞いてもらえなかった。
# background: eg_bg_luxor_hotel
# speaker: narrator
帰りは、約束どおり馬車だった。夜の川沿いの道を、カーターがゆっくり歩く。後ろの座席に、二人と、ザイナブ。
# speaker: eg_zaynab
見張り。弟が、また別の「おうち」に連れていかないように
# speaker: eg_yusuf
信用ないなあ
{ cond("item eg_luxor_boat_model held"):
    # speaker: narrator
    # item_out: eg_luxor_boat_model
    {heroine_name}は、膝の上の木の舟を、落とさないように両手で包んでいた。
}
# speaker: eg_zaynab
神殿で、絵はがきを見てたでしょ。あの続き、うちの神殿の壁にはないよ。毎日見てるから、確か
# speaker: heroine
# emotion: serious
……うん。壁じゃない所に、あるのかも
# speaker: narrator
川の向こうは、黒い山の影が、ぼんやり見えるだけだった。
# speaker: heroine
向こうの岸、真っ暗だね。……王さまたちの、お墓の岸だから？
# speaker: eg_yusuf
電気が少ないだけ
# speaker: heroine
# reaction: heroine,happy,music
ふふっ。……そっか。それだけか
# speaker: eg_zaynab
それだけじゃない。あっちの岸はね、古い時代の人たちが、日の沈むほうを——
# speaker: eg_yusuf
姉さん
# speaker: eg_zaynab
……しない
{ cond("flag eg_luxor_temple_stayed"):
    # speaker: heroine
    # quiet: line
    謝るの、こわかった。……でも、あの部屋に残ったのは、後悔してないよ
- else:
    # speaker: heroine
    # quiet: line
    ……あの部屋、もう少しいたかったな。言えばよかった
    # speaker: heroine
    # emotion: worried
    ザイナブさんの顔を見たら、言えなかったの。……いつもの、わたしだった
}
{
- romance_stage >= 3:
    # speaker: heroine
    # emotion: shy
    ねえ。カイロに戻ったら、行きたい所があるの。ギザの……ううん、まだ内緒
    # speaker: heroine
    # emotion: teasing
    着くまで、言わない。今度は、わたしが案内する番だから
- romance_stage == 2:
    # speaker: heroine
    最初の朝、馬車に乗らなかったでしょ。……最後に乗るほうが、ずっとよかった
    # speaker: heroine
    # emotion: smile
    歩きたいって言ったのも、乗りたいって言ったのも、どっちも、言ってみてよかった
- else:
    # speaker: heroine
    カイロに戻ったら、あの余白のこと、ちゃんと考える。……時間、ちょっとちょうだいね
}
# speaker: narrator
宿の前で、カーターが、言われる前に止まった。
# speaker: eg_yusuf
ほら。ここも、もう覚えた
-> END
