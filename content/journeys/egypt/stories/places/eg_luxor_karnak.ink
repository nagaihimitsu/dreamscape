INCLUDE modules.ink
-> DONE

// カルナック神殿の場所のファイル（2026-11-29、単位7b。2026-11-30 の書き直しで、本筋を一から作り直した）。
// 観光案内 → 観察 → 本筋（番人アブドゥ）→ 本筋の後の寄り道（心臓のスカラベの屋台）。
// 本筋の芯（書き直し、反転の型 16「相手が勝つ」＋ 12「噂の出どころが自分たち」）：
// - アブドゥは、聖なる池のスカラベの前で、団体客の「七回」を大声で数える番人。話を盛る。
// - 彼女と主人公がクイズで正しいことを言うたびに（「習わしは新しい」「倒されずに包まれた」「何もない所に七百の像」）、
//   アブドゥはそれを口上に変えて、客を増やし、心づけを増やす。直すほど、番人の話がおもしろくなる。二人は気持ちよく言い負かされる。
// - 最後に、アブドゥのほうが二人に「取り分」を差し出す（心づけの向きが逆になる）。受け取る・断る・足して返す、を選べる。
// - 七回まわるミニゲーム（karnak_seven）の結果で、場面が変わる：
//   七回が合えば、札を数えていたアブドゥのほうが数え違える（番人が負ける小さな反転）。
//   ずれれば、彼女が自分で「分からないままはいや」ともう一周し、その八回目を見た客が八回まわりはじめる
//   （新しい習わしが、目の前で、自分たちのせいで生まれる。フラグ eg_luxor_scarab_eight。屋台の人が読む）。
// - 使わないこと：「新しいよ。知ってる」（相手が最初から知っていた型）、「娘のため」（隠していた本音の白状）。
//   アブドゥの家の事情は書かない。願いの中身は誰も言わない（何がかなうとされるかは未確認なので、台詞にしない）。
// 歩いたらフラグ eg_luxor_scarab_walked（ギザの告白のデートと、屋台が読む）。歩くかは彼女が決める。
// 心づけの額 EGP 50・取り分 EGP 20 はゲーム用の仮。

// 観光案内。tourism/catalog.json の guideStoryId がこの knot を指す。
// クイズの答え（習わしの古さ・オベリスクの足もと・中庭の下）を先に言わない。地の文で講義をしない。
// 聖なる池の身清め（ルクソール A1-2、観光・文化省）は、彼女が一行で言う。
=== eg_luxor_karnak_guide ===
# scene: guide
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_ram_sphinx
門までの道の両側に、羊の頭のスフィンクスが並んでいた。どれも同じ向きで、同じ顔で、道を見張っている。
# speaker: heroine
# emotion: surprised
スフィンクスって、顔は人だと思ってた。ここのは、羊なんだね
# speaker: heroine
# emotion: teasing
一頭くらい、よそ見してる子がいてもいいのに。……みんな、まじめ
# speaker: narrator
門をくぐると、また門がある。その奥に、まだ門がある。
# speaker: heroine
奥に行くほど、えらい人の部屋、みたいな感じ？　……わたしたち、どこまで入っていいんだろう
# speaker: narrator
見上げるほどの柱のあいだを抜けると、急に空が広くなった。四角い大きな池が、平らに水をたたえている。
# speaker: heroine
ここで神官さんたちが体を清めてから、神さまに会いに行ったんだって。……毎日の、仕事の前に
# speaker: narrator
# term: eg_term_scarab
池のほとりに、石でできた大きなスカラベがのっていた。そのまわりを、何人もの人が、同じ向きにぐるぐる歩いている。
# speaker: narrator
その横で、誰かが大きな声で数を数えていた。歩く人は、その声に合わせて指を折る。
# speaker: heroine
# reaction: heroine,surprised,question
……みんなで、指を折ってる。何かの、おまじない？
-> END

// ───── 本筋。battles/catalog.json の eg_luxor_main_karnak_battle の storyId がこの knot を指す。
// クイズ1：習わしは新しい／2：女王のオベリスクは倒されず包まれた／3：中庭の下の七百の像（ルグランの日誌は見つかっていない）。
// クイズ1を外したときは、団体の中の案内書を持った客が「新しい」と言う（アブドゥが最初から知っていた形にしない）。
// アブドゥは話の途中で一度だけ声をひそめる（クイズ2の前）。口ぐせ「ここ、ここを見なさい」。
// 女王自身が囲った説（Digital Karnak の仮説）は、彼女が遠慮がちに言い、アブドゥが口上にする。
=== eg_luxor_main_karnak_battle ===
# scene: battle
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_galabeya
# term: eg_term_scarab
スカラベの台座の前で、灰色のガラベーヤの老人が、団体客に向かって両手を広げていた。
# speaker: narrator
客が一人、台座のまわりを一周するたびに、老人が大きな声で数を言う。客はそれに合わせて、指を一本折る。
# speaker: enemy
六！　……あと一回。六でやめる人は、急いでる人。八まで行く人は、欲ばりな人。七が、ちょうどいい
# speaker: narrator
前のほうの何人かが、くすりと笑った。老人はそれで満足したらしく、こちらに気づいた。
# speaker: enemy
# cutin: name
アブドゥ。ここの番人だ。さあ、あなたたちも七回。願いごとは、口に出さずに
# speaker: heroine
# reaction: heroine,surprised,question
番人さんが、数えてくれるんですか
# speaker: enemy
数えないと、みんな六で止まる。人は、自分の数を信じないからね
# speaker: enemy
ここ、ここを見なさい
# speaker: narrator
台座の側面に、ひざまずいた人の姿が彫られていた。両手で、何かを差し出している。
# speaker: enemy
王さまだ。三千年前の王さまが、ここで、ひざをついてる。……つまり、三千年前から、みんなここで願ってる
# speaker: narrator
団体の何人かが、感心したように台座の写真を撮った。
# speaker: heroine
# emotion: teasing
……今の「つまり」、ちょっと飛んでなかった？
-> quiz(1) ->
# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    歩く習わしのほうは、新しいんですよね。像は本物で、王さまの時代のものだけど
    # speaker: narrator
    こちらにだけ聞こえるように言ったつもりだった。番人の耳は、思ったより遠くまで届いていた。
- else:
    # speaker: narrator
    団体の後ろで、案内書を広げていた男の人が、手を挙げた。この本には、歩く習わしは新しいと書いてある、と言う。像は本物だけど、と。
}
# speaker: narrator
団体が、しんとした。指を折るのをやめた人もいる。
# speaker: heroine
# reaction: heroine,worried,sweat
あ……。お仕事の、じゃまを……
# speaker: enemy
# reaction: enemy,exclamation
聞いたかい！
# speaker: narrator
アブドゥは、両手を空へ突き上げた。
# speaker: enemy
新しい！　石は三千年、待っていた。願いを聞きはじめたのは、つい最近だ
# speaker: enemy
だから、まだ空いてる。あなたたちの願いは、列のいちばん前だ
# speaker: narrator
さっき指を折るのをやめた人が、黙ってまた台座の前に並んだ。その後ろに、もう一人。
# speaker: narrator
アブドゥの手のひらに、札が一枚、二枚と載っていく。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……直したのに、お客さん、増えてる
# speaker: enemy
直してくれて、ありがとう。次も頼むよ
# speaker: narrator
アブドゥがこちらの袖を引いた。団体も、なぜか一緒についてくる。
# speaker: narrator
# term: eg_term_obelisk
柱のあいだを抜けると、空を刺すような石の柱が立っていた。オベリスクだ。
# speaker: enemy
ハトシェプスト女王のオベリスク。この神殿で、いちばん高い。世界でいちばん、と言う客もいる。わたしも、たまに言う
# speaker: heroine
# emotion: teasing
その「たまに」、今日は何回目ですか
# speaker: enemy
二回目だ。まだ昼前なのに
# speaker: narrator
アブドゥは、あたりを見回した。団体が、そろって身を乗り出す。それから、声を落とした。
# speaker: enemy
次の王さまはね、女王さまを消そうとした、と言われてる
# speaker: heroine
消そうとしたのに、まだ立ってる……
-> quiz(2) ->
# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    倒されてないんです。足もとを、新しい門の石で包まれて……上に、次の王さまの文字が足されて
- else:
    # speaker: enemy
    倒してないよ。足もとを、新しい門の石の柱で包んだ。上には、自分の字を足した
}
# speaker: heroine
# emotion: worried
あの……囲ったのは、女王さま自身だったかもしれない、っていう説も、あるそうです
# speaker: narrator
言ってから、彼女は口に手を当てた。遅かった。
# speaker: enemy
聞いたかい！　女王さまは、自分で自分を、壁の中にしまったかもしれない
# speaker: enemy
消したい人が囲ったのか、消されたくない人が囲ったのか。……どっちにしても、三千五百年、ここに立ってる
# speaker: enemy
わたしの家の古いラジオと同じだ。妻は捨てたい。わたしは捨てたくない。だから、棚ごと布をかけてある
# speaker: narrator
前の列のおじいさんが一人だけ、深く、深くうなずいた。心づけの札が、また一枚増えた。
# speaker: narrator
笑い声のあいだで、{heroine_name}だけが、オベリスクの根もとを包む石を見上げていた。
# speaker: heroine
# emotion: serious
隠したものって、残っちゃうんだね。……隠した人より、長く
# speaker: narrator
アブドゥが、ちらりとこちらを見た。口を開きかけて、閉じる。
# speaker: enemy
……今のは、口上にしない。取っておく
# speaker: heroine
# reaction: heroine,teasing,music
……ほかは、どう言っても、アブドゥさんの話になっちゃうのに
# speaker: enemy
次。もっと何もない所を見せる
# speaker: narrator
連れていかれたのは、がらんとした中庭だった。乾いた土と、石のかけら。団体の何人かが、がっかりした顔をした。
# speaker: enemy
ここ。何も見えないだろう
# speaker: heroine
正直に言うと……はい
# speaker: narrator
今度は、彼女は言いかけた口を、自分で押さえた。正しいことを言うと、また客が増える。
# speaker: enemy
さあ、外国の先生。今度は、何を直す
-> quiz(3) ->
# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    像です。石の像が七百あまり。青銅のものが、一万七千くらい。……何もない所に、いちばんたくさん
- else:
    # speaker: enemy
    像だよ。石の像が七百あまり。青銅の物が一万七千。何もない所に、いちばんたくさんあった
}
# speaker: enemy
掘った人の日誌は、どこかへ消えた。……わたしは、まだこの下にあると思うね
# speaker: heroine
それは、確かめられて……
# speaker: enemy
ないね。だから、本当かもしれない
# speaker: narrator
団体の一人が、足もとの土を、靴の先でそっとつついた。
{
- battle_score == 3:
    # speaker: enemy
    三つとも当てた。あなたたちを雇いたい。給料は、出ない
- battle_score >= 1:
    # speaker: enemy
    半分当てて、半分はわたしに話させた。いちばん、ありがたい客だ
- else:
    # speaker: enemy
    一つも当てない。最高の客だ。全部、わたしが話せる
}
# speaker: narrator
団体が出口のほうへ流れていくと、アブドゥは手のひらの札を数えた。いつもより、だいぶ厚い。
# speaker: narrator
それから一枚を抜いて、こちらへ差し出した。
# speaker: enemy
取り分だ。今日の客は、あなたたちのおかげで倍だった
# speaker: heroine
# reaction: heroine,surprised,interrobang
えっ、わたしたちが、もらうんですか？　心づけって、ふつうは……
* [受け取る # option: take_share]
    # money: +20
    # speaker: narrator
    札は、思ったよりくたびれていて、あたたかかった。
    # speaker: heroine
    # emotion: teasing
    もらっちゃった……。わたしたち、今日いちばん得してるかも。サクラだったけど
    # speaker: enemy
    サクラは、いい仕事だ。明日も来るかい
* [「シュクラン。でも、いりません」 # option: thanks_only]
    # speaker: narrator
    # local_word: eg_cairo_word_shukran
    アブドゥは札を引っこめ、しばらく眺めてから、胸のポケットにしまった。
    # speaker: enemy
    欲のない人たちだ。じゃあ、これはスカラベの取り分にする
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    スカラベ、ポケットに住んでるんですね
* [その札に五十ポンドを足して、返す # option: tip]
    # money: -50
    # speaker: narrator
    アブドゥは二枚になった札を見下ろして、目を丸くした。それから、声を上げて笑った。
    # speaker: enemy
    # local_word: eg_cairo_word_shukran
    客が、番人に心づけを。……シュクラン。これも、新しい習わしだ
    # speaker: heroine
    # emotion: smile
    話が、おもしろかった分です
-
# speaker: narrator
池のほとりへ戻ると、さっきの団体の姿はもうなかった。台座のまわりを、知らない人が三人、黙って歩いている。
# speaker: enemy
さあ、七回。……新しい習わしだと知ってる人も、歩いていい
# speaker: heroine
# emotion: worried
自分で「新しい」って言いふらしておいて、歩くの、ちょっと恥ずかしいな
# speaker: narrator
{heroine_name}はスカラベを見て、それから、黙って歩く人たちの背中を見た。
# speaker: heroine
……どうしよう
* [「一緒に歩こう」 # option: walk_together]
    # set: eg_luxor_scarab_walked
    # speaker: heroine
    ううん、一人で歩く。……願いごとって、一人分でしょ？　数えるのは、お願い
    # speaker: narrator
    彼女は台座の前に立ち、知らない人たちの後ろについて歩きだした。指を、一本ずつ折りながら。
    -> eg_luxor_karnak_seven ->
* [「歩くかどうか、君が決めて」 # option: her_call]
    # set: eg_luxor_scarab_walked
    # rel: trust +1
    # speaker: heroine
    わたしが？　……うん。じゃあ、歩く。数えるの、手伝ってね。今日のわたし、数に自信がないから
    # speaker: narrator
    彼女は台座の前に立ち、知らない人たちの後ろについて歩きだした。指を、一本ずつ折りながら。
    -> eg_luxor_karnak_seven ->
* [「新しい習わしなら、歩かなくてもいいかも」 # option: dont_walk]
    # speaker: heroine
    うん。今日は、見てるだけにする
    # speaker: heroine
    # emotion: serious
    でも、新しいからじゃないよ。願いごとが、まだ決まってないの
    # speaker: enemy
    決まってからでいい。スカラベは、ここから動かない。三千年のうち、引っ越したのは一回だけだ
    # speaker: heroine
    # emotion: smile
    一回は、引っ越したんだ
-
# speaker: narrator
池のほとりに、指を折りながら歩く人が、また一人増えた。アブドゥの数える声が、水の上を渡っていった。
-> END

// ───── 本筋の後の寄り道。心臓のスカラベの屋台（設計 6章 eg_luxor_karnak_scarab_stall）。
// 心臓のスカラベは、死後に心臓を量られるとき、心臓が持ち主に不利な証言をしないように願うお守り（文化 S56）。
// 品物 eg_luxor_scarab_amulet（旅の間持ち歩く。ギザの告白のデートで、彼女が主人公に預ける）。値段 EGP 150 はゲーム用の仮。
// 彼女が自分で選んで買う。断っても話は終わる。出典は scenes/catalog.json。
// 八回まわった道（フラグ eg_luxor_scarab_eight）なら、屋台の女が「八回の人」と呼ぶ（本筋の噂の続き）。
=== eg_luxor_karnak_scarab_stall ===
# scene: encounter
# title: 黙っていて、のお守り
# at: visit luxor_karnak
# priority: +1
# person: eg_luxor_scarab_seller
# background: eg_bg_luxor_karnak
# speaker: narrator
出口へ向かう道ばたに、小さなスカラベを並べた台があった。青、緑、灰色の石。どれも手のひらに収まる。
{
- cond("flag eg_luxor_scarab_eight"):
    # speaker: eg_luxor_scarab_seller
    あ、八回の人だ。さっきから、池のまわりで八回まわる人が増えてる。あなたが始めたんでしょう
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ……始めたのは、たぶん、わたしです
- cond("flag eg_luxor_scarab_walked"):
    # speaker: eg_luxor_scarab_seller
    池で歩いてたね。大きいのは持って帰れない。小さいのを、どうぞ
- else:
    # speaker: eg_luxor_scarab_seller
    池のスカラベは大きすぎる。こっちは小さい。持って帰れるよ
}
# speaker: heroine
# emotion: happy
かわいい。……あ、裏に字が彫ってある
# speaker: eg_luxor_scarab_seller
# term: eg_term_heart_scarab
字のあるのは、心臓のスカラベ。昔は、死んだ人のためのお守りだった
* [What does it mean? # option: ask_meaning # translation: どういう意味があるんですか？]
    # money: -150
    # item: eg_luxor_scarab_amulet
    # speaker: eg_luxor_scarab_seller
    死んだら、心臓を天秤で量られる。そう考えられてた
    # speaker: eg_luxor_scarab_seller
    そのときに、心臓が持ち主に不利なことを言わないように。黙っていて、とお願いする石だよ
    # speaker: heroine
    # emotion: teasing
    自分の心臓に、黙っててってお願いするの？　ちょっと、ずるいお守りだね
    # speaker: heroine
    でも、分かる気もする。言わなくていいって、言ってもらえるの
    # speaker: narrator
    # item_show: eg_luxor_scarab_amulet
    彼女は灰色のひとつを手に取り、裏の字を指でなぞってから、台の上の値札を指さした。
    # speaker: heroine
    これにします。……わたしが選んだの、これ
* [We'll take one. # option: buy_now # translation: ひとつください。]
    # money: -150
    # item: eg_luxor_scarab_amulet
    # speaker: narrator
    # item_show: eg_luxor_scarab_amulet
    屋台の女は、彼女が見ていた灰色のひとつを、迷わず紙に包んだ。
    # speaker: heroine
    # reaction: heroine,surprised,question
    あ、それ。……どうして、わたしが見てたのが分かったんですか
    # speaker: eg_luxor_scarab_seller
    指が、三回それに戻った。……心臓を量られるときに、黙っていてくれる石だよ
    # speaker: eg_luxor_scarab_seller
    心臓が、持ち主に不利なことを言わないように
    # speaker: heroine
    # emotion: smile
    知らないうちに、黙っていての石を選んでたんだ。……大事にするね
* [No, thank you. # option: no_thanks # translation: いえ、けっこうです。]
    # speaker: eg_luxor_scarab_seller
    いいよ。心臓は、自分でしゃべらせるのがいちばんだ
    # speaker: heroine
    # emotion: smile
    ふふ。それ、お守りより効きそう
-
# speaker: narrator
台の上で、残ったスカラベたちが、日を受けて小さく光っていた。
-> END

// ───── 彼女が歩く七回を、口に出さずに数える所。ミニゲーム「七回を数える」（# minigame: karnak_seven）。
// 彼女が歩いたとき（walk_together・her_call）だけ。歩かない選択肢（dont_walk）では遊ばない。
// 結果の選択肢に関係値は付けない（docs/13 4.4）。フラグ eg_luxor_scarab_walked は変えない。願いの中身は言わない。
// 結果で場面が分かれる（2026-11-30 の書き直し）：
// - counted_seven：こちらの七と彼女の七が合う。札を数えながら数えていたアブドゥのほうが「六」と言う（番人の小さな負け）。
// - miscounted：数えが割れる。アブドゥは札を数えていて決めてくれない。彼女が自分で決めて、八回目を歩く
//   （その場で決まりを作る後出しは、タワーのデートと重なるので使わない。2026-11-30 の2回目）。
//   それを見た家族連れと次の客が八回まわり、アブドゥは新しい客に「心配な人は八回」と言いはじめる（噂の出どころが自分たち）。
//   フラグ eg_luxor_scarab_eight（屋台の人が読む）。
// おまかせは counted_seven。
=== eg_luxor_karnak_seven ===
# speaker: narrator
こちらは池のほとりに立って、口に出さずに数えはじめた。アブドゥも、今度は声に出さずに、自分の指を折っている。
# speaker: narrator
# minigame: karnak_seven auto counted_seven art.temple eg_img_luxor_karnak
台座のまわりには、ほかにも歩く人がいる。彼女がスカラベの頭の前を通るたびに、指が一本、折れていく。
* [数え：七回、彼女の指と同じに数えた # option: counted_seven]
    # speaker: narrator
    七。……彼女の七本目の指と、こちらの七が、同じ所で止まった。
    # speaker: narrator
    彼女が振り返った。こちらが指を七本立てて見せると、彼女も、折った七本の指を、そのまま見せた。
    # speaker: heroine
    # emotion: happy
    同じだ
    # speaker: enemy
    ……六
    # speaker: narrator
    アブドゥが、自分の指を見下ろして、首をかしげていた。もう片方の手には、さっきの札の束。
    # speaker: enemy
    札を数えながら数えると、こうなる
    # speaker: heroine
    # reaction: heroine,teasing,music
    番人さんが、数え間違えた
    # speaker: enemy
    内緒にしてくれ。……七が、ちょうどいい
    # speaker: heroine
    # emotion: shy
    じゃあ、わたしの願いごとも内緒。……おあいこだね
* [数え：どこかで、彼女の数とずれた # option: miscounted]
    # set: eg_luxor_scarab_eight
    # speaker: narrator
    こちらの数は、彼女の指と合わなかった。どこかで一つ、ずれていた。
    # speaker: narrator
    彼女が振り返り、こちらの指を見て、目を丸くした。
    # speaker: heroine
    # reaction: heroine,surprised,interrobang
    えっ。……わたし、七回、歩いたよね？
    # speaker: narrator
    彼女は自分の指を見下ろし、それから、こちらの指を見た。どちらの指も、引かない。
    # speaker: enemy
    わたしは札を数えてた。……どっちの指が正しいかは、知らないね
    # speaker: heroine
    # emotion: serious
    ……じゃあ、もう一回、歩く。七か六か分からないままは、いやだから
    # speaker: narrator
    彼女は口をとがらせて、もう一周した。八回目。
    # speaker: narrator
    近くで見ていた家族連れの父親が、子どもたちに何か言った。子どもたちも、八回まわりはじめた。次に来た二人連れも、八回まわった。
    # speaker: enemy
    七回。……心配な人は、八回
    # speaker: narrator
    アブドゥは、新しく来た客に、もうそう言っていた。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    新しい習わしが、今、できるところ、見ちゃった。……わたしのせいで
    # speaker: heroine
    # emotion: shy
    願いごとは、八回分。……どれも、内緒
-
->->
