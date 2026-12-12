// 【場所のファイル】見本の宿（cities/<都市ID>/<接頭辞>_<都市ID>_<場所>.ink）。宿の場所のファイルには、その都市のエピローグの場面を書く
// （到着の会話は、都市に着いた時点の場面 # at: arrive <都市> に書く。見本の街には到着の会話がない）。見本の街と人物は架空。
// - 1行目は INCLUDE modules.ink（ゲームが用意する呼び口と変数。VAR はここに書かない）、次の行は -> DONE。knot の名前＝場面のID。
INCLUDE modules.ink
-> DONE

// ───── 都市エピローグ：都市フィナーレのあとに読む短い締めくくり。ほかと同じ場面（# scene）で、# at: を書かず、
//   ほかの場面の # then: smp_mihon_epilogue が開く（下の「この街の最後の朝」と、任意の部分の街の終わりの場面
//   smp_mihon_city_end.ink のフィナーレの後の広場）。終えると都市クリア（# on_done: clear）。
// - 日本語の選択肢と、選択肢のすぐ次の行の効果の札（# rel: など）を書ける（段階3a）。# effect は置かない。
//   効果のある選択肢には # option: を付ける。
// - romance_stage（1〜4）と ending_reached で少しだけ分岐してよい。全組合せで台詞が出るようにする。
// - # speaker: enemy は、場面の最初の # person:（ここではフィナーレの相手のハンナ）の名前で表示される。ほかの人は progression/story.json の people に宣言すれば、# speaker: <人物ID> で話せる。
// - 行の札の例：「思い出しそう」の行の # recall:（その行だけ、アルバムの時計塔の絵 smp_album_clock_tower が背景に
//   うっすら出る。アルバムには入らない）と # quiet: line（その行だけ静かに：上の帯が隠れ、字が少しゆっくり、背景が落ち着く）。
//   ハンナの行の # remembered（値なし。フィナーレのクイズのときのハンナの言葉が、頭の中でもう一度聞こえる行。名札に「回想」が付き、
//   窓が思い出の色になり、その人の立ち絵は出ない。同じ行の # speaker: に人物ID・enemy・heroine を書く）。
=== smp_mihon_epilogue ===
# scene
# on_done: clear
# person: smp_mihon_hanna
# bgm: touching_moments_four
# background: smp_bg_mihon_hotel
# speaker: narrator
出発の朝、宿の窓から時計塔が見えた。針は、やっぱり三時を指している。
# speaker: heroine
# recall: smp_album_clock_tower
# quiet: line
短い滞在だったね。でも、あの針を見るたびに思い出しそう
# speaker: narrator
塔の下で、ハンナが街の人たちに囲まれていた。止まった三時をどうするか、みんなで話しているらしい。
# speaker: enemy
# remembered
旅の人に『時間にいいかげんな街』と言われるのは、もう嫌なの
# speaker: narrator
宿を出ると、塔の上からトーマが手を振った。鐘が二度、少し不揃いに鳴る。
# speaker: heroine
# reaction: heroine,surprised,question
あれ？　戻ってきた人のための鐘だよね。わたしたち、今から出るところなのに
# speaker: narrator
トーマが大きく口を動かした。たぶん、「また三時に」。
* [手を振り返す # option: wave_back]
    # rel: affection +1
    # speaker: narrator
    {heroine_name}と二人で、塔に向かって大きく手を振った。
* [鐘の音が消えるまで、黙って聞いている # option: listen]
    # speaker: narrator
    二人は立ち止まって、鐘の余韻が石畳に消えていくのを聞いていた。
-
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: shy
    ……ね、{player_address}。次の三時も、一緒に来られたらいいな
- else:
    # speaker: heroine
    # emotion: smile
    来られるときに、また来よう。今度は、わたしが鐘を鳴らしてもらう番かも
}
-> END

// ───── 宿の時点の +2：起きた後。フィナーレを終えた次の朝に、エピローグへ進む（# then: smp_mihon_epilogue）。
// - 見本の街のフィナーレの場面は頭に # then: を書かないので、フィナーレの後は街歩きに戻る。この場面が、エピローグを
//   始める必須の道（ほかの旅行編は、フィナーレの場面の頭の # then: ですぐに開く）。任意の部分の街の終わり
//   （smp_mihon_city_end.ink）を入れると、フィナーレのすぐ後の広場でも始められ、この朝は「もう少し、歩こう」を選んだ人の受け皿になる。
// - これがないと都市をクリアできなくなり（クリアはエピローグの # on_done: clear）、ビルドと探索テストが止める
//   （見本の編は都市が1つ＝旅の最後の都市のため）。
=== smp_mihon_last_morning ===
# scene
# title: この街の最後の朝
# at: hotel mihon_hotel
# priority: +2
# when: done smp_mihon_finale_battle
# when: not done smp_mihon_epilogue
# then: smp_mihon_epilogue
# sources: none
# background: smp_bg_mihon_hotel
# speaker: heroine
おはよう。窓の外、今日も三時。……そろそろ、この街ともお別れだね
-> END
