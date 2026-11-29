# エジプト編 周りの仕上げの報告（2026-11-29、周りの仕上げの担当）

元のコミット `23d2391`（`claude/lucid-goldberg-u4fxm2`）から、作業木のブランチで作業した。台本（`stories/places/`）は触っていない。

## 作ったもの

| ファイル | 中身 |
| --- | --- |
| `content/journeys/egypt/glossary/terms.json` | 旅の図鑑の言葉 **31語**（下の表）。写真はどれも `tourism/catalog.json` の既存の写真。言葉そのものの写真でないものは `photoNoteJa` に何の写真かを書いた。説明はどれも40字以内 |
| `content/journeys/egypt/learning/local-words.json` | 旅のことば **16語**（カイロ15・ルクソール1）。どれも台本に出る語。出典は英語版ウィクショナリー（研究資料 文化 A2 の W01〜W25 と、今回開いた3ページ）。エジプト方言の見出しで確かめられない読み・形は `noteJa` に書いた |
| `content/journeys/egypt/shop/catalog.json` | カイロの2着に `termIds: ["eg_term_galabeya"]`（買うとガラベーヤが図鑑に入る）。ほかの項目は変えていない |
| `content/journeys/egypt/travel/cairo.json`・`luxor.json` | 地点の `heroineLinesJa`（カイロ16・ルクソール6地点。一部は行った後のひと言を `episodeCompleted`・`flag` で先に）と、都市の `nightLinesJa`（カイロ5・ルクソール4）だけを足した。宿とツアー専用の地点には書いていない |
| `authoring/journeys/egypt/drafts/periphery-tags.md` | 台本に付ける札の一覧：`# term:`（31語の置く行）・`# local_word:`（16語）・`# photo:`（アルバムの写真44枚の ID・行・説明の案・絵の中身）。写真がなく今回入れなかった言葉7語の説明の案も |
| `authoring/journeys/egypt/drafts/posts/cairo.ink`・`luxor.ink` | SNS の投稿の下書き（ヒロイン10・出会った人13）。**content にはまだ置けない**（下の「残ったこと」） |
| `authoring/journeys/egypt/drafts/posts/people-sns.json` | SNS に出る18人の自己紹介（`sns.introJa`）の案 |

コミット：`7ee2c9d`（content の5ファイル）、この報告と下書きのコミット（ブランチの最後）。

## content:build の結果

- **元のコミット `23d2391` のままで止まる**：`eg_cairo_azhar_park.ink: Unknown memory ... eg_cairo_date_azhar_park_memory`。`romance/presentation.json` に `memories` が2つあり、後の方だけが読まれるため。ほかの担当の作業木に直しのコミットがある（`0f8b3af`・`bd2e1f7`「presentation.json の重なった memories をまとめる」）。**私の作業木では直していない**（私の持ち物でないため）。
- その直し（`bd2e1f7` と同じ4行）を一時的に当てて確かめた結果：**エラーなし**。エジプト編は terms 31・local words 16。注意は、31語の「どの行にも札がない言葉」（札は台本の編集の後に足すため。予定どおり）と、前からある注意（`eg_luxor_depart_again` の until、立ち絵のない人の `# leave:`）だけ。確かめた後、一時的な直しは戻した。

## 旅の図鑑の言葉（31語）と出典

設計 7章の22語のうち、台本に語があり写真もあるもの（ガラベーヤ・アフワ・ファヌース・ファルーカ・ミナレット・オベリスク・セルダブ・スカラベ（心臓のスカラベと2つに分けた））を入れ、台本に出る言葉で足した。

| 言葉ID | 名前 | 分類 | 写真 | 出典（調査の番号） |
| --- | --- | --- | --- | --- |
| `eg_term_ahwa` | アフワ | place | ハーン・ハリーリ（注記） | 文化 S45・W18 |
| `eg_term_fanous` | ファヌース | thing | ハーン・ハリーリ（注記：奥の店先にランタン） | 文化 S58・W17 |
| `eg_term_galabeya` | ガラベーヤ | clothing | ハーン・ハリーリ（注記：左の店先に長い服） | 文化 S51 |
| `eg_term_minaret` | ミナレット | building | イスラーム地区 | main I1 |
| `eg_term_alabaster` | アラバスター | design | シタデル（注記） | main C4 |
| `eg_term_bab_zuwayla` | ズワイラ門 | building | ムイッズ通り（注記） | sub Z1 |
| `eg_term_obelisk` | オベリスク | building | ルクソール神殿 | ルクソール A2-3 |
| `eg_term_serdab` | セルダブ | building | サッカラ（注記） | main Q2 |
| `eg_term_casing_stone` | 化粧石 | building | ダハシュール（注記） | main G5・sub D2 |
| `eg_term_ram_sphinx` | 羊の頭のスフィンクス | design | カルナック | 写真と地点の紹介文（`luxor_karnak`） |
| `eg_term_dream_stele` | 夢の碑文 | thing | 大スフィンクス（注記） | main S1・文化 S01 |
| `eg_term_false_beard` | 付けひげ | clothing | ハトシェプスト（注記） | 文化 S16 |
| `eg_term_heart_scarab` | 心臓のスカラベ | thing | カルナック（注記） | 文化 S56 |
| `eg_term_scarab` | スカラベ | creature | カルナック（注記） | ルクソール A1-1（Digital Karnak） |
| `eg_term_felucca` | ファルーカ | transport | ナイルのファルーカ | sub F2 |
| `eg_term_punt` | プント | place | ハトシェプスト（注記） | ルクソール A4-2 |
| `eg_term_horus` | ホルス | legend | 大スフィンクス（注記） | main S1（観光・考古省） |
| `eg_term_ptah` | プタハ | legend | メンフィス（注記） | main Q4（観光・考古省） |
| `eg_term_amun` | アメン | legend | カルナック（注記） | ルクソール A1 |
| `eg_term_djoser` | ジェセル王 | person | サッカラ（注記） | main Q1・観察1 |
| `eg_term_imhotep` | イムホテプ | person | サッカラ（注記） | main Q1 |
| `eg_term_thutmose_iv` | トトメス4世 | person | 大スフィンクス（注記） | 文化 S03 |
| `eg_term_amenhotep_iii` | アメンヘテプ3世 | person | メムノンの巨像（注記） | ルクソール A5 |
| `eg_term_ramesses_ii` | ラムセス2世 | person | メンフィスの巨像（注記に場所を書かない） | ルクソール A2-3・A3-4 |
| `eg_term_horemheb` | ホルエムヘブ | person | 王家の谷（注記） | main Q5 |
| `eg_term_tutankhamun` | ツタンカーメン | person | 王家の谷（注記） | ルクソール A3-3 |
| `eg_term_howard_carter` | ハワード・カーター | person | 王家の谷（注記） | 文化 S03 |
| `eg_term_mariette` | マリエット | person | エジプト考古学博物館（注記） | main Q4・sub E1 |
| `eg_term_muhammad_ali` | ムハンマド・アリー | person | シタデル（注記） | main C1・C4 |
| `eg_term_sultan_hasan` | スルタン・ハサン | person | イスラーム地区（注記） | main G5 |
| `eg_term_strabo` | ストラボン | person | メムノンの巨像（注記） | ルクソール A5 |

- クイズの答えは先に14本のクイズの問い・正解・解説を一覧にしてから書いた。答えに近い言葉の扱いは `periphery-tags.md` の1の冒頭の表。
- 写真の注記のある言葉は、ゆかりの場所の写真で代わりにしている。言葉そのものの写真（食べ物・ランタン・服・スカラベの像・付けひげの像など）が入ったら差し替えるとよい。

## 品物・服の確かめ（設計 6章・7章と、今のカタログ・台本）

| 品物・服 | 入手 | 贈る・使う | 足りない所・気になる所 |
| --- | --- | --- | --- |
| 夢の碑文の絵はがき（carry） | 到着 `on_done: item` ✓ | 告白のデートで `item_out`、書いたら `eg_cairo_wrote_stele` ✓。持ち物の行も ✓ | なし（使い切らずに持ち帰る作りで設計どおり） |
| 香油の小瓶 | ハーン・ハリーリ（360／600）✓ | 告白のデートは品物でなく `episode`＋`not flag declined` で読む | 読み方は同じ結果になる（買わずに断る道は必ずフラグが立つ）。問題なし |
| カルトゥーシュ | スフィンクスの寄り道（400）✓ | エピローグで `held` を読んで飾る | 設計の「使う」に当たる `# use:` はない（持ったまま）。飾った後も持ち物に残る。意図なら問題なし |
| ファヌース | ハーン・ハリーリ（250）✓ | 南行きの列車で `held` を読んで灯す | 同じく `# use:` はない。2回目以降の南行き（`eg_cairo_depart_again`）では灯さない |
| ターメイヤ | タクシー（2つの道）✓ | ハーテムに `# give:` ✓ | 渡さない道では持ち物に残り続ける（食べ物が残る）。気になるなら、サッカラの後に `# use:` で食べる行を足す案 |
| 厚紙の古い切符（`eg_cairo_ticket_stub`、carry） | カイロの出発（初回）✓ | 使わない記念 ✓ | 設計では「南行きの切符の半券」。台本ではムスタファの昔の切符になった（名前と説明は台本どおりで、カタログも合っている） |
| 北行きの切符の控え（carry） | ルクソールの出発（初回）✓ | カイロのエピローグで `# use:` ✓ | なし |
| 心臓のスカラベ（carry） | カルナックの屋台（150）✓ | 告白のデートで、地の文では主人公に預けるが、**`# give:`・`# use:` の札がない** | 設計は「贈る」。持ち物の状態が「持っている」のまま。告白のデート（`eg_cairo_giza_pyramids.ink` 301〜309）に札を足すかは台本の担当へ |
| 祭りの船の模型（carry） | ルクソールのフィナーレ `on_done: item` ✓ | カイロのエピローグで `# use:` ✓ | なし |
| 刺繍のガラベーヤ・ゆったりしたガラベーヤ（カイロ） | 布の店（1,800／1,500、値切り 1,500／1,250）✓ | — | **衣装の絵がインド編の `anarkali_01`・`kurta_01` の借り物**。エジプトの服の絵が要る。図鑑の言葉は今回 `termIds` で入るようにした |
| 白い綿のガラベーヤ（ルクソール） | **まだ content にない**（下書き `drafts/writers/unit7b-shop-catalog.json`・`unit7b-eg_luxor_cloth_shop.ink`） | — | 衣装の絵 `galabeya_white_01`（`neutral`）が要る。下書きの `termIds` は今回の `eg_term_galabeya` と同じ ID なので、そのまま入れられる |

- お金の効果（カルカデ 40・アフワ 150・心づけ 50・王墓 1,400・寝台の運賃）は台本と設計で合っている。

## 残ったこと

1. **札を台本に足す**：`periphery-tags.md` の1・2のとおり（台本の編集が終わった後に、私に頼まれる予定）。足すまで、31語は「札がない」の注意が出る。
2. **アルバムの絵**：44枚（`periphery-tags.md` の3）。絵ができるまで `# photo:` は足せない（足すと止まる）。
3. **SNS**：`drafts/posts/` の下書きを `content/journeys/egypt/stories/posts/` に移すには、(a) アルバムの絵（ヒロインの投稿）、(b) SNS の絵 `eg_sns_*`（12枚。中身は下書きの各投稿の上に書いた）、(c) 書く人・コメントする人の立ち絵（`characterId`）と `sns.introJa`（案は `people-sns.json`）が要る。今のエジプト編の people には立ち絵が一人もない。ハサンの投稿は「言葉なし」の設計だが、一言の行が要るので「。」の案にした。
4. **写真がなく入れなかった図鑑の言葉7語**（カルカデ・ターメイヤ・シャイ・パピルス・カルトゥーシュ・シーシャ・ウンム・クルスーム）。説明の案は `periphery-tags.md` にある。設計の22語のうち、台本に語がないもの（コシャリ・フール・アエーシ・オム・アリ・バクシーシ）と、クイズの答えに当たるもの（ヘブ・セド・ゲニザ・オストラコン）は入れていない。
5. 旅のことば：設計の18語のうち、台本に出ないもの（マアレシュ・ボクラ・マーシ・バッス・ビルハナ・ウィッシファ・エーシュ）は入れていない。台本に出す場面ができたら、研究資料 A2 の出典で足せる。代わりに台本に出るカルカデ・ターメイヤ・ガラベーヤ・ファヌース・マブルークを入れた。

## メインの会話へ

- `romance/presentation.json` の `memories` の重なりを直すコミット（`0f8b3af`／`bd2e1f7`）を合わせないと、どの作業木でも `content:build` が止まる。
- 心臓のスカラベの「贈る」に札がないこと、ルクソールの服の店が下書きのままなこと、カイロの服の衣装がインド編の借り物なこと（上の表）。
- `node_modules` を本体のリンクで使う作業木では、Ink の確かめの控え（`node_modules/.cache`）を本体・ほかの作業木と共有する。今回の止まり方は控えのせいではなかった（控えを切っても同じ）。
