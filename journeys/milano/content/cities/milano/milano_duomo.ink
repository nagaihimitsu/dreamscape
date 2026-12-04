INCLUDE modules.ink
-> DONE

// ドゥオモ（ミラノ大聖堂）の場所のファイル（2026-11-13 に1場面1ファイルから移した）。
// 観光案内、通常戦、道中交流（バトルの後と散歩のデートの後の「切れた三本目」）とデート。

::: landmark duomo_milano
name: ミラノ大聖堂（ドゥオモ）
description: 広場で録音中の男が、小さな布を頭からかぶった。
image_asset: duomo_milano_photo
battle: milano_duomo_01
clues: duomo_marble_surface duomo_spire_figures duomo_marble_waterway duomo_original_and_copy duomo_buried_baptistery duomo_donor_register
:::

::: clue duomo_marble_surface
landmark: duomo_milano
kind: hotspot
title: 白一色ではない石の肌
description: 正面の石を見比べると、明るい部分にも淡い色や筋があります。公式資料によると、建設に使われたのは桃色の筋をもつカンドーリアの大理石。写真から産地を断定するのではなく、見える表面と採石場の記録を結びつける手がかりです。
:::

::: clue duomo_spire_figures
landmark: duomo_milano
kind: hotspot
title: 尖塔の上にも、人がいる
description: 尖った輪郭の先を拡大すると、人物像が立っています。建物の屋根をただ尖らせただけではなく、一つずつ彫刻が組み込まれた姿です。写真だけで個々の像の制作年代や、原像か写しかまでは判断できません。
:::

::: clue duomo_marble_waterway
landmark: duomo_milano
kind: document
title: 石の旅は、水の上を通った
description: 大理石は船に載せられ、トーチェ川からマッジョーレ湖へ、ティチーノ川とナヴィリオ・グランデを経て街へ運ばれました。大聖堂近くには石材を降ろす船溜まりもありました。広場の写真に水路は写っていませんが、建物の大きさを支えた道です。
:::

::: clue duomo_original_and_copy
landmark: duomo_milano
kind: document
title: 同じ場所を、別の石が受け継ぐ
description: カレッリ尖塔の聖ゲオルギウス像は、空襲で損傷した原像を守るため、1950年代に写しへ置き換えられました。修復された原像は大聖堂美術館にあります。この尖塔は正面写真では確認できないため、資料として扱います。写しと原像は、屋外の姿を保つ役割と作品を保存する役割を分けています。
:::

::: clue duomo_buried_baptistery
landmark: duomo_milano
kind: document
title: 資料：広場の下の洗礼堂
description: 大聖堂管理財団によると、広場の地下には前の洗礼堂サン・ジョヴァンニ・アッレ・フォンティの跡が残る。新しい大聖堂を建てるために壊され、埋められた。アンブロジウスがアウグスティヌスに洗礼を授けた場所でもある。広場の写真には写っていない。
:::

::: clue duomo_donor_register
landmark: duomo_milano
kind: document
title: 資料：名前を残す名簿
description: 大聖堂管理財団によると、寄付をした人は、希望すれば紙とオンラインの名簿に名前を残せる。石や瓦に名前を刻むのではない。
:::

::: episode milano_duomo_episode
kind: episode
landmark: duomo_milano
battle: milano_duomo_01
title: 無人の広場、一名追加
description: 広場で録音中の男が、小さな布を頭からかぶった。
clear_title: ドゥオモ編 クリア
clear_description: 袖の音を持って、広場を歩き出す。
:::

// 観光案内。
=== duomo_milano_guide ===
# scene: guide
# background: milano_duomo
# speaker: narrator
ドゥオモ広場に出ると、{heroine_name}はスマホを縦にかまえた。画面には、大聖堂のてっぺんまできれいに入っている。
# speaker: heroine
一枚目、何を撮ったと思います？
# speaker: player
大聖堂。今のはさすがに当てられる
# speaker: heroine
# emotion: teasing
はずれ。録音です。帰ってから十秒だけ、ここに戻れるように
# speaker: narrator
再生すると、ごそっ、ごそっ、と布をこする音がした。彼女は自分の袖をにらんだ。
# speaker: heroine
……帰ってから、この上着が着られますね
# speaker: narrator
すぐそばで、もっと大きな布を頭からかぶっている人がいた。
-> END

::: battle milano_duomo_01
title: 無人の広場、一名追加
description: 広場で録音中の男が、小さな布を頭からかぶった。
landmark: duomo_milano
enemy_name: リヴィオ
enemy_title: 十秒を売る録音屋
enemy_description: 広場の音を録って売りたい。失敗した音まで消す癖がある。
quiz: milano_main_duomo_quiz
background: milano_duomo
:::

// ───── バトル（本筋）。1本の流れ（「::: quiz」の欄でクイズ）。
=== milano_duomo_01 ===
# scene: battle
# background: milano_duomo
# speaker: narrator
布の下から棒つきのマイクだけが出ている。先端が彼女の袖を追った。
# speaker: enemy
# cutin: name
# reaction: heroine,surprised,question
悪いが、あと十秒だけここを無人にしてくれ
# speaker: heroine
じゃあ、まずあなたが出ないと
# speaker: narrator
布が持ち上がった。中から出てきた男の鼻に、布目がついていた。
# speaker: enemy
リヴィオ。録音の注文がね、「ミラノの広場、人の気配なし」。注文した奴は、ここに来たことがない
# speaker: player
何時から待ってるんです？
# speaker: enemy
鳩しかいない朝から。あいつらの羽音を消したら、今度は俺の腹が鳴った
# speaker: narrator
彼女は、地下へ下りる見学の入口を指さした。
# speaker: heroine
わたし、あそこも見てきます。広場って、上だけじゃなさそう

::: quiz milano_duomo_q1
difficulty: easy
question: 以前この場所にあった礼拝施設は、なぜ埋められましたか。
answer: 冬の洪水から守るため。
answer: 新しい大聖堂の場所を確保するため。
answer: 週に一度の市場を開く広場を造るため。
correct: 2
hint: 今見えている建物と、見えない遺跡との順序を考えよう。
right: 広場の地下の洗礼堂は、新しい大聖堂を建てるために取り壊され、埋められた。
wrong: 治水も定期市も、施設が挙げる解体の目的とは異なる。 広場の地下の洗礼堂は、新しい大聖堂を建てるために取り壊され、埋められた。
:::

# background: milano_duomo
{ quiz_correct:
# speaker: heroine
地下にも先客がいましたね
- else:
# speaker: heroine
今の聖堂の下にも、その場所を空けてもらった歴史があるんですね
}
# speaker: heroine
空っぽの場所が先にあったと思ってた。ここを空けるために、誰かの建物を片づけたんですね
# speaker: enemy
わざわざ下まで行くのか。足音、録ってもいいか？
# speaker: heroine
わたしの分だけなら。後ろの人の分は、その人に聞いて
# speaker: narrator
二人は見学の入口から、地下へ下りた。

::: quiz milano_duomo_q2
difficulty: medium
question: 広場の下に残る水盤では、かつて何が行われましたか。
answer: 人々が洗礼を受けた。
answer: 訪れた人が衣服を洗った。
answer: 建設職人が石のひびを調べた。
correct: 1
hint: 水の形より、建物を訪れた人の用事に注目。
right: サン・ジョヴァンニ・アッレ・フォンティは洗礼堂。アンブロジウスがアウグスティヌスに洗礼を授けた場所でもある。
wrong: 洗濯場でも石材の試験設備でもなく、中央に洗礼用の水盤が残る。 サン・ジョヴァンニ・アッレ・フォンティは洗礼堂。アンブロジウスがアウグスティヌスに洗礼を授けた場所でもある。
:::

# background: milano_duomo
{ quiz_correct:
# speaker: heroine
あの形で、水に入る人を迎えたんですね
- else:
# speaker: heroine
洗い場かと思ったら洗礼の水盤。誰かにとっては、忘れられない一日だったんだ
}
# speaker: narrator
二人が戻ると、リヴィオはマイクを地面に近づけていた。自分の靴が鳴るので、片足を上げている。
# speaker: player
片方は、まだ地面にありますよ
# speaker: enemy
両方上げる値段は、もらってない
# speaker: heroine
誰の足音か分からなくなっても、誰かがここに来たことは残りますね

::: quiz milano_duomo_q3
difficulty: easy
question: 現在、寄付者がドゥオモの歴史に名前を残せる方法はどれですか。
answer: 新しい入口に名を付ける。
answer: 屋根のタイルに署名する。
answer: 寄付者名簿に名前を載せる。
correct: 3
hint: 残るのは、建物に刻んだ文字とは限らない。
right: 寄付者は希望すれば、紙とオンラインの名簿に名前を載せられる。
wrong: 入口の命名と屋根への署名は、公式が案内するこの登録方法には含まれない。 寄付者は希望すれば、紙とオンラインの名簿に名前を載せられる。
:::

# background: milano_duomo
{ quiz_correct:
# speaker: heroine
名簿の名前は、石には見えない支えですね
- else:
# speaker: heroine
石に彫らなくても、名前を残す本があるんだ。今も続いてるのがいいな
}
# speaker: narrator
十秒がそろいかけた時、広場の端で小さな子が、誰かを探して手を振った。
# speaker: narrator
探されている母親は、こちらのすぐ後ろにいた。彼女が先に気づいた。
# speaker: heroine
あ、こっちだよ！
# speaker: enemy
……九秒半
# speaker: narrator
男は停止ボタンを押した。子が母親に追いつくまで、もう一度は押さなかった。
# speaker: enemy
注文主には人のいない夜を売る。いまのは俺の放送に取っておく。今の声、使っても？
# speaker: heroine
いまのは、あの子に言ったので
# speaker: enemy
了解。なら俺の腹から録り直しだ
# speaker: narrator
彼女のスマホには、赤い録音ボタンが残った。押すのは、次の場所でも間に合う。
-> END

// 道中交流「切れた三本目」（knot の名前 duomo_string が交流のID）。
// ドゥオモの場所（p_duomo）の本筋の後（# priority: +1）：ドゥオモのバトルの結果を閉じた後と、散歩のデート（milano_walk_01）の後。ドゥオモを終えた後だけ。
// 完了すると青いピックをもらう（# on_done: item blue_pick）。「場所を空ける」は「また今度」で、散歩のデートの後にまた会える。
// ピックの行き先：城でピックのないティノにもう会っていれば（flag milano_tino_needs_pick）ダルセナを教え、まだならノラは「城の中庭の子に」と言う。
// 尖塔の上に人物像が立つことは scenes/catalog.json の出典。リヴィオの話には頼らない（デートの後にも読める）。
=== duomo_string ===
# scene: encounter
# title: 切れた三本目
# at: place p_duomo
# priority: +1
# when: episode milano_duomo_episode
# person: milano_nora
# on_done: item blue_pick
# background: milano_duomo
# speaker: narrator
大聖堂の正面の脇で、ギターを抱えた女が弦を張り替えていた。開いたケースは空っぽで、足を止める客もいない。
# speaker: milano_nora
# cutin: name
客はいるよ。上に
# speaker: narrator
女が顎で示した先、尖った塔のてっぺんに、石の人が立っている。あっちの塔にも、こっちの塔にも。
# speaker: milano_nora
ノラ。毎日あの人たちに向かって弾いてる。一度も帰らない客なんて、ほかにいないからね
# speaker: heroine
ほんとだ……。下から見ると、みんなで聴いてくれてるみたい
# speaker: narrator
鈍い音がして、三本目の弦が跳ねた。ノラは予備の袋を歯で開けようとして、袋ごと石畳に落とした。
# speaker: milano_nora
拾うの、私が先だとギターも一緒に落ちる。悪いけど、片方だけ手、貸してくれる？
# speaker: heroine
わたし、ギターのほうを持ちます。……思ったより、軽くない

* [ほどけた弦を押さえます。 # option: coil]
    # speaker: narrator
    丸まる弦を押さえると、ノラの両手が空いた。新しい弦を張り終えると、ケースの隅から青いピックを二枚出した。
    -> duomo_string_pick

* [袋を拾います。 # option: case]
    # speaker: narrator
    袋を拾うと、中から青いピックが二枚こぼれた。
    # speaker: narrator
    ピックも拾い集めて、袋ごとノラに渡した。
    # speaker: narrator
    ノラは袋から新しい弦を出して張り替え、一本だけ鳴らした。
    # speaker: narrator
    それから、二枚のピックのうち一枚をこちらへ押し戻した。
    -> duomo_string_pick

* [少し場所を空けます。 # option: leave]
    # later
    # speaker: narrator
    {heroine_name}がギターを返すと、ノラはそれをケースに寝かせ、やっと両手を空けた。
    # speaker: milano_nora
    場所も助かる。また弾いてるときにね
    # speaker: heroine
    今度ここを通ったら、弦が戻ったか聴いてみよう
    -> END

=== duomo_string_pick ===
# speaker: milano_nora
# item_show: blue_pick
一枚どうぞ。予備が、誰かの本番になる日もあるから
{ cond("flag milano_tino_needs_pick"):
    # speaker: heroine
    あ……城の中庭で、親指で弾いてた子がいた。ケースに、これと同じ形の跡があったの
    # speaker: milano_nora
    ティノだ。あの子、ダルセナの岸でもよく弾いてる。会えたら渡して。私からって言わなくていい
- else:
    # speaker: milano_nora
    城の中庭で小さいギターを弾いてる子がいたら、その子に。いなけりゃ、あなたの
    # speaker: heroine
    渡すかどうかは、会ってから決めようか
}
# speaker: narrator
張り替えた弦が鳴った。塔の上の客は、今日も一人も帰らなかった。
-> END

::: destination milano_duomo_square_walk
name: ドゥオモ広場の散歩
description: 大聖堂の尖塔を見上げ、広場を歩く。
background: milano_walk_landmark
:::

::: date milano_walk_01
kind: normal
title: わたしを探す一枚
description: ドゥオモ広場で、観光写真の隅に自分から写り込む。
min_romance_stage: 1
min_affection: 0
when: episodes milano >= 1
reward_only_once: true
background: milano_walk_landmark
repeatable: false
needs_deferred: false
choice_count: 2
effect_count: 2
allow_after_ending: true
destination: milano_duomo_square_walk
:::

::: memory sound_memory_walk_01
title: わたしを探す一枚
description: 広場を渡って自分から写真に入った。
:::

// デート（本筋）。
// 恋愛の選択は、選択肢のすぐ下の # profile:（と # memory:）。もとの 1場面1ファイルの # effect: と同じ噛み合いと思い出。
=== milano_walk_01 ===
# scene: date
# title: わたしを探す一枚
# background: milano_walk_landmark
# speaker: narrator
ドゥオモ広場で、彼女がカメラを差し出した。自分はポーズを取らず、広場の人の流れに混じるつもりらしい。
# speaker: heroine
大聖堂を撮って。あとでわたしを探せるくらい、小さく
足元の地下には昔の礼拝施設の跡もあるんだって。そこまで写るかな
# speaker: player
人物が主役じゃなくていいの？
# speaker: heroine
いつも撮る係なんです。一枚くらい、たしかにここにいたっていう証拠がほしい
{
- relationship_tone == "strained" || relationship_tone == "reserved":
# speaker: narrator
彼女はストラップを渡すまで、カメラから両手を離さなかった。
- relationship_tone == "romantic_tension" || relationship_tone == "warm":
# speaker: narrator
カメラを渡すとき、彼女は背伸びして、ファインダー越しにこちらをのぞいた。
}

* [「袖だけでも分かる」 # option: first_playful]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # emotion: exasperated
        わたしがここにいたって話だから、袖だけで済まさないで
    - else:
        # speaker: heroine
        # emotion: teasing
        じゃあ腕は振らない。難易度、ちょっと上げます
    }
    -> join_1

* [「どの辺まで歩きたい？」 # option: first_attentive]
    # profile: attentive
    { romance_result == "negative":
        # speaker: heroine
        範囲を決めたら探すのが簡単すぎる。行き先は内緒
    - else:
        # speaker: heroine
        あの境目。地下に前の広場が残ってるって知ると、石の上を歩く足も撮ってほしいな
    }
    -> join_1

* [「一枚だけ僕に任せて」 # option: first_bold]
    # profile: bold
    { romance_result == "negative":
        # speaker: heroine
        一枚だけって言われると緊張する。何枚かにしてくれる？
    - else:
        # speaker: heroine
        うん。一枚だけね。変でも、あとで二人で見る
    }
    -> join_1

= join_1
# speaker: narrator
彼女が広場の人の流れに紛れてから、こちらは大聖堂ごとシャッターを切った。
# speaker: narrator
画面を拡大すると、人の肩と肩の間に彼女がいた。大聖堂を見上げず、こちらを向いて笑っている。
# speaker: heroine
しまった。カメラ見たら普通の記念写真だ

* [「こっちを見た理由を聞く」 # option: second_honest]
    # profile: honest
    # memory: sound_memory_walk_01
    { romance_result == "negative":
        # speaker: heroine
        そこまで理由がある顔してた？　たまたまかもよ
    - else:
        # speaker: heroine
        ちゃんと探してくれてるか、気になった。……探してたね
    }
    -> join_2

* [「次は交代して探して」 # option: second_playful]
    # profile: playful
    # memory: sound_memory_walk_01
    { romance_result == "negative":
        # speaker: heroine
        今日は撮る係をお休みしたいの。もう少しだけ
    - else:
        # speaker: heroine
        見つけるよ。立ち止まって人に道を譲る癖、もう知ってる
    }
    -> join_2

* [「この一枚を送っていい？」 # option: second_attentive]
    # profile: attentive
    # memory: sound_memory_walk_01
    { romance_result == "negative":
        # speaker: heroine
        先に二人で見よう。送るかは、ちょっと考えさせて
    - else:
        # speaker: heroine
        うん。元の大きさで。探すところも家に持って帰りたい
    }
    -> join_2

= join_2
{ relationship_tone_after == "romantic_tension" || relationship_tone_after == "guarded_attraction":
# speaker: narrator
小さな画面を一緒に見るために、肩が触れた。
}
# speaker: narrator
二人は画面を縮めた。小さくなった彼女は、また人の流れに紛れた。それでも今度は、すぐ見つかった。
-> END
