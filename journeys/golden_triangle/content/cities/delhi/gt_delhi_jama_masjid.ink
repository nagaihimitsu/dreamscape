INCLUDE modules.ink
-> DONE

// ジャーマー・マスジドの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark delhi_jama_masjid
name: ジャーマー・マスジド
description: 長い階段の上の大モスク。階段を下りた路地から、香油の匂いが流れてくる。
image_asset: gt_img_delhi_jama_masjid
battle: gt_delhi_main_jama_masjid_battle
observation: false
clues:
:::

::: episode gt_delhi_main_jama_masjid
kind: episode
landmark: delhi_jama_masjid
battle: gt_delhi_main_jama_masjid_battle
title: 雨の匂い一瓶
description: ジャーマー・マスジドの下の路地で、香油屋の存続を懸けた賭けの客にされる。
clear_title: 賭けではなく、欲しいから
clear_description: 雨の匂いの小瓶を、定価で買った。店の行方は賭けではなく、遠くの息子との電話で決まる。
:::

// 観光案内。
=== gt_delhi_jama_masjid_guide ===
# scene: guide
# background: gt_bg_delhi_jama_masjid
# speaker: narrator
# term: gt_term_mosque_robe
ジャーマー・マスジドの門の前で、靴を脱いで預ける。{heroine_name}は門の係から薄い上着を借りて羽織り、袖の長さを確かめた。
# speaker: heroine
# reaction: heroine,smile,question
# voice: gt_delhi_jama_masjid_guide_001
# photo: gt_album_d032 # photo_caption: 借りた上着「似合ってる？」
似合ってる？　……あ、そういう場所じゃないね。ちゃんと見てきます
# speaker: narrator
裸足の足の裏に、日差しを吸った石の温度が伝わる。広い中庭の向こうで、赤と白の塔が空へ伸びていた。
# speaker: narrator
# photo: gt_album_d033 # photo_caption: 中庭の端から、旧市街が全部見える
# term: gt_term_kabootarbazi
中庭の端から見下ろすと、町が足もとにある。屋根、物干しの洗濯物、給水タンク、旋回する鳩の群れ。
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_delhi_jama_masjid_guide_002
階段を上っただけなのに、旧市街が全部見える気がする
# speaker: narrator
# se: bicycle_bell
# term: gt_term_cycle_rickshaw
# term: gt_term_kebab
見学を終えて、また長い階段を下りる。段の下は、もう別の世界だった。焼いた肉の煙、呼び込みの声、自転車リキシャの鈴。
# speaker: narrator
# item_out: gt_delhi_kamla_memo 4
{heroine_name}は段ボールの切れ端を出した。四行目。
# speaker: heroine
# reaction: heroine,worried,gloom
# local_word: gt_delhi_word_nihari
# term: gt_term_nihari
# voice: gt_delhi_jama_masjid_guide_003
ニハーリーって、一晩じっくり煮込む朝ごはんなんだって。……朝ごはんの時間、もう過ぎちゃった。完全に出遅れた
# speaker: narrator
# emotion: worried
彼女は本気で悔しがり、通りの鍋を一つずつのぞき込んだ。どの鍋も、もう底が見えている。
# speaker: heroine
# voice: gt_delhi_jama_masjid_guide_004
明日の朝、もう一回来る？　……って言いたいけど、明日の朝は別の街かもしれないし
# speaker: narrator
そのとき、路地の奥から甘い匂いが流れてきた。料理ではない。花のような、木のような、少し煙たい匂い。
# speaker: heroine
# emotion: smile
# voice: gt_delhi_jama_masjid_guide_005
# photo: gt_album_d035 # photo_caption: 路地の奥から、甘い匂い
ちょっとだけ寄ってもいい？　ごはんの代わりに、匂いだけでも
-> END

::: battle gt_delhi_main_jama_masjid_battle
title: 雨の匂い一瓶
description: ジャーマー・マスジドの下の路地で、香油屋の店の存続を懸けた賭けの「客」にされる。同情で買うなら、出ていけと言われて。
landmark: delhi_jama_masjid
enemy_name: ハミード
enemy_title: 六十年、路地で香りを売る老人
enemy_description: モスクの足もとでアタル（香油）を売り続けてきた。値引きは同情だと言って、一ルピーもまけない。隣の若者が、なぜ店を買いたがるのかは知らない。
quiz: gt_delhi_main_jama_masjid_quiz
background: gt_bg_delhi_jama_masjid
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
// 【3】頭の札（結果を初めて記録したとき1回当たる）。足した札：香油（雨の匂いの小瓶）を受け取り、代金を払う。金額は案
=== gt_delhi_main_jama_masjid_battle ===
# scene: battle
# on_done: item gt_delhi_rain_attar
# on_done: money -300
# background: gt_bg_delhi_jama_masjid
# speaker: narrator
モスクの長い階段を下りきった先、人ひとりがやっと通れる路地で、{heroine_name}の足が止まった。
# speaker: narrator
甘くて、少し煙たい匂い。小さな店の棚に、色の違う液体の小瓶が何十本も並んでいる。
# speaker: gt_delhi_jama_old_man
# unnamed
# term: gt_term_attar
# voice: gt_delhi_main_jama_masjid_battle_hamid_001
アタル。花や木を、油に閉じこめたものだ。手首を
# speaker: narrator
白い髭の老人が、ガラス棒を瓶に浸し、{heroine_name}の手首にひと筋つけた。
# speaker: enemy
# cutin: name
# voice: gt_delhi_main_jama_masjid_battle_hamid_002
ハミードだ。この路地で六十年、香油を売っている
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_delhi_main_jama_masjid_001
# photo: gt_album_d036 # photo_caption: 手首にひと筋の薔薇のアタル # photo_with: gt_delhi_jama_old_man
わ……。薔薇なのに、甘すぎない。ずっと嗅いでいられる
# speaker: gt_zoheb
# unnamed
# together: enemy gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_001
客だ！　時計、スタート！
# speaker: narrator
隣の店から若い男が顔を出した。店先には、スマートフォンのケースと充電器がぶら下がっている。
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_003
隣のゾヘブだ。気にするな。……いや、気にしてもらうことになるか
# speaker: narrator
# photo: gt_album_d037 # photo_caption: 「客だ！　時計、スタート！」 # photo_with: gt_zoheb gt_delhi_jama_old_man
店の奥で、古い柱時計の長い針が、かちりと一つ進んだ。ハミードの説明は短かった。
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_004
こいつが、この店を売れと言ってきた。断った。そうしたら、賭けを持ちかけてきた
# speaker: gt_zoheb
# cutin: name
# voice: gt_delhi_main_jama_masjid_battle_zoheb_013
一時間以内に、外国の観光客がアタルを買えば、俺は一年手を引く
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_014
買わなきゃ、爺さんは店を売る。観光客が買うのは携帯のケースだけさ
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_delhi_main_jama_masjid_002
えっ、じゃあ、わたしが……判定なんですか？
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_005
先に言っておく。気の毒だから買う、なら、出ていってくれ。同情で売った香りは、すぐ飛ぶ
# speaker: narrator
退路をふさがれた。気の毒だから買う、が使えない。{heroine_name}は手首の匂いと、老人の顔を交互に見た。
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_006
この店はな、世界を見下ろすモスクの足もとにある。名前からして、そういう意味なんだ
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_003
また爺さんの作り話だ
# speaker: narrator
ゾヘブが笑う。ハミードは笑わず、こちらの答えを待っていた。

::: quiz gt_delhi_jama_world_view_name
difficulty: easy
question: 年老いた香料売りは、このモスクがマスジド・イ・ジャハーン・ヌマーと名付けられたと言います。その名前はどういう意味ですか？
answer: 月の川のほとりに建てられたモスク。
answer: 遠い国から来た旅人のためだけに造られたモスク。
answer: 世界を見渡すモスク。
correct: 3
hint: モスクは町の小高い丘の上に建てられた。階段を上りきったら、何が見える？
right: シャー・ジャハーンは、城から少し離れた小高い丘にこのモスクを建てました。名前は「世界を見渡すモスク」という意味です。
wrong: マスジド・イ・ジャハーン・ヌマーは「世界を見渡すモスク」という意味です。小高い丘の上に建てられ、今も長い階段が通りから続いています。
:::

# background: gt_bg_delhi_jama_masjid
{ quiz_correct:
    # speaker: narrator
    ゾヘブが目を丸くした。
    # speaker: gt_zoheb
    # voice: gt_delhi_main_jama_masjid_battle_zoheb_004
    ……合ってんのかよ
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_007
    六十年ここにいて、作り話はしない。盛るのは香りだけだ
- else:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_008
    世界を見渡すモスク、だ。丘の上に建てたからな。……作り話じゃない
    # speaker: narrator
    ゾヘブは肩をすくめた。
    # speaker: gt_zoheb
    # voice: gt_delhi_main_jama_masjid_battle_zoheb_005
    名前が立派でも、客は来ないけどね
}
# speaker: narrator
# se: cork_pop
ハミードは別の瓶の栓を抜いた。
# speaker: narrator
ガラス棒が、{heroine_name}の手首にもうひと筋。今度の匂いは花ではなかった。
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_main_jama_masjid_003
……あれ。これ、雨？　降り始めの、乾いた地面の匂い
# speaker: enemy
# local_word: gt_delhi_word_mitti
# term: gt_term_mitti_attar
# voice: gt_delhi_main_jama_masjid_battle_hamid_009
ミッティ。土を焼いて閉じこめる。夏の終わりの、最初の雨だ
# speaker: narrator
# photo: gt_album_d038 # photo_caption: 雨の匂い、ミッティ
{heroine_name}は手首を鼻に近づけたまま、しばらく動かなかった。ゾヘブが店先から口を挟む。
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_006
みんなそう言うんだよ、いい匂いって。で、買わない。この通りは、もう香油じゃなくて充電器の通りなんだ
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_010
この通りは、もっと悪い時代を越えてきた。あのモスクだってそうだ
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_007
出た、昔話
# speaker: narrator
ハミードは顎で、路地の先の階段を指した。
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_011
千八百五十七年の後、あのモスクに何が起きたか。知ってるか

::: quiz gt_delhi_jama_after_1857
difficulty: medium
question: 1857年の反乱のあと、ジャーマー・マスジドはどうなりましたか？
answer: イギリス軍が占拠し、5年にわたる請願の末にようやく返還された。
answer: 裕福な商人に売られ、屋根付きの市場に変えられた。
answer: 解体され、町の外の別の丘に建て直された。
correct: 1
hint: 反乱の後、英国軍は礼拝を禁じ、取り壊す案まで出た。それでも、モスクは今ここにある。
right: 1857年の後、英国軍がモスクを占拠し、礼拝を止めさせました。取り壊しや教会への転用まで議論されましたが、ムスリム住民の度重なる請願の末、1862年11月に返還されました。
wrong: 売却も移築もされていません。英国軍に占拠されて礼拝が止められ、五年後の1862年、住民の請願が実って返還されました。
:::

# background: gt_bg_delhi_jama_masjid
{ quiz_correct:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_012
    そうだ。五年、取り上げられていた。返ってきたのは、町の人間が何度も何度も頼んだからだ。しつこさは、この町の取り柄だ
- else:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_013
    英国の兵隊に五年取り上げられて、町の人間の請願で返ってきたんだ。しつこさは、この町の取り柄だ
}
# speaker: narrator
# se: phone_ring
そのとき、ゾヘブの電話が鳴った。画面を見て、彼は路地の角まで離れる。
# speaker: narrator
# photo: gt_album_d039 # photo_caption: 路地の角の電話 # photo_with: gt_zoheb
声を落としても、狭い路地では全部聞こえた。
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_008
はい、アサドさん。……まだです。お父さん、頑固で。ええ、ドバイの部屋の話も、まだ
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_jama_masjid_004
……アサドさんって
# speaker: narrator
# emotion: serious
戻ってきたゾヘブは、{heroine_name}の顔を見て観念したように息を吐いた。ハミードには聞こえない声で言う。
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_015
爺さんの息子だよ。ドバイにいる
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_016
親父を引き取りたいけど、店がある限り動かないって
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_017
だから俺が買う役。賭けも、負けても納得できるようにって、俺が考えた
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_010
俺は店なんか欲しくない。ガキの頃、冬じゅうここで匂いをかいでたんだ
# speaker: heroine
# emotion: worried
# voice: gt_delhi_main_jama_masjid_005
……ハミードさん本人は、ドバイに行きたいって、言ったんですか？
# speaker: narrator
ゾヘブは答えなかった。答えを知らない顔だった。
# speaker: narrator
店の奥で、ハミードが古い帳面をめくっている。独り言のように、話を続けていた。
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_014
断食月の夕方にはな、通り中がモスクからの合図を待っていた。親父はその直前に、礼拝へ向かう男たちにアタルを売った

::: quiz gt_delhi_jama_ramzan_signal
difficulty: medium
question: ラマザーンの間、モスクの楼閣の一つから何が告げられますか？
answer: 路地で毎年開かれる香水コンテストの優勝者。
answer: その日の断食を終える時刻。
answer: 近くで開店を許された新しい店の名前。
correct: 2
hint: 断食月の夕方、通り中が、モスクからの合図を待っている。
right: 断食月ラマザーンの間、モスクの楼閣の一つから、その日の断食を終える時刻が告げられます。通りの人々は、その合図を待って食事を始めます。
wrong: 告げられるのは、その日の断食を終える時刻です。断食月の夕方、通りは食事の支度をして合図を待ちます。
:::

# background: gt_bg_delhi_jama_masjid
{ quiz_correct:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_015
    そう、断食を終える時刻だ。合図の直前は、通りが一番いい匂いになる。揚げ物と、香油と、人の汗で
- else:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_016
    断食を終える時刻だよ。合図の直前は、通りが一番いい匂いになる。揚げ物と、香油と、人の汗で
}
# speaker: narrator
# term: gt_term_iftar
ゾヘブが小さく笑った。
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_011
うちの親父、その時間にここで毎年、同じ瓶を買ってた
# speaker: narrator
# photo: gt_album_d040 # photo_caption: ミッティの小瓶を手に取る
話し込むうちに、柱時計の長い針はずいぶん回っていた。賭けの一時間まで、あと数分。{heroine_name}はミッティの小瓶を手に取った。
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_jama_masjid_006
わたし、これを買います。雨の匂いが欲しいから。……でも、それで勝負に勝ったことにはしないでください
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_017
どういう意味だ
# speaker: heroine
# voice: gt_delhi_main_jama_masjid_007
お店のことは、賭けじゃなくて、息子さんと話して決めてほしいんです。ゾヘブさんを通さずに、直接
# speaker: narrator
老人の目が、隣の若者に向いた。ゾヘブは逃げなかった。
# speaker: gt_zoheb
# voice: gt_delhi_main_jama_masjid_battle_zoheb_012
……全部、アサドさんに頼まれたことだよ。爺さん
# speaker: enemy
# reaction: enemy,anger
# voice: gt_delhi_main_jama_masjid_battle_hamid_018
……アサドめ。言いたいことがあるなら、自分の口で電話をよこせばいい。隣の若造を使うな
# speaker: narrator
怒っている。けれど、帳面を閉じる手は、さっきより少しだけ遅かった。
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_019
    あんたは、香りより先に、この町の話を覚えた。そういう客は、香りを長く持たせる
- battle_score == 2:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_020
    町の話を二つ覚えて帰る客は、上等だ。三つ目は、次に来たときでいい
- else:
    # speaker: enemy
    # voice: gt_delhi_main_jama_masjid_battle_hamid_021
    話はまた覚えればいい。香りの方は、もう覚えたろう
}
# speaker: narrator
# term: gt_term_rupee
# photo: gt_album_d041 # photo_caption: 一ルピーもまけない、布袋の小瓶 # photo_with: gt_delhi_jama_old_man
代金を出すと、ハミードは一ルピーもまけなかった。
# speaker: enemy
# voice: gt_delhi_main_jama_masjid_battle_hamid_022
値引きは、同情だからな
# speaker: narrator
# item_show: gt_delhi_rain_attar
ハミードは小瓶を小さな布袋に入れ、{heroine_name}の手にのせた。
# speaker: narrator
# se: phone_keypad
# leave: enemy
# leave: gt_zoheb
店を出るとき、背中で電話のボタンを押す音がした。ゆっくり、一つずつ。
# speaker: narrator
ゾヘブは自分の店に戻り、充電器の列を、意味もなく並べ直していた。
# speaker: heroine
# emotion: smile
# voice: gt_delhi_main_jama_masjid_008
# photo: gt_album_d042 # photo_caption: 雨の匂い、まだしてる
……雨の匂い、まだしてる。日本で雨が降ったら、たぶん、この路地を思い出すね
-> END
