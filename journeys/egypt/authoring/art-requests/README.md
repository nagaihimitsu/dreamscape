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

- **主人公と彼女の顔（2026-12-10 に取り消した）**：この依頼書の C（アルバムの絵）は、[札の一覧](../drafts/periphery-tags.md)の3章にあった「主人公が撮った写真なので、彼女は後ろ姿・横顔・手もと」に合わせ、主人公を描かず、彼女の正面の顔も描かない形で書いた。この決まりは、札の一覧を作った担当がユーザーに聞かずに決めたもので、2026-12-10 のユーザー判断「その決まりは絶対に消せ」で消した（[場面の選び方の8章](../../../../authoring/ALBUM_SCENES_GUIDE.md#8-消した決まり2026-12-10)）。この依頼書と 2026-12-07.md の C の「描かないもの」の顔・ヒロイン・撮った人は、この決まりから来ている。立ち絵は、インド編と同じく主人公の絵は頼んでいない。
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
- Krea 2 で作るとき：この依頼書は人に頼む形。Krea 2 なら [Krea 2 で写真を作るやり方](../../../../authoring/KREA2_PHOTO_GUIDE.md)の形で、`journeys/egypt/authoring/album-photos/00_characters.txt`（エジプト編の人物の外見の英文。まだない）と `<番号>_<名前>_krea2.txt` を作る。彼女の外見の英文は手引きの 5.2 のまま使う（ここにあった「正面の顔にしない書き方を足す」は、2026-12-10 に消した。上の「主人公と彼女の顔」）。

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

## 2026-12-07.md（作り直し「上り舟と下り舟」の追加：立ち絵・アルバム・SNS・品物・会話の背景）

2026-12-07 の作り直し「上り舟と下り舟」（[設計](../drafts/remake_20261207/DESIGN.md)・[場面の計画](../drafts/remake_20261207/SCENE_PLAN.md)・[アルバムの写真の表](../drafts/remake_20261207/PHOTOS.md)・SNS の下書き [cairo.ink](../drafts/posts/cairo.ink)・[luxor.ink](../drafts/posts/luxor.ink)）の今の台本に要る絵のうち、2026-11-29.md の絵では足りない所だけを頼んだ。同じ日の続きの作業で、描く人に渡す前に仕上げた（下の「[仕上げ](#仕上げ2026-12-07同じ日渡す前)」）。2026-11-29.md は渡したまま変えない。前の依頼の項目を今も使うか・やめるか・この依頼で替えたかは、下の「[2026-11-29.md の扱い](#2026-11-29md-の扱い)」の表。この節を書いた日、前の依頼の絵はまだ1枚も届いていない。

この節では、前の依頼の項目を「11-29 の A-16」、この依頼の項目を「12-07 の A-13」のように書く。記号は前の依頼と同じ種類の絵に同じ文字を使い、会話の背景を新しく G にした。B（ヒロインの服）と E（街歩きの背景）は前の依頼のまま使えるので、この依頼にない。

| まとまり | 枚数 | ファイル名 | 使う所 | つなぐのにコードの変更 |
| --- | --- | --- | --- | --- |
| A 立ち絵 | 32（31人＋ラシードの2枚目） | `<人物ID>.png`（ラシードの2枚目は `eg_rashid_cane.png`） | 会話の舞台・クイズの相手・SNS の顔 | 要らない（ラシードの2枚目は、場面ごとの服の登録だけ） |
| C アルバムの絵 | 20（カイロ16・ルクソール4） | `eg_album_c33`〜`c48`・`eg_album_l13`〜`l16` | 行の `# photo:`、ヒロインの SNS の投稿 | 要らない |
| D SNS の写真 | 10（カイロ7・ルクソール3） | `eg_sns_<名前>_<物>.png` | 出会った人の SNS の投稿 | 要らない |
| F 品物のアイコン | 5 | `<品物ID>.png` | 持ち物の一覧、品物を受け取る・渡す場面 | 要らない |
| G 会話の背景 | 6 | `eg_bg_cairo_bakery.png`・`eg_bg_cairo_hotel_lobby.png`・`eg_bg_cairo_night_train.png`・`eg_bg_cairo_night_train_seat.png`・`eg_bg_cairo_hotel_rooftop.png`・`eg_bg_luxor_cloth_shop.png` | パン屋の推理クイズCとエピローグ／宿の中の場面／南行きの夜行列車（寝台と座席）／彼女の返事の屋上／ルクソールの布屋 | 要らない（背景の登録と、場面の背景の札を替えるだけ） |

全部で73枚。依頼書の C の番号は ID の順：C-1〜C-16 が `eg_album_c33`〜`c48`、C-17〜C-20 が `eg_album_l13`〜`l16`。D は D-1 `eg_sns_rana_night_sky`、D-2 `hazem_fake_boat`、D-3 `rashid_shelf`、D-4 `manager_shelf`、D-5 `samir_corridor`、D-6 `adly_shelf`、D-7 `salah_first_bread`（ここまでカイロ）、D-8 `hazem_seat`、D-9 `rashid_berth`、D-10 `captain_dawn`（ルクソール）。描く順は F を先にした（舟の形を品物の絵で決め、C・D・G の舟の参考の絵にする）。A-16 は A-2 の後（A-2 を参考の絵にする）。

### 添える参考の絵

依頼書には何の絵かで書き、ファイルは別に渡す（写しはリポジトリに入れない）。

| 依頼書の書き方 | 渡すファイル |
| --- | --- |
| インド編の立ち絵（香油屋の老人の全身の絵） | `journeys/golden_triangle/authoring/characters/gt_hamid/neutral.png` |
| インド編のアルバムの絵（夜の室内の1枚） | 2026-11-29.md と同じ（`journeys/golden_triangle/content/cities/delhi/photos/album/gt_album_d054.webp`・`cities/jaipur/photos/album/gt_album_j056.webp` を JPEG にしたもの） |
| インド編の品物の絵（結婚式の案内のカードの絵） | `journeys/golden_triangle/content/cities/delhi/photos/items/gt_delhi_aman_wedding_invitation.webp` を PNG にしたもの |
| インド編の街歩きの背景 | `journeys/golden_triangle/authoring/backdrops/delhi-free-time.jpg` |
| 品物のアイコンの白い帆の舟（F-1）・帆を下ろした舟（F-3） | 届いた 12-07 の F-1・F-3（C・D・G を描く前に渡す） |
| 「〜の写真（添える）」と書いた実在の場所 | 観光写真（出典は `journeys/egypt/content/tourism/catalog.json`）：ハーン・ハリーリ（C-1・D-6）→ `cairo_khan_el_khalili.webp`、大スフィンクス（C-5）→ `cairo_great_sphinx.webp`、ギザの三大ピラミッド（C-13・G-1）→ `cairo_giza_pyramids.webp`、ファルーカ（C-12・F-1・F-3）→ `cairo_nile_felucca.webp`、ルクソールの川岸と西岸の山（C-17・C-18・D-10）→ `luxor_corniche.webp`、ルクソール神殿（C-19）→ `luxor_temple.webp`、イブン・トゥールーン（D-1）→ `cairo_ibn_tulun.webp`（どれも `journeys/egypt/content/cities/<都市>/photos/tourism/egypt/` か `journeys/egypt/content/photos/tourism/egypt/`）。足りないものは、次の「Commons の写真」の行 |
| Commons の写真（ファイルは添えず、URL を渡す。仕上げの日に検索で見つけたページで、写真ごとの作者と使用条件は、描く人が参考に見るだけなので確かめていない） | ナズレット・エル＝サンマンの路地とそこから見たピラミッド（C-6・G-1）→ https://commons.wikimedia.org/wiki/Category:Nazlet_el-Samman 。町のパン屋とパン（C-15・D-7・G-1）→ https://commons.wikimedia.org/wiki/File:Eish_baladi.jpg ・ https://commons.wikimedia.org/wiki/File:Baladi_bread.JPG （れんがの窯の写真は見つからなかった）。上エジプト駅のホームと夜行列車（C-7）→ https://commons.wikimedia.org/wiki/Category:Ramses_Station ・ https://commons.wikimedia.org/wiki/Category:Egyptian_National_Railways 。カイロタワーから見た夜景（C-9）→ https://commons.wikimedia.org/wiki/Category:Views_from_Cairo_Tower 。ダウンタウンの古いホテル（G-2）→ https://commons.wikimedia.org/wiki/Category:Windsor_Hotel,_Cairo （外観だけ）・ https://commons.wikimedia.org/wiki/File:Egyptian_hotels_Ltd.,_Cairo._Semiramis_Hotel,_interior._The_main_lounge_LOC_matpc.02919.jpg （1920年ごろのラウンジ）。寝台車の個室（G-3）→ https://commons.wikimedia.org/wiki/Category:Sleeping_cars_interiors （エジプトの寝台車の中の写真は見つからなかった）。屋上から見たミナレットの町（G-5）→ https://commons.wikimedia.org/wiki/File:Cairo_is_the_city_of_a_thousand_minarets.jpg 。ルクソールの市場（G-6）→ https://commons.wikimedia.org/wiki/File:Luxor_Souq_R01.jpg ・ https://commons.wikimedia.org/wiki/Category:Commerce_in_Luxor |
| 「〜の写真」とだけ書いたもの（添えなくてもよい） | アエーシ（C-3）、寝台列車の通路と個室（D-5・D-9）、夜行列車の座席と窓の畑（D-8）、アラビア語の新聞（F-5）、列車の座席の車両（G-4）。渡すなら Commons で探す |
| この依頼の A-2（A-16 に）・A-11（A-31 に）・A-12（A-30 に）・A-26（A-27 に） | 届いたその絵（A-16・A-27・A-30・A-31 は、親や1枚目が届いてから描いてもらう） |
| 前の依頼の C-31（G-5 に） | 届いた 11-29 の C-31。まだなら、依頼書の文だけで描ける |

### 決めたことと、元の資料との違い

- **頼んだ範囲**：今の台本の本筋の人（ハーゼム・ラシード・パン屋のサイード・サラーハ・ムーサ・アドリー・宿の支配人・ヤーシーン・船長マフムード）、前の依頼に有効な絵のないクイズの相手（ペトラ・ワーエル・ラシャ）、見た目が変わった人（ラナ・ムスタファ・エドマンド）。SNS に出る人は、この15人と、前の依頼で使える立ち絵でそろう（下の A）。ハサン（11-29 の A-25）は、台本の呼び方が「帳面」から「記録簿」に変わっただけで、黒い表紙の厚い本と鉛筆の絵はそのまま合うので、頼み直していない。
- **彼女の上着（2026-12-07 に、この依頼を頼んだ作業の中で決めた）**：彼女は上着を着ない（今の立ち絵と [写真を作るやり方の 5.2](../../../../authoring/KREA2_PHOTO_GUIDE.md) のとおり、白い長いワンピース・薄い灰色の野球帽・胸の高い所に斜めにかけた細い黒いボディバッグ・黒い平らなサンダル）。舟と手紙は、どの絵でも、この胸の小さな黒いバッグから出し入れする（舟の帆の先がのぞいてよい）。PHOTOS.md の「決まり」の上着の行、「ユーザーが決めること」の上着、c40 の札の行は、この判断に合わせて直した。依頼書では、どの絵にも上着を描かせず、袖は白いワンピースのひじまでの袖にし、C-12（`eg_album_c44`）には口の開いたバッグの端を描かせた。台本の地の文の「上着の内ポケット」「上着の上から」「ポケットから舟を出し」は、声の作業の後に「胸のバッグ」に直した（地の文だけで、声の付く台詞は変えていない。夜行列車の「上着を膝にかけて」は「帽子を脱いで膝にのせ」にした）。モスクの布の絵（11-29 の B-4・B-5）の薄い灰色のカーディガンは、モスクに入るための別の決め事なので、そのまま。
- **舟の見た目**：PHOTOS.md の「決まり」のとおり（手のひらほどの木の模型、上りは白い帆を高く上げ、帆柱から舳先へ細い本物の縄と小さな結び目、下りは帆をたたんで小さな櫂を下ろす、どちらも舳先に細い線の目）。帆の形は、ナイルの帆かけ舟（ファルーカ）の、斜めの長い帆げたに張った三角の帆にした。横腹の縄の縫い目は、彼女の舟（上り1。2011年に弟子が縫い直した）だけに描かせ、帆を下ろした舟（F-3）には描かせない。偽の舟（D-2）は、同じ形で、綱が帆に描いてあるだけの安い作りにした。
- **台本で決まっていなかった見た目は、依頼書で決めた**（年齢・服の色・髪・持ち物の形）。台本の文に出る物はそのまま描かせた：
  - ハーゼム（28）：アイロンのきいたシャツ（`eg_cairo_hotel.ink` 28行）、上着とポケット（座席の切符：`eg_luxor_karnak.ink` 119行。入れ替えの朝に「上着の内側から」舟を出す）、肩の布の鞄、名刺。上着は安くて少し大きい砂色にし、C・D の袖口もそろえた。
  - ラシード（74）：白い口ひげ・仕立てのいい背広・白く埃をかぶった靴・帽子・ハンカチ（`eg_cairo_hotel.ink` 313・401行、`eg_cairo_depart.ink` 206・736・742行など）。眼鏡はかけない（[場面の計画](../drafts/remake_20261207/SCENE_PLAN.md)の16章で、ムニールを厚い眼鏡にして見分けたのに合わせた）。背広は薄い灰色の麻、帽子は薄い灰色のフェルトにした。
  - サイード（63）：日焼け、パンの籠、親指の付け根から手首への白い傷（`eg_cairo_hotel.ink` 549行。どちらの手かは書いていないので右手にした）、粉、窯の木のへら。立ち絵に自転車は入れない。
  - サラーハ（45）：きちんと分けた髪、上着のボタンを一番上まで、胸に抱えた分厚い帳面、細い鉛筆（`eg_cairo_depart.ink` 273行、`eg_luxor_hotel.ink` 259・268行、`eg_luxor_depart.ink` 338・348行）。帳面は黒い布張りにした。11-29 の A-25 のハサンの「黒い表紙の厚い記録簿」と色が同じだが、二人は同じ場面に出ない。
  - ムーサ（20）：ひょろりとした若い男、靴を見る（`eg_cairo_depart.ink` 959・980行）。
  - アドリー（52）：太った男、膝の薄い本（娘の練習帳。`eg_cairo_khan_el_khalili.ink` 149行）。立ち絵は、ほかの人と同じく立ち姿にした（台本では店の奥の椅子に座っている）。
  - 支配人（55）：黒い上着、胸の札（`eg_cairo_hotel.ink` 47行。字は描かせない）。
  - ヤーシーン（10）：紐の先の、帆をたたんだ小さな舟、シャツの裾で拭く（`eg_cairo_nile_felucca.ink` 72・306行）。
  - 船長マフムード（57）：帽子（`eg_luxor_temple.ink` 51行）。白い船長の帽子と生成りのガラベーヤにして、11-29 の A-20 のアッバース（灰青のガラベーヤ・頭の白い布）と見分ける。
  - ペトラ（64、ドイツ。[拡張の設計](../drafts/EXPANSION_DESIGN.md) 175行と `eg_cairo_serapeum.ink` 141行）：白い髪、手帳を顔に近づけて目を細める、紐を十字に掛けた靴の箱ほどの平たい紙の箱、白い札とペン（130・185・223行）。眼鏡はかけない（目を細める台本に合わせた）。
  - ワーエル（44。拡張の設計 209行）：ポロシャツ、案内書を両手で持つ（`eg_luxor_hatshepsut.ink` 136・158行）。
  - ラシャ（34、小学校の先生。拡張の設計 244行）：手を叩いて拍子を取る座長（`eg_luxor_deir_el_medina.ink` 110行）。台本に頭の布の決まりはなく、からし色のヒジャブにした。
  - ラナ（26）：携帯の空港の出発の案内を開いては閉じる（`eg_cairo_ibn_tulun.ink` 149・151行）。11-29 の A-16 の珊瑚色のヒジャブと服はそのまま使い、婚約の指輪をなくし、姿勢を携帯を見下ろす形にした。
  - ムスタファ（69）：紐でくくった新聞の束、いちばん上が旗のように半分開く、髪をなでつける（`eg_cairo_depart.ink` 395・427行）。同じホームにいるラシード（白い口ひげ・帽子）と見分けるため、口ひげと帽子はなしにした。
  - エドマンド（56）：11-29 の A-4 の顔・服・帽子はそのまま使い、顔と姿勢を、跳ねるように振り向いてボールペンを短い剣のように構える、ツイードの上着がひと回り大きく見える、に替えた（`eg_cairo_egyptian_museum.ink` 164・174行）。
- **ラシードの杖**：ルクソールの王家の谷では「杖がわりの傘」（`eg_luxor_valley_of_kings.ink` 362行）、ルクソールで右の足首をくじいてからは「杖」と白い布（`eg_luxor_depart.ink` 183行、ギザのフィナーレ・パン屋・エピローグ）。立ち絵は、どの場面でも大きく外れないよう、杖がわりに突いた長い傘にし、足首の布は描かせない。足首の後の姿を別の絵にするかは、下の「ユーザーが決めること」。C-13（`eg_album_c45`）と D-9（`eg_sns_rashid_berth`）は足首の後なので「細い焦げ茶の杖」にした。
- **台本の食い違い（絵には関わらない。直した）**：ハーゼムのシャツが、着いた日は「アイロンのきいたシャツ」（`eg_cairo_hotel.ink` 28行）なのに、入れ替えの朝に「シャツに、アイロンがかかっている。初めて見た」だった。立ち絵は 28行に合わせ、入れ替えの朝の文を「アイロンがかけ直してある。初めて会った日と同じくらい、ぴんとしていた」に直した。
- **宗教の服装**：ヒジャブはラナ（前の依頼のまま）とラシャ（この依頼で決めた）。ペトラは外国の旅行者で髪を覆わない。
- **アルバムの絵の中身**は PHOTOS.md の各 ID の「絵」から作り、次の所だけ変えた。
  - C-1（`eg_album_c33`）：左手の携帯は背の端だけにした（PHOTOS.md のとおり）。舟の縫い目を足した（彼女の舟なので）。
  - C-2（`eg_album_c34`）：ハーゼムの袖口を、立ち絵と同じ砂色の上着と白いシャツにした。彼女は隣に座る形（膝だけ）。
  - C-4（`eg_album_c36`）：下の端のコップは、持ち上げたまま止まった手にした（天井を見上げる視点で、卓の上のコップは入らないため）。
  - C-6（`eg_album_c38`）：看板の形・色・目の位置（右の端）を G-1 のパン屋の看板とそろえた（同じ店）。
  - C-7（`eg_album_c39`）：柱のそばの老人の服を、12-07 の A-14 のムスタファにそろえた。
  - C-13（`eg_album_c45`）：光は左から差す夕日にした（夕日の方を向くとピラミッドも舟も逆光になるため）。
  - C-17（`eg_album_l13`）：PHOTOS.md の「日に焼けた手が一本入ってもよい」は、人を描かない方に決めた（描く人に選ばせない）。
  - C-19（`eg_album_l15`）：写しの線は、台本の「白い紙に、彫りの線が灰色に浮かび上がった」（`eg_luxor_temple.ink` 411行）に合わせ、灰色の線にした。F-4 の写しも同じ。
- **SNS の写真**は、下書きの各投稿の上の「// 絵」のコメントから作った。D-5 のサミールの袖口は、11-29 の A-18 の服（白い長袖のシャツと濃い灰色のチョッキ）に合わせて白いシャツの袖口にした。D-8 は「手」を写さない（膝と上着だけ）。D-2・D-8 のハーゼムの袖と上着は、立ち絵の砂色にそろえた。
- **品物のアイコン**：画面の決まり（[デザインの決まり](../../../../docs/14_DESIGN_RULES.md)。物語の中の書き物を紙の質感で描かない、羊皮紙・セピアの色を使わない）に合わせ、手紙は白い紙と茶色のお茶のしみ、新聞は薄い灰色の紙、写しは白い紙と灰色の鉛筆にした。F-5 は、ファイル名 `eg_cairo_ticket_stub.png` が前の依頼の F-8（厚紙の古い切符）と同じなので、依頼書に「前の切符の絵はもう要らない」と書いた。
- **会話の背景 G-1**：推理クイズC（夜明け前、「まだ青かった」）とエピローグ（「東の空が、白くなりはじめた。ピラミッドの肌に、最初の光が当たる」）の両方に使えるよう、夜明けのいちばん初め（空はまだ青く、こちらを向いたピラミッドの面にだけ最初の光）にした。町はピラミッドの東のふもとにあるので、町から見たピラミッドの面に朝の光が当たる。看板の店の名は描かせず、舳先の目だけを残させた（台本の看板「目の舟の、パン」・創業2011年は絵に出さない）。
- **会話の背景 G-2**（余裕があれば）：ロビーと、アーチの向こうの食堂を1枚に入れ、宿の中の夜と朝のどちらにも使えるよう、時刻のはっきりしない灯りにした。ファイル名は、今の背景 ID `eg_bg_cairo_hotel`（宿の外の場面にも使っている）と分けて、新しい ID の `eg_bg_cairo_hotel_lobby` にした（下の G）。

### 仕上げ（2026-12-07、同じ日・渡す前）

ユーザーの言葉（2026-12-07）「エジプト編の絵の依頼を完成させて」。前の作業の返事に残した「決めていただきたいこと」のうち絵の分を次のように決め、今の台本に要る絵で依頼のないものを足した。まだ描く人に渡していない依頼書なので、新しい日付の依頼書にせず 2026-12-07.md を直した。前からの項目の番号は変えず、後ろに足した（A-16〜A-32、G-3〜G-6）。

- **足したもの**：
  - 立ち絵 A-17〜A-32：台本で話し、舞台に立つのに絵のない人16人。頼まなかったのは姿の出ない人だけ：アマルの祖母（電話の声）、パピルスの店主（店の奥の声。`eg_cairo_great_sphinx.ink` 438行「店の奥から男の声がした」）、役者たち（`eg_deir_children`。大勢の声）。インド編の 2026-12-02 の9人（電話の声と子どもたちの群れを頼まなかった）と同じ線引き。
  - 立ち絵 A-16（ラシードの2枚目）：足首をくじいた後の杖と白い布の姿。場面ごとの服（`sceneCostumes`）で、コードの変更なしにつなげる（下の A）。前の「ユーザーが決めること」の「ラシードの足首の後の姿」は、これで決めた。
  - 会話の背景 G-2 を「余裕があれば」から必ずに。G-3〜G-6 を足した：写真のない会話の背景（`fallback: neutral`）のうち、架空の場所か、実在の写真では場面に合わない所（寝台の個室・座席の車両・宿の屋上・市場の奥の布屋）。
  - 依頼書の終わりに「前の依頼の絵」：やめる21・替える17（上の表）、11-29 の A-29・A-30（カルカデ売り・ランタン屋）を「余裕があれば」から必ずに（話す人に絵をそろえるため）、PHOTOS.md で「〜してよい」とした所を決めて書いた（描く人に選ばせない。C-10 の首の細い瓶、C-13 のろうそくを持たせる、C-31 のパンの縁、C-38 の岸の階段からの視点、C-39 の塔門の外からの視点、D-9 の参考の絵）。
- **そのままにしたもの**：アルバムの数（48枚。減らさない）、喫茶の写真（12-07 の C-4 の梁の舟）、SNS にサイードとアマルの祖母を出さない案（絵には関わらない）。
- **台本で決まっていなかった見た目を、依頼書で決めた**（台本の文に出る物は、そのまま描かせた）：
  - ハディール（27）：白衣・拡大鏡・紙挟み・わきの携帯・白い手袋・胸のポケットの柄の長い小さな鏡とペンの形の明かり（`eg_cairo_gem.ink` 133・294・378行）。頭の布はくすんだオリーブ色のヒジャブにした。
  - 庭師（64）：シャベルを杖にして腰を押さえる（`eg_cairo_azhar_park.ink` 70行）、胸のふた付きのポケット（301行）。服は灰緑の作業着にした。
  - ムニール（76）：分厚い眼鏡（`eg_cairo_tower.ink` 85行）・胸のポケットの小銭（120行）。ラシードと見分けるため、口ひげ・帽子・杖はなし（[場面の計画](../drafts/remake_20261207/SCENE_PLAN.md)の16章）。焦げ茶の三つ揃いと蝶ネクタイにした。
  - ラアファト（52）：年は台本の頭の注（`eg_cairo_nmec.ink` 7行「50代」）に合わせた。声の配役（`voice/cast.json`）の推定は30〜40代だが、声は「平らで、静かな」で年の決め手がないので、配役は変えていない。制服の色は濃い灰色、鍵の束（278行）。
  - イドリース（58）：ほうき・腰の袋（`eg_cairo_egyptian_museum.ink` 102行）・細いのに強い腕（407行）。上着のポケット（421行）は、作業着の両脇の大きなポケットにした。
  - 仕立て屋（71）：縞の端切れ（`eg_cairo_muizz_street.ink` 261行）。眼鏡は、ムニールと見分けるため、なし。
  - サルマ（7）とおじいさん（68）：おじいさんは目を覚まして伸びをする姿（`eg_cairo_sound_and_light.ink` 217行。台詞はその後の2行だけ）。夜の場面だが、立ち絵はどの場面でも同じ絵なので、ほかの立ち絵と同じ昼の光にした（隣の卓の客も）。夜の砂漠の寒さで、サルマにカーディガン、おじいさんに冬のガラベーヤと襟巻き。
  - 警備の老人（67）：紺の制服（`eg_cairo_citadel.ink` 248行）。人の服の色なので、デザインの決まりの「昔の色」には当たらない（[docs/14](../../../../docs/14_DESIGN_RULES.md)「描いた人や物そのものの色は、その物の色として残してよい」）。手のひらを差し出す（293行）とお茶のコップ（248行）。
  - Tシャツの男（40）と娘（8）：国は台本にない。外国の団体客なので白人の赤茶色の髪にし、親子で髪と目の色をそろえた。帽子（`eg_cairo_saqqara.ink` 396行「帽子を取って」）は手に持たせた。Tシャツのミイラ（274行）は字のない漫画の絵。
  - 隣の卓の客（63）：台本は「年配の客」と水たばこ（`eg_cairo_khan_el_khalili.ink` 566行）だけ。立ち姿にするため、水たばこはホースの吸い口だけを持たせた。
  - ガマール（70）：お茶のグラスとノートを同じように差し出す（`eg_luxor_memnon.ink` 71行）、テープで貼り直した表紙（76行）。上エジプトの年配の男の白い頭の布にした（11-29 の A-27 の布屋の主人の白いひげと見分けて、無精ひげ）。
  - ハーリド（10）とヌール（9）：親（12-07 の A-12・A-11）と肌・髪・目をそろえた。ハーリドは駆け寄ってきたときの小道具の籠（`eg_luxor_deir_el_medina.ink` 150行）に、麦の穂（188行「麦だ！」）と本（人物の説明「図書室の本を、母より先に読んでしまう」）。ヌールは腕を組んで立つ（`eg_luxor_hatshepsut.ink` 136行）。
  - 土産物屋（28）：年と服は台本にない（声の配役の推定は20〜30代）。付けひげは台本の「紐の付いた、細く編んだ黒いひげ」（`eg_luxor_hatshepsut.ink` 414行）、指を一本立てて笑う（498行）。
  - 座っている場面の多い人（庭師・ガマール・仕立て屋・隣の卓の客・サルマとおじいさん）も、ほかの立ち絵と同じく立ち姿にした。
- **背景**：
  - G-3（寝台の個室）は、二人用（`twin_room`・`twin_night`）と一人用（`single_rooms`・`single_night`）の両方の道に使う。G-4（座席の車両）は座席の道の新しい背景（`eg_bg_cairo_night_train_seat`）。つなぎ方は下の G。
  - G-5（宿の屋上）は、彼女の返事のデート（`eg_cairo_hotel.ink` の `eg_cairo_date_answer`）の1か所。同じ屋上を描いた 11-29 の C-31 と、敷布・アンテナ・床をそろえた。
  - G-6（ルクソールの布屋）は台本の「布の棚でできた細い通路」「刺繍の赤、深い青、黒。その端に、一着だけ白」（`eg_luxor_cloth_shop.ink` の `eg_luxor_cloth_shop_intro`）。白い服を買った後は、この店の場面は流れない（`# when: not outfit eg_galabeya_white`）ので、白い服を背景に描いた。
  - 空・窓の外・光の色は、デザインの決まりの昔の色（紺・金）を使わない書き方にした（夜の窓の外は「黒に近い暗い灰色」）。
- **写真で埋めるもの（絵は頼まない）**：`eg_bg_cairo_station`（14か所）・`eg_bg_luxor_station`（13）・`eg_bg_cairo_serapeum`（9）・`eg_bg_luxor_deir_el_medina`（10）は実在の場所なので、出典つきの写真にする（[発注マニュアルの1章](../../../../authoring/ORDERING_MANUAL.md#1-頼むもの頼まないもの)）。Commons がこの環境からの取り込みを回数の制限（429）で断り続けているので、今回も入れていない（[PLAN.md](../PLAN.md) の「残っていること（拡張）」の写真）。入るまでは今のまま無地。
- **ミニゲームの絵**：作り直しの4本（`boat_haggle`・`rooftop_chase`・`letter_light`・`keel_match`）は、どれも絵の枠（`artSlots`）がなく、コードで描く。頼む絵はない（11-29 の「頼まなかったもの」と同じ）。

### A 立ち絵：届いたら（2026-12-07.md）

2026-12-04 の作り替え（旅行編を1つのフォルダに。[台本の形](../../../../docs/16_SCENARIO_FORMAT.md)の段階4c）で、2026-11-29.md の A の「届いたら」の手順のうち、`presentation/` のフォルダと `progression/story.json` の `people` の所は古くなった。今は次のとおり（[発注マニュアルの7章](../../../../authoring/ORDERING_MANUAL.md#7-絵を受け取る)・インド編と同じ）。前の依頼の立ち絵も同じ手順。

1. 元の PNG を `journeys/egypt/authoring/characters/<人物ID>/neutral.png` に置き、`npm run images:optimize -- --journey egypt --write` で `journeys/egypt/content/photos/characters/<人物ID>/neutral.webp` を作る。
2. `journeys/egypt/content/journey.data.json` の `catalogs` に、まだない `presentation/characters.json`（`characters` と `battleCharacters`）と `presentation/own-artwork.json` を足す（インド編の `journey.data.json` と同じ形。`placement` は `{ "x": 50, "bottom": 0, "width": 80, "height": 62, "scale": 1.4, "originX": 50, "originY": 0 }`）。
3. 台本の人物の欄（`::: person <人物ID>`。`cities/cairo/cairo.ink`・`cities/luxor/luxor.ink`）に `character: <人物ID>`（インド編の `delhi.ink` と同じ）。
4. SNS に出る人の自己紹介 `sns.introJa` は、都市のデータファイル（`cities/<都市>/<都市>.data.json`）の `catalogs` の `progression/story.json` の `people` に、同じ ID で書く（インド編の `delhi.data.json` と同じ）。案は [people-sns.json](../drafts/posts/people-sns.json)（中の説明の「progression/story.json の people」は、この置き場のこと）。
5. `npm run content:build`、`npm run dev` の `?character-preview` で大きさと透過の縁を見る。

頼んだ人（31人と、ラシードの2枚目）と、使う所（話す行は `# speaker:` の数。クイズの相手としての `# speaker: enemy` の行は数えていない。A-16 から下は仕上げの日の数え）：

| 12-07 | 人物ID | 話す行 | クイズの相手（`battleCharacters` のキー） | SNS |
| --- | --- | --- | --- | --- |
| A-1 ハーゼム | `eg_hazem` | 151 | `eg_luxor_main_karnak_battle`・`eg_luxor_special_b_train` | 書く・コメント |
| A-2 ラシード | `eg_rashid` | 95 | `eg_cairo_main_citadel_battle`・`eg_cairo_main_great_sphinx_battle` | 書く・コメント |
| A-3 サイード | `eg_said_baker` | 30 | `eg_cairo_finale_battle` | 出さない案（ユーザーが決める） |
| A-4 サラーハ | `eg_salah` | 31 | `eg_cairo_special_c_bakery` | 書く・コメント・いいね |
| A-5 ムーサ | `eg_musa` | 9 | — | いいね |
| A-6 アドリー | `eg_adly` | 10 | `eg_cairo_main_khan_el_khalili_battle` | 書く・コメント・いいね |
| A-7 支配人 | `eg_cairo_hotel_manager` | 21 | — | 書く・コメント |
| A-8 ヤーシーン | `eg_cairo_felucca_boy` | 5 | — | — |
| A-9 船長マフムード | `eg_captain_mahmoud` | 34 | `eg_luxor_finale_battle` | 書く・コメント |
| A-10 ペトラ | `eg_petra` | 0 | `eg_cairo_special_c_serapeum` | — |
| A-11 ワーエル | `eg_wael` | 0 | `eg_luxor_special_c_hatshepsut` | — |
| A-12 ラシャ | `eg_rasha` | 2 | `eg_luxor_special_b_deir_el_medina` | — |
| A-13 ラナ | `eg_rana` | 0 | `eg_cairo_special_c_ibn_tulun` | 書く・コメント |
| A-14 ムスタファ | `eg_mustafa` | 10 | `eg_cairo_special_b_ramses_station` | — |
| A-15 エドマンド | `eg_edmund` | 0 | `eg_cairo_special_b_egyptian_museum` | 書く |
| A-16 ラシードの2枚目 | `eg_rashid`（衣装 `ankle`） | — | 足首の後の場面だけ（下の「ラシードの2枚目」） | — |
| A-17 ハディール | `eg_hadeel` | 33 | — | — |
| A-18 庭師 | `eg_cairo_azhar_gardener` | 25 | — | — |
| A-19 ムニール | `eg_munir` | 21 | — | — |
| A-20 ラアファト | `eg_raafat` | 18 | — | — |
| A-21 イドリース | `eg_cairo_museum_gardener` | 12 | — | — |
| A-22 仕立て屋 | `eg_cairo_tailor` | 14 | — | — |
| A-23 サルマ | `eg_salma` | 9 | — | — |
| A-24 サルマのおじいさん | `eg_salma_grandfather` | 2 | — | — |
| A-25 警備の老人 | `eg_cairo_citadel_guard` | 6 | — | — |
| A-26 Tシャツの男 | `eg_cairo_saqqara_shirt_man` | 6 | — | — |
| A-27 女の子 | `eg_cairo_saqqara_girl` | 4 | — | — |
| A-28 隣の卓の客 | `eg_cairo_ahwa_regular` | 2 | — | — |
| A-29 ガマール | `eg_gamal` | 20 | — | — |
| A-30 ハーリド | `eg_khaled` | 20 | — | — |
| A-31 ヌール | `eg_nour` | 19 | — | — |
| A-32 土産物屋 | `eg_luxor_beard_seller` | 13 | — | — |

- `battleCharacters` の残り（前の依頼の、今も使う絵）：`eg_cairo_main_coptic_cairo_battle` → `eg_demiana`、`eg_cairo_main_gem_battle` → `eg_yahya`、`eg_cairo_main_dahshur_battle` → `eg_tarek`、`eg_cairo_main_islamic_cairo_battle` → `eg_amal`、`eg_cairo_main_saqqara_battle` → `eg_hatem`、`eg_luxor_main_valley_of_kings_battle` → `eg_hasan`。これで今の20のクイズがそろう。2026-11-29.md の A の `battleCharacters` の表は前の筋のもので、使わない。今はどのクイズの欄にも `portrait: abstract` がある（絵のない間の印。インド編も絵があって同じ札を残している）。
- SNS に出る人は、この15人のうち「SNS」の欄の人と、前の依頼の絵のシャイマー（A-5）・ハーテム（A-7）・アマル（A-12）・カリーム（A-14）・サミール（A-18）・アッバース（A-20）・ハナーン（A-21。いいねだけ）・ハサン（A-25）・マナール（A-26）で全員そろう。いちばん少なく置くなら、下書きの頭のとおり、ハーゼム・ラシード・支配人・サミールと、いいねのサラーハ・ムーサ・アドリー。
- `figureScale` の案（見てから決める）：ヤーシーン 0.75 前後（10歳。キャンバスでは大人と同じ大きさで頼んだ）、ムーサ 1.06、ムスタファ 1.04、ラシャ・ペトラ 0.97、ラシード 0.98（2枚目も同じ。`figureScale` は人物ごとなので、2枚目にも効く）。仕上げの分：サルマ 0.68・女の子 0.71・ヌール 0.73・ハーリド 0.75（4人とも、キャンバスでは大人と同じ大きさで頼んだ）、Tシャツの男 1.06、ラアファト 1.04、ムニール・仕立て屋 0.94（キャンバスの中でも頭を少し下げて頼んだので、重ねて小さくしすぎないよう見て決める）、ハディール 0.97。
- **ラシードの2枚目（A-16）**：元の PNG は `journeys/egypt/authoring/characters/eg_rashid/cane.png`、配信は `photos/characters/eg_rashid/cane.webp`（`images:optimize` が作る）。`presentation/characters.json` の `eg_rashid` に、`variants` の `{ "costume": "ankle", "imagePath": "assets/characters/eg_rashid/cane.webp" }` と、`sceneCostumes` に足首の後の場面を書く（インド編の `gt_kamla` と同じ形。[制作の手引きの「配置・衣装・表情の指定」](../../../../authoring/CONTENT_GUIDE.md#配置衣装表情の指定)）。キーの案：`eg_luxor_depart_rashid`（ルクソールの出発の場面。場面の ID は knot の名前）、`eg_cairo_finale_battle`（ギザのフィナーレのバトル）、`eg_cairo_finale_hull`（舟を開ける場面）、`eg_cairo_special_c_bakery`（パン屋の推理クイズC）、`eg_cairo_finale`（エピローグ。エピローグの画面はフィナーレのエピソードの ID を渡す。インド編の `gt_jaipur_finale` と同じ）。どの場面にも値は `"ankle"`。つないだら、Debug で5つの場面に杖の絵が出るかを見る。
  - 足首をくじくのは、ルクソール神殿のフィナーレの後、宿へ歩いて帰る途中（`eg_luxor_hotel.ink` 246行。どの道でも）。上の5つの場面は、どれもその後にしか遊べない。
  - 気づいたこと（直していない）：カイロのシタデルと大スフィンクスの対決（`eg_cairo_main_citadel_battle`・`eg_cairo_main_great_sphinx_battle`）は、ルクソールのクリアを条件にしていないので、先にルクソールをクリアしてから遊ぶと、足首の後に遊べる。台本にも杖の行がないので、1枚目（傘を杖がわりにした姿）のままにする。傘を突いているので、見た目は大きく外れない。
- 表情の絵：`# reaction: enemy,surprised` は今、サッカラ（ハーテム）・コプト地区（デミアナ）・ハーン・ハリーリ（アドリー）・デイル・エル＝メディーナ（ラシャ）にある。表情の絵があるのは 11-29 の A-8（ハーテムの驚いた顔）だけで、ほかの人はインド編と同じく1枚の絵のまま出る。`# reaction: enemy,smile` は今の台本にないので、11-29 の A-9（ハーテムの笑った顔）は使う所がない。
- **頼まなかった人**（2026-12-07 の最初の依頼のときの記録。仕上げで、このうち姿の出ない3人（アマルの祖母・パピルスの店主・役者たち）のほかは、すべて A-17〜A-32 で頼んだ。カルカデ売りとランタン屋は「余裕があれば」から必ずにした）：ハディール `eg_hadeel`（33行）、庭師 `eg_cairo_azhar_gardener`（25行）、ムニール `eg_munir`（21行）、ガマール `eg_gamal`（20行）、ハーリド `eg_khaled`（20行）、ヌール `eg_nour`（19行）、ラアファト `eg_raafat`（18行）、仕立て屋 `eg_cairo_tailor`（14行）、アマルの祖母 `eg_amal_grandmother`（14行。電話の声）、土産物屋 `eg_luxor_beard_seller`（13行）、イドリース `eg_cairo_museum_gardener`（12行）、サルマ `eg_salma`（9行）、役者たち `eg_deir_children`（7行。大勢の声）、Tシャツの男 `eg_cairo_saqqara_shirt_man`（6行）、警備の老人 `eg_cairo_citadel_guard`（6行）、女の子 `eg_cairo_saqqara_girl`（4行）、サルマのおじいさん `eg_salma_grandfather`（2行）、隣の卓の客 `eg_cairo_ahwa_regular`（2行）、パピルスの店主 `eg_cairo_papyrus_owner`（1行）。カルカデ売り（7行）とランタン屋（13行）は、前の依頼の「余裕があれば」（11-29 の A-29・A-30）のまま。行数は、声の作業が台本を直している途中の数え。
- **絵を付けると困る所**：アマルの祖母は、前の節の A のとおり（今の SNS の下書きでは、祖母のコメントをやめ、SNS に出さない案にした）。
  - ヌール：最初の台詞（`eg_luxor_hatshepsut.ink` 89行。`# unnamed`）は、「上の段から、女の子の怒った声が降ってきた」（87行）声で、まだ姿は見えない。絵を付けると、その行から彼女が向かいに立つ。気になるなら、その行を絵のない別の人物 ID（声だけ。声の配役はヌールと同じ）にする（2026-11-29 のファトヒの無線の声と同じ案）。
  - 隣の卓の客・サルマのおじいさん：座ったまま話す人だが、ほかの立ち絵と同じく立ち姿で出る。

### A 立ち絵：届いた（2026-12-11）

ユーザーが Krea 2 で作った47枚（下の「2026-12-07-characters-krea2.txt」の48枚のうち、驚いたハーテムを除く全部）が、zip 2つで届いた。12-07 の A の31人（A-16 を除く）と、11-29 の A の今も使う16人。台本の人物の欄（`::: person`）50人のうち、絵のないのは頼まなかった3人（アマルの祖母・パピルスの店主・役者たち）だけになった。

- **確かめたこと**：どれも 1024×1536 の透過 PNG、ファイル名は `<人物ID>_neutral.png`。抜いた背景の色（マゼンタ・黄緑）は、縁にも人の中にも画素で数えて0。黒と灰色の上に置いて目でも見た。文字・ロゴ・ほかの人はない。頭のてっぺんは、どの絵も上から1〜2%（Krea 2 の英文で頭の高さを書き分けていないため。背は `figureScale` で合わせた）。ただし、サルマは上げた手が上から1%で頭は12%、サルマのおじいさんは上げた手が2%で帽子は8%。
- **ヌールとハーリドの差し替え（同じ日）**：最初の版は、ヌールの髪の房の間と、ハーリドの麦の穂の間に、白っぽい背景が抜けずに残っていた（透過漏れ）。ユーザーが抜き直した2枚に替え、WebP を作り直した。最初の確認は抜いた背景の色（マゼンタ・黄緑）だけを数えたので、この白い残りを見落とした。白い残りは、暗い色の上に置いて縁を拡大すると見える。
- **縁の細い白い線と、47枚の抜き直し（同じ日）**：47枚とも、人の輪郭の外側に1画素ほどの明るい線があった（差し替えたヌールとハーリドにも）。輪郭の画素のうち、3画素内側より明るい画素は、エジプト編で約40〜96%、インド編の立ち絵8人で0〜1%だった。暗い服の人（ラアファト・警備の老人・支配人など）と、黒い髪の細い毛（サルマ・ムーサ）で目立った。ユーザーが47枚を抜き直したので、全部を替えて WebP を作り直した（47枚で約2.9MB）。人の位置と大きさは前の版と同じなので、`figureScale` は変えていない。
  - 抜き直した後の明るい縁は、約4〜58%。多いのは支配人・ラアファト・警備の老人・ムニール（暗い服の縁）。暗い色の上で全身を並べて見ると目立たない。拡大すると、まだ細い線が見える所がある。
  - 縁の中の白いかたまり（ヌールの最初の版のような透過漏れ）を数えると、最初のヌールの228に対して、いちばん多いのはサルマの47。サルマは、髪の縁と三つ編みのまわりに小さな白い点が少し残る。ほかの人で数に出るのは、白い服や白い髪の縁。
- **つないだ所**（上の「A 立ち絵：届いたら（2026-12-07.md）」の手順1〜3）：
  - 元の PNG を `journeys/egypt/authoring/characters/<人物ID>/neutral.png` に置き、`npm run images:optimize -- --journey egypt --write` で `content/photos/characters/<人物ID>/neutral.webp` を作った（47枚で約3MB）。
  - `content/journey.data.json` の `catalogs` に `presentation/characters.json`（47人。`placement` は手順のとおり、`variants` は空）と `presentation/own-artwork.json`（47行。インド編と同じ「Dreamscape のために作者が描いた、<名前>の立ち絵（自作の絵）」）を足した。
  - `cities/cairo/cairo.ink`（37人）・`cities/luxor/luxor.ink`（10人）の人物の欄の `name:` の次に `character: <人物ID>`。
  - 手順2の `battleCharacters` は、2026-12-09 に対決をなくしたときになくなった（[制作の手引き](../../../../authoring/CONTENT_GUIDE.md)。クイズの相手の絵は、場面の頭の `# person:` の人物の `character`）。上の表の「クイズの相手」の欄は、その場面の ID として読む。足していない。
- **背の高さ（`figureScale`）**：上の案と、インド編の決め方（大人の男 1.04、大人の女 0.97、年配は少し低く）で決め、彼女の立ち絵と並べた絵と、ゲームの画面（幅 390px。シタデルのラシード、音と光のショーのサルマ、ハトシェプスト女王葬祭殿のワーエル）で見た。
  - 1.06：ムーサ・Tシャツの男・ターレク
  - 1.04：ハーゼム・サラーハ・ヤヒヤ・エドマンド・サミール・カリーム・カルカデ売り・ムスタファ・ハーテム・ラアファト・船長マフムード・ハサン・土産物屋・ワーエル・サルマのおじいさん（腕を上げた絵なので、頭の高さは 0.95 ほど）
  - 1.02：サイード・アドリー・支配人・アシュラフ・アッバース
  - 1（書かない）：ランタン屋・布屋の主人
  - 0.98：ラシード・警備の老人・隣の卓の客・イドリース
  - 0.97：デミアナ・ラナ・シャイマー・ペトラ・ハディール・マナール・ラシャ
  - 0.96：庭師・ガマール
  - 0.95：アマル・ハナーン
  - 0.94：ムニール・仕立て屋
  - 0.75：ヤーシーン・ハーリド・サルマ（上げた手まで入れた高さ。頭の高さでは案の 0.68 に近い 0.66）
  - 0.73：ヌール
  - 0.71：女の子
- **`content:build`**：通る。注意の `# leave: enemy`（相手が舞台にいないので下げる人がいない）は、相手に絵がついて1件だけになった。その1件は `eg_cairo_gem.ink`（`eg_cairo_main_gem_battle`）の「入口の大広間は、ガラスの屋根から…」の行で、ヤヒヤがまだ舞台に出ていない所にある。台本の点検で見る（直していない）。
- **まだのもの**：
  - 杖のラシード（12-07 の A-16。1枚目を添えて ChatGPT で作る）と驚いたハーテム（11-29 の A-8。Krea 2 のファイルの `eg_hatem_surprised`）は届いていない。届いたら、上の「ラシードの2枚目」と、11-29 の A の節のハーテムの表情のとおりにつなぐ。
  - SNS の自己紹介 `sns.introJa`（手順4）は足していない。SNS の「出会った人」には、立ち絵のついた人が顔と名前と肩書きで出る（自己紹介の行はなくても出る）。案は [people-sns.json](../drafts/posts/people-sns.json)。
  - 上の「絵を付けると困る所」のヌールの最初の台詞は、今は絵が付いて、その行から向かいに立つ。ユーザーが決める。
  - アルバムの写真の人物の外見の文（[00_characters.txt](../album-photos/00_characters.txt)）を、届いた立ち絵を見て直すこと（[アルバムの写真の記録](../album-photos/README.md)）。

### C アルバムの絵：届いたら（2026-12-07.md）

- WebP（品質80）にして `journeys/egypt/content/cities/<都市>/photos/album/<ID>.webp` に置く。登録も出典も要らない（`own-artwork.json` にも載せない）。
- 札：[PHOTOS.md](../drafts/remake_20261207/PHOTOS.md) の各 ID の「札を付ける行」に `# photo: <ID>` と `# photo_caption:`（「説明の案」）。前の依頼から使う28枚も、PHOTOS.md の「前の ID のまま」の表の行に付ける。2026-11-29.md の C の「届いたら」と [札の一覧](../drafts/periphery-tags.md)の3章は前の筋のもので、使わない。行の文は声の作業で直っている途中なので、付けるときに文と場所を確かめる。絵を置いてから書く（ない絵を指すと `content:build` が止まる）。
- `eg_album_c40`（C-8）の札の行は、上の「彼女の上着」の判断で「胸のバッグから封筒を出し、…」に直った（PHOTOS.md も直した）。
- 画像を作る AI で作るときは、2026-11-29.md の C の「届いたら」の最後の項のとおり（彼女の外見の英文に、上着を着ない・胸の細い黒いボディバッグを足す）。

### D SNS の写真：届いたら（2026-12-07.md）

- WebP（品質80）にして `journeys/egypt/content/cities/<都市>/photos/sns/<ID>.webp` に置く（自作の絵なので、登録も出典も要らない）。
- 投稿の下書き [cairo.ink](../drafts/posts/cairo.ink)・[luxor.ink](../drafts/posts/luxor.ink) は、2026-12-07 に今の台本に合わせて書き直してある。置き場所は `journeys/egypt/content/cities/<都市>/posts.ink`（2026-11-29.md の D の「届いたら」の `content/stories/posts/` は古い）。置く前にそろえるもの（下書きの頭のとおり）：ヒロインの投稿の `# images:` のアルバムの絵と `# photo:` の札、出会った人の SNS の写真（前の依頼の8枚とこの依頼の10枚）、書く人・コメントする人・いいねする人の立ち絵と自己紹介。
- 11-29 の D-9（`eg_sns_karim_radio`）の参考の絵は、11-29 の C-12 から、同じ喫茶の 12-07 の C-4（`eg_album_c36`）に替える（描く人に伝える）。11-29 の D-11（`eg_sns_hasan_peak`）は、台本の呼び方が「記録簿」になっただけで、絵はそのまま。

### F 品物のアイコン：届いたら（2026-12-07.md）

- WebP にして `journeys/egypt/content/cities/<都市>/photos/items/<品物ID>.webp` に置き、品物の欄（`::: item <品物ID>`。`cities/cairo/cairo.ink`・`cities/luxor/luxor.ink`）に `icon_path: assets/items/<品物ID>.webp`、`presentation/own-artwork.json` にパス（インド編の `delhi.ink` と同じ）。2026-11-29.md の F の「届いたら」の `encounters/catalog.json` の `iconPath` は古い。前の依頼の F の絵も同じ手順。
- 5品物：`eg_cairo_up_boat`（白い帆の舟）・`eg_cairo_letter`（ナビーラの手紙）・`eg_cairo_ticket_stub`（窓に飛びこんだ夕刊。ID は前の切符のまま）はカイロ、`eg_luxor_down_boat`（帆を下ろした舟）・`eg_luxor_keel_rubbing`（竜骨の写し）はルクソール。

### G 会話の背景：届いたら

- 置く所：会話の背景には決まったフォルダがまだない（[発注マニュアルの7章](../../../../authoring/ORDERING_MANUAL.md#7-絵を受け取る)）。カイロの台本だけが使うので、例 `journeys/egypt/content/cities/cairo/photos/backgrounds/<ID>.webp`（配信は `assets/backgrounds/<ID>.webp`）。`presentation/own-artwork.json` にパス。
- G-1 `eg_bg_cairo_bakery`：`journey.data.json` の `catalogs` の `romance/presentation.json` の `backgrounds` に足す（`nameJa` 例「ギザのふもとのパン屋」、`captionJa` 例「カイロ・ギザ ／ ナズレット・エル＝サンマンのパン屋（イメージ）」、`imagePath`）。場面の背景を替える：推理クイズC（`eg_cairo_nazlet_el_samman.ink` の `::: battle eg_cairo_special_c_bakery` の `background:` と、本文の `# background: eg_bg_cairo_giza_pyramids` のすべて）と、エピローグ（`eg_cairo_hotel.ink` の `eg_cairo_epilogue` の `# background:`）。今はどちらも、ギザの三大ピラミッドの写真の背景を借りている（`eg_cairo_nazlet_el_samman.ink` の頭のコメント「パン屋の背景の絵は、段4の依頼書で頼む」はこの絵）。ナズレット・エル＝サンマンの観光地の記録の写真（ピラミッドの写真）は、出典の要る観光写真なので替えない。
- G-2 `eg_bg_cairo_hotel_lobby`（届いたら）：新しい背景として足す（`placeId: cairo_hotel`、`imagePath`）。宿の中の場面の `# background: eg_bg_cairo_hotel` をこれに替える：`eg_cairo_hotel.ink` の `eg_cairo_hotel_first_night`・`eg_cairo_bread_1`〜`5`・`eg_cairo_hotel_riddle_hint`・`eg_cairo_third_reading`・`eg_cairo_hazem_swap`・`eg_cairo_hotel_morning_after_deferral`、`eg_cairo_depart.ink` の `eg_cairo_depart_first_hotel`・`eg_cairo_depart_again`・`eg_cairo_return_morning`。宿の外の場面（`eg_cairo_hotel.ink` の `eg_cairo_arrival`＝宿の入口の段、`eg_cairo_tour_dahshur.ink` の `eg_cairo_tour_dahshur_morning`＝宿の前の車）は、今の `eg_bg_cairo_hotel`（カイロタワーの写真を借りている）のまま。G-2 が届かなければ、宿の中も今のまま。
- G-3 `eg_bg_cairo_night_train`：今の背景 ID（写真なしの `fallback: neutral`、`nameJa`「南行きの夜行列車」）に `imagePath` を足すだけ。札は替えない。今この ID を使う所：`eg_cairo_depart.ink` の `eg_cairo_depart_first` の発車（786行。どの席の道も通る）と、`eg_cairo_depart_again` の `twin_night`・`single_night`・`seat_night`（1167・1202・1218行）。
- G-4 `eg_bg_cairo_night_train_seat`：新しい背景として足す（`nameJa` 例「南行きの夜行列車の座席」、`captionJa` 例「南行きの夜行列車 ／ 座席の車両（イメージ）」、`imagePath`）。座席の道の札を替える：`eg_cairo_depart_again` の `seat_night` の `# background: eg_bg_cairo_night_train`（1218行）をこの ID に。`eg_cairo_depart_first` は、発車の札（786行）を `{ cond("flag eg_cairo_train_class_seat"): … - else: … }` で座席と寝台に分ける（席のフラグは、その前の `eg_cairo_depart_first_hotel` の切符の選択で立つ。札を条件の中に書くのは、同じファイルの 522行と同じ書き方）。`seat_board`・`reading`・`corridor`・`seat_night`（850行から下）は、発車の札を受け継ぐので替えなくてよい。
- G-5 `eg_bg_cairo_hotel_rooftop`：今の背景 ID（写真なし）に `imagePath` を足すだけ。使う所は `eg_cairo_hotel.ink` の `eg_cairo_date_answer`（1108行）の1か所。
- G-6 `eg_bg_luxor_cloth_shop`：今の背景 ID（写真なし）に `imagePath` を足すだけ。置く所はルクソールの台本だけが使うので、例 `journeys/egypt/content/cities/luxor/photos/backgrounds/eg_bg_luxor_cloth_shop.webp`。使う所は `eg_luxor_cloth_shop.ink` の2つの場面（39・80行）。頭のコメント「背景 eg_bg_luxor_cloth_shop は写真なしの neutral」を直す。
- G-3〜G-6 も G-1 と同じく、WebP にして `presentation/own-artwork.json` にパスを載せる。カイロの3枚は `cities/cairo/photos/backgrounds/`。

### 2026-11-29.md の扱い

前の依頼の102項目（必ず90・余裕があれば3・F の9）を、2026-12-07 の今の台本に合わせて分けた。「使う」は、描いてもらえばそのまま使える（違う所は「メモ」）。「やめる」は、今の台本に使う所がない。「替える」は、同じ場面の絵をこの依頼で頼み直した（前の絵は使わない）。描く人には、「やめる」「替える」の項目を描かなくてよいと伝える（依頼書には書いていない）。

| 11-29 | ファイル名 | 扱い | メモ |
| --- | --- | --- | --- |
| A-1 | `eg_nabil` | やめる | 宿の受付係ナビールは今の台本にいない。宿の人は支配人（12-07 の A-7） |
| A-2 | `eg_dalia` | やめる | ダリアは今の台本にいない |
| A-3 | `eg_fathi` | やめる | ファトヒは今の台本にいない |
| A-4 | `eg_edmund` | 替える | 12-07 の A-15（同じファイル名）。服は同じで、おびえた顔とボールペンを構える姿に |
| A-5 | `eg_shaimaa` | 使う | |
| A-6 | `eg_yahya` | 使う | 場面は 2026-11-30 に書き直したが、迷う顔と手のひらを見る姿は合う |
| A-7 | `eg_hatem` | 使う | |
| A-8 | `eg_hatem_surprised` | 使う | `eg_cairo_saqqara.ink` の `# reaction: enemy,surprised` |
| A-9 | `eg_hatem_smile` | やめる | `# reaction: enemy,smile` が今の台本にない |
| A-10 | `eg_ashraf` | 使う | |
| A-11 | `eg_said` | やめる | 時計屋のサイードはいない（パン屋のサイード `eg_said_baker` は別の人。12-07 の A-3） |
| A-12 | `eg_amal` | 使う | |
| A-13 | `eg_mahmoud` | やめる | 香油の店のマフムードはいない（ルクソールの船長 `eg_captain_mahmoud` は別の人。12-07 の A-9） |
| A-14 | `eg_karim` | 使う | |
| A-15 | `eg_demiana` | 使う | |
| A-16 | `eg_rana` | 替える | 12-07 の A-13（同じファイル名）。婚約した人ではなくなった。指輪なし、携帯を見下ろす姿に |
| A-17 | `eg_mustafa` | 替える | 12-07 の A-14（同じファイル名）。元駅員から、駅前の新聞売りに |
| A-18 | `eg_samir` | 使う | |
| A-19 | `eg_tarek` | 使う | カードは42枚から37枚になったが、絵では数えられない |
| A-20 | `eg_abbas` | 使う | |
| A-21 | `eg_hanan` | 使う | |
| A-22 | `eg_yusuf` | やめる | 御者のユースフはいない |
| A-23 | `eg_zaynab` | やめる | ザイナブはいない |
| A-24 | `eg_abdu` | やめる | カルナックの番人アブドゥはいない |
| A-25 | `eg_hasan` | 使う | 台本の呼び方が「帳面」から「記録簿」に（帳面はサラーハの目印）。絵はそのまま |
| A-26 | `eg_manar` | 使う | |
| A-27 | `eg_luxor_cloth_seller` | 使う | |
| A-28 | `eg_luxor_scarab_seller` | やめる | スカラベのお守りの屋台はない（余裕があれば、だった） |
| A-29 | `eg_cairo_karkade_seller` | 使う | 前は余裕があれば。仕上げで必ずに（依頼書の終わりに書いた） |
| A-30 | `eg_cairo_fanous_seller` | 使う | 前は余裕があれば。仕上げで必ずに（依頼書の終わりに書いた） |
| B-1 | `galabeya_embroidered_01` | 使う | カイロの布の店の服は今の台本にもある |
| B-2 | `galabeya_loose_01` | 使う | |
| B-3 | `galabeya_white_01` | 使う | ルクソールの布屋の服 |
| B-4 | `scarf_borrowed_01` | 使う | モスクの布（借りる道）。カーディガンはモスクのための決め事で、上着を着ない判断とは別 |
| B-5 | `scarf_own_01` | 使う | モスクの布（自分で巻く道） |
| C-1 | `eg_album_c01` | 替える | 到着の写真は 12-07 の C-1（`c33`） |
| C-2 | `eg_album_c02` | 替える | 12-07 の C-5（`c37`）。絵はがきの筋がない |
| C-3 | `eg_album_c03` | やめる | 輪を描く行が名前を書く行になり、品物の札が付いた |
| C-4 | `eg_album_c04` | 使う | |
| C-5 | `eg_album_c05` | 使う | |
| C-6 | `eg_album_c06` | 使う | |
| C-7 | `eg_album_c07` | 使う | |
| C-8 | `eg_album_c08` | 使う | |
| C-9 | `eg_album_c09` | 使う | |
| C-10 | `eg_album_c10` | 使う | 棚の瓶は首の細い瓶に（PHOTOS.md。依頼書の終わりに書いた） |
| C-11 | `eg_album_c11` | 使う | |
| C-12 | `eg_album_c12` | 替える | 12-07 の C-4（`c36`。同じ喫茶の梁の舟）。ラジオの絵に戻すかはユーザーが決める |
| C-13 | `eg_album_c13` | 使う | 年配の女性の手に、細いろうそくを持たせる（依頼書の終わりに書いた） |
| C-14 | `eg_album_c14` | やめる | 金箔の行がない |
| C-15 | `eg_album_c15` | 使う | |
| C-16 | `eg_album_c16` | 使う | |
| C-17 | `eg_album_c17` | 使う | |
| C-18 | `eg_album_c18` | 使う | |
| C-19 | `eg_album_c19` | 使う | |
| C-20 | `eg_album_c20` | 替える | 12-07 の C-9（`c41`）。タワーのデートに展望台の夜景の行がない |
| C-21 | `eg_album_c21` | 使う | |
| C-22 | `eg_album_c22` | 使う | |
| C-23 | `eg_album_c23` | 替える | 12-07 の C-7（`c39`）。ホームの老人が駅員から新聞売りに |
| C-24 | `eg_album_c24` | 使う | |
| C-25 | `eg_album_c25` | 使う | |
| C-26 | `eg_album_c26` | 使う | |
| C-27 | `eg_album_c27` | 替える | ギザのフィナーレの写真は 12-07 の C-13・C-14（`c45`・`c46`） |
| C-28 | `eg_album_c28` | 替える | 前の告白のデートの台地はない。告白のデートの写真は 12-07 の C-12（`c44`） |
| C-29 | `eg_album_c29` | 替える | 同じく 12-07 の C-12（`c44`） |
| C-30 | `eg_album_c30` | やめる | 仲直りのお茶の場面がない |
| C-31 | `eg_album_c31` | 使う | 両手の先にパンの縁をのぞかせる（依頼書の終わりに書いた） |
| C-32 | `eg_album_c32` | 替える | エピローグの写真は 12-07 の C-15・C-16（`c47`・`c48`） |
| C-33 | `eg_album_l01` | 替える | ルクソール到着の写真は 12-07 の C-17（`l13`） |
| C-34 | `eg_album_l02` | 使う | |
| C-35 | `eg_album_l03` | 使う | |
| C-36 | `eg_album_l04` | やめる | スカラベのお守りの台がない |
| C-37 | `eg_album_l05` | 使う | |
| C-38 | `eg_album_l06` | 使う | 視点を岸の階段のあたりに（依頼書の終わりに書いた） |
| C-39 | `eg_album_l07` | 使う | 塔門の外から見上げる視点に（依頼書の終わりに書いた） |
| C-40 | `eg_album_l08` | 替える | 祭りの船がない。ルクソール神殿の写真は 12-07 の C-19（`l15`） |
| C-41 | `eg_album_l09` | 使う | |
| C-42 | `eg_album_l10` | 使う | |
| C-43 | `eg_album_l11` | 使う | |
| C-44 | `eg_album_l12` | 替える | 西岸に残る二人がいない。北行きの列車の写真は 12-07 の C-20（`l16`） |
| D-1 | `eg_sns_dalia_plateau` | やめる | ダリアがいない |
| D-2 | `eg_sns_shaimaa_bench` | 使う | |
| D-3 | `eg_sns_hatem_sketch` | 使う | |
| D-4 | `eg_sns_mahmoud_shelf` | やめる | 香油の店のマフムードがいない |
| D-5 | `eg_sns_amal_window` | 使う | |
| D-6 | `eg_sns_rana_ring` | 替える | 12-07 の D-1（`eg_sns_rana_night_sky`） |
| D-7 | `eg_sns_abbas_sail` | 使う | |
| D-8 | `eg_sns_edmund_manuscript` | 使う | |
| D-9 | `eg_sns_karim_radio` | 使う | 参考の絵を 12-07 の C-4（`c36`）に替える |
| D-10 | `eg_sns_yusuf_horse` | やめる | ユースフがいない |
| D-11 | `eg_sns_hasan_peak` | 使う | 呼び方だけ「記録簿」 |
| D-12 | `eg_sns_manar_sky` | 使う | |
| E-1 | `cairo-free-time` | 使う | |
| E-2 | `luxor-free-time` | 使う | 馬車は御者のユースフと関係のない、川沿いの景色として合う |
| F-1 | `eg_luxor_boat_model` | やめる | 祭りの船の模型の品物がない（帆を下ろした舟 `eg_luxor_down_boat` は別の品物。12-07 の F-3） |
| F-2 | `eg_luxor_ticket_stub` | 使う | |
| F-3 | `eg_cairo_perfume_vial` | やめる | 香油の小瓶の品物がない |
| F-4 | `eg_cairo_fanous` | 使う | |
| F-5 | `eg_cairo_cartouche` | 使う | |
| F-6 | `eg_luxor_scarab_amulet` | やめる | スカラベのお守りの品物がない |
| F-7 | `eg_cairo_postcard_dream_stele` | やめる | 絵はがきの品物がない |
| F-8 | `eg_cairo_ticket_stub` | 替える | 12-07 の F-5（同じファイル名）。品物の中身が厚紙の切符から夕刊に |
| F-9 | `eg_cairo_taameya` | 使う | |

数：使う64（A17・B5・C28・D8・E2・F4）、やめる21（A10・C4・D3・F4）、替える17（A3・C12・D1・F1）。

### ユーザーが決めること（2026-12-07.md）

仕上げ（上の「[仕上げ](#仕上げ2026-12-07同じ日渡す前)」）で、前の項目は次のように決めた。変えたいときは、ユーザーが決める。

- 描く人へ、前の依頼で描かなくてよい物を伝える → 依頼書のいちばん後ろの「前の依頼の絵」に書いた。
- アルバムの写真の数 → 48枚のまま（減らさない）。
- 喫茶の写真 → 12-07 の C-4（梁の舟）のまま。
- 頼まなかった人に立ち絵を頼むか → 姿の出ない3人のほか、全員を頼んだ（A-17〜A-32）。
- ラシードの足首の後の姿 → 頼んだ（A-16）。場面ごとの服でつなぐ。
- G-2（宿のロビー）→ 必ずにした。
- サイードとアマルの祖母を SNS に出さないか → 下書きの案のまま（絵には関わらない）。

残っていること：

- **描く人に渡す**：依頼書 2026-11-29.md と 2026-12-07.md の2つと、上の「添える参考の絵」の2つの表のファイルと URL。画像を作る AI（Krea 2・ChatGPT など）で作るなら、インド編のように、AI に貼る形のプロンプトを別に作る（アルバム・SNS は [Krea 2 で写真を作るやり方](../../../../authoring/KREA2_PHOTO_GUIDE.md)、エジプト編の人物の外見の英文 `album-photos/00_characters.txt` はまだない）。立ち絵の分は作った（下の「[立ち絵の AI 用のプロンプト](#2026-12-07-characters-krea2txt2026-12-07-characters-chatgptmd立ち絵の-ai-用のプロンプト)」）。アルバムの写真48枚も作った（[album-photos/01_album_krea2.txt](../album-photos/01_album_krea2.txt)。記録は [album-photos/README.md](../album-photos/README.md)）。ヒロインの服（11-29 の B）・SNS・品物・会話の背景は、まだ。
- **ヌールの最初の声**（上の A の「絵を付けると困る所」）を、声だけの別の人物にするか。

## 2026-12-07-characters-krea2.txt・2026-12-07-characters-chatgpt.md（立ち絵の AI 用のプロンプト）

ユーザーの返事「まずは立ち絵の依頼書」（2026-12-07。依頼書を描く人に渡すか、AI 用のプロンプトにするかを聞いた返事）で、立ち絵だけを先に、インド編の [2026-12-02-characters-krea2.txt](../../../golden_triangle/authoring/art-requests/2026-12-02-characters-krea2.txt) と同じ形の Krea 2 のプロンプトにした。同じ人の2枚目は、Krea 2 では添える絵を使わない（手引きの3章）ので、インド編のカムラ（[2026-12-02-kamla-jaipur-chatgpt.md](../../../golden_triangle/authoring/art-requests/2026-12-02-kamla-jaipur-chatgpt.md)）と同じく、1枚目を添えて ChatGPT で作る形にした。

- Krea 2 の48枚：2026-12-07.md の A の31人（A-16 を除く）と、2026-11-29.md の A のうち今も使う16人（A-5・6・7・10・12・14・15・18・19・20・21・25・26・27・29・30。上の「2026-11-29.md の扱い」の「使う」）。並びは 12-07 の A の順、その後に 11-29 の A の順。
- 驚いたハーテム（11-29 の A-8）：はじめは杖のラシードと同じく ChatGPT にしたが、同じ日のユーザーの判断「ハーテムも krea でつくる」で、Krea 2 のファイルの `eg_hatem_neutral` の次に移した（`eg_hatem_surprised`）。文は1枚目と同じで、表情の所だけを替えた（手引きの6.3の驚く形）。Krea 2 は添える絵を使えないので、1枚目と同じ種で回すと顔と服がそろいやすい（そろわなければ作り直す）。
- ChatGPT の1枚：12-07 の A-16（杖のラシード）。1枚目が届いてから。
- 入れていないもの：11-29 の B（ヒロインの服5着）。ヒロインの着替えの絵で、作り方が違う（[着替えの作り方](../../../../authoring/COSTUME_GUIDE.md)）。
- 書き方：
  - 絵柄の文、全身・頭から足の裏までの文、光の文は、インド編の立ち絵9人と同じ文をそのまま使った（その9人は作り直しなしで入った）。光だけ、ラアファトは日本語の依頼書の「少し暗めの室内の光」、仕立て屋は「裸電球の暖かい黄色の光」に合わせた。
  - 背景は、インド編の白をやめ、濃い原色の一色にした（同じ日のユーザーの判断「透過したい場合背景は濃い原色 ピンクとか黄緑とかのを指定した方がいいです」。[発注マニュアルの6章](../../../../authoring/ORDERING_MANUAL.md#6-絵の大きさと参考の絵)に書いた）。人ごとに、服と持ち物の色から遠い方を選んだ。黄緑（`#7FFF00`）は、赤・桃色・紫が目立つ9人：ラナ（珊瑚色のヒジャブ）、ムニール（えんじの蝶ネクタイ）、隣の卓の客（えんじの襟巻き）、ヌール（赤い縞と赤いリュック）、アマル（薔薇色のヒジャブ）、デミアナ（赤茶のスカート）、ハナーン（すもも色のヒジャブ）、カルカデ売り（赤い飲み物と前かけのしみ）、ランタン屋（赤い色ガラス）。ほかの38人（驚いたハーテムを入れて39枚）はマゼンタ（`#FF00FF`）。緑や黄緑の服・持ち物の人（ムーサ・ラシャ・ハディール・シャイマー・サルマ・Tシャツの男の娘など）は、マゼンタにした。ChatGPT の杖のラシードは、1枚目と同じマゼンタ。
  - 人物・服・持ち物・しぐさ・表情は、日本語の依頼書の項目をそのまま英文にした。日本語の依頼書の「描かないもの」（眼鏡・帽子・傘・口ひげなど）は、否定の文がかえって効く（[Krea 2 の手引き](../../../../authoring/KREA2_PHOTO_GUIDE.md)の6.1）ので書かず、触れないことにした（ムニール・ムスタファは `clean-shaven` と書いた）。
  - 字の出やすい物（手引きの6.4）：本・帳面は表紙をこちらに、頁を本人の側に向けた（アドリー・ワーエル・ペトラ）。ハディールの紙挟みとターレクのカードの束は、裏をこちらに向けた。ムスタファの新聞は、依頼書どおり一番上の1部が旗のように開くので、字のような線が出るかもしれない。
  - 同じ物を2度書かない（手引きの決まり5）：ラシードの胸ポケットの角は `pocket square` と書き、手に持つハンカチと分けた。
  - 日本語の依頼書の頭の高さ（上から2〜5%）は、英文では書き分けていない。背の高さは `figureScale` で合わせる（上の2つの「A 立ち絵：届いたら」の案）。
  - サルマのおじいさんの伸びは、手が画面の上に出て体が小さくならないよう、腕を曲げて帽子のすぐ上で手を組む形にした（日本語の依頼書は「上げた手の先は上から1%まで」）。
- 届いたら：
  - 一色の背景を抜いた後、濃い色と明るい色の両方の上に置いて、髪・指・裾の縁に背景の色（桃色・黄緑のふち）が残っていないか、腕と体の間などのすき間が抜けているかを見る。背景の色が人や服に映っていたら（桃色・黄緑の照り返し）、その絵は作り直す。
  - つなぎ方は上の「A 立ち絵：届いたら（2026-12-07.md）」の手順。生成のファイル名の `_neutral` は外し、`characters/<人物ID>/neutral.png` に置く。2枚目は `characters/eg_rashid/cane.png`・`characters/eg_hatem/surprised.png`（つなぎ方は上の「仕上げ」と、2026-11-29.md の A の節のハーテムの表情）。
  - 外見の英文は、立ち絵を見てから、アルバム・SNS の写真用に `album-photos/00_characters.txt`（まだない）へ書く。

## 2026-12-13-sns-krea2.txt（SNS の写真の AI 用のプロンプト）

ユーザーの依頼「エジプト編のSNS写真の依頼書を作って下さい」（2026-12-13）。2026-11-29.md と 2026-12-07.md の D（SNS の写真。描く人に渡す形の日本語の依頼書）を、[Krea 2 の手引き](../../../../authoring/KREA2_PHOTO_GUIDE.md)の7章・8章のとおり、Krea 2 に貼る英文にした。

- 入れたもの：SNS の下書き（[cairo.ink](../drafts/posts/cairo.ink)・[luxor.ink](../drafts/posts/luxor.ink)）の出会った人の投稿が `# images:` に書く絵の18枚。11-29 の D で「使う」8枚（D-2・3・5・7・8・9・11・12）と、12-07 の D の10枚。並びは下書きの投稿の順（カイロ13・ルクソール5）。下書きの `eg_sns_` の ID と1つも違わないことを、機械で確かめた。
- 入れていないもの：ヒロインの投稿の写真（アルバムの絵を使う）。11-29 の D で「やめる」「替える」4枚（上の「2026-11-29.md の扱い」）。インド編にある過去の投稿（`# past:`）の写真：エジプト編の下書きには、過去の投稿がまだない（同じ日の「全員の SNS」で書いた。下の `2026-12-13-sns-people-krea2.txt`）。
- 書き方：
  - 依頼ファイルは、エジプト編のアルバムの依頼（04〜11）と同じく、頭の3行と、各項目のファイル名と英文だけ（手引き8章の短い形）。大きさは、日本語の依頼書の 1536×1024 でなく、手引き3章の 1344×896。
  - どの絵も顔の写る人がいないので、画風の文は手引き5.1の「顔の写る人がいない」の2つ。日が当たる文は、偽の舟（夕方の路地）・シャイマーの作業台・アッバースの帆・エドマンドの原稿の4枚。
  - 手引き7章の語を守った：`snapshot`・`photo`・`framed`・`print`、撮る人を表す `person`・`seated`・`sitting`・`standing` などは使わず、カメラの高さ・角度・距離で書いた（手だけの2枚は `First-person view`）。`smartphone` は携帯が写る2枚（アマル・ラナ）だけ。否定の語は書いていない（機械で確かめた）。見どころは `in the center of the frame`。
  - 参考の絵は Krea 2 では使えない（手引き3章）ので、場所と物の見た目は、ゲームに入ったアルバムの依頼の文から写した：イブン・トゥールーンのミナレット、エジプト考古学博物館の正面、エル・クルン（05 の `L-049` の自然の峰の書き方）、ハーン・ハリーリの喫茶とラジオ（`C-309`・`C-311`）、樹脂のピラミッド（`C-289`）、パンの焼き印（`C-028`）、帆を上げた舟・帆を下ろした舟（11 の書き方と `L-004`）、寝台の個室（`C-509`）。
  - 手で撮った傾き（`The camera is tilted a few degrees …`）は、7枚に付けた（サミール・アドリー・ラナ・アッバース・カリーム・ハーゼムの座席・ラシードの寝台。こちらの判断）。
- 日本語の依頼書から変えた所（どれもこちらの判断）：
  - 偽の舟（`eg_sns_hazem_fake_boat`）：12-07 の D-2 は「綱は帆に描いてあるだけ」だったが、今の台本（`eg_cairo_hotel.ink` の `eg_cairo_hazem_swap`）は「帆の綱の端が、ただの固結びだった」「乾ききっていない黒い絵の具」なので、太い綱の端を不格好な結び目にし、目の絵の具がにじんで指先に移る形にした。
  - ハーゼムの上着：12-07 の D-2・D-8 は砂色だったが、届いた立ち絵に合わせた [00_characters.txt](../album-photos/00_characters.txt) のオリーブがかったカーキにした。
  - 夜行の座席の布：12-07 の D-8 はくすんだ灰色だったが、アルバムの夜行の座席（`C-518` など）と同じ色あせた青にした。
  - ハーテムの画板：11-29 の D-3 は「画板を膝にのせた人の目の高さ」だったが、撮る位置をカメラで書く決まり（手引き7章）と、台本の寝そべって写す姿に合わせ、砂の上の画板を上から見る形にした。光は「日が周壁の向こうに落ち、平らな陰」にした（「光に間に合わなかった」）。
  - 字の出やすい物（手引き6.4）：アドリーの包みは、台本の「古い新聞でくるんだ」を色あせた灰色の紙にし、札は縁をこちらに向けた。支配人の棚の鍵は札を書かず、鍵だけにした。エドマンドの原稿は、11-29 の D-8 の「細かい行」を書かず、斜めの線だけにした。切符は縁から見せるか伏せた。
  - 角から外した物：右下の角に入っていたハーテムの鉛筆（11-29 の D-3）を画板の右へ、左上の角に入っていたシャイマーの盆（D-2）を左へ。
- 届いたら：
  - WebP（品質80）にして `journeys/egypt/content/cities/<都市>/photos/sns/<ID>.webp` に置く（`hasan_peak`・`manar_sky`・`hazem_seat`・`rashid_berth`・`captain_dawn` の5枚はルクソール、ほかの13枚はカイロ）。自作の絵なので、登録も出典も要らない。
  - 投稿を置く（下書きを `cities/<都市>/posts.ink` に移す）のは別の作業。下書きの条件のうち `episode`・`battle`・`date`・`epilogue`・`city` は、[場面を1つにする](../../../../docs/17_ONE_SCENE.md)の段階2〜4でなくなったので、同じ日の「全員の SNS」のときに `done <場面>` などに書き直した（下書きの cairo.ink の頭）。
  - 点検は手引きの9章（画風・場面・SNS だけ）。この18枚で見る所：舟が手のひらほどか（偽の舟・ラシードの四艘・船長の二艘）、帆を下ろした舟が下ろした形か、偽の舟の目のにじみと指先の黒、パンの焼き印、字（原稿・包みの札・切符・手帳・記録簿）、手だけの2枚（ハーゼム・サミール）とハーゼムの座席で顔や別の体が写っていないか、携帯が伏せてあるか、アッバースの帆に継ぎが出たか。

## 2026-12-13-sns-people-krea2.txt（全員の SNS の写真の AI 用のプロンプト）

ユーザーの依頼「登場人物すべてのSNSですよ インド編のように」（2026-12-13。上の `2026-12-13-sns-krea2.txt` の後）。[インド編の方針](../../../../authoring/SNS_GUIDE.md#インド編全員の-sns-の方針2026-11-27)で、立ち絵のある47人全員の SNS を下書きに書き、新しく描く写真171枚を、[Krea 2 の手引き](../../../../authoring/KREA2_PHOTO_GUIDE.md)の7章・8章のとおり英文にした。

- 書いたもの（どれも下書き。ゲームにはまだ置いていない）：
  - 投稿：[cairo.ink](../drafts/posts/cairo.ink)・[luxor.ink](../drafts/posts/luxor.ink) の終わりの「全員の SNS」。旅の間に届く出会った人の投稿10（写真10枚）と、過去の投稿137（写真161枚）。カイロ37人（組A〜D）、ルクソール10人（組E）。
  - 自己紹介：[people-sns.json](../drafts/posts/people-sns.json) に29人を足して、47人全員。
  - 写真の依頼：`2026-12-13-sns-people-krea2.txt`（171枚。カイロ135・ルクソール36。並びは組A〜Eの下書きの順）。下書きの `# images:` の `eg_sns_` の ID と1つも違わず、上の18枚とも重ならないことを、機械で確かめた。
- インド編の方針の当てはめ方：
  - 自己紹介は全員。立ち絵のない3人（アマルの祖母・パピルスの店の店主・デイル・エル＝メディーナの役者たち）は SNS に出せないので書いていない。サイード（パン屋）は、前の下書きでは SNS に出さない案だったが、全員に入れた。
  - 旅の間に届く出会った人の投稿（1人1投稿・新しい写真1枚）は、クイズの相手・2つ以上の場面に出る人・都市をまたぐ人のうち、前の下書きにまだない人に書いた。会った場面の夜に届く：サイード（`done eg_cairo_epilogue`）・ムーサ（`met eg_musa`）・ペトラ（`done eg_cairo_special_c_serapeum`）・ムスタファ（`done eg_cairo_special_b_ramses_station`）・ヤヒヤ（`done eg_cairo_main_gem_battle`）・ハナーン（`met eg_hanan`）・ターレク（`done eg_cairo_main_dahshur_battle`）・デミアナ（`done eg_cairo_main_coptic_cairo_battle`）・ワーエル（`done eg_luxor_special_c_hatshepsut`）・ラシャ（`done eg_luxor_special_b_deir_el_medina`）。
  - 過去の投稿（`# past:`）は全員が写真3枚以上、クイズの相手と常連は4枚（1投稿1〜2枚）。二人に会う前の、その人の暮らし。場面の種明かし・ヒロインが守った秘密・クイズの答えは書かない。過去の投稿のコメントといいねは、台本で前から知り合いと読める人どうしだけ（家族・同じ店や路地・親方と見習いなど。組ごとの頭のコメント）。

| 人 | 旅の間（今回） | 過去の投稿（写真） | 新しい写真 |
| --- | --- | --- | --- |
| サイード | 1 | 3（4枚） | 5 |
| ムーサ | 1 | 2（3枚） | 4 |
| ハーゼム・ラシード・サラーハ・アドリー・支配人・サミール | 0（前の下書きにある） | 各3（4枚） | 各4 |
| ペトラ・ムスタファ | 1 | 4（4枚） | 5 |
| ヤヒヤ | 1 | 3（4枚） | 5 |
| エドマンド | 0（前の下書きにある） | 4（4枚） | 4 |
| ラナ | 0（前の下書きにある） | 3（4枚） | 4 |
| イドリース・ハディール・ラアファト・ムニール・アズハル公園の庭師 | 0 | 各3（3枚） | 各3 |
| ハナーン | 1 | 2（3枚） | 4 |
| ターレク・デミアナ | 1 | 3（4枚） | 5 |
| ハーテム | 0（前の下書きにある） | 3（4枚） | 4 |
| 仕立て屋・サルマ・サルマのおじいさん・警備の老人・カルカデ売り・Tシャツの男・女の子・アシュラフ | 0 | 各2（3枚） | 各3 |
| カリーム・シャイマー・アッバース | 0（前の下書きにある） | 各3（3枚） | 各3 |
| アマル | 0（前の下書きにある） | 3（4枚） | 4 |
| 隣の卓の客・ランタン屋・ヤーシーン | 0 | 各3（3枚） | 各3 |
| ワーエル・ラシャ | 1 | 3（4枚）・4（4枚） | 5 |
| マフムード船長・ハサン | 0（前の下書きにある） | 4（4枚） | 4 |
| ヌール・付けひげ売りの土産物屋・ハーリド・ガマール・マナール・布屋の主人 | 0 | 各3（3枚） | 各3 |
| 計 | 10 | 137（161枚） | 171 |

- 書き方：
  - 依頼ファイルは、上の18枚と同じく頭の3行と、各項目のファイル名と英文だけ（手引き8章の短い形）。1344×896。
  - 顔の写る人のいる絵は17枚（画風の文は手引き5.1の顔の写る形。目を閉じた顔・目の隠れた顔の3枚は `sparkling eyes with bright highlights, ` を外した）。ほかは「顔の写る人がいない」の形。日が当たる文は114枚。
  - 手引き7章の語を守った（機械で確かめた）：撮る人を表す語は `First-person view` の13枚だけ（撮った本人の手・袖・靴だけが写る絵。00_characters.txt の英文から、手・袖・靴の所だけを使った）。`smartphone` は携帯が写る1枚（ターレクの台所）だけ。否定の語なし。どれも `in the center of the frame`。手で撮った傾きは12枚。
  - 年や服を替えた絵（00_characters.txt の英文の `wearing` から後ろなどを替えた。こちらの判断）：十年前の十五歳のハーゼム（`eg_sns_adly_young_hazem`）、七つの春のサルマのおじいさん（昔の色あせた写真）、三年前に羊の役をした七歳のハーリド（`eg_sns_rasha_sheep`）。サルマの寝間着、Tシャツの男の娘の家の服・学校の服・トイレットペーパーのミイラ、ワーエルの誕生日の家のヌール。ハーテムの初めての発表の聞き手3人は、00_characters.txt にいないので外見を短く書いた。
  - 立ち絵のない人（ハーゼムの祖母ナビーラ、ターレクの会社の社長、シャイマーの姪、隣の卓の客のタウラの相手、ランタンの工房の職人、アマルの祖母）は、手か後ろ姿だけ。
- こちらで決めたこと（台本にない暮らしの細部）：どの人も、過去の投稿の中身（仕事のくせ・家族・去年の出来事など）は作った。一覧は下書きの各組の頭のコメント。台本と食い違わないかは見たが、確定ではないので直してよい。主なもの：
  - ムーサは、最後の車両まで探した後、次の駅で降りて朝の列車でカイロへ帰る（ルクソールに出てこないことと合わせた）。
  - 十年前、十五歳のハーゼムがアドリーの露店で売り声を上げていた（台詞「おまえは昔から、売り声だけは一流だな」から）。
  - サイードの新しい前掛けは、ハーゼムの分（エピローグの「明日の朝、四時に来い」から）。
  - アドリーの娘は、どの投稿にも出さない（ハーン・ハリーリの推理クイズBの「娘の舟だ」を守るため）。
  - マフムード船長の過去の写真に舟を写さない（二艘は「先月カイロで買った」ので）。
- 前の下書きから変えた所：
  - ハーゼムの自己紹介の2行目「カイロ一。ルクソール一。（どちらも手書き）」を「カイロ一。（手書き）」にした。「ルクソール一の」は列車の中で書き、カルナックで初めて出る笑い（場面の題も「ルクソール一の案内人」）で、自己紹介はカイロで会った時から読めるため。
  - 古い条件を今の書き方に直した（上の節の「届いたら」）。`city luxor` は `seen eg_luxor_arrival`（ルクソールに着いた）にした。
  - ターレクの投稿の支配人のいいねは、「宿でツアーを買った道だけ」（`tour eg_cairo_tour_dahshur by hotel_desk`）として書かれたが、この条件はツアーの予約中・行程中だけ真で、投稿が届く夜（ツアーは昼過ぎに宿へ戻る）には成り立たないので外した。
- 決めてほしいこと（どれも、決まるまで下書きのまま置ける）：
  - 仕立て屋・サルマのおじいさん・警備の老人・Tシャツの男・女の子の5人は、どの場面の `# person:` にも名前がない。今のままでは遊びの中で「会った」にならず、人物ページと過去の投稿が読めない（いいね・コメントの顔としては出る）。場面の `# person:` に足すかは、台本の判断。
  - ハーゼムの祖母の過去の投稿（二年前、名刺を見せた日）。初めて会った晩に祖母の死を聞くので種明かしではないが、重く感じられるかもしれない。要らなければ消せる。
  - ヤヒヤの旅の間の写真（`eg_sns_yahya_hands`）に、彼女の手（明かりを持つ手）を鉛筆で描いた絵が入る。ヒロインの顔は描かない。
  - ラアファトの過去の投稿の数の一言（パスポートの質問をそら豆で数える）。文明博物館の場面のメモ「数の落ちはタワーと重なるので言わない」は場面の中の話と読んだ。
  - 00_characters.txt でラシャを「the schoolteacher」と呼んでいる（今の台本に先生の役はない）。今回の絵にラシャは写していない。
  - 自己紹介の小さな食い違い（前からの文）：ハサン「墓の保存の仕事」（台本では自分を「墓の番」とも呼ぶ）、シャイマー「紙を作っています」の丁寧語（台本はくだけた口調）。
- 届いたら：
  - WebP（品質80）にして `journeys/egypt/content/cities/<都市>/photos/sns/<ID>.webp` に置く。ルクソールは組Eの36枚（`eg_sns_captain_`・`wael_`・`nour_`・`beard_seller_`・`rasha_`・`khaled_`・`gamal_`・`hasan_`・`manar_`・`luxor_cloth_` で始まるもの。ファイルの終わりの36項目）、ほかの135枚はカイロ。自作の絵なので、登録も出典も要らない。
  - 投稿を置く（下書きを `cities/<都市>/posts.ink` に、自己紹介を人物の `sns.introJa` に移す）のは別の作業。
  - 点検は手引きの9章（画風・場面・SNS だけ）。この171枚で見る所：手だけの13枚で顔や別の体が写っていないか、年を替えた3枚の年の見え方、字（帳面・名刺・カード・本・切符・新聞・看板）が出ていないか、舟が手のひらほどか、伏せた携帯、昔の写真の色あせ。

### 届いた絵（2026-12-16）

ユーザーが `2026-12-13-sns-people-krea2.txt` の171枚を作り、zip 11個（`egypt_sns_people_animeinreal_inner_01〜11.zip`）で届いた。どれも 1344×896 の PNG で、ファイル名は依頼の ID のとおり。171件と1枚も違わない（機械で確かめた）。

- 171枚とも WebP（品質80）にして、`content/cities/cairo/photos/sns/`（135枚、約14MB）と `content/cities/luxor/photos/sns/`（組Eの36枚、約4.1MB）に置いた。
- どの投稿もまだ使っていない（投稿は下書きのまま）。`content:build` は通る。使っていない絵は、注意の「unused public file」に数えられる。
- 同じ日の `2026-12-13-sns-krea2.txt` の18枚は、まだ届いていない。

点検（[手引きの9章](../../../../authoring/KREA2_PHOTO_GUIDE.md#9-届いたら点検すること)。9枚ずつ縮めて並べて見て、気になる絵は拡大してプロンプトと比べた。顔の写る絵は、立ち絵と並べて見た。見立てはこちらの判断）：

- 重いもの（作り直しを勧める）：
  - 同じ人が2人：`eg_sns_hazem_steps_door`（支配人が、戸口に立つ全身と、右の大きな顔の2人。顔は笑っていて、プロンプトの「眉を寄せ、口を細く結ぶ」でもない）。`eg_sns_salma_braids_own`・`eg_sns_salma_braids_mom`（後ろ姿のサルマと、こちらを向くサルマの2人。鏡は描かれていない。`braids_own` は、左右の三つ編みの太さと長さの違いも出ていない）。
  - 決め手が出ていない：`eg_sns_salma_beard_band`（ひげの先を結ぶ赤いゴムがない）。`eg_sns_nour_sleeping_papa`（ワーエルは目を開けて窓の外を見ていて、眠っていない。ガイドブックは胸の上でなく膝の上。右手前に子どもの後ろ頭が写り、撮ったヌール本人に見える）。
  - 「顔は写さない」と下書きに書いた人の顔が、端に半分ほど写る：`eg_sns_amal_grandma_bread`（右上に祖母の横顔）、`eg_sns_fanous_seller_workshop`（左端に職人の目とひげ）、`eg_sns_ahwa_regular_scarf`（右上に女房の横顔と目）。どれも立ち絵のない人。
  - 別の人の体：`eg_sns_amal_crossing`（下のスニーカーのほかに、左に黒いスカートと白いスニーカーの別の人の脚が立つ）。
- 小さいもの（このままでもよい）：
  - 端に別の人：`eg_sns_tarek_by_car`（左手前に後ろ頭と肩）、`eg_sns_abbas_torn_sail`（下の真ん中に、舟の上の別の男の頭）、`eg_sns_hasan_pencils`（右の端に作業靴の足。プロンプトの「作業靴の足跡」から出た）、`eg_sns_munir_birthday`（右上に、請求書を引き寄せる女性の口元とあご）、`eg_sns_shirt_man_wrapping`（右の端に、父親の鼻とひげ）。
  - 字や字のような線：`eg_sns_khaled_library_key`（扉に落ちる鍵の影が、書いた字のような形）、`eg_sns_musa_rooftop_ball`（衛星アンテナに英字のような字）、`eg_sns_mustafa_floor`（新聞の束の見出し）、`eg_sns_wael_newspaper`（広げた新聞の見出しと行）、`eg_sns_wael_three_plates`・`eg_sns_rasha_library_book`（本の表紙の題）、`eg_sns_demiana_icon_shelf`（聖像の上の字）、`eg_sns_ashraf_clean_taxi`（ナンバーの板）。看板の並ぶ通りの絵（`eg_sns_adly_stain`・`eg_sns_adly_lanterns`・`eg_sns_amal_crossing`）の、ぼけた看板の字。
  - 伏せた携帯：`eg_sns_tarek_cards_night` は、画面を上にして置いたように見える。
  - 表情：`eg_sns_edmund_valley`（口を結んだ顔でなく、少し笑う）。
- 上の「届いたら」で見ると書いた所：
  - 手だけの13枚：顔が写った絵はない。別の人の体が出たのは `amal_crossing`・`abbas_torn_sail`（上のとおり）。
  - 年を替えた3枚：十五歳のハーゼム（`adly_young_hazem`）・七つのサルマのおじいさん（`salma_grandpa_sphinx_boy`）・七歳のハーリド（`rasha_sheep`）は、どれもその年ごろに見える。
  - 舟が手のひらほど：ヤーシーンの模型の舟（`yasin_boat_window`）は、窓の台の上の小さな舟で出た。
  - 昔の写真の色あせ：`salma_grandpa_sphinx_boy` は、少し黄ばんだ淡い色で出た。
  - 字：上のとおり。帳面・名刺・カード（`hazem_pens`・`hazem_steps_shoes`・`tarek_cards_night` など）は、白いまま。
- 顔の写る絵の人物（立ち絵と並べた）：支配人・ハナーン・ターレク・付けひげ売り・ハサン・ヌール・ワーエル・Tシャツの男の娘・サルマのおじいさん・ハーゼム・サルマ・ハーリドは、髪・ひげ・服が立ち絵とそろう。

重いものも、今は置いたまま。作り直すか、そのまま使うかはユーザーが決める。作り直した絵が届いたら、同じ名前のファイルを差し替える。
