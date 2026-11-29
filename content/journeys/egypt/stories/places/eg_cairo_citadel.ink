INCLUDE modules.ink
-> DONE

// シタデルとムハンマド・アリー・モスクの場所のファイル（2026-11-29）。
// 観光案内 → 観察 → クイズ（サイード）→ 本筋の後の寄り道（坂の下のカルカデ売り）。
// 事実は調査 main C1〜C5 と観察の3点。時計は「長く動かなかった」まで（「一度も動かなかった」は言い切らない：main C3 の注）。
// 時計塔の針が今日動いていないのは、写真の足場から書いた場面の上の仮定（【仮定】）。
// 1811年の門の話（main C1）は重い話として、冗談や軽口を置かない。

// 観光案内。tourism/catalog.json の guideStoryId がこの knot を指す。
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
彼女がガイドブックを開いた。
# speaker: heroine
イスタンブールのモスクを手本にしたんだって。それまでのカイロの形とは、違う形
# speaker: narrator
モスクの入口で靴を脱ぎ、手に持って中へ入る。
# speaker: narrator
# term: eg_term_alabaster
壁も柱も、乳白色の石でできていた。アラバスターだ。
# speaker: heroine
# emotion: happy
石なのに、ろうそくの色みたい。……ここ、「アラバスター・モスク」とも呼ばれるんだって
# speaker: heroine
建てた人は、わざとこの石を使わせたの。弱っていた国のアラバスターの仕事を、立て直すために
# speaker: narrator
# term: eg_term_muhammad_ali
祈りの間の隅に、青銅の透かしの柵がある。奥に眠るのは、このモスクを建てたムハンマド・アリーだ。
# speaker: heroine
自分のお墓の建物で、国の仕事まで立て直そうとしたんだ。……欲ばりな人だね
# speaker: narrator
外の中庭には、木の屋根をかぶった泉がある。手と足を清めるための泉だ。
# speaker: narrator
その向こうに、鉄の時計塔が立っていた。塔は工事の足場に囲まれている。
# speaker: heroine
# emotion: surprised
あれ、時計だよね。モスクに、時計塔？
# speaker: narrator
足場の隙間から、大きな文字盤が見えた。針は、さっきから同じ所を指したままだった。
-> END

// ───── クイズ（本筋）。battles/catalog.json の eg_cairo_main_citadel_battle の storyId がこの knot を指す。
// 出会い方：試される（「今、何時かね」）。サイードは名乗るまで呼び名「老人」（# unnamed）。
// 反転：劇的な言い伝えと地味な別の話（main C2）→ 自分の「百年続く店」も盛った話だと白状する。
// 結末：置き時計は孫娘に譲る（主人公たちには譲らない）。本当の短い歴史を孫娘に言うかは、言わないまま。
=== eg_cairo_main_citadel_battle ===
# scene: battle
# background: eg_bg_cairo_citadel
# speaker: narrator
時計塔の下に、古いベンチが一つある。
# speaker: narrator
灰色の上着の老人が座って、懐中時計のふたを開けたり閉めたりしていた。
# speaker: eg_said
# unnamed
お嬢さん。今、何時かね
# speaker: heroine
# emotion: surprised
えっ？　あ、ちょっと待ってください
# speaker: narrator
彼女は携帯を出して、画面を老人に向けた。
# speaker: narrator
老人は画面を一度だけ見て、うなずいた。それから、足場の向こうの文字盤を見上げた。
# speaker: narrator
懐中時計のねじを巻き、針を回す。合わせた先は、携帯の時刻ではなかった。動かない、大きな針のほうだった。
# speaker: heroine
# emotion: surprised
……止まってるのに、合わせるんですか
# speaker: eg_said
# unnamed
止まった時計は、一日に二度だけ正しい。その二度のために、合わせてやる
# speaker: enemy
# cutin: name
時計屋の礼儀だよ。……サイードだ。城の坂の下で、時計屋をやっている
# speaker: enemy
時刻を聞くと、たいていの人は画面を見せて、行ってしまう。あんたは、わたしの手を見ていた
# speaker: heroine
え……。見てました。何をするのかなって
# speaker: enemy
店を閉めることにした。最後の置き時計を、毎日ねじを巻く人に譲りたくてね
# speaker: enemy
だから、ここで人を見ている。時刻を聞いて、その後どうするかを
# speaker: heroine
# emotion: worried
譲る人を、ここで探してるんですか。知らない人の中から
# speaker: enemy
知っている人は、みんな忙しい
# speaker: narrator
サイードは、足場に囲まれた時計塔を顎で示した。
# speaker: enemy
あれは、フランスの王さまからの贈り物だ。もらいっぱなし、というわけにはいかない
-> quiz(1) ->
# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: enemy
    # term: eg_term_obelisk
    そう。ルクソールの神殿の、石の柱だ。今はパリの広場に立っている
    # speaker: enemy
    三千年の石と、止まった時計の取り替えっこだ。……時計屋としては、少し胸が痛い
- else:
    # speaker: enemy
    # term: eg_term_obelisk
    オベリスクだよ。ルクソールの神殿の石の柱を一本、パリへ
    # speaker: enemy
    三千年の石と、止まった時計の取り替えっこだ。……時計屋としては、少し胸が痛い
}
# speaker: enemy
あの時計は、長いあいだ動かなかったそうだ。着いたときから動かなかった、と言う人もいる
# speaker: heroine
それでも、合わせてあげるんですね
# speaker: enemy
時計は、合わせる人がいるうちは、時計だ
# speaker: narrator
サイードは懐中時計を耳に当て、小さな音を聞いてから、ポケットに戻した。
# speaker: enemy
わたしの店も、合わせる人がいて、百年続いた。祖父の祖父の代から、この坂の下で
# speaker: heroine
# emotion: surprised
百年……。すごい
# speaker: narrator
サイードは返事をせず、中庭の外へ下りていく細い道のほうを向いた。声が、低くなった。
-> quiz(2) ->
# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: enemy
    ……そうだ。門が閉められ、壁の上から撃たれた
- else:
    # speaker: enemy
    門が閉められて、壁と屋根の上から撃たれたんだ
}
# speaker: enemy
逃れた者は、ほとんどいなかった
# speaker: narrator
サイードはそれきり黙った。彼女も、何も言わなかった。
# speaker: narrator
# se: pigeon_flutter
泉の屋根から、鳩が一羽、飛び立った。
# speaker: enemy
……だがね。一人だけ、助かった男がいると言われている
-> quiz(3) ->
# background: eg_bg_cairo_citadel
{ quiz_correct:
    # speaker: enemy
    馬ごと、城壁から。馬は死んで、男は助かった。そう語られている
- else:
    # speaker: enemy
    言い伝えではね、馬ごと城壁から跳んだんだ。馬は死んで、男は助かった
}
# speaker: enemy
別の話もある。その男は遅れて、門の外で待っていた。様子がおかしいと気づいて、逃げた。シリアまで
# speaker: heroine
地味なほうの話ですね
# speaker: enemy
ああ。劇的な話は、みんなが覚える。地味な話は、たぶん本当だ
# speaker: narrator
自分で言った言葉に、サイードは少しのあいだ黙った。
# speaker: enemy
……百年続く店、と言ったな。あれは劇的なほうだ
# speaker: enemy
店を始めたのは、わたしだよ。二十二の年に。祖父の祖父は、時計を持ったこともない
# speaker: heroine
# emotion: surprised
えっ。じゃあ……
# speaker: enemy
五十二年。孫娘には、百年と言ってある。あの子が小さいころから、ずっと
# speaker: heroine
# emotion: serious
責めたいわけじゃないです。……でも、短いほうの話も、聞きたいな
# speaker: narrator
サイードは彼女の顔を見た。それから、懐中時計を手のひらの上で一度だけ転がした。
# speaker: enemy
二十二の年に、隣の家の目覚まし時計を直した。直ったのがうれしくて、次の日に看板を出した
# speaker: enemy
……それだけだ。百年に比べると、短すぎる
# speaker: heroine
# emotion: smile
わたしは、そっちのほうが好きです。目覚まし時計から始まったお店
# speaker: narrator
サイードはベンチから立ち上がった。
# speaker: enemy
置き時計は、孫娘に譲ることにする。朝は弱い子だが、ねじを巻くのだけは忘れない
# speaker: heroine
目覚まし時計の話も、一緒に？
# speaker: enemy
それは……時計に聞いてくれ
{
- battle_score == 3:
    # speaker: enemy
    あんたたちは、時計を見る前に、時計の話を聞いた。いい客だ
- battle_score == 2:
    # speaker: enemy
    三つのうち二つ。上等だよ。止まった時計は、一日に二度しか当たらない
- else:
    # speaker: enemy
    当たらなくていい。止まった時計よりは、よく当たった
}
# speaker: narrator
# leave: enemy
サイードは懐中時計の針を、今度は携帯と同じ時刻に戻してから、坂のほうへ歩いていった。
# speaker: heroine
# emotion: smile
あのお孫さん、いつか本当の話を聞くのかな。……聞けるといいな。目覚まし時計の話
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
城塞の坂を下りきった道ばたに、赤い水の入った大きなガラスの器を据えた屋台があった。
# speaker: eg_cairo_karkade_seller
# local_word: eg_cairo_word_karkade
カルカデ！　冷たいのがあるよ。温かいのもある
# speaker: heroine
# emotion: surprised
すごい色……。赤いジュース？
* [Two, please. # option: two # translation: 二つください。]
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
* [What's it made of? # option: made_of # translation: 何でできているんですか。]
    # speaker: eg_cairo_karkade_seller
    ハイビスカスの花から作るんだ。氷で冷やしてね
    # speaker: narrator
    売り子は小さな紙コップに少しだけ注いで、差し出した。代金はいらない、と手を振る。
    # speaker: heroine
    # emotion: happy
    いいんですか？　……甘くて、少し酸っぱい
    # speaker: eg_cairo_karkade_seller
    うまいだろう。結婚のお祝いのときは、みんなでこれを乾杯するんだよ
* [Is it for celebrations? # option: celebrations # translation: お祝いの飲み物ですか。]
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
彼女はコップの中の赤を、日に透かして見た。それから、何か言いかけて、やめた。
# speaker: heroine
# emotion: shy
……ううん。何でもない。おいしいね、って言おうとしただけ
-> END
