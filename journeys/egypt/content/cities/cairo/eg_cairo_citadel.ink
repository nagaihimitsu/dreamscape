INCLUDE modules.ink
-> DONE

// シタデルとムハンマド・アリー・モスクの場所のファイル（2026-11-30 に作り直した。REWRITE_20261130 4章：型 6「探し物が別物だった」）。
// 観光案内 → 観察 → クイズ（サイード）→ 本筋の後の寄り道（坂の下のカルカデ売り）。
// 事実は調査 main C1〜C3 と観察の3点。時計は「長く動かなかった」まで（「一度も動かなかった」は言い切らない：main C3 の注）。
// 時計塔の針が今日動いていないのは、写真の足場から書いた場面の上の仮定（【仮定】）。
// 1811年の門の話（main C1）は重い話として、冗談や軽口を置かない（その前後に笑いを置かない）。
// 案内では、彼女にガイドブックを読み上げさせない。アラバスターの理由とオスマン風の形は、図鑑の言葉と観察に任せる。

::: landmark cairo_citadel
name: シタデルとムハンマド・アリー・モスク
description: 丘の上の城塞と、オスマン朝風のモスク。中庭の時計塔の下で、時刻を聞いては人の目を見ている時計屋に会う。
image_asset: eg_img_cairo_citadel
battle: eg_cairo_main_citadel_battle
clues: eg_obs_cairo_citadel_clock eg_obs_cairo_citadel_minarets eg_obs_cairo_citadel_dome
order: guide battle observe
:::

::: clue eg_obs_cairo_citadel_clock
landmark: cairo_citadel
kind: hotspot
title: 足場の中の時計塔
description: 中庭の時計塔の時計は、1846年ごろフランス王ルイ・フィリップが贈ったもの。お返しにエジプトが渡したのは、ルクソール神殿のオベリスクだった。のちにファルーク王が、長く動かなかった時計を直させた。
:::

::: clue eg_obs_cairo_citadel_minarets
landmark: cairo_citadel
kind: hotspot
title: 細い鉛筆のようなミナレット
description: モスクはすべてオスマン朝の形で、イスタンブールのシェフザーデ・モスクやスルタン・アフメト・モスクと同じ配置に倣った。それまでのカイロのマムルーク風とは違う。
:::

::: clue eg_obs_cairo_citadel_dome
landmark: cairo_citadel
kind: hotspot
title: 壁の向こうのドーム
description: 大きな中央のドームは、重さを支える石が傷んだため、1935年2月に取り壊しが始まり、建て直された。
:::

::: episode eg_cairo_main_citadel
kind: episode
landmark: cairo_citadel
battle: eg_cairo_main_citadel_battle
title: 三百十二人目
description: シタデルの時計塔の下で、時刻を聞いては人の目を見ている時計屋に会う。
clear_title: 動いていた時計
clear_description: 塔の時計が動いたことがあるかは、分からないままだった。見つかったのは、長いあいだ動き続けた別の時計。サイードは、持ち主に名乗らなかった。
:::

// 観光案内。
=== eg_cairo_citadel_guide ===
# scene: guide
# background: eg_bg_cairo_citadel
# speaker: narrator
城塞へ上る坂は、思ったより長かった。振り返るたびに、町の屋根が少しずつ低くなる。
# speaker: narrator
丘の上のいちばん高い所に、丸屋根と、細い二本の塔のモスクが立っている。
# speaker: heroine
# emotion: surprised
塔、鉛筆みたい。……ねえ、来る途中に見たモスクと、形が違わない？
# speaker: narrator
靴は入口で脱ぐ。{heroine_name}は脱いだ靴を胸に抱えて、つま先立ちで敷物の上を進んだ。
# speaker: narrator
# term: eg_term_alabaster
壁も柱も、乳白色の石でできていた。アラバスターだ。
# speaker: heroine
# emotion: happy
石なのに、ろうそくの色みたい。……靴を抱えてる人、ほかにもいる。よかった
# speaker: heroine
この石、わざと使わせたんだって。弱ってた国の石の仕事を、立て直すために
# speaker: narrator
# term: eg_term_muhammad_ali
祈りの間の隅に、青銅の透かしの柵がある。奥に眠るのは、このモスクを建てたムハンマド・アリーだ。
# speaker: heroine
# emotion: teasing
自分のお墓のある建物で、国の仕事まで立て直そうとしたんだ。……欲ばりな人だね
# speaker: narrator
祈りの間の奥で、年配の男が一人、壁にもたれて静かに座っていた。{heroine_name}は声を出さずに、二歩、下がった。
# speaker: narrator
外の中庭には、木の屋根をかぶった泉がある。手と足を清めるための泉だ。
# speaker: narrator
その向こうに、鉄の時計塔が立っていた。塔は工事の足場に囲まれている。
# speaker: heroine
# emotion: surprised
あれ、時計だよね。モスクに、時計塔？
# speaker: narrator
足場の隙間から、大きな文字盤が見えた。針は、さっきから同じ所を指したままだった。
# speaker: heroine
止まってる……。いつから、あの時刻のままなんだろう
-> END

::: battle eg_cairo_main_citadel_battle
title: 三百十二人目
description: シタデルの時計塔の下で、時刻を聞いては人の目を見ている時計屋に会う。足場の中の時計が、一度でもまともに動いたことがあるのか、確かめたいのだという。
landmark: cairo_citadel
enemy_name: サイード
enemy_title: 聞きこみをする時計屋
enemy_description: 城の坂の下の時計屋。今は時計より、携帯の画面を替える仕事のほうが多い。フランスから来た時計塔が動いたことがあるのかを、通る人の目で確かめている。
quiz: eg_cairo_main_citadel_quiz
background: eg_bg_cairo_citadel
portrait: abstract
enemy_quote: 「今、何時かね」
:::

// ───── クイズ（本筋）。
// 場面の意図：
// - 出会い：「今、何時かね」と聞かれて、彼女はまず時計塔を見上げてしまう。サイードの鉛筆が止まる。「三百十二人目で、初めてだ」。
//   彼は、時計が長く動いていたなら年寄りは癖で塔を見るはずだと考え、時刻を聞いては人の目を見ている（譲る相手を探しているのではない）。
//   彼女は観光客なので「数に入れない」。笑いの入口。
// - 探し物：あの時計が一度でもまともに動いたことがあるか（オベリスクと取り替えた時計が、ただの置物だったのか）。
//   彼女は自分から聞きこみを手伝い、やり方をまねて、家族連れの目を見すぎて飴をもらう（迷子と思われる）。
// - 1811年の門（クイズ2）は、見晴らしの台から坂を見下ろして、重い話として置く。笑いを近くに置かない。
// - 警備の老人は、心づけのために劇的な話をする（鐘がゴーンと鳴っていた、馬ごと跳んだ男）。クイズ3の後、サイードの「劇的な話は、
//   みんなが覚える。地味な話は、たぶん本当だ」が、老人の「ゴーン」に向く。
// - 反転（型6）：彼女が老人の古い腕時計に気づく。裏ぶたの内側に、サイードが若いころに針で刻んだ印がある。探していた「動いた時計」は
//   見つからず、別の、動き続けた時計が見つかる。サイードは老人に名乗らない（「腕は、よかったらしい」）。白状の型にしない。
// - 謎として残すもの：塔の時計が動いたことがあるのか。最後まで分からない。「明日も、聞く」。
// - 結末の形：帳面に書き足して締めない（編に多いため）。サイードは懐中時計を、止まった塔の針に一度だけ合わせ、すぐ正しい時刻に戻して去る
//   （「礼儀だよ」）。彼女は、迷子と思われてもらった飴を口に入れて終える。彼女を許す・数に入れるの形にはしない。
=== eg_cairo_main_citadel_battle ===
# scene: battle
# background: eg_bg_cairo_citadel
# speaker: narrator
中庭の泉の向こうに、足場に囲まれた時計塔が立っている。
# speaker: narrator
塔の下の日陰に、灰色の上着の老人が腰かけていた。膝の上に、小さな帳面。
# speaker: narrator
誰かが前を通るたびに、老人は顔を上げて何か尋ね、帳面に短い縦の線を書き足していく。
# speaker: eg_said
# unnamed
お嬢さん。今、何時かね
# speaker: narrator
{heroine_name}は、ほとんど反射のように、まず時計塔を見上げた。それから、はっとして、携帯を取り出した。
# speaker: heroine
# reaction: heroine,surprised,sweat
あっ、ごめんなさい。あれ、止まってるんでした。ええと……
# speaker: narrator
老人の鉛筆が、帳面の上で止まっていた。
# speaker: eg_said
# unnamed
……今、塔を見たね
# speaker: heroine
え？　はい……見ました
# speaker: eg_said
# unnamed
三百十二人目で、初めてだ
# speaker: narrator
老人は立ち上がりかけ、ここがどこかを思い出したように、声を落とした。
# speaker: eg_said
# unnamed
あの時計が、長いこと動いていたなら、ここへ通う年寄りは、癖で塔を見るはずだ。毎日見ていた物は、目が覚えている
# speaker: eg_said
# unnamed
だから、時刻を聞いて、目を見る。手首を見た者、携帯を見た者、太陽を見た者。三百十一人、誰も塔を見なかった
# speaker: heroine
# emotion: worried
あの、わたし、さっきから、あの時計が止まってるのが気になってて……それで
# speaker: eg_said
# unnamed
……観光客か
# speaker: narrator
老人は、引きかけた線を、横線で消した。
# speaker: eg_said
# unnamed
数に入れない
# speaker: heroine
# reaction: heroine,exasperated,sweat
ひどい……
# speaker: eg_said
# unnamed
止まった時計は、一日に二度だけ正しい。あんたの目も、たまたま正しい所を向いただけだ
# speaker: enemy
# cutin: name
サイードだ。坂の下で、時計屋をやっている。……今は、時計より、携帯の画面を替える仕事のほうが多いがね
# speaker: heroine
# emotion: surprised
時計が動いてたかどうか、調べてるんですか。ここで、ずっと？
# speaker: enemy
あれは、フランスの王さまからの贈り物だ。だが、ただでもらったわけじゃない
# speaker: enemy
エジプトは、お返しに何を渡したと思う

::: quiz eg_cairo_citadel_clock_exchange
difficulty: easy
question: 老人は鉄の時計塔を見上げます。「この時計は、フランス王からの贈り物だ」と言います。エジプトは、お返しにフランスへ何を贈ったと言われているでしょう？
answer: フランス軍のための、200頭のアラブ馬。
answer: 城塞の金の玉座。いまはパリの博物館にある。
answer: ルクソール神殿のオベリスク。いまはパリに立っている。
correct: 3
hint: エジプトは、時計よりずっと古い時代の物を差し出した。
right: 時計は1846年ごろ、フランス王ルイ・フィリップから贈られました。その代わりにエジプトが渡したのが、ルクソール神殿のオベリスク。いまパリのコンコルド広場に立っています。時計は長く動かず、後にファルーク王が修理させました。三千年の石の柱と、止まった時計の取り替えっこです。
wrong: エジプトが渡したのは馬でも玉座でもなく、ルクソール神殿のオベリスクでした。いまパリのコンコルド広場に立っています。時計は長く動かず、後にファルーク王が直させました。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: enemy
    # term: eg_term_obelisk
    そう。ルクソールの神殿の、石の柱だ。今は、パリの広場に立っている
    # speaker: heroine
    # emotion: surprised
    あの大きな石の柱と、この時計を……
- else:
    # speaker: enemy
    # term: eg_term_obelisk
    オベリスクだよ。ルクソールの神殿の石の柱を一本、パリへ。今も、向こうの広場に立っている
    # speaker: heroine
    # emotion: surprised
    あの大きな石の柱と、この時計を……
}
# speaker: enemy
三千年の石と、この時計の取り替えっこだ。向こうの石は、今も立っている。こっちの時計は、動いているのを見た者がいない
# speaker: enemy
長いこと動かなかった、と言う人がいる。着いたときから動かなかった、と言う人もいる。話は山ほどあるが、どれも聞いた話だ
# speaker: enemy
時計屋として、どうしても知りたい。あれが一度でも、まともに動いたことがあるのか。……ないなら、わたしたちは、ずいぶん高い置物をもらったことになる
# speaker: narrator
{heroine_name}は、足場の隙間の文字盤を見上げた。それから、サイードの帳面を見た。線が、びっしり並んでいる。
# speaker: heroine
# emotion: serious
手伝わせてください。わたしも、知りたいです
# speaker: enemy
いいだろう。ただし、聞きこみは外でやる。ここは祈りの場所だ
# speaker: narrator
モスクを出て、城壁の上の見晴らしの台へ回る。眼下に、カイロの屋根が、霞の果てまで続いていた。
# speaker: narrator
サイードが帳面を開いて見せた。線の束の横に、小さな字で何か書いてある。
# speaker: heroine
手首、百三十八。携帯、百六十……。それと、『パリの時刻でなら分かる』って答えた人が、一人
# speaker: enemy
フランス人だった
# speaker: heroine
# emotion: teasing
ふふ……。ちょっと、分かる
# speaker: narrator
ちょうど、家族連れが一組、見晴らしの台へ上がってきた。{heroine_name}は、すっと前へ出た。
# speaker: heroine
すみません。今、何時ですか
# speaker: narrator
そして、父親の目を、じっと見た。じいっと。まばたきもせずに。
# speaker: narrator
父親が、一歩下がった。母親が、子どもを引き寄せた。
# speaker: narrator
いちばん小さな男の子だけが、ポケットから飴を一つ出して、{heroine_name}に差し出した。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……迷子だと思われた
# speaker: enemy
見すぎだ。目は、見ないふりをして見るものだ
# speaker: narrator
サイードは、帳面の端に、小さく飴の絵を描いた。笑いをこらえている口だった。
# speaker: narrator
城壁沿いに歩いていくと、壁の切れ目から、下へ折れ曲がっていく細い道が見えた。両側を、高い壁にはさまれている。
# speaker: narrator
サイードは、そこで足を止めた。帳面を、閉じた。
# speaker: enemy
あの下の門へ下りる道で、昔、人が大勢死んだ
# speaker: enemy
千八百十一年。祝いの式に、マムルークの長たちが招かれた。コーヒーでもてなされて、列を作って、あの坂を下りていった
# speaker: enemy
門に着いたとき、何が起きたと思う

::: quiz eg_cairo_citadel_closed_gate
difficulty: medium
question: 「1811年、マムルークの長たちが、式に招かれてここへ来た」と彼は静かに言います。「彼らはコーヒーを飲み、細い道を下りていった」。門で、何が起きたのでしょう？
answer: 門が閉められ、兵が壁の上から彼らを撃った。
answer: 新しい称号を与えられ、贈り物を持たされて家に帰された。
answer: 立ち去るのを拒み、1週間、城塞を乗っ取った。
correct: 1
hint: 式は、もてなしの形をしていた。長たちが坂を下りきった所で、それが変わった。
right: 1811年3月1日、ムハンマド・アリーは、息子の出陣を祝う式にマムルークの長たちを城塞へ招きました。長たちはコーヒーでもてなされ、列を作って細い坂道を下りました。門に着いたとき門が閉められ、両側の壁と屋根の上から兵が撃ちました。逃れた者は、ほとんどいなかったと伝えられます。
wrong: 長たちは、称号や贈り物を受け取って帰ったのでも、城塞に立てこもったのでもありません。坂を下りて門に着いたとき、門が閉められ、壁と屋根の上から撃たれました。逃れた者は、ほとんどいなかったと伝えられます。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: enemy
    ……そうだ。門が閉められて、壁と屋根の上から撃たれた
- else:
    # speaker: enemy
    門が閉められて、壁と屋根の上から撃たれたんだ
}
# speaker: enemy
逃れた者は、ほとんどいなかった
# speaker: narrator
サイードはそれきり黙った。{heroine_name}も、口を開かなかった。
# speaker: narrator
# se: pigeon_flutter
城壁の上から、鳩が一羽、飛び立った。
# speaker: narrator
二人はしばらく、細い坂を見下ろしていた。サイードの帳面は、閉じられたままだった。
# speaker: narrator
見晴らしの台の端に、紺の制服の老人が、折りたたみの椅子を出して座っていた。足もとに、湯気の立つお茶のコップと、小さなラジオ。
# speaker: heroine
# emotion: serious
あの人、ずっとここにいる感じがします
# speaker: narrator
言い終わる前に、{heroine_name}は歩きだしていた。今度は、目を見すぎないように、少しだけ横を見ながら。
# speaker: heroine
すみません。今、何時ですか
# speaker: narrator
警備の老人は、ためらわずに左の手首を見た。古い、銀色の腕時計だった。
# speaker: eg_cairo_citadel_guard
ちょうど、お茶のおかわりの時間だ
# speaker: narrator
追いついたサイードが、アラビア語で何か尋ねた。時計塔のほうを指さしながら。警備の老人の顔が、ぱっと明るくなった。
# speaker: eg_cairo_citadel_guard
あの時計？　鳴ってたとも！　わしが若いころは、毎時、ゴーン、ゴーンと、町じゅうに
# speaker: narrator
サイードが、{heroine_name}にだけ聞こえる声で言った。
# speaker: enemy
わたしは、あれが鳴るのを、一度も聞いたことがない
# speaker: eg_cairo_citadel_guard
それより、外国の人。この城には、もっとすごい話がある。あの坂でな、一人だけ、助かった男がいるんだ
# speaker: narrator
老人は椅子から立ち上がり、お茶のコップを地面に置いた。両手で、見えない手綱を握る。
# speaker: eg_cairo_citadel_guard
どうやって逃げたと思う？

::: quiz eg_cairo_citadel_one_survivor
difficulty: medium
question: 「一人だけ、逃げた男がいる！」と警備の老人が、見えない手綱を握って言います。有名な話では、彼はどうやって逃げたと語られているでしょう？
answer: 暗くなるまで、モスクの中に隠れていた。
answer: 馬に乗ったまま、城壁から跳び下りた。
answer: 持っていた金で、見張りの兵を買収した。
correct: 2
hint: 心づけをもらう話し手が好むのは、聞いた人が忘れられない話。
right: 言い伝えでは、一人のマムルークが馬ごと城壁から跳び下り、馬は死んだが本人は助かった、と語られます。けれど別の話では、彼は遅れて門の外で待っていて、裏切りに気づいて逃げ、シリアへ渡りました。劇的な方が覚えられ、地味な方が本当かもしれません。
wrong: よく語られる言い伝えでは、彼は馬ごと城壁から跳び下りて助かりました。ただ別の話では、門の外で待っていて、異変に気づいて逃げた、とも伝わります。
:::

# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: eg_cairo_citadel_guard
    そのとおり！　馬ごと、この壁から跳んだ。馬は死んで、男は助かった！
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    ……あの高さから
- else:
    # speaker: eg_cairo_citadel_guard
    馬ごとだ！　馬ごと、この壁から跳んだ。馬は死んで、男は助かった！
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    ……あの高さから
}
# speaker: narrator
老人は手綱を放して、得意そうに胸を張った。この話を、もう何百回も、人に聞かせてきた顔だった。
# speaker: enemy
別の話もある。その男は遅れて、門の外で待っていた。様子がおかしいと気づいて、逃げた。シリアまで
# speaker: eg_cairo_citadel_guard
そっちの話じゃ、誰も壁を見上げんよ
# speaker: enemy
劇的な話は、みんなが覚える。地味な話は、たぶん本当だ。……ゴーン、ゴーン、もな
# speaker: narrator
警備の老人は、聞こえないふりをして、お茶をすすった。左の手首で、銀の時計が光った。
# speaker: narrator
{heroine_name}の目が、そこで止まった。
# speaker: heroine
# emotion: surprised
その時計……ねじを巻くもの、ですか。携帯じゃなくて
# speaker: eg_cairo_citadel_guard
そうとも。わしがこの門に立った年から、一度も止まったことがない。坂の下の時計屋で、直してもらってからな。毎朝、お茶の前に、ねじを巻く
# speaker: narrator
# pause: 800
サイードの手が、止まった。
# speaker: enemy
……見せてもらえるか
# speaker: narrator
老人は、少し得意そうに時計を外して渡した。サイードは上着の内側から細い道具を出し、裏ぶたに当てて、老人の顔を見た。老人がうなずく。
# speaker: narrator
ふたが、小さな音を立てて開いた。サイードは片目に拡大鏡をはめて、ふたの内側をのぞきこんだ。
# speaker: narrator
銀の地に、針でひっかいたような、小さな字と数字が並んでいた。
# speaker: enemy
……サ。七十九
# speaker: narrator
ほとんど、息だけの声だった。{heroine_name}が口を開きかけると、サイードは、唇の前に指を一本立てた。
# speaker: eg_cairo_citadel_guard
いい時計屋だったんだろうな。もう、店はないだろうが
# speaker: enemy
……腕は、よかったらしい
# speaker: narrator
サイードはふたを閉め、時計を耳に当てて、しばらく黙って聞いた。
# speaker: enemy
……時計は、合わせる人がいるうちは、時計だ
# speaker: narrator
それから、急に時計屋の顔になった。
# speaker: enemy
二十秒、進んでいる。坂の下の店へ持っていきなさい。まだ、やっている
# speaker: eg_cairo_citadel_guard
まだあるのか、あの店！
# speaker: enemy
携帯の画面も、替えてくれるそうだ
{
- battle_score == 3:
    # speaker: enemy
    三つとも、針が合っていた。帳面に、丸を三つ付けておこう
- battle_score == 2:
    # speaker: enemy
    二つ、合っていた。わたしの帳面の中では、上等の部類だ
- else:
    # speaker: enemy
    当たりは少なかった。だが、塔を見上げたのは、あんただけだ
}
# speaker: narrator
警備の老人は、腕時計を耳に当てて、満足そうにお茶をすすった。
# speaker: narrator
帰りぎわ、サイードは中庭のほうを振り返った。モスクの屋根の向こうに、足場の時計塔の先が、少しだけのぞいている。
# speaker: enemy
動いている時計を、一つ見つけた。……探していたのとは、別のだがね
# speaker: enemy
あれが動いたことがあるかは、まだ分からん。明日も、聞く
# speaker: narrator
サイードは懐中時計を出して、ふたを開けた。足場の隙間の、動かない大きな針を見上げる。
# speaker: narrator
針を回して、懐中時計を、塔と同じ時刻に合わせた。それから、すぐに正しい時刻へ戻した。
# speaker: heroine
# reaction: heroine,surprised,question
今の、何ですか
# speaker: enemy
礼儀だよ。止まっている者にも
# speaker: narrator
# leave: enemy
サイードは懐中時計をポケットに戻して、坂のほうへ下りていった。
# speaker: narrator
{heroine_name}は、手のひらの飴を見た。男の子にもらったまま、まだ握っていた。包みをほどいて、口に入れる。
# speaker: heroine
# reaction: heroine,exasperated,sweat
……甘い。迷子だと思われた味
-> END

// ───── 本筋の後の寄り道（城塞の坂の下のカルカデ売り）。
// 結婚の祝いはカルカデで乾杯する（文化 S44）。どの道でも乾杯の話を聞く（告白のデートが seen で読む）。
// 出典は scenes/catalog.json（この knot の ID）。
=== eg_cairo_citadel_karkade ===
# scene: encounter
# title: 赤い冷たい飲み物
# at: visit cairo_citadel
# priority: +1
# person: eg_cairo_karkade_seller
# background: eg_bg_cairo_citadel
# speaker: narrator
城塞の坂を下りきった道ばたに、赤い水をなみなみと入れた、大きなガラスの壺の屋台が出ていた。
# speaker: eg_cairo_karkade_seller
# local_word: eg_cairo_word_karkade
カルカデ！　冷たいのがあるよ。温かいのもある
# speaker: heroine
# emotion: surprised
すごい色……。赤いジュース？
* [二つください。 # option: two]
    # money: -40
    # speaker: narrator
    売り子は器の口をひねり、氷の入ったコップに赤い水を注いだ。
    # speaker: heroine
    # emotion: happy
    甘い。……あと、少し酸っぱい。坂のあとに、ちょうどいい
    # speaker: eg_cairo_karkade_seller
    ハイビスカスの花だよ。暑い日は冷たく、寒い日は温かく
    # speaker: eg_cairo_karkade_seller
    それにね、結婚のお祝いのときは、これで乾杯するんだ
* [何でできているんですか。 # option: made_of]
    # speaker: eg_cairo_karkade_seller
    ハイビスカスの花から作るんだ。氷で冷やしてね
    # speaker: narrator
    売り子は小さな紙コップに少しだけ注いで、差し出した。代金はいらない、と手を振る。
    # speaker: heroine
    # emotion: happy
    いいんですか？　……甘くて、少し酸っぱい
    # speaker: eg_cairo_karkade_seller
    うまいだろう。結婚のお祝いのときは、みんなでこれを乾杯するんだよ
* [お祝いの飲み物ですか。 # option: celebrations]
    # money: -40
    # speaker: heroine
    お祭りの飲み物みたいな色だもんね
    # speaker: eg_cairo_karkade_seller
    よく分かったね。結婚のお祝いのときは、これで乾杯するんだ
    # speaker: narrator
    売り子は笑って、二つのコップに注いだ。氷が鳴った。
    # speaker: eg_cairo_karkade_seller
    今日は結婚じゃなくても、乾杯していい
-
# speaker: heroine
# emotion: smile
乾杯の色、なんだね
# speaker: narrator
彼女はコップの中の赤を、日に透かして見た。それから口を開いて、また閉じた。
# speaker: heroine
# emotion: shy
……ううん。何でもない。おいしいね、って言おうとしただけ
-> END
