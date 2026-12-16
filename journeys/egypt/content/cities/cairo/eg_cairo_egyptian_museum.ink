INCLUDE modules.ink
-> DONE

// タハリールのエジプト考古学博物館の場所のファイル（「足だけの神さま」）。
// 2026-12-14 に、前の版の写真・声・推理クイズのデータに縛られずに、話を一から書き直した
//   （ユーザーの依頼「考古学博物館の場面を素材に縛られず書き直して」。AGENTS.md「文章と言語」の同じ日の判断）。前の版は git の履歴にある。
// 場面のID（eg_cairo_special_b_egyptian_museum）は前からの内部の名前のまま。この版に推理クイズBは置いていない。
// 流れ：案内（前庭。彼女がメジェドを見に来たと明かす。マリエットの墓の前で、日本語の音声ガイドを吹き込む老婦人が、車の音で録り直しを繰り返している）
//   → ファリーダ（日本の団体を四十年案内してきたガイド。館の日本語の音声ガイドを書いて吹き込んでいる。台本は、メジェドの29室の頁だけ白い）に、試しの聞き手を頼まれる
//   → 古い順に：中央の広間 → ナルメル王のパレット（第1問：ナマズとノミの読み方）→ ラーヘテプとネフェレト → カフラー王の座像（頭の後ろのホルス）
//     → クフ王の象牙の小像（第2問：頭の見つかり方。ホルス名「メジェドゥ」を、ここで聞かせておく）
//   → 2階の29室、アンクエフエンコンスの死者の書のメジェド。彼女が日本のメジェドを話し、ファリーダが挿絵を読む。
//     ファリーダは、前の晩にこっそり調べてきていた（第3問：17章の一節、第4問：星の名）
//   → 彼女が「メジェド」と「メジェドゥ」が同じ字だと気づく（古代の人が結びつけていたかは分からない）→ 29室の項目を、彼女の声で吹き込む。
// 地図に出るのはカイロの話を二つ終えた後（頭の # when:）。
// 場面の意図：
// - 彼女自身の「見たいもの」で動く回。メジェドは、日本でいちばん知られたエジプトの神かもしれないのに、エジプトではほとんど誰も知らない。
//   日本のメジェドは彼女のほうが詳しく、挿絵の読み方と昔の文はファリーダのほうが詳しい。
// - ファリーダの癖：二人しかいなくても「はい、皆さま」と始め、番号で数える。四十年、好きな物の話だけをしてきたので、メジェドの頁が書けない。
//   本当は前の晩に調べてきている（言い出すのは第3問の前）。四十年、案内の中で「メジェドゥ」と言いながら、二階の29室に上がったことがなかった。
// - 重ね（台詞で言い切らない）：17章は「その姿は見えない」と書くのに、三千年後、海の向こうでいちばん見られる神になった。
// - クイズは、ファリーダが自分の台本が伝わるかを確かめるために出す（伝わらなければ、台本を書き直す）。間違えても、誰も叱られない。
// - 展示が今もその部屋にあるかを確かめていない物がある。ユーザーの判断（2026-12-13「展示されているものとして扱う。」）で、あるものとして書く。
// - ラーヘテプとネフェレトの「光る目に驚いて逃げた」は、伝え話として言わせる（調べの館5）。
// - メジェドだけナイフを持っていない・赤い帯・化粧をした目は、旅の展示室の写真（JE 95658 の挿絵の左の端）に見える所。
// 事実の元：クイズの出典（cairo.data.json の sources）、展示の出典（同じファイルの catalogs の gallery/exhibits.json）、
//   調べ authoring/research/egypt-myth-20261213/（sites/cairo_museums_and_reading.md の館2・5・9・10・11、kawae-checks.md の K14 と4章）。
// ファリーダと、館の日本語の音声ガイドの吹き込みは、ゲームの架空【仮定】。

::: observation cairo_egyptian_museum
name: エジプト考古学博物館
description: タハリール広場に面した、赤い壁の博物館。前庭の池の脇に、この博物館を作ったマリエットの墓がある。
image_asset: eg_img_cairo_egyptian_museum
clues: eg_clue_cairo_museum_mariette_grave eg_obs_cairo_museum_facade eg_obs_cairo_museum_moved_out
:::


::: clue eg_clue_cairo_museum_mariette_grave
observation: cairo_egyptian_museum
kind: document
title: 前庭の墓
description: 博物館の前庭には、この博物館のもとを作ったフランス人、マリエットの墓がある。マリエットは、生涯をかけて集めた品々のそばに葬られることを望んだ。1902年に博物館が今の場所へ移ったとき、墓も前庭へ移された。
:::

::: clue eg_obs_cairo_museum_facade
observation: cairo_egyptian_museum
kind: hotspot
title: 赤い壁と入口のアーチ
description: この建物は、1895年の国際設計競技で選ばれた、フランスの建築家マルセル・ドゥルニョンの案で建てられた。博物館は、アッバース・ヒルミー2世が国を治めていた1902年に開館した。
:::

::: clue eg_obs_cairo_museum_moved_out
observation: cairo_egyptian_museum
kind: hotspot
title: 王のミイラたちが出ていった扉
description: 2021年4月3日の夜、王18人と女王4人のミイラが、この博物館から文明博物館へ移された。ミイラを乗せた金色の車22台が、王たちが国を治めた順に並んで、約5kmの道を走った。
:::

// ───── 旅の展示室の展示（2026-12-14）。写真は journey.data.json の tourism/catalog.json の assets、解説の出典は cairo.data.json の gallery/exhibits.json。
// 囲む所（# exhibit_focus:）の数は、写真の幅と高さを1とした割合。ナルメルの名の枠 0.40 0.07 0.115 0.085、サンダルを持つ従者 0.14 0.31 0.21 0.28、
// カフラー王の頭の後ろのハヤブサ 0.14 0.04 0.15 0.2、クフ王の小像の名の枠 0.635 0.69 0.06 0.155、メジェド 0.11 0.19 0.29 0.73。

::: exhibit eg_exhibit_cairo_museum_central_hall
name: 中央の広間
place: エジプト考古学博物館（タハリール）の1階
description: 1902年にタハリール広場に開いた博物館の、入口からまっすぐ奥へのびる広間です。両側の回廊には石の像や棺が並んでいます。奥の階段の上には、人の背の何倍もある、二人並んで座った大きな像があり、広間を見下ろしています。
description: 写真は、トリノのエジプト博物館の写真アーカイブにある古い絵葉書です。昔に撮られた写真なので、今は像の並べ方が違うかもしれません。
photo_note: 昔の絵葉書の写真です
image: eg_img_cairo_museum_central_hall
:::

::: exhibit eg_exhibit_cairo_museum_narmer
name: ナルメル王のパレット
place: エジプト考古学博物館（タハリール）の1階
description: 黒っぽい石の板で、両面に浮き彫りがあります。エジプト南部のヒエラコンポリスで見つかった、5000年ほど前の物です。1階の展示は時代の順に並んでいて、このパレットはその最初に置かれています。
description: いちばん上の、二つの牛の顔のあいだにある四角い枠の中に、ナマズとノミの絵があります。
description: 白い冠をかぶった王が、ひざまずく敵の髪をつかんで、棍棒を振り上げています。王ははだしで、後ろには、王のサンダルを持った小さな従者が立っています。これは戦いの場面ではなく、神殿での儀式の場面だという読み方もあります。
photo_note: 昔の絵葉書の写真です
image: eg_img_cairo_museum_narmer_palette
:::

::: exhibit eg_exhibit_cairo_museum_khafre
name: カフラー王の座像
place: エジプト考古学博物館（タハリール）の1階
description: ギザの三大ピラミッドのうち、二つ目のピラミッドを建てたカフラー王の像です。硬い黒っぽい石に、手の指や爪まで細かく彫ってあります。玉座の脚はライオンの形です。玉座の横には、南と北のエジプトを表す植物（ロータスとパピルス）を結び合わせた模様があります。
description: 頭の後ろで、ハヤブサの姿をしたホルス神が翼を広げ、王の頭を包んでいます。このハヤブサは、正面から見るとほとんど見えません。
description: ギザの、スフィンクスの近くにあるカフラー王の神殿のために作られた像です。見つけたのは、博物館の前庭に眠るマリエットです。
photo_note: 昔の絵葉書の写真です
image: eg_img_cairo_museum_khafre
:::

::: exhibit eg_exhibit_cairo_museum_khufu
name: クフ王の象牙の小像
place: エジプト考古学博物館（タハリール）の1階、32室
description: ギザの大ピラミッドを建てたクフ王の、高さ7cmほどの象牙の座像です。クフ王の立体の像で、ほぼ全体が残っているのは、これ一つだけです。
description: 1903年に、考古学者のペトリーが、アビドスの神殿の跡で見つけました。
description: 玉座の前の、膝の横にある小さな枠に、王のもう一つの名前（ホルス名）「メジェドゥ」が彫ってあります。神のメジェドの名前と、同じ字で書く名前です。ただ、古代の人がこの二つを結びつけていたかどうかは分かりません。
description: 多くの学者はクフ王の時代に作られた物だと考えていますが、ずっと後の第26王朝に作られた写しだとする学者もいます。
photo_note: 1903年の発掘報告書の図版です（実物の1.5倍の大きさで載っています）
image: eg_img_cairo_museum_khufu_ivory
:::

::: exhibit eg_exhibit_cairo_museum_medjed
name: アンクエフエンコンスの死者の書のメジェド
place: エジプト考古学博物館（タハリール）の2階、29室
description: アメン・ラー神に仕えた神官、アンクエフエンコンスの死者の書です。長さ159cmの巻物で、3000年ほど前（第21王朝）にテーベで作られました。
description: いちばん左にいる、目と足だけの神がメジェドです。ナイフを持つ悪霊たちの列の、いちばん最後の1体として描かれています。メジェドの右にいるのは、頭が二つあるハヤブサの悪霊と、トビの頭をした悪霊です。列の先には、さらに3柱の神と供え物の台があり、死者の魂（人の頭をした鳥）が手を挙げています。
description: メジェドの姿を描いた物は、知られている限り、世界に10ほどしかありません。色つきのメジェドが描かれた巻物は4本だけで、そのうち3本がこの博物館にあります。日本でメジェドが知られるようになったのは、2012年に東京と福岡で開かれた、大英博物館の古代エジプト展がきっかけです。
photo_note: 挿絵の左の端だけを写した写真です
image: eg_img_cairo_museum_medjed
:::

// 旅の図鑑の言葉（2026-12-16）。第4問の答え（星の組の名前）を言うので、答えの後の行だけで出す。
// 写真は、メジェドの名前が出てくるテーベの棺ではなく、アシュートの役人ナクトの棺（ヒルデスハイムの博物館）の星の表。

::: term eg_term_star_clock
name: 星の時計
alias: デカン
category: thing
line: 棺のふたの内側などに描かれた星の表。夜の時刻を告げる星の組（デカン）の名前が並ぶ。
image: eg_img_term_star_clock
photo_note: Djehouty さんが2018年に撮った写真です（Wikimedia Commons、CC BY-SA 4.0）。ドイツのヒルデスハイムの博物館にある、中王国の時代の役人ナクトの棺の星の表です
:::

// ───── 観光案内（頭の札のない普通の knot。場面が最初に呼ぶ）。前庭。
=== eg_cairo_egyptian_museum_guide ===
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
タハリール広場の車の音を背にして歩いていくと、赤い壁の大きな建物の前に出た。
# speaker: heroine
# emotion: happy
着いた……！　ねえ、この中にいるんだよ
# speaker: heroine
# emotion: smile
日本でいちばん有名な、エジプトの神さまが。……たぶんね
* [「ツタンカーメン？」と聞く # option: museum_guess_tut]
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_tutankhamun
    ざんねん。ツタンカーメンは王さまで、神さまじゃないよ
* [「ホルス？」と聞く # option: museum_guess_horus]
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_horus
    ホルスもこの博物館にいるけど、ちがうの。もっと、こう……白くて、まるいの
* [黙って、続きを待つ # option: museum_wait]
    # speaker: heroine
    # emotion: teasing
    ……当てる気、ないでしょ
-
# speaker: heroine
# reaction: heroine,teasing,music
# term: eg_term_medjed
答えは、メジェド。目が二つあって、体の下から足だけ出てる神さま
# speaker: heroine
# emotion: happy
2012年に、大英博物館の古代エジプト展が東京と福岡で開かれてね。そこで人気になったの
# speaker: heroine
# emotion: happy
それから、日本じゅうでメジェドを見かけるようになったんだよ。ぬいぐるみとか、ゲームとか
# speaker: heroine
でもね、日本の展覧会に来たのは、黒い線だけで描かれたメジェドだったの
# speaker: heroine
# emotion: smile
色のついたメジェドは、世界に四つしかないの。そのうち三つが、この博物館にいるんだって
# speaker: narrator
そういえば、このところ{heroine_name}は、手帳に何かを熱心に書きこんでいた。
# speaker: heroine
# reaction: heroine,shy,sweat
……調べすぎだって顔してる？　いいの。今日は、メジェドを見に来たんだから
# speaker: narrator
門をくぐると、前庭に細長い池があった。
# speaker: narrator
池の脇の庭には、学者たちの胸像がずらりと並んでいて、その真ん中に墓が一つある。
# speaker: narrator
# term: eg_term_scarf
墓の前では、頭にスカーフを巻いた年配の女性が、小さな録音機を口もとに当てていた。
# speaker: eg_farida
# unnamed
はい、皆さま。こちらが、エジプト考古学博物館でございます。正面の赤い——
# speaker: narrator
広場のほうで、トラックが長々とクラクションを鳴らした。
# speaker: eg_farida
# unnamed
……もう一度、最初から。はい、皆さま。こちらが、エジプト考古学博物館でございます。正面の赤い壁は——
# speaker: narrator
今度は、二台のバスが競うようにクラクションを鳴らした。
# speaker: narrator
女性は録音機を下ろし、空を見上げて大きく息を吐いた。
# speaker: heroine
# reaction: heroine,surprised,question
……今の、日本語だったよね？
# speaker: narrator
女性がこちらを振り向いた。
# speaker: eg_farida
# unnamed
あら。……日本の方でございますね
# speaker: eg_farida
# unnamed
お見苦しいところをお見せいたしました。ここは、カイロでいちばん車がよく怒る場所でございます
# speaker: heroine
# emotion: smile
録音してたんですか？
# speaker: eg_farida
# unnamed
この博物館の、日本語の音声ガイドを録っております
# speaker: eg_farida
# unnamed
案内の文をわたくしが書いて、わたくしが自分で吹き込んでいるのでございます
# speaker: eg_farida
# unnamed
# term: eg_term_tutankhamun
ツタンカーメンさまが、ギザの新しい博物館へお引っ越しになってから、日本のお客さまが、こちらへ来てくださらなくなりまして
# speaker: eg_farida
# unnamed
それで博物館が、日本語の音声ガイドを作ることにしたのでございます
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # emotion: smile
    ツタンカーメンなら、王家の谷で、お墓の入口の前まで行ってきました
    # speaker: eg_farida
    # unnamed
    まあ。ツタンカーメンさまご本人は、今もお墓でお休みでございますものね
    # speaker: eg_farida
    # unnamed
    ……お引っ越しなさったのは、お荷物だけでございます
}
# speaker: narrator
女性は、録音機を墓のほうへ向けた。
# speaker: eg_farida
# unnamed
# term: eg_term_mariette
入口の前に眠っておりますのが、この博物館を作ったマリエットでございます
# speaker: eg_farida
# unnamed
自分が集めた物のそばで眠りたい、と望んだそうでございます
# speaker: heroine
# emotion: surprised
博物館の庭に、お墓があるんだ……
# speaker: eg_farida
# unnamed
……録音は、いつもここまではうまくいくのでございます。その先で、必ずクラクションが鳴るのです
->->

// ───── 場面。ファリーダの音声ガイドを、古い順に試しに聞く。クイズは4つ（ファリーダが、自分の台本が伝わるかを確かめる）。
=== eg_cairo_special_b_egyptian_museum ===
# scene
# title: 足だけの神さま
# when: count cairo_stories >= 2
# person: eg_farida
# observe: cairo_egyptian_museum
-> eg_cairo_egyptian_museum_guide ->
# background: eg_bg_cairo_egyptian_museum
# speaker: eg_farida
# introduce: eg_farida
申し遅れました。ファリーダと申します。四十年間、日本の団体さまをご案内してまいりました
# speaker: eg_farida
最後にご案内した団体さまは、2019年の暮れでございました
# speaker: eg_farida
それから団体さまが来なくなって、わたくしも引退いたしました
# speaker: eg_farida
お二人に、お願いがございます。わたくしの音声ガイドを、試しに聞いていただけませんか
# speaker: eg_farida
ところどころで、問題をお出しいたします
# speaker: eg_farida
答えられなかったら、それはわたくしの案内が悪いということでございます。そこは書き直します
# speaker: heroine
# reaction: heroine,happy,sparkle
# term: eg_term_medjed
やります！　……あ、でも、わたしたち、二階の29室のメジェドを見に来たんです
# speaker: narrator
ファリーダの顔から、ガイドらしい笑顔がすっと消えた。
# speaker: eg_farida
……メジェド
# speaker: eg_farida
存じております
# speaker: eg_farida
団体さまをご案内していた最後の何年かは、日本のお客さまの三人に一人が、真っ先に「メジェド」とおっしゃいました
# speaker: eg_farida
# term: eg_term_tutankhamun
そのたびに、「二階の奥でございます」とだけ申し上げて、ツタンカーメンさまのほうへお連れしておりました
# speaker: narrator
ファリーダは手提げから、音声ガイドの台本らしい紙の束を出して、ぱらぱらとめくった。
# speaker: narrator
どの頁にも番号が振ってあって、案内の文が書いてある。
# speaker: narrator
その中に一枚だけ、何も書いていない頁があった。上に「29」とだけ書いてある。
# speaker: eg_farida
博物館からは、メジェドだけはどうしても入れてくれ、と言われております
# speaker: eg_farida
……四十年分の案内の言葉を探しましたが、あの方について話せることが、一つもないのでございます
# speaker: eg_farida
わたくしは、好きな物の話しかできないのでございます
# speaker: heroine
# emotion: smile
じゃあ、29室に着いたら、わたしが話します。メジェドのことなら、たぶんファリーダさんより詳しいです
# speaker: eg_farida
まあ。……では、メジェドは順路の最後にいたしましょう
# speaker: eg_farida
この館は、古い時代の物から順に見ていくのがいちばんでございます
# speaker: narrator
博物館の中はひんやりしていて、外の騒がしさが嘘のように静かだった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_central_hall
入口からまっすぐ奥へ、天井の高い広間がのびている。両側には、石の像と棺がすき間なく並んでいた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_central_hall
……すごい、ぎっしり。倉庫みたい
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_central_hall
倉庫で、よろしゅうございます。この館は、古い物が何でもしまってある、エジプトの屋根裏部屋のようなものでございますから
// ── 一番：ナルメル王のパレット（第1問）
# speaker: narrator
ファリーダは、入口の近くにある黒っぽい石の板の前で足を止めて、録音機を構えた。
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer
# term: eg_term_narmer
はい、皆さま。一番、ナルメル王のパレットでございます。今から五千年ほど前の物でございます
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
いちばん上の、二つの牛の顔のあいだに、四角い枠がございます
# speaker: eg_farida
# term: eg_term_catfish
その中に、ナマズとノミが描かれております
# speaker: heroine
# reaction: heroine,surprised,question
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
ナマズと……大工さんのノミ？　なんで？
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
そこで、問題でございます

::: quiz eg_cairo_egyptian_museum_narmer_name
difficulty: easy
question: パレットのいちばん上の四角い枠に、ナマズとノミの絵があります。この二つの絵で、何が書かれているのでしょう？
answer: 王が治めた川と、王が建てた神殿（描いてある物を、そのまま絵として読む）
answer: 王の名前「ナルメル」（ナマズの音「ナル」と、ノミの音「メル」をつなぐ）
answer: 王に捧げた供え物の一覧（魚と道具を、一つずつ並べて書いている）
correct: 2
hint: 絵を、物としてではなく、音として読んでみてください。
right: ナマズの「ナル」とノミの「メル」をつないで、王の名前「ナルメル」と書いています。絵の音を借りて名前を書く、当て字のような書き方です。四角い枠は、宮殿の正面をかたどったもの（セレク）です。のちの時代には、王の名前を楕円の輪（カルトゥーシュ）で囲むようになりますが、これはそれより前の書き方です。
wrong: 二つの絵は、物としてではなく、音として読みます。ナマズの「ナル」とノミの「メル」をつないで、王の名前「ナルメル」と書いているのです。四角い枠は宮殿の正面をかたどったもの（セレク）で、のちの時代の楕円の輪（カルトゥーシュ）より前の書き方です。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
    ご名答でございます。……わたくしの案内が、ちゃんと伝わりましたね
- else:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
    ……伝わりませんでしたか。では、ここは書き直しでございます
    # speaker: narrator
    ファリーダは、台本の一番の頁に、ボールペンで一行書き足した。
}
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
日本の皆さまには、「当て字でございます」と申し上げるのが、いちばんよく伝わりました
# speaker: heroine
# emotion: teasing
じゃあ、メジェドは何の当て字ですか？
# speaker: eg_farida
……それは、二階に着いてからでございます
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.14 0.31 0.21 0.28
王さまは、はだしでございます。後ろにいる小さな人が、王さまのサンダルを持っております
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.14 0.31 0.21 0.28
これは戦いの場面ではなく、神殿での儀式の場面だ、と読む学者もおります
# speaker: heroine
# reaction: heroine,teasing,music
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.14 0.31 0.21 0.28
五千年前から、サンダルを持つ係の人がいたんだ……。ちょっと、やってみたいかも
# speaker: eg_farida
四十年間、皆さまがここで笑うのは、いつもそのサンダル持ちの人でございました。王さまではなく
// ── 二番：ラーヘテプとネフェレト（展示の写真はない）
# speaker: narrator
次の部屋で、ファリーダは、並んで座った男女の像の前に立った。
# speaker: narrator
男は拳を胸に当てていて、女は静かに座っている。
# speaker: narrator
男の肌は日焼けしたような濃い色に、女の肌は白く塗られている。二人とも、目がきらりと光って見えた。
# speaker: eg_farida
# term: eg_term_rahotep
はい、皆さま。二番、ラーヘテプとネフェレトでございます
# speaker: eg_farida
ラーヘテプは王の息子で、ネフェレトはその奥さまでございます
# speaker: eg_farida
ネフェレトという名前は、「美しい人」という意味でございます
# speaker: eg_farida
目には、石英がはめこんでございます
# speaker: eg_farida
この像が見つかった日、掘っていた人たちは、明かりに光るこの目を見て、生きた人がいると思って逃げ出した
# speaker: eg_farida
——と、ガイドは代々、そうお話ししてまいりました
# speaker: heroine
# reaction: heroine,surprised,sweat
……その気持ち、分かる。今、ちょっと目が合ったもん
# speaker: heroine
# emotion: smile
でも、二人とも、同じ大きさで座ってるんだね
# speaker: eg_farida
ええ、奥さまも、旦那さまと同じ大きさでございます
# speaker: eg_farida
……うちの主人はわたくしより少し背が低くて、写真を撮るたびに、隣で背伸びをいたします
* [「並ぶなら、同じ大きさがいい」と言う # option: museum_same_size]
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……うん。わたしも、そう思う
    # speaker: eg_farida
    まあ。この像の前でそうおっしゃったお客さまは、四十年で初めてでございます
* [「背伸びする気持ちも分かる」と言う # option: museum_tiptoe]
    # speaker: heroine
    # emotion: teasing
    背伸びしたくなるんだ？　……じゃあ、わたしも負けずに背伸びしようかな
    # speaker: eg_farida
    それでは、お二人とも、どんどん高くなるばかりでございます
* [像の二人の目を、じっと見比べる # option: museum_eyes]
    # speaker: narrator
    見比べていると、隣で{heroine_name}も同じように身をかがめて、像の目をのぞいていた。
    # speaker: heroine
    # reaction: heroine,surprised,question
    ……奥さんのほうが、ちょっと笑ってない？
    # speaker: eg_farida
    四十年見てまいりましたが、そう見える日と、見えない日がございました
-
// ── 三番：カフラー王の座像
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_khafre
三つ目は、玉座に座った王の像だった。黒っぽい硬い石で、手の指の爪まで彫ってある。
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khafre
# term: eg_term_khafre
はい、皆さま。三番、カフラー王でございます。ギザの二つ目のピラミッドを建てた王さまでございます
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khafre
# term: eg_term_mariette
この像を見つけたのは、前庭に眠っているマリエットでございます
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khafre
正面からご覧になるだけでは、まず気づかない物がございます。……どうぞ、後ろへお回りくださいませ
# speaker: narrator
{heroine_name}が、小走りで像の横へ回った。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khafre # exhibit_focus: 0.14 0.04 0.15 0.2
いた！　頭の後ろで、鳥が羽を広げてる！
# speaker: eg_farida
# term: eg_term_horus
# exhibit: eg_exhibit_cairo_museum_khafre # exhibit_focus: 0.14 0.04 0.15 0.2
# term: eg_term_falcon
ハヤブサの姿をした、ホルス神でございます。王の頭を、後ろから翼で包んでおられるのです
# speaker: heroine
# emotion: smile
# exhibit: eg_exhibit_cairo_museum_khafre # exhibit_focus: 0.14 0.04 0.15 0.2
前からは見えない所で、ずっと守ってるんだ
// ── 四番：クフ王の象牙の小像（第2問。ホルス名「メジェドゥ」を聞かせておく）
# speaker: narrator
ファリーダは、小さなガラスの箱の前で腰をかがめた。
# speaker: narrator
中にあったのは、親指ほどの大きさの、象牙でできた座像だった。
# speaker: heroine
# reaction: heroine,surprised,question
……ちっちゃい。これも、王さま？
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu
# term: eg_term_khufu
はい、皆さま。四番、クフ王でございます。ギザでいちばん大きなピラミッドを建てた王さまでございます
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khufu
えっ、あの大ピラミッドを建てた王さま？　この、手のひらにのるくらいの人が？
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu
高さは7センチほどでございます
# speaker: eg_farida
クフ王の像で、ほとんど全部が残っているのは、世界でこれ一つだけでございます
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
玉座の、膝の横をご覧くださいませ。小さな枠の中に、王のもう一つの名前が彫ってございます
# speaker: eg_farida
ホルス名といって、「メジェドゥ」と読みます
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
メジェ……
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu
それから、この像の頭について、問題がございます

::: quiz eg_cairo_egyptian_museum_khufu_head
difficulty: medium
question: 1903年にアビドスの神殿の跡で掘り出されたとき、この小さな像の頭は、体から折れてなくなっていました。頭は、どうやって見つかったのでしょう？
answer: 掘っていた人たちが、ほかの仕事を止めて、3週間のあいだ土をふるい続けた
answer: 何十年もたってから、ヨーロッパの古物商の店先で見つかった
answer: 結局見つからず、今ついている頭は、写真をもとに作り直した物
correct: 1
hint: 発掘したペトリーは、ほかの仕事よりも、この小さな頭を探すことを選びました。
right: ペトリーの報告書によると、頭は掘り出すときの事故で体から折れて、土の中に消えてしまいました。3週間ふるい続けて、やっと見つかったそうです。玉座の前に王のホルス名が彫ってあるので、誰の像かは確かです。大ピラミッドを建てた王の像で、ほぼ全部が残っている立体の像は、これ一つだけです。
wrong: 頭は、土の中に消えていました。ペトリーたちが3週間、土をふるい続けて、やっと見つけたのです。今ついている頭は、そのとき見つかった本物です。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_khufu
    ご名答。……三週間、土の山の前でふるいを振り続けた人がいたから、この王さまには、お顔があるのでございます
- else:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_khufu
    答えは、三週間ふるいを振り続けた、でございます
    # speaker: eg_farida
    ……わたくしの台本、ここはもう少し劇的に書き直しましょう
}
# speaker: heroine
# emotion: smile
# exhibit: eg_exhibit_cairo_museum_khufu
三週間かあ……。わたしなら、三日であきらめてるかも
# speaker: eg_farida
わたくしは、三分でございます
// ── 二階、29室：メジェド（第3問・第4問）
# speaker: narrator
二階へ上がる階段で、ファリーダの足が少しずつ遅くなった。
# speaker: eg_farida
……実を申しますと、29番の部屋に入るのは、初めてでございます
# speaker: heroine
# reaction: heroine,surprised,question
四十年もガイドをしてて？
# speaker: eg_farida
団体さまの見学の時間は、九十分でございました
# speaker: eg_farida
一階の古い王さまたちと、二階のツタンカーメンさまで、ちょうど九十分になります
# speaker: eg_farida
それで、29番の部屋まで足をのばしたことは、一度もございません
# speaker: narrator
二階の廊下の奥にある、29の札がかかった部屋は、ほかの部屋よりずっと静かだった。
# speaker: narrator
壁ぎわに細長いガラスのケースがいくつも並んでいて、その中に、茶色く変色した巻物が長く広げてある。
# speaker: narrator
{heroine_name}はケースを一つずつのぞきこんでいき、いちばん奥のケースの前でぴたりと止まった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_medjed
そして、口を開けたまま、しばらく何も言わなかった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
……いた。いた！　メジェド！　ちゃんと色がついてる……！
# speaker: heroine
# emotion: happy
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
見て。赤い帯を、きゅっと結んでる……！　目のふちも、お化粧してるみたい
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
色のついたメジェドは、写真でしか見たことなかったの
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
……この方が。日本のお客さまの三人に一人が探していた、メジェドでございますか
# speaker: narrator
ファリーダはガラスに顔を寄せ、眼鏡を額に上げて、巻物を右から順に目でたどった。
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
# term: eg_term_book_of_dead
この死者の書の持ち主は、アンクエフエンコンス
# speaker: eg_farida
# term: eg_term_amun
# term: eg_term_ra
アメン・ラー神に仕えた神官でございますね。三千年ほど前の物です
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
右の端で、亡くなった方の魂が——人の頭をした鳥が、供え物の台の前で手を挙げております
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
その後ろに、神さまが三柱。それから、ナイフを持った悪霊が三体……
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
トビの頭をした悪霊。頭が二つあるハヤブサ。そして、いちばん後ろにいるのが
# speaker: heroine
# reaction: heroine,teasing,music
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
メジェド！　……あれ、メジェドだけ、ナイフを持ってない。手がないから？
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
悪霊の列のいちばん後ろで、しかも手ぶら。……それで日本では人気者なのでございますか
# speaker: heroine
# emotion: smile
それもあるかな。かわいいでしょ？
# speaker: eg_farida
悪霊でございますよ
# speaker: heroine
# emotion: teasing
悪霊でも、かわいいものはかわいいんです
# speaker: eg_farida
……では、この方は、何をなさる神さまなのでございますか
# speaker: heroine
# reaction: heroine,shy,sweat
それは……日本でも、みんなよく分かってないんです
# speaker: narrator
ファリーダは少し黙ってから、手提げの奥から、四つに折った紙を一枚取り出した。
# speaker: narrator
表にも裏にも、細かい字がびっしり書いてある。
# speaker: heroine
# reaction: heroine,surprised,question
それ、なんですか？
# speaker: eg_farida
……昨夜、少し調べてまいりました
# speaker: heroine
# reaction: heroine,teasing_big,music
少し？　裏までびっしり書いてあるのに！
# speaker: eg_farida
台本の、何も書いていない頁が気になっただけでございます。……あの方が気になったわけではございません
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
問題でございます。死者の書の17章に、この方のことが書いてございます

::: quiz eg_cairo_egyptian_museum_medjed_unseen
difficulty: medium
question: ファリーダが調べてきた紙に、死者の書の17章の一節が写してあります。17章は、メジェドのことをどう書いているでしょう？
answer: 「布をかぶり、目だけを外にのぞかせている」
answer: 「目で射るが、その姿は見えない」
answer: 「口を持たず、オシリスの家の戸口で、黙って立っている」
correct: 2
hint: この神を描くことになった絵描きの、困った顔を思い浮かべてみてください。
right: 17章には、メジェドについて「目で射るが、その姿は見えない。口の炎で天をめぐり、ナイルの増水を告げるが、その姿は見えない」と書いてあります。布をかぶっているとも、口がないとも書いていません。見えないはずの神を描くために、頭のない円すいの体に目と足だけを付けたのだ、と考える学者もいます。
wrong: 17章には、メジェドについて「目で射るが、その姿は見えない」と書いてあります。布をかぶっているとも、口がないとも書いていません。布をかぶっている、口がない、というのは、あの絵の姿を見た人たちが考えたことです。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
    ご名答でございます。……「その姿は見えない」と書いてございます
- else:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
    「目で射るが、その姿は見えない」。そう書いてございます
}
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
見えないって書いてあるのに、こんなにはっきり描かれちゃってる……！
# speaker: heroine
# emotion: smile
描いた人、困っただろうね。見えない神さまを、どう描けばいいの、って
# speaker: eg_farida
だから頭がなくて、目と足だけを描いたのだ、と考える学者もおります。……と、この紙には書いてございます
# speaker: heroine
# emotion: happy
それなのに、三千年たったら、海の向こうの日本で、いちばんよく見られてるエジプトの神さまになっちゃった
# speaker: heroine
# emotion: happy
見えないはずなのにね
# speaker: narrator
ファリーダがふっと息をもらし、口もとを押さえて肩を震わせた。
# speaker: narrator
笑っているのだと分かるまで、少しかかった。
# speaker: eg_farida
……失礼いたしました。ガイドが案内の途中で笑うものではない、と四十年間思ってまいりましたのに
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
# local_word: eg_cairo_word_medjed
紙によりますと、「メジェド」という名前を、「打つ者」などと訳す人がいるそうでございます
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_medjed
メジェド……
# speaker: narrator
{heroine_name}は、ガラスの上に目を落としたまま、ふと動きを止めた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
# local_word: eg_cairo_word_medjedu
……メジェドゥ！　さっきのちっちゃいクフ王の、膝の横に彫ってあった名前！
# speaker: narrator
ファリーダは台本の四番の頁を開いて、一行を指でなぞった。それから、調べてきた紙を裏返した。
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
……同じ字で書いてございます
# speaker: eg_farida
四十年間、毎日のように、団体さまの前で「メジェドゥ」と申してまいりました
# speaker: eg_farida
……それなのに、一度も29番の部屋まで足をのばさなかったのでございます
# speaker: heroine
# reaction: heroine,happy,sparkle
じゃあ、大ピラミッドの王さまと、足だけの神さまは、同じ名前なんだ！
# speaker: eg_farida
いいえ。言えるのは、同じ字で書く、というところまででございます
# speaker: eg_farida
昔の人が二つを結びつけていたかどうかは、分かりません。紙にも、そう書いてございます
# speaker: heroine
# reaction: heroine,exasperated,sweat
えー……。じゃあ、音声ガイドで「同じ名前」って言っちゃだめ？
# speaker: eg_farida
「同じ字でございます」とまでは申せます
# speaker: eg_farida
その先は、聞いた方が一階と二階を行ったり来たりして、ご自分で決めればよいのでございます
# speaker: heroine
# emotion: smile
……それ、いいかも。聞いたら、行ったり来たりしたくなるね
# speaker: eg_farida
紙の裏のいちばん最後に、もう一つ写してきたことがございます。……これが最後の問題でございます

::: quiz eg_cairo_egyptian_museum_medjed_star
difficulty: hard
question: 「メジェド」という名前がいちばん古く出てくるのは、死者の書より前の、中王国の時代の棺です。そこでは、何の名前として出てくるでしょう？
answer: ピラミッドを建てた職人たちの、組の名前
answer: 夜の時刻を告げる、星の組の名前
answer: ナイルの増水を測る、目盛りの名前
correct: 2
hint: 棺に描かれた表の中に出てきます。夜、棺に横たわった人の上に広がっているものです。
right: 中王国の時代の、テーベの棺に描かれた星の表に、「メジェド」が出てきます。デカン（夜の時刻を告げる星の組）の名前の一つです。のちに、その星の組の名前はシェセムに変わりました。
wrong: 中王国の時代の棺に描かれた星の表に、デカン（夜の時刻を告げる星の組）の名前の一つとして「メジェド」が出てきます。のちに、その星の組の名前はシェセムに変わりました。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    # term: eg_term_star_clock
    星……！　メジェドって、最初は星の名前だったんだ
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    # term: eg_term_star_clock
    星の名前……？　メジェドが？
}
# speaker: eg_farida
夜の時刻を告げる星の組でございます。……昼のあいだは見えません
# speaker: heroine
# emotion: smile
見えないのに、いつもそこにいるんだ。……やっぱり、メジェドだね
// ── 29番の頁を、彼女の声で吹き込む
# speaker: narrator
ファリーダは台本の「29」の頁を開いて、録音機と一緒に{heroine_name}へ差し出した。
# speaker: eg_farida
お願いがございます。この頁は、あなたのお声で吹き込んでいただけませんか
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わ、わたしが！？
# speaker: eg_farida
わたくしは、好きな物の話しかできません。あの方を好きなのは、わたくしではなく、あなたでございますから
# speaker: heroine
# reaction: heroine,shy,sweat
でも、ちゃんとした音声ガイドに、素人の声が混ざったら……
# speaker: eg_farida
四十年間、団体さまの中でいちばん人を集めたのは、ガイドではございませんでした
# speaker: eg_farida
何かが心から好きなお客さまの周りに、人が集まったのでございます
# speaker: narrator
{heroine_name}は、録音機を両手で持ったまま、こちらを見た。
* [「いちばん後ろで聞いてる」と言う # option: museum_listen]
    # speaker: heroine
    # emotion: smile
    ……うん。じゃあ、聞いてて。いちばん後ろのお客さんとして
* [「最初の一言だけ、一緒に考えよう」と言う # option: museum_first_line]
    # speaker: heroine
    # emotion: happy
    最初の一言……。ファリーダさんみたいに、「はい、皆さま」から始めようかな
    # speaker: eg_farida
    それは、わたくしの決まり文句でございます
* [黙って、親指を立てる # option: museum_thumbs_up]
    # speaker: heroine
    # reaction: heroine,teasing,music
    ……それ、ずるい。断れなくなるでしょ
-
# speaker: heroine
怖いけど……やってみたい
# speaker: narrator
{heroine_name}が録音機のボタンを押すと、小さな赤い明かりが点いた。
# speaker: heroine
29番、メジェドです。足だけの……ふふっ
# speaker: narrator
{heroine_name}は自分で言って、自分で噴き出してしまった。赤い明かりが消えた。
# speaker: heroine
# reaction: heroine,shy,sweat
……ごめんなさい。「足だけ」って声に出したら、笑っちゃって
# speaker: eg_farida
わたくしも一番のパレットを録るとき、最初の二十回は「ナマズ」で笑ってしまいました
# speaker: narrator
二度目は、廊下を通りかかった学校の子どもたちが、ガラスケースの前にわっと集まってきて、録り直しになった。
# speaker: narrator
三度目は、部屋が静かになるのを待ってから、{heroine_name}はもう一度ボタンを押した。
# speaker: narrator
# letter: note
29番、メジェド。
# letter: note
ナイフを持った悪霊たちの、いちばん後ろについてくる、手ぶらで足だけの神さまです。
# letter: note
死者の書には、この神さまのことが「目で射るが、その姿は見えない」と書いてあります。
# letter: note
その見えないはずの神さまが、三千年たって、海の向こうの日本で、いちばんよく見られるエジプトの神さまになりました。
# letter: note
メジェドという名前は、一階にあるクフ王の小さな像に彫られた名前「メジェドゥ」と、同じ字で書きます。
# letter: note
昔の人がこの二つを結びつけていたかは、分かりません。どうぞ一階と二階を行ったり来たりして、ご自分で決めてください。
# speaker: narrator
録音機の赤い明かりが消えると、部屋がしんと静まった。
# speaker: eg_farida
……もう一度、聞かせていただいてもよろしいですか？
# speaker: narrator
ファリーダは録音機を耳に当てて、目を閉じた。聞き終えると、台本の「29」の頁に、何かを書きつけた。
# speaker: eg_farida
わたくしの台本で、いちばん長い項目になりました。わたくしは一言も書いておりませんのに
{
- quiz_score == 4:
    # speaker: eg_farida
    問題は、四つともご名答でございました。……わたくしの台本は、合格でございますね
- quiz_score == 3:
    # speaker: eg_farida
    問題は、四つのうち三つがご名答でございました。伝わらなかった一つは、今夜書き直します
- quiz_score == 2:
    # speaker: eg_farida
    問題は、二つがご名答でございました。……伝わらなかった所は、今夜書き直します
- else:
    # speaker: eg_farida
    わたくしの案内は、ほとんど伝わりませんでしたね。……今夜は台本の書き直しで、眠れそうにございません
}
# speaker: narrator
ファリーダは、頁の隅にボールペンで小さな絵を描いた。丸い頭に、細い足が二本ついている。
# speaker: heroine
# reaction: heroine,surprised,question
……それ、ナマズ？
# speaker: eg_farida
メジェドでございます
# speaker: narrator
{heroine_name}はボールペンを借りて、その隣にもう一つ描き足した。
# speaker: narrator
まるくて白い体に、赤い帯。お化粧をした目が二つに、まっすぐな足が二本。
# speaker: eg_farida
……ご名答でございます
# speaker: eg_farida
明日から、わたくしの順路の最後は、二階の29番でございます。……音声ガイドの順路のことでございますが
# speaker: eg_farida
日本の方が音声ガイドで日本語を選んで、最後まで聞いてくだされば……あなたのお声が、ここで待っております
# speaker: narrator
ファリーダは、一階の残りを吹き込みに行くと言って、録音機を構えたまま階段を下りていった。
# speaker: eg_farida
はい、皆さま。五番——
# speaker: narrator
階段の下から、また録り直している声が聞こえてきた。
# speaker: heroine
# reaction: heroine,shy,sweat
……ねえ。さっきの録音、変じゃなかった？
* [「よかったよ」と言う # option: museum_it_was_good]
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……ほんとに？　ふふ。じゃあ、信じる
* [「『足だけ』で笑ったところも、録っておけばよかった」と言う # option: museum_tease_take]
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    あれは、ファリーダさんに消してもらったの。……もう、どこにもないからね
* [「次は、全部の項目を録ったら？」と言う # option: museum_all_items]
    # speaker: heroine
    # emotion: teasing
    全部は無理だよ。わたしの担当は、メジェドのところだけ
-
# speaker: heroine
# reaction: heroine,teasing,music
帰る前に、もう一回だけ一階に行ってもいい？　ちっちゃいクフ王に、メジェドに会えたよって報告したいの
# speaker: heroine
ファリーダさんが言ってたみたいに、行ったり来たりしてみたいんだ
-> observe ->
-> END
