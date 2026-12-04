INCLUDE modules.ink
-> DONE

// レッド・フォートの場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）と都市フィナーレは、このファイルの最後の knot。

::: landmark delhi_red_fort
name: レッド・フォート
description: 城門の奥の古い商店街で、遠足の中学生たちに英語の質問攻めにされる。
image_asset: gt_img_delhi_red_fort
battle: gt_delhi_main_red_fort_battle
observation: false
clues:
:::

::: episode gt_delhi_main_red_fort
kind: episode
landmark: delhi_red_fort
battle: gt_delhi_main_red_fort_battle
title: 質問は英語で
description: レッド・フォートで、遠足の中学生たちに英語の質問攻めにされる。
clear_title: 三十九人目の聞き手
clear_description: 一年話さなかった少年が、最後の皇帝の話をした。引率の先生は、明日になればまた黙ると言った。それでも、聞いていた。
:::

::: person gt_delhi_red_fort_guide
name: 案内の係員
character: gt_delhi_red_fort_guide
:::

// 観光案内。
=== gt_delhi_red_fort_guide ===
# scene: guide
# background: gt_bg_delhi_red_fort
# speaker: narrator
# photo: gt_album_d006 # photo_caption: ラホール門の男女別の列
赤い城壁は、近づくほど空を削っていった。
# speaker: narrator
ラホール門の前には、手荷物検査の列が男女別に二本。
# speaker: narrator
{heroine_name}は女性の列に並び、振り返って小さく手を振った。
# speaker: heroine
# reaction: heroine,smile,music
# voice: gt_delhi_red_fort_guide_001
向こう側で会おうね。……なんだか、国境を越えるみたい
# speaker: narrator
列の前で、制服の女性係員が{heroine_name}の鞄を開けさせ、中のガイドブックを一瞥して閉じる。
# speaker: narrator
挟んであった段ボールの切れ端が、ひらりと落ちた。
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: gt_delhi_red_fort_guide_002
あっ、カムラさんの暗号！　これは大事なものです、すみません
# speaker: narrator
# item_out: gt_delhi_kamla_memo 1
# photo: gt_album_d007 # photo_caption: 落ちた暗号を係員が拾う
係員が先に拾い上げ、一行目のヒンディー語を読んで、「暗くなってから、ね」とだけ言って少し笑った。
# speaker: narrator
次の鞄が、もう台に載っている。
# speaker: narrator
# item_out: gt_delhi_kamla_memo 1
{heroine_name}は、返ってきた切れ端の一行目を指でなぞった。今は、まだ明るい昼間だ。
# speaker: heroine
# voice: gt_delhi_red_fort_guide_003
暗くなってからって、何だろう。夕日がきれい、とか？　カムラさんの言い方だと、もっと何かありそう
# speaker: narrator
門をくぐると、外の喧騒が一段遠くなった。
# speaker: narrator
天井のある古い商店街が、奥へまっすぐ続いている。
# speaker: narrator
両側の小さな店に、腕輪や刺繍の小物がぎっしり並ぶ。
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_delhi_red_fort_guide_004
お城の中に、商店街？　入ってすぐ買い物から始まるお城、初めて
# speaker: narrator
# photo: gt_album_d008 # photo_caption: お城の中に商店街、「見るだけです」
腕輪の棚の前で、彼女の足が自然に遅くなる。遠くから、子どもたちの大合唱のようなざわめきが近づいてきた。
# speaker: heroine
# voice: gt_delhi_red_fort_guide_005
……見るだけ。見るだけです。まだ何も買ってません
-> END

::: battle gt_delhi_main_red_fort_battle
title: 質問は英語で
description: レッド・フォートの商店街で、遠足の中学生三十八人に英語の質問攻めにされる。一人だけ、ノートを開かない少年がいる。
landmark: delhi_red_fort
enemy_name: ニディ先生
enemy_title: 一時間後のバスを守る引率教師
enemy_description: 遠足の引率の先生。三十八人の生徒と、英語の宿題と、帰りのバスの時刻を背負っている。謝り慣れているが、一年話さない生徒のことも、ちゃんと数に入れている。
quiz: gt_delhi_main_red_fort_quiz
background: gt_bg_delhi_red_fort
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_delhi_main_red_fort_battle ===
# scene: battle
# background: gt_bg_delhi_red_fort
# speaker: narrator
城門の奥、天井のある古い商店街チャッタ・チョーク。
# speaker: narrator
{heroine_name}が腕輪の棚に手を伸ばしたとき、紺のセーターの波が押し寄せた。
# speaker: narrator
十二、三歳の子どもたち。四十人近く。全員がノートを開き、全員が同時に言った。
# speaker: gt_delhi_red_fort_children
# voice: gt_delhi_main_red_fort_battle_delhi_red_fort_children_001
# photo: gt_album_d009 # photo_caption: 紺のセーターの波「インタビュー、プリーズ！」
インタビュー、プリーズ！
# speaker: heroine
# reaction: heroine,surprised_big,interrobang
# voice: gt_delhi_main_red_fort_001
えっ、えっ、わたし？　待って、四十人？
# speaker: enemy
# reaction: enemy,sigh
# cutin: name
# voice: gt_delhi_main_red_fort_battle_nidhi_001
三十八人です。二人はトイレ。……すみません、引率のニディです
# speaker: narrator
ショールを肩に掛け直した女性が、笛を首から下げたまま頭を下げる。下げ方が速い。謝り慣れている。
# speaker: enemy
# term: gt_term_indian_english
# voice: gt_delhi_main_red_fort_battle_nidhi_013
英語の宿題なんです。『外国人観光客に遺産について質問する』
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_014
一時間後にバスが出ます。さっき韓国の団体に逃げられました
# speaker: heroine
# emotion: worried
# voice: gt_delhi_main_red_fort_002
逃げたくなる気持ちも、ちょっと分かります……
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_003
分かります。わたしも毎日逃げたい。でも、この子たちを手ぶらで帰すと、帰りのバスが地獄になるんです
# speaker: narrator
先生の背後で、子どもたちが押し合う。誰が最初に聞くかで、もう小さな戦争が始まっていた。
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_red_fort_003
……分かりました。でも一人ずつ、順番に。押さないって約束してくれるなら
# speaker: enemy
# reaction: enemy,exclamation
# voice: gt_delhi_main_red_fort_battle_nidhi_004
聞いた？　一列！　約束を破った人は、バスで歌を歌ってもらいます
# speaker: narrator
# photo: gt_album_d010 # photo_caption: 歌が嫌で一瞬でできた列 # photo_with: gt_nidhi gt_anjali gt_faiz
一瞬で列ができた。歌はよほど嫌らしい。先頭は三つ編みの女の子。ノートの文字は几帳面で、質問には番号まで振ってある。
# speaker: gt_anjali
# cutin: name
# voice: gt_delhi_main_red_fort_battle_anjali_001
学級委員のアンジャリです。質問は、番号順にします
# speaker: narrator
列の最後に、一人だけノートを閉じたままの少年がいる。前の子の背中ばかり見ていた。
# speaker: narrator
# term: gt_term_diwan_i_khas
アンジャリが胸を張り、宮殿の奥、白い大理石の広間を指さした。外国人がどれくらい知っているか、試す顔だった。

::: quiz gt_delhi_red_fort_paradise_line
difficulty: easy
question: 生徒の一人が内謁の間を指さします。その中に刻まれている有名な言葉はどれですか？
answer: 世界は橋である。渡りなさい、だがその上に家を建ててはならない。
answer: 地上に楽園があるならば、それはここだ、ここだ、ここだ。
answer: 真理のみが勝つ。訪れる者はみな、それを忘れてはならない。
correct: 2
hint: 皇帝が限られた客と会った、いちばん美しい広間。そこを見た人が思わず口にしそうな言葉は？
right: ディーワーニ・ハースの内側のアーチ上部に、ペルシア語の対句「地上に楽園があるなら、それはここ、ここ、ここ」が刻まれています。
wrong: 刻まれているのは「地上に楽園があるなら、それはここ」という対句です。「世界は橋」はアーグラ近郊ファテープル・シークリーの門の碑文で、別の場所のものです。
:::

# background: gt_bg_delhi_red_fort
{ quiz_correct:
    # speaker: narrator
    アンジャリの眉が、少しだけ下がった。外国人が知っていたのが、ほんの少し悔しいらしい。それでもすぐに付け足す。
    # speaker: gt_anjali
    # voice: gt_delhi_main_red_fort_battle_anjali_002
    # term: gt_term_amir_khusrau
    書いたのはアミール・フスローです！
- else:
    # speaker: narrator
    アンジャリが胸を張って正解を読み上げる。
    # speaker: gt_anjali
    # voice: gt_delhi_main_red_fort_battle_anjali_003
    # term: gt_term_amir_khusrau
    地上に楽園があるなら、それはここ！　書いたのはアミール・フスローです！
}
# speaker: narrator
列の最後で、閉じたノートの少年が何か言った。声が小さすぎて、隣の子にしか届かない。
# speaker: narrator
隣の子が大声で通訳した。
# speaker: gt_delhi_red_fort_classmate
# voice: gt_delhi_main_red_fort_battle_delhi_red_fort_classmate_001
ファイズが、『誰が書いたかは分かってない』って！
# speaker: narrator
アンジャリが振り返って睨む。少年は首をすくめ、それきり何も言わなかった。何人かが笑った。
# speaker: heroine
# emotion: worried
# voice: gt_delhi_main_red_fort_004
先生。今の子は……
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_005
ファイズ。話しません。去年の春から、授業で一度も
# speaker: narrator
先生は腕時計を見ながら言った。冷たいというより、もう何度も同じ説明をした人の速さだった。
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_006
次！　ソーヌー！
# speaker: narrator
二番手の男の子が、敬礼したまま前に出る。敬礼の角度が妙に本格的で、周りがまた笑った。

::: quiz gt_delhi_red_fort_august_flag
difficulty: easy
question: 少年が敬礼して、毎年の独立記念日にレッド・フォートで何が行われるかを尋ねます。答えは何ですか？
answer: 首相が国旗を掲げ、城壁から国民に向けて演説する。
answer: 大統領が、古い王家の宝物庫を一日だけ一般に公開する。
answer: デリーのすべての学校が、城の中で期末試験を行う。
correct: 1
hint: 1947年、独立した国の最初の首相がこの城壁で何をしたか。その習わしは今も続いている。
right: 1947年にネルー首相が城壁の上で国旗を掲げて以来、独立記念日の首相演説はレッド・フォートから行われています。
wrong: 毎年の独立記念日には、首相がレッド・フォートの城壁で国旗を掲げ、国民に向けて演説します。1947年のネルー首相から続く習わしです。
:::

# background: gt_bg_delhi_red_fort
{ quiz_correct:
    # speaker: gt_sonu
    # cutin: name
    # voice: gt_delhi_main_red_fort_battle_sonu_001
    正解！
    # speaker: narrator
    ソーヌーはそう叫んで、城壁に向かって演説の真似を始めた。
    # speaker: narrator
    振り回した手が、通路わきの土産物屋の棚に当たった。
    # speaker: narrator
    # se: shop_bells
    # photo: gt_album_d011 # photo_caption: ソーヌーの演説、鈴が一斉に鳴る # photo_with: gt_sonu
    吊るしてあった鈴が、一斉に鳴った。
- else:
    # speaker: gt_sonu
    # cutin: name
    # voice: gt_delhi_main_red_fort_battle_sonu_002
    ブブー
    # speaker: narrator
    ソーヌーはそう言って、城壁の上で国旗を掲げる首相の真似を始めた。
    # speaker: narrator
    振り回した手が、通路わきの土産物屋の棚に当たった。
    # speaker: narrator
    # se: shop_bells
    # photo: gt_album_d011 # photo_caption: ソーヌーの演説、鈴が一斉に鳴る # photo_with: gt_sonu
    吊るしてあった鈴が、一斉に鳴った。
}
# speaker: enemy
# reaction: enemy,anger
# voice: gt_delhi_main_red_fort_battle_nidhi_007
# term: gt_term_independence_day
ソーヌー！　鈴の代金はお父さんに請求します！　……はい、ここまで。バスに向かいます
# speaker: narrator
列が崩れて歩き出す。最後の少年もノートを抱えて歩き出した。一度も開かないまま。
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_red_fort_005
待ってください。まだ質問していない子がいます
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_008
三十八人と一時間です。話さない子を待つ時間は、わたしにはないんです
# speaker: heroine
# voice: gt_delhi_main_red_fort_006
じゃあ、わたしの時間を使います。一分だけ。……押したりしません。待つだけです
# speaker: narrator
先生は口を開きかけ、閉じた。腕時計を見て、もう一度{heroine_name}を見る。
# speaker: enemy
# reaction: enemy,sigh
# voice: gt_delhi_main_red_fort_battle_nidhi_009
……一分です。あなたが無駄にした一分は、あとで生徒に恨まれますよ
# speaker: narrator
# quiet: scene
{heroine_name}は少年の前にしゃがんだ。目の高さが合う。何も聞かず、ただ待つ。
# speaker: narrator
# pause: 1000
# photo: gt_album_d012 # photo_caption: しゃがんで、ただ待つ一分 # photo_with: gt_faiz
三十秒。ファイズはノートを開き、一行書いて、こちらへ向けた。それから、かすれた声で読み上げた。
# speaker: gt_faiz
# cutin: name
# voice: gt_delhi_main_red_fort_battle_faiz_001
この楽園に住んでいた人は、ここで、どうなったの
# speaker: narrator
騒いでいた子どもたちが、一人ずつ黙っていった。

::: quiz gt_delhi_red_fort_last_emperor_trial
difficulty: medium
question: 物静かな生徒が、この宮殿に住んでいた人物に1858年何が起きたのかを尋ねます。何が起きましたか？
answer: アーグラの新しい宮殿へ移り、二度と戻らなかった。
answer: 宮殿を詩人の友人たちに譲り、教師になった。
answer: 最後のムガル皇帝が、自分の宮殿でイギリス側によって裁判にかけられた。
correct: 3
hint: 1857年の大反乱のあと、この城の主は自分の家で、囚人として裁かれた。
right: 最後のムガル皇帝バハードゥル・シャー・ザファルは1858年、自分の住まいだったレッド・フォートで英国側の裁判にかけられ、ビルマへ追放されました。詩人としても知られています。
wrong: 1858年1月、最後のムガル皇帝バハードゥル・シャー・ザファルが、自分の住まいだったレッド・フォートで裁かれました。判決の後、ビルマへ追放されています。
:::

# background: gt_bg_delhi_red_fort
{ quiz_correct:
    # speaker: narrator
    ファイズの目が、初めてまっすぐこちらを見た。そして、続きを自分で話し始めた。
    # speaker: gt_faiz
    # voice: gt_delhi_main_red_fort_battle_faiz_002
    最後の皇帝。詩を書く人だった。自分の家で、裁判にかけられて、遠くへ送られた
- else:
    # speaker: narrator
    ファイズは小さく首を振り、答えを自分で話し始めた。
    # speaker: gt_faiz
    # voice: gt_delhi_main_red_fort_battle_faiz_003
    最後の皇帝は、自分の家で裁判にかけられた。詩を書く人だった。それから、遠くへ送られた
}
# speaker: narrator
# term: gt_term_bahadur_shah_zafar
# photo: gt_album_d013 # photo_caption: 三十八人が黙って聞いた話 # photo_with: gt_faiz
声は小さい。けれど、もう途切れなかった。
# speaker: narrator
# em: 囚人
楽園と書かれた広間の主が、同じ建物で囚人になった話。
# speaker: narrator
三十八人が、誰も茶化さずに聞いていた。
# speaker: heroine
# reaction: heroine,surprised,sparkle
# voice: gt_delhi_main_red_fort_007
すごい。わたし、今の話、一生忘れないと思う
{
- battle_score == 3:
    # speaker: narrator
    アンジャリが列から叫ぶ。
    # speaker: gt_anjali
    # voice: gt_delhi_main_red_fort_battle_anjali_004
    外国の人、全問正解！　ずるい、来年また来て！　もっと難しいの出すから！
- battle_score == 2:
    # speaker: narrator
    アンジャリが指を二本立てる。
    # speaker: gt_anjali
    # voice: gt_delhi_main_red_fort_battle_anjali_005
    二問正解。外国の人にしては、まあまあです
- else:
    # speaker: narrator
    ソーヌーが胸を叩く。
    # speaker: gt_sonu
    # voice: gt_delhi_main_red_fort_battle_sonu_003
    大丈夫！　バスで僕がインドの歴史を全部教えるから、乗っていって！
}
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_010
……あの子、去年から一度も、授業で手を挙げなかったんです
# speaker: narrator
先生はノートに何か書きつけ、すぐ顔を上げた。感動した顔ではなかった。
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_011
でも、明日になったら、また黙りますよ。あなたは明日ここにいない。毎日あの子の隣にいるのは、わたしです
# speaker: heroine
# emotion: serious
# voice: gt_delhi_main_red_fort_008
はい。……だから、先生に見ていてほしかったんです。今日、あの子が話したところ
# speaker: narrator
# se: whistle
先生は答えず、笛を鳴らした。列が動き出す。歩きながら、一度だけ振り返った。
# speaker: enemy
# voice: gt_delhi_main_red_fort_battle_nidhi_012
# photo: gt_album_d014 # photo_caption: 「聞いていたのは、三十九人でした」 # photo_with: gt_nidhi gt_faiz
さっき三十八人と言いましたけど。聞いていたのは、三十九人でした
# speaker: narrator
# leave: enemy
バスへ向かう列の最後、ファイズがノートを胸に抱えて歩いていく。閉じたノートの端から、さっきの一行がはみ出していた。
-> END

::: episode gt_delhi_finale
kind: city_finale
required_episodes: gt_delhi_main_red_fort gt_delhi_main_qutb_minar gt_delhi_main_humayun_tomb gt_delhi_main_jama_masjid
epilogue_story: places/gt_delhi_hotel_hub.gt_delhi_epilogue
battle: gt_delhi_finale_battle
title: 月が落ちた通り
description: デリー最後の日、カムラが姿を消した。暗号の地図を手がかりに、孫のアマンと夜の旧市街を捜す。
clear_title: 六十年目の返事
clear_description: 暗い城の中で、カムラは亡き夫に返事をした。連れてきたことを怒られたけれど、孫は隣に座り、話の続きを聞いた。
:::

::: battle gt_delhi_finale_battle
title: 月が落ちた通り
description: デリー最後の日、カムラが姿を消した。疑いの目を向ける孫と、彼女の残した暗号の地図を読み解き、夜の旧市街を捜す。
scope: city_finale
city: delhi
enemy_name: アマン
enemy_title: 祖母を連れ帰りたい孫
enemy_description: カムラの孫。祖母の引っ越しと、数日後に迫った自分の結婚式の準備で、家族中の頼みごとを引き受けている。何も頼まない祖母の考えだけが、分からない。
quiz: gt_delhi_finale_quiz
background: gt_bg_delhi_red_fort
portrait: abstract
:::

// ───── 都市フィナーレ。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_delhi_finale_battle ===
# scene: battle
# background: gt_bg_delhi_red_fort
# ambience: gt_amb_street_traffic
# speaker: narrator
# leave: enemy
赤い城、暗くなってから。カムラの一覧の一行目が気になって、二人はもう一度、レッド・フォートの城門の前に来ていた。
# speaker: narrator
# item_out: gt_delhi_kamla_memo 1
メモを見せると、門の係員は首をかしげた。
# speaker: gt_delhi_red_fort_guide
# voice: gt_delhi_finale_battle_delhi_red_fort_guide_001
暗くなってから？　昼の券で入れるのは、日没までですよ
# speaker: narrator
# photo: gt_album_d107 # photo_caption: 日没の城門、「暗くなってから？」
夜まで待つか、出直すか。二人は顔を見合わせた。
# speaker: narrator
# se: phone_ring
そこへ、宿の主人から電話が入った。
# speaker: gt_delhi_hotel_owner
# leave: gt_delhi_hotel_owner
# voice: gt_delhi_finale_battle_delhi_hotel_owner_001
隣のカムラさんのお孫さんが、お二人を探しています
# background: gt_bg_delhi_hotel_alley
# ambience: amb_crowd_outdoor
# speaker: narrator
# bgm: gt_a_newcomer
急いで宿に戻ると、路地が騒がしかった。半分だけ荷を積んだトラック。
# speaker: narrator
集まった近所の人たち。段ボールには、どれも「JAIPUR」と書いてある。
# speaker: narrator
# photo: gt_album_d108 # photo_caption: 「JAIPUR」の段ボールと、怒鳴る孫 # photo_with: gt_aman gt_delhi_hotel_owner
その真ん中で、しわの寄ったワイシャツの青年が電話に向かって怒鳴っていた。
# speaker: narrator
ヒンディー語と英語が、一文ごとに入れ替わる。
# speaker: narrator
宿の主人が、こちらを指さした。青年が電話を切り、まっすぐ歩いてくる。
# speaker: enemy
# cutin: name
# voice: gt_delhi_finale_battle_aman_001
アマンです。カムラの孫です。この前、路地で祖母と話していたのは、あなたたちですね
# speaker: heroine
# reaction: heroine,surprised,question
# voice: gt_delhi_finale_001
はい。……カムラさんに、何か？
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_002
朝から、いないんです。携帯は段ボールの上に置きっぱなし。明日の朝六時には、ジャイプールへ発つのに
# speaker: narrator
アマンの目が、{heroine_name}の鞄に向いた。疑いを隠す余裕もない目だった。
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_003
祖母に何を言ったんですか。どこかへ連れていく約束でも？　観光客についていく人じゃないんです
# speaker: heroine
# item_out: gt_delhi_kamla_memo
# emotion: serious
# voice: gt_delhi_finale_002
何も。……これを、もらっただけです
# speaker: narrator
# item_out: gt_delhi_kamla_memo
アマンは切れ端を受け取り、祖母の字を読み進めるほど、顔をこわばらせた。
# speaker: enemy
# item_out: gt_delhi_kamla_memo
# voice: gt_delhi_finale_battle_aman_004
『鉄の柱、もう抱けない、腹立たしい』『東の門から三本目の木陰』……。誰かに文句を言ってるみたいだ
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_005
最近の祖母は、亡くなった祖父に話しかけるんです。誰もいない椅子に、『プラカーシュ』って。これも、きっと
# speaker: narrator
彼は警察と病院の番号を探し始めた。指が震えて、二度、画面を押し間違える。
# speaker: heroine
# term: gt_term_auto_rickshaw
# voice: gt_delhi_finale_battle_001
待ってください。あの日のカムラさん、すごくはっきりしてました
# speaker: heroine
# voice: gt_delhi_finale_battle_002
オートの運転手とはすぐ喧嘩になるから、出かけるときは地下鉄の女性車両に乗るんだって
# speaker: enemy
# reaction: enemy,anger
# voice: gt_delhi_finale_battle_aman_006
女性車両？　そんなもの、あるわけない。……ほら。やっぱり、話がおかしいんです
# speaker: narrator
毎日車で会社に通うアマンは、もう何年も地下鉄に乗っていないらしい。

::: quiz gt_delhi_finale_ladies_coach
difficulty: easy
question: アマンは、祖母がデリーメトロの「女性車両」の話をしたので、祖母が混乱していると考えています。祖母の言うことは正しいですか？
answer: いいえ。デリーメトロの列車に、特別な車両は一つもない。
answer: はい。進行方向の先頭車両は、女性専用になっている。
answer: 日曜日だけ。一両が祖父母のために確保される。
correct: 2
hint: デリーの地下鉄のホームでは、先頭の乗り場に、ある印が描かれている。
right: デリー・メトロでは、進行方向の先頭車両が女性専用です。カムラの話は正しく、彼女は一人で地下鉄を使いこなせる人でした。
wrong: デリー・メトロには女性専用車両があり、進行方向の先頭車両がそれに当たります。カムラは混乱していたのではなく、事実を話していました。
:::

# background: gt_bg_delhi_hotel_alley
{ quiz_correct:
    # speaker: narrator
    アマンは黙って携帯で調べ、画面を見つめたまま動かなくなった。
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_007
    ……先頭車両。本当だ。知らなかった。祖母は、一人で地下鉄に乗れるんだ
- else:
    # speaker: narrator
    宿の娘が、窓から身を乗り出した。
    # speaker: gt_roohi
    # unnamed
    # voice: gt_delhi_finale_battle_roohi_001
    アマン兄さん、女性車両はあるよ。先頭の車両
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_008
    ……知らなかった。祖母は、一人で地下鉄に乗れるんだ
}
# speaker: narrator
# term: gt_term_ladies_coach
病院の番号を押しかけていた指が、止まった。アマンは携帯を、ゆっくりポケットに戻した。
# speaker: heroine
# voice: gt_delhi_finale_004
地下鉄に乗れるなら、どこへだって行けます。……それと、この一覧、最後の行だけ場所の名前がないんです
# speaker: narrator
# item_out: gt_delhi_kamla_memo 5
五行目。カムラの字は、そこだけ大きかった。
# speaker: enemy
# item_out: gt_delhi_kamla_memo 5
# voice: gt_delhi_finale_battle_aman_009
旧市街の通りに、池なんてない。……祖母は、また昔の話を
# speaker: heroine
# emotion: serious
# voice: gt_delhi_finale_005
昔の話なら、昔の地図で読めばいいんだと思います

::: quiz gt_delhi_finale_moonlight_square
difficulty: medium
question: 彼女のメモには「月が水に落ちた所で、最後の買い物」とあります。オールドデリーで最もよく当てはまる場所はどこですか？
answer: そこの池に映った月にちなんで名付けられた、チャンドニー・チョーク。
answer: 満月の夜にだけ開く、川沿いの市場。
answer: 池が月の形をしている、ロータス寺院。
correct: 1
hint: 旧市街の大通りの名前を訳すと「月光の広場」。昔、そこには池や水路があった。
right: チャンドニー・チョークは「月光の広場」という意味です。かつてそこにあった大きな池に月が映ったことに由来すると説明されています。
wrong: チャンドニー・チョークは「月光の広場」。昔の池に映る月が名前の由来です。シャー・ジャハーンの娘ジャハーナーラーが造った通りとされています。
:::

# background: gt_bg_delhi_hotel_alley
{ quiz_correct:
    # speaker: heroine
    # local_word: gt_delhi_word_chandni
    # em: 月光
    # voice: gt_delhi_finale_006
    チャンドニー・チョーク。月光の広場。昔の池に、月が映ったから
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_010
    ……月が水に落ちた所。祖母の地図には、まだ池があるんだ
- else:
    # speaker: enemy
    # local_word: gt_delhi_word_chandni
    # em: 月光
    # voice: gt_delhi_finale_battle_aman_011
    ……チャンドニー・チョーク。月光の広場か。池なんて、とっくにないのに
}
# speaker: narrator
# se: gt_auto_rickshaw_horn
すっかり日の落ちた路地の口で、アマンがオートリキシャを止めた。
# speaker: gt_delhi_auto_driver
# voice: gt_delhi_finale_battle_delhi_auto_driver_001
メーターは壊れてるよ
# speaker: narrator
デリーのオートには、メーターで決まる運賃がある。
# speaker: narrator
「壊れてる」は、メーターを使わずに、自分の言い値で乗せたいときの決まり文句らしい。
# speaker: narrator
運転手は、かなり高い値段を口にした。
# speaker: narrator
アマンは即座に聞き返した。
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_012
いつ壊れた。今朝か？　さっきか？
# speaker: narrator
# emotion: smile
# photo: gt_album_d109 # photo_caption: メーターは壊れてる、三十秒で半額 # photo_with: gt_aman gt_delhi_auto_driver
値段が半分になるまで、三十秒。{heroine_name}は思わず小さく笑った。言い方が、路地で会ったカムラにそっくりだった。
# background: gt_bg_delhi_chandni_chowk_night
# tint: off
# ambience: gt_amb_bazaar
# speaker: narrator
# term: gt_term_paratha
# term: gt_term_cycle_rickshaw
夜のチャンドニー・チョークは、昼より人が多い。揚げたてのパラーターの匂い。
# speaker: narrator
自転車リキシャの鈴。ショールの老婦人なら、百人はいる。
# speaker: narrator
# photo: gt_album_d110 # photo_caption: 夜のチャンドニー・チョークで写真を見せて回る # photo_with: gt_aman gt_delhi_sweet_shopkeeper
アマンが祖母の写真を見せて回る。三軒目の揚げ菓子屋で、店主が手を打った。
# speaker: gt_delhi_sweet_shopkeeper
# term: gt_term_jalebi
# term: gt_term_bargaining
# voice: gt_delhi_finale_battle_delhi_sweet_shopkeeper_002
ああ、あのばあさんか。ジャレビー百グラムで三回値切った。それから聞かれたよ
# speaker: gt_delhi_sweet_shopkeeper
# voice: gt_delhi_finale_battle_delhi_sweet_shopkeeper_003
一年分の香辛料を、一番安く買えるのはどこかって
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_013
一年分……？　ジャイプールにも店はあるのに

::: quiz gt_delhi_finale_spice_market
difficulty: medium
question: 菓子屋は、彼女が一年分の香辛料をどこで買えるかを尋ねたと言います。彼女が最も行きそうな場所はどこですか？
answer: デリー空港の免税店。
answer: 香辛料だけを売る、レッド・フォート内の屋根付き市場。
answer: アジア最大の香辛料の卸売市場といわれる、カーリー・バーオリー。
correct: 3
hint: チャンドニー・チョークを西の端まで行くと、空気だけでくしゃみが出る通りがある。
right: チャンドニー・チョークの西にあるカーリー・バーオリーは、アジア最大の香辛料の卸売市場と紹介されています。一年分を買うなら、ここです。
wrong: 向かう先はカーリー・バーオリー。アジア最大の香辛料卸売市場と紹介される通りで、チャンドニー・チョークの西の端にあります。
:::

# background: gt_bg_delhi_chandni_chowk_night
{ quiz_correct:
    # speaker: heroine
    # voice: gt_delhi_finale_007
    カーリー・バーオリー。通りの西の端の、香辛料の市場です
- else:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_014
    カーリー・バーオリーだ。西の端の、香辛料の卸の通り。……子どもの頃、祖母に連れていかれた
}
# speaker: narrator
# term: gt_term_khari_baoli
# photo: gt_album_d111 # photo_caption: 香辛料の市場で、三人そろってくしゃみ # photo_with: gt_aman gt_delhi_spice_trader
西へ歩くにつれて、空気が辛くなった。唐辛子の袋の山。三人そろって、くしゃみが止まらない。
# speaker: narrator
年配の問屋が、目を細めて覚えていた。
# speaker: gt_delhi_spice_trader
# voice: gt_delhi_finale_battle_delhi_spice_trader_001
# term: gt_term_garam_masala
来たよ。ガラムマサラを一年分。ジャイプールのは甘すぎるんだそうだ
# speaker: gt_delhi_spice_trader
# voice: gt_delhi_finale_battle_delhi_spice_trader_002
それと、城の灯りは何時から始まるか聞かれた。三十分前に出ていったよ
# speaker: narrator
アマンは香辛料の袋に手をつき、深く息を吐いた。
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_026
祖母は、誰にも何も頼まない人なんです
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_027
僕の結婚式の準備で、家族はみんな僕に頼みごとをする
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_028
祖母だけは何も言わない。だから、何を考えてるのか分からない
# speaker: heroine
# voice: gt_delhi_finale_008
カムラさん、迷子じゃないと思います。行きたい所に、一つずつ行ってるだけ
# speaker: enemy
# reaction: enemy,anger
# voice: gt_delhi_finale_battle_aman_016
八十近い人が、夜の旧市街で一人ですよ。何かあったら、あなたが責任を取れるんですか
# speaker: heroine
# emotion: serious
# voice: gt_delhi_finale_009
……取れません。だから、一緒に探してるんです
# speaker: narrator
アマンは言い返しかけて、やめた。代わりに、城の方角を見た。
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_017
でも、城はもう閉まってる。日が暮れたら入れない
# speaker: narrator
# item_out: gt_delhi_kamla_memo 1
{heroine_name}は一覧を開いた。一行目。赤い城、と書いた横の注釈は、最初の日からずっと気になっていた。

::: quiz gt_delhi_finale_evening_show
difficulty: medium
question: 城は日没とともに、昼間の見学者には閉まります。夜7時にまだ城の中にいられるのは、どうしてですか？
answer: 衛兵が、年配の見学者には暗くなってからも残らせてくれるから。
answer: 夜の光と音のショーが、城の中で開かれるから。
answer: 公謁の間で夜市が開かれるから。
correct: 2
hint: メモの最初の行には「暗くなってから」と書いてあった。
right: レッド・フォートでは夕方から、城内を歩いて回る光と音のショーが開かれています。現在の公演は2023年に始まり、ディーワーニ・アームやディーワーニ・ハースも会場になります。
wrong: 日没後も、城内では光と音のショーが開かれます。2023年に始まった現在の公演は、城内の数か所を歩いて回る形です。
:::

# background: gt_bg_delhi_chandni_chowk_night
{ quiz_correct:
    # speaker: heroine
    # voice: gt_delhi_finale_010
    夜の光と音のショー。城の中を歩きながら見るんです。暗くなってから、です
- else:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_018
    光と音のショーか。城の中を歩いて回る……。暗くなってから、って、そういうことか
}
# background: gt_bg_delhi_red_fort_night
# ambience: gt_amb_street_traffic
# speaker: narrator
三人は城へ急いだ。昼の見学は、とうに終わっている。ラホール門で、アマンが次の回の券を三枚買った。
# speaker: narrator
# se: switch_clunk
# photo: gt_album_d112 # photo_caption: 暗い城壁に光が走る # photo_with: gt_aman
# term: gt_term_light_sound_show
中へ入ると、暗い城壁に光が走った。問屋の言っていた『城の灯り』だ。
# speaker: narrator
語り手の姿はどこにもない。どこからか、録音の語りが流れ出した。この城の皇帝たちの時代の話だ。
# speaker: narrator
観客の列について歩きながら、アマンが首を振る。
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_019
祖父は堅物でした。結婚も親の決めた縁談で、映画も見ない人だった。こんなものに、祖母を連れてきたはずがない
# speaker: heroine
# voice: gt_delhi_finale_011
でも、一覧の一行目は、ここなんです
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_020
二人が結婚したのは、六十年前ですよ。光のショーなんて、あったはずがない。祖母の思い出は、どこかで混ざってるんです
# speaker: narrator
光が、内謁の間の白いアーチを照らし出した。遠足の子が指さした『楽園』の広間だ。その奥に、まだ人の姿は見えない。

::: quiz gt_delhi_finale_first_show
difficulty: hard
question: アマンは、60年前の城に光のショーなどなかったと言います。レッド・フォートの光と音のショーはいつ始まりましたか？
answer: 1965年。アジアで最初期のこの種のショーの一つとして。
answer: 2023年。城が初めて夜間に公開されたとき。
answer: 1997年。王族の誕生日に向けて城が清掃されたあと。
correct: 1
hint: 新しいショーの前に、半世紀続いた古いショーがあった。
right: レッド・フォートの光と音のショーは1965年に始まり、アジアで最も早い例の一つとされます。六十年前の夜の城の思い出は、作り話ではありませんでした。
wrong: 最初のショーは1965年に始まりました。アジアでも最初期の光と音のショーで、2018年の改修まで約半世紀続きました。
:::

# background: gt_bg_delhi_red_fort_night
{ quiz_correct:
    # speaker: heroine
    # voice: gt_delhi_finale_012
    一九六五年に始まってます。アジアで最初のころの、光と音のショー。カムラさんの記憶は、混ざってなんかいません
- else:
    # speaker: narrator
    案内の係員が、小声で教えてくれた。
    # speaker: gt_delhi_red_fort_guide
    # voice: gt_delhi_finale_battle_delhi_red_fort_guide_002
    最初のショーは一九六五年です。アジアで一番早いころのものですよ
}
# speaker: enemy
# voice: gt_delhi_finale_battle_aman_021
……六十年前。祖母は、十九だ
# speaker: narrator
# photo: gt_album_d113 # photo_caption: 光と音のショー、内謁の間の小さな人影 # photo_with: gt_kamla gt_aman
内謁の間のアーチの下、光の届かない端の段に、ショールの小さな人影が座っていた。膝の上に、香辛料の袋。カムラだ。
# speaker: narrator
すぐ隣は、空いている。カムラはそちらへ顔を向け、誰かと話すように唇を動かしていた。
# speaker: narrator
# photo: gt_album_d114 # photo_caption: 「一分だけ。……待ってください」 # photo_with: gt_aman
駆け出しかけたアマンの前に、{heroine_name}が立った。
# speaker: heroine
# emotion: serious
# voice: gt_delhi_finale_013
一分だけ。……待ってください
# speaker: narrator
# quiet: scene
# bgm: touching_moments_four
録音の語りが途切れた。静かになった広間に、カムラの声が聞こえた。
# speaker: gt_kamla
# leave: gt_kamla
# together: gt_kamla enemy
# voice: gt_delhi_finale_battle_kamla_001
プラカーシュ。あの冬の夜、ここのショーの暗がりで、言ったでしょう。好きだ、って
# speaker: gt_kamla
# leave: gt_kamla
# voice: gt_delhi_finale_battle_kamla_002
暗いから顔が見えない、なんてずるい言い方で。わたしは返事をしなかった。恥ずかしくて。それから六十年、一度も
# speaker: gt_kamla
# leave: gt_kamla
# voice: gt_delhi_finale_battle_kamla_003
あんたのお母さんが縁談を持ってきた日は、わたし、すぐうなずいたくせにね
# speaker: gt_kamla
# pause: 1000
# leave: gt_kamla
# voice: gt_delhi_finale_battle_kamla_004
……わたしも。わたしも、です。遅くなったけど
# speaker: narrator
# together: gt_kamla enemy
アマンが、息を止めた。光が移り、三人の姿が照らし出される。カムラが振り向き、孫を見て、それから{heroine_name}を見た。
# speaker: gt_kamla
# voice: gt_delhi_finale_battle_kamla_005
……あんたが連れてきたの
# speaker: heroine
# voice: gt_delhi_finale_battle_003
はい。黙っていなくなるのは、自由とは違うと思ったから
# speaker: heroine
# voice: gt_delhi_finale_battle_004
カムラさんが何を言いに来たのか、アマンさんは知らないままになるところでした
# speaker: gt_kamla
# voice: gt_delhi_finale_battle_kamla_006
生意気な外国の娘だね
# speaker: narrator
# photo: gt_album_d115 # photo_caption: 空いていた隣に、孫が座る # photo_with: gt_kamla gt_aman
カムラの声は怒っていた。けれど、空いていた隣に孫が座るのを、止めはしなかった。
# speaker: enemy
# local_word: gt_delhi_word_dadi
# voice: gt_delhi_finale_battle_aman_022
ダーディー。……最初から教えて。祖父と、ここで何があったのか
# speaker: narrator
# pause: 1200
長い沈黙のあと、カムラは香辛料の袋を膝から下ろした。
# speaker: gt_kamla
# voice: gt_delhi_finale_battle_kamla_007
千九百六十六年の、冬。……ここ、もっと暗かったのよ
{
- battle_score == 5:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_023
    あなたの読み、全部合ってました。孫の僕より、祖母のことを分かってたみたいだ
- battle_score >= 3:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_024
    いくつか外したけど、たどり着いた。祖母の地図の読み方は、僕には一行もできなかった
- else:
    # speaker: enemy
    # voice: gt_delhi_finale_battle_aman_025
    あなたが間違えたところは、僕が調べて追いついた。……二人で、やっと一人前でしたね
}
# speaker: narrator
# leave: enemy
# leave: gt_kamla
二人はそっと、観客の列へ戻った。背中のほうで、カムラの声が、話の続きをしている。
# speaker: gt_kamla
# leave: gt_kamla
# voice: gt_delhi_finale_battle_kamla_008
そこの二人。明日の朝六時。見送りに来るなら、遅れないで。……来なくてもいいけど
# speaker: heroine
# reaction: heroine,exasperated,sweat
# voice: gt_delhi_finale_015
# photo: gt_album_d116 # photo_caption: 「……嫌われちゃったかな」
……嫌われちゃったかな
# speaker: heroine
# emotion: smile
# voice: gt_delhi_finale_016
でも、言ってよかった。たぶん、わたしにも言えることが一つ増えた
-> END
