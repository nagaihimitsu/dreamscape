INCLUDE modules.ink
-> DONE

// 大エジプト博物館の場所のファイル（単位3「博物館」。物語の設計 3章「消す手、残す手」・4章のクイズ）。
// 流れ：案内（外の広場から入口まで）→ 観察（正面の壁・入口の屋根。データの担当の観察ポイント）→ クイズ（大広間から大階段で、修復家ヤヒヤ）。
// 場面の意図：
// - ヤヒヤは「消していい」と誰かに言ってほしい。彼女はそれを言わない（相手の代わりに決めない）。自分の考え
//   （消す前に、誰の手だったか書いておく）だけを言う。ヤヒヤは「前の人の仕事を、まず読む」と決めるが、怖さは残ったまま去る。
// - 案内の終わりの「運んだ人たち」と、クイズ1の後の「動かした人の手も、像の一部です」は、文明博物館のデートで呼び返す。
// - 修復室の中は描かない（見えるか未確認）。展示の前と階段で話す。呪いの話はここでは出さない（タハリールの推理クイズB）。
// - ヤヒヤと、彼に仕事を教えた「先輩」は架空。実在の修復家（クフ王の船の修復長）とつながない。像も名を出さない架空の一体。
// 事実の元：クイズの出典（main M1・M5・M6）と、Wikipedia「Grand Egyptian Museum」（ガラスの屋根の大広間、大階段に60を超える展示、
//   大階段の上からピラミッドが見える、正門の吊り下げオベリスク、収蔵品は各地の倉や博物館から移された）。

// ───── 観光案内（tourism/catalog.json の cairo_gem の guideStoryId）。外の広場。
=== eg_cairo_gem_guide ===
# scene: guide
# background: eg_bg_cairo_gem
# speaker: narrator
ギザのピラミッドから2キロほど。砂色の土地に、巨大な建物が斜めに横たわっていた。
# speaker: narrator
大エジプト博物館。正面の壁一面に、三角の模様が細かく並んでいる。
# speaker: heroine
# emotion: surprised
わ……。ピラミッドの隣に、もう一つ大きいのを建てちゃったんだね
# speaker: narrator
# term: eg_term_obelisk
正門の前には、一本のオベリスクが、台の上に少し浮かせて据えてあった。
# speaker: heroine
# emotion: smile
オベリスクが、浮いてる。……下から、のぞけるようになってるのかな
# speaker: narrator
入口の長い屋根の下を、人の列がゆっくり進んでいく。団体の小旗、制服の子どもたち、ベビーカー。
# speaker: heroine
ここにある物って、みんな、どこかから運ばれてきたんだよね。古い博物館とか、遠くの遺跡の倉とか
# speaker: narrator
彼女は列の先の、光を通す石の壁を見上げた。
# speaker: heroine
# emotion: smile
運んだ人たち、大変だったろうな。……中、早く見たい
-> END

// ───── クイズ（本筋。battles/catalog.json の eg_cairo_main_gem_battle の storyId）。1本の流れ。
=== eg_cairo_main_gem_battle ===
# scene: battle
# background: eg_bg_cairo_gem
# speaker: narrator
# leave: enemy
入口の大広間は、ガラスの屋根から光が落ちて、外より明るいくらいだった。
# speaker: narrator
その真ん中に、石の王が立っている。見上げると、首が痛くなる高さだ。
# speaker: heroine
# emotion: surprised_big
大きい……。三階建ての家くらい、ありそう
# speaker: narrator
王の後ろから、広い階段が何層も上へ続いていた。段の脇に、像や石のかけらが、上る人を見送るように並んでいる。
# speaker: heroine
# emotion: serious
……わたし、あの階段を上りたい。いちばん上から、何が見えるのか知りたい
# speaker: narrator
階段の途中、石の台の陰に、黒い手帳が一冊落ちていた。
# speaker: narrator
彼女が拾い上げると、開いた頁に、手の絵が描いてあった。
# speaker: narrator
次の頁も、その次も、手ばかりだ。筆を持つ指。継ぎ目を押さえる親指。爪の欠けた、太い指。
# speaker: heroine
# emotion: worried
誰の手帳だろう。……全部、手。顔は一つもない
# speaker: enemy
# cutin: name
それを、見ましたね
# speaker: narrator
階段の上から、作業着の男が下りてきた。まくった袖の下の腕に、細かい傷が白く残っている。
# speaker: enemy
ヤヒヤといいます。ここで、古い物の修理をしています。……拾ってくれて、ありがとう
# speaker: heroine
# emotion: worried
すみません、中を少し見てしまいました。手の絵ばかりで
# speaker: enemy
はい。わたしは、顔は描けません。手だけです
# speaker: narrator
ヤヒヤは手帳を受け取ったが、閉じずに、こちらへ向けたまま持っていた。
# speaker: enemy
それを見た人に、聞きたいことがあります。今日中に、決めなければならないことがある
# speaker: enemy
わたしが受け持っている像に、昔の修理の跡が残っています。前の時代の、接着の跡です。それを、消すか、残すか
# speaker: heroine
# emotion: surprised
それを……わたしたちに？
# speaker: enemy
館の人に聞くと、みんな、自分で決めろと言います。正しい答えです。だから、知らない人に聞きたい
# speaker: narrator
ヤヒヤは手すりに手を置き、下の広間の石の王を見下ろした。
# speaker: enemy
あの王は、三度、引っ越しました。……最初は、どこにいたと思いますか
-> quiz(1) ->
# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: enemy
    そう。古い都の、メンフィスです。六つに割れて、土の中にいました
    # speaker: heroine
    # emotion: surprised
    割れてたんですか。今は、あんなにまっすぐ立ってるのに
- else:
    # speaker: enemy
    古い都の、メンフィスです。六つに割れて、土の中にいました
    # speaker: heroine
    # emotion: surprised
    六つに……。今は、あんなにまっすぐ立ってるのに
}
# speaker: enemy
割れた石をつないだ人がいる。駅の前に立てた人がいる。ここまで運んだ人がいる
# speaker: enemy
動かした人の手も、像の一部です。わたしは、それを描いています
# speaker: narrator
ヤヒヤは手帳を一枚めくった。継ぎ目を押さえる、親指の絵だった。
# speaker: narrator
階段をもう少し上ると、彼は横の展示室へ入り、小さなガラスの箱の前で足を止めた。
# speaker: narrator
中に、金の柄の短剣が一本。刃は、金ではなかった。
# speaker: enemy
この王の時代、鉄はとても珍しかった。……この鉄は、どこから来たと思いますか
-> quiz(2) ->
# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: enemy
    空からです。落ちてきた石の鉄を、誰かが鍛えた
    # speaker: heroine
    # emotion: happy
    空から来た物で、刃を作ったんだ……。作った人、きっとどきどきしたね
- else:
    # speaker: enemy
    空からです。隕石の鉄でした。落ちてきた石を、誰かが鍛えた
    # speaker: heroine
    # emotion: surprised
    空から……。作った人、何を考えながら叩いたんだろう
}
# speaker: enemy
最初に叩いた手は、誰だったか。名前は残っていません
# speaker: narrator
ヤヒヤは、自分の手のひらを見た。指の腹が、固く荒れている。
# speaker: enemy
わたしが消そうとしている跡も、同じです。名前は、どこにも書いていない。でも、わたしは、誰の手か知っています
# speaker: heroine
# emotion: worried
……知っている人の手、なんですか
# speaker: enemy
わたしに、筆の持ち方を教えた人です。三十年前の。もう、この仕事はしていません
# speaker: enemy
これは、わたしの手ではありません。だから、わたしが消していいのか、分からない
# speaker: enemy
残せば、像が傷みます。昔の接着剤は硬くなって、まわりの石を割ることがある。消すのが、正しいのです
# speaker: enemy
誰かに、消していい、と言ってもらえたら。手が動く気がします
* [「消していいと思います」 # option: gem_say_erase]
    # speaker: enemy
    ……ありがとう
    # speaker: narrator
    ヤヒヤは礼を言ったが、手帳を持つ手は、動かなかった。
    # speaker: enemy
    不思議です。言ってもらったのに、まだ動かない
* [「その人には、聞けないんですか」 # option: gem_ask_teacher]
    # speaker: enemy
    聞けば、あの人は、消せと言います。そういう人です
    # speaker: enemy
    だから、聞けない。あの人に言われて消したら、わたしは、何も決めていない
* [彼女の顔を見る # option: gem_look_at_her]
    # speaker: narrator
    {heroine_name}は、こちらの目を見て、小さくうなずいた。それから、ヤヒヤに向き直った。
-
# speaker: heroine
# emotion: serious
わたしは、消していいとは言えません。決めるのは、ヤヒヤさんだから
# speaker: heroine
でも……わたしなら、消す前に、誰の手だったか、書いておきたいです
# speaker: enemy
書いておく
# speaker: heroine
はい。消えても、誰かがここに手を置いたことは、残るように
# speaker: narrator
ヤヒヤは答えず、手帳の最後の頁を開いた。そこだけ、手ではなく、細長い木の船が描いてあった。
# speaker: enemy
この館に、1,224の部品で見つかった船があります。組み立て方は、どこにも残っていなかった
# speaker: enemy
修復長は、どうやって組み直したと思いますか
-> quiz(3) ->
# background: eg_bg_cairo_gem
{ quiz_correct:
    # speaker: enemy
    そうです。壁の絵と、昔の船の模型を見て、造り方を一から学んだ。手をつけたのは、そのあとです
- else:
    # speaker: enemy
    壁の絵と、昔の船の模型です。造り方を一から学んで、それから手をつけた
}
# speaker: enemy
前の人の仕事を、まず読む
# speaker: narrator
ヤヒヤは、自分に言うように、ゆっくりそう言った。
{
- battle_score == 3:
    # speaker: enemy
    決めました。消します。消す前に写真を撮って、記録に書く。誰の手だったか、あの人の名前も
    # speaker: heroine
    # emotion: smile
    名前も。……よかった
- battle_score == 2:
    # speaker: enemy
    消します。その前に、写真と記録を残す。あの人の名前も、書いておきます
- else:
    # speaker: enemy
    消します。……たぶん。写真と記録を残してから。あの人の名前も、書いておきます
}
# speaker: enemy
消すのは、やはり怖い。……怖いまま、やります
# speaker: narrator
# leave: enemy
ヤヒヤは手帳を胸のポケットにしまい、軽く頭を下げて、階段の脇の、係の人だけが通る扉へ消えていった。
# speaker: heroine
# emotion: smile
怖いまま、やるって。……ちょっと、かっこいいね
# speaker: narrator
階段を上りきると、大きなガラスの向こうに、ギザのピラミッドが並んで見えた。
{ cond("episode eg_cairo_main_great_sphinx"):
    # speaker: heroine
    # emotion: smile
    見て、スフィンクスのいた台地。ここから見ると、近いね
- else:
    # speaker: heroine
    # emotion: happy
    見て、ピラミッド。ここまで上った甲斐、あったね
}
# speaker: heroine
# emotion: serious
あのピラミッドも、誰かの手で積んだんだよね。名前の残ってない手で
-> END
