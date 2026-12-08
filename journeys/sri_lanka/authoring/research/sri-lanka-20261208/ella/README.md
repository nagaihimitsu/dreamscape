# エラの調べ（2026-12-08）

スリランカ編の都市、エラ（`ella`）の調べの記録です。ゲームのデータのもとは同じフォルダの [city-spec.json](city-spec.json) です。この記録は、シナリオを書く人と、データを組み立てる人のための資料です。

調べた日はどれも 2026-12-08 です。ページは、実際に取って読んだものだけを出典にしました。

## 目次

1. [地点の一覧](#1-地点の一覧)
2. [本筋の観光地と小話の種](#2-本筋の観光地と小話の種)
3. [デートの行き先](#3-デートの行き先)
4. [ナイン・アーチ・ブリッジを列車が通る時間](#4-ナインアーチブリッジを列車が通る時間)
5. [写真](#5-写真)
6. [乗り物（三輪タクシー・徒歩・貸し自転車）](#6-乗り物三輪タクシー徒歩貸し自転車)
7. [ツアー（ホートン・プレインズ）](#7-ツアーホートンプレインズ)
8. [確かめられなかったこと](#8-確かめられなかったこと)
9. [決めたこと](#9-決めたこと)

## 1. 地点の一覧

入場料は外国人の大人の値です。「ゲーム」の列は city-spec.json に入れた値で、どれもゲーム用の推定（`hypothesis`）です。時刻は24時間制です。距離は宿の点からの直線の距離です。

| 地点ID | 名前 | 座標と点が指すもの | 開いている時間 | 入場料（1人／2人） | ゲーム（訪ね始め・いる時間） | 出典 |
| --- | --- | --- | --- | --- | --- | --- |
| `ella_hotel` | エラの宿（架空） | 6.8738, 81.0485。町の真ん中、エラ駅の南の大きな通りの辺り | — | — | — | Wikivoyage Ella（Sleep） |
| `ella_nine_arch_bridge` | ナイン・アーチ・ブリッジ | 6.8769540, 81.0614563。OSM node 6708885485 の見晴らし場所（橋の西のはしの上）。約1.5km | いつでも | 無料 | 9:00〜17:30・60分 | [Wikipedia](https://en.wikipedia.org/wiki/Nine_Arch_Bridge)、[Wikivoyage](https://en.wikivoyage.org/wiki/Ella)、[Ceylon Taxi](https://ceylontaxi.lk/ella-day-tours/) |
| `ella_little_adams_peak` | リトル・アダムズ・ピーク | 6.86505, 81.0630167。OSM node 1105822211 の頂上。約1.9km | いつでも | 無料 | 9:00〜17:00・60分 | Wikivoyage、[Wikipedia](https://en.wikipedia.org/wiki/Ella,_Sri_Lanka) |
| `ella_halpewatte` | ウバ・ハルペワッテ紅茶工場 | 6.8895645, 81.0347674。OSM node 5306203490（見学の入口の辺り）。約2.3km（Trawell は駅から5km） | ツアーは 8:00〜16:30（Trawell は 8:00〜16:00） | 工場ツアー 3,000／6,000 ルピー | 9:00〜15:30・60分 | [Halpé Tea のツアーのページ](https://www.halpetea.com/halpeteatour.html)、[Trawell](https://trawell.in/sri-lanka/ella/uva-halpewatte-tea-factory) |
| `ella_horton_plains` | ホートン・プレインズ国立公園（ツアーだけ） | 6.8017914, 80.8065843。OSM node 8666424739 の案内所（ファー・イン）。輪の道の始まり。崖ではない | 毎日 6:00〜18:00、券売り場 6:00〜16:00、輪の道は 14:00 まで | 25ドル＋税／23,900 ルピー（下の計算） | 9:00〜14:00・240分 | [Amazing Lanka](https://amazinglanka.com/wp/horton-plains-national-park/)、[Sri Lanka View](https://www.srilankaview.com/horton_plains.htm)、[Wikipedia](https://en.wikipedia.org/wiki/Horton_Plains_National_Park) |
| `ella_station` | エラ駅 | 6.8761470, 81.0474878。OSM node 9552182535 の駅 | — | 無料 | 決まりなし・30分 | Wikipedia（Ella）、Wikivoyage |
| `ella_ravana_falls` | ラーワナの滝 | 6.8408548, 81.0545278。OSM node 44280965 の滝。約3.7km | いつでも | 無料 | 9:00〜17:30・45分 | Wikivoyage、[Wikipedia](https://en.wikipedia.org/wiki/Ravana_Ella) |
| `ella_rock` | エラ・ロック | 6.8550355, 81.0523841。OSM node 4683720698 の頂上。約2.1km | いつでも | 930／1,860 ルピー（Wikivoyage） | 9:00〜14:00・90分 | Wikivoyage |
| `ella_demodara` | デモダラ駅のループ | 6.9029776, 81.0629151。OSM node 12628683312 の駅。約3.6km | — | 無料 | 決まりなし・45分 | [Wikipedia](https://en.wikipedia.org/wiki/Demodara_railway_station)、Wikivoyage |
| `ella_dowa` | ドーワ寺院 | 6.8562524, 81.0222394。OSM way 185848137 の寺。約3.5km | 見つからず | 見つからず（ゲームは0） | 9:00〜17:30・45分 | [Wikipedia](https://en.wikipedia.org/wiki/Dhowa_rock_temple) |
| `ella_ravana_cave` | ラーワナの洞窟 | 6.8643793, 81.0485407。OSM node 2714473160 の洞窟の入口。約1.0km | 見つからず | 見つからず（ゲームは0） | 9:00〜17:00・60分 | Wikipedia（Ravana Ella）、Wikivoyage |

点の位置のメモ：

- 宿の点は、Wikivoyage の町の点（6.8736, 81.0490）の近くです。駅まで約300mです。
- ナイン・アーチ・ブリッジとリトル・アダムズ・ピークは町の東、エラ・ロックとラーワナの洞窟とラーワナの滝は町の南、紅茶工場は北西、デモダラは北北東、ドーワ寺院は南西です。
- リトル・アダムズ・ピークとエラ・ロックの点は頂上です。歩く道の計算で出る時間は、坂の上りを入れていないので短くなります。ゲームでは、上りの遅れの分を「いる時間」に入れました。Wikivoyage は、エラ・ロックまで片道約2時間と書いています。
- ラーワナの滝の点は、Nominatim の最初の答え（ジップライン）ではなく、OSM の滝（waterfall）の点です。
- ラーワナの洞窟の点は、町の南のラーワナ・エラ寺（node 3399861826）の上の洞窟の入口です。OSM にはエラ・ロックの近く（6.8509, 81.0523）にも「Ravana's Cave」という寺の点（node 1743021603）がありますが、Commons の洞窟の写真の位置（6.864436, 81.048652）と、Wikivoyage の「Ancient Rawana Buddhist temple」の点（6.863972, 81.051389）が町の南の点に合うので、こちらにしました。

## 2. 本筋の観光地と小話の種

小話の種は、シナリオを書く人のための材料です。ゲームのデータではありません。「種類」は、事実（`fact`）・解釈（`interpretation`）・伝説（`legend`）の区別です。

### 2-1. ナイン・アーチ・ブリッジ（`ella_nine_arch_bridge`）

エラ駅とデモダラ駅の間の谷にかかる鉄道の高架橋です。1919年に完成し、「空の橋」とも呼ばれます。長さ約91m、高さ約24m、アーチは9つ（Wikipedia）。入るのは無料です（Wikivoyage、Ceylon Taxi）。

**種1：鉄が届かなかった橋**（種類：伝説（うわさ）と事実）

- 入口：橋は鉄の橋ではなく、石やブロックを積んだように見えます（写真の観察ポイント1）。
- 問い：山の中の大きな鉄道橋なのに、なぜ鉄の橋ではないのでしょう。
- 種明かし：工事のころ第一次世界大戦が始まり、橋の鋼鉄がイギリスの戦争の仕事に回されて工事が止まったので、地元の人たちが、レールとそれを留めるピンのほかは鉄を使わずに、石のレンガとセメントで造った――といううわさがあります（伝説）。資料で確かめられることとしては、アーチの支えにコンクリートのブロックを、表面に地元で作った砂とセメントのブロックを使ったと書かれています（事実）（Wikipedia）。
- 出典：[Wikipedia](https://en.wikipedia.org/wiki/Nine_Arch_Bridge)

**種2：造ったのは誰か**（種類：伝説と事実）

- 入口：橋のそばで、地元の人が「この橋は○○が造った」と話すかもしれません。
- 問い：この橋を造ったのは誰でしょう。
- 種明かし：言い伝えでは、地元の建築家 P. K. アプハーミが、イギリスの技師と相談して造ったとされます（伝説）。けれども、それを支える記録はありません。記録に残っているのは、鉄道建設部の技師ハロルド・カスバート・マーウッドが設計と工事の担当だったことです。山の上の鉄道全体の設計と工事の長は、スリランカ人の技師 D. J. ウィマラスレンドラでした（事実）（Wikipedia）。
- 出典：[Wikipedia](https://en.wikipedia.org/wiki/Nine_Arch_Bridge)
- メモ：ウィマラスレンドラは、デートの行き先「デモダラ駅のループ」の言い伝えにも出てきます（ターバンを巻き直す監督を見て、輪の線路を思いついた）。

**種3：9度の曲がり**（種類：事実）

- 入口：橋の上の線路は、まっすぐではなく大きく曲がっています（写真の観察ポイント2）。
- 種明かし：橋は、9度の急な曲がりと急な坂に合わせて設計されました。すべて地元の人の手で、イギリス人の監督のもとで造られ、けわしい地形と材料の運び込みに苦労しました（Wikipedia）。
- 出典：[Wikipedia](https://en.wikipedia.org/wiki/Nine_Arch_Bridge)

**種4：列車を待つ**（種類：事実）

- 入口：橋の上で、人々が何かを待っています。
- 種明かし：橋がいちばん絵になるのは、列車が渡るときです。列車の時間は日によって変わります（Ceylon Taxi）。10時〜13時の間に4本ほど通るとも書かれています（Wikivoyage）。詳しくは[4. 列車が通る時間](#4-ナインアーチブリッジを列車が通る時間)。
- 出典：[Wikivoyage](https://en.wikivoyage.org/wiki/Ella)、[Ceylon Taxi](https://ceylontaxi.lk/ella-day-tours/)

### 2-2. リトル・アダムズ・ピーク（`ella_little_adams_peak`）

町の南東にある、ピラミッドの形の高さ1,141mの山です（Wikipedia）。比べるとやさしい山歩きで、大きな道を20分歩いて小道に入り、茶畑を横切ってから最後の上りになります（Wikivoyage）。Ceylon Taxi は、歩いて約1.5時間と書いています。

**種1：小さなスリー・パーダ**（種類：事実）

- 入口：山の名前に「アダム」が入っています。
- 問い：エラの小さな山に、なぜ「アダムズ・ピーク」の名前がついたのでしょう。
- 種明かし：シンハラ語の名前は「プンチ・シュリー・パーダヤ（小さなスリー・パーダ）」で、スリランカの大きな聖なる山アダムズ・ピーク（スリー・パーダ）にちなんで名づけられました（Wikipedia）。大きなアダムズ・ピークは、世界遺産「スリランカの中央高地」のピーク・ウィルダネス保護区の中にあり、ホートン・プレインズ（ツアー）と同じ世界遺産です（Wikipedia の世界遺産の記事）。
- 出典：[Wikipedia（Ella）](https://en.wikipedia.org/wiki/Ella,_Sri_Lanka)、[Wikipedia（Central Highlands of Sri Lanka）](https://en.wikipedia.org/wiki/Central_Highlands_of_Sri_Lanka)

**種2：頂上から見えるもの**（種類：事実）

- 入口：頂上の尾根では、人が並んで景色を見ています（写真の観察ポイント1）。
- 問い：ここから何が見えるでしょう。
- 種明かし：エラ・ロックとラーワナの滝がよく見え、北の向こうにはニューバーグ紅茶農園が見えます（Wikivoyage）。山の切れ目「エラ・ギャップ」からは、南の平野を見わたせます（Wikipedia）。
- 出典：[Wikivoyage](https://en.wikivoyage.org/wiki/Ella)、[Wikipedia](https://en.wikipedia.org/wiki/Ella,_Sri_Lanka)

**種3：近道にならないジップライン**（種類：事実）

- 入口：上り口の近くに、ワイヤーでぶら下がって谷を渡るジップラインがあります。
- 種明かし：Wikivoyage は、お金を払えば乗れるけれど「時間の節約にはならない」と書いています。12月は雨が多く、雨の後は道がぬかるみ、茶畑や山道にヒルが出ることがあります（Wikivoyage）。
- 出典：[Wikivoyage](https://en.wikivoyage.org/wiki/Ella)

### 2-3. ウバ・ハルペワッテ紅茶工場（`ella_halpewatte`）

町の北西の丘にある、今も動いている紅茶工場です。工場ツアーは1人 3,000 ルピーで、案内つきの見学、紅茶の飲みくらべ、工場の紅茶の店と喫茶室が入ります（公式）。

**種1：葉っぱが紅茶になるまで**（種類：事実）

- 入口：工場の中は、機械の音と紅茶の香りでいっぱいです。
- 問い：摘んだばかりの緑の葉は、どうやって黒い紅茶になるのでしょう。
- 種明かし：見学では、摘みたての葉が紅茶になるまでの道のりを見せます（公式）。見学は40分〜1時間で、紅茶の種類と作り方の短い話から始まり、飲みくらべで終わります（Trawell）。
- 出典：[Halpé Tea のツアーのページ](https://www.halpetea.com/halpeteatour.html)、[Trawell](https://trawell.in/sri-lanka/ella/uva-halpewatte-tea-factory)

**種2：1971年からの家族の会社**（種類：事実）

- 入口：工場の紅茶には「Halpé」という名前がついています。
- 種明かし：公式のページは「1971年からの家族の会社」と書いています。旅行サイトの Trawell は、工場はイギリスの時代の1940年代までさかのぼり、年に150万kgの紅茶を作る、ウバ地方で大きな工場の一つだと書いています（Trawell の値で、ほかでは確かめていません）。
- 出典：[Halpé Tea](https://www.halpetea.com/)、[Trawell](https://trawell.in/sri-lanka/ella/uva-halpewatte-tea-factory)

**種3：キャンディの紅茶博物館とつなぐ**（種類：事実）

- 入口：一つ前の都市キャンディには、古い紅茶工場を使った博物館がありました。
- 種明かし：島のいちばんの作物は、1869年のさび病でコーヒーが枯れるまではコーヒーでした。1867年にジェームス・テイラーが茶の種をまき、ベランダで葉を手でもんだのが、島の紅茶の始まりです（セイロン紅茶博物館の公式の歴史）。エラのまわりの丘も、今は茶畑におおわれています（Wikipedia の Ella）。
- 出典：[セイロン紅茶博物館の歴史](https://www.ceylonteamuseum.com/history.html)、[Wikipedia](https://en.wikipedia.org/wiki/Ella,_Sri_Lanka)

### 2-4. ホートン・プレインズ国立公園（`ella_horton_plains`、ツアーだけ）

海抜2,100〜2,300mの草原と雲霧林の国立公園で、1988年に国立公園になりました（Wikipedia）。世界遺産「スリランカの中央高地」（2010年）の3つの場所の一つです（Wikipedia）。約9kmの輪の道で、ミニ・ワールズ・エンド、ワールズ・エンド、ベイカーの滝を巡ります。案内人なしで決まった道を歩ける、スリランカでただ一つの国立公園です（Amazing Lanka）。

**種1：総督の名前の高原**（種類：事実）

- 入口：「ホートン」はスリランカの言葉ではありません。
- 問い：この高原は、もとは何と呼ばれていたのでしょう。
- 種明かし：もとの名前は「マハ・エリヤ・テンナ（大きな開けた平原）」です。イギリス人が1834年にこの高原を「見つけ」、1831〜1837年のセイロン総督ロバート・ウィルモット・ホートンの名前をつけました（Wikipedia、Wikivoyage）。同じホートン総督は、1834年にキャンディのウダワッタケレの森に、妻のための道「レディー・ホートンの道」を造らせています（Wikipedia の Udawattakele）。
- 出典：[Wikipedia](https://en.wikipedia.org/wiki/Horton_Plains_National_Park)、[Wikivoyage](https://en.wikivoyage.org/wiki/Horton_Plains)、[Wikipedia（Udawattakele）](https://en.wikipedia.org/wiki/Udawattakele_Forest_Reserve)
- メモ：キャンディのデートの行き先（ウダワッタケレの森）とつながる話です。総督の在任の年は、Sri Lanka View は「1832〜1837年」と書いています。

**種2：世界の果ては朝か、昼か**（種類：解釈）

- 入口：ワールズ・エンドの崖は、高さ約870mです（Wikipedia）。晴れた日には、南へ81km先のインド洋が見えます（Wikipedia の World's End）。
- 問い：崖からの景色を見るなら、何時に行くのがよいでしょう。
- 種明かし：案内によって答えが違います。Ceylon Taxi は「朝のほうが晴れている」と言い、4時にエラを出ます。Sri Lanka View は「昼から霧がたまるので、できるだけ早く」と書きます。Amazing Lanka は、霧に包まれることが多く「昼前から昼過ぎ」がよいと書きます。霧のため、輪の道を歩けるのは 14:00 までです（Sri Lanka View）。ゲームのツアーは11時に着くので、霧が晴れるか、かかるかは、物語の材料になります。
- 出典：[Ceylon Taxi](https://ceylontaxi.lk/ella-day-tours/)、[Sri Lanka View](https://www.srilankaview.com/horton_plains.htm)、[Amazing Lanka](https://amazinglanka.com/wp/horton-plains-national-park/)、[Wikipedia（World's End）](https://en.wikipedia.org/wiki/World%27s_End,_Sri_Lanka)
- メモ：写真（ワールズ・エンドからの眺め）は、Commons の記録では1月の朝7時ごろに撮られたもので、斜面に雲がかかっています。

**種3：ポリ袋を持ちこめない理由**（種類：事実）

- 入口：公園の入口で、荷物を調べられます。
- 問い：何を持ちこんではいけないのでしょう。
- 種明かし：ポリ袋のごみを食べて、のどがつまって死んだサンバーシカがいたので、ポリ袋の持ちこみが禁じられています（Wikipedia）。Ceylon Taxi も「ビニール袋は持ちこめない」と書き、Amazing Lanka は、入口で酒やたばこ、ライターも預かると書いています。
- 出典：[Wikipedia](https://en.wikipedia.org/wiki/Horton_Plains_National_Park)、[Ceylon Taxi](https://ceylontaxi.lk/ella-day-tours/)、[Amazing Lanka](https://amazinglanka.com/wp/horton-plains-national-park/)

**種4：三つの川の源**（種類：事実）

- 入口：草原のあちこちに、小さな流れがあります。
- 種明かし：ホートン・プレインズは、スリランカの大きな川、マハウェリ川・ケラニ川・ワラウェ川の源です（Wikipedia）。マハウェリ川はスリランカでいちばん長い川で、キャンディのペラデニヤ植物園のそばを流れています（Wikipedia の Peradeniya）。
- 出典：[Wikipedia](https://en.wikipedia.org/wiki/Horton_Plains_National_Park)、[Wikipedia（Peradeniya）](https://en.wikipedia.org/wiki/Royal_Botanic_Gardens,_Peradeniya)

ほかに書けること：ベイカーの滝は、狩りで知られたサミュエル・ベイカーの名前です（Wikipedia）。輪の道の始まりの案内所は、近くの農園主トーマス・ファーが狩りのために建てた宿「ファー・イン」です（Sri Lanka View）。バランゴダ文化の石器が見つかっています（Wikivoyage）。

## 3. デートの行き先

| 地点ID | 何をする所か（ゲームの出来事） | 話に使えそうな事実 |
| --- | --- | --- |
| `ella_station` | 町の真ん中の小さな駅のホームで列車を待つ | 1918年7月に開いた本線の75番目の駅。ホームは一つ（Wikipedia）。町の名前「エラ」はシンハラ語で「滝」（Wikipedia）。コロンボからの列車は9〜10時間で景色がよく、予約席はすぐ売り切れる（Wikivoyage）。サイクロン「ディトワ」で、2026年2月の時点では、エラからの列車はナヌ・オヤまで（Wikivoyage）。 |
| `ella_ravana_falls` | エラ・ギャップの道のわきの滝を見上げる | 高さ約25mの幅の広い滝。雨の季節はしおれかけたビンロウの花のような形になると言われる（Wikipedia）。ラーワナ王がシーター姫を滝の奥の洞窟に隠したという言い伝え（Wikipedia、伝説）。道ばたでラングールの家族に会う（Wikivoyage）。 |
| `ella_rock` | 町の南の岩山に上って谷を見下ろす | 片道約2時間、最初の1.5kmは線路の上。ふもとの人がときどき道を消して新しい道を作り、迷った旅行者に案内を申し出る（Wikivoyage）。 |
| `ella_demodara` | デモダラ駅で、線路の輪と駅の下のトンネルを見る | 線路が約900mの輪を描き、駅の真下の320mのトンネルで自分の下をくぐる。茶園の監督がターバンを巻き直すのを見て、技師ウィマラスレンドラが思いついたという言い伝え（Wikipedia）。 |
| `ella_dowa` | 岩の寺で、彫りかけの大きな仏像を見る | 紀元前1世紀にワラガンバ王が建てたと信じられる2000年より古い寺。高さ約11mの彫りかけの仏像。堂の入口の守り神は、口に象と牛をくわえている（Wikipedia）。 |
| `ella_ravana_cave` | 石段を上ってラーワナの洞窟に入る | 海抜1,370mの崖のふもとの洞窟で、2万5000年前に人が住んだ跡（Wikipedia）。シーター姫が閉じこめられていたという言い伝え（Wikivoyage、伝説）。 |

候補の入れかえ：

- `ella_spice_garden`（エラ・スパイス・ガーデン）を外し、`ella_ravana_cave`（ラーワナの洞窟）を入れました。スパイス・ガーデンは OSM に点（node 3516426597、町の真ん中）はありますが、Wikimedia Commons に使える写真がなく、営業時間・値段・中身を書いた、読めるページも見つかりませんでした。ラーワナの洞窟は、Commons の写真（2023年）があり、Wikipedia に高さと2万5000年前の住まいの跡が書かれ、ラーワナの滝の言い伝えとつながります。
- もう一つの予備の `ella_kital_ella`（キタル・エラの滝）は使っていません（OSM の点 node 10567161220 はあります）。

## 4. ナイン・アーチ・ブリッジを列車が通る時間

シナリオを書く人向けのメモです。

- Wikivoyage（2024年8月の記事）：10時〜13時の間に、列車が4本ほど通る。時刻表を見て、列車が通るときに行くとよい。
- Ceylon Taxi：列車の時間は日によって変わるので、運転手がその日に確かめる。
- 時刻表そのもの（鉄道の公式のページ）は読めていません。Wikivoyage が案内する鉄道の公式のページは「リンク切れ」と書かれています。
- サイクロン「ディトワ」（2025年11〜12月）の後、2026年2月の時点では、バドゥッラとエラからの列車はナヌ・オヤまでしか走らない、と Wikivoyage は書いています。エラとバドゥッラの間（ナイン・アーチ・ブリッジとデモダラを通る所）は走っている書き方ですが、今の本数は確かめていません。

## 5. 写真

写真はどれも Wikimedia Commons のものです。作者と使う条件は、ファイルのページの元の文（wikitext）で確かめました。保存した写真は Read で目で見て確かめました。どれも Commons の 1920px 幅の縮小版を保存し、1600px 幅に縮めて WebP（品質80）にしました（1600px の縮小版は Wikimedia が断るため）。色は変えていません。

| ファイル | 元の写真 | 作者 | 使う条件 | 保存した大きさ | 写っているもの | 切り取り |
| --- | --- | --- | --- | --- | --- | --- |
| `ella_nine_arch_bridge.webp` | [Nine Arch Bridge, Demodara Ella.jpg](https://commons.wikimedia.org/wiki/File:Nine_Arch_Bridge,_Demodara_Ella.jpg)（2016年） | Dr.S.Rajivraja | CC BY-SA 4.0 | 1600×1067 | 曲がった橋とアーチ、橋の上の線路、下の畑と小屋 | なし |
| `ella_little_adams_peak.webp` | [Little Adam's Peak, Ella, Sri Lanka.jpg](https://commons.wikimedia.org/wiki/File:Little_Adam%27s_Peak,_Ella,_Sri_Lanka.jpg)（2018年） | Bcd4e6 | CC BY-SA 4.0 | 1600×1000 | 草の尾根と頂上の小さな人影、左の谷の家々 | 上の空を 240px（1920px 幅のとき）切り取った |
| `ella_halpewatte.webp` | [Ceylon Tee Sri Lanka (29446719583).jpg](https://commons.wikimedia.org/wiki/File:Ceylon_Tee_Sri_Lanka_(29446719583).jpg)（2016年） | dronepicr（Flickr） | CC BY 2.0 | 1600×1067 | **参考写真**。エラの近くの茶畑。工場は写っていない | なし |
| `ella_horton_plains.webp` | [World's End precipice.jpg](https://commons.wikimedia.org/wiki/File:World%27s_End_precipice.jpg)（2014年） | gωen（Flickr） | CC BY-SA 2.0 | 1600×1063 | ワールズ・エンドから見下ろした谷、斜面の雲、崖のふちの岩 | なし |
| `ella_station.webp` | [Ella railway station.jpg](https://commons.wikimedia.org/wiki/File:Ella_railway_station.jpg)（2014年） | Dan arndt | CC BY-SA 4.0 | 1600×1065 | ホームと駅名の札、線路、待つ人（中くらいの遠さ） | なし |
| `ella_ravana_falls.webp` | [Rawana Ella Falls (23343682506).jpg](https://commons.wikimedia.org/wiki/File:Rawana_Ella_Falls_(23343682506).jpg)（2015年） | Ankur Panchbudhe（Flickr） | CC BY 2.0 | 1600×900 | 岩の崖を何段にも落ちる滝 | なし |
| `ella_rock.webp` | [Ella Rock, Srilanka.jpg](https://commons.wikimedia.org/wiki/File:Ella_Rock,_Srilanka.jpg)（2017年） | Abishek Palraj | CC BY-SA 4.0 | 1600×1067 | 岩はだの見える岩山と谷の道 | なし |
| `ella_demodara.webp` | [Train approaches Demodara railway station.jpg](https://commons.wikimedia.org/wiki/File:Train_approaches_Demodara_railway_station.jpg)（2015年） | AntanO | CC BY-SA 4.0 | 1600×1067 | デモダラ駅の近くの鉄の橋を渡る列車 | なし |
| `ella_dowa.webp` | [Dowa Rajamaha Viharaya 2017-10-24 (20).jpg](https://commons.wikimedia.org/wiki/File:Dowa_Rajamaha_Viharaya_2017-10-24_(20).jpg)（2017年） | Z thomas | CC BY-SA 4.0 | 1600×1200 | 岩に彫られた仏像と、手前のジャックフルーツ | なし |
| `ella_ravana_cave.webp` | [Ravana Cave 2023-05-04.jpg](https://commons.wikimedia.org/wiki/File:Ravana_Cave_2023-05-04.jpg)（2023年） | Alexey Komarov | CC BY-SA 4.0 | 1600×1068 | 洞窟の中から見た入口と外の緑 | なし |

写真のメモ：

- ハルペワッテ紅茶工場の写真は Commons に見つかりませんでした（「Halpewatte」「Halpewatta」「Halpewaththa」の検索と、工場の点のまわり2kmの位置の検索で、0件か別の物）。そこで、Flickr の位置情報がエラの町の南西（6.8699, 81.0437）の茶畑の写真を「参考写真」として入れ、`captionJa` と `altJa` に工場の写真ではないと書きました。工場の建物の写真が要るなら、まとめる人が決めてください。候補にした「Tea Teefarm Ella Sri Lanka」（Dronepicr）は、別の会社（Finlays）の名前の札がある工場の写真だったので使いませんでした。
- ナイン・アーチ・ブリッジの青い列車の写真（A Train Crosses The Nine Arches Bridge、500px から）は、500px の印と撮影者の名前の文字が写真に入っていたので使いませんでした。
- A.Savin の写真（SL Ella asv2020-01 …）は、使う条件が FAL だけなので使いません。
- エラ駅の写真には、ホームで待つ人が中くらいの遠さで写っています。顔の大写しではありません。
- 観察ポイント（本筋の4か所）の枠は、保存した WebP に10%ごとの線を引いて見て決めました。紅茶工場は参考写真なので、観察ポイントは2つにし、どちらも「工場の茶畑ではない」と書きました。

## 6. 乗り物（三輪タクシー・徒歩・貸し自転車）

- 三輪タクシー：Wikivoyage は、三輪タクシーがたくさんあると書きます。ネットで頼める配車（Ceylon Taxi）も挙げています。Ceylon Taxi は、混む時期は三輪タクシーが足りないことがあると書いています。
- 徒歩：Wikivoyage は、町からナイン・アーチ・ブリッジまで歩いて45分、リトル・アダムズ・ピークの小道まで20分、エラ・ロックまで片道約2時間、と歩く時間を書いています。ナイン・アーチ・ブリッジとリトル・アダムズ・ピークは続けて歩けて、橋からピークまでさらに約5kmです。
- 貸し自転車：置きません（`rental: null`）。Wikivoyage は「いちばんよいのはスクーターを借りること。ほとんどのゲストハウスが貸している」と書き、貸し自転車の案内はありません。Wikipedia は、エラは海抜1,041mで、雲霧林と茶畑の丘に囲まれた町だと書きます。Ceylon Taxi は、エラのまわりの道は細く曲がりくねっていると書いています。「エラは自転車に向かない」とはっきり書いた資料は見つかりませんでした。

## 7. ツアー（ホートン・プレインズ）

ツアーID は `lk_ella_tour_horton_plains`、出来事は `lk_ella_main_horton_plains` です。

### 調べたこと

| 項目 | 値 | 出典 |
| --- | --- | --- |
| 外国人の入場料 | 大人1人25ドル、グループ料金は車1台10ドル、合計に18%の税。車の入場料は別に300ルピー（2022年に決まった値で2026年も同じ） | Amazing Lanka |
| 開いている時間 | 毎日 6:00〜18:00。券売り場（パッティポラとオヒヤの入口）は 6:00〜16:00。車は18:00までに出る | Amazing Lanka、Sri Lanka View |
| 輪の道 | 約9km（Amazing Lanka は9.4km）、3〜3.5時間。歩けるのは 6:00〜14:00 だけ（霧のため）。案内人は要らない | Sri Lanka View、Amazing Lanka |
| 道の始まり | ファー・イン（今の案内所）。入口の見張り所から600m平らな道を歩くと輪の道に出る | Sri Lanka View、Amazing Lanka |
| エラからの車 | Ceylon Taxi のツアーは8〜9時間・87km。4時に出て6時に門、13時ごろエラに戻る。車代はセダン 23,500 ルピー（入場券は別） | Ceylon Taxi |
| 車の時間のほかの値 | バンダーラウェラかヌワラエリヤから約1時間半（Amazing Lanka）。FOSSGIS の車の経路（OSM）は宿の点から案内所まで 48.3km・61分 | Amazing Lanka、FOSSGIS |

野生生物保護局（Department of Wildlife Conservation）の公式のページでは、料金の表を見つけられませんでした（エコツーリズムのページは「工事中」でした）。

### 2人分の入場料の計算

（25ドル×2人＋グループ料金10ドル）×1.18（税）＝70.80ドル。70.80ドル×333ルピー＝23,576 ルピー。車の入場料 300 ルピーを足して 23,876 ルピー。100ルピー単位に切り上げて **23,900 ルピー**（`admissionCost`）。

### ゲームのツアーの組み立て

| 手順 | 時間 | 中身 |
| --- | --- | --- |
| `out`（車） | 9:00〜11:00（120分） | 宿から案内所へ |
| `visit`（出来事） | 11:00〜15:00（240分） | 券を買い、輪の道を歩いてワールズ・エンドとベイカーの滝を巡る |
| `back`（車） | 15:00〜17:00（120分） | 案内所から宿へ |

- 本当の日帰りツアーは、朝の晴れ間をねらって4時に出ます（Ceylon Taxi）。ゲームのツアーは9:00に始まる決まりなので、その中で組みました。
- 片道120分：Ceylon Taxi の「4時に出て6時に門」に合わせました。Amazing Lanka の「バンダーラウェラから約1時間半」に、エラからバンダーラウェラまでの分を足しても近い値です。FOSSGIS の61分は、山の細い道を考えると短すぎると考えました。
- 11:00 に着けば、券売り場（16:00まで）にも、輪の道に入れる時刻（14:00まで）にも間に合います。`openingWindows` は 9:00〜14:00 にしました（輪の道に入れる時刻まで。240分歩いても、車が出る18:00より前に終わる）。
- 240分：輪の道3〜3.5時間に、券を買う時間と入口から600mの道、案内所を見る時間を足しました。
- 宿に戻るのは17:00で、夕方の予定も入れられます。
- 霧：Amazing Lanka は「昼前から昼過ぎ」がよいと書き、Sri Lanka View と Ceylon Taxi は朝がよいと書いています。11時から歩くゲームのツアーでは、霧の出る日も晴れる日もありえます。

### 申し込み方（offers）

| ID | 売り手 | 値段（2人分） | 計算 |
| --- | --- | --- | --- |
| `web` | 配車サイト | 47,400 ルピー | Ceylon Taxi のセダン 23,500 ルピー＋入場料 23,900 ルピー |
| `hotel_desk` | ホテルのフロント（`ella_hotel`） | 50,000 ルピー | 47,400 ルピーに約5%を足し、1,000ルピー単位に切り上げ（ゲームの推定。宿のツアーの値段のページは見つからなかった） |

## 8. 確かめられなかったこと

- 野生生物保護局（Department of Wildlife Conservation、`https://www.dwc.gov.lk/`）の料金の表は見つかりませんでした。エコツーリズムのページ（`?page_id=814`）は「工事中」でした。料金の官報（`https://www.documents.gov.lk/view/extra-gazettes/2022/8/2292-11_E.pdf`）は、2回とも取れませんでした（応答なし、2026-12-08）。料金は Amazing Lanka の値です。
- ホートン・プレインズの料金やツアーのほかのページは読めませんでした：Lakpura（3ページ、403）、Expedia（2ページ、429）、Pelago（429）、Thrillophilia のツアー（410）。どれも 2026-12-08。
- ハルペワッテ紅茶工場：byfood のページは 403、Lonely Planet のページは別の一般のページへ飛ばされ、読めませんでした（2026-12-08）。工場の写真は Commons に見つかりませんでした。年に150万kg・1940年代という値は Trawell だけの値です。
- ナイン・アーチ・ブリッジの列車の時刻表（鉄道の公式）は読めていません。2026年12月の今の本数も確かめていません。
- ドーワ寺院とラーワナの洞窟の、開いている時間と入場料は見つかりませんでした。ゲームはどちらも入場料0、明るいうちに訪ね始める時間にしました。
- エラ・ロックの 930 ルピーは Wikivoyage の値（2024年8月の記事）で、何の料金か（道の通行料など）は書かれていません。
- Wikipedia の「Ella Rock」「Little Adam's Peak」「Ella Gap」「Badulla railway line」の記事はありませんでした（404、2026-12-08）。ドーワ寺院の記事は「Dhowa rock temple」の名前で読みました。
- Sri Lanka Tourism のページ（`https://www.srilanka.travel/ella`）は、取ると中身のない画面（スクリプトだけ）で、読めませんでした（2026-12-08）。
- ホートン総督の在任の年は、Wikipedia と Wikivoyage は1831〜1837年、Sri Lanka View は1832〜1837年と書いています。デモダラ駅の開業は、Wikipedia の記事の中で「1921年3月21日」と「1923年」が混ざっています（データには入れていません）。

## 9. 決めたこと

- デートの行き先：エラ駅、ラーワナの滝、エラ・ロック、デモダラ駅のループ、ドーワ寺院、ラーワナの洞窟の6つ。スパイス・ガーデンをラーワナの洞窟に入れかえました（理由は[3.](#3-デートの行き先)）。
- ハルペワッテ紅茶工場の写真は、エラの近くの茶畑の参考写真にしました。
- ホートン・プレインズの点は、崖ではなく、輪の道の始まりのファー・インの案内所にしました（ツアーの車が着く所）。
- ホートン・プレインズの入場料は、2人分にグループ料金と税と車の入場料を入れた 23,900 ルピーにしました。ツアーの値段にも同じ値が入っています。
- 山（リトル・アダムズ・ピーク、エラ・ロック）の点は頂上にし、上りの遅れを「いる時間」に入れました。エラ・ロックは片道約2時間なので、訪ね始めを14:00までにしました。
- 道ばたの滝・橋・寺も、明るいうちに見る所として 9:00〜17:30 ごろまでに訪ね始めるとしました。駅は時間の決まりを置きませんでした。
- 宿の点：町の真ん中、駅の南の大きな通りの辺り。
