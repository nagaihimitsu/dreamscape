# スリランカ編 シーギリヤの調査（2026-12-08）

スリランカ編（旅行編ID `sri_lanka`）の2つ目の都市 `sigiriya`（シーギリヤ）の調査の記録です。ゲームのデータの元は同じフォルダの [city-spec.json](city-spec.json) で、この資料はその根拠と、シナリオを書く人のための材料です。

- 調べた日はどれも 2026-12-08。出典の `checkedAt` はすべてこの日です。
- 自分で取り出して読んだページとデータだけを出典にしました。取り出せなかったページは「[確かめられなかったこと](#8-確かめられなかったこと)」に書きました。
- 出典の `claimType` は、事実（documented_fact）・読み方（interpretation）・言い伝え（legend）・ゲーム用の値（hypothesis）を分けます。「ゲーム用の値」は資料をもとに決めた値で、実際の決まりではありません。
- お金は2人分のスリランカ・ルピー（Rs）。ドルの値段は Rs 333/ドルで換え、2人分を Rs 100 単位で切り上げました（[設計の README](../../../drafts/README.md)）。

## 目次

- [1. まとめ](#1-まとめ)
- [2. 地点](#2-地点)
- [3. 小話の種（本筋の4地点）](#3-小話の種本筋の4地点)
- [4. 写真](#4-写真)
- [5. ポロンナルワのツアー](#5-ポロンナルワのツアー)
- [6. 町の回り方と貸し自転車](#6-町の回り方と貸し自転車)
- [7. デートの地点の入れ替え](#7-デートの地点の入れ替え)
- [8. 確かめられなかったこと](#8-確かめられなかったこと)
- [9. 決めたこと](#9-決めたこと)

---

## 1. まとめ

- 本筋の4地点：シーギリヤ・ロック、ピドゥランガラ、ダンブッラ石窟寺院（南西へ約20km。地図の地点で、トゥクトゥクで行く）、ポロンナルワ（東へ約55km。ツアー専用の地点 `access: "tour"`）。
- デートの6地点：カンダラマ・ウェワ、ポファム植物園（ここまで設計のとおり）、シーギリヤの水の庭園、カルディヤ・ポクナ、イッバンカトゥワの巨石の墓、ダンブッラの黄金寺院（この4つは入れ替え。[7章](#7-デートの地点の入れ替え)）。
- 宿は架空。点はシーギリヤ村の点（シーギリヤ通りの上）。シーギリヤ・ロックの西の入口まで直線で約1.1km。
- 貸し自転車は宿で2台、Rs 9,600（3日と仮定）。
- ツアー `lk_sigiriya_tour_polonnaruwa`：9:00 に宿を出て、片道80分、遺跡で240分、15:40 ごろ戻る。予約サイト Rs 46,300、ホテルのフロント Rs 54,300（どちらも2人分の入場券を含む）。

## 2. 地点

座標は OpenStreetMap（Nominatim で検索、2026-12-08）の点です。「入場料」は外国人（SAARC の国以外）の大人の値段で、2人分はゲームの `admissionCost` です。「営業時間」のかっこの中は、ゲームで始められる時間と、ゲームでかける時間（ゲーム用の値）です。

| 地点ID | 名前 | 座標と点が指すもの | 営業時間（ゲーム） | 入場料（1人／2人） | 主な出典 |
|---|---|---|---|---|---|
| `sigiriya_hotel` | シーギリヤの宿（架空） | 7.9498094, 80.7463471。シーギリヤ村の点（node 2051197997）、シーギリヤ通り（way 337927388）の上 | — | — | Travel Cost Calculator（安い宿はシーギリヤ〜イナマルワ通り沿い） |
| `sigiriya_rock` | シーギリヤ・ロック | 7.9576235, 80.7535068。西の入口の券を確かめる所（way 670010691）の中心。岩の頂上ではない | 7:00〜17:30、券は 6:30〜16:59（9:00〜14:30、180分） | 35ドル／Rs 23,400（博物館も入る） | Wikivoyage、MySL Travel（2026-06-04・2026-03-23）、Travel Cost Calculator、Wikipedia |
| `sigiriya_pidurangala` | ピドゥランガラ | 7.9658517, 80.7623997。ふもとのピドゥランガラ寺（node 2019733819）。登り口は寺の中 | 券は 5:00〜18:00（9:00〜17:00、120分） | LKR 1,000／Rs 2,000 | Salt in our Hair（2026-11-08）、The Common Wanderer、MySL Travel、Wikipedia |
| `sigiriya_dambulla` | ダンブッラ石窟寺院 | 7.8566286, 80.6484958。石窟寺院の区画（way 431489913）の中心。ふもとの黄金寺院ではない。宿から約20km | 7:00〜19:00（9:00〜17:30、90分） | LKR 3,000／Rs 6,000 | Wikivoyage「Dambulla」、MySL Travel、Salt in our Hair（2026-11-18）、Wikipedia |
| `sigiriya_polonnaruwa` | ポロンナルワ（ツアー） | 7.9473418, 81.0014847。聖なる四角形の中のワタダーゲ（way 275333336）の中心。宿から車で約55km | 7:00〜17:00（9:00〜13:00、240分） | 30ドル／0（ツアーの値段に入れた） | MySL Travel、Airial、The Common Wanderer、Wikipedia |
| `sigiriya_kandalama` | カンダラマ・ウェワ（デート） | 7.8779297, 80.6918704。カンダラマ通り（way 732089376）の上、ため池（relation 3067507）の北西の端の近く。宿から直線で約10km | いつでも（60分） | 0 | Wikipedia「Kandalama Reservoir」 |
| `sigiriya_popham` | ポファム植物園（デート） | 7.8608104, 80.6758588。Popham's Arboretum（node 2714398529）。宿から直線で約12km | 昼の小道は「昼の間」、夜のサファリは 19:00〜22:00（9:00〜17:00、60分） | LKR 1,500／Rs 3,000（旅行案内サイトの値） | スリランカ環境省（2023-07-20 の発表）、AmazingLanka、Jetwing、Holidify |
| `sigiriya_water_garden` | シーギリヤの水の庭園（デート） | 7.956819, 80.755592。Wikivoyage の Water Gardens の点。シーギリヤ・ロックの券で入る所の中。宿から直線で約1.3km | 遺跡は 7:00〜17:30（9:00〜16:30、60分） | シーギリヤ・ロックの券に入る／0 | Wikivoyage、Wikipedia「Sigiriya」 |
| `sigiriya_kaludiya_pokuna` | カルディヤ・ポクナ（デート） | 7.8750828, 80.7349719。Kaludiya Pokuna（node 6127982022、遺跡）。宿から直線で約8km。ミヒンタレーの同じ名前の池とは別 | いつでも入れる（9:00〜17:00、60分） | 値段の資料なし／0 | Airial、Wikipedia「Kandalama Reservoir」 |
| `sigiriya_ibbankatuwa` | イッバンカトゥワの巨石の墓（デート） | 7.8372255, 80.6298651。Ibbankatuwa Megalithic Burial Site（node 5589539521）。宿から直線で約18km | 見つからず（9:00〜17:00、45分） | 見つからず／0 | Wikipedia「Ibbankatuwa Megalithic Tombs」「Dambulla cave temple」 |
| `sigiriya_golden_temple` | ダンブッラの黄金寺院（デート） | 7.8555161, 80.6517909。The Golden Temple（way 431488935）の中心。本筋のダンブッラ石窟寺院の点から約400m。宿から直線で約15km | 石窟寺院は 7:00〜19:00（9:00〜18:00、45分） | 見上げるだけなら0（中の博物館は別の券） | Salt in our Hair、Wikivoyage「Dambulla」、Wikipedia「Dambulla cave temple」 |

主な出典のページ：

- Wikivoyage「Sigiriya」 https://en.wikivoyage.org/wiki/Sigiriya ／「Dambulla」 https://en.wikivoyage.org/wiki/Dambulla
- MySL Travel「Sigiriya Ticket Price 2026」（2026-06-04 更新） https://mysltravel.com/sri-lanka-tourist-attraction-ticket-price/sigiriya-entrance-fee-for-locals-foreigners/
- MySL Travel「Sri Lanka Tourist Attraction Ticket Price」（2026-03-23 更新の料金表） https://mysltravel.com/sri-lanka-tourist-attraction-ticket-price/
- Travel Cost Calculator「Ancient City of Sigiriya UNESCO Guide (2026)」 https://travelcostcalculator.org/unesco/ancient-city-of-sigiriya
- Salt in our Hair「Pidurangala Rock」 https://www.saltinourhair.com/sri-lanka/pidurangala-rock-sigiriya ／「Dambulla Cave Temple」 https://www.saltinourhair.com/sri-lanka/dambulla-cave-temple/
- The Common Wanderer「A Complete Guide to Pidurangala」 https://thecommonwanderer.com/blog/a-guide-to-pidurangala-rock ／「A Guide To The Sacred City of Polonnaruwa」 https://thecommonwanderer.com/blog/polonnaruwa-sri-lanka
- Airial「Polonnaruwa Ancient City (2026)」 https://airial.travel/attractions/sri-lanka/polonnaruwa/polonnaruwa-ancient-city-y8ZLEeXR
- Wikipedia の各記事：Sigiriya、Pidurangala Rock、Dambulla cave temple、Polonnaruwa Vatadage、Kandalama Reservoir、Ibbankatuwa Megalithic Tombs（冒頭の部分）
- スリランカ環境省「Opening of Renovated Popham Arboretum as an Eco Tourism Destination for the Nature Lovers」（2023-07-20 の発表） https://env.gov.lk/web/index.php/en/announcements/campaigns/278-opening-of-renovated-popham-arboretum-as-an-eco-tourism-destination-for-the-nature-lovers ／ PDF https://env.gov.lk/web/images/pdf/News/The_Arboretum_-_Media_Note_E.pdf
- AmazingLanka「Dambulla Popham's Arboretum」 https://amazinglanka.com/wp/pophams-arboretum/ ／ Jetwing「Popham's Arboretum: A Perfect Escape into Sri Lanka's Natural Beauty」 https://www.jetwinghotels.com/islandinsider/pophams-arboretum-a-perfect-escape-into-sri-lankas-natural-beauty/ ／ Holidify「Popham's Arboretum, Dambulla」 https://www.holidify.com/places/dambulla/pophams-arboretum-sightseeing-1256014.html
- Airial「Kaludiya Pokuna Forest Monastery (2026)」 https://airial.travel/attractions/sri-lanka/dambulla/kaludiya-pokuna-forest-monastery-I9Bml2Oj（SNS の口コミをまとめたサイト。ほかに資料が見つからなかったので使った）
- 経路の距離（宿から）：FOSSGIS の車の経路計算（routing.openstreetmap.de）。

MySL Travel・Travel Cost Calculator・Airial・旅行ブログは公式の発表ではありません。公式の文化三角地帯基金（ccf.gov.lk）は取り出せませんでした。シーギリヤ・ロックの値段は、Wikivoyage・MySL Travel の2つのページで35ドルが合います（Travel Cost Calculator は36ドルと見積もる）。

## 3. 小話の種（本筋の4地点）

シナリオを書く人のための材料です（ゲームのデータではありません）。

### 3.1 シーギリヤ・ロック

1. **父を壁に塗りこめた王**（年代記の伝え）
   - 入口：岩の上に王宮を建てたのはカッサパ1世。
   - 問い：なぜ王は、こんな岩の上に都を移した？
   - 種明かし：年代記『チューラワンサ』では、477年、ダートゥセーナ王の子カッサパは、王のおいで軍の長のミガーラと組んで王位を奪い、父を生きたまま壁に塗りこめて殺した。本当の跡継ぎの異母弟モッガラーナは南インドへ逃げ、仕返しを誓った。カッサパはこの岩を新しい都に選んだ。
   - 出典：Wikipedia「Sigiriya」。
2. **本当に「王の要塞」だった？**（読み方）
   - 入口：要塞・王宮として知られる岩。
   - 問い：ほかの見方はある？
   - 種明かし：父ダートゥセーナが建て始め、カッサパが父をたたえて仕上げたという話、遊びの宮殿だったという話もある。カッサパの最期も、愛人の毒で殺された話と、最後の戦いで見捨てられて自ら命を絶った話がある。さらに、軍事の役目のない仏教の僧たちの場所だったという読み方もある。
   - 出典：Wikipedia「Sigiriya」。
3. **鏡の壁の落書きの詩**（事実）
   - 入口：中腹の、つるつるした「鏡の壁」。
   - 問い：壁には何が書いてある？
   - 種明かし：8〜10世紀に訪れた人たちが、壁画の女性たちにあてた詩を書き残した。考古学の長官パラナウィターナが685の詩を読み解いた。中には「私はブダル。何百人と一緒にシーギリヤを見に来た。みんな詩を書いたので、私は書かなかった！」という一文もある。今は書くことが禁じられている。
   - 出典：Wikipedia「Sigiriya」。
4. **「世界でいちばん大きな絵」と500人の女性**（事実）
   - 入口：岩の壁に残る、色のついた女性の絵。
   - 問い：もとは、どれくらいの大きさの絵だった？
   - 種明かし：1907年にジョン・スティルは「丘の面全体が巨大な絵の陳列室だったようだ……おそらく世界でいちばん大きな絵」と書いた。絵は岩の西の面の長さ140m・高さ40mをおおっていたと考えられ、落書きの詩には「500人の女性」とある。ほとんどは失われた。1967年10月14日には、壁画にペンキがかけられる事件があり、修復は1968年4月11日まで続いた。
   - 出典：Wikipedia「Sigiriya」。

ほかに使える事実と言い伝え：

- 1831年、英国軍のジョナサン・フォーブス少佐が、ポロンナルワからの帰りに「やぶにおおわれたシーギリの岩の頂上」に出会った。ライオンの門には、足の上に彫った頭があったが、何年も前に崩れ、足だけが残る（事実。Wikipedia「Sigiriya」）。
- ヒンドゥーの人々は、この岩を叙事詩『ラーマーヤナ』の悪役ラーヴァナの要塞の場所と信じ、「コブラの頭の洞窟」をラーヴァナがラーマの妻シーターを閉じこめた所と信じている（言い伝え。Wikivoyage「Sigiriya」）。
- 岩は紀元前3世紀から477年まで仏教の僧院だった（Wikivoyage「Sigiriya」）。

### 3.2 ピドゥランガラ

1. **カッサパ王が建てたと伝わる寺**（言い伝え）
   - 入口：登り口は、今も使われている寺の中を通る。
   - 問い：この寺は、だれが建てた？
   - 種明かし：洞窟の寺「シーギリ・ピドゥランガラ・ラージャ・マハー・ヴィハーラ」は、5世紀にカッサパ王が建てたと信じられている。入口の近くにはカッサパ王の仏塔がある。
   - 出典：Wikipedia「Pidurangala Rock」。
2. **れんがの寝仏**（事実）
   - 入口：登る途中、岩の下に横たわる大きな仏像。
   - 問い：何でできている？
   - 種明かし：れんがで造った大きな寝仏。途中には壁画もある。
   - 出典：Wikipedia「Pidurangala Rock」、Salt in our Hair。
3. **入場料は寺への寄付**（事実）
   - 入口：券売り場で払う LKR 1,000。
   - 問い：このお金はどこへ行く？
   - 種明かし：入場料は、通り抜けるピドゥランガラ寺への寄付になる。寺を通るので、肌を隠す服で行く（スカーフを貸してくれる）。
   - 出典：Salt in our Hair、The Common Wanderer、Wikivoyage「Sigiriya」。
4. **シーギリヤをいちばんよく見る岩**（事実）
   - 入口：頂上から見える、正面のシーギリヤ・ロック。
   - 問い：なぜ多くの旅行者が、こちらの岩に日の出前に登る？
   - 種明かし：ピドゥランガラは高さがほぼ同じ（340m）で、ライオン・ロックそのものがよく見え、人も少なく、入場料も安い。日の出の時に登る人が多い。ふもとの辺りは野生のゾウが歩くので、歩いて行くのはすすめられない。
   - 出典：Wikivoyage「Sigiriya」、Salt in our Hair、The Common Wanderer。

### 3.3 ダンブッラ石窟寺院

1. **逃げた王が隠れた洞窟**（伝え）
   - 入口：洞窟の中に、王の像がある。
   - 問い：なぜ王の像が寺の中に？
   - 種明かし：アヌラーダプラのワラガンバ王は、南インドから来た者に都を追われて15年間ここに隠れたと伝えられる。都を取り戻したあと、感謝して洞窟を寺にした。（アヌラーダプラのアバヤギリ大塔と同じ王。）
   - 出典：Wikipedia「Dambulla cave temple」。
2. **金色にした王**（事実）
   - 入口：「黄金寺院」という名前。
   - 問い：何が金色だった？
   - 種明かし：1190年、ポロンナルワのニッサンカ・マッラ王が洞窟を金色にし、約70体の仏像を加えた。第2の洞窟には、50体の像を金色にしたことを示す石の碑文が入口の近くにある、とも書かれる。
   - 出典：Wikipedia「Dambulla cave temple」。
3. **天井からしたたる水**（言い伝え）
   - 入口：いちばん大きな第2の洞窟「大王の洞窟」。
   - 問い：洞窟の中に何がある？
   - 種明かし：天井の割れ目から水がしたたる泉があり、その水には病を治す力があると言われる。
   - 出典：Wikipedia「Dambulla cave temple」。
4. **雨を防ぐ一本の線と、1938年の入口**（事実）
   - 入口：張り出した大岩の下に並ぶ白い建物。
   - 問い：洞窟の中は、どうやって乾いたまま保たれた？
   - 種明かし：岩に水切りの線が刻まれ、雨水が洞窟に入らないようにしてある。今見える、アーチの柱の列と破風のある入口は1938年に加えられたもの。上からは19km先のシーギリヤが見え、夕方には何百羽ものツバメが入口に飛んでくる。
   - 出典：Wikipedia「Dambulla cave temple」。

### 3.4 ポロンナルワ（ワタダーゲ）

1. **仏歯か、仏陀の鉢か**（読み方）
   - 入口：円い仏塔堂ワタダーゲ。
   - 問い：ここには何が納められていた？
   - 種明かし：パラークラマバーフ1世が仏歯を納めるために建てた石の円い堂だという説（考古学者ベルの考え）と、ニッサンカ・マッラが仏陀の鉢を納めるために建てたという説がある。ニッサンカ・マッラ自身の碑文は、自分の指図で将軍が建てたと言う。
   - 出典：Wikipedia「Polonnaruwa Vatadage」。
2. **「土の山にすぎなかった」**（事実）
   - 入口：今は美しい石の彫刻の建物。
   - 問い：見つかった時は、どんな姿だった？
   - 種明かし：1215年に都が侵略で捨てられたあと、年代記にも出てこなくなった。1903年に考古局のベルが掘り始めた時、「土の山にすぎなかった」と書いた。
   - 出典：Wikipedia「Polonnaruwa Vatadage」。
3. **柱は屋根のため？ 明かりのため？**（読み方）
   - 入口：円い壁のまわりに並ぶ石の柱。
   - 問い：柱は何を支えていた？
   - 種明かし：考古学者パラナウィターナは木の屋根を支えたと考え、広く受け入れられている（発掘で釘と瓦も見つかった）。屋根はなく、ランプや布や仏教の印をつるしたという説もある。
   - 出典：Wikipedia「Polonnaruwa Vatadage」。
4. **月の石**（事実と読み方）
   - 入口：北の入口の足元の、半円の石の彫刻。
   - 問い：何を表している？
   - 種明かし：「サンダカダ・パハナ（月の石）」と呼ばれ、ポロンナルワ時代の最もよい例とされる。歴史家は、仏教の生まれ変わりの輪を表すと考えている。
   - 出典：Wikipedia「Polonnaruwa Vatadage」。

## 4. 写真

どれも Wikimedia Commons の写真です。ファイルのページの説明と、写真そのものを目で見て、その地点の写真であることを確かめました。幅1920pxの縮小版（元が小さいときは元の画像）を保存して、長い辺1600pxの WebP（品質80）に変えました。切り抜き・色の変更はしていません。

| 地点ID | Commons のファイル | 作者 | ライセンス | 元の大きさ → WebP | 写っているもの |
|---|---|---|---|---|---|
| `sigiriya_rock` | [Sigiriya.jpg](https://commons.wikimedia.org/wiki/File:Sigiriya.jpg) | Bernard Gagnon | CC BY-SA 3.0 | 2592×1944 → 1600×1200 | 西から見た岩の全体、中ほどのオレンジ色の帯、ふもとの道と庭園 |
| `sigiriya_pidurangala` | [Sigiriya Rock Fortress View from Pidurangala Rock.jpg](https://commons.wikimedia.org/wiki/File:Sigiriya_Rock_Fortress_View_from_Pidurangala_Rock.jpg) | Gayomiw | CC BY-SA 4.0 | 6000×4000 → 1600×1067 | ピドゥランガラの上から見たシーギリヤ・ロックと平原。ピドゥランガラの岩そのものではなく、そこからの眺め |
| `sigiriya_dambulla` | [Exterior of Dambulla cave temple 3.jpg](https://commons.wikimedia.org/wiki/File:Exterior_of_Dambulla_cave_temple_3.jpg) | Dudva | CC0 | 4005×2823 → 1600×1128 | 張り出した岩の下の白い入口の建物と、ライオンの像 |
| `sigiriya_polonnaruwa` | [Vatadage de Polonnaruwa - Visió general.jpg](https://commons.wikimedia.org/wiki/File:Vatadage_de_Polonnaruwa_-_Visi%C3%B3_general.jpg) | Josep Renalias | CC BY 4.0 | 4032×3024 → 1600×1200 | ワタダーゲの円い壁、石の柱、彫刻の帯 |
| `sigiriya_kandalama` | [Kandalama Lake.jpg](https://commons.wikimedia.org/wiki/File:Kandalama_Lake.jpg) | Manoj Samarakoon | CC BY-SA 4.0 | 4608×2592 → 1600×900 | くもり空の湖、水から立つ枯れ木、向こうの森の山（2019年） |
| `sigiriya_popham` | [Falconeria insignis at Pophum's Arboretum, Dambulla.jpg](https://commons.wikimedia.org/wiki/File:Falconeria_insignis_at_Pophum%27s_Arboretum,_Dambulla.jpg) | Gihan Jayaweera | CC BY-SA 3.0（ページは GFDL と CC BY-SA 3.0。CC BY-SA 3.0 を使う） | 3264×2448 → 1600×1200 | 植物園の中の木（ファルコネリア）の幹のアップと、奥の赤土の小道（2014年）。右の奥に人の体の一部が小さく写るが、顔は写っていない |
| `sigiriya_water_garden` | [Sigiriya 0206.jpg](https://commons.wikimedia.org/wiki/File:Sigiriya_0206.jpg) | Michael Gunther | CC BY-SA 4.0 | 2592×1944 → 1600×1200 | 西の入口へまっすぐ延びる道と、両側のれんがの池の跡（2008年）。遠くに傘を持つ人が小さく写る |
| `sigiriya_kaludiya_pokuna` | [Black pond as it is called gave name kaludiya pokuna.jpg](https://commons.wikimedia.org/wiki/File:Black_pond_as_it_is_called_gave_name_kaludiya_pokuna.jpg) | Gihan Jayaweera | CC BY-SA 3.0（ページは GFDL と CC BY-SA 3.0。CC BY-SA 3.0 を使う） | 3522×2348 → 1600×1067 | 森の中の池、浮かぶ水草、手前に垂れる枝（2013年） |
| `sigiriya_ibbankatuwa` | [Ibban Katuwa, Sri Lanka 0021.jpg](https://commons.wikimedia.org/wiki/File:Ibban_Katuwa,_Sri_Lanka_0021.jpg) | Michael Gunther | CC BY-SA 4.0 | 2592×1944 → 1360×1000（切り抜き） | 草地に並ぶ石の板の墓（2008年）。**左の約3割と上下を切り抜いた**：元の写真の手前左に、顔の分かる人が大きく立っていたため（1920px 版の左560px・上180px から 1360×1000px） |
| `sigiriya_golden_temple` | [Dambulla 01.jpg](https://commons.wikimedia.org/wiki/File:Dambulla_01.jpg) | Bernard Gagnon | CC BY-SA 3.0（ページは GFDL と CC BY-SA 3.0/2.5/2.0/1.0。CC BY-SA 3.0 を使う） | 2592×1944 → 1600×1200 | 建物の上に座る金色の大仏と、顔の形の入口（2006年）。右下に歩く人が2人小さく写る |

- 人は小さく遠くに写るか、写っていません。すかしの文字はありません。
- 観察（本筋の4地点の写真の中の見どころ）は city-spec.json の `observations` にあります。どれも写真を見て範囲を決めました。ピドゥランガラの写真の「水と田」の観察は、どの池か決められないので `reliability: "low"` です。

## 5. ポロンナルワのツアー

ポロンナルワはシーギリヤから車で約55km（片道1時間を超える）なので、設計のとおり、ツアー専用の地点にしました。

| 項目 | 値 |
|---|---|
| ID | `lk_sigiriya_tour_polonnaruwa` |
| 流れ | 9:00 に宿を出る → 車で80分 → `lk_sigiriya_main_polonnaruwa`（遺跡を240分） → 車で80分 → 15:40 ごろ宿に戻る |
| 予約サイト（`web`） | Rs 46,300。運転手つきの車（3人まで）、水、遺跡の案内の紙。2人分の入場券を含む |
| ホテルのフロント（`desk`、`sigiriya_hotel`） | Rs 54,300。予約サイトと同じ形に、遺跡のガイド（8,000LKR）を足した |

根拠：

- Booking.com「Private Polonnaruwa Sightseeing Day Tour from Sigiriya」（催行は Sinhagiri Tours） https://www.booking.com/attractions/lk/prro7tyskcdp-polonnaruwa-city-tour-day-tour-from-sigiriya-private.html
  - シーギリヤ・ダンブッラ・ハバラナから迎える運転手つきの車の日帰り。1組（3人まで）79ドル。所要3〜6時間。
  - 入るもの：車の送り迎え、水、遺跡の案内を書いた紙。入らないもの：入場料、昼食、遺跡のガイド（8,000LKR）。ダンブッラとカンダラマからの迎えは 3,000LKR 足す。
- MySL Travel の料金表（2026-03-23）：ポロンナルワの外国人の大人は30ドル（The Common Wanderer は25ドルと書く）。
- The Common Wanderer：シーギリヤからはイナマルワでバスに乗りかえて約1.5時間。トゥクトゥクなら 5,000 LKR。自転車で回ると4〜5時間。
- Airial：開いている時間は 7:00〜17:00。
- FOSSGIS の車の経路計算：宿の点からワタダーゲまで 54.8km、約66分。
- ゲーム用の値：
  - 片道80分（経路の66分に、迎えと駐車場までの時間を足した）。
  - 予約サイト：79ドル＋30ドル×2人＝139ドル → Rs 46,287 → Rs 46,300。
  - フロント：値段の資料が見つからなかったので、予約サイトと同じ車と入場券に、遺跡のガイド 8,000LKR を足して Rs 54,300。
  - 遺跡の出来事の `admissionCost` は0（入場券はツアーの値段に入れた）。

## 6. 町の回り方と貸し自転車

- トゥクトゥク：
  - Wikivoyage では、トゥクトゥクを頼んで回ることもできるが、体力があればたいていの所は歩いて行ける。
  - Travel Cost Calculator では、村の中の短い移動は 500〜1,000 LKR。乗る前に値段を決める。
  - シーギリヤからダンブッラ（18km）へはトゥクトゥクで約 Rs 1,000（Wikivoyage「Dambulla」）。
- 徒歩：たいていの所は歩いて行ける（Wikivoyage）。ただし、ピドゥランガラの辺りは野生のゾウが歩くので、The Common Wanderer は歩いて行くのをすすめない。ゲームでは、ほかの地点と同じく歩く経路も置きます（まとめる人が決めた。2026-12-08）。この注意は徒歩の経路の出典には入れず、物語の材料としてここに残します。
- 貸し自転車：Travel Cost Calculator では、ほとんどどのゲストハウスでも自転車を借りられ、1日3〜5ドル（1,000〜1,600 LKR）。
  - ゲーム用の値：宿で2台を借りて、シーギリヤにいる間（3日と仮定）で Rs 9,600（高いほうの1日 Rs 1,600×2台×3日）。
- 歩く・トゥクトゥク・自転車の時間と料金は、データを組み立てる人が設計の式で出します。

## 7. デートの地点の入れ替え

設計のデートの6地点のうち、4つは使える写真が Wikimedia Commons に見つからなかったので入れ替えました（写真は地点ごとに1枚要る）。設計の README は「候補が合わなかったときは同じ都市の候補から選び直す」としていますが、シーギリヤには6つより多い候補がないので、Wikivoyage・Wikipedia・OpenStreetMap で見つけた近くの所から選びました。

| 設計の候補 | どうしたか | 理由（2026-12-08 に Commons で調べた結果） |
|---|---|---|
| シーギリヤ・ウェワ | 外した | 写っている写真は「View from Sigiriya Wewa.jpg」（574×570px）だけで、小さすぎる。Commons の分類もない。「Thalkote Wewa」の写真は別のため池 |
| シーギリヤ博物館 | 外した | 博物館の写真が見つからない（検索2回、分類なし） |
| マパガラ遺跡 | 外した | 写真が見つからない（検索・分類なし。Wikipedia「Mapagala fortress」にも写真がない） |
| ダンブッラの青果市場 | 外した | 市場の写真が見つからない（検索で出たのは昔の本の PDF だけ） |
| カンダラマ・ウェワ | そのまま | |
| ポファム植物園 | そのまま | 植物園の中の木の写真が1枚だけあった |
| （新）シーギリヤの水の庭園 | 足した | 博物館と同じく、シーギリヤ・ロックの券で入る所。宿から歩ける。王の庭園の話（Wikivoyage・Wikipedia）がある |
| （新）カルディヤ・ポクナ | 足した | マパガラと同じく、自然の中の古い遺跡。カンダラマ・ウェワの近く。資料は口コミのまとめのサイトが中心で弱い |
| （新）イッバンカトゥワの巨石の墓 | 足した | ダンブッラの町の近く。仏教より前の時代の墓地（Wikipedia）。墓地なので、デートの場所として合うかはシナリオで判断してほしい |
| （新）ダンブッラの黄金寺院 | 足した | ダンブッラの町の、金色の大仏のある寺。本筋のダンブッラ石窟寺院のふもとで、近すぎるのが弱点 |

ほかに考えて使わなかった所：

- ドゥワンナガラ（Wikivoyage では、登るのにお金のかからない岩の中でいちばん高く、日の出と日の入りによい）、メルの岩：写真が見つからない。
- サンカッサプラ寺（Wikivoyage「Dambulla」の、僧の像が並ぶ丘の寺。夕日がよい）：写真が見つからない。
- シーギリヤの堀：写真はある（Sigiriya 0224.jpg など）が、OpenStreetMap に堀の点がなく、点がシーギリヤ・ロックの入口と重なる。
- ランギリ・ダンブッラ国際競技場（Wikipedia：16,800席のクリケット場。ダンブッラの寺から借りた土地に建つ）：写真はあるが、OpenStreetMap で点が見つからず、Wikipedia の記事は取り出せなかった（429）。
- ミンネリヤ・カウドゥッラ国立公園のジープ・サファリ（Wikivoyage：車1台 €160〜200）：ユーロの換え方の決まりがなく、ジープが要るので、デートの地点に合わない。

## 8. 確かめられなかったこと

| 何を | どうなったか（2026-12-08） |
|---|---|
| 文化三角地帯基金（ccf.gov.lk）の券と時間のページ | つながらなかった（接続が切られ、コード 000） |
| Expedia のポロンナルワのツアーのページ | コード 429 |
| Wikipedia の「Mapagala」「Popham's Arboretum」「Sigiriya Museum」「Sigiriya tank」「Dambulla Dedicated Economic Centre」「Kandalama Tank」 | 記事がなかった（「Mapagala fortress」と「Kandalama Reservoir」はあった） |
| シーギリヤ・ロックの値段 | Wikivoyage と MySL Travel は35ドル、Travel Cost Calculator は36ドルと見積もる。35ドルにした |
| ポロンナルワの値段 | MySL Travel の料金表と Airial は30ドル、The Common Wanderer は25ドル。30ドルにした |
| ポロンナルワのツアーの値段の「1組」 | 予約サイトの79ドルは「Group（3人まで）」の値と読んだ。フロントで頼んだ時の値段は見つからなかった |
| ダンブッラ石窟寺院の博物館の券 | 料金表では別の券（2ドル）。ゲームでは数えていない |
| シーギリヤ博物館・マパガラ・青果市場・シーギリヤ・ウェワの写真 | 見つからなかった（[7章](#7-デートの地点の入れ替え)） |
| ポファム植物園の公式の入場料 | 見つからなかった。旅行案内サイト（Holidify）の LKR 1,500 を使った |
| カルディヤ・ポクナ・イッバンカトゥワの開いている時間と入場料 | 見つからなかった（カルディヤ・ポクナは「いつでも入れる」と口コミのまとめにある） |
| カルディヤ・ポクナの年代 | 口コミのまとめのサイトは「8〜10世紀の僧院」と書くが、ほかの資料で確かめられなかったので使わなかった |
| ランギリ・ダンブッラ国際競技場の Wikipedia の記事 | 取り出せなかった（コード 429） |
| Wikipedia の「Ibbankatuwa Megalithic Tombs」 | 冒頭の部分（API の要約）だけ読んだ |

## 9. 決めたこと

- シーギリヤ・ロックの点は、岩の頂上ではなく、西の入口の券を確かめる所にした。地図で着く所のほうが合うため。
- ダンブッラ石窟寺院の点は、ふもとの黄金寺院（大仏の建物）ではなく、洞窟の寺の区画にした。
- ポロンナルワの点は、遺跡の中心の聖なる四角形のワタダーゲにした（券を買う考古学博物館ではない）。
- シーギリヤ博物館は、シーギリヤ・ロックの券（35ドル）に入る（MySL Travel、Wikivoyage）。
- ツアーの入場券は、ツアーの値段に入れて、遺跡の出来事は0にした。
- 貸し自転車の日数は3日と仮定した（滞在の日数が決まったら直す）。
- デートの4地点を入れ替えた（[7章](#7-デートの地点の入れ替え)）。
- 水の庭園は、シーギリヤ・ロックの券（35ドル）で入る所の中にあるので、出来事の入場料は0にした。先に水の庭園のデートに行くと、券を払わずに入れることになる（アヌラーダプラの聖地の券と同じ問題）。データを組み立てる人が決める。
- 黄金寺院は、本筋のダンブッラ石窟寺院の約400m下。近すぎると思う場合は外して、ほかの候補（[7章](#7-デートの地点の入れ替え)）にしてよい。
- ポファム植物園の写真は、植物園の景色ではなく、中の一本の木の写真。ほかに Commons で見つからなかった。
