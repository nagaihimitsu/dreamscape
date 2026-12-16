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

## ハトシェプスト女王葬祭殿：`eg_luxor_hatshepsut.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_luxor_hatshepsut_punt_people` 450×430 | `eg_exhibit_luxor_hatshepsut_punt_people` プントの首長の一家 | Édouard Naville『The Temple of Deir el Bahari』Part III（Egypt Exploration Fund、1898年）図版 LXIX（Middle Colonnade, Southern Wall）。Internet Archive `the-temple-of-deir-el-bahari-pt.-3` の PDF から `pdfimages` で取り出した頁の画像 p-055（1019×1262） | 1898年刊、ナヴィルは1926年に亡くなった。IA の記録に権利の欄はない | エティの一団と魚の帯の所（200,560,650,990） |
| `eg_img_luxor_hatshepsut_punt_huts` 705×900 | `eg_exhibit_luxor_hatshepsut_punt_huts` プントの家と生き物 | 同じ本の図版 LXXI「Huts and inhabitants of Punt」。発掘で見つかったかけらを、ハワード・カーターが色つきで描いた図（下に署名「Howard Carter 1896」、「Scale half size of original」）。p-058（1031×1272） | 同上。カーターは1939年に亡くなった | 上の見出しと、下の題・署名を外す（140,150,845,1050） |
| `eg_img_luxor_hatshepsut_amun_ahmose` 710×840 | `eg_exhibit_luxor_hatshepsut_amun_ahmose` アメンと王妃イアフメス | 同じ著者の Part II（1896年）図版 XLVII「Amon with Queen Aahmes」。IA `the-temple-of-deir-el-bahari-pt.-2` の p-058（1622×1268） | 1896年刊、ナヴィルは1926年に亡くなった | 図の一部（830,200,1540,1040） |
| `eg_img_luxor_hatshepsut_khnum` 605×865 | `eg_exhibit_luxor_hatshepsut_khnum` ろくろの上の、女王とカー | Part II 図版 XLVIII「Khnum moulding the bodies of Hatshepsu and her double」。p-060（1243×1277）。クヌムの頭は石が欠けている | 同上 | 図の一部（50,200,655,1065） |
| `eg_img_luxor_hatshepsut_seated_statue` 728×1800 | `eg_exhibit_luxor_hatshepsut_seated_statue` 女王の座像 | Met 29.3.2「Seated Statue of Hatshepsut」（`https://www.metmuseum.org/art/collection/search/544450`。高さ197cm、MMA の1926〜28年の発掘、センエンムトの石切り場）の配信の画像 DP-24215-002.jpg（3000×4000） | Met の API の `isPublicDomain: true`（オープンアクセスの CC0） | 像のまわり（1440×3560） |

- 本の年は、IA の記録（1894）ではなく、テーベの調査団の文献表（`templeofhatshepsut.uw.edu.pl` の publications_1899）とハイデルベルク大学の電子化本の名（`naville1896bd2`）に合わせた（Part II は EEF の14冊目で1896年、Part III は16冊目で1898年）。頁の画像そのものに年は刷られていない。
- 本文は Part III の前書きで、図版はカーターとパーシー・ブラウンの二人の画家の手による、と読んだ。
- 首長と妻エティの石は、今はカイロのエジプト博物館にある（JE 14276。egypt-museum.com）。ブレステッド（1906年）の注には、この辺りの石が壁から盗まれ、古い出版物でしか読めない、とある。葬祭殿の壁に、いま写しがはめてあるかは確かめていない（場面では言わない）。
- 座像の字の列は、Met の写真を拡大して読んだ（左の列＝旗とパン・善き、かごとパン・二つの国、名前の輪マアトカーラー／右の列＝カモ・太陽・パン、名前の輪クネメト・アメン・ハトシェプスト）。Met の作品の頁は、Vercel の確認で開けなかった。
- 候補にして使わなかった物：Met 544849（花崗岩の座像 29.3.3）と 548307（女王の頭）。IA の `deirelbaharipart0000edou_o9x8` は第11王朝の神殿の本で、関係がなかった。
- 囲む所（`# exhibit_focus:`）：プントの人々＝エティの一団 `0.02 0.12 0.31 0.25`、魚の帯 `0 0.74 1 0.12`／プントの家＝柱の上の家 `0.04 0.01 0.52 0.5`／アメンと王妃＝向かい合う二人 `0.03 0.23 0.58 0.29`、寝台の女神たち `0 0.52 0.66 0.36`／クヌム＝二人の子 `0.39 0.46 0.15 0.24`、ヘケト `0.64 0.57 0.25 0.32`、上の字の列 `0.25 0.01 0.72 0.45`／座像＝左の列 `0.31 0.49 0.1 0.12`、右の列のカモと太陽とパン `0.71 0.49 0.11 0.05`。拡大して目で確かめた。

## デイル・エル＝メディーナ：`eg_luxor_deir_el_medina.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_luxor_deir_cat` 1600×937 | `eg_exhibit_luxor_deir_cat` 大蛇を斬る猫 | Met 30.4.1「Wall painting of a cat killing a serpent」（`https://www.metmuseum.org/art/collection/search/548564`。Charles K. Wilkinson の模写、1920〜21年、テンペラ・紙、47×84.5cm、原寸）の配信の画像 DP-39462-001.jpg（4000×2343） | Met の API の `isPublicDomain: true`（オープンアクセスの CC0）。Rogers Fund, 1930 | なし（縦横比を保って縮小） |
| `eg_img_luxor_deir_iaru` 1600×1039 | `eg_exhibit_luxor_deir_iaru` 葦の原の、夫婦の畑 | Met 30.4.2「Sennedjem and Iineferti in the Fields of Iaru」（`…/548354`。同じ人の模写、1922年、H54×W84.5cm、半分の大きさ）の配信の画像 DT11771.jpg（3811×2475） | 同上 | なし（縦横比を保って縮小） |

- どちらもセンネジェムの墓（TT1）の玄室の壁の模写。壁の傷んだ所も、灰色のまま写してある。
- 候補にして使わなかった物：インヘルカウの墓（TT359）の竪琴弾きの写真は、Wikimedia Commons の混み合いで利用条件を確かめられなかったので入れなかった。
- 囲む所（`# exhibit_focus:`）：猫＝猫 `0.33 0.3 0.27 0.63`、刃物と蛇の頭 `0.55 0.45 0.2 0.47`、木 `0.03 0.06 0.33 0.89`／畑＝刈る夫婦 `0.1 0.28 0.24 0.19`、麦 `0.33 0.28 0.45 0.19`、耕す夫と種をまく妻 `0.4 0.46 0.27 0.17`、まわりの水 `0.02 0.03 0.96 0.94`、上の段の小舟 `0.53 0.1 0.15 0.15`。

## サッカラ：`eg_cairo_saqqara.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_cairo_saqqara_djoser_statue` 1166×1800 | `eg_exhibit_cairo_saqqara_djoser_statue` ジェセル王の座像 | Museo Egizio Photo Archive（トリノ・エジプト博物館）の絵葉書 Album3_039。画像 `https://archiviofotografico.museoegizio.it/data/media/STORICO/3-il-cairo/museo-egizio-del-cairo/antichita/2A3365F07415D37CC87911101DA6AC7F/Album3_039.std_full.jpg`（5476×8717） | 一覧の頁（https://archiviofotografico.museoegizio.it/en/archive/cairo/egyptian-museum-cairo/antiquities/ ）の、その写真の欄の「CC0」と説明「Gallery in the Egyptian Museum in Cairo. Intact statue of the Ka of Pharaoh Djoser …」 | 余白と下の印刷の字（Statue of King Zoser (III Dyn.)・Cairo Museum）を外す（200,270,5220,8020 → 5020×7750）。右下の番号「753」は残る |
| `eg_img_cairo_saqqara_blue_tiles` 1206×1800 | `eg_exhibit_cairo_saqqara_blue_tiles` 地下の部屋の、青い板の壁 | Met 48.160.1「Wall tiles from the funerary apartments of king Djoser」（`https://www.metmuseum.org/art/collection/search/543904`。ファイアンス、H113×W73.7cm、紀元前2630〜2611年ごろ）の配信の画像 DT258569.jpg（2493×3722） | Met の API（`collectionapi.metmuseum.org/public/collection/v1/objects/543904`）の `isPublicDomain: true`（オープンアクセスの CC0）。Rogers Fund, by exchange, 1948 | なし（縦横比を保って縮小） |

- 座像の目の水晶と黒曜石、台座のホルス名、展示室46は、カイロのエジプト考古学博物館の作品の頁（`https://egyptianmuseumcairo.eg/?p=1376`）で読んだ。
- 台座の前の面の字のうち、どれがホルス名かは写真で見分けられなかった。囲む所は前の面の全体にし、台詞でも個々の字を指していない。
- 南の墓の、走る王の浮き彫りと、コブラの頭の帯の写真は、使えるライセンスの物を見つけられなかった。台詞は観光・考古省の南の墓の頁の記述に合わせ、画像は出していない。
- 囲む所（`# exhibit_focus:`）：座像＝顔 `0.41 0.09 0.18 0.11`、台の前の面の字 `0.26 0.87 0.48 0.11`／青い板＝板の並び `0.4 0.45 0.2 0.12`。拡大して目で確かめた。

## セラペウム：`eg_cairo_serapeum.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_cairo_serapeum_apis_bronze` 1600×1280 | `eg_exhibit_cairo_serapeum_apis_bronze` アピスの青銅の小像 | Met 04.2.486「Apis」（`https://www.metmuseum.org/art/collection/search/552470`。銅合金、H10.8×L12.6cm、664–30 BCE、Gift of Darius Ogden Mills, 1904）の配信の画像 04.2.486_EGDP014918.jpg（2000×1600） | Met の API（`collectionapi.metmuseum.org/public/collection/v1/objects/552470`）の `isPublicDomain: true`（オープンアクセスの CC0） | なし（縮小だけ） |
| `eg_img_cairo_serapeum_mariette_plate` 784×928 | `eg_exhibit_cairo_serapeum_mariette_plate` アピスの墓の部屋（1856年の挿し絵）。観察 `cairo_serapeum` の画像と、用語 `eg_term_cambyses` の画像にも使う | Internet Archive `choixdemonument00marigoog`（Mariette『Choix de monuments et de dessins découverts ou exécutés pendant le déblaiement du Sérapéum de Memphis』、Gide et J. Baudry、1856年。Google のスキャン）の PDF の33頁。図版の題「Vue de l'une des chambres intérieures de la tombe d'Apis」、署名「Barbot del.」 | 1856年刊。Internet Archive の項目の権利の欄が NOT_IN_COPYRIGHT | なし（PDF から図版の画像だけを `pdfimages` で取り出した。頁の余白と図版の題は元から入っていない） |

- メトロポリタン美術館の作品の頁はブラウザの確認で読めなかったので、展示の説明は公開 API の記録（年代・大きさ・寄贈）と、写真で見える所（額の三角、角のあいだの円盤とコブラ、背中の線）だけで書いた。
- 挿し絵の説明は、同じ本の9頁の図版 VI の説明（脇の部屋、アマシスの時代からの花崗岩の棺、部屋は64、ふたの上の石はさげすみの印だろうという見立て）を、PDF の頁の画像で読んで書いた。棺の重さ（マリエットは6万5千キロ以上と書く）は、後の測り方と違うので出していない。
- カンビュセスがアピスの前にひざまずく墓碑（ルーヴル）の写真は、ウィキメディア・コモンズの問い合わせが回数の制限で断られたので、使っていない。
- 囲む所（`# exhibit_focus:`）：小像＝額の三角 `0.32 0.28 0.1 0.12`。拡大して目で確かめた。

## ダハシュールとメンフィス：`eg_cairo_dahshur.ink`・`eg_cairo_tour_dahshur.ink`（2026-12-14）

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_cairo_dahshur_brick_pyramid_1857` 1600×1194 | `eg_exhibit_cairo_dahshur_brick_pyramid_1857` 化粧石をはがされたピラミッド（1857年ごろの写真） | Met 1973.608.2.1、Francis Frith「[Pyramid at Dahshûr]」（`https://www.metmuseum.org/art/collection/search/260973`。ca. 1857、鶏卵紙の焼き付け、15.4×20.8cm、The Elisha Whittelsey Collection, 1973）の配信の画像（3869×2904） | Met の API（`collectionapi.metmuseum.org/public/collection/v1/objects/260973`）の `isPublicDomain: true`（オープンアクセスの CC0） | 台紙の白い縁を外す（90,70,3790,2830 → 3700×2760） |
| `eg_img_cairo_dahshur_nefer_amulet` 1059×1800 | `eg_exhibit_cairo_dahshur_nefer_amulet` ネフェルのお守り（メンフィスの場面で先に出す） | Met 26.7.1095「Nefer Amulet」（`https://www.metmuseum.org/art/collection/search/571948`。ファイアンス、H2.2cm、ca. 1386–1347 BCE、アメンヘテプ3世の墓 WV22、Carnarvon/Carter excavations 1915、Purchase, Edward S. Harkness Gift, 1926）の配信の画像 26.7.1095_front.nk.jpg（1064×1808） | Met の API（`collectionapi.metmuseum.org/public/collection/v1/objects/571948`）の `isPublicDomain: true`（オープンアクセスの CC0） | なし（縮小だけ） |

- フリスの写真は、美術館の記録の題が「ダハシュールのピラミッド」だけで、どのピラミッドかは書かれていない（泥れんがの芯がむき出しの形から、黒いピラミッドかもしれないが、確かめていない）。展示の説明と台詞は「このあたりのピラミッド」とだけ言う。
- 屈折ピラミッドの中の杉の梁と、上の部屋の王の名前の石の写真は、使えるライセンスの物を探していない。台詞は Wikipedia「Bent Pyramid」の記述に合わせ、画像は出していない。
- 囲む所（`# exhibit_focus:`）：お守り＝下のふくらみ（心臓）`0.27 0.53 0.46 0.40`。縮小した画像で目で確かめた。

## 南行きの夜行列車：`cairo.ink` の展示（2026-12-16）

彼女が列車で読む「王家の谷のお墓の案内の本」の絵。展示の欄は `cairo.ink` の終わりに書いた（行の札 `# exhibit:` は、書き直し中の `eg_cairo_depart.ink` に別の担当が書く）。

| 画像（assets の id） | 展示の欄 | 元 | ライセンスの確かめ方 | 切り抜き |
| --- | --- | --- | --- | --- |
| `eg_img_cairo_train_book_of_gates` 1600×1285 | `eg_exhibit_cairo_train_book_of_gates` 門の書の、門と太陽の舟 | Samuel Sharpe・Joseph Bonomi『The Alabaster Sarcophagus of Oimeneptah I.』（1864年）図版 10（セティ1世の石棺の内側の線画）。Internet Archive `alabastersarcoph64shar`（Wellesley College Library のスキャン）の頁 n74（IIIF の `$75`、3590×2327） | 1864年刊。シャープは1881年没、ボノミは1878年没。Internet Archive の記録の `possible-copyright-status` は `NOT_IN_COPYRIGHT` | 門と11番目の時間の場面だけ（884,168,3432,2214 → 2548×2046）。1600×1285に縮小 |
| `eg_img_cairo_train_amduat_boat` 1422×640 | `eg_exhibit_cairo_train_amduat_boat` アムドゥアトの、真夜中の太陽の舟 | E. A. Wallis Budge『The Egyptian Heaven and Hell』第1巻（1905年）140頁の図「The Boat of Af, the dead Sun-god, in the Seventh Hour」。Internet Archive `theegyptianheave01budgiala`（University of California Libraries のスキャン）の頁 n151（IIIF の `$152`、1565×2704） | 1905年刊。バッジは1934年没。Internet Archive の記録の `possible-copyright-status` は `NOT_IN_COPYRIGHT` | 図だけ（40,1070,1462,1710 → 1422×640）。縮小なし |
| `eg_img_cairo_train_amduat_apep` 1420×536 | `eg_exhibit_cairo_train_amduat_apep` アムドゥアトの、刃物で止められた大蛇 | 同じ本の142頁の図「The serpent Nehà-hrà being fettered by Serqet and Her-tesu-f」。頁 n153（IIIF の `$154`、1565×2704） | 同上 | 図だけ（80,1056,1500,1592 → 1420×536）。縮小なし |

- 置き場所：頼まれたとおり、旅の共通の `content/photos/tourism/egypt/` に置いた（都市のフォルダではない。データの path は同じ `assets/tourism/egypt/<名>.webp`）。
- 門の書の図版は、ニューヨーク大学とコーネル大学のスキャンでは図版が左右の半分ずつ別の頁に分かれていたので、見開きが1頁に入っている Wellesley College Library のスキャンを使った（つなぎ合わせはしていない）。バッジの本の門の書の図（第2巻）は、門と舟が別の図に分かれていたので使っていない。
- 図版 10 の中身は、バッジ『The Egyptian Heaven and Hell』第2巻の第13章（279〜297頁）で確かめた。門は11番目の時間に入る門で、尾で立つ大蛇が見張り、とげの壁の通り道に二匹のコブラが火を吐く。門を入った所が11番目の時間で、メヘンの蛇に包まれた祠の中に羊の頭の太陽神（アフ・ラー）が立つ舟を、四人の神が引く。舟の前の刃物を持つ神々は、アポピスを切る九人のうちの三人（しばられたアポピスは図版 9 にあり、この画像には入っていない）。
- アムドゥアトの7番目の時間は、舟とアポピスが1頁に入ったパブリックドメインの図が見つからなかったので、バッジ第1巻の140頁（舟）と142頁（アポピス）の2つの展示にした。バッジの図は、ルフェビュールたちの1886年のセティ1世の墓の図版をなぞったもの（第3巻の序文 xii〜xiii 頁）。メトロポリタン美術館のアムドゥアトのパピルス（551100・549650・545191）は、7番目の時間が描かれていなかった。ルフェビュールの図版の本は Internet Archive に見つからなかった。ウィキメディア・コモンズは問い合わせが回数の制限で断られたので使っていない。
- 囲む所（`# exhibit_focus: x y 幅 高さ`。左上が 0 0。縮小した画像に枠を描いて目で確かめた）：
  - 門の書：門の全体 `0 0.03 0.36 0.95`、見張りの大蛇（尾で立つ全身）`0.26 0.03 0.09 0.93`、大蛇の頭 `0.255 0.03 0.1 0.15`、火を吐く二匹のコブラ（とげの壁の上）`0.13 0.07 0.15 0.3`、白い冠をのせた二本の杖 `0.05 0.34 0.1 0.62`、太陽の舟 `0.35 0.46 0.25 0.19`、祠の中の羊の頭の太陽神とメヘン `0.425 0.46 0.11 0.18`、舟を引く四人の神 `0.615 0.49 0.19 0.15`、刃物を持つ三人の神 `0.81 0.49 0.185 0.15`。
  - アムドゥアトの舟：舟の全体 `0.05 0.38 0.93 0.61`、祠の太陽神とメヘン `0.53 0.34 0.17 0.55`、メヘンの蛇の頭 `0.62 0.38 0.1 0.2`、舳先のイシス `0.79 0.42 0.17 0.47`、艫の櫂を持つ神 `0.08 0.44 0.2 0.54`。
  - アムドゥアトの大蛇：大蛇の全体 `0.01 0.62 0.98 0.37`、大蛇の頭 `0.01 0.7 0.13 0.25`、首に帯をかけるセルケト `0.08 0.48 0.15 0.48`、尾をしばる神 `0.8 0.38 0.15 0.6`、まん中の刃物1本 `0.48 0.6 0.11 0.39`、刃物六本 `0.06 0.62 0.78 0.37`。
- `npm run images:optimize -- --journey egypt` で3枚とも「そのまま」になることを確かめた。
