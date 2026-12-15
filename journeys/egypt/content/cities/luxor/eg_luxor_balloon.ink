INCLUDE modules.ink
-> DONE

::: memory eg_luxor_date_balloon_memory
title: 太陽にしか分からない言葉
description: 夜明けの気球で、日が出た瞬間に、彼女の両手が上がった。操縦士のマナールは、それを「ヒヒが一匹」と数えた。降りてから彼女が朝日に言った言葉は、まだ教えてもらっていない。
:::

// 夜明けの熱気球のデート（2026-12-14、一から書き直した。前の題は「死者の岸の上の朝」）。噛み合いの選択は2回。クイズはない。
// 芯：墓の壁の夜の書では、夜明けに太陽を迎える係はヒヒで、両手を上げ、胸を叩き、太陽にしか分からない言葉で叫ぶ。
//   日が出た瞬間、彼女の両手が思わず上がり、操縦士マナールが「一匹」と数える。
//   ラメセウムの倒れたラムセス2世の像と、ディオドロスの書き写した台の言葉、シェリーの詩「オジマンディアス」。
//   シェリーはその詩に、妻を呼ぶ名から作った筆名で署名した。読んだ人のほとんどは気がつかない、もう一つの「太陽にしか分からない言葉」。
//   終わりに、彼女は朝日に何か言って、教えない。
// マナールは、確認を声に出して数える操縦士。数える理由は、古代の神官がアペプの人形を焼いて太陽を助けた話への冗談にした（前の版の事故の一言はやめた）。
// ゲームの一日は9:00に始まるので、夜（time night）に始めるデートにし、前の夜の宿から書き出して、夜明けを地の文で書く。彼女の台詞で時刻を言わない。
// 出典は scenes/catalog.json。
=== eg_luxor_date_balloon ===
# scene
# title: 太陽にしか分からない言葉
# when: count luxor_stories >= 1
# when: time night
# hint: ルクソールの観光を一つ終えた日の夜に
# on_done: count dates
# background: eg_bg_luxor_hotel
# speaker: narrator
宿の受付で、夜明けの気球を頼んだ。迎えの車は、まだ暗いうちに来るという。
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: teasing
    起きられなかったら、起こしてね。ノックは三回。……四回目からは、怒るかも
- else:
    # speaker: heroine
    気球、一回乗ってみたかったの。……高い所、ちょっと苦手なんだけど
}
# speaker: narrator
少しだけ眠って、まだ星の残るうちに宿を出た。
# background: eg_bg_luxor_balloon
# tint: off
# speaker: narrator
# se: eg_balloon_burner
川を渡った先の暗い原っぱで、ごうっと火が鳴った。
# speaker: narrator
炎の明かりに、地面に寝そべった気球の布が、大きな生き物のお腹みたいに浮かび上がる。
# speaker: narrator
あちこちで火が鳴り、寝そべった気球が、ひとつ、またひとつ、起き上がっていく。
# speaker: eg_manar
# cutin: name
おはようございます。操縦士のマナールです。飛ぶ前に、数えます
# speaker: eg_manar
一、燃料
# speaker: narrator
マナールは、かごの隅に並んだ燃料の筒を、一本ずつ手のひらで叩いて回った。
# speaker: eg_manar
二、風
# speaker: narrator
指を一本なめて、暗い空にかざす。
# speaker: heroine
# emotion: surprised
……それで、分かるんですか？
# speaker: eg_manar
分かる。あと、さっき無線でも聞いた。……両方やる
# speaker: eg_manar
三、お客さんの顔色。……そちらの方、少し白い
# speaker: heroine
# reaction: heroine,surprised,sweat
ばれました。……高い所、苦手で。でも、乗りたいんです。苦手なまま
# speaker: eg_manar
いい答え。苦手な人は、ちゃんとかごにつかまる。いちばん安全なお客さん
# speaker: narrator
気球がすっかり立ち上がり、かごが、地面の上でまっすぐになった。乗りこむ番だ。
* [手を差し出す # option: first_hand]
    # profile: bold
    # memory: eg_luxor_date_balloon_memory
    { romance_result == "negative":
        # speaker: heroine
        ありがとう。でも、最初の一歩は、自分で上がりたいの。……手は、降りるときに借りるね
        # speaker: narrator
        彼女はかごの縁に両手をかけて、えいっと足を上げた。
    - else:
        # speaker: heroine
        # emotion: shy
        ……うん。じゃあ、一回だけ
        # speaker: narrator
        彼女は手を借りて、かごの中へ降りた。降りてからも、すぐには離さなかった。
    }
* [先に乗って、中から待つ # option: first_ahead]
    # profile: attentive
    # memory: eg_luxor_date_balloon_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        あ、先に行っちゃった。……ずるい。そっち、いちばん景色のいい角でしょう
        # speaker: narrator
        彼女は少し遅れて、かごの縁をまたいだ。
    - else:
        # speaker: heroine
        # emotion: smile
        先にいてくれると、どこに足を下ろせばいいか分かる。……行くね
        # speaker: narrator
        彼女は、こちらの足もとを見て、同じ所に足を下ろした。
    }
* [「怖かったら、目を閉じてていいよ」 # option: first_eyes]
    # profile: honest
    # memory: eg_luxor_date_balloon_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        閉じないよ。閉じたら、乗った意味がないもん
        # speaker: narrator
        彼女は唇を結んで、自分からかごの縁をまたいだ。
    - else:
        # speaker: heroine
        # emotion: smile
        閉じない。……でも、閉じたくなったら、そっちの袖をつかむね。先に言っとく
        # speaker: narrator
        彼女は笑って、自分からかごの縁をまたいだ。
    }
-
# speaker: eg_manar
四、全員乗った。……上がります
# speaker: narrator
# se: eg_balloon_burner
火が鳴るたびに、地面が少しずつ遠くなる。気がつくと、まわりの暗い空に、いくつもの気球が浮かんでいた。
# speaker: narrator
東の空のふちが、ほんの少し、白くなりはじめた。
# speaker: eg_manar
下の崖の向こうに、王さまの墓の谷がある。墓の壁には、夜のことが描いてある
# speaker: eg_manar
太陽は、夕方、西に沈んで、地面の下の国を、舟で通る。夜は十二の時間に分かれていて、一時間ごとに、違う国がある
# speaker: eg_manar
今は、十二時間目。いちばん最後の時間
# speaker: heroine
最後の時間には、何があるんですか？
# speaker: eg_manar
太陽が、甲虫の姿になって、東から出る
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: heroine
    # emotion: happy
    スカラベだ。カルナックの池で、まわりをぐるぐる歩いてる人たちがいた
}
# speaker: eg_manar
でも、出る前に、蛇がいる。アペプ。夜のあいだ、太陽の舟を止めようとする、大きな蛇
# speaker: heroine
# emotion: worried
……毎晩？
# speaker: eg_manar
毎晩。だから、昔の神官は、神殿で太陽を手伝った
# speaker: eg_manar
蝋で蛇の人形を作って、つばを吐いて、左の足で踏んで、ナイフで切って、火にくべた
# speaker: heroine
# emotion: surprised
神官さんが、つば……
# speaker: eg_manar
本に、手順が書いてある。章ごとに。「アペプにつばを吐く」「左の足でアペプを汚す」
# speaker: heroine
# reaction: heroine,smile,sweat
手順書があるんだ……！
# speaker: eg_manar
わたしは、蛇は焼かない。……数える。燃料、風、顔色
# speaker: eg_manar
古代の神官と、だいたい同じ仕事。太陽が、ちゃんと出るように
# speaker: heroine
# emotion: teasing
じゃあ、今朝お日さまが出たら、マナールさんのおかげですね
# speaker: eg_manar
半分。残りの半分は、ヒヒ
# speaker: heroine
……ヒヒ？
# speaker: eg_manar
十二時間目の終わりに、太陽を迎える係がいる。ヒヒ。墓の壁でも、神殿のオベリスクの台でも、両手を上げて、朝日を拝んでいる
{ cond("done eg_luxor_finale_battle"):
    # speaker: heroine
    # emotion: happy
    ルクソール神殿の、オベリスクの台のヒヒだ
}
# speaker: eg_manar
本物のヒヒも、朝、日の当たる所に集まって、騒ぐ。昔の人は、それを見ていた
# speaker: eg_manar
壁の文では、ヒヒは拳で胸を叩いて、太陽にしか分からない言葉で、叫ぶ
# speaker: heroine
太陽にしか分からない言葉……。何て言ってるんだろう
# speaker: eg_manar
さあ。わたしは、太陽じゃないから
# speaker: narrator
東の空が、赤から金に変わっていく。かごの中の誰も、もう何も言わなかった。
# speaker: narrator
# pause: 800
地平のふちから、日が顔を出した。ナイルが、一本の光る線になった。
# speaker: narrator
{heroine_name}の両手が、ぱっと上がった。
# speaker: heroine
# emotion: surprised
……生まれた！
# speaker: eg_manar
一匹
# speaker: heroine
え？
# speaker: eg_manar
ヒヒが、一匹
# speaker: heroine
# reaction: heroine,surprised,sweat
ちょっと……！　今のは、勝手に上がったの。手が
# speaker: eg_manar
本物のヒヒも、そう言う
# speaker: narrator
彼女は真っ赤になって手を下ろしかけて、……やめた。朝の光が、上げた指の先を金色にしていた。
* [自分も両手を上げる # option: second_raise]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        ……なんで乗っかるの。マナールさんに数えられるよ
        # speaker: eg_manar
        二匹
        # speaker: heroine
        ほら
    - else:
        # speaker: heroine
        # emotion: happy
        ……ふふ。仲間がいた
        # speaker: eg_manar
        二匹
        # speaker: narrator
        二人で手を上げたまま、しばらく黙って朝日を見ていた。
    }
* [「似合ってる」 # option: second_suits]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        ……それ、ほめてる？　ヒヒが似合うって
        # speaker: narrator
        彼女は手を上げたまま、横目でこちらをにらんだ。にらみながら、口のはしが笑っていた。
    - else:
        # speaker: heroine
        # emotion: shy
        ……ヒヒが？　それとも、わたしが？
        # speaker: narrator
        答える前に、彼女は朝日のほうを向いた。上げた手は、下ろさなかった。
    }
* [その姿を写真に撮る # option: second_photo]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        待って、撮らないで。……もう撮った？　消して。……あとで、ちょっとだけ見せて
    - else:
        # speaker: heroine
        # emotion: teasing
        撮ったの？　……じゃあ、それ、ヒヒの資料ね。マナールさんに、壁に貼ってもらう
        # speaker: eg_manar
        貼らない。数えるだけ
    }
-
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    谷のお墓の天井の女神さま、ヌトだっけ。夜のうちに太陽を飲みこんで、朝に産むって。……今、産まれたんだね
}
{ cond("item eg_luxor_down_boat held"):
    # speaker: narrator
    下のナイルを、帆を下ろした小さな舟が一艘、流れに乗って北へ下っていく。
    # speaker: narrator
    船長の船から、こちらの手もとへ来た、あの下りの舟と同じ姿だ。
    # speaker: narrator
    {heroine_name}は、胸のバッグの上から、自分の舟を押さえた。帆を上げた、上りの舟を。
}
# speaker: narrator
上がってからも、マナールはときどき小さな声で数えていた。燃料の目盛り。風の向き。ほかの気球との間。
-> eg_luxor_balloon_spotting ->
# speaker: narrator
気球は、西の岸の上を、ゆっくり南へ流れていた。畑のあいだに、崩れた柱の並ぶ神殿が見えてくる。
# speaker: eg_manar
ラメセウム。ラムセス2世の神殿
# term: eg_term_ramesses_ii
# speaker: eg_manar
中庭に、倒れた王さまの像がある。座った姿で、立っていたら、十九メートル。……今は、ばらばら
# speaker: heroine
上から見ると……指でつまめそう
# speaker: eg_manar
二千年ほど前のギリシアの本に、この神殿らしい話がある。大きな王の像の台に、こう書いてあった、と
# speaker: narrator
# letter: card
王の中の王、オジマンディアスとは、わたしのことだ。
# speaker: narrator
# letter: card
わたしがどれほど大きく、どこに横たわるかを知りたい者は、わたしの仕事を一つでも越えてみよ。
# speaker: eg_manar
オジマンディアスは、ラムセス2世の名前を、ギリシアの人が書き写した呼び方だ
# speaker: heroine
# emotion: surprised
……えらそう！
# speaker: eg_manar
えらかった
# speaker: heroine
# emotion: teasing
それに、「どこに横たわるか」って。……今、ほんとに横たわってる
# speaker: eg_manar
書いたとおりになった
# speaker: eg_manar
二百年ほど前、イギリスの詩人が、この話で詩を書いた。友だちと、同じ題で、書きくらべて
# speaker: narrator
# letter: note
わが名はオジマンディアス、王の中の王。
# speaker: narrator
# letter: note
力ある者よ、わが業を見よ、そして絶望せよ。
# speaker: narrator
# letter: note
ほかには、何も残っていない。
{ cond("done eg_luxor_date_memnon"):
    # speaker: eg_manar
    ちょうどそのころ、この神殿の王さまの胸から上を、イギリスへ運んだ。ロンドンでは、「若いメムノン」と呼ばれた
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    また、メムノン……！　ガマールさんに教えなきゃ
}
# speaker: heroine
……上から見ると、ほんとに、何も残ってないみたい
# speaker: heroine
でも、毎朝、気球がこんなに来るのにね。王さまの仕事を見に
# speaker: eg_manar
見に来るのは、ほとんど、日の出。王さまは、ついで
# speaker: heroine
# emotion: teasing
言っちゃった
# speaker: eg_manar
前に乗ったイギリスのお客さんが、もう一つ教えてくれた。その詩人は、名前を出さないで、新聞に詩を載せた
# speaker: eg_manar
署名は、「グリラステス」
# speaker: heroine
グリラ……？
# speaker: eg_manar
「ヤマネが好きな人」。ヤマネは、詩人が奥さんを呼ぶときの名前
# speaker: heroine
# emotion: surprised
え……！　王さまが崩れる、こわい詩に？　奥さんへの、合図？
# speaker: eg_manar
読んだ人のほとんどは、気がつかなかった
# speaker: narrator
{heroine_name}は、下のばらばらの王さまを見て、それから、昇りきった朝日を見た。
# speaker: heroine
……太陽にしか分からない言葉、みたいだね
# speaker: narrator
気球は、畑の真ん中にゆっくり降りた。地上の人たちが走ってきて、かごの縁を押さえる。
# speaker: eg_manar
五、全員、無事
# speaker: eg_manar
六、ヒヒ。……今朝は、いい数
# speaker: heroine
# reaction: heroine,surprised,sweat
それは、数えなくていいです……！
# speaker: narrator
かごを降りると、{heroine_name}は、もう一度だけ朝日のほうを向いた。それから、口の中で、小さく何か言った。
# speaker: narrator
聞き返すと、彼女は振り向いた。
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: shy
    今の？　……太陽にしか分からない言葉。いつか、訳してあげる
- else:
    # speaker: heroine
    # emotion: teasing
    今の？　太陽にしか分からない言葉だから、教えない
}
# speaker: narrator
宿に戻ると、二人とも、もう一度だけ少し眠った。
-> END

// ───── 気球の上の見つけっこ（2026-11-30）。ミニゲーム「気球から見つけっこ」（# minigame: balloon_spotting）。
// 彼女が自分から言い出す遊び。彼女が言う物（メムノンの巨像・ハトシェプスト女王葬祭殿・気球に手を振る子）を、先に見つけたほうが見つけたことになる。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、下の子どもに手を振り返して、ラメセウムの前の地の文へ戻る。おまかせは together。
=== eg_luxor_balloon_spotting ===
# speaker: heroine
# emotion: teasing
ねえ、見つけっこしよう。わたしが言うものを、先に見つけたほうが、えらい
# speaker: eg_manar
どうぞ。数えるのは、わたしの仕事。見つけるのは、あなたたちの仕事
# speaker: narrator
# minigame: balloon_spotting auto together
かごの縁から身を乗り出すと、朝の光の中に、西岸の畑と崖が広がっていた。
* [見つけっこ：三つとも、こちらが先に見つけた # option: all_you]
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    巨像も、神殿も、手を振ってた子も。……もう、全部先に言われた
    # speaker: narrator
    下の子に手を振り返すと、子どもは跳びはねて、両手をもっと大きく振った。
* [見つけっこ：彼女と分けあって見つけた # option: together]
    # speaker: heroine
    # emotion: happy
    半分こだね。……手を振ってた子、まだ振ってる。両手で
    # speaker: narrator
    二人で手を振り返すと、子どもは跳びはねて、両手をもっと大きく振った。
* [見つけっこ：三つとも、彼女が先に見つけた # option: all_her]
    # speaker: heroine
    # emotion: teasing
    わたし、こういうのだけは目がいいの。……数えるのは、マナールさんに任せるね
    # speaker: narrator
    彼女が下の子に手を振ると、子どもは跳びはねて、両手をもっと大きく振った。
-
# speaker: eg_manar
あの子も、ヒヒ
# speaker: heroine
# emotion: teasing
もう、なんでもヒヒにする……
->->
