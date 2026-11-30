INCLUDE modules.ink
-> DONE

// ルクソールの宿の場所のファイル：到着・2回目からの到着・宿の朝・エピローグ（2026-11-29、単位7a）。
// 出発（北行きの寝台列車）は eg_luxor_depart.ink、フィナーレは eg_luxor_temple.ink。
// 筋の決まり（設計 1章）：ルクソールの場面は、カイロで何を見たかに頼らない。絵はがき（夢の碑文）は
// カイロ到着で必ず手に入るので、ここでは地の文で見せるだけにする（品物の札は単位1の登録の後で足せる）。

// 到着。cities/luxor.json の arrivalStoryId がこの knot を指す。初めて着いたときだけ流れる（行き来の2回目からは流れない）。
// 意図：夜行列車を降りた朝。御者ユースフの「馬の名前はカーター」で彼女が笑い、乗せたがる彼に「歩きたい」と自分で言う。
// ルクソールの軸（東は生きる人の岸、西は死者の岸）と、「谷へは渡し船で西へ」「入れる墓はその日の掲示しだい」をここで渡す。
// ユースフの約束を重ねる癖（「今日だけ、ただ」）は、フィナーレの二重の約束の前振り。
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
# speaker: narrator
# item_out: eg_cairo_postcard_dream_stele
{heroine_name}が鞄から、カイロの宿でもらった絵はがきを出して、ユースフに見せた。
# speaker: narrator
# term: eg_term_dream_stele
表はスフィンクス。裏には、夢の碑文の一節と、何も書いていない余白。
# speaker: eg_yusuf
夢の王さまの墓？　なら谷だ。渡し船で西へ渡って、そのまた奥。……中に入れるかは、その日の掲示しだい
# speaker: heroine
# emotion: smile
その日しだい、か。……入れるといいな。続きの手がかり、谷にあるかもしれないし
# speaker: eg_yusuf
宿はそこの角。次は乗ってよ。カーターが泣くから
-> END

// 【到着】行き来で、2回目にルクソールへ着いた朝（到着の会話は初めてのときだけなので、ここで迎える）。
// 一度ルクソールを発った後（eg_luxor_depart_first を見た後）の、次の到着で一度だけ流れる。
// 彼女が先に立って歩く（道を覚えている）のが、初めの朝との違い。
=== eg_luxor_arrive_again ===
# scene: talk
# at: arrive luxor
# priority: -1
# when: seen eg_luxor_depart_first
# person: eg_yusuf
# sources: none
# background: eg_bg_luxor_station
# speaker: narrator
朝のルクソール駅。馬車の列のいちばん手前で、見覚えのある帽子が持ち上がった。
# speaker: eg_yusuf
おかえり！　カーターが覚えてたよ。……うそ。覚えてたのは僕
{ cond("city luxor"):
    # speaker: eg_yusuf
    祖母に言っとく。お姉さんが来たって言ったら、たぶん鼻を鳴らすよ。……鼻を鳴らすのは、気にしてるとき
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
// この場面の enemy は、フィナーレの相手のザイナブ。
// 題「西へ沈む日」。フィナーレの後、西岸のザイナブの家でお茶をごちそうになった帰り。国営の渡し船で東岸へ戻る夕方。
// ルクソールを閉じるだけで、旅は続く（カイロのエピローグで旅が終わる）。北行きの列車はこの後の出発の時点。
// 設計からの変更：祭りの船は「聖者の子孫が担ぐ」と資料（文化 S13）にあるので、架空のユースフが担ぐ話にはしない。
// 来年の祭りの日に「稼ぎどきに馬車を出すか、祖母の手を引いて祭りに行くか」を、まだ決めていない、にした。
// 2026-11-30 の書き直し：フィナーレで彼女はユースフの側に立って口を出し、ザイナブに嫌われた（代償）。ここでも許されきらない。
// - 彼女が持っていった甘い物を、ザイナブは受け取るが、彼女の顔は見ない。いちばんいいグラスは「怒っている客に出す」もの。
// - ザイナブは彼女に直に答えず、孫に言わせる（「やめな、って言っときな」）。絵はがきのことだけは直に聞く。最後の杖は、誰に上げたか分からない。
// 彼女のこの旅での成長（「わたしが書く」）を、ザイナブが見抜いて一言だけ言う。
=== eg_luxor_epilogue ===
# scene: epilogue
# person: eg_yusuf
# background: eg_bg_luxor_ferry
# speaker: narrator
夕方。西の岸の渡し場で、青い渡し船が、人で埋まるのを待っていた。
# speaker: narrator
ザイナブの家で、お茶を何杯もごちそうになった帰りだった。{heroine_name}が町で選んだ甘い焼き菓子の箱は、ザイナブの手から、そのまま台所へ運ばれていった。礼の言葉は、孫が代わりに言った。
# speaker: narrator
見送りに、ユースフと、杖をついたザイナブが岸まで出てきている。
# speaker: eg_yusuf
今日のお茶、祖母がいちばんいいグラスを出したんだ。……あれ、怒ってる客にだけ出すんだよ。文句を言わせないように
# speaker: eg_zaynab
余計なことを言う口だね
# speaker: eg_zaynab
……次は、祭りの日においで。ラマダンの半月ほど前。来年の話だよ
# speaker: eg_zaynab
この子の帳面には、その日の馬車の予約が三つ入ってたそうだよ
# speaker: eg_yusuf
二つは、断った。……今朝、自分で電話して
# speaker: eg_zaynab
三つ目は
# speaker: eg_yusuf
三つ目は、来年決める。……ばあちゃんこそ、どっちでもいいって顔、してないけど
# speaker: eg_zaynab
どっちでもいいよ。……わたしは
# speaker: heroine
ザイナブさんの「どっちでもいい」は、わたしのと、全然ちがうね
# speaker: narrator
ザイナブは、{heroine_name}ではなく、孫の方を向いた。
# speaker: eg_zaynab
その娘のは、どんなだい
# speaker: heroine
# emotion: exasperated
……自分で決めたくないときの、どっちでもいい
# speaker: eg_zaynab
なら、やめな、って言っときな
# speaker: eg_yusuf
……やめな、だって
# speaker: heroine
# reaction: heroine,exasperated,sweat
聞こえてます
# speaker: narrator
ザイナブは川の方を見たまま、杖の先で{heroine_name}の鞄を指した。
# speaker: eg_zaynab
神殿で、何か考えてたね。あの絵はがきに、書く気かい
# speaker: heroine
# emotion: serious
はい。……何を書くかは、まだ決めてないけど
# speaker: eg_zaynab
決めてないのに、書くって言える人は、書くよ
# speaker: eg_zaynab
……人の家のことに口を出すのは、それからにしな
# speaker: narrator
最後の一人が乗りこむと、船はゆっくり岸を離れた。
# speaker: narrator
岸に残った二人が、小さくなっていく。ユースフは大きく手を振り、ザイナブは杖を一度だけ上げた。誰に向けて上げたのかは、分からなかった。
{ cond("item eg_luxor_boat_model held"):
    # speaker: narrator
    # item_out: eg_luxor_boat_model
    こちらが受け取った木の船を、{heroine_name}は、のぞきこむように見ていた。
}
# speaker: heroine
# emotion: worried
最後まで、一回も、目が合わなかった。……でも、お菓子は、受け取ってもらえた
# speaker: narrator
振り向くと、西の岸の山の向こうへ、日が沈んでいくところだった。
# speaker: heroine
# quiet: line
死んだ人の岸に、日が沈むんだね。……それで、わたしたちは、生きてる人の岸に戻っていく
{
- romance_stage >= 3:
    # speaker: heroine
    # emotion: shy
    ねえ。カイロに戻ったら、行きたい所があるの。ギザの……ううん、まだ内緒
    # speaker: heroine
    # emotion: teasing
    着くまで、言わない。今度の行き先は、わたしが決めたから
- romance_stage == 2:
    # speaker: heroine
    ルクソール、来てよかった。前のわたしなら、あの馬車に、言われるまま乗ってたと思う
    # speaker: heroine
    # emotion: smile
    歩きたいって、言ってみてよかった
- else:
    # speaker: heroine
    カイロに戻ったら、あの余白のこと、ちゃんと考える。……時間、ちょっとちょうだいね
}
# speaker: narrator
東の岸に、灯りがひとつずつ点りはじめた。北へ向かう夜行列車は、あの灯りの向こうの駅から出る。
-> END
