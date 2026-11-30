INCLUDE modules.ink
-> DONE

// ルクソール神殿の場所のファイル：観光案内（フィナーレの前の会話）とルクソールのフィナーレ（2026-11-29、単位7a。
// 2026-11-30 の書き直しで、フィナーレを一から作り直した）。
// ルクソール神殿は本筋の観光地ではない（地図の出来事はフィナーレだけ）ので、観光案内は
// フィナーレの時点の前（# at: finale luxor、-1）の会話にした。出典は scenes/catalog.json の eg_luxor_temple_walk。
// クイズの答えを先に言わない：案内では、モスクが高い所にある「なぜ」も、オベリスクの持ち主も、
// 奥の部屋の絵も、参道がどこへ続くかも言わない（問いの形で置くだけ）。彼女はガイドブックを読まない。

// 【フィナーレの前】観光案内。神殿の前に着いて、塔門をくぐるまで。
// 彼女が先に気づく二つ（一本だけのオベリスク・神殿の上のモスク）が、フィナーレの第2問と第1問の入口になる。
=== eg_luxor_temple_walk ===
# scene: talk
# at: finale luxor
# priority: -1
# background: eg_bg_luxor_temple
# ambience: amb_crowd_outdoor
# speaker: narrator
ルクソール神殿は、町の真ん中にあった。川沿いの道から少し入ると、車の音のすぐ向こうに、石の塔門が立っている。
# speaker: narrator
塔門の前に、先のとがった細い石の柱が一本。見上げると、首が痛くなるほど高い。
# speaker: heroine
# reaction: heroine,surprised,question
# term: eg_term_obelisk
オベリスク……。あれ、一本だけ？　門の前って、ふつう二本で対になってない？
# speaker: narrator
門の反対側には、何も立っていない。
# speaker: heroine
もう一本、どこに行っちゃったんだろう。倒れたなら、かけらくらい残ってそうなのに
# speaker: narrator
{heroine_name}は首をそらしたまま、塔門の上へ目を移した。そこで、ぴたりと止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……待って。神殿の上に、モスクが乗ってる
# speaker: narrator
古い石の壁の上から、モスクの塔が一本、空へ伸びていた。三千年以上前の神殿と、ひとつの建物のようにくっついている。
# speaker: heroine
今も使われてるんだよね。……どうやって、あそこに建てたんだろう
{ cond("time night"):
    # speaker: narrator
    空はもう暗い。それでも門の前には、まだ人が出入りしていた。
- else:
    # speaker: narrator
    石の壁に、塔の影がくっきり落ちている。
}
# speaker: heroine
# emotion: smile
ね、入ろう。中から見たら、分かるかもしれない
-> END

// ───── ルクソールのフィナーレ。battles/catalog.json の eg_luxor_finale_battle の storyId がこの knot を指す。1本の流れ（-> quiz(n) -> でクイズ）。
// 題「じいさんの案内」。相手は御者ユースフの祖母ザイナブ（76）。脇：神殿の係の人（名のない若い職員）。
// 反転の型：18「約束の取り違え」＋ 8「ヒロインが言うべきでないことまで言い、嫌われる（嫌うのは孫の側）」。
// 2026-11-30 の3回目：インド編（ハワー・マハルの「窓の下で四十年、入ったことがない」、ジャイプールのフィナーレの祖母、
// デリーのフィナーレの「祖母がヒロインを嫌う」）と重ならないように、ザイナブの設定と、代償の向きを替えた。
// - ザイナブは、亡くなった夫（ユースフの祖父。同じ御者で、客に話を盛るので有名だった）と、毎年この神殿に入っていた。
//   神殿のことは、全部じいさんから聞いた。ただし、じいさんの話は客向けの作り話が多い（「扉は洪水よけ」「残った石はうちの町の物」
//   「ローマの絵は昔の観光客の落書き」「あっちの神殿が、こっちに見とれてる」）。孫と並んで入るのは、今日が初めて。
//   問いは、じいさんの話の確かめ。本当に知らない。違えば係の人が口を挟む（杖がロープを越えるたびに来る）。
//   じいさんの話は、最後の一つだけ、少し当たっていた（オペトの祭りで、北の神殿はこちらを向いた）。
// - 出会い方：ユースフが、祖母と神殿に入る約束と駅の客を同じ時刻に入れてしまい、二人に一時間だけ祖母を頼む。
//   しかも「二人とも神殿にくわしい」と勝手に言って走っていく（じいさんゆずりの盛り方）。
// - 第5問の後、ザイナブが「来年の祭りも、この道を孫と歩く。じいさんは、その日は馬車を休んだ」と言ったところへ、ユースフが走って戻る。
//   もう一つの重なった約束：来年の祭りの日、ユースフはもう団体の馬車を受けていた。ザイナブは本気で孫を叱る。
//   ユースフは謝って断ろうとするが、電話の親指が止まり、誰にも聞こえないくらいの声で「車輪、あと一年もつかな」とこぼす。
// - 彼女の口出しと代償：彼女はユースフの側に立ち、聞こえた「車輪」の話まで、祖母に言ってしまう。
//   ユースフは「それは、僕が自分で言うことだった」と怒る（嫌うのは、味方したはずの孫）。彼は自分の言葉で祖母に話し直す。
//   ザイナブは彼女に「孫の口を、先に取ったね」とだけ言う。ユースフはその後、彼女に冷たく礼を言うだけ（エピローグにも残る）。
// - 第4問の後、彼女は絵はがきを出して、割れた後半を黙って見る（夢の碑文の王子が、息子の物語では神に姿を貸している）。
//   主題は台詞で言い切らない。ザイナブが「言えないことを考える顔だね」とだけ言う（エピローグの「神殿で何か考えてたね」の元）。
// - 笑い：ユースフの「二人とも神殿にくわしい」、じいさんの作り話がひとつずつ崩れる（「五十年、客にも、わたしにも」）、
//   フランスの物だった石に「家賃は誰が払ってたんだい」、神の誕生に「村なら三日で広まる」、ロープの係の人、怒鳴られて「はい」。
// 品物：祭りの船の小さな模型（ザイナブが作った物）。カイロのエピローグで、宿の忘れ物の引き出しに置かれる。
// 祭りの船は聖者の子孫が担ぐ（文化 S13）ので、ユースフが担ぐ話にはしない。祭りの日付は「ラマダンの半月ほど前」より細かく言わない。
// アブ・ハッガーグ・モスクは今も使われている。礼拝の場面を書かない。建った時代は「何百年も前」より細かく言わない。
=== eg_luxor_finale_battle ===
# scene: battle
# on_done: item eg_luxor_boat_model
# on_done: set eg_luxor_yusuf_returned
# background: eg_bg_luxor_temple
# speaker: narrator
# leave: enemy
# se: footsteps_run
塔門をくぐろうとしたとき、後ろから、石畳を蹴る足音が近づいてきた。
# speaker: eg_yusuf
いた！　よかった……。お願い、一時間だけ、助けて
# speaker: heroine
# reaction: heroine,surprised,interrobang
ユースフさん？　どうしたんですか、そんなに息を切らして
# speaker: eg_yusuf
手帳を見たら、同じ時間に二つ書いてあった。ばあちゃんと神殿に入る約束と、駅のお客さん
# speaker: eg_yusuf
じいさんがいたころは、毎年二人で入ってたんだ。僕と入るのは、今日が初めてで……ばあちゃん、朝から服を三回着替えてる
# speaker: narrator
ユースフの後ろに、黒い服の小柄な老婦人が、杖をついて立っていた。こちらを、頭から足の先まで、ゆっくり見る。
# speaker: enemy
# cutin: name
ザイナブだよ。……孫の代わりに、よその人を寄こすのかい
# speaker: eg_yusuf
一時間だけ！　この二人、神殿にくわしいから
# speaker: heroine
# reaction: heroine,exasperated,sweat
えっ、そんなこと、一言も……
# speaker: narrator
返事をする前に、ユースフは駅の方へ走っていった。振り返って、一度だけ胸に手を当てる。
# speaker: enemy
くわしいのかい
# speaker: heroine
くわしくは、ないです。ユースフさんが、勝手に言いました
# speaker: enemy
じいさんと同じだ。あの人も、客には何でもくわしいって言ってた。……ついておいで
# speaker: narrator
塔門を抜けたところで、見学の道に張ったロープを、ザイナブの杖があたりまえのように越えた。
# speaker: eg_luxor_temple_guard
あの、そこは入らないでください
# speaker: narrator
制服の若い係の人が、小走りに寄ってきた。
# speaker: enemy
じいさんは、いつもここから入ってたよ
# speaker: eg_luxor_temple_guard
……今日は、一歩だけですよ
# speaker: narrator
大きな中庭に入ると、ザイナブの足が止まった。杖の先が、ゆっくり上を向く。
# speaker: narrator
柱の並ぶ壁の、ずっと上。古い木の扉が、宙に浮いたような高さにある。
# speaker: enemy
見上げな。あのモスクの扉。じいさんは、ここへ来るたびに、あれを指さして言ってた。洪水よけに、高く造ったんだって
# speaker: enemy
客にも、そう言ってた。……本当かい
-> quiz(1) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    扉が上がったんじゃなくて、下が掘られたんです。モスクは、埋まってた神殿の上に建って……百何十年か前に、神殿だけ掘り出されて
- else:
    # speaker: eg_luxor_temple_guard
    洪水よけじゃないですよ。モスクは、土に埋まってた神殿の上に建ったんです。神殿を掘り出したのは、百何十年か前
    # speaker: narrator
    さっきの係の人が、いつのまにか後ろに立っていた。ザイナブの杖の先が、またロープの内側に入っている。
}
# speaker: narrator
ザイナブは、扉の高さと、自分の足もとの石を、何度も見比べた。
# speaker: enemy
じゃあ、じいさんは……五十年、客にも、わたしにも、違うことを言ってたのかい
# speaker: heroine
# emotion: teasing
……お客さんには、受けてたかもしれません
# speaker: enemy
受けてたよ。だから、やめなかったんだ
# speaker: narrator
ザイナブは一歩、奥へ進んだ。杖の音が、石の床に響く。
# speaker: enemy
次。門の前の石。もう一本はパリだ。それは、わたしも知ってる
# speaker: enemy
じいさんは、残ったほうは、うちの町の物だって胸を張ってた。……あれは、誰の物なんだい
-> quiz(2) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    ここに残ったほうも、長いあいだ、フランスの物だったんです。フランスが手放したのは、千九百八十一年
- else:
    # speaker: eg_luxor_temple_guard
    フランスです。千九百八十一年に、フランスの大統領が手放すまで
    # speaker: enemy
    あんた、ずっとついてくるね
    # speaker: eg_luxor_temple_guard
    ロープの内側に、杖が
}
# speaker: enemy
# reaction: enemy,exclamation
フランス！　うちの町の真ん中に立ってるのに？
# speaker: enemy
……家賃は、誰が払ってたんだい。じいさんが聞いたら、寝こむよ
# speaker: narrator
係の人が、口を押さえて向こうを向いた。咳払いが、二回。
{ cond("visited cairo_citadel"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    あっ。カイロのお城の時計。オベリスクのお返しだって言われてる時計、ほとんど動かなかったって聞きました
- else:
    # speaker: eg_luxor_temple_guard
    お返しに、フランスから時計が来たと言われてます。カイロの城に。ほとんど動かなかったそうですけど
}
# speaker: enemy
動かない時計と、うちの石を取り替えたのかい。……損したね、こっちは
# speaker: narrator
列柱の間を抜けて、さらに奥へ。小さな部屋の壁に、うすい色の人影が並んでいた。古い浮彫とは、着ている物が違う。
# speaker: enemy
じいさんは、これを、昔の観光客の落書きだって言ってた。……誰だい、この人たちは
-> quiz(3) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    ローマの人たちが、ここを自分たちの祈りの部屋にしたんです。古い浮彫を、漆喰で塗りこめて、その上に
- else:
    # speaker: eg_luxor_temple_guard
    ローマの人です。神殿のまわりに砦を作って、この部屋を自分たちの聖所にしました。古い浮彫を、漆喰で塗りこめて
}
# speaker: enemy
よそから来て、壁を塗り替えたんなら……じいさん、半分は当たってるね
# speaker: narrator
ザイナブは、塗りこめられた壁の、はがれかけた所に顔を近づけた。下から、古い彫り物の線がのぞいている。
# speaker: enemy
上にはモスク、奥にはローマ。一つの場所を、一人で使い切った人はいないよ
# speaker: enemy
……毎年来て、じいさんの話しか聞いてなかったのは、わたしくらいだね
# speaker: narrator
奥の部屋の壁いっぱいに、小さな場面がいくつも続いていた。係の人が、遠くから声をかけてくる。王さまの誕生の場面です、と。
# speaker: enemy
# term: eg_term_amenhotep_iii
王さまの生まれの話だとさ。アメンヘテプ3世。じいさんは、ここは素通りしてた。……で、この王さまは、自分の父親を誰だと言ってる
-> quiz(4) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    神さまです。アメン・ラーが、お父さんのトトメス4世の姿に化けて……それが、本当の父親だって
- else:
    # speaker: eg_luxor_temple_guard
    神さまです。アメン・ラーが、父親のトトメス4世の姿に化けた。それが本当の父親だ、という話です
}
# speaker: enemy
神さまが、亭主に化けて？
# speaker: enemy
そんな話、うちの村でしたら、三日で村じゅうに広まるよ。……じいさんが素通りしたわけだ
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
それきり、彼女は何も言わなかった。絵はがきの、割れた所を、親指でなぞっている。
# speaker: enemy
何を考えてるんだい
# speaker: heroine
……まだ、言えません
# speaker: enemy
言えないことを考える顔だね
# speaker: narrator
来た道を戻り、塔門を出る。神殿の前から北へ、まっすぐな石の道が延びていた。両側に、スフィンクスの像が並んでいる。
# speaker: enemy
この道の先に、北の大きな神殿がある。じいさんは、あっちの神殿が、こっちに見とれてるんだって言ってた
# speaker: enemy
……あっちは、なんでわざわざ、こっちを向いてるんだい
-> quiz(5) ->
# background: eg_bg_luxor_temple
{ quiz_correct:
    # speaker: heroine
    # term: eg_term_amun
    年に一度、お祭りの日に、神さまの像がカルナックから運ばれて、こっちのアメンに会いに来たんです。そのために、こっちを向いてる
- else:
    # speaker: eg_luxor_temple_guard
    # term: eg_term_amun
    オペトの祭りです。年に一度、神さまの像がカルナックから運ばれて、この神殿のアメンを訪ねたんです
}
# speaker: enemy
年に一度、会いに来た……。見とれてた、ってのは、ちょっとだけ当たりだね
# speaker: narrator
ザイナブは参道の先を見たまま、杖に両手を重ねた。
# speaker: enemy
来年の祭りも、この道を、孫に手を引かれて歩く。じいさんがいたころは、じいさんが。あの人は、その日だけは馬車を休んだ
# speaker: narrator
# se: footsteps_run
参道の向こうから、走ってくる人影があった。一時間には、まだ少し早い。
# speaker: eg_yusuf
お客さん、いとこに譲った。……ばあちゃん、中、どうだった
# speaker: enemy
じいさんの話は、ほとんど嘘だった。……来年も、だよ。な、ユースフ。祭りの日は、この道を
# speaker: narrator
ユースフの顔から、笑いが消えた。
# speaker: eg_yusuf
……ばあちゃん。来年の祭りの日、団体の馬車、もう受けちゃった
# speaker: enemy
今、何て言った
# speaker: eg_yusuf
一年でいちばん、稼げる日なんだ
# speaker: enemy
# reaction: enemy,anger
今日の一時間だけじゃ、なかったのかい
# speaker: enemy
じいさんが休んだ日を、よその人に売ったのかい
# speaker: narrator
# shake: small
杖の先が、石の床を一度、強く打った。係の人が振り向いた。
# speaker: eg_luxor_temple_guard
あの、神殿の中では、お静かに……
# speaker: enemy
黙ってな
# speaker: eg_luxor_temple_guard
はい
# speaker: eg_yusuf
……ごめん。断ってくる。団体は、いとこに回すよ。いとこの馬、まだ若いけど
# speaker: narrator
ユースフは携帯を出した。いとこの名前の上で、親指が止まったまま動かない。
# speaker: eg_yusuf
……車輪、あと一年もつかな
# speaker: narrator
誰にも聞こえないくらいの声だった。すぐ隣にいた{heroine_name}にだけ、聞こえた。
# speaker: narrator
{heroine_name}が、こちらを見た。口が、何か言いかけて止まっている。
* [「言いたいことがあるなら、言っていいと思う」 # option: go_ahead]
    # rel: trust +1
    # speaker: heroine
    # emotion: serious
    ……うん。言う
* [黙って、彼女の隣に一歩並ぶ # option: back_her]
    # rel: affection +1
    # speaker: narrator
    彼女は、隣に並んだこちらを一度だけ見て、それから、まっすぐ前を向いた。
* [「今は、やめておこう」 # option: hold_back]
    # speaker: heroine
    # emotion: serious
    ……ごめん。今、言わないと、もう決まっちゃう
-
# speaker: heroine
# emotion: serious
ザイナブさん。ユースフさん、本当は断りたくないんだと思います
# speaker: enemy
なんで、あんたに分かる
# speaker: heroine
今、車輪があと一年もつかなって……。馬車の車輪、替えないといけないんですよね。だから、祭りの日のことは、ユースフさんが——
# speaker: eg_yusuf
やめて
# speaker: narrator
ユースフの声は、大きくなかった。けれど、{heroine_name}の言葉は、そこで止まった。
# speaker: eg_yusuf
それは、僕が言うことだった。……お姉さんが言うと、僕が、ばあちゃんに言い訳してるみたいになる
# speaker: heroine
# emotion: worried
……
# speaker: enemy
車輪が、どうしたって
# speaker: narrator
ユースフは携帯をしまい、祖母に向き直った。こちらを、もう見なかった。
# speaker: eg_yusuf
左の車輪、ひびが入ってる。じいさんのころからのだよ。祭りの日の稼ぎで、替えるつもりだった。……言わなかったのは、僕だ
# speaker: enemy
……最初から、そう言いな
# speaker: enemy
帰ったら話す。決めるのは、あんただ。決めたら、わたしに直に言いな。よその人の口を通さずに
# speaker: eg_yusuf
……うん
{
- battle_score == 5:
    # speaker: enemy
    五つとも当てたね。じいさんの案内より、よっぽど正しかったよ。……じいさんのほうが、おもしろかったけどね
- battle_score >= 3:
    # speaker: enemy
    半分よりは当てた。じいさんよりは、ましだよ
- else:
    # speaker: enemy
    外れが多いね。係の若いののほうが、よっぽど知ってた
    # speaker: eg_luxor_temple_guard
    仕事ですから
}
# speaker: narrator
ザイナブは肩から下げた袋を探り、手のひらほどの木の船を取り出した。帆はなく、舳先に小さな旗が一本立っている。
# speaker: enemy
# item_show: eg_luxor_boat_model
祭りの船だよ。わたしが作った。来年の祭りに来られないなら、これで見な
# speaker: narrator
船を{heroine_name}の手に載せながら、ザイナブは、彼女にだけ聞こえる声で言った。
# speaker: enemy
孫の口を、先に取ったね。……あの子は、取られると黙るんだよ。じいさんと同じだ
# speaker: enemy
モスクへは、孫と上がる。あんたたちは、あとで西の岸の家においで。お茶を出す
# speaker: eg_yusuf
……今日は、ありがとう
# speaker: narrator
# leave: enemy
礼の言葉は、こちらに向けて言われた。ユースフは祖母の腕を取って、一度も振り返らずに塔門の方へ戻っていった。
# speaker: narrator
参道に、二人だけが残った。スフィンクスの列が、北へ、どこまでも続いている。
# speaker: heroine
# emotion: worried
……ユースフさんの言葉、先に言っちゃった。あの人が、自分で言うはずだったのに
# speaker: narrator
彼女は、手の中の船を見た。舳先の小さな旗が、風で一度だけ揺れた。
# speaker: heroine
# emotion: serious
お茶のとき、何か甘いもの、持っていこう。……謝るためだけじゃないけど、手ぶらでは、行けないから
# speaker: heroine
味方をしたつもりだったのに、言葉を取っちゃった。……あんなふうに目をそらされるの、思ってたより、こたえるね
-> END
