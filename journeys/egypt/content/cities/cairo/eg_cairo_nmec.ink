INCLUDE modules.ink
-> DONE

// 国立エジプト文明博物館のデート（2026-12-14 に一から書き直した。前の版「静かな部屋の笑い声」の筋・人物・声・写真には合わせていない）。題「ラムセスの恋人」。
// 開くのは大エジプト博物館（本筋）の後（頭の # when:）。大広間で見上げた石の王の「本人」に会いに行く。
// 第三者：アズィーザ（60代の終わり。架空）。ラムセス2世を「恋人」と呼んで、毎月会いに来る。前髪をヘンナで赤く染めている（王は赤毛）。
//   ファンの試験と言って、王のことを3問出す（鼻のコショウ・オシリスの見つからなかった所・棺の書き付け）。
//   本当に好きなのは、王を運んだ人たちかもしれない：四十年、夜勤の看護師だった。夜勤の終わりの申し送りの書き置きと、神官が棺に書いた引っ越しの記録を重ねている。
// 神話：赤毛はセトの色 → オシリスの神話（十四に切られた体、トビになって探すイシス、最初のミイラ）。プルタルコスの「魚に食べられた所」と、エジプトの資料の、イシスが鳥になってホルスを身ごもる話。
// 彼女の揺れ：大人の問題で耳まで赤くなる。最後に、入場券の裏に「今日の伝票」を書いて、運んだ人の欄に誰の名を書くかを聞く。
// 噛み合いの選択は2回：魚の話のあと（からかう・探すことを褒める・黙って見る）／伝票の「運んだ人」の欄（二人・彼女・自分）。
// 段階で変わる所：入口の一言、「あなたの彼」への返し、最後の一言。
// 展示は2つ（棺のふたの上半分・ふたのインクの書き付け）。画像はダレッシーの目録（1909年）の図版 XXI・XXII。
// 囲む所（# exhibit_focus:）：ふた＝交差した腕と杖とからざお 0.05 0.25 0.85 0.62、顔 0.25 0.1 0.45 0.3／書き付け＝インクの名前の輪 0.3 0.05 0.36 0.24、書き付けの行 0.15 0.28 0.68 0.46。

::: memory eg_cairo_date_nmec_memory
title: 三千年前の伝票
description: 王のミイラの部屋で、ラムセス2世に恋をしている人に会った。棺に残る引っ越しの書き付けをまねて、入場券の裏に今日の伝票を書いた。
:::

::: exhibit eg_exhibit_cairo_nmec_coffin
name: ラムセス2世の棺
place: 国立エジプト文明博物館
description: 杉の木の、人の形の棺。頭に王の頭巾、額にコブラ、あごに編んだひげ。胸の上で交差させた手に、王のしるしの杖とからざおを持っています。
description: この棺は、もとはラムセス2世のために作られた物ではありません。もっと古い棺の飾りをていねいに削り落とし、一面に黄色い塗りをかけて使い直しました。その塗りも、ほとんどはげ落ちています。もとはホルエムヘブ王のために作られたと考えられています。
description: 1881年、デイル・エル＝バハリの崖の隠し場所で、ほかの王や王妃たちの棺といっしょに見つかりました。
photo_note: 1909年の目録の写真です（ふたの上半分）
image: eg_img_cairo_nmec_coffin_lid
:::

::: exhibit eg_exhibit_cairo_nmec_docket
name: 棺の書き付け
place: 国立エジプト文明博物館
description: ラムセス2世の棺のふたに、黒いインクで、ラムセスの名前の輪が二つと、書き付けが書かれています。彫った字ではなく、神官が筆で書いたヒエラティック（ヒエログリフを崩した、速く書ける字）です。
description: 書き付けは三つ。二つはふたの体の上に、一つは頭の後ろにあります。いちばん古い一つは、第20王朝の終わりごろ、大神官ヘリホルのころの物で、洗い流されたように薄れ、その上に、次の書き付けが重ねて書かれています。
photo_note: 1909年の目録の写真です（ふたの書き付け）
image: eg_img_cairo_nmec_coffin_docket
:::

=== eg_cairo_date_nmec ===
# scene
# title: ラムセスの恋人
# when: done eg_cairo_main_gem_battle
# hint: 大エジプト博物館を見てから
# person: eg_aziza
# on_done: count dates
# background: eg_bg_cairo_nmec
# speaker: narrator
フスタートの国立エジプト文明博物館。建物の前の湖が、白っぽい空を映している。
# speaker: heroine
# emotion: smile
大エジプト博物館の大広間で、見上げるくらい大きな石の王さま、いたでしょ。……あの人の本人が、ここにいるんだって
# speaker: heroine
# emotion: serious
像じゃなくて、本人。三千年前に、ほんとうに息をしてた人
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: teasing
    王さまに会う前に、髪、変じゃないか見てくれる？　……なんてね
    # speaker: narrator
    言いながら、彼女はガラスの扉に映った前髪を、ちゃんと指で直していた。
- else:
    # speaker: narrator
    彼女は入口の前で、一度だけ、深く息を吸った。
}
# speaker: narrator
王のミイラの部屋の手前に、長いすが一つあった。
# speaker: narrator
年配の女の人が座って、手鏡をのぞいている。よそ行きらしい、きちんとした服。
# speaker: narrator
スカーフの縁から、ヘンナで染めた赤い前髪が少しのぞいていた。
# speaker: eg_aziza
# unnamed
ちょっと、そこのお嬢さん。わたしの前髪、曲がってない？
# speaker: heroine
# reaction: heroine,surprised,question
え……あ、はい。まっすぐです。……きれいな赤ですね
# speaker: eg_aziza
# unnamed
ヘンナよ。今朝、染め直したの。……今日は、会う日だから
# speaker: heroine
どなたかと、待ち合わせですか
# speaker: eg_aziza
# unnamed
ええ。恋人と
# speaker: narrator
女の人は手鏡をぱちんと閉じて、王のミイラの部屋の入口を、あごで指した。
# speaker: eg_aziza
# unnamed
中にいるの。……もう三千二百年くらい、待たせてるけど
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……ラムセス2世、ですか？
# speaker: eg_aziza
# introduce: eg_aziza
アズィーザよ。毎月一回、会いに来てる。……あなたたち、初めて？　じゃあ、紹介してあげる

# speaker: narrator
部屋の中には、ガラスの箱が、間をあけて一つずつ並んでいた。それぞれに、布に包まれた小さな体と、その王の名前。
# speaker: narrator
# term: eg_term_ramesses_ii
アズィーザは迷わず、一つの箱の前へ行った。名札に、ラムセス2世の名があった。
# speaker: eg_aziza
アハラン、ラムセス。今月も来たわよ
# speaker: narrator
アラビア語の挨拶だった。恋人の家の玄関で言うような声で。
# speaker: heroine
# emotion: serious
……思ってたより、ずっと小さい。あの大広間の、見上げる像と同じ人なんだ
# speaker: eg_aziza
背は、百七十センチくらい。あなたの彼と、だいたい同じ
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……彼、です。……たぶん
    # speaker: eg_aziza
    たぶん、ね。いいわね、たぶん
- else:
    # speaker: heroine
    # reaction: heroine,shy,blush
    か、彼じゃないです。旅の、相棒で
    # speaker: eg_aziza
    相棒。……ラムセスも、最初はそう言ってたわ。たぶん
}
# speaker: eg_aziza
九十歳くらいまで生きたの。王さまだったのは、六十七年。……見て、あの鼻
# speaker: narrator
乾いた小さな顔の真ん中で、鼻だけが、きりっと高い。
# speaker: eg_aziza
三千年たっても、あの形。……どうして崩れないか、分かる？
# speaker: eg_aziza
ファンの試験よ。わたしの恋人のこと、どれだけ知ってるか

::: quiz eg_cairo_nmec_pepper
difficulty: easy
question: ラムセス2世のミイラの、高い鼻。ミイラにするとき、鼻の穴に、ある物が詰められていました。何でしょう？
answer: 小さな金の玉。息の出入り口を、金でふさいだ
answer: 黒コショウの粒。はるか遠くから運ばれてきた香辛料
answer: 乾かしたハスの花びら。来世でも、よい香りがするように
correct: 2
hint: 今もたいていの台所にある物です。そのころのエジプトでは、とれませんでした。
right: ラムセス2世の鼻の穴には、黒コショウの粒が詰められていました。ミイラにするときの儀式の一つで、鼻の形を保つためだったとも言われます。黒コショウは、インドの南西の海岸でとれる物。三千二百年前に、どうやってナイルまで届いたのかは、よく分かっていません。
wrong: 詰められていたのは、黒コショウの粒でした。鼻の形を保つためだったとも言われます。黒コショウはインドの南西の海岸でとれる物で、どうやってナイルまで届いたのかは、よく分かっていません。
:::

# background: eg_bg_cairo_nmec
{ quiz_correct:
    # speaker: eg_aziza
    正解。……あなたたち、見込みがある
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    黒コショウ……！　王さまの鼻に？
}
# speaker: heroine
# reaction: heroine,happy,sparkle
インドから海を渡って、王さまの鼻まで。……三千年前のスパイスの旅の終点が、ここなんだ
# speaker: eg_aziza
くしゃみが出そうでしょ。わたし、ここに来ると毎回ちょっと出るの。気のせいだけど

# speaker: narrator
アズィーザは、スカーフの縁の赤い前髪を、指でつまんでみせた。
# speaker: eg_aziza
それから、髪。……彼、赤毛なの
# speaker: heroine
赤毛？
# speaker: eg_aziza
最初に包みをほどいた学者は、ヘンナで染めたんだろうって書いた。わたしと同じね
# speaker: eg_aziza
でも、パリで髪の根もとを顕微鏡で調べたら、もとから赤かった。……生まれつきの赤毛。わたしのは、毎月の努力
# speaker: heroine
パリ？
# speaker: eg_aziza
一九七六年。具合が悪くなって、パリまで治療に行ったの。空港には兵隊さんが並んで、王さまとして迎えたのよ
# speaker: eg_aziza
パスポートも出たの。職業の欄は、「王（故人）」
# speaker: heroine
# reaction: heroine,teasing_big,music
王（故人）……！
# speaker: narrator
彼女は吹き出しかけて、あわてて口を押さえた。
# speaker: eg_aziza
……本当はね、パスポートなんて出てないの。運ぶのに要った書類の山を、フランス語でパスポールって呼んだだけ
# speaker: eg_aziza
でも、わたしの中では、彼はパスポートを持ってるの。写真つきで
# speaker: heroine
# emotion: smile
……写真、どんな顔で写ってるんだろう
# speaker: eg_aziza
今と同じ顔よ。ずっと同じ。そこがいいの

# speaker: eg_aziza
赤い髪はね、昔は、セトの色だったの。オシリスを殺した神さまの色
# speaker: eg_aziza
お父さんの名前はセティ。「セトの人」っていう意味
# speaker: eg_aziza
……妻は何人もいて、子どもは百人近く。自分の娘とまで結婚した。悪い男の家系よ
# speaker: heroine
# emotion: teasing
アズィーザさん、悪い男が好きなんですね
# speaker: eg_aziza
好きよ。そこは目をつぶってるの。……それにね、ここに寝てる王さまたちは、みんな、オシリスのまねをしてるんだから
# speaker: heroine
オシリス……ばらばらにされた神さま、ですよね
# speaker: eg_aziza
そう。セトは兄さんのオシリスを殺して、体を十四に切って、国じゅうにまいた
# speaker: eg_aziza
妻のイシスは、妹のネフティスと二人で、トビみたいに空を回って、泣きながら探した
# speaker: eg_aziza
一つずつ拾って、つなぎ合わせて、布で巻いた
# speaker: eg_aziza
それが、いちばん最初のミイラ。……ばらばらにされた体を、もう一度、ひとつにしておくこと
# speaker: heroine
# emotion: serious
……だから、ここの王さまたちも、包まれてるんだ。もう、ばらばらにならないように
# speaker: eg_aziza
第二問。……ここからは、大人の問題

::: quiz eg_cairo_nmec_osiris_piece
difficulty: medium
question: ギリシャの書き手プルタルコスが伝える、オシリスの神話。イシスは、ばらばらにされた夫の体を集めましたが、ただ一つ、どうしても見つからない所がありました。どこでしょう？
answer: 心臓。セトが食べてしまったので、イシスは石の心臓を入れた
answer: 男の人の大事な所。川の魚に食べられてしまったので、イシスは代わりを作った
answer: 頭。海まで流されてしまったので、イシスは像の頭を作った
correct: 2
hint: 見つからなかった物は、川の中に落ちました。プルタルコスは、エジプトの人がある物を食べない理由も、この話で説明しています。
right: プルタルコス（1〜2世紀のギリシャの人）によると、男根だけは川に投げ込まれ、魚に食べられてしまいました。イシスは代わりを作り、それを聖なるものとしました。エジプトの人が魚を口にしなかった理由として、この話が語られます。ただ、エジプト自身の古い資料では、男根は無事に見つかります。イシスは鳥の姿で、翼であおいで夫に息を吹き込み、夫と交わって、息子ホルスを身ごもりました。
wrong: 見つからなかったのは、男根でした。プルタルコスによると、川に投げ込まれて魚に食べられたので、イシスは代わりを作りました。エジプト自身の古い資料では、男根は無事に見つかり、イシスは鳥の姿で夫に息を吹き込んで、息子ホルスを身ごもります。
:::

# background: eg_bg_cairo_nmec
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……当たっちゃった。当たっちゃったけど、声に出しては言わないからね
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    さ、魚に……！？
}
# speaker: eg_aziza
大事な所を食べた魚は、それから、食べてはいけない魚になったんですって。……魚のほうも、いい迷惑よね
# speaker: heroine
# reaction: heroine,exasperated,sweat
王さまの前でする話ですか、これ
# speaker: eg_aziza
王さまの前だからよ。ここの男たちは、みんな、オシリスになりたくて包まれたんだから
# speaker: eg_aziza
それにね、エジプトの古い話では、ちゃんと見つかるの
# speaker: eg_aziza
# term: eg_term_horus
イシスは鳥になって、翼であおいで、夫に息を吹き込んで、子どもを授かった。それが、ホルス
# speaker: eg_aziza
死んだ夫との子よ。……そこまで探しに行ったの、イシスは
# speaker: narrator
{heroine_name}は耳まで赤くしたまま、ガラスの箱のほうに向き直った。それから、横目でこちらを見た。
# speaker: heroine
# reaction: heroine,shy,blush
……今の話、聞かなかったことにしてね
* [「魚には、気をつける」と真顔で言う # option: fish_careful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        そういうところ……！　アズィーザさんが笑ってるから、よけいに恥ずかしいの
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        ……ふふ。ばか。王さまの前だってば
        # speaker: narrator
        アズィーザが口を押さえて、肩を揺らした。
    }
* [「探しに行くところが、すごいと思った」と言う # option: fish_search]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        ……うん。でも、わたしの顔が赤いの、話をそらしてごまかそうとしてない？
    - else:
        # speaker: heroine
        # emotion: serious
        ……うん。国じゅうだよ。トビになってまで
        # speaker: heroine
        # emotion: smile
        そこだけ聞いたら、いちばん、まっすぐな話かも
    }
* [黙って、彼女の赤い顔を見ている # option: fish_look]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,blush
        見ないで。……見ないでってば
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……見すぎ。これ、アズィーザさんのせいだからね
        # speaker: eg_aziza
        わたしは、魚の話をしただけよ
    }
-

# speaker: narrator
アズィーザは、王の箱の隣の、木の棺の前に移った。
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_coffin # exhibit_focus: 0.05 0.25 0.85 0.62
人の形をした大きな棺で、胸の上で両腕を交差させている。黄色い塗りが、あちこちはげていた。
# speaker: eg_aziza
# exhibit: eg_exhibit_cairo_nmec_coffin # exhibit_focus: 0.25 0.1 0.45 0.3
こっちは、彼の棺。……でも、もとは彼のじゃないの
# speaker: eg_aziza
# term: eg_term_horemheb
# exhibit: eg_exhibit_cairo_nmec_coffin
たぶん、ホルエムヘブっていう前の王さまのために作られた物
# speaker: eg_aziza
前の飾りを削って、黄色く塗り直したの。借り物なのよ。王さまなのに
# speaker: heroine
# emotion: teasing
恋人の棺、借り物なんですね
# speaker: eg_aziza
そう。いい男は、だいたいどこか借り物なの
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_docket # exhibit_focus: 0.15 0.28 0.68 0.46
交差した腕の下に、黒いインクの字が、何行も書き込まれていた。彫った字ではない。筆で、さらさらと書いた字だった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_docket # exhibit_focus: 0.3 0.05 0.36 0.24
いちばん上には、名前の輪が二つ。それも、インクの手書きだった。
# speaker: heroine
# reaction: heroine,surprised,question
何か書いてある。……落書き？
# speaker: eg_aziza
第三問。ここが、わたしのいちばん好きな所

::: quiz eg_cairo_nmec_coffin_docket
difficulty: medium
question: ラムセス2世の棺に、後の時代の神官が、筆とインクで書き込んだ字があります。何が書いてあるでしょう？
answer: 墓を荒らした者たちへの、呪いの言葉
answer: いつ、王のミイラをどこへ移し、葬り直したかの記録
answer: ラムセス2世の、百人近い子どもたちの名前
correct: 2
hint: 王のミイラは、亡くなってから一度では落ち着けませんでした。
right: 王家の谷の墓が荒らされたので、後の時代の神官たちは、王たちのミイラを墓から出し、布を巻き直して、場所から場所へ移しました。棺には、いつ、どこへ移し、葬り直したかが書き込まれています。この棺は、もとは別の王（たぶんホルエムヘブ）のために作られた物で、葬り直すときに使われました。ミイラは最後に、デイル・エル＝バハリの崖の隠し場所に、ほかの王たちといっしょに納められ、1881年に見つかりました。
wrong: 書いてあるのは、いつ王のミイラをどこへ移し、葬り直したかの記録です。墓が荒らされたので、後の時代の神官たちが、王たちのミイラを布で巻き直して移しました。ミイラは最後に、デイル・エル＝バハリの崖の隠し場所に納められ、1881年に見つかりました。
:::

# background: eg_bg_cairo_nmec
{ quiz_correct:
    # speaker: eg_aziza
    正解。……引っ越しの、伝票よ
- else:
    # speaker: heroine
    引っ越しの、記録……？
    # speaker: eg_aziza
    そう。伝票よ
}
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
三千年前の、伝票……！
# speaker: eg_aziza
王さまたちの谷が荒らされて、神官たちが、王さまを墓から出したの。ほどかれた包帯を、巻き直して
# speaker: eg_aziza
# exhibit: eg_exhibit_cairo_nmec_docket
それから、移した先と日付を、棺に書いた
# speaker: eg_aziza
一回じゃないのよ。お父さんのセティの墓に、しばらく親子で。それから、また別の所
# speaker: eg_aziza
最後は崖の隠し場所に、ほかの王さまたちと、ぎゅうぎゅうに
# speaker: eg_aziza
千八百八十一年に見つかって、船でカイロへ。博物館から博物館へ。パリへ行って、帰ってきて
# speaker: eg_aziza
それから五年前に、ここへ。夜の大通りを、金色の車で
# speaker: heroine
# emotion: serious
……ずっと、誰かが運んでくれてたんだ。三千年、ずっと
# speaker: eg_aziza
そう。……わたしが好きなのはね、本当は、そっちなの
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_docket # exhibit_focus: 0.15 0.28 0.68 0.46
アズィーザは、ガラス越しに、棺のインクの字を指でなぞるようにした。
# speaker: narrator
いちばん古い書き付けは薄れていて、その上に、次の書き付けが重ねて書いてある。
# speaker: eg_aziza
わたし、四十年、看護師だったの。夜勤ばっかり
# speaker: eg_aziza
夜勤の終わりに、次の人へ書き置きを残すのよ。何時に何をしたか、誰をどの部屋へ移したか
# speaker: eg_aziza
……書いておかないと、次の人が困るから
# speaker: eg_aziza
包帯を巻き直して、どこへ移したかを書いておく
# speaker: eg_aziza
……三千年前の神官さんたち、同業者だと思ったの。初めて、この字の意味を聞いたとき
# speaker: heroine
# emotion: smile
……それで、毎月
# speaker: eg_aziza
恋人に会いに来て、ついでに、同業者の字を見に来るの。どっちが「ついで」かは、秘密
# speaker: heroine
# emotion: teasing
ラムセスさんには、内緒にしておきます
# speaker: eg_aziza
お願いね。やきもち焼きなのよ。……自分は妻が何人もいるくせに
{
- quiz_score == 3:
    # speaker: eg_aziza
    三問とも正解。……合格よ。ラムセスのお友だちに入れてあげる
- quiz_score == 2:
    # speaker: eg_aziza
    二問正解。まあまあね。来月までに、魚の話を復習しておきなさい
- else:
    # speaker: eg_aziza
    試験は、また今度。……でも、ちゃんと聞いてくれたから、それでいいの
}

# speaker: narrator
部屋を出ると、アズィーザはもう一度、手鏡で前髪を直した。
# speaker: eg_aziza
あなたたちも、どこかへ運んだり運ばれたりするときは、ちゃんと書いておきなさいね
# speaker: eg_aziza
いつ、どこへ、誰と。……次の人が、困らないように
# speaker: narrator
「来月も来るから」とラムセスの部屋のほうへ手を振って、アズィーザは帰っていった。
# speaker: narrator
建物の外、湖のほとりのベンチに、並んで座った。
# speaker: heroine
# emotion: smile
……ねえ。わたしたちの旅にも、伝票、要らない？
# speaker: narrator
彼女は鞄から、入口で買った入場券を出した。裏は白い。ペンで、さらさらと書き始める。
# speaker: narrator
# letter: note
カイロ。文明博物館。ラムセス2世と、その恋人に会う。
# speaker: narrator
# letter: note
運んだ人：
# speaker: heroine
# emotion: teasing
……運んだ人の欄。誰の名前を書く？　今日ここまで連れてきたのは、どっち？
* [「二人で来た、と書いて」と言う # option: docket_both]
    # profile: honest
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        二人で。……うん、そうだね。ちょっとずるい答えだけど、まあいいか
    - else:
        # speaker: heroine
        # emotion: smile
        二人で。……そうだよね。どっちが運んだかじゃないよね
    }
    # speaker: narrator
    # letter: note
    運んだ人：{player_name}、{heroine_name}
* [「君が連れてきてくれた」と言う # option: docket_her]
    # profile: attentive
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,question
        わたし？　……そっか。じゃあ、今日の責任は、わたしだ
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……わたし？　そっか。じゃあ、わたしの名前。……次は、あなたが運んでね
    }
    # speaker: narrator
    # letter: note
    運んだ人：{heroine_name}
* [ペンを借りて、空欄に自分の名前を書く # option: docket_me]
    # profile: bold
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,question
        あ、書いちゃった。……わたし、運ばれてきた側なの？　ふうん
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        あ、書いた。……じゃあ、わたしは運ばれた側。ちゃんと次の行き先まで、運んでよね
    }
    # speaker: narrator
    # letter: note
    運んだ人：{player_name}
-
# speaker: narrator
彼女は入場券を、こちらの手のひらに押しつけた。
# speaker: heroine
# emotion: smile
なくさないでね。……三千年は、もたなくていいから
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    ……この先、どこかへ移るときも、ここに書き足していこうね。行き先と、日付と、二人の名前
- else:
    # speaker: heroine
    # emotion: smile
    アズィーザさん、来月も、あの長いすで前髪を直してるんだろうな
}
-> END
