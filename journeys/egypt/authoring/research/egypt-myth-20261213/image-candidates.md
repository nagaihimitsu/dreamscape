# エジプト編：使える画像の候補（2026-12-13）

[video_kawae_culture.md](video_kawae_culture.md) の話題と、[kawae-checks.md](kawae-checks.md) の確かめに合わせて、使えるライセンスの画像を探した一覧。画像のファイルはダウンロードしていない（大きさを見るために、数件の URL に HEAD だけ送った）。

コモンズ以外の所蔵で探した2回目は [image-candidates-2.md](image-candidates-2.md)。
昔の本の図版（ベルゾーニ、レプシウス、シャンポリオン、カーターの本など）で探した3回目は [image-candidates-books.md](image-candidates-books.md)。

## この資料について

- 使えるライセンス：CC0・PD・CC BY・CC BY-SA（[FREE_ASSETS_GUIDE.md](../../../../../authoring/FREE_ASSETS_GUIDE.md)）。NC・ND の付いた物は、この一覧に「使えない」として書いた。
- 確かめた日は、すべて 2026-12-13。確かめ方：
  - **メトロポリタン美術館（Met）**：公開の API（`collectionapi.metmuseum.org/public/collection/v1/objects/<ID>`）で1件ずつ読み、`isPublicDomain` が `true` の物だけを「PD」とした。画像の URL は API の `primaryImage`、作品の頁は API の `objectURL`。Met の頁そのものは開いていない。
  - **トリノ・エジプト博物館の写真の記録**（Museo Egizio Photo Archive、https://archiviofotografico.museoegizio.it ）：頁の題に「Museo Egizio Photo Archive, Torino (CC0)」とあり、写真1枚ずつの欄にも「© CC0」とある。これを頁の HTML で確かめた。写真の説明（英語）もその頁から写した。作品の頁は、写真の集まりの頁。1枚ずつの頁の URL はない。
  - **ウィキメディア・コモンズ**：API（`imageinfo` の `extmetadata`）を1回だけ使った。2回目は 429（回数の制限）で断られたので、そこで止めた。
- 「何が写っているか」：
  - **実物の写真**：今の物を写した写真。
  - **古い写真**：19〜20世紀初めの写真。今と違う様子のことがある。
  - **模写**：20世紀の画家が、壁の絵を紙に写した絵（Met の模写は、ほとんどが原寸か縮尺つき）。
  - **実物**：博物館にある物の写真。
- 「メモ」には、今その観光地で見られる物か、別の場所の物を参考資料として見せる物かを書いた。公開・券の値段の今の様子は【未確認】。
- Museo Egizio の画像の URL は長いので、表の中では前の部分を略した。略した部分は表の上に書いた。

---

## 1. 太陽の夜の旅（羊頭の太陽・アムドゥアト・門の書・ケプリ）
観光地：ルクソール 王家の谷（KV17 セティ1世・KV62 ツタンカーメン・KV9 ラメセス6世）、王妃の谷（QV66）

Museo Egizio の略：`ME/KV/` = `https://archiviofotografico.museoegizio.it/data/media/STORICO/11-area-tebana/valle-dei-re/fotografie-ottocentesche/`、`ME/QV66/` = `https://archiviofotografico.museoegizio.it/data/media/STORICO/11-area-tebana/valle-delle-regine/qv66-tomba-di-nefertari/`

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Museo Egizio Photo Archive INV27_009 | Tomb of Seti I (KV17), burial chamber J | 古い写真（1870〜1888年、A. Beato?）。玄室 J の南東の側の、門の書の5時間目 | CC0（頁の題と写真の欄） | https://archiviofotografico.museoegizio.it/en/archive/theban-region/valley-of-the-kings/19th-century-pictures/ | `ME/KV/5099860693E2C5C30157227832A2347B/Inv27_009.std_full.jpg`（HEAD で 200、jpeg） | 今の KV17 で見られる壁（墓の公開と券は【未確認】） |
| Met 551100（25.3.28） | "Amduat" Papyrus of Henettawy, daughter of Isetemkheb | 実物（パピルス、前990〜前970年ごろ） | PD（API の `isPublicDomain`） | https://www.metmuseum.org/art/collection/search/551100 | https://images.metmuseum.org/CRDImages/eg/original/25.3.28_EGDP015978-5982_Stitiched.jpg | ニューヨークの物。アムドゥアトの参考資料 |
| Met 549650（25.3.33） | Amduat Papyrus Inscribed for Tiye | 実物（パピルス、前975〜前945年ごろ） | PD（API） | https://www.metmuseum.org/art/collection/search/549650 | https://images.metmuseum.org/CRDImages/eg/original/DP-41959-001.jpg | 参考資料 |
| Met 545191（30.3.32） | Funerary Papyrus of Nauny | 実物（パピルス。Met の分類にアムドゥアト） | PD（API） | https://www.metmuseum.org/art/collection/search/545191 | https://images.metmuseum.org/CRDImages/eg/original/LC-30_3_32_EGDP026790.jpg | 参考資料 |
| Met 553484（31.3.130） | Papyrus fragment with a painting of Khepri, Shu, Tefnut, Thoth, and Isis in a solar boat | 実物（パピルスの断片、前664年以後） | PD（API） | https://www.metmuseum.org/art/collection/search/553484 | https://images.metmuseum.org/CRDImages/eg/original/DP-39583-001.jpg | 太陽の舟のケプリ。参考資料 |
| Met 548363（66.99.166） | Head of a king as Khepri, possibly Ptolemy VI Philometor | 実物（石灰岩の頭） | PD（API） | https://www.metmuseum.org/art/collection/search/548363 | https://images.metmuseum.org/CRDImages/eg/original/DP109401.jpg | 参考資料 |
| Met 557831（15.5.10） | Western Sun Adored by Deities, Tomb of Djehutyemheb | 模写（1908年、Norman de Garis Davies） | PD（API） | https://www.metmuseum.org/art/collection/search/557831 | https://images.metmuseum.org/CRDImages/eg/original/LC-15_5_10_EGDP040161.jpg | 西の（沈む）太陽を神々が拝む場面。ジェフティエムヘブの墓の壁。参考資料 |
| Museo Egizio Photo Archive C01697 | QV66, vestibule, north wall, scene 10 | 古い写真（1904〜1935年）。イシスが王妃をケプリの方へ導く | CC0 | https://archiviofotografico.museoegizio.it/en/archive/theban-region/valley-of-the-queens/qv-66-tomb-of-nefertari/ | `ME/QV66/E450D52BCDDAEBEF0ADF930C09993F75/C01697.std_full.jpg` | 王妃の谷。ゲームの行き先には今ない |

- 見つからなかった：ツタンカーメン墓の玄室の壁（12頭のヒヒ・ヌト・口開け）、KV9 の天井のヌト、セティ1世墓の天文の天井と羊頭の太陽。Met にこれらの模写は見つからなかった。コモンズは今回探していない（2回目の問い合わせで 429）。

## 2. ヒヒ
観光地：王家の谷（KV62）、デイル・エル＝メディーナ（TT1）

Museo Egizio の略：`ME/TT1/` = `https://archiviofotografico.museoegizio.it/data/media/STORICO/11-area-tebana/deir-el-medina/tt1-tomba-di-sennedjem/`

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Museo Egizio Photo Archive C00077 | East wall of the tomb of Sennedjem (TT1) | 古い写真（1905〜1914年）。上に、両側にヒヒのいる太陽の舟。下に冥界の畑（「死者の書」110章） | CC0 | https://archiviofotografico.museoegizio.it/en/archive/theban-region/deir-el-medina/tt1-tomb-of-sennedjem/ | `ME/TT1/B1CC6EA159EE91FC9E917B58CB273500/C00077.std_full.jpg`（HEAD で 200、jpeg） | デイル・エル＝メディーナで今見られる壁（公開は【未確認】） |
| Met 549695（66.99.55） | Statuette depicting a worshipping baboon | 実物（小像、前1290〜前1224年ごろ） | PD（API） | https://www.metmuseum.org/art/collection/search/549695 | https://images.metmuseum.org/CRDImages/eg/original/LC-66_99_55_EGDP027982.jpg | 拝むヒヒ。参考資料 |

- 見つからなかった：ツタンカーメン墓の西の壁の12頭のヒヒ。

## 3. ヌト（天の女神）
| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Museo Egizio Photo Archive B00036 | Ceiling detail, tomb of Sennedjem (TT1) | 古い写真（1905〜1914年）。センネジェムと妻が、ヌトの注ぐ水を飲む | CC0 | https://archiviofotografico.museoegizio.it/en/archive/theban-region/deir-el-medina/tt1-tomb-of-sennedjem/ | `ME/TT1/62EE716C6BDEAB81BC80CA511190AB99/B00036.std_full.jpg` | デイル・エル＝メディーナ |
| Met 549265（1974.192） | Pectoral of a winged goddess, probably Nut | 実物（ファイアンスの胸飾り） | PD（API） | https://www.metmuseum.org/art/collection/search/549265 | https://images.metmuseum.org/CRDImages/eg/original/LC-1974_192_EGDP025591.jpg | 参考資料 |

- 見つからなかった：KV9（ラメセス6世）の天井の、太陽を飲み込み産むヌト。

## 4. ネフェルタリ墓（セネト・カエル・雌牛と舵・門番・色）
観光地：王妃の谷 QV66（ゲームの行き先には今ない）

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Museo Egizio Photo Archive E00349 | QV66, antechamber, scene 2 | 古い写真（1904〜1935年）。セネトをする王妃、王妃のバー、拝む王妃。星の天井 | CC0 | https://archiviofotografico.museoegizio.it/en/archive/theban-region/valley-of-the-queens/qv-66-tomb-of-nefertari/ | `ME/QV66/5C1E87C14BF828D333C904F4585CC584/E00349.std_full.jpg` | 白黒。「死者の書」17章 |
| Museo Egizio Photo Archive E00616 | QV66, first eastern annex, north wall, scene 14 | 古い写真（1904〜1935年）。トトの前の王妃。間に書く道具の入れ物とカエルの形の物。94章の始まり | CC0 | 同上 | `ME/QV66/2770338C5C6C267C03027F92E839B033/E00616.std_full.jpg`（HEAD で 200、jpeg、約2.2MB） | 白黒 |
| Museo Egizio Photo Archive E00613 | QV66, first eastern annexe, south wall, scene 17 | 古い写真（1904〜1935年）。7頭の雌牛と1頭の雄牛、4本の舵（148章） | CC0 | 同上 | `ME/QV66/20E797109476F11BB658B45F975E3882/E00613.std_full.jpg` | 白黒 |
| Museo Egizio Photo Archive C01619 | QV66, burial chamber, south-west corner, scene 29 | 古い写真（1904〜1935年）。最初の門と番人たち（144章） | CC0 | 同上 | `ME/QV66/1CE9BABF0A8E330DE4EF4CAB14485883/C01619.std_full.jpg` | 白黒 |
| Museo Egizio Photo Archive E00622 | QV66, antechamber, north wall, scene 4 | 古い写真（1904年）。天の牛、アヌビス、ホルスの4人の息子。中段に17章 | CC0 | 同上 | `ME/QV66/FC0CB9CADB78E07F82E96B90DEDDA638/E00622.std_full.jpg` | 白黒 |
| Museo Egizio Photo Archive C01931 | Floorplan and longitudinal section of the tomb of Nefertari | 図版（1904年、Francesco Ballerini の平面図と断面図、1:250） | CC0 | 同上 | `ME/QV66/DDB467B8C6887A51F430D865F4EE0665/C01931.std_full.jpg` | 墓のつくりの説明に |
| Met 548355（30.4.145） | Queen Nefertari Playing Senet | 模写（Nina de Garis Davies） | PD（API） | https://www.metmuseum.org/art/collection/search/548355 | https://images.metmuseum.org/CRDImages/eg/original/DT11770.jpg | 色つき |
| Met 557811（30.4.142） | Queen Nefertari being led by Isis | 模写（Charles K. Wilkinson） | PD（API） | https://www.metmuseum.org/art/collection/search/557811 | https://images.metmuseum.org/CRDImages/eg/original/DP167142.jpg | 色つき |
| Met 557812（30.4.143） | Vignette from the Book of the Dead, Tomb of Nefertari | 模写（Nina de Garis Davies） | PD（API） | https://www.metmuseum.org/art/collection/search/557812 | https://images.metmuseum.org/CRDImages/eg/original/LC-30_4_143_EGDP040159.jpg | 色つき。どの章の場面かは【未確認】（題と作者だけ見た） |
| Met 557813（30.4.144） | Queen Nefertari Kneeling in Adoration, Tomb of Nefertari | 模写（Nina de Garis Davies） | PD（API） | https://www.metmuseum.org/art/collection/search/557813 | https://images.metmuseum.org/CRDImages/eg/original/LC-30_4_144_EGDP036158.jpg | 色つき |

- Museo Egizio の QV66 の集まりには、写真が227枚ある（頁の「1/227」）。上はその一部。
- 見つからなかった：今の色の写真で、ライセンスを確かめられた物。

## 5. センネジェムの墓（冥界の畑・ネコと蛇・門番）
観光地：ルクソール デイル・エル＝メディーナ（TT1）。品物の一部はカイロのエジプト考古学博物館とニューヨークの Met にある。

Museo Egizio の略：`ME/TT1/`（2章と同じ）、`ME/CAI/` = `https://archiviofotografico.museoegizio.it/data/media/STORICO/3-il-cairo/museo-egizio-del-cairo/antichita/`

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Met 548354（30.4.2） | Sennedjem and Iineferti in the Fields of Iaru | 模写（1922年、Charles K. Wilkinson） | PD（API） | https://www.metmuseum.org/art/collection/search/548354 | https://images.metmuseum.org/CRDImages/eg/original/DT11771.jpg | 色つき。TT1 の東の壁の冥界の畑 |
| Met 548564（30.4.1） | Wall painting of a cat killing a serpent | 模写（1920〜1921年、Charles K. Wilkinson） | PD（API） | https://www.metmuseum.org/art/collection/search/548564 | https://images.metmuseum.org/CRDImages/eg/original/DP-39462-001.jpg | 色つき。ネコが蛇を切る |
| Museo Egizio Photo Archive C00079 | South wall, east side, tomb of Sennedjem (TT1) | 古い写真（1905〜1914年）。10の門の番人の前のセンネジェムと妻（145・146章） | CC0 | https://archiviofotografico.museoegizio.it/en/archive/theban-region/deir-el-medina/tt1-tomb-of-sennedjem/ | `ME/TT1/1388FB0A4798C8D2E67F654CCAE8CC42/C00079.std_full.jpg` | 白黒 |
| Museo Egizio Photo Archive Album3_090 | Gallery in the Egyptian Museum in Cairo. Sarcophagus of Khonsu | 古い絵葉書。センネジェムの息子コンスの、そり形の台の石棺（1886年に TT1 で見つかった） | CC0 | https://archiviofotografico.museoegizio.it/en/archive/cairo/egyptian-museum-cairo/antiquities/ | `ME/CAI/73434F6351156C1227A4DDA79B99A768/Album3_090.std_full.jpg` | 絵葉書の時点ではカイロの館にあった。今の場所は【未確認】 |

## 6. 心臓の秤と「死者の書」
観光地：エジプト考古学博物館（タハリール）のイウヤの「死者の書」は、画像が見つからなかった。下は参考資料。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Met 557830（33.8.21） | Anubis Weighing the Heart, Tomb of Nakhtamun | 模写（Nina de Garis Davies。TT341） | PD（API） | https://www.metmuseum.org/art/collection/search/557830 | https://images.metmuseum.org/CRDImages/eg/original/33.8.21_EGDP019648_Cropped.jpg | 色つき。心臓の秤 |
| Met 548344（30.3.31） | Book of the Dead for the Chantress of Amun, Nauny | 実物（パピルス、前1050年ごろ） | PD（API） | https://www.metmuseum.org/art/collection/search/548344 | https://images.metmuseum.org/CRDImages/eg/original/DT11633.jpg | メジェドと同じ第21王朝ごろの「死者の書」 |
| Met 550820（26.2.51） | Nesiamun's Book of the Dead | 実物（パピルス、前1080〜前945年ごろ） | PD（API） | https://www.metmuseum.org/art/collection/search/550820 | https://images.metmuseum.org/CRDImages/eg/original/LC-26_2_51_EGDP026757-6761-Stitched.jpg | 参考資料 |
| Met 544773（35.9.19a–e） | Funerary Papyrus of the Steward Sethnakht | 実物（パピルス、前1300〜前1200年ごろ） | PD（API） | https://www.metmuseum.org/art/collection/search/544773 | https://images.metmuseum.org/CRDImages/eg/original/35.9.19a-e_EGDP010220.jpg | 参考資料 |

- 使えない：Met の「死者の書」の中にも PD でない物がある（551142 Tiye、550899 Gautsoshen、551785 Henettawy など。API で `isPublicDomain` が `false`）。

## 7. メジェド
観光地：エジプト考古学博物館（タハリール）。所在は [kawae-checks.md](kawae-checks.md) の4章。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| エジプト考古学博物館 JE 95658（コモンズの写真） | Medjed Cairo 95658.png | 実物の写真（アンクエフエンコンスの「死者の書」の148章の挿絵のメジェド） | コモンズの表示は PD（`extmetadata`、1回目の問い合わせで確かめた）。元の写真は ushabtis.com（個人のサイト）の物。どのテンプレートで PD としたかは【未確認】 | https://commons.wikimedia.org/wiki/File:Medjed_Cairo_95658.png | https://upload.wikimedia.org/wikipedia/commons/7/7e/Medjed_Cairo_95658.png | 今カイロの館で見られる物（29室。展示で見えるかは【未確認】） |
| ボドメール財団 pBodmer 100（コモンズの写真） | Medjed Bodmer 100.jpg | 実物の写真（イニペフネケトの「死者の書」17章のメジェド。色付き） | コモンズの表示は PD。出どころは Fondation Martin Bodmer。テンプレートは【未確認】 | https://commons.wikimedia.org/wiki/File:Medjed_Bodmer_100.jpg | https://upload.wikimedia.org/wikipedia/commons/7/78/Medjed_Bodmer_100.jpg | スイスの物。参考資料 |
| ボドメール財団 pBodmer 101（コモンズの写真） | A depiction of Medjed from Papyrus Bodmer 101. 21st Dynasty.jpg | 実物の写真（黒い線のメジェド） | コモンズの表示は PD。出どころはボドメール財団の頁のウェブアーカイブ。テンプレートは【未確認】 | https://commons.wikimedia.org/wiki/File:A_depiction_of_Medjed_from_Papyrus_Bodmer_101._21st_Dynasty.jpg | https://upload.wikimedia.org/wikipedia/commons/c/c6/A_depiction_of_Medjed_from_Papyrus_Bodmer_101._21st_Dynasty.jpg | スイスの物。参考資料 |

- 使えない・確かめられない：
  - グリーンフィールド・パピルス（大英博物館 EA 10554）。コモンズの「Greenfield papyrus - sheet 12 / 76 - vignettes.png」は PD と表示されているが、出どころは大英博物館で、大英博物館の画像は CC BY-NC-SA。
  - Tarasenko の論文（2025年）の図。論文は CC BY 4.0 だが、図にはそれぞれ「© The Trustees of the British Museum」「© Photo Museo Egizio」などの別の権利が書いてある。線画は Cariddi 2018・Bruyère 1939・Milde 1991 から取った物。
  - トリノ 1818 の写真（papyri.museoegizio.it/d/258）。頁はログインが要って開けず、ライセンスは【未確認】。
  - カイロの JE 95637（アンクセンムト）と S.R. VII 10222（タバケンコンス）は、使える画像が見つからなかった。
- コモンズは2回目の問い合わせで 429 になったので、テンプレート（PD-Art など）と、元の写真を撮った人の権利の書き方は確かめていない。

## 8. カルナック（大列柱室・ヒツジのスフィンクス・第1塔門・タハルカの柱・オベリスク・神輿）
観光地：ルクソール カルナック神殿（今見られる）

Museo Egizio の略：`ME/KAR/` = `https://archiviofotografico.museoegizio.it/data/media/STORICO/11-area-tebana/complesso-templare-di-amon-a-karnak/fotografie-ottocentesche/`。作品の頁はどれも https://archiviofotografico.museoegizio.it/en/archive/theban-region/temple-complex-of-amon-in-karnak/19th-century-pictures/

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- |
| Museo Egizio Photo Archive INV18_001 | Great Hypostyle Hall, central columns | 古い写真（1870〜1888年、A. Beato）。大列柱室の中央の柱 | CC0 | `ME/KAR/C81FFBD5D53E497379FC1A919BC79ED0/Inv18_001.std_full.jpg` | 開いた花の柱頭の柱 |
| Museo Egizio Photo Archive INV03_008 | Great Hypostyle Hall, central colonnade | 古い写真（1870〜1888年、A. Beato?）。2人の男が柱の大きさを見せる | CC0 | `ME/KAR/918DE8A038C2A8FFF26BAF571C4F90F3/Inv03_008.std_full.jpg` | |
| Museo Egizio Photo Archive INV14_007 | Inside the Great Hypostyle Hall | 古い写真（1870〜1888年、A. Beato）。片付く前の石が通路をふさぐ | CC0 | `ME/KAR/02DAFA0709D043782327DD25E34964CC/Inv14_007.std_full.jpg` | 今と違う様子 |
| Museo Egizio Photo Archive INV03_001 | Avenue of (ram-headed) Sphinxes | 古い写真（1870〜1888年、A. Beato?）。参道のヒツジの頭のスフィンクス | CC0 | `ME/KAR/224D46490C7277702A1877158641E4E8/Inv03_001.std_full.jpg` | |
| Museo Egizio Photo Archive INV03_005 | First pylon from the Avenue of the Sphinxes | 古い写真（1870〜1888年、A. Beato?）。第1塔門の正面と、奥の大列柱室の通路 | CC0 | `ME/KAR/D56A960876F42B308C9A7995CC4B48C8/Inv03_005.std_full.jpg` | 正面の写真。裏の坂は写っていない |
| Museo Egizio Photo Archive INV36_003 | Collapsed second pylon, first courtyard | 古い写真（1896年、A. Beato?）。崩れた第2塔門と、手前にタハルカの柱の最後の1本。奥にトトメス1世とハトシェプストのオベリスクの先 | CC0 | `ME/KAR/39652C20CE0F5C1344A502FC5AB68FC9/Inv36_003.std_full.jpg` | |
| Museo Egizio Photo Archive Album2_059 | Central axial view through the second pylon | 古い写真（年は空欄）。右にタハルカの柱の残る1本、軸の奥にトトメス1世のオベリスク | CC0 | `ME/KAR/C8185B376F7A1DEA3AAAF7334AC5359E/Album2_059.std_full.jpg` | |
| Museo Egizio Photo Archive INV05_008 | Two obelisks of Hatshepsut near the Wadjet Hall | 古い写真（1860年、F. Bonfils）。立つオベリスクと、先が地面に落ちたオベリスク | CC0 | `ME/KAR/69FEC003324A8CCF97791EB89C4A280B/Inv05_008.std_full.jpg` | |
| Museo Egizio Photo Archive INV04_009 | Wadjet Hall from the south | 古い写真（1870〜1880年、H. Béchard）。ハトシェプストの2本のオベリスク（1本は立ち、1本は倒れている）と、奥にトトメス1世のオベリスク | CC0 | `ME/KAR/B26D9DC0B853743A24C236D8FF74273A/Inv04_009.std_full.jpg` | |
| Museo Egizio Photo Archive INV12_009 | Sanctuary of the sacred boat of Philip Arrhidaeus | 古い写真（1870〜1888年、A. Beato?）。王をアメンに引き合わせる場面と、聖なる舟を運ぶ場面 | CC0 | `ME/KAR/B980B78A0859174FE7AA99CBD5789F4E/Inv12_009.std_full.jpg` | 神輿の舟。ハトシェプストの部屋はこの祠の南 |
| Met 557797（31.6.5） | The Barque of Amun Arriving at the West Bank of Thebes | 模写（1930〜31年、Charles K. Wilkinson。TT19） | PD（API） | https://images.metmuseum.org/CRDImages/eg/original/LC-31_6_5_EGDP030095.jpg | アメンの舟。作品の頁 https://www.metmuseum.org/art/collection/search/557797 |
| Met 557815（30.4.6） | Procession from the Temple of Amun | 模写（1923〜1924年、Charles K. Wilkinson。TT16） | PD（API） | https://images.metmuseum.org/CRDImages/eg/original/LC-30_4_6_EGDP028226.jpg | 作品の頁 https://www.metmuseum.org/art/collection/search/557815 |
| Met 557839（36.4.1） | Painting of Ramesses IX before the barque of Amun from the tomb of Imiseba | 模写（1936年、Nina de Garis Davies。TT65） | PD（API） | https://images.metmuseum.org/CRDImages/eg/original/DP-39463-001.jpg | 作品の頁 https://www.metmuseum.org/art/collection/search/557839 |
| Met 545960（45.2.9） | Ram head made for attachment to a barque | 実物（舟に付けたヒツジの頭、青銅） | PD（API） | https://images.metmuseum.org/CRDImages/eg/original/DP139136.jpg | 神輿の舟の頭。作品の頁 https://www.metmuseum.org/art/collection/search/545960 |
| Met 552738（30.8.256） | Seated ram-headed god, possibly Amun-Re | 実物（ファイアンスの小像） | PD（API） | https://images.metmuseum.org/CRDImages/eg/original/DP-37109-001.jpg | 作品の頁 https://www.metmuseum.org/art/collection/search/552738 |

- 見つからなかった：ハトシェプストの名前の枠を削った壁（K21）、アンクの形の水の浮き彫り（K22）、第1塔門の裏の坂、パネジェムの巨像、カデシュの条約の壁。

## 9. ハトシェプスト女王葬祭殿（プント・女王の家族）
観光地：ルクソール デイル・エル＝バハリ（今見られる）

Museo Egizio の略：`ME/DB/` = `https://archiviofotografico.museoegizio.it/data/media/STORICO/11-area-tebana/deir-el-bahari/tempio-di-hatshepsut/`。作品の頁は https://archiviofotografico.museoegizio.it/en/archive/theban-region/deir-el-bahari/temple-of-hatshepsut/

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- |
| Museo Egizio Photo Archive C00832 | Punt, a village | 古い写真（年は空欄）。中段の柱廊の、プントの村の場面。壁の修復の前 | CC0 | `ME/DB/4327EAB71B1592FA2CE0D8B4A7388AF5/C00832.std_full.jpg` | 今と違う様子 |
| Museo Egizio Photo Archive C00845 | Punt, loading of tribute | 古い写真（年は空欄）。プントで品物をエジプトの船に積む。修復の前 | CC0 | `ME/DB/FBEB669A0EF77B85D4E265D68BE049C9/C00845.std_full.jpg` | |
| Museo Egizio Photo Archive C00836 | Punt, flora in the garden of Amun | 古い写真（年は空欄）。プントの木を「アメンの庭」に植える | CC0 | `ME/DB/289977A6A38320FCC1D52B6FB835C097/C00836.std_full.jpg` | |
| Met 544561（30.4.137） | Thutmose I and His Mother Seniseneb | 模写（1925年、Nina de Garis Davies） | PD（API） | https://images.metmuseum.org/CRDImages/eg/original/DP311573.jpg | 作品の頁 https://www.metmuseum.org/art/collection/search/544561 |
| Met 544559（30.4.138） | The Goddess Nekhbet, Temple of Hatshepsut | 模写（Charles K. Wilkinson、原寸） | PD（API） | https://images.metmuseum.org/CRDImages/eg/original/30.4.138_EGDP012970.jpg | 作品の頁 https://www.metmuseum.org/art/collection/search/544559 |
| Met 544606（30.4.152） | Men from Punt Carrying Gifts, Tomb of Rekhmire | 模写（Nina de Garis Davies。TT100） | PD（API） | https://images.metmuseum.org/CRDImages/eg/original/30.4.152_EGDP013029.jpg | 葬祭殿ではなく、宰相レクミラの墓のプントの人々。作品の頁 https://www.metmuseum.org/art/collection/search/544606 |

- 使えない：Met のプントの浮き彫りの石膏の型（591624〜591654、558420。Walter Tyndale）は `isPublicDomain` が `false`。Howard Carter の模写 566762（Hatshepsut's Grandmother, Seniseneb）と 566763（Hatshepsut's Mother, Queen Ahmose）も `false`。

## 10. 天文の天井（センエンムト）
観光地：ルクソール 西岸の TT353（ゲームの行き先にはない。公開は【未確認】）。セティ1世墓の天井と比べる参考資料。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Met 544566（48.105.52） | Astronomical Ceiling | 模写（Charles K. Wilkinson。TT353） | PD（API） | https://www.metmuseum.org/art/collection/search/544566 | https://images.metmuseum.org/CRDImages/eg/original/48.105.52_EGDP012289.jpg（HEAD で 200、jpeg） | 知られている中で最も古い天文の天井の模写 |

- 見つからなかった：セティ1世墓（KV17）の天文の天井。

## 11. サッカラ（ジェセル王の青い板・階段ピラミッド・セルダブ）
観光地：カイロ サッカラ（今見られる）

Museo Egizio の略：`ME/SAQ/` = `https://archiviofotografico.museoegizio.it/data/media/STORICO/5-saqqara/piramide-di-djoser-e-aree-limitrofe/fotografie/`

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Met 543904（48.160.1） | Wall tiles from the funerary apartments of king Djoser | 実物（青いファイアンスの板の壁の一部、高さ113cm） | PD（API） | https://www.metmuseum.org/art/collection/search/543904 | https://images.metmuseum.org/CRDImages/eg/original/DT258569.jpg | ニューヨークの物。サッカラの地下の壁と同じ板 |
| Museo Egizio Photo Archive Album1_008 | Step Pyramid of Djoser | 古い写真（1865〜1870年、V. R. Lanzone）。周りがまだ掘られていない。少しぼけている | CC0 | https://archiviofotografico.museoegizio.it/en/archive/saqqara/pyramid-of-djoser-and-nearby-areas/pictures/ | `ME/SAQ/4F67E82E9D9988913A04A2B2BBBA1A24/Album1_008.std_full.jpg` | |
| Museo Egizio Photo Archive MAFM_0240 | The Step Pyramid of Djoser seen from the pyramid of Unas | 古い写真（19世紀らしい） | CC0 | 同上 | `ME/SAQ/3D37A9A32B1198525925A6E911D13800/MAFM_0240.std_full.jpg` | ウナスのピラミッドから見た景色 |
| Museo Egizio Photo Archive Album3_039 | Ka statue of Djoser | 古い絵葉書。セルダブで見つかったジェセルのカァの像（カイロの館の展示） | CC0 | https://archiviofotografico.museoegizio.it/en/archive/cairo/egyptian-museum-cairo/antiquities/ | `ME/CAI/2A3365F07415D37CC87911101DA6AC7F/Album3_039.std_full.jpg` | 像の今の場所は【未確認】 |

- 見つからなかった：サッカラのセルダブ（目の穴のある部屋）の写真、地下の青い板の壁が今ある所の写真。

## 12. エジプト考古学博物館（タハリール）の展示物
観光地：カイロ エジプト考古学博物館。下の絵葉書は、写した時点の展示の様子（いつの物かは空欄）。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Museo Egizio Photo Archive Album3_003 | Central hall in the Egyptian Museum in Cairo | 古い絵葉書。1902年に開いた館の中央の広間 | CC0 | https://archiviofotografico.museoegizio.it/en/archive/cairo/egyptian-museum-cairo/antiquities/ | `ME/CAI/EBDAD72EFDDB99027A1CCA26630CEDEE/Album3_003.std_full.jpg` | |
| Museo Egizio Photo Archive Album3_016 | The Narmer Palette (Cairo CG 14716) | 古い絵葉書 | CC0 | 同上 | `ME/CAI/21C4601A336D0E10D3FF2EA1B0B9B9A6/Album3_016.std_full.jpg` | |
| Museo Egizio Photo Archive Album3_077 | Statue of Pharaoh Khafra (Cairo JE 10062) | 古い絵葉書 | CC0 | 同上 | `ME/CAI/7981000BFCC0F53B053125C6AD0F8075/Album3_077.std_full.jpg` | 頭の後ろのハヤブサの像 |
| Museo Egizio Photo Archive Album3_092 | Wooden boat model | 古い絵葉書。木の舟の模型 | CC0 | 同上 | `ME/CAI/E09E647A59A2F1E34FE5702B817D10DB/Album3_092.std_full.jpg` | どの墓の物かは説明にない |

- 見つからなかった：クフ王の象牙の小像（JE 36143）、イウヤの「死者の書」、ツタンカーメンの品。

## 13. 口開けの儀式
| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Met 543920（07.228.117a–h） | Model of the "Opening of the Mouth" ritual equipment | 実物（儀式の道具の模型の組、古王国） | PD（API） | https://www.metmuseum.org/art/collection/search/543920 | https://images.metmuseum.org/CRDImages/eg/original/DP112576.jpg | 参考資料 |

- 見つからなかった：ツタンカーメン墓の北の壁の、アイが口開けをする場面。

## 14. 見つからなかった話題（まとめ）
- 王家の谷の墓の今の壁：ツタンカーメン墓の玄室、セティ1世墓の天井と羊頭の太陽と縦穴、ラメセス6世墓のヌト。KV17 の門の書の古い写真（1章）だけが見つかった。
- カルナック：名前の枠を削った壁、アンクの水、第1塔門の裏の坂、パネジェムの巨像、カデシュの条約の壁、タハルカの柱の今の写真。
- 国連本部の条約の写し：国連の贈り物の頁は 403 で開けなかった。
- クフ王の象牙の小像、クフ王の船。
- メジェド：カイロの JE 95637 と S.R. VII 10222。
- コモンズは、2回目で 429 になったので、ほとんど探していない。Met と Museo Egizio の写真の記録で見つからなかった話題は、コモンズに使える写真があるかもしれない（【未確認】）。

## 15. 読めなかった所
- ウィキメディア・コモンズ：2回目の問い合わせで 429。
- トリノ・エジプト博物館のパピルスの頁（papyri.museoegizio.it）：ログインが要った。収蔵品の頁（collezioni.museoegizio.it）はエラー。
- 国連の贈り物の頁（un.org/ungifts）：403。
- Met の作品の頁：開いていない。ライセンスは API で確かめた。
