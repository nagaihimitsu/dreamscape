INCLUDE modules.ink
-> DONE

::: memory eg_luxor_date_memnon_memory
title: もう一度来るように
description: メムノンの巨像の前で、茶売りのガマールさんのノートに、彼女が書いた。「聞こえなかった。メムノンは、黙ってわたしたちを迎えた。もう一度、ここへ来るように」
:::

// メムノンの巨像のデート。芯：ローマ時代、北の巨像は朝に「鳴いた」。皇后の一行が来た日に黙っていた像に、詩人バルビッラが言い訳の詩を刻んだ。
// {heroine_name}はスプーンでグラスを鳴らして、ストラボンの書いた「まわりにいた誰か」になる。最後に、言い訳を借りてガマールのノートに一行書く。
// 噛み合い1回目：スプーンの「カン」に乗る／見抜く／鳴らし返す。2回目：ノートに何と書くか（どの道でも彼女が書く）。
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
畑の中を抜ける道のわきに、石の巨人が二人、並んで座っていた。どちらも、三千年以上前の王、アメンヘテプ3世の像だという。
# speaker: narrator
荷物を山のように積んだトラックが、すぐそばを通り過ぎた。その高さは、巨人の膝にも届かない。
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
片方の像は、腰から上だけ、色の違う石が何段にも積み重ねてあった。
# speaker: eg_gamal
# unnamed
そう、つぎはぎだ。ローマの人が積み直した
# speaker: narrator
道の向かいの木の下で、日に焼けた老人が、小さな火にやかんをかけていた。椅子の脇に、分厚いノートが一冊置いてある。
# speaker: eg_gamal
# unnamed
お茶にするか。それとも、赤いのか
# speaker: eg_gamal
# unnamed
# local_word: eg_cairo_word_karkade
# term: eg_term_karkade
カルカデ。花のお茶だ。……エジプトでは、結婚式の乾杯もこれでする
# speaker: narrator
老人は二人の顔を順に見て、グラスを二つ、ぴたりと並べた。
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
ガマールだ。ここで茶を売っている。……二千年前なら、北側のあの人の声を聞きに来た客に売っていたところだ
# speaker: heroine
# reaction: heroine,surprised,question
声……？
# speaker: eg_gamal
地震で上半分が崩れてから、あの人は、朝日が当たると鳴くようになったんだ
# speaker: eg_gamal
# term: eg_term_strabo
ストラボンという学者が聞きに来て、何かを打つような音だった、と書いている
# speaker: eg_gamal
ただし、こうも書いた。像から出た音か、まわりにいた誰かがわざと鳴らしたのか、分からない、と
# speaker: heroine
# reaction: heroine,teasing,music
ふふっ。正直な学者さん
# speaker: eg_gamal
# term: eg_term_memnon
ギリシアの人は、あの像を、暁の女神の息子メムノンだと思った。息子が毎朝、母親にあいさつする声だ、とな
# speaker: eg_gamal
像の足を見てくるといい。昔の客は、聞こえたか、聞こえなかったかを、像の足に書いた
# speaker: heroine
# reaction: heroine,surprised,sparkle
……ほんとだ。細かい字がびっしり。二千年前の観光客の書きこみなんだ
# speaker: narrator
戻ってきた彼女に、ガマールは、角のすり切れたカードを見せた。左の足に刻まれた詩を、日本語に書き写したものだ。
# speaker: eg_gamal
# term: eg_term_hadrian
# term: eg_term_balbilla
ローマの皇帝ハドリアヌスの一行が来たときの詩だ。皇后サビナのお供に、バルビッラという詩人がいた
# speaker: eg_gamal
一行が来た一日目、像は黙っていた。それで、詩人は像の足に、こう刻んだ
# speaker: narrator
# letter: card
昨日、メムノンは、黙って皇后を迎えた。
# letter: card
美しいサビナが、もう一度ここへ来るように。
# speaker: heroine
# reaction: heroine,teasing_big,music
言い訳がうまい……！
# speaker: eg_gamal
宮廷の詩人だ。言い訳も仕事のうちだ。……次の朝、像はちゃんと鳴いて、皇后は喜んだそうだ
# speaker: eg_gamal
声を聞いてみるか。決まりは一つ。黙って、目を閉じることだ
# speaker: narrator
# quiet: line
ガマールが目を閉じた。二人も、なんとなく目を閉じた。トラックの音が遠ざかっていく。巨像の膝のあたりで、風が低い音を立てている。
# speaker: narrator
……カン。すぐ近くで、何かを軽く打つような、澄んだ音がした。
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
        えっ……そんなに素直に信じられると、白状しにくいんだけど。……今の、わたし。ほら、スプーン
    - else:
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        でしょ！　像の足に書いとかなきゃ。『聞こえた。隣の人も、そう言った』って。……ふふっ、だめ、顔が笑っちゃう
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
        # speaker: heroine
        # emotion: exasperated
        ちょっと。二人で鳴らしたら、どっちが鳴らしたか、分からなくなるでしょ
    - else:
        # speaker: narrator
        カン、と鳴らし返すと、彼女は口を押さえて、肩を震わせた。
        # speaker: heroine
        # reaction: heroine,teasing_big,music
        共犯だ……。二千年前にも、こういう二人、いたのかな
    }
-
# speaker: narrator
ガマールが、片目だけを開けていた。
# speaker: eg_gamal
……ストラボンが書いた「まわりにいた誰か」が、ここにいた。二千年、探していたぞ。……容疑者、日本から来た。凶器は、スプーン
# speaker: heroine
# emotion: shy
……自首します
# speaker: eg_gamal
# local_word: eg_luxor_word_aywa
アイワ。はいよ、自首は受け付けた
# speaker: heroine
でも、今は本当に鳴らないんですか？
# speaker: eg_gamal
ローマの人が上半分を積み直してから、ずっと黙ったままだ。……直したから、今もああして座っていられるんだがな
# speaker: narrator
ガマールはノートの新しいページを開いて、ペンを一本、二人の間に置いた。
# speaker: eg_gamal
書いていけ。名前、国、日付。それから、聞こえたか、聞こえなかったか
# speaker: heroine
「聞こえなかった」って書くのかな。……なんだか、くやしい
* [「バルビッラみたいに、言い訳を書いたら？」 # option: borrow_excuse]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        言い訳って……。わたし、宮廷の詩人じゃないんだけど。……まあ、借りるだけなら、いいかな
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
        もう一度……？　ずいぶん先の約束だね。……じゃあ、忘れないように書いておく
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
        わたしが決めるの？　……今、うまく逃げたでしょ。いいよ、詩人の言い訳を借りるから
    - else:
        # speaker: heroine
        # emotion: smile
        ……うん。じゃあ、わたしが決める
    }
-
# speaker: narrator
彼女は名前と国と日付を書き、少し考えてから、こう書き足した。
# speaker: narrator
# letter: note
聞こえなかった。
# letter: note
メムノンは、黙ってわたしたちを迎えた。
# letter: note
もう一度、ここへ来るように。
# speaker: eg_gamal
……ははっ。バルビッラより、うまい。あの詩人は皇后のために書いた。……こっちは、書いた本人がまた来るんだからな
{ cond("stage >= 3"):
    # speaker: heroine
    # emotion: teasing
    次に来たときも鳴らなかったら、どうしよっか。……また二人で、言い訳を考えようね
- else:
    # speaker: heroine
    # emotion: smile
    像は鳴らなかったのに、なんだか、約束をひとつしちゃったね
}
# speaker: narrator
二人が道へ戻りかけたとき、後ろで、カン、と澄んだ音がした。振り返ると、ガマールが空を見上げたまま、スプーンを指先で回していた。
# speaker: heroine
# reaction: heroine,surprised,interrobang
……今の音は？
# speaker: eg_gamal
さあな。まわりにいた、誰かだろう
# speaker: heroine
# reaction: heroine,teasing_big,music
ガマールさん……！　もしかして、二千年前も、それやってたでしょ
-> END
