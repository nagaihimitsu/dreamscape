INCLUDE modules.ink
-> DONE

::: memory eg_cairo_date_tower_memory
title: 小銭の塔
description: カイロタワーの回る食堂で、{heroine_name}が知らない老紳士の向かいに座ってしまった夜。勘定を突き返すと、彼は小銭で卓の上に塔を建てた。
:::

// カイロタワーのデート（2026-11-30 作り直し。W3）。設計：drafts/REWRITE_20261130.md の2章・4章、STORY_DESIGN.md の5章。夜だけ。
// 芯：彼女が「今日のお茶は、わたしが払う」と決めてくる（バイブル「甘えたい／対等でありたい」）。
//   回る食堂で、席を立って戻ったら卓が回って行ってしまい、知らない老紳士ムニールの向かいに座って、勘定の決意を本人に宣言してしまう（喜劇）。
//   ムニールはもてなしたい人。勘定を自分が払うと言い張り、彼女が小銭を突き返すと、塔の言い伝えを自分の持ちネタとして語って、
//   突き返された小銭で卓の上に「小銭の塔」を積む。言い伝えの読み上げはしない。携帯・案内の紙も出さない。
// 小話の出どころ：sub T1（突き返された金の塔【伝説】。ムニールが「と、言われている」と言い分ける。呼び名の言葉遊びは使わない）、
//   sub T2（ハスの花を思わせる格子・アフリカでいちばんは一年だけ・エジプトでいちばんは三十七年・回る食堂【事実】）。
//   回る食堂は、どこが回るか（床か窓ぎわか）・一周の時間を確かめていないので書かない。「卓ごとゆっくり回る」「入口は動かない」だけ。
// 噛み合い1回目：勘定をめぐって彼女に「あなたも、何か言って」と振られる。ごちそうになる／自分が払う／彼女の味方をする。
//   「自分が払う」で噛み合わないと、彼女が決めてきたことを横取りしたことになる（主人公とのぶつかり）。どれも正解にしない。
//   選んだことはフラグ（eg_cairo_tower_sided_munir・eg_cairo_tower_took_wallet。このデートの中だけで読む）で残し、勘定の後のムニールの一言と彼女の矛先を変える。
// ミニゲーム（手伝いの knot。噛み合いではない）：ムニールが「先に見つけた者が払う」勝負を言い出し、展望台で彼が言う灯りを
//   彼女が言い直して、二人で先を争う。入り方も結果の台詞も、気球の「見つけっこ」「半分こ」と重ねない。どの結果でも勝負の間にムニールが払ってしまい、結果は彼女の怒り方を変える。
// 噛み合い2回目：一周して戻ってきた自分たちの卓（冷めたお茶）で、彼女が自分から「交代で払う」決まりを言い出す。
// 段階3以上：彼女から、次の行き先をもう決めてあると言う。
=== eg_cairo_date_tower ===
# scene
# title: 小銭の塔
# when: count cairo_stories >= 1
# when: time night
# hint: 夜、カイロの観光を一つ終えてから
# person: eg_munir
# on_done: count dates
# background: eg_bg_cairo_tower
# speaker: narrator
川の中州から、細い塔が一本、夜空へ伸びていた。外の壁は網の目の格子で、下から見上げると、閉じかけたつぼみのように見える。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_date_tower_033
ハスの花なんだって、この形。……つぼみのまま、ずっと咲かないの
// 彼女の決意は、塔の下で先に言わせておく（あとで、知らない人に向かって同じことを言ってしまう前振り）。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    # voice: eg_cairo_date_tower_034
    あの。上で、お茶を飲みませんか。……今日は、わたしに払わせてください。そう決めてきたので
- else:
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_tower_035
    上で、お茶にしよう。言っておくけど、今日はわたしが払うからね。決めてきたの
}
# speaker: narrator
エレベーターで上がった先の食堂は、窓ぎわにぐるりと卓が並んでいた。窓の外には、黒い川と、どこまでも続く街の灯り。
# speaker: narrator
入口のすぐ前の卓で、お茶を二つ頼んだ。しばらく外を見ていると、{heroine_name}が首をかしげた。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_date_tower_036
……ねえ。川、さっきは右のほうにあったよね？
# speaker: narrator
川は、いつのまにか正面に来ていた。卓ごと、食堂がゆっくり回っているのだ。動いているのが、ほとんど分からないくらいに。
# speaker: heroine
# emotion: happy
# voice: eg_cairo_date_tower_037
回ってる……！　座ってるだけで、景色のほうから来てくれるんだ
# speaker: heroine
# voice: eg_cairo_date_tower_038
ちょっと、手を洗ってくるね。お茶が来る前に戻るから
// 喜劇の山。こちらの目から見せる：卓は回って入口から離れたのに、彼女は「さっき卓のあった所」へまっすぐ戻る。
# speaker: narrator
彼女が席を立ってから、お茶が来て、川が少し左へずれた。
# speaker: narrator
入口のほうを見ると、ちょうど彼女が戻ってくるところだった。迷いもせず、入口のすぐ前の卓へ歩いていく。
# speaker: narrator
今そこにあるのは、分厚い眼鏡の老紳士が一人でお茶を飲んでいる卓だった。
# speaker: narrator
# photo: eg_album_c454 # photo_caption: 知らない人の向かいに、すとん
彼女は、その向かいに、すとんと座った。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_date_tower_039
    あの、さっきの続きですけど。勘定は、やっぱりわたしが払います。何を言われても
- else:
    # speaker: heroine
    # emotion: serious
    # voice: eg_cairo_date_tower_040
    ねえ、さっきの続き。勘定は、絶対わたしが払うからね。もう何も言わせないから
}
# speaker: narrator
老紳士は、グラスを置いた。ゆっくりした英語で、まじめに答える。
# speaker: eg_munir
# unnamed
……それは、ご親切に。では、甘いものも頼んでいいかな
# speaker: narrator
彼女は、老紳士の分厚い眼鏡を、たっぷり三つ数えるあいだ見つめた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# voice: eg_cairo_date_tower_041
……！　ご、ごめんなさい！　席、ここだったんです！　さっきまで！
# speaker: narrator
こちらが卓の間をぬって迎えに行くと、老紳士は眼鏡の奥で、笑いをかみ殺していた。
# speaker: eg_munir
# cutin: name
ムニールだ。この食堂ではね、席のほうが客を置いていく。毎晩、誰かが知らない人の向かいに座る。今夜は、あなただった
# speaker: eg_munir
座りなさい。二人とも。席に逃げられた人は、わたしの客だ。お茶も、わたしが払う
# speaker: heroine
# emotion: worried
# voice: eg_cairo_date_tower_042
えっ、だめです。間違えたのは、わたしなので。……払うのは、わたしです。ムニールさんの分も
// 小銭の押し合い。言い伝えは、ムニールが押し合いに勝つための持ちネタとして出す（【伝説】と言い分ける）。
# speaker: narrator
ムニールが胸のポケットから小銭を出して、卓に置いた。彼女はそれを、両手でそっと、彼のほうへ押し戻した。
# speaker: narrator
# photo: eg_album_c456 # photo_caption: 小銭の三往復
ムニールが押し出す。彼女が押し戻す。小銭が、卓の上を三往復した。
# speaker: eg_munir
突き返したね。……いいかい、お嬢さん。この塔は、突き返された金で建ったんだよ
# speaker: eg_munir
昔、アメリカがナセルに、こっそり大金を渡した。よその国の独立を手伝うのをやめろ、という金だ
# speaker: eg_munir
ナセルは怒って、その金で、川の向こうのアメリカの大使館から、いやでも見える所に、これを建てた
# speaker: eg_munir
……と、言われている。本当かどうかは、誰も知らない。わたしは、本当だと思うほうが楽しいね
# speaker: narrator
# photo: eg_album_c457 # photo_caption: 向こう岸へ、グラスを掲げる
窓が、ちょうど川の向こう岸を向いた。ムニールはお茶のグラスを持ち上げて、向こう岸へ、軽く掲げてみせた。
# speaker: eg_munir
ここを通るたびに、こうする。子どものころから、毎回だ
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_date_tower_043
毎回……。向こうの人、気づいてるかな
# speaker: eg_munir
気づかなくていい。意地は、相手に届かなくても張れる
# speaker: narrator
ムニールは、突き返された小銭を、一枚ずつ積みはじめた。
# speaker: eg_munir
だから、あなたが突き返した金で、わたしも塔を建てる。……ほら。この卓で、いちばん高い
# speaker: heroine
# reaction: heroine,teasing_big,music
# voice: eg_cairo_date_tower_044
ふふっ……！　塔、建っちゃった
# speaker: narrator
彼女は笑いをこらえながら、こちらに向き直った。
# speaker: heroine
# voice: eg_cairo_date_tower_045
あなたも、何か言って。わたしが払うって、言ってあったよね？
* [「ムニールさんに、ごちそうになろう」 # option: first_accept]
    # profile: attentive
    # set: eg_cairo_tower_sided_munir
    # memory: eg_cairo_date_tower_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_cairo_date_tower_046
        え……。そっちの味方なの？　……わたし、今日こそって思ってたのに
        # speaker: narrator
        彼女は小銭の塔とこちらの顔を見比べて、口をとがらせた。
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_date_tower_047
        ……そうだね。もてなしたい人の邪魔をするのも、よくないかも
        # speaker: heroine
        # emotion: teasing
        # voice: eg_cairo_date_tower_048
        でも、あきらめたわけじゃないからね。まだ
    }
* [「ここは自分が払います」と財布を出す # option: first_take_over]
    # profile: bold
    # set: eg_cairo_tower_took_wallet
    # memory: eg_cairo_date_tower_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_tower_049
        ……待って。それが、いちばん困る
        # speaker: heroine
        # voice: eg_cairo_date_tower_050
        今日の勘定は、わたしのなの。横から持っていかないで
        # speaker: narrator
        財布を引っこめると、ムニールが、おや、という顔で二人を見比べた。小銭の塔だけが、まっすぐ立っていた。
    - else:
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_cairo_date_tower_051
        あっ、そう来る？　払いたい人が、三人目になっちゃった
        # speaker: narrator
        財布が一つ増えて、卓の上は、もう誰が何を払うのか分からなくなった。ムニールが手を叩いて喜んでいる。
    }
* [「彼女が払うって、決めてたんです」と言う # option: first_back_her]
    # profile: honest
    # memory: eg_cairo_date_tower_memory
    { romance_result == "negative":
        # speaker: narrator
        ムニールが、ほう、と眉を上げた。彼女の耳が、みるみる赤くなる。
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: eg_cairo_date_tower_052
        そ、そんなにまっすぐ言わなくても……。子どもが言い張ってるみたいになっちゃった
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: eg_cairo_date_tower_053
        でしょ？　……ほら、ムニールさん。証人がいます
        # speaker: eg_munir
        証人つきか。手ごわい
    }
-
# speaker: eg_munir
# local_word: eg_cairo_word_khalas
ハラース。こうしよう。上の展望台で、わたしが灯りを三つ言う。最初に指さした者が、払う
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_cairo_date_tower_054
最初に指さしたほうが……払うんですか？　負けたほうじゃなくて？
# speaker: eg_munir
払えるのは、勝った者だけだ。勝って、払う。こんなにいい気分は、ほかにない
# speaker: narrator
# photo: eg_album_c462 # photo_caption: 襟を立てて
ムニールは小銭の塔をそのままにして立ち上がり、上着の襟をしっかりと立てた。
-> eg_cairo_date_tower_lights ->
// 勘定の後。一周して、自分たちの卓が入口の前に戻ってくる（喜劇の落ち）。そこで彼女が、自分から決まりを言い出す。
# speaker: narrator
入口の前に、見覚えのある卓が回ってきた。お茶のグラスが二つ、手をつけないまま、すっかり冷めて待っていた。
# speaker: heroine
# reaction: heroine,teasing,music
# voice: eg_cairo_date_tower_055
……おかえり。一周してきたんだね、わたしたちのお茶
# speaker: narrator
二人で座り直して、冷めたお茶を飲んだ。彼女はムニールの一枚を、卓の上で指先でくるりと回した。
# speaker: heroine
# voice: eg_cairo_date_tower_056
ねえ。これからの旅、交代で払うことにしない？　一回ずつ。そしたら、塔を建てなくてすむでしょ
* [「いいね。交代にしよう」 # option: second_turns]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # voice: eg_cairo_date_tower_057
        ……うん。言い出したのはわたしなのに、決まっちゃうと、なんだか学校の日直みたいだね
        # speaker: heroine
        # voice: eg_cairo_date_tower_058
        日直の表、作ったほうがいいのかな。……作らないけど
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: eg_cairo_date_tower_059
        決まり。……次がどっちの番か、忘れないでね。わたしは、絶対に忘れないから
    }
* [「数えなくていいよ」 # option: second_dont_count]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_tower_060
        数えたいの、わたしは。……してもらってばっかりだと、隣を歩くのが、ちょっと下手になるから
        # speaker: narrator
        彼女はそれだけ言って、冷めたお茶を、もうひと口飲んだ。
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: eg_cairo_date_tower_061
        ……そう言われると、数えたくなくなるね。言い方がうまいなあ
        # speaker: heroine
        # voice: eg_cairo_date_tower_062
        じゃあ、数えない。そのかわり、わたしが払いたいときは、止めないで
    }
* [「次も、灯りで決めよう」 # option: second_lights_again]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        # voice: eg_cairo_date_tower_063
        毎回あんなに本気で探すの？　……もう、目の奥に灯りが残ってるのに
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: eg_cairo_date_tower_064
        いいよ。次は、わたしが灯りを言う番ね
        # speaker: heroine
        # voice: eg_cairo_date_tower_065
        あなたには、ぜったい見つけられないのを選ぶから。覚悟しておいて
    }
-
// ムニールの「一年くらいは、自慢できる」を受けて、彼女が自分の一枚にする。
# speaker: narrator
# photo: eg_album_c474 # photo_caption: 一年分の自慢
彼女は、ムニールの一枚を窓の灯りにかざした。
# speaker: heroine
# emotion: smile
# voice: eg_cairo_date_tower_066
わたしは、いちばんじゃない日のほうが、ずっと多いから。一年分は、この一枚に自慢してもらう
{ cond("stage >= 3"):
    # speaker: narrator
    帰りのエレベーターの前で、彼女がこちらの袖を軽く引いた。
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_date_tower_067
    ねえ。次の行き先、わたしが決めてもいい？　……実は、もう決めてあるの
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_tower_068
    払うのがどっちかは、着いてから決めようね。灯りがなくても、勝負はできるから
- else:
    # speaker: narrator
    帰りのエレベーターのあいだ、彼女は手のひらの一枚を、ずっと握っていた。
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_tower_069
    冷めたお茶、おいしかったね。……一周分、待っててくれたから
}
-> END

// ───── 展望台の灯りの勝負（2026-11-30 作り直し）。ミニゲーム「夜の灯り探し」（# minigame: tower_lights）。
// ムニールが言う灯り（川の上で動いてちかちかする船・丘の上の塔が二本の明かり・川をまたいで車が流れる橋）を、彼女が言い直してから、
// 二人で先を争う（ゲームの「彼女が言う灯り」と合う）。場所の名前は言わない（夜に見えるかを1点ずつ確かめていないので）。
// 入り方は、ムニールの「先に見つけた者が払う」勝負。熱気球の見つけっこと同じ「結果で三つに分かれる」形にしないため、
//   どの結果でも、勝負の最中にムニールが下で払ってしまう（勝負は目くらまし。相手が勝つ）所へ合流させる。
//   結果が変えるのは、誰が勝ったかと、それで変わる彼女の怒り方（フラグ eg_cairo_tower_lights_her・eg_cairo_tower_lights_you。このデートの中だけで読む）。
//   ゲームの結果のカードの一言（「わたしの番、なかった……」など）と、すぐ後の台詞を重ねない。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。おまかせは together。
// 合流の後、ムニールが「小銭の塔のいちばん上の一枚」を彼女に渡し、塔がアフリカでいちばんだったのは一年だけ、を自分の自慢として言って帰る。
=== eg_cairo_date_tower_lights ===
# speaker: narrator
展望台に出ると、風が真横から吹きつけた。格子のすきまを抜けて、細い笛のような音がする。
# speaker: heroine
# reaction: heroine,surprised_big,sparkle
# voice: eg_cairo_date_tower_lights_001
わ……。街の灯り、足もとまで来てる。川のところだけ、黒い帯が一本ぬけてるみたい
# speaker: narrator
# photo: eg_album_c464 # photo_caption: 夜の街を、ひと払い
ムニールは片手で眼鏡を押さえ、もう片方の手で、夜の街をひと払いした。
# speaker: eg_munir
川の上で、動きながら、ちかちかしている船。丘の上の、塔が二本ある明かり。川をまたいで、車が流れていく橋。この順だ
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_tower_lights_002
動いて、ちかちかする船。塔が二本の明かり。車の流れる橋。……手加減しないでね。わたし、払いに行くから
# speaker: narrator
# minigame: tower_lights auto together
彼女は手すりをつかんで、ぐっと身を乗り出した。
* [灯り：三つとも、こちらが先に見つけた # option: all_you]
    # set: eg_cairo_tower_lights_you
    # speaker: narrator
    船も、丘の明かりも、橋も、彼女が言いおわる前に指をさした。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_date_tower_lights_003
    ……三つとも取られた。払う権利まで、取られた
* [灯り：彼女と分けあって見つけた # option: together]
    # speaker: narrator
    船はこちらが、橋は彼女が、ほとんど同時に指をさした。
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_tower_lights_004
    今の、わたしのほうが先。……ううん、同じくらい？　ムニールさん、どっち？
* [灯り：三つとも、彼女が先に見つけた # option: all_her]
    # set: eg_cairo_tower_lights_her
    # speaker: narrator
    船も、丘の明かりも、橋も、彼女が先に指をさした。最後の橋のときには、もう片手を高く上げていた。
    # speaker: heroine
    # reaction: heroine,happy,music
    # voice: eg_cairo_date_tower_lights_005
    払える！　払えるよ、わたし！　ムニールさん、見てた？
-
// どの結果でも、振り返るとムニールがいない（勝負は、払いに行くための目くらましだった。相手が勝つ）。誰が勝ったかで、彼女の怒り方が変わる。
# speaker: narrator
振り返ると、ムニールがいなかった。手すりのそばに、あの眼鏡の光もない。
# speaker: narrator
下の食堂へ降りると、卓の上の小銭の塔は、もう崩してあった。勘定は、すんでいた。
# speaker: eg_munir
勝った者が払う。……ただし、勝負のあいだに払いに行ってはいけない、とは言わなかった
{
- cond("flag eg_cairo_tower_lights_her"):
    # speaker: heroine
    # reaction: heroine,exasperated,sigh
    # voice: eg_cairo_date_tower_lights_006
    三つとも、わたしが見つけたのに！　勝ったのに、払えなかった……！
- cond("flag eg_cairo_tower_lights_you"):
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_tower_lights_007
    勝ったのはあなたなんだから、怒っていいのは、そっちだよ。……わたしも怒るけど
- else:
    # speaker: heroine
    # reaction: heroine,exasperated,sigh
    # voice: eg_cairo_date_tower_lights_008
    ずるい……！　わたしたちが灯りを探してるあいだに！
}
# speaker: eg_munir
灯りは、よく見えたかね？　わたしには、勘定書きがよく見えた
// 1回目の選択で、ムニールの一言と、彼女の矛先が変わる。
{
- cond("flag eg_cairo_tower_sided_munir"):
    # speaker: eg_munir
    それに、ごちそうになろう、と言ったのは、そちらの若いのだ。わたしは、言われたとおりにしただけだよ
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_tower_lights_009
    ……ほら。あなたが先に言うから、本当にそうなっちゃった。半分は、あなたのせいだからね
- cond("flag eg_cairo_tower_took_wallet"):
    # speaker: eg_munir
    財布を出した若いのも、出しそびれたな。今夜の財布は、わたしのだけだ
    # speaker: narrator
    彼女がこちらを見た。怒っているのか笑っているのか、どちらとも言えない顔だった。
    # speaker: heroine
    # voice: eg_cairo_date_tower_lights_010
    ……二人とも、負けだね。これで、おあいこ
- else:
    # speaker: eg_munir
    証人どのには悪いが、証人がいても、勘定は待ってくれない
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_cairo_date_tower_lights_011
    証人まで用意したのに……。ムニールさん、手ごわすぎる
}
# speaker: narrator
# photo: eg_album_c469 # photo_caption: いちばん上の一枚
ムニールはポケットから小銭を一枚出して、彼女の手のひらにのせた。小銭の塔の、いちばん上にあった一枚だという。
# speaker: eg_munir
この塔はね、できたとき、アフリカでいちばん高かった。……一年だけ。エジプトでいちばん、のほうは、三十七年もった
# speaker: eg_munir
その一枚は、今夜この卓でいちばん高かった一枚だ。持っていきなさい。一年くらいは、自慢できる
# speaker: heroine
# emotion: smile
# voice: eg_cairo_date_tower_lights_012
……はい。一年、大事にします
# speaker: narrator
# photo: eg_album_c470 # photo_caption: エレベーターへ
ムニールは眼鏡を軽く押し上げて、エレベーターのほうへ歩いていった。
->->
