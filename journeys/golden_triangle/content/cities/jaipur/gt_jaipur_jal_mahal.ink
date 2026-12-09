INCLUDE modules.ink
-> DONE

// ジャル・マハルのデート（噛み合いの選択は2回）。
// メヘンディと焼きとうもろこしの代金は、頭の # on_done: で払う（選択のない買い物。合わせた額の案）。
// 模様に隠したものは、その夜と翌朝の宿の差し込み（gt_jaipur_inserts.ink【4】）で見つかる。

::: destination jaipur_jal_mahal
name: ジャル・マハル
description: マン・サーガル湖の中央にある宮殿。
background: gt_bg_jaipur_jal_mahal
:::

::: date gt_jaipur_date_jal_mahal
kind: normal
title: 手のひらに隠した名前
description: 湖の遊歩道で、メヘンディを描いてもらう。模様の中に何を隠すか。乾くまで手が使えない彼女に、焼きとうもろこしを。
clear_title: 乾くまでの両手
clear_description: 湖の遊歩道でメヘンディを描いてもらい、模様の中に名前を隠した。手が乾くまで、焼きとうもろこしは食べさせてもらうしかなかった。
min_romance_stage: 1
destination: jaipur_jal_mahal
reward_only_once: true
background: gt_bg_jaipur_jal_mahal
min_affection: 0
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
:::

::: memory gt_jaipur_date_jal_mahal_memory
title: 手のひらに隠した名前
description: 湖の宮殿を眺めながら、手のひらの模様に隠したもの。食べさせてもらった焼きとうもろこし。
:::

// 【3】
=== gt_jaipur_date_jal_mahal ===
# scene: date
# title: 手のひらに隠した名前
# when: count jaipur_stories >= 1
# hint: ジャイプールの観光を一つ終えてから
# on_done: money -340
{ cond("time night"):
    # background: gt_bg_jaipur_jal_mahal_night
    # tint: off
    # ambience: amb_night_insects
    # speaker: narrator
    # photo: gt_album_j056 # photo_caption: 湖に浮かぶ宮殿
    湖の真ん中に、灯りに縁どられた宮殿が浮かんでいた。ジャル・マハル。
    # speaker: narrator
    水面に映ったもう一つの宮殿が、風が吹くたびに揺れる。
- else:
    # background: gt_bg_jaipur_jal_mahal
    # speaker: narrator
    # photo: gt_album_j056 # photo_caption: 湖に浮かぶ宮殿
    湖の真ん中に、黄土色の宮殿が浮かんでいた。ジャル・マハル。水面に映ったもう一つの宮殿が、風が吹くたびに揺れる。
}
# speaker: narrator
もとは鴨猟のための館だったという。湖の水が満ちると、下の階は水に沈むと言われている。
# term: gt_term_camel
遊歩道には、焼きとうもろこしの屋台、写真用に飾り立てたラクダ、風船売り。
# speaker: narrator
その間に、低い椅子を並べた女性がいた。
# speaker: narrator
手の中には、絞り袋のような、細い円錐の筒。
# speaker: gt_farhana
# unnamed
# voice: gt_jaipur_date_jal_mahal_farhana_001
あの宮殿、中には入れないのよ。眺めてるだけなら、手が暇でしょ
# speaker: gt_farhana
# unnamed
# local_word: gt_jaipur_word_mehndi
# term: gt_term_mehndi
# voice: gt_jaipur_date_jal_mahal_farhana_002
メヘンディ、どう？　手に描く模様。ヘナで描いて、二週間くらい残るの
# speaker: gt_farhana
# cutin: name
# voice: gt_jaipur_date_jal_mahal_farhana_008
わたしはファルハーナ。この遊歩道で、毎日、旅行者や地元の娘さんたちの手に描いてるの
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_009
いつか、扇風機と鏡のある自分のお店を持つのが夢
// 結婚式（フィナーレ）の後にも選べるので、式の前と後で入りの言葉を分ける（2026-12-03）。
{ cond("done gt_jaipur_finale_battle"):
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: gt_jaipur_date_jal_mahal_023
    わ、きれい！　この町の結婚式に出たんです。花嫁さんの手、ずっと見ちゃって。描いてもらっても、いいですか
    # speaker: gt_farhana
    # term: gt_term_mehndi_name
    # voice: gt_jaipur_date_jal_mahal_farhana_013
    花嫁さんの手を見たなら、話が早いわ。手の甲と手のひら、両方ね
- else:
    # speaker: heroine
    # reaction: heroine,surprised,sparkle
    # voice: gt_jaipur_date_jal_mahal_021
    わ、きれい！　この町で、結婚式に呼ばれたんです。描いてもらっても、いいですか
    # speaker: gt_farhana
    # term: gt_term_mehndi_name
    # voice: gt_jaipur_date_jal_mahal_farhana_010
    結婚式なら、手の甲と手のひら、両方ね
}
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_011
……花嫁さんの手には、模様の中に花婿の名前を隠すの
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_012
初夜に、花婿がそれを探すのよ。見つけられないと、からかわれる
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_005
# photo: gt_album_j057 # photo_caption: 遊歩道のメヘンディ屋 # photo_with: gt_farhana
あなたも、何か隠す？
* [「自分の名前を隠して」 # option: hide_my_name]
    # profile: bold
    # memory: gt_jaipur_date_jal_mahal_memory
    # set: gt_jaipur_mehndi_his_name
    { romance_result == "negative":
        # speaker: heroine
        # emotion: surprised_big
        # voice: gt_jaipur_date_jal_mahal_002
        ほ、ほんとに？　人前でそういうの、ずるいよ
        # speaker: heroine
        # reaction: heroine,shy,blush
        # voice: gt_jaipur_date_jal_mahal_003
        ……でも、いいよ。断れないからじゃなくて、わたしが、いいって決めたから
        # speaker: narrator
        # emotion: shy
        # photo: gt_album_j059 # photo_caption: 耳まで赤くして、手を差し出す # photo_with: gt_farhana
        ファルハーナが声を立てて笑い、筒を構えた。彼女は耳まで赤くして、手を差し出した。
    - else:
        # speaker: heroine
        # emotion: surprised_big
        # voice: gt_jaipur_date_jal_mahal_004
        えっ！　それ、花嫁さんのやつ……
        # speaker: heroine
        # reaction: heroine,teasing,blush
        # voice: gt_jaipur_date_jal_mahal_005
        # photo: gt_album_j059 # photo_caption: 耳まで赤くして、手を差し出す # photo_with: gt_farhana
        ……いいよ。ただし、自分で見つけられたらね。見つけられなかったら、ずっと言うから
    }
* [「君が決めて」 # option: you_decide]
    # profile: attentive
    # memory: gt_jaipur_date_jal_mahal_memory
    # set: gt_jaipur_mehndi_her_secret
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_jal_mahal_006
        え、わたしが？　急に言われても……。ううん、決めた。ファルハーナさん、耳を貸して
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: gt_jaipur_date_jal_mahal_007
        わたしが？　じゃあ、こっちに耳を貸して、ファルハーナさん
    }
    # speaker: narrator
    # photo: gt_album_j058 # photo_caption: 耳打ちの秘密 # photo_with: gt_farhana
    彼女が何かをささやくと、ファルハーナは目を丸くし、それから、たまらないという顔で笑った。
    # speaker: heroine
    # voice: gt_jaipur_date_jal_mahal_008
    秘密。聞いても、教えないからね
* [「名前は隠さないで、模様だけで」 # option: pattern_only]
    # profile: honest
    # memory: gt_jaipur_date_jal_mahal_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        # voice: gt_jaipur_date_jal_mahal_009
        ……そっか。うん、模様だけでも、きれいだし
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: gt_jaipur_date_jal_mahal_010
        うん。模様だけで十分。きれいなのが、いちばんだもんね
    }
    # speaker: gt_farhana
    # voice: gt_jaipur_date_jal_mahal_farhana_006
    もったいない。……まあ、いいわ。お客さんが決めること
    # speaker: narrator
    そう言いながら、ファルハーナの筒の先は、手のひらの真ん中で、妙に長く止まっていた。
-
# speaker: narrator
筒の先から、こげ茶色のペーストが細い線になって出てくる。花びら。蔓。孔雀の羽。
# speaker: narrator
手首から指先まで、迷いのない線が、見る見るうちに彼女の手を埋めていった。
# speaker: heroine
# voice: gt_jaipur_date_jal_mahal_011
# photo: gt_album_j060 # photo_caption: 自分の手じゃないみたい # photo_with: gt_farhana
すごい。下書きもないのに。手のひらが、だんだん自分の手じゃないみたいになっていく
# speaker: gt_farhana
# voice: gt_jaipur_date_jal_mahal_farhana_007
しばらくは、何にも触らないで。乾いたら、水で洗わずに、指でこそげ落とすの。最初はオレンジ色。一晩たつと、濃くなる
# speaker: narrator
描き終わると、彼女は両手を胸の前に上げたまま、動けなくなった。
# speaker: narrator
その鼻先を、焼きとうもろこしの匂いが通り過ぎる。
# speaker: narrator
炭火で焼いて、塩とライムと唐辛子をこすりつけたものだ。
# speaker: heroine
# emotion: exasperated
# voice: gt_jaipur_date_jal_mahal_012
# photo: gt_album_j061 # photo_caption: 食べたい。でも、手が使えない
食べたい。今、いちばん食べたい。でも、手が使えない
# speaker: narrator
ファルハーナに代金を払い、屋台で一本買って戻ると、彼女の目が、とうもろこしから離れなくなった。
* [口もとまで持っていく # option: feed_corn]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,shy,sweat
        # voice: gt_jaipur_date_jal_mahal_013
        ひ、人が見てる……。一口だけ。一口だけね
    - else:
        # speaker: heroine
        # emotion: shy
        # voice: gt_jaipur_date_jal_mahal_014
        ……ありがとう。自分で食べられないの、ちょっと恥ずかしいね。誰かに食べさせてもらうなんて、子どものとき以来かも
    }
    # speaker: narrator
    # emotion: smile
    # photo: gt_album_j062 # photo_caption: 手が使えない彼女に、焼きとうもろこし
    一口かじって、彼女は目を細めた。唐辛子とライムが、あとから追いかけてくる。
* [わざと少し遠ざける # option: tease_corn]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        # voice: gt_jaipur_date_jal_mahal_015
        今は本当にやめて。手、動かしたら模様がつぶれちゃう
        # speaker: narrator
        # emotion: exasperated
        # photo: gt_album_j062 # photo_caption: 手が使えない彼女に、焼きとうもろこし
        すぐに差し出すと、彼女はまだ少しむくれたまま、一口かじった。
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,anger
        # voice: gt_jaipur_date_jal_mahal_016
        いじわる！　手が乾いたら、覚えてなさいね
        # speaker: narrator
        # emotion: teasing
        # photo: gt_album_j062 # photo_caption: 手が使えない彼女に、焼きとうもろこし
        三回目で、ようやく一口かじらせてもらえた。彼女は、勝った人の顔で、もぐもぐと口を動かした。
    }
* [自分でおいしそうに食べてみせる # option: eat_corn_myself]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,gloom
        # voice: gt_jaipur_date_jal_mahal_017
        ひどい。本気でひどい
    - else:
        # speaker: heroine
        # reaction: heroine,exasperated,gloom
        # voice: gt_jaipur_date_jal_mahal_018
        ひどい……。今の、この旅でいちばんひどい。ふふっ、でも、おいしそうに食べるね
    }
    # speaker: narrator
    # emotion: exasperated
    # photo: gt_album_j062 # photo_caption: 手が使えない彼女に、焼きとうもろこし
    残りの半分を差し出すと、彼女は、まだ少しむくれたまま、それをかじった。
-
# speaker: narrator
# leave: gt_farhana
# photo: gt_album_j064 # photo_caption: 乾きかけた両手で、湖を眺める
遊歩道のはずれで、二人は湖を眺めた。彼女は、乾きかけた両手を、まだ胸の前に上げている。
# speaker: heroine
# voice: gt_jaipur_date_jal_mahal_019
手が使えないと、何にもできないね。やってもらうの、慣れてないから、変な感じ。でも、今日は、ちょっと楽しかった
{ cond("done gt_jaipur_finale_battle"):
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_date_jal_mahal_022
    結婚式には、間に合わなかったけど。この模様、日本に帰るまで、持つかな。持ってほしいな
- else:
    # speaker: heroine
    # emotion: smile
    # voice: gt_jaipur_date_jal_mahal_020
    この模様、結婚式の夜まで、持つかな。持ってほしいな
}
-> END
