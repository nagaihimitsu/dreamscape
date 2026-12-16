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
description: 王のミイラの部屋で、ラムセス2世を恋人と呼ぶ女の人に会った。王の棺には、神官たちがミイラを移したときの記録が書いてある。それをまねて、入場券の裏に今日の「伝票」を書いた。
:::

::: exhibit eg_exhibit_cairo_nmec_coffin
name: ラムセス2世の棺
place: 国立エジプト文明博物館
description: 杉の木で作った、人の形をした棺です。頭には王の頭巾をかぶり、額にはコブラ、あごには編んだひげが付いています。胸の上で交差させた手には、王のしるしの杖とからざおを持っています。
description: この棺は、もとはラムセス2世のために作られた物ではありません。もっと前の王、ホルエムヘブのために作られた棺だと考えられています。その飾りをていねいに削り落とし、全体を黄色く塗り直して使ったのです。その黄色い塗りも、今はほとんどはげ落ちています。
description: 1881年、デイル・エル＝バハリの崖の隠し場所で、ほかの王や王妃たちの棺といっしょに見つかりました。
photo_note: 1909年の目録の写真です（ふたの上半分）
image: eg_img_cairo_nmec_coffin_lid
:::

::: exhibit eg_exhibit_cairo_nmec_docket
name: 棺の書き付け
place: 国立エジプト文明博物館
description: ラムセス2世の棺のふたには、黒いインクで、ラムセスの名前を囲んだ輪が二つと、書き付け（短い記録）が書かれています。彫った字ではありません。神官が筆で書いた、ヒエラティック（ヒエログリフを崩した、速く書ける字）です。
description: 書き付けは三つあります。二つはふたの体の部分に、一つは頭の後ろに書かれています。いちばん古いものは、第20王朝の終わりごろ、大神官ヘリホルの時代の物です。洗い流されたように薄れていて、その上に次の書き付けが重ねて書かれています。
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
# term: eg_term_fustat
フスタートにある、国立エジプト文明博物館に来た。建物の前の湖に、白っぽい空が映っている。
# speaker: heroine
# emotion: smile
大エジプト博物館の大広間に、見上げるくらい大きな石の王さまの像があったでしょ。あの王さま本人が、ここにいるんだって
# speaker: heroine
# emotion: serious
像じゃなくて、本人だよ。三千年前に、ほんとうに生きていた人なの
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: teasing
    王さまに会う前に、髪が変じゃないか見てくれる？　……なんてね
    # speaker: narrator
    そう言いながら、彼女はガラスの扉に映った前髪を、本当に指で直していた。
- else:
    # speaker: narrator
    彼女は入口の前で、一度だけ深く息を吸った。
}
# speaker: narrator
# term: eg_term_mummy
王のミイラが並ぶ部屋の手前に、長いすが一つ置いてあった。
# speaker: narrator
そこに年配の女の人が座って、手鏡をのぞいていた。よそ行きの、きちんとした服を着ている。
# speaker: narrator
# term: eg_term_scarf
# term: eg_term_henna
スカーフの縁から、ヘンナで染めた赤い前髪が少しのぞいていた。
# speaker: eg_aziza
# unnamed
ちょっと、そこのお嬢さん。わたしの前髪、曲がってない？
# speaker: heroine
# reaction: heroine,surprised,question
えっ……あ、はい。まっすぐです。きれいな赤ですね
# speaker: eg_aziza
# unnamed
ヘンナで染めてるの。今朝、染め直したのよ。今日は、会う日だから
# speaker: heroine
どなたかと待ち合わせですか？
# speaker: eg_aziza
# unnamed
ええ。恋人とね
# speaker: narrator
女の人は手鏡をぱちんと閉じると、ミイラの部屋の入口をあごで指した。
# speaker: eg_aziza
# unnamed
この中にいるの。もっとも、三千二百年くらい前に死んじゃった人だけど
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
# term: eg_term_ramesses_ii
……もしかして、ラムセス2世ですか？
# speaker: eg_aziza
# introduce: eg_aziza
わたしはアズィーザ。毎月一回、彼に会いに来てるの。あなたたち、ここは初めて？　じゃあ、紹介してあげる

# speaker: narrator
部屋の中には、ガラスの箱が間をあけて並んでいた。どの箱にも、布に包まれた小さな体が横たわり、王の名前の札が添えてある。
# speaker: narrator
アズィーザは迷わず、一つの箱の前へ行った。札には、ラムセス2世と書いてある。
# speaker: eg_aziza
# local_word: eg_cairo_word_ahlan
アハラン、ラムセス。今月も来たわよ
# speaker: narrator
「アハラン」は、アラビア語の「こんにちは」だ。恋人の家を訪ねたときのような声だった。
# speaker: heroine
# emotion: serious
……思ってたより、ずっと小さい。大広間で見上げた、あの像と同じ人なんだね
# speaker: eg_aziza
背は百七十センチくらい。あなたの彼と、だいたい同じね
{ cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……はい、彼です。……たぶん
    # speaker: eg_aziza
    たぶん、ね。いいわね、その「たぶん」
- else:
    # speaker: heroine
    # reaction: heroine,shy,blush
    か、彼じゃないです。旅の相棒です
    # speaker: eg_aziza
    相棒ね。ラムセスも、最初はわたしのことをそう呼んでたわ。……たぶんね
}
# speaker: eg_aziza
彼は九十歳くらいまで生きたの。王さまだったのは六十七年。……見て、あの鼻
# speaker: narrator
乾いて小さくなった顔の真ん中で、鼻だけが高く、形よく通っている。
# speaker: eg_aziza
三千年たっても、あの形のままなの。どうして崩れないか、分かる？
# speaker: eg_aziza
ファンの試験よ。わたしの恋人のことを、どれだけ知ってるか試してあげる

::: quiz eg_cairo_nmec_pepper
difficulty: easy
question: ラムセス2世のミイラは、鼻が高いまま残っています。ミイラにするとき、鼻の穴にある物が詰められていました。何でしょう？
answer: 小さな金の玉。鼻の穴を金でふさいだ
answer: 黒コショウの粒。はるか遠くから運ばれてきた香辛料
answer: 乾かしたハスの花びら。来世でもよい香りがするように
correct: 2
hint: 今もたいていの台所にある物です。そのころのエジプトでは、とれませんでした。
right: ラムセス2世の鼻の穴には、黒コショウの粒が詰められていました。ミイラにするときの儀式の一つで、鼻の形を保つためだったとも言われます。黒コショウは、インドの南西の海岸でとれる物です。三千二百年前に、どうやってナイルまで届いたのかは、よく分かっていません。
wrong: 詰められていたのは、黒コショウの粒でした。鼻の形を保つためだったとも言われます。黒コショウはインドの南西の海岸でとれる物で、どうやってナイルまで届いたのかは、よく分かっていません。
:::

# background: eg_bg_cairo_nmec
{ quiz_correct:
    # speaker: eg_aziza
    正解。あなたたち、見込みがあるわね
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    # term: eg_term_pepper
    黒コショウ……！　王さまの鼻に入ってたの？
}
# speaker: heroine
# reaction: heroine,happy,sparkle
インドから海を渡って、王さまの鼻まで来たんだ。三千年前のスパイスの長い旅は、ここで終わったんだね
# speaker: eg_aziza
くしゃみが出そうでしょ。わたし、ここに来ると毎回ちょっと出るの。気のせいだろうけど

# speaker: narrator
アズィーザは、スカーフからのぞく赤い前髪を、指でつまんでみせた。
# speaker: eg_aziza
それから、髪の毛。彼はね、赤毛なの
# speaker: heroine
赤毛？
# speaker: eg_aziza
最初にミイラの布をほどいた学者は、ヘンナで染めたんだろうって書いたの。わたしと同じね
# speaker: eg_aziza
でも、あとでパリで髪の根もとを顕微鏡で調べたら、もとから赤かったんですって
# speaker: eg_aziza
生まれつきの赤毛よ。わたしの赤は、毎月の努力だけど
# speaker: heroine
パリで？
# speaker: eg_aziza
一九七六年に、ミイラの傷みがひどくなってね。パリまで治療に行ったの
# speaker: eg_aziza
空港には兵隊さんが並んで、王さまとして迎えたのよ
# speaker: eg_aziza
パスポートも作ってもらったの。職業の欄には「王（故人）」って書いてあったのよ
# speaker: heroine
# reaction: heroine,teasing_big,music
王（故人）……！
# speaker: narrator
彼女は吹き出しかけて、あわてて口を押さえた。
# speaker: eg_aziza
……本当はね、パスポートなんて作ってないの
# speaker: eg_aziza
ミイラを運ぶための書類の山を、フランス語で「パスポール」、つまりパスポートって呼んだだけ
# speaker: eg_aziza
でも、わたしの中では、彼はちゃんとパスポートを持ってるの。写真つきのをね
# speaker: heroine
# emotion: smile
その写真、どんな顔で写ってるんだろう
# speaker: eg_aziza
今と同じ顔よ。彼はずっと同じ顔なの。そこがいいのよ

# speaker: eg_aziza
# term: eg_term_set
# term: eg_term_osiris
赤い髪はね、昔のエジプトでは、セトの色だったの。オシリスを殺した神さまの色よ
# speaker: eg_aziza
# term: eg_term_seti1
彼のお父さんの名前はセティ。「セトの人」っていう意味なの
# speaker: eg_aziza
彼には妻が何人もいて、子どもは百人近くいた。自分の娘とまで結婚したのよ。悪い男の家系ね
# speaker: heroine
# emotion: teasing
アズィーザさん、悪い男の人が好きなんですね
# speaker: eg_aziza
好きよ。悪いところには目をつぶってるの
# speaker: eg_aziza
それにね、ここに寝てる王さまたちは、みんなオシリスのまねをしてるんだから
# speaker: heroine
オシリスって……体をばらばらにされた神さま、ですよね
# speaker: eg_aziza
そう。セトはお兄さんのオシリスを殺して、体を十四に切り分けて、国じゅうにばらまいたの
# speaker: eg_aziza
# term: eg_term_isis
# term: eg_term_nephthys
オシリスの妻のイシスは、妹のネフティスと二人でトビになって、泣きながら空から夫の体を探したの
# speaker: eg_aziza
見つけた体を一つずつ拾って、つなぎ合わせて、布で巻いたのよ
# speaker: eg_aziza
それが、いちばん最初のミイラ。ばらばらにされた体を、もう一度ひとつにしておくためのものなの
# speaker: heroine
# emotion: serious
……だから、ここの王さまたちも布で包まれてるんだ。もう、ばらばらにならないように
# speaker: eg_aziza
第二問。ここからは、大人の問題よ

::: quiz eg_cairo_nmec_osiris_piece
difficulty: medium
question: ギリシャの書き手プルタルコスが伝える、オシリスの神話の問題です。イシスはばらばらにされた夫の体を集めましたが、一か所だけ、どうしても見つかりませんでした。体のどこでしょう？
answer: 心臓。セトが食べてしまったので、イシスは石の心臓を入れた
answer: 男の人の大事な所。川の魚に食べられてしまったので、イシスは代わりを作った
answer: 頭。海まで流されてしまったので、イシスは像の頭を作った
correct: 2
hint: 見つからなかった部分は、川の中に落ちました。プルタルコスは、エジプトの人がある物を食べなかった理由も、この話で説明しています。
right: プルタルコス（1〜2世紀のギリシャの人）によると、男根だけは川に投げ込まれ、魚に食べられてしまいました。イシスは代わりを作り、それを聖なるものとしました。エジプトの人が魚を口にしなかった理由として、この話が語られます。ただ、エジプトに残る古い資料では、男根は無事に見つかります。イシスは鳥の姿になり、翼であおいで夫に息を吹き込み、夫と交わって、息子ホルスを身ごもりました。
wrong: 見つからなかったのは、男根でした。プルタルコスによると、川に投げ込まれて魚に食べられたので、イシスは代わりを作りました。エジプトに残る古い資料では、男根は無事に見つかり、イシスは鳥の姿で夫に息を吹き込んで、息子ホルスを身ごもります。
:::

# background: eg_bg_cairo_nmec
{ quiz_correct:
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……当たっちゃった。当たったけど、答えは声に出して言わないからね
- else:
    # speaker: heroine
    # reaction: heroine,surprised_big,exclamation
    さ、魚に食べられたの……！？
}
# speaker: eg_aziza
大事な所を食べた魚は、それから、食べてはいけない魚になったんですって。魚のほうも、いい迷惑よね
# speaker: heroine
# reaction: heroine,exasperated,sweat
王さまの前でする話ですか、これ
# speaker: eg_aziza
王さまの前だからこそよ。ここの男たちはみんな、オシリスになりたくて布に包まれたんだから
# speaker: eg_aziza
それにね、エジプトに残る古い話では、ちゃんと見つかるの
# speaker: eg_aziza
# term: eg_term_horus
イシスは鳥の姿になって、翼であおいで夫に息を吹き込んだ。そして、子どもを授かったの。それがホルスよ
# speaker: eg_aziza
死んだ夫との子どもよ。イシスは、そこまで夫をあきらめなかったの
# speaker: narrator
{heroine_name}は耳まで赤くなったまま、ガラスの箱のほうに向き直った。それから、横目でこちらを見た。
# speaker: heroine
# reaction: heroine,shy,blush
……今の話、聞かなかったことにしてね
* [「魚には気をつける」と真顔で言う # option: fish_careful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        もう、そういうところ……！　アズィーザさんが笑ってるから、よけいに恥ずかしいの
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        ……ふふ。ばか。王さまの前だってば
        # speaker: narrator
        アズィーザが口を押さえて、肩を揺らして笑った。
    }
* [「イシスが夫を探し続けたところが、すごいと思った」と言う # option: fish_search]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        ……うん。でも、それ、わたしの顔が赤いのを見て、話をそらそうとしてない？
    - else:
        # speaker: heroine
        # emotion: serious
        ……うん。国じゅうを探したんだよ。トビになってまで
        # speaker: heroine
        # emotion: smile
        そこだけ聞いたら、すごくまっすぐな恋の話かもね
    }
* [黙って、彼女の赤くなった顔を見ている # option: fish_look]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,blush
        見ないで。……見ないでってば
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……見すぎ。顔が赤いのは、アズィーザさんのせいだからね
        # speaker: eg_aziza
        わたしは、魚の話をしただけよ
    }
-

# speaker: narrator
アズィーザは、王のガラスの箱の隣にある、木の棺の前に移った。
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_coffin # exhibit_focus: 0.05 0.25 0.85 0.62
人の形をした大きな棺で、胸の上で両腕を交差させている。黄色い塗りが、あちこちはげていた。
# speaker: eg_aziza
# exhibit: eg_exhibit_cairo_nmec_coffin # exhibit_focus: 0.25 0.1 0.45 0.3
こっちは彼の棺。でも、もとは彼の物じゃないの
# speaker: eg_aziza
# term: eg_term_horemheb
# exhibit: eg_exhibit_cairo_nmec_coffin
たぶん、ホルエムヘブっていう、もっと前の王さまのために作られた棺なの
# speaker: eg_aziza
もとの飾りを削って、黄色く塗り直して使ったの。王さまなのに、借り物なのよ
# speaker: heroine
# emotion: teasing
恋人の棺なのに、借り物なんですね
# speaker: eg_aziza
そう。いい男って、たいていどこかに借り物があるものなの
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_docket # exhibit_focus: 0.15 0.28 0.68 0.46
交差した腕の下に、黒いインクの字が何行も書き込まれていた。彫った字ではなく、筆でさらさらと書いた字だった。
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_docket # exhibit_focus: 0.3 0.05 0.36 0.24
いちばん上には、名前を囲んだ輪が二つある。それもインクの手書きだった。
# speaker: heroine
# reaction: heroine,surprised,question
何か書いてある。……落書きかな？
# speaker: eg_aziza
第三問。ここが、わたしのいちばん好きな所なの

::: quiz eg_cairo_nmec_coffin_docket
difficulty: medium
question: ラムセス2世の棺には、後の時代の神官が筆とインクで書き込んだ字があります。何が書いてあるでしょう？
answer: 墓を荒らした者たちへの、呪いの言葉
answer: いつ、王のミイラをどこへ移し、葬り直したかの記録
answer: ラムセス2世の、百人近い子どもたちの名前
correct: 2
hint: 王のミイラは、亡くなった後、一つの場所でずっと眠っていられたわけではありませんでした。
right: 王家の谷の墓が荒らされたので、後の時代の神官たちは、王たちのミイラを墓から出し、布を巻き直して、場所から場所へ移しました。棺には、いつ、どこへ移し、葬り直したかが書き込まれています。この棺は、もとは別の王（たぶんホルエムヘブ）のために作られた物で、葬り直すときに使われました。ミイラは最後に、デイル・エル＝バハリの崖の隠し場所に、ほかの王たちといっしょに納められ、1881年に見つかりました。
wrong: 書いてあるのは、いつ王のミイラをどこへ移し、葬り直したかの記録です。墓が荒らされたので、後の時代の神官たちが、王たちのミイラを布で巻き直して移しました。ミイラは最後に、デイル・エル＝バハリの崖の隠し場所に納められ、1881年に見つかりました。
:::

# background: eg_bg_cairo_nmec
{ quiz_correct:
    # speaker: eg_aziza
    正解。つまり、引っ越しの伝票よ
- else:
    # speaker: heroine
    ミイラの引っ越しの記録……？
    # speaker: eg_aziza
    そう。引っ越しの伝票よ
}
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
三千年前の引っ越しの伝票……！
# speaker: eg_aziza
王家の谷のお墓が荒らされたから、神官たちが王さまたちを墓から出したの
# speaker: eg_aziza
ほどかれた包帯を、きれいに巻き直してね
# speaker: eg_aziza
# exhibit: eg_exhibit_cairo_nmec_docket
それから、どこへ移したかと日付を、棺に書いたの
# speaker: eg_aziza
引っ越しは一回じゃないのよ。しばらくはお父さんのセティのお墓に、親子でいっしょにいた。それから、また別の所へ
# speaker: eg_aziza
最後は崖の隠し場所に、ほかの王さまたちとぎゅうぎゅう詰めで入れられたの
# speaker: eg_aziza
千八百八十一年に見つかって、船でカイロへ運ばれたの
# speaker: eg_aziza
それから、博物館から博物館へ。パリへ行って、また帰ってきて
# speaker: eg_aziza
五年前に、ここへ来たの。夜の大通りを、金色の車に乗ってね
# speaker: heroine
# emotion: serious
……三千年ずっと、誰かが運んでくれてたんだね
# speaker: eg_aziza
そう。わたしが本当に好きなのはね、運んだ人たちのほうなの
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_docket # exhibit_focus: 0.15 0.28 0.68 0.46
アズィーザはガラスの上から、棺のインクの字を指でなぞった。
# speaker: narrator
いちばん古い書き付けは薄れていて、その上に次の書き付けが重ねて書いてあった。
# speaker: eg_aziza
わたし、四十年間、看護師をしてたの。夜勤ばっかりだった
# speaker: eg_aziza
夜勤の終わりには、次の人に書き置きを残すのよ。何時に何をしたか、誰をどの部屋へ移したか
# speaker: eg_aziza
書いておかないと、次の人が困るから
# speaker: eg_aziza
看護師も、包帯を巻き直して、患者さんをどこへ移したかを書いておくの
# speaker: eg_aziza
初めてこの字の意味を聞いたとき、三千年前の神官さんたちは、わたしの同業者だと思ったの
# speaker: heroine
# emotion: smile
……それで、毎月ここに来てるんですね
# speaker: eg_aziza
恋人に会いに来て、ついでに同業者の字を見に来るの。どっちが「ついで」かは、秘密よ
# speaker: heroine
# emotion: teasing
ラムセスさんには、内緒にしておきます
# speaker: eg_aziza
お願いね。彼、やきもち焼きなのよ。自分は妻が何人もいるくせにね
{
- quiz_score == 3:
    # speaker: eg_aziza
    三問とも正解。合格よ。ラムセスのファンの仲間に入れてあげる
- quiz_score == 2:
    # speaker: eg_aziza
    二問正解。まあまあね。来月までに、魚の話を復習しておきなさい
- else:
    # speaker: eg_aziza
    試験は、また今度ね。でも、わたしの話をちゃんと聞いてくれたから、それでいいの
}

# speaker: narrator
部屋を出ると、アズィーザはもう一度、手鏡で前髪を直した。
# speaker: eg_aziza
あなたたちも、誰かを運んだり、誰かに運ばれたりするときは、ちゃんと書いておきなさいね
# speaker: eg_aziza
いつ、どこへ、誰と行ったか。次の人が困らないようにね
# speaker: narrator
アズィーザはラムセスの部屋のほうへ「来月も来るから」と手を振って、帰っていった。
# speaker: narrator
建物を出て、湖のほとりのベンチに二人で並んで座った。
# speaker: heroine
# emotion: smile
ねえ。わたしたちの旅にも、伝票を書かない？
# speaker: narrator
彼女は鞄から、入口で買った入場券を出した。裏は白紙になっている。そこにペンで、さらさらと書き始めた。
# speaker: narrator
# letter: note
カイロ。文明博物館。ラムセス2世と、その恋人に会う。
# speaker: narrator
# letter: note
運んだ人：
# speaker: heroine
# emotion: teasing
「運んだ人」の欄には、誰の名前を書く？　今日ここまで連れてきたのは、どっち？
* [「二人で来たんだから、二人の名前を書いて」と言う # option: docket_both]
    # profile: honest
    # memory: eg_cairo_date_nmec_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        二人で、か。……うん、そうだね。ちょっとずるい答えだけど、まあいいか
    - else:
        # speaker: heroine
        # emotion: smile
        二人で、か。……そうだよね。どっちが運んだかなんて、関係ないよね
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
        わたし？　……そっか。じゃあ、今日のことは、わたしの責任だね
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……わたし？　そっか。じゃあ、わたしの名前を書くね。次は、あなたが運んでね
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
        あ、書いた。じゃあ、わたしは運ばれた側だね。次の行き先まで、ちゃんと運んでよね
    }
    # speaker: narrator
    # letter: note
    運んだ人：{player_name}
-
# speaker: narrator
彼女は入場券を、こちらの手のひらに押しつけた。
# speaker: heroine
# emotion: smile
なくさないでね。……三千年も取っておかなくていいけど
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: shy
    この先、どこかへ移るときも、ここに書き足していこうね。行き先と日付と、二人の名前を
- else:
    # speaker: heroine
    # emotion: smile
    アズィーザさん、来月もあの長いすで、前髪を直してるんだろうな
}
-> END
