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
description: 夜のムイッズ通りで、ハナーンに頼まれて、仕立て屋の父親の後をつけた。行き先は、格子の窓の下で鳴らす、半拍おくれのタンバリンだった。
:::

=== eg_cairo_date_muizz_street ===
# scene
# title: 半拍おくれのタンバリン
# when: count cairo_stories >= 1
# when: time night
# hint: カイロの観光を一つ終えて、夜に
# person: eg_hanan
# on_done: count dates
# background: eg_bg_cairo_muizz_street
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: smile
    ここ、夜に来たかったの。……今夜は、わたしが誘ったんだからね
- else:
    # speaker: heroine
    夜なのに、昼より人が多いみたい
}
# speaker: narrator
# term: eg_term_minaret
古い通りの両側に、石の建物が続いている。丸屋根、細いミナレット、格子の窓。
# speaker: narrator
壁に当てた灯りで、石の面の彫り物が、一つ一つ浮かび上がっている。
# speaker: narrator
脇道の入口で、女の人が、店の明かりを背にして手招きしていた。声をひそめている。
{ cond("seen eg_cairo_cloth_shop_intro"):
    # speaker: eg_hanan
    あら、肩に力の入ってた人たち。……ちょうどいい。今夜、ひまでしょう
- else:
    # speaker: eg_hanan
    # unnamed
    ちょっと、そこの二人。今夜、ひまでしょう
    # speaker: eg_hanan
    # cutin: name
    ハナーンよ。この脇道で、ガラベーヤを売ってるの
}
# speaker: eg_hanan
頼みがあるの。……父の後を、つけてほしい
# speaker: heroine
# reaction: heroine,surprised,question
……え？　つける、って
# speaker: eg_hanan
父は、角の仕立て屋
# speaker: eg_hanan
毎晩この時間になると、ひげを剃って、シャツにアイロンをかけて、香水までつけて、「アフワへ行く」って出ていくの
# speaker: eg_hanan
なのに、アフワの主人は、もう何か月も父の顔を見てないって言う
# speaker: heroine
# emotion: serious
……それは、気になりますね
# speaker: eg_hanan
この通りはね、そういう通りなの。小説にまでなってる
# speaker: eg_hanan
マフフーズの『バイナル・カスライン』。この辺りの名前よ。二つの宮殿のあいだ、っていう意味
# speaker: eg_hanan
小説のお父さんは、昼は、家族に笑った顔ひとつ見せない堅物
# speaker: eg_hanan
なのに夜になると、歌い手の家で、お酒を飲んで、タンバリンを叩いてた。女の人も、一人じゃなかった
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……お父さんも、そういう人なんですか？
# speaker: eg_hanan
さあ。母が死んで、五年。父に好きな人がいたって、わたしは怒らない
# speaker: eg_hanan
ただ、知らないのが嫌なの。……わたしがつけたら、三歩で気づかれる。四十年、わたしの足音を聞いてきた人だから
# speaker: narrator
{heroine_name}が、こちらを見た。目が、もう半分くらい、引き受けている。
# speaker: heroine
# emotion: teasing
……やります。やらせてください。ね？
# speaker: eg_hanan
ほら、出てきた
# speaker: narrator
角の小さな店から、白いシャツの老人が出てきた。髪をきちんとなでつけ、脇に、布でくるんだ平たい包みを抱えている。
# speaker: eg_hanan
あの包み。毎晩、持って出るの。中は、見せてくれない
# speaker: narrator
老人は、人の流れに乗って、南へ歩きだした。
# speaker: narrator
# leave: eg_hanan
十歩ほどあけて、二人で後をつけた。{heroine_name}は前を向いたまま、口の端だけで笑っている。
# speaker: heroine
# emotion: teasing
包みの中身、何だろう。……平たいね。お皿くらいの大きさ
# speaker: narrator
両側の建物が、ひときわ大きく、高くなった。灯りに照らされた石の壁が、通りの左右から迫ってくる。
# speaker: heroine
ここが、二つの宮殿のあいだ……。宮殿は、もうないんだよね。かわりに、こんなに建っちゃった
# speaker: narrator
老人が、ふと足を止めた。古い屋敷の正面の前で、上の階の、木の格子のはまった窓を見上げている。
# speaker: narrator
それから、くるりと、こちらを振り返った。
* [銅の店の鍋を、真剣に選ぶふりをする # option: pick_pot]
    # profile: playful
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: narrator
        鍋を一つ持ち上げたとたん、店の主人が身を乗り出して、値段と、銅の厚さと、祖父の代からの腕前について話しはじめた。
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        ……鍋の話、あとで、ちゃんと断ってね。わたし、もう二回うなずいちゃった
    - else:
        # speaker: narrator
        二人で一つの鍋をのぞきこんだ。彼女は指で鍋のふちを、こん、と叩いて、耳を寄せた。
        # speaker: heroine
        # reaction: heroine,teasing,music
        ……いい音。これは、いい鍋です。たぶん
        # speaker: narrator
        老人の背中が、また人波の中を動きだした。
    }
* [彼女の袖を引いて、柱の陰に入る # option: pillar]
    # profile: bold
    # memory: eg_cairo_date_muizz_street_memory
    { romance_result == "negative":
        # speaker: narrator
        太い石の柱の陰に、二人で身を寄せた。彼女が、こちらの腕をつついた。
        # speaker: heroine
        # emotion: teasing
        ……肘。肘が、まる見え。柱一本に、二人は無理だよ
    - else:
        # speaker: narrator
        太い石の柱の陰に、二人で身を寄せた。柱は一本で、二人ぶんには少し細かった。
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……近い。……見つかるより、こっちのほうが、どきどきする
    }
* [「こんばんは」と、ふつうに挨拶する # option: greet]
    # profile: honest
    # memory: eg_cairo_date_muizz_street_memory
    # speaker: narrator
    老人は少し目を丸くして、「こんばんは」と丁寧に返し、また前を向いて歩きだした。
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,question
        ……尾行って、挨拶してよかったんだっけ
        # speaker: heroine
        # emotion: teasing
        次に振り返られたら、わたしが鍋を選ぶからね
    - else:
        # speaker: narrator
        彼女は両手で口をおさえて、肩を震わせていた。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        堂々としすぎ……！　でも、たしかに、いちばん怪しくない
    }
-
# speaker: narrator
# term: eg_term_bab_zuwayla
老人は大通りを渡り、さらに南へ歩いた。やがて、両脇に二本の塔を載せた大きな門が見えてきた。ズワイラ門だ。
# speaker: narrator
門の手前で、老人は細い路地へ折れた。路地の先は、家々に囲まれた小さな広場だった。
# speaker: narrator
裸電球の下で、年寄りが三人、椅子を並べていた。一人は胴の丸い弦楽器を胸に抱え、一人は細い葦の笛を膝にのせている。
# speaker: narrator
老人は空いた椅子に座ると、包みの布をほどいた。
# speaker: narrator
中から出てきたのは、縁に小さなシンバルがいくつも付いた、丸いタンバリンだった。
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
タンバリン……！　小説と、同じ……！
# speaker: narrator
弦がゆっくり鳴りだし、笛が加わった。古い恋の歌らしい。老人のタンバリンが、しゃらん、と入った。
# speaker: narrator
……少し、おくれて。
# speaker: heroine
# emotion: teasing
……おくれてる。半拍くらい
# speaker: narrator
楽器を抱えた年寄りが、顔をしかめて首を振った。老人は気にする様子もなく、また半拍おくれて、しゃらん、と鳴らした。
# speaker: narrator
広場の向かいの家の、二階の格子窓に、明かりがついていた。
# speaker: narrator
木の格子の奥に、白い髪の女の人の影が見える。肘をついて、こちらを見下ろしている。
# speaker: narrator
タンバリンが外れるたびに、格子の奥で、影の肩が小さく揺れた。笑っているのだ。
# speaker: heroine
# reaction: heroine,shy,music
……あ
# speaker: narrator
歌が終わった。老人はタンバリンを膝に置き、まっすぐこちらを見た。
# speaker: eg_cairo_tailor
ハナーンの探偵だな
# speaker: heroine
# reaction: heroine,surprised,sweat
……いつから、ばれてました？
# speaker: eg_cairo_tailor
ベシュタクの屋敷の前からだ。あそこで振り返るのは、わたしの毎晩の癖でね
# speaker: eg_cairo_tailor
あの屋敷を建てたのは、スルタンの衣装係だ。わたしの、大先輩だな
# speaker: eg_cairo_tailor
……ハナーンの好きな小説の一家も、ちょうどあそこに住んでいたことになっている
# speaker: eg_cairo_tailor
上の階の格子の窓はな、昔、女たちが、自分は見られずに、下の宴を見るための窓だった
# speaker: narrator
老人は、あごで向かいの二階を示した。格子の奥の影は、もう見えなかった。明かりだけが、ついている。
# speaker: eg_cairo_tailor
あの窓の人は、若いころ、わたしが嫁にもらいそこねた人だ。向こうも、わたしも、つれあいに先立たれた
# speaker: heroine
# emotion: surprised
それで、毎晩、窓の下で……。でも、あの、タンバリン……
# speaker: eg_cairo_tailor
下手だろう
# speaker: eg_cairo_tailor
あの人が笑うのは、わたしが外したときだけだ。だから、外す
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……わざと？
# speaker: eg_cairo_tailor
半分は、わざとだ。……残りの半分は、聞かないでくれ
# speaker: heroine
# reaction: heroine,teasing_big,music
ふふっ……！　じゃあ、アフワへ行くっていうのは
# speaker: eg_cairo_tailor
昔、カリフには、宮殿から庭まで、人に会わずに通れる地下の道があったそうだ。わたしには、ない。だから、アフワへ行く、と言う
# speaker: eg_cairo_tailor
……それで、探偵どの。ハナーンには、何と言う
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
        わたしたちは、行き先だけ。中身は、本人から。……探偵にも、守秘義務があるんです
        # speaker: eg_cairo_tailor
        ……ハナーンの探偵にしては、話が分かる
    - else:
        # speaker: heroine
        # emotion: smile
        うん。ハナーンさんは、知らないのが嫌だって言ってた。……全部話そう。タンバリンの半拍も
        # speaker: eg_cairo_tailor
        半拍は、言わなくていい
    }
* [「本人から言うまで、黙っていよう」 # option: keep_secret]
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
        うん。……お父さんの番まで、わたしたちは、何も見なかった
        # speaker: eg_cairo_tailor
        ……助かる。来週あたり、言う。たぶん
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
        それ、いい。うそじゃないし。……「すごく下手でした」って
        # speaker: eg_cairo_tailor
        ……ひどい探偵どもだ
        # speaker: narrator
        そう言いながら、老人は、しわの奥で笑っていた。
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
……女ね。それも、悪い話じゃない顔
# speaker: heroine
# reaction: heroine,surprised,sweat
な、何も言ってません
# speaker: eg_hanan
顔に書いてあるのよ。わたしは毎日、鏡の前のお客の顔を見てるの。……ズワイラ門の近く？　格子の窓の、白い髪の人？
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
……知ってたんですか！？
# speaker: eg_hanan
ファーティマおばさんね。……あの人、三年前から毎朝、うちの店で、いちばん安いハンカチを一枚だけ買っていくの
# speaker: eg_hanan
買いながら、父は元気か、って聞くのよ。毎朝
# speaker: heroine
# emotion: teasing_big
三年、毎朝……！　ハンカチ、何枚になってるんだろう
# speaker: eg_hanan
千枚になる前に、どっちか、窓から出てくればいいのに。……七十にもなって、二人とも、格子ごしなんだから
# speaker: narrator
帰り道、彼女は、ときどき通りの上の格子の窓を見上げた。
# speaker: heroine
# emotion: smile
格子の窓って、見られずに見るための窓なんだよね。……二人とも、本当は、見られたかったくせに
{ cond("stage >= 3"):
    # speaker: narrator
    彼女は歩きながら、こちらの手の甲を、指先で、とん、とん、と叩いた。三つ目が、少しおくれた。
    # speaker: heroine
    # emotion: teasing
    今の、半拍おくれてた？
    # speaker: heroine
    # emotion: shy
    ……わざとだよ。笑ったでしょ、今
- else:
    # speaker: narrator
    彼女は、さっきの古い恋の歌を、鼻歌で追いかけていた。ときどき、半拍おくれて。
    # speaker: heroine
    # emotion: teasing
    ……今のは、わざとじゃないからね
}
-> END
