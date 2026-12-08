# スリランカ編 ゴールの調査（2026-12-08）

スリランカ編（旅行編ID `sri_lanka`）の都市 `galle`（ゴール）の調査の記録です。ゲームのデータの元は同じフォルダの [city-spec.json](city-spec.json) で、この資料はその根拠と、シナリオを書く人のための材料です。

- 調べた日はどれも 2026-12-08。出典の `checkedAt` はすべてこの日です。
- 自分で取り出して読んだページとデータだけを出典にしました。検索結果の要約に出ただけのことは出典にしていません。取り出せなかったページは「[確かめられなかったこと](#8-確かめられなかったこと)」に書きました。
- 出典の書き方は「`publisher` / `title` / `url` / `checkedAt` / `claimType` / `claimJa`」です。`claimType` は、事実（documented_fact）・読み方（interpretation）・言い伝え（legend）・ゲーム用の値（hypothesis）を分けます。
- 「ゲーム用の値」と書いたものは、資料をもとに決めた値で、実際の決まりではありません。
- お金は2人分のスリランカ・ルピー（Rs）。ドルの値段は Rs 333/ドルで換え、2人分を Rs 100 単位で切り上げました（[設計の README](../../../drafts/README.md)）。

## 目次

- [1. まとめ](#1-まとめ)
- [2. 地点](#2-地点)
- [3. 小話の種（本筋の4地点）](#3-小話の種本筋の4地点)
- [4. 写真](#4-写真)
- [5. シンハラージャのツアー](#5-シンハラージャのツアー)
- [6. 町の回り方と貸し自転車](#6-町の回り方と貸し自転車)
- [7. 出典の一覧](#7-出典の一覧)
- [8. 確かめられなかったこと](#8-確かめられなかったこと)
- [9. 決めたこと](#9-決めたこと)

---

## 1. まとめ

- 本筋の4地点：ゴール砦の城壁、オランダ改革派教会、国立海洋考古学博物館、シンハラージャ森林保護区（ツアー専用）。
- デートの6地点：ゴール灯台、フラッグ・ロック、ペドラー通り、旧オランダ病院、ルマッサラの平和塔、ウナワトゥナの浜。ジャングル・ビーチとミーラン・モスクは選ばなかった（[9.](#9-決めたこと)）。
- 宿は架空。点は砦の中のレイン・バーン通り。
- 博物館は外国人の大人1人5ドル（国立博物館局の料金表）。2人分 Rs 3,400。開いている曜日と時間は旅行案内サイトの間で違うので、両方で開いている火曜〜土曜にしました。
- シンハラージャは、9:00に宿を出て、デニヤヤ側の入口から森を歩き、18:30ごろ宿に戻る日帰りツアーにしました。ツアー予約サイトの値段で2人 Rs 116,600。森林局の公式の入場料は確かめられませんでした。
- 貸し自転車は置きません（`rental: null`。設計の README の決まり。旅行案内にも貸し自転車の記載なし）。

## 2. 地点

座標は OpenStreetMap（Nominatim で検索、2026-12-08）の点です。「入場料」は外国人の大人の値段で、2人分はゲームの `admissionCost` です。

| 地点ID | 名前 | 座標と点が指すもの | 営業時間（ゲームで始められる時間） | 入場料（1人／2人） | 主な出典 |
|---|---|---|---|---|---|
| `galle_hotel` | ゴールの宿（架空） | 6.0257467, 80.2188997。砦の中のレイン・バーン通り（way 16465950）の中心点 | — | — | Wikivoyage Galle（砦の中の小さな宿） |
| `galle_ramparts` | ゴール砦の城壁 | 6.0301375, 80.2150659。月の稜堡（The Moon Bastion、node 3377394539）。時計塔の前、1873年の正門の西 | いつでも。90分 | 無料／0 | Wikipedia Galle Fort、Wikivoyage Galle |
| `galle_dutch_church` | オランダ改革派教会 | 6.0281645, 80.2171268。教会の建物（way 398146186）の中心 | 9:00〜17:00（旅行案内サイト）。ゲームは 9:00〜16:20 に始め、40分 | 無料／0 | Wikipedia Groote Kerk, Galle、Holidify |
| `galle_maritime_museum` | 国立海洋考古学博物館 | 6.0281548, 80.2184438。旧門の上の倉庫（way 28239945）の中心 | 8:30〜16:30 毎日（Time Out）／9:00〜17:00 日・月休み（Trawell）。ゲームは火〜土 9:00〜15:30 に始め、60分 | 5ドル／Rs 3,400 | 国立博物館局の料金表、Wikipedia |
| `galle_sinharaja` | シンハラージャ森林保護区（ツアー専用） | 6.3474118, 80.4990171。メデリピティヤのバス停（node 7231920187）。デニヤヤ側の入口へ向かう道の終わり | 公式の時間は確かめられず。ゲームは 9:00〜12:00 に始め、270分 | 確かめられず／ツアー代に含む（0） | Wikipedia、Wikivoyage、Civitatis |
| `galle_lighthouse` | ゴール灯台（デート） | 6.0245483, 80.2193733。灯台（way 278295989）の中心。ポイント・ユトレヒト稜堡。設計の注意どおり、ホテルの「Galle Light」ではない | いつでも（灯台の下の城壁）。30分 | 0 | Wikipedia Galle Lighthouse |
| `galle_flag_rock` | フラッグ・ロック（デート） | 6.0237063, 80.2175510。見晴らし台の Flag Rock Bastion（way 449260368） | いつでも。45分 | 0 | Wikipedia Galle Fort |
| `galle_pedlar_street` | ペドラー通り（デート） | 6.0261898, 80.2181569。Pedlar Street（way 8597107）の中心点 | いつでも（店の時間は確かめていない）。60分 | 0 | Wikipedia Galle Fort、Wikivoyage |
| `galle_old_dutch_hospital` | 旧オランダ病院（デート） | 6.0265998, 80.2195254。建物（way 137294929）の中心 | 確かめられず。ゲームは 9:00〜20:00、60分 | 0（入るのは無料とした） | Wikipedia Old Dutch Hospital, Galle |
| `galle_peace_pagoda` | ルマッサラの平和塔（デート） | 6.0158700, 80.2378075。Peace Pagoda（way 431413175）の中心 | 確かめられず。ゲームは 9:00〜18:30、45分 | 確かめられず／0 | Wikivoyage Unawatuna、Wikipedia Unawatuna |
| `galle_unawatuna` | ウナワトゥナの浜（デート） | 6.0081669, 80.2443683。砂浜（way 303723769）の中心点 | いつでも。90分 | 0 | Wikipedia Unawatuna、Wikivoyage |

- 設計の README の点との違い：城壁は「砦の点」（6.03047, 80.21692。正門の内側の案内図）ではなく、時計塔の前の月の稜堡にしました。シンハラージャは保護区の真ん中の点（6.40105, 80.50264）ではなく、ツアーが向かうデニヤヤ側の道の終わりにしました。
- 経路の参考（FOSSGIS の車の経路、2026-12-08）：宿 → メデリピティヤのバス停 91.8km・106分、宿 → クダワ（北西の入口）123.6km・134分。

## 3. 小話の種（本筋の4地点）

シナリオを書く人のための材料です。ゲームのデータではありません。

### 3.1 ゴール砦の城壁

1. **雄鶏の紋章はどこへ行った**（事実と、名前の由来の説）
   - 入口：旧門の外側には、イギリスの王の紋章がある。
   - 問い：オランダ人の門なのに、なぜイギリスの紋章なのか。
   - 種明かし：1669年にオランダ人が造った旧門の上には、岩の上の雄鶏・「VOC」の文字の盾・2頭のライオンの紋章があった。1796年に砦を取ったイギリス人は、その紋章を門の内側へ移し、外側をジョージ3世の紋章に替えた。「ゴール」という名には、ポルトガル語の「ガロ（雄鶏）」から来たという説と、シンハラ語の「ガーラ（牛の群れ）」から来たという説がある。
   - 出典：Wikipedia「Galle Fort」、Wikipedia「National Maritime Museum (Galle)」。
2. **時計塔は医者へのお礼**（事実）
   - 入口：正門のそばの時計塔は、砦の目印。
   - 問い：誰が、何のために建てたのか。
   - 種明かし：時計塔は1883年、ゴールの人々のお金で、ゴール生まれの医者アンソニス（P. D. Anthonisz）をたたえて建てられた。時計は、治してもらった患者が一人で贈ったもの。銘板には「人の苦しみを和らげた腕と思いやりの証しに」とある。
   - 出典：Wikipedia「Galle Clock Tower」。
3. **海の水で道をしめらせた風車**（事実）
   - 入口：城壁の西に、夕日を見る人が集まる稜堡がある。
   - 問い：昔は何のための場所だったのか。
   - 種明かし：トリトン稜堡には、海の水をくみ上げて、町のほこりっぽい道にまく風車があった。今は夕日を見る場所になっている。
   - 出典：Wikipedia「Galle Fort」（Bastions）。
4. **津波に耐えた城壁**（事実）
   - 入口：2004年の津波は、ゴールの町に大きな被害を出した。
   - 問い：城壁の中はどうだったのか。
   - 種明かし：砦は2004年の津波に耐えた（まわりの町は傷ついた）。高い所にあるオランダ改革派教会は、高さと城壁に守られて被害がなかった。一方、旧門の上の海洋博物館は水につかった（[3.3](#33-国立海洋考古学博物館)）。
   - 出典：Wikipedia「Galle Fort」、Wikipedia「Groote Kerk, Galle」、Wikivoyage「Galle」。

### 3.2 オランダ改革派教会

1. **娘の誕生へのお礼**（事実）
   - 入口：教会の正面に1755年の年がある。
   - 問い：なぜこの年に建ったのか。
   - 種明かし：土台は1682年に置かれたが、工事は何十年も止まっていた。1755年、ゴールの司令官カスパルス・デ・ヨングと妻が、長く待ってやっと生まれた娘のお礼にお金を出して教会を建てた。娘は教会ができるまで洗礼を受けず、洗礼の記録の日付は1755年8月24日。
   - 出典：Wikipedia「Groote Kerk, Galle」。
2. **床の墓石**（事実）
   - 入口：教会の床を歩くと、文字の刻まれた石を踏む。
   - 問い：これは何の石か。
   - 種明かし：床には、オランダ人の古い墓地の墓石が敷かれている。
   - 出典：Wikipedia「Galle Fort」、Holidify「Dutch Reformed Church, Galle」（1階に古いヨーロッパ人の墓石がある）。
3. **青い天井と金の星**（事実）
   - 入口：高い天井を見上げる。
   - 問い：昔はどんな色だったのか。
   - 種明かし：高い丸天井は、もとは青く塗られ、金の星がちりばめられていた。説教壇はカラマンダーという木の板と地元のサテンウッドで作った六角形。
   - 出典：Wikipedia「Groote Kerk, Galle」（Architecture）。
4. **3番目の教会**（事実）
   - 入口：教会の向かいの角に、鐘楼だけが立っている。
   - 問い：なぜ鐘楼が道の向こうにあるのか。
   - 種明かし：今の教会は、砦でオランダ改革派の3番目の建物と考えられている。1番目は時計塔の近く、2番目は今の教会の向かいにあり、今は鐘楼だけが残る。鐘は1709年に鋳造され、日曜の礼拝を知らせた。
   - 出典：Wikipedia「Groote Kerk, Galle」。

### 3.3 国立海洋考古学博物館

1. **津波で失われた品**（事実）
   - 入口：博物館は、沈没船から引き上げた品を見せている。
   - 問い：昔からの品はどれくらい残っているのか。
   - 種明かし：2004年の津波で、ゴールの港の沈没船から集めた3,600点のうち、残ったのは約20%と見られる。水は北の門から町に入り、前の博物館を2.2mの高さまで水につけた。港の近くにあったスリランカとオランダの水中考古学の作業所は壊れた。
   - 出典：Wikipedia「National Maritime Museum (Galle)」（2004 Tsunami）。
2. **城壁に食い込んだ倉庫**（事実）
   - 入口：博物館の建物の下を、旧門の通路が通っている。
   - 問い：なぜ倉庫の中を門が通るのか。
   - 種明かし：17世紀のオランダの倉庫は、ほかの砦とちがい、建物の一部が城壁の厚みの中に入っている。2階建ての長い建物で、1階の真ん中を砦のもとの入口が通る。1873年に新しい正門ができると旧門の役目は小さくなったが、港への入口としては使われ続けた。
   - 出典：Wikipedia「National Maritime Museum (Galle)」。
3. **オランダの助けで再び開く**（事実）
   - 入口：入口の説明板に、オランダの名がある。
   - 問い：なぜオランダが関わっているのか。
   - 種明かし：津波の後、オランダ政府が1億7,700万ルピーを出して倉庫を直し、2010年3月4日に国で最初の国立海洋考古学博物館として開いた。Wikipedia の砦の記事では、ゴールの港に21を超える歴史的な沈没船の場所があると分かったことから、1997年にオランダ政府も加わって海洋考古学の拠点が作られた（博物館の記事は「1992年5月9日に最初に開いた」と書き、年の数え方が記事で違う）。
   - 出典：Wikipedia「National Maritime Museum (Galle)」、Wikipedia「Galle Fort」。

### 3.4 シンハラージャ森林保護区

1. **ガイドなしでは入れない森**（事実）
   - 入口：入口でガイドを紹介される。
   - 問い：自分たちだけで歩けないのか。
   - 種明かし：決まりにより、入る人はみな免許のあるガイドと一緒に入る。入口では入場券と一緒に許可をもらい、身分証かパスポートが要る。森は車では回れない。
   - 出典：Wikipedia「Sinharaja Forest Reserve」、Wikivoyage「Sinharaja Forest Reserve」。
2. **固有の鳥がそろう森**（事実。数え方は資料で違う）
   - 入口：ガイドが双眼鏡を持っている。
   - 問い：何を探しているのか。
   - 種明かし：Wikipedia では、スリランカの固有の鳥20種のうち19種がすむ。ウィキボヤージュは「スリランカの固有の鳥をみな見られる唯一の場所」と書く。スリランカ・ブルー・マグパイなどがいる。
   - 出典：Wikipedia「Sinharaja Forest Reserve」、Wikivoyage「Sinharaja Forest Reserve」。
3. **ヒルの森**（事実）
   - 入口：ツアーには「ヒルよけの靴下」がつく。
   - 問い：なぜ靴下なのか。
   - 種明かし：森にはヒルが多く、長い服と、ディートかピカリジンの虫よけが勧められている。
   - 出典：Wikivoyage「Sinharaja Forest Reserve」、Civitatis。
4. **伐採が止まるまで**（事実）
   - 入口：世界遺産の「最後の手つかずの熱帯雨林」。
   - 問い：ずっと守られてきたのか。
   - 種明かし：保護区は1875年にイギリスの植民地政府が定めたが、商売のための伐採は1977年まで続いた。1978年にユネスコの生物圏保存地域、1988年に世界遺産になった。2021年にも、見回りの人手が足りず伐採が続いていると明らかになった。
   - 出典：Wikivoyage「Sinharaja Forest Reserve」。

## 4. 写真

写真はすべて Wikimedia Commons のもので、ファイルのページの説明（wikitext）で撮った人とライセンスを確かめました（2026-12-08）。Commons の縮小版（幅1920px。原本が1920pxより小さいものは原本）を取り出し、sharp で幅1600px以内に縮めて WebP（品質80）にしました。どの写真も Read で目で見て、場所が合っていること、すかしの文字がないこと、人の顔が大きく写っていないことを確かめました。保存先は `journeys/sri_lanka/content/cities/galle/photos/tourism/sri_lanka/<地点ID>.webp` です。

| 地点ID | ファイル（Commons） | 撮った人 | ライセンス | 原本 → WebP | 写っているもの | 切り取り |
|---|---|---|---|---|---|---|
| `galle_ramparts` | [Fort_galle_2017-10-28_(3).jpg](https://commons.wikimedia.org/wiki/File:Fort_galle_2017-10-28_(3).jpg) | Z thomas | CC BY-SA 4.0 | 4896×3672 → 1600×1200 | 月の稜堡の石の城壁と時計塔、城壁の前の黒い人の像、城壁の外の芝生と港の海。右下に観光客の後ろ姿（2017年10月）。Commons では「Galle Clock Tower」「Moon Bastion, Galle Fort」の分類 | なし |
| `galle_dutch_church` | [Groote_Kirk_(exterior),_Galle_Fort_0729.jpg](https://commons.wikimedia.org/wiki/File:Groote_Kirk_(exterior),_Galle_Fort_0729.jpg) | Michael Gunther | CC BY-SA 4.0 | 2592×1944 → 1600×1200 | 教会の正面のうず巻きの切妻、赤い瓦の屋根、まわりの波形の白い塀。奥の切妻に足場がかかっている | なし |
| `galle_maritime_museum` | [Maritime_Museum_Galle.jpg](https://commons.wikimedia.org/wiki/File:Maritime_Museum_Galle.jpg) | Philip Nalangan | CC BY 4.0 | 3872×2592 → 1600×1071 | 倉庫の建物の長い正面、瓦屋根の玄関、3つの言葉の博物館の看板、自転車 | なし |
| `galle_sinharaja` | [Sinharaja_Forest_trail.JPG](https://commons.wikimedia.org/wiki/File:Sinharaja_Forest_trail.JPG) | Saqib Qayyum | CC BY-SA 3.0 | 4000×3000 → 1600×1200 | 森の中の赤土の小道、高い幹、シダ。Commons の説明は「No description」だが、「Sinharaja Forest Reserve」の分類に入っている。どの入口の道かは分からない | なし |
| `galle_lighthouse` | [Fort_galle_2017-10-28_(16).jpg](https://commons.wikimedia.org/wiki/File:Fort_galle_2017-10-28_(16).jpg) | Z thomas | CC BY-SA 4.0 | 4896×3672 → 1600×950 | 灯台とヤシの木、左に城壁と黄色い小さな建物。土台の扉の上に「1938」と読める数字の札がある。Commons では「Galle lighthouse」の分類（2017年10月） | 下の約2割（手前のバイク・三輪タクシー・人）を切り落とした |
| `galle_flag_rock` | [Flag_bastion.jpg](https://commons.wikimedia.org/wiki/File:Flag_bastion.jpg) | Dan arndt | CC BY-SA 4.0 | 3936×2624 → 1600×1067 | 夕方のフラッグ・ロックの稜堡の上に並ぶ人の影、手前の海の岩と細い棒（説明は「夏の夕方の Flag bastion」）。暗い写真 | なし |
| `galle_pedlar_street` | [Dutch_buildings_in_Galle_Fort_(7567626330).jpg](https://commons.wikimedia.org/wiki/File:Dutch_buildings_in_Galle_Fort_(7567626330).jpg) | shankar s.（Flickr から） | CC BY 2.0 | 3648×2736 → 1600×1200 | 2011年の砦の中の通り。アーチの柱廊の黄色い建物と飾りのある家。店の幕に英語の品名と店の名が大きく写る。バイクの人の後ろ姿。Commons では「Pedlar Street, Galle Fort」の分類 | なし |
| `galle_old_dutch_hospital` | [Galle-Old_Dutch_Hospital_Building.jpg](https://commons.wikimedia.org/wiki/File:Galle-Old_Dutch_Hospital_Building.jpg) | Ji-Elle | CC BY-SA 3.0 | 4320×3240 → 1600×1200 | 2013年1月の、店になる前の建物。1階のアーチの柱廊と2階の木の手すりのベランダ。説明にそのことを書いた | なし |
| `galle_peace_pagoda` | [Japanese_peace_pagoda_in_Rumassala,Unawatuna.jpg](https://commons.wikimedia.org/wiki/File:Japanese_peace_pagoda_in_Rumassala,Unawatuna.jpg) | MHFAfra | CC BY-SA 4.0 | 5664×2752 → 1600×778 | 夕方の曇り空を背にした平和塔と、丸い枠の鐘。暗めの写真。Commons では「Peace Pagoda, Unawatuna」の分類 | なし |
| `galle_unawatuna` | [Unawatuna_Beach.jpg](https://commons.wikimedia.org/wiki/File:Unawatuna_Beach.jpg) | Kondephy | CC BY-SA 4.0 | 4261×2836 → 1600×1065 | 北から南を見たウナワトゥナの浜。奥の岬に白い仏塔（説明のとおり） | なし |

- `creditJa` は「写真：撮った人／Wikimedia Commons／ライセンス」、`modificationJa` に縮めた大きさと WebP にしたことを書きました。CC BY-SA の写真は、変換した画像も同じライセンスで出すと書いています。
- 見送った写真：シンハラージャの「Sinharaja_Forest_Reserve_-_Deniyaya,_Sri_Lanka.jpg」（保護区の境の茶畑で、森ではない）、「20160128_Sri_Lanka_4127_Sinharaja_Forest_Reserve_…jpg」（村の子どもが大きく写る）。博物館の「Galle-Maritime_Archaeology_Museum_(8).jpg」（Ji-Elle）は候補にしたが、建物の全体が分かる Philip Nalangan の写真にした。灯台の「Lighthouse,_Galle_Fort_0735.jpg」（Michael Gunther）は縦長で、原本の取り出しが HTTP 429 で断られたので、横長の Z thomas の写真にした。

## 5. シンハラージャのツアー

ツアーID `lk_galle_tour_sinharaja`。

- 入口：Wikipedia によると入口は4つ（北西ウェッダガラ、北東ラクワナ、南西ネルワ、南東デニヤヤ〜メデリピティヤ）。ウィキボヤージュはクダワ（いちばん使われる）・ピタデニヤ・モーニングサイドの3つを挙げます。ゴールからのツアーの1つ（Lokalee）は「デニヤヤ」と書いていて、ゴールからの車の道のりもデニヤヤ側が短い（メデリピティヤまで91.8km、クダワまで123.6km）ので、デニヤヤ側にしました。ピタデニヤの入口は OpenStreetMap で見つからなかったので、その手前のメデリピティヤのバス停を点にしました。
- ウィキボヤージュには「ピタデニヤの入口でガイドがだます問題があった」とあります。物語の材料にはなりますが、今もそうかは確かめていません。

| 手順 | 時間 | 中身 |
|---|---|---|
| 行き（`out`） | 150分（9:00 → 11:30） | ツアー予約サイトの案内で車で2時間半。別のツアー会社は朝6時に出て9時ごろ着く（約3時間）。車の経路計算は106分（山道の遅れは入らない） |
| 森（`visit`、`lk_galle_main_sinharaja`） | 270分（11:30 → 16:00） | ガイドと森を歩く。別のツアー会社は森の中を5〜6時間歩くと書く。ゲームの日に合わせて4時間半にした |
| 帰り（`back`） | 150分（16:00 → 18:30） | 行きと同じ |

売り方（2人分）：

| 売り方 | 値段 | 中身と計算 |
|---|---|---|
| ツアー予約サイト（`web`、Civitatis） | Rs 116,600 | 貸し切り、宿への送り迎え、英語のガイド、保護区の入場料、昼食、飲み水、ヒルよけの靴下。「from US$175」を1人分と読み、175ドル×2＝350ドル（Rs 116,550）→ Rs 116,600 |

- ページには「from US$175」とだけあり、1人分か1組分か書かれていません。1組分なら半分（Rs 58,300）です。まとめ役が値段を決めるときに注意してください。
- 宿のフロントで頼む値段（`desk`）は、値段の分かる資料がなかったので作りませんでした。Lanka Tour Experts のツアー（ゴール発、入場料は別）は値段がページに出ていませんでした。
- 森の中の時間：公式の開門時間は確かめられませんでした。Lanka Tour Experts は朝9時ごろ入口に着き、森を5〜6時間歩き、15:30〜18:00は森の外の村を歩くと書いています。ゲームの 11:30〜16:00 はこの中に入ります。

出典：Civitatis「Sinharaja Forest Reserve Private Day Trip from Galle」、Lanka Tour Experts「Sinharaja Day Tour for Nature Lovers Starting from Galle」、Lokalee「Sinharaja Rainforest Private Day Tour from Galle」（入口の地名だけ）、Wikipedia、Wikivoyage、FOSSGIS の経路計算。

## 6. 町の回り方と貸し自転車

- トゥクトゥク：旅行案内（ウィキボヤージュ）では、ゴールの町と近くを回るにはトゥクトゥクか歩きがいちばん。ウナワトゥナへは Rs 400〜500 と言われ、たいてい Rs 250〜300 まで値切れる。ウナワトゥナからゴールの砦は片道 Rs 200（`transitSources.tuk_tuk`）。
- 歩き：旧市街と砦は歩いて回れる。城壁を歩くのは誰でも無料。ウナワトゥナの町から平和塔へは歩いて20分（`transitSources.walk`）。
- 貸し自転車：設計の README の決まり（城壁の中を歩くゴールには置かない）どおり置きません。ウィキボヤージュのゴールの項にも貸し自転車の記載はありませんでした（`transitSources.bicycle`）。

## 7. 出典の一覧

| 出典 | URL | 使った所 |
|---|---|---|
| Wikivoyage「Galle」 | https://en.wikivoyage.org/wiki/Galle | 回り方、宿の辺り、城壁、ウナワトゥナ |
| Wikivoyage「Unawatuna」 | https://en.wikivoyage.org/wiki/Unawatuna | トゥクトゥク、平和塔 |
| Wikivoyage「Sinharaja Forest Reserve」 | https://en.wikivoyage.org/wiki/Sinharaja_Forest_Reserve | 入口、許可、ヒル、歴史 |
| Wikipedia「Galle Fort」 | https://en.wikipedia.org/wiki/Galle_Fort | 城壁、稜堡、通りの名、フラッグ・ロック |
| Wikipedia「Galle Clock Tower」 | https://en.wikipedia.org/wiki/Galle_Clock_Tower | 時計塔 |
| Wikipedia「Groote Kerk, Galle」 | https://en.wikipedia.org/wiki/Groote_Kerk,_Galle | 教会 |
| Wikipedia「National Maritime Museum (Galle)」 | https://en.wikipedia.org/wiki/National_Maritime_Museum_(Galle) | 博物館 |
| Wikipedia「Galle Lighthouse」 | https://en.wikipedia.org/wiki/Galle_Lighthouse | 灯台 |
| Wikipedia「Old Dutch Hospital, Galle」 | https://en.wikipedia.org/wiki/Old_Dutch_Hospital,_Galle | 旧オランダ病院 |
| Wikipedia「Unawatuna」 | https://en.wikipedia.org/wiki/Unawatuna | 浜、平和塔、言い伝え |
| Wikipedia「Sinharaja Forest Reserve」 | https://en.wikipedia.org/wiki/Sinharaja_Forest_Reserve | 森、入口、ガイド |
| Wikipedia「Meeran Jumma Mosque」 | https://en.wikipedia.org/wiki/Meeran_Jumma_Mosque | 選ばなかった理由の確認だけ |
| 国立博物館局「Ticket Pricing」 | https://www.museum.gov.lk/v1/services/ticket-pricing | 博物館の料金 |
| Time Out「Maritime Archaeological Museum」 | https://www.timeout.com/sri-lanka/museums/maritime-archaeological-museum | 博物館の時間（だけ） |
| Trawell.in「National Maritime Museum, Galle」 | https://www.trawell.in/sri-lanka/galle/national-maritime-museum | 博物館の時間（だけ） |
| Holidify「Dutch Reformed Church, Galle」 | https://www.holidify.com/places/galle/dutch-reformed-church-sightseeing-10501.html | 教会の時間・無料・墓石 |
| Civitatis | https://civitatis.com/en/galle/sinharaja-reserve-day-trip | ツアーの値段・中身・時間 |
| Lanka Tour Experts | https://lankatourexperts.com/tours/sinharaja-day-tour-starting-galle | ツアーの時間 |
| OpenStreetMap／Nominatim | https://www.openstreetmap.org/ | 地点の点 |
| FOSSGIS の経路計算 | https://routing.openstreetmap.de/ | 道のりと時間 |

## 8. 確かめられなかったこと

（どれも 2026-12-08）

- 森林局（forestdept.gov.lk）：応答なし（HTTP コード 000）と 503。シンハラージャの公式の入場料・開門時間・ガイドの料金は確かめられなかった。
- 中央文化基金（ccf.gov.lk）：応答なし（000）と 503。
- Lakpura（lakpura.com）のシンハラージャの入場券のページ：HTTP 403。
- Holidify のシンハラージャのツアーのページ：HTTP 404。
- 国立博物館局の博物館ごとのページ（museum.gov.lk/v1/museum/maritime と /galle）：HTTP 500（2回）。料金表と「訪ねる場所」の一覧は開けて、ゴール海洋博物館が載っていた。開いている時間と休みの日は、公式のページで確かめられなかった。
- Time Out のページは、時間のほかに、ほかの国の話（アイルランドなど）が混じった間違いのある説明だったので、時間だけを使った。
- Wikipedia「Dutch Reformed Church, Galle」：HTTP 404（記事の名は「Groote Kerk, Galle」）。
- Sunday Observer の古い記事（教会）：ブラウザの確認画面が出て読めなかった。
- Wikipedia の検索（api.php の list=search）：「要求が多すぎる」と断られた（HTTP 429）。
- 灯台の年と高さ：Wikipedia「Galle Lighthouse」は「今の塔は1939年、26.5m」、Wikipedia「Galle Fort」は「1938年、18m」と書いていて、合わない。地点の説明（`descriptionJa`）には年を書かず「1936年に前の灯台が焼けた後に建てられた」とし、出典の `claimJa` には灯台の記事の値（1939年、26.5m）をそのまま書いた。写真の説明（Commons の Lighthouse,_Galle_Fort_0735.jpg）は「1938年」と書き、灯台の写真（Fort_galle_2017-10-28_(16).jpg）の土台にも「1938」と読める数字の札がある。どちらが正しいかは決めていない。
- 旧オランダ病院・平和塔の開いている時間：見つからなかった。

## 9. 決めたこと

- デートの候補8つのうち、灯台・フラッグ・ロック・ペドラー通り・旧オランダ病院・平和塔・ウナワトゥナの浜の6つを選んだ。
  - ジャングル・ビーチをやめた理由：平和塔と同じルマッサラの丘の道の先で（平和塔からさらに道を下る）、デートの場所が重なる。浜のデートはウナワトゥナで足りる。Nominatim の「Jungle Beach」は同じ名のホテルで、浜は別の名「White Jungle beach」（relation 7371234）だった。
  - ミーラン・モスクをやめた理由：今も使われているモスクで、観光客が入れる時間や決まりを書いた資料が見つからなかった。灯台のすぐ前（約70m）で、灯台のデートと場所が重なる。
- 城壁の点は、時計塔と正門の近くの月の稜堡にした（まとめ役の案どおり）。灯台・フラッグ・ロックは別のデートの点なので、城壁の本筋とは別の場所になる。
- 博物館の曜日：Time Out は「毎日」、Trawell は「日曜・月曜休み」。どちらの日に行っても開いているように、ゲームは日曜・月曜を休み（`closedWeekdays: [0, 6]`）にした。
- シンハラージャの入場料はツアーの代金に入れ、地点の `admissionCost` は 0 にした（二重に払わないため）。
- まとめ役の assemble.py の `BACKDROP` は、ゴールの背景の写真を `galle_fort` にしている。この資料の地点IDはまとめ役の指示どおり `galle_ramparts` なので、どちらかに合わせる必要がある。
