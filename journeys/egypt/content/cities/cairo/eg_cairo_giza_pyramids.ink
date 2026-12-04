INCLUDE modules.ink
-> DONE

// ギザの三大ピラミッドの場所のファイル（設計 3章「ギザの三大ピラミッド（カイロのフィナーレ）」・4章・5章「告白のデート」）。
// 旅全体を締める場所。物語はギザの絵はがき（夢の碑文）で始まり、ここで、割れた後半に彼女が自分の言葉を書いて終わる。
// 1. フィナーレ eg_cairo_finale_battle：ダリアの「三分ではない案内」。団体が来ず、上司ファトヒが客のふりをする（相手ダリア）。
// 2. フィナーレの結果の後 eg_cairo_finale_invitation：彼女が「もう一度ここに来たい。わたしから誘ってもいい？」と言う。
// 3. 告白のデート eg_cairo_date_confession：彼女から。絵はがきの割れた後半に、自分の言葉を書く。返事は始めたときの関係の状態。
// フィナーレが地図に出るのはルクソールのクリアの後（progression/journey.json）なので、王家の谷（カーターの日誌・職人の出勤簿）と
// ルクソール神殿は、どの道でも見た後。カイロの本筋は、終えたものだけを cond("episode …") で拾う（どれも偽でも成り立つ）。

::: episode eg_cairo_finale
kind: city_finale
when: city luxor
when: episode eg_cairo_main_great_sphinx
when: episodes cairo >= 4
epilogue_story: places/eg_cairo_hotel.eg_cairo_epilogue
battle: eg_cairo_finale_battle
title: 案内書にないこと
description: ダリアから宿に伝言が届いた。ギザの台地で、三分ではない案内をするという。
clear_title: 案内書にないこと
clear_description: 団体は来ず、上司が客のふりをした五十三分の案内だった。同じ台地の同じ砂を、神は払えと頼み、人は罰だと語った。ダリアは、砂を払う側へ行くと決めた。
:::

::: battle eg_cairo_finale_battle
title: 案内書にないこと
description: 上司の前で、ダリアが三分ではない案内をする。
scope: city_finale
city: cairo
enemy_name: ダリア
enemy_title: ギザの台地のガイド
enemy_description: 会社の三分版ではなく、自分の言葉で最後まで案内したい。発掘の季節雇いの返事は、今日まで。
quiz: eg_cairo_finale_quiz
background: eg_bg_cairo_giza_pyramids
portrait: abstract
:::

// ───── フィナーレ。5問。
// 2026-11-30（3回目の直し）：インド編のタージ・マハルのフィナーレ（ガイドが客の前で語り、話は一部だけ変わる）と重ならないように作り直した。
// 出会い方：見送り。スフィンクスの日にダリアが言った「宿に伝言を」のとおり、受付のナビールがメモを渡す。
// 台地に着くと、予約の団体のバスが環状道路で止まって来られない。客がいないので、上司ファトヒが「俺が客をやる」と、
// 土産物の帽子をかぶり、ストップウォッチを押す（笑いの入口）。5問は、ファトヒが客のふりで投げる、客が必ず聞く質問。
//   1 いちばん古い書いた物（メレルの日誌）／2「奴隷が鞭で」を、造った人の墓でほどく／3 ピラミッドの戦いの場所（名前を借りた話）／
//   4 スフィンクスの鼻／5 同じ砂の二つの話。
// 発掘の季節雇いの返事が今日までなのは、二人とも分かっている（白状にしない）。案内の途中で電話が震える。彼女が「この台地で、
// いちばん好きな所は」と聞くと、ダリアは足もとを指す。4問目の後、ダリアは一分だけ石の陰で電話をかける。
// 結末（型：手に入れたものを手放して、自分で行く）：5問目の後、ダリアは「払う側に行きます」と言う。ファトヒは、持ってきた
// 「来月から新人の研修を任せる。三分版も作り直していい」という話を出すが、もう遅い。ダリアは行く。案内は変わらず、彼女が去る。
// ファトヒ「掘り当てたら、客に話せ。三分でな」。拍手は置かない。彼女（ヒロイン）は代わりに決めない。決めたのはダリアで、言葉にもする。
// 会話の小話の出典：G5 化粧石を運んだと伝えられる話（Wikipedia「Great Pyramid of Giza」の legend。モスクに使ったとは言い切らない）、
// G2 牛21頭（ハワースの推定）、M6 クフ王の船は大ピラミッドの南の穴から（Wikipedia「Khufu ship」）。クイズの事実は各問の sources。
// 団体のバスが止まった・ファトヒの研修の話・ダリアの電話は、場面のための【仮定】。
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
ギザの台地。クフ王のピラミッドの北側で、ダリアが一人、立っていた。今日は、手元に紙を持っていない。
# speaker: narrator
まわりに、団体の姿はなかった。
# speaker: enemy
……来てくれたんですね。それが、団体のバスが、環状道路で止まってしまって
# speaker: heroine
# reaction: heroine,surprised,question
えっ。じゃあ、今日の案内は……
# speaker: narrator
砂を踏む音がして、年配の男が近づいてきた。腕時計を見て、首から下げたストップウォッチを確かめる。
# speaker: eg_fathi
# cutin: name
で、何分かかる？
# speaker: heroine
# emotion: surprised
……あ。あの無線の声
# speaker: narrator
スフィンクスの前で、ダリアの腰の無線機から聞こえた声だ。
# speaker: enemy
上司のファトヒです。わたしの案内が会社で使えるか、今日は見に来るはずでした。……客のいる前で
# speaker: eg_fathi
客がいないなら、俺が客をやる
# speaker: narrator
ファトヒは、そばの土産物の売り子から、ピラミッドの刺繍の入った帽子を一つ買って、かぶった。驚くほど似合わなかった。
# speaker: eg_fathi
客は、必ず同じことを聞く。三十年、聞かれてきた。……始め
# speaker: narrator
# se: pen_click
ストップウォッチが、かちりと鳴った。
# speaker: heroine
# reaction: heroine,teasing,music
帽子、すごく観光客……
# speaker: eg_fathi
観光客だからな。……ガイドさん、ピラミッドの話で、いちばん古い書いた物は何だい
# speaker: narrator
声まで変えている。ダリアは一度だけ唇を噛んで、笑いをこらえた。それから、{heroine_name}とこちらを見た。
# speaker: enemy
お二人も、客です。……どう思いますか

::: quiz eg_cairo_finale_merer_diary
difficulty: medium
question: 「ピラミッドについて、いちばん古い書き物から始めましょう」とガイドが言います。メレルという役人がつけたパピルスの日誌が、2013年に見つかりました。それには何が記録されているでしょう？
answer: 彼の一隊が、トゥーラからギザへ、白い石灰岩を船で運んだこと。
answer: ピラミッドを造る間に死んだ奴隷たちの名簿。
answer: 内部の隠し部屋についての、王の秘密の計画。
correct: 1
hint: メレルは、王でも神官でもない、中くらいの役人。石の外側の白さは、どこから来た？
right: 2013年に紅海の岸（ワディ・アル・ジャルフ）で見つかった「メレルの日誌」は、文字のある最古のパピルスです。メレルの一隊はトゥーラの石切り場から白い石灰岩を船に積み、ギザへ運んでいました。日誌はその仕事を淡々と書き、大ピラミッドの元の名「アケト・クフ（クフの地平線）」も出てきます。ピラミッドの外側の白い化粧石は、こうして川を来ました。
wrong: 日誌に書かれていたのは、奴隷の名簿や隠し部屋の計画ではなく、トゥーラの石切り場から白い石灰岩を船でギザへ運んだ仕事の記録でした。大ピラミッドの元の名「アケト・クフ」も出てきます。
:::

# background: eg_bg_cairo_giza_pyramids
{ quiz_correct:
    # speaker: enemy
    そう。石を運んだ仕事の、日誌です
- else:
    # speaker: enemy
    名簿でも、秘密の計画でもありません。石を運んだ仕事の、日誌です
}
# speaker: eg_fathi
日誌？　……客は、そこで眠る
# speaker: enemy
眠りません。何日に石を引いて、どこで泊まったか。メレルは、それを淡々と書きました。四千五百年前の、仕事の日誌です
# speaker: heroine
王さまの言葉じゃなくて、石を運んだ人の言葉なんだね
# speaker: eg_fathi
……俺は、眠らなかった。客としてな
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
    わたしも、確かめられませんでした。三分版なら、ここは飛ばす所です
    # speaker: heroine
    # emotion: smile
    今日は、飛ばさないんですね
    # speaker: enemy
    飛ばしません。今日は
- else:
    # speaker: enemy
    どの建物になったかまでは、確かめられていません。三分版なら、飛ばす所です
}
# speaker: narrator
# se: phone_vibrate
ダリアの上着のポケットで、携帯が震えた。ダリアは画面を一度だけ見て、しまった。
# speaker: eg_fathi
発掘のほうか。季節雇いの返事は、今日までだろう
# speaker: enemy
案内の途中です
# speaker: narrator
ファトヒは何も言わずに、帽子のつばを下げた。また、客の顔に戻る。
# speaker: eg_fathi
でも結局、奴隷が鞭で打たれて造ったんだろう。映画で見たよ
# speaker: narrator
三十年分の客の言い方そのものだった。ダリアは、笑わなかった。
# speaker: enemy
1990年のことです。観光客を乗せた馬が、砂の中の壁につまずきました

::: quiz eg_cairo_finale_builders_tombs
difficulty: medium
question: 「1990年、観光客を乗せた馬が、砂に隠れた壁につまずきました」と彼女は言います。その壁は何で、造った人々について何を示したのでしょう？
answer: 奴隷の牢屋。ピラミッドが力ずくで造られたことを示した。
answer: 砂漠を見張るために築かれた、ナポレオンの陣地の壁。
answer: 造った人々の墓。あの世のためのパンとビールが添えられたものもあった。
correct: 3
hint: 壁は、ピラミッドのすぐ近くの砂の下にあった。造った人たちは、仕事の後、そして一生の終わりに、どこにいた？
right: 壁は、ピラミッドを造った人々の墓でした。2010年に見つかった墓には、あの世で食べるパンとビールの壺が添えられていました。発掘を率いたハワースは「奴隷だったら、こんなに丁重に葬られるはずがない」と言っています。ただ、発掘に関わった人は、重い仕事だったとも述べています。ベルリンのエジプト博物館の元館長は、奴隷説を「タブロイドとハリウッドのもの」と言っています。
wrong: 壁は牢屋やナポレオンの陣地ではなく、ピラミッドを造った人々の墓でした。パンとビールの壺が添えられ、発掘を率いたハワースは「奴隷なら、こんなに丁重に葬られない」と言いました。ただ、重い仕事だったことも確かなようです。
:::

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
# speaker: eg_fathi
牛二十一頭。……それは、客が喜ぶ。写真を撮る
{ cond("episode eg_cairo_main_saqqara"):
    # speaker: heroine
    サッカラで会ったハーテムさんも、映画の話には、うんざりしてたね
}
# speaker: heroine
王家の谷の職人さんたちの出勤簿にも、休んだ理由が書いてあったよね。サソリに刺された、とか
# speaker: enemy
谷の？ ……ここで働いた人たちにも、きっと、そういう日がありました
# speaker: eg_fathi
次。……ナポレオンは、ここで戦ったんだろう。四十世紀が見つめている、とか言って
# speaker: enemy
1798年、ナポレオンは兵にそう言ったと伝わります。このピラミッドの上から、四十世紀が君たちを見つめている、と

::: quiz eg_cairo_finale_battle_place
difficulty: medium
question: 「1798年、ナポレオンは兵たちに、このピラミッドから四十世紀が君たちを見つめている、と言ったとされます」と彼女は言います。「ピラミッドの戦い」は、実際にはどこで戦われたのでしょう？
answer: まさにここ、大ピラミッドそのもののふもと。
answer: ナイルのそばのエンババ村の近く。遠く離れた所。
answer: 台地の上の、三つのピラミッドのちょうど間。
correct: 2
hint: 戦いに名前を付けたのは、勝った本人。名前のとおりの場所だったとは限らない。
right: 1798年の戦場は、ナイルの岸のエンババ村の近くで、ピラミッドは遠くに見えていただけでした。「ピラミッドの戦い」と名付けたのはナポレオン自身です。「四十世紀が見つめている」という言葉も、兵への「日々の命令」として伝わるものです。言った言葉と、本当の場所は違っていました。
wrong: 戦いはピラミッドの足もとや台地の上ではなく、ナイルの岸のエンババ村の近くで戦われました。ピラミッドは遠くに見えていただけで、名付けたのはナポレオン自身です。
:::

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
ピラミッドの名前を借りたんだ。……そのほうが、遠くまで届くから
# speaker: narrator
ファトヒがストップウォッチを見て、何か言いかけた。その前に、{heroine_name}がダリアのほうへ一歩出た。
# speaker: heroine
ダリアさん。この台地で、いちばん好きな所は、どこですか
# speaker: narrator
ダリアは、ピラミッドを見なかった。スフィンクスのある方角も見なかった。
# speaker: narrator
靴の先で、足もとの砂を、とんと一度叩いた。
# speaker: enemy
……ここ。まだ誰も見ていない所です
# speaker: narrator
ファトヒが、帽子のつばの下で、ちらりとダリアを見た。それから、わざとらしく咳払いをした。
# speaker: eg_fathi
スフィンクスの鼻は、ナポレオンの兵が大砲で撃ち落としたんだろう

::: quiz eg_cairo_finale_sphinx_nose
difficulty: hard
question: 「ナポレオンの兵がスフィンクスの鼻を撃ち落とした、と言われます」と彼女は言います。証拠は何を示しているでしょう？
answer: フランス人が来た直後の地震で、鼻が落ちた。
answer: フランス人が鼻を取り外し、調べるためにパリへ持っていった。
answer: ナポレオンが来る前の1737年の絵に、すでに鼻がない。
correct: 3
hint: ナポレオンがエジプトに来たのは1798年。鼻がいつなくなったかは、どんな物で確かめられる？
right: ナポレオンが来る60年ほど前、1737年のノルデンの絵で、もう鼻はありません。顔には、鼻の付け根と鼻の下に棒かのみを打ち込んだ跡があり、わざとこじり取られたと考えられています。15世紀の歴史家マクリーズィーは、1378年にスーフィーのサーイム・アッ＝ダフルが偶像として顔を壊したと書きました（ほかの時代とする書き手もいます）。
wrong: 地震でも、フランスが持ち去ったのでもありません。ナポレオンが来る前、1737年のノルデンの絵で、もう鼻はありませんでした。顔には、のみを打ち込んだような跡が残っています。
:::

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
ダリアは、ポケットに手を入れた。
# speaker: enemy
……一分、ください
# speaker: narrator
ダリアは、崩れた化粧石の陰へ歩いていった。背中を向けて、携帯を耳に当てる。何度か、うなずいているのが見えた。
# speaker: heroine
# emotion: worried
……今の、電話
# speaker: narrator
ファトヒは答えなかった。ストップウォッチは、止めなかった。
# speaker: narrator
戻ってきたダリアの顔は、行く前と、少しだけ違っていた。
# speaker: enemy
最後の問いは、砂です

::: quiz eg_cairo_finale_sand_punishment
difficulty: medium
question: 「最後の問いは、砂についてです」とガイドが言います。顔が傷つけられた後、台地の近くに住む人々は、そこを覆う砂について何を信じたのでしょう？
answer: スフィンクスを傷つけたことへの罰だ。
answer: 畑を守るための、川からの贈り物だ。
answer: 王がそこに埋めた宝を隠している。
correct: 1
hint: 夢の碑文の神は、砂に困っていた。その顔を壊したあとの砂を、人々はどう受け取った？
right: マクリーズィーによれば、そのあたりの人々は、台地を覆っていく砂を、顔を壊した行いへの報いだと信じました。別の書き手は、1365年の十字軍のアレクサンドリア襲撃までも「スフィンクスの鼻を折ったことへの天罰」と書いています。夢の碑文では、神が「聖域の砂がわたしに迫っている」と言っていました。同じ台地の同じ砂を、神は払ってほしいと頼み、人々は罰だと語ったのです。
wrong: 人々は砂を、川の贈り物や宝の覆いだとは語りませんでした。マクリーズィーによれば、台地を覆う砂は、スフィンクスの顔を壊した行いへの報いだと信じられていました。
:::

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
# speaker: heroine
# emotion: serious
……わたしなら、そのどっちでもない話を書きたいな
# speaker: narrator
誰に言うでもなくそう言って、{heroine_name}は鞄の上から絵はがきに手を置いた。ダリアが、ちらりとそれを見た。
# speaker: enemy
# quiet: line
わたしには、ただの砂に見えます。払う人がいるから、ここが見える
# speaker: enemy
……わたしは、払う側に行きます。さっき、返事をしました
# speaker: narrator
# se: pen_click
ストップウォッチが、かちりと止まった。
# speaker: eg_fathi
……五十三分
# speaker: narrator
ファトヒは帽子を脱いで、上着の内ポケットから、たたんだ紙を一枚出した。
# speaker: eg_fathi
来月から、新人の研修を、お前に任せるつもりだった。三分版も、作り直していい、と。……上に、話を通してきた
# speaker: narrator
ダリアの手が、一度だけ、上着のポケットの携帯のほうへ動いた。それから、止まった。
# speaker: eg_fathi
……電話は、もう切れてるぞ
# speaker: enemy
……はい。切ったのは、わたしです
# speaker: narrator
ダリアは、紙を受け取らなかった。ファトヒも、差し出したままにはしなかった。たたみ直して、ポケットに戻す。
# speaker: enemy
それでも、行きます
# speaker: eg_fathi
……で、何月からだ
# speaker: enemy
来月から
# speaker: eg_fathi
掘り当てたら、客に話せ。……三分でな
# speaker: narrator
ダリアが、声を出して笑った。この台地で、初めて聞く笑い声だった。
{
- battle_score == 5:
    # speaker: enemy
    五つとも、当てられました。……案内のしがいがない客です
- battle_score >= 3:
    # speaker: enemy
    いくつか外れて、ちょうどよかった。外れた所で、話が長くなるので
- else:
    # speaker: enemy
    外れのほうが多かった。おかげで、五十三分になりました
}
# speaker: narrator
ファトヒは帽子をダリアの頭にのせると、次の予約を確かめに、駐車場のほうへ歩いていった。
# speaker: enemy
最後のお客さんが、あなたたちと、あの人でよかった
# speaker: narrator
ダリアは似合わない帽子をかぶったまま、足もとの砂を、もう一度だけ靴の先で叩いた。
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
ダリアが似合わない帽子のまま去っていくと、台地には、ラクダの鈴と売り子の声だけが残った。
# speaker: narrator
{heroine_name}は絵はがきを出して、しばらく裏の余白を見ていた。
# speaker: heroine
ダリアさん、行っちゃうんだね。あんなに上手なのに。……でも、決めたときの顔、ちょっとかっこよかった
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

::: date eg_cairo_date_confession
kind: confession
title: 割れた石の続き
description: 「帰る前に、もう一度だけ、ここに来たい」。彼女に誘われて、スフィンクスの見物の台へ。鞄から、あの絵はがきとペンが出てきた。
min_romance_stage: 1
min_affection: 0
reward_only_once: true
background: eg_bg_cairo_great_sphinx
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 1
:::

// ───── 告白のデート（kind: confession。ヒロインから。設計 5章「告白のデート」）。romance/date_catalog.json の eg_cairo_date_confession。
// 地図に出るのは、カイロのフィナーレの後、まだ恋人でないとき（頭の # when:）。一度だけ（repeatable: false）。
// 地図の出来事はデータの担当が travel/cairo.json に置く（地点は台地のスフィンクスの側、閉場の前の時間枠を勧める：報告の「メインの会話へ」）。
// 返事（confession_result）は、デートを始めたときの関係の状態で決まる（乱数なし）。告白のデートなので # profile: を書かない。決まった増減 # rel: は書ける。
// どの返事でも、彼女は絵はがきの割れた後半に自分の言葉を書く（eg_cairo_wrote_stele。エピローグと絵はがきの持ち物の行が読む）。
// 芯：王は夢を自分で彫らせ、カーターは日誌と本で違う言葉を書いた。彼女は「書いた言葉と、言う言葉」を同じにする。
//   成立：書いた二行を見せて、声でも言う。保留：書いたけれど、まだ読ませない（決めたら自分で言う）。断り：書いた二行は恋の言葉ではない。
// 前の場面の拾い方：ハーン・ハリーリの真鍮の小皿を持っていれば一言、イスラーム地区で自分でスカーフを巻いていれば一言、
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
    帰る前に、どうしても、ここに戻ってきたかったの
}
# speaker: narrator
柵の向こうで、スフィンクスは、初めて来た日と同じ顔をしていた。前脚の間の石板も、同じ所に立っている。
// 初めて来た日の、まどろみの声の名残（スフィンクスの本筋。拡張の設計 1.5）。返事の道に関係なく一行だけ。
# speaker: narrator
初めて来た日、見物の台の陰でまどろんだとき、なぞを出す声を聞いた気がした。
# speaker: heroine
今日は、何も聞こえないね
{ cond("item eg_cairo_brass_dish held"):
    # speaker: narrator
    彼女の鞄の中で、何かが、かちりと鳴った。ハーン・ハリーリで、彼女が自分で選んだ真鍮の小皿だ。
    # speaker: heroine
    # emotion: shy
    今日は、あれを持ってきたの。……自分で選んだものを、一つ、持っていたくて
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
    ……でも、うれしい。間違えて覚えてたら、ちゃんと直してあげる
-
// シタデルの坂の下でカルカデの意味を聞いていれば（単位4の交流 eg_cairo_citadel_karkade）、乾杯の色の一言。結婚の祝いはカルカデで乾杯（文化 S44）。
{ cond("seen eg_cairo_citadel_karkade"):
    # speaker: heroine
    # emotion: teasing
    帰りに、カルカデ飲もう。……あの赤い色、乾杯の色なんでしょ
}
# speaker: narrator
日が傾いて、スフィンクスの顔に影が落ちはじめていた。石板の後半は、今も割れたままだ。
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
逃げてるんじゃないよ。決めたら、自分で言うから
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
これが、書いたこと。……恋の言葉じゃ、ないけど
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
    ……でも、消さない。インク、もう乾いちゃったし
-
# speaker: narrator
日が傾いて、スフィンクスの顔に影が落ちはじめていた。石板の後半は、今も割れたままだ。
# speaker: narrator
続きは、彼女の字で、絵はがきの方にある。
-> END
