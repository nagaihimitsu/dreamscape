# スリランカ編 ティッサマハーラーマの調査（2026-12-08）

スリランカ編（旅行編ID `sri_lanka`）の都市 `tissamaharama`（ティッサマハーラーマ。地元では「ティッサ」とも呼ぶ）の調査の記録です。ゲームのデータの元は同じフォルダの [city-spec.json](city-spec.json) で、この資料はその根拠と、シナリオを書く人のための材料です。

- 調べた日はどれも 2026-12-08。出典の `checkedAt` はすべてこの日です。
- 自分で取り出して読んだページとデータだけを出典にしました。検索結果の要約に出ただけのことは出典にしていません。取り出せなかったページは「[確かめられなかったこと](#8-確かめられなかったこと)」に書きました。
- 出典の書き方は「`publisher` / `title` / `url` / `checkedAt` / `claimType` / `claimJa`」です。`claimType` は、事実（documented_fact）・読み方（interpretation）・言い伝え（legend）・ゲーム用の値（hypothesis）を分けます。
- ゲームの時間・料金のうち「ゲーム用の値」と書いたものは、資料をもとに決めた値で、実際の決まりではありません。
- お金は2人分のスリランカ・ルピー（Rs）。ドルの値段は Rs 333/ドルで換え、2人分を Rs 100 単位で切り上げました（[設計の README](../../../drafts/README.md)）。

## 目次

- [1. まとめ](#1-まとめ)
- [2. 地点](#2-地点)
- [3. 小話の種（本筋の4地点）](#3-小話の種本筋の4地点)
- [4. 写真](#4-写真)
- [5. ヤーラ国立公園のツアー](#5-ヤーラ国立公園のツアー)
- [6. 町の回り方と貸し自転車](#6-町の回り方と貸し自転車)
- [7. 出典の一覧](#7-出典の一覧)
- [8. 確かめられなかったこと](#8-確かめられなかったこと)
- [9. 決めたこと](#9-決めたこと)

---

## 1. まとめ

- 本筋の4地点：ヤーラ国立公園（ツアー専用）、ティッサマハーラーマ大塔、カタラガマ神殿、キリンダ寺院。
- デートの6地点：ティッサ湖、ヤタラ仏塔、キリ・ヴェヘラ、メニック川、ウィーラウィラ湖（候補の外から）、キリンダの浜（候補の外から）。候補のサンダギリ仏塔・デバラウェワ・ヨーダ湖は、使える写真がなかったのでやめました（[決めたこと](#9-決めたこと)）。
- 宿は架空。点は町の中心、ラバー・ワッタ通りの辺り。
- ヤーラは、9:00に宿を出る1日のジープ・サファリにしました（園内 9:45〜17:45、宿に 18:30 ごろ戻る）。宿のフロントで頼むと Rs 60,500、サファリ会社のサイトで予約すると Rs 67,000（どちらも2人分の入園許可とジープを含む）。
- カタラガマ（車で約18km）とキリンダ（約12km）は地図の地点で、トゥクトゥクで行く前提です。
- 貸し自転車の資料は見つからなかったので、置きません（`rental: null`）。

## 2. 地点

座標は OpenStreetMap（Nominatim で検索、2026-12-08）の点です。「入場料」は外国人の大人の値段で、2人分はゲームの `admissionCost` です。

| 地点ID | 名前 | 座標と点が指すもの | 営業時間（ゲームで始められる時間） | 入場料（1人／2人） | 主な出典 |
|---|---|---|---|---|---|
| `tissamaharama_hotel` | ティッサマハーラーマの宿（架空） | 6.2770724, 81.2892814。OSM の町の点（node 1723384697）。ラバー・ワッタ通り。バス乗り場の東約270m | — | — | Wikivoyage Tissamaharama（安い宿は時計塔の辺り） |
| `tissamaharama_yala` | ヤーラ国立公園（ツアー専用） | 6.2798842, 81.4015115。パラトゥパナの案内所（node 3285601812） | 日中の入園は 6:00〜18:00（CSF の報告書）。ゲームは 9:00〜10:00 に始め、480分 | 25ドル＋税など／ツアー代に含む（0） | Wikipedia、CSF の報告書（官報 2292/11 の表）、Yala Wildlife |
| `tissamaharama_dagoba` | ティッサマハーラーマ大塔 | 6.2797756, 81.2914823。仏塔の輪郭（way 276217774）の中心 | 記載なし。ゲームは 9:00〜20:00、45分 | 記載なし／0（ゲームでは無料） | Wikipedia Tissamaharama Raja Maha Vihara |
| `tissamaharama_kataragama` | カタラガマ神殿 | 6.4184571, 81.3336512。本殿の辺り（node 1727709359）。ティッサから車で約18km | プージャは 4:30・10:30・18:30（土曜は4:30なし）、ほかの時間も入れる。ゲームは 9:00〜20:00、60分 | 無料／0 | Wikipedia Kataragama temple、lankawebsites.com |
| `tissamaharama_kirinda` | キリンダ寺院 | 6.2138895, 81.3348047。Kirinda Viharaya（node 1727709341）。車で約12km | 記載なし。ゲームは 9:00〜18:00、45分 | 記載なし／0 | AmazingLanka.com |
| `tissamaharama_tissa_wewa` | ティッサ湖（デート） | 6.2891387, 81.2923054。湖の東の土手を通るティッサ〜カタラガマの道（way 1498515709）の中心点 | いつでも。45分 | 0 | Wikipedia Tissa Wewa、Wikivoyage |
| `tissamaharama_yatala` | ヤタラ仏塔（デート） | 6.2857004, 81.2759325。Yatala Vehera（way 403566522）の中心 | 記載なし。ゲームは 9:00〜18:00、45分 | 記載なし／0 | Wikipedia Yatala Vehera |
| `tissamaharama_kiri_vehera` | キリ・ヴェヘラ（デート） | 6.4239927, 81.3323629。Kataragama Kiri Vehera（way 317502746）の中心。本殿の北約600m | 記載なし。ゲームは 9:00〜20:00、45分 | 記載なし／0 | Wikipedia Kiri Vehera |
| `tissamaharama_menik_ganga` | メニック川（デート） | 6.4157578, 81.3344526。神殿の南の歩行者の橋（way 162538235）の中ほど | いつでも。45分 | 0 | Wikipedia Menik Ganga、Nominatim の逆引き |
| `tissamaharama_weerawila_wewa` | ウィーラウィラ湖（デート。候補の外） | 6.2647952, 81.2395791。湖（way 635888244）の南の岸に近い村の細い道（way 366975787）。宿から西へ約5km | いつでも。45分 | 0 | Wikipedia Tissamaharama（5つの湖） |
| `tissamaharama_kirinda_beach` | キリンダの浜（デート。候補の外） | 6.2172007, 81.3378188。Kirinde Beach（natural=beach、node 13718452127）。キリンダ寺院の北東約450m | いつでも。45分 | 0 | Wikipedia Viharamahadevi、AmazingLanka.com |

- 設計の README の点との違い：メニック川は、設計の点（6.42891, 81.30672。川の線の中心で、町から約3km上流）をやめ、カタラガマ神殿のそばの橋にしました。キリ・ヴェヘラは礼拝所の輪郭（6.42399, 81.33236）、ヤーラはパラトゥパナの案内所（設計の点 6.27635, 81.40299 は村の点）にしました。
- 経路の参考（FOSSGIS の車の経路、2026-12-08）：宿 → カタラガマ神殿 18.3km・21分、宿 → キリンダ寺院 11.5km・13分、宿 → ヤーラの案内所 15.9km・25分。ゲームの経路は、まとめ役が別に計算します。

## 3. 小話の種（本筋の4地点）

シナリオを書く人のための材料です。ゲームのデータではありません。「入口」は話の始まり、「問い」は知りたくなること、「種明かし」は答えで見え方が変わるところです。

### 3.1 ヤーラ国立公園

1. **名前のなかった保護区**（事実）
   - 入口：ヤーラは「1900年からの保護区」と紹介される。
   - 問い：そのときから「ヤーラ」と呼ばれていたのか。
   - 種明かし：1900年3月23日に、メニック川とクンブッカン川の間の389km²が保護区になったとき、その保護区は「ヤーラ」という名ではなかった。国立公園になったのは1938年3月1日。パラトゥパナとヤーラの間の森は、住んでいる狩猟家だけの狩り場とされた。
   - 出典：Wikipedia「Yala National Park」。
2. **津波と「第六感」**（事実。研究の結論の紹介）
   - 入口：2004年の津波で、公園の近くでは約250人が亡くなった。
   - 問い：動物は「第六感」で津波を先に知って逃げたのか。
   - 種明かし：首輪で追っていたゾウ2頭の動きを調べた研究では、動きは「第六感」ではなく、波そのものから来るすぐの合図に反応したものと合っていた。波は、海沿いの砂丘の切れ目（川の口）からだけ内陸に入った。
   - 出典：Wikipedia「Yala National Park」（Impact of the 2004 tsunami）。
3. **ヒョウの多い一区**（事実）
   - 入口：サファリの車はみなヒョウを探している。
   - 問い：なぜヤーラでヒョウなのか。
   - 種明かし：ヤーラはヒョウの密度が世界でも高い所の一つで、1982年の数では一区（ブロック1）だけで25頭と見積もられた。旅行案内（ウィキボヤージュ）も、西の一区を「ヒョウの密度が世界一の所」と書く。
   - 出典：Wikipedia「Yala National Park」、Wikivoyage「Yala National Park」。
4. **ラーヴァナの国**（言い伝え。Wikipedia でも出典が要ると印がある文）
   - 入口：海の沖に、沈んだ城の話がある。
   - 問い：ヤーラと『ラーマーヤナ』の魔王ラーヴァナの関係は。
   - 種明かし：ラーヴァナはここに国を築き、今は海に沈んだ「ラーヴァナ・コッテ」を境にしたと信じられている。公園の中には、1万2千人の阿羅漢が住んだと伝わるシトゥルパフワの寺もある。
   - 出典：Wikipedia「Yala National Park」（History）。

### 3.2 ティッサマハーラーマ大塔

1. **ボヘミアから来た赤い石**（事実）
   - 入口：塔のてっぺんの飾りを見上げる。
   - 問い：この飾りはいつ、どこから来たのか。
   - 種明かし：1900年のポソン・ポヤの日に、てっぺん（チューダ・マーニキヤ）が置かれた。その赤い宝石はボヘミア（今のチェコ）から取り寄せたもの。
   - 出典：Wikipedia「Tissamaharama Raja Maha Vihara」（Restoration）。
2. **ひびを止めた鋼のベルト**（事実）
   - 入口：白い丸屋根の中ほどに、細い線が回っている。
   - 問い：あれは飾りなのか。
   - 種明かし：1990年に丸屋根のまわりに縦のひびが出た。考古局などが、亜鉛めっきの鋼のケーブルを丸屋根の中ほどに巻いて、ひびが広がるのを止めた。工事は1998年2月に終わり、費用は600万ルピー。
   - 出典：Wikipedia「Tissamaharama Raja Maha Vihara」（Restoration。写真の説明にも「鋼のケーブルで丸屋根を支える」とある）。
3. **何が納められているのか**（言い伝え・読み方が分かれる）
   - 入口：大きな仏塔には、ふつう聖なる物が納められている。
   - 問い：この塔には何が入っているのか。
   - 種明かし：年代記『マハーワンサ』では、仏陀の額の骨が主な遺物。けれども「一時ここに納められ、後でセルウィラの寺へ移された」と考える人もいる。キリンダで見つかった柱の碑文からは、仏陀の左の歯も納められたことが分かったという。
   - 出典：Wikipedia「Tissamaharama Raja Maha Vihara」（Great stupa）。
4. **森で塔を見つけ直した僧**（事実）
   - 入口：13世紀に攻められてから、塔は長く荒れていた。
   - 問い：誰が直し始めたのか。
   - 種明かし：1858年、巡礼でここへ来たウェパタイラ・スマナ師が寺を見つけ直し、そばに小屋を建てて住み、自分で工事を見た。丸屋根の部分を直すだけで16年かかり、師は生きているうちに終えられず、弟弟子が引き継いだ。
   - 出典：Wikipedia「Tissamaharama Raja Maha Vihara」（Restoration）。

### 3.3 カタラガマ神殿

1. **像のない本殿**（事実）
   - 入口：本殿の奥には、色のついた幕がかかっている。
   - 問い：幕の奥に神の像があるのか。
   - 種明かし：本殿（マハー・デーワーレ）には神の像がない。代わりに、神の力を表す図（ヤントラ）があり、幕の奥に置かれる。幕には、ムルガンと2人の妻が描かれている。夏の大祭では、このヤントラがゾウの背に乗って通りを行く。
   - 出典：Wikipedia「Kataragama temple」（写真の説明と Festivals）。
   - 注意：旅行案内サイト lankawebsites.com には「12本の腕の像がある」と書かれていて、Wikipedia と合わない。この資料では Wikipedia に従った。
2. **4つの信仰が集まる場所**（事実）
   - 入口：神殿の近くにモスクもある。
   - 問い：ここは誰の聖地なのか。
   - 種明かし：仏教徒・ヒンドゥー教徒・ムスリム・先住のヴェッダの人々が、それぞれに敬う。ムスリムの聖者の墓もそばにある。昔はタミルのヒンドゥー教徒が歩いて巡礼したが、20世紀の後半からはシンハラの仏教徒が訪れる人の多くを占める。
   - 出典：Wikipedia「Kataragama temple」、Wikivoyage「Kataragama」。
3. **ヴェッダの血を引く神官**（言い伝え・読み方）
   - 入口：神殿の儀式は、ふつうのヒンドゥー教の寺の儀式と違う。
   - 問い：なぜなのか。
   - 種明かし：神殿の神官はカプララと呼ばれ、ヴェッダの人々の子孫だと信じられている。研究者のパウル・ヤンガーは、儀式を古いヴェッダの拝み方が残ったものと見る。別の研究者は、もとは仏教の寺の中の守り神の祠だったと考える（説が分かれる）。
   - 出典：Wikipedia「Kataragama temple」。
4. **夕方のプージャ**（事実。旅行案内サイトの値）
   - 入口：夕方になると、人が集まり始める。
   - 問い：何が始まるのか。
   - 種明かし：プージャ（礼拝）は毎日 4:30・10:30・18:30（土曜は4:30がない）。果物や花を供え、ココナッツを岩に打ちつけて割る人もいる。
   - 出典：lankawebsites.com「Ruhunu Maha Kataragama Dewalaya」。

### 3.4 キリンダ寺院

1. **金の舟で流された王女**（言い伝え）
   - 入口：海辺の岩の上に、白い仏塔と女性の像がある。
   - 問い：なぜこの岩なのか。
   - 種明かし：ケラニヤの王ケラニ・ティッサは、無実の僧を油の釜で殺した。怒った神々が海で国を襲い、王は償いのため娘を舟に乗せて海に流した。舟はキリンダのドーウェラという浜に着き、ルフナのカワン・ティッサ王が王女を妃にして、ヴィハーラマハーデーヴィーと名づけた。岩の上の仏塔は、無事に着いたお礼とされる。王女はのちのドゥトゥゲムヌ王の母になる。
   - 出典：AmazingLanka.com「Kirinda Viharamahadevi Raja Maha Viharaya」、Wikipedia「Viharamahadevi」。
2. **ほかにも名乗る浜がある**（読み方）
   - 入口：舟が着いた場所は一つのはず。
   - 問い：本当にここだったのか。
   - 種明かし：東海岸ポットゥヴィルの砂丘の中のムドゥ・マハー寺こそ着いた場所だと考える学者もいる。近くのコマリ村の名は、王が「王女はどこだ（コ・クマリ）」と聞いたことから来たという話も残る。これらの場所は考古学者の間でも議論が続いている。
   - 出典：AmazingLanka.com「Kirinda Viharamahadevi Raja Maha Viharaya」。
3. **岩に残る副王の帰依**（事実と、研究者の読み方）
   - 入口：寺の建物はみな新しい。
   - 問い：昔からの物は何も残っていないのか。
   - 種明かし：境内の2つの岩の碑文は1世紀のものとされる。主な碑文は東を向いた花崗岩の面に刻まれ、「副王ナーカが、まちがった信じ方を捨てて仏に帰依した」とある。パラナビターナはこのナーカをマハーダーティカ・マハーナーガ王（9〜21年）と見る。同じ文の写しが、ティッサのアクルゴダの柱からも見つかっている。
   - 出典：AmazingLanka.com「Kirinda Viharamahadevi Raja Maha Viharaya」。

## 4. 写真

写真はすべて Wikimedia Commons のもので、ファイルのページの説明（wikitext）で撮った人とライセンスを確かめました（2026-12-08）。Commons の縮小版（幅1920px）を取り出し、sharp で幅1600px以内に縮めて WebP（品質80）にしました。どの写真も Read で目で見て、場所が合っていること、すかしの文字がないこと、人の顔が大きく写っていないことを確かめました。保存先は `journeys/sri_lanka/content/cities/tissamaharama/photos/tourism/sri_lanka/<地点ID>.webp` です。

| 地点ID | ファイル（Commons） | 撮った人 | ライセンス | 原本 → WebP | 写っているもの | 切り取り |
|---|---|---|---|---|---|---|
| `tissamaharama_yala` | [Safari_-_Yala_NP.jpg](https://commons.wikimedia.org/wiki/File:Safari_-_Yala_NP.jpg) | Dan arndt | CC BY-SA 4.0 | 4592×3056 → 1600×1065 | 森の中の赤土の道を進むサファリ・ジープの列（説明は「Jeep safari in Yala National Park」）。乗っている人は後ろ姿で小さい | なし |
| `tissamaharama_dagoba` | [Tissamaharama_Dagoba,_0648.jpg](https://commons.wikimedia.org/wiki/File:Tissamaharama_Dagoba,_0648.jpg) | Michael Gunther | CC BY-SA 4.0 | 2592×1944 → 1600×1200 | 田畑と木々の向こうの大塔。右に電波塔（説明にもそう書いてある） | なし |
| `tissamaharama_kataragama` | [Kataragama_Maha_Devale.jpg](https://commons.wikimedia.org/wiki/File:Kataragama_Maha_Devale.jpg) | Ghostface Buddha（Flickr から） | CC BY-SA 2.0 | 3264×2448 → 1600×1200 | 花飾りのお堂、真ちゅうの灯明台、鐘。説明は「カタラガマの中心のお堂（奥にガネーシャのお堂）」。参拝の人が小さく写る | なし |
| `tissamaharama_kirinda` | [Kirinda_temple_.Srilanka.jpg](https://commons.wikimedia.org/wiki/File:Kirinda_temple_.Srilanka.jpg) | Sarala Gamage | CC BY-SA 4.0 | 5524×3683 → 1600×1067 | 岩の上の白い仏塔と、小さく写る参拝の人。右下の端に海 | なし |
| `tissamaharama_tissa_wewa` | [Thissa_Lake_තිසා_වැව,_Thissamaharama,_Southern_Province,_Sri_Lanka.jpg](https://commons.wikimedia.org/wiki/File:Thissa_Lake_තිසා_වැව,_Thissamaharama,_Southern_Province,_Sri_Lanka.jpg) | Yashaswin Dineth Bamunusingha | CC BY-SA 4.0 | 6000×3374 → 1600×900 | 雨季のティッサ湖。水の中に立つ大きな木と、遠くの低い山 | なし |
| `tissamaharama_yatala` | [Tissamaharama_dagoba.jpg](https://commons.wikimedia.org/wiki/File:Tissamaharama_dagoba.jpg) | Krankman | CC BY 3.0（GFDL との二つのライセンスのうち CC BY 3.0 を使う） | 2560×1920 → 1600×1200 | 道ばたから見たヤタラ仏塔と、塔を囲む低いれんがの壁（説明は「Yatala vehera dagoba at Tissamaharama」）。左の端に電柱と看板 | なし |
| `tissamaharama_kiri_vehera` | [Kataragama_path_towards_Kiri_Vehera.jpg](https://commons.wikimedia.org/wiki/File:Kataragama_path_towards_Kiri_Vehera.jpg) | Adbar | CC BY-SA 3.0 | 3872×2592 → 1600×1071 | キリ・ヴェヘラへの並木の参道と飾りの門。奥に白い仏塔が小さく見える | なし |
| `tissamaharama_menik_ganga` | [Menik_Ganga_Kataragama_sun_rise.jpg](https://commons.wikimedia.org/wiki/File:Menik_Ganga_Kataragama_sun_rise.jpg) | SVeezh | CC BY-SA 4.0 | 4032×3024 → 1600×1200 | 木々の間を白く波立って流れる川。位置の記録は 6.413544, 81.332567（地点の橋の点の南西約300m）。Commons では「Kataragama」の分類 | なし |
| `tissamaharama_weerawila_wewa` | [Weerawila_Tank.jpg](https://commons.wikimedia.org/wiki/File:Weerawila_Tank.jpg) | Chamara Rathnaweera | CC BY-SA 4.0 | 3949×2918 → 1600×1183 | 湖の水面に映る雲と、向こう岸の低い山並み。説明は「ティッサマハーラーマの地域の Weerawila Tank」。Commons では「Tissamaharama」の分類 | なし |
| `tissamaharama_kirinda_beach` | [Kirinda_Beach.jpg](https://commons.wikimedia.org/wiki/File:Kirinda_Beach.jpg) | Medika92 | CC BY-SA 4.0 | 4032×3024 → 1600×1200 | 岩の上から見た海と、右の奥へ続く浜。説明は「Sri Lankan Beaches」だけ。同じ人が2分前（2017-07-15 14:15）に撮った「Beauty_of_SL.jpg」は説明に「Kirinda beach」とあり（Commons の「Kirinda」の分類）、岩の色と形も同じなので、キリンダの浜と判断した。確かさは中くらい | なし |

- `creditJa` は「写真：撮った人／Wikimedia Commons／ライセンス」、`modificationJa` に縮めた大きさと WebP にしたことを書きました。CC BY-SA の写真は、変換した画像も同じライセンスで出すと書いています。
- 見送った写真：
  - 「Menik_River,_Katharagama,_Sri_Lanka.jpg」（Imantha025）：右下に撮った日時の文字が入っている。位置の記録（6.5839, 81.2764）もカタラガマから遠い。
  - 「Maha_Devale_shrine_in_Kataragama,_0656.jpg」：説明のとおり座った仏像の写真で、本殿の建物ではない。
  - 「Kataragama_temple_entrance.jpg」（Adbar）：入口の門の写真。お堂の中心が写る Ghostface Buddha の写真にした。
  - 「Beauty_of_SL.jpg」（Medika92、キリンダの浜）：キリンダ寺院の仏塔と岩が主で、本筋のキリンダ寺院の写真と重なる。岩にペンキの文字もある。
  - 「Fishman_in_traditional_boat.jpg」（デバラウェワの近くの位置の記録）：漁師の顔が大きく写る。
  - 「Hambantota,_Sri_Lanka_-_panoramio_(15).jpg」（ヨーダ湖の南の位置の記録）：説明が「Hambantota」だけで場所を決められず、車の屋根も写っている。

## 5. ヤーラ国立公園のツアー

ツアーID `lk_tissamaharama_tour_yala`。宿を 9:00 に出る決まりなので、ふつうの朝のサファリ（5:00〜5:30 に出る）は使えません。そこで、サファリ会社の「1日の貸し切りジープ」をもとに、9:00 に迎えに来て夕方まで回る形にしました。

| 手順 | 時間 | 中身 |
|---|---|---|
| 行き（`out`） | 45分（9:00 → 9:45） | 宿からパラトゥパナのゲートへ。車の経路計算で15.9km・25分。朝のゲートの窓口に並ぶ時間（サファリ会社の記事では、前もって予約しないと約45分）を考え、45分とした |
| 園内（`visit`、`lk_tissamaharama_main_yala`） | 480分（9:45 → 17:45） | 公園の日中の入園は 6:00〜18:00（CSF の報告書）。サファリ会社の1日ツアーは、昼にパタナンガラの浜で休む |
| 帰り（`back`） | 45分（17:45 → 18:30） | 閉まる前にゲートへ出て、宿へ |

売り方（2人分）：

| 売り方 | 値段 | 計算 |
|---|---|---|
| 宿のフロント（`hotel_desk`） | Rs 60,500 | 入園許可：外国人の大人25ドル×2＋サービス料10ドル＝60ドル（Rs 19,980）＋ジープ Rs 300＋運転手の地元の大人 Rs 150＝Rs 20,430。18%の付加価値税で Rs 24,107。ジープ1日の貸し切り109ドル（Rs 36,297）を足して Rs 60,404 → Rs 60,500 |
| サファリ会社のサイト（`web`） | Rs 67,000 | ジープ1日109ドル＋入園券1人46ドル×2＝201ドル（Rs 66,933）→ Rs 67,000 |

- 入園料の元は、2022年の官報 2292/11 の表です。官報そのもの（documents.gov.lk）は取り出せなかったので、表を写した CSF（Centre for a Smart Future）の報告書（2025年3月）を出典にしました。表の「観光の時期」の値（大人25ドル）を使いました。通常の時期は20ドルです。観光の時期を決めるのは野生生物保護局の局長です（同じ報告書）。
- 付加価値税18%は、サファリ会社の計算ページの値です。野生生物保護局の公式のページで確かめられませんでした。
- サファリ会社の「7時間のサファリ」のページは、入園料とサービス料を「1人約 Rs 13,000（約46ドル）」と書いています。上の計算（運転手の分を含めて2人で Rs 24,107）とおおよそ合います。
- 旅行案内（ウィキボヤージュ）の「入園料は約 Rs 3,500、ツアーは Rs 4,000〜6,000」は古い値なので使いませんでした。
- 年ごとの閉園（乾いた時期などに一区を閉めるか）は、読んだページでは確かめられませんでした。ゲームでは扱いません。

出典：Yala Wildlife「Yala Full Day Tour (12 Hours)」「Yala National Park Tickets」「Yala Safari Price 2027 for Foreigners」「7 Hours yala safari tour」、CSF の報告書、Wikivoyage「Yala National Park」、FOSSGIS の経路計算。

## 6. 町の回り方と貸し自転車

- トゥクトゥク：旅行案内（ウィキボヤージュ）では、スリランカのほかの町と同じく、トゥクトゥクはいつも近くにいる（`transitSources.tuk_tuk`）。
- 歩き：町はほとんど歩いて回れる。ティッサ湖のまわりを歩くのも勧められている（`transitSources.walk`）。
- 貸し自転車：ウィキボヤージュのティッサの項に貸し自転車の記載はなく、ほかの資料も見つかりませんでした。設計の README（「ほかの都市は貸し出しの資料があれば置く」）に従い、置きません（`rental: null`）。

## 7. 出典の一覧

| 出典 | URL | 使った所 |
|---|---|---|
| Wikivoyage「Tissamaharama」 | https://en.wikivoyage.org/wiki/Tissamaharama | 宿の辺り、歩き・トゥクトゥク、ティッサ湖 |
| Wikivoyage「Yala National Park」 | https://en.wikivoyage.org/wiki/Yala_National_Park | ツアーの出る時間、閉じた入口 |
| Wikivoyage「Kataragama」 | https://en.wikivoyage.org/wiki/Kataragama | 4つの信仰 |
| Wikipedia「Yala National Park」 | https://en.wikipedia.org/wiki/Yala_National_Park | 公園の説明、小話 |
| Wikipedia「Tissamaharama Raja Maha Vihara」 | https://en.wikipedia.org/wiki/Tissamaharama_Raja_Maha_Vihara | 大塔 |
| Wikipedia「Kataragama temple」 | https://en.wikipedia.org/wiki/Kataragama_temple | カタラガマ神殿、観察（像のないお堂、ヤントラ） |
| Wikipedia「Viharamahadevi」 | https://en.wikipedia.org/wiki/Viharamahadevi | キリンダの言い伝え、キリンダの浜 |
| Wikipedia「Tissa Wewa (Tissamaharama)」 | https://en.wikipedia.org/wiki/Tissa_Wewa_(Tissamaharama) | ティッサ湖 |
| Wikipedia「Yatala Vehera」 | https://en.wikipedia.org/wiki/Yatala_Vehera | ヤタラ仏塔 |
| Wikipedia「Kiri Vehera」 | https://en.wikipedia.org/wiki/Kiri_Vehera | キリ・ヴェヘラ |
| Wikipedia「Menik Ganga」 | https://en.wikipedia.org/wiki/Menik_Ganga | メニック川 |
| Wikipedia「Tissamaharama」 | https://en.wikipedia.org/wiki/Tissamaharama | 町の近くの5つの湖の名、ウィーラウィラ湖 |
| AmazingLanka.com「Kirinda Viharamahadevi Raja Maha Viharaya」 | https://amazinglanka.com/wp/kirinda/ | キリンダ寺院、キリンダの浜（上陸の場所の読み方） |
| lankawebsites.com「Ruhunu Maha Kataragama Dewalaya」 | https://lankawebsites.com/travel/nature/ruhunu-maha-kataragama-dewalaya | プージャの時間、無料、服装 |
| CSF「Getting the Price Right」（2025年3月） | https://csf-asia.org/wp-content/uploads/2025/03/CSF-Report-GettingthePriceRight_20250312.pdf | ヤーラの入園料の表 |
| Yala Wildlife（サファリ会社） | https://yalawildlife.com/ の各ページ | ツアーの時間・値段・入園券の計算 |
| OpenStreetMap／Nominatim | https://www.openstreetmap.org/ | 地点の点 |
| FOSSGIS の経路計算 | https://routing.openstreetmap.de/ | 道のりと時間 |

## 8. 確かめられなかったこと

（どれも 2026-12-08）

- 野生生物保護局（dwc.gov.lk）のサイトは開けたが、ヤーラの入園料・開門時間のページは見つからなかった。電子許可のページ（ePermit）には、関係のない広告のリンクが入っていたので出典にしなかった。
- 官報 2292/11（documents.gov.lk）：取り出せなかった（応答なし。HTTP コード 000）。表は CSF の報告書の写しで読んだ。
- 中央文化基金（ccf.gov.lk）：応答なし（000）と 503。
- Wikipedia「Kirinda, Hambantota」：HTTP 404（その名の記事がない）。「Kirinda」はほかの土地の記事だったので使っていない。
- Wikipedia の検索（api.php の list=search）：「要求が多すぎる」と断られた（HTTP 429）。サンダギリ・デバラウェワ・ヨーダ湖の英語の記事は見つけられなかった。
- サンダギリ仏塔・デバラウェワ・ヨーダ湖の、使える写真（Wikimedia Commons）：見つからなかった。Commons の全文検索・MediaSearch と、それぞれの点のまわりの位置の検索（geosearch）で探した。デバラウェワの近くとヨーダ湖の南の位置の記録のある写真は、[写真](#4-写真)の「見送った写真」のとおり使えなかった。Wikipedia には3つとも記事がなかった（「Yoda Wewa」は、マンナールの別の湖「Giant's Tank」への転送）。
- ティッサマハーラーマ大塔・キリンダ寺院・ヤタラ仏塔・キリ・ヴェヘラの入場料と開門時間の公式の記載：見つからなかった。ゲームでは無料とし、時間はゲーム用の値にした。
- ヤーラの付加価値税18%と、年ごとの閉園の有無：公式のページで確かめられなかった。
- Sunday Observer の記事（キリンダなど）：ブラウザの確認画面が出て読めなかった。
- Wikipedia の API（代わりのデートの候補「Ranminithenna」「Sithulpawwa」「Sella Kataragama」などの記事を調べる問い合わせ）：HTTP 429（待ってやり直しても断られた）。

## 9. 決めたこと

- デートの候補7つのうち、ティッサ湖・ヤタラ仏塔・キリ・ヴェヘラ・メニック川の4つを選んだ。サンダギリ仏塔・デバラウェワ・ヨーダ湖は、使える写真が Wikimedia Commons に見つからなかったのでやめた（[確かめられなかったこと](#8-確かめられなかったこと)）。
  - 足りない2つは、候補の外から入れた。設計の README は「同じ都市の候補から選び直す」としているので、まとめ役が確かめてほしい。
    - ウィーラウィラ湖：ヨーダ湖・デバラウェワと同じ「ティッサのまわりの主な5つの湖」の一つ（Wikipedia Tissamaharama）で、写真の説明と分類で場所が分かる。ティッサ湖と同じく湖なので、出来事はティッサ湖（土手で夕日）と分けて「ほとりで遠くの山を眺める」にした。出典の事実は1つだけ。
    - キリンダの浜：王女ヴィハーラマハーデーヴィーが流れ着いたという言い伝えの浜。本筋のキリンダ寺院の北東約450mで、場所は本筋と近い（キリ・ヴェヘラとカタラガマ神殿の関係と同じくらい）。写真の場所の確かさは中くらい（[写真](#4-写真)）。
  - ほかに考えたもの：ウェディヒティ・カンダ（カタラガマの山。Commons に場所の写真がなかった）、シトゥルパウワ（写真は多いが、Commons の説明ではヤーラの中にあり、行き方を確かめられなかったので見送った）、ランミニテンナの映画村など（Wikipedia を調べる問い合わせが HTTP 429 で断られ、確かめられなかった）。
- 本筋のヤーラは「1日のサファリ」にした。朝のサファリ（5:00ごろ出る）はゲームの始まり（9:00）に合わず、午後のサファリ（14:30ごろ出る）だと 9:00 からの空き時間が長いため。まとめ役が短くしたいときは、`visit` を午後だけ（14:30〜18:00）にする形も作れる（そのときはジープの値段も半日に直す）。
- ヤーラの入園料はツアーの代金に入れ、地点の `admissionCost` は 0 にした（二重に払わないため）。
- カタラガマ神殿とキリ・ヴェヘラは同じ聖地の中で、本殿とキリ・ヴェヘラは約600m離れている。本筋は本殿、デートはキリ・ヴェヘラへの並木道として分けた。
- キリ・ヴェヘラを建てた人は、Wikipedia では「デーワーナンピヤ・ティッサ王の弟マハーナーガ」と信じられているとあり、lankawebsites.com では「マハーセーナ王」とある。facts には Wikipedia の方だけを「言い伝え」として書いた。
