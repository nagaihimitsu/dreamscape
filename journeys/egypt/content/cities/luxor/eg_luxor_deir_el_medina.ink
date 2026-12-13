INCLUDE modules.ink
-> DONE

// デイル・エル＝メディーナの場所のファイル（拡張の単位 U5。設計 EXPANSION_DESIGN 2.4 の推理クイズB。2026-11-30 の書き直しで作り直した）。
// 流れ：案内（職人の村の跡と、劇の稽古の声）→ 推理クイズB・矛盾追及（相手ラシャ。第1問の後に資料を選ぶ。観察はない）。
// 地図に出るのは王家の谷の本筋の後（頭の # when:）。谷でハサンに「墓を掘ったのは近くの村の職人だ」と聞いている。
// 場面の意図（反転の型 11「役割の交換：子どもが大人を言い負かす」）：
// - 稽古をしているのは、西岸の村の素人劇団。役者は村の大人たち（職人の役）。座長はラシャ。台本は、前の座長だった村の長老が、昔に書いた物。
//   その場にいる子どもは、ラシャの息子ハーリド（十歳、小道具の係）だけ。村の図書室の本を、母より先に読んでいる。
//   （インド編の「引率の先生と児童」と重ならないように、2026-11-30 の3回目で、先生と学校の子どもたちの組から替えた）
// - ラシャは本当に知らない。「職人は王に頭を下げて終わる」と信じている。答えを知っているのは子どもで、大人（ラシャ・役者たち・二人）は追いかける側。
// - 主張は「職人たちは一度も不平を言わなかった」の一点。正しい資料は書記の記録（トリノのパピルス）だけ。
//   資料には叫んだ言葉を書かない（「叫びながら通り、払われていない穀物を求めて座り込んだ」まで）。第2問はそこから一段で届く。
//   出勤簿は「休んだ」記録、村は「どこに住んだか」、書記は「誰が書いたか」で、どれも不平を言ったかには答えない。
// - 第2問の後、役者たちと一緒に「私たちは飢えている！」と叫ぶ（ミニゲーム「一緒に言う」say_together）。合図は、彼女が自分から買って出る。
// - 第3問（払われた後、また座り込んだ）の後、役者たちが座長に向かって座り込む。要求の一覧は書かない（インド編アーグラ城の
//   大佐の座り込みと重なるので、2026-11-30 の5回目で削った）。芯は「払われても、また座る」の一点だけ。
//   彼女も、自分から座り込みの列に加わる（中立の役は引き受けない）。ラシャが台本の最後の頁（一礼で幕）を「配給」して立たせると、
//   ハーリドが「払われた。じゃあ、数日後」と言い、全員がまた座る（第3問の答えを、体でやって見せる）。お茶で締めない。
//   劇の終わりは、役者たちとハーリドが決める（座ったまま幕）。
//   台本を書いた長老には、言うのではなく、座ったままの幕を見せる（「直に言う」は神殿と重なるので使わない）。
// - 「言わせる勇気はなくても、読ませる勇気だけは」は、座長が、ストライキを書き残した書記について言う（自分の白状にはしない）。
// - ルクソールには数える人が多いので、ここでは数えない（ミニゲームの合図も「合図」と呼ぶ）。
// - 座長が「本の話」と退けるのは、台本は長老が村のお年寄りから聞いて書いた、と信じているから。
// - 使わないこと：「知ってるんです、その話」（相手が最初から知っていた型）、「全部は変えません」（苦い一部手直し）、
//   「最古のストライキ」（三千年前のストライキの記録、まで）、月の名（訳で違う）、今の労働争議。
//   図書室の本は架空。村の跡の看板に何が書いてあるかは確かめていないので、看板の話にしない。
// 事実の元：クイズとケース資料の出典（トリノ・エジプト博物館のストライキ・パピルス、ハンブルク大学の EA 5634 の記事、
//   Wikipedia「Deir el-Medina」）、地点の出典（travel/luxor.json の luxor_deir_el_medina）。
// タハリールの推理クイズB（eg_cairo_egyptian_museum.ink）が、このバトルを遊んだかで「村の劇団が声をそろえて言った」を読む。

::: observation luxor_deir_el_medina
name: デイル・エル＝メディーナ
description: 西岸の丘のあいだに残る、王家の谷の墓を造った職人たちの村の跡。村の跡で、村の素人劇団が劇の稽古をしている。
image_asset: eg_img_luxor_valley_of_kings
clues: eg_clue_luxor_deir_strike_papyrus eg_clue_luxor_deir_absence_list eg_clue_luxor_deir_village eg_clue_luxor_deir_scribe
:::

::: clue eg_clue_luxor_deir_strike_papyrus
observation: luxor_deir_el_medina
kind: document
title: 墓の書記の記録（トリノのパピルス）
description: ラムセス3世の29年、職人たちの配給が止まった。墓の書記が書いた記録には、作業班が仕事をやめ、見張りの所を叫びながら通り、トトメス3世の葬祭殿の裏に座り込んで、払われていない穀物を求めた、とある。今はイタリアのトリノのエジプト博物館にある。
:::

::: clue eg_clue_luxor_deir_absence_list
observation: luxor_deir_el_medina
kind: document
title: 休んだ理由の名簿
description: ラムセス2世の時代の石灰岩のかけら（大英博物館 EA 5634）に、40人の職人の名と、休んだ日の理由が書いてある。目の病。サソリにひどく刺された。妻や娘の月のもの。
:::

::: clue eg_clue_luxor_deir_village
observation: luxor_deir_el_medina
kind: document
title: 職人の村
description: 王家の谷の王の墓を掘り、飾った職人たちは、この谷間の村に家族と住んだ。いちばん多いときで家は68軒ほど。細い道が一本、村を貫いていた。
:::

::: clue eg_clue_luxor_deir_scribe
observation: luxor_deir_el_medina
kind: document
title: 墓の書記
description: 職人の仕事場には「墓の書記」がいて、毎日のことを書き留めた。誰が休んだかも、その日のうちに小さなかけらに書いたらしい。ラムセス3世の時代の書記の一人が、アメンナクトという人だった。
:::

// ───── 観光案内（頭の札のない普通の knot。観光地の場面が最初に呼ぶ。段階3b）。村の跡。
=== eg_luxor_deir_el_medina_guide ===
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
西岸の丘のあいだの、小さな谷間に、村の跡があった。
# speaker: narrator
# photo: eg_album_l086 # photo_caption: 壁一枚の家々
腰ほどの高さの壁が、細い道の両側に、ぎっしりと並んでいる。石の土台の上に、日干し煉瓦を積んだ壁だ。
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_deir_el_medina_guide_001
屋根はないけど、ちゃんと家の形だね。ここが台所で、ここが……寝る部屋かな
# speaker: narrator
# photo: eg_album_l087 # photo_caption: 指を広げて、二つ分
彼女は壁の切れ目から一軒の中をのぞきこみ、それから、隣の家との間の壁を手のひらで測った。指を広げて、二つ分。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_deir_el_medina_guide_002
お隣と、壁一枚なんだ。……ハサンさんの言ってた「近くの村」って、ここだよね。王さまのお墓を掘った人たちの
* [「隣の声、全部聞こえそう」 # option: deir_guide_grand_name]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_deir_el_medina_guide_003
    ね。けんかしたら、次の日には村じゅうが知ってそう
* [「墓まで、毎日歩いたのかな」 # option: deir_guide_hard_work]
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_deir_el_medina_guide_004
    たぶんね。お墓を掘りに行って、夜は、この狭い家に帰ってくる
* [壁の中をのぞきこむ # option: deir_guide_look_inside]
    # speaker: narrator
    こちらも隣の家をのぞいた。壁の内側は、思っていたよりずっと狭かった。
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_deir_el_medina_guide_005
    人が暮らしてた跡って、お墓より近くに感じるね
-
# speaker: narrator
村の外れの、少し開けた所から、太い声がそろって聞こえてきた。
# speaker: eg_deir_children
王さまの、ために！
# speaker: eg_rasha
# unnamed
はい、そこで一礼！　頭は、もっと深く。王さまは、すぐそこで見てるのよ
# speaker: narrator
# photo: eg_album_l088 # photo_caption: 一礼の稽古
ガラベーヤや作業着の大人たちが十人ほど、手を胸に当てて頭を下げた。白いひげのおじいさんもいる。
# speaker: narrator
前に立つ女の人が、手を叩いて拍子を取っている。
# speaker: eg_khaled
# unnamed
お母さん！　でも、図書室の本には、座り込んだって書いてあった！
# speaker: eg_rasha
# unnamed
それは、本の話。うちの台本は、長老が村のお年寄りから聞いて書いたんだから。はい、もう一回、最初から
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_deir_el_medina_guide_006
座り込んだ……？
->->

// ───── 推理クイズB・矛盾追及（battles/catalog.json の format: "B"、reasoning.roundIndex: 1）。knot の名前＝バトルID。
// 第1問（給料は穀物の配給）→ 主張と資料 → 第2問（見張りの所で叫んだ言葉。資料の「求めた物」から一段で届く）→ ミニゲーム → 第3問（払われた後）。
// 第2問・第3問を外したときに答えを言うのは、図書室の本を読んだハーリド（大人より子どもが先に知っている）。
=== eg_luxor_special_b_deir_el_medina ===
# scene
# title: 一礼で終わる劇
# when: done eg_luxor_main_valley_of_kings_battle
# person: eg_rasha
# person: eg_khaled
-> eg_luxor_deir_el_medina_guide ->
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
# photo: eg_album_l089 # photo_caption: 小道具の籠を抱えた男の子
稽古が止まった。役者たちが、こちらを一斉に見ている。小道具の籠を抱えた男の子が、駆け寄ってきた。
# speaker: eg_khaled
# unnamed
ねえ、外国の人。どっちが本当？　頭を下げたのと、座り込んだのと
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_special_b_deir_el_medina_001
えっ、わたしたち？
# speaker: eg_rasha
# introduce: eg_rasha
ハーリド。お客さんを困らせないの
# speaker: narrator
女の人は役者たちに手を上げて休みの合図をし、こちらには小さく頭を下げた。
# speaker: eg_rasha
すみません。村の劇団で、座長をしています。今度、村の集会所でやる劇の稽古なんです。題は「王の墓を造った人たち」
# speaker: eg_rasha
台本は、前の座長だった長老が、若いころに書いたものです。本物の村で一度やると、役者の顔が変わるので
# speaker: narrator
役者の一人、白いひげのおじいさんが、日陰に腰を下ろして水を飲んだ。職人の役らしい。
# speaker: heroine
# emotion: smile
# voice: eg_luxor_special_b_deir_el_medina_002
すてきですね。ここで稽古できるなんて
# speaker: eg_rasha
さあ、お客さんにも聞いてもらいましょう。王さまの家来が、職人たちに、働いた分を届けに来る場面。……届いたのは、何だった？

::: quiz eg_luxor_deir_el_medina_grain_pay
difficulty: easy
question: 「わたしたちのお話では、王さまの家来が、職人たちに賃金を届けます」とラシャはお客さんと役者たちに言います。「職人たちが何をもらったか、覚えている人は？」。王の墓を造った人たちは、何で給料を払われたでしょう？
answer: 金の指輪。王さま自らが手渡した。
answer: 穀物の配給。役人が配った。
answer: ナイルのほとりの畑。家族が耕すためのもの。
correct: 2
hint: 給料は、いつも「お金」で払われたとは限らない。
right: 王の墓を造った職人たちの給料は、穀物などの配給でした。多いときは、畑で働く人の3倍ほどになったといいます。ところがラムセス3世の時代、その配給が遅れるようになりました。
wrong: 給料は金や土地ではなく、穀物などの配給でした。多いときは、畑で働く人の3倍ほどになったといいます。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: eg_khaled
    麦だ！　パンの元！
    # speaker: eg_rasha
    そう。……台本にも、そう書いてある
- else:
    # speaker: eg_khaled
    麦だよ！　お金じゃないんだ
    # speaker: eg_rasha
    そう、穀物の配給。……お客さんより、ハーリドのほうが覚えてたわね
}
# speaker: eg_khaled
だから、麦が来なかったら、座り込むんだよ。本に書いてあった
# speaker: eg_rasha
来なかった、なんて、台本にはありません
# speaker: narrator
# photo: eg_album_l090 # photo_caption: 笑顔のまま、声だけ低く
ラシャはハーリドの頭に手を置き、それから、こちらに向き直った。笑顔のまま、声だけが少し低くなった。
-> eg_luxor_special_b_deir_el_medina_claim ->
# speaker: heroine
# emotion: serious
# voice: eg_luxor_special_b_deir_el_medina_003
一度も……ですか？
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> eg_luxor_special_b_deir_el_medina_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: eg_bg_luxor_deir_el_medina
    # speaker: eg_rasha
    それは、職人たちの暮らしの話でしょう。不平を言ったかどうかとは、別です
    # speaker: heroine
    # emotion: worried
    # voice: eg_luxor_special_b_deir_el_medina_004
    暮らしの記録じゃなくて……仕事をやめた日の記録、どこかにないかな
    -> stop
}
# background: eg_bg_luxor_deir_el_medina
# speaker: narrator
ラシャは、渡された紙を、役者たちにも聞こえる張った声で読みはじめた。
# speaker: eg_rasha
ラムセス3世の、二十九年。配給の止まった月。作業班は、見張りの所を、叫びながら通り——
# speaker: narrator
# photo: eg_album_l091 # photo_caption: 読む声が、途中で止まった
声が、途中で止まった。
# speaker: eg_rasha
……トトメス3世の神殿の裏に、座り込んだ。払われていない穀物を求めて
# speaker: eg_khaled
ほら！
# speaker: eg_rasha
# reaction: enemy,surprised
本当に……？　王さまの墓を造る人たちが？
# speaker: narrator
# photo: eg_album_l092 # photo_caption: 裏には、何も書いていない
ラシャは紙を裏返し、また表に戻した。裏には、何も書いていない。
# speaker: eg_rasha
……でも、叫んだといっても、きっと礼儀正しく。王さま万歳、とか

::: quiz eg_luxor_deir_el_medina_we_are_hungry
difficulty: easy
question: ラシャは記録を読み終えると、紙を裏返して、また表に戻します。「でも、叫んだといっても、きっと礼儀正しく。王さま万歳、とか」。見張りの所を通るとき、職人たちは何と叫んだでしょう？
answer: 「王さま万歳！」。まだ忠実だと示すため。
answer: 「私たちは飢えている！」。穀物が届いていなかったから。
answer: 「墓ができた！」。早く家に帰れるように。
correct: 2
hint: 職人たちが座り込んで求めていた物を、資料で確かめて。
right: 墓の書記の記録には、「29年……今日、作業班は見張りの所を『私たちは飢えている！』と叫んで通った」とあります。職人たちはトトメス3世の葬祭殿の裏に座り込み、払われていない穀物を求めました。三千年前のストライキの記録です。
wrong: 職人たちが叫んだのは「私たちは飢えている！」でした。配給の穀物が届かず、仕事をやめて、トトメス3世の葬祭殿の裏に座り込みました。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: narrator
    答えを聞いて、役者たちがざわめいた。
    # speaker: eg_khaled
    そう！　本と同じ！　私たちは、飢えている！
    # speaker: eg_rasha
    ……王さま万歳じゃ、なかった
- else:
    # speaker: eg_khaled
    ちがうよ！　私たちは、飢えている！　って叫んだんだ。麦が来ないんだもん
    # speaker: narrator
    役者たちがざわめいた。ラシャは、息子の顔を見たまま、しばらく動かなかった。
}
# speaker: narrator
日陰のおじいさんが、水の瓶を置いて立ち上がった。
# speaker: eg_deir_children
その台詞、言ってみたい
# speaker: eg_deir_children
言いたい！　言いたい！
# speaker: eg_rasha
だめよ。台本に、そんな台詞は——
# speaker: narrator
# photo: eg_album_l093 # photo_caption: 子どものような目
言いかけて、ラシャは役者たちの顔を見回した。白いひげのおじいさんまで、子どものような目で座長を見ている。
# speaker: eg_rasha
……一回だけ。稽古の外で、一回だけよ
# speaker: narrator
# photo: eg_album_l094 # photo_caption: 合図は、わたしが
役者たちが、誰が合図をするかで、もめはじめた。三人が同時に手を挙げ、三人とも「わたしが言う」と言う。
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_special_b_deir_el_medina_005
……あの、わたしが合図しましょうか。こういうの、一回やってみたかったの
# speaker: eg_khaled
外国の人は、いちばん大きい声が出るしね
# speaker: heroine
# voice: eg_luxor_special_b_deir_el_medina_006
どういう理屈なの、それ。……いいよ。合図するから、ちゃんとついてきてね
# speaker: narrator
# minigame: say_together auto together words 私たちは、/飢えて/いるー/ぞー！ art.lawn eg_img_luxor_valley_of_kings
彼女は役者たちの前に立って、大きく息を吸った。
* [声を合わせた：「の」の次の拍で、役者たちと声がそろった # option: together]
    # speaker: narrator
    役者たちと二人の声が、ぴたりと重なった。太い声が谷間の丘にぶつかって、少し遅れて返ってきた。
    # speaker: eg_khaled
    今の、王さまのお墓まで届いた？
    # speaker: heroine
    # emotion: happy
    # voice: eg_luxor_special_b_deir_el_medina_007
    丘の向こうまで、届いたかも
* [声を合わせた：合図より先に、こちらが言った # option: early]
    # speaker: narrator
    こちらの声だけが、一拍早く飛び出した。役者たちが一斉にこちらを見て、それから笑いながら追いかけてきた。
    # speaker: eg_khaled
    合図より先に叫んだら、見張りに一番に捕まるよ
    # speaker: heroine
    # reaction: heroine,teasing,music
    # voice: eg_luxor_special_b_deir_el_medina_008
    作業班の、いちばん前だったね
* [声を合わせた：役者たちが先に言い、こちらは後から続いた # option: late]
    # speaker: narrator
    役者たちの声が先に丘へ飛んでいき、こちらの声は、いちばん後ろから追いかけた。
    # speaker: eg_deir_children
    おそーい！
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_special_b_deir_el_medina_009
    列のいちばん後ろも、ちゃんと座り込んでたと思うよ
* [声を合わせた：こちらは言わず、役者たちと彼女だけが言った # option: silent]
    # speaker: narrator
    役者たちと彼女の声だけが、谷間に響いた。こちらの口は、開いたまま動かなかった。
    # speaker: eg_khaled
    一人、黙ってる！　見張りのスパイだ！
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_luxor_special_b_deir_el_medina_010
    ……見張りの側だと思われてる
-
# speaker: narrator
# photo: eg_album_l096 # photo_caption: 叫ばなかった座長
ラシャは、叫ばなかった。役者たちの口もとを、一人ずつ確かめるように見ていた。
# speaker: eg_rasha
はい、おしまい！　……でも、劇の終わりは同じです。役人が穀物を払って、みんな仕事に戻って、一礼。そこで幕

::: quiz eg_luxor_deir_el_medina_to_pharaoh
difficulty: medium
question: 「それから役人が穀物を払って、みんな仕事に戻りました」とラシャは言います。「わたしたちのお話は、そこで終わります」。穀物が払われた後、本当は何が起きたでしょう？
answer: 職人たちは墓に戻り、二度と仕事をやめなかった。
answer: 数日後にまた座り込み、家に帰るのを拒み、ファラオ本人に訴えたいと言った。
answer: 王が兵士を送り、北から新しい職人が連れてこられた。
correct: 2
hint: 穀物が一度払われても、記録はそこで終わっていない。
right: 穀物は払われましたが、数日後、職人たちはまたセティ1世の神殿に立てこもりました。村へ戻れと命じられても断り、ファラオに直に訴えたいと言いました。「私たちがここにいるのは、飢えと渇きのためだ」。争いは、翌年まで続きました。
wrong: 職人たちは仕事に戻ったのではありません。数日後にまた神殿に立てこもり、村へ戻れと言われても断って、ファラオに直に訴えたいと言いました。
:::

# background: eg_bg_luxor_deir_el_medina
{ quiz_correct:
    # speaker: heroine
    # voice: eg_luxor_special_b_deir_el_medina_011
    戻らなかったんです。数日後に、また座り込んで……村へ戻れと言われても断って、ファラオに訴え出たいって
- else:
    # speaker: eg_khaled
    戻らないよ！　また座り込んだんだ。村に帰れって言われても帰らないで、ファラオに直接言うって
}
# speaker: eg_khaled
『私たちがここにいるのは、飢えと渇きのためだ』って、言ったんだよ
# speaker: narrator
ラシャが何か言う前に、白いひげのおじいさんが、道の真ん中に、どっかりと座った。
# speaker: narrator
# photo: eg_album_l097 # photo_caption: 道の真ん中に、どっかり
隣の役者も座った。一人、また一人。十人ほどの大人たちが、村の跡の道に、並んで座り込んだ。ハーリドが、いちばん端に座った。
# speaker: eg_rasha
……何してるの
# speaker: eg_deir_children
座り込み。一礼の場面を、やめてくれるまで
# speaker: eg_rasha
# reaction: enemy,exclamation
職人のまねを、座長にしないの！
# speaker: eg_khaled
お母さんが言ったんだよ。本物の村でやると、顔が変わるって
# speaker: narrator
# photo: eg_album_l098 # photo_caption: 口を開けて、閉じた
ラシャは口を開けて、閉じた。もう一度開けて、また閉じた。
# speaker: narrator
{heroine_name}が、こちらの袖を引いた。それから、何も言わずに、ハーリドの隣に腰を下ろした。
# speaker: narrator
引かれるまま、こちらも、その隣に座った。
# speaker: eg_rasha
あなたまで！
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_special_b_deir_el_medina_012
合図した人だけ立ってるのは、変な気がして
# speaker: eg_rasha
……何がほしいの。一礼をやめればいいの？　叫ぶ場面を足せばいいの？
# speaker: eg_khaled
ほしいんじゃないよ。記録のとおりにやってるだけ
# speaker: eg_khaled
払われても、また座るんだ。そこまでが、本当の話だから
# speaker: narrator
ラシャは長いため息をつくと、台本の束から最後の頁を何枚も抜いて、座り込んだ一人ずつの手に載せていった。
# speaker: narrator
一礼で幕、と書いてある頁だ。こちらの手にも、一枚。
# speaker: eg_rasha
……配給です。払いました。はい、立って
# speaker: narrator
座り込んだ全員が、黙って頁を受け取って、立ち上がった。ハーリドも立った。それから、一呼吸おいて、言った。
# speaker: eg_khaled
払われた。……じゃあ、数日後。はい、数日たった
# speaker: narrator
全員が、また、どっかりと座った。{heroine_name}も、頁を膝にのせたまま、もう一度座った。
# speaker: eg_rasha
# reaction: enemy,sigh
それは、記録の話でしょう！
# speaker: eg_khaled
記録のとおりにやるんでしょ、お母さん
# speaker: narrator
# pause: 800
# photo: eg_album_l102 # photo_caption: 座長が、笑いだした
ラシャは、何か言い返そうとして、やめた。それから、声を上げて笑いだした。客に向ける声でも、役者に向ける声でもなかった。
# speaker: eg_rasha
……この村の話を演じるつもりで、わたし、何も知らなかったのね
# speaker: narrator
ラシャは、自分の手に残った最後の頁を、ていねいに二つに折った。
# speaker: eg_rasha
座り込みを書き残した書記は、叫ぶ列にいたのかしらね。……叫ぶ勇気はなくても、書き残す勇気だけは、あったのかもしれない
{
- quiz_score == 3:
    # speaker: eg_rasha
    三つとも、あなたたちのほうが先でした。記録のとおりに。……わたしは、台本のとおりにしか覚えていなかった
- quiz_score == 2:
    # speaker: eg_rasha
    二つはあなたたち、一つはハーリド。……座長の番は、一つもなかったわね
- else:
    # speaker: eg_rasha
    答えたのは、ほとんどハーリドでしたね。……次の台本は、あの子に書かせようかしら
}
# speaker: eg_rasha
劇の終わりは、みんなで決めなさい。そのかわり、台詞は記録のとおり。勝手に足さないこと
# speaker: eg_deir_children
はーい！
# speaker: eg_khaled
終わりは、座ったまま。幕が下りても、立たない
# speaker: eg_rasha
長老には、何て言うの。台本を書いた人よ
# speaker: eg_deir_children
言わない。座ったまま、見せる。幕が下りても立たなかったら、長老にも分かる
# speaker: narrator
# photo: eg_album_l103 # photo_caption: 今度は、なだめるためではなく
ラシャは、息子の頭に手を置いた。今度は、なだめるためではなかった。
# speaker: eg_rasha
……分かりました。はい、みんな立って！　最初から。終わりは、座ったままよ
# speaker: narrator
# leave: enemy
# photo: eg_album_l104 # photo_caption: 誰も、頭を下げなかった
稽古が、また始まった。真ん中で太い声が一度だけ谷間に高く響き、最後に、全員が地面に座りこんだ。誰も、頭を下げなかった。
# speaker: narrator
# photo: eg_album_l105 # photo_caption: 裾の乾いた土
立ち上がった{heroine_name}の服の裾に、乾いた土がついていた。彼女はそれを払わずに、少しのあいだ眺めていた。
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_special_b_deir_el_medina_013
    ラシードさんに、教えてあげたいな。お墓を掘った手の人たち、座り込みまでしてたって
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_special_b_deir_el_medina_014
    王さまのお墓を掘った人たちの村、なんだよね。……呪いより、ずっとにぎやかな話
}
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_special_b_deir_el_medina_015
長老さん、なんて言うんだろう。……見に来たいね、集会所の本番
-> END

=== eg_luxor_special_b_deir_el_medina_claim ===
# background: eg_bg_luxor_deir_el_medina
# speaker: eg_rasha
王さまの墓を造った職人たちは、王に仕えることを誇りにしていました。一度も、不平を言わなかった
# speaker: eg_rasha
だから劇の終わりは、みんなで頭を下げるんです
->->

=== eg_luxor_special_b_deir_el_medina_press ===
# background: eg_bg_luxor_deir_el_medina
# speaker: eg_rasha
職人の暮らしは、記録がたくさん残っているんです。仕事場には書記がいて、毎日のことを書き留めていた
# speaker: eg_rasha
誰が休んだか、なぜ休んだかまで。でも、不平を言ったなんて、台本には一行もありませんでした
# speaker: heroine
# voice: eg_luxor_special_b_deir_el_medina_press_001
その書記さんが書いたのは、休んだ日のことだけですか？
->->
