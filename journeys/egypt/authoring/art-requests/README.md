# エジプト編の絵の依頼の記録

絵を描く人に渡した依頼書（`<日付>.md`）を、渡したときのまま置きます。ゲームはこのフォルダを読み込みません。このファイルには、依頼書に書かない開発の記録（絵がどこに入るか、届いたらどうつなぐか、今の仮のもの）を依頼ごとに書きます。行番号は依頼書を作った日のものです。依頼書の書き方と、届いた絵の入れ方は[発注マニュアルの「絵の依頼書」](../../../../authoring/ORDERING_MANUAL.md#5-絵の依頼書)と7章にあります。

## 2026-11-29.md（立ち絵・ヒロインの服・アルバム・SNS・街歩きの背景）

ユーザーの言葉（2026-11-29）「ヒロインと登場人物の声や写真の依頼書なとわを書き、それで終わりとする」の、絵の分です。観光地の写真は Commons の写真を使うので頼んでいません（[発注マニュアルの1章](../../../../authoring/ORDERING_MANUAL.md#1-頼むもの頼まないもの)）。

| まとまり | 枚数 | ファイル名 | 使う所 | つなぐのにコードの変更 |
| --- | --- | --- | --- | --- |
| A 立ち絵 | 27（25人＋ハーテムの表情2）。余裕があれば +3（A-28〜30） | `<人物ID>.png`（ハーテムの表情は `eg_hatem_surprised.png`・`eg_hatem_smile.png`） | 会話の舞台・クイズの相手・SNS の顔 | 要らない |
| B ヒロインの服 | 5 | `<衣装ID>.png` | 服のお店の3着、モスクのスカーフ2通り | 服は要らない。スカーフは要る（下の B） |
| C アルバムの絵 | 44（カイロ32・ルクソール12） | `eg_album_c01`〜`c32`・`eg_album_l01`〜`l12` | 行の `# photo:`、ヒロインの SNS の投稿 | 要らない |
| D SNS の写真 | 12（カイロ9・ルクソール3） | `eg_sns_<名前>_<物>.png` | 出会った人の SNS の投稿 | 要らない |
| E 街歩きの背景 | 2 | `cairo-free-time.png`・`luxor-free-time.png` | 都市の街歩きと夜の画面 | 要らない |

全部で90枚（余裕があれば93枚）。依頼書の番号 C-33〜C-44 はルクソールの `eg_album_l01`〜`l12` です。

### 添える参考の絵

依頼書には何の絵かで書き、ファイルは別に渡す（写しはリポジトリに入れない）。

| 依頼書の書き方 | 渡すファイル |
| --- | --- |
| インド編の立ち絵（香油屋の老人の全身の絵） | `journeys/golden_triangle/authoring/characters/gt_hamid/neutral.png` |
| 今の彼女の立ち絵 | `authoring/characters/heroine/default_01/standing_01/neutral.png`（2048×3072） |
| インド編のアルバムの絵 | `journeys/golden_triangle/content/cities/<都市>/photos/album/gt_album_d054.webp`・`gt_album_j056.webp`（[Krea 2 の手引きの9章](../../../../authoring/KREA2_PHOTO_GUIDE.md)の見本と同じ）を JPEG にしたもの |
| インド編の街歩きの背景 | `journeys/golden_triangle/authoring/backdrops/delhi-free-time.jpg` |
| 「〜の写真（添える）」と書いた実在の場所 | 次の観光写真（出典は `journeys/egypt/content/tourism/catalog.json`）。足りない場所（ズワイラ門の夜・GEM の大階段の窓・時計塔・床屋の門・聖なる池のスカラベ・ハトシェプストのオベリスク・エル＝クルン・アブ・ル＝ハッガーグ・モスク・ルクソールのコルニーシュ・メンフィスの巨像）は Commons で探して URL を渡す |

観光写真の対応：スフィンクス・夢の碑文（C-2・C-28・D-1）→ `cairo_great_sphinx.webp`、GEM（C-4）→ `cairo_gem.webp`、サッカラ（C-5・D-3）→ `cairo_saqqara.webp`、シタデル（C-7・C-19・E-1）→ `cairo_citadel.webp`、アズハル（C-9）→ `cairo_islamic_cairo.webp`、ハーン・ハリーリ（C-10）→ `cairo_khan_el_khalili.webp`、吊り下げ教会（C-13）→ `cairo_coptic_cairo.webp`、イブン・トゥールーン（C-15）→ `cairo_ibn_tulun.webp`、ズワイラ門（C-17）→ `cairo_muizz_street.webp`、ファルーカ（C-18・D-7）→ `cairo_nile_felucca.webp`、アズハル公園（C-19）→ `cairo_azhar_park.webp`、カイロタワー（C-20）→ `cairo_tower.webp`、音と光（C-21）→ `cairo_sound_and_light.webp`、屈折ピラミッド（C-25）→ `cairo_dahshur.webp`、メンフィス（C-26）→ `cairo_memphis.webp`、クフ王のピラミッド（C-27）→ `cairo_giza_pyramids.webp`、考古学博物館（D-8）→ `cairo_egyptian_museum.webp`、カルナック（C-34・C-35）→ `luxor_karnak.webp`、王家の谷（C-37・D-11）→ `luxor_valley_of_kings.webp`、ルクソール神殿（C-38〜C-40）→ `luxor_temple.webp`、熱気球（C-41・D-12）→ `luxor_balloon.webp`、ハトシェプスト（C-42）→ `luxor_hatshepsut.webp`、メムノン（C-43）→ `luxor_memnon.webp`（どれも `journeys/egypt/content/cities/<都市>/photos/tourism/egypt/`）。

### 決めたことと、元の資料との違い

- **主人公**：インド編では、主人公（クオッカ）はアルバムの写真に写る（[Krea 2 の手引きの 5.3](../../../../authoring/KREA2_PHOTO_GUIDE.md)。2026-11-16 の依頼書では、後ろ姿で顔を見せない形）。エジプト編は、[札の一覧](../drafts/periphery-tags.md)の3章の決まり「主人公が撮った写真なので、彼女は後ろ姿・横顔・手もと」に合わせ、どのアルバムの絵にも主人公を描かない。例外は C-16 の井戸の水面の影だけ（彼女と並んでのぞく場面なので、丸い耳の頭の影として）。立ち絵も、インド編と同じく主人公の絵は頼んでいない。
- **彼女の顔**：同じ決まりで、アルバムの絵では正面の顔を描かない（インド編のアルバムとは違う）。C-11 だけ頬と耳の横顔。
- **実在の人**：カーター、王、映画の人、店の実在の人は描かない。王の像・壁画・オベリスクは観光地の物として描く（C-26 の巨像、C-38 の塔門の像）。
- **宗教の服装**：ヒジャブ（髪・耳・首を覆う）は、アマル・シャイマー・ラナ・ハナーン・マナール・ザイナブ（上エジプトの年配の女性の黒い頭の布）と、任意のスカラベ売り。コプト正教のデミアナは髪を覆わず、右の手首の内側の小さな十字の入れ墨と十字架の首飾り。ダリアは髪を覆わない（ガイドの仕事の装い。台本に決まりはなく、依頼書で決めた）。祈る人と、宗教の場面を背景の飾りにする絵は頼んでいない。
- **台本で決まっていなかった見た目は、依頼書で決めた**：服の色（刺繍のガラベーヤ＝ざくろ色、ゆったりした型＝淡い青緑、白）、帽子（刺繍の型だけ帽子なし）、人物の服と持ち物。台本で文に出ている物（ナビールの白い袖口、ムスタファの徽章と鋏、エドマンドのツイードと額の眼鏡と帽子、ターレクのカードの束、ザイナブの杖と袋、ハサンの帳面と鉛筆、マフムードのガラスの棒、ラナの左手の指輪など）は、そのまま描かせた。
- **ラナの指輪**：台本は「左手の薬指に、真新しい指輪」（`eg_cairo_ibn_tulun.ink` 54行）。エジプトでは婚約の間は右手に着け、結婚で左へ移す、と言われることがあるが、調査で確かめていない。絵は台本どおり左手（A-16・D-6）。台本を右手に直すなら、この2枚も直す。
- **アルバムの絵の中身**は、[札の一覧](../drafts/periphery-tags.md)の3章の表の「絵の中身」から作り、次の所だけ変えた。
  - C-11（`eg_album_c11`）：ランタンを持つのは売り子の手（台本 74行「売り子は…屋台の陰にかざした」）。
  - C-15（`eg_album_c15`）：表は「上の段から見下ろす。先を上る彼女の足もと」で、向きが食い違うので、下から数段先の彼女の足もとを見上げる形にした。
  - C-16（`eg_album_c16`）：二つの影は彼女（帽子のつば）と主人公（丸い耳）。段階で「重なる／並ぶ」が分かれるので、1枚で両方に読めるにじみにした（表のとおり）。
  - C-18（`eg_album_c18`）：表は「昼か夕方」。夕方にした。ファルーカのデートは夜にも遊べる（`eg_cairo_nile_felucca.ink` 9行）ので、夜の道の写真としては少しずれる。気になるなら、夜の道では `# photo:` を `cond("time night")` の外に置かない。
  - C-24（`eg_album_c24`）：寝台の個室の天井の1枚だけ。座席の道（`eg_cairo_depart.ink` 253行「膝の上で…一度だけ灯して」）には合わないので、座席の道には `# photo:` を置かない（置くなら別の絵を頼む）。
  - C-42（`eg_album_l10`）：表は「坂を上る二人の小さな後ろ姿」。主人公が撮った写真なので、坂の下に立つ彼女1人の後ろ姿と、坂の上のほかの観光客にした。
  - C-9（`eg_album_c09`）：表の「段の端にリュック（アマルは後ろ姿）」を、電話するアマルが段の端に座る後ろ姿にした（1問目の後の行。説明が答えを先に言わない）。
- **SNS の写真**は、[下書き](../drafts/posts/)の各投稿の上のコメント（`// 絵 eg_sns_…`）の中身から作った。D-11（ハサン）と D-12（マナール）は、同じ物を写すアルバムの絵（C-37・C-41）と見分けがつくよう、時刻と手前の物を変えた。

### A 立ち絵：届いたら

- 置く所：元の PNG を `journeys/egypt/authoring/characters/<人物ID>/neutral.png`（ハーテムの表情は同じフォルダの `surprised.png`・`smile.png`）。配信は `journeys/egypt/content/photos/characters/<人物ID>/neutral.webp`。
- エジプト編にはまだ `journeys/egypt/content/presentation/` がない。インド編の `presentation/characters.json`・`own-artwork.json` と同じ形で作る。
  1. `presentation/characters.json` の `characters` に人物ごとの `id`・`imagePath`（`.webp`）・`placement`（インド編と同じ `{ "x": 50, "bottom": 0, "width": 80, "height": 62, "scale": 1.4, "originX": 50, "originY": 0 }`）・`variants` を書く。
  2. `npm run images:optimize -- --journey egypt --write` で WebP を作る（`characters.json` に書いたパスの絵を作る。[制作ガイドの「基本の衣装・表情の画像を足す」](../../../../authoring/CONTENT_GUIDE.md#基本の衣装表情の画像を足す)）。
  3. `presentation/own-artwork.json` に配信のパスを1行ずつ。
  4. `progression/story.json` の `people` に `characterId`（人物ID と同じ）を足す。SNS に出る人は、同じときに `sns.introJa`（案は [people-sns.json](../drafts/posts/people-sns.json)）も足す。
  5. `npm run content:build`、`npm run dev` の `?character-preview` で大きさと透過の縁を見る。
- `battleCharacters`（クイズの相手）：`eg_cairo_main_great_sphinx_battle`・`eg_cairo_finale_battle` → `eg_dalia`、`eg_cairo_main_gem_battle` → `eg_yahya`、`eg_cairo_main_saqqara_battle` → `eg_hatem`、`eg_cairo_main_citadel_battle` → `eg_said`、`eg_cairo_main_islamic_cairo_battle` → `eg_amal`、`eg_cairo_main_khan_el_khalili_battle` → `eg_mahmoud`、`eg_cairo_main_coptic_cairo_battle` → `eg_demiana`、`eg_cairo_main_dahshur_battle` → `eg_tarek`、`eg_cairo_special_c_ibn_tulun` → `eg_rana`、`eg_cairo_special_b_egyptian_museum` → `eg_edmund`、`eg_luxor_main_karnak_battle` → `eg_abdu`、`eg_luxor_main_valley_of_kings_battle` → `eg_hasan`、`eg_luxor_finale_battle` → `eg_zaynab`。
- ハーテムの表情：`eg_hatem` の `variants` に `{ "emotion": "surprised", "imagePath": "assets/characters/eg_hatem/surprised.webp" }` と `{ "emotion": "smile", … }`。台本は `eg_cairo_saqqara.ink` の `# reaction: enemy,surprised`（192・307行）と `# reaction: enemy,smile`（267行）。ほかの人の `# reaction: enemy,…` は漫符（`exclamation`・`sigh`）だけなので、表情の絵は頼んでいない（インド編の人物と同じく1枚）。人物の `# emotion:` はどの人の台詞にもない。
- `figureScale` の案（見てから決める）：ザイナブ 0.9（小柄で背を丸める）、アマル 0.95、ターレク 1.06、エドマンド 1.04、ムスタファ 1.03。
- 頼んだ人（25人）：`eg_nabil`・`eg_dalia`・`eg_fathi`・`eg_edmund`・`eg_shaimaa`・`eg_yahya`・`eg_hatem`・`eg_ashraf`・`eg_said`・`eg_amal`・`eg_mahmoud`・`eg_karim`・`eg_demiana`・`eg_rana`・`eg_mustafa`・`eg_samir`・`eg_tarek`・`eg_abbas`・`eg_hanan`・`eg_yusuf`・`eg_zaynab`・`eg_abdu`・`eg_hasan`・`eg_manar`・`eg_luxor_cloth_seller`（14行話す店の主人）。余裕があれば：`eg_luxor_scarab_seller`（8行）・`eg_cairo_karkade_seller`（7行）・`eg_cairo_fanous_seller`（7行）。
- 頼まなかった人：`eg_amal_grandmother`（電話の声だけ。12行）、`eg_cairo_tour_guest`（団体の客の声）、`eg_cairo_papyrus_owner`（店の奥の声。1行）。
- **絵を付けると困る所**（つなぐ前に決める）：
  - ファトヒ：大スフィンクスでは無線機の声だけ（`eg_cairo_great_sphinx.ink` 93・149行の `# speaker: eg_fathi`）。`characterId` を付けると、その行から彼がダリアの向かいに立ってしまう。ギザのフィナーレ（`eg_cairo_giza_pyramids.ink` 39行〜）では本人がいるので絵が要る。案：スフィンクスの2行を、絵のない別の人物ID（例 `eg_fathi_radio`、`callJa` 無線の声）にする。声の配役は同じ声にそろえる（`cast.json` で同じモデル）。
  - アマルの祖母：SNS の下書き（`drafts/posts/cairo.ink` の `eg_post_amal_window`）でコメントするが、絵がないと SNS に出せない（`scripts/sns-posts.ts` の `writerProblem`）。絵を付けると、イスラーム地区の `# speaker: eg_amal_grandmother` の行で舞台に立ってしまう。案：(1) 祖母のコメントをやめ、アマルの一言だけにする、(2) 祖母の行を携帯の行（`# phone:`）にして絵を付ける（そのときは祖母の立ち絵を別に頼む）。ユーザーが決める。

### B ヒロインの服：届いたら

- 1着につき絵は1枚。[着替えの作り方](../../../../authoring/COSTUME_GUIDE.md)の `add-costume.py` を1回ずつ実行すると、12表情（今の衣装と同じ `neutral`〜`exasperated` の12）の静止画と動く立ち絵ができ、共通の `content/presentation/characters.json` と `own-artwork.json` に登録される。
  - `galabeya_embroidered_01`：帽子なしなので「髪を残す」（`--head keep-hair`）。
  - `galabeya_loose_01`・`galabeya_white_01`：帽子と髪が今と同じなので「同じ頭」（`--head same`）。
  - `scarf_borrowed_01`・`scarf_own_01`：頭を布で覆うので「髪を残す」。前髪のない頭は今までにない形なので、`check.png` で、表情の顔の前髪が布の上に出ていないか、まばたきの縁を特に見る。うまくいかないときは [動く立ち絵の作り方の 4.](../../../../authoring/LIVE_PORTRAIT_GUIDE.md#4-新しい人物顔の違う衣装に作るとき)。
- **今の仮のもの**：`journeys/egypt/content/shop/catalog.json` の3着は、インド編の衣装を借りている（`eg_galabeya_embroidered` → `anarkali_01`、`eg_galabeya_loose` → `kurta_01`、`eg_galabeya_white` → `salwar_kameez_01`）。届いたら `costume` を `galabeya_embroidered_01`・`galabeya_loose_01`・`galabeya_white_01` に替える（3着ともお店で買う服なので `wardrobe` は書かない）。
- **スカーフ（コードの作業が要る）**：台本 `eg_cairo_islamic_cairo.ink` では、彼女はスルタン・ハサン・モスクの門の前の会話（`eg_cairo_islamic_scarf`、`# at: visit cairo_islamic_cairo`）の途中で布をかぶり、観光案内（`eg_cairo_islamic_cairo_guide`）とアズハルの門の前のクイズ（`eg_cairo_main_islamic_cairo_battle`。アマルが布の端を折る 150〜166行）まで着けたまま。借りるか（灰色）自分のを巻くか（水色。フラグ `eg_cairo_scarf_self`）で布が違う。今の仕組みでは：
  - `wardrobe.scenes`（旅行編の `presentation/characters.json` に書ける）は場面ごとに1着で、フラグで選べない。場面の途中でも着替えられない。
  - 案1（コード）：`wardrobe.scenes` に条件を書けるようにする（例 `{ "costume": "scarf_own_01", "when": "flag eg_cairo_scarf_self" }` と、条件のない `scarf_borrowed_01`）。キーは観光地ID `cairo_islamic_cairo` とバトルID `eg_cairo_main_islamic_cairo_battle`。門の前の会話がこのキーに入るか（`# at: visit` の差し込みの場面の衣装の決まり方）も確かめる。入るなら、布をかぶる前の行から布の姿になるので、会話の頭で布を受け取る流れに直すか、会話の衣装だけは外す。
  - 案2（コードなし）：2枚のうち1枚（例 借りた灰色）を両方の道に使う。水色の道の台詞と見た目が食い違う。
  - どちらにするかはユーザーが決める。それまでは衣装の登録だけして、`wardrobe` は書かない（今は布なしの基本の服で出る）。
  - 布の絵には、手首まで覆う薄い灰色のカーディガンを足した（ハナーンの「モスクに入るとき、女の人は手首から足首まで覆うのが礼儀」と、今の服がひじまでの袖であることに合わせた）。台本には上着の行がない。気になるなら、門の前の会話の地の文に一言足す（声の台本の前に）。
  - シタデルのムハンマド・アリー・モスクとイブン・トゥールーン・モスクでも、台本は靴を脱ぐだけで、布のことを書いていない。布の姿にするかは台本と一緒に決める（今回は頼んでいない）。

### C アルバムの絵：届いたら

- WebP（品質80。インド編と同じ）にして `journeys/egypt/content/cities/<都市>/photos/album/<ID>.webp` に置く。登録も出典も要らない（`own-artwork.json` にも載せない）。1536×1024 で頼んだが、Krea 2 で作るなら 1344×896 でもよい（3:2 ならどちらも枠に合う）。
- 札：[札の一覧](../drafts/periphery-tags.md)の3章の表の行に `# photo: <ID>` と `# photo_caption:`（表の「説明」の案）を書く。行番号はコミット `23d2391` のときのものなので、引用の文で探す。絵を置いてから書く（ない絵を指すと `content:build` が止まる）。
  - `eg_album_c06` は `# photo_show: small`（Thank you の道だけ）。
  - `eg_album_c03` は買う道の `written` の中だけ。`c11` は買う2つの道の両方。`c16` は `cond("stage >= 3")` の両方の道。`c24` は寝台の個室の道だけ（上の「決めたこと」）。
  - 写真の行と品物の札（`# item_show:`）の行は分ける（`eg_album_l08` は 254行の `# item_show:` と別の 252行）。
- Krea 2 で作るとき：この依頼書は人に頼む形。Krea 2 なら [Krea 2 で写真を作るやり方](../../../../authoring/KREA2_PHOTO_GUIDE.md)の形で、`journeys/egypt/authoring/album-photos/00_characters.txt`（エジプト編の人物の外見の英文。まだない）と `<番号>_<名前>_krea2.txt` を作る。彼女の外見の英文は手引きの 5.2 のまま使い、正面の顔にしない書き方を足す。

### D SNS の写真：届いたら

- WebP（品質80）にして `journeys/egypt/content/cities/<都市>/photos/sns/<ID>.webp` に置く（自作の絵なので、登録も出典も要らない）。
- 投稿の下書き `journeys/egypt/authoring/drafts/posts/cairo.ink`・`luxor.ink` は、`journeys/egypt/content/stories/posts/` へ移すと使える。移す前にそろえるもの（下書きの頭のとおり）：ヒロインの投稿の `# images:` のアルバムの絵（C）とその `# photo:` の札、出会った人の SNS の写真（D）、書く人・コメントする人・いいねする人の立ち絵（A の `characterId`）と `sns.introJa`。アマルの祖母のコメントは上の A の「絵を付けると困る所」。
- 点検は [Krea 2 の手引きの9章](../../../../authoring/KREA2_PHOTO_GUIDE.md)の SNS の所（左上の顔アイコンと右下の場所の名前の角、撮った本人・ヒロイン・主人公が写っていないか）。

### E 街歩きの背景：届いたら

- インド編と同じく、元の絵を `journeys/egypt/authoring/backdrops/` に置き（配信しない）、1080×1920 の枠に収めた WebP（品質70）を `journeys/egypt/content/cities/<都市>/photos/backdrops/cairo-free-time.webp`・`luxor-free-time.webp` に置く。
- `journeys/egypt/content/cities/cairo.json`・`luxor.json` に `backdropImagePath`、`presentation/own-artwork.json` にパス。今はどちらの都市も背景がなく、街歩きと夜の画面（休んだ後など）が無地になっている。頼んだ理由はこれ。
- 動く背景にするなら、インド編の [backdrops/README.md](../../../golden_triangle/authoring/backdrops/README.md) の手順（作者の絵から動画を作り、`make_loop.py` で輪にして `backdropVideoPath`）。今回は頼んでいない。

### 頼まなかったもの

- **タイトルの絵**：要らないと判断した。インド編はタイトルにタージ・マハルの観光写真を使っている（`manifest.json` の `titleArt.imagePath` が `assets/tourism/india/agra_taj_mahal.webp`）。エジプト編も、出典つきのギザの写真 `assets/tourism/egypt/cairo_giza_pyramids.webp`（`captionJa` 例「カイロ・ギザ ／ ギザの三大ピラミッド」）を `titleArt` に書けばよい。22:7 に切り抜かれるので、ピラミッドが安全域（[技術設計の「既定背景とタイトルの絵」](../../../../docs/02_TECH_ARCHITECTURE.md#既定背景とタイトルの絵)）に入るかを見て、要るなら `imagePosition` を付ける。
- **会話の背景で写真のないもの**（今は無地の `fallback: neutral`）：`eg_bg_cairo_hotel`・`eg_bg_cairo_hotel_bar`・`eg_bg_cairo_hotel_rooftop`・`eg_bg_cairo_station`・`eg_bg_cairo_night_train`・`eg_bg_luxor_hotel`・`eg_bg_luxor_cloth_shop`・`eg_bg_luxor_station`・`eg_bg_luxor_ferry`（`journeys/egypt/content/romance/presentation.json`）。駅・渡し船・市場は Commons の写真で足りる見込み。架空の宿の中（受付・バー・屋上）と寝台の個室は、写真がなければ描いた絵になる。今回の依頼の範囲（人物・アルバム・SNS）に入れていない。パピルスの店の場面（`eg_cairo_great_sphinx.ink` 225行）は共通の `default_scene`。
- **ミニゲームの絵**：2026-11-30 から、エジプト編のミニゲームを2本、コード（SVG・CSS）で描いて作っている（`drafts/minigames/`）。描いた絵に替えるかは、できたものを見てから決める。

### F 品物のアイコン：届いたら（2026-11-30 に足した）

- WebP にして `journeys/egypt/content/cities/<都市>/photos/items/<品物ID>.webp` に置き、`presentation/own-artwork.json` にパスを足し、`encounters/catalog.json` のその品物に `iconPath` を書く（インド編の品物と同じ）。
- 9品物：`eg_luxor_boat_model`・`eg_luxor_ticket_stub`・`eg_cairo_perfume_vial`・`eg_cairo_fanous`・`eg_cairo_cartouche`・`eg_luxor_scarab_amulet`・`eg_cairo_postcard_dream_stele`・`eg_cairo_ticket_stub`・`eg_cairo_taameya`。
