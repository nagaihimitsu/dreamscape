INCLUDE modules.ink
-> DONE

// 王家の谷の場所のファイル（2026-11-29、単位7b）。
// 本筋の前の寄り道（作家エドマンドと、黙っている作業員ハサン）→ 観光案内（掲示に夢の王の墓がない・ツタンカーメン王墓の別の券）
// → 観察 → 本筋（ハサン）。
// 主題「言った言葉と書いた言葉」：カーターのその日の日誌は「Yes, it is wonderful」、有名な「wonderful things」は後の本の文（ルクソール A3-1）。
// 職人の出勤簿には「サソリにひどく刺された」（A3-4）。エドマンドは出勤簿の話に目を輝かせて「それは使える」と書き留める
// （タハリールの推理クイズBの伏線。彼が呪いを信じていないこと・職人の本を書きたいことは、ここでは明かさない。ほのめかすだけ）。
// ツタンカーメンの「呪い」は、ここでは事実で崩さない（崩すのは推理クイズB）。トトメス4世の墓に入る場面は書かない。

// ───── 本筋の前の寄り道（設計 6章 eg_luxor_valley_edmund）。エドマンドに会った印（met eg_edmund）はここでも付く。
// カイロの宿のバーで会っていれば「またお会いしましたな」。ハサンの名前は、エドマンドが先に呼ぶ（名乗る前の呼び名は使わない）。
// 英語の3択に正誤はない。どれでも、ハサンは「谷の中で話す。作家じゃなく、あんたたちに」と言って歩きだす。
=== eg_luxor_valley_edmund ===
# scene: encounter
# title: 呪いの話をしない人
# at: visit luxor_valley_of_kings
# priority: -1
# person: eg_edmund
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
谷の入口の日よけの下で、ツイードの上着の男が、作業着の男に手帳を突きつけていた。この暑さに、上着だ。
{ cond("met eg_edmund"):
    # speaker: eg_edmund
    おお、またお会いしましたな。カイロの宿のバー以来だ。絵はがきの夢の続きを、追ってきたのかね
- else:
    # speaker: eg_edmund
    # cutin: name
    失礼。エドマンド・ヘイル。イギリスで本を書いている。……呪いの本をね
}
# speaker: eg_edmund
ちょうどいい。手を貸してくれたまえ。この人とわたしの間に、入ってほしい
# speaker: narrator
作業着の男は、膝の上の帳面に目を落としたまま、一言も返さない。
# speaker: eg_edmund
ハサン。村で聞いたら、谷の古い話なら彼だと言われた。ところが、呪いのこととなると、このとおり
# speaker: eg_edmund
# term: eg_term_howard_carter
先週が、あの穴の日だった。カーターが、ろうそくで墓をのぞいた日だよ
# speaker: eg_edmund
# em: 呪い
さて、ここからが呪いの話だ。……と、言いたいところなのだがね
# speaker: heroine
# emotion: worried
あの……話したくないなら、無理に聞かなくても
# speaker: eg_edmund
黙っている人ほど、話を持っているものだ。君たちからも、一言
* [職人のことを聞いてみましょう。 # option: workers]
    # speaker: eg_edmund
    職人？　墓を掘った人たちか。……あれは売れんよ。知っているさ
    # speaker: narrator
    ハサンが、初めて帳面から顔を上げた。エドマンドではなく、こちらを見ている。
    # speaker: eg_hasan
    今、職人と言ったな
* [この人は、話したくないんです。 # option: no_talk]
    # speaker: eg_edmund
    話したくない人などいない。話す相手を選んでいるだけだ
    # speaker: heroine
    # emotion: serious
    それなら、選ぶのはハサンさんだと思います
    # speaker: narrator
    帳面の上で、ハサンの鉛筆が止まった。
* [どうして呪いなんですか？ # option: why_curses]
    # speaker: eg_edmund
    呪いは売れる。この谷に来る客の半分は、呪いの話を聞きに来るのだから
    # speaker: eg_hasan
    半分じゃない。ほとんどだ
    # speaker: narrator
    乾いた、短い声だった。ハサンはまた帳面に目を落とした。
    # speaker: eg_hasan
    だから、俺は言わない
-
# speaker: narrator
ハサンは立ち上がり、帳面を脇にはさんだ。
# speaker: eg_hasan
仕事に戻る。……話すなら、谷の中で。作家じゃなく、あんたたちに
# speaker: narrator
それだけ言うと、ハサンは谷の奥へ歩いていった。
# speaker: eg_edmund
聞いたかね。作家じゃなく、だそうだ。では作家は、後ろからついて行くとしよう
# speaker: heroine
# reaction: heroine,exasperated,sweat
……ついて来るんだ
-> END

::: landmark luxor_valley_of_kings
name: 王家の谷
description: ナイルの西岸の乾いた谷。新王国の王たちが、ピラミッドではなく、岩を掘った地下の墓に葬られた。
image_asset: eg_img_luxor_valley_of_kings
battle: eg_luxor_main_valley_of_kings_battle
clues: eg_obs_luxor_valley_of_kings_tombs eg_obs_luxor_valley_of_kings_cliffs eg_obs_luxor_valley_of_kings_entrance eg_clue_luxor_carter_diary
order: guide battle observe
:::

::: clue eg_obs_luxor_valley_of_kings_tombs
landmark: luxor_valley_of_kings
kind: hotspot
title: 谷の底の墓の入口
description: 新王国の第18〜20王朝の王たちが、この乾いた谷の地下の墓に葬られた。墓は60を超え、ほかに未完成のものもある。
:::

::: clue eg_obs_luxor_valley_of_kings_cliffs
landmark: luxor_valley_of_kings
kind: hotspot
title: 人里離れた崖
description: まわりを崖に囲まれた、人里離れた谷。トトメス1世の墓を掘らせた高官イネニは、その仕事を「誰にも見られず、誰にも聞かれず」と記した。
:::

::: clue eg_obs_luxor_valley_of_kings_entrance
landmark: luxor_valley_of_kings
kind: hotspot
title: 谷の入口
description: 谷の入口の券売所には、その日に開いている墓の掲示がある。ふつうの券でいくつかの墓に入れ、特別な墓は別の券が要る。
:::

::: clue eg_clue_luxor_carter_diary
landmark: luxor_valley_of_kings
kind: document
title: その日の日誌の言葉
description: 1922年11月26日、扉の穴をのぞいたカーターは「何か見えるか」と聞かれた。その日の日誌に書いた答えは「ええ、素晴らしい」だけ。よく知られた「ええ、素晴らしいものが」は、後に出した本の文。
:::

::: episode eg_luxor_main_valley_of_kings
kind: episode
landmark: luxor_valley_of_kings
battle: eg_luxor_main_valley_of_kings_battle
title: 言った言葉、書いた言葉
description: ピラミッドのない谷。呪いの本を書く作家と、呪いの話をしない墓の番の男。
clear_title: その日に書いた言葉
clear_description: カーターのその日の日誌は、本の名文より短かった。墓を掘った職人は、サソリに刺されて休んだ。夢を見た王子の墓は、その日は開いていなかった。
:::

// 観光案内。
// 券売所の掲示に、その日は夢を見た王（トトメス4世）の墓の名がない（開いている墓は日ごとの掲示：ルクソール A3 観察3）。
// ツタンカーメン王墓は別の券（2人で EGP 1,400：ルクソール入場料の表）。入るかは選択肢。入ったらフラグ eg_luxor_tut_tomb_entered。
// 墓の中は小話 A3-3（小さな王の小さな墓・絵は玄室の壁だけ・約5,000点・歴史の皮肉）。
// クイズ2（なぜピラミッドでなく谷か）の答え（盗掘）は言わない。峰の形だけを見せる。
=== eg_luxor_valley_of_kings_guide ===
# scene: guide
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
谷は、白かった。草が一本もない。崖も、道も、足もとの砂も、同じ色をしている。
{ cond("episode eg_cairo_main_great_sphinx"):
    # speaker: heroine
    スフィンクスのガイドのダリアさんが言ってた谷だ。夢を見た王さまのお墓も、ここにあるんだよね
- else:
    # speaker: heroine
    ナビールさんが言ってた谷だ。絵はがきの王子さまのお墓も、ここにあるんだよね
}
# speaker: narrator
券売所の横に、その日に開いている墓の名前を書いた掲示があった。
# speaker: narrator
彼女は掲示の前で、名前を指で一つずつたどった。上から下まで。もう一度、上から。
# speaker: heroine
# emotion: worried
# term: eg_term_thutmose_iv
……ない。トトメス4世のお墓。夢を見た、あの王子の
# speaker: heroine
# emotion: worried
今日は、開いてないんだ
# speaker: narrator
鞄の中の絵はがきに、彼女はそっと手を当てた。
# speaker: narrator
# term: eg_term_tutankhamun
掲示のいちばん下に、別の券の墓が書いてあった。ツタンカーメン王の墓。二人で千四百ポンド。
# speaker: heroine
いちばん有名なお墓は、別の券なんだ。……どうする？
* [「ツタンカーメンの墓にも入ろう」 # option: tut_yes]
    # money: -1400
    # set: eg_luxor_tut_tomb_entered
    # speaker: heroine
    # emotion: happy
    いいの？　じゃあ、遠慮しないで入る
    -> tut_tomb
* [「入りたい？」と聞く # option: tut_ask]
    # money: -1400
    # set: eg_luxor_tut_tomb_entered
    # rel: trust +1
    # speaker: heroine
    ……うん、入りたい。高いけど、ここまで来たんだもん
    -> tut_tomb
* [「今日は、ふつうの券の墓だけにしよう」 # option: tut_no]
    # speaker: heroine
    うん。いちばん有名なお墓を、外から見るだけ。……それはそれで、ちょっと贅沢かも
    -> peak

= tut_tomb
# speaker: narrator
ツタンカーメン王の墓は、思っていたより、ずっと小さかった。
# speaker: narrator
短い通路を下りると、すぐに玄室に着く。絵が描かれているのは、この部屋の壁だけだ。
# speaker: narrator
若くして王になり、九年ほどで亡くなった王の墓。この狭さに、五千点ほどの品が詰まっていた。
# speaker: heroine
# emotion: surprised
こんなに小さいお墓の王さまが、いちばん有名なんだ。……大きなお墓の王さまたちより
# speaker: narrator
歴史から消されかけた小さな王が、今は、どの王よりも名を知られている。
-> peak

= peak
# speaker: narrator
谷の上に、ピラミッドのような形の峰が、ひとつそびえていた。
# speaker: heroine
あの山、ピラミッドみたい。……あれも、誰かが作ったのかな
-> END

::: battle eg_luxor_main_valley_of_kings_battle
title: 言った言葉、書いた言葉
description: 呪いの本を書く作家に付きまとわれて、墓の番の男は黙っている。話すなら、作家ではなく二人に、と言う。
landmark: luxor_valley_of_kings
enemy_name: ハサン
enemy_title: 王家の谷の墓の番
enemy_description: 西岸の村の人。毎日、同じ墓の同じ数字を帳面に写す。呪いの話はしない。
quiz: eg_luxor_main_valley_of_kings_quiz
background: eg_bg_luxor_valley_of_kings
portrait: abstract
:::

// ───── 本筋。
// クイズ1：その日の日誌の言葉／2：なぜ谷か（盗掘と「誰にも見られず、誰にも聞かれず」）／3：職人の出勤簿の休みの理由。
// 彼女はクイズ1の後に、日誌と本の違いを自分の言葉で受け取る（「言葉が追いつかなくて」）。
// 頭の # on_done: で、会話の手がかり eg_clue_luxor_carter_diary（推理B・告白のデートで読む）を渡す。
// 終わりに、掲示に名がなかった夢の王の墓の話。ハサン「墓は逃げない。逃げるのは、人の時間だ」。彼女「……じゃあ、どこにあるんだろう」
// （割れた後半の続きは谷にはない。ルクソール神殿のフィナーレへ）。
=== eg_luxor_main_valley_of_kings_battle ===
# scene: battle
# on_done: clue eg_clue_luxor_carter_diary
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
墓の入口の日よけの下で、ハサンがしゃがんでいた。壁に掛けた小さな計器の数字を、帳面に写している。
# speaker: narrator
数字を一つ写すたびに、鉛筆の先をなめる。急ぐ様子は少しもない。
# speaker: eg_edmund
追いついたぞ。さあ、谷の中だ。約束どおり話してもらおう
# speaker: enemy
# cutin: name
約束はしてない。毎日、同じ墓の、同じ数字を写す。それが俺の仕事だ
# speaker: enemy
……あんたたちは、呪いの話をしに来たのか
# speaker: heroine
いいえ。お墓を見に来ました。それと、夢を見た王子さまのお墓を
# speaker: enemy
なら、話す。作家には話さない。作家が勝手に聞くのは、止めない
# speaker: eg_edmund
# reaction: heroine,exasperated,sweat
寛大なことだ
{ cond("flag eg_luxor_tut_tomb_entered"):
    # speaker: enemy
    ツタンカーメンの墓には入ったか。……小さかったろう
    # speaker: heroine
    はい。思ってたより、ずっと
}
# speaker: enemy
# term: eg_term_howard_carter
一九二二年の、十一月二十六日。カーターは、ろうそくで、扉の穴から中をのぞいた
# speaker: enemy
後ろで待っていたカーナーヴォン卿が聞いた。何か見えるか、と
# speaker: eg_edmund
それだ！　あの有名な一言だよ

::: quiz eg_luxor_valley_of_kings_carter_diary
difficulty: medium
question: ハサンが言います。「1922年11月26日、カーターはろうそくの明かりで墓の中をのぞいた。カーナヴォン卿が『何か見えるか』と聞いた」。その日、カーターは日誌にどんな答えを書いたでしょうか？
answer: ええ、すばらしい物が。
answer: まだです。ほこりと割れた石だけです。
answer: ええ、すばらしい。
correct: 3
hint: よく知られた一言と、その日の日誌に書いた言葉が、同じだとは限らない。
right: グリフィス研究所が公開しているカーターの発掘日誌の翻字では、11月26日の答えは「Yes, it is wonderful」です。有名な「Yes, wonderful things」は、カーターが後に出した本『ツタンカーメンの墓』の文でした。日誌には、熱い空気が逃げてろうそくの火が揺れ、目が慣れると不思議で美しい品々が積み重なって見えてきた、とも書かれています。その日に書いた言葉のほうが、短いのです。
wrong: その日の日誌に書かれたのは「Yes, it is wonderful」でした。よく知られた「Yes, wonderful things」は、後に出した本の文です。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: enemy
    そうだ。その日の日誌には、それだけ書いてある
- else:
    # speaker: enemy
    それは、後で出した本の言葉だ。その日の日誌に書いたのは、もっと短い
}
# speaker: narrator
{heroine_name}は、少し考えてから言った。
# speaker: heroine
その日は、それしか言えなかったんだと思う。見たものに、言葉が追いつかなくて
# speaker: eg_edmund
待ちたまえ、今のをもう一度。……追いつかなくて、か
# speaker: narrator
エドマンドが手帳をめくり、慌てて何か書きつける。ハサンは見もしない。
# speaker: enemy
本は、あとから書いた。言葉を足すのは、あとからでもできる
# speaker: narrator
ハサンは鉛筆で、谷の上の峰を指した。
# speaker: enemy
この谷には、ピラミッドがない。ひとつも

::: quiz eg_luxor_valley_of_kings_hidden_tombs
difficulty: easy
question: 「この谷にピラミッドは一つもない」とハサンが言います。この時代の王たちは、なぜピラミッドの下ではなく、人けのない谷に葬られたのでしょうか？
answer: カルナックの神官たちが、川の近くに新しいピラミッドを造ることを許さなかった。
answer: 古いピラミッドが盗みに入られたのを知っていたので、墓を岩の中に隠した。
answer: ここは地面がやわらかく、造るより掘るほうが早かった。
correct: 2
hint: ピラミッドは、遠くからでもよく見える。それは王にとって、いいことばかりだっただろうか。
right: 観光・文化省の解説は、王たちは古いピラミッドが盗掘されたのを知っていたので、人里離れた谷の地下の墓を選んだ、と書いています。トトメス1世の墓を掘らせた高官イネニは「誰にも見られず、誰にも聞かれず」掘ったと記しました。それでも谷の上には、ピラミッドの形をした自然の峰がそびえ、神のしるしと見られていた、と同じ解説は書きます。王たちは、神が作ったピラミッドの下に眠ったのかもしれません。
wrong: 省の解説によれば、王たちは盗掘を知っていて、目立たない谷の地下に墓を隠しました。高官イネニは、墓を「誰にも見られず、誰にも聞かれず」掘ったと書き残しています。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: enemy
    そうだ。誰にも見られず、誰にも聞かれず。墓を掘らせた役人が、そう書き残した
- else:
    # speaker: enemy
    昔のピラミッドが盗まれたのを、王たちは知っていた。だから、隠した。誰にも見られず、誰にも聞かれず
}
# speaker: heroine
でも、上にはあの山がある。……隠れてるのに、目印みたい
# speaker: enemy
神さまの作ったピラミッドだと、昔の人は見た。人の作ったのより、盗まれにくい
{ cond("episode eg_cairo_main_saqqara"):
    # speaker: heroine
    サッカラで、将軍のお墓の話を聞きました。王さまになってから、この谷に新しいお墓を作った人
    # speaker: enemy
    # term: eg_term_horemheb
    ホルエムヘブか。古いのを捨てて、ここへ来た。……みんな、最後はこの谷に来たがった
}
# speaker: enemy
この墓を掘ったのは、近くの村の職人だ。王じゃない。神官でもない

::: quiz eg_luxor_valley_of_kings_scorpion_sting
difficulty: medium
question: 「この墓を掘った男たちは、近くの村に住んでいた」とハサンが言います。3000年以上前の、40人の職人の石の名簿には、彼らの休みの日が記されています。それについて何が書かれているでしょうか？
answer: 休みの理由が書かれている。サソリに刺された、目が悪い、といった日々の暮らしの理由だ。
answer: どの休みの日にも同じ一つの理由が書かれている。墓の呪いへの恐れだ。
answer: 誰が仕事に来たかしか示していない。なぜ誰かが家にいたのかは、一度も書かれていない。
correct: 1
hint: 王の永遠の墓を作ったのも、毎日の暮らしを持つ人たちだった。
right: 大英博物館にある石灰岩のかけら（EA 5634）は、40人の職人の出勤簿です。ラムセス2世の治世39〜40年、前1250年ごろのもので、休んだ日に理由が書き込まれています。「目の病」が2人、「サソリにひどく刺された」が1人。家族の女性の月のものも、何人もの記録に繰り返し出てきます。紹介の記事は「ビールを造っていた」などの理由も挙げています。王の永遠の墓は、ふつうの暮らしを持つ人たちが作りました。
wrong: 出勤簿には、休んだ日の理由が書かれています。サソリにひどく刺された、目の病、家族の事情など、毎日の暮らしの理由です。
:::

# background: eg_bg_luxor_valley_of_kings
{ quiz_correct:
    # speaker: enemy
    サソリに刺された。だから休んだ。三千年前も、同じだ
- else:
    # speaker: enemy
    休んだ理由が書いてある。目の病。サソリにひどく刺された。……三千年前も、同じだ
}
# speaker: narrator
エドマンドの手帳の上で、ペンが勢いよく走りだした。
# speaker: eg_edmund
# em: 使える
ほう。それは使える
# speaker: narrator
ハサンが、初めてエドマンドの方を向いた。
# speaker: enemy
使える、で書くなよ
# speaker: eg_edmund
では、何で書けと？
# speaker: enemy
刺されて、痛かった、で書け
# speaker: narrator
エドマンドのペンが止まった。言い返す言葉を探して、見つからなかったらしい。
# speaker: enemy
子どものころ、谷の入口で、呪いの話をして客を集める大人がいた
# speaker: enemy
墓を掘ったのは、俺の村みたいな村の人間だ。その人たちが作った墓を、呪いの見世物にして、金を取ってた
# speaker: enemy
……俺は、あれが嫌いだった
# speaker: heroine
# emotion: serious
だから、呪いの話はしないんですね。誰が作ったお墓か、知ってるから
# speaker: narrator
ハサンは答えずに、帳面に次の数字を書いた。
# speaker: eg_edmund
……最終章が、まだ書けなくてね。今の話は、預かっておく
# speaker: narrator
エドマンドは手帳を閉じ、上着の内ポケットにしまった。いつもの芝居がかった調子は、そこになかった。
{
- battle_score == 3:
    # speaker: enemy
    三つとも知ってたか。作家より、あんたたちの方が谷を知ってる
- battle_score >= 1:
    # speaker: enemy
    知らなかったことは、覚えて帰れ。それでいい
- else:
    # speaker: enemy
    一つも知らなかったか。……それでいい。知ってると思って来る客より、ずっといい
}
# speaker: heroine
ハサンさん。夢を見た王子さまのお墓、今日は掲示に名前がなかったんです
# speaker: enemy
なら、今日は開いてない。墓は逃げない。逃げるのは、人の時間だ
# speaker: narrator
{heroine_name}は谷の上の峰を見上げ、それから鞄の上から、絵はがきのあたりを押さえた。
# speaker: heroine
# emotion: worried
割れた続きは、谷にはなかったね
# speaker: narrator
# pause: 800
彼女は、少しのあいだ黙っていた。
# speaker: heroine
# emotion: serious
……じゃあ、どこにあるんだろう
-> END
