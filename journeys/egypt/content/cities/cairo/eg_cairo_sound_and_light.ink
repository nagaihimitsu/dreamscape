INCLUDE modules.ink
-> DONE

::: memory eg_cairo_date_sound_and_light_memory
title: スフィンクスの答え
description: 夜の台地のショーで、隣の席のサルマがスフィンクスに質問をした。鼻はどこ？　答えたのは、座席の後ろの{heroine_name}だった。
:::

// ピラミッドの音と光のショーのデート（2026-11-30 作り直し。W3）。地図にない場所 cairo_sound_and_light は、このデートだけ（設計 5章）。
// 地図に出るのは夜、スフィンクスの本筋を終えた後（頭の # when:）。ラシードがスフィンクスの代わりになぞを問うた後の夜（同じ日とは限らない）、という前提で書く。
// 彼女が今度はスフィンクスの代わりに答える。昼の対決と鏡のように重なるので、重なりを呼応にする一言を置く（2026-12-07。SCENE_PLAN 7章）。
// 芯：ショーそのものを体験として書く（冷えた客席・台地に響く低い声・光がピラミッドをなめる・後ろの列の別の言葉のささやき・隣の客）。
//   隣の席の七歳のサルマは、「スフィンクスは夜しゃべる」と祖父に聞いて、手のひらに質問を書いてきた。語りの切れ目に叫ぶが、録音の語りは答えない。
//   彼女は、昔は頭の中に人が入ってしゃべったという話（sub L2【伝説】）と、頭の穴は百年ほど前にふさがれた（同【事実】）を一言ずつ思い出し、
//   自分がスフィンクスの代わりに答えると決める。座席の後ろから、低く遅く短い声で（体を動かす瞬間）。
//   サルマの質問は「あなたの鼻は、どこ？」。彼女の即興の答え（毎晩、光に探してもらっている）に、光がちょうどピラミッドを走る（笑い）。
//   後ろの列に「シーッ」とにらまれるが、謝らずに、スフィンクスの声のまま「叱られた」と言って切り抜ける（謝る拍は編全体で減らす）。山場の静けさで、サルマの祖父が大いびきをかく（笑い）。
// 小話：sub L1（語り手はスフィンクス・三人の王・言葉は10から選べる【事実】）。ショーの台詞そのものは確かめていないので、語りの中身は書かない。
//   言葉の選び方（日ごとか、耳あてか）も確かめていないので書かない。
// 噛み合い1回目：「わたしが答えちゃ、だめかな」。やってみて／嘘になるよ（噛み合わないと、彼女が言い返して一人でやる：主人公とのぶつかり）／手で筒を作って差し出す。
// 噛み合い2回目：出口へ向かう列で「わたしのスフィンクス、どうだった？」。からかう／鼻の答えのことを聞く／聞いていたのは君だけ、と言う。
// 主題の言葉（書いた言葉・自分の言葉・分からないと言える）は言わない。「誰かに語らせる」も台詞にしない。代わりに答える、という行為で見せる。
// 段階4で、まだフィナーレの前なら、告白のデートの前触れの一言（設計 5章）。
// 反転は使わない（祖父は「知っていた」にならない。寝ていただけ）。
=== eg_cairo_date_sound_and_light ===
# scene
# title: スフィンクスの答え
# when: time night
# when: done eg_cairo_main_great_sphinx_battle
# person: eg_salma
# on_done: count dates
# background: eg_bg_cairo_sound_and_light
# tint: off
# speaker: narrator
台地のふもとに、客席の列が並んでいた。椅子は冷たく、砂の上を渡ってくる風は、昼とは別の土地のように冷えている。
# speaker: narrator
暗がりの奥に、スフィンクスとピラミッドの形が、空より少しだけ黒く沈んでいた。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    # voice: eg_cairo_date_sound_and_light_063
    明るいときに見上げた顔、ですよね。……暗いと、知らない人みたいです
- else:
    # speaker: heroine
    # emotion: teasing
    # voice: eg_cairo_date_sound_and_light_064
    明るいときに会いに行った顔なのに。暗いと、ちょっと偉そう
}
# speaker: narrator
# photo: eg_album_c176 # photo_caption: 握りしめた手と、舟をこぐ祖父
隣の席では、七つくらいの女の子が、膝をそろえて座っていた。その向こうで、おじいさんが腕を組み、もう舟をこいでいる。
# speaker: narrator
女の子は、スフィンクスから目を離さない。片方の手を、ぎゅっと握りしめたまま。
# speaker: narrator
# photo: eg_album_c177 # photo_caption: 語らされるスフィンクス
光が一筋、スフィンクスの顔に当たった。客席のざわめきが、すっと引いていく。
# speaker: narrator
低い声が、台地いっぱいに響いた。スフィンクスが、三人の王の話を語りはじめる。
# speaker: heroine
# emotion: surprised
# voice: eg_cairo_date_sound_and_light_029
……声、大きい。お腹のほうに響く
# speaker: narrator
# photo: eg_album_c178 # photo_caption: 下から光に染まるピラミッド
クフ王のピラミッドが、下から順に光に染まっていく。後ろの列では、別の言葉の小さなささやきが、ずっと続いていた。
# speaker: narrator
語りがひと息ついた、そのときだった。
# speaker: eg_salma
# unnamed
すみませーん！
# speaker: narrator
# photo: eg_album_c179 # photo_caption: しつもん、あります！
隣の女の子が立ち上がって、スフィンクスに向かって、英語で叫んだ。
# speaker: eg_salma
# unnamed
しつもん、あります！
# speaker: narrator
スフィンクスは答えなかった。光は次のピラミッドへ移り、低い声は、王の話の続きを語りはじめた。
# speaker: narrator
# photo: eg_album_c180 # photo_caption: 手のひらの質問
女の子はしばらく立ったまま待って、それから、椅子に腰を落とした。握っていた手のひらを開く。ペンで、何か書いてあった。
# speaker: eg_salma
# cutin: name
サルマ。七歳。……スフィンクスは夜しゃべる、っておじいちゃんが言った。だから、質問、考えてきたのに
# speaker: eg_salma
聞いてない。ずっと、自分の話ばっかり
# speaker: heroine
# emotion: worried
# voice: eg_cairo_date_sound_and_light_030
……ずっと、自分の話ばっかり。たしかに
# speaker: heroine
# voice: eg_cairo_date_sound_and_light_031
語りの言葉は、十の中から選べるんだって。……でも、聞いてくれる耳は、一つもないみたい
// 彼女が自分で思いつき、自分でやると決める所。知っていることは一言ずつ、彼女の声で（読み上げにしない）。
# speaker: narrator
{heroine_name}は、スフィンクスとサルマの手のひらを見比べていた。それから、こちらに顔を寄せて、声を落とした。
# speaker: heroine
# voice: eg_cairo_date_sound_and_light_032
昔の旅の人が書いてるの。神官が頭の中に入って話すと、スフィンクスがしゃべってるみたいだったって。本当かは分からないけど
# speaker: heroine
# voice: eg_cairo_date_sound_and_light_033
頭のてっぺんの穴は、百年くらい前に、ふたをされちゃった。……だから、今は外からしか入れないね
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_sound_and_light_034
……ねえ。わたしが答えちゃ、だめかな。スフィンクスの代わりに
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_date_sound_and_light_035
スフィンクスの前では、ラシードさんがスフィンクスの代わりに問いを出したでしょ。……今度は、わたしが答える番
* [「やってみて」 # option: first_go]
    # profile: attentive
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_cairo_date_sound_and_light_036
        ……背中を押されると、急にこわくなる。声が震えても、笑わないでね
        # speaker: narrator
        彼女は、二回、深く息を吸った。
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: eg_cairo_date_sound_and_light_037
        言ったね。……見てて。ちゃんと、それっぽくやるから
    }
* [「嘘になるよ」 # option: first_a_lie]
    # profile: honest
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_sound_and_light_038
        分かってる。でも、黙ってたら、あの子、ショーが終わるまで待つんだよ
        # speaker: heroine
        # voice: eg_cairo_date_sound_and_light_039
        嘘になるなら、わたしの嘘にする。あなたは、知らない顔してて
        # speaker: narrator
        言い返す間もなかった。彼女はもう、座席の背から身を乗り出していた。
    - else:
        # speaker: heroine
        # reaction: heroine,surprised,question
        # voice: eg_cairo_date_sound_and_light_040
        嘘……。そっか、そうだよね
        # speaker: heroine
        # voice: eg_cairo_date_sound_and_light_041
        じゃあ、すぐ嘘だって分かる嘘にする。あの子が笑えるのだけ
    }
* [両手で筒を作って、彼女の口もとに差し出す # option: first_megaphone]
    # profile: playful
    # memory: eg_cairo_date_sound_and_light_memory
    { romance_result == "negative":
        # speaker: narrator
        差し出した筒を見て、彼女は吹き出した。
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_cairo_date_sound_and_light_042
        や、やめて、笑っちゃう……！　低い声、出せなくなる
        # speaker: narrator
        後ろの列から、咳払いが一つ聞こえた。彼女は口を押さえて、こちらの筒をそっと下ろさせた。
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: eg_cairo_date_sound_and_light_043
        ……それ、いい。スフィンクスの頭の中は、ここね
        # speaker: narrator
        彼女は筒に口を寄せた。笑いをこらえて、肩が小さく揺れている。
    }
-
// 代わりに答える。彼女の声は「低く、遅く、短い」。スフィンクスの前のラシードの問いの声に「似ていた」とだけ書く。
# speaker: narrator
# photo: eg_album_c184 # photo_caption: 座席の後ろの低い声
{heroine_name}は、サルマの座席の後ろへ、そっと顔を寄せた。サルマからは見えない高さで。
# speaker: heroine
# emotion: serious
# voice: eg_cairo_date_sound_and_light_044
……サルマ。質問を、言いなさい
# speaker: narrator
低くて、遅くて、短い声だった。スフィンクスの前でなぞを出したラシードの声に、少しだけ似ていた。
# speaker: narrator
# photo: eg_album_c185 # photo_caption: あなたの鼻は、どこ？
サルマが、びくっと背筋を伸ばした。スフィンクスを見つめたまま、手のひらに書いてきた質問を言う。
# speaker: eg_salma
あなたの鼻は、どこ？
# speaker: narrator
こちらの隣で、彼女の肩が一度ふるえた。笑いをこらえて、声を作り直す。
# speaker: heroine
# voice: eg_cairo_date_sound_and_light_045
落とした。ずっと、昔に
# speaker: eg_salma
さがした？
# speaker: heroine
# voice: eg_cairo_date_sound_and_light_046
毎晩。だから、夜になると、光に探してもらっている
# speaker: narrator
# photo: eg_album_c186 # photo_caption: 光に、探してもらっている
ちょうどそのとき、白い光が、ピラミッドの斜面を端から端へ、なめるように走った。
# speaker: eg_salma
……ほんとだ。探してる！
# speaker: narrator
サルマは光の行方を追って、身を乗り出した。それから、もう一度スフィンクスのほうへ向き直る。
# speaker: eg_salma
見つかったら、どうするの？
# speaker: heroine
# voice: eg_cairo_date_sound_and_light_047
くしゃみを、する。何千年ぶりの
# speaker: narrator
# photo: eg_album_c187 # photo_caption: くしゃみを、する
サルマが両手で口を押さえて、声を立てずに笑い転げた。
# speaker: narrator
「シーッ」と、後ろの列から鋭い声が飛んだ。
# speaker: narrator
{heroine_name}は座席の陰で小さくなった。息を止めたまま、サルマの耳もとに、最後の一言だけ落とす。
# speaker: heroine
# reaction: heroine,shy,sweat
# voice: eg_cairo_date_sound_and_light_048
……スフィンクスも、叱られる。今夜は、ここまで
# speaker: narrator
# photo: eg_album_c188 # photo_caption: 口にチャック
サルマは真顔でうなずいて、口にチャックをする手まねをした。後ろの人は、まだこちらをにらんでいた。
// 山場の静けさを、祖父のいびきが破る。にらんでいた人まで笑って、彼女の失敗が少しだけ帳消しになる。
# speaker: narrator
語りは終わりに近づき、三つのピラミッドが、いっせいに光の中に浮かんだ。客席のどこかで、息をのむ音がした。
# speaker: narrator
# photo: eg_album_c190 # photo_caption: 静けさのまんなかの、いびき
その静けさのまんなかで、サルマのおじいさんが、盛大にいびきをかいた。
# speaker: narrator
今度は、後ろの列からも、こらえきれない笑いがもれた。にらんでいた人まで、口を押さえて下を向いている。
# speaker: heroine
# reaction: heroine,teasing_big,music
# voice: eg_cairo_date_sound_and_light_049
……今の、わたしより、ずっとうるさかった
# speaker: narrator
# photo: eg_album_c191 # photo_caption: いいショーだったな
最後の光が消えて、客席の明かりがついた。おじいさんが目を開けて、大きく伸びをする。
# speaker: eg_salma_grandfather
……いいショーだったな、サルマ
# speaker: eg_salma
おじいちゃん、寝てた。スフィンクス、わたしに答えたよ。鼻、毎晩さがしてるんだって
# speaker: eg_salma_grandfather
そうか。わしが小さいころは、何も言ってくれなかったがな
# speaker: narrator
# photo: eg_album_c192 # photo_caption: スフィンクスに大きく手を振る
サルマはおじいさんの手を引いて、出口のほうへ歩きだした。途中で一度だけ振り返り、スフィンクスに大きく手を振った。
# speaker: narrator
こちらには、振らなかった。{heroine_name}は少しだけ残念そうに、それから、満足そうに笑った。
# speaker: narrator
出口へ向かう人の列は、ゆっくりしか進まなかった。彼女はスカーフを首に巻き直して、こほん、と咳をした。声が少しかすれている。
# speaker: heroine
# emotion: teasing
# voice: eg_cairo_date_sound_and_light_050
……ねえ。わたしのスフィンクス、どうだった？　正直に
* [「本物より、こわかった」 # option: second_scarier]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_cairo_date_sound_and_light_051
        こわかった……？　わたし、やさしくしたつもりだったんだけど
        # speaker: heroine
        # voice: eg_cairo_date_sound_and_light_052
        あの子、こわがってなかったよね？　……なかったよね？
    - else:
        # speaker: narrator
        # photo: eg_album_c194 # photo_caption: 砂、まだ払ってもらってません
        彼女はわざと背を丸めて、かすれた低い声を作った。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        # voice: eg_cairo_date_sound_and_light_053
        ……砂、まだ払ってもらってません
        # speaker: heroine
        # emotion: teasing
        # voice: eg_cairo_date_sound_and_light_054
        ……ふふっ、だめ。何千年分の苦情って、自分で言って笑っちゃう
    }
* [「鼻の答え、とっさに出たの？」 # option: second_the_nose]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_cairo_date_sound_and_light_055
        うん、とっさに。……あの子、明日の夜も、光が鼻を探してるって思って見るのかな
        # speaker: heroine
        # voice: eg_cairo_date_sound_and_light_056
        ちょっと、言いすぎたかも。くしゃみは、とくに
    - else:
        # speaker: heroine
        # reaction: heroine,happy,sparkle
        # voice: eg_cairo_date_sound_and_light_057
        出たの！　自分でもびっくりした。頭の中に、誰かいたのかも
        # speaker: heroine
        # emotion: teasing
        # voice: eg_cairo_date_sound_and_light_058
        ……わたしだけど
    }
* [「あの子の質問、最後まで聞いてたのは君だけだった」 # option: second_you_listened]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: eg_cairo_date_sound_and_light_059
        ……そんなふうに言われると、恥ずかしい。半分は、わたしがやってみたかっただけだよ
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_cairo_date_sound_and_light_060
        ……うん。手のひらに書いてくるくらい、聞いてほしかったんだもん。見てられなかった
    }
-
{ romance_stage >= 4 and not cond("done eg_cairo_date_confession"):
    # speaker: heroine
    # emotion: shy
    # voice: eg_cairo_date_sound_and_light_061
    ……答えるのって、案外どきどきするね。今度、わたしが何か言うときは、ちゃんと最後まで聞いてね
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_cairo_date_sound_and_light_062
    スフィンクス、明日の夜も、鼻を探してもらうんだね。……お疲れさま
}
# speaker: narrator
振り返ると、スフィンクスの顔は、もう暗がりの中に戻っていた。
-> END
