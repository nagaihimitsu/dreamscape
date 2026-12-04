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

::: landmark cairo_dahshur
name: ダハシュールの屈折ピラミッド
description: 砂の台地に立つ、途中で角度の変わったピラミッド。日帰りツアーの運転手兼ガイドが、番号を振ったカードの束を広げる。
image_asset: eg_img_cairo_dahshur
battle: eg_cairo_main_dahshur_battle
clues: eg_obs_cairo_dahshur_bend eg_obs_cairo_dahshur_casing
order: guide battle observe
:::

::: clue eg_obs_cairo_dahshur_bend
landmark: cairo_dahshur
kind: hotspot
title: 折れ目
description: 斜面の途中で、角度がゆるくなる。下は急な角度で積み始め、上は43度。石の重さで不安定になったため、と観光・考古省は書く。王の死が近く急いだ、などのほかの説もある。サッカラの階段ピラミッドと競おうとした王の、ダハシュールでの試み。
:::

::: clue eg_obs_cairo_dahshur_casing
landmark: cairo_dahshur
kind: hotspot
title: 残った化粧石
description: 下の方の面は、磨いた石灰岩の化粧石が多く残って、なめらかに見える。ほかのピラミッドではほとんど剥がされた石。いちばん急な古典的なピラミッドなので、石を盗みに登るのが危なすぎた、と考えられている。
:::

::: episode eg_cairo_main_dahshur
kind: episode
landmark: cairo_dahshur
battle: eg_cairo_main_dahshur_battle
title: 途中で角度を変えた王
description: 日帰りツアーの車で、ダハシュールの屈折ピラミッドへ。運転手兼ガイドのターレクが、番号を振ったカードで問題を出す。
clear_title: 下書きのピラミッド
clear_description: 折れたピラミッドは、壊されずに残った。王はすぐ近くで造り直し、その先に、息子のギザの大ピラミッドがある。ターレクは、カードの十二番のところで、何度も指を止めていた。
:::

// 【観光案内】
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
-> END

::: battle eg_cairo_main_dahshur_battle
title: 途中で角度を変えた王
description: ダハシュールの屈折ピラミッドの前で、運転手兼ガイドのターレクが、カードの束を扇のように広げる。読む声になると、問題が始まる。
landmark: cairo_dahshur
enemy_name: ターレク
enemy_title: 運転手兼ガイド
enemy_description: 社長の会社で、初めて一人で客を案内する運転手兼ガイド。番号を振った説明のカードを三十七枚持ち、カードを読む声と素の声がはっきり違う。
quiz: eg_cairo_main_dahshur_quiz
background: eg_bg_cairo_dahshur
portrait: abstract
:::

// 【クイズ】1本の流れ（「::: quiz」の欄でクイズ）。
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

::: quiz eg_cairo_dahshur_bent_angle
difficulty: easy
question: 「途中の高さで折れたように見えるでしょう」と、運転手は小さなカードを手に言います。造った人たちは、なぜ角度を変えたのでしょう？
answer: 王が、てっぺんを自分の好きな星に向けたかった。
answer: 急な下の部分が不安定に見えたので、上をなだらかにした。
answer: 新しい王が位に就き、上の部分を別の形にするよう命じた。
correct: 2
hint: 下の部分は急で、上の部分はなだらか。急なまま石を積み続けたら、どうなりそうだった？
right: 屈折ピラミッドは、急な角度（約54〜55度）で積み始めましたが、途中で上を43度の緩い角度に変えました。エジプト観光・考古省の案内は、石の重さで不安定になったため、と書いています。急な角度のまま積むと崩れそうになったので、上を緩めた、という見方です（理由にはほかの説もあります）。
wrong: 途中で折れたような形は、飾りでも、王の命令の変わり目でもありません。急な角度で積み始めたものの、石の重さで不安定になったため、上を緩い角度に変えたと考えられています。
:::

# background: eg_bg_cairo_dahshur
{ quiz_correct:
    # speaker: enemy
    そうです。急な坂のまま積み続けていたら、崩れていたかもしれない
- else:
    # speaker: enemy
    急な坂のまま積むと、石の重さで危うくなった。それで途中から、ゆるい角度に変えた、と言われています
}
# speaker: enemy
ほかの説もあります。王の命が残り少なくて、急いだのだ、という説も。カードには、いちばん多い説を書きました
# speaker: heroine
# emotion: teasing
じゃあ、あの肩のところで、「ここまでにしとこう」って言ったんだ
# speaker: enemy
……その説は、聞いたことがありません。カード二十二番

::: quiz eg_cairo_dahshur_red_pyramid
difficulty: medium
question: 「王は、この折れたピラミッドに満足したでしょうか？」と、運転手はカードを読みながら尋ねます。王は次に何をしたのでしょう？
answer: それを取り壊させ、石を新しい宮殿に使った。
answer: ピラミッドを造るのをやめ、代わりに神殿を建てた。
answer: 近くにもう一つのピラミッドを、最初からなだらかに造らせた。
correct: 3
hint: 王は、折れたピラミッドを壊さなかった。でも、それで満足したわけでもない。北を見て。
right: 王スネフェルは満足せず、1kmほど北に、もう一つのピラミッドを造らせました。それが「赤いピラミッド」で、屈折ピラミッドの上の部分と同じ43度の緩い角度で、初めから積まれています。なめらかな面のピラミッドが初めてうまくいったのは、ここでした。折れたピラミッドは壊されず、そのまま残りました。
wrong: 王は折れたピラミッドを壊したのでも、そのまま満足したのでもありません。すぐ北に、初めから緩い角度の「赤いピラミッド」を造らせました。なめらかな面のピラミッドが初めてうまくいったのは、そちらです。
:::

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
{heroine_name}は、二つのピラミッドを見比べていた。折れた方と、まっすぐな方。
# speaker: heroine
折れた方を壊さないで、すぐ近くで、もう一回やったんだ
# speaker: narrator
ターレクは、何も答えなかった。親指が、束の真ん中のあたりで止まっている。
# speaker: enemy
……最後の問題です。カード二十三番

::: quiz eg_cairo_dahshur_son_khufu
difficulty: medium
question: 「この王は、完全なピラミッドを造ろうと三度試みました」と運転手は言います。ついにギザの大ピラミッドを造ったのは誰でしょう？
answer: 彼自身の息子クフ。父の試みから学んだ。
answer: これらのピラミッドを夢で見た、外国の王。
answer: 王家が絶えてずっと後の、働き手たち自身。
correct: 1
hint: この王は、形を変えながらピラミッドを三つ造った。その試しの先に、ギザのいちばん大きなピラミッドがある。
right: スネフェルは長い治世の間に三つのピラミッドを造り、どれも前の失敗から学んで形を変えました。その試しの先で、完成した形にたどり着いたのは、息子のクフ（ケオプス）。ギザの大ピラミッドを造らせた王です。折れたピラミッドは、ギザのなめらかなピラミッドへの道の途中に立っています。
wrong: ギザの大ピラミッドを造らせたのは、スネフェルの息子クフ（ケオプス）でした。父が形を変えながら三つのピラミッドで試したことの先に、息子の大ピラミッドがあります。
:::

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
