INCLUDE modules.ink
-> DONE

// 通し線「心臓のスカラベ」のルクソールの側（2026-11-30 に作り直した。REWRITE_20261130 8章「役は演じきる。笑いは話から出す」）。
// 人物・狙う物・筋の骨組みは eg_cairo_inserts_caper.ink の頭のコメント。

// 【3】ハトシェプスト女王葬祭殿（本筋の推理クイズの後。長い坂の途中）
// 時点：王家の谷ではエドマンドの場面と同じ訪問になるので、ここに置いた。前はワーエルとヌールの親子（普通の人）の推理クイズ。
// 意図：ハリソンの初めての顔（ギザを見ていなければ、オットーの初めての顔でもある）。
// - オットーは、外国人の団体の添乗員に化けて、小さな旗を持っている（変装は外国人の団体の係。エジプトのガイドに化けさせない）。
// - ハリソンは崖の側から下りてきて、坂の真ん中でオットーを追いつめる。二人とも、スカラベを持ち主の国へ帰したい。違うのは帰し方。
//   オットー：自分の名刺を添えて、劇的に。どこから出たかは「帰れば分かる」。
//   ハリソン：出た穴の記録と一緒に。どこから出たか分からない物は、半分しか帰っていない。穴の底の、棺の胸の上の跡（心臓のスカラベの置き場所）。
// - 本気どうしの手：オットーは、ハリソンが蛇を嫌うのを知っていて、絹のスカーフを坂に落とす。ハリソンは一拍だけ固まり（逃げない）、鞭で旗を奪う。
//   オットーは団体の中に消え、旗の柄の中から名刺が出る。「続きは、カイロで。皆さまの宿にて」。オットーは、ここで奪われる物まで用意していた。
// - 彼女の判断（選択）：オットーが動いた先をハリソンに言う／言わない（フラグ eg_caper_covered_otto）／オットーに「どこから出たかを、この人に」と頼む。
// - 知識：心臓のスカラベの裏の字。カルナックの屋台で見ていれば彼女が言い、見ていなければハリソンが言う（山場で彼女が偽物を見抜く元になる）。
// 事実（心臓のスカラベ）は scenes/catalog.json に出典。崖の谷あいの穴は架空（実在の墓・場所とつなげない）。手口は書かない。
=== eg_luxor_caper_terrace ===
# scene: encounter
# title: 旗とスカーフ
# at: visit luxor_hatshepsut
# priority: +2
# when: battle eg_luxor_special_c_hatshepsut
# person: eg_harrison
# person: eg_otto
# background: eg_bg_luxor_hatshepsut
# bgm: eg_expeditionary
# speaker: narrator
ヌールの最後の問いを、二人ともまだ口の中で転がしていた。
# speaker: narrator
長い坂を下りはじめると、下から外国人の団体が上ってきた。先頭の男が、小さな黄色い旗を高く掲げている。麻の白い上着に、白いカーネーション。
{ cond("seen eg_cairo_caper_sphinx"):
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    ……あの人。ギザの、写真屋さん
    # speaker: narrator
    旗の男は、こちらに気づいて、旗をほんの少しだけ傾けた。会釈の代わりだった。
- else:
    # speaker: narrator
    すれ違うとき、旗の男は{heroine_name}に、旗をほんの少しだけ傾けた。会釈の代わりだった。
}
# speaker: narrator
そのとき、坂の横の崖の側から、砂まみれの男が一人、斜面を滑るように下りてきた。
# speaker: narrator
つば広の帽子。袖をまくった革の上着。腰に、巻いた鞭。坂の手すりを片手で越えて、旗の男の前に立つ。
# speaker: eg_harrison
# unnamed
ベルク。そこまでだ
# speaker: eg_otto
# unnamed
これは、オコーネルさま。崖から下りてこられるとは。入口からおいでになれば、券もお持ちでしょうに
# speaker: eg_harrison
# unnamed
券なら持ってる。近道をしただけだ
# speaker: narrator
団体の客たちは、何かの催しだと思ったのか、二人をよけて、坂を上っていく。
# speaker: eg_otto
# cutin: name
失礼。オットー・ベルクと申します。今日は添乗員を。……お嬢さん、こちらは冒険家の
# speaker: eg_harrison
# cutin: name
ハリソン・オコーネル。測量をしている
# speaker: heroine
# reaction: heroine,surprised,question
ハリソン……オコーネル……。どこかで、聞いたような
# speaker: eg_harrison
よく言われる。誰に似てるのかは、誰も最後まで言わない
# speaker: eg_harrison
……この男が、スカラベを持ってる。緑の石の、心臓のスカラベだ。崖の向こうの谷あいの、新しい穴から出た
# speaker: eg_harrison
おとといの夜、ぼくはその穴に下りて、測った。深さ四メートル二十。底に、壊された棺。……蛇が二匹いた
# speaker: heroine
# emotion: worried
蛇がいるのに、下りたんですか
# speaker: eg_harrison
大嫌いだ。だから、懐中電灯を蛇に向けたまま、片手で測った
# speaker: narrator
ハリソンは方眼紙を一枚、旗の男の鼻先に突きつけた。穴の形の図の真ん中に、鉛筆で囲んだ楕円が一つ。
# speaker: eg_harrison
棺の胸の上の埃に、親指ほどの跡があった。心臓の上だ。……そいつは、そこにあった
{ cond("seen eg_luxor_karnak_scarab_stall"):
    # speaker: heroine
    # emotion: serious
    心臓のスカラベ。……カルナックの屋台で見ました。裏に字が彫ってあるのが、心臓のスカラベだって
    # speaker: eg_harrison
    そうだ。裏の平らな所に、心臓への頼みごとが彫ってある。量られるときに、持ち主に不利なことを言うな、と。持ち主の名前が彫ってあることもある
- else:
    # speaker: eg_harrison
    心臓のスカラベは、死んだ人の心臓の上に置く石だ。裏の平らな所に、心臓への頼みごとが彫ってある。量られるときに、持ち主に不利なことを言うな、と。持ち主の名前が彫ってあることもある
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
旗の男は、首の絹のスカーフを、するりとほどいた。細長い、灰色のまだらの絹。それを、坂の敷石の上に、ふわりと落とす。
# speaker: narrator
スカーフは風を受けて、敷石の上を、くねるように滑った。
# speaker: eg_harrison
……っ
# speaker: narrator
ハリソンが、一拍だけ固まった。その一拍で、旗の男は、団体の客の列の中へ一歩入った。
# speaker: narrator
{heroine_name}には、見えていた。旗が、列の右の端から、下へ向かって離れていく。
* [Harrison, he's going down on the right! # option: tell_harrison # translation: ハリソンさん、右の端から下へ！]
    # speaker: heroine
    # emotion: serious
    右です！　列の右の端から、下へ！
    # speaker: narrator
    ハリソンは固まった足を引きはがすように踏み出し、腰の鞭をほどいた。
* [Say nothing. # option: say_nothing # translation: 何も言わない。]
    # set: eg_caper_covered_otto
    # speaker: narrator
    {heroine_name}は、黙って旗を目で追った。ハリソンが、その目の向きをちらりと見て、舌打ちを一つした。
    # speaker: eg_harrison
    ……右か。顔に書いてある
    # speaker: narrator
    ハリソンは、腰の鞭をほどいた。
* [Mr. Berg! Tell him where it came from! # option: ask_otto # translation: ベルクさん！　どこから出たか、この人に教えて！]
    # rel: trust +1
    # speaker: heroine
    # emotion: serious
    ベルクさん！　名前を、この人に読ませてあげてください！　穴が、ただの穴になっちゃう！
    # speaker: narrator
    列の中で、旗が一瞬だけ止まった。それから、また動きだした。
    # speaker: eg_otto
    考えておきましょう、お嬢さん。……カイロで
    # speaker: narrator
    その一瞬で、ハリソンは腰の鞭をほどいていた。
-
# se: cloth_flap
# speaker: narrator
鞭が空を切る音がした。鞭の先が、列の頭の上の黄色い旗に巻きつき、旗は柄ごと、ハリソンの手の中へ飛んできた。
# speaker: narrator
列の中に、白い上着は、もうなかった。団体の客は、何事もなかったように、旗のないまま坂を上っていく。
# speaker: eg_harrison
……くそ。旗だけか
# speaker: narrator
ハリソンが旗の柄を握ると、柄の先の栓が外れた。中は空洞で、丸めた名刺が一枚、入っていた。
# speaker: heroine
# emotion: serious
「続きは、カイロで。皆さまの宿にて。——O.B.」
# speaker: narrator
ハリソンは名刺を見て、旗を見て、それから坂の敷石の上のスカーフを見た。スカーフは、まだ風に、少しだけくねっていた。
# speaker: eg_harrison
奪われる物まで、用意してやがった
# speaker: heroine
# emotion: teasing
スカーフ、拾わないんですか
# speaker: eg_harrison
拾わない。……分かってる、あれは絹だ。分かってるが、拾わない
-> END
