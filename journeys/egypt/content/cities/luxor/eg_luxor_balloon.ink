INCLUDE modules.ink
-> DONE

::: memory eg_luxor_date_balloon_memory
title: 太陽にしか分からない言葉
description: 夜明けの気球の上で、日が出た瞬間に、彼女は思わず両手を上げた。操縦士のマナールさんは、それを「ヒヒが一匹」と数えた。降りてから彼女が朝日に向かって言った言葉は、まだ教えてもらっていない。
:::

// 夜明けの熱気球のデート。噛み合いの選択は2回。クイズはない。
// 芯：墓の壁の夜の書では、夜明けに太陽を迎える係はヒヒで、両手を上げて、太陽にしか分からない言葉で叫ぶ。
//   日が出た瞬間、彼女の両手が思わず上がり、確認を声に出して数える操縦士マナールが「一匹」と数える。終わりに、彼女は朝日に何か言って、教えない。
// ゲームの一日は9:00に始まるので、夜（time night）に始めるデートにし、前の夜の宿から書き出して、夜明けを地の文で書く。
=== eg_luxor_date_balloon ===
# scene
# title: 太陽にしか分からない言葉
# when: count luxor_stories >= 1
# when: time night
# hint: ルクソールの観光を一つ終えた日の夜に
# on_done: count dates
# background: eg_bg_luxor_hotel
# speaker: narrator
宿の受付で、夜明けに飛ぶ熱気球を予約した。迎えの車は、まだ暗いうちに来るという。
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: teasing
    起きられなかったら、起こしてね。ノックは三回でお願い。……四回目からは、怒るかも
- else:
    # speaker: heroine
    気球、一回乗ってみたかったの。……高い所は、ちょっと苦手なんだけど
}
# background: eg_bg_luxor_balloon
# tint: off
# speaker: narrator
# se: eg_balloon_burner
まだ星の残るうちに、ナイル川を渡った先の暗い原っぱへ着いた。バーナーの火が、ごうっと音を立てて噴き上がる。
# speaker: narrator
地面に寝ていた気球が、炎に照らされて、一つ、また一つと起き上がっていく。
# speaker: eg_manar
# cutin: name
おはようございます。操縦士のマナールです。飛ぶ前に、確かめることを声に出して数えます
# speaker: eg_manar
一、燃料。二、風。……三、お客さんの顔色。そちらの方、少し顔が白い
# speaker: heroine
# reaction: heroine,surprised,sweat
ばれました。……高い所が苦手で。でも、乗りたいんです。苦手なままでも
# speaker: eg_manar
いい答え。苦手な人は、ちゃんとかごにつかまってくれる。だから、いちばん安全なお客さん
# speaker: narrator
気球がすっかり立ち上がって、かごも地面の上でまっすぐに起きた。いよいよ乗りこむ番だ。
* [彼女に手を差し出す # option: first_hand]
    # profile: bold
    # memory: eg_luxor_date_balloon_memory
    { romance_result == "negative":
        # speaker: heroine
        ありがとう。でも、最初の一歩は自分で上がりたいの。……手は、降りるときに借りるね
    - else:
        # speaker: narrator
        # emotion: shy
        彼女はこちらの手を借りて、かごの中へ降りた。降りてからも、手をすぐには離さなかった。
    }
* [先に乗って、かごの中で待つ # option: first_ahead]
    # profile: attentive
    # memory: eg_luxor_date_balloon_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        あ、先に乗っちゃった。……ずるい。そこ、いちばん景色のいい角でしょう
    - else:
        # speaker: heroine
        # emotion: smile
        先にいてくれると、どこに足を下ろせばいいか分かる。……行くね
    }
* [「怖かったら、目を閉じてていいよ」 # option: first_eyes]
    # profile: honest
    # memory: eg_luxor_date_balloon_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        閉じないよ。閉じたら、乗った意味がないもん
    - else:
        # speaker: heroine
        # emotion: smile
        閉じないよ。……でも、閉じたくなったら、あなたの袖をつかむね。先に言っておくから
    }
-
# speaker: eg_manar
四、全員乗った。……上がります
# speaker: narrator
# se: eg_balloon_burner
バーナーが鳴るたびに、地面が遠くなる。暗い空にいくつもの気球が浮かび、東の空の低いところが、ほんの少し白くなりはじめた。
# speaker: eg_manar
あの崖の向こうが、王家の谷。王さまの墓の壁には、太陽が夜のあいだ、舟に乗って地面の下の国を旅する話が描いてある
# speaker: eg_manar
今は、その夜のいちばん最後の時間
# speaker: heroine
最後の時間には、何があるんですか？
# speaker: eg_manar
# term: eg_term_apep
# term: eg_term_solar_boat
アペプという大きな蛇が、太陽の舟を止めようとする。毎晩
# speaker: eg_manar
だから昔の神官は、神殿で太陽を手伝った。蝋で蛇の人形を作って、つばを吐きかけて、踏んで、火にくべた。そのための手順書まであった
# speaker: heroine
# reaction: heroine,smile,sweat
手順書があるんだ……！
# speaker: eg_manar
わたしは、蛇は焼かない。その代わりに数える。……古代の神官と、だいたい同じ仕事。太陽がちゃんと出るように
# speaker: heroine
# emotion: teasing
じゃあ、今朝お日さまが出たら、マナールさんのおかげですね
# speaker: eg_manar
# term: eg_term_baboon
半分はね。残りの半分は、ヒヒのおかげ
# speaker: heroine
……ヒヒ？
# speaker: eg_manar
夜の終わりに、太陽を迎える係。お墓の壁のヒヒは、両手を上げ、胸を叩いて、太陽にしか分からない言葉で叫ぶ
# speaker: heroine
太陽にしか分からない言葉……。何て言ってるんだろう
# speaker: eg_manar
さあ。わたしは、太陽じゃないから
# speaker: narrator
東の空が、赤から金色に変わっていく。かごの中では、もう誰も何も言わなかった。
# speaker: narrator
# pause: 800
地平線から、太陽が顔を出した。下を流れるナイルが、一本の光る線になった。
# speaker: narrator
{heroine_name}の両手が、思わずぱっと上がった。
# speaker: heroine
# emotion: surprised
……お日さまが、生まれた！
# speaker: eg_manar
一匹
# speaker: heroine
え？
# speaker: eg_manar
ヒヒが、一匹
# speaker: heroine
# reaction: heroine,surprised,sweat
ちょっと……！　今のは、手が勝手に上がったの
# speaker: eg_manar
本物のヒヒも、みんなそう言う
# speaker: narrator
彼女は真っ赤になって手を下ろしかけたが、途中でやめた。朝の光が、上げた指の先を金色に染めていた。
* [自分も両手を上げる # option: second_raise]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        ……なんでまねするの。マナールさんに数えられちゃうよ
        # speaker: eg_manar
        二匹
    - else:
        # speaker: heroine
        # emotion: happy
        ……ふふ。仲間ができた
        # speaker: eg_manar
        二匹
    }
* [「その格好、似合ってる」 # option: second_suits]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        ……それ、ほめてる？　ヒヒが似合うってこと？
    - else:
        # speaker: heroine
        # emotion: shy
        ……ヒヒの格好が？　それとも、わたしが？
        # speaker: narrator
        こちらが答える前に、彼女は朝日のほうを向いてしまった。上げた手は、下ろさないままだった。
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
        撮ったの？　……じゃあ、それはヒヒの資料ね。マナールさんに、壁に貼ってもらおう
        # speaker: eg_manar
        貼らない。ヒヒの数に、一匹足しておくだけ
    }
-
-> eg_luxor_balloon_spotting ->
# speaker: narrator
気球は、畑の真ん中にゆっくり降りた。地上の係の人たちが走ってきて、かごの縁を押さえた。
# speaker: eg_manar
五、全員無事。六、ヒヒ。……今朝は、いい数だった
# speaker: heroine
# reaction: heroine,surprised,sweat
それは、数えなくていいです……！
# speaker: narrator
かごを降りると、{heroine_name}はもう一度だけ朝日のほうを向いて、口の中で小さく何か言った。何て言ったのか聞くと、彼女は振り向いた。
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: shy
    今の？　……太陽にしか分からない言葉だよ。いつか、訳してあげる
- else:
    # speaker: heroine
    # emotion: teasing
    今の？　太陽にしか分からない言葉だから、教えない
}
# speaker: narrator
宿に戻ると、二人とももう一度、少しだけ眠った。
-> END

// 気球の上の見つけっこ。ミニゲーム「気球から見つけっこ」（# minigame: balloon_spotting）。彼女が言う物を先に見つけたほうが見つけたことになる。
// 結果の選択肢に関係値は付けない。どの結果でも下の子どもに手を振り返して、着陸の地の文へ戻る。おまかせは together。
=== eg_luxor_balloon_spotting ===
# speaker: heroine
# emotion: teasing
ねえ、見つけっこしよう。わたしが言うものを、先に見つけたほうの勝ちね
# speaker: eg_manar
どうぞ。数えるのは、わたしの仕事。見つけるのは、あなたたちの仕事
# speaker: narrator
# minigame: balloon_spotting auto together
# term: eg_term_west_bank
かごの縁から身を乗り出すと、朝の光の中に、西岸の畑と崖が広がっていた。
* [見つけっこ：三つとも、こちらが先に見つけた # option: all_you]
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    巨像も、神殿も、手を振ってた子も。……全部、先に見つけられちゃった
    # speaker: narrator
    下の子に手を振り返すと、子どもは跳びはねて、両手をもっと大きく振った。
* [見つけっこ：彼女と分けあって見つけた # option: together]
    # speaker: heroine
    # emotion: happy
    半分こだね。……手を振ってた子、まだ両手で振ってる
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
# term: eg_term_baboon
あの子も、ヒヒ一匹
# speaker: heroine
# emotion: teasing
もう、なんでもヒヒにするんだから……
->->
