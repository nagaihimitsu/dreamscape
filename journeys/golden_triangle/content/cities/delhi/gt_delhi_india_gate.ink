INCLUDE modules.ink
-> DONE

// インド門のデート（噛み合いの選択は2回）。
// 写真屋を呼んだときの写真は、デートの後の差し込み（gt_delhi_inserts.ink）で渡す【4】。
// 1回目の3択のフラグ（写真屋 gt_delhi_photo_both_in・アイス gt_delhi_india_gate_ice）で、SNS のモヌの投稿の写真が変わる（stories/posts/delhi.ink）。

::: destination delhi_india_gate
name: インド門
description: 植民地期に造られた戦没者記念門。現在は首都の公共空間として親しまれる。
background: gt_bg_delhi_india_gate
:::

::: date gt_delhi_date_india_gate
kind: normal
title: 十三人目
description: 戦没者の門の前の芝生で、ハリヤーナーから来た十二人の家族に、写真を頼まれる。
clear_title: 揚げパンと、気の早い質問
clear_description: 戦没者の門の前の芝生で、ハリヤーナーから来た十二人の家族の写真を撮り、刻まれた名前を一緒に探した。帰りぎわ、揚げパンと、祖母からの気の早い質問をもらった。
min_romance_stage: 1
destination: delhi_india_gate
reward_only_once: true
background: gt_bg_delhi_india_gate
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_delhi_date_india_gate_memory
title: 十三人目
description: インド門の芝生で、知らない家族の写真に、一人だけ顔立ちの違う人が入った。名前を探す祖母と、続いていく家族と。
:::

// 【3】
=== gt_delhi_date_india_gate ===
# scene: date
# title: 十三人目
# when: count delhi_stories >= 1
# hint: デリーの観光を一つ終えてから
# background: gt_bg_delhi_india_gate
# speaker: narrator
# term: gt_term_tiffin
インド門の前の芝生は、敷物でまだら模様になっていた。風船売り、アイスの屋台、銀の弁当箱を開ける家族。
# speaker: narrator
戦没者の記念門の足もとで、デリーの人たちは、日曜の居間みたいにくつろいでいる。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_date_india_gate_001
# photo: gt_album_d054 # photo_caption: 記念門の足もとのピクニック
記念碑の前って、もっと静かな場所だと思ってた。みんな、ピクニックしてる
# speaker: narrator
敷物の一つから、十六くらいの男の子が走ってきた。携帯を差し出して、英語で一言。
# speaker: gt_monu
# unnamed
# voice: gt_delhi_date_india_gate_monu_001
Photo, please!
# speaker: narrator
振り返ると、敷物の上に十二人いた。
# speaker: narrator
腰の曲がった祖母から、よちよち歩きの子まで。
# speaker: narrator
ハリヤーナー州の村から、年に一度のデリー見物に来たのだという。
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_date_india_gate_002
# photo: gt_album_d055 # photo_caption: 十二人を撮る「寄りすぎ」 # photo_with: gt_monu
十二人！　ええと、もう少し寄ってください。あ、寄りすぎ。おばあさんが、おじさんの肘で隠れてる
# speaker: narrator
祖母が、細い手で彼女を招いた。
男の子が、通訳する。
# speaker: gt_monu
# cutin: name
# local_word: gt_delhi_word_dadi
# voice: gt_delhi_date_india_gate_monu_002
ぼく、モヌ。ダーディー……おばあちゃんが、あなたも入れって。外国の人と撮ると、村で自慢できるから
# speaker: heroine
# voice: gt_delhi_date_india_gate_003
正直！　でも、わたしが入ったら、撮る人がいなくなっちゃう
* [「自分が撮る。君は入って」 # option: shoot_for_family]
    # profile: attentive
    # memory: gt_delhi_date_india_gate_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_india_gate_004
        わたしだけ？　……一緒に、がよかったな。ううん、いいの。撮って
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: gt_delhi_date_india_gate_005
        じゃあ、お願い。……変な顔してたら、撮り直してね
    }
    # speaker: narrator
    彼女は祖母の隣に押し込まれた。祖母はその手を握ったまま離さない。
    # speaker: narrator
    # photo: gt_album_d056 # photo_caption: 十三人目 # photo_show: large # photo_with: gt_monu
    画面の中で、一人だけ顔立ちの違う十三人目が、ちゃっかり家族の顔で座っていた。
* [写真屋を呼んで、二人とも入る # option: hire_photographer]
    # profile: bold
    # memory: gt_delhi_date_india_gate_memory
    # money: -50
    # set: gt_delhi_photo_both_in
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        # voice: gt_delhi_date_india_gate_006
        二人で並ぶの？　家族の人たち、絶対に何か勘違いするよ
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: gt_delhi_date_india_gate_007
        二人とも？　うん、それがいい。せっかくだもん
    }
    # speaker: narrator
    # photo: gt_album_d057 # photo_caption: 写真屋を呼んで、十四人
    芝生を回っていた写真屋が、首から小さな印刷機を下げてやってきた。
    # speaker: narrator
    その場で刷って、一枚ずつ売っている。
    # speaker: narrator
    十四人が並び、誰かの子が泣きだし、もう一枚撮り直した。
* [「アイスを人数分、買ってきます」 # option: buy_ice]
    # profile: playful
    # memory: gt_delhi_date_india_gate_memory
    # money: -200
    # set: gt_delhi_india_gate_ice
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        # voice: gt_delhi_date_india_gate_008
        えっ、今？　十二人、わたし一人で並べるの？
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: gt_delhi_date_india_gate_009
        人数分って、十四本だよ？　いってらっしゃい。並べておくね
    }
    # speaker: narrator
    # photo: gt_album_d058 # photo_caption: 両手にアイスを抱えて走ってくる一人
    十四本のアイスを抱えて戻ると、写真はもう撮り終わっていた。
    # speaker: narrator
    撮ったのは彼女で、写っていたのは十二人と、両手にアイスを抱えて走ってくる一人だった。
-
# speaker: narrator
写真のあと、祖母は門を見上げたまま動かなくなった。イギリス軍として戦って亡くなった、インドの兵士たちの記念門だ。
# speaker: narrator
モヌが、面倒くさそうに通訳する。
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_013
ダーディーのおじいさんの名前が、あの門に彫ってあるんだって
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_014
最初の世界大戦で、遠い国で死んだ兵士。毎年探して、毎年見つからない
# speaker: heroine
# emotion: serious
# voice: gt_delhi_date_india_gate_010
毎年……。それでも、毎年来てるんだ
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_004
去年も柵の前で一時間。僕は飽きた。名前が一万三千もあって、遠くて読めないんだ
# speaker: heroine
# voice: gt_delhi_date_india_gate_011
# photo: gt_album_d059 # photo_caption: 門を見上げたまま動かない祖母 # photo_with: gt_monu
……探したいな。おばあさんが見たいのは、たぶん写真より、そっちだと思う
* [「一緒に探そう」 # option: search_together]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_delhi_date_india_gate_012
        うん。……でも、一時間探して見つからなかったら、おばあさん、もっとがっかりしないかな
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_delhi_date_india_gate_013
        うん。目、四つあれば、去年より少しは近づけるかも
    }
    -> searching
* [「モヌ、その携帯の望遠で読めないかな」 # option: ask_monu_zoom]
    # profile: playful
    # set: gt_delhi_monu_zoom
    { romance_result == "negative":
        # speaker: gt_monu
        # voice: gt_delhi_date_india_gate_monu_005
        ……僕の携帯、電池が残り少ないんだけど
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: gt_delhi_date_india_gate_014
        あ、ごめん、無理にとは……
    - else:
        # speaker: gt_monu
        # voice: gt_delhi_date_india_gate_monu_006
        望遠？　……ああ、それ、思いつかなかった
    }
    -> searching
* [「名前が見つからなくても、今日来たことは残る」 # option: today_counts]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: gt_delhi_date_india_gate_015
        ……それ、わたしたちが決めることじゃないと思う。おばあさんに、聞いてみよう
    - else:
        # speaker: heroine
        # voice: gt_delhi_date_india_gate_016
        ……うん。それも本当だと思う。でも、それを決めるのは、おばあさんだよね
    }
    -> not_searching

= searching
# speaker: narrator
柵の外から見上げる門は、思ったよりずっと高かった。名前は細かい文字で、壁一面に並んでいる。
{ cond("flag gt_delhi_monu_zoom"):
    # speaker: narrator
    モヌが渋々、携帯のカメラを最大まで寄せた。
    # speaker: narrator
    画面の中で、石の文字が一つずつ大きくなる。
    # speaker: narrator
    気づけば彼は、誰よりも熱心に画面を動かしていた。
    # speaker: gt_monu
    # voice: gt_delhi_date_india_gate_monu_007
    ダーディー、名前、もう一回言って。……ラーム・シン。待って、今、それっぽいのが
- else:
    # speaker: narrator
    彼女は目を細め、文字の列を指でたどった。
    # speaker: narrator
    読めるのは、太い見出しの英字だけだ。見かねたモヌが、黙って携帯を差し出した。
    # speaker: narrator
    望遠にすると、石の文字がぐっと近づく。
    # speaker: gt_monu
    # voice: gt_delhi_date_india_gate_monu_008
    貸すだけだからね。ラーム・シン、だっけ。あ、待って
}
# speaker: narrator
# photo: gt_album_d060 # photo_caption: 携帯の望遠で、石の文字を寄せる # photo_with: gt_monu
画面に、同じ名前がいくつも並んだ。ラーム・シン。ラーム・シン。もう一人、ラーム・シン。
# speaker: heroine
# emotion: surprised_big
# voice: gt_delhi_date_india_gate_017
同じ名前が、こんなに！　どれがおばあさんのおじいさんなんだろう
# speaker: narrator
モヌが画面を見せると、祖母は目を細め、しばらく黙っていた。それから、画面の中の一番近くの一つを指さした。
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_009
# photo: gt_album_d061 # photo_caption: 「どれでもいい」と指さす祖母 # photo_with: gt_monu
……どれでもいいって。全部、誰かのおじいさんだから、どれに手を合わせても怒られないって
# speaker: heroine
# emotion: smile
# voice: gt_delhi_date_india_gate_018
おばあさんの方が、一枚上手だった
# speaker: narrator
モヌは携帯を見つめたまま、小さく言った。
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_010
来年は、もっと望遠のきく携帯にする
-> family_talk

= not_searching
# speaker: heroine
# voice: gt_delhi_date_india_gate_019
モヌくん、おばあさんに聞いてもらえる？　名前を、探したいですかって
# speaker: narrator
モヌが通訳すると、祖母は少し考え、もういいのよ、というように手のひらを小さく振った。
# speaker: narrator
それから、門ではなく、芝生の方を指さした。
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_011
名前は、去年まででいいって。今年は、ひ孫がここで走ってるのを見に来たんだって。……初耳なんだけど
# speaker: narrator
# photo: gt_album_d062 # photo_caption: 鳩を追いかけるひ孫
芝生の上で、よちよち歩きの子が鳩を追いかけていた。祖母はそれを、門を見上げるときと同じ目で見ていた。
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_delhi_date_india_gate_020
探すものが、変わってたんだ。名前じゃなくて、続いていく方に
-> family_talk

= family_talk
# speaker: narrator
# term: gt_term_achar
帰りぎわ、母親たちが弁当箱を差し出した。揚げたパンに、辛い漬物。断ると、もう一つ増えた。
# speaker: gt_monu
# voice: gt_delhi_date_india_gate_monu_012
# photo: gt_album_d063 # photo_caption: 「二人はいつ結婚するのか」 # photo_with: gt_monu
あと、ダーディーが聞いてって。二人はいつ結婚するのかって。……ごめん、うちの村ではこれ、あいさつだから
{
- cond("couple"):
    # speaker: heroine
    # emotion: shy_deep
    # voice: gt_delhi_date_india_gate_021
    け、結婚は、まだ。でも、ちゃんと付き合ってます。……それ、通訳しなくていいからね！
    # speaker: narrator
    # term: gt_term_blessing_hand
    モヌは全部訳した。祖母は満足そうにうなずき、二人の頭に順番に手を置いた。
- cond("stage >= 3"):
    # speaker: heroine
    # reaction: heroine,teasing,blush
    # voice: gt_delhi_date_india_gate_022
    それは、わたしにも分からない質問かな。……ね？
    # speaker: narrator
    最後の「ね」がこちらに向いていたので、祖母がひどく面白そうに笑った。
- else:
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: gt_delhi_date_india_gate_023
    しません！　旅の連れです。あいさつに、全力で答えちゃった
    # speaker: narrator
    祖母は聞こえないふりをして、彼女の手に揚げパンをもう一枚のせた。
}
-> END
