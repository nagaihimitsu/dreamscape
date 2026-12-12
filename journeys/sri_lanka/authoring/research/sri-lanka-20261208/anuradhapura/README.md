# スリランカ編 アヌラーダプラの調査（2026-12-08）

スリランカ編（旅行編ID `sri_lanka`）の最初の都市 `anuradhapura`（アヌラーダプラ）の調査の記録です。ゲームのデータの元は同じフォルダの [city-spec.json](city-spec.json) で、この資料はその根拠と、シナリオを書く人のための材料です。

- 調べた日はどれも 2026-12-08。出典の `checkedAt` はすべてこの日です。
- 自分で取り出して読んだページとデータだけを出典にしました。検索結果の要約に出ただけのことは出典にしていません。取り出せなかったページは「[確かめられなかったこと](#7-確かめられなかったこと)」に書きました。
- 出典の書き方は「`publisher` / `title` / `url` / `checkedAt` / `claimType` / `claimJa`」です。`claimType` は、事実（documented_fact）・読み方（interpretation）・言い伝え（legend）・ゲーム用の値（hypothesis）を分けます。
- 「ゲーム用の値」と書いたものは、資料をもとに決めた値で、実際の決まりではありません。
- お金は2人分のスリランカ・ルピー（Rs）。ドルの値段は Rs 333/ドルで換え、2人分を Rs 100 単位で切り上げました（[設計の README](../../../drafts/README.md)）。

## 目次

- [1. まとめ](#1-まとめ)
- [2. 地点](#2-地点)
- [3. 小話の種（本筋の4地点）](#3-小話の種本筋の4地点)
- [4. 写真](#4-写真)
- [5. 聖地の券の扱い](#5-聖地の券の扱い)
- [6. 町の回り方と貸し自転車](#6-町の回り方と貸し自転車)
- [7. 確かめられなかったこと](#7-確かめられなかったこと)
- [8. 決めたこと](#8-決めたこと)

---

## 1. まとめ

- 本筋の4地点：スリー・マハー菩提樹、ルワンウェリ・サーヤ、アバヤギリ大塔、ミヒンタレー（東へ約14km。地図の地点で、トゥクトゥクか自転車で行く）。
- デートの6地点：イスルムニヤ精舎、ランマス・ウヤナ、ティッサ・ウェワ、クッタム・ポクナ、ジェータワナ・ラーマヤ、トゥーパーラーマ。設計のとおりで、入れ替えはありません。
- 宿は架空。点は新市街のウェワ通り（Wewa Road）の辺り。
- 貸し自転車は宿で2台、Rs 6,000（3日と仮定）。
- ツアーはありません（`tour: null`）。
- 外国人の「聖地の券」（大人30ドル）は、アバヤギリ大塔の出来事でまとめて2人分 Rs 20,000 を払い、券に入るほかの地点は0にしました（[5章](#5-聖地の券の扱い)）。

## 2. 地点

座標は OpenStreetMap（Nominatim で検索、2026-12-08）の点です。「入場料」は外国人（SAARC の国以外）の大人の値段で、2人分はゲームの `admissionCost` です。「営業時間」のかっこの中は、ゲームで訪ねはじめられる時間（ゲーム用の値）です。

| 地点ID | 名前 | 座標と点が指すもの | 営業時間（ゲームで始められる時間） | 入場料（1人／2人） | 主な出典 |
|---|---|---|---|---|---|
| `anuradhapura_hotel` | アヌラーダプラの宿（架空） | 8.3325, 80.4140。新市街のウェワ通りの辺り。OSM のホテルの点（node 2376412388）から約40m。スリー・マハー菩提樹まで車の道で3.9km | — | — | Wikivoyage Anuradhapura（新市街に宿が多い） |
| `anuradhapura_sri_maha_bodhi` | スリー・マハー菩提樹 | 8.3447103, 80.3972255。木の点（node 3657323592） | 券売り場 6:00〜21:00（9:00〜20:00、60分） | LKR 200／Rs 400 | MySL Travel の料金表（2026-03-23）と菩提樹のページ（2022-09-18）、Wikipedia |
| `anuradhapura_ruwanwelisaya` | ルワンウェリ・サーヤ | 8.3500003, 80.3963970。仏塔の輪郭（way 247453300）の中心 | 多くの寺は21:00まで（9:00〜20:00、60分） | 無料（聖地の券に入るとする資料もある）／0 | Wikivoyage（Free）、MySL Travel、Wikipedia |
| `anuradhapura_abhayagiri` | アバヤギリ大塔 | 8.3709938, 80.3952785。仏塔の輪郭（way 278865152）の中心 | 券売り場 7:30/8:00〜17:30/18:00、古い町は17:00まで（9:00〜16:00、90分） | 30ドル（聖地の券）／Rs 20,000 | MySL Travel（2025-10-14・2026-03-23）、Wikivoyage（25ドルと書く）、Wikipedia |
| `anuradhapura_mihintale` | ミヒンタレー | 8.3554650, 80.5119562。ふもとの古い病院の跡（way 398907402）。石段の上り口の近く。宿から車の道で14.0km | 見つからず（9:00〜17:00、120分） | LKR 1,000／Rs 2,000 | MySL Travel（2025・2026）、Wikipedia、Wikivoyage（Rs 500 と書く） |
| `anuradhapura_isurumuniya` | イスルムニヤ精舎（デート） | 8.3344744, 80.3903278。Isurumuni Viharaya（node 567004213） | 券売り場 7:00〜20:00（9:00〜19:00、45分） | LKR 500／Rs 1,000 | MySL Travel（2026-03-23・2022-09-18）、Wikivoyage、Wikipedia |
| `anuradhapura_ranmasu_uyana` | ランマス・ウヤナ（デート） | 8.3376973, 80.3901345。公園の輪郭（way 1236602451）の中心 | 見つからず（9:00〜17:00、45分） | 見つからず／0 | Wikipedia |
| `anuradhapura_tissa_wewa` | ティッサ・ウェワ（デート） | 8.3366, 80.3877。湖の東の岸に沿う道（way 552034524）の上 | いつでも（45分） | 0 | Wikipedia、Wikivoyage |
| `anuradhapura_kuttam_pokuna` | クッタム・ポクナ（デート） | 8.3711441, 80.4018282。池の区画（way 550562510）の中心 | 券売り場 8:00〜（9:00〜17:00、45分） | 聖地の券に入る／0 | MySL Travel、Wikipedia |
| `anuradhapura_jetavanaramaya` | ジェータワナ・ラーマヤ（デート） | 8.3516411, 80.4036530。仏塔の輪郭（way 115767725）の中心 | 博物館の券売り場 7:30〜18:00（9:00〜19:00、45分） | 聖地の券に入る／0 | MySL Travel、Wikipedia |
| `anuradhapura_thuparamaya` | トゥーパーラーマ（デート） | 8.3553604, 80.3964610。仏塔の輪郭（way 247453305）の中心 | 見つからず（9:00〜19:00、45分） | 聖地の券に入る／0 | MySL Travel、Wikipedia |

主な出典のページ：

- Wikivoyage「Anuradhapura」 https://en.wikivoyage.org/wiki/Anuradhapura
- MySL Travel「Anuradhapura Entrance Fee For Local & Foreign Travelers」（2025-10-14 更新） https://mysltravel.com/sri-lanka-tourist-attraction-ticket-price/anuradhapura-entrance-fee/
- MySL Travel「Sri Lanka Tourist Attraction Ticket Price」（2026-03-23 更新の料金表） https://mysltravel.com/sri-lanka-tourist-attraction-ticket-price/
- MySL Travel「Srimabodiya Entrance Ticket Fee」（2022-09-18 更新） https://mysltravel.com/sri-lanka-tourist-attraction-ticket-price/srimabodiya-entrance-ticket-fee-anuradhapura/
- MySL Travel「Isurumuniya Entrance Ticket Fee」（2022-09-18 更新） https://mysltravel.com/sri-lanka-tourist-attraction-ticket-price/isurumuniya-entrance-ticket-fee-anuradhapura/
- Wikipedia の各記事：Jaya Sri Maha Bodhi、Ruwanwelisaya、Abhayagiri Vihāra、Mihintale、Isurumuniya、Ranmasu Uyana、Tissa Wewa (Anuradhapura)、Kuttam Pokuna、Jetavanaramaya、Thuparamaya
- 経路の距離（宿から）：FOSSGIS の車の経路計算（routing.openstreetmap.de）。

MySL Travel は旅行会社のサイトで、公式の発表ではありません。公式の文化三角地帯基金（ccf.gov.lk）と考古局（archaeology.gov.lk）は取り出せませんでした（[7章](#7-確かめられなかったこと)）。

## 3. 小話の種（本筋の4地点）

シナリオを書く人のための材料です（ゲームのデータではありません）。「入口」は話の始め方、「問い」は遊ぶ人が知りたくなること、「種明かし」は答えです。

### 3.1 スリー・マハー菩提樹

1. **ゾウよけの壁**（事実）
   - 入口：菩提樹のまわりを、高い石の壁が囲んでいる。
   - 問い：この壁は、何から木を守るために造られた？
   - 種明かし：18世紀のキャンディ王国のキールティ・スリー・ラージャシンハ王（在位1747〜1782年）の時代に、野生のゾウから木を守るために造られた。高さ10フィート、厚さ5フィート。
   - 出典：Wikipedia「Jaya Sri Maha Bodhi」。
2. **「いちばん古い木」の本当の意味**（事実と言い伝え）
   - 入口：2,300年をこえる木と言われる。
   - 問い：世界にはもっと古い木もあるのに、なぜ「いちばん古い」と言われる？
   - 種明かし：「人が植えた木で、植えた日が分かるもの」として世界で最も古い。植えた年は年代記の伝えによるもので、Wikipedia の中でも紀元前236年と288年の両方が書かれている。
   - 出典：Wikipedia「Jaya Sri Maha Bodhi」（植えた年は年代記『マハーワンサ』などの伝え）。
3. **嵐と、枝を切った男**（事実）
   - 入口：柵や壁が何重にもある。
   - 問い：2,000年守られてきた木に、20世紀に何が起きた？
   - 種明かし：1907年と1911年の嵐で、それぞれ枝が折れた。1929年には、カトゥワワラ・ジェーミスという男が枝を切った。最初の金色の柵は1969年にできた（Wikipedia には出典が要るという印がある）。
   - 出典：Wikipedia「Jaya Sri Maha Bodhi」。
4. **インドの親の木**（言い伝え）
   - 入口：この木は、仏陀が悟りを開いたブッダガヤの菩提樹から来た。
   - 問い：インドの元の木は、今もあるの？
   - 種明かし：Wikipedia では、枝を分けた元の木はアショーカ王の時代に失われたとされる。アショーカ王の娘サンガミッタが枝を運んだと伝わる。
   - 出典：Wikipedia「Jaya Sri Maha Bodhi」。

### 3.2 ルワンウェリ・サーヤ

1. **完成を見られなかった王**（事実。年代記にもとづく）
   - 入口：紀元前140年ごろに建てられた、高さ103mの白い大塔。
   - 問い：塔を建てたドゥトゥゲムヌ王は、完成した塔を見られた？
   - 種明かし：王は建て始めたが、完成の前に病気で亡くなった。王が工事を始めたのは、北の国を治めていたチョーラの将軍エーラーラに勝ってから。
   - 出典：Wikipedia「Ruwanwelisaya」。
2. **森に埋もれた大塔**（事実）
   - 入口：今は真っ白な塔。
   - 問い：この塔は、ずっとこの姿だった？
   - 種明かし：19世紀には草木におおわれていた。1902年に修復の会ができ、1912年にヘンドリック・アップハーミが2,000万ルピーを寄付した。いちばん上に宝石の冠をのせる儀式は1940年6月17日、最後の冠は2019年11月26日。
   - 出典：Wikipedia「Ruwanwelisaya」。
3. **地震でも揺れない部屋**（言い伝え）
   - 入口：塔の中には、仏陀の遺骨を納めた部屋がある。
   - 問い：その部屋には、どんな願いがかけられた？
   - 種明かし：年代記の伝えでは、部屋は地震でも揺れず、その日に供えた花はしおれず、灯した明かりは消えない、と願われた。
   - 出典：Wikipedia「Ruwanwelisaya」（「Buddha's Relic」の節。年代記の文の引用）。

### 3.3 アバヤギリ大塔

1. **逃げる王への叫び**（言い伝えと読み方）
   - 入口：「アバヤギリ」という名前。
   - 問い：名前の「ギリ」は何のこと？
   - 種明かし：年代記では、戦いに負けて都から逃げるワラガンバ王に、ジャイナ教の僧ギリが「大シンハラが逃げていく」と叫んだ。王は「国を取り戻したらここに寺を建てる」と誓い、戻ってから建てた。名は王の名アバヤと僧ギリから、と年代記は言う。ただ、古い寺の多くは小山（シンハラ語で「ギリ」）のまわりに建てられたので、「アバヤ王が取り戻した小山の寺」の意味かもしれない、という読み方もある。
   - 出典：Wikipedia「Abhayagiri Vihāra」。
2. **法顕が見た仏歯の行列**（事実）
   - 入口：5世紀に中国の僧・法顕がここを訪れた。
   - 問い：法顕はここで何を見た？
   - 種明かし：4世紀に仏歯がスリランカに来たあと、アバヤギリが人々が拝むための仏歯を預かった。412年に訪れた法顕は、仏歯が運ばれる行列と、道の両側に並ぶ仏陀の前世の姿の像を書き残した。
   - 出典：Wikipedia「Abhayagiri Vihāra」。
3. **中国へ渡った尼僧**（事実。中国の文献にもとづく）
   - 入口：アバヤギリは外国とのつながりが深かった。
   - 問い：スリランカの尼僧は、中国で何をした？
   - 種明かし：中国の『比丘尼伝』などによると、シンハラの尼僧が中国の尼僧に2度目の正式な受戒を授けた。
   - 出典：Wikipedia「Abhayagiri Vihāra」。
4. **壊された寺の材料**（事実）
   - 入口：アバヤギリの「黄金時代」。
   - 問い：アバヤギリはどうやって大きくなった？
   - 種明かし：3世紀のマハーセーナ王は、対立するマハーヴィハーラの僧への施しを禁じ、その建物を壊して材料をアバヤギリの新しい建物に使った。
   - 出典：Wikipedia「Abhayagiri Vihāra」。

### 3.4 ミヒンタレー

1. **鹿狩りの王を呼び止めた声**（言い伝え）
   - 入口：「ミヒンタレー」という名前。
   - 問い：この名前は何を表している？
   - 種明かし：シンハラ語で「ミヒンドゥ（マヒンダ）の台地」。この山の上から、僧マヒンダが鹿を射ようとしていたデーワーナンピヤティッサ王を名前で呼び止めたと伝わる。2人が初めて会った場所に、アンバスタラ仏塔が建つ。
   - 出典：Wikipedia「Mihintale」。
2. **1840段の石段**（事実）
   - 入口：ふもとの駐車場から見上げる長い石段。
   - 問い：頂上まで何段ある？
   - 種明かし：花こう岩の石段は1840段で、東の斜面に4つに分かれて続く。頂上では靴と帽子をぬぐ。
   - 出典：Wikipedia「Mihintale」、Wikivoyage「Anuradhapura」。
3. **世界で最も古いかもしれない病院**（読み方）
   - 入口：ふもとに、石の舟の形をした「薬の風呂」がある。
   - 問い：これは何に使われた？
   - 種明かし：ふもとの病院の跡で、患者を薬の油にひたす石の風呂と見られている。医学史家ハインツ・ミュラー＝ディーツは、この病院を世界で最も古いかもしれないと書いた。
   - 出典：Wikipedia「Mihintale」。
4. **お寺の決まりを刻んだ石**（事実）
   - 入口：建物の入口の両側の、大きな石の板。
   - 問い：何が書いてある？
   - 種明かし：僧院の運営の決まりが刻まれていて、働く人に払うお金の記録もある。10世紀のマヒンドゥ王（956〜976年）が置いた。
   - 出典：Wikipedia「Mihintale」。

## 4. 写真

どれも Wikimedia Commons の写真です。ファイルのページの説明と、写真そのものを目で見て、その地点の写真であることを確かめました。どれも幅1920pxの縮小版を保存して、長い辺1600pxの WebP（品質80）に変えました。切り抜き・色の変更はしていません。

| 地点ID | Commons のファイル | 作者 | ライセンス | 元の大きさ → WebP | 写っているもの |
|---|---|---|---|---|---|
| `anuradhapura_sri_maha_bodhi` | [Sri Maha Bodhi, Anuradhapura.jpg](https://commons.wikimedia.org/wiki/File:Sri_Maha_Bodhi,_Anuradhapura.jpg) | Hirushini Dematagoda | CC BY-SA 4.0 | 4847×3456 → 1600×1141 | 大きな菩提樹、石の壁、奥の金色の柵（2018年） |
| `anuradhapura_ruwanwelisaya` | [Ruwanweli Saya 1.jpg](https://commons.wikimedia.org/wiki/File:Ruwanweli_Saya_1.jpg) | KennyOMG | CC BY-SA 4.0 | 5000×3000 → 1600×960 | 白い大塔と象の壁（2009年） |
| `anuradhapura_abhayagiri` | [Abhayagiri Dagoba in Anuradhapura, Sri Lanka.jpg](https://commons.wikimedia.org/wiki/File:Abhayagiri_Dagoba_in_Anuradhapura,_Sri_Lanka.jpg) | Nicolas Chadeville | CC BY 4.0 | 5254×2898 → 1600×883 | れんがの大塔、石の柱、白いほこら（2016年） |
| `anuradhapura_mihintale` | [Mihintale Rock view.jpg](https://commons.wikimedia.org/wiki/File:Mihintale_Rock_view.jpg) | Rambukwelladk | CC BY-SA 4.0 | 2048×1536 → 1600×1200 | 上から見たアンバスタラ仏塔の辺り、白い大仏、平原（2019年） |
| `anuradhapura_isurumuniya` | [Isurumuniya Rock Temple (1).jpg](https://commons.wikimedia.org/wiki/File:Isurumuniya_Rock_Temple_(1).jpg) | PIERRE ANDRE LECLERCQ | CC BY-SA 4.0（ページは GFDL と CC BY-SA の全版。CC BY-SA 4.0 を使う） | 4912×3264 → 1600×1063 | 岩に寄りそうお堂と階段、白い仏塔（2015年） |
| `anuradhapura_ranmasu_uyana` | [Stone carving at Ranmasu Uyana.jpg](https://commons.wikimedia.org/wiki/File:Stone_carving_at_Ranmasu_Uyana.jpg) | Udeshika Jayapali | CC BY-SA 4.0 | 5000×2968 → 1600×950 | 池のそばの岩に彫られた2頭のゾウ（2019年）。庭園全体の景色ではない |
| `anuradhapura_tissa_wewa` | [Thisa lake and Ruwanwelisaya.jpg](https://commons.wikimedia.org/wiki/File:Thisa_lake_and_Ruwanwelisaya.jpg) | Udeshika Jayapali | CC BY-SA 4.0 | 5000×3333 → 1600×1067 | 湖と岸、木の上にのぞく仏塔の尖塔（2019年） |
| `anuradhapura_kuttam_pokuna` | [Twin ponds (Kuttam Pokuna).jpg](https://commons.wikimedia.org/wiki/File:Twin_ponds_(Kuttam_Pokuna).jpg) | Kondephy | CC BY-SA 4.0 | 4400×2928 → 1600×1065 | 石の池と段、壺の形の飾り（2014年） |
| `anuradhapura_jetavanaramaya` | [Anuradhapura, Jetavanaramaya Dagoba (6501713131).jpg](https://commons.wikimedia.org/wiki/File:Anuradhapura,_Jetavanaramaya_Dagoba_(6501713131).jpg) | Arian Zwegers | CC BY 2.0 | 4272×2848 → 1600×1067 | れんがの大塔と石の広場（2009年） |
| `anuradhapura_thuparamaya` | [Thuparamaya Stupa.jpg](https://commons.wikimedia.org/wiki/File:Thuparamaya_Stupa.jpg) | Nipuna Gamage | CC BY-SA 4.0 | 4357×3102 → 1600×1139 | つり鐘の形の白い塔と石の柱（2018年。広角で少しゆがむ） |

- 人は小さく遠くに写るか、後ろ姿だけです。すかしの文字はありません。
- スリー・マハー菩提樹の写真の手前の太い木は、壁の外の低い所の木に見えます。いちばん大事な木（高い段の上）がどれかは、写真からは決めていません。
- 作者とライセンスは、どのファイルもページの元の文（wikitext）で確かめました（作者の名前はページの書き方のまま）。ランマス・ウヤナの写真は、Commons では「Magul Uyana (Royal Water Gardens)」の分類に入っています。Wikipedia ではランマス・ウヤナの中に古い王の庭園マグル・ウヤナがあるとされるので、同じ所です。

観察（本筋の4地点の写真の中の見どころ）は city-spec.json の `observations` にあります。どれも写真を見て範囲を決め、事実を足したものには出典をつけました。写真から年代や今の状態は決めていません。

## 5. 聖地の券の扱い

外国人（SAARC の国以外）がアヌラーダプラの遺跡の地区に入るには、「聖地の券」が要ります。

- MySL Travel（2025-10-14）：大人30ドル。この券で、ジェータワナ、ルワンウェリ・サーヤ、トゥーパーラーマ、ローワマハーパーヤ、ミリサウェティヤ、アバヤギリ、クッタム・ポクナ、ジェータワナとアバヤギリの博物館などに入れる。イスルムニヤ、スリー・マハー菩提樹、ミヒンタレーには入れず、別の券が要る。
- MySL Travel の料金表（2026-03-23）：大人30ドル。
- Wikivoyage：25ドルの券で大きな5つの寺に入れる。券は考古学博物館か入口で買う。ルワンウェリ・サーヤは「Free」と書く。トゥクトゥクの運転手が券なしで連れて行くこともあるが、その場合は北側（博物館やアバヤギリ）を外すことが多い、とも書く。

ゲームの決め方（ゲーム用の値）：

- 聖地の券は、アバヤギリ大塔（北側の、券を確かめられる所）の出来事で、2人分 Rs 20,000（30ドル×2×333 = Rs 19,980 を切り上げ）をまとめて払う。
- 券に入るルワンウェリ・サーヤ（Wikivoyage では無料）、ジェータワナ・ラーマヤ、トゥーパーラーマ、クッタム・ポクナ（デート）の出来事は0。
- 気になる点：遊ぶ人がアバヤギリより先にデートで券の地点へ行くと、その時は払わずに入れることになる。ゲームに「券を持っているか」を覚える仕組みを足すか、このままにするかは、データを組み立てる人が決める。

## 6. 町の回り方と貸し自転車

- トゥクトゥク：Wikivoyage では、アヌラーダプラにはトゥクトゥクとバスがたくさんあり、配車アプリの PickMe も使える。古い町（遺跡の地区）は広いので、1日で回るならトゥクトゥクを頼むとよい（2023年に1回り Rs 3,500〜4,500）。ミヒンタレーは東に約10km（バスで約30分）。
- 徒歩：新市街は小さく、端から端まで30分で歩ける（Wikivoyage）。遺跡の地区は広い。
- 貸し自転車：Wikivoyage では、宿の中には自転車を貸すところがある（2023年に1日 Rs 1,000）。自転車で回るガイドつきの町めぐりもある。
  - ゲーム用の値：宿で2台を借りて、アヌラーダプラにいる間（3日と仮定）で Rs 6,000（Rs 1,000×2台×3日）。2023年の値で、今の値段ではありません。
- 宿からの車の道の例（FOSSGIS の車の経路計算）：スリー・マハー菩提樹まで3.9km（約7分）、ミヒンタレーまで14.0km（約18分）。歩く・トゥクトゥク・自転車の時間と料金は、データを組み立てる人が設計の式で出します。

## 7. 確かめられなかったこと

| 何を | どうなったか（2026-12-08） |
|---|---|
| 文化三角地帯基金（ccf.gov.lk）の券と時間のページ | つながらなかった（接続が切られ、コード 000）。Wayback Machine の写しの場所は分かったが、写しも取り出せなかった |
| 考古局（archaeology.gov.lk） | つながらなかった（コード 000） |
| Lakpura のアヌラーダプラの券のページ | コード 403（「Just a moment...」の確認画面） |
| Sri Lanka Travel Pages の料金のページ | コード 404 |
| Wikivoyage の「Mihintale」の記事 | 記事がなかった（Wikivoyage の Anuradhapura の記事の中の説明を使った） |
| MySL Travel のミヒンタレーのページ | 本文に券と時間の欄がなかった（料金表とアヌラーダプラのページの値を使った） |
| ミヒンタレー、トゥーパーラーマ、ランマス・ウヤナの開いている時間 | 見つからなかった。ゲームの時間は仮の値 |
| ランマス・ウヤナの入場料 | 見つからなかった。0にした |
| 値段の食い違い | スリー・マハー菩提樹は LKR 200（料金表 2026-03・菩提樹のページ 2022）、500LKR（MySL Travel の2025年のまとめ）、無料（Wikivoyage）。イスルムニヤは LKR 500（料金表・Wikivoyage）と 200LKR（2025年のまとめ）。聖地の券は30ドル（MySL Travel）と25ドル（Wikivoyage）。ミヒンタレーは LKR 1,000（MySL Travel）と Rs 500（Wikivoyage）。新しい表と2つ以上の資料が合う値を使った |
| ティッサ・ウェワの点が土手の上か | 確かめていない。湖の東の岸に沿う道の上の点 |
| ルワンウェリ・サーヤの象の壁 | 読んだページに説明がなかったので、観察では見えることだけを書いた |

## 8. 決めたこと

- デートの6地点は設計のとおり。入れ替えはありません。
- 聖地の券は、アバヤギリ大塔でまとめて払う（[5章](#5-聖地の券の扱い)）。データを組み立てる人が、先に券の地点へ行った時の扱いを決める。
- スリー・マハー菩提樹の入場料は LKR 200 の2人分 Rs 400（新しい料金表と2022年のページが合う値）。
- ミヒンタレーの点は、設計の開始点（エト・ウェヘラ、山の上）ではなく、ふもとの古い病院の跡（石段の上り口の近く）にした。地図の行き先として、車や自転車で着く所のほうが合うため。
- 宿の点は新市街のウェワ通りの辺り。旅行案内で宿が多いとされる新市街で、実在の宿を直接指さない点にした。
- 貸し自転車の日数は3日と仮定した（滞在の日数が決まったら直す）。
- ランマス・ウヤナの写真は、庭園全体の景色ではなく、岩のゾウの彫刻の写真にした。Commons で見つけた中で、場所がはっきり分かり、大きさが十分なもの。
- ルワンウェリ・サーヤとジェータワナ・ラーマヤの写真は2009年のものなので、説明の札に年を書いた。
