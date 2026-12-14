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
