# カイロ・ギザの観光地の調査（2026-11-29）

エジプト編（旅行編ID `egypt`）の都市 `cairo`（カイロ・ギザ）の、主要8・サブ10の観光地の調べものです。[エジプト編の計画](../../PLAN.md)の一覧に沿っています。研究資料であり、`content/` の登録やシナリオではありません。

- 主要8の小話（各4〜6本）と観察ポイント：[main.md](main.md)
- サブ10の小話（各2本）：[sub.md](sub.md)
- この README：地点の一覧（ID案・座標）、営業時間と入場料、デートに向く場所、都市フィナーレの筋の案、確かめられなかったこと。

## 調べ方と読み方の注意

- 確認日はすべて 2026-11-29。出典は自分で開いたページだけを書いた（開けなかったページは「確かめられなかったこと」に書いた）。
- Wikipedia（英語版）は、`https://en.wikipedia.org/wiki/<記事名>?action=raw` で記事の元の文（ウィキテキスト）を取って読んだ。**Wikipedia は二次・三次の資料で、記事が引く原典（al-Maqrizi、Petrie、Behrens-Abouseif など）は開いていない**。出典の `claimJa` に「記事によれば」とあるのはそのため。公開の前に、台詞に使う事実は原典か公的資料で確かめ直すのがよい。
- エジプト観光・考古省（Ministry of Tourism and Antiquities、以下 MoTA）の情報は3か所から読んだ。
  - `egymonuments.gov.eg`（MoTA の遺跡・博物館の案内。ページごとに開館時間・券の値）
  - `egymonuments.com`（「The official e-Ticketing platform」と名乗る MoTA の電子チケットの窓口。ページの下に「Copyright of Ministry of Tourism & Antiquities」）
  - `mota.gov.eg` の券の値段表 PDF「Ticket prices for visiting Archaeological sites and Museums」（ファイル名 ticket-english-5-11-2024-1.pdf。2024-11-05 版と読める。2026年の版は検索で見つからなかった）
- WebFetch（ページを要約して返す道具）で読んだものはそう書いた。引用はその結果に出た文のとおり。
- `claimType` は `documented_fact`（記録・発掘で確かめられたこと）、`interpretation`（学者や資料の解釈）、`legend`（言い伝え・俗説）、`hypothesis`（この調査で作ったゲーム用のつなぎ・推定）。

## 地点の一覧（ID案・座標）

座標は Wikipedia の記事の `coord`（API の `prop=coordinates` と記事の元の文で確認）。訪問者の入口の座標ではない（落とし穴集のとおり、入口は別に確かめる）。

| 区分 | 日本語名 | 英語名 | 地点ID案 | 緯度, 経度 | 座標の出典 |
| --- | --- | --- | --- | --- | --- |
| 主要 | ギザの三大ピラミッド | Giza Pyramids (Giza pyramid complex) | `cairo_giza_pyramids` | 29.97611, 31.13278 | Wikipedia「Giza pyramid complex」 |
| 主要 | 大スフィンクス（夢の碑文） | Great Sphinx of Giza (Dream Stele) | `cairo_great_sphinx` | 29.97526, 31.13758 | Wikipedia「Great Sphinx of Giza」（「Dream Stele」は 29.97528, 31.13778） |
| 主要 | 大エジプト博物館 | Grand Egyptian Museum (GEM) | `cairo_gem` | 29.9950, 31.1193 | Wikipedia「Grand Egyptian Museum」 |
| 主要 | サッカラ（ジェセル王の階段ピラミッド） | Saqqara (Step Pyramid of Djoser) | `cairo_saqqara` | 29.8711, 31.2167 | Wikipedia「Pyramid of Djoser」（「Saqqara」は 29.87111, 31.21639） |
| 主要 | シタデルとムハンマド・アリー・モスク | Cairo Citadel & Mosque of Muhammad Ali | `cairo_citadel` | 30.02861, 31.25972（モスク） | Wikipedia「Muhammad Ali Mosque」（「Cairo Citadel」は 30.02944, 31.26139） |
| 主要 | イスラーム地区（スルタン・ハサン・モスク、アズハル・モスク） | Islamic Cairo (Sultan Hasan Mosque, Al-Azhar Mosque) | `cairo_islamic_cairo` | 30.0319, 31.2567（スルタン・ハサン）／30.04571, 31.26268（アズハル） | Wikipedia「Mosque-Madrasa of Sultan Hasan」「Al-Azhar Mosque」 |
| 主要 | ハーン・ハリーリ | Khan el-Khalili | `cairo_khan_el_khalili` | 30.0475, 31.26222 | Wikipedia「Khan el-Khalili」（「El-Fishawy Café」は 30.0475, 31.2623） |
| 主要 | オールド・カイロのコプト地区（吊り下げ教会） | Coptic Cairo (Hanging Church) | `cairo_coptic_cairo` | 30.0054, 31.2301（吊り下げ教会） | Wikipedia「Hanging Church」（「Coptic Cairo」は 30.00628, 31.23178、「Ben Ezra Synagogue」は 30.00581, 31.23097） |
| サブ | ナイルのファルーカ | Felucca on the Nile | `cairo_nile_felucca` | 未確認（乗り場は複数。決まった地点がない） | — |
| サブ | アズハル公園の夕暮れ | Al-Azhar Park | `cairo_azhar_park` | 30.04052, 31.26463 | Wikipedia「Al-Azhar Park」 |
| サブ | カイロタワー | Cairo Tower | `cairo_tower` | 30.04583, 31.22444 | Wikipedia「Cairo Tower」 |
| サブ | ムイッズ通り | Al-Muizz Street | `cairo_muizz_street` | 30.04667, 31.26 | Wikipedia「Al-Mu'izz Street」 |
| サブ | イブン・トゥールーン・モスク | Mosque of Ibn Tulun | `cairo_ibn_tulun` | 30.02889, 31.24944 | Wikipedia「Mosque of Ibn Tulun」（隣の「Gayer-Anderson Museum」は 30.0284, 31.2507） |
| サブ | タハリールのエジプト考古学博物館 | Egyptian Museum (Tahrir) | `cairo_egyptian_museum` | 30.04778, 31.23333 | Wikipedia「Egyptian Museum」 |
| サブ | 国立エジプト文明博物館（王のミイラ） | National Museum of Egyptian Civilization (NMEC) | `cairo_nmec` | 未確認（Wikipedia の記事に座標がない） | — |
| サブ | ピラミッドの音と光のショー | Pyramids Sound and Light Show | `cairo_sound_and_light` | 未確認（会場はスフィンクスの前。公式サイトの住所は「Abu Alhol Square - Nazlet El-Semman-Giza」） | soundandlight.show |
| サブ | ダハシュールの屈折ピラミッド | Bent Pyramid, Dahshur | `cairo_dahshur` | 29.79028, 31.20917 | Wikipedia「Bent Pyramid」（「Red Pyramid」は 29.80833, 31.20583） |
| サブ | メンフィス | Memphis (Mit Rahina) | `cairo_memphis` | 29.84944, 31.255 | Wikipedia「Memphis, Egypt」 |

## 営業時間・休み・外国人の入場料

「外国人」は券の区分の「Foreigner」「Other Nationality」の大人。学生料金は別にある（大人の半額のことが多い）。休みの曜日は、MoTA の案内のページがどこも7曜日すべての開館時間を書いており、**定休日の記載は見つからなかった**（「休みがない」とは断定しない）。ラマダン中は時間が短くなる（egymonuments.com）。

| 地点ID案 | 外国人大人1人（EGP） | 2人分 | 時間 | 主な出典と注意 |
| --- | --- | --- | --- | --- |
| `cairo_giza_pyramids` | 700（ギザ台地の入場） | 1,400 | egymonuments.gov.eg「08:00 AM To 04:00 PM」（毎日）。egymonuments.com「from 07:00 am Last Entry 04:00 pm」 | 台地の券は三大ピラミッドの中・メルエスアンフ3世墓・労働者の墓を含まない（egymonuments.gov.eg）。**クフ王のピラミッドの中は別に 1,000**（2人 2,000。egymonuments.gov.eg「The Great Pyramid」）。カフラー王・メンカウラー王のピラミッドの中は各 280（mota.gov.eg 2024-11 の表。2026年の値は未確認）。開く時刻が 7:00 と 8:00 で食い違う |
| `cairo_great_sphinx` | 0（ギザ台地の券で見る） | 0 | ギザ台地と同じ | egymonuments.gov.eg「The Great Sphinx」の券の欄は「Private visits only plus site opening fees」。足もとまで近づくのは特別な見学で、ふつうは台地の券で河岸神殿の脇から見る、という意味と読めるが、どこまで入れるかは未確認 |
| `cairo_gem` | 1,830（2026-11-01 から） | 3,660 | 日・月・火・木・金：展示 9:00–18:00（施設 8:30–19:00）。土・水：展示 9:00–21:00（施設 8:30–22:00）。最終入場は展示が閉まる1時間前 | 値段は Egyptian Streets（2026-10-27）「adult tickets will cost EGP 1,830」、それまでは 1,570。時間は公式の券の窓口 tickets.gem.eg（WebFetch の要約で読んだ。値段はページに出なかった） |
| `cairo_saqqara` | 600（サッカラ地区） | 1,200 | 毎日 08:00–16:00（egymonuments.gov.eg） | 階段ピラミッドの中は別に 280、セラペウムは別に 340（egymonuments.gov.eg）。全部入りの券は egymonuments.gov.eg が 1,400、mota.gov.eg 2024-11 の表は「Ticket for all Saqqara Tombs」1,000 と食い違う |
| `cairo_citadel` | 550 | 1,100 | egymonuments.com：夏 9:00、冬 8:00 から、最終入場 16:00 | ムハンマド・アリー・モスクは城塞の中。城塞の券で入れることは、公式の文で確かめていない（未確認） |
| `cairo_islamic_cairo` | 220（スルタン・ハサンとリファーイー） | 440 | egymonuments.com：9:00 から、最終入場 16:00 | mota.gov.eg 2024-11 の表「Madrasa of Sultan Hassan & Al-Rifa'i Mosque」220。**アズハル・モスクは MoTA の表に載っていない**。入場料なしとする案内が多いが、公式で未確認（ゲーム用の仮：0） |
| `cairo_khan_el_khalili` | 0（市場の通り） | 0 | 未確認 | 市場そのものに券はない。店の時間は店ごと。フィシャウィ・カフェは「open 24 hours a day, 7 days a week」（Wikipedia「El-Fishawy Café」。店の公式は未確認）。お茶の値段は未確認（ゲーム用の仮：2人で 150） |
| `cairo_coptic_cairo` | 0（吊り下げ教会・ベン・エズラ・シナゴーグ） | 0 | 吊り下げ教会・ベン・エズラ：毎日 09:00–16:00（egymonuments.gov.eg） | mota.gov.eg 2024-11 の表で吊り下げ教会・アブ・セルガ教会・ベン・エズラは値段の欄が「-」。コプト博物館は別に 280（egymonuments.com） |
| `cairo_nile_felucca` | 未確認 | 未確認 | 未確認 | 決まった運営者・値段がない（船ごとの交渉）。ゲーム用の仮：1隻1時間 2人で 500 |
| `cairo_azhar_park` | 未確認 | 未確認 | 未確認（検索の要約では 9:00–22:00 前後が多いが、開いて確かめた資料はない） | 公式サイト azharpark.com は画面を作る仕組み（JavaScript）だけで、値段が読めなかった。ゲーム用の仮：1人 100、2人 200 |
| `cairo_tower` | 未確認 | 未確認 | 未確認 | cairotower.net は中身が読めなかった。検索の要約では 200〜350 と食い違う。ゲーム用の仮：1人 350、2人 700 |
| `cairo_muizz_street` | 220（通りの建物の共通券） | 440 | egymonuments.com：9:00 から、最終入場 16:00 | 通りを歩くのは無料。券は通り沿いの建物に入るためのもの（mota.gov.eg 2024-11 の表「Al-Mu'izz Street」220。別にバイト・スハイミー 220 など） |
| `cairo_ibn_tulun` | 0 | 0 | 09:00–17:00（mota.gov.eg 2024-11 の表） | 表の値段の欄が「-」。隣のガイヤー・アンダーソン博物館は 100（2人 200）、毎日 09:00–17:00、券の窓口は 16:00 まで（egymonuments.gov.eg） |
| `cairo_egyptian_museum` | 550 | 1,100 | 毎日 09:00–17:00、券の窓口は 16:00 まで（egymonuments.gov.eg） | 音声案内は外国人 75 |
| `cairo_nmec` | 550 | 1,100 | 土〜木：9:00 から、最終入場 16:00。金：9:00〜最終入場 16:00 と、18:00〜最終入場 20:00（egymonuments.com/nmec） | mota.gov.eg 2024-11 の表は 500。2027-04 から上がるという報道（Ahram Online）は検索の見出しで見ただけで、開いていない |
| `cairo_sound_and_light` | 公式は米ドル：大人 $20、VIP $26、6〜12歳 $11 | $40 | 未確認（公式サイトに時刻表のページがあるが、日ごとの時刻は読めなかった） | 運営は Misr Company for Sound, Light and Tourism Development（soundandlight.show）。ゲーム用の仮：Egyptian Streets の「EGP 1,830 (approximately USD 32.50)」から1ドル約56ポンドとして、大人1人 1,120、2人 2,240（仮） |
| `cairo_dahshur` | 200 | 400 | 毎日 08:00–17:00（egymonuments.gov.eg） | egymonuments.com は「Last Entry 04:00 pm」。屈折ピラミッドの中に入る券の別の値は見つからなかった |
| `cairo_memphis` | 200（ミト・ラヒーナ） | 400 | egymonuments.com：8:00 から、最終入場 16:00 | — |

主要8を1回ずつ回った場合の外国人2人の入場料（仮の値を除き、クフ王のピラミッドの中を除く）：ギザ 1,400 ＋ GEM 3,660 ＋ サッカラ 1,200 ＋ シタデル 1,100 ＋ スルタン・ハサン 440 ＝ **7,800 EGP**（スフィンクス・ハーン・ハリーリ・コプト地区は 0）。クフ王のピラミッドの中を足すと 9,800。

## デートに向く場所

○は向く、△は条件しだい。その場所ならではの体験は、確かめた事実に寄せて書いた。未確認のものはそう書いた。

| 地点 | 向き | その場所ならではの体験 |
| --- | --- | --- |
| ナイルのファルーカ | ○ | 夕暮れの帆走。風は北から南へ、流れは南から北へ吹く・流れる川で、帆を上げれば上流へ、帆を下ろせば流れで下流へ戻る（フィッツウィリアム博物館の資料）。「行きは風、帰りは川」を二人で体験できる |
| アズハル公園の夕暮れ | ○ | 何百年もがれきを捨てた丘を公園にした場所。丘の上から城塞とモスクの尖塔の並びを見る夕暮れ。公園の西の端にアイユーブ朝の城壁 |
| ハーン・ハリーリ | ○ | フィシャウィ・カフェ（1797年開店と記事にある、24時間開く店）で一服（紅茶・ミントティーなど品書きは未確認）。マフフーズが通った店。香水瓶・香油の店は一般的な案内では有名だが、この調査では出典を開いていない（未確認） |
| カイロタワー | ○ | ハスの花を模した塔の上の展望台と、回る食堂からの夜景。「ナセルが賄賂を突き返して建てた」という話（伝えられる話）をヒロインが茶化す場面 |
| ピラミッドの音と光のショー | ○ | 夜のピラミッドとスフィンクス。スフィンクスが語り手になる（公式サイト「the pharaonic history is being re-told by the sphinx」）。10言語から選べる |
| イブン・トゥールーン／ガイヤー・アンダーソン博物館 | ○ | 螺旋のミナレットに上る。隣の家の中庭の井戸には「恋人がのぞくと自分の顔でなく恋しい人の顔が映る」という言い伝え（Gayer-Anderson が集めた家の伝説） |
| ギザの三大ピラミッド | △ | 昼は暑く人も多い。夕方の閉場前、または音と光のショーと組む |
| 吊り下げ教会・コプト地区 | △ | 祈りの場なので、二人の会話は静かに。聖家族の逃避の言い伝えをたどる散歩 |
| ムイッズ通り | ○ | 夜の照明（通りの建物は夜の灯りを新しくした。Wikipedia）。マフフーズの『カイロ三部作』の題になった通りの名を探す散歩 |
| 大エジプト博物館 | ○ | 窓からピラミッドが見える大階段。土・水は 21:00 まで開く（tickets.gem.eg）ので、夜の博物館デートにできる |

## 都市フィナーレ（ギザのピラミッド）の5問の筋の案

フィナーレの主舞台はギザのピラミッド。ほかの観光地で拾った知識で答えられる5問にする案。どれも「伝説と事実の見分け」「人の選択」に寄せた。

### 案A：ピラミッドの石はどこへ行ったか

ピラミッドを「動かない物」ではなく「石が出入りした場所」として見直す筋。

1. ピラミッドの白い化粧石はどこから運ばれたか → トゥーラの石切り場から船で（メレルの日誌。**タハリールのエジプト考古学博物館**）。
2. 夢の碑文の石板は、もとは何だったか → カフラー王の葬祭殿の入口のまぐさ石の再利用（**スフィンクス**）。
3. はがされた化粧石はどこへ行ったと言われるか → 1356年、スルタン・ハサンがカイロの建物に使うため運んだと伝えられる（Petrie を引く Wikipedia。**イスラーム地区**のスルタン・ハサン・モスクは 1356年に起工）。言い伝えの強さで出す。
4. メンフィスの神殿の石は何になったか → フスタートとカイロの土台（**メンフィス**）。
5. 石を運んだ人は奴隷だったか → 墓とパンとビールの壺、「クフ王の友」の落書き。奴隷説はヘロドトスと映画が広めた俗説（**ギザの労働者の墓**の話。ピラミッドそのもの）。

### 案B：旅に出た王たち

カイロの名物は、みな「動いてきた」物だという筋。ルクソールとの行き来にもつながる。

1. GEM の大広間のラムセス2世の像は、どこから来たか → メンフィス（ミト・ラヒーナ）で6つに割れて見つかり、1955年にラムセス広場、2006年に移されて 2018年に GEM へ（**GEM**・**メンフィス**）。
2. ラムセス2世のミイラはパリへ行ったとき、旅券を持っていたか → 「旅券を出した」は誤りという記事の記述（**国立エジプト文明博物館**）。
3. 王のミイラ22体は、2021年にどう移ったか → 「ファラオの黄金のパレード」で、窒素を入れた容器で、統治の順に（**国立エジプト文明博物館**）。
4. シタデルの時計はどこから来たか → フランス王ルイ・フィリップが、ルクソール神殿のオベリスク（今はパリのコンコルド広場）との交換で贈った（**シタデル**。ルクソール編とつながる）。
5. クフ王の船はどう GEM へ来たか → 1954年に分解された姿で見つかり、1,224の部品から組み直された船が 2021年に移された（**GEM**）。

### 案C：ナポレオンが残した噂（伝説と事実の見分け）

クイズの相手が「よく知られた話」を言い、それが伝説か事実かを見分ける筋。レイトン式の3択と相性がよい。

1. スフィンクスの鼻はナポレオンの砲弾で欠けた？ → 違う。1737年のノルデンの絵ですでに欠け、15世紀のマクリーズィーは1378年の偶像破壊を書く（**スフィンクス**）。
2. 「ピラミッドの戦い」はピラミッドの前で戦われた？ → 戦場はエンババ村の近く。ナポレオンが遠くのピラミッドから名付けた（**ギザ**）。
3. ナポレオンはアズハルの学者を味方にできた？ → 9人の学者の評議会を作ったが、1798年10月にアズハルから反乱が起き、城塞から砲撃した（**アズハル・モスク**）。
4. マムルークの虐殺で、馬ごと城壁から跳んで助かった者がいた？ → 言い伝え。別の話では門の外で待っていて逃げた（**シタデル**）。
5. ピラミッドの上から「四十世紀が見つめている」と言ったのは誰？ → ナポレオンの日々の命令（Order of the Day）の言葉として伝わる（**ギザ**）。

## 確かめられなかったこと

### 開けなかった・読めなかった資料（2026-11-29）

- egymonuments.gov.eg「/en/monuments/giza-plateau」は WebFetch で 503。curl では別の住所（`/en/archaeological-sites/giza-plateau`）で開けた。一覧のページ（`/en/monuments` など）は中身を JavaScript で作るため、地点の一覧は読めなかった。ムハンマド・アリー・モスク、シタデル、アズハル、スルタン・ハサン、イブン・トゥールーン、GEM、NMEC の egymonuments.gov.eg のページは、住所を推して試したが見つからなかった（404）。
- gem.eg（GEM の公式）：403。tickets.gem.eg は WebFetch の要約でだけ読み、値段は出なかった。
- whc.unesco.org（世界遺産「Memphis and its Necropolis」）：403。
- Egypt Today の GEM の値上げの記事、Egypt Independent のクフ王のピラミッドの値段の記事：403 と、自動の確認の画面（Cloudflare）で読めなかった。
- phys.org・CBC・CS Monitor の労働者の墓の記事：403 か確認の画面。AP の記事は HeraldNet の転載で読んだ。
- Harvard の Giza の PDF（Hawass「The Pyramid Builders」）：gizamedia.rc.fas.harvard.edu がこの環境の通信の許可にない（名前を引けない）。
- ケンブリッジ大学図書館のゲニザのページ：301 で別の住所へ移っており、追わなかった。
- azharpark.com、cairotower.net：開けたが、値段・時間の文が読めなかった（JavaScript で作るページ）。
- 原典は、どの話も開いていない（al-Maqrizi、Ibn Qadi Shuhba、Petrie 1883、Behrens-Abouseif 1989、Gayer-Anderson『Legends of the House of the Cretan Woman』、Ibn Duqmaq、Miles Copeland など）。いずれも Wikipedia が引くのを読んだだけ。

### 値と事実で未確認・食い違うもの

- 2026年の MoTA の値段表 PDF は見つからなかった（mota.gov.eg の最新に見えるのは 2024-11-05 版）。egymonuments.com・egymonuments.gov.eg の値は 2026-11-29 に開いた時点の表示。
- クフ王のピラミッドの中：egymonuments.gov.eg は 1,000。検索の要約では 1,500 とする案内もあるが、開いた資料では確かめていない。
- ギザ台地の開く時刻：7:00（egymonuments.com、mota.gov.eg 2024-11）と 8:00（egymonuments.gov.eg）で食い違う。
- サッカラの全部入りの券：1,400（egymonuments.gov.eg）と 1,000（mota.gov.eg 2024-11）。
- NMEC：550（egymonuments.com）と 500（mota.gov.eg 2024-11）。
- 定休日：どの公式のページにも書かれていない。「休みなし」とは断定しない。金曜の礼拝の時間にモスクの見学が止まるかどうかは未確認。
- アズハル・モスク、ハーン・ハリーリ、アズハル公園、カイロタワー、ファルーカ、音と光のショー（ポンドでの値）の値段と時間。
- スフィンクスの「Private visits only」がどこまでの立ち入りを指すか。
- ムハンマド・アリー・モスクが城塞の券に含まれるかを書いた公式の文。
- NMEC の座標。ファルーカの乗り場の座標。
- メレルの日誌の今の展示場所：Wikipedia は「Parts of the papyri are exhibited at the Egyptian Museum in Cairo」。GEM へ移ったかは未確認。
- 吊り下げ教会のいちばん古いイコン：MoTA は「The oldest dates to the fifteenth century AD」、Wikipedia は「the oldest of which dates back to the 8th century」で食い違う。説教壇の柱の数も、MoTA「ten columns」、Wikipedia「15 Islamic columns」で食い違う（数を台詞に使わない）。
- ゲニザ文書がヨーロッパ人に見つかった年：MoTA は「discovered by Europeans in 1888」、Wikipedia はシェクターの1896年の調査を中心に書く（それより前に入った人もいると書く）。
- フィシャウィ・カフェの開店の年：Wikipedia は 1797。ほかの年を言う案内があるかは探していない。マフフーズが通ったことは Wikipedia の短い記事だけで、マフフーズの記事には書かれていない。
- ハーン・ハリーリの香水の店、ミントティーの値段。
- カイロタワーの建設費が CIA の金だったという話は、Wikipedia が「Adel Shaheen が出した文書によれば」と書く話で、伝えられる話（`legend`）として扱う。
- 『007 私を愛したスパイ』は、Wikipedia によればガイヤー・アンダーソン博物館で一部を撮った。イブン・トゥールーン・モスクの中でも撮ったかは確かめていない。
- フィナーレ案Aの3（スルタン・ハサンが化粧石を運んだ）は、Wikipedia が Petrie を引いて「said to have been carted away」と書く伝えで、スルタン・ハサン・モスクに使われたとまでは書いていない。モスクの石がピラミッドの石だと言い切らない。
- アズハル公園とファーティマ朝の骨の話（[sub.md](sub.md) のアズハル公園の2本目）は、この調査で二つの記事をつないだ推定（`hypothesis`）。骨が捨てられた「町の東のごみの丘」がアズハル公園の丘だと書いた資料は見ていない。
