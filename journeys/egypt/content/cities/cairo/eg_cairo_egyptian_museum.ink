INCLUDE modules.ink
-> DONE

// タハリールのエジプト考古学博物館（「足だけの神さま」）。行っても行かなくてもよい寄り道。
// 芯：彼女がメジェドを見に来る。日本語の音声ガイドを吹き込むファリーダ（台本の29室の頁だけ白い）に、試しの聞き手を頼まれる。
//   クフ王の象牙の小像（第1問・ホルス名「メジェドゥ」）→ 29室のメジェド（第2問「その姿は見えない」・第3問 星の名）→ 同じ字と気づく → 彼女の声で29室を吹き込む。
// ファリーダと音声ガイドの吹き込みは、ゲームの架空【仮定】。事実の元はクイズの出典（cairo.data.json の sources）と展示の出典。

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

// 旅の図鑑の言葉。第3問の答え（星の組の名前）を言うので、答えの後の行だけで出す。

::: term eg_term_star_clock
name: 星の時計
alias: デカン
category: thing
line: 棺のふたの内側に描かれた星の表。夜の時刻を告げる星の組（デカン）の名前が並ぶ。
image: eg_img_term_star_clock
photo_note: Djehouty さんが2018年に撮った写真です（Wikimedia Commons、CC BY-SA 4.0）。ドイツのヒルデスハイムの博物館にある、中王国の時代の役人ナクトの棺の星の表です
:::

// ───── 観光案内（場面が最初に呼ぶ）。前庭。彼女がメジェドを見に来たと明かし、録音中のファリーダに出会う。
=== eg_cairo_egyptian_museum_guide ===
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
タハリール広場の車の音を背にして歩いていくと、赤い壁の大きな建物の前に出た。
# speaker: heroine
# emotion: happy
着いた……！　ねえ、この中にいるんだよ。日本でいちばん有名な、エジプトの神さまが
* [「ツタンカーメン？」と聞く # option: museum_guess_tut]
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_tutankhamun
    ざんねん。ツタンカーメンは王さまで、神さまじゃないよ
* [「ホルス？」と聞く # option: museum_guess_horus]
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_horus
    ホルスもここにいるけど、ちがうの。もっと、こう……白くて、まるいの
* [黙って、続きを待つ # option: museum_wait]
    # speaker: heroine
    # emotion: teasing
    ……当てる気、ないでしょ
-
# speaker: heroine
# reaction: heroine,teasing,music
# term: eg_term_medjed
答えは、メジェド。白くてまるい体から、目と足だけ出てる神さま
# speaker: heroine
# emotion: happy
2012年に日本で開かれたエジプト展で人気になって、今はぬいぐるみにもゲームにもいるの
# speaker: heroine
# emotion: smile
色のついたメジェドの絵は、世界に四つしかないんだって。そのうち三つが、この博物館にあるの
# speaker: narrator
# term: eg_term_scarf
前庭の池の脇で、頭にスカーフを巻いた年配の女性が、小さな録音機を口もとに当てていた。
# speaker: eg_farida
# unnamed
はい、皆さま。こちらが、エジプト考古学博物館でございます。正面の赤い——
# speaker: narrator
広場のほうで、トラックが長々とクラクションを鳴らした。
# speaker: eg_farida
# unnamed
……もう一度、最初から。はい、皆さま。こちらが——
# speaker: narrator
今度は、バスが二台、競うように鳴らした。女性は録音機を下ろして、空を見上げた。
# speaker: heroine
# reaction: heroine,surprised,question
……今の、日本語だったよね？
# speaker: eg_farida
# unnamed
あら、日本の方。お見苦しいところを。ここは、カイロでいちばん車がよく怒る場所でございます
# speaker: eg_farida
# unnamed
この博物館の日本語の音声ガイドを、わたくしが書いて、自分で吹き込んでおります
->->

// ───── 場面。ファリーダの音声ガイドを試しに聞く。クイズは3つ（ファリーダが、自分の台本が伝わるかを確かめる）。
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
お二人に、お願いがございます。わたくしの音声ガイドを、試しに聞いていただけませんか
# speaker: eg_farida
ところどころで、問題をお出しします。答えられなかったら、わたくしの案内が悪いということ。そこは書き直します
# speaker: heroine
# reaction: heroine,happy,sparkle
# term: eg_term_medjed
やります！　……あ、でも、わたしたち、二階の29室のメジェドを見に来たんです
# speaker: narrator
ファリーダの顔から、ガイドらしい笑顔がすっと消えた。
# speaker: eg_farida
# term: eg_term_tutankhamun
……メジェド。日本のお客さまの三人に一人が、真っ先にそうおっしゃいました。そのたびに、ツタンカーメンさまのほうへお連れしておりました
# speaker: narrator
ファリーダが台本の束をめくって見せた。どの頁にも案内の文があるのに、「29」の頁だけが白い。
# speaker: eg_farida
あの方について話せることが、一つもないのでございます。わたくしは、好きな物の話しかできませんので
# speaker: heroine
# emotion: smile
じゃあ、29室に着いたら、わたしが話します。メジェドのことなら、たぶんファリーダさんより詳しいです
# speaker: eg_farida
まあ。……では、メジェドは順路の最後にいたしましょう
// ── 一番：クフ王の象牙の小像（第1問。ホルス名「メジェドゥ」を聞かせておく）
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_central_hall
館の中はひんやりしていて、天井の高い広間に、石の像と棺がぎっしり並んでいた。
# speaker: narrator
ファリーダは、小さなガラスの箱の前で腰をかがめた。中には、親指ほどの、象牙でできた座像がある。
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu
# term: eg_term_khufu
はい、皆さま。一番、クフ王でございます。ギザでいちばん大きなピラミッドを建てた王さまです
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khufu
えっ、あの大ピラミッドの王さま？　この、手のひらにのるくらいの人が？
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu
高さは7センチほど。クフ王の像で、ほとんど全部が残っているのは、これ一つだけでございます
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
膝の横の小さな枠には、王のもう一つの名前、「メジェドゥ」が彫ってございます
# speaker: heroine
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
メジェ……
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu
それより、この像の頭について、問題でございます

::: quiz eg_cairo_egyptian_museum_khufu_head
difficulty: medium
question: 1903年に掘り出されたとき、この小さな像の頭は、体から折れてなくなっていました。頭は、どうやって見つかったでしょう？
answer: 掘っていた人たちが、ほかの仕事を止めて、3週間のあいだ土をふるい続けた
answer: 何十年もたってから、ヨーロッパの古物商の店先で見つかった
answer: 結局見つからず、今ついている頭は、写真をもとに作り直した物
correct: 1
hint: 発掘した学者は、ほかの仕事よりも、この小さな頭を探すことを選びました。
right: 頭は掘り出すときに折れて、土の中に消えました。発掘した学者ペトリーたちは、3週間土をふるい続けて、やっと見つけたそうです。今ついているのは、そのとき見つかった本物の頭です。
wrong: 頭は土の中に消えていました。発掘した学者ペトリーたちが3週間、土をふるい続けて、やっと見つけたのです。今ついている頭は、そのとき見つかった本物です。
:::

# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_khufu
    ご名答。三週間ふるいを振り続けた人がいたから、この王さまには、お顔があるのでございます
- else:
    # speaker: eg_farida
    # exhibit: eg_exhibit_cairo_museum_khufu
    答えは、三週間ふるいを振り続けた、でございます。……ここは、もう少し劇的に書き直しましょう
}
# speaker: heroine
# emotion: smile
三週間かあ……。わたしなら、三日であきらめてるかも
# speaker: eg_farida
わたくしは、三分でございます
// ── 二階、29室：メジェド（第2問・第3問）
# speaker: narrator
二階へ上がる階段で、ファリーダの足が少しずつ遅くなった。
# speaker: eg_farida
……実を申しますと、29番の部屋に入るのは、初めてでございます
# speaker: heroine
# reaction: heroine,surprised,question
四十年もガイドをしてて？
# speaker: eg_farida
団体さまの見学は九十分。一階の王さまたちと、二階のツタンカーメンさまで、ちょうど終わってしまうのでございます
# speaker: narrator
# exhibit: eg_exhibit_cairo_museum_medjed
29の札の部屋は静かだった。茶色くなった巻物が並ぶ中、{heroine_name}は、いちばん奥のケースの前でぴたりと止まった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
……いた。いた！　メジェド！　ちゃんと色がついてる……！
# speaker: heroine
# emotion: happy
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
見て。赤い帯を、きゅっと結んでる。目のふちも、お化粧してるみたい
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
# term: eg_term_book_of_dead
三千年ほど前の、神官の「死者の書」でございますね。あの世への道案内の巻物です
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
ナイフを持った悪霊が並んで……そのいちばん後ろにいるのが
# speaker: heroine
# reaction: heroine,teasing,music
# exhibit: eg_exhibit_cairo_museum_medjed # exhibit_focus: 0.11 0.19 0.29 0.73
メジェド！　……あれ、メジェドだけ、ナイフを持ってない。手がないから？
# speaker: eg_farida
悪霊の列のいちばん後ろで、しかも手ぶら。……それで日本では人気者なのでございますか
# speaker: heroine
# emotion: teasing
かわいいでしょ？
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
ファリーダは手提げの奥から、四つに折った紙を出した。表にも裏にも、細かい字がびっしり書いてある。
# speaker: eg_farida
……昨夜、少し調べてまいりました
# speaker: heroine
# reaction: heroine,teasing_big,music
少し？　裏までびっしりなのに！
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_medjed
白い頁が気になっただけでございます。……では、問題を。死者の書の17章に、この方のことが書いてございます

::: quiz eg_cairo_egyptian_museum_medjed_unseen
difficulty: medium
question: 死者の書の17章は、メジェドのことをどう書いているでしょう？
answer: 「布をかぶり、目だけを外にのぞかせている」
answer: 「目で射るが、その姿は見えない」
answer: 「口を持たず、オシリスの家の戸口で、黙って立っている」
correct: 2
hint: この神を描くことになった絵描きの、困った顔を思い浮かべてみてください。
right: 17章には「目で射るが、その姿は見えない」とあります。布をかぶるとも、口がないとも書いていません。見えない神を描くために、目と足だけの姿にしたのだ、と考える学者もいます。
wrong: 17章には「目で射るが、その姿は見えない」とあります。布をかぶっている、口がない、というのは、あの絵の姿を見た人たちが考えたことです。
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
# emotion: happy
それが三千年たって、海の向こうの日本で、いちばんよく見られるエジプトの神さまになっちゃった。見えないはずなのにね
# speaker: narrator
ファリーダが口もとを押さえて、肩を震わせた。笑っているのだと分かるまで、少しかかった。
# speaker: eg_farida
紙の最後に、もう一つ写してまいりました。これが最後の問題でございます

::: quiz eg_cairo_egyptian_museum_medjed_star
difficulty: hard
question: 「メジェド」という名前がいちばん古く出てくるのは、死者の書より前の時代の棺です。そこでは、何の名前として出てくるでしょう？
answer: ピラミッドを建てた職人たちの、組の名前
answer: 夜の時刻を告げる、星の組の名前
answer: ナイルの増水を測る、目盛りの名前
correct: 2
hint: 棺に描かれた表の中に出てきます。夜、棺に横たわった人の上に広がっているものです。
right: 中王国の時代の棺に描かれた星の表に、デカン（夜の時刻を告げる星の組）の名前の一つとして「メジェド」が出てきます。のちに、その星の組の名前はシェセムに変わりました。
wrong: 答えは星の組です。中王国の時代の棺に描かれた星の表に、デカン（夜の時刻を告げる星の組）の名前の一つとして「メジェド」が出てきます。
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
夜の時刻を告げる星でございます。……昼のあいだは見えません
# speaker: heroine
# emotion: smile
見えないのに、いつもそこにいるんだ。……やっぱり、メジェドだね
// ── メジェドとメジェドゥ
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
# local_word: eg_cairo_word_medjedu
……待って。メジェドゥ！　さっきのちっちゃいクフ王の、膝の横の名前！
# speaker: eg_farida
# exhibit: eg_exhibit_cairo_museum_khufu # exhibit_focus: 0.635 0.69 0.06 0.155
……同じ字で書いてございます。四十年、毎日のように「メジェドゥ」と申してまいりましたのに
# speaker: heroine
# reaction: heroine,happy,sparkle
じゃあ、大ピラミッドの王さまと足だけの神さまは、同じ名前なんだ！
# speaker: eg_farida
言えるのは、同じ字で書く、というところまで。昔の人が二つを結びつけていたかは、分かりません
# speaker: eg_farida
その先は、聞いた方が一階と二階を行ったり来たりして、ご自分で決めればよいのでございます
// ── 29番の頁を、彼女の声で吹き込む
# speaker: narrator
ファリーダは「29」の白い頁を開いて、録音機と一緒に{heroine_name}へ差し出した。
# speaker: eg_farida
この頁は、あなたのお声で吹き込んでいただけませんか。あの方を好きなのは、わたくしではなく、あなたでございますから
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
わ、わたしが！？　……ねえ、どうしよう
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
# speaker: narrator
{heroine_name}が録音機のボタンを押すと、小さな赤い明かりが点いた。
# speaker: heroine
29番、メジェドです。足だけの……ふふっ
# speaker: heroine
# reaction: heroine,shy,sweat
……ごめんなさい。「足だけ」って声に出したら、笑っちゃって
# speaker: eg_farida
わたくしなど、前庭のクラクションで、百回は録り直しております
# speaker: narrator
部屋が静かになるのを待って、{heroine_name}はもう一度ボタンを押した。
# speaker: narrator
# letter: note
29番、メジェド。悪霊たちの列のいちばん後ろについてくる、手ぶらで足だけの神さまです。
# letter: note
死者の書には「目で射るが、その姿は見えない」と書いてあります。その神さまが三千年たって、日本でいちばんよく見られるエジプトの神さまになりました。
# letter: note
メジェドという名前は、一階のクフ王の小さな像に彫られた名前「メジェドゥ」と、同じ字で書きます。
# letter: note
昔の人がこの二つを結びつけていたかは、分かりません。どうぞ一階と二階を行ったり来たりして、ご自分で決めてください。
# speaker: eg_farida
……わたくしの台本で、いちばん長い項目になりました。わたくしは一言も書いておりませんのに
{
- quiz_score == 3:
    # speaker: eg_farida
    問題は、三つともご名答でございました。……わたくしの台本は、合格でございますね
- quiz_score == 2:
    # speaker: eg_farida
    問題は、三つのうち二つがご名答。伝わらなかった一つは、今夜書き直します
- else:
    # speaker: eg_farida
    わたくしの案内は、あまり伝わりませんでしたね。……今夜は書き直しで、眠れそうにございません
}
# speaker: narrator
ファリーダは頁の隅に、ボールペンで小さな絵を描いた。丸い頭に、細い足が二本。
# speaker: heroine
# reaction: heroine,surprised,question
……それ、タコ？
# speaker: eg_farida
メジェドでございます
# speaker: narrator
ファリーダは、一階の残りを吹き込みに、録音機を構えたまま階段を下りていった。下から、また「はい、皆さま」が聞こえてくる。
# speaker: heroine
# reaction: heroine,teasing,music
帰る前に、もう一回だけ一階に行ってもいい？　ちっちゃいクフ王に、メジェドに会えたよって報告したいの
-> observe ->
-> END
