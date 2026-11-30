INCLUDE modules.ink
-> DONE

// デイル・エル＝メディーナの場所のファイル（拡張の単位 U5。設計 EXPANSION_DESIGN 2.4 の推理クイズB「私たちは飢えている」）。
// 流れ：案内（職人の村の跡と、劇の稽古の声）→ 推理クイズB・矛盾追及（相手ラシャ。第1問の後に資料を選ぶ。観察はない）。
// 地図に出るのは王家の谷の本筋の後（頭の # when:）。谷でハサンに「墓を掘ったのは近くの村の職人だ」と聞いている。
// 場面の意図：
// - ラシャの主張は「職人たちは一度も不平を言わなかった」の一点。正しい資料は書記の記録（トリノのパピルス）だけ。
//   出勤簿は「休んだ」記録、村は「どこに住んだか」、書記は「誰が書いたか」で、どれも不平を言ったかには答えない。
// - ラシャはストライキを知っていた。図書室にその本を置いたのも自分。言わせる勇気はなく、読ませる勇気だけがあった。
//   結末は苦い：劇の終わりの一礼は変えない。真ん中に一度だけ、子どもたちが叫ぶ場面を入れる。校長に何と言うかは決めない。
// - 彼女の見せ場（段階3）：「言っていいことを言わないと、なかったことになっちゃう」を、誰にでもなく自分に言う。
//   北行きの列車の「それは、わたしが言いたかった」の手前。ラシャの代わりに台本を決めない。
// - 第2問の後、子どもたちと一緒に「私たちは飢えている！」と言う所に、ミニゲーム「一緒に言う」（say_together）。
// - 言わないこと：「最古のストライキ」（三千年前のストライキの記録、まで）、月の名（訳で違う）、今の労働争議・先生の給料。
//   図書室の本は架空。村の跡の看板に何が書いてあるかは確かめていないので、看板の話にしない。
// 事実の元：クイズとケース資料の出典（トリノ・エジプト博物館のストライキ・パピルス、ハンブルク大学の EA 5634 の記事、
//   Wikipedia「Deir el-Medina」）、地点の出典（travel/luxor.json の luxor_deir_el_medina）。

// ───── 観光案内（tourism/catalog.json の luxor_deir_el_medina の guideStoryId）。村の跡。
=== eg_luxor_deir_el_medina_guide ===
# scene: guide
# person: eg_rasha
# person: eg_khaled
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
西岸の丘のあいだの、小さな谷間に、村の跡があった。
# speaker: narrator
腰ほどの高さの壁が、細い道の両側に、ぎっしりと並んでいる。石の土台の上に、日干し煉瓦を積んだ壁だ。
# speaker: heroine
# emotion: surprised
屋根はないけど、ちゃんと家の形だね。ここが台所で、ここが……寝る部屋かな
# speaker: narrator
彼女は壁の切れ目から一軒の中をのぞきこみ、それから携帯の画面を読んだ。
# speaker: heroine
多いときで、七十軒近く。王さまのお墓を掘って、絵を描いた職人さんたちが、家族と暮らしてたんだって
# speaker: heroine
# emotion: serious
ハサンさんの言ってた「近くの村」は、ここなんだ。谷まで、歩いて行けるって
# speaker: heroine
昔の名前は「真理の場所」。職人さんたちは、「真理の場所の召使い」って呼ばれてたって
* [「大げさな名前だね」 # option: deir_guide_grand_name]
    # speaker: heroine
    # emotion: teasing
    ね。でも、お墓を掘る人の村にしては、ちょっとかっこいいでしょ
* [「名前の分、仕事も大変そう」 # option: deir_guide_hard_work]
    # speaker: heroine
    # emotion: smile
    そうかも。名前が立派でも、掘るのは岩だもんね
* [壁の中をのぞきこむ # option: deir_guide_look_inside]
    # speaker: narrator
    こちらも隣の家をのぞいた。壁の内側は、思っていたよりずっと狭かった。
    # speaker: heroine
    # emotion: smile
    人が暮らしてた跡って、お墓より近くに感じるね
-
# speaker: narrator
村の外れの、少し開けた所から、子どもの声がそろって聞こえてきた。
# speaker: eg_deir_children
王さまの、ために！
# speaker: eg_rasha
# unnamed
はい、そこで一礼！　頭は、もっと深く。王さまは、すぐそこで見てるのよ
# speaker: narrator
十人ほどの子どもたちが、手を胸に当てて頭を下げた。前に立つ女の人が、手を叩いて拍子を取っている。
# speaker: eg_khaled
# unnamed
先生！　でも、図書室の本には、座り込んだって書いてあった！
# speaker: eg_rasha
# unnamed
それは、違う話。はい、もう一回、最初から
# speaker: heroine
# emotion: surprised
座り込んだ……？
-> END

// ───── 推理クイズB・矛盾追及（battles/catalog.json の format: "B"、reasoning.roundIndex: 1）。knot の名前＝バトルID。
// 第1問（給料は穀物の配給）→ 主張と資料 → 第2問（見張りの所で叫んだ言葉。正しい資料から答えが出る）→ ミニゲーム → 第3問（払われた後）。
=== eg_luxor_special_b_deir_el_medina ===
# scene: battle
# when: episode eg_luxor_main_valley_of_kings
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
稽古が止まった。子どもたちが、こちらを一斉に見ている。いちばん前の男の子が、駆け寄ってきた。
# speaker: eg_khaled
ねえ、外国の人。どっちが本当？　頭を下げたのと、座り込んだのと
# speaker: heroine
# emotion: surprised
えっ、わたしたち？
# speaker: enemy
# cutin: name
ハーリド。お客さんを困らせないの
# speaker: narrator
女の人は子どもたちに笑顔を向けたまま、こちらには小さく頭を下げた。
# speaker: enemy
すみません。西岸の村の小学校で、教えています。学芸会の劇の、稽古中なんです
# speaker: enemy
題は「王の墓を造った人たち」。この村で暮らした、職人のお話です
# speaker: heroine
# emotion: smile
すてきな題ですね。ここで稽古してるんですか？
# speaker: enemy
本物の村で一度やると、子どもの顔が変わるんです。……さあ、みんな、お客さんにも聞いてもらいましょう
# speaker: narrator
ラシャは手を叩き、子どもたちに向き直った。声が、ひとつ明るくなった。
# speaker: enemy
王さまの家来が、職人たちに、働いた分を届けに来る場面。届いたのは、何だった？
-> quiz(1) ->
# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_khaled
    麦だ！　パンの元だ
    # speaker: enemy
    ……そう。よく覚えてたわね
- else:
    # speaker: eg_khaled
    麦だよ！　パンの元。お金じゃなかったんだ
    # speaker: enemy
    ……そう。穀物の配給。よく覚えてたわね
}
# speaker: narrator
ラシャはハーリドの頭に手を置き、それから、こちらに向き直った。笑顔のまま、声だけが少し低くなった。
-> eg_luxor_special_b_deir_el_medina_claim ->
# speaker: heroine
# emotion: serious
一度も……ですか？
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_luxor_special_b_deir_el_medina_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_luxor_deir_el_medina
    # speaker: enemy
    それは、職人たちの暮らしの話でしょう。不平を言ったかどうかとは、別です
    # speaker: heroine
    # emotion: worried
    不平を、声に出したって書いてあるもの……。書記さんが残したものの中に、ないかな
    -> stop
}
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
ラシャは資料を受け取ると、子どもたちに背を向けて読んだ。読み終えても、しばらく紙から目を離さなかった。
# speaker: eg_khaled
先生、なんて書いてあるの
# speaker: enemy
……あとでね
# speaker: enemy
仕事を、やめた。……そういうことも、あったのかもしれません
# speaker: enemy
でも、王さまの墓を造る人たちです。やめるにしても、きっと、礼儀正しく
-> quiz(2) ->
# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: narrator
    答えを聞いて、子どもたちがざわめいた。ラシャは、紙を胸の前で二つに折った。
    # speaker: enemy
    私たちは、飢えている。……見張りの前を、そう叫んで通った
- else:
    # speaker: enemy
    私たちは、飢えている。……見張りの前を、そう叫んで通ったそうです
    # speaker: narrator
    子どもたちがざわめいた。ラシャは、紙を胸の前で二つに折った。
}
# speaker: eg_khaled
かっこいい！　ぼく、それ言いたい！
# speaker: eg_deir_children
言いたい！　言いたい！
# speaker: enemy
だめよ。台本に、そんな台詞は——
# speaker: narrator
言いかけて、ラシャは子どもたちの顔を見回した。十人分の目が、先生を見上げている。
# speaker: enemy
……一回だけ。稽古の外で、一回だけよ
# speaker: narrator
{heroine_name}が、こちらの袖を引いた。
# speaker: heroine
# emotion: teasing
わたしが「せーの」って言うね。みんなと一緒に。……一人だけ黙ってたら、目立つからね
# speaker: narrator
# minigame: say_together auto together words 私たちは、/飢えて/いるー/ぞー！ art.lawn eg_img_luxor_valley_of_kings
彼女は子どもたちの方を向いて、大きく息を吸った。
* [声を合わせた：「の」の次の拍で、子どもたちと声がそろった # option: together]
    # speaker: narrator
    子どもたちと二人の声が、ぴたりと重なった。叫び声は谷間の丘にぶつかって、少し遅れて返ってきた。
    # speaker: eg_khaled
    今の、王さままで届いた？
    # speaker: heroine
    # emotion: happy
    届いたかもね。ちょっと遠いけど
* [声を合わせた：合図より先に、こちらが言った # option: early]
    # speaker: narrator
    こちらの声だけが、先に飛び出した。子どもたちが一斉にこちらを見て、それから笑いながら追いかけてきた。
    # speaker: eg_khaled
    早い！　一人だけ先に行くと、見張りに捕まるよ
    # speaker: heroine
    # reaction: heroine,teasing,music
    ふふ、ストライキの先頭だったね
* [声を合わせた：子どもたちが先に言い、こちらは後から続いた # option: late]
    # speaker: narrator
    子どもたちの声が先に丘へ飛んでいき、こちらの声は、いちばん後ろから追いかけた。
    # speaker: heroine
    # emotion: teasing
    列の、いちばん後ろ。……でも、ちゃんと来たね
* [声を合わせた：こちらは言わず、子どもたちと彼女だけが言った # option: silent]
    # speaker: narrator
    子どもたちと彼女の声だけが、谷間に響いた。こちらの口は、開いたまま動かなかった。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ……一人だけ黙ってたら、目立つって言ったのに
    # speaker: eg_khaled
    大人は、恥ずかしいんだよ。先生もそう
-
# speaker: narrator
ラシャは、叫ばなかった。子どもたちの口もとを、一人ずつ確かめるように見ていた。
# speaker: enemy
はい、おしまい！　……続きの場面にいきます
# speaker: enemy
それから役人が穀物を払って、みんな仕事に戻りました。わたしたちの劇は、そこで一礼して終わるの
-> quiz(3) ->
# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: enemy
    ……数日後に、また。今度は、セティ1世の神殿に
    # speaker: heroine
    # emotion: serious
    村へ戻れって言われても、戻らなかった。王さまに、直接言いたいって
- else:
    # speaker: enemy
    戻らなかったんです。数日後に、また座り込んで。村へ戻れと言われても断って、ファラオに直に訴えたい、と
}
# speaker: enemy
私たちがここにいるのは、飢えと渇きのためだ。……そう言ったそうです
# speaker: narrator
ラシャは子どもたちに、日陰で水を飲んでおいで、と言った。子どもたちが走っていくのを見送ってから、こちらを向いた。
# speaker: narrator
子どもに向けていた声が、消えていた。
# speaker: enemy
知ってるんです、その話。……図書室のあの本、入れたのは、わたしですから
# speaker: heroine
# emotion: surprised
え？
# speaker: enemy
去年の劇は、村の昔の話でした。台本を出したら、校長先生に、赤い字で直されて
# speaker: enemy
それからは、波風の立たない話しか書いていません。王さまに頭を下げて、おしまい。誰も困らない
# speaker: enemy
……でも、本は棚に入れた。言わせる勇気はないくせに、読ませる勇気だけはあったみたい
* [「だから、ハーリドくんが読んだんですね」 # option: deir_the_book]
    # speaker: enemy
    一番に。わたしより先に、最後の頁まで。……あの子は、ああいう本を見つけるんです
* [「校長先生には、何て言うんですか」 # option: deir_the_principal]
    # speaker: enemy
    それを聞かないでください。……今日は、まだ
* [黙ってうなずく # option: deir_nod]
    # speaker: narrator
    ラシャは、こちらがうなずくのを見て、少しだけ肩の力を抜いた。
-
# speaker: narrator
ラシャは、二つに折った紙を開いて、もう一度読んだ。
# speaker: enemy
あなたたちなら、どうします？　劇の終わり
# speaker: heroine
# emotion: worried
わたしは……先生の劇のことは、決められないです
# speaker: narrator
# pause: 800
{heroine_name}は、ラシャにでも、こちらにでもなく、壁の並ぶ道の方を見ていた。
# speaker: heroine
# emotion: serious
言っていいことを言わないと、なかったことになっちゃうんだよね
# speaker: narrator
言ってから、彼女は自分の口に手を当てた。
# speaker: heroine
# reaction: heroine,shy,blush
あ……ごめんなさい。先生に言ったんじゃなくて。……なんとなく
# speaker: enemy
いいえ。……書記も、そう思ったのかもしれませんね。だから、書いた
# speaker: narrator
ラシャは台本の束を出して、ボールペンで、真ん中の頁に何か書き足した。
{
- battle_score == 3:
    # speaker: enemy
    終わりの一礼は、変えません。でも、真ん中に一つ、場面を足します。見張りの前を通る所。台詞は、パピルスのとおりに
- battle_score == 2:
    # speaker: enemy
    終わりの一礼は、そのまま。真ん中に一度だけ、叫ぶ場面を入れます。全部は変えません
- else:
    # speaker: enemy
    一礼は、そのまま。……真ん中で一度だけ、叫ばせてみます。まずは、稽古で
}
# speaker: narrator
水を飲みに行った子どもたちが、戻ってきた。ハーリドが、台本をのぞきこむ。
# speaker: eg_khaled
先生、本番でも叫んでいい？
# speaker: enemy
本番は、校長先生と……
# speaker: narrator
ラシャは言いかけて、口をつぐんだ。子どもに向ける、明るい声に戻っていた。
# speaker: enemy
……考えておきます。はい、みんな並んで！　最初から。一礼は、最後にとっておくのよ
# speaker: narrator
# leave: enemy
稽古が、また始まった。今度は真ん中で、子どもたちの声が一度だけ、谷間に高く響いた。
{ cond("battle eg_cairo_special_b_egyptian_museum"):
    # speaker: heroine
    # emotion: smile
    エドマンドさんの最後の章、職人さんの話になったよね。……この劇のことも、教えてあげたいな
- else:
    # speaker: heroine
    # emotion: smile
    呪いの本を書いてるエドマンドさんに、教えたいな。呪いより、こっちの方がずっといい話だもん
}
# speaker: heroine
校長先生、なんて言うんだろう。……見に来たいね、本番
-> END

=== eg_luxor_special_b_deir_el_medina_claim ===
# background: eg_bg_luxor_deir_el_medina
# speaker: enemy
王さまの墓を造った職人たちは、王に仕えることを誇りにしていました。一度も、不平を言わなかった
# speaker: enemy
だから劇の終わりは、みんなで頭を下げるんです
->->

=== eg_luxor_special_b_deir_el_medina_press ===
# background: eg_bg_luxor_deir_el_medina
# speaker: enemy
職人の暮らしは、記録がたくさん残っているんです。仕事場には書記がいて、毎日のことを書き留めていた
# speaker: enemy
誰が休んだか、なぜ休んだかまで。不平を言ったなんて、わたしは読んだことがありません
# speaker: heroine
その書記さんが書いたのは、休んだ日のことだけですか？
->->
