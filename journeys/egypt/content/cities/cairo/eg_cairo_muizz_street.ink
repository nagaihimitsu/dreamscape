INCLUDE modules.ink
-> DONE

// ムイッズ通りの夜のデート。布の店のハナーンが、毎晩「アフワへ行く」と出かける父（仕立て屋）の尾行を二人に頼む。
// 父は、ズワイラ門近くの広場で年寄りの楽団に混ざり、向かいの格子窓の女の人が笑うように、わざと半拍おくれてタンバリンを叩いていた。
// 噛み合いは、尾行中に父が振り返ったときの隠れ方と、ハナーンに何と言うか。最後に、窓の人も毎朝ハナーンの店に来ていたと分かる。

::: memory eg_cairo_date_muizz_street_memory
title: 半拍おくれのタンバリン
description: 夜のムイッズ通りで、ハナーンに頼まれて、仕立て屋のお父さんの後をつけた。お父さんは毎晩、格子窓の下で、半拍おくれのタンバリンを叩いていた。
:::

=== eg_cairo_date_muizz_street ===
# scene
# title: 半拍おくれのタンバリン
# when: count cairo_stories >= 1
# when: time night
# hint: カイロの観光を一つ終えたあとの、夜に
# person: eg_hanan
# on_done: count dates
# background: eg_bg_cairo_muizz_street
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: smile
    ここ、夜に来てみたかったの。……今夜は、わたしから誘ったんだからね
- else:
    # speaker: heroine
    夜なのに、昼より人が多いみたい
}
# speaker: narrator
# term: eg_term_mashrabiya
古い通りの両側に、灯りに照らされた石の建物が続いている。上の階には、木の格子をはめた窓が並んでいる。
# speaker: narrator
脇道の入口で、店の明かりを背にした女の人が、声をひそめてこちらを手招きした。
# speaker: eg_hanan
# unnamed
ちょっと、そこのお二人。今夜、ひまでしょう？
# speaker: eg_hanan
# cutin: name
ハナーンよ。この脇道で服の店をやってるの。……頼みがあるの。父の後を、こっそりつけてほしいの
# speaker: heroine
# reaction: heroine,surprised,question
……え？　尾行ですか？
# speaker: eg_hanan
# local_word: eg_cairo_word_ahwa
父は毎晩この時間に、ひげを剃って、シャツにアイロンをかけて、「アフワへ行く」って出かけるの。近所の喫茶店よ
# speaker: eg_hanan
なのに、そのアフワの主人は、もう何か月も父の顔を見てないって言うのよ
# speaker: eg_hanan
# local_word: eg_cairo_word_bayn_al_qasrayn
# term: eg_term_mahfouz
# term: eg_term_riq
この通りを舞台にした有名な小説があってね。昼は堅物のお父さんが、夜はこっそり歌い手の家でタンバリンを叩いてるの
# speaker: eg_hanan
母が死んで五年。父に好きな人がいたって、わたしは怒らない。ただ、知らないままなのが嫌なの
# speaker: eg_hanan
……でも、わたしがつけたら三歩で気づかれる。四十年、わたしの足音を聞いてきた人だから
# speaker: heroine
# emotion: teasing
……やります。やらせてください。ね？
# speaker: narrator
角の店から、白いシャツの老人が出てきた。髪をきちんとなでつけ、布でくるんだ平たい包みを脇に抱えている。
# speaker: narrator
# leave: eg_hanan
十歩ほど離れて、二人で後をつけた。{heroine_name}は前を向いたまま、口もとだけで笑っている。
# speaker: heroine
# emotion: teasing
包みの中身、何だろう。……平たいね。お皿くらいの大きさかな
# speaker: narrator
老人が、ふと古い屋敷の前で足を止めた。上の階の格子窓を見上げ、それから、くるりとこちらを振り返った。
* [近くの銅の店で、鍋を真剣に選ぶふりをする # option: pick_pot]
    # profile: playful
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: narrator
        鍋を一つ持ち上げたとたん、店の主人が身を乗り出して、鍋の自慢を始めた。
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        ……この鍋、あとでちゃんと断ってね。わたし、もう二回もうなずいちゃった
    - else:
        # speaker: narrator
        二人で一つの鍋をのぞきこんだ。彼女は鍋のふちを、こん、と叩いて、耳を寄せた。
        # speaker: heroine
        # reaction: heroine,teasing,music
        ……いい音。これは、いい鍋です。たぶん
    }
* [彼女の袖を引いて、柱の陰に入る # option: pillar]
    # profile: bold
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        ……肘。肘が、まる見えだよ。柱一本に二人で隠れるのは、無理だって
    - else:
        # speaker: narrator
        太い石の柱の陰に、二人で身を寄せた。二人で隠れるには、柱は少し細かった。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……近い。……見つかりそうなことより、こっちのほうがどきどきする
    }
* [「こんばんは」と、ふつうに挨拶する # option: greet]
    # profile: honest
    # memory: eg_cairo_date_muizz_street_memory
    # speaker: narrator
    老人は少し目を丸くして、「こんばんは」と丁寧に返し、また前を向いて歩きだした。
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,question
        ……尾行って、相手に挨拶してよかったんだっけ
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        堂々としすぎ……！　でも、たしかに、いちばん怪しくない
    }
-
# speaker: narrator
# term: eg_term_bab_zuwayla
老人は、二本の塔がそびえる大きな門の手前で、細い路地へ折れた。その先の小さな広場で、裸電球の下に、年寄りが三人、楽器を抱えて座っていた。
# speaker: narrator
老人は空いた椅子に座り、包みをほどいた。中から出てきたのは、縁に小さなシンバルが付いた、丸いタンバリンだった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
タンバリン……！　小説のお父さんと、同じ……！
# speaker: narrator
弦楽器と笛が、古い恋の歌を奏でだした。そこへ、老人のタンバリンが、しゃらん、と入った。……ほんの少し、おくれていた。
# speaker: heroine
# emotion: teasing
……おくれてるね。半拍くらい
# speaker: narrator
広場の向かいの家では、二階の格子窓に明かりがついていた。格子の奥に、白い髪の女の人の影が見える。
# speaker: narrator
タンバリンが拍子を外すたびに、格子の奥で、その人の肩が小さく揺れた。笑っているのだ。
# speaker: heroine
# reaction: heroine,shy,music
……あ
# speaker: narrator
歌が終わった。老人はタンバリンを膝に置き、まっすぐこちらを見た。
# speaker: eg_cairo_tailor
ハナーンに頼まれた探偵だな。さっき振り返ったときから、ばれているよ
# speaker: eg_cairo_tailor
ああいう格子の窓はな、昔、女たちが、自分の姿は見られずに外をのぞくための窓だった
# speaker: eg_cairo_tailor
あの窓の人は、若いころ、わたしが嫁にもらいそこねた人だ。今は、向こうもわたしも、つれあいに先立たれた身でね
# speaker: heroine
# emotion: surprised
それで、毎晩、窓の下で……。でも、あの、タンバリンは……
# speaker: eg_cairo_tailor
下手だろう。あの人が笑うのは、わたしが拍子を外したときだけだ。だから、外す
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……わざと？
# speaker: eg_cairo_tailor
半分は、わざとだ。……残りの半分は、聞かないでくれ
# speaker: heroine
# reaction: heroine,teasing_big,music
ふふっ……！
# speaker: eg_cairo_tailor
……それで、探偵どの。ハナーンには、何と言うつもりかね
* [「見たとおり、全部話そう」 # option: tell_all]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        全部？　……話すのは行き先だけ。詳しいことは、お父さんから。探偵にも、守秘義務があるんです
        # speaker: eg_cairo_tailor
        ……ハナーンの探偵にしては、話が分かる
    - else:
        # speaker: heroine
        # emotion: smile
        うん。知らないのが嫌だって言ってたもんね。……全部話そう。タンバリンが半拍おくれてることも
        # speaker: eg_cairo_tailor
        半拍のことは、言わなくていい
    }
* [「お父さんが自分で言うまで、黙っていよう」 # option: keep_secret]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: teasing
        黙ってるの？　わたし、たぶん顔に出るよ。ハナーンさんの前で黙ってる自信、ないもん
    - else:
        # speaker: eg_cairo_tailor
        ……助かる。来週あたり、自分で言う。たぶんな
        # speaker: heroine
        # emotion: teasing
        たぶん、なんだ
    }
* [「タンバリンのことだけ、言おう」 # option: only_tambourine]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        それだけ？　……ハナーンさん、かえって心配するよ。小説のお父さんと同じなんだから
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        それ、いいね。うそじゃないし。……「タンバリンが、すごく下手でした」って
        # speaker: eg_cairo_tailor
        ……ひどい探偵どもだ
    }
-
# speaker: narrator
# leave: eg_cairo_tailor
脇道の店に戻ると、ハナーンが立ち上がった。彼女が口を開く前に、ハナーンはその顔をじっと見て、肩の力を抜いた。
# speaker: eg_hanan
……女の人ね。それも、悪い話じゃないって顔をしてる。ズワイラ門の近くの、格子の窓の、白い髪の人？
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……知ってたんですか！？
# speaker: eg_hanan
やっぱり、ファーティマおばさんね。あの人、三年前から毎朝、うちの店で、いちばん安いハンカチを一枚だけ買っていくの
# speaker: eg_hanan
そのたびに、「お父さんは元気？」って聞くのよ。……七十にもなって、二人とも格子ごしなんだから
# speaker: heroine
# emotion: smile
見られずに見るための窓なのに……あの二人、本当はお互いに見てほしかったくせにね
{ cond("stage >= 3"):
    # speaker: narrator
    帰り道、彼女はこちらの手の甲を指先で、とん、とん、と叩いた。三つ目だけ、少しおくれた。
    # speaker: heroine
    # emotion: shy
    ……今の、わざとだよ。笑ったでしょ、今
- else:
    # speaker: narrator
    帰り道、彼女は、さっきの恋の歌を鼻歌でなぞっていた。ときどき、半拍おくれながら。
    # speaker: heroine
    # emotion: teasing
    ……今のは、わざとじゃないからね
}
-> END
