// 【任意：地図から行く場面】【場所のファイル】時計塔の下の広場（架空の街・人物）。統一の場面（docs/17）段階2b の例。
// - # at: を書かない場面は、地図から行く場面か、ほかの場面の # then: <場面> で続く場面。地図から行く場面は、データファイル
//   （mihon.data.json）の travel の events に、場面と同じIDの出来事を書く（地点・時間・入場料はそこに書く）。
// - # on_done: count <名前> は、場面を終えるたびに数を1つ足す。条件 count <名前> >= N で読む（終えた回数。この場面の中では、
//   今回の分はまだ足されていない）。
// - # then: <場面> は、場面を終えるとすぐその場面へ続ける（同じ都市の、# at: のない場面）。続く場面の前後には、
//   # at: scene <場面> で場面を置ける（負の数は前、正の数は後）。
// - 題（# title:）のある地図から行く場面は「話」：始まりに題名の札、初めて終えたときに「完」、前回までのあらすじにも出る。
// - 都市クリアの札（# on_done: clear、選択肢の # clear）は、この見本では使っていない（見本の街のクリアは都市フィナーレ）。
INCLUDE modules.ink
-> DONE

// ───── 地図から行く場面。何度でも行ける（# repeat: always）。行くたびに数 smp_mihon_square_walks が1つ増える。
=== smp_mihon_square_walk ===
# scene
# title: 広場のひと回り
# repeat: always
# on_done: count smp_mihon_square_walks
# sources: none
# background: smp_bg_mihon_clock_tower
# speaker: narrator
時計塔の下の広場を、二人でゆっくりひと回りした。
{ cond("count smp_mihon_square_walks >= 2"):
    # speaker: heroine
    # emotion: happy
    これで三度目。……石畳の欠けたところ、もう全部覚えちゃった
- else:
    # speaker: heroine
    鳩が、時計塔の影の中だけを歩いてる。日なたは暑いのかな
}
* [「鐘が鳴るまで、待ってみよう」 # option: wait_bell]
    # then: smp_mihon_square_bell
    # speaker: heroine
    うん。あのベンチ、ちょうど空いてるよ
* [「今日は、ここまでにしよう」 # option: walk_home]
    # speaker: heroine
    うん。また来ようね
-
-> END

// ───── # then: で続く場面。地図には出ない。
=== smp_mihon_square_bell ===
# scene
# title: ベンチで待つ鐘
# sources: none
# background: smp_bg_mihon_clock_tower
# speaker: narrator
ベンチに並んで座ると、時計塔の影が、少しずつ二人の足もとへ伸びてきた。
# speaker: heroine
針は動かないのに、影はちゃんと動くんだね
-> END

// ───── 続く場面の後（# at: scene <場面>、# priority: +1）。
=== smp_mihon_square_bell_after ===
# scene
# at: scene smp_mihon_square_bell
# priority: +1
# sources: none
# background: smp_bg_mihon_clock_tower
# speaker: narrator
結局、鐘は鳴らなかった。それでも、帰り道の二人は少しだけ口数が多かった。
-> END
