INCLUDE modules.ink
-> DONE

// デイル・エル＝メディーナの場所のファイル（拡張の単位 U5。設計 EXPANSION_DESIGN 2.4 の推理クイズB。2026-11-30 の書き直しで作り直した）。
// 流れ：案内（職人の村の跡と、劇の稽古の声）→ 推理クイズB・矛盾追及（相手ラシャ。第1問の後に資料を選ぶ。観察はない）。
// 地図に出るのは王家の谷の本筋の後（頭の # when:）。谷でハサンに「墓を掘ったのは近くの村の職人だ」と聞いている。
// 場面の意図（書き直し。反転の型 11「役割の交換：子どもが大人を言い負かす」）：
// - ラシャは本当に知らない。劇の台本は学校で毎年使っている物（校長先生が若いころに書いた）で、「職人は王に頭を下げて終わる」と信じている。
//   図書室の本を先に読んだのは、十歳のハーリド。答えを知っているのは子どもの側で、大人（ラシャ・二人）は追いかける側。
// - 主張は「職人たちは一度も不平を言わなかった」の一点。正しい資料は書記の記録（トリノのパピルス）だけ。
//   資料には叫んだ言葉を書かない（「叫びながら通り、払われていない穀物を求めて座り込んだ」まで）。第2問はそこから一段で届く。
//   出勤簿は「休んだ」記録、村は「どこに住んだか」、書記は「誰が書いたか」で、どれも不平を言ったかには答えない。
// - 第2問の後、子どもたちと一緒に「私たちは飢えている！」と叫ぶ（ミニゲーム「一緒に言う」say_together。合図は「作業班の頭」の彼女）。
// - 第3問（払われた後、また座り込んだ）の後、子どもたちが先生に向かって座り込む。要求は「一礼をやめる」「叫ぶ場面」「おやつ」。
//   ラシャがビスケットを「配給」すると、ハーリドが「払われた。じゃあ、数日後にまた座り込む」（第3問の答えを、先生に返す）。
//   劇の終わりは、子どもたちが決める（座ったまま幕）。校長先生には、子どもたちが自分で訴える（ファラオに直に、の写し）。
// - 彼女は「書記」に任命され、口を出さずに要求を書く係になる（ハーリドに「書記は書くの」と言い負かされる）。主題は台詞で言い切らない。
// - 使わないこと：「知ってるんです、その話」（相手が最初から知っていた型）、「全部は変えません」（苦い一部手直し）、
//   「最古のストライキ」（三千年前のストライキの記録、まで）、月の名（訳で違う）、今の労働争議・先生の給料。
//   図書室の本は架空。村の跡の看板に何が書いてあるかは確かめていないので、看板の話にしない。
// 事実の元：クイズとケース資料の出典（トリノ・エジプト博物館のストライキ・パピルス、ハンブルク大学の EA 5634 の記事、
//   Wikipedia「Deir el-Medina」）、地点の出典（travel/luxor.json の luxor_deir_el_medina）。
// タハリールの推理クイズB（eg_cairo_egyptian_museum.ink）が、このバトルを遊んだかで「子どもたちが声をそろえて言った」を読む。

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
彼女は壁の切れ目から一軒の中をのぞきこみ、それから、隣の家との間の壁を手のひらで測った。指を広げて、二つ分。
# speaker: heroine
# emotion: serious
お隣と、壁一枚なんだ。……ハサンさんの言ってた「近くの村」って、ここだよね。王さまのお墓を掘った人たちの
* [「隣の声、全部聞こえそう」 # option: deir_guide_grand_name]
    # speaker: heroine
    # emotion: teasing
    ね。けんかしたら、次の日には村じゅうが知ってそう
* [「墓まで、毎日歩いたのかな」 # option: deir_guide_hard_work]
    # speaker: heroine
    # emotion: smile
    たぶんね。お墓を掘りに行って、夜は、この狭い家に帰ってくる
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
それは、よその国の話でしょう。はい、もう一回、最初から
# speaker: heroine
# emotion: surprised
座り込んだ……？
-> END

// ───── 推理クイズB・矛盾追及（battles/catalog.json の format: "B"、reasoning.roundIndex: 1）。knot の名前＝バトルID。
// 第1問（給料は穀物の配給）→ 主張と資料 → 第2問（見張りの所で叫んだ言葉。資料の「求めた物」から一段で届く）→ ミニゲーム → 第3問（払われた後）。
// 第2問・第3問を外したときに答えを言うのは、図書室の本を読んだハーリド（大人より子どもが先に知っている）。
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
すみません。西岸の村の小学校で教えています。学芸会の劇の、稽古中なんです。題は「王の墓を造った人たち」
# speaker: enemy
学校で毎年やっている劇で、台本は校長先生が若いころに書いたものなんです。本物の村で一度やると、子どもの顔が変わるので
# speaker: heroine
# emotion: smile
すてきですね。ここで稽古できるなんて
# speaker: enemy
さあ、みんな、お客さんにも聞いてもらいましょう。王さまの家来が、職人たちに、働いた分を届けに来る場面。届いたのは、何だった？
-> quiz(1) ->
# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_khaled
    麦だ！　パンの元！
    # speaker: enemy
    そう。よく覚えてたわね
- else:
    # speaker: eg_khaled
    麦だよ！　お金じゃないんだ
    # speaker: enemy
    そう、穀物の配給。……お客さんより、ハーリドのほうが覚えてたわね
}
# speaker: eg_khaled
だから、麦が来なかったら、座り込むんだよ。本に書いてあった
# speaker: enemy
来なかった、なんて、台本にはありません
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
    暮らしの記録じゃなくて……仕事をやめた日の記録、どこかにないかな
    -> stop
}
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
ラシャは、渡された紙を、子どもたちに聞かせる明るい声で読みはじめた。
# speaker: enemy
ラムセス3世の、二十九年。配給の止まった月。作業班は、見張りの所を、叫びながら通り——
# speaker: narrator
声が、途中で止まった。
# speaker: enemy
……トトメス3世の神殿の裏に、座り込んだ。払われていない穀物を求めて
# speaker: eg_khaled
ほら！
# speaker: enemy
# reaction: enemy,surprised
本当に……？　王さまの墓を造る人たちが？
# speaker: narrator
ラシャは紙を裏返し、また表に戻した。裏には、何も書いていない。
# speaker: enemy
……でも、叫んだといっても、きっと礼儀正しく。王さま万歳、とか
-> quiz(2) ->
# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: narrator
    答えを聞いて、子どもたちがざわめいた。
    # speaker: eg_khaled
    そう！　本と同じ！　私たちは、飢えている！
    # speaker: enemy
    ……王さま万歳じゃ、なかった
- else:
    # speaker: eg_khaled
    ちがうよ！　私たちは、飢えている！　って叫んだんだ。麦が来ないんだもん
    # speaker: narrator
    子どもたちがざわめいた。ラシャは、ハーリドの顔を見たまま、しばらく動かなかった。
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
# speaker: eg_khaled
じゃあ、お姉さんが作業班の頭ね。頭が合図するの
# speaker: heroine
# reaction: heroine,surprised,question
えっ、わたしが頭？
# speaker: eg_khaled
外国の人は、いちばん大きい声が出るから
# speaker: heroine
# emotion: teasing
どういう理屈なの、それ。……いいよ。数えるから、ちゃんとついてきてね
# speaker: narrator
# minigame: say_together auto together words 私たちは、/飢えて/いるー/ぞー！ art.lawn eg_img_luxor_valley_of_kings
彼女は子どもたちの前に立って、大きく息を吸った。
* [声を合わせた：「の」の次の拍で、子どもたちと声がそろった # option: together]
    # speaker: narrator
    子どもたちと二人の声が、ぴたりと重なった。叫び声は谷間の丘にぶつかって、少し遅れて返ってきた。
    # speaker: eg_khaled
    今の、王さまのお墓まで届いた？
    # speaker: heroine
    # emotion: happy
    丘の向こうまで、届いたかも
* [声を合わせた：合図より先に、こちらが言った # option: early]
    # speaker: narrator
    こちらの声だけが、一拍早く飛び出した。子どもたちが一斉にこちらを見て、それから笑いながら追いかけてきた。
    # speaker: eg_khaled
    頭より先に叫んだら、見張りに一番に捕まるよ
    # speaker: heroine
    # reaction: heroine,teasing,music
    作業班の、いちばん前だったね
* [声を合わせた：子どもたちが先に言い、こちらは後から続いた # option: late]
    # speaker: narrator
    子どもたちの声が先に丘へ飛んでいき、こちらの声は、いちばん後ろから追いかけた。
    # speaker: eg_deir_children
    おそーい！
    # speaker: heroine
    # emotion: teasing
    列のいちばん後ろも、ちゃんと座り込んでたと思うよ
* [声を合わせた：こちらは言わず、子どもたちと彼女だけが言った # option: silent]
    # speaker: narrator
    子どもたちと彼女の声だけが、谷間に響いた。こちらの口は、開いたまま動かなかった。
    # speaker: eg_khaled
    一人、黙ってる！　見張りのスパイだ！
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ……見張りの側だと思われてる
-
# speaker: narrator
ラシャは、叫ばなかった。子どもたちの口もとを、一人ずつ確かめるように見ていた。
# speaker: enemy
はい、おしまい！　……でも、劇の終わりは同じです。役人が穀物を払って、みんな仕事に戻って、一礼。そこで幕
-> quiz(3) ->
# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: heroine
    戻らなかったんです。数日後に、また座り込んで……村へ戻れと言われても断って、ファラオに直に訴えたいって
- else:
    # speaker: eg_khaled
    戻らないよ！　また座り込んだんだ。村に帰れって言われても帰らないで、ファラオに直接言うって
}
# speaker: eg_khaled
『私たちがここにいるのは、飢えと渇きのためだ』って、言ったんだよ
# speaker: narrator
ラシャが何か言う前に、ハーリドが、地面に座った。
# speaker: narrator
隣の子も座った。一人、また一人。十人ほどの子どもたちが、村の跡の道の真ん中に、並んで座り込んだ。
# speaker: enemy
……何してるの
# speaker: eg_khaled
座り込み。一礼の場面を、やめてくれるまで
# speaker: eg_deir_children
やめてくれるまで！
# speaker: enemy
# reaction: enemy,exclamation
職人のまねを、わたしにしないの！
# speaker: eg_khaled
先生が言ったんだよ。本物の村でやると、顔が変わるって
# speaker: narrator
ラシャは口を開けて、閉じた。もう一度開けて、また閉じた。
# speaker: heroine
# reaction: heroine,teasing,music
……本物の座り込みだ
# speaker: eg_khaled
お姉さんは、どっちの味方？
# speaker: heroine
# reaction: heroine,surprised,sweat
え、えっと、わたしは……先生の気持ちも……
# speaker: eg_khaled
じゃあ、書記ね。書記は、どっちの味方でもない。書くだけ
# speaker: narrator
ハーリドが、自分のノートと、ちびた鉛筆を、{heroine_name}の手に押しつけた。
# speaker: heroine
# emotion: exasperated
書記……。口は、出しちゃいけないの？
# speaker: eg_khaled
書記は、書くの
# speaker: narrator
彼女は観念して、子どもたちの横に座り、ノートを膝にのせた。
# speaker: enemy
……要求は、何
# speaker: eg_khaled
一つ。終わりの一礼は、しない
# speaker: eg_khaled
二つ。叫ぶ場面を入れる
# speaker: eg_khaled
三つ。おやつ
# speaker: enemy
おやつ？
# speaker: eg_deir_children
飢えてるから！
# speaker: narrator
{heroine_name}の鉛筆が止まった。肩が、小さく震えている。書記は、笑ってはいけないらしい。
# speaker: narrator
# letter: note
一、一礼はしない
# letter: note
二、さけぶ場面を入れる
# letter: note
三、おやつ
# speaker: narrator
ラシャは長いため息をつくと、鞄の底から、ビスケットの袋を出した。一枚ずつ、子どもたちの手に載せていく。
# speaker: enemy
……配給です
# speaker: narrator
子どもたちは、黙ってビスケットをかじった。ハーリドが、最後のかけらを飲みこんでから、言った。
# speaker: eg_khaled
払われた。……じゃあ、数日後に、また座り込む
# speaker: enemy
# reaction: enemy,sigh
それは、記録の話でしょう！
# speaker: eg_khaled
記録のとおりにやるんでしょ、先生
# speaker: narrator
# pause: 800
ラシャは、何か言い返そうとして、やめた。それから、声を上げて笑いだした。子どもに向ける声でも、大人に向ける声でもなかった。
# speaker: enemy
……この村の話を教えるつもりで、わたし、何も知らなかったのね
{
- battle_score == 3:
    # speaker: enemy
    三つとも、あなたたちのほうが先でした。記録のとおりに。……わたしは、台本のとおりにしか覚えていなかった
- battle_score == 2:
    # speaker: enemy
    二つはあなたたち、一つはハーリド。……わたしの番は、一つもなかったわね
- else:
    # speaker: enemy
    答えたのは、ほとんどハーリドでしたね。……来年の台本は、あの子に書かせようかしら
}
# speaker: enemy
劇の終わりは、あなたたちで決めなさい。そのかわり、台詞は記録のとおり。勝手に足さないこと
# speaker: eg_deir_children
はーい！
# speaker: eg_khaled
終わりは、座ったまま。幕が下りても、立たない
# speaker: enemy
校長先生には、何て言うの
# speaker: eg_khaled
ぼくたちが、直に言う。ファラオに直に、でしょ
# speaker: narrator
ラシャは、ハーリドの頭に手を置いた。今度は、なだめるためではなかった。
# speaker: enemy
……分かりました。はい、みんな立って！　最初から。終わりは、座ったままよ
# speaker: narrator
# leave: enemy
稽古が、また始まった。真ん中で子どもたちの声が一度だけ谷間に高く響き、最後に、全員が地面に座りこんだ。誰も、頭を下げなかった。
# speaker: narrator
ハーリドが、走って戻ってきた。
# speaker: eg_khaled
書記さん、ノート。……それ、返して。台本にするから
# speaker: heroine
# emotion: smile
はい。要求は三つ、ちゃんと書いてあります
{ cond("battle eg_cairo_special_b_egyptian_museum"):
    # speaker: heroine
    # emotion: smile
    エドマンドさんの最後の章、職人さんの話になったよね。……この座り込みも、教えてあげたいな
- else:
    # speaker: heroine
    # emotion: smile
    エドマンドさんに、教えたいな。呪いより、ずっとにぎやかな話だもん
}
# speaker: heroine
# emotion: teasing
書記って、むずかしいね。口を出したくなる所で、鉛筆しか持ってないの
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
誰が休んだか、なぜ休んだかまで。でも、不平を言ったなんて、台本の参考の本には一行もありませんでした
# speaker: heroine
その書記さんが書いたのは、休んだ日のことだけですか？
->->
