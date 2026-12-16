INCLUDE modules.ink
-> DONE

// ムイッズ通りの夜のデート（2026-12-14 に一から書き直した。前の稿の「布の筒をズワイラ門まで運ぶ」はやめた）。
// 第三者：布の店のハナーン（eg_cairo_cloth_shop.ink の人）と、その父の仕立て屋（どちらも架空）。
// 芯：ハナーンの頼み。父が毎晩、ひげを剃り、シャツにアイロンをかけ、「アフワへ行く」と言って布の包みを抱えて出ていく。アフワの主人は、もう何か月も見ていないと言う。
//   ハナーンは、この通りの名を題にしたマフフーズの『バイナル・カスライン』（昼は堅物、夜は歌い手の家でタンバリンを叩く父親）を引いて心配し、二人に尾行を頼む（自分がつけると足音で気づかれる）。
// 体験：夜の人波の中の尾行。ベシュタク宮殿の前で、父がふいに振り返る（噛み合い1回目は、隠れ方）。
// 行き先：ズワイラ門の近くの路地の小さな広場で、年寄りたちの楽団に混ざってタンバリンを叩く。向かいの格子窓の奥で、白い髪の女の人（ファーティマ。台詞なし）が聞いている。
//   父のタンバリンは半拍おくれる。窓の人が笑うのは、外したときだけ。だから外す（反転：下手なのは半分わざと）。
// 小話：
//   バイナル・カスラインは「二つの宮殿のあいだ」。カリフには、人に会わずに宮殿と庭を行き来する地下の道があった（父の「わたしには、ない。だから、アフワへ行くと言う」）。
//   『バイナル・カスライン』の一家の家は、ちょうどベシュタク宮殿の所にあったことになっている。ベシュタクはスルタンの衣装係（父の「大先輩」）。上の階の格子窓は、女たちが見られずに下の宴を見るための窓。
// 噛み合い2回目：ハナーンに何と言うか（全部話す・本人から言うまで黙る・タンバリンのことだけ言う）。どれでも、ハナーンは彼女の顔から読み、最後に、窓の人が毎朝ハナーンの店で一番安いハンカチを一枚だけ買っていく、と明かす。
// 悪い枝でも、しょんぼりにせず、言い返す・からかう（REDESIGN 2-3）。仕立て屋もハナーンも叱らない（REDESIGN 2-2）。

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
# term: eg_term_minaret
# term: eg_term_mashrabiya
古い通りの両側に、石の建物が続いている。丸屋根や細いミナレット、木の格子をはめた窓が見える。
# speaker: narrator
壁を照らす灯りで、石の壁の彫り物が一つ一つ浮かび上がっている。
# speaker: narrator
脇道の入口で、店の明かりを背にした女の人が、手招きしながら、声をひそめてこちらを呼んだ。
{ cond("seen eg_cairo_cloth_shop_intro"):
    # speaker: eg_hanan
    あら、この前、肩に力が入ってた旅の人たちね。……ちょうどよかった。今夜、ひまでしょう？
- else:
    # speaker: eg_hanan
    # unnamed
    ちょっと、そこのお二人。今夜、ひまでしょう？
    # speaker: eg_hanan
    # cutin: name
    # local_word: eg_cairo_word_galabeya
    ハナーンよ。この脇道の店で、ガラベーヤっていうエジプトの長い服を売ってるの
}
# speaker: eg_hanan
頼みがあるの。……父の後を、こっそりつけてほしいの
# speaker: heroine
# reaction: heroine,surprised,question
……え？　後をつけるって、尾行ですか？
# speaker: eg_hanan
父は、そこの角で仕立て屋をやってるの
# speaker: eg_hanan
毎晩この時間になると、ひげを剃って、シャツにアイロンをかけて、香水までつけて出かけるの
# speaker: eg_hanan
# local_word: eg_cairo_word_ahwa
「アフワへ行く」って言ってね。近所の喫茶店よ
# speaker: eg_hanan
なのに、そのアフワの主人は、もう何か月も父の顔を見てないって言うのよ
# speaker: heroine
# emotion: serious
……それは、気になりますね
# speaker: eg_hanan
この通りはね、そういうことが起きる通りなの。小説にまでなってるんだから
# speaker: eg_hanan
# local_word: eg_cairo_word_bayn_al_qasrayn
# term: eg_term_mahfouz
マフフーズの『バイナル・カスライン』。題は、この辺りの地名よ。「二つの宮殿のあいだ」っていう意味
# speaker: eg_hanan
小説に出てくるお父さんは、昼は家族に笑った顔ひとつ見せない堅物なの
# speaker: eg_hanan
# term: eg_term_riq
なのに夜になると、歌い手の家でお酒を飲んで、タンバリンを叩いてた。付き合ってた女の人も、一人じゃなかった
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……お父さんも、そういう人なんですか？
# speaker: eg_hanan
さあね。母が死んで五年になるわ。父に好きな人がいたって、わたしは怒らない
# speaker: eg_hanan
ただ、知らないままなのが嫌なの
# speaker: eg_hanan
……でも、わたしがつけたら三歩で気づかれる。四十年、わたしの足音を聞いてきた人だから
# speaker: narrator
{heroine_name}が、こちらを見た。その目は、もう半分くらい引き受けるつもりになっている。
# speaker: heroine
# emotion: teasing
……やります。やらせてください。ね？
# speaker: eg_hanan
ほら、父が出てきた
# speaker: narrator
角の小さな店から、白いシャツの老人が出てきた。髪をきちんとなでつけて、布でくるんだ平たい包みを脇に抱えている。
# speaker: eg_hanan
あの包みを、毎晩持って出るの。中身は、見せてくれない
# speaker: narrator
老人は、人の流れに乗って、南へ歩きだした。
# speaker: narrator
# leave: eg_hanan
十歩ほど離れて、二人で後をつけた。{heroine_name}は前を向いたまま、口もとだけで笑っている。
# speaker: heroine
# emotion: teasing
包みの中身、何だろう。……平たいね。お皿くらいの大きさかな
# speaker: narrator
両側の建物が、ひときわ大きく、高くなってきた。灯りに照らされた石の壁が、通りの左右から迫ってくる。
# speaker: heroine
ここが、二つの宮殿のあいだ……。宮殿は、もうないんだよね。代わりに、こんなに大きな建物がたくさん建ったんだ
# speaker: narrator
老人が、ふと足を止めた。古い屋敷の前で、上の階の、木の格子がはまった窓を見上げている。
# speaker: narrator
それから、くるりとこちらを振り返った。
* [近くの銅の店で、鍋を真剣に選ぶふりをする # option: pick_pot]
    # profile: playful
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: narrator
        鍋を一つ持ち上げたとたん、店の主人が身を乗り出して、値段や銅の厚さ、祖父の代からの腕前について話しはじめた。
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        ……この鍋、あとでちゃんと断ってね。わたし、もう二回もうなずいちゃった
    - else:
        # speaker: narrator
        二人で一つの鍋をのぞきこんだ。彼女は指で鍋のふちを、こん、と叩いて、耳を寄せた。
        # speaker: heroine
        # reaction: heroine,teasing,music
        ……いい音。これは、いい鍋です。たぶん
        # speaker: narrator
        そのあいだに、老人の背中は、また人波の中を歩きだした。
    }
* [彼女の袖を引いて、柱の陰に入る # option: pillar]
    # profile: bold
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: narrator
        太い石の柱の陰に、二人で身を寄せた。彼女が、こちらの腕をつついた。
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
        # speaker: heroine
        # emotion: teasing
        次に振り返られたら、わたしは近くのお店で、何か選ぶふりをするからね
    - else:
        # speaker: narrator
        彼女は両手で口をおさえて、肩を震わせて笑っていた。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        堂々としすぎ……！　でも、たしかに、いちばん怪しくない
    }
-
# speaker: narrator
# term: eg_term_bab_zuwayla
老人は大通りを渡り、さらに南へ歩いた。やがて、左右に二本の塔がそびえる大きな門が見えてきた。ズワイラ門だ。
# speaker: narrator
門の手前で、老人は細い路地へ折れた。路地の先は、家々に囲まれた小さな広場だった。
# speaker: narrator
裸電球の下に、年寄りが三人、椅子を並べて座っていた。
# speaker: narrator
# term: eg_term_reed
一人は胴の丸い弦楽器を胸に抱え、一人は細い葦の笛を膝にのせている。
# speaker: narrator
老人は空いた椅子に座ると、包みの布をほどいた。
# speaker: narrator
中から出てきたのは、縁に小さなシンバルがいくつも付いた、丸いタンバリンだった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
タンバリン……！　小説のお父さんと、同じ……！
# speaker: narrator
弦楽器がゆっくり鳴りだして、笛が加わった。古い恋の歌らしい。そこへ、老人のタンバリンが、しゃらん、と入った。
# speaker: narrator
……ほんの少し、おくれていた。
# speaker: heroine
# emotion: teasing
……おくれてるね。半拍くらい
# speaker: narrator
弦楽器を抱えた年寄りが、顔をしかめて首を振った。
# speaker: narrator
老人は気にする様子もなく、また半拍おくれて、しゃらん、と鳴らした。
# speaker: narrator
広場の向かいの家では、二階の格子窓に明かりがついていた。
# speaker: narrator
木の格子の奥に、白い髪の女の人の影が見える。窓に肘をついて、広場を見下ろしている。
# speaker: narrator
タンバリンが拍子を外すたびに、格子の奥で、その人の肩が小さく揺れた。笑っているのだ。
# speaker: heroine
# reaction: heroine,shy,music
……あ
# speaker: narrator
歌が終わった。老人はタンバリンを膝に置き、まっすぐこちらを見た。
# speaker: eg_cairo_tailor
ハナーンに頼まれた探偵だな
# speaker: heroine
# reaction: heroine,surprised,sweat
……いつから、ばれてました？
# speaker: eg_cairo_tailor
# term: eg_term_beshtak
さっきの古い屋敷、ベシュタク宮殿の前からだ。あそこで振り返るのが、毎晩のわたしの癖でね
# speaker: eg_cairo_tailor
# term: eg_term_sultan
あの屋敷を建てたベシュタクは、スルタンの衣装係だった。仕立て屋のわたしから見れば、大先輩だな
# speaker: eg_cairo_tailor
……ハナーンの好きな小説の一家も、ちょうどあそこに住んでいたことになっている
# speaker: eg_cairo_tailor
上の階の格子の窓はな、昔、女たちが、自分の姿は見られずに下の宴を見るための窓だった
# speaker: narrator
老人は、あごで向かいの家の二階を示した。格子の奥の影はもう見えず、明かりだけがついている。
# speaker: eg_cairo_tailor
あの窓の人は、若いころ、わたしが嫁にもらいそこねた人だ。今は、向こうもわたしも、つれあいに先立たれた身でね
# speaker: heroine
# emotion: surprised
それで、毎晩、窓の下で……。でも、あの、タンバリンは……
# speaker: eg_cairo_tailor
下手だろう
# speaker: eg_cairo_tailor
あの人が笑うのは、わたしが拍子を外したときだけだ。だから、外す
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……わざと？
# speaker: eg_cairo_tailor
半分は、わざとだ。……残りの半分は、聞かないでくれ
# speaker: heroine
# reaction: heroine,teasing_big,music
ふふっ……！　じゃあ、「アフワへ行く」っていうのは？
# speaker: eg_cairo_tailor
# term: eg_term_caliph
昔、カリフには、宮殿から庭まで、人に会わずに通れる地下の道があったそうだ
# speaker: eg_cairo_tailor
わたしには、そんな道はない。だから、「アフワへ行く」と言って出てくるのさ
# speaker: eg_cairo_tailor
……それで、探偵どの。ハナーンには、何と言うつもりかね
# speaker: narrator
彼女が、こちらを見た。
* [「見たとおり、全部話そう」 # option: tell_all]
    # profile: honest
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        全部？　……それは、お父さんが自分で言うことじゃない？
        # speaker: heroine
        # emotion: teasing
        わたしたちが話すのは、行き先だけ。詳しいことは、お父さんから。……探偵にも、守秘義務があるんです
        # speaker: eg_cairo_tailor
        ……ハナーンの探偵にしては、話が分かる
    - else:
        # speaker: heroine
        # emotion: smile
        うん。ハナーンさんは、知らないのが嫌だって言ってたもんね。……全部話そう。タンバリンが半拍おくれてることも
        # speaker: eg_cairo_tailor
        半拍のことは、言わなくていい
    }
* [「お父さんが自分で言うまで、黙っていよう」 # option: keep_secret]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        黙ってるの？　頼まれたのは、わたしたちだよ。……行き先くらいは、言わないと
        # speaker: heroine
        # emotion: teasing
        それに、わたし、たぶん顔に出る。ハナーンさんの前で、ずっと黙ってる自信、ないもん
    - else:
        # speaker: heroine
        # emotion: smile
        うん。……お父さんが自分で話すまで、わたしたちは何も見なかったことにしよう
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
        それだけ？　……ハナーンさん、かえって心配するよ。タンバリンなんて、小説のお父さんと同じなんだから
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        それ、いいね。うそじゃないし。……「タンバリンが、すごく下手でした」って
        # speaker: eg_cairo_tailor
        ……ひどい探偵どもだ
        # speaker: narrator
        そう言いながらも、老人はしわだらけの顔で笑っていた。
    }
-
# speaker: narrator
# leave: eg_cairo_tailor
脇道の店に戻ると、ハナーンが、店先の椅子から立ち上がった。
# speaker: eg_hanan
どうだった？
# speaker: narrator
彼女が口を開く前に、ハナーンは、その顔をじっと見た。それから、肩の力を抜いた。
# speaker: eg_hanan
……女の人ね。それも、悪い話じゃないって顔をしてる
# speaker: heroine
# reaction: heroine,surprised,sweat
な、何も言ってません
# speaker: eg_hanan
顔に書いてあるのよ。毎日、鏡の前に立つお客さんの顔を見てるんだから
# speaker: eg_hanan
……ズワイラ門の近く？　格子の窓の、白い髪の人？
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……知ってたんですか！？
# speaker: eg_hanan
やっぱり、ファーティマおばさんね
# speaker: eg_hanan
……あの人、三年前から毎朝、うちの店で、いちばん安いハンカチを一枚だけ買っていくの
# speaker: eg_hanan
そのたびに、「お父さんは元気？」って聞くのよ。毎朝
# speaker: heroine
# emotion: teasing_big
三年間、毎朝……！　ハンカチ、もう何枚になってるんだろう
# speaker: eg_hanan
千枚になる前に、格子なんかはさまずに、二人でちゃんと会えばいいのに
# speaker: eg_hanan
……七十にもなって、二人とも格子ごしなんだから
# speaker: narrator
帰り道、彼女は、ときどき通りの建物の格子窓を見上げていた。
# speaker: heroine
# emotion: smile
格子の窓って、自分は見られずに見るための窓なんだよね。……でも、あの二人、本当はお互いに見てほしかったくせにね
{ cond("stage >= 3"):
    # speaker: narrator
    彼女は歩きながら、こちらの手の甲を指先で、とん、とん、と叩いた。三つ目だけ、少しおくれた。
    # speaker: heroine
    # emotion: teasing
    今の、半拍おくれてた？
    # speaker: heroine
    # emotion: shy
    ……わざとだよ。笑ったでしょ、今
- else:
    # speaker: narrator
    彼女は、さっきの古い恋の歌を鼻歌でなぞっていた。ときどき、半拍おくれながら。
    # speaker: heroine
    # emotion: teasing
    ……今のは、わざとじゃないからね
}
-> END
