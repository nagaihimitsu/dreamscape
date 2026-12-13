INCLUDE modules.ink
-> DONE

// カルナック神殿の場所のファイル（2026-11-29、単位7b。2026-12-07、作り直し「上り舟と下り舟」の段2で、本筋を書き直した）。
// 観光案内 → 観察 → 本筋（ハーゼム）。心臓のスカラベの屋台（古い筋）は消した。
//
// 本筋の芯（設計 6章・8章）：あとの座席の夜行で追いかけてきたハーゼムが、スカラベのまわりを声に出して数えながら歩いている。
// 願いごとは「借金が消えますように」（口に出しちゃう）。「ルクソールでも一番の案内人」を証明したくて、問題を三つ出すと言いだす。
// 三つとも知られたら、その日の名刺をくれる。知られなくても「宣伝だから」とくれる（名刺の「カイロ一の」に線が引いてあり、「ルクソール一の」と書き足してある）。
// クイズを勝ち負けの言葉で描かない（AGENTS.md。2026-12-07 の点検 G5-05 で「勝負」「負け」「勝ち」を言い換えた）。
// - クイズは三つとも今のまま（習わしの新しさ・女王のオベリスク・中庭の下の像）。前置きの言葉だけ、ハーゼムに替えた。
// - 二つ目の後の彼女の「隠したものって、残っちゃうんだね。……隠した人より、長く」で、ハーゼムが鞄の紐を握り直す（上り6を隠している：北行きの寝台のBの前触れ）。
//   三つ目の後の「空っぽは、空っぽだよ」も、Bの「全部確かめた。どれも空だった」の前触れ。言い切らない。
// - 最後に、数がわからなくなったハーゼムが七回をまわり直す。彼女が一緒に歩くか（歩けば karnak_seven）は、主人公の問いと彼女の答えで決まる。
//   歩かない道でも、願いごとを持たないのは彼女の境界（「まだ言葉になってないのを持って歩くの、嘘をつくみたいで」）。
// - 七回のミニゲームの結果：合えば二人の指がそろう（ハーゼムは九だった）。ずれれば、彼女が八回目を歩き、それを見た人たちも八回まわる
//   （新しい習わしが目の前でできる。フラグ eg_luxor_scarab_eight。北行きの寝台でハーゼムが一言読む）。
// - 願いの中身（彼女の）は誰も言わない（何がかなうとされるかは未確認なので、台詞にしない）。

::: observation luxor_karnak
name: カルナック神殿
description: ナイルの東岸の、アメン神の大神殿。古代の名はイペト・スウト（いちばん選ばれた場所）。奥に聖なる池がある。
image_asset: eg_img_luxor_karnak
clues: eg_obs_luxor_karnak_rams eg_obs_luxor_karnak_pylon eg_obs_luxor_karnak_axis
:::

::: clue eg_obs_luxor_karnak_rams
observation: luxor_karnak
kind: hotspot
title: 羊の頭のスフィンクス
description: 入口の両側に並ぶ羊の頭のスフィンクスは、もとは船着き場から第2塔門へ続く道に並んでいた。今の第1塔門を建てたときに、脇へ移された。
:::

::: clue eg_obs_luxor_karnak_pylon
observation: luxor_karnak
kind: hotspot
title: 未完成の塔門
description: 今の第1塔門は第30王朝に建て始めたが、最後まで完成しなかった。幅113m、厚さ15m。内側に積まれた日干しれんがが、どう建てたかの手がかりになっている。
:::

::: clue eg_obs_luxor_karnak_axis
observation: luxor_karnak
kind: hotspot
title: 門の奥へ続く道
description: アメン大神殿は、東西の軸に沿って建つ。けれど例外的に、南北の軸も持っている。
:::

// 観光案内。
// クイズの答え（習わしの古さ・オベリスクの足もと・中庭の下）を先に言わない。地の文で講義をしない。
// 聖なる池の身清め（ルクソール A1-2、観光・文化省）は、彼女が一行で言う。ハーゼムは本筋で出す（ここでは出さない）。
=== eg_luxor_karnak_guide ===
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_ram_sphinx
門までの道の両側に、羊の頭のスフィンクスが並んでいた。どれも同じ向きで、同じ顔で、道を見張っている。
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_karnak_guide_001
スフィンクスって、顔は人だと思ってた。ここのは、羊なんだね
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_karnak_guide_005
一頭くらい、よそ見してる子がいてもいいのに。……みんな、まじめ
# speaker: narrator
門をくぐると、また門がある。その奥に、まだ門がある。
# speaker: heroine
# voice: eg_luxor_karnak_guide_006
奥に行くほど、えらい人の部屋、みたいな感じ？　……わたしたち、どこまで入っていいんだろう
# speaker: narrator
# photo: eg_album_l018 # photo_caption: 空が広くなる、聖なる池
見上げるほどの柱のあいだを抜けると、急に空が広くなった。四角い大きな池が、平らに水をたたえている。
# speaker: heroine
# voice: eg_luxor_karnak_guide_007
ここで神官さんたちが体を清めてから、神さまに会いに行ったんだって。……毎日の、仕事の前に
# speaker: narrator
# term: eg_term_scarab
池のほとりに、石でできた大きなスカラベがのっていた。
# speaker: narrator
そのまわりを、何人もの人が、同じ向きにぐるぐる歩いている。誰も、口をきかない。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_luxor_karnak_guide_008
……みんな、同じ向きに回ってる。何かの、おまじない？
->->

// ───── 本筋。
// クイズ1：習わしは新しい／2：女王のオベリスクは倒されず包まれた／3：中庭の下の七百の像（ルグランの日誌は見つかっていない）。
// ハーゼムは二つ目の前で一度だけ声をひそめる。女王自身が囲った説（Digital Karnak の仮説）は、彼女が遠慮がちに一行で言う。
// 名刺は場面の中の物（品物の札は付けない）。
=== eg_luxor_main_karnak_battle ===
# scene
# title: ルクソール一の案内人
# on_done: count luxor_stories
# person: eg_hazem
# observe: luxor_karnak
-> eg_luxor_karnak_guide ->
-> observe ->
# background: eg_bg_luxor_karnak
# speaker: narrator
# term: eg_term_scarab
スカラベのまわりの列は、まだ黙って回りつづけていた。
# speaker: narrator
# photo: eg_album_l020 # photo_caption: 一人だけ、声に出して数える
その列の中に、一人だけ、声に出して数えている男がいた。
# speaker: eg_hazem
……よん。ご。……あれ、今のは五？　四？
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_luxor_main_karnak_battle_019
ハーゼムさん！
# speaker: narrator
# photo: eg_album_l021 # photo_caption: はみ出した座席の切符
ハーゼムは列から外れて、額の汗を手の甲でぬぐいながら手を振った。上着のポケットから、夜行の座席の切符がはみ出している。
// ルクソールの宿で初めて眠る前（初めて着いた日）だけ「着いたばかり」。day はカイロとの行き来で数え続けるので、ルクソールでは 1 にならない。
{ cond("not seen eg_luxor_hotel_first_morning"):
    # speaker: eg_hazem
    着いたばかり！　九時間半、座りっぱなし。……座席は、思ってたより、ずっと座席だった
- else:
    # speaker: eg_hazem
    着いてから、まだ腰が痛い。九時間半、座りっぱなし。……座席は、思ってたより、ずっと座席だった
}
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_main_karnak_battle_020
何を、まわってたんですか
# speaker: eg_hazem
スカラベのまわりを七回。願いごとは、口に出さずに。ルクソールの習わしだよ
# speaker: heroine
# voice: eg_luxor_main_karnak_battle_021
口に出さずに？　……数は、口に出してましたけど
# speaker: eg_hazem
数は、願いごとじゃないから
# speaker: heroine
# voice: eg_luxor_main_karnak_battle_022
じゃあ、願いごとは？
# speaker: eg_hazem
借金が消えますように、だよ
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: eg_luxor_main_karnak_battle_023
……口に、出しちゃった
# speaker: eg_hazem
あ
# speaker: narrator
# photo: eg_album_l022 # photo_caption: 口に、出しちゃった
ハーゼムはスカラベのほうを見て、ばつが悪そうに笑った。
# speaker: eg_hazem
いいんだ。どうせ、ここのスカラベは、カイロ一の案内人の願いなら、口に出さなくても聞いてくれる
# speaker: eg_hazem
# introduce: eg_hazem
……というわけで、ここからは、ルクソールでも一番の案内人の時間だ。問題を出そう
# speaker: heroine
# voice: eg_luxor_main_karnak_battle_043
問題？
# speaker: eg_hazem
この神殿の話を、三つ出す。三つとも知ってたら、今日の名刺をあげる
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_main_karnak_battle_025
名刺って……毎日、変わるんですよね
# speaker: eg_hazem
だから、値打ちがあるんだ。今日のは、今日しかない
# speaker: eg_hazem
一つ目。この、七回まわって願う習わし。……このスカラベと同じくらい、古いと思う？

::: quiz eg_luxor_karnak_scarab_walk
difficulty: easy
question: 「スカラベのまわりを7回。願いごとは口に出さずに」とハーゼムが言います。この習わしは、石のスカラベと同じくらい古いのでしょうか？
answer: はい。ファラオの時代の神官たちは、祭りのたびにその前で、まわりを7回歩いた。
answer: いいえ。習わしは新しいが、像はアメンヘテプ3世の時代の本物である。
answer: いいえ。習わしも像も、20世紀に訪れる人のために作られた。
correct: 2
hint: 台座の王さまは、ひざまずいている。まわりを歩く人の姿は、どこかに彫られているだろうか。
right: 7回まわって願う習わしは新しいものだと、ルクソールの観光案内のサイトは書いています。一方、像は本物の古代の物で、台座にはケプリ神に捧げ物をする、ひざまずいたアメンヘテプ3世が彫られています。もとは西岸の王の葬祭殿にあり、のちに（おそらくタハルカ王の時代に）聖なる池のそばへ移されました。三千年前の像のまわりで、今の人が自分の願いを重ねています。
wrong: 観光案内のサイトは、この習わしを新しいものだと書いています。ただし像のほうは本物で、アメンヘテプ3世の時代に作られ、西岸の葬祭殿から運ばれてきた物です。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    # voice: eg_luxor_main_karnak_battle_026
    歩く習わしのほうは、新しいんですよね。像は本物で、王さまの時代のものだけど
    # speaker: eg_hazem
    # reaction: enemy,exclamation
    ……知ってたか。ぼくも、去年まで知らなかった
    # speaker: heroine
    # voice: eg_luxor_main_karnak_battle_027
    去年？
    # speaker: eg_hazem
    去年、案内したお客さんに教わった。……案内人は、客から習うんだ
- else:
    # speaker: eg_hazem
    新しいんだって！　石は三千年、ここにいる。まわって願うのは、つい近ごろ始まったことなんだ
    # speaker: heroine
    # reaction: heroine,surprised,exclamation
    # voice: eg_luxor_main_karnak_battle_028
    えっ、そうなんですか
    # speaker: eg_hazem
    でも、新しい習わしだからって、借金が消えないとは限らないだろ
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_luxor_main_karnak_battle_029
    ……その理屈、ちょっと強引です
}
# speaker: eg_hazem
# photo: eg_album_l023 # photo_caption: 古い石に、新しい願い
古い石に、新しい願いを載せたって、石は怒らない。……次だ
# speaker: narrator
# term: eg_term_obelisk
# photo: eg_album_l024 # photo_caption: 空を刺す石
柱のあいだを抜けると、空を刺すような石の柱が立っていた。オベリスクだ。
# speaker: eg_hazem
ハトシェプスト女王のオベリスク。この神殿で、いちばん高い
# speaker: narrator
ハーゼムは、あたりを見回した。それから、声を落とした。
# speaker: eg_hazem
次の王さまはね、女王さまを消そうとした、って言われてる
# speaker: heroine
# voice: eg_luxor_main_karnak_battle_005
消そうとしたのに、まだ立ってる……

::: quiz eg_luxor_karnak_hatshepsut_obelisk
difficulty: medium
question: ハーゼムが声をひそめます。「次の王は、女王の記憶を消し去ろうとしたと言われている」。では、なぜハトシェプスト女王の高いオベリスクは今も立っているのでしょうか？
answer: 一度も引き倒されなかった。下の部分は後の門の石の中に収まることになり、トトメス3世がそこに自分の言葉を書き足した。
answer: 女王の神官たちが砂の奥深くに埋め、王の死後になってやっと再び掘り出された。
answer: 昔に倒れ、20世紀に考古学者たちが立て直した。
correct: 1
hint: 「消す」には、倒す以外のやり方もある。
right: トトメス3世はオベリスクを倒さず、新しい門を建てて、その石の柱の中に足もとを包み込みました。見えている上の部分には、女王の文の横に自分の文を書き足しています。なぜそうしたのかは分かっていません。新しい研究には、囲ったのは女王自身だったかもしれない、という仮説もあります。消すつもりが、守ることになったのかもしれません。
wrong: このオベリスクは倒されていません。足もとが後の門の石の柱に包まれ、上の部分にトトメス3世の文が足されました。倒れたのは対になるもう1本で、その先の部分は聖なる池の近くに置かれています。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    # voice: eg_luxor_main_karnak_battle_030
    倒されてないんです。足もとを、新しい門の石で包まれて……上に、次の王さまの文字が足されて
- else:
    # speaker: eg_hazem
    倒してないんだ。足もとを、新しい門の石の柱で包んだ。上には、自分の字を足した。……なぜかは、誰にも分からない
}
# speaker: heroine
# emotion: worried
# voice: eg_luxor_main_karnak_battle_031
……囲ったのは、女王さま自身だったかもしれない、っていう説もあるそうです
# speaker: eg_hazem
消したい人が囲ったのか、消されたくない人が囲ったのか。……どっちにしても、まだ立ってる
# speaker: narrator
# photo: eg_album_l025 # photo_caption: 包まれて、まだ立ってる
{heroine_name}は、オベリスクの根もとを包む石の前まで歩いていって、手を後ろに組んだまま、見上げた。
# speaker: heroine
# emotion: serious
# photo: eg_album_l026 # photo_caption: 手を後ろに組んで、見上げる
# voice: eg_luxor_main_karnak_battle_006
隠したものって、残っちゃうんだね。……隠した人より、長く
# speaker: narrator
# photo: eg_album_l027 # photo_caption: 鞄の紐を、握り直す
ハーゼムが、肩の鞄の紐を、ぎゅっと握り直した。
# speaker: eg_hazem
……そういうもん、かな
# speaker: narrator
それきり、彼は次の場所へ歩きだした。いつもより、少し早足だった。
# speaker: narrator
# photo: eg_album_l028 # photo_caption: 何もない中庭
連れていかれたのは、がらんとした中庭だった。乾いた土と、石のかけら。日差しだけが、たっぷりある。
# speaker: eg_hazem
最後の問題だ。ここ。……何もないだろ
# speaker: heroine
# voice: eg_luxor_main_karnak_battle_032
正直に言うと……はい

::: quiz eg_luxor_karnak_cachette
difficulty: medium
question: ハーゼムは広くて何もない中庭を指さします。「ここには何も見えないだろう」と彼は言います。1903年、この地面の下から何が見つかったのでしょうか？
answer: 王の死後の暮らしのための、金で満たされた秘密の部屋。
answer: 閉じられたままの、大神官とその家族全員の墓。
answer: 700体を超える石の像と、およそ1万7千の青銅の品。
correct: 3
hint: この中庭の発掘は、1903年から1907年まで続いた。一つの部屋や一つの墓なら、そんなにかかるだろうか。
right: 1903年、フランスのルグランが第7塔門の前の中庭で、石の像を700体あまり、青銅の物を1万7千ほど掘り出しました。新王国からプトレマイオス朝の終わりまでの、神官たちを表す像です。作業は1907年まで続き、像の多くはカイロの博物館へ運ばれました。出土品の一覧を書いた発掘日誌は、今も見つかっていません。何もないように見える広場の下に、いちばんたくさんの物が眠っていたのです。
wrong: 中庭の下から出たのは、石の像700体あまりと青銅の物1万7千ほどでした。神官たちを表す像で、のちに「カルナックの隠し場所」と呼ばれます。
:::

# background: eg_bg_luxor_karnak
{ quiz_correct:
    # speaker: heroine
    # voice: eg_luxor_main_karnak_battle_033
    像です。石の像が七百あまり。青銅のものが、一万七千くらい。……何もない所に、いちばんたくさん
- else:
    # speaker: eg_hazem
    像だよ。石の像が七百あまり。青銅の物が一万七千。何もない所に、いちばんたくさんあった
}
# speaker: eg_hazem
掘った人の日誌は、どこかへ消えた。何が出たか、全部は、もう分からない
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_main_karnak_battle_034
何もない、って言われると、かえって何か入ってそうに見えちゃいますね
# speaker: narrator
# photo: eg_album_l029 # photo_caption: 何もない所に、いちばんたくさん
ハーゼムは、すぐには答えなかった。乾いた地面を、靴の先で一度だけ蹴った。
# speaker: eg_hazem
# photo: eg_album_l030 # photo_caption: 靴の先で、一度だけ
……空っぽは、空っぽだよ。たいていは
{
- quiz_score == 3:
    # speaker: eg_hazem
    で、三つとも知ってた、と。……カイロ一の案内人が、ルクソールで名刺を取られた
- quiz_score >= 1:
    # speaker: eg_hazem
    知らないのが、あった。案内人の面目は、保った。……でも、名刺はあげる。宣伝だから
- else:
    # speaker: eg_hazem
    三つとも、知らなかった！　……知らなかったらあげない約束だったけど、あげる。宣伝だから
}
# speaker: narrator
# photo: eg_album_l031 # photo_caption: 書き直した名刺
ハーゼムが差し出した名刺は、手書きの「カイロ一の」に、線が一本引いてあった。
# speaker: narrator
その上に、「ルクソール一の」と書き足してあった。
# speaker: heroine
# reaction: heroine,happy,music
# voice: eg_luxor_main_karnak_battle_035
ふふっ。……書き直してある
# speaker: eg_hazem
列車の中で書いた。明日の分は、まだ考えてない
# speaker: narrator
名刺を受け取りながら、{heroine_name}は、船長の船の二艘のことを、小さな声で話した。
# speaker: eg_hazem
下りの舟が、ルクソールに……。あとで、見に行く。今は、スカラベが先だ
# speaker: narrator
池のほとりへ戻ると、スカラベのまわりを、知らない人が三人、黙って歩いていた。
# speaker: eg_hazem
さて、数え直しだ。さっきの五か四か、分からなくなったから、最初から
# speaker: narrator
ハーゼムが列に入っていく。{heroine_name}は、スカラベと、歩く人たちと、それから、こちらを見た。
# speaker: heroine
# voice: eg_luxor_main_karnak_battle_036
……わたしも、歩こうかな
* [「歩いておいでよ。数えておく」 # option: count_for_her]
    # rel: affection +1
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_main_karnak_battle_037
    うん。数えるのは、お願い。ハーゼムさんの数は、当てにならないから
    # speaker: narrator
    # photo: eg_album_l033 # photo_caption: 指を、一本ずつ折りながら
    彼女は台座の前に立ち、ハーゼムの後ろについて歩きだした。指を、一本ずつ折りながら。
    -> eg_luxor_karnak_seven ->
* [「願いごとは、決まってるの？」と聞く # option: ask_wish]
    # rel: spark +1
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_main_karnak_battle_038
    内緒。……でも、借金じゃないよ
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_main_karnak_battle_039
    数えてて。わたしの七回
    # speaker: narrator
    # photo: eg_album_l033 # photo_caption: 指を、一本ずつ折りながら
    彼女は台座の前に立ち、ハーゼムの後ろについて歩きだした。指を、一本ずつ折りながら。
    -> eg_luxor_karnak_seven ->
* [「無理に歩かなくてもいいよ」 # option: no_walk]
    # rel: trust +1
    # speaker: heroine
    # emotion: serious
    # voice: eg_luxor_main_karnak_battle_040
    ……うん。やっぱり、わたしは歩かない
    # speaker: heroine
    # voice: eg_luxor_main_karnak_battle_041
    願いごとがないんじゃないよ。まだ、言葉になってないの。なってないのを持って歩くの、なんだか、嘘をつくみたいで
    # speaker: narrator
    二人で日陰に立って、ハーゼムが一人で七回まわるのを見ていた。彼はまた、声に出して数えていた。今度は、十まで。
    # speaker: heroine
    # reaction: heroine,happy,music
    # voice: eg_luxor_main_karnak_battle_042
    ……三回、多い
-
# speaker: narrator
スカラベのまわりを、知らない人がまた一人、黙って歩きはじめていた。
-> END

// ───── 彼女が歩く七回を、口に出さずに数える所。ミニゲーム「七回を数える」（# minigame: karnak_seven）。
// 彼女が歩く道（count_for_her・ask_wish）だけ。歩かない道（no_walk）では遊ばない。
// 前を歩くハーゼムが声に出して数える（当てにならない数）。こちらは口に出さずに、彼女の七回を数える。
// 結果の選択肢に関係値は付けない（docs/13 4.4）。願いの中身は言わない。
// - counted_seven：こちらの七と彼女の七が合う。二人の指がそろう。ハーゼムは九だった。
// - miscounted：数えが割れる。彼女が自分で八回目を歩き、それを見た家族連れと次の客も八回まわる。
//   ハーゼム「案内人として言う。明日から、七か八か、聞かれる」（新しい習わしが、目の前で、自分たちのせいで生まれる）。フラグ eg_luxor_scarab_eight。
// おまかせは counted_seven。
=== eg_luxor_karnak_seven ===
# speaker: narrator
こちらは池のほとりに立って、口に出さずに数えはじめた。前を歩くハーゼムの数は、聞かないことにした。
# speaker: narrator
# minigame: karnak_seven auto counted_seven art.temple eg_img_luxor_karnak
台座のまわりには、ほかにも歩く人がいる。彼女がスカラベの頭の前を通るたびに、指が一本、折れていく。
* [数え：七回、彼女の指と同じに数えた # option: counted_seven]
    # speaker: narrator
    七。……彼女の七本目の指と、こちらの七が、同じ所で止まった。
    # speaker: narrator
    彼女が振り返った。こちらが指を七本立てて見せると、彼女も、折った七本の指を、そのまま見せた。
    # speaker: heroine
    # emotion: happy
    # voice: eg_luxor_karnak_seven_001
    同じだ
    # speaker: enemy
    ぼくは、九だった
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_luxor_karnak_seven_002
    ……ハーゼムさんの願いごと、二回分、多めに届いてるかも
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_karnak_seven_003
    わたしのは、内緒。数えてもらったけど、中身までは、あげない
* [数え：どこかで、彼女の数とずれた # option: miscounted]
    # set: eg_luxor_scarab_eight
    # speaker: narrator
    こちらの数は、彼女の指と合わなかった。どこかで一つ、ずれていた。
    # speaker: narrator
    彼女が振り返り、こちらの指を見て、目を丸くした。
    # speaker: heroine
    # reaction: heroine,surprised,interrobang
    # voice: eg_luxor_karnak_seven_004
    えっ。……わたし、七回、歩いたよね？
    # speaker: heroine
    # emotion: serious
    # voice: eg_luxor_karnak_seven_005
    ……じゃあ、もう一回、歩く。七か六か分からないままは、いやだから
    # speaker: narrator
    彼女は口をとがらせて、もう一周した。八回目。
    # speaker: narrator
    # photo: eg_album_l036 # photo_caption: 八回まわる習わしが、今できる
    近くで見ていた家族連れの父親が、子どもたちに何か言った。子どもたちも、八回まわりはじめた。
    # speaker: narrator
    次に来た二人連れも、八回まわった。
    # speaker: enemy
    # reaction: enemy,sigh
    ……案内人として言う。明日から、聞かれる。七か、八か
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_luxor_karnak_seven_006
    新しい習わしが、今、できるところ、見ちゃった。……わたしたちのせいで
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_karnak_seven_007
    願いごとは、八回分。……どれも、内緒
-
->->
