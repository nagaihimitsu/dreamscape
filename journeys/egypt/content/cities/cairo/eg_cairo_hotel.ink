INCLUDE modules.ink
-> DONE

// カイロの宿の場所のファイル：到着（旅のオープニング）・宿の場面（眠る前のバーの作家、起きた後のナビールの朝の一言、
// 告白の保留の後の朝）・エピローグ（旅の終わり）・彼女の返事のデート。出発（南行きの寝台列車）とカイロへ戻った朝は eg_cairo_depart.ink。
// 設計：journeys/egypt/authoring/drafts/STORY_DESIGN.md の3章「カイロ到着」「宿の場面」「カイロのエピローグ」と5章「彼女の返事」。
// 宿は架空（travel/cairo-settings.json）。受付のナビールも架空の人。

// 到着。cities/cairo/cairo.data.json の city の arrivalStoryId がこの knot を指す。旅の最初の場面で、必ず通る。
// 意図：ルクソールへ行く理由をここで渡す。絵はがきの裏の英文は、夢の碑文の英訳（Wikipedia「Dream Stele」の訳文のとおり）。
// 後半が割れて読めないこと、夢を見た王子の墓が王家の谷にあること（カーターが1902年ごろ見つけた）を、ナビールの言い伝えの口ぶりで渡す。
// 彼女の見せ場は段階1の「どこでもいい」：続きが気になるのに、行き先を主人公に預けてしまう。言葉と指の動きが食い違う。
// ナビールが引き出しの物を渡すのは「気にかけた人」に。退職が近く、引き出しは捨てられる（彼の隠している本音。エピローグで回収）。
=== eg_cairo_arrival ===
# scene: arrival
# person: eg_nabil
# on_done: item eg_cairo_postcard_dream_stele
# background: eg_bg_cairo_hotel
# speaker: narrator
# ambience: eg_amb_tahrir_traffic
# se: car_horn
空港からのタクシーは、最後の角までクラクションを鳴らしていた。
# speaker: narrator
ダウンタウンの古い宿。夜も遅いのに、受付の台には明かりがついている。
# speaker: narrator
白髪の受付係が立ち上がり、胸に手を当てた。
# speaker: eg_nabil
# cutin: name
# local_word: eg_cairo_word_ahlan_wa_sahlan
アハラン・ワ・サハラン。ようこそ、お客さま。受付のナビールでございます
# speaker: narrator
彼は紙の台帳を開き、万年筆で、二人の名前を一字ずつ書き写していく。台の端には、電源の入っていない予約の機械。
# speaker: heroine
# reaction: heroine,surprised,question
手で書くんですね
# speaker: eg_nabil
機械は、忘れますから。……この台に立って四十年。もうすぐ、降りるのですがね
# speaker: narrator
鍵を探して、ナビールが台の下の引き出しを開けた。片方だけの白い手袋、古い真鍮の鍵、色のあせた絵はがきの束。
# speaker: narrator
{heroine_name}の目が、いちばん上の一枚で止まった。砂の中から顔を出した、スフィンクス。
# speaker: heroine
あ……
# speaker: eg_nabil
お客さま、こちらはお忘れ物では……いえ。どなたかの、ずっと前の
# speaker: eg_nabil
誰も取りに来ない物ばかりです。わたくしが辞めたら、たぶん、まとめて捨てられる
# speaker: narrator
# item_show: eg_cairo_postcard_dream_stele
ナビールは絵はがきを抜き出し、台の上で彼女のほうへ向けた。
# speaker: eg_nabil
目を留めてくださった方に、お渡ししたいのです。お嫌でなければ
# speaker: narrator
{heroine_name}が受け取って裏を返すと、誰かの鉛筆の、細い英語が並んでいた。
# speaker: narrator
# letter: note
# translation: わたしのいる聖所の砂が、わたしに迫っている。わたしの望むことをしに、こちらを向け。
The sands of the Sanctuary, upon which I am, have reached me; turn to me in order to do what I desire.
# speaker: narrator
その下は、何も書いていない。余白が、はがきの半分を占めている。
# speaker: eg_nabil
スフィンクスの足もとに、石の碑があるそうです。若い王子が昼寝の夢で、神さまに言われた言葉を彫らせた、と
# speaker: eg_nabil
ただ、碑の後半は割れてしまって、続きは読めないのだとか
# speaker: heroine
# emotion: serious
神さまの『望むこと』の、続きが……ないんだ
# speaker: eg_nabil
夢を見た王子は、のちに王になりました。お墓は南の、ルクソールの王家の谷にございます
# speaker: eg_nabil
夜の寝台列車で、一晩。行って、また戻ってこられますよ
# speaker: heroine
# emotion: smile
続き、気になるね。……でも、どこから回ってもいいよ。行きたい所があったら、そこで
# speaker: narrator
そう言いながら、彼女の指は、はがきの余白を何度もなぞっていた。
-> END

// 【宿・眠る前】バーの作家（道中交流）。エドマンドに初めて会う場面。会った印は頭の # person:（met eg_edmund）。
// 王家の谷の寄り道（ルクソールの担当）と、北行きの寝台列車（同）、タハリールの推理クイズ（博物館の担当）が、この出会いを読む。
// まだ南へ発つ前の夜だけ（# until:）。谷で先に会っていれば流れない（# when: not met）。
// 彼の本音（呪いを信じていない・職人の本は売れなかった）はここでは見せず、「書いては消す」手と「それは使える」の口癖だけを見せる。
// 英語の3択に正誤はない。どれを選んでも、彼女は最後に彼の消した線の数を言う（人をよく見ている彼女）。
=== eg_cairo_hotel_bar ===
# scene: encounter
# title: バーの作家
# person: eg_edmund
# at: hotel cairo_hotel
# priority: -1
# when: time night
# when: not met eg_edmund
# until: seen eg_cairo_depart_first
# background: eg_bg_cairo_hotel_bar
# bgm: late_night_radio
# speaker: narrator
部屋へ上がる前に、宿の小さなバーの前を通った。
# speaker: narrator
奥の席で、白髪まじりの男が一人、手帳に何か書いては、線を引いて消している。
# speaker: narrator
男は顔を上げ、{heroine_name}の手の中の絵はがきに目を留めた。
# speaker: eg_edmund
# unnamed
失礼。そのはがき、スフィンクスだね。裏を見せてもらっても？
# speaker: narrator
彼女が差し出すと、男は眼鏡を額に押し上げて、鉛筆の英語を読んだ。
# speaker: eg_edmund
# unnamed
# term: eg_term_dream_stele
夢の碑文か。……わたしの本には、呪いしか出てこない
# speaker: eg_edmund
# cutin: name
# term: eg_term_tutankhamun
エドマンド・ヘイル。物書きだ。『ツタンカーメンの呪い』の、新しい本を書いている
# speaker: eg_edmund
さて、ここからが呪いの話だ……と言いたいところだが、最後の章が書けなくてね
* [それって、怪談ですか？ # option: ghost_story]
    # rel: spark +1
    # speaker: eg_edmund
    怪談！　いいね。売れる本は、たいてい怪談だ
    # speaker: eg_edmund
    墓を開けた者が、次々に倒れる。読む人は、そういう話にお金を払う
    # speaker: heroine
    # emotion: serious
    本当に、倒れたんですか
    # speaker: eg_edmund
    それは、最後の章で決める
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    決めるものなんだ……
* [呪いじゃなくて、夢ですよ。 # option: dream_not_curse]
    # rel: trust +1
    # speaker: eg_edmund
    ほう。夢と呪いは、別の棚かね
    # speaker: eg_edmund
    王子は夢のお告げで王になり、墓を荒らした者は呪いで倒れる。わたしには、同じ棚の本に見えるが
    # speaker: heroine
    夢は、自分で見るものです。呪いは、誰かにかけられるものだから
    # speaker: narrator
    エドマンドの鉛筆が、手帳の上で止まった。
    # speaker: eg_edmund
    ……ほう。それは使える
    # speaker: heroine
    # reaction: heroine,surprised,question
    使える？
* [これ、誰が書いたんでしょう？ # option: who_wrote]
    # rel: affection +1
    # speaker: eg_edmund
    碑の文かね。それとも、裏の鉛筆か
    # speaker: heroine
    鉛筆のほうです。……その下、何も書いてないから
    # speaker: eg_edmund
    余白か。前の持ち主は、続きを書く前に飽きたか、書けなかったか
    # speaker: eg_edmund
    どちらにしても、物書きの身には耳が痛い
-
# speaker: eg_edmund
近いうちに、わたしも南の谷へ行く。呪いの取材だ。君たちも行くなら、また会うかもしれないな
# speaker: narrator
エドマンドは手帳に戻り、また一行書いて、また線を引いた。
# speaker: heroine
# reaction: heroine,teasing,music
あの人、書いた行より、消した線のほうが多かった
-> END

// 【宿・起きた後】ナビールの朝の一言（毎朝ひとつずつ、5回）。どれも短い。
// 順番の仕掛け：後の回ほど # priority: を小さく（先に）して、前の回を見たこと（# when: seen）を条件にする。
// こうすると、ひと朝に一つだけ流れる（前の回が同じ朝に流れた後は、後の回の番がもう過ぎている）。
// 1回目の「光の朝を」は、彼女の返事のデート（このファイルの最後）が読む。5回目の「引き出しを空にする」はエピローグの前振り。
=== eg_cairo_hotel_morning_greeting ===
# scene: talk
# person: eg_nabil
# at: hotel cairo_hotel
# priority: +6
# background: eg_bg_cairo_hotel
# bgm: morning
# speaker: narrator
朝の受付で、ナビールが台帳の新しい頁に定規を当てていた。
# speaker: eg_nabil
# local_word: eg_cairo_word_sabah_el_kheir
おはようございます。サバーフ・イル＝ヘール
# speaker: heroine
# reaction: heroine,surprised,question
サバーフ……イル＝ヘール？
# speaker: eg_nabil
# local_word: eg_cairo_word_sabah_el_nour
お上手です。返すときは、サバーフ・インヌール。光の朝を、と
# speaker: heroine
# reaction: heroine,happy,sparkle
おはように、光で返すんだ。……サバーフ・インヌール
# speaker: eg_nabil
完璧です。今朝の台帳に、そう書いておきましょう
-> END

=== eg_cairo_hotel_morning_tour ===
# scene: talk
# person: eg_nabil
# at: hotel cairo_hotel
# priority: +5
# when: seen eg_cairo_hotel_morning_greeting
# sources: none
# background: eg_bg_cairo_hotel
# bgm: morning
# speaker: narrator
ナビールが、台の上に手書きの紙を一枚すべらせた。車の絵と、ピラミッドの絵が描いてある。
# speaker: eg_nabil
ダハシュールとメンフィスへ、一日の車を手配できます。運転手は若いが、まじめな男です
# speaker: eg_nabil
ギザの人混みがお好きでなければ、あちらのピラミッドは静かですよ
# speaker: heroine
# reaction: heroine,surprised,sparkle
ピラミッドって、ギザのほかにもあるんですね
# speaker: eg_nabil
ございますとも。この紙の絵より、ずっと立派なのが
-> END

=== eg_cairo_hotel_morning_drawer ===
# scene: talk
# person: eg_nabil
# at: hotel cairo_hotel
# priority: +4
# when: seen eg_cairo_hotel_morning_tour
# sources: none
# background: eg_bg_cairo_hotel
# bgm: morning
# speaker: narrator
台の下の引き出しが、少しだけ開いていた。片方だけの白い手袋が見える。
# speaker: heroine
その手袋も、忘れ物ですか
# speaker: eg_nabil
ええ。昔、夜会に出かけられたご婦人の。必ず取りに戻る、とおっしゃった
# speaker: eg_nabil
……たぶん、もういらっしゃいません。それでも、ここにある
# speaker: heroine
# emotion: worried
捨てられないんですね
# speaker: eg_nabil
捨てるのは、わたくしの仕事ではございませんので。……次の人の仕事です
-> END

=== eg_cairo_hotel_morning_old_days ===
# scene: talk
# person: eg_nabil
# at: hotel cairo_hotel
# priority: +3
# when: seen eg_cairo_hotel_morning_drawer
# sources: none
# background: eg_bg_cairo_hotel
# bgm: morning
# speaker: eg_nabil
この宿の昔の話を、いたしましょうか。この階段を、王さまも、映画の女優も上ったのです
# speaker: heroine
# reaction: heroine,surprised_big,exclamation
ほんとに？
# speaker: eg_nabil
……王さまは、たぶん。女優のほうは、よく似た方を見た、という話で
# speaker: heroine
# reaction: heroine,teasing,music
今、一人減りましたね
# speaker: eg_nabil
昔の話は、毎年すこしずつ立派になります。わたくしの年と同じで
-> END

=== eg_cairo_hotel_morning_last ===
# scene: talk
# person: eg_nabil
# at: hotel cairo_hotel
# priority: +2
# when: seen eg_cairo_hotel_morning_old_days
# sources: none
# background: eg_bg_cairo_hotel
# bgm: morning
# speaker: narrator
ナビールは、台帳の残りの頁を指で数えていた。
# speaker: eg_nabil
この台帳も、あと少しで終わりです。お二人がお発ちになるころ、わたくしも、この台を降ります
# speaker: heroine
# emotion: serious
最後の日は、何をするんですか
# speaker: eg_nabil
引き出しを、空にします。……空にできれば、ですが
-> END

// 【宿・起きた後】告白のデート（ギザ）で「待って」と言われた後、宿で一度眠った朝。
// 彼女の返事のデート（このファイルの最後）を開けるフラグを立てる。保留は、告白のデートで書いた（eg_cairo_wrote_stele）のに、
// 交際も断りもない状態として読む（ギザの担当の告白のデートは、返事にかかわらず eg_cairo_wrote_stele を立てる）。
// エピローグの机で書いたとき（eg_cairo_wrote_at_desk）は告白ではないので読まない（エピローグの後は旅が終わるので、本当は来ない）。
=== eg_cairo_hotel_morning_after_deferral ===
# scene: talk
# at: hotel cairo_hotel
# priority: +1
# when: flag eg_cairo_wrote_stele
# when: not flag eg_cairo_wrote_at_desk
# when: not couple
# when: not rejected
# on_done: set eg_cairo_slept_after_deferral
# sources: none
# background: eg_bg_cairo_hotel
# bgm: morning
# speaker: narrator
# local_word: eg_cairo_word_shai
朝の受付の台に、湯気の立つシャイのグラスが二つ置いてあった。
# speaker: eg_nabil
お連れさまが、早くに降りてこられて。お二人分、と
# speaker: narrator
グラスの下に、小さな紙がはさんである。彼女の字だった。
# speaker: narrator
# letter: note
話したいことがある。屋上で。わたしから言う。
# speaker: narrator
ギザのスフィンクスの前で、彼女は絵はがきを胸に当てて、「少しだけ、待ってて」と言っていた。
-> END

// エピローグ。progression/journey.json のカイロのフィナーレの epilogueStoryId がこの knot を指す。読むと旅が終わる。
// 題：わざと置いていくもの。ナビールの最後の勤めの日。引き出しはほとんど空。
// 彼女は絵はがきを、書いた言葉ごと持って帰る（引き出しに返さない）。代わりに、ルクソールの神さまの舟の模型を「次の、誰かのために」置く
// （なければ北行きの切符の半券、それもなければ何も置かず「次は、わたしが忘れ物を取りに来る」）。忘れ物の引き出しに、初めてわざと置かれた物。
// 告白のデートで書いていなければ（eg_cairo_wrote_stele がない）、ここで、受付の台で書く。中身は見せない（告白ではない）。
// 関係の状態で終わり方を分ける：交際（ナビールの「マブルーク」）・断られた・保留のまま・告白していない。
// お金の支払いは書かない（ゲームが自分で始めるエピローグ）。
// 品物：船の模型・北行きの半券（ルクソールの担当）、カルトゥーシュ（ギザの担当）は、どれも設計 6章の名前で読む。
=== eg_cairo_epilogue ===
# scene: epilogue
# person: eg_nabil
# background: eg_bg_cairo_hotel
# bgm: inner_light
# tint: off
# speaker: narrator
旅の最後の日。荷造りは、もう終わっていた。
{ cond("item eg_cairo_cartouche held"):
    # speaker: narrator
    部屋の鏡の端に、パピルスのカルトゥーシュが立てかけてある。
    # speaker: narrator
    ギザの台地の下の店で、シャイマーに二人の名前を書いてもらった一枚だ。
    # speaker: heroine
    # emotion: smile
    明日には外すけど。今夜だけは、ここが二人の部屋だって、飾っておきたかったの
}
# speaker: narrator
受付へ降りると、ナビールが台の下の忘れ物の引き出しを、底が見えるまで空けていた。
# speaker: eg_nabil
今日が、わたくしの最後の勤めです。お二人が、最後のお客さまになりました
{ cond("flag eg_cairo_wrote_stele"):
    -> written_at_giza
- else:
    -> write_now
}
= written_at_giza
# speaker: narrator
# item_show: eg_cairo_postcard_dream_stele
{heroine_name}は絵はがきを出した。余白には、ギザで彼女が書いた字が並んでいる。
# speaker: heroine
返そうかと、ちょっと思ったんです。引き出しに
# speaker: narrator
言いながら、はがきは彼女の手から離れなかった。
-> take_it_home
= write_now
# speaker: narrator
# item_show: eg_cairo_postcard_dream_stele
{heroine_name}は絵はがきを出した。余白は、来た夜のまま白い。
# speaker: heroine
# emotion: serious
ナビールさん。ペン、お借りしてもいいですか
# speaker: narrator
彼女は台にはがきを置き、余白に、ゆっくり何かを書きはじめた。
* [のぞかずに、書き終わるのを待つ # option: wait_unseen]
    # set: eg_cairo_wrote_stele
    # set: eg_cairo_wrote_at_desk
    # speaker: heroine
    # emotion: smile
    見ないでいてくれて、ありがとう。……書けた
* [何を書いたのか聞く # option: ask_what]
    # set: eg_cairo_wrote_stele
    # set: eg_cairo_wrote_at_desk
    # speaker: heroine
    # reaction: heroine,teasing,music
    内緒。聞かれると、書いたのを消したくなるから
* [ナビールと並んで、台帳の最後の頁を眺める # option: watch_ledger]
    # set: eg_cairo_wrote_stele
    # set: eg_cairo_wrote_at_desk
    # speaker: narrator
    台帳の最後の頁には、二人の名前と、「ルクソール」の行が何本か並んでいた。
    # speaker: heroine
    # emotion: smile
    書けた。……二人とも、こっちを見ないようにしてたでしょ
-
-> take_it_home
= take_it_home
# speaker: heroine
これは、持って帰ります。引き出しには、返さない
# speaker: eg_nabil
それがよろしい。はがきは、ふさわしい方の所へ行きました
{
- cond("item eg_luxor_boat_model held"):
    -> leave_boat
- cond("item eg_luxor_ticket_stub held"):
    -> leave_stub
- else:
    -> leave_nothing
}
= leave_boat
# speaker: narrator
# item_show: eg_luxor_boat_model
彼女は鞄から、小さな木の舟を出した。ルクソールで、ザイナブにもらった神さまの舟だ。
# speaker: heroine
代わりに、これを置いていってもいいですか。次の、誰かのために
* [「いいと思う」 # option: leave_boat_yes]
    # use: eg_luxor_boat_model
    # speaker: heroine
    # emotion: smile
    うん。……持って帰りたい気持ちも、ちょっとあるけどね
* [「持って帰らなくていいの？」 # option: leave_boat_ask]
    # use: eg_luxor_boat_model
    # speaker: heroine
    # emotion: serious
    いいの。神さまだって、年に一度は出かけたんだって。ずっと同じ鞄の中にいるより、次の誰かのところへ行くほうがいい
-
# speaker: narrator
空の引き出しの真ん中に、舟がひとつ置かれた。
-> ledger
= leave_stub
# speaker: narrator
# item_show: eg_luxor_ticket_stub
彼女は手帳から、北行きの夜の列車の半券を抜いた。
# speaker: heroine
代わりに、これを置いていってもいいですか。次に来た誰かが、南へ行きたくなるように
* [「いいと思う」 # option: leave_stub_yes]
    # use: eg_luxor_ticket_stub
    # speaker: heroine
    # emotion: smile
    うん。半券って、片道の半分だもんね。残りの半分は、誰かが使えばいい
* [「持って帰らなくていいの？」 # option: leave_stub_ask]
    # use: eg_luxor_ticket_stub
    # speaker: heroine
    # emotion: serious
    いいの。帰りの列車のことは、ちゃんと覚えてるから
-
# speaker: narrator
空の引き出しの真ん中に、半券が一枚置かれた。
-> ledger
= leave_nothing
# speaker: heroine
# reaction: heroine,exasperated,sweat
代わりに置いていける物、何もないや
# speaker: heroine
# emotion: smile
じゃあ、次は、わたしが忘れ物を取りに来ます。ナビールさんがいなくても
-> ending
= ledger
# speaker: narrator
# se: pen_click
ナビールは台帳を開き、最後の行に、何か書き足した。
# speaker: eg_nabil
わざと置いていかれた忘れ物は、四十年で初めてです
-> ending
= ending
{
- ending_reached:
    # speaker: eg_nabil
    # local_word: eg_cairo_word_mabrouk
    それから……マブルーク。おめでとうございます、と申し上げてよろしいのでしょうね
    # speaker: heroine
    # reaction: heroine,shy,blush
    ……はい。人に言われると、まだ照れますね
    # speaker: heroine
    # emotion: smile
    帰ったら、はがきの続き、もう一枚書こうかな。今度は、二人の分
- cond("rejected"):
    # speaker: heroine
    # emotion: smile
    わたしたち、旅の連れなんです。最後まで、いい連れでした
    # speaker: heroine
    ここまで一緒に来てくれて、ありがとう。……帰る前に、シャイをもう一杯だけ付き合って
- cond("flag eg_cairo_wrote_at_desk"):
    { romance_stage >= 3:
        # speaker: heroine
        # emotion: serious
        はがきに何を書いたか、いつか、声で言うね。……今日じゃないけど
    - else:
        # speaker: heroine
        # emotion: smile
        旅のはじめに、どこでもいいよって言ったでしょ。次の旅は、行き先から、わたしが決める
    }
- cond("flag eg_cairo_wrote_stele"):
    # speaker: heroine
    # emotion: serious
    返事、まだだったね。……帰りの飛行機で言う。ちゃんと、わたしから
- else:
    # speaker: heroine
    # emotion: smile
    旅のはじめに、どこでもいいよって言ったでしょ。次の旅は、行き先から、わたしが決める
}
# speaker: narrator
# se: switch_clunk
ナビールが、台の明かりを消した。
# speaker: narrator
# se: car_horn
窓の下では、来た夜と同じように、クラクションが鳴っていた。
-> END

::: date eg_cairo_date_answer
kind: answer
title: 光の朝を
description: 「待って」と言った次の朝。宿の屋上で、彼女が先に待っている。
min_romance_stage: 2
min_affection: 0
reward_only_once: true
background: eg_bg_cairo_islamic_cairo
repeatable: false
needs_deferred: true
choice_count: 1
effect_count: 1
:::

::: memory eg_cairo_date_answer_memory
title: 光の朝を
description: カイロの宿の屋上で、朝。絵はがきに足した一行を読んでから、彼女が声で言った返事。
:::

// 彼女の返事（kind: answer。needsDeferred）。告白のデート（ギザの担当、eg_cairo_giza_pyramids.ink の eg_cairo_date_confession）で
// 「待って」と言われ、宿で一度眠った朝から（eg_cairo_slept_after_deferral）、昼のうち。場所は宿の屋上。
// 返事は、場面を始めたときの関係の状態で決まる（confession_result：accepted か rejected。もう一度の保留にはならない）。乱数で決めない。
// ギザで書いて読まなかった文の中身は、ここでも言わない（ギザの担当の文と食い違わないように）。彼女は「今朝、一行だけ足した」と言い、
// 足した一行だけを読む（成立のとき）。断るときは「足そうとして、足せなかった」。
// 「サバーフ・イル＝ヘール」は、ナビールの朝の一言の1回目を見ていれば「返事、覚えてる？」で受ける。
// 選択は、返事の後の主人公の返し（1回。choiceCount）。成立の道だけ思い出を残す。
=== eg_cairo_date_answer ===
# scene: date
# title: 光の朝を
# when: flag eg_cairo_slept_after_deferral
# when: time day
# background: eg_bg_cairo_hotel_rooftop
# bgm: morning
# speaker: narrator
宿の屋上には、干した敷布と、古いアンテナと、朝の光があった。
# speaker: narrator
# term: eg_term_minaret
手すりのそばで、{heroine_name}が先に待っていた。屋根の向こうに、ミナレットが何本も立っている。
# speaker: heroine
# emotion: smile
サバーフ・イル＝ヘール
{ cond("seen eg_cairo_hotel_morning_greeting"):
    # speaker: heroine
    # reaction: heroine,teasing,music
    返事、覚えてる？　光の朝を、ってやつ
- else:
    # speaker: heroine
    おはよう、って意味。返すときは、サバーフ・インヌール。光の朝を、だって。ナビールさんに教わったの
}
# speaker: heroine
# emotion: serious
ギザでは、読まないでって言ったよね。待たせて、ごめん
# speaker: heroine
# reaction: heroine,exasperated,sweat
ピラミッドの前だと、何を言っても大げさになりそうで。だから、洗濯物の横にしたの
# speaker: narrator
# item_show: eg_cairo_postcard_dream_stele
彼女は絵はがきを出した。ギザで書いた字の下に、まだ新しいインクの一行がある。
# speaker: heroine
あの続きに、今朝、一行だけ足したの
{ confession_result == "accepted":
    -> yes
- else:
    -> not_now
}

= yes
# speaker: heroine
# quiet: scene
読むね
# speaker: narrator
# letter: note
わたしの望むことは、わたしが言う。あなたの隣で、この先も旅をしたい。
# speaker: heroine
# emotion: serious
好き。……読むだけだと、ずるい気がしたから
# speaker: narrator
屋根の下で、朝のクラクションが一つ鳴った。彼女は笑わずに、こちらを見たまま待っている。
* [「好きだ。ずっと、言いたかった」 # option: say_it_back]
    # memory: eg_cairo_date_answer_memory
    # speaker: heroine
    # reaction: heroine,shy_deep,heart
    知ってた。……うそ、知らなかった。ずっと、だったんだ。待たせたの、わたしだけじゃなかったんだね
* [「その一行、もらってもいい？」 # option: ask_for_the_line]
    # memory: eg_cairo_date_answer_memory
    # speaker: heroine
    # reaction: heroine,teasing_big,music
    だめ。これは、わたしの字だもん。……あなたには、声のほうをあげる。好き。はい、二回目
* [黙って、うなずく # option: nod]
    # memory: eg_cairo_date_answer_memory
    # speaker: heroine
    # reaction: heroine,shy,blush
    うなずくだけ？　……ふふ、いいよ。顔に全部、書いてある
-
# speaker: heroine
# emotion: smile
……ねえ、下に行こう。安心したら、お腹すいちゃった
-> END

= not_now
# speaker: heroine
# quiet: scene
一行、足そうとしたの。……でも、足せなかった
# speaker: heroine
# emotion: serious
好きって書けば、きれいに終わる。でも、それは、わたしの本当の続きじゃなかった
# speaker: heroine
恋人としては、今は、一緒にいられない。これが、わたしの答え
# speaker: narrator
彼女は目をそらさなかった。屋根の向こうで、ミナレットの影が少しずつ短くなっていく。
# speaker: heroine
この旅で隣にいてくれたのは、本当にうれしかった。それは、答えとは別に、ちゃんと本当
* [「言ってくれて、ありがとう」 # option: thank_her]
    # speaker: heroine
    うん。……ここに来るまで、階段、三回くらい引き返したんだ
* [「その余白、まだ空いてるね」 # option: the_space_left]
    # speaker: heroine
    # emotion: smile
    うん。空けておく。急いで埋めるものじゃないから
* [「残りの旅も、いつもどおりで」 # option: as_usual]
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    それ、わたしが言おうと思ってたのに。……うん。いつもどおり、朝のシャイから
-
# speaker: narrator
下の通りで、パンを積んだ自転車が、ベルを鳴らして通っていった。
-> END
