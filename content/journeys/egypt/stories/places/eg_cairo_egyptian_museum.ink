INCLUDE modules.ink
-> DONE

// タハリールのエジプト考古学博物館の場所のファイル（単位3「博物館」。物語の設計 3章「呪いの最終章」・4章の推理クイズB）。
// 流れ：案内（前庭のマリエットの墓）→ 推理クイズB・矛盾追及（相手エドマンド。第1問の後に資料を選ぶ。観察はない）。
// 地図に出るのはルクソールをクリアした後（頭の # when: city luxor）。エドマンドには王家の谷で必ず会っているので、初対面の書き方はしない。
// 場面の意図：
// - 主張は「扉に呪いの言葉が刻まれていた」の一点だけ（クイズの担当の申し送り。「次々に死んだ」は第3問の前の台詞で言わせる）。
// - エドマンドは最初から呪いを信じていない。書けないのは、本当に書きたいのが墓を掘った職人の話だから（谷でハサンに聞いた出勤簿）。
//   結末は苦い：題は『ツタンカーメンの呪い』のまま。扉の段だけ消し、最後の章を職人の話にする。全部は書き直さない。
// - 彼女の見せ場は、自分の口で頼むこと（段階4）。ハサンの話はハサンに読んでもらって、と頼む。
//   北行きの列車で「いい話になるなら」と言っていたら（flag eg_luxor_let_edmund_write）、絵はがきの話を消して、と自分で頼む。
// - カーナーヴォン卿の死因は言わない（資料で書き方が違う）。「1923年4月、カイロで」まで。
// 事実の元：クイズの出典（文化 S02・S03）、sub E1 と Wikipedia「Egyptian Museum」（マリエットの墓と、24の胸像に囲まれた記念碑、
//   2021年の王のミイラの移送、ツタンカーメンの品の大エジプト博物館への移送）、ルクソール調査の小話4（職人の出勤簿 EA 5634）。

// ───── 観光案内（tourism/catalog.json の cairo_egyptian_museum の guideStoryId）。前庭。
=== eg_cairo_egyptian_museum_guide ===
# scene: guide
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
タハリール広場の車の音を背に、赤い壁の建物の前に出た。
# speaker: narrator
エジプト考古学博物館。1902年から、この国の古い宝を集めてきた館だ。
# speaker: heroine
# emotion: smile
赤い博物館……。入口のアーチ、すごく細かい飾りだね
# speaker: narrator
前庭には細長い池があり、その脇の庭に、学者たちの胸像がずらりと並んでいた。胸像に囲まれて、墓がひとつ据えられている。
# speaker: heroine
# emotion: surprised
博物館の庭に、お墓？
# speaker: narrator
彼女は携帯で調べて、画面を読み上げた。
# speaker: heroine
# term: eg_term_mariette
マリエットさん。この博物館のもとを作った、フランスの考古学者だって
# speaker: heroine
一生かけて集めた物のそばに、葬られたかったんだって。それで、ここに
# speaker: heroine
# emotion: worried
# term: eg_term_tutankhamun
でも、王さまたちのミイラは、もう別の博物館に引っ越したんだよね。ツタンカーメンの宝も、ギザへ
# speaker: heroine
# emotion: serious
……集めた本人だけ、ここに残ってるんだ
# speaker: narrator
墓の前の低い石の縁に、紙の束を広げている男がいた。風で飛ばないよう、紙の端を手帳とボールペンで押さえている。
# speaker: heroine
# emotion: surprised
あれ、あの人……
-> END

// ───── 推理クイズB・矛盾追及（battles/catalog.json の format: "B"、reasoning.roundIndex: 1）。knot の名前＝バトルID。
// 第1問（コレッリの手紙）→ 主張と資料 → 第2問（カーターは呪いを何と呼んだか。正しい資料から答えが出る）→ 第3問（58人のうち8人）。
=== eg_cairo_special_b_egyptian_museum ===
# scene: battle
# when: city luxor
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
近づくと、男は紙の束の一枚を手に取り、ひとりごとのように読み上げた。
# speaker: enemy
# cutin: name
さて。ここからが、呪いの話だ
# speaker: narrator
呪いの本の作家、エドマンドだった。原稿から顔も上げずに言い、それから、ようやくこちらを見た。
# speaker: enemy
おや、谷の二人じゃないか。ちょうどいい。証人がほしかったところだ
# speaker: enemy
最終章を、今日中にロンドンの出版社へ送る約束でね。証拠を、確かめてくれないか。君たちは、谷を見てきた
# speaker: heroine
# emotion: surprised
それで、ここで書いてるんですか？
# speaker: enemy
王の宝は、長いあいだこの館にあった。呪いの本の終わりを書くなら、ここだと思ってね
# speaker: enemy
……もう、ほとんどギザへ引っ越してしまったが
{ cond("flag eg_luxor_tut_tomb_entered"):
    # speaker: enemy
    谷では、王の墓に入ったんだったな。どうだった。背筋が冷えたか
    # speaker: heroine
    # emotion: smile
    暑かったです。……それと、思ったより小さかった
    # speaker: enemy
    小さい！　それは困る。呪いの墓は、大きくて暗くなくては
- else:
    # speaker: enemy
    谷で、王の墓には入らなかったのか。惜しい。中の空気を、聞かせてほしかったんだが
}
# speaker: enemy
わたしの本の第一章は、一通の手紙から始まる
# speaker: enemy
カーナーヴォン卿が死ぬ二週間前に、ニューヨークで載った手紙だ
# speaker: enemy
誰が、何を書いたか。君たちに分かるかな
-> quiz(1) ->
# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: enemy
    そのとおり。墓を掘ったわけでもない小説家が、恐ろしい罰がある、と書いた。わたしの同業者だよ
    # speaker: heroine
    # emotion: surprised
    掘った人じゃなくて、書く人が始めたんですね
- else:
    # speaker: enemy
    小説家の手紙だよ。マリー・コレッリ。封じた墓に入る者には、恐ろしい罰がある、とね
    # speaker: enemy
    墓を掘ったわけでもない、わたしの同業者だ
}
# speaker: enemy
だが、最終章の要は、手紙じゃない
-> eg_cairo_special_b_egyptian_museum_claim ->
# speaker: heroine
# emotion: serious
待ってください。扉に、刻まれていた……？
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_cairo_special_b_egyptian_museum_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_cairo_egyptian_museum
    # speaker: enemy
    それは別の話だ。わたしが言っているのは、あの墓の扉に何が刻まれていたか、だよ
    # speaker: heroine
    # emotion: worried
    扉の話……。墓を開けた人が、自分で残した言葉はないかな
    -> stop
}
# background: eg_bg_cairo_egyptian_museum
# speaker: narrator
エドマンドは資料を受け取ると、眼鏡を額に上げて読んだ。読み終えても、しばらく紙から目を離さなかった。
# speaker: enemy
……掘った本人の言葉か
# speaker: enemy
だが、掘った本人こそ、呪いを恐れていたはずだ。そうだろう？　ほかの誰よりも
-> quiz(2) ->
# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: enemy
    「たわごと」、か
    # speaker: narrator
    エドマンドは手帳を開いてボールペンを構え、それから、何も書かずに下ろした。
    # speaker: enemy
    恐れではなく、敬意と畏れ。……いい言葉だ。わたしの本には、一度も出てこない言葉だがね
- else:
    # speaker: enemy
    「たわごと」。カーターは、そう呼んだそうだ。恐れではなく、敬意と畏れだ、と
    # speaker: narrator
    エドマンドは手帳を開いてボールペンを構え、それから、何も書かずに下ろした。
}
{ cond("episode eg_cairo_main_saqqara"):
    # speaker: heroine
    本物の呪いの文なら、サッカラで聞きました。もっと古い、ふつうの人のお墓に。墓を守る神官に向けて書いてあるって
    # speaker: enemy
    ほう。それは使え——
    # speaker: narrator
    言いかけて、エドマンドは自分の口を押さえた。
}
# speaker: enemy
よろしい。扉の言葉は、なかった。認めよう
# speaker: enemy
だが、人は死んだ。墓に入った者が、次々に。そこは動かんぞ
-> quiz(3) ->
# background: eg_bg_cairo_egyptian_museum
{ quiz_correct:
    # speaker: enemy
    五十八人のうち、八人。……残りの五十人は、まだ生きていた
    # speaker: heroine
    # emotion: serious
    次々に、とは言えないですね
- else:
    # speaker: enemy
    五十八人のうち、八人だ。残りの五十人は、まだ生きていた
}
# speaker: enemy
最初に墓に入った一人、卿の娘は、1980年まで生きた。わたしの本では、二行で済ませた話だ
# speaker: narrator
エドマンドは、原稿の束を膝に置いた。いちばん上の頁に、太い字で「最終章　扉の言葉」とある。
# speaker: enemy
知っていたよ。全部
# speaker: heroine
# emotion: surprised
え？
# speaker: enemy
扉に何もなかったことも、八人のことも。三十年、呪いの本を書いてきた。知らないわけがない
# speaker: enemy
最終章が書けないのは、証拠が足りないからじゃない。……書きたいものが、別にあるからだ
# speaker: narrator
彼は手帳を開いた。谷で書き留めた頁らしい。走り書きの横に、線が二本引いてある。
# speaker: narrator
# letter: note
サソリにひどく刺された。だから、休んだ。
# speaker: enemy
谷のハサンに聞いた、墓を掘った職人の出勤簿だ。三千年前、休んだ理由が書いてある。目の病。サソリ。家の事情
# speaker: enemy
若いころ、一冊だけ、ああいう人たちの本を書いた。王ではなく、墓を掘った人の本だ
# speaker: enemy
……売れなかった。それで、呪いを書くようになった。呪いは売れる。新聞の頃から、ずっとだ
* [「その本、読んでみたいです」 # option: museum_want_to_read]
    # speaker: enemy
    もう、どこにも売っていないよ。わたしの家の棚に、三十冊ばかり眠っている
    # speaker: enemy
    ……眠っている、か。呪いの作家らしい言い方だな
* [「呪いの本は、嘘だったんですか」 # option: museum_ask_lie]
    # speaker: enemy
    嘘ではない。人が呪いを信じた、という本だ。信じた人は、本当にいた
    # speaker: enemy
    ……そう言い訳して、三十年だがね
* [黙って続きを待つ # option: museum_wait]
    # speaker: narrator
    エドマンドは、こちらが何も言わないのを確かめるように見て、ボールペンの先で、原稿の題をつついた。
-
# speaker: heroine
# emotion: serious
じゃあ、最後の章を、職人さんの話にするのは……
# speaker: enemy
題は変えられん。『ツタンカーメンの呪い』でなければ、出版社は一冊も刷らん
# speaker: narrator
エドマンドは原稿を一枚抜き出し、ボールペンで、上から下まで斜めに線を引いた。「扉の言葉」の頁だった。
{
- battle_score == 3:
    # speaker: enemy
    扉の段は、消す。最後の章は、出勤簿から始める。……題だけが嘘をつく本になるな
- battle_score == 2:
    # speaker: enemy
    扉の段は消す。最後の章は、墓を掘った人の話にする。全部は書き直さん。今日には間に合わんからな
- else:
    # speaker: enemy
    扉の段だけは、消す。最後の章は……墓を掘った人の話で、いってみるか。題は、そのままだ
}
{ cond("battle eg_luxor_special_b_deir_el_medina"):
    # speaker: heroine
    # emotion: smile
    職人さんの話なら、もう一つあります。西岸の村の跡で、小学校の先生が、子どもたちと劇の稽古をしてて
    # speaker: heroine
    穀物が届かなくて、職人さんたちが「私たちは飢えている」って叫んだ記録。子どもたち、声をそろえて言ってました
    # speaker: enemy
    ……書記が残した、あの座り込みか。名前だけは、知っていたが
    # speaker: narrator
    エドマンドは手帳を開いた。今度は、ボールペンを下ろさずに書いた。
}
# speaker: heroine
# emotion: serious
エドマンドさん。一つ、お願いしてもいいですか
# speaker: enemy
聞こう
# speaker: heroine
ハサンさんの話を書くなら、送る前に、ハサンさんに読んでもらってください。あの人の話だから
# speaker: enemy
今日中に送る約束なんだがね
# speaker: heroine
はい。それでも、お願いします
# speaker: narrator
エドマンドは長いこと彼女を見て、それから、手帳の隅に何か書きつけた。ハサンの名前に、二重の丸がついた。
{ cond("flag eg_luxor_let_edmund_write"):
    # speaker: narrator
    手帳をめくった先に、もう一つ、題を書いた頁があった。『割れた碑文の続き』。
    # speaker: heroine
    # emotion: serious
    それと……わたしたちの絵はがきの話は、消してください
    # speaker: enemy
    あれは、いちばんいい頁だ。ルクソールの駅で、君の連れはいいと言った
    # speaker: heroine
    この人は、いいって言いました。わたしは、まだ言っていません
    # speaker: heroine
    あの続きは、わたしが書きたいんです。誰かの本の中じゃなくて
    # speaker: narrator
    エドマンドは渋い顔でその頁を見ていたが、やがて、根もとから丁寧に破き取った。
    # speaker: enemy
    持っていきなさい。他人の話は、他人のものだ。……あの谷の男にも、そう言われる気がするよ
    # speaker: narrator
    {heroine_name}は破れた一枚を受け取り、四つにたたんで、鞄の奥にしまった。
- else:
    # speaker: enemy
    ルクソールの駅で、断られたのは正しかったな。他人の話は、他人のものだ
    # speaker: enemy
    ……あの谷の男にも、同じことを言われる気がするよ
}
# speaker: enemy
さて。今日のうちに送るなら、急いで書き直さんとな
# speaker: narrator
# leave: enemy
エドマンドは原稿をまとめて立ち上がり、マリエットの墓に、帽子を持ち上げる仕草だけして、門の方へ歩いていった。
# speaker: heroine
# emotion: smile
題は呪いのままでも、最後の章は、本当の話になるんだね
# speaker: heroine
……読んでみたいな。売れなくても
-> END

=== eg_cairo_special_b_egyptian_museum_claim ===
# background: eg_bg_cairo_egyptian_museum
# speaker: enemy
最終章の要は、これだ。墓の扉には、王の眠りを妨げる者への、呪いの言葉が刻まれていた
->->

=== eg_cairo_special_b_egyptian_museum_press ===
# background: eg_bg_cairo_egyptian_museum
# speaker: enemy
手紙が載ってから、新聞は飛ぶように売れた。王の墓で呪いが見つかった、と書いた新聞まであった
# speaker: enemy
卿が死んだのは1923年4月、ここカイロでだ。扉の言葉がなければ、話がつながらん
# speaker: heroine
その言葉を、自分の目で見た人は、誰なんですか
->->
