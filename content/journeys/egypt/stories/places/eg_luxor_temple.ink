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
// 題「外から見てきた神殿」。相手は御者ユースフの祖母ザイナブ（76）。脇：神殿の係の人（名のない若い職員）。
// 反転の型：18「約束の取り違え」＋ 8「ヒロインが言うべきことを言い、嫌われる」。
// - 出会い方：ユースフが、祖母を神殿に入れる約束と駅の客を同じ時刻に入れてしまい、二人に一時間だけ祖母を頼む。
//   しかも「二人とも神殿にくわしい」と勝手に言って走っていく（巻き込まれ）。
// - ザイナブは西の岸に住み、七十六年、この神殿を外からしか見たことがない（今日が初めての中）。本当に知らない。
//   問いは彼女自身の疑問か、家に伝わる話（「洪水よけに高く造った」）の確かめ。違えば係の人が口を挟む（杖がロープを越えるたびに来る）。
//   彼女が知っているのは町の誰でも知っている所まで（もう一本がパリにあること・北の神殿と道でつながっていること）。
// - 第5問の後、ザイナブが「来年の祭りも、この道を孫と歩く」と言ったところへ、ユースフが走って戻る（客はいとこに譲った）。
//   そこで、もう一つの重なった約束が出る：来年の祭りの日、ユースフはもう団体の馬車を受けていた。
//   ザイナブは本気で怒る（「どっちでもよかったのに」は言わない）。ユースフはすぐ謝って断ろうとするが、電話の親指が止まり、
//   「車輪、あと一年もつかな」とこぼす（断りたくない迷い。彼女の口出しは、これを見たから）。
// - 彼女の見せ場と代償：主人公の選択の後（止められても）、彼女はユースフの側に立ち、「祭りの日のことは、ユースフさんが決めていい」と言う。
//   ザイナブは「一時間、孫の代わりをしただけで身内のつもりかい」と突き放し、その後は彼女を見ない。祭りの船の模型も、主人公に渡す
//   （「そっちの口の達者な娘じゃなくて」）。ただ、孫には「自分で決めて、わたしに直に言いな」と言う（彼女の言い分は通るが、彼女は嫌われたまま）。
//   お茶には招く（客には出す決まり、として）。彼女は謝りに行くのではなく、手みやげの甘いものを買って行くと決める（文化 S59）。
// - 第4問の後、彼女は絵はがきを出して、割れた後半を黙って見る（夢の碑文の王子が、息子の物語では神に姿を貸している）。
//   主題は台詞で言い切らない。ザイナブが「言えないことを考える顔だね」とだけ言う（エピローグの「神殿で何か考えてたね」の元）。
// - 笑い：ユースフの「二人とも神殿にくわしい」、フランスの物だった石に「家賃は誰が払ってたんだい」、神の誕生に「村なら三日で広まる」、
//   ロープの係の人、怒鳴られて「はい」。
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
手帳を見たら、同じ時間に二つ書いてあった。ばあちゃんを神殿に入れる約束と、駅のお客さん
# speaker: eg_yusuf
ばあちゃん、神殿の中に入ったことがないんだ。七十六年、ずっと外から見てただけ。今日が初めてで、朝から服を三回着替えてる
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
あの子らしいね。……ついておいで。違うことを言ったら、承知しないよ
# speaker: narrator
塔門を抜けたところで、見学の道に張ったロープを、ザイナブの杖があたりまえのように越えた。
# speaker: eg_luxor_temple_guard
あの、そこは入らないでください
# speaker: narrator
制服の若い係の人が、小走りに寄ってきた。
# speaker: enemy
七十六年、待ったんだ。一歩くらい、いいだろう
# speaker: eg_luxor_temple_guard
……一歩だけですよ
# speaker: narrator
大きな中庭に入ると、ザイナブの足が止まった。杖の先が、ゆっくり上を向く。
# speaker: narrator
柱の並ぶ壁の、ずっと上。古い木の扉が、宙に浮いたような高さにある。
# speaker: enemy
……あれは、モスクだね。外の通りからは、何十年も見てきた。こっちから見たのは、初めてだ
# speaker: enemy
見上げな。なんで扉が、あんな所にある。祖母は、洪水よけに高く造ったって言ってたよ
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
じゃあ、祖母の祖母は……王さまたちの頭の上を、歩いてたのかい
# speaker: heroine
# emotion: smile
屋根の上、かもしれません
# speaker: enemy
……祖母は、洪水の話しかしなかったよ
# speaker: narrator
ザイナブは一歩、奥へ進んだ。杖の音が、石の床に響く。
# speaker: enemy
次。入る前に、門の前の石を見たね。一本だけの。もう一本はパリだ。それくらいは、町の子でも知ってる
# speaker: enemy
知らないのは、残ったほうだよ。あれは、誰の物なんだい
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
……家賃は、誰が払ってたんだい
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
この人たち、エジプトの人の顔じゃないね。……誰だい。なんで、こんな所にいる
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
よその家に上がりこんで、壁紙を貼り替えたのかい
# speaker: narrator
ザイナブは、塗りこめられた壁の、はがれかけた所に顔を近づけた。下から、古い彫り物の線がのぞいている。
# speaker: enemy
上にはモスク、奥にはローマ。一つの場所を、一人で使い切った人はいないよ
# speaker: enemy
……七十六年、使わなかったのは、わたしくらいだね
# speaker: narrator
奥の部屋の壁いっぱいに、小さな場面がいくつも続いていた。係の人が、遠くから声をかけてくる。王さまの誕生の場面です、と。
# speaker: enemy
# term: eg_term_amenhotep_iii
王さまの生まれの話だとさ。アメンヘテプ3世。……で、この王さまは、自分の父親を誰だと言ってる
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
そんな話、うちの村でしたら、三日で村じゅうに広まるよ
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
この道の先に、北の大きな神殿がある。それも、町の子なら知ってる
# speaker: enemy
知らないのは、なんで、あっちの神殿が、わざわざこっちを向いてるのか、だよ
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
神さまも、年に一度は、こっちへ来たんだね。……祭りの船みたいに
# speaker: narrator
ザイナブは参道の先を見たまま、杖に両手を重ねた。
# speaker: enemy
来年の祭りも、この道を、孫に手を引かれて歩く。あの子が五つのときから、毎年そうだ
# speaker: narrator
# se: footsteps_run
参道の向こうから、走ってくる人影があった。一時間には、まだ少し早い。
# speaker: eg_yusuf
お客さん、いとこに譲った。……ばあちゃん、中、どうだった
# speaker: enemy
来年も、だよ。な、ユースフ。祭りの日は、この道を
# speaker: narrator
ユースフの顔から、笑いが消えた。
# speaker: eg_yusuf
……ばあちゃん。来年の祭りの日、団体の馬車、もう受けちゃった
# speaker: enemy
今、何て言った
# speaker: eg_yusuf
祭りの日は、一年でいちばん稼げるんだ。カーターの蹄鉄も、車輪も、替えなきゃいけなくて
# speaker: enemy
# reaction: enemy,anger
今日の一時間だけじゃ、なかったのかい
# speaker: enemy
祖母との約束より先に、祭りの日を、よその人に売ったのかい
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
誰にも聞こえないくらいの声だった。親指が、ゆっくり、名前を押しかける。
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
ユースフさん、待ってください
# speaker: narrator
ユースフの指が止まった。{heroine_name}は、ザイナブの方を向いた。
# speaker: heroine
ザイナブさん。ユースフさん、今日、お客さんをいとこに譲って、走って戻ってきました
# speaker: enemy
だから、何だい
# speaker: heroine
祭りの日のことも、ユースフさんが自分で決めていいと思います。断るのも、断らないのも
# speaker: narrator
ザイナブが、ゆっくりこちらを向いた。
# speaker: enemy
あんた、うちの祭りを、何回見たことがある
# speaker: heroine
……一度も、ないです
# speaker: enemy
なら、口を出すんじゃないよ。一時間、孫の代わりをしただけで、うちの身内のつもりかい
# speaker: heroine
身内じゃないです。……でも、今のは、ユースフさんが決める前に、終わりそうだったから
# speaker: enemy
終わらせるのは、わたしだよ
# speaker: narrator
# pause: 800
それきり、ザイナブは{heroine_name}の方を見なかった。
# speaker: narrator
杖が、孫の方を向いた。
# speaker: enemy
ユースフ。電話は、しまいな
# speaker: enemy
帰ったら話す。……決めるのは、あんただ。決めたら、わたしに直に言いな。よその人の口を通さずに
# speaker: eg_yusuf
……うん
{
- battle_score == 5:
    # speaker: enemy
    五つとも当てたね。案内としては、文句はないよ。……案内としては、ね
- battle_score >= 3:
    # speaker: enemy
    半分よりは当てた。案内としては、孫よりはましだよ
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
差し出された船は、{heroine_name}の前を素通りして、こちらの手に載った。
# speaker: enemy
あんたに渡すよ。そっちの、口の達者な娘じゃなくて
# speaker: heroine
# emotion: worried
……
# speaker: enemy
モスクへは、孫と上がる。あんたたちは、あとで西の岸の家においで。お茶を出す。客には出す決まりだ
# speaker: enemy
あんたにもだよ。決まりだからね
# speaker: narrator
# leave: enemy
ザイナブは孫の腕を取って、塔門の方へ戻っていった。ユースフが一度だけ振り返って、声を出さずに口を動かした。ありがとう、と読めた。
# speaker: narrator
参道に、二人だけが残った。スフィンクスの列が、北へ、どこまでも続いている。
# speaker: heroine
# emotion: worried
すごく、怒らせちゃった
# speaker: narrator
彼女は、こちらの手の中の船を見た。それから、自分の手を見た。
# speaker: heroine
# emotion: serious
お茶のとき、何か甘いもの、持っていこう。……謝るためじゃないよ。手ぶらで行くのが、いやなだけ
# speaker: heroine
ユースフさんの指、止まってたから。……言ってよかったのかは、お茶の後で考える。でも、あんなふうに見られないの、思ってたより、こたえるね
-> END
