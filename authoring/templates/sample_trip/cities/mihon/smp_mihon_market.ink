// 【任意：推理クイズB】【場所のファイル】見本の朝市（cities/<都市ID>/<接頭辞>_<都市ID>_<場所>.ink）。見本の朝市と人物は架空。
// - この1本に、朝市の観光地の場面（案内・観察・推理クイズB（矛盾追及））を書く。knot の名前＝場面のID（保存に入る）。
//   場面の knot の頭には # scene と書く（種類は書かない）。地図から行く場面には # at:・# priority: を書かない。
// - 1行目は INCLUDE modules.ink（ゲームが用意する呼び口と変数。VAR はここに書かない）、次の行は -> DONE。
//   Inky で1つの場面を見るときは、-> DONE を -> 見たい knot の名前 に一時的に変え、modules.ink の写しを隣に置く。
// - 地図の出来事と同じIDの場面（smp_mihon_special_b_market）が、地図から朝市へ行くと始まる。頭の # observe: mihon_market で
//   観察の欄を開く（段階3c-2）。案内は頭の札のない普通の knot で、その場面が -> smp_mihon_market_guide -> で呼ぶ（段階3b）。
// - この部分（推理クイズB）を外すときは、このファイルごと外す（README の「任意の部分」）。
INCLUDE modules.ink
-> DONE

::: observation mihon_market
name: 見本の朝市
description: パン屋のサラが、街の人は時間を守らないと怒っている。
image_asset: smp_img_mihon_market
clues: smp_obs_mihon_market_rain smp_obs_mihon_market_timer smp_obs_mihon_market_rows
:::

::: clue smp_obs_mihon_market_rain
observation: mihon_market
kind: document
title: 雨の日の休み
description: 朝市は雨の日だけ休む。
:::

::: clue smp_obs_mihon_market_timer
observation: mihon_market
kind: document
title: パン屋の砂時計
description: パン屋は焼き時間を砂時計で計り、パンを一度も焦がしたことがないと言われる。
:::

::: clue smp_obs_mihon_market_rows
observation: mihon_market
kind: document
title: 店の並び
description: 朝市の店の並びは、何代も同じ順番のまま。
:::

::: person smp_mihon_sara
name: サラ
title: 焼き時間にうるさいパン屋
description: 焼きたてを食べてほしいのに、客は好きな時間にしか来ない。待たせるのも待つのも苦手。
:::

// ───── 案内（頭の札のない普通の knot。下の朝市の場面が最初に呼ぶ。段階3b）。
// - 規則は通常の観光案内と同じ：# effect は置かない。選択肢は書ける（段階3a。例は時計塔の案内）。日本語が基本。長さの目安は40行以内（ビルドでは確かめない）。
// - 地図から朝市へ行くと朝市の場面が始まり、最初にこの案内を読む。
// - 最初の行の # photo: は、朝市の絵（public/assets/album/smp_album_market.webp）をアルバムに入れる例（説明の札なし）。
// - 2行目の # term: は、旅の図鑑の言葉（glossary/terms.json の架空の「三時パン」）の札の例。その言葉が初めて出る行の前に置くと、
//   その行で会話の窓の下に写真と1行の説明のカードが出て、旅の図鑑に入る（同じセーブでは二度と出ない）。
// - 3行目は、もう出会った「三時パン」の名前が台詞に出るので、会話の窓の下に名前だけの札が出る例（押すと図鑑の説明が開く。札を出したくない行には # mention: off）。
// - 3行目の # voice: は、台詞の声の例（public/assets/voice/smp_mihon_market_guide_001.mp3。見本用に作った約0.3秒の小さな音で、
//   声の録音ではない）。オフラインで遊ぶE2E（tests/e2e/offline.spec.ts）が、通信のないときにこの声のファイルが届くことを確かめる。
=== smp_mihon_market_guide ===
# background: smp_bg_mihon_market
# speaker: narrator
# photo: smp_album_market
朝市には、色違いの屋根の店が三軒並んでいる。真ん中のパン屋から、焼きたての匂いがした。
# speaker: narrator
# term: smp_term_mihon_sanji_pan
棚には、針の模様を焼きつけた丸い三時パンが並んでいる。
# speaker: heroine
# emotion: happy
# voice: smp_mihon_market_guide_001
わ、三時パンのいい匂い。……でもあの人、なんだか怒ってない？
->->

// ───── 朝市の場面：推理クイズB・矛盾追及（地図から行く場面：地図の出来事と同じID。docs/17 段階2c-2、3c-2）。
// - 頭の札：題 # title:、相手 # person:（最初に書く）。推理の資料と正解は、データファイルの scenes/catalog.json のこの場面の reasoning
//   （kind: "contradiction"）。1本の流れ：クイズの欄（::: quiz）でクイズ、-> reasoning -> が止まる所（資料を選ぶ画面）。
//   ここでは第1問の後・第2問の前に止まる。主張は手伝いの knot <場面>_claim に書き、止まる所の前に -> <場面>_claim -> で流す
//   （手がかり帳の「主張」も、ゲームがこの knot を読んで出す）。追及（ゆさぶり）の文は <場面>_press（手がかり帳の「追及で聞いたこと」）。
//   <場面> は、この knot の名前（smp_mihon_special_b_market。場面のID）。
// - 止まる所から戻ると reasoning_action が "press"（追及）か "evidence"（資料）で、資料なら evidence_result が "success" か "failure"。
//   追及と違う資料の後に -> stop と書くと、止まる所（- (stop)）へ戻って選び直せる（決定35。書かなければ次へ進む）。
//   正しい資料の後は -> stop と書かずに次の問いへ進む（戻ってばかりの流れはビルドが止める）。資料は得点を変えない。
// - 正しい資料（correctClueIds）は1つ。どの資料が正しいかは台詞で明かさない。証拠の判定と3択はゲーム側。
// - 主張は大きすぎる断言にし、資料1枚で崩れるようにする。
=== smp_mihon_special_b_market ===
# scene
# title: 誰も時間を守らない？
# person: smp_mihon_sara
# observe: mihon_market
-> smp_mihon_market_guide ->
-> observe ->
# background: smp_bg_mihon_market
# speaker: smp_mihon_sara
# introduce: smp_mihon_sara
焼きたては今なの。今！　なのに、この街の人は好きな時間にしか来ない
# speaker: narrator
パン屋のサラは、冷めかけた丸パンの籠を抱えていた。
# speaker: heroine
みんな、来られるときに来るんですよね。三時に会おう、って
# speaker: smp_mihon_sara
それよ。あの時計のせいで、街じゅうがのんびりになったの。朝市の始まり方から教えてあげる

::: quiz smp_mihon_market_b_q1
difficulty: easy
question: 朝市はどうやって始まる？
answer: 塔の鐘が鳴る。
answer: 店主たちが手をたたく。
answer: ラジオが時刻を知らせる。
correct: 2
hint: 塔の鐘は時刻を知らせない。
right: 店主たちが手をたたいた合図で、朝市は一斉に始まる。
wrong: 塔の鐘は時刻の合図ではない。朝市は店主たちが手をたたいて始める。
:::

# background: smp_bg_mihon_market
{ quiz_correct:
    # speaker: smp_mihon_sara
    手をたたく合図で始まる。……鐘じゃないって、よく知ってたわね
- else:
    # speaker: smp_mihon_sara
    朝市は、店主たちが手をたたいて始めるの。鐘なんて待っていたら、日が暮れるわ
}
-> smp_mihon_special_b_market_claim ->
- (stop)
-> reasoning ->
{ reasoning_action == "press":
    -> smp_mihon_special_b_market_press ->
    -> stop
}
{ evidence_result == "failure":
    # background: smp_bg_mihon_market
    # speaker: smp_mihon_sara
    その資料で、誰かが時間を守っていると言える？　わたしの『誰も』は、まだ崩れないわ
    # speaker: heroine
    この資料じゃ足りないみたい。時間を計る道具が書いてあるものを探そう
    -> stop
}
# background: smp_bg_mihon_market
# speaker: narrator
サラは資料を読むと、自分の店の棚をふり返った。砂時計が、ちょうど落ちきるところだった。
# speaker: smp_mihon_sara
……これ、わたしのことじゃない。でも、まだ答えは聞いてないわよ

::: quiz smp_mihon_market_b_q2
difficulty: easy
question: パン屋はパンの焼き時間をどう計る？
answer: 塔の時計で。
answer: 隣の人に聞いて。
answer: 砂時計で。
correct: 3
hint: 塔の時計は止まっている。
right: パン屋は砂時計で焼き時間を計っている。
wrong: 塔の時計は止まっているので使えない。パン屋は砂時計で計る。
:::

# background: smp_bg_mihon_market
{ quiz_correct:
    # speaker: smp_mihon_sara
    砂時計で計る。一度も焦がしたことがない。……時間を守ってる人、ここにいたわ
- else:
    # speaker: smp_mihon_sara
    わたしは砂時計で焼き時間を計ってるの。塔の時計なんて、最初から使ってないわ
}
# speaker: heroine
塔の時計がなくても、時間の計り方はあるんですね

::: quiz smp_mihon_market_b_q3
difficulty: easy
question: では、この街の人は時間を守る？
answer: 守る。それぞれのやり方で。
answer: 守らない。誰も。
answer: 町長だけが守る。
correct: 1
hint: 朝市の合図とパンの焼き時間を思い出す。
right: 手の合図や砂時計など、それぞれのやり方で時間を守っている。
wrong: 誰も守らないわけではない。朝市の合図や砂時計のように、それぞれのやり方で守っている。
:::

# background: smp_bg_mihon_market
{ quiz_correct:
    # speaker: smp_mihon_sara
    それぞれのやり方で守ってる。……わたしが怒ってたのは、時計じゃなくて冷めたパンね
- else:
    # speaker: smp_mihon_sara
    街の人は、手の合図や砂時計で時間を守ってる。誰も守らないなんて、言いすぎだったわ
}
{
- quiz_score == 3:
    # speaker: smp_mihon_sara
    決めた。焼き上がりは『砂時計三回分』って札に書く。来られる人は、そのときに来ればいい
    # speaker: heroine
    # emotion: happy
    わたし、三回目に来ます。焼きたて、食べたいので
- quiz_score == 2:
    # speaker: smp_mihon_sara
    一つは外れたわね。でも、札は書いてみる。砂時計なら、誰が見ても分かるもの
- else:
    # speaker: smp_mihon_sara
    どっちが正しいかより、パンが冷めないことの方が大事。……次は焼きたての時間に来て
    # speaker: heroine
    はい。今度はちゃんと、間に合うように来ます
}
-> END

=== smp_mihon_special_b_market_claim ===
# background: smp_bg_mihon_market
# speaker: smp_mihon_sara
時計が止まってから、この街では誰も時間を守らなくなった。一人残らず、よ！
->->

=== smp_mihon_special_b_market_press ===
# background: smp_bg_mihon_market
# speaker: smp_mihon_sara
誰も、よ。だから焼きたてを出しても、いつも冷めてから売れるの
# speaker: heroine
……一人残らず、ですか。朝市の中にも、時間を計っている人はいませんか
->->
