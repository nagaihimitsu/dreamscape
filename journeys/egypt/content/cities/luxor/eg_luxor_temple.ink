INCLUDE modules.ink
-> DONE

// ルクソール神殿の場所のファイル：観光案内（フィナーレの前の会話）とルクソールのフィナーレ（2026-11-29、単位7a。
// 2026-11-30 の4回目の書き直しで、フィナーレの骨組みから作り直した）。
// ルクソール神殿は本筋の観光地ではない（地図の出来事はフィナーレだけ）ので、観光案内は
// フィナーレの時点の前（# at: finale luxor、-1）の会話にした。出典は scenes/catalog.json の eg_luxor_temple_walk。
// クイズの答えを先に言わない：案内では、モスクが高い所にある「なぜ」も、オベリスクの持ち主も、
// 奥の部屋の絵も、参道がどこへ続くかも言わない（問いの形で置くだけ）。彼女はガイドブックを読まない。
//
// 【4回目の書き直しの理由】3回目までの「口の悪い祖母と孫・亡き夫の話をクイズで確かめる・祖母と孫の間でヒロインが嫌われる・
// 来年の祭りへの招き」は、インド編デリーのフィナーレ（カムラとアマン）と骨組みが同じだった。客に受ける作り話を続けた夫は、
// アーグラのアンワルとも重なった。祖母・亡き夫・祭りの招きを全部捨て、人の話を記録で正す型も使わない。
// 照らしたインド編：デリーのフィナーレ（行方不明の祖母を孫と捜す）・アーグラのフィナーレ（名物ガイドの作り話を崩す）・
// ハワー・マハル（窓の下の女性）・シティ・パレス（口論の審判）・ジャイプールのフィナーレ（花嫁の門の問答）。
// 捜索・審判・作り話の訂正・試す老人・門の問答のどれにもしない。

// 【フィナーレの前】観光案内。初めてユースフの馬車に乗って、神殿の前に着くまで。
// 意図：到着の日から「次は乗ってよ」と言われ続けた馬車に、彼女が自分で乗ると言って乗る（ルクソールの通しの笑いの回収）。
// 降りるときの「帰りも……おうちまで」が、フィナーレの取り違えの種（彼女は宿のつもり。ユースフは自分の家だと思う）。
// ユースフは聞き返さずに走りだし、門の係の姉に二人を預けていく。ここでは誰も取り違えに気づかない。
// 彼女が先に気づく二つ（一本だけのオベリスク・神殿の上のモスク）が、フィナーレの第2問と第1問の入口になる。
=== eg_luxor_temple_walk ===
# scene: talk
# at: finale luxor
# priority: -1
# person: eg_yusuf
# background: eg_bg_luxor_temple
# ambience: amb_crowd_outdoor
# speaker: narrator
川沿いの道を、馬車が鈴を鳴らして走っていた。御者台にユースフ。後ろの座席に、二人。
# speaker: eg_yusuf
カーター、ゆっくり。……初めてのお客さんだよ。初めて乗ってくれた、って意味の
# speaker: heroine
# reaction: heroine,happy,music
ふふ。毎日「次は乗って」って言われたら、乗るしかないもん
# speaker: narrator
カーターは、神殿の前まで来ると、言われる前に止まった。
# speaker: eg_yusuf
ほら。ここで止まるのは覚えてる。……砂を掘る以外も、覚えるんだよ
# speaker: narrator
{heroine_name}は御者台の横の手すりにつかまって、えいっと石畳に降りた。それから、振り返った。
# speaker: heroine
帰りも、お願いしていいですか。……おうちまで、ゆっくり
# speaker: eg_yusuf
おうち！
# speaker: eg_yusuf
来るんだね！　決まり！　母さんに言ってくる！
# speaker: heroine
# reaction: heroine,surprised,question
え？　あの、おうちって——
# speaker: narrator
ユースフはもう手綱を振っていた。走りだしながら、塔門の下に向かって大声を投げる。
# speaker: eg_yusuf
姉さーん！　その二人、頼んだ！　あとで迎えに来る！
# speaker: narrator
鈴の音が、角の向こうへ遠ざかっていった。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……行っちゃった。「おうち」って、宿のことだったんだけど。伝わったかな
# speaker: narrator
塔門の前に、先のとがった細い石の柱が一本。見上げると、首が痛くなるほど高い。
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_obelisk
オベリスク……。あれ、一本だけ？　門の前って、ふつう二本で対になってない？
# speaker: narrator
門の反対側には、何も立っていない。{heroine_name}は首をそらしたまま、塔門の上へ目を移した。そこで、ぴたりと止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……待って。神殿の上に、モスクが乗ってる
# speaker: narrator
古い石の壁の上から、モスクの塔が一本、空へ伸びていた。三千年以上前の神殿と、ひとつの建物のようにくっついている。
{ cond("time night"):
    # speaker: narrator
    空はもう暗い。神殿の壁だけが、下から照らされて、明るく浮かんでいた。
- else:
    # speaker: narrator
    石の壁に、塔の影がくっきり落ちている。
}
# speaker: heroine
# emotion: smile
ね、入ろう。……「姉さん」って、誰のことだろう
-> END

::: episode eg_luxor_finale
kind: city_finale
when: episode eg_luxor_main_karnak
when: episode eg_luxor_main_valley_of_kings
epilogue_story: places/eg_luxor_hotel.eg_luxor_epilogue
battle: eg_luxor_finale_battle
title: おうちまで
description: 初めてユースフの馬車に乗って、町の真ん中のルクソール神殿へ。案内は、急いで家に帰りたい彼の姉、ザイナブ。
clear_title: 鳩が冷めないうちに
clear_description: 夢の碑文の王は、息子の物語の中で、神さまに姿を貸していた。「おうちまで」は、宿のつもりだった。ユースフの家では、朝から鳩が詰められていた。
:::

::: battle eg_luxor_finale_battle
title: おうちまで
description: 初めてユースフの馬車でルクソール神殿へ。門で、神殿の係をしている彼の姉ザイナブに預けられる。ザイナブは、今日は早く帰りたい。
scope: city_finale
city: luxor
enemy_name: ザイナブ
enemy_title: ルクソール神殿の係の人
enemy_description: ユースフの姉。この神殿のことなら、いくらでも話せる。いくらでも話してしまうので、急ぐ日は困る。
quiz: eg_luxor_finale_quiz
background: eg_bg_luxor_temple
portrait: abstract
:::

// ───── ルクソールのフィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
// 題「おうちまで」。相手はユースフの姉ザイナブ（27）。ルクソール神殿の係。脇：門の係（年配の同僚）。
// 反転の型：18「約束の取り違え」＋ 9「時間切れ」。クイズが動かすのは「時間」。
// - ザイナブの欲しいもの：今日は早く帰りたい。弟が「外国のお客さん」を家に呼んだと、たった今、母から電話があり、母は鳩を買いに走った（招きは神殿の前で決まったばかり）。
//   手伝いに帰らないと叱られる。パンの係も言いつけられている（丸いパンの袋を、ずっと腕に提げている）。
// - ザイナブの弱さ：この神殿のことなら、始めたら止まらない。だから今日は、説明の代わりに問いを出す。
//   答えが当たれば、説明しないで次へ行ける（早い）。外れれば、こらえきれずに早口で説明してしまう（遅れる）。
//   クイズの正誤が、そのまま彼女の帰りの時刻を動かす。人の話を記録で正す型ではない（ザイナブは全部正しく知っている。隠してもいない）。
// - 皮肉：ザイナブは、自分を遅らせている二人が、その「お客さん」だと知らない。二人も知らない（「おうち」の取り違え）。
//   彼女は二人に、弟の客の愚痴をこぼす。彼女は「そのお客さん、手みやげくらい持ってくるといいですね」と言ってしまう。
// - 第4問の後、彼女は絵はがきを出して、割れた後半を黙って見る（夢の碑文の王子が、息子の物語では神に姿を貸している）。
//   ここで主人公が選ぶ（2026-11-30。3つとも同じ所へ進んでいたのを、分かれる形にした）：
//     go_now       「行こう」→ 彼女は飲みこんで出る。間に合う。代償は、言えなかった「あと少し」（エピローグで主人公にだけ言う）。
//     ask_for_time 「頼んでみたら」→ 彼女が頼む。ザイナブは「待つ間、壁の説明をさせて」と条件を出し、思う存分しゃべる。
//                  彼女は説明を聞くうちに、王の話は壁の上で割れずに全部残っていると気づく。遅れる（半分はザイナブの口のせい）。
//                  フラグ eg_luxor_temple_stayed と eg_luxor_temple_lectured。
//     wait_beside  黙って待つ → 誰にも言われずに、彼女が自分で頼む。ザイナブは説明をこらえて黙って待つ。遅れたのは、彼女一人のせい。
//                  フラグ eg_luxor_temple_stayed。
//   遅れた道の代償：自分の夕食の主人を、自分で遅らせた。門で分かったとき、彼女は謝り、母にも自分で謝ると言う（エピローグで謝る）。
//   どちらも正解にしない。間に合った道では謝らずに済むが、言わなかったことが残る。
// - 門での落ち：迎えに来たユースフに、彼女は「また約束を二つ」と思い込んで言いかける（到着の日からの癖を信じた勘違い）。
//   ユースフは「一つだよ」。二人が客だったと、そこで全員が知る。
// - 品物：神さまの舟の模型（ザイナブが子どもたちへの説明のために、鞄に入れている木の舟）。「説明を最後まで聞かなかった人にあげる。
//   だいたい子どもだけど」。カイロのエピローグで、宿の忘れ物の引き出しに置かれる。
// - 笑い：「おうち！」で走り去るユースフ、説明をこらえるザイナブ（外れると早口になる）、パンの袋、
//   客の愚痴を客に言う皮肉、「うちのお客さんのせいで、うちのお客さんに遅れた」、門の係の「また弟さんかい」。
// - 時計に頼らない：神殿の営業時間（7:00〜20:00）の中ならいつでも遊べるので、閉門を急ぐ理由にしない。急ぐのはザイナブの家の都合。
// アブ・ハッガーグ・モスクは今も使われている。礼拝の場面を書かない。建った時代は「何百年も前」より細かく言わない。
// モスクのある中庭では、二人は触れ合わない。
=== eg_luxor_finale_battle ===
# scene: battle
# on_done: item eg_luxor_boat_model
# on_done: set eg_luxor_yusuf_returned
# background: eg_bg_luxor_temple
# speaker: narrator
# leave: enemy
塔門の下で、制服の若い女の人が、携帯を耳に当てていた。もう片方の腕に、丸いパンの入った袋が提がっている。
# speaker: enemy
うん、母さん。……分かってる。パンも買った。……うん、すぐ帰る。すぐ
# speaker: narrator
電話を切ると、彼女はこちらを見た。腕時計と、二人の顔を、交互に。
# speaker: enemy
# cutin: name
ザイナブ。ここの係。……ユースフの姉
# speaker: heroine
# reaction: heroine,surprised,exclamation
あっ、「姉さん」って……。すみません、急に預けられちゃって
# speaker: eg_luxor_temple_guard
ザイナブ、また弟さんのお客さんかい
# speaker: enemy
いつものことです。……よりによって、今日
# speaker: narrator
年配の門の係が、気の毒そうに笑って、二人を通した。
# speaker: enemy
弟は、毎日だれかと友だちになる。そのたびに、わたしの所へ連れてくる。案内しろって
# speaker: enemy
さっき、母さんから電話。弟が、外国のお客さんを家に呼んだんだって。今日。母さん、今から鳩を買いに走った。わたしは、早く帰って詰めるのを手伝わないといけない
# speaker: heroine
# reaction: heroine,worried,sweat
うわ、大変……。じゃあ、わたしたち、自分で回りますから
# speaker: enemy
だめ。弟が「頼んだ」って言った。頼まれたら、案内する
# speaker: narrator
ザイナブはパンの袋を持ち直して、中庭へ歩きだした。速い。
# speaker: narrator
大きな中庭に入ると、柱の並ぶ壁の、ずっと上に、古い木の扉が見えた。宙に浮いたような高さにある。
# speaker: heroine
あの扉、どうしてあんな高い所に——
# speaker: enemy
# reaction: enemy,exclamation
待って。言わないで。聞かないで
# speaker: narrator
ザイナブは、自分の口を手のひらで押さえた。
# speaker: enemy
わたし、この神殿のことを話しはじめると、止まらないの。大学で四年、ここのことばかり習ったから
# speaker: enemy
だから今日は、わたしが聞く。あなたたちが答える。当たったら、わたしは説明しないで済む。早く帰れる
# speaker: heroine
# emotion: teasing
外れたら？
# speaker: enemy
説明する。止まらない。母さんに怒られる
# speaker: enemy
……見上げて。あのモスクの扉。なんで、あんな高さにあるの

::: quiz eg_luxor_temple_mosque_door
difficulty: easy
question: 「見上げなさい」とザイナブが言います。彼女は、神殿の床よりずっと高い所にあるモスクの扉を指さします。なぜ、その古い扉はあんなに高いのでしょうか？
answer: 毎年のナイルの増水が決してモスクに届かないように、建てた人たちがわざと高い所に付けた。
answer: モスクは、神殿を覆っていた土と瓦礫の上に建てられた。神殿は1800年代に掘り出された。
answer: 見張り場として作られ、番人がそこに立って川の船を見張れるようにした。
correct: 2
hint: 動いたのは扉のほうではなく、まわりのほうかもしれない。
right: 神殿が瓦礫と土に埋もれていたころ、その上にモスクが建てられました。19世紀にマスペロが神殿を掘り出すと、モスクだけが高い所に残ったのです。今の入口の反対側にある古い木の扉は、神殿を掘り出すのにどれほど深く掘ったかを物語っている、と記事は書きます。
wrong: 扉が高いのは、モスクが神殿を埋めていた土と瓦礫の上に建ったからです。19世紀に神殿が掘り出され、モスクだけが元の高さに残りました。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    扉が上がったんじゃなくて、下が掘られたんですよね。モスクは、土に埋まってた神殿の上に建って……あとから、神殿だけ掘り出された
    # speaker: enemy
    # reaction: enemy,surprised
    そう。……そう！　百何十年か前。それ以上は言わない。次
- else:
    # speaker: enemy
    洪水よけでも見張り台でもない。モスクが建ったとき、神殿は土と瓦礫の下だったの
    # speaker: enemy
    モスクは、埋まった神殿の上に建った。何百年も前。百何十年か前に、掘り出す人が来て、まわりの土だけ掘った。モスクは残った。だから扉が宙に浮いてる。古い扉は、今の入口の反対側で——
    # speaker: narrator
    # se: phone_vibrate
    鞄の中で、携帯が震えた。ザイナブは画面を見て、口を閉じた。
    # speaker: enemy
    ……母さん。今の説明の分だけ、遅れた
}
# speaker: narrator
ザイナブは、もう歩きだしている。{heroine_name}が小走りで追いつき、振り返って、塔門の向こうを指さした。
# speaker: heroine
さっきの、門の前のオベリスク。もう一本は、どこに——
# speaker: enemy
パリ。そこまでは、みんな知ってる。……だから、そっちは聞かない
# speaker: enemy
ここに残ったほうの話。……二本あった。片方は、千八百三十六年からパリに立ってる。じゃあ、残ったほうは、千九百八十一年まで、誰の物だった

::: quiz eg_luxor_temple_obelisk_owner
difficulty: hard
question: 「2本あったんだよ」とザイナブが言います。「もう1本は1836年からパリに立っている」。今もここにあるこのオベリスクの、1981年までの正式な持ち主は誰だったでしょうか？
answer: イギリス。1880年代に町から買い取った。
answer: モスク。昔、エジプトの支配者から贈り物として受け取った。
answer: フランス。1981年に、フランスの大統領がついにその権利の主張を手放した。
correct: 3
hint: ここに残った1本も、長いあいだ「旅の途中」だったのかもしれない。
right: ラムセス2世が塔門の前に立てた2本のオベリスクのうち、1本は1836年からパリのコンコルド広場に立っています。1830年にムハンマド・アリーがフランスへ贈ったものです。ここに残った1本についても、1981年にミッテラン大統領が、フランスの所有を最終的に放棄しました。目の前の1本も、長いあいだ、よその国の物とされていたのです。お返しにフランスは時計を贈ったと伝えられ、その時計は今、カイロのシタデルにあります（この「お返し」の位置づけには異論もあります）。
wrong: この1本の所有を正式に手放したのはフランスでした。1981年、ミッテラン大統領が最終的に放棄しています。もう1本は1836年からパリのコンコルド広場に立っています。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    フランス、ですよね。ここに立ってたのに、ずっとフランスの物で……千九百八十一年に、フランスの大統領が手放した
    # speaker: enemy
    当たり。……ああ、続きを言いたい。言わない
- else:
    # speaker: enemy
    フランス。ここに立ってたのに、百五十年あまり、フランスの物だったの。千九百八十一年に、フランスの大統領が手放すまで
    # speaker: enemy
    うちの町の真ん中に、よその国の石。子どもたちに言うと、みんな怒る。わたしも、初めて聞いたとき怒った——
    # speaker: narrator
    パンの袋が、彼女の腕で揺れた。ザイナブは袋を見下ろして、黙った。
}
{ cond("visited cairo_citadel"):
    { cond("episode eg_cairo_main_citadel"):
        # speaker: heroine
        # reaction: heroine,surprised,exclamation
        あっ。カイロのお城の時計。オベリスクのお返しだって言われてる時計、ほとんど動かなかったって聞きました
        # speaker: enemy
        # reaction: enemy,surprised
        見てきたの？　……いい。その話、わたしの好きな話。でも、今日はしない
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,exclamation
        あっ。オベリスクのお返しの時計って、カイロのお城にあるんですよね
        # speaker: enemy
        # reaction: enemy,surprised
        まだ見てないの？　……いい。その話、わたしの好きな話。でも、今日はしない
    }
- else:
    # speaker: enemy
    お返しに、フランスから時計が来たって言われてる。カイロの城に。ほとんど動かなかったって。……今日は、そこまで
}
# speaker: heroine
# emotion: teasing
ザイナブさん、「しない」って言うたびに、ちょっとずつしてますよ
# speaker: enemy
知ってる。だから急いでるの
# speaker: narrator
列柱の間を抜けて、さらに奥へ。小さな部屋の壁に、うすい色の人影が並んでいた。古い浮彫とは、着ている物が違う。
# speaker: narrator
{heroine_name}が足を止めた。ザイナブは止まらずに、二歩先で振り返った。
# speaker: enemy
止まると思った。……誰、この人たち。なんで、エジプトの神さまの部屋にいるの

::: quiz eg_luxor_temple_roman_emperors
difficulty: medium
question: 奥の部屋で、ザイナブはローマの服を着た男たちの色あせた絵を見せます。なぜ、エジプトの神殿の壁にローマの皇帝がいるのでしょうか？
answer: 3世紀の終わりに、ローマ人が神殿のまわりに砦を築き、この部屋を自分たちの聖所にした。
answer: 1800年代に、イタリアの画家が訪れる人のために部屋を面白くしようと描いた。
answer: ファラオたちがローマの王をルクソールに招き、客として壁に描いた。
correct: 1
hint: 絵の下には、もっと古いエジプトの浮彫が隠れている。上から描いたのは、いつの、誰だろう。
right: 3世紀の終わり、ローマ人は神殿のまわりに砦を築き、アメンヘテプ3世の多柱室の先の部屋を自分たちの聖所にしました。元の浮彫を漆喰で覆い、ディオクレティアヌス帝（在位284〜305年）と3人の共同統治者を、ギリシア・ローマ風に描いたのです。大部分は消えていましたが、今、修復が進んでいます。この神殿は、何度も別の人たちの祈りの場になってきました。
wrong: ローマの皇帝の絵は、3世紀の終わりにローマ人自身が描かせたものです。神殿のまわりに砦を築き、この部屋を自分たちの聖所にしました。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    ローマの人たち。神殿のまわりに砦を作って、この部屋を自分たちの祈りの部屋にしたんですよね。古い浮彫を漆喰で塗りこめて、その上に皇帝を
    # speaker: enemy
    三世紀の終わり。……よし。この部屋は、通過
- else:
    # speaker: enemy
    ローマ。三世紀の終わりに、神殿のまわりに砦を作って、この部屋を自分たちの聖所にした。古い浮彫を漆喰で塗りこめて、皇帝を四人、描いた
    # speaker: enemy
    今、少しずつ直してる。直す人たちがね、漆喰を——
    # speaker: narrator
    # se: phone_vibrate
    また、鞄の中で携帯が震えた。今度は、ザイナブは画面を見なかった。
    # speaker: enemy
    ……見なくても分かる。母さん
}
# speaker: narrator
塗りこめられた壁の、はがれかけた所から、下の古い彫り物の線がのぞいている。ザイナブは、その線を指でなぞりかけて、手を引っこめた。
# speaker: enemy
上にはモスク。奥にはローマ。……一つの場所を、一つの人たちだけで使ったことなんて、ないの。ここは
# speaker: heroine
その外国のお客さん、ザイナブさんちの鳩を食べに来るんですよね。……手みやげくらい、持ってくるといいですね
# speaker: enemy
弟の友だちだよ。持ってこない。賭けてもいい
# speaker: heroine
# emotion: smile
……ユースフさんの友だちって、大変そう
# speaker: narrator
奥の部屋の壁いっぱいに、小さな場面がいくつも続いていた。女の人と、神さまらしい姿。生まれたばかりの子ども。
# speaker: enemy
# term: eg_term_amenhotep_iii
王さまの生まれの話。アメンヘテプ3世。……これで最後にしてね。この王さまは、自分の父親を誰だと言ってる

::: quiz eg_luxor_temple_divine_birth
difficulty: medium
question: 「これは、ある王の誕生の物語だよ」と、アメンヘテプ3世の絵の前でザイナブが言います。絵によれば、彼の本当の父は誰だったでしょうか？
answer: 夢の中で彼を選んだ、ギザの大スフィンクス。
answer: 彼の父トトメス4世の姿をとった、アメン・ラー神。
answer: トトメス4世だけ。神ではなく、ふつうの人として描かれている。
correct: 2
hint: 夢の碑文の王子トトメス4世が、息子の物語の中でどんな役をしているかを考えて。
right: 奥の部屋の「神の誕生」と呼ばれる場面は、アメンヘテプ3世の本当の父は、父トトメス4世の姿に化けたアメン・ラー神だった、という話を語っています。王は、神の子であることで自分の正しさを示しました。トトメス4世は、スフィンクスの陰で眠ると神が王国を与えると語りかけた、という夢の碑文を立てた王です。その王が、息子の物語では、神さまに姿を貸しているのです。
wrong: 浮彫が語る本当の父は、トトメス4世の姿に化けたアメン・ラー神です。王は神の子として生まれた、という物語で、自分の正しさを示しました。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    神さまです。アメン・ラーが、お父さんのトトメス4世の姿に化けて……それが本当の父親だって
    # speaker: enemy
    そう。神の子だから、王でいていい。そういう話
- else:
    # speaker: enemy
    神さま。アメン・ラーが、父親のトトメス4世の姿に化けた。それが本当の父親。神の子だから、王でいていい、っていう話
    # speaker: enemy
    この壁、順番に読むとね、最初が——
    # speaker: narrator
    ザイナブは、パンの袋を胸に抱えなおして、自分の言葉を止めた。
}
# speaker: heroine
# emotion: serious
# term: eg_term_thutmose_iv
……トトメス4世
# speaker: narrator
{heroine_name}は鞄から絵はがきを出した。スフィンクスの足もとの石に、王子が見た夢。後半は割れて、読めない。
# speaker: heroine
夢で神さまに選ばれた王子が、息子の話では、神さまに姿を貸してる
# speaker: narrator
# pause: 800
それきり、彼女は何も言わなかった。壁の場面と、絵はがきの割れた所を、何度も見比べている。
# speaker: narrator
# se: phone_vibrate
また、ザイナブの鞄の中で携帯が震えた。
# speaker: enemy
……ごめん。もう行かないと
# speaker: narrator
{heroine_name}は顔を上げた。口が、何か言いかけて止まっている。それから、こちらを見た。
* [「行こう。ザイナブさん、急いでるから」 # option: go_now]
    # speaker: heroine
    ……うん。そうだね
    # speaker: narrator
    彼女は絵はがきを鞄に戻した。戻す前に、一度だけ、壁のほうを振り返った。
    # speaker: enemy
    ありがとう。……助かる
* [「あと少しだけ、って頼んでみたら？」 # option: ask_for_time]
    # set: eg_luxor_temple_stayed
    # set: eg_luxor_temple_lectured
    # rel: trust +1
    # speaker: heroine
    # emotion: serious
    ……うん
    # speaker: heroine
    ザイナブさん。あと少しだけ、ここにいてもいいですか。この絵はがきの、割れた所を見終わるまで
    # speaker: narrator
    ザイナブは携帯の画面を見て、壁を見て、もう一度彼女を見た。それから、パンの袋を床に下ろした。
    # speaker: enemy
    いいよ。……そのかわり、待つ間、この壁の説明をさせて。どうせ遅れるなら、最後まで話す
    # speaker: heroine
    # reaction: heroine,surprised,question
    えっ。……あ、はい。どうぞ
    # speaker: narrator
    堰が切れた。ザイナブの指が、壁の上の場面を一つずつ、端から端へ走っていく。言葉は、一度も止まらなかった。
    # speaker: narrator
    {heroine_name}は絵はがきを手にしたまま、いつのまにか、その指を目で追っていた。
    # speaker: heroine
    # emotion: smile
    ……順番に読むと、この王さまの話、ちゃんと最初から最後まであるんですね。割れてないんだ
    # speaker: enemy
    割れてない。全部、残ってる。……ああ、すっきりした
    # speaker: narrator
    # se: phone_vibrate
    携帯が震えた。ザイナブは出ないまま、晴れ晴れした顔で袋を持ち上げた。
    # speaker: enemy
    行こう。走って
* [黙って、彼女の隣で待つ # option: wait_beside]
    # set: eg_luxor_temple_stayed
    # rel: affection +1
    # speaker: narrator
    彼女は、動かないこちらを見て、少し目を丸くした。それから、自分でザイナブのほうを向いた。
    # speaker: heroine
    # emotion: serious
    ごめんなさい。もう少しだけ、ください。……今じゃないと、だめな気がするんです
    # speaker: enemy
    ……誰にも言われてないのに、頼むんだ
    # speaker: narrator
    ザイナブは携帯をポケットにしまい、パンの袋を床に下ろした。
    # speaker: enemy
    どうぞ。わたしは、説明しないで待つ。それがいちばん、つらいけど
    # speaker: narrator
    # pause: 800
    {heroine_name}は壁の前に立ったまま、長いこと動かなかった。ザイナブは腕を組み、唇をきつく結んでいる。壁の場面の一つ一つが、喉まで出かかっているのが分かる顔だった。
    # speaker: narrator
    # se: phone_vibrate
    携帯が、また震えた。ザイナブは出なかった。
    # speaker: heroine
    # emotion: smile
    ……ありがとうございました。もう、大丈夫です
    # speaker: enemy
    大丈夫になった顔、してる。……行こう。走って
-
{ cond("flag eg_luxor_temple_stayed"):
    # speaker: narrator
    三人は、来た道を駆け足で戻った。パンの袋が、ザイナブの腕で跳ねた。
- else:
    # speaker: narrator
    三人は、来た道を早足で戻った。ザイナブの靴の音と、パンの袋のこすれる音だけが、列柱の間に響いた。
}
# speaker: narrator
塔門を出る。神殿の前から北へ、まっすぐな石の道が延びていた。両側に、スフィンクスの像が並んでいる。
# speaker: enemy
……あの道。北の大きな神殿につながってた。カルナック
# speaker: enemy
あっちの神殿はね、ふつうは東と西を向いてる。なのに、南北の線も持ってて、こっちを向いてる。……最後。なんで

::: quiz eg_luxor_temple_opet_axis
difficulty: hard
question: 「この神殿は、北の大きな神殿とつながっていた」とザイナブが言います。カルナックの大神殿は東と西を向いていますが、南北の線も持っています。なぜでしょうか？
answer: この神殿の方を向くため。毎年、オペト祭のときに、神々の像がカルナックからここへ運ばれた。
answer: ナイルの流れに沿わせ、船が重い石を建設の現場までまっすぐ運べるようにするため。
answer: 神官たちが暦のために毎晩見ていた明るい星を指すため。
correct: 1
hint: 二つの神殿を「つないでいた」のは、石の道だけだっただろうか。
right: 観光・文化省は、カルナックのアメン大神殿は東西の軸に建つが、例外的に南北の軸も持ち、ルクソール神殿の方を向く、と書いています。年に一度のオペト祭では、アメン・ムト・コンスの神像がカルナックから行列で運ばれ、この神殿に住む別の姿のアメン（アメンエムオペト）を訪ねました。約3km離れた二つの神殿は、スフィンクスの並ぶ参道で結ばれていたのです。神さまも、行き来していました。
wrong: 南北の軸は、南のルクソール神殿の方を向いています。オペト祭のたびに、神像がカルナックから運ばれ、この神殿のアメンを訪ねたからです。
:::

# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # term: eg_term_amun
    お祭りのため。年に一度、神さまの像がカルナックから運ばれて、こっちのアメンに会いに来たんです。だから、こっちを向いてる
    # speaker: enemy
    オペトの祭り。……当たったのに、出しちゃう。見せるだけ
- else:
    # speaker: enemy
    # term: eg_term_amun
    オペトの祭り。年に一度、神さまの像がカルナックから運ばれて、ここのアメンを訪ねたの。三キロくらい。この道を
    # speaker: enemy
    説明には、道具が要るの。……ほら
}
# speaker: narrator
ザイナブは鞄を探って、手のひらほどの木の舟を出した。舳先と艫が、反り返っている。真ん中に、小さな箱のような部屋。
# speaker: enemy
神さまの舟。子どもたちに説明するとき、これを持って歩くの。神さまは、こういう舟に乗って、運ばれて来た
# speaker: heroine
# reaction: heroine,happy,music
かわいい……。ザイナブさん、いつも鞄に神さまを入れて歩いてるんですか
# speaker: enemy
説明が長いから、子どもが寝る。寝た子に、一つずつ持たせて帰すの。家に、まだ十個ある
# speaker: narrator
参道の向こうから、馬車の鈴の音が近づいてきた。カーターが、言われる前に止まる。
{ cond("flag eg_luxor_temple_stayed"):
    # speaker: eg_yusuf
    遅い！　姉さん、母さんがもう何回も電話してる
    # speaker: enemy
    わたしにも。……出てない
- else:
    # speaker: eg_yusuf
    早い！　姉さんが早く出てくるの、初めて見た
    # speaker: enemy
    この二人が、説明させてくれなかったの
}
# speaker: eg_yusuf
さ、乗って乗って。姉さんも。三人とも
# speaker: narrator
ザイナブが、パンの袋ごと、先に座席へ乗りこんだ。{heroine_name}の顔がこわばった。
# speaker: heroine
# reaction: heroine,exasperated,sweat
ユースフさん……。また、約束を二つ、重ねたんですか。お姉さんを送る約束と、わたしたちの——
# speaker: eg_yusuf
二つ？　一つだよ
# speaker: eg_yusuf
うちのごはん。……「おうちまで」って、言ったじゃない
# speaker: narrator
# pause: 600
ザイナブが、座席から身を乗り出した。こちらを見て、弟を見て、もう一度こちらを見た。
# speaker: enemy
# reaction: enemy,surprised_big,exclamation
……この二人が、お客さん？
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
えっ……。「おうち」って、宿のつもりで……
# speaker: eg_yusuf
宿は「宿」って言うよ。「おうち」は、うちだよ
# speaker: heroine
……ごめんなさい、ユースフさん。また重ねたのかと思った
# speaker: eg_yusuf
重ねるのは、たまにだよ。たまに
{ cond("flag eg_luxor_temple_stayed"):
    # speaker: enemy
    じゃあ、わたしは……うちのお客さんのせいで、うちのお客さんに遅れたの
    # speaker: narrator
    {heroine_name}の顔から、笑いが消えた。
    # speaker: heroine
    # emotion: serious
    ……ごめんなさい。遅くなったのは、わたしが、あと少しって言ったからです
    { cond("flag eg_luxor_temple_lectured"):
        # speaker: enemy
        半分は、わたしの口。最後まで説明したの、久しぶりだったから
        # speaker: heroine
        でも、頼んだのは、わたしです。お母さんには、わたしから謝ります
        # speaker: enemy
        じゃあ、わたしは、しゃべりすぎたほうを謝る。……弟は、呼んだほうを
        # speaker: eg_yusuf
        なんで僕？
    - else:
        # speaker: heroine
        お母さんにも、わたしから謝ります。ザイナブさんのせいじゃないって
        # speaker: enemy
        そうして。わたしが言うと、全部弟のせいにするから
        # speaker: eg_yusuf
        なんで僕？
    }
- else:
    # speaker: enemy
    わたし、お客さんに、お客さんの悪口を言ってた……
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    わたしも、お客さんに、手みやげ持ってこいって言ってた……
    # speaker: enemy
    持ってきてないでしょ
    # speaker: heroine
    持ってきてないです
}
{
- battle_score == 5:
    # speaker: enemy
    五つとも答えられた。おかげで、わたしの口が、まだ説明したがってる。……ごはんのとき、覚悟して
- battle_score >= 3:
    # speaker: enemy
    半分より多く、答えた。残りは、わたしがしゃべった。いい分け方だったと思う
- else:
    # speaker: enemy
    ほとんど、わたしがしゃべった。……母さんには、内緒
}
# speaker: narrator
ザイナブは、手の中の木の舟を、{heroine_name}の手に載せた。
# speaker: enemy
# item_show: eg_luxor_boat_model
あげる。神殿で、わたしの説明に付き合ってくれた人に、あげることにしてるの。……だいたい、子どもだけど
# speaker: enemy
神さまも、年に一度は神殿を出た。この舟も、たまには外に出してあげて
# speaker: heroine
# emotion: smile
……はい。大事にします
# speaker: narrator
カーターが、鼻を鳴らした。ユースフが手綱を取る。
# speaker: heroine
# reaction: heroine,surprised,exclamation
待って、ユースフさん。お菓子屋さん、途中にありますか
# speaker: heroine
# emotion: serious
手ぶらで、お母さんの鳩を食べには行けないから
# speaker: enemy
……持ってきた
# speaker: eg_yusuf
角に一軒ある。止まるよ、カーター。……止まるのは得意だもんな
-> END
