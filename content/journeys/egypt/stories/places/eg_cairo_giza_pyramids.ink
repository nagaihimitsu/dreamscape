INCLUDE modules.ink
-> DONE

// ギザの三大ピラミッドの場所のファイル（設計 3章「ギザの三大ピラミッド（カイロのフィナーレ）」・4章・5章「告白のデート」）。
// 旅全体を締める場所。物語はギザの絵はがき（夢の碑文）で始まり、ここで、割れた後半に彼女が自分の言葉を書いて終わる。
// 1. フィナーレ eg_cairo_finale_battle：ダリアの「三分ではない案内」（相手ダリア、脇役は上司ファトヒ）。
// 2. フィナーレの結果の後 eg_cairo_finale_invitation：彼女が「もう一度ここに来たい。わたしから誘ってもいい？」と言う。
// 3. 告白のデート eg_cairo_date_confession：彼女から。絵はがきの割れた後半に、自分の言葉を書く。返事は始めたときの関係の状態。
// フィナーレが地図に出るのはルクソールのクリアの後（progression/journey.json）なので、王家の谷（カーターの日誌・職人の出勤簿）と
// ルクソール神殿は、どの道でも見た後。カイロの本筋は、終えたものだけを cond("episode …") で拾う（どれも偽でも成り立つ）。

// ───── フィナーレ。battles/catalog.json の eg_cairo_finale_battle の storyId がこの knot を指す。5問。
// 出会い方：見送り。スフィンクスの日にダリアが言った「宿に伝言を」のとおり、宿の受付のナビールがメモを渡す。
// 上司ファトヒは、ダリアの「自分の言葉の案内」が会社で使えるかを見に来ている（スフィンクスでは無線の声だけだった）。
// 5問で状況が動く：1 団体が身を乗り出す／2 団体の客の「奴隷が造った」をダリアが自分の言葉でほどく／3「言った言葉と本当の場所」で
// 彼女が絵はがきに触れる／4 上司が少し動く／5 同じ砂の二つの話。結末：上司は三分版を残し、火曜の午後だけ任せる（全部は変わらない）。
// ダリアは発掘の季節雇いを受けるかを自分で決め、決めたことを言わない。彼女は代わりに決めない。
// 会話の小話の出典：G5 化粧石を運んだと伝えられる話（Wikipedia「Great Pyramid of Giza」の legend。モスクに使ったとは言い切らない）、
// G2 牛21頭（ハワースの推定）、M6 クフ王の船は大ピラミッドの南の穴から（Wikipedia「Khufu ship」）。クイズの事実は各問の sources。
=== eg_cairo_finale_battle ===
# scene: battle
# background: eg_bg_cairo_giza_pyramids
# weather: dust
# speaker: narrator
宿を出るとき、受付のナビールが、たたんだメモを渡してくれた。台地のガイドから預かったという。
# speaker: narrator
# letter: note
台地で、もう一度だけ案内をします。
# letter: note
今度は、三分ではない案内です。来てくれますか。
# letter: note
ダリア
# speaker: narrator
ギザの台地。クフ王のピラミッドの北側に、団体が一つ、輪になっていた。
# speaker: narrator
輪の真ん中に、ダリアがいる。スフィンクスの前で、三分の説明をしていたガイドだ。
# speaker: narrator
今日は、手元に紙を持っていない。
# speaker: narrator
輪の外で、年配の男が腕時計を見ていた。もう三度目だ。
# speaker: eg_fathi
# cutin: name
で、何分かかる？
# speaker: heroine
# emotion: surprised
……あ。あの無線の声
# speaker: narrator
スフィンクスの前で、ダリアの腰の無線機から聞こえた声だ。
# speaker: enemy
……来てくれたんですね。上司のファトヒです。わたしの案内が会社で使えるか、今日は見に来ています
# speaker: enemy
何分かは、分かりません。今日は、案内書にないことを言うので
# speaker: eg_fathi
使えなければ、三分版に戻すだけだ
# speaker: narrator
ダリアは一度だけ深く息を吸って、団体の方へ向き直った。
# speaker: enemy
まずは、いちばん古い『書いた物』の話から始めます
-> quiz(1) ->
# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: narrator
    団体の何人かが、日誌？ と身を乗り出した。ファトヒが、組んでいた腕を組み直す。
- else:
    # speaker: enemy
    名簿でも、秘密の計画でもありません。石を運んだ仕事の記録です
    # speaker: narrator
    団体の何人かが、日誌？ と身を乗り出した。ファトヒが、組んでいた腕を組み直す。
}
# speaker: enemy
何日に石を引いて、どこで泊まったか。メレルは、それを淡々と書きました。四千五百年前の、仕事の日誌です
# speaker: heroine
王さまの言葉じゃなくて、石を運んだ人の言葉なんだね
{ cond("episode eg_cairo_main_gem"):
    # speaker: heroine
    大エジプト博物館で見た、ばらばらだった船も、このピラミッドのそばから出てきたんだよね
    # speaker: enemy
    南側の穴から。1954年に。……王の船も、石も、ここへは川を来ました
}
# speaker: enemy
# term: eg_term_casing_stone
このピラミッドも、もとは外側を白い石で覆われていました
# speaker: enemy
後の時代に剥がされて、カイロの建物に使うために運ばれた、と伝えられています
# speaker: narrator
{heroine_name}はピラミッドの肌を見上げた。今は、石の段が、でこぼこと積み重なって見える。
{ cond("episode eg_cairo_main_islamic_cairo"):
    # speaker: heroine
    スルタン・ハサンのモスクでも、その話を聞きました。本当かどうかは、分からないって
    # speaker: enemy
    わたしも、分かりません。案内書には、分かることしか書いてありませんけど
    # speaker: heroine
    # emotion: smile
    分からないって、言うんですね
    # speaker: enemy
    言います。今日は
- else:
    # speaker: enemy
    どの建物になったかまでは、分かりません。分からないことは、今日は分からないと言います
}
# speaker: eg_cairo_tour_guest
でも結局、奴隷が鞭で打たれて造ったんだろう。映画で見たよ
# speaker: narrator
団体に、うなずく人と苦笑いする人が半分ずつ。ダリアは笑わなかった。
# speaker: enemy
1990年のことです。観光客を乗せた馬が、砂の中の壁につまずきました
-> quiz(2) ->
# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: enemy
    造った人たちの墓でした。あの世で食べるパンとビールの壺まで、添えてあった
- else:
    # speaker: enemy
    牢屋でも陣地でもありません。造った人たちの墓でした。パンとビールの壺が添えてあった
}
# speaker: enemy
発掘を率いた人は、奴隷ならこんなに丁寧に葬られない、と言いました。……わたしも、そう思います
# speaker: enemy
ただ、骨には重い仕事の跡もあります。楽な仕事だったとは、わたしは言いません
# speaker: enemy
毎日、牛が二十一頭届いていた、という見積もりもあります。ハワース博士の推定ですけど
# speaker: heroine
# emotion: happy
お肉、ちゃんと食べてたんだ。……よかった、って言うの、変かな
{ cond("episode eg_cairo_main_saqqara"):
    # speaker: heroine
    サッカラで会ったハーテムさんも、映画の話には、うんざりしてたね
}
# speaker: heroine
王家の谷の職人さんたちの出勤簿にも、休んだ理由が書いてあったよね。サソリに刺された、とか
# speaker: enemy
谷の？ ……ここで働いた人たちにも、きっと、そういう日がありました
# speaker: eg_cairo_tour_guest
映画とは、ずいぶん違うな
# speaker: enemy
1798年、ナポレオンは兵にこう言ったと伝わります。このピラミッドの上から、四十世紀が君たちを見つめている
-> quiz(3) ->
# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: enemy
    ナイルの岸の、エンババ村の近くです。ピラミッドは、遠くに見えていただけ
- else:
    # speaker: enemy
    ここではありません。ナイルの岸の、エンババ村の近く。ピラミッドは、遠くに見えていただけです
}
# speaker: enemy
名前を付けたのは、ナポレオン本人です。……四十世紀が、本当にその戦いを見ていたかどうか
# speaker: narrator
{heroine_name}は、鞄の中の絵はがきをそっと押さえた。
# speaker: heroine
# emotion: serious
言った言葉と、本当の場所が、違うんだね
# speaker: heroine
# term: eg_term_howard_carter
カーターさんもそうだった。その日の日誌の言葉と、後で本に書いた言葉が違ってた
# speaker: enemy
スフィンクスの鼻は、ナポレオンの兵が大砲で撃ち落とした。……よく、そう言われます
-> quiz(4) ->
# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: enemy
    ナポレオンが来る六十年ほど前の絵で、もう鼻はありません。顔には、のみを打ち込んだ跡がある
- else:
    # speaker: enemy
    地震でも、パリへの持ち出しでもないんです。ナポレオンより前の絵で、もう鼻はない。のみの跡が、顔に残っています
}
# speaker: eg_fathi
……その話、三分版に入れたら、何秒だ
# speaker: enemy
三十秒です
# speaker: eg_fathi
ふん
# speaker: narrator
ファトヒはそれきり黙ったが、腕時計からは目を上げていた。
# speaker: enemy
最後の問いは、砂です
-> quiz(5) ->
# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: enemy
    罰です。顔を壊した報いだと、土地の人たちは語りました
- else:
    # speaker: enemy
    宝の覆いでも、川の贈り物でもありません。顔を壊した報いだと、土地の人たちは語りました
}
# speaker: narrator
ダリアは、ピラミッドの間からスフィンクスのある方角を見た。
# speaker: enemy
同じ台地の、同じ砂です。夢の碑文の神さまは、払ってくれと頼んだ
# speaker: enemy
顔を壊した後の人たちは、罰だと語った
# speaker: enemy
# quiet: line
わたしには、ただの砂に見えます。払う人がいるから、ここが見える。……わたしの仕事も、たぶん、それです
{ battle_score >= 4:
    # speaker: narrator
    # se: applause
    団体は、しばらく黙っていた。それから、前の列から順に、拍手が広がっていった。
- else:
    # speaker: narrator
    # se: applause
    団体は、しばらく黙っていた。それから、誰からともなく、拍手が起きた。
}
# speaker: heroine
# emotion: serious
……わたしなら、どっちでもない話を書きたいな
# speaker: narrator
誰に言うでもなくそう言って、{heroine_name}は鞄の上から絵はがきに手を置いた。
# speaker: eg_fathi
三分版は残す。……火曜の午後の回は、君の案内でいい
# speaker: enemy
# reaction: enemy,exclamation
火曜だけ、ですか
# speaker: eg_fathi
火曜だけだ。客が少ない
# speaker: narrator
ファトヒはそれだけ言うと、次の団体を迎えに歩いていった。ダリアは、少しの間、その背中を見ていた。
# speaker: enemy
……実は、発掘の仕事の話が来ているんです。季節の雇いで、受けたら、ここの案内はやめることになる
# speaker: enemy
あなたなら、どうしますか
# speaker: narrator
ダリアは{heroine_name}を見ていた。{heroine_name}は少し考えてから、首を横に振った。
# speaker: heroine
# emotion: smile
わたしが決めたら、だめな気がします。……ダリアさんが決めたことを、聞きたい
# speaker: narrator
ダリアは目を閉じて、一つ息を吐いた。
# speaker: enemy
決めました。でも、まだ言いません
# speaker: enemy
来年ここで会えたら、分かります
# speaker: narrator
ダリアは笑って、団体の方へ戻っていった。手を振るときも、時計は見なかった。
-> END

// ───── フィナーレの結果の後（+1）。彼女が告白のデートに誘う（設計 3章「ヒロインの見せ場」）。
// eg_cairo_her_invitation は告白のデートの冒頭の言い方を変えるだけ（地図に出る条件には書かない）。
// どちらの返事でも、彼女はもう一度来ると決めている（断られても一人で来る、と言う）。
=== eg_cairo_finale_invitation ===
# scene: talk
# title: もう一度、台地へ
# at: finale cairo
# priority: +1
# on_done: set eg_cairo_her_invitation
# sources: none
# background: eg_bg_cairo_giza_pyramids
# speaker: narrator
団体が去ると、台地には、ラクダの鈴と売り子の声だけが残った。
# speaker: narrator
{heroine_name}は絵はがきを出して、しばらく裏の余白を見ていた。
# speaker: heroine
ダリアさん、決めたのに、言わなかったね。……ずるいけど、ちょっとかっこよかった
# speaker: heroine
# emotion: serious
ねえ。帰る前に、もう一度だけ、ここに来たい
# speaker: heroine
# emotion: shy
……わたしから誘っても、いい？
* [「もちろん」と言う]
    # speaker: heroine
    # emotion: smile
    よかった。……断られても、一人で来るつもりだったけど
* [「何をしに？」と聞く]
    # speaker: heroine
    # emotion: teasing
    それは、来てからのお楽しみ。……ちょっとだけ、書きたいことがあるの
-
-> END

// ───── 告白のデート（kind: confession。ヒロインから。設計 5章「告白のデート」）。romance/date_catalog.json の eg_cairo_date_confession。
// 地図に出るのは、カイロのフィナーレの後、まだ恋人でないとき（頭の # when:）。一度だけ（repeatable: false）。
// 地図の出来事はデータの担当が travel/cairo.json に置く（地点は台地のスフィンクスの側、閉場の前の時間枠を勧める：報告の「メインの会話へ」）。
// 返事（confession_result）は、デートを始めたときの関係の状態で決まる（乱数なし）。告白のデートなので # profile: を書かない。決まった増減 # rel: は書ける。
// どの返事でも、彼女は絵はがきの割れた後半に自分の言葉を書く（eg_cairo_wrote_stele。エピローグと絵はがきの持ち物の行が読む）。
// 芯：王は夢を自分で彫らせ、カーターは日誌と本で違う言葉を書いた。彼女は「書いた言葉と、言う言葉」を同じにする。
//   成立：書いた二行を見せて、声でも言う。保留：書いたけれど、まだ読ませない（決めたら自分で言う）。断り：書いた二行は恋の言葉ではない。
// 前の場面の拾い方：ハーン・ハリーリで香油を断っていなければ香りの一言、イスラーム地区で自分でスカーフを巻いていれば一言、
// カルナックで自分で七回歩いていれば（成立の道で）「願いは言わない」の一言。
// 台地は人が多いので、触れ合いは控えめ（文化 S59・設計 0章の5）。手を取ろうとすると、彼女が「ここでは、ね」と選ぶ。
=== eg_cairo_date_confession ===
# scene: date
# title: 割れた石の続き
# when: episode eg_cairo_finale
# when: not couple
# on_done: set eg_cairo_wrote_stele
# background: eg_bg_cairo_great_sphinx
# bgm: immersed
# speaker: narrator
団体のバスが一台ずつ台地を下りていき、見物の台に、人が少なくなっていた。
{ cond("flag eg_cairo_her_invitation"):
    # speaker: heroine
    # emotion: shy
    来てくれて、ありがとう。……誘ったの、わたしなのにね。ちょっと緊張してる
- else:
    # speaker: heroine
    もう一度、ここに来たかったの。帰る前に、どうしても
}
# speaker: narrator
柵の向こうで、スフィンクスは、初めて来た日と同じ顔をしていた。前脚の間の石板も、同じ所に立っている。
// 初めて来た日の、まどろみの声の名残（スフィンクスの本筋。拡張の設計 1.5）。返事の道に関係なく一行だけ。
# speaker: narrator
初めて来た日、見物の台の陰でまどろんだとき、なぞを出す声を聞いた気がした。
# speaker: heroine
今日は、何も聞こえないね
{ cond("episode eg_cairo_main_khan_el_khalili") and not cond("flag eg_cairo_declined_perfume"):
    # speaker: narrator
    風の向きが変わって、かすかに香油の匂いがした。ハーン・ハリーリで、彼女が自分で選んだ香りだ。
    # speaker: heroine
    # emotion: shy
    今日は、あれをつけてきたの。……自分で選んだものを、一つ、持っていたくて
}
// スカラベのお守り（単位7の eg_luxor_scarab_amulet、旅の間持ち歩く品物）を持っていれば、彼女が主人公に預ける。
// 心臓のスカラベは、心臓が本人に不利な証言をしないように黙らせるお守り（文化 S56）。
{ cond("item eg_luxor_scarab_amulet held"):
    # speaker: narrator
    彼女は首から小さなスカラベのお守りを外して、こちらの手のひらにのせた。
    # speaker: narrator
    ルクソールのカルナックで、彼女が自分で選んだお守りだ。
    # speaker: heroine
    心臓が、本人に都合の悪いことを言わないように黙らせるお守り、だったよね
    # speaker: heroine
    # emotion: serious
    ……今日は、黙らせたくないから。持ってて
}
# speaker: narrator
# item_out: eg_cairo_postcard_dream_stele
{heroine_name}は鞄から、あの絵はがきとペンを出した。
# speaker: heroine
# emotion: serious
続き、書いてもいい？
# speaker: narrator
こちらがうなずくと、彼女は石板と同じ向きに絵はがきを持ち、余白にペンを当てた。一行書いて、止まって、また書く。
* [「何を書いてるの？」と聞く # option: ask_what]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing
    まだ、だめ。……のぞいたら、書くのやめちゃうよ？
    # speaker: narrator
    彼女は絵はがきを胸に引き寄せて、背中を少しこちらに向けた。ペンの音だけが続いた。
* [書き終わるまで、黙って待つ # option: wait_quietly]
    # rel: trust +1
    # speaker: narrator
    柵にもたれて、台地を下りていくバスを数えた。四台目で、ペンの音が止まった。
    # speaker: heroine
    # emotion: smile
    待っててくれたね。急かされたら、きっと書けなかった
* [「隣で、何か書いてもいい？」と聞く # option: write_too]
    # rel: affection +1
    # speaker: heroine
    # emotion: surprised
    え、あなたも？ ……いいよ。でも、絵はがきは一枚しかないから
    # speaker: narrator
    彼女はガイドブックの最後の白い頁を、一枚破ってくれた。並んで書いた。何を書いたかは、彼女も聞かなかった。
-
# speaker: heroine
夢の続きは、王さまのものだから、書かなかった。……わたしが書いたのは、わたしの続き
{ cond("flag eg_cairo_scarf_self"):
    # speaker: heroine
    イスラーム地区で、スカーフを自分で巻いたとき、思ったの。自分で決めると、変じゃなくなるんだなって
}
{
- confession_result == "accepted":
    -> said_it
- confession_result == "deferred":
    -> not_yet
- else:
    -> not_love
}

// 成立：彼女から。書いた二行を見せて、声でも言う。交際開始の画面はゲームが出す。
= said_it
# speaker: narrator
彼女は絵はがきを裏返して、こちらに向けた。鉛筆の英語の下に、彼女の字が二行並んでいた。
# speaker: narrator
# letter: card
わたしの望みは、わたしが言う。
# letter: card
あなたと、この先も歩きたい。
# speaker: heroine
# emotion: serious
書いたけど、声でも言うね
# speaker: heroine
# quiet: line
# pause: 600
あなたのことが好き。迷ったけど、ちゃんと、わたしから言いたかった
# speaker: heroine
書いた言葉と、言う言葉。……今日は、同じにしたかったの
{ cond("flag eg_luxor_scarab_walked"):
    # speaker: heroine
    # emotion: teasing
    カルナックで七回まわったときの願いは、まだ言わない。……叶ったかどうかは、自分で分かるから
}
* [「僕も、好きだ」と言う # option: me_too]
    # speaker: heroine
    # emotion: shy_deep
    ……うん。知ってた、って言いたいけど。聞けて、よかった
    # speaker: heroine
    # emotion: smile
    怖かったの、本当だから
* [黙って、彼女の手を取ろうとする # option: reach_hand]
    # speaker: narrator
    伸ばした手に、彼女は自分の手ではなく、絵はがきの端を持たせた。
    # speaker: heroine
    # emotion: teasing
    ここでは、ね。……代わりに、こっちを半分持って
    # speaker: heroine
    # emotion: shy
    続きは、二人で持つものだから
* [「その二行、ずっと覚えておく」と言う # option: keep_the_lines]
    # speaker: heroine
    # emotion: teasing
    覚えなくても、ここに書いてあるのに
    # speaker: heroine
    # emotion: shy_deep
    ……でも、うれしい。書いた言葉を、覚えててくれる人がいるの
-
// シタデルの坂の下でカルカデの意味を聞いていれば（単位4の交流 eg_cairo_citadel_karkade）、乾杯の色の一言。結婚の祝いはカルカデで乾杯（文化 S44）。
{ cond("seen eg_cairo_citadel_karkade"):
    # speaker: heroine
    # emotion: teasing
    帰りに、カルカデ飲もう。……あの赤い色、乾杯の色なんでしょ
}
# speaker: narrator
スフィンクスは、前と同じ顔でこちらを見ていた。石板の後半は、今も割れたままだ。
# speaker: narrator
続きは、彼女の字で、絵はがきの方に書いてある。
-> END

// 保留：書いたけれど、まだ読ませない。逃げているのではなく、自分で決めてから言いたい（設計 5章）。宿で一度眠った後に、彼女の返事（単位1の eg_cairo_date_answer）。
= not_yet
# speaker: narrator
書き終えると、彼女は絵はがきを裏返さずに、両手で胸に当てた。
# speaker: heroine
# emotion: serious
これは、まだ読まないで
# speaker: heroine
逃げてるんじゃないよ。決めたら、自分で言うから。書いた言葉と、言う言葉を、同じにしたいの
# speaker: heroine
# emotion: shy
……だから、少しだけ、待ってて
* [「待ってる」と言う # option: will_wait]
    # speaker: heroine
    # emotion: smile
    うん。……ありがとう。待たせるのに、ありがとうって、変だね
* [「読まなくても、少し分かる気がする」と言う # option: kind_of_know]
    # speaker: heroine
    # emotion: teasing
    分かった気になってるでしょ。……当たってるかどうかは、教えない
* [「決めるのは、君だから」と言う # option: your_call]
    # speaker: heroine
    # emotion: serious
    うん。……そう言ってくれるから、ちゃんと決めたくなる
-
# speaker: narrator
彼女は絵はがきを、ガイドブックの間に挟んで鞄にしまった。
# speaker: narrator
石板の後半は、今も割れたままだ。続きは、彼女の鞄の中にある。
-> END

// 断り：書いた二行は、恋の言葉ではない。言葉の重さを大事にする彼女の答え（バイブル 03）。主人公の返しは、どれも受け止める言葉。
= not_love
# speaker: narrator
彼女は絵はがきを裏返して、こちらに向けた。鉛筆の英語の下に、彼女の字が二行並んでいた。
# speaker: narrator
# letter: card
行きたい所は、わたしが言う。
# letter: card
砂は、自分で払う。
# speaker: heroine
これが、わたしの続き。……恋の言葉じゃ、ないけど
# speaker: heroine
# emotion: serious
あなたといる旅が好き。でも、恋人かどうかは、今のわたしには、まだ分からない
# speaker: heroine
分からないまま、好きって言いたくないの。その言葉は、軽くしたくないから
* [「書いてくれて、うれしい」と言う # option: glad_you_wrote]
    # speaker: heroine
    # emotion: smile
    うん。見せるの、ちょっと勇気がいった。読んでくれて、ありがとう
* [「旅の続きも、一緒に行こう」と言う # option: keep_traveling]
    # speaker: heroine
    # emotion: smile
    うん。それは、迷わないで言える。……行きたい所、もう一個あるんだ
* [「その二行、いいと思う」と言う # option: good_lines]
    # speaker: heroine
    # emotion: teasing
    ほんと？ 二行目、ちょっと格好つけすぎたかなって思ってたの
    # speaker: heroine
    ……でも、消さない。わたしが書いたから
-
# speaker: narrator
スフィンクスは、前と同じ顔でこちらを見ていた。石板の後半は、今も割れたままだ。
# speaker: narrator
続きは、彼女の字で、絵はがきの方にある。
-> END
