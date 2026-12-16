INCLUDE modules.ink
-> DONE

::: memory eg_luxor_date_memnon_memory
title: もう一度来るように
description: メムノンの巨像の前で、茶売りのガマールさんのノートに、彼女が書いた。「聞こえなかった。メムノンは、黙ってわたしたちを迎えた。もう一度、ここへ来るように」
:::

// メムノンの巨像のデート。2026-12-14 に一から書き直した（題「もう一度来るように」。前は「聞こえた人のノート」）。
// 芯：ローマ時代、北の巨像は朝に「鳴いた」。130年、皇帝ハドリアヌスと皇后サビナの一行が来た初日、像は黙っていた。
//   一行の詩人ユリア・バルビッラは、像の足に「昨日メムノンが黙って皇后を迎えたのは、美しいサビナがもう一度ここへ来るように」と刻んだ。
//   茶売りのガマールは、聞こえなかった客に、その詩を読んで聞かせる。{heroine_name}はスプーンでグラスを鳴らして、ストラボンの書いた
//   「まわりにいた誰か」になる。ガマールは怒らずに、二千年ぶりの容疑者としてノートに書く（叱って一人で反省させる筋はやめた）。
//   後ろの畑には、カルナックより大きかった王の神殿があり、獅子の顔の女神セクメトの像が数多く並んでいた。赤いカルカデと、
//   赤く染めたビールで女神を酔わせて人を救った話（天の牝牛の書）。終わりは、彼女がバルビッラの言い訳を借りて、ノートに一行書く。
// 噛み合い1回目：スプーンの「カン」に「聞こえた！」と乗る／「スプーンでしょ」と見抜く／自分も鳴らし返す。
// 噛み合い2回目：ノートに何と書くか。言い訳を借りる／もう一度来ようと言う／ペンを彼女に渡す。どの道でも、彼女が自分で書く。
// 事実の出典は scenes/catalog.json（Wikipedia の Colossi of Memnon・Julia Balbilla・Mortuary Temple of Amenhotep III・
//   Book of the Heavenly Cow・Hibiscus tea、ストラボンの英訳ほか）。ガマールの店・ノート・詩を書き写したカード・最後の「カン」は、場面のための【仮定】。
// セラペウムの推理クイズCを終えていれば、バルビッラがカンビュセスの悪口を書いたことに一言（Cの、ヘロドトスの話と棺のふた）。
=== eg_luxor_date_memnon ===
# scene
# title: もう一度来るように
# when: count luxor_stories >= 1
# hint: ルクソールの観光を一つ終えてから
# person: eg_gamal
# on_done: count dates
# background: eg_bg_luxor_memnon
# speaker: narrator
# term: eg_term_amenhotep_iii
畑の中を抜ける道のわきに、石の巨人が二人、並んで座っていた。どちらも、アメンヘテプ3世の像だという。
# speaker: narrator
荷物を山のように積んだトラックが、すぐそばを通り過ぎていった。その高さは、巨人の膝にも届かない。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    # emotion: surprised
    大きい……。座ってるだけなのに、見下ろされてるみたいです
- else:
    # speaker: heroine
    # emotion: surprised
    大きい……。この人たち、ずっとここで、通る車を見送ってるんだね
}
# speaker: narrator
片方の像は、腰から上だけ作りが違っていた。色の違う石の塊が、何段にも積み重ねてある。
# speaker: heroine
あっちの人、上のほうだけつぎはぎみたい
# speaker: eg_gamal
# unnamed
そう、つぎはぎだ。ローマの人が積み直した
# speaker: narrator
道の向かいの木の下から、声がした。
# speaker: narrator
木の下には、プラスチックの椅子と、小さな火にかけたやかんがあった。
# speaker: narrator
日に焼けた老人が、こちらへ手招きしている。
# speaker: narrator
椅子の脇に、分厚いノートが一冊置いてある。
# speaker: eg_gamal
# unnamed
お茶にするか。それとも、赤いのか
# speaker: heroine
# emotion: surprised
赤いの……？
# speaker: narrator
老人は、やかんとは別の鍋から、濃い赤の飲み物をグラスに注いだ。湯気が立っている。
# speaker: eg_gamal
# unnamed
# local_word: eg_cairo_word_karkade
# term: eg_term_karkade
カルカデ。花のお茶だ。……エジプトでは、結婚式の乾杯もこれでする
# speaker: narrator
老人は、二人の顔を順に見た。それから、グラスを二つ、ぴたりと並べた。
{
- relationship_tone == "reserved" || relationship_tone == "strained":
    # speaker: heroine
    # reaction: heroine,shy,sweat
    あ、あの、わたしたちは、その……結婚式の乾杯とかじゃ……
- else:
    # speaker: heroine
    # emotion: teasing
    ……今の、わざと言いましたよね
}
# speaker: eg_gamal
# cutin: name
ガマールだ。ここで茶を売っている。……昔なら、北側の像の声を聞きに来た客に、売っていたところだ
# speaker: heroine
# reaction: heroine,surprised,question
声……？
# speaker: eg_gamal
二千年前の話だ。地震で、北側のあの人は、腰から上が崩れた
# speaker: eg_gamal
それからは、朝日が当たると、鳴くようになった
# speaker: eg_gamal
# term: eg_term_strabo
ストラボンという学者が、その声を聞きに来た。何かを打つような音だった、と書いている
# speaker: eg_gamal
それから、こうも書いた。音が台座から出たのか、像から出たのか
# speaker: eg_gamal
それとも、まわりにいた誰かが、わざと鳴らしたのか。……分からない、と
# speaker: heroine
# reaction: heroine,teasing,music
ふふっ。正直な学者さん
# speaker: eg_gamal
# term: eg_term_memnon
ギリシアの人は、あの像をメムノンと呼んだ。トロイアの戦争で死んだ、暁の女神の息子の名前だ
# speaker: eg_gamal
あれは、メムノンが毎朝、母親にあいさつしている声だ、とな
# speaker: heroine
本当は、アメンヘテプ3世の像なのに
# speaker: eg_gamal
名前は、あとから来た者が付けるものだ。……昔のアラブの人は、二つの像をシャマとタマと呼んだそうだ
# speaker: heroine
# emotion: smile
シャマと、タマ。……急に、近所の人みたいになった
# speaker: eg_gamal
像の足を見てくるといい。昔の客は、ノートじゃなくて、像の足に書いた
# speaker: narrator
{heroine_name}は、グラスを持ったまま道を渡っていった。巨像の足もとまで行って、背伸びをする。
# speaker: heroine
# reaction: heroine,surprised,sparkle
……字だ。足に、細かい字がびっしり書いてある
# speaker: eg_gamal
書きこみは百七つある。ギリシア語が六十一、ラテン語が四十五、両方で書いたのが一つ
# speaker: eg_gamal
聞こえた、聞こえなかった、と書いてある
# speaker: heroine
二千年前の、観光客の書きこみなんだ……。今で言えば、写真に一言つけてSNSに載せるのと同じだね
# speaker: narrator
戻ってきた彼女に、ガマールは、角のすり切れたカードを一枚見せた。
# speaker: narrator
カードには、いろいろな国の言葉で、同じ短い詩が書き写してある。日本語の訳もあった。
# speaker: eg_gamal
日本語のは、日本の学生が書いてくれた。左の足に刻まれた詩だ
# speaker: eg_gamal
# term: eg_term_hadrian
# term: eg_term_balbilla
皇帝ハドリアヌスの一行に、バルビッラという詩人がいた。皇后サビナのお供で、ここへ来た
# speaker: eg_gamal
一行が来た一日目、像は黙っていた
# speaker: heroine
# emotion: surprised
えっ。皇帝が来たのに？
# speaker: eg_gamal
それで、詩人は像の足に、こう刻んだ
# speaker: narrator
# letter: card
昨日、メムノンは、黙って皇后を迎えた。
# letter: card
美しいサビナが、もう一度ここへ来るように。
# speaker: heroine
# reaction: heroine,teasing_big,music
言い訳がうまい……！
# speaker: eg_gamal
宮廷の詩人だ。言い訳も、仕事のうちだ
# speaker: eg_gamal
次の朝、像は鳴いた。皇后は喜んだ、と詩の続きに書いてある
{ cond("done eg_cairo_special_c_serapeum"):
    # speaker: eg_gamal
    # term: eg_term_cambyses
    同じ詩人は、像の舌と耳を切ったのはカンビュセスだ、とも書いた
    # speaker: eg_gamal
    # term: eg_term_apis
    神の牛アピスを殺した、ひどい王だ、とな
    # speaker: heroine
    # emotion: surprised
    カンビュセス……。セラペウムでは、アピスに棺を贈った王さまだって分かったのに
    # speaker: heroine
    # emotion: surprised
    # term: eg_term_herodotus
    ……二千年前の詩人も、ヘロドトスが書いた悪口を信じてたんだ
}
# speaker: eg_gamal
像の声を、聞いてみるか。……決まりは一つ。黙って、目を閉じることだ
# speaker: narrator
ガマールが目を閉じた。二人も、なんとなく目を閉じた。
# speaker: narrator
# quiet: line
トラックの音が遠ざかっていく。畑の水路で、何かがはねた。巨像の膝のあたりで、風が低い音を立てている。
# speaker: narrator
……カン。
# speaker: narrator
すぐ近くで、何かを軽く打つような、澄んだ音がした。
# speaker: narrator
目を開けると、{heroine_name}が何食わぬ顔で、グラスとスプーンを持っていた。
# speaker: heroine
# emotion: teasing
……今、聞こえなかった？
* [「聞こえた！　石の声だ」 # option: first_heard]
    # profile: playful
    # memory: eg_luxor_date_memnon_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,surprised,sweat
        えっ……そんなに素直に信じられると、白状しにくいんだけど
        # speaker: heroine
        # emotion: teasing
        ……今の音、わたしなの。ほら、スプーン
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        でしょ！　聞こえたよね！　像の足に書いとかなきゃ。『聞こえた。隣の人も、そう言った』って
        # speaker: heroine
        # emotion: teasing
        ……ふふっ、だめ、顔が笑っちゃう
    }
* [「今の、スプーンでしょ」 # option: first_spoon]
    # profile: honest
    # memory: eg_luxor_date_memnon_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sigh
        ……ばれるの、早すぎ。ちょっとくらい、乗ってくれてもいいのに
    - else:
        # speaker: heroine
        # emotion: teasing
        ばれた。……でも、ストラボンさんだって、疑いながら『聞いた』って書いたんだよ
    }
* [黙って、自分のグラスも鳴らし返す # option: first_ring_back]
    # profile: bold
    # memory: eg_luxor_date_memnon_memory
    { romance_result == "negative":
        # speaker: narrator
        カン、と鳴らし返すと、彼女は目を丸くした。
        # speaker: heroine
        # emotion: exasperated
        ちょっと。二人で鳴らしたら、どっちが鳴らしたか、分からなくなるでしょ
    - else:
        # speaker: narrator
        カン、と鳴らし返すと、彼女は口を押さえて、笑いをこらえながら肩を震わせた。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        共犯だ……。二千年前にも、こういう二人、いたのかな
    }
-
# speaker: narrator
ガマールが、片目だけを開けていた。
# speaker: eg_gamal
……ストラボンが書いた「まわりにいた誰か」が、ここにいた。二千年、探していたぞ
# speaker: heroine
# reaction: heroine,surprised,sweat
あ……
# speaker: narrator
ガマールは、膝の上の分厚いノートを開いて、ゆっくりペンを走らせた。
# speaker: eg_gamal
容疑者、日本から来た。凶器は、スプーン
# speaker: heroine
# emotion: shy
……自首します
# speaker: eg_gamal
# local_word: eg_luxor_word_aywa
アイワ。はいよ、自首は受け付けた。正直な容疑者は、めずらしいな
# speaker: heroine
でも、今は本当に鳴らないんですか？
# speaker: eg_gamal
「確かに聞いた」という記録は、千八百年と少し前のものが最後だ
# speaker: eg_gamal
そのあとで、ローマの人が、崩れた上半分を積み直した。……それからは、黙ったままだ
# speaker: eg_gamal
あれは、朝日で石が温まって、中にたまった夜露が抜けるときの音だった、と言う学者もいる
# speaker: eg_gamal
上に石を積んだ重さで、音が止まったのだろう、とな
# speaker: heroine
# emotion: worried
直したら、黙っちゃったんだ。……直さないほうが、よかったのかな
# speaker: eg_gamal
直したから、今もああして座っていられるんだ
# speaker: narrator
ガマールは、巨像の後ろに広がる畑を、顎で指した。
# speaker: eg_gamal
あの二人は、門番だ。後ろに、王の神殿があった。そのころのカルナック神殿より大きかった
# speaker: heroine
# emotion: surprised
えっ。でも、後ろには畑しか……
# speaker: eg_gamal
毎年、川があふれて、水が土台を少しずつ削った。地震も来た
# speaker: eg_gamal
後の王たちは、石を持っていった。……門番の二人だけが残った
# speaker: eg_gamal
# term: eg_term_sekhmet
神殿には、像が何百もあった。いちばん多かったのは、獅子の顔をした女神、セクメトの像だ
# speaker: heroine
獅子の顔……。こわい女神さま？
# speaker: eg_gamal
こわいとも。だから、神さまは女神を酔わせて止めた
{ cond("done eg_luxor_main_valley_of_kings_battle"):
    # speaker: heroine
    # emotion: surprised
    待って。その話、知ってる。王家の谷のお墓の、小部屋の壁に書いてあった
    # speaker: heroine
    # emotion: teasing
    # term: eg_term_beer
    ビールに赤い土を混ぜて、血みたいに見せて、夜のうちに野原にまいたんでしょう
    # speaker: heroine
    # emotion: teasing
    朝になって、女神さまはそれを飲んで、酔っぱらって帰っていった
    # speaker: eg_gamal
    ……客に話を先に言われたのは、はじめてだ
    # speaker: eg_gamal
    その壁の話の女神が、像になって、ここに何百も座っていた。……人間は、その酒で助かったんだ
- else:
    # speaker: eg_gamal
    昔、年を取った太陽の神に、人間たちが背いた
    # speaker: eg_gamal
    神は、娘の女神を自分の燃える目に変えて、地上へ送った。女神は、背いた者を襲いつづけた
    # speaker: eg_gamal
    夕方になって、神は人間がかわいそうになった
    # speaker: eg_gamal
    # term: eg_term_beer
    そこで、ビールに赤い土を混ぜて血のように見せ、夜のうちに野原いっぱいにまいた
    # speaker: eg_gamal
    朝になると、女神はそれを飲んで酔っぱらい、おとなしく帰っていった。……人間は、それで助かったんだ
}
# speaker: narrator
{heroine_name}は、手の中の赤いグラスを見下ろした。
# speaker: heroine
# emotion: teasing
……このお茶、人類が助かった色なんだ
# speaker: eg_gamal
だから、うちでは赤いのも売っている
# speaker: heroine
# emotion: smile
じゃあ、女神さまに乾杯
# speaker: narrator
グラスとグラスが当たって、もう一度カンと鳴った。今度は、誰も目を閉じていなかった。
# speaker: eg_gamal
このノートに書いていけ。名前、国、日付。それから、聞こえたか、聞こえなかったか
# speaker: narrator
ガマールはノートの新しいページを開いて、ペンを一本、二人の間に置いた。
# speaker: heroine
「聞こえなかった」って書くのかな。……なんだか、くやしい
* [「バルビッラみたいに、言い訳を書いたら？」 # option: borrow_excuse]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        言い訳って……。わたし、宮廷の詩人じゃないんだけど
        # speaker: heroine
        ……でも、バルビッラさんの言い訳を借りるだけなら、いいかな
    - else:
        # speaker: heroine
        # reaction: heroine,smile,sparkle
        それ、いいね。二千年前の言い訳を、借りちゃおう
    }
* [「もう一度来ようよ。そのとき、鳴るかも」 # option: come_again]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        # emotion: surprised
        もう一度……？　ずいぶん先の約束をするんだね
        # speaker: heroine
        ……じゃあ、そう書いておく。書いておけば、忘れないから
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        ……うん。じゃあ、そう書く
    }
* [ペンを、彼女の前に置き直す # option: her_pen]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        わたしが決めるの？　……今、うまく逃げたでしょ
        # speaker: heroine
        いいよ。二千年前の詩人の言い訳を、借りるから
    - else:
        # speaker: heroine
        # emotion: smile
        ……うん。じゃあ、わたしが決める
    }
-
# speaker: narrator
彼女はペンを取って、名前と、国と、今日の日付を書いた。それから少し考えて、こう書き足した。
# speaker: narrator
# letter: note
聞こえなかった。
# letter: note
メムノンは、黙ってわたしたちを迎えた。
# letter: note
もう一度、ここへ来るように。
# speaker: narrator
ガマールはノートを受け取って、書かれた行を指でたどった。それから、声を立てて笑った。
# speaker: eg_gamal
バルビッラより、うまい。あの詩人は、皇后のために書いた
# speaker: eg_gamal
……こっちは、書いた本人がまた来るんだからな
# speaker: eg_gamal
初めての客には、黙っている。北側のあの人は、そういう人だ
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: teasing
    次に来たときも鳴らなかったら、どうしよっか
    # speaker: heroine
    # emotion: smile
    ……また言い訳を考えよう。二人で。それで、また来ようね
- else:
    # speaker: heroine
    # emotion: smile
    像は鳴らなかったのに、なんだか、約束をひとつしちゃったね
}
# speaker: narrator
二人が道へ戻りかけたとき、後ろで、カン、と澄んだ音がした。
# speaker: narrator
振り返ると、ガマールが、空を見上げたまま、スプーンを一本、指先で回していた。
# speaker: heroine
# reaction: heroine,surprised,interrobang
……今の音は？
# speaker: eg_gamal
さあな。まわりにいた、誰かだろう
# speaker: heroine
# reaction: heroine,teasing_big,music
ガマールさん……！　もしかして、二千年前も、それやってたでしょ
-> END
