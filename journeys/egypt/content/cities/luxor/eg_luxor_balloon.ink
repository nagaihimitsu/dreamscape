INCLUDE modules.ink
-> DONE

::: memory eg_luxor_date_balloon_memory
title: 死者の岸の上の朝
description: まだ暗い原っぱで鳴った火と、数える声。西の岸の上から、東に日が生まれた。
:::

// 夜明けの熱気球のデート（2026-11-29、単位7b）。噛み合いの選択は2回。
// ゲームの一日は9:00に始まるので、夜（time night）に始めるデートにし、前の夜の宿から書き出して、夜明けを地の文で書く
// （上の帯の時計と場面の時刻がずれるのは、2026-11-29 のメインの会話の判断で認めた）。彼女の台詞で時刻を言わない。
// 操縦士マナールは、確認を声に出して数える人。事故の歴史（ルクソール A6-2）は、彼女が数える理由としてだけ一言で触れ、
// 怖がらせる場面にしない。小話：西は死者の岸、東は生きる人の岸。日は東から生まれる（A6-1）。
// 終わりは「宿に戻って、もう一度眠った」。
=== eg_luxor_date_balloon ===
# scene
# title: 死者の岸の上の朝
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
    # voice: eg_luxor_date_balloon_001
    起きられなかったら、起こしてね。遠慮しないで。……寝顔は見ないで
- else:
    # speaker: heroine
    # voice: eg_luxor_date_balloon_002
    起きられるかな。……起きられなかったら、置いていかないでね
}
# speaker: narrator
少しだけ眠って、まだ星の残るうちに宿を出た。
# background: eg_bg_luxor_balloon
# tint: off
# speaker: narrator
# se: eg_balloon_burner
# photo: eg_album_l120 # photo_caption: 暗い原っぱの火
川を渡った先の暗い原っぱで、ごうっと火が鳴った。炎の明かりに、横たわった気球の布が浮かび上がる。
# speaker: narrator
あちこちで火が鳴り、しぼんだ気球が、地面に寝そべったまま、少しずつふくらんでいく。
# speaker: eg_manar
# cutin: name
おはようございます。操縦士のマナールです。乗る前に、数えます
# speaker: eg_manar
一、燃料。二、風
# speaker: narrator
# photo: eg_album_l121 # photo_caption: 数える操縦士
マナールは燃料の筒を一本ずつ叩いて回り、それから指を一本立てて、暗い空にかざした。
# speaker: eg_manar
三、あなたたちの顔色。……そちらの方、少し青い
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: eg_luxor_date_balloon_003
ばれました。……怖い。でも、やってみたい
# speaker: narrator
# photo: eg_album_l122 # photo_caption: 起き上がる気球
ふくらんだ気球が起き上がり、下のかごが、まっすぐに立った。乗りこむ番だ。
* [手を差し出す # option: first_hand]
    # profile: bold
    # memory: eg_luxor_date_balloon_memory
    { romance_result == "negative":
        # speaker: heroine
        # voice: eg_luxor_date_balloon_004
        ありがとう。でも、自分で上がってみる。……手は、もっと怖くなったら借りるね
        # speaker: narrator
        彼女はかごの縁に両手をかけ、思いきって足を上げた。
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: eg_luxor_date_balloon_005
        ……うん。かご、思ってたより高いね
        # speaker: narrator
        彼女は差し出した手を一度だけ借りて、かごの中へ降りた。手はすぐに、かごの縁へ移った。
    }
* [先に乗って、中から待つ # option: first_ahead]
    # profile: attentive
    # memory: eg_luxor_date_balloon_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: eg_luxor_date_balloon_006
        あ、先に行っちゃった。……待って、今行くから
        # speaker: narrator
        彼女は少し遅れて、かごの縁をまたいだ。
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_luxor_date_balloon_007
        先に乗ってくれると、中が見えて安心する。……今、行くね
        # speaker: narrator
        彼女はこちらの顔を確かめてから、かごの縁をまたいだ。
    }
* [「やめてもいいんだよ」 # option: first_out]
    # profile: honest
    # memory: eg_luxor_date_balloon_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_luxor_date_balloon_008
        やめないよ。怖いって言っただけ。やめたいとは、言ってない
        # speaker: narrator
        彼女は唇を結んで、自分からかごの縁をまたいだ。
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_luxor_date_balloon_009
        やめてもいいって言われたら、やっぱり乗りたくなった。……ふふ、変だね
        # speaker: narrator
        彼女は笑いながら、自分からかごの縁をまたいだ。
    }
-
# speaker: eg_manar
四、全員乗った。……上がります
# speaker: narrator
# se: eg_balloon_burner
# photo: eg_album_l124 # photo_caption: 暗い空に浮かぶ気球たち
火が鳴るたびに、地面が少しずつ遠くなる。気がつくと、ほかの気球も、暗い空に浮かんでいた。
# speaker: narrator
東の空のふちが、白くなりはじめた。
# speaker: eg_manar
下を見て。こっちの岸は、昔から、死んだ人の側。墓も、葬祭殿も、みんな西にある
# speaker: eg_manar
川の向こうは、生きる人の側。日は西に沈んで、向こうから生まれ直す。昔の人は、そう考えた
# speaker: narrator
# pause: 800
# photo: eg_album_l125 # photo_caption: 生まれた
地平のふちから、日が顔を出した。ナイルが、一本の光る線になった。
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_date_balloon_010
……生まれた
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # voice: eg_luxor_date_balloon_024
    あそこ、王家の谷。ハサンさんの谷だ。上から見ても、ちゃんと隠れてる
}
{ cond("done eg_luxor_main_karnak_battle"):
    # speaker: heroine
    # voice: eg_luxor_date_balloon_025
    川の向こうの、門がいくつも並んでるの、カルナックだよね。ハーゼムさん、あの日、結局スカラベのまわりを何回まわったんだろう
}
# speaker: narrator
上がってからも、マナールはときどき小さな声で数えていた。燃料の目盛り。風の向き。ほかの気球との間。
# speaker: heroine
# voice: eg_luxor_date_balloon_013
マナールさん、ずっと数えてるんですね
# speaker: eg_manar
数えるのは、ただですから。……この空にも、悪い朝があった。ここの操縦士は、みんな覚えてる
# speaker: eg_manar
だから、声に出して数えるの。うちの娘に「空は大丈夫」って言うとき、うそにならないように
# speaker: narrator
# photo: eg_album_l126 # photo_caption: 怖がってるからじゃなくて
彼女は少し考えてから、マナールの横顔を見た。
# speaker: heroine
# voice: eg_luxor_date_balloon_014
数えるのって、怖がってるからじゃなくて、大事にしてるからなんだ
-> eg_luxor_balloon_spotting ->
# speaker: narrator
# photo: eg_album_l128 # photo_caption: 指でつまめそうなほど
下では、神殿も、谷も、畑のあいだの道も、指でつまめそうなほど小さくなっていた。
# speaker: heroine
# voice: eg_luxor_date_balloon_015
一度に見ると、全部小さいね。わたしたちが歩いた所も
* [「小さくていいと思う」 # option: second_small]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_luxor_date_balloon_016
        小さくていい、かあ。……歩いてるときは、どれもすごく大きかったのにな
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_balloon_017
        うん。小さいと、全部いっぺんに持って帰れそう。ポケットに入れて
    }
* [「小さくても、大事な所ばかりだ」 # option: second_dear]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # voice: eg_luxor_date_balloon_018
        そうだね。……でも、それ、ちょっときれいにまとめすぎかも。空の上だと、言いたくなるけど
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_luxor_date_balloon_019
        うん。小さくなっても、どこで何があったか、全部言える。……それって、すごいことだね
    }
* [「次は、どこを見たい？」 # option: second_next]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: eg_luxor_date_balloon_020
        次？　……今、ここにいるのに。もうちょっとだけ、ここの話をさせて
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: eg_luxor_date_balloon_021
        わたしが決めていいの？　じゃあ、考えておく。ちゃんと、自分で
    }
-
# speaker: narrator
# photo: eg_album_l129 # photo_caption: 畑の真ん中に降りる
気球は、畑の真ん中にゆっくり降りた。地上の人たちが走ってきて、かごの縁を押さえる。
# speaker: eg_manar
五、全員、無事。……おしまい
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: shy
    # voice: eg_luxor_date_balloon_022
    夜明けを、ちゃんと一緒に見たかったの。……見られて、よかった
- else:
    # speaker: heroine
    # emotion: smile
    # voice: eg_luxor_date_balloon_023
    怖かった。で、きれいだった。……順番、逆じゃなくてよかった
}
# speaker: narrator
宿に戻ると、二人とも、もう一度だけ少し眠った。
-> END

// ───── 気球の上の見つけっこ（2026-11-30）。ミニゲーム「気球から見つけっこ」（# minigame: balloon_spotting）。
// 彼女が自分から言い出す遊び。彼女が言う物（メムノンの巨像・ハトシェプスト女王葬祭殿・気球に手を振る子）を、先に見つけたほうが見つけたことになる。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、下の子どもに手を振り返して、2回目の噛み合いの前の地の文へ戻る。おまかせは together。
=== eg_luxor_balloon_spotting ===
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_balloon_spotting_001
ねえ、見つけっこしよう。わたしが言うものを、先に見つけたほうが、えらい
# speaker: eg_manar
どうぞ。数えるのは、わたしの仕事。見つけるのは、あなたたちの仕事
# speaker: narrator
# minigame: balloon_spotting auto together
かごの縁から身を乗り出すと、朝の光の中に、西岸の畑と崖が広がっていた。
* [見つけっこ：三つとも、こちらが先に見つけた # option: all_you]
    # speaker: heroine
    # reaction: heroine,surprised,sweat
    # voice: eg_luxor_balloon_spotting_002
    巨像も、神殿も、手を振ってた子も。……もう、全部先に言われた
    # speaker: narrator
    下の子に手を振り返すと、子どもは跳びはねて、もっと大きく手を振った。
* [見つけっこ：彼女と分けあって見つけた # option: together]
    # speaker: heroine
    # emotion: happy
    # voice: eg_luxor_balloon_spotting_003
    半分こだね。……手を振ってた子、まだ振ってる
    # speaker: narrator
    二人で手を振り返すと、子どもは跳びはねて、もっと大きく手を振った。
* [見つけっこ：三つとも、彼女が先に見つけた # option: all_her]
    # speaker: heroine
    # emotion: teasing
    # voice: eg_luxor_balloon_spotting_004
    わたし、こういうのだけは目がいいの。……数えるのは、マナールさんに任せるね
    # speaker: narrator
    彼女が下の子に手を振ると、子どもは跳びはねて、もっと大きく手を振った。
-
->->
