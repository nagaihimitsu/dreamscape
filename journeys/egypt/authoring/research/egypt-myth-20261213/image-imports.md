# 旅の展示室に取り込んだ画像の記録（2026-12-14〜）

候補（[image-candidates.md](image-candidates.md)・[image-candidates-2.md](image-candidates-2.md)・[image-candidates-books.md](image-candidates-books.md)）から、実際に取り込んで `content/` に置いた画像の記録。置き場所・登録・展示の決まりは [制作の手引きの「旅の展示室の展示」](../../../../../authoring/CONTENT_GUIDE.md#旅の展示室の展示任意2026-12-13)。

- 置き場所：`content/cities/<都市>/photos/tourism/egypt/<名>.webp`（データの path は `assets/tourism/egypt/<名>.webp`）。
- 登録：`content/journey.data.json` の `catalogs["tourism/catalog.json"].assets`（出典・ライセンス・切り抜きの範囲は各項目の `creditJa`・`modificationJa`）。
- 展示の欄：場面の台本の `::: exhibit`。解説の出典：都市のデータファイルの `catalogs["gallery/exhibits.json"]`。
- 作り方：元の画像を Python（Pillow）で切り抜き、1600×1800px の枠に収まるよう縮め、WebP（品質80）にした。描き足し・AI生成・色の変更はしない。`npm run images:optimize -- --journey egypt` で「そのまま」になることを確かめた。

## エジプト考古学博物館（タハリール）：`eg_cairo_egyptian_museum.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_cairo_museum_central_hall` 1600×943 | `eg_exhibit_cairo_museum_central_hall` 中央の広間 | Museo Egizio Photo Archive（トリノ・エジプト博物館）の絵葉書 Album3_003。画像 `https://archiviofotografico.museoegizio.it/data/media/STORICO/3-il-cairo/museo-egizio-del-cairo/antichita/EBDAD72EFDDB99027A1CCA26630CEDEE/Album3_003.std_full.jpg`（8681×5587） | 一覧の頁（https://archiviofotografico.museoegizio.it/en/archive/cairo/egyptian-museum-cairo/antiquities/ ）の、その写真の欄の「CC0」と説明「Photograph showing a view of the central hall in the Egyptian Museum in Cairo, opened in 1902 in Tahrir Square」 | 余白と下の印刷の字を外す（8218×4842）。右下の番号「747」は残る |
| `eg_img_cairo_museum_narmer_palette` 1273×1800 | `eg_exhibit_cairo_museum_narmer` ナルメル王のパレット | 同じアーカイブの Album3_016（`.../21C4601A336D0E10D3FF2EA1B0B9B9A6/Album3_016.std_full.jpg`、5569×8685）。白い冠の面 | 同じ頁の欄の「CC0」と説明「The Narmer Palette (Cairo CG 14716)」 | 余白と下の印刷の字を外す（5018×7093）。絵葉書の字の「II Dyn.」（誤り）も外れた |
| `eg_img_cairo_museum_khafre` 1223×1800 | `eg_exhibit_cairo_museum_khafre` カフラー王の座像 | 同じアーカイブの Album3_077（`.../7981000BFCC0F53B053125C6AD0F8075/Album3_077.std_full.jpg`、5588×8688）。横から写していて、頭の後ろのハヤブサが見える | 同じ頁の欄の「CC0」と説明「Statue of Pharaoh Khafra, ruler of the 4th dynasty (Cairo JE 10062)」 | 余白と下の印刷の字を外す（5211×7672）。右下の番号「716」は残る |
| `eg_img_cairo_museum_khufu_ivory` 1600×960 | `eg_exhibit_cairo_museum_khufu` クフ王の象牙の小像 | Petrie『Abydos Part II』（Egypt Exploration Fund の第24冊、1903年）図版 XIII の下半分（横と正面の2枚）。Internet Archive `abydos24petr` の頁画像 `https://archive.org/download/abydos24petr/page/n94_w1600.jpg`（2463×3357）。図版は実物の1.5倍（3:2） | Internet Archive の記録 `possible-copyright-status: NOT_IN_COPYRIGHT`。1903年刊で、著者ペトリーは1942年に亡くなった | 下半分の写真2枚だけ（2400×1440）。見出し・上半分の第1王朝の王の像・「KHUFU.」の字は外す |
| `eg_img_cairo_museum_medjed` 545×384 | `eg_exhibit_cairo_museum_medjed` アンクエフエンコンスの死者の書のメジェド | Wikimedia Commons の `File:Medjed_Cairo_95658.png`（1524×384。元は ushabtis.com の写真）。JE 95658 の挿絵の列 | Commons の API で、頁の `{{PD-Art|1=PD-old-100}}` と説明「Papyrus Cairo JE 95658, row of vignettes above the text (including one of god Medjed on the left)」を確かめた | 左の3体（メジェドと、ナイフを持つ頭が二つのハヤブサ・トビの頭の悪霊）だけを左端から545×384。拡大はしない |

- 取り寄せた日と、上のライセンスの確かめは、どれも2026-12-14。Commons の元の画像（upload.wikimedia.org）は、前の日は 429 で取れず、この日は取れた。
- 囲む所（`# exhibit_focus:`）：ナルメルの名の枠 `0.40 0.07 0.115 0.085`、サンダルを持つ従者 `0.14 0.31 0.21 0.28`、カフラー王の頭の後ろのハヤブサ `0.14 0.04 0.15 0.2`、クフ王の小像の名の枠（正面の像の玉座の前、向かって左）`0.635 0.69 0.06 0.155`、メジェド `0.11 0.19 0.29 0.73`。拡大して目で確かめた。
- ペトリーの本文（46節）：「The head was broken from the body by the accident of digging, and was lost in the earth, where it was only recovered by three weeks of incessant sifting.」「the ka-name of Khufu upon the front of the throne」。
- 使わなかった物：心臓の秤（イウヤの死者の書の Naville 1908 の図版、Met の模写）は、この場面の筋に入れなかったので取り込んでいない。

## 大エジプト博物館：`eg_cairo_gem.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_cairo_gem_guardians` 1600×1203 | `eg_exhibit_cairo_gem_guardians` 向かい合う番人の像 | Carter・Mace『The Tomb of Tut-ankh-Amen』第1巻（1923年）図版 XLV「The Shrine within the Sepulchre」（写真 Harry Burton）。Internet Archive `tomboftutankhame00cart_1` の頁 n305（2494×3771、横倒し） | Internet Archive の記録の「No Copyright - United States」。1923年刊 | 右へ90度回し、写真だけ（2813×2115）。余白と題は外す |
| `eg_img_cairo_gem_throne_back` 1600×1684 | `eg_exhibit_cairo_gem_throne` 黄金の玉座の背もたれ | 同じ本の図版 II「Back Panel of the Throne」。頁 n89（2622×3789） | 同上 | 写真だけ（2220×2337）。左上と右上に頁の地が少し残る |
| `eg_img_cairo_gem_anubis_treasury` 799×600 | `eg_exhibit_cairo_gem_anubis` 宝物庫のアヌビス | スウェーデン国立世界文化博物館（Medelhavsmuseet）SMVK 3982567（Burton の HB13、1920年代）。`https://collections.smvk.se/carlotta-mhm/web/object/3982567` の配信の画像 | Europeana の API の記録の権利（edmRights）が Public Domain Mark 1.0 | なし（そのまま WebP） |

- 番人の像だけを写した図版 XLI は、Internet Archive の頁で見つからなかった（n270〜n294 を見た）。図版 XLV は、壁を開けた後の通り口の両脇に二体が向かい合って立つ写真。
- 囲む所（`# exhibit_focus:`）：左の像 `0.06 0.18 0.19 0.67`、右の像 `0.72 0.23 0.15 0.62`、通り口 `0.28 0.18 0.34 0.62`／香油を持つ王妃の手 `0.38 0.42 0.12 0.11`、アテンの太陽 `0.40 0.07 0.2 0.33`、名前の輪 `0.64 0.23 0.15 0.17`、二人 `0.17 0.19 0.56 0.64`／アヌビス `0.50 0.42 0.27 0.58`、舟の模型 `0.05 0.3 0.24 0.3`。玉座の図版の白黒の写真では、片方ずつのサンダルを見分けられなかったので、囲む所にしていない。
- カーターの本文：第1巻147〜148頁（番人の像）、前書きと168頁の注（パピルスと間違えた下着の包み）、168〜170頁（玉座）。第3巻（Internet Archive `in.gov.ignca.17096`、1933年）33頁と41頁（宝物庫のアヌビスと舟の模型）。

## 国立エジプト文明博物館：`eg_cairo_nmec.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_cairo_nmec_coffin_lid` 1044×1800 | `eg_exhibit_cairo_nmec_coffin` ラムセス2世の棺 | Georges Daressy『Cercueils des cachettes royales』（カイロ博物館の目録、1909年）図版 XXI「Cercueil de Ramsès II. Haut du couvercle」。Internet Archive `DaressyCercueils1909` の頁 n273（4961×7015） | 1909年刊。著者ダレッシーは1938年に亡くなった。Internet Archive の記録に権利の欄はない | 写真だけ（3274×5647）。余白と題は外す |
| `eg_img_cairo_nmec_coffin_docket` 1209×1800 | `eg_exhibit_cairo_nmec_docket` 棺の書き付け | 同じ本の図版 XXII「Inscriptions du couvercle」。頁 n274 | 同上 | 写真だけ（3770×5612）。余白と題は外す |

- Wikimedia Commons の「Hieratic docket coffin of Ramesses II.jpg」（Merytat3n、CC BY-SA 4.0、2024年にシドニーの巡回展で撮影）も候補にしたが、この日は Commons が混み合いで画像を取れなかった。ダレッシーの図版は、書き付けの全体が写っているので、こちらにした。
- ダレッシーの本文（32〜33頁、61020）：棺は古い物を使い直し、もとの飾りを削って黄色く塗った。ふたに黒いインクで、名前の輪二つと記録三つ（二つは胸、一つは頭の後ろ）。最初の記録はヘリホルのころで洗われて薄れ、二つ目がその上に重ねて書かれている（図版 XXII）。
- 囲む所（`# exhibit_focus:`）：ふた＝交差した腕と杖とからざお `0.05 0.25 0.85 0.62`、顔 `0.25 0.1 0.45 0.3`／書き付け＝インクの名前の輪 `0.3 0.05 0.36 0.24`、書き付けの行 `0.15 0.28 0.68 0.46`。

## 王家の谷：`eg_luxor_valley_of_kings.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_luxor_kv17_peoples` 1600×843 | `eg_exhibit_luxor_kv17_peoples` 門の書の、世界の人々 | G. Belzoni『Plates illustrative of the Researches and Operations of G. Belzoni in Egypt and Nubia』（1820年。Internet Archive の写しは1822年の版、`india.history.resource.100529`）図版 VIII（ベルツォーニの題は「エチオピア人とバビロニア人の捕虜の行列」）。JP2 の頁 `100529_0014`（2700×2900） | 1820年刊。ベルツォーニは1823年、版画のアゴスティーノ・アリオは1857年に亡くなった | 版画だけ（1407×2669）。余白と版の下の題は外し、人が立つ向きに右へ90度回した |
| `eg_img_luxor_kv17_hathor` 1361×1800 | `eg_exhibit_luxor_kv17_hathor` 首飾りを差し出す女神 | 同じ図版集の図版 XVIII（ベルツォーニの題は「女神イシスが英雄を不死の国で迎える」）。JP2 の頁 `100529_0019`（2700×2900） | 同上 | 版画と縞の枠（1898×2511）。余白と版の下の題は外した |

- Internet Archive の PDF（`100529.pdf`）は頁の画像が小さく（1350×1450）、強く圧縮されているので、JP2 の束（`100529_jp2.zip`）から取った。図版 VI（ホルスに導かれるエジプトの人たち）・VII（アジアの人たち）・XV（牛アピス）も候補にした。世界の人々は、ちがう二つの人々が一枚に入る VIII にした。牛の図版 XV は、ほかの物と一枚に組まれていて、どれが墓の物か分からないので使わなかった。
- ハトホルの図版が、シャンポリオンの切り取った壁そのものかは確かめられなかった。展示の説明では「この通路には、ハトホルが王の前でメナトを差し出す場面がいくつもあり、その壁の多くを切り取った」とだけ書いた（フランス語版 Wikipedia の KV17）。
- KV9 の画像は、この日は見つけられなかった（ピアンコフの1954年の本は著作権が切れていない）。Wikimedia Commons は混み合いで使えなかった。
- 囲む所（`# exhibit_focus:`）：人々＝ヌビアの人たち `0.01 0.24 0.55 0.72`、リビアの人たち `0.56 0.27 0.43 0.72`、上の字の帯 `0 0 1 0.3`／女神＝冠 `0.12 0.03 0.36 0.23`、首飾り `0.3 0.3 0.22 0.13`、つないだ手 `0.38 0.56 0.14 0.13`。

## カルナック神殿：`eg_luxor_karnak.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_luxor_karnak_capitals` 1600×1791 | `eg_exhibit_luxor_karnak_capitals` 開いた花の柱の頭 | Félix Teynard の写真「Karnak (Thèbes), Palais - Salle Hypostyle - Colonnade Centrale - Chapiteaux」（1851〜52年撮影、1853〜54年刷り）。メトロポリタン美術館 1976.607.55（`https://www.metmuseum.org/art/collection/search/261855`）の配信の画像（3140×3812） | Met の API（`collectionapi.metmuseum.org/public/collection/v1/objects/261855`）の `isPublicDomain: true`。トゥナールは1872年に亡くなった | 台紙の余白と、下の印刷の字と蔵書印を外す（3065×3431） |
| `eg_img_luxor_karnak_window` 1562×1800 | `eg_exhibit_luxor_karnak_window` 石の格子の窓 | 同じ組の「… Fenêtre et Chapiteaux des Galleries Latérales」。Met 1976.607.56（`…/261856`）の配信の画像（3024×3630） | 同上（`isPublicDomain: true`） | 同上（2951×3401） |
| `eg_img_luxor_karnak_gold_amun` 710×1800 | `eg_exhibit_luxor_karnak_gold_amun` 金のアメンの小像 | Met 26.7.1412「Statuette of Amun」（`…/544874`。高さ17.5cm、第22王朝ごろ）の配信の画像（2876×4000） | Met の API の `isPublicDomain: true`（オープンアクセスの CC0） | 像のまわり（1381×3500） |
| `eg_img_luxor_karnak_ram_head` 1600×1652 | `eg_exhibit_luxor_karnak_ram_head` 神の舟の、羊の頭 | Met 45.2.9「Ram head made for attachment to a barque」（`…/545960`。紀元前1080〜664年ごろ）の配信の画像（4000×4000） | 同上 | 羊の頭のまわり（2480×2560） |

- Met の検索は API の v1.1（`/public/collection/v1.1/search?q=…`）で行い、画像は `images.metmuseum.org/CRDImages/…` から取った。
- 候補にして使わなかった物：Maxime Du Camp の写真「カルナックのオベリスク」（Met 287126・291417。1849〜51年）は、女王のオベリスクの場面に絵を出さないことにしたので入れなかった。Charles K. Wilkinson と Nina de Garis Davies の、アメンの舟の行列の模写（Met 557797・557815・557839）は、舟の浮き彫りの場面に羊の頭の実物を出すことにしたので入れなかった。
- 女王の部屋の、削られた名前の輪の写真は、使えるライセンスの物を見つけられなかった。台詞と問いは Peter Brand の論文（2010年。図1・図2）の記述に合わせ、画像は出していない。
- 囲む所（`# exhibit_focus:`）：柱の頭＝まん中の開いた花 `0.22 0.12 0.66 0.43`、左の開いた花 `0.06 0.33 0.33 0.21`／窓＝格子の窓 `0.62 0.18 0.17 0.13`、名前の輪の列 `0.02 0.37 0.3 0.12`、つぼみの柱の頭 `0.02 0 0.33 0.25`。拡大して目で確かめた。金のアメンと羊の頭は、全体を見せるので囲む所はない。
