INCLUDE modules.ink
-> DONE

// ダルセナ（都市フィナーレの会場）の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 都市フィナーレ（travel/milano.json の milano_finale の地点 p_darsena）の前の「ダルセナの一音」、フィナーレ、告白のデートと「待って」の後の彼女の返事
// （どちらも地図の出来事がダルセナにある）と、エピローグ。

// 道中交流「ダルセナの一音」（knot の名前 milano_darsena_tino）。都市フィナーレの前（# at: finale milano、# priority: -1）。
// 城でピックを持たずにティノに会い（flag milano_tino_needs_pick）、その後ドゥオモでノラの青いピックをもらって、まだ持っているときだけ起こる。
// 城を先に回ったときの小さな回収。渡す・持っておくのどちらでも完了する。
// リヴィオは出さない。フィナーレのクイズの題材（港・大理石・洗い場・椅子・人数の制限）には触れない。土地の事実は言わない（# sources: none）。
=== milano_darsena_tino ===
# scene
# title: ダルセナの一音
# at: finale milano
# priority: -1
# when: flag milano_tino_needs_pick
# when: item blue_pick held
# person: milano_tino
# sources: none
# background: milano_darsena_finale
# speaker: narrator
岸の階段の途中で、小さなギターを膝にのせた少年がいた。城の中庭のティノだ。今日も親指で弾いている。
# speaker: milano_tino
あ、お城の。……ここ、水の音があるから、間違えても目立たないんだ
# speaker: narrator
こちらのポケットの中で、青いピックの角が指に当たった。
# speaker: narrator
取り出すと、{heroine_name}がのぞきこんだ。
# speaker: heroine
# item_out: blue_pick
ねえ、これ。あのケースの跡と、同じ形

* [はい、これはきみの。 # option: give]
    # give: blue_pick milano_tino
    # speaker: narrator
    ティノはピックを指先でつまみ、弦を一本だけ弾いた。音は、水の上を渡っていった。
    # speaker: milano_tino
    ……親指より、ちょっと遠くまで行く
    # speaker: heroine
    一音目、聴けてよかった
    -> END

* [もう少し持っておくね。 # option: keep]
    # speaker: narrator
    ピックはポケットに戻った。ティノは気にしたふうもなく、また親指で弦をはじいた。
    # speaker: heroine
    わたしは、渡してもいいと思ったけどな。……決めたなら、旅の終わりまでちゃんと持ってて
    -> END

::: episode milano_finale
kind: city_finale
battle: milano_city_boss_01
when: episode milano_duomo_episode
when: episode milano_galleria_episode
when: episode milano_last_supper_episode
when: episode milano_castello_episode
when: done milano_brera_c01
when: done milano_la_scala_b01
epilogue_story: milano_epilogue
title: この十秒を誰に渡す
description: ダルセナで小さなラジオが始まる。旅の音を一つだけ選んでほしいという。
clear_title: ミラノ 都市クリア
clear_description: 放送は終わった。水辺を離れる時間は、まだ二人で決められる。
:::

::: battle milano_city_boss_01
scope: city_finale
city: milano
title: この十秒を誰に渡す
description: ダルセナで小さなラジオが始まる。旅の音を一つだけ選んでほしいという。
enemy_name: リヴィオ
enemy_title: 十秒しか持たない放送主
enemy_description: 自分の移動放送の最後の一枠を編集している。沈黙が放送事故に聞こえるのが怖い。
quiz: milano_finale_quiz
background: milano_darsena_finale
:::

// ───── 都市フィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
=== milano_city_boss_01 ===
# scene: battle
# background: milano_darsena_finale
# speaker: narrator
ダルセナの岸に折り畳み椅子と小さな送信機がある。椅子に座ったリヴィオは、膝にパン屑を落としたまま片手を挙げた。
# speaker: narrator
ドゥオモ広場で、布をかぶって録音していた男だ。
# speaker: enemy
# cutin: name
# reaction: heroine,surprised
一枠だけ空いた。十秒。ミラノを知らない人に何を聴かせる？
# speaker: heroine
先に聞きたいです。誰が、どこで聴いてるの？
# speaker: enemy
小さなネット放送だ。仕事帰りにひとり、飯作りながらひとり。あとは知らない。知らん人の夕飯にお邪魔するんだ
# speaker: player
じゃあ、空腹の音は避けたほうが
# speaker: enemy
あれは朝の番組に取っといた

::: quiz milano_finale_q1
difficulty: easy
question: 夕方の散歩で人々が集まるようになる前、ダルセナは街に何を提供していましたか。
answer: 屋外オペラ用の舞台。
answer: 運河が合流する港。
answer: 共同洗礼用の水盤。
correct: 2
hint: 今の岸辺で、昔なら何を待っただろう。
right: 二つの運河が出合うダルセナは旧港。今は夕暮れに人が集う。
wrong: 舞台や洗礼用水盤は、この水域本来の役割の説明ではない。 二つの運河が出合うダルセナは旧港。今は夕暮れに人が集う。
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
昔は、水辺で荷を待つ人がいたんですね
- else:
# speaker: heroine
あの散歩道、昔は港だったんだ。岸で待つ人にも、別の用事があった
}
# speaker: narrator
岸を歩く足音に自転車のベルが重なる。リヴィオは水面にマイクを向けた。
# speaker: enemy
水だけじゃ、ここが何に使われてきたかまでは録れんな
# speaker: heroine
広場だって地下に人がいた。最初の十秒、上ばっかり向いてましたね

::: quiz milano_finale_q2
difficulty: medium
question: 運河とドゥオモの建設現場を結んだ積み荷は何ですか。
answer: 大聖堂のための大理石。
answer: ガラスの通路の骨組み。
answer: 劇場の桟敷の椅子。
correct: 1
hint: 水辺と広場を同じ一日の仕事として結んだ荷物。
right: 大聖堂の建設用大理石はこの水路網を通って市中心部へ運ばれた。
wrong: 鉄骨や劇場用の椅子を指す資料ではない。 大聖堂の建設用大理石はこの水路網を通って市中心部へ運ばれた。
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
ここからあの広場まで、石も旅をした
- else:
# speaker: heroine
運ばれたのは大聖堂の石。広場の重さを、ここの水が引き受けたんですね
}
# speaker: heroine
荷物を下ろす人の声、録れてたら聴きたいな
# speaker: enemy
ない音をあるとは言えない。代わりに君がそう言えば、聴く人は想像できる
# speaker: narrator
差し出されたマイクを、彼女はまだ受け取らなかった。

::: quiz milano_finale_q3
difficulty: easy
question: 旧食堂に入る人数を制限するのはなぜですか。
answer: 現在の修道士の食事の席を空けるため。
answer: 絵の人物を通りから見えなくするため。
answer: 傷みやすい壁画を守るため。
correct: 3
hint: 鑑賞したあとも、絵と同じ部屋に残るものを考えよう。
right: 保存環境と鑑賞を両立するため、人数と滞在時間を制限する。
wrong: 現役の食卓の席数や、通りからの視線が理由ではない。 保存環境と鑑賞を両立するため、人数と滞在時間を制限する。
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
見られる時間の短さにも、絵を守る理由があった
- else:
# speaker: heroine
短い時間ずつ案内するのは絵のため。あの三秒は、自分で持っていよう
}
# speaker: narrator
旧食堂を出てから録った三秒を、彼女は自分だけで聴いた。消さず、人にも渡さず、スマホを鞄へ戻した。
# speaker: heroine
残しておくのと、聴かせるのって、別ですね
# speaker: enemy
放送屋としては残念だが、本人の持ち物だ

::: quiz milano_finale_q4
difficulty: medium
question: 初期のスカラ座の平土間をダンスの場にできたのはなぜですか。
answer: 桟敷を舞台に降ろせたから。
answer: 椅子を取り払えたから。
answer: 楽団が建物の外で演奏したから。
correct: 2
hint: 立つ、座る、踊る。床の使い方が変わる。
right: 平土間の可動席は舞踏会など、上演以外の用途に結びついていた。
wrong: 桟敷の上下や屋外演奏による転用とは説明されない。 平土間の可動席は舞踏会など、上演以外の用途に結びついていた。
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
床を空けると、聴く人が踊る人に変わる
- else:
# speaker: heroine
桟敷じゃなく、動かせる平土間の椅子。片づければ、その足で踊れる
}
# speaker: narrator
リヴィオは椅子から腰を上げ、彼女に席を譲った。ポケットからパン屑が落ちる。
# speaker: narrator
彼女は腰を下ろして、折り畳み椅子の脚を指で軽く叩いた。
# speaker: heroine
# emotion: smile
これ、生放送でしゃべってもいいですか？
# speaker: enemy
# reaction: heroine,teasing
椅子の話はいい。パンの話なら提供料を払ってほしい
# speaker: narrator
彼女が吹き出した。まだスイッチは入っていない。

::: quiz milano_finale_q5
difficulty: easy
question: 洗濯屋小路には今も、どんな仕事の跡が残っていますか。
answer: 洗濯に使う石の洗い場。
answer: 大理石を切る石の作業台。
answer: 切符を売る石のカウンター。
correct: 1
hint: 荷を積む人と同じ水辺で、別の人は何をしていたのだろう。
right: 洗濯を仕事にしていた人々の石の洗い場が残る。
wrong: 石材加工台でも乗船券売り場でもない。 洗濯を仕事にしていた人々の石の洗い場が残る。
:::

# background: milano_darsena_finale
{ quiz_correct:
# speaker: heroine
水の音の中に、働いていた人の手が見える気がします
- else:
# speaker: heroine
石だからって荷役の道具とは限らない。あの小路では衣服を洗うのが仕事だったんだ
}
# speaker: narrator
リヴィオの指が三、二、一と折れた。彼女は岸に向き直って、マイクを持った。
# speaker: heroine
ミラノのダルセナにいます。隣に、一緒にここまで歩いた人がいます。……ちょっとだけ、聴いていってください
# speaker: narrator
十秒の残りは、水が岸を打つ音だった。リヴィオは指を下ろした。誰もすぐにはしゃべらなかった。
# speaker: enemy
俺だったら、あの隙間に曲を入れた
# speaker: heroine
知ってます。だから今日は、わたしが持ってたんです
# speaker: narrator
マイクを返すと、握っていた彼女の掌に、網目の跡がついていた。
{ battle_score >= 3:
# speaker: enemy
番組名、君がつけてよ
# speaker: heroine
「十秒のミラノ」。次は、聴く側でもいいですか？
- else:
# speaker: enemy
俺の番組、また聴いてくれるか。たまに場所を取り違える
# speaker: heroine
その時は、お便りを出します。匿名で
}
-> END

::: date milano_confession_01
kind: confession
title: 橋の途中で、こちらを向く
description: ナヴィリオの夜。橋を渡る前に、旅のあとも続けたい関係を言葉にする。
min_romance_stage: 2
min_affection: 0
when: episodes milano >= 1
reward_only_once: true
background: milano_night_landmark
repeatable: false
needs_deferred: false
choice_count: 1
effect_count: 1
:::

::: memory milano_confession_promise
title: 橋の途中で
description: ナヴィリオの橋の途中で、こちらを向いた。渡り切る前に、気持ちを言葉にした。
:::

// デート（本筋）「橋の途中で、こちらを向く」。romance/date_catalog.json の milano_confession_01 の storyId がこの knot を指す（地図の出来事はダルセナ、場面はナヴィリオの橋）。
// 2026-11-13 に 1場面1ファイル（stories/dates/milano_date_confession.ink）から移した。
// 告白のデートでは噛み合いの札（# profile:）と関係値の札を書かない。返事は、デートを始めたときにゲームが関係状態から決めた confession_result で分ける。
// 告白のデートは、ほかのデートと同じく1回だけ（2026-11-13。返事にかかわらず思い出になり、保留・拒否の後も同じ告白をもう一度選べない）。
// 「待って」の後は、ガッレリアの「今日は返事をしない日」の次の日以降に、彼女から返事をする（下の milano_answer_01）。
// どの選択肢でも思い出 milano_confession_promise（橋の途中で告白したこと）を残す。マウリツィオ教会のデートを遊んでいれば、待ち合わせの話を一言足す。
=== milano_confession_01 ===
# scene: date
# title: 橋の途中で、こちらを向く
# background: milano_night_landmark
# speaker: narrator
橋に上がる前から、こちらは何度か口を開きかけては、閉じていた。
# speaker: narrator
ナヴィリオの橋に半分ほど上がったところで、彼女の方から立ち止まった。運河を見ないで、こちらを向いている。
# speaker: heroine
何か言いかけたよね。渡り切る前に聞きたい
{ cond("date milano_maurizio_date_sound"):
    # speaker: heroine
    サン・マウリツィオで、別々に見て戻ったときも思った。待ち合わせるの、わたしけっこう好きです
}
* [「恋人として、これからも会いたい」 # option: as_lovers]
    # memory: milano_confession_promise
    # speaker: narrator
    彼女は息を吸って、手すりから手を離した。
* [「好きです。あなたはどう思ってる？」 # option: ask_her_heart]
    # memory: milano_confession_promise
    # speaker: narrator
    彼女は一度だけうなずいた。問いを受け取った、という小さな動きだった。
* [「帰った後の僕の予定に、君がいてほしい。付き合ってほしい」 # option: after_the_trip]
    # memory: milano_confession_promise
    # speaker: narrator
    目の前の人波が切れた。彼女は渡り始めず、その場に残った。
-
{
- confession_result == "accepted":
    # speaker: heroine
    # emotion: shy
    うん。付き合いたい。わたし、明日何時に会うかまで、さっきから考えてた
    # speaker: player
    何時？
    # speaker: heroine
    # emotion: teasing
    それは恋人に相談します。……あなたなんだけど
    # speaker: narrator
    彼女が先に手を出した。指が重なったところで、ようやく二人は橋の残り半分を渡った。
- confession_result == "deferred":
    # speaker: heroine
    うれしい。だからこそ、その勢いで「うん」って言うのを待って。わたしはもう少し、自分の言葉で考えたい
    # speaker: player
    分かった。明日は、普通に会える？
    # speaker: heroine
    うん。普通に会いたいっていうのは、いま答えられる
    # speaker: narrator
    先に足を出したのは彼女だった。橋の下で、水が一度だけ石に当たった。
- else:
    # speaker: heroine
    # emotion: serious
    恋人としては、今は会えません。遠回しにすると、あなたに待たせてしまうから
    # speaker: player
    聞かせてくれてありがとう。……少しだけ、ここで休んでいく
    # speaker: heroine
    うん。先に橋の向こうにいるね
    # speaker: narrator
    すぐ隣にいなくても見えるところで、彼女は運河の方を向いた。
}
-> END

::: date milano_answer_01
kind: answer
title: 今日は返事をする日
description: 返事をしないと決めた夜のあと。昼のダルセナで、彼女は通りの名前の話から始める。
min_romance_stage: 2
min_affection: 0
when: date milano_reassurance_01
when: time day
reward_only_once: true
background: milano_darsena_finale
repeatable: false
needs_deferred: true
choice_count: 1
effect_count: 1
:::

::: memory milano_answer_memory
title: 岸から引く綱
description: ダルセナの通りの標識の前で、彼女が自分の言葉で返事をくれた。
:::

// デート「今日は返事をする日」：「待って」の後の、彼女の返事（kind: answer。2026-11-13 のユーザー判断「彼女から返事をする場面を足す」）。
// romance/date_catalog.json の milano_answer_01 の storyId がこの knot を指す（地図の出来事はダルセナ）。
// ミラノ編は1都市で、告白のデートは1回なので、「待って」の後に告白し直す場面がない。そこで、彼女から返事をする（主人公はもう一度告白しない）。
// 地図に出るのは、「待って」と言われ（JSON の needsDeferred）、ガッレリアの「今日は返事をしない日」（milano_reassurance_01）を遊んだ後の昼
// （JSON の when）。「今日は返事をしない日」は夜だけ出るので、返事は早くてもその次の日になる（「今日はしない」と言った日には言わない）。
// エピローグの前でも後でも出る（エピローグは街歩きか夜の画面から読むので、先に休めば必ず間に合う）。
// 返事は、デートを始めたときの関係の値で決まる（confession_result：告白が成立する条件を満たせば accepted、満たさなければ rejected。
// 乱数では決めず、もう一度「待って」にもならない）。噛み合いの札（# profile:）と関係値の札は書かない。
// 選択は、返事を聞いた後の主人公の返し（1回。choiceCount）。交際が始まる道だけ、思い出 milano_answer_memory を残す。
// 場所：ダルセナから運河沿いに延びる通り Alzaia Naviglio Grande の入口。alzaia は「水路で舟を岸から引く綱」と「その引き道」
// （Treccani「alzaia」）。市内の区間は、昔は舟を綱で上流へ引いた二本の引き道に沿う（italia.it「Naviglio Grande」ドイツ語版）。どちらも2026-11-13に確認。
// 港・大理石・洗い場はフィナーレのクイズの答えなので、ここでは言わない。フィナーレの後なら、ラジオの十秒を一言。
=== milano_answer_01 ===
# scene: date
# title: 今日は返事をする日
# background: milano_darsena_finale
# speaker: narrator
昼のダルセナは、水に空が映っていた。岸の段には、人がまばらに座っている。
彼女は運河沿いの通りの入口で立ち止まり、角の標識を指さした。
# speaker: heroine
『アルザイア・ナヴィリオ・グランデ』。この名前、あれから調べたの
# speaker: heroine
アルザイアって、岸から舟を引っぱる綱のこと。昔は、流れに逆らって上る舟を、この道から綱で引いてたんだって
# speaker: heroine
# emotion: serious
橋の上で「待って」って言ったのは、流れで「うん」って言いたくなかったから
# speaker: heroine
勢いに運ばれるんじゃなくて、自分で引っぱって行きたかった
# speaker: heroine
# reaction: heroine,teasing
……今の、ちょっと格好つけた。でも、本当にそう思ってたの
{ cond("episode milano_finale"):
    # speaker: heroine
    ラジオで十秒しゃべったとき、分かった気がする。自分の声って、出してみると、ちゃんと自分のなんだって
}
# speaker: heroine
ガッレリアで、今日は返事をしないって言った。だから、今日はする。わたしから
{ confession_result == "accepted":
    -> yes
- else:
    -> not_now
}

= yes
# speaker: heroine
# emotion: shy
付き合いたい。恋人として、帰ってからも会いたい
# speaker: player
……今のは、勢いじゃない？
# speaker: heroine
# reaction: heroine,teasing
勢いだったら、こんなに時間かからないでしょ。ちゃんと、自分で引っぱってきた答え
* [「待ってよかった」 # option: worth_waiting]
    # memory: milano_answer_memory
    # speaker: heroine
    # emotion: smile
    待たせたわたしが言うのも変だけど、わたしも、待ってよかった。自分の言葉、ちゃんと見つかったから
* [「明日の予定、一緒に決めよう」 # option: plan_tomorrow]
    # memory: milano_answer_memory
    # speaker: heroine
    # emotion: smile
    うん。明日の朝ごはんは、わたしが選ぶ。その次は、あなた。順番にね
* [「もう一回、言ってほしい」 # option: say_again]
    # memory: milano_answer_memory
    # speaker: heroine
    # reaction: heroine,teasing
    一回で覚えてほしかったな。……付き合いたい。はい。今の、録っておけばよかったね
-
# speaker: narrator
差し出された手を取ると、彼女は標識の下を通って、運河沿いを歩き出した。綱を引くみたいに、ほんの少しだけ前を。
-> END

= not_now
# speaker: heroine
# emotion: serious
恋人には、今はなれない。何度考えても、そこに戻ってきた
# speaker: heroine
待っててくれたのに、ごめんなさい。これが、わたしの答え。遠回しにはしない
# speaker: player
……うん
# speaker: heroine
この旅で、あなたと歩いたのは、本当に楽しかった。それは答えとは別に、ちゃんと残しておきたい
* [「自分の言葉で言ってくれて、ありがとう」 # option: thank_her]
    # speaker: heroine
    うん。借りてきた言葉で答えたら、あなたに失礼だと思ったから
* [「少し、一人で運河を歩いてくる」 # option: walk_alone]
    # speaker: heroine
    うん。わたしは、ここの段に座ってる。戻ってきたら、普通の話からしよう
* [「明日も、普通に会える？」 # option: see_you_tomorrow]
    # speaker: heroine
    # emotion: smile
    うん。それは、橋の上で答えたときから変わってない。普通に会いたい
-
# speaker: narrator
水に映った空が、風で少しだけ揺れて、また元に戻った。
-> END

// エピローグ。フィナーレのエピソードの欄の epilogue_story がこの knot を指す。放送の後のダルセナ。
=== milano_epilogue ===
# scene: epilogue
# background: milano_darsena_finale
# speaker: narrator
放送が終わったダルセナで、彼女は左の掌を開いた。さっきの網目はもう消えている。
# speaker: player
最後に自分で話すって、いつ決めた？
# speaker: heroine
あの人が椅子を空けてくれたとき。座ってみたら、水がよく聴こえたから
{
- ending_reached:
# speaker: heroine
# emotion: shy
帰ったら、うちで聴こう。恋人の声って、録ると他人みたいか、試したい
- romance_stage >= 3:
# speaker: heroine
# emotion: teasing
今の話も録りたかった？　もう一回聞いてくれたら、違う答えを言うかも
- romance_stage == 2:
# speaker: heroine
# emotion: smile
次はそっちの好きな音も教えて。十秒、わたしが黙ってるから
- else:
# speaker: heroine
いまは、マイクなしで少しだけ歩きたいです。一緒にどうですか
}
# speaker: narrator
上着の袖がこすれて、かすかに鳴った。彼女は袖を押さえなかった。
-> END
