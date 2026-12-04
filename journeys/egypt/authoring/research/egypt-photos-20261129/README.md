# エジプト編 写真の候補と権利の確認（2026-11-29）

エジプト編（カイロ・ギザ、ルクソール）の観光写真の候補です。Wikimedia Commons の API（`action=query&prop=imageinfo&iiprop=url|size|extmetadata`）で、2026-11-29 に作者・ライセンス・ライセンスのURL・大きさ・直接のファイルURLを取得した値だけを書いています。機械で読める形は同じフォルダの `photos.json`。

## 使う前に（確かめたことと、まだのこと）
- 確かめた：全件のライセンス欄は API の値で、ほとんどは、ファイルページの元の文（`action=raw` のライセンス札）とも一致した（CC BY・CC BY-SA・CC0）。Vyacheslav Argenberg の7件（サッカラ、メンフィス、夜のカイロ、カルナック大列柱室、夜のルクソール神殿、王家の谷、ハトシェプスト）と Wknight94 の1件（サッカラ）は、元の文から札を機械で読み取れず、API の値のみ確認。
- 画像そのものはダウンロードしていません。**写真の中身（顔の大きさ・看板・時刻と場面の合い）は目視していません**。説明文と題だけで選んだので、取り込む担当が見て決めてください（RESEARCH_PITFALLS 5.2〜5.3）。
- 作者名は API の `Artist` 欄を、HTML の札を除いて写したもの。`creditJa` にする前にページで署名の形を見ること。
- Flickr 由来のもの（David Berkowitz、Jorge Láscar、Joonas Plaan、V Manninen、Richard Mortel、aussiejeff など）は、Flickr 側のライセンスの確認（FlickreviewR）を取り込み時に見ること。
- CC BY-SA は、変換版・加工版も同じライセンスで出す（`modificationJa` に一文）。
- 縦横：すべて横長。長辺2000px以上（最小は夜のナイルとカイロタワー 2048px、Khan のV Manninen 2048px）。
- 夜の場面には「夜」の列の写真。Commons に自由なライセンスの夜行列車の寝台車は見つからず、駅の昼の写真だけ（下の「見つからなかったもの」）。

## 外した候補と理由
- `File:Grand Egyptian Museum 2025 (70046).jpg` と `File:Cairo Citadel 2026.jpg`（どちらも Amr F.Nagy、API は「Public domain」）：ページの元の文の札は `{{self|cc-by-sa-4.0}}` で、API の値と食い違った。前者は説明も「展示品（2025年12月）」で外観ではなかった。どちらも使わず、別の写真に替えた。
- 夜の `File:Cairo Tower at night, March 2025.jpg`：正方形（3024×3024）で横長でない。
- `File:Khan el-Khalili 2019.jpg`：縦横が近い（4603×4000）。
- 国立エジプト文明博物館の「王のミイラ」の展示そのものの写真は探していない（館内の撮影・展示物の権利が別に要る恐れ。外観のみ）。

## 見つからなかったもの
- 夜行列車の寝台車（外観・車内）：「Egyptian sleeper train」「Egypt train sleeper」「Egyptian train sleeping car interior」「Abela Egypt sleeping train」「Egyptian National Railways passenger train」で検索し、該当なし。カテゴリの確認は、アクセス制限（HTTP 429）で終えていない。代わりにラムセス駅2枚（外観・ホーム）。寝台車は、画像を作る（自作の絵）か、別の探し方（駅の夜景、ホームの列車）を検討。
- ルクソールの夜景のうち、王家の谷・ハトシェプスト・メムノンは夜の写真なし（場面に要るなら別に探す）。
- アズハル・モスクの外のミナレット単体など、サブ以外の細部は未調査。

## 写真の一覧
列：ファイル名／ページ／直接URL／作者／ライセンス／大きさ／何が写っているか（題と説明からの推定）／使い道（main 全景、detail 観察に使える細部、night 夜景、date デート）。

## カイロ・ギザ

### ギザの三大ピラミッド

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:All Gizah Pyramids.jpg](https://commons.wikimedia.org/wiki/File:All_Gizah_Pyramids.jpg) | Ricardo Liberato | [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0) | 4372×2906 | 三大ピラミッドとギザの台地の全景 |
| detail | [File:Pyramid of Cheops - side.jpg](https://commons.wikimedia.org/wiki/File:Pyramid_of_Cheops_-_side.jpg) | kallerna | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 3000×2000 | クフ王のピラミッドの側面。石積みの段 |
| detail | [File:The Great Pyramid of Giza from southeast corner.JPG](https://commons.wikimedia.org/wiki/File:The_Great_Pyramid_of_Giza_from_southeast_corner.JPG) | MusikAnimal | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 6000×4000 | 南東の角から見上げた大ピラミッドの石積み |
| night | [File:Pyramid of Giza at night - panoramio (2).jpg](https://commons.wikimedia.org/wiki/File:Pyramid_of_Giza_at_night_-_panoramio_(2).jpg) | David Broad | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0) | 4288×2848 | 夜のギザのピラミッド |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/a/af/All_Gizah_Pyramids.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/8/86/Pyramid_of_Cheops_-_side.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/9/9e/The_Great_Pyramid_of_Giza_from_southeast_corner.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/b/b1/Pyramid_of_Giza_at_night_-_panoramio_%282%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### 大スフィンクス

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Great Sphinx of Giza (2).jpg](https://commons.wikimedia.org/wiki/File:Great_Sphinx_of_Giza_(2).jpg) | Hamerani | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 6016×4016 | 大スフィンクスの正面 |
| detail | [File:The Sphinx and Pyramid of Khafre.jpg](https://commons.wikimedia.org/wiki/File:The_Sphinx_and_Pyramid_of_Khafre.jpg) | kallerna | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 2900×2195 | スフィンクスとカフラー王のピラミッド |
| detail | [File:Gizeh-Stele du reve.jpg](https://commons.wikimedia.org/wiki/File:Gizeh-Stele_du_reve.jpg) | Kurohito | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 3264×2448 | 足もとの夢の碑文（トトメス4世） |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/4/4e/Great_Sphinx_of_Giza_%282%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/9/91/The_Sphinx_and_Pyramid_of_Khafre.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/8/8b/Gizeh-Stele_du_reve.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### 大エジプト博物館（GEM）

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Grand Egyptian Museum Facade.jpg](https://commons.wikimedia.org/wiki/File:Grand_Egyptian_Museum_Facade.jpg) | Slyronit | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 5712×4284 | 大エジプト博物館の正面 |
| detail | [File:Grand Staircase (GEM).jpg](https://commons.wikimedia.org/wiki/File:Grand_Staircase_(GEM).jpg) | Richard Mortel from Riyadh, Saudi Arabia | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0) | 4000×3000 | 大階段の展示 |
| night | [File:GEM staircase at night with visitors 2025.jpg](https://commons.wikimedia.org/wiki/File:GEM_staircase_at_night_with_visitors_2025.jpg) | Matthäus Wander | [CC0](http://creativecommons.org/publicdomain/zero/1.0/deed.en) | 4096×3072 | 夜の大階段 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/3/32/Grand_Egyptian_Museum_Facade.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/b/bb/Grand_Staircase_%28GEM%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/b/b9/GEM_staircase_at_night_with_visitors_2025.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### サッカラ

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Pyramid of Djoser 2010.jpg](https://commons.wikimedia.org/wiki/File:Pyramid_of_Djoser_2010.jpg) | Wknight94 talk | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 4272×2848 | ジェセル王の階段ピラミッド |
| detail | [File:Saqqara, Pyramid of Djoser 2, Ancient Egypt.jpg](https://commons.wikimedia.org/wiki/File:Saqqara,_Pyramid_of_Djoser_2,_Ancient_Egypt.jpg) | Vyacheslav Argenberg | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0) | 3072×2048 | 階段ピラミッドを近くから |
| detail | [File:26645- colonnaded entrance to Djoser's step pyramid complex at Saqqara.jpg](https://commons.wikimedia.org/wiki/File:26645-_colonnaded_entrance_to_Djoser%27s_step_pyramid_complex_at_Saqqara.jpg) | Panegyrics of Granovetter | [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0) | 8071×5313 | ジェセル王の複合体の入口の列柱 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/3/3e/Pyramid_of_Djoser_2010.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/e/e6/Saqqara%2C_Pyramid_of_Djoser_2%2C_Ancient_Egypt.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/9/91/26645-_colonnaded_entrance_to_Djoser%27s_step_pyramid_complex_at_Saqqara.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### シタデルとムハンマド・アリー・モスク

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Muhammad Ali Pasha Mosque and Mauseloum - Cairo Citadel 20190604 124942.jpg](https://commons.wikimedia.org/wiki/File:Muhammad_Ali_Pasha_Mosque_and_Mauseloum_-_Cairo_Citadel_20190604_124942.jpg) | Ashashyou | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 3968×2976 | シタデルの中庭とムハンマド・アリー・モスク |
| detail | [File:Muhammad Ali Mosque, Citadel, Cairo, Egypt3.jpg](https://commons.wikimedia.org/wiki/File:Muhammad_Ali_Mosque,_Citadel,_Cairo,_Egypt3.jpg) | Diego Delso | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 3592×1997 | ムハンマド・アリー・モスクの外観 |
| detail | [File:Panorama of Cairo from the Citadel of Saladin.JPG](https://commons.wikimedia.org/wiki/File:Panorama_of_Cairo_from_the_Citadel_of_Saladin.JPG) | Ismael zniber | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 8312×2316 | シタデルからのカイロの眺め |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/5/5a/Muhammad_Ali_Pasha_Mosque_and_Mauseloum_-_Cairo_Citadel_20190604_124942.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/b/b4/Muhammad_Ali_Mosque%2C_Citadel%2C_Cairo%2C_Egypt3.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/1/16/Panorama_of_Cairo_from_the_Citadel_of_Saladin.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### イスラーム地区（スルタン・ハサン、アズハル）

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Madrassa of Sultan Hassan.jpg](https://commons.wikimedia.org/wiki/File:Madrassa_of_Sultan_Hassan.jpg) | Mohammed Moussa | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 3672×2504 | スルタン・ハサンのマドラサ |
| detail | [File:Al Sultan Hassan Mosque.jpg](https://commons.wikimedia.org/wiki/File:Al_Sultan_Hassan_Mosque.jpg) | Basssant Meligy | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 5642×3761 | スルタン・ハサン・モスクの中庭 |
| detail | [File:The Al-Azhar Mosque in Cairo 2026 01.jpg](https://commons.wikimedia.org/wiki/File:The_Al-Azhar_Mosque_in_Cairo_2026_01.jpg) | CumaliOnal | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 4608×2592 | アズハル・モスクの中庭 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/3/36/Madrassa_of_Sultan_Hassan.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/b/bc/Al_Sultan_Hassan_Mosque.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/a/a3/The_Al-Azhar_Mosque_in_Cairo_2026_01.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### ハーン・ハリーリ

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Mercado de Khan el-Khalili, El Cairo, Egipto3.jpg](https://commons.wikimedia.org/wiki/File:Mercado_de_Khan_el-Khalili,_El_Cairo,_Egipto3.jpg) | Diego Delso | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 3888×2592 | ハーン・ハリーリの市場 |
| detail | [File:Mercado de Khan el-Khalili, El Cairo, Egipto1.jpg](https://commons.wikimedia.org/wiki/File:Mercado_de_Khan_el-Khalili,_El_Cairo,_Egipto1.jpg) | Diego Delso | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 3888×2592 | 市場の路地 |
| detail | [File:The Khan el-Khalili market in Cairo, Egypt (2743501345).jpg](https://commons.wikimedia.org/wiki/File:The_Khan_el-Khalili_market_in_Cairo,_Egypt_(2743501345).jpg) | V Manninen from Funland | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0) | 2048×1536 | 市場の店先 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/9/97/Mercado_de_Khan_el-Khalili%2C_El_Cairo%2C_Egipto3.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/0/06/Mercado_de_Khan_el-Khalili%2C_El_Cairo%2C_Egipto1.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/d/dc/The_Khan_el-Khalili_market_in_Cairo%2C_Egypt_%282743501345%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### オールド・カイロのコプト地区（吊り下げ教会）

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Hanging Church, Old Cairo, Egypt3.jpg](https://commons.wikimedia.org/wiki/File:Hanging_Church,_Old_Cairo,_Egypt3.jpg) | Diego Delso | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 3598×2424 | 吊り下げ教会 |
| detail | [File:By ovedc - Hanging Church (Cairo) - 01.jpg](https://commons.wikimedia.org/wiki/File:By_ovedc_-_Hanging_Church_(Cairo)_-_01.jpg) | Ovedc | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 5312×2988 | 吊り下げ教会の正面 |
| detail | [File:Coptic Cairo 2022 10.jpg](https://commons.wikimedia.org/wiki/File:Coptic_Cairo_2022_10.jpg) | Onceinawhile | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 9988×3946 | コプト地区の広がり |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/3/3c/Hanging_Church%2C_Old_Cairo%2C_Egypt3.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/c/cd/By_ovedc_-_Hanging_Church_%28Cairo%29_-_01.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/d/d5/Coptic_Cairo_2022_10.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### ナイルのファルーカ

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:FELUCCA NILE TRIP (2).jpg](https://commons.wikimedia.org/wiki/File:FELUCCA_NILE_TRIP_(2).jpg) | Myousry6666 | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 5315×3543 | ナイルのファルーカ |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/2/2c/FELUCCA_NILE_TRIP_%282%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### アズハル公園の夕暮れ

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Al-Azhar Sunset.jpg](https://commons.wikimedia.org/wiki/File:Al-Azhar_Sunset.jpg) | Waynemowery | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 5310×3983 | アズハル公園の丘の夕暮れ |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/3/36/Al-Azhar_Sunset.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### カイロタワー

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Gezira Tower - Cairo, Egypt.jpg](https://commons.wikimedia.org/wiki/File:Gezira_Tower_-_Cairo,_Egypt.jpg) | David Berkowitz | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0) | 4000×3000 | カイロタワー |
| night | [File:Nile and Cairo Tower at night - panoramio.jpg](https://commons.wikimedia.org/wiki/File:Nile_and_Cairo_Tower_at_night_-_panoramio.jpg) | Daniel Nussbaum | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 2048×1536 | 夜のナイルとカイロタワー |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/f/fd/Gezira_Tower_-_Cairo%2C_Egypt.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/4/45/Nile_and_Cairo_Tower_at_night_-_panoramio.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### ムイッズ通り

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Islamic-cairo-street.jpg](https://commons.wikimedia.org/wiki/File:Islamic-cairo-street.jpg) | Joonas Plaan from Tallinn, Estonia | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0) | 3648×2736 | ムイッズ通り |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/4/46/Islamic-cairo-street.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### イブン・トゥールーン・モスク

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Kairo Ibn Tulun Moschee BW 5.jpg](https://commons.wikimedia.org/wiki/File:Kairo_Ibn_Tulun_Moschee_BW_5.jpg) | Berthold Werner | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0) | 3641×2378 | イブン・トゥールーン・モスク |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/e/e0/Kairo_Ibn_Tulun_Moschee_BW_5.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### タハリールのエジプト考古学博物館

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Facade of the Egyptian Museum, Tahrir Square, Cairo, Egypt1.jpg](https://commons.wikimedia.org/wiki/File:Facade_of_the_Egyptian_Museum,_Tahrir_Square,_Cairo,_Egypt1.jpg) | Diego Delso | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 3426×2359 | エジプト考古学博物館の正面 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/d/d1/Facade_of_the_Egyptian_Museum%2C_Tahrir_Square%2C_Cairo%2C_Egypt1.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### 国立エジプト文明博物館

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:National Museum of Egyptian Civilization (NMEC) 31.jpg](https://commons.wikimedia.org/wiki/File:National_Museum_of_Egyptian_Civilization_(NMEC)_31.jpg) | Rowyda elshaer | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 4000×3000 | 国立エジプト文明博物館 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/6/6e/National_Museum_of_Egyptian_Civilization_%28NMEC%29_31.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### ピラミッドの音と光のショー

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| night | [File:Son et lumière sound and light show at Giza 4.JPG](https://commons.wikimedia.org/wiki/File:Son_et_lumi%C3%A8re_sound_and_light_show_at_Giza_4.JPG) | MusikAnimal | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 6000×4000 | ギザの音と光のショー |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/2/27/Son_et_lumi%C3%A8re_sound_and_light_show_at_Giza_4.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### ダハシュールの屈折ピラミッド

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Bent Pyramid of Snofru.jpg](https://commons.wikimedia.org/wiki/File:Bent_Pyramid_of_Snofru.jpg) | Darer101 | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 4608×3072 | 屈折ピラミッド |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/a/af/Bent_Pyramid_of_Snofru.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### メンフィス

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Memphis, Pharaoh Rameses II, Ancient Egypt.jpg](https://commons.wikimedia.org/wiki/File:Memphis,_Pharaoh_Rameses_II,_Ancient_Egypt.jpg) | Vyacheslav Argenberg | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0) | 3072×2048 | メンフィスのラムセス2世像 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/c/cf/Memphis%2C_Pharaoh_Rameses_II%2C_Ancient_Egypt.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### カイロの街角

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| night | [File:Cairo, Night in Cairo, Egypt.jpg](https://commons.wikimedia.org/wiki/File:Cairo,_Night_in_Cairo,_Egypt.jpg) | Vyacheslav Argenberg | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0) | 3072×2048 | 夜のカイロ（タラアト・ハルブ通り） |
| night | [File:Cairo at night (14772813716).jpg](https://commons.wikimedia.org/wiki/File:Cairo_at_night_(14772813716).jpg) | Jorge Láscar from Melbourne, Australia | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0) | 4288×2848 | 夜のカイロの街並み |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/2/25/Cairo%2C_Night_in_Cairo%2C_Egypt.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/8/8d/Cairo_at_night_%2814772813716%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### 夜行列車（ラムセス駅）

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Ramses Station.JPG](https://commons.wikimedia.org/wiki/File:Ramses_Station.JPG) | Faris El-Gwely | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 4247×3216 | ラムセス駅の外観 |
| detail | [File:Cairo Train Station.jpg](https://commons.wikimedia.org/wiki/File:Cairo_Train_Station.jpg) | Peter Astbury | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0) | 2592×1952 | ラムセス駅のホーム |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/4/4f/Ramses_Station.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/5/58/Cairo_Train_Station.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

## ルクソール

### カルナック神殿

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Karnak temple complex 12.jpg](https://commons.wikimedia.org/wiki/File:Karnak_temple_complex_12.jpg) | Hamerani | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 5861×3913 | カルナック神殿の全景 |
| detail | [File:Luxor, Egypt, Karnak, Great Hypostyle Hall, Columns 2.jpg](https://commons.wikimedia.org/wiki/File:Luxor,_Egypt,_Karnak,_Great_Hypostyle_Hall,_Columns_2.jpg) | Vyacheslav Argenberg | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0) | 3072×2048 | 大列柱室の柱 |
| detail | [File:Obelisk of Hatshepsut at Karnak.jpg](https://commons.wikimedia.org/wiki/File:Obelisk_of_Hatshepsut_at_Karnak.jpg) | PirouzZ | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 3993×2993 | ハトシェプスト女王のオベリスク |
| night | [File:Sound and Light show in Karnak Temple.JPG](https://commons.wikimedia.org/wiki/File:Sound_and_Light_show_in_Karnak_Temple.JPG) | OmarShawki | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 4928×3264 | カルナックの音と光のショー |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/a/aa/Karnak_temple_complex_12.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/9/93/Luxor%2C_Egypt%2C_Karnak%2C_Great_Hypostyle_Hall%2C_Columns_2.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/4/4b/Obelisk_of_Hatshepsut_at_Karnak.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/7/7a/Sound_and_Light_show_in_Karnak_Temple.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### ルクソール神殿

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Templo de Luxor, Luxor, Egipto, 2022-04-01, DD 02.jpg](https://commons.wikimedia.org/wiki/File:Templo_de_Luxor,_Luxor,_Egipto,_2022-04-01,_DD_02.jpg) | Diego Delso | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 6528×4043 | ルクソール神殿の塔門とオベリスク |
| detail | [File:Luxor Temple R15.jpg](https://commons.wikimedia.org/wiki/File:Luxor_Temple_R15.jpg) | Marc Ryckaert | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 4824×3162 | アメンヘテプ3世の列柱廊 |
| detail | [File:Avenue of Sphinxes leading up to Luxor Temple.JPG](https://commons.wikimedia.org/wiki/File:Avenue_of_Sphinxes_leading_up_to_Luxor_Temple.JPG) | MusikAnimal | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 6000×4000 | スフィンクス参道 |
| night | [File:Luxor Temple at night, lights, Luxor, Egypt.jpg](https://commons.wikimedia.org/wiki/File:Luxor_Temple_at_night,_lights,_Luxor,_Egypt.jpg) | Vyacheslav Argenberg | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0) | 3072×2048 | 夜のルクソール神殿 |
| night | [File:Luxor Temple at Night - Luxor, Egypt (4058020153).jpg](https://commons.wikimedia.org/wiki/File:Luxor_Temple_at_Night_-_Luxor,_Egypt_(4058020153).jpg) | David Berkowitz from New York, NY, USA | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0) | 4000×3000 | 夜のルクソール神殿 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/f/fc/Templo_de_Luxor%2C_Luxor%2C_Egipto%2C_2022-04-01%2C_DD_02.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/2/22/Luxor_Temple_R15.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/2/23/Avenue_of_Sphinxes_leading_up_to_Luxor_Temple.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/a/a9/Luxor_Temple_at_night%2C_lights%2C_Luxor%2C_Egypt.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/d/da/Luxor_Temple_at_Night_-_Luxor%2C_Egypt_%284058020153%29.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### 王家の谷

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Thebes, Luxor, Egypt, Valley of the Kings from above.jpg](https://commons.wikimedia.org/wiki/File:Thebes,_Luxor,_Egypt,_Valley_of_the_Kings_from_above.jpg) | Vyacheslav Argenberg | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0) | 3072×2048 | 王家の谷を見下ろす |
| detail | [File:The tomb of Seti I, 10.jpg](https://commons.wikimedia.org/wiki/File:The_tomb_of_Seti_I,_10.jpg) | Leon petrosyan | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 4608×3456 | セティ1世の墓の壁画 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/5/5d/Thebes%2C_Luxor%2C_Egypt%2C_Valley_of_the_Kings_from_above.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/3/36/The_tomb_of_Seti_I%2C_10.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### ハトシェプスト女王葬祭殿

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Temple of Hatshepsut 2, Deir el-Bahari, Luxor, Egypt.jpg](https://commons.wikimedia.org/wiki/File:Temple_of_Hatshepsut_2,_Deir_el-Bahari,_Luxor,_Egypt.jpg) | Vyacheslav Argenberg | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0) | 3072×2048 | ハトシェプスト女王葬祭殿 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/a/a0/Temple_of_Hatshepsut_2%2C_Deir_el-Bahari%2C_Luxor%2C_Egypt.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### メムノンの巨像

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Colosos de Memnón, Luxor, Egipto, 2022-04-03, DD 135.jpg](https://commons.wikimedia.org/wiki/File:Colosos_de_Memn%C3%B3n,_Luxor,_Egipto,_2022-04-03,_DD_135.jpg) | Diego Delso | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 6870×4580 | メムノンの巨像 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/d/d6/Colosos_de_Memn%C3%B3n%2C_Luxor%2C_Egipto%2C_2022-04-03%2C_DD_135.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### 夜明けの熱気球

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Balloon over Luxor - Egypt.jpg](https://commons.wikimedia.org/wiki/File:Balloon_over_Luxor_-_Egypt.jpg) | Marcosleal | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 4288×2848 | ルクソール西岸の熱気球 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/1/1a/Balloon_over_Luxor_-_Egypt.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

### ルクソールのナイル河岸

| 使い道 | ファイル | 作者 | ライセンス | 大きさ | 写っているもの |
|---|---|---|---|---|---|
| main | [File:Luxor New Corniche R03.jpg](https://commons.wikimedia.org/wiki/File:Luxor_New_Corniche_R03.jpg) | Marc Ryckaert | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0) | 5125×2286 | ナイル河岸のコルニーシュ |
| night | [File:Luxor Nile R28.jpg](https://commons.wikimedia.org/wiki/File:Luxor_Nile_R28.jpg) | Marc Ryckaert | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0) | 4412×3148 | 夜のルクソールのナイル |
| night | [File:Luxor by night.JPG](https://commons.wikimedia.org/wiki/File:Luxor_by_night.JPG) | Ad Meskens | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0) | 3648×2736 | 夜のルクソールのナイル西岸 |
| detail | [File:Sunset over the West Bank of the Nile - panoramio.jpg](https://commons.wikimedia.org/wiki/File:Sunset_over_the_West_Bank_of_the_Nile_-_panoramio.jpg) | ianpudsey | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0) | 4288×3216 | ナイル西岸の夕日 |

直接URL：
- https://upload.wikimedia.org/wikipedia/commons/8/8f/Luxor_New_Corniche_R03.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/a/a9/Luxor_Nile_R28.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/3/34/Luxor_by_night.JPG?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original
- https://upload.wikimedia.org/wikipedia/commons/0/01/Sunset_over_the_West_Bank_of_the_Nile_-_panoramio.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=original

## 使い道の案
- 主要8（カイロ）：ギザ（全景、石積み、夜の写真）／スフィンクス（正面、夢の碑文）／GEM（正面、大階段、夜の大階段）／サッカラ／シタデル／イスラーム地区／ハーン・ハリーリ／コプト地区に、全景1枚と観察用の細部を置いた。
- 夜の場面：ギザのピラミッド（David Broad）、音と光のショー（MusikAnimal）、カイロの夜（Argenberg、Láscar）、ナイルとカイロタワー。ルクソールはルクソール神殿の夜（Argenberg、Berkowitz）、カルナックの音と光のショー、ナイルの夜。
- 夜行列車：ラムセス駅の外観とホーム（昼）。夜の場面にするなら暗くする加工と「夜に見えるように暗くした」旨の記録が要る（RESEARCH_PITFALLS 5.4）。
- ルクソール神殿の夜の写真は、場面が神殿の中か外かを本文と合わせる（5.3）。
- 夢の碑文は、`Gizeh-Stele du reve.jpg`（Kurohito）。碑文の細部の根拠は、別の事実資料と合わせて使うこと。
