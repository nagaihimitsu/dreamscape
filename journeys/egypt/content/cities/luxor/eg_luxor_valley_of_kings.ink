INCLUDE modules.ink
-> DONE

// 王家の谷の場所のファイル（2026-11-29、単位7b。2026-12-07、作り直し「上り舟と下り舟」の段2で手直し）。
// 本筋の前の寄り道（歩いてきた収集家ラシードと、黙っている墓の番ハサン）→ 観光案内（その日の掲示・ツタンカーメン王墓の別の券）
// → 本筋（ハサン）→ 観察。
// 主題「言った言葉と書いた言葉」：カーターのその日の日誌は「Yes, it is wonderful」、有名な「wonderful things」は後の本の文（ルクソール A3-1）。
// 職人の出勤簿には「サソリにひどく刺された」（A3-4）。ラシードは、名前の残らない職人の手に敬意を払う人（設計 4章）。
// 彼の「ナビーラの工房の舟を直していたのは、若い弟子だった。名は聞きもしなかった」は、サイード（元の弟子）の前触れ。名は出さない。
// 終わりに、最初の一段を見つけたのは水運びの少年だった、という話（調査 02 M2。言い伝えとして、本当かは分からないと言う）。
// ツタンカーメンの「呪い」は、ここでは事実で崩さない（崩すのはタハリールの推理クイズB）。

// ───── 本筋の前の寄り道（SCENE_PLAN 7章 eg_luxor_valley_rashid）。
// タクシー代を惜しんだラシードが、渡し船と徒歩で汗だくで着く（調査 交通 B5：宿から谷まで渡しを含めて歩いて約94分、
// タクシーは片道 EGP 200。どちらもゲーム用の推定。出典は scenes/catalog.json）。日よけの下のハサンの隣に座りこんでいる。
// 3択に正誤はない。どれでも、ハサンは「話すなら、谷の中で」と言って歩きだす。ラシードは「先に行きなさい」と日よけに残り、
// 案内（二人だけ）の後、本筋の頭で「……追いついた」と来る。ハサンは名のるまで `# unnamed`（呼び名は luxor.ink の call）。
=== eg_luxor_valley_rashid ===
# scene
# title: 足は、ただだ
# at: scene eg_luxor_main_valley_of_kings_battle
# priority: -1
# person: eg_rashid
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
# photo: eg_album_l040 # photo_caption: 膝まで白い埃
谷の入口の日よけの下に、白い口ひげの老人が座りこんでいた。ハンカチで額を押さえている。
# speaker: narrator
靴は、膝の高さまで白い埃をかぶっていた。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_luxor_valley_rashid_001
ラシードさん！
# speaker: eg_rashid
……ああ。君たちか
# speaker: narrator
ラシードの隣では、作業着の男が、膝の上の記録簿に何か書いていた。ラシードの汗にも、こちらの声にも、目を上げない。
# speaker: heroine
# emotion: worried
# voice: eg_luxor_valley_rashid_002
大丈夫ですか。汗、すごいです
# speaker: eg_rashid
宿から渡し船で西の岸へ渡って、そこから、歩いてきた
# speaker: heroine
# voice: eg_luxor_valley_rashid_003
歩いて……ここまで？
# speaker: eg_rashid
タクシーは、片道二百ポンドだそうだ。わたしの足は、ただだ
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_valley_rashid_004
# photo: eg_album_l041 # photo_caption: 汗も、ただですね
汗も、ただですね
# speaker: eg_rashid
汗も、ただだ。……王の墓を見に来たのではない。墓を掘った手を、見に来た
# speaker: heroine
# voice: eg_luxor_valley_rashid_005
手？
# speaker: eg_rashid
王の名は、壁にいくらでも残っている。掘った者の名は、残らない。手仕事というのは、たいてい、そういうものだ
# speaker: eg_rashid
この人に、掘った者たちの話を聞こうとした。谷のことなら彼だ、と村で言われた。……ところが、さっきから、このとおりだ
# speaker: narrator
# photo: eg_album_l042 # photo_caption: 鉛筆の先をなめる男
作業着の男は、記録簿に数字を一つ書いて、鉛筆の先をなめた。
* [「お仕事中に、ごめんなさい」 # option: sorry]
    # speaker: heroine
    # emotion: worried
    # voice: eg_luxor_valley_rashid_006
    ごめんなさい。お仕事の途中ですよね
    # speaker: eg_hasan
    # unnamed
    ……邪魔じゃない。数字を写してるだけだ。毎日、同じ墓の、同じ数字を
    # speaker: narrator
    # photo: eg_album_l043 # photo_caption: 黙っていた男が、動く
    男が、初めて記録簿から顔を上げた。ラシードではなく、こちらを見ている。
* [「墓を掘った人たちのこと、知りたいです」 # option: workers]
    # speaker: narrator
    # photo: eg_album_l043 # photo_caption: 黙っていた男が、動く
    作業着の男の鉛筆が止まった。
    # speaker: eg_hasan
    # unnamed
    今、掘った人たち、と言ったな
    # speaker: eg_rashid
    わたしも、同じことを言った
    # speaker: eg_hasan
    # unnamed
    あんたは、汗をかきながら言った。聞こえなかった
* [「呪いの話は、しないんですか」 # option: curses]
    # speaker: eg_hasan
    # unnamed
    しない
    # speaker: narrator
    # photo: eg_album_l043 # photo_caption: 黙っていた男が、動く
    乾いた、短い声だった。
    # speaker: eg_hasan
    # unnamed
    この谷に来る客は、ほとんどが呪いの話を聞きに来る。……だから、俺は言わない
    # speaker: eg_rashid
    わたしは、一度も呪いのことなど聞いていない
    # speaker: eg_hasan
    # unnamed
    知ってる。だから、追い返さなかった
-
# speaker: narrator
作業着の男は立ち上がり、記録簿を脇にはさんだ。
# speaker: eg_hasan
# cutin: name
ハサン。墓の番だ。仕事に戻る。……話すなら、谷の中で
# speaker: narrator
# photo: eg_album_l044 # photo_caption: 話すなら、谷の中で
それだけ言うと、ハサンは谷の奥へ歩いていった。
# speaker: eg_rashid
聞いたかね。谷の中で、だそうだ
# speaker: narrator
# photo: eg_album_l045 # photo_caption: 膝と値段の相談
ラシードは膝に手をついて、ゆっくり立ち上がった。
# speaker: eg_rashid
膝が、値上げを言いだしている。……聞かなかったことにする
# speaker: heroine
# emotion: smile
# voice: eg_luxor_valley_rashid_007
ゆっくり行きましょう。お墓は、逃げないから
# speaker: eg_rashid
先に行きなさい。わたしは、膝と値段の相談をしてから行く
-> END

::: observation luxor_valley_of_kings
name: 王家の谷
description: ナイルの西岸の乾いた谷。新王国の王たちが、ピラミッドではなく、岩を掘った地下の墓に葬られた。
image_asset: eg_img_luxor_valley_of_kings
clues: eg_obs_luxor_valley_of_kings_tombs eg_obs_luxor_valley_of_kings_cliffs eg_obs_luxor_valley_of_kings_entrance eg_clue_luxor_carter_diary
:::

::: clue eg_obs_luxor_valley_of_kings_tombs
observation: luxor_valley_of_kings
kind: hotspot
title: 谷の底の墓の入口
description: 新王国の第18〜20王朝の王たちが、この乾いた谷の地下の墓に葬られた。墓は60を超え、ほかに未完成のものもある。
:::

::: clue eg_obs_luxor_valley_of_kings_cliffs
observation: luxor_valley_of_kings
kind: hotspot
title: 人里離れた崖
description: まわりを崖に囲まれた、人里離れた谷。トトメス1世の墓を掘らせた高官イネニは、その仕事を「誰にも見られず、誰にも聞かれず」と記した。
:::

::: clue eg_obs_luxor_valley_of_kings_entrance
observation: luxor_valley_of_kings
kind: hotspot
title: 谷の入口
description: 谷の入口の券売所には、その日に開いている墓の掲示がある。ふつうの券でいくつかの墓に入れ、特別な墓は別の券が要る。
:::

::: clue eg_clue_luxor_carter_diary
observation: luxor_valley_of_kings
kind: document
title: その日の日誌の言葉
description: 1922年11月26日、扉の穴をのぞいたカーターは「何か見えるか」と聞かれた。その日の日誌に書いた答えは「ええ、素晴らしい」だけ。よく知られた「ええ、素晴らしいものが」は、後に出した本の文。
:::

// 観光案内。
// 券売所の掲示（開いている墓は日ごとの掲示：ルクソール A3 観察3）。
// ツタンカーメン王墓は別の券（2人で EGP 1,400：ルクソール入場料の表）。入るかは選択肢。入ったらフラグ eg_luxor_tut_tomb_entered。
// 墓の中は小話 A3-3（小さな王の小さな墓・絵は玄室の壁だけ・約5,000点・歴史の皮肉）。
// クイズ2（なぜピラミッドでなく谷か）の答え（盗掘）は言わない。峰の形だけを見せる。
=== eg_luxor_valley_of_kings_guide ===
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
# photo: eg_album_l046 # photo_caption: 白い谷
谷は、白かった。草が一本もない。崖も、道も、足もとの砂も、同じ色をしている。
# speaker: heroine
# voice: eg_luxor_valley_of_kings_guide_011
王さまたちの谷。ピラミッドじゃなくて、岩の中のお墓なんだって
# speaker: narrator
券売所の横に、その日に開いている墓の名前を書いた掲示があった。
# speaker: narrator
# photo: eg_album_l047 # photo_caption: お墓にも、お休みの日
彼女は掲示の前で、名前を指で一つずつたどった。上から下まで。もう一度、上から。
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_valley_of_kings_guide_012
開いてるお墓、毎日ちがうんだ。……お墓にも、お休みの日があるんだね
# speaker: narrator
# term: eg_term_tutankhamun
掲示のいちばん下に、別の券の墓が書いてあった。ツタンカーメン王の墓。二人で千四百ポンド。
# speaker: heroine
# voice: eg_luxor_valley_of_kings_guide_005
いちばん有名なお墓は、別の券なんだ。……どうする？
* [「ツタンカーメンの墓にも入ろう」 # option: tut_yes]
    # money: -1400
    # set: eg_luxor_tut_tomb_entered
    # speaker: heroine
    # emotion: happy
    # voice: eg_luxor_valley_of_kings_guide_006
    いいの？　じゃあ、遠慮しないで入る
    -> tut_tomb
* [「入りたい？」と聞く # option: tut_ask]
    # money: -1400
    # set: eg_luxor_tut_tomb_entered
    # rel: trust +1
    # speaker: heroine
    # voice: eg_luxor_valley_of_kings_guide_007
    ……うん、入りたい。高いけど、ここまで来たんだもん
    -> tut_tomb
* [「今日は、ふつうの券の墓だけにしよう」 # option: tut_no]
    # speaker: heroine
    # voice: eg_luxor_valley_of_kings_guide_008
    うん。いちばん有名なお墓を、外から見るだけ。……それはそれで、ちょっと贅沢かも
    -> peak

= tut_tomb
# speaker: narrator
ツタンカーメン王の墓は、思っていたより、ずっと小さかった。
# speaker: narrator
# photo: eg_album_l048 # photo_caption: 小さな王の小さな墓
短い通路を下りると、すぐに玄室に着く。絵が描かれているのは、この部屋の壁だけだ。
# speaker: narrator
若くして王になり、九年ほどで亡くなった王の墓。この狭さに、五千点ほどの品が詰まっていた。
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_valley_of_kings_guide_009
こんなに小さいお墓の王さまが、いちばん有名なんだ。……大きなお墓の王さまたちより
# speaker: narrator
歴史から消されかけた小さな王が、今は、どの王よりも名を知られている。
-> peak

= peak
# speaker: narrator
# photo: eg_album_l049 # photo_caption: 谷の上の峰
谷の上に、ピラミッドのような形の峰が、ひとつそびえていた。
# speaker: heroine
# voice: eg_luxor_valley_of_kings_guide_010
あの山、ピラミッドみたい。……あれも、誰かが作ったのかな
->->

// ───── 本筋。
// クイズ1：その日の日誌の言葉／2：なぜ谷か（盗掘と「誰にも見られず、誰にも聞かれず」）／3：職人の出勤簿の休みの理由。
// 彼女はクイズ1の後に、日誌と本の違いを自分の言葉で受け取る（「言葉が追いつかなくて」）。
// 頭の # on_done: で、会話の手がかり eg_clue_luxor_carter_diary を渡す。
// ラシードがそばで聞いている（古い稿のエドマンドの役）。出勤簿の後に、彼が工房の舟を直していた若い弟子の話をする（サイードの前触れ）。
// 終わりに、最初の一段を見つけた水運びの少年の話（言い伝え）。彼女が、自分の舟を彫った人と直した人を思う。
=== eg_luxor_main_valley_of_kings_battle ===
# scene
# title: 言った言葉、書いた言葉
# on_done: count luxor_stories
# on_done: clue eg_clue_luxor_carter_diary
# person: eg_hasan
# observe: luxor_valley_of_kings
-> eg_luxor_valley_of_kings_guide ->
# background: eg_bg_luxor_valley_of_kings
# speaker: narrator
# photo: eg_album_l050 # photo_caption: 同じ墓の、同じ数字
墓の入口の日よけの下で、ハサンがしゃがんでいた。壁に掛けた小さな計器の数字を、記録簿に写している。
# speaker: narrator
数字を一つ写すたびに、鉛筆の先をなめる。急ぐ様子は少しもない。
# speaker: eg_rashid
……追いついた。谷の中だ。話してもらおう
# speaker: eg_hasan
# introduce: eg_hasan
約束はしてない。毎日、同じ墓の、同じ数字を写す。それが俺の仕事だ
# speaker: eg_hasan
……あんたたちは、呪いの話をしに来たのか
# speaker: heroine
# voice: eg_luxor_main_valley_of_kings_battle_010
いいえ。お墓を見に来ました。……掘った人たちのお話も
# speaker: eg_hasan
なら、話す。そこの汗だくの人が勝手に聞くのは、止めない
# speaker: eg_rashid
寛大なことだ
{ cond("flag eg_luxor_tut_tomb_entered"):
    # speaker: eg_hasan
    ツタンカーメンの墓には入ったか。……小さかったろう
    # speaker: heroine
    # voice: eg_luxor_main_valley_of_kings_battle_002
    はい。思ってたより、ずっと
}
# speaker: eg_hasan
# term: eg_term_howard_carter
一九二二年の、十一月二十六日。カーターは、ろうそくで、扉の穴から中をのぞいた
# speaker: eg_hasan
後ろで待っていたカーナーヴォン卿が聞いた。何か見えるか、と
# speaker: eg_rashid
よく知られた答えがあったな。素晴らしいものが、だったか

::: quiz eg_luxor_valley_of_kings_carter_diary
difficulty: medium
question: ハサンが言います。「1922年11月26日、カーターはろうそくの明かりで墓の中をのぞいた。カーナーヴォン卿が『何か見えるか』と聞いた」。その日、カーターは日誌にどんな答えを書いたでしょうか？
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
    # speaker: eg_hasan
    そうだ。その日の日誌には、それだけ書いてある
- else:
    # speaker: eg_hasan
    それは、後で出した本の言葉だ。その日の日誌に書いたのは、もっと短い
}
# speaker: narrator
{heroine_name}は、少し考えてから言った。
# speaker: heroine
# voice: eg_luxor_main_valley_of_kings_battle_003
# photo: eg_album_l051 # photo_caption: 言葉が追いつかなくて
その日は、それしか言えなかったんだと思う。見たものに、言葉が追いつかなくて
# speaker: eg_rashid
言葉が、追いつかない。……値段が追いつかない品なら、わたしも何度か見た。そういうときは、黙って財布をしまう
# speaker: eg_hasan
本は、あとから書いた。言葉を足すのは、あとからでもできる
# speaker: narrator
ハサンは鉛筆で、谷の上の峰を指した。
# speaker: eg_hasan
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
    # speaker: eg_hasan
    そうだ。誰にも見られず、誰にも聞かれず。墓を掘らせた役人が、そう書き残した
- else:
    # speaker: eg_hasan
    昔のピラミッドが盗まれたのを、王たちは知っていた。だから、隠した。誰にも見られず、誰にも聞かれず
}
# speaker: heroine
# voice: eg_luxor_main_valley_of_kings_battle_004
# photo: eg_album_l052 # photo_caption: 隠れてるのに、目印
でも、上にはあの山がある。……隠れてるのに、目印みたい
# speaker: eg_hasan
神さまの作ったピラミッドだと、昔の人は見た。人の作ったのより、盗まれにくい
{ cond("done eg_cairo_main_saqqara_battle"):
    # speaker: heroine
    # voice: eg_luxor_main_valley_of_kings_battle_005
    サッカラで、将軍のお墓の話を聞きました。王さまになってから、この谷に新しいお墓を作った人
    # speaker: eg_hasan
    # term: eg_term_horemheb
    ホルエムヘブか。古いのを捨てて、ここへ来た。……みんな、最後はこの谷に来たがった
}
# speaker: eg_hasan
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
    # speaker: eg_hasan
    サソリに刺された。だから休んだ。三千年前も、同じだ
- else:
    # speaker: eg_hasan
    休んだ理由が書いてある。目の病。サソリにひどく刺された。……三千年前も、同じだ
}
# speaker: eg_rashid
サソリに刺されて、休んだ。……それでも、墓は仕上がった
# speaker: eg_rashid
その男の名は、残っているのか
# speaker: eg_hasan
名簿には、ある。墓の壁には、ない
# speaker: eg_rashid
そういうものだ
# speaker: narrator
# photo: eg_album_l053 # photo_caption: 傘の先で、砂を一度
ラシードは、杖がわりの傘の先で、足もとの砂を一度だけつついた。
# speaker: eg_rashid
ナビーラの工房の舟も、彫ったのは亭主だった。だが、傷んだのを直していたのは、若い弟子だ
# speaker: eg_rashid
……その弟子の名を、わたしは四十年、聞きもしなかった
# speaker: heroine
# emotion: surprised
# voice: eg_luxor_main_valley_of_kings_battle_011
弟子さんが、いたんですか
# speaker: eg_rashid
いた。口数の少ない若いのが。亭主が死んでからは、見なくなった
# speaker: eg_hasan
子どものころ、谷の入口で、呪いの話をして客を集める大人がいた
# speaker: eg_hasan
墓を掘ったのは、俺の村みたいな村の人間だ。その人たちが作った墓を、呪いの見世物にして、金を取ってた
# speaker: eg_hasan
……俺は、あれが嫌いだった
# speaker: heroine
# emotion: serious
# voice: eg_luxor_main_valley_of_kings_battle_006
だから、呪いの話はしないんですね。誰が作ったお墓か、知ってるから
# speaker: narrator
# photo: eg_album_l054 # photo_caption: 呪いの話をしない人
ハサンは答えずに、記録簿に次の数字を書いた。
# speaker: eg_rashid
……今の話には、値段がつけられない。黙って、聞いておく
{
- quiz_score == 3:
    # speaker: eg_hasan
    三つとも知ってたか。歩いてきた人より、あんたたちの方が谷を知ってる
- quiz_score >= 1:
    # speaker: eg_hasan
    知らなかったことは、覚えて帰れ。それでいい
- else:
    # speaker: eg_hasan
    一つも知らなかったか。……それでいい。知ってると思って来る客より、ずっといい
}
# speaker: heroine
# voice: eg_luxor_main_valley_of_kings_battle_012
ハサンさん。ツタンカーメンのお墓って、最初は、どうやって見つかったんですか
# speaker: eg_hasan
最初の一段は、砂の下から出た。カーターの記録では、作業員が見つけた、とある
# speaker: eg_hasan
……水を運んでいた子どもが、決められた所の外で砂を掘っていて見つけた、という話もある。本当かは、分からない
# speaker: heroine
# emotion: serious
# voice: eg_luxor_main_valley_of_kings_battle_013
名前の残らない誰かが、いちばん最初の一段を
# speaker: eg_rashid
そういう話は、たいてい、本当だ。値札がついていないからな
# speaker: narrator
# photo: eg_album_l055 # photo_caption: 峰を見上げ、舟を押さえる
{heroine_name}は谷の上の峰を見上げ、それから、胸のバッグの上から、舟を押さえた。
# speaker: heroine
# emotion: serious
# voice: eg_luxor_main_valley_of_kings_battle_014
わたしの舟も、誰かが彫って、誰かが直したんだよね。……その人の名前、どこかに残ってるのかな
-> observe ->
-> END
