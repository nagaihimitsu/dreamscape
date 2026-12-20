INCLUDE modules.ink
-> DONE

// 国立エジプト文明博物館のデート「ラムセスの恋人」。開くのは大エジプト博物館（本筋）の後。
// 芯：ラムセス2世を「恋人」と呼んで毎月会いに来るアズィーザ（元・夜勤の看護師）。棺の書き付け＝神官のミイラの引っ越しの記録を、夜勤の申し送りと重ねている。
// クイズは2問（鼻の黒コショウ・棺の書き付け）。噛み合いは1回（入場券の裏の「伝票」の、運んだ人の欄）。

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
大エジプト博物館で見上げた、あの大きな石の王さま。その本人が、ここにいるんだって。像じゃなくて、三千年前に生きていた本人だよ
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
# term: eg_term_scarf
# term: eg_term_henna
王のミイラが並ぶ部屋の手前の長いすで、よそ行きの服の年配の女の人が、手鏡をのぞいていた。スカーフの縁から、ヘンナで染めた赤い前髪がのぞいている。
# speaker: eg_aziza
# unnamed
ちょっと、そこのお嬢さん。わたしの前髪、曲がってない？
# speaker: heroine
# reaction: heroine,surprised,question
えっ……あ、はい。まっすぐです。きれいな赤ですね
# speaker: eg_aziza
# unnamed
今朝、染め直したの。今日は、恋人に会う日だから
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
わたしはアズィーザ。毎月一回、彼に会いに来てるの。紹介してあげる
# speaker: narrator
部屋の中には、ガラスの箱が並んでいた。どの箱にも、布に包まれた小さな体が横たわっている。アズィーザは迷わず、ラムセス2世の札のある箱の前へ行った。
# speaker: eg_aziza
# local_word: eg_cairo_word_ahlan
アハラン、ラムセス。今月も来たわよ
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
それに、彼は赤毛なの。染めたんだろうと言われてたけど、調べたら生まれつきだったんですって。わたしの赤は、毎月の努力だけど
# speaker: eg_aziza
見て、あの鼻。三千年たっても、形が崩れてないでしょ。……ファンの試験よ。どうしてだか、分かる？

::: quiz eg_cairo_nmec_pepper
difficulty: easy
question: ミイラにするとき、ラムセス2世の鼻の穴には、ある物が詰められました。何でしょう？
answer: 小さな金の玉。鼻の穴を金でふさいだ
answer: 黒コショウの粒。はるか遠くから運ばれてきた香辛料
answer: 乾かしたハスの花びら。来世でもよい香りがするように
correct: 2
hint: 今もたいていの台所にある物です。そのころのエジプトでは、とれませんでした。
right: 鼻の穴には、黒コショウの粒が詰められていました。鼻の形を保つためだったとも言われます。黒コショウはインドの南西の海岸でとれる物で、どうやってナイルまで届いたのかは、よく分かっていません。
wrong: 詰められていたのは、黒コショウの粒でした。鼻の形を保つためとも言われます。インドの南西の海岸でとれる物で、どうやってナイルまで届いたのかは、よく分かっていません。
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
インドから海を渡って、王さまの鼻まで来たんだ。スパイスの長い旅の終点が、ここなんだね
# speaker: eg_aziza
くしゃみが出そうでしょ。わたし、ここに来ると毎回ちょっと出るの。気のせいだろうけど
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_coffin # exhibit_focus: 0.05 0.25 0.85 0.62
アズィーザは、隣の木の棺の前に移った。人の形をした大きな棺で、胸の上で両腕を交差させている。黄色い塗りが、あちこちはげていた。
# speaker: eg_aziza
# term: eg_term_horemheb
# exhibit: eg_exhibit_cairo_nmec_coffin # exhibit_focus: 0.25 0.1 0.45 0.3
こっちは彼の棺。でも、もとは彼の物じゃないの。もっと前の王さま、ホルエムヘブの棺の飾りを削って、塗り直して使ったのよ
# speaker: heroine
# emotion: teasing
恋人の棺なのに、借り物なんですね
# speaker: eg_aziza
そう。いい男って、たいていどこかに借り物があるものなの
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_docket # exhibit_focus: 0.15 0.28 0.68 0.46
交差した腕の下に、黒いインクの字が何行も書き込まれていた。彫った字ではなく、筆でさらさらと書いた字だった。
# speaker: heroine
# reaction: heroine,surprised,question
何か書いてある。……落書きかな？
# speaker: eg_aziza
第二問。ここが、わたしのいちばん好きな所なの

::: quiz eg_cairo_nmec_coffin_docket
difficulty: medium
question: ラムセス2世の棺には、後の時代の神官が筆で書き込んだ字があります。何が書いてあるでしょう？
answer: 墓を荒らした者たちへの、呪いの言葉
answer: いつ、王のミイラをどこへ移し、葬り直したかの記録
answer: ラムセス2世の、百人近い子どもたちの名前
correct: 2
hint: 王のミイラは、亡くなった後、一つの場所でずっと眠っていられたわけではありませんでした。
right: 王家の谷の墓が荒らされたので、後の時代の神官たちは、王たちのミイラを布で巻き直し、場所から場所へ移しました。棺には、いつ、どこへ移したかが書いてあります。最後は崖の隠し場所に納められ、1881年に見つかりました。
wrong: 書いてあるのは、いつ王のミイラをどこへ移し、葬り直したかの記録です。墓が荒らされたので、神官たちがミイラを布で巻き直して移しました。最後は崖の隠し場所に納められ、1881年に見つかりました。
:::

# background: eg_bg_cairo_nmec
{ quiz_correct:
    # speaker: eg_aziza
    正解。つまり、引っ越しの伝票よ
- else:
    # speaker: eg_aziza
    ミイラの引っ越しの記録。つまり、引っ越しの伝票よ
}
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
三千年前の引っ越しの伝票……！
# speaker: eg_aziza
# exhibit: eg_exhibit_cairo_nmec_docket
お墓が荒らされたから、神官たちが王さまたちを墓から出して、ほどかれた包帯を巻き直したの。それから、移した先と日付を、棺に書いたのよ
# speaker: eg_aziza
引っ越しは一回じゃないの。崖の隠し場所にぎゅうぎゅう詰めにされて、見つかって、博物館から博物館へ。五年前にここへ来たときは、夜の大通りを金色の車で通ったのよ
# speaker: heroine
# emotion: serious
……三千年ずっと、誰かが運んでくれてたんだね
# speaker: eg_aziza
そう。わたしが本当に好きなのはね、運んだ人たちのほうなの
# speaker: narrator
# exhibit: eg_exhibit_cairo_nmec_docket # exhibit_focus: 0.15 0.28 0.68 0.46
アズィーザはガラスの上から、棺のインクの字を指でなぞった。
# speaker: eg_aziza
わたし、四十年、看護師をしてたの。夜勤ばっかり。夜勤の終わりには、次の人に書き置きを残すのよ。包帯を替えたか、誰をどの部屋へ移したか
# speaker: eg_aziza
書いておかないと、次の人が困るから。……初めてこの字の意味を聞いたとき、三千年前の神官さんたちは、わたしの同業者だと思ったの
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
- quiz_score == 2:
    # speaker: eg_aziza
    二問とも正解。合格よ。ラムセスのファンの仲間に入れてあげる
- quiz_score == 1:
    # speaker: eg_aziza
    一問正解。まあまあね。来月までに、復習しておきなさい
- else:
    # speaker: eg_aziza
    試験は、また今度ね。でも、わたしの話をちゃんと聞いてくれたから、それでいいの
}
# speaker: eg_aziza
あなたたちも、どこかへ行くときは、ちゃんと書いておきなさいね。いつ、どこへ、誰と行ったか
# speaker: narrator
アズィーザはラムセスの箱に「来月も来るから」と手を振って、帰っていった。
# speaker: narrator
建物を出て、湖のほとりのベンチに並んで座ると、彼女は鞄から入場券を出した。裏は白紙になっている。
# speaker: heroine
# emotion: smile
ねえ。わたしたちの旅にも、伝票を書かない？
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
# speaker: heroine
# emotion: smile
はい。なくさないでね。……三千年も取っておかなくていいけど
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
