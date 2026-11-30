INCLUDE modules.ink
-> DONE

// 大スフィンクスの場所のファイル（設計 3章「大スフィンクス（本筋）」・4章・6章）。
// 案内 → 本筋（ダリアの三分の説明に、彼女が台本にない質問をする）→ 寄り道（台地の下の町のパピルスの店のシャイマー）。
// 物語の芯：夢の碑文の後半は割れて読めない（会話の手がかり eg_clue_cairo_stele_broken）。ダリアは三分版に一文だけ自分の言葉を足す。
// ダリアは案内では名前のない「ガイド」（# unnamed）、本筋の名乗りから enemy。上司ファトヒは、ここでは無線の声だけ（フィナーレで顔を出す）。
// スフィンクスの足もとまで近づけるかは未確認（カイロ README）なので、見物の台から石板が見える、までにした。

// 観光案内。tourism/catalog.json の guideStoryId がこの knot を指す。
// 事実：第18王朝にスフィンクスは地平線のホルス（ホルエムアケト）と見なされた（観光・考古省）。頭と胴の傷み方の違いは観察（eg_obs_cairo_great_sphinx_erosion）に任せ、
// ここでは彼女の目に入ったこととして言うだけにした。クイズ（夢の中身・石板の出どころ・跡継ぎか）の答えは言わない。
=== eg_cairo_great_sphinx_guide ===
# scene: guide
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
ギザの台地の東の端。観光バスが何台も並び、乾いた風が、砂を細かく巻き上げていた。
# speaker: narrator
柵の向こうに、スフィンクスが横たわっている。後ろには、カフラー王のピラミッドがそびえていた。
# speaker: heroine
# emotion: surprised
わ……。顔、こっちを見てるみたい
# speaker: narrator
見物の台は、色とりどりの帽子でいっぱいだった。どの団体も、首から無線の受信機を下げている。
# speaker: narrator
近くの客のイヤホンから、女性の声が漏れてきた。驚くほど速い。
# speaker: eg_dalia
# unnamed
# term: eg_term_horus
……第十八王朝のころ、スフィンクスは太陽の神、地平線のホルスと見なされました。では、次へ
# speaker: heroine
# emotion: teasing
今の、一息で何百年も進まなかった？
# speaker: narrator
{heroine_name}は鞄から、宿でもらった絵はがきを取り出した。表には、この顔が写っている。
# speaker: heroine
ほら、前脚の間。板みたいな石があるでしょ。あれが、この絵はがきの裏の言葉の石なんだって
# speaker: narrator
スフィンクスの前脚の間に、石板が一枚立っていた。ここからでは、字までは読めない。
# speaker: heroine
# emotion: serious
後半は割れて、読めないって。……ナビールさんは、そう言ってた
# speaker: narrator
彼女は絵はがきを裏返した。鉛筆の英語の一行の下は、何も書いていない余白だった。
# speaker: heroine
読めない所って、どうしてこんなに気になるんだろう
# speaker: narrator
風がまた砂を運んできて、{heroine_name}は帽子を押さえた。
# speaker: narrator
スフィンクスの首から胴のあたりは、顔よりもずっと荒れて見える。
# speaker: heroine
# emotion: smile
顔だけ、きれいに残ってるね。……ねえ、あの前の団体。ちょっとだけ、説明を聞いてみない？
-> END

// ───── 本筋。battles/catalog.json の eg_cairo_main_great_sphinx_battle の storyId がこの knot を指す。1本の流れ（-> quiz(n) -> でクイズ）。
// 出会い方：ダリアが三分版を終えかけた所で、彼女が「後半には何て書いてあったんですか」と聞く（台本にない質問）。
// 問いごとに状況が動く：1 団体が「取引じゃないか」と乗る／2 説明が三分を超えて上司の無線が鳴る／3「分からない」が答え。
// 結末：団体の客の「めでたしめでたしで」に、ダリアが一文だけ自分の言葉を足す。会社の三分版は変わらない（上司への不満は解けない）。
// 最後にダリアが宿へ伝言を残していいかと聞く（フィナーレの冒頭の伝言の前振り）。王家の谷を先に回っていれば、谷の話を一言。
=== eg_cairo_main_great_sphinx_battle ===
# scene: battle
# on_done: clue eg_clue_cairo_stele_broken
# background: eg_bg_cairo_great_sphinx
# weather: dust
# speaker: narrator
見物の台のいちばん前で、三十人ほどの団体が、一人のガイドを囲んでいた。
# speaker: narrator
四十代くらいの女性。小さなマイクを持ち、腰には無線機。手元の紙に、時間が赤で書き込んである。
# speaker: eg_dalia
# unnamed
# term: eg_term_dream_stele
前脚の間に立つのが、夢の碑文。王子が見た夢を、王になってから彫らせた石です
# speaker: eg_dalia
# unnamed
以上が、この場所の三分です。では、次はバスで——
# speaker: heroine
# emotion: surprised
あの、すみません。割れた後半には、何て書いてあったか、分かってるんですか
# speaker: narrator
団体の何人かが振り返った。ガイドの女性の口が、次の言葉の形のまま止まる。
# speaker: eg_dalia
# unnamed
……後半、ですか
# speaker: narrator
彼女は手元の紙を見た。答えは、そこには書いていないらしい。
# speaker: eg_dalia
# unnamed
後半は、割れてなくなっています。読めるのは、神さまの言葉の途中までです
# speaker: narrator
腰の無線機が、短く鳴った。
# speaker: eg_fathi
# unnamed
次の場所まで、あと何分だ
# speaker: narrator
女性は無線機を見下ろして、つまみを一つ回し、音を絞った。
# speaker: enemy
# cutin: name
……ダリアです。今日の皆さんの案内係。続きは読めません。でも、前半なら話せます
# speaker: enemy
案内書の三分版より、少し長くなりますけど
# speaker: eg_cairo_tour_guest
バスに間に合うなら、いいよ
# speaker: enemy
間に合わせます。……王子は狩りの途中、真昼に、この像の陰で眠りました
# speaker: enemy
夢に神が現れて、言いました。おまえに、地上の王国を与えよう、と
-> quiz(1) ->
# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: eg_cairo_tour_guest
    なんだ。王国と引き換えに、砂掃除か。取引じゃないか
    # speaker: narrator
    団体から笑い声が上がった。ダリアは一瞬だけ目を丸くして、それから、口の端で笑った。
- else:
    # speaker: enemy
    神さまが困っていたのは、砂です。像を少しずつ埋めていく、聖域の砂
    # speaker: eg_cairo_tour_guest
    王国と引き換えに、砂掃除？ 取引じゃないか
    # speaker: narrator
    団体から笑い声が上がった。ダリアも、少しだけ笑った。
}
# speaker: enemy
取引です。言い出したのは神さまのほう、ということになっています
# speaker: heroine
# emotion: smile
神さまのほうから、頼みごとをするんだ。……ちょっと、親しみが湧くかも
# speaker: narrator
ダリアは手元の紙をめくった。裏まで、数字がびっしり並んでいた。
# speaker: enemy
石板は高さ三・六メートル、花崗岩。……ここまでは案内書どおり。ここからが、わたしの好きな所です
-> quiz(2) ->
# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: enemy
    そう、扉の石。裏の穴が、カフラー王の神殿の敷居の穴と、ぴったり合うんです
- else:
    # speaker: enemy
    新しく切った石じゃないんです。裏の穴が、カフラー王の神殿の敷居の穴と、ぴったり合う
}
# speaker: heroine
# emotion: surprised
神さまのお告げを、借りてきた扉の石に彫ったの……？
# speaker: enemy
千年以上前の王の、神殿の入口です。……物を大事にする王さま、とも言えますね
# speaker: narrator
団体の誰かが吹き出した。無線機が、また鳴った。今度は、ダリアも音を絞らなかった。
# speaker: eg_fathi
# unnamed
ダリア。三分は、とっくに過ぎてる
# speaker: enemy
……分かってます。あと一つだけ
# speaker: narrator
ダリアは無線機を腰に戻し、団体ではなく、{heroine_name}の方を見た。
# speaker: enemy
ここからは、案内書にない話です。……この夢、少し都合がよすぎると思いませんか
-> quiz(3) ->
# background: eg_bg_cairo_great_sphinx
{ quiz_correct:
    # speaker: enemy
    分からない。……それが、いちばん正直な答えです
    # speaker: enemy
    三分版には、入れられない答えですけど
- else:
    # speaker: enemy
    兄たちの名前が削られた石板から、兄たちを押しのけて王になった、という説が出ました
    # speaker: enemy
    でも、神に選ばれる話は、当時の王たちがよく使った型でもある。だから、分からない。それが答えです
}
# speaker: eg_cairo_tour_guest
分からない、で終わるのかい。めでたしめでたしで締めてくれよ。写真を撮る間に聞くんだから
# speaker: narrator
何人かが笑い、何人かはもう携帯を構えていた。ダリアは口を開きかけて、一度閉じた。
# speaker: narrator
それから、マイクを持ち直した。
# speaker: enemy
# quiet: line
夢を見たのが本当か、誰にも分かりません。分かるのは、王になった人が、これを彫らせたことだけです
# speaker: enemy
……以上です。三分と、少し
# speaker: narrator
誰かが小さく手を叩いて、それが団体の半分ほどに広がった。
# speaker: narrator
ダリアは頭を下げ、手を挙げて団体をバスの方へ促した。
# speaker: enemy
# local_word: eg_cairo_word_yalla
ヤッラ、皆さん。バスへ
# speaker: heroine
# emotion: worried
……聞いてよかったのかな。案内、長くさせちゃった
# speaker: heroine
# emotion: serious
でも、聞きたかった
# speaker: narrator
列のいちばん後ろで、ダリアが振り返った。
# speaker: enemy
わたしも、言いたかったんです。……ありがとう
{ cond("episode eg_luxor_main_valley_of_kings"):
    # speaker: heroine
    夢を見た王さまのお墓、王家の谷で探したんです。その日は、開いてなかったけど
    # speaker: enemy
    それなら、続きはまだ、どこにもないってことですね
- else:
    # speaker: enemy
    続きを想像するなら、王家の谷へ。夢を見た王の墓も、谷にあります
}
# speaker: enemy
……また台地に来ることがあったら、宿に伝言を残してもいいですか。今度は、三分じゃない案内をしてみたいので
# speaker: narrator
{heroine_name}が宿の名前を言うと、ダリアはそれを手の甲に書きとめた。
# speaker: narrator
それから団体の後を走っていった。腰の無線機が、また鳴っていた。
-> END

// ───── 寄り道（本筋の後、+1）。台地の下の町のパピルスの店。設計 6章 eg_cairo_sphinx_papyrus。出典は scenes/catalog.json（文化 S52・S55）。
// シャイマーは店主に「古代と同じ紙」と言わされている。英語の3択のどれでも、一度絶えて1962年に作り直された紙だと分かる（言い方と、分かり方が違う）。
// 正誤はない。名前のカルトゥーシュ（eg_cairo_cartouche。エピローグで彼女が宿の部屋に飾る：単位1）を買うかは、その後の日本語の選択。
// 払えないときは、買う選択肢を出さずに話を閉じる（cond("money >= 400") で先に分ける）。値段 400 は【仮定】（設計 6章）。
=== eg_cairo_sphinx_papyrus ===
# scene: encounter
# title: 取り戻された紙
# at: visit cairo_great_sphinx
# priority: +1
# person: eg_shaimaa
# background: default_scene
# speaker: narrator
台地を下りた町の通りに、パピルスの店が何軒も並んでいた。
# speaker: narrator
一軒の店先で、若い女性が作業台に向かっている。緑の茎を、刃物で薄く切り分けていた。
# speaker: eg_shaimaa
# unnamed
いらっしゃい。見ていって。……古代と同じ紙です
# speaker: narrator
言い終わるとき、彼女は一度だけ、店の奥をちらりと見た。
* [Is it the same as ancient paper? # option: same_as_ancient # translation: 古代の紙と、同じなんですか。]
    # rel: trust +1
    # speaker: narrator
    女性の手が止まった。刃物を置いて、声を落とす。
    # speaker: eg_shaimaa
    # cutin: name
    シャイマーです。……作り方は同じ。でも、ずっと続いてきたわけじゃないの
    # speaker: eg_shaimaa
    安い紙に押されて、エジプトでは一度、作る人がいなくなった。二百年以上前にね
    # speaker: eg_shaimaa
    それを1962年に、ハッサン・ラガブっていう技師が作り直したの。フランスに渡っていた株を使って
    # speaker: eg_shaimaa
    だから、これはね、取り戻された紙なの
    # speaker: heroine
    # emotion: surprised
    取り戻された……。受け継がれた、じゃなくて
    # speaker: eg_shaimaa
    そう。わたしは、そっちのほうが好き。……店主には、内緒ね
* [Can you show us how? # option: show_us # translation: 作り方を見せてもらえますか。]
    # rel: affection +1
    # speaker: eg_shaimaa
    # cutin: name
    もちろん。シャイマーです。ほら、手を出して
    # speaker: narrator
    薄く切った芯を縦に並べ、その上に、横向きにもう一層。
    # speaker: narrator
    シャイマーは{heroine_name}の手を取って、重ねた芯の上を、軽く叩かせた。
    # speaker: eg_shaimaa
    湿っているうちに叩くと、一枚になるの。あとは押して、乾かして、磨くだけ
    # speaker: heroine
    # emotion: happy
    わ、本当に一枚になってく。……これ、ずっとこうやって作ってきたんですか
    # speaker: narrator
    シャイマーの手が止まった。声が、少し低くなる。
    # speaker: eg_shaimaa
    ずっと、じゃないの。エジプトでは一度、作る人がいなくなった。1962年に、一人の技師が作り直したの
    # speaker: eg_shaimaa
    だから、これは取り戻された紙。……店主には、古代と同じって言えって言われてるけど
* [We'll just watch. # option: just_watch # translation: 見ているだけにします。]
    # speaker: narrator
    女性は肩の力を抜いて、作業に戻った。売り込みの言葉は、もう出てこなかった。
    # speaker: narrator
    しばらくして、店の奥から男の声がした。
    # speaker: eg_cairo_papyrus_owner
    シャイマー！ 古代と同じ紙だと、ちゃんと言ったか
    # speaker: eg_shaimaa
    # cutin: name
    言ったよ！ ……さっき、一回
    # speaker: heroine
    # emotion: teasing
    一回は、言ってましたね
    # speaker: eg_shaimaa
    一回でいいの。本当のことは、見ててくれる人にだけ言うことにしてる
    # speaker: eg_shaimaa
    これはね、一度なくなって、1962年に取り戻された紙。……見ててくれた、お礼
-
# speaker: eg_shaimaa
名前、書いていかない？ カルトゥーシュ。王さまの名前を囲む輪
# speaker: eg_shaimaa
悪いものから名前を守る輪だった、って言われてる
# speaker: eg_shaimaa
カルトゥーシュって呼んだのは、フランスの兵隊。鉄砲の弾の紙の包みに、形が似てたからって
# speaker: heroine
# emotion: surprised
守りの輪なのに、弾の包みの名前……。ちょっと、ひどくない？
# speaker: eg_shaimaa
ひどいでしょ。でも、その名前のまま、世界中に通じちゃった
{ cond("money >= 400"):
    -> offer
- else:
    -> short
}

= offer
# speaker: heroine
# emotion: smile
名前を、守ってもらう輪か。……ちょっと、いいね
* [「二人分、お願いしよう」 # option: buy_cartouche]
    # money: -400
    # item: eg_cairo_cartouche
    -> written
* [「どうしたい？」と彼女に聞く # option: ask_her_cartouche]
    # money: -400
    # item: eg_cairo_cartouche
    # rel: trust +1
    # speaker: heroine
    # emotion: shy
    わたし？ ……書いてもらいたい。頼むのは、わたしからね
    # speaker: heroine
    シャイマーさん。二人の名前、一つずつ、お願いします
    -> written
* [「今日は、見せてもらうだけにしよう」 # option: no_cartouche]
    # speaker: heroine
    うん。いい話、聞けたしね
    -> farewell

= written
# speaker: narrator
# item_show: eg_cairo_cartouche
シャイマーは乾いた一枚に、細い筆で字を二つ置いた。片方に{player_name}、もう片方に{heroine_name}。
# speaker: eg_shaimaa
音を一つずつ、絵の字に置きかえただけ。日本の名前は初めて。……読める人が見たら、笑うかもね
# speaker: heroine
# emotion: happy
ふふ。読めないのに、ちゃんと自分の名前に見える
# speaker: eg_shaimaa
輪は、自分で描くといい。守ってほしい名前を、囲むの
# speaker: narrator
彼女は{player_name}の名前のまわりに、先に輪を描いた。迷いのない、ひと筆だった。
# speaker: heroine
# emotion: teasing
次はそっちの番。わたしの名前、はみ出さないようにね
-> eg_cairo_sphinx_papyrus_ring ->
# speaker: eg_shaimaa
輪は、ちゃんと守るから。……乾くまで、折らないでね
-> END

= short
# speaker: heroine
# emotion: smile
書いてもらうのも、いいね。……でも今日は、見せてもらえただけで十分
-> farewell

= farewell
# speaker: eg_shaimaa
また台地に来たら、寄って。手が止まってたら、本気の話をしてあげる
-> END

// ───── パピルスの店の、名前の輪（2026-11-30）。ミニゲーム「名前の輪」（# minigame: cartouche_ring）。
// シャイマーが細い筆を渡し、彼女が先に主人公の名前の輪を描く。次に主人公が、彼女の名前の輪を描く（紙の上の板に彼女の名前が書いてある）。
// 噛み合いの選択ではない（手伝いの knot の、場面の中の遊び）。結果の選択肢に関係値は付けない（docs/13 4.4）。
// どの結果でも、輪が描かれて乾くのを待つ流れへ戻る（変わるのは数行だけ）。おまかせは closed_ring。
=== eg_cairo_sphinx_papyrus_ring ===
# speaker: eg_shaimaa
筆は細いから、力を入れないで。広げたいほうへ、すっとなぞって
# speaker: narrator
# minigame: cartouche_ring auto closed_ring
{heroine_name}の名前は、輪のないまま、乾いた紙の真ん中で待っている。
* [輪：名前のまわりに、余白をあけて輪が閉じた # option: closed_ring]
    # speaker: narrator
    名前の四つの角が、輪の中にゆったり収まった。シャイマーが、筆の先で輪の端を少しだけ揃える。
    # speaker: heroine
    # emotion: happy
    ……名前が、囲まれてるだけなのに、ちょっと守られてる気がする
* [輪：名前に輪がくっついて閉じた # option: wobbly_ring]
    # speaker: narrator
    輪は閉じた。ただ、名前の端が、輪の線にぎゅっと寄っている。
    # speaker: eg_shaimaa
    狭い輪も、守りは守り。名前のほうが、少し窮屈なだけ
    # speaker: heroine
    # emotion: smile
    窮屈でも、守られてるなら、いいかな
* [輪：名前が輪からはみ出した # option: open_ring]
    # speaker: narrator
    名前の端が、輪の外に出てしまった。シャイマーは笑って、筆の先でもうひと筆、輪を足した。
    # speaker: eg_shaimaa
    最初はみんなそう。足りなければ、足せばいいの
    # speaker: heroine
    # emotion: smile
    足してもらえてよかった。名前だけ置いていかれるところだった
-
->->
