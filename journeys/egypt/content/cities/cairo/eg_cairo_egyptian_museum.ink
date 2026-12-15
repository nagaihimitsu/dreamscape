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
description: タハリール広場の赤い博物館。前庭の池の脇に、館を作ったマリエットの墓がある。
image_asset: eg_img_cairo_egyptian_museum
clues: eg_clue_cairo_museum_mariette_grave eg_obs_cairo_museum_facade eg_obs_cairo_museum_moved_out
:::


::: clue eg_clue_cairo_museum_mariette_grave
observation: cairo_egyptian_museum
kind: document
title: 前庭の墓
description: 博物館の前庭に、博物館のもとを作ったフランス人マリエットの墓がある。生涯をかけて集めた品々のそばに葬られることを望み、1902年に博物館が今の場所へ移ったとき、墓も庭へ移された。
:::

::: clue eg_obs_cairo_museum_facade
observation: cairo_egyptian_museum
kind: hotspot
title: 赤い壁と入口のアーチ
description: 1895年の国際設計競技で、フランスの建築家マルセル・ドゥルニョンの案が選ばれた。館はアッバース・ヒルミー2世のもとで、1902年に開いた。
:::

::: clue eg_obs_cairo_museum_moved_out
observation: cairo_egyptian_museum
kind: hotspot
title: 王たちが出ていった扉
description: 2021年4月3日の夜、王18人と女王4人のミイラが、この館から文明博物館へ移った。金色の車22台が、王の治めた順に並んで、約5kmを走った。
:::

// ───── 旅の展示室の展示（2026-12-14）。写真は journey.data.json の tourism/catalog.json の assets、解説の出典は cairo.data.json の gallery/exhibits.json。
// 囲む所（# exhibit_focus:）の数は、写真の幅と高さを1とした割合。ナルメルの名の枠 0.40 0.07 0.115 0.085、サンダルを持つ従者 0.14 0.31 0.21 0.28、
// カフラー王の頭の後ろのハヤブサ 0.14 0.04 0.15 0.2、クフ王の小像の名の枠 0.635 0.69 0.06 0.155、メジェド 0.11 0.19 0.29 0.73。

::: exhibit eg_exhibit_cairo_museum_central_hall
name: 中央の広間
place: エジプト考古学博物館（タハリール）の1階
description: 1902年にタハリール広場に開いた館の、入口からまっすぐ奥へのびる広間です。両側の回廊に石の像や棺が並び、奥の階段の上から、人の背の何倍もある二人の座像が広間を見下ろしています。
description: 写真は、トリノのエジプト博物館の写真アーカイブにある古い絵葉書です。撮られたのは昔なので、像の並べ方が今も同じとは限りません。
photo_note: 昔の絵葉書の写真です
image: eg_img_cairo_museum_central_hall
:::

::: exhibit eg_exhibit_cairo_museum_narmer
name: ナルメル王のパレット
place: エジプト考古学博物館（タハリール）の1階
description: 黒っぽい石の板の両面に、浮き彫りがあります。南のヒエラコンポリスで見つかった、5000年ほど前の物です。1階の、時代の順に並ぶ展示の始めに置かれています。
description: いちばん上、二つの牛の顔のあいだの四角い枠に、ナマズとノミの絵があります。
description: 白い冠をかぶった王が、ひざまずく敵の髪をつかみ、棍棒を振り上げています。王ははだしで、後ろに小さな従者が王のサンダルを持って立ちます。戦いの場ではなく、神殿での儀式の場面だとする読み方があります。
photo_note: 昔の絵葉書の写真です
image: eg_img_cairo_museum_narmer_palette
:::

::: exhibit eg_exhibit_cairo_museum_khafre
name: カフラー王の座像
place: エジプト考古学博物館（タハリール）の1階
description: ギザの二つ目のピラミッドを建てたカフラー王の像です。硬い黒っぽい石に、指や爪まで細かく彫ってあります。玉座の脚はライオンで、横には上と下のエジプトの植物（ロータスとパピルス）を結んだ模様があります。
description: 頭の後ろで、ハヤブサの姿のホルス神が翼を広げ、王の頭を包んでいます。正面から見ると、ほとんど見えません。
description: 王のピラミッドのそばの、スフィンクスの近くの神殿のために作られた像です。見つけたのは、館の前庭に眠るマリエットです。
photo_note: 昔の絵葉書の写真です
image: eg_img_cairo_museum_khafre
:::

::: exhibit eg_exhibit_cairo_museum_khufu
name: クフ王の象牙の小像
place: エジプト考古学博物館（タハリール）の1階、32室
description: ギザの大ピラミッドを建てたクフ王の、高さ7cmほどの象牙の座像です。クフ王の立体の像で、ほぼ全部が残っているのはこれだけです。
description: 1903年、ペトリーがアビドスの神殿の跡で見つけました。
description: 玉座の前の、膝の横の小さな枠に、王のホルス名「メジェドゥ」が彫ってあります。神メジェドの名前と同じ字で書く名です。ただ、古代の人が二つを結びつけていたかは分かりません。
description: 多くの学者はクフ王の時代の物と見ていますが、ずっと後の第26王朝に作られた写しだとする学者もいます。
photo_note: 1903年の発掘報告書の図版です（実物の1.5倍の大きさで載っています）
image: eg_img_cairo_museum_khufu_ivory
:::

::: exhibit eg_exhibit_cairo_museum_medjed
name: アンクエフエンコンスの死者の書のメジェド
place: エジプト考古学博物館（タハリール）の2階、29室
description: アメン・ラー神に仕えた神官アンクエフエンコンスの死者の書です。長さ159cmの巻物で、3000年ほど前（第21王朝）のテーベの物です。
description: いちばん左の、目と足だけの神がメジェドです。ナイフを持つ3体の悪霊の、最後の1体として描かれています。右にいるのは、頭が二つのハヤブサの悪霊と、トビの頭の悪霊です。列の先には、さらに3柱の神と供物の台があり、死者の魂（人の頭の鳥）が手を挙げています。
description: メジェドの姿が描かれた物は、知られている限り世界に10ほどです。色のついた絵は4本だけで、そのうち3本がこの館にあります。日本で知られるようになったのは、2012年に東京と福岡で開かれた大英博物館の古代エジプト展からです。
photo_note: 挿絵の左の端だけを写した写真です
image: eg_img_cairo_museum_medjed
:::

// ───── 観光案内（頭の札のない普通の knot。場面が最初に呼ぶ）。前庭。
=== eg_cairo_egyptian_museum_guide ===
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
タハリール広場の車の音を背に、赤い壁の建物の前に出た。
# speaker: heroine
# emotion: happy
着いた……！　ねえ、ここにいるんだよ
# speaker: heroine
# emotion: smile
日本でいちばん有名な、エジプトの神さま。……たぶん
* [「ツタンカーメン？」と聞く # option: museum_guess_tut]
    # speaker: heroine
    # emotion: teasing
    ざんねん。王さまは、神さまじゃないよ
* [「ホルス？」と聞く # option: museum_guess_horus]
    # speaker: heroine
    # emotion: teasing
    ホルスもいるけど、ちがうの。もっと、こう……白くて、まるい
* [黙って、続きを待つ # option: museum_wait]
    # speaker: heroine
    # emotion: teasing
    ……当てる気、ないでしょ
-
# speaker: heroine
# reaction: heroine,teasing,music
メジェド。足だけ出てて、目が二つの神さま
# speaker: heroine
# emotion: happy
2012年に、大英博物館の古代エジプト展が東京と福岡に来て、そこで人気になったの
# speaker: heroine
# emotion: happy
それから日本じゅうにいるんだよ。ぬいぐるみとか、ゲームとか
# speaker: heroine
でもね、日本に来たのは、黒い線だけで描かれたメジェドだったの
# speaker: heroine
# emotion: smile
色のついたメジェドは、世界に四つしかない。そのうち三つが、この博物館にいるんだって
# speaker: narrator
このところ、{heroine_name}が手帳に何かを熱心に書きこんでいたのを思い出した。
# speaker: heroine
# reaction: heroine,shy,sweat
……調べすぎ、って顔してる？　いいの。今日は、これを見に来たんだから
# speaker: narrator
門をくぐると、前庭に細長い池があった。脇の庭に学者たちの胸像がずらりと並び、その真ん中に、墓が一つ据えられている。
# speaker: narrator
墓の前で、頭にスカーフを巻いた年配の女性が、小さな録音機を口もとに構えていた。
# speaker: eg_farida
# unnamed
はい、皆さま。こちらが、エジプト考古学博物館でございます。正面の赤い——
# speaker: narrator
広場のほうで、トラックが長々とクラクションを鳴らした。
# speaker: eg_farida
# unnamed
……もう一度。はい、皆さま。こちらが、エジプト考古学博物館でございます。正面の赤い壁は——
# speaker: narrator
今度は、バスが二台、競うように鳴らした。女性は録音機を下ろし、空を見上げて、大きく息を吐いた。
# speaker: heroine
# reaction: heroine,surprised,question
……今の、日本語だったよね？
# speaker: narrator
女性が、こちらを振り向いた。
# speaker: eg_farida
# unnamed
あら。……日本の方でございますね
# speaker: eg_farida
# unnamed
お見苦しいところを。ここは、カイロでいちばん、車が怒る場所でございます
# speaker: heroine
# emotion: smile
録音、してたんですか？
# speaker: eg_farida
# unnamed
この館の、日本語の音声ガイドでございます。わたくしが案内の文を書いて、わたくしが吹き込んでおります
# speaker: eg_farida
# unnamed
# term: eg_term_tutankhamun
ツタンカーメンさまが、ギザの新しい館へお引っ越しになってから、日本のお客さまが、こちらへ来てくださらなくなりまして
# speaker: eg_farida
# unnamed
それで館が、日本語の案内を作ることにしたのでございます
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # emotion: smile
    ツタンカーメンなら、王家の谷で、お墓の入口の前まで行ってきました
    # speaker: eg_farida
    # unnamed
    まあ。ご本人は、今もお墓でお休みでございますものね。……お引っ越しなさったのは、お荷物だけ
}
# speaker: narrator
女性は、録音機を墓のほうへ向けた。
# speaker: eg_farida
# unnamed
# term: eg_term_mariette
入口の前に眠っておりますのが、この館を作ったマリエットでございます。集めた物のそばで眠りたい、と望んだそうで
# speaker: heroine
# emotion: surprised
博物館の庭に、お墓……
# speaker: eg_farida
# unnamed
……ここまでは、毎回うまくいくのでございます。その先で、必ずクラクションが鳴る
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
申し遅れました。ファリーダと申します。四十年、日本の団体さまをご案内してまいりました
# speaker: eg_farida
最後の団体さまは、2019年の暮れでございました。それから団体さまが来なくなって、わたくしも引退いたしました
# speaker: eg_farida
お二人に、お願いがございます。わたくしの案内を、試しに聞いていただけませんか
# speaker: eg_farida
ところどころで、問題をお出しいたします。答えられなかったら、それは、わたくしの案内が悪いのでございます。書き直します
# speaker: heroine
# reaction: heroine,happy,sparkle
やります！　……あ、でも、わたしたち、メジェドを見に来たんです。二階の、29室の
# speaker: narrator
ファリーダの顔から、案内の笑みが、すっと引いた。
# speaker: eg_farida
……メジェド
# speaker: eg_farida
存じております。団体さまをご案内した最後の何年か、日本のお客さまの三人に一人が、まず、そうおっしゃいました
# speaker: eg_farida
そのたびに、「二階の奥でございます」とだけ申し上げて、ツタンカーメンさまのほうへ、お連れしておりました
# speaker: narrator
ファリーダは手提げから紙の束を出して、ぱらぱらとめくった。
# speaker: narrator
番号を振った頁が続き、一枚だけ、何も書いていない頁があった。上に「29」とだけある。
# speaker: eg_farida
館から、メジェドだけはどうしても入れてくれ、と言われました
# speaker: eg_farida
……四十年分の言葉を探しましたが、あの方について話せる言葉が、一つもございません
# speaker: eg_farida
わたくしは、好きな物の話しかできないのでございます
# speaker: heroine
# emotion: smile
じゃあ、29室に着いたら、わたしが話します。メジェドのことなら、たぶん、ファリーダさんより知ってます
# speaker: eg_farida
まあ。……では、順路の最後にいたしましょう。この館は、古い順に歩くのがいちばんでございます
# speaker: narrator
館の中は、外の騒がしさが嘘のように、ひんやりしていた。
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_central_hall
入口からまっすぐ奥へ、天井の高い広間がのびている。両側には、石の像と棺が、すき間なく並んでいた。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_central_hall
……ぎっしり。倉庫みたい
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_central_hall
倉庫で、ようございます。この館は、エジプトの屋根裏部屋でございますから
// ── 一番：ナルメル王のパレット（第1問）
# speaker: narrator
ファリーダは、入口の近くの、黒っぽい石の板の前で足を止めた。録音機を構える。
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer
はい、皆さま。一番、ナルメル王のパレットでございます。今から五千年ほど前の物です
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
いちばん上、二つの牛の顔のあいだに、四角い枠がございます。中に、ナマズと、ノミ
# speaker: heroine
# reaction: heroine,surprised,question
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
ナマズと……大工さんのノミ？　なんで？
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
そこで、問題でございます

::: quiz eg_cairo_egyptian_museum_narmer_name
difficulty: easy
question: パレットのいちばん上の四角い枠に、ナマズとノミの絵があります。この二つの絵は、何を書いているのでしょう？
answer: 王が治めた川と、王が建てた神殿（絵を、描いてある物のとおりに読む）
answer: 王の名前「ナルメル」（ナマズの音「ナル」と、ノミの音「メル」をつなぐ）
answer: 王に捧げた供え物の目録（魚と道具を、一つずつ並べる）
correct: 2
hint: 絵を、物ではなく、音として読んでみてください。
right: ナマズの「ナル」とノミの「メル」をつないで、王の名前「ナルメル」と書いています。絵の音を借りて名前を書く、当て字のような書き方です。四角い枠は宮殿の正面の形（セレク）で、のちに王の名前を楕円の輪（カルトゥーシュ）で囲むようになる前の書き方です。
wrong: 二つの絵は、物ではなく音として読みます。ナマズの「ナル」とノミの「メル」をつないで、王の名前「ナルメル」。四角い枠は宮殿の正面の形（セレク）で、のちのカルトゥーシュの前の書き方です。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
    ご名答でございます。……わたくしの案内、伝わりましたね
- else:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
    ……伝わりませんでしたか。では、書き直しでございます
    # speaker: narrator
    ファリーダは、台本の一番の頁に、ボールペンで一行書き足した。
}
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.40 0.07 0.115 0.085
日本の皆さまには、「当て字でございます」と申し上げるのが、いちばんよく伝わりました
# speaker: heroine
# emotion: teasing
じゃあ、メジェドは、何の当て字？
# speaker: eg_farida
……二階でございます
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.14 0.31 0.21 0.28
王は、はだしでございます。後ろの小さな人が、王のサンダルを持っております
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.14 0.31 0.21 0.28
戦場ではなく、神殿の儀式の場面だ、と読む学者もおります
# speaker: heroine
# reaction: heroine,teasing,music
# exhibit: eg_exhibit_cairo_museum_narmer # exhibit_focus: 0.14 0.31 0.21 0.28
五千年前から、サンダルを持つ係の人がいたんだ……。ちょっと、やってみたいかも
# speaker: eg_farida
四十年、ここで皆さまが笑うのは、いつもその人でございます。王さまではなく
// ── 二番：ラーヘテプとネフェレト（展示の写真はない）
# speaker: narrator
次の部屋で、ファリーダは、並んで座る男女の像の前に立った。
# speaker: narrator
男は拳を胸に当て、女は手を静かに置いている。男の肌は日に焼けた色で、女は白い。二人とも、目がきらりと光った。
# speaker: eg_farida
はい、皆さま。二番、ラーヘテプとネフェレトでございます
# speaker: eg_farida
王の息子と、その奥さま。ネフェレトは「美しい人」という意味でございます
# speaker: eg_farida
目には、石英がはめこんでございます
# speaker: eg_farida
見つかった日、掘っていた人たちが、明かりに光るこの目を見て、生きた人だと思って逃げ出した
# speaker: eg_farida
——と、ガイドは代々、そうお話ししてまいりました
# speaker: heroine
# reaction: heroine,surprised,sweat
……分かる。今、ちょっと目が合った
# speaker: heroine
# emotion: smile
でも、二人とも、同じ大きさで座ってるんだね
# speaker: eg_farida
奥さまも、旦那さまと同じ大きさで。……わたくしの主人は、写真を撮るたびに、わたくしの隣で背伸びをいたします
* [「並ぶなら、同じ大きさがいい」と言う # option: museum_same_size]
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……うん。わたしも、そう思う
    # speaker: eg_farida
    まあ。この像の前でそうおっしゃったお客さまは、四十年で初めてでございます
* [「背伸びする気持ちも分かる」と言う # option: museum_tiptoe]
    # speaker: heroine
    # emotion: teasing
    するんだ。……じゃあ、わたしも負けずに背伸びする
    # speaker: eg_farida
    それでは、お二人とも、どんどん高くなるばかりでございます
* [二人の目を、じっと見比べる # option: museum_eyes]
    # speaker: narrator
    見比べていると、隣で{heroine_name}も、同じように身をかがめていた。
    # speaker: heroine
    # reaction: heroine,surprised,question
    ……奥さんのほうが、ちょっと笑ってない？
    # speaker: eg_farida
    四十年、そう見える日と、見えない日がございました
-
// ── 三番：カフラー王の座像
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_khafre
三つ目は、黒っぽい硬い石の、玉座に座る王だった。手の指の爪まで、彫ってある。
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khafre
はい、皆さま。三番、カフラー王でございます。ギザの二つ目のピラミッドの王さま
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khafre
見つけたのは、前庭に眠っているマリエットでございます
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khafre
正面からご覧になる方は、まず気づきません。……どうぞ、後ろへお回りくださいませ
# speaker: narrator
{heroine_name}が、小走りで像の横へ回った。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khafre # exhibit_focus: 0.14 0.04 0.15 0.2
いた！　頭の後ろで、鳥が羽を広げてる！
# speaker: eg_farida
# term: eg_term_horus
# exhibit: eg_exhibit_cairo_museum_khafre # exhibit_focus: 0.14 0.04 0.15 0.2
ハヤブサの姿の、ホルス神でございます。王の頭を、後ろから包んでおられる
# speaker: heroine
# emotion: smile
# exhibit: eg_exhibit_cairo_museum_khafre # exhibit_focus: 0.14 0.04 0.15 0.2
前からは見えない所で、ずっと守ってるんだ
// ── 四番：クフ王の象牙の小像（第2問。ホルス名「メジェドゥ」を聞かせておく）
# speaker: narrator
ファリーダは、小さなガラスの箱の前で、腰をかがめた。中にいたのは、親指ほどの、象牙の座像だった。
# speaker: heroine
# reaction: heroine,surprised,question
……ちっちゃい。これも、王さま？
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu
はい、皆さま。四番、クフ王でございます。ギザの、いちばん大きなピラミッドを建てた王
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khufu
えっ、あの大ピラミッドの？　この、手のひらにのる人が？
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu
高さ、7センチほど。この王の像で、ほとんど全部が残っているのは、世界でこれ一つでございます
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
玉座の、膝の横をご覧くださいませ。小さな枠に、王のもう一つの名前、ホルス名が彫ってございます。「メジェドゥ」
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
メジェ……
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu
それから、この像の頭のことで、問題がございます

::: quiz eg_cairo_egyptian_museum_khufu_head
difficulty: medium
question: 1903年、アビドスの神殿の跡で掘り出されたとき、この小さな像の頭は、体から折れてなくなっていました。頭は、どうやって見つかったのでしょう？
answer: 掘った人たちが、ほかの仕事を止めて、3週間、土をふるい続けた
answer: 何十年もたってから、ヨーロッパの古物商の店先で見つかった
answer: 見つからず、今ついている頭は、写真をもとに作り直した物
correct: 1
hint: 掘ったペトリーは、ほかの仕事より、この小さな頭を選びました。
right: ペトリーの報告書は、頭は掘るときの事故で体から折れて土の中に消え、3週間ふるい続けて、やっと見つかったと書きます。玉座の前に王のホルス名があるので、誰の像かは疑いがありません。大ピラミッドを建てた王の、ほぼ全部が残るただ一つの立体の像です。
wrong: 頭は、土の中に消えていました。ペトリーたちが3週間ふるい続けて、やっと見つけています。今ついている頭は、そのとき見つかった本物です。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_khufu
    ご名答。……三週間、土の山の前でふるいを振り続けた人がいたから、この王さまには、お顔があるのでございます
- else:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_khufu
    三週間、ふるいでございます。……わたくしの台本、ここはもう少し、劇的に書きましょう
}
# speaker: heroine
# emotion: smile
# exhibit: eg_exhibit_cairo_museum_khufu
三週間かあ……。わたしなら、三日であきらめてるかも
# speaker: eg_farida
わたくしは、三分でございます
// ── 二階、29室：メジェド（第3問・第4問）
# speaker: narrator
二階へ上がる階段で、ファリーダの足が、少しずつ遅くなった。
# speaker: eg_farida
……実を申しますと、29番の部屋に入るのは、初めてでございます
# speaker: heroine
# reaction: heroine,surprised,question
四十年で？
# speaker: eg_farida
団体さまの時間は、九十分。一階の古い王さまたちと、二階のツタンカーメンさまで、ちょうど九十分でございました
# speaker: eg_farida
29番まで、足がのびたことがございません
# speaker: narrator
二階の廊下の奥、29の札がかかった部屋は、ほかの部屋よりずっと静かだった。
# speaker: narrator
壁ぎわに細長いガラスの台がいくつも並び、茶色く焼けた巻物が、中に長く広げてある。
# speaker: narrator
{heroine_name}は、台を一つずつのぞきこんでいった。いちばん奥の台の前で、ぴたりと止まる。
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_medjed
口を開けたまま、しばらく、何も言わなかった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
……いた。いた！　メジェド！　色が、ついてる……！
# speaker: heroine
# emotion: happy
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
見て。赤い帯を、きゅっと結んでる……！　目のふちも、お化粧してるみたい
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
色のついたメジェドは、写真でしか見たことなかったの
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
……これが。日本の皆さまの、三人に一人が探していた方
# speaker: narrator
ファリーダはガラスに顔を寄せ、眼鏡を額に上げて、巻物を右から順に目でたどった。
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
持ち主は、アンクエフエンコンス。アメン・ラー神の神官でございますね。三千年ほど前の、死者の書
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
右の端で、亡くなった方の魂が——人の頭をした鳥が、供え物の台の前で手を挙げております
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
その後ろに神さまが三柱。それから、ナイフを持った悪霊が三体……
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
トビの頭。頭が二つのハヤブサ。そして、しんがりが
# speaker: heroine
# reaction: heroine,teasing,music
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
メジェド！　……あれ、メジェドだけ、ナイフを持ってない。手がないから？
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
悪霊の列の、しんがりで、手ぶら。……それで日本では、人気者なのでございますか
# speaker: heroine
# emotion: smile
それも、ある。かわいいでしょ？
# speaker: eg_farida
悪霊でございますよ
# speaker: heroine
# emotion: teasing
悪霊でも、かわいいものは、かわいいです
# speaker: eg_farida
……では、この方は、何をなさる神さまで
# speaker: heroine
# reaction: heroine,shy,sweat
それは……日本でも、みんな、よく分かってなくて
# speaker: narrator
ファリーダは少しだけ黙ってから、手提げの奥から、四つに折った紙を一枚取り出した。細かい字が、裏まで、びっしり並んでいる。
# speaker: heroine
# reaction: heroine,surprised,question
それ、なんですか？
# speaker: eg_farida
……昨夜、少し、調べてまいりました
# speaker: heroine
# reaction: heroine,teasing_big,music
少し？　裏まで、びっしり！
# speaker: eg_farida
台本の白い頁が、気になっただけでございます。……あの方が気になったわけでは、ございません
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
問題でございます。死者の書の17章に、この方のことが書いてございます

::: quiz eg_cairo_egyptian_museum_medjed_unseen
difficulty: medium
question: ファリーダが写してきた紙に、死者の書の17章の一節があります。17章は、メジェドのことを、どう書いているでしょう？
answer: 「布をかぶり、目だけを外にのぞかせている」
answer: 「目で射るが、その姿は見えない」
answer: 「口を持たず、オシリスの家の戸口で、黙って立っている」
correct: 2
hint: この神を描くことになった絵描きの、困った顔を思い浮かべてみてください。
right: 17章は、メジェドを「目で射るが、その姿は見えない。口の炎で天をめぐり、ナイルの増水を告げるが、その姿は見えない」と書きます。布をかぶっているとも、口がないとも書いていません。見えないはずの神を描くために、頭のない円すいの体に目と足だけを付けた、と読む学者もいます。
wrong: 17章は、メジェドを「目で射るが、その姿は見えない」と書きます。布をかぶっているとも、口がないとも書いていません。布や口の話は、あの姿を見た人たちが考えたことです。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
    ご名答。……「その姿は見えない」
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
だから、頭がなくて、目と足だけなのだ、と読む学者もおります。……と、紙には書いてございます
# speaker: heroine
# emotion: happy
それで、三千年たって、海の向こうの日本で、いちばん見られてるエジプトの神さまになっちゃったんだよ。見えないはずなのに
# speaker: narrator
ファリーダが、ふっと息をもらした。それから口もとを押さえて、肩を震わせた。笑っているのだと分かるまで、少しかかった。
# speaker: eg_farida
……失礼いたしました。ガイドが案内の途中で笑うものではない、と四十年思ってまいりましたのに
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
紙によりますと、「メジェド」という名前は、「打つ者」などと訳す人がいるそうでございます
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_medjed
メジェド……
# speaker: narrator
{heroine_name}の目が、ガラスの上で止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
……メジェドゥ！　さっきの、ちっちゃいクフ王の、膝の横の名前！
# speaker: narrator
ファリーダが、台本の四番の頁をめくった。指で一行をなぞり、調べてきた紙を、裏へひっくり返す。
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
……同じ字で、書いてございます
# speaker: eg_farida
四十年。毎日、団体さまの前で「メジェドゥ」と申してまいりました。……一度も、29番まで足をのばさずに
# speaker: heroine
# reaction: heroine,happy,sparkle
じゃあ、大ピラミッドの王さまと、足だけの神さまが、同じ名前！
# speaker: eg_farida
いいえ。同じ字で書く、まででございます。昔の人が二つを結びつけていたかは、分かりません。紙にも、そう書いてございます
# speaker: heroine
# reaction: heroine,exasperated,sweat
えー……。じゃあ、音声ガイドでは、言っちゃだめ？
# speaker: eg_farida
「同じ字でございます」までは、申せます
# speaker: eg_farida
その先は、聞いた方が、一階と二階を行ったり来たりして、ご自分で決めることでございます
# speaker: heroine
# emotion: smile
……それ、いいかも。行ったり来たり、したくなる
# speaker: eg_farida
紙の裏の最後に、もう一つ、写してございます。……最後の問題でございます

::: quiz eg_cairo_egyptian_museum_medjed_star
difficulty: hard
question: 「メジェド」という名前がいちばん早く出てくるのは、死者の書よりも古い、中王国の時代の棺です。そこでは、何の名前として出てくるでしょう？
answer: ピラミッドを建てた職人たちの、組の名前
answer: 夜の時刻を告げる、星の組の名前
answer: ナイルの増水を測る、目盛りの名前
correct: 2
hint: 棺に描かれた表の中にあります。夜、横たわった人の上に広がるものです。
right: 中王国の時代のテーベの棺に描かれた星の表に、デカン（夜の時刻を告げる星の組）の名の一つとして「メジェド」が出てきます。のちに、その星の組の名前はシェセムに変わりました。
wrong: 中王国の時代の棺に描かれた星の表に、デカン（夜の時刻を告げる星の組）の名の一つとして出てきます。のちに、その星の組の名前はシェセムに変わりました。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    星……！　メジェドって、最初は星の名前だったんだ
- else:
    # speaker: heroine
    # reaction: heroine,surprised,question
    星の名前……？　メジェドが？
}
# speaker: eg_farida
夜の時刻を告げる星の組でございます。……昼のあいだは、見えません
# speaker: heroine
# emotion: smile
見えないのに、いつもそこにいるんだ。……やっぱり、メジェドだね
// ── 29番の頁を、彼女の声で吹き込む
# speaker: narrator
ファリーダは、台本の「29」の頁を開いて、こちらへ差し出した。録音機と、一緒に。
# speaker: eg_farida
お願いがございます。この頁は、あなたのお声で、吹き込んでいただけませんか
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わ、わたしが！？
# speaker: eg_farida
わたくしは、好きな物の話しかできません。あの方を好きなのは、わたくしではなく、あなたでございますから
# speaker: heroine
# reaction: heroine,shy,sweat
でも、ちゃんとした音声ガイドに、素人の声が混ざったら……
# speaker: eg_farida
四十年、団体さまの中で、いちばん人を集めたのは、ガイドではございませんでした
# speaker: eg_farida
何かを、いちばん好きなお客さまでございました
# speaker: narrator
{heroine_name}は、録音機を両手で持ったまま、こちらを見た。
* [「いちばん後ろで聞いてる」と言う # option: museum_listen]
    # speaker: heroine
    # emotion: smile
    ……うん。じゃあ、聞いてて。いちばん後ろの、お客さん
* [「最初の一言だけ、一緒に考えよう」と言う # option: museum_first_line]
    # speaker: heroine
    # emotion: happy
    最初の一言……。ファリーダさんみたいに、「はい、皆さま」から始めようかな
    # speaker: eg_farida
    それは、わたくしのでございます
* [黙って、親指を立てる # option: museum_thumbs_up]
    # speaker: heroine
    # reaction: heroine,teasing,music
    ……それ、ずるい。断れなくなる
-
# speaker: heroine
怖いけど……やってみたい
# speaker: narrator
{heroine_name}が録音機のボタンを押すと、小さな赤い明かりが点いた。
# speaker: heroine
29番、メジェドです。足だけの……ふふっ
# speaker: narrator
自分で言って、自分で噴き出した。赤い明かりが消える。
# speaker: heroine
# reaction: heroine,shy,sweat
……ごめんなさい。「足だけ」って、声に出すと、だめでした
# speaker: eg_farida
わたくしの一番も、最初の二十回は「ナマズ」で笑いました
# speaker: narrator
二度目は、廊下を通りかかった学校の子どもたちが、ガラスの前に鈴なりになって終わった。
# speaker: narrator
三度目、部屋が静かになるのを待って、{heroine_name}は、もう一度ボタンを押した。
# speaker: narrator
# letter: note
29番、メジェド。
# letter: note
ナイフを持った三体の悪霊の、いちばん後ろ。手ぶらで、足だけの神さまです。
# letter: note
死者の書は、この神を「目で射るが、その姿は見えない」と書きました。
# letter: note
見えないはずのこの神さまは、三千年たって、海の向こうの日本で、いちばん見られるエジプトの神さまになりました。
# letter: note
名前は、一階のクフ王の小さな像の名前「メジェドゥ」と、同じ字で書きます。
# letter: note
昔の人が二つを結びつけていたかは、分かりません。どうぞ、行ったり来たりして、決めてください。
# speaker: narrator
録音機の赤い明かりが消えた。部屋が、しんとした。
# speaker: eg_farida
……もう一度、聞かせていただいても？
# speaker: narrator
ファリーダは録音機を耳に当てて、目を閉じた。聞き終えると、台本の「29」の頁に、何かを書きつけた。
# speaker: eg_farida
わたくしの台本で、いちばん長い項目になりました。わたくしは、一言も書いておりませんのに
{
- quiz_score == 4:
    # speaker: eg_farida
    問題は、四つともご名答。……わたくしの台本は、合格でございますね
- quiz_score == 3:
    # speaker: eg_farida
    問題は、三つご名答。伝わらなかった一つは、今夜、書き直しでございます
- quiz_score == 2:
    # speaker: eg_farida
    問題は、二つご名答。……伝わらなかった所は、今夜、書き直しでございます
- else:
    # speaker: eg_farida
    問題は、ほとんど伝わりませんでした。……わたくしの台本、今夜は、眠れそうにございません
}
# speaker: narrator
ファリーダは、頁の隅に、ボールペンで小さな絵を描いた。丸い頭に、細い足が二本。
# speaker: heroine
# reaction: heroine,surprised,question
……それ、ナマズ？
# speaker: eg_farida
メジェドでございます
# speaker: narrator
{heroine_name}はボールペンを借りて、隣にもう一つ描き足した。まるい白い体に、赤い帯。化粧をした目を二つ。足を、まっすぐ二本。
# speaker: eg_farida
……ご名答
# speaker: eg_farida
明日から、わたくしの順路の最後は、二階の29番でございます。……音声ガイドの、でございますが
# speaker: eg_farida
日本の方が日本語を選んで、最後まで聞いてくだされば。……あなたのお声が、ここで待っております
# speaker: narrator
ファリーダは、一階の残りを吹き込みに行くと言って、録音機を構えたまま、階段を下りていった。
# speaker: eg_farida
はい、皆さま。五番——
# speaker: narrator
階段の下から、まだ録り直している声が聞こえた。
# speaker: heroine
# reaction: heroine,shy,sweat
……ねえ。さっきの録音、変じゃなかった？
* [「よかった」と言う # option: museum_it_was_good]
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……ほんとに？　ふふ。じゃあ、信じる
* [「足だけ、で笑ったのも録っておけばよかった」と言う # option: museum_tease_take]
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    あれは、消してもらいました。……もう、どこにもないから
* [「次は、全部の項目を」と言う # option: museum_all_items]
    # speaker: heroine
    # emotion: teasing
    全部は、むり。わたしの担当は、メジェドのとこだけ
-
# speaker: heroine
# reaction: heroine,teasing,music
帰る前に、もう一回だけ、一階に行ってもいい？　ちっちゃいクフ王に、報告したいの。行ったり来たり、してみたい
-> observe ->
-> END
