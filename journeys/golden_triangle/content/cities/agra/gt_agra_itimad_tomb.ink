INCLUDE modules.ink
-> DONE

// イティマード・ウッダウラ廟の場所のファイル（2026-11-10 に新しい書き方へ形を移した）。
// バトル（対決）は、このファイルの最後の knot。

::: landmark agra_itimad_tomb
name: イティマード・ウッダウラ廟
description: 川向こうの静かな岸に建つ、色の石をはめ込んだ白い墓廟。木陰に、請願書を抱えた元教師がいる。
image_asset: gt_img_agra_itimad_tomb
battle: gt_agra_main_itimad_tomb_battle
observation: false
clues:
:::

::: episode gt_agra_main_itimad_tomb
kind: episode
landmark: agra_itimad_tomb
battle: gt_agra_main_itimad_tomb_battle
title: 署名をください
description: 「ベビー・タージ」と言ったせいで、元教師に請願書への署名を迫られる。
clear_title: 自分の一文で署名する
clear_description: 盛られた一行には署名しなかった。代わりに書いた短い一文が、請願書の一番上に留められた。
:::

// 観光案内。
=== gt_agra_itimad_tomb_guide ===
# scene: guide
# background: gt_bg_agra_itimad_tomb
# speaker: narrator
# term: gt_term_e_rickshaw
# term: gt_term_cow
電動リキシャでヤムナー川の橋を渡ると、町の音が一段遠くなった。対岸の道は細く、牛がのんびり横切っていく。
# speaker: heroine
# reaction: heroine,smile,music
# voice: gt_agra_itimad_tomb_guide_001
# photo: gt_album_a032 # photo_caption: 川を一本越えただけで
川を一本越えただけで、急に静か。タージの近くの賑やかさが、うそみたい
# speaker: narrator
# term: gt_term_bhutta
門の前の露店で、水と、焼いたとうもろこしを売っている。客は、ほとんどいない。
# speaker: narrator
門をくぐると、庭の奥に白い墓廟が座っていた。タージよりずっと小さい。
# speaker: narrator
けれど、壁一面に、色のついた石で模様が描かれている。
# speaker: heroine
# reaction: heroine,surprised,sparkle
# term: gt_term_parchin_kari
# voice: gt_agra_itimad_tomb_guide_002
# photo: gt_album_a033 # photo_caption: 絵の具じゃない、石の花
あ……模様が、絵の具じゃない。石がはめ込んであるんだ。花も、瓶も、ぜんぶ石
# speaker: narrator
# term: gt_term_jali
近づくほど細かくなる模様に、{heroine_name}の歩幅が小さくなる。窓には、石の格子がはまっていた。
# speaker: heroine
# voice: gt_agra_itimad_tomb_guide_003
# photo: gt_album_a034 # photo_caption: 石なのに、レースみたい
格子を通った光が、床に模様を作ってる。石なのに、レースみたい
# speaker: narrator
彼女はガイドブックを開き、この墓の説明を探した。見出しの横に、小さく通称が書いてある。
# speaker: heroine
# reaction: heroine,happy,music
# voice: gt_agra_itimad_tomb_guide_004
# photo: gt_album_a035 # photo_caption: 通称、ベビー・タージ
通称、ベビー・タージ、だって。かわいい名前。……確かに、タージを小さくしたみたいだもんね
# speaker: narrator
# term: gt_term_neem
# photo: gt_album_a036 # photo_caption: ニームの木の下の白髪の女性 # photo_with: gt_vimla
庭の隅のニームの木の下で、白髪の女性が一人、布の手提げを膝に置いて座っていた。その目が、こちらを向いた気がした。
-> END

::: battle gt_agra_main_itimad_tomb_battle
title: 署名をください
description: イティマード・ウッダウラ廟で「ベビー・タージ」と口にしたら、元教師に請願書への署名を迫られた。三つの主張のうち、一つだけ盛ってある。
landmark: agra_itimad_tomb
enemy_name: ヴィムラー先生
enemy_title: 墓の名誉を回復したい元教師
enemy_description: ヒンディー語の教師を三十八年。この墓が「タージの赤ちゃん」と呼ばれることに怒っている。三年かけて集めた署名は、四十二人分。
quiz: gt_agra_main_itimad_tomb_quiz
background: gt_bg_agra_itimad_tomb
portrait: abstract
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== gt_agra_main_itimad_tomb_battle ===
# scene: battle
# background: gt_bg_agra_itimad_tomb
# speaker: narrator
# leave: enemy
{heroine_name}は墓廟の前で振り返り、白い壁の色の石の模様を、もう一度見上げた。
# speaker: heroine
# reaction: heroine,happy,sparkle
# voice: gt_agra_main_itimad_tomb_001
やっぱり、『ベビー・タージ』って感じ。名前どおり、かわいい
# speaker: gt_vimla
# unnamed
# leave: gt_vimla
# voice: gt_agra_main_itimad_tomb_battle_vimla_001
# photo: gt_album_a037 # photo_caption: 「ベビーではありません！」 # photo_with: gt_vimla
ベビーではありません！
# speaker: narrator
ニームの木陰から、サリー姿の女性が立ち上がった。
# speaker: narrator
白髪をきっちり結い、布の手提げを肩にかけている。
# speaker: narrator
手提げから、紙の束がのぞいていた。
# speaker: enemy
# cutin: name
# voice: gt_agra_main_itimad_tomb_battle_vimla_002
ヴィムラーです。ヒンディー語の教師を三十八年。今は、この墓の名誉回復をしています
# speaker: heroine
# reaction: heroine,surprised,sweat
# voice: gt_agra_main_itimad_tomb_002
め、名誉回復……？
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_003
この墓は、誰の赤ちゃんでもない。娘が、亡くなった両親のために建てたものです。それを『タージの赤ちゃん』だなんて
# speaker: narrator
ヴィムラーは紙の束から一枚を抜き、ペンと一緒に、クリップボードごと差し出した。観光局宛ての請願書。
# speaker: narrator
案内板の「ベビー・タージ」を外してほしい、という内容だった。
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_004
署名を。名前と国名だけで結構です
# speaker: heroine
# emotion: serious
# voice: gt_agra_main_itimad_tomb_003
あの……読んでからでも、いいですか？
# speaker: narrator
# photo: gt_album_a038 # photo_caption: 署名の前に読む人 # photo_with: gt_vimla
ヴィムラーの手が止まった。教師の目で、{heroine_name}を上から下まで見る。
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_005
署名の前に読む人は、珍しいわね。……どうぞ。三つ、主張を書いてあります
# speaker: narrator
一つ目の主張。この墓は、タージ・マハルの赤ちゃんではない。先に建てられたのは、こちらである。

::: quiz gt_agra_itimad_before_taj
difficulty: easy
question: 請願書には「この墓はタージの赤ちゃんではない。こちらが先にできた」とあります。それは本当ですか？
answer: いいえ。タージが完成したあとに、小さな写しとして建てられた。
answer: はい。タージ・マハルの工事が始まるおよそ4年前に完成していた。
answer: 両方とも同じ年に建てられたので、誰にも分からない。
correct: 2
hint: この廟は1622年から1628年にかけて建てられた。タージ・マハルの着工は、そのあと。
right: イティマード・ウッダウラ廟は1622〜28年に建てられ、タージ・マハルの着工の約四年前に完成しました。「タージの赤ちゃん」どころか、先輩にあたります。
wrong: この廟は1622〜28年の建造で、タージ・マハルの工事が始まる約四年前に完成していました。小さな写しではなく、先に建った墓廟です。
:::

# background: gt_bg_agra_itimad_tomb
{ quiz_correct:
    # speaker: enemy
    # em: 先輩
    # voice: gt_agra_main_itimad_tomb_battle_vimla_006
    よろしい。先輩を赤ちゃん呼ばわりしていたのは、世間の方なの
- else:
    # speaker: enemy
    # em: こちらが先
    # voice: gt_agra_main_itimad_tomb_battle_vimla_007
    いいえ、こちらが先。タージの工事が始まる四年前に、もう完成していたの。世間が順番を逆にしているのよ
}
# speaker: narrator
二つ目の主張は、ここに眠る人についてだった。
# speaker: narrator
{heroine_name}が『イティマード……』と読み上げかけると、ヴィムラーが先に言った。
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_008
# term: gt_term_itimad_ud_daula
イティマード・ウッダウラは名前じゃなくて称号。『国家の柱』という意味。どんな人だったか、分かる？
# speaker: heroine
# voice: gt_agra_main_itimad_tomb_004
えっと……偉い人、ですよね
# speaker: enemy
# reaction: enemy,sigh
# voice: gt_agra_main_itimad_tomb_battle_vimla_009
偉くなった人、よ。最初から偉かったわけじゃない。そこが大事なの
# speaker: narrator
ヴィムラーは墓廟を見上げた。授業中、一番聞いてほしいところで声を落とす先生のように。

::: quiz gt_agra_itimad_who_lies_here
difficulty: medium
question: ここに妻とともに葬られている、イティマード・ウッダウラとは誰ですか？
answer: ムガルの宮廷に来て、政権の最高位まで昇りつめたペルシアの貴族。
answer: のちにタージ・マハルを設計した建築家。
answer: 結婚によって王家の一員となった、ジャイプールのラージプートの王子。
correct: 1
hint: 「イティマード・ウッダウラ」は名前ではなく称号。遠い国から来た男に与えられた。
right: 眠っているのはミールザー・ギヤース・ベグ。ホラーサーン出身のペルシア人貴族で、アクバルの時代にムガル宮廷へ来て、政権の頂点まで上りました。娘が皇妃ヌール・ジャハーンです。
wrong: ここに眠るのは、ペルシアから来て宮廷の頂点まで上ったギヤース・ベグです。イティマード・ウッダウラは彼の称号で、娘のヌール・ジャハーンが両親のためにこの廟を建てました。
:::

# background: gt_bg_agra_itimad_tomb
{ quiz_correct:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_010
    そう。遠い国から来て、自分の力で上った人。その娘が皇妃になって、両親のためにこれを建てた。いい話でしょう
- else:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_011
    # term: gt_term_nur_jahan
    ペルシアから来た貴族よ。宮廷に来て、自分の力で一番上まで上った。その娘が、皇妃ヌール・ジャハーン
}
# speaker: heroine
# emotion: smile
# voice: gt_agra_main_itimad_tomb_005
建てたのも、建ててもらったのも、自分の足で来た人たちなんですね
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_021
分かってきたじゃない。白い大理石で覆った最初の墓も、石をはめ込む模様も、全部こっちが先
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_022
タージは、それを大きくしただけ
# speaker: narrator
三つ目の主張は、一番下に、一番大きな字で書いてあった。
# speaker: narrator
# letter: note
# term: gt_term_nur_jahan
この墓を建てた皇妃ヌール・ジャハーンは、タージ・マハルの設計にも関わった
# speaker: narrator
{heroine_name}のペンが、紙の上で止まった。ヴィムラーがその手元をのぞき込む。
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_013
どうしたの。三つとも事実よ。署名して

::: quiz gt_agra_itimad_unsupported_claim
difficulty: hard
question: 請願書の主張のうち、歴史の裏付けがないものはどれですか？
answer: 白い大理石で覆われた、最初のムガルの墓廟である。
answer: その石の象嵌は、タージ・マハルの象嵌細工よりも先に作られた。
answer: ヌール・ジャハーンは、タージ・マハルの設計もした。
correct: 3
hint: 三つのうち二つは、この廟そのものについての話。一つだけ、別の建物の話を盛っている。
right: 白大理石で覆われた最初のムガルの墓であることと、象嵌がタージの先駆けであることは資料で裏付けられます。一方、ヌール・ジャハーンがタージ・マハルを設計したという記録はありません。
wrong: 裏付けがないのは「ヌール・ジャハーンがタージ・マハルも設計した」という主張です。白大理石と象嵌の二点は、この廟の確かな特徴です。
:::

# background: gt_bg_agra_itimad_tomb
{ quiz_correct:
    # speaker: heroine
    # emotion: serious
    # voice: gt_agra_main_itimad_tomb_006
    # term: gt_term_shah_jahan
    三つ目だけ、資料で確かめられないと思います。タージは、シャー・ジャハーンの建物ですよね
- else:
    # speaker: narrator
    {heroine_name}が迷っていると、ヴィムラーは自分から目をそらした。三つ目の行を、指で隠すように。
}
# speaker: enemy
# reaction: enemy,sweat
# voice: gt_agra_main_itimad_tomb_battle_vimla_014
# photo: gt_album_a039 # photo_caption: 止まったペン、「盛ったの」 # photo_with: gt_vimla
……知ってるわよ。盛ったの
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_015
本当のことだけ書いても、誰も読まない。三年集めて、署名は四十二人。大きく書いたら、少しは足を止めてくれるかと思って
# speaker: heroine
# voice: gt_agra_main_itimad_tomb_007
でも、一つ盛ったら、ほかの二つまで疑われちゃいます。せっかく、本当なのに
# speaker: narrator
ヴィムラーは長いこと黙っていた。先生に赤ペンを入れられた生徒みたいな顔だった。
# speaker: heroine
# voice: gt_agra_main_itimad_tomb_008
この紙には署名できません。……でも、白い紙を一枚もらえますか
# speaker: narrator
# photo: gt_album_a040 # photo_caption: 白い紙の、短くて強い一文 # photo_with: gt_vimla
{heroine_name}は新しい紙に短く書き、下に自分の名前と国名を添えた。
# speaker: narrator
# letter: card
この墓は、娘が両親のために建てた。タージ・マハルより先に。
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_016
……あなたの文の方が、短くて強いわね。元ヒンディー語教師として、悔しい
{
- battle_score == 3:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_017
    満点。うちのクラスにいたら、学級委員にしてたわ。……反論ばかりしてくる学級委員にね
- battle_score == 2:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_018
    三問中二問。悪くない。間違えたところは、署名する前に読んだから気づけたのよ
- else:
    # speaker: enemy
    # voice: gt_agra_main_itimad_tomb_battle_vimla_019
    点数は低いけれど、署名の前に読んだ。それだけで、この三年で一番の人よ
}
# speaker: narrator
# photo: gt_album_a041 # photo_caption: 線を引かれた三つ目の行、そして発音の授業 # photo_with: gt_vimla
ヴィムラーは新しい紙を、請願書の一番上にクリップで留めた。
# speaker: narrator
一番大きな字の三つ目の行は、ボールペンで一本、線を引かれていた。
# speaker: enemy
# voice: gt_agra_main_itimad_tomb_battle_vimla_020
それから、あなた。さっきの『イティマード』、発音が違います。イッ、ティ、マード。はい、繰り返して
# speaker: heroine
# reaction: heroine,teasing,music
# voice: gt_agra_main_itimad_tomb_009
……授業、始まっちゃった
-> END
