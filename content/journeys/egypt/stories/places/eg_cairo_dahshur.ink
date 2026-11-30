INCLUDE modules.ink
-> DONE

// ダハシュールの場所のファイル。メンフィスとダハシュールの日帰りツアー（tours/eg_cairo_tour_dahshur.json）の見学の行程 dahshur で開く
// エピソード eg_cairo_main_dahshur（観光地 cairo_dahshur）。訪問の順は 案内 → クイズ → 観察（tourism/catalog.json の order）。
// 相手は運転手兼ガイドのターレク（人物 eg_tarek。クイズの間は相手 enemy）。ツアーの行程の場面は eg_cairo_tour_dahshur.ink。
// 販売で中を分ける所は cond("tour eg_cairo_tour_dahshur by web")（車と運転手だけ。案内は英語のカード）。
// 案内は、クイズの3問の答え（角度を変えた理由・王が次にしたこと・ギザの大ピラミッドの王）を言わない。
// メンフィスでのカード十二番の言い間違いは、クイズの終わりで言いかけてやめるところまで。本人に伝えるかの選択は、
// 見学の後の場面（eg_cairo_tour_dahshur.ink の eg_cairo_tour_dahshur_to_car）。
// 案内とクイズの事実の出典は、クイズ（quizzes/eg_cairo_main_dahshur_quiz.json）と観察（tourism/catalog.json の eg_obs_cairo_dahshur_*）。
// 相乗りの客イルマ（人物 eg_irma。マッドサイエンティスト。設計は eg_cairo_tour_dahshur.ink の頭のコメント）も一緒にいる。
// 案内：イルマが折れ目の下に銅の枠を立てる。角度の資料が一度ずれる（54度・55度）のに苦しむ。「古代人が作ってくれた対照実験」。
//   イルマの言う「力が強すぎたから、王さまが弱めた」は、クイズ1問目の答え（石の重さで不安定）に、先にぶつけておく彼女の言い張り。
// クイズ：問いの合間に、イルマが自分の説で答えを先回りし、ターレクのカードの答えに言い換えで食い下がる。
//   2問目の後、赤いピラミッドが43度で成功したと聞き、自分の枠の角度（ギザ）がどちらでもないことに気づいて黙る。
//   クイズの英文・答え・解説は変えない（彼女の説は、場面の中の言い張りとしてだけ出す）。

// 【観光案内】tourism/catalog.json の cairo_dahshur の guideStoryId がこの knot を指す。
=== eg_cairo_dahshur_guide ===
# scene: guide
# background: eg_bg_cairo_dahshur
# speaker: narrator
車を降りると、風の音しかしなかった。砂の上に、形の変わったピラミッドが一つ立っている。
# speaker: narrator
下の方は急な坂。途中から、角度がふっとゆるくなる。肩をすくめたような形だった。
# speaker: heroine
# reaction: heroine,surprised,question
……途中で、折れてる？
# speaker: eg_tarek
屈折ピラミッド。スネフェル王のピラミッドです
# speaker: narrator
後ろで、銅の棒がからからと鳴った。イルマが白衣の裾を風に取られながら、もう枠を組み立てはじめている。
# speaker: eg_irma
角度は？　下と、上と
# speaker: eg_tarek
下は、資料によって、五十四度とも、五十五度とも。上は、四十三度です
# speaker: eg_irma
一度、ずれてる。……うちの検査室なら、始末書よ
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: eg_tarek
    ……ここからは、カードの二十一番です。どうぞ
    # speaker: narrator
    そう言いながら、ターレクは自分の分の束も、胸の前で握ったままだった。
}
{ cond("episode eg_cairo_main_saqqara"):
    # speaker: heroine
    サッカラの階段のピラミッドと、ぜんぜん違う。段がなくて、坂になってる
    # speaker: eg_tarek
    スネフェル王は、あのサッカラのピラミッドに負けないものを、と考えたそうです
- else:
    # speaker: eg_tarek
    北のサッカラに、もっと古い、階段のピラミッドがあります。スネフェル王は、あれに負けないものを、と考えたそうです
}
# speaker: narrator
近づくと、下の方の表面は、思ったよりなめらかだった。白っぽい石が、まだ多く残っている。
# speaker: eg_tarek
# term: eg_term_casing_stone
外を覆っていた化粧石です。ギザのピラミッドでは、ほとんど剥がされてしまった石
# speaker: eg_tarek
ここは角度が急すぎて、石を盗みに登るのが危なかった。……そう考えられています
# speaker: heroine
# emotion: teasing
困った角度のおかげで、きれいなまま残ったんだ
# speaker: narrator
イルマは折れ目の真下まで歩いていき、組み上げた枠を砂の上に据えた。四角すいの中に、糸で吊った小さな振り子を下げる。
# speaker: eg_irma
一つのピラミッドに、角度が二つ。古代の人が、わたしのために対照実験を用意してくれたの
# speaker: heroine
# reaction: heroine,surprised,sweat
イルマさんのために、ですか
# speaker: eg_irma
四千年以上、待たせたわね
# speaker: narrator
振り子は、風に揺れているだけに見えた。イルマは雲のない空を、片手をかざして見上げた。
# speaker: eg_irma
雷の一本でもあれば、話は早いのに
# speaker: eg_tarek
ダハシュールの空に、雷は……カードにありません
# speaker: narrator
見回すと、ほかの旅行者は数えるほどだった。土産物の呼び込みの声も、ここにはない。
# speaker: heroine
長いあいだ軍の土地で、旅行者は入れなかったんですよね。……人見知りのピラミッドだ
# speaker: eg_tarek
……人見知り
# speaker: narrator
ターレクは、手のひらに束をのせて、カードの余白に何か書き足した。
# speaker: heroine
# emotion: neutral
でも、どうして途中で折れちゃったんだろう。最初から、この形にしたかったのかな
# speaker: eg_irma
決まってるでしょう。下の角度で、力が強すぎたの。だから王さまが、上で弱めた
# speaker: heroine
# emotion: teasing
……それ、カードにありますか？
# speaker: eg_tarek
ありません
-> END

// 【クイズ】battles/catalog.json の eg_cairo_main_dahshur_battle の storyId がこの knot を指す。1本の流れ（-> quiz(n) -> でクイズ）。
// ターレクがカードを読む声で問題を出す（クイズの英文の「the driver says, holding a little card」）。
=== eg_cairo_main_dahshur_battle ===
# scene: battle
# background: eg_bg_cairo_dahshur
# speaker: narrator
ピラミッドの影の端で、ターレクは輪ゴムを外し、カードの束を扇のように広げた。
{ cond("tour eg_cairo_tour_dahshur by web"):
    # speaker: enemy
    問題を出すだけなら、口の分の料金に入りません
    # speaker: heroine
    # emotion: teasing
    それ、どういう計算ですか
    # speaker: enemy
    社長の計算です。……たぶん
- else:
    # speaker: enemy
    ここからは、問題を出しながら案内します。社長のやり方です。自分で考えた答えは、覚えて帰れるから
}
# speaker: narrator
一枚を抜いて、背筋を伸ばす。読む声になった。
# speaker: enemy
カード二十一番
# speaker: eg_irma
答えは、力の出すぎ
# speaker: enemy
……まだ、問題を読んでいません
-> quiz(1) ->
# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: enemy
    そうです。急な坂のまま積み続けていたら、崩れていたかもしれない
- else:
    # speaker: enemy
    急な坂のまま積むと、石の重さで危うくなった。それで途中から、ゆるい角度に変えた、と言われています
}
# speaker: eg_irma
石の重さで、危うくなった。……力が重さとして出た、と言い換えられるわね
# speaker: enemy
言い換えないでください。カードの字が、変わってしまう
# speaker: enemy
ほかの説もあります。王の命が残り少なくて、急いだのだ、という説も。カードには、いちばん多い説を書きました
# speaker: heroine
# emotion: teasing
じゃあ、あの肩のところで、「ここまでにしとこう」って言ったんだ
# speaker: enemy
……その説は、聞いたことがありません。カード二十二番
# speaker: narrator
ターレクがカードを読むより先に、{heroine_name}が手を挙げた。
# speaker: heroine
# emotion: teasing
当ててみます。王さまは怒って、こんなの壊せ、って言った。わたしなら、折れたのなんて恥ずかしくて、すぐ消しちゃう
# speaker: enemy
……カードを、読んでもいいですか
-> quiz(2) ->
# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: enemy
    はい。王は、満足しなかった
- else:
    # speaker: enemy
    王は、満足しませんでした。でも、壊しもしなかった
}
# speaker: narrator
ターレクが北を指さした。砂の向こうに、赤みがかった、低く広いピラミッドが見える。
# speaker: enemy
赤いピラミッドです。初めから、こちらの上の部分と同じ、ゆるい角度で積んだ
# speaker: enemy
面がまっすぐなピラミッドが初めてうまくいったのは、あちらだと言われています
# speaker: narrator
{heroine_name}は、二つのピラミッドを見比べていた。折れた方と、まっすぐな方。予想は、外れていた。
# speaker: heroine
折れた方を壊さないで、すぐ近くで、もう一回やったんだ
# speaker: eg_irma
四十三度で、うまくいった……？
# speaker: narrator
イルマは、砂の上に立てた自分の枠を振り返った。ギザの角度。屈折ピラミッドの下の角度でも、上の角度でも、赤いピラミッドの角度でもない。
# speaker: eg_irma
……どれでもないわね、わたしのは
# speaker: narrator
それきり、彼女は振り子の糸をつまんで、黙った。
# speaker: narrator
ターレクは、何も答えなかった。親指が、束の真ん中のあたりで止まっている。
# speaker: enemy
……最後の問題です。カード二十三番
-> quiz(3) ->
# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: enemy
    そうです。息子のクフ王。ギザの、いちばん大きなピラミッドの王です
- else:
    # speaker: enemy
    息子のクフ王です。父が三度試したことの先に、ギザの大ピラミッドがある
}
# speaker: heroine
# reaction: heroine,surprised,exclamation
ギザのピラミッドって、いきなりあの形でできたんじゃないんだ。お父さんの、折れたのと赤いのが、先にあって
# speaker: enemy
社長は、ここをこう言います。ギザは清書で、ダハシュールは下書きだ、と
# speaker: heroine
# emotion: smile
わたし、下書きを見るの、好きです。どこで迷ったか、分かるから
# speaker: narrator
ターレクは、少し驚いた顔をした。それから、カードの束に目を落とした。
# speaker: enemy
社長は、カードを持たないガイドです。三十年、口だけで案内して、三十年、言い間違えてきた
# speaker: enemy
わたしは、社長の言い間違いを全部聞いてから、三十七枚、書きました。……それでも
# speaker: narrator
そこで、言葉が切れた。ターレクは束に輪ゴムを掛け直し、上着の胸に押しこんだ。
# speaker: enemy
……問題は、ここまでです。少し、歩いてきてください。車で待っています
-> END
