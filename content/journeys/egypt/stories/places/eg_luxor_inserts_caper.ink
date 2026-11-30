INCLUDE modules.ink
-> DONE

// 通し線「心臓のスカラベ」のルクソールの側（2026-11-30 に作り直した。REWRITE_20261130 8章「役は演じきる。笑いは話から出す」）。
// 人物・狙う物・筋の骨組みは eg_cairo_inserts_caper.ink の頭のコメント。

// 【3】ルクソールの宿、眠る前（夜。川に面したテラス）
// 時点：はじめはハトシェプストの推理クイズの直後に置いたが、クイズの静かな締めの余韻をつぶすので、宿の夜へ移した（2026-11-30）。
// 条件：ギザの場面（オットーがスカラベを抜く）を見た後だけ（行き来が自由なので、先にルクソールに来ても、盗む前に持っている順にならない）。
// カイロの宿のロビー（山場）を見た後は起きない（# until:）。
// 意図：ハリソンの初めての顔。オットーと、本気どうしでぶつかる。
// - オットーは、外国人の団体の添乗員に化けて、宿のテラスで団体の遅い夕食を見ている（エジプトのガイドに化けさせない）。
// - ハリソンは、西岸から最後の船で渡ってきて、川の側の石段からテラスに上がる。崖の谷あいの盗掘の穴に、おととい一人で下りて測った（蛇が大嫌いでも）。
// - 二人とも、スカラベを持ち主の国へ帰したい。違うのは帰し方。オットー：自分の手で、名刺を添えて。ハリソン：出た穴の記録と一緒に。
// - 本気の手：オットーは、テラスの三つ向こうの卓に、ギザの運び屋（薄い色のスーツの男）が座っていると、小声で教える。
//   ここでハリソンが騒げば、運び屋は逃げ、運んだ道筋は分からなくなる。ハリソンは動けない。オットーは団体を引き連れて、悠々と席を立つ。
//   旗を卓に残し、旗の柄の中に名刺「続きは、カイロで。皆さまの宿にて」。笑いは、本気の二人が本気だから動けない状況から出す。
// - 彼女の判断（選択）：オットーの行く先をハリソンに言う／言わない（フラグ eg_caper_covered_otto）／オットーに「どこから出たかを、この人に」と頼む（フラグ eg_caper_asked_otto。山場で、オットーがその頼みに答えている）。
// - 知識：心臓のスカラベの裏の字。カルナックの屋台で見ていれば彼女が言い、見ていなければハリソンが言う。
// 事実（心臓のスカラベ）は scenes/catalog.json に出典。崖の谷あいの穴は架空（実在の墓・場所とつなげない）。手口は書かない。
=== eg_luxor_caper_terrace ===
# scene: encounter
# title: 三つ向こうの卓
# at: hotel luxor_hotel
# priority: -1
# when: time night
# when: seen eg_cairo_caper_sphinx
# until: seen eg_cairo_caper_lobby
# person: eg_harrison
# person: eg_otto
# background: eg_bg_luxor_hotel
# speaker: narrator
部屋へ上がる前に、川に面したテラスを通った。向こう岸の崖が、月の明かりで、うっすら白い。
# speaker: narrator
テラスの奥で、外国人の団体が遅い夕食をとっていた。その横の柱に、小さな黄色い旗が立てかけてある。旗のそばの椅子に、麻の白い上着の男。胸に、白いカーネーション。
# speaker: heroine
# reaction: heroine,surprised,exclamation
……あの人。ギザの、写真屋さん
# speaker: narrator
男はこちらに気づくと、旗をほんの少しだけ傾けた。会釈の代わりだった。
# speaker: eg_otto
# cutin: name
これは、お嬢さん。オットー・ベルクでございます。今日は、添乗員を。お写真は、カイロのお宿へ、お届けしますので
# speaker: narrator
そのとき、川の側の石段を、誰かが一段飛ばしに上がってきた。
# speaker: narrator
つば広の帽子。袖をまくった革の上着。腰に、巻いた鞭。靴もズボンの膝も、西岸の砂で白い。
# speaker: eg_harrison
# unnamed
ベルク。最後の船で、追いついたぞ
# speaker: eg_otto
これは、オコーネルさま。橋を回れば、まだ車もございましたのに
# speaker: eg_harrison
# unnamed
橋は遠い。船は近い
# speaker: eg_harrison
# cutin: name
……ハリソン・オコーネル。測量をしている
# speaker: heroine
# reaction: heroine,surprised,question
ハリソン……オコーネル……。どこかで、聞いたような
# speaker: eg_harrison
よく言われる。誰に似てるのかは、誰も最後まで言わない
# speaker: eg_harrison
この男が、スカラベを持ってる。緑の石の、心臓のスカラベだ。崖の向こうの谷あいの、新しい穴から出た
# speaker: eg_harrison
おとといの夜、ぼくはその穴に下りて、測った。深さ四メートル二十。底に、壊された棺。……蛇が二匹いた
# speaker: heroine
# emotion: worried
蛇がいるのに、下りたんですか
# speaker: eg_harrison
大嫌いだ。だから、懐中電灯を蛇に向けたまま、片手で測った
# speaker: narrator
ハリソンは方眼紙を一枚、オットーの卓に広げた。穴の形の図の真ん中に、鉛筆で囲んだ楕円が一つ。
# speaker: eg_harrison
棺の胸の上の埃に、親指ほどの跡があった。心臓の上だ。……そいつは、そこにあった
{ cond("seen eg_luxor_karnak_scarab_stall"):
    # speaker: heroine
    # emotion: serious
    心臓のスカラベ。……カルナックの屋台で見ました。裏に字があるのが、心臓のスカラベだって
    # speaker: eg_harrison
    そうだ。裏の平らな所に、心臓への頼みごとが彫ってあることが多い。量られるときに、持ち主に不利なことを言うな、と。持ち主の名前が彫ってあることもある
- else:
    # speaker: eg_harrison
    心臓のスカラベは、死んだ人の心臓の上に置く石だ。裏の平らな所に、心臓への頼みごとが彫ってあることが多い。量られるときに、持ち主に不利なことを言うな、と。持ち主の名前が彫ってあることもある
    # speaker: heroine
    # emotion: surprised
    自分の心臓に、黙っててって頼むんですか
}
# speaker: eg_harrison
名前が読めれば、あの穴が誰の墓だったか分かる。分かれば、あの穴は守られる。分からなければ、ただの穴だ
# speaker: eg_otto
お志は、よく分かります。ですが、物は帰れば、それで分かるものです。わたくしは、わたくしの手で、名刺を添えて返します
# speaker: eg_harrison
どこから出たか分からない物は、帰っても、半分しか帰ってない
# speaker: eg_otto
半分でも、帰らないよりは。……それに、オコーネルさま。あなたに預ければ、あなたの名前で帰るでしょう
# speaker: narrator
ハリソンの口が、一度だけ閉じた。言い返す言葉を、選び損ねた顔だった。
# speaker: narrator
ハリソンの手が、オットーの手首に伸びた。オットーは逃げなかった。グラスを持ったまま、声だけを落とした。
# speaker: eg_otto
お声を、少し。……三つ向こうの卓を、ご覧になりませんよう。薄い色のスーツの方が、さっきから、こちらを見ておいでです
# speaker: narrator
{heroine_name}は、目だけを動かした。三つ向こうの卓に、ギザの柵のそばにいた、あのスーツの男が座っていた。黒い書類かばんを、膝の上に抱えて。
# speaker: heroine
# emotion: worried
……ギザの、運び屋さん
# speaker: eg_otto
あの方も、わたくしを探してここまで。ここでオコーネルさまが「盗掘」とお叫びになれば、あの方は今夜のうちに消えます。誰に頼まれて、どこを通って運んだのかと一緒に
# speaker: eg_otto
穴の記録には、それも要るのでしょう？
# speaker: narrator
ハリソンの手が、オットーの手首の上で止まった。放しもしない。つかみもしない。
# speaker: eg_harrison
……卑怯だぞ
# speaker: eg_otto
怪盗でございますので
# speaker: narrator
オットーは、空いた手で、団体の客たちに軽く手を挙げた。客たちが、ナプキンを置いて立ち上がる。
# speaker: eg_otto
皆さま、お部屋へ。明朝は、五時にこちらで
# speaker: narrator
二十人ほどの客が、椅子を引く音と一緒に、どっとこちらへ流れてきた。ハリソンの手と、オットーの手首の間を、人の肩が通っていく。
# speaker: narrator
{heroine_name}には、見えていた。白い上着が、客の流れの中で、階段のほうではなく、厨房へ続く細い戸口のほうへ曲がっていく。
* [Harrison, the kitchen door! # option: tell_harrison # translation: ハリソンさん、厨房の戸口！]
    # speaker: heroine
    # emotion: serious
    厨房の戸口です！　階段じゃない！
    # speaker: narrator
    ハリソンは客の間を抜けて、戸口まで三歩で行った。開けると、湯気と、皿を洗う音と、驚いた顔の料理人が二人。白い上着は、なかった。
    # speaker: narrator
    ハリソンは帽子のつばに指を当てて料理人に合図し、戸を閉めて戻ってきた。
* [Say nothing. # option: say_nothing # translation: 何も言わない。]
    # set: eg_caper_covered_otto
    # speaker: narrator
    {heroine_name}は、黙って戸口を目で追った。ハリソンが、その目の向きをちらりと見て、息を一つ吐いた。
    # speaker: eg_harrison
    ……厨房か。顔に書いてある。でも、今からじゃ間に合わない
* [Mr. Berg! Tell him where it came from! # option: ask_otto # translation: ベルクさん！　どこから出たか、この人に教えて！]
    # set: eg_caper_asked_otto
    # rel: trust +1
    # speaker: heroine
    # emotion: serious
    ベルクさん！　運び屋さんのことも、この人に教えてあげてください！　穴が、ただの穴になっちゃう！
    # speaker: narrator
    客の流れの中で、白い上着が一瞬だけ止まった。それから、また動きだした。
    # speaker: eg_otto
    考えておきましょう、お嬢さん。……カイロで
-
# speaker: narrator
客たちが去ったテラスは、急に広くなった。三つ向こうの卓も、空いていた。椅子が一つ、少しだけ後ろに引かれたままになっている。
# speaker: narrator
オットーの卓には、黄色い旗が、柱に立てかけたまま残っていた。ハリソンが旗を手に取ると、柄の先の栓が外れた。中は空洞で、丸めた名刺が一枚。
# speaker: heroine
# emotion: serious
「続きは、カイロで。皆さまの宿にて。——O.B.」
# speaker: eg_harrison
運び屋を、盾にしやがった
# speaker: narrator
ハリソンは旗を握ったまま、しばらく、向こう岸の白い崖を見ていた。
# speaker: eg_harrison
……盾にされて、ぼくは何もできなかった。あいつの言うとおりだったからだ
# speaker: heroine
# emotion: teasing
旗、持って帰るんですか
# speaker: eg_harrison
持って帰る。明日の朝五時に、ここで団体が待ってるかもしれないからな
-> END
