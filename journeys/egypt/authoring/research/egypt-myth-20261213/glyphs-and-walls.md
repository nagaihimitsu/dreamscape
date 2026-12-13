# エジプト編：ヒエログリフの読み方と、ゲームの場所の壁の絵の調べ（2026-12-13）

旅人が指さして「これはね」と話せて、クイズにもなる話を集めた。テーマは2つ。ヒエログリフの読み方と、ゲームで行く場所の壁画・浮き彫り・展示物。並びは面白い順（G01がいちばん面白い）。最後に、観光地から話題を引く表を付けた。

出典の `checkedAt` はすべて 2026-12-13。読み方の注意：

- **河江肖剰さんの YouTube**（「河江肖剰の古代エジプト」）は、この環境から字幕も本文も読めなかった。動画の題からは話題だけを拾った。中身は、河江さんが書いた文（ナショナル ジオグラフィック日本版の連載「河江肖剰 新たなピラミッド像を追って」の第9回・第13回）、英語版ナショナル ジオグラフィックの旅の記事に載った河江さんの言葉、博物館・観光考古省・大学の頁で確かめた。動画の中身は根拠にしていない。
- **原文で読んだ頁**：curl で取った頁の本文と、pdftotext で読んだPDF。観光考古省（egymonuments.gov.eg）、ナショジオ日本版、Wikipedia、Digital Karnak、Griffith Institute、Global Egyptian Museum、Soane Museum、Perseus、シカゴ美術館の API、de.wikivoyage が頁。PDF は Collège de France の図録の抜粋、Carter の本、Iannarilli の論文、Motte の論文、大英博物館の学校向けの手引き、Fitzwilliam 博物館の学校向けの資料。
- **要約で読んだ頁**：WebFetch（要約つきの読み取り）で読んだ頁には、出典の内容欄に「（WebFetch）」と書いた。Science in Poland、Archaeology 誌、AERA、Smithsonian、Daily News Egypt、英語版ナショジオの2本がこれにあたる。そこから引いた英語は、原文と一字一句までは照合していない。台本に引用を入れるときは原文で確かめる。
- **出典にしなかったもの**：検索の結果欄に出ただけで頁を開いていないものは「出典」に入れず、注に「未開封」と書いた。
- **開けなかった頁**：次の頁は、アクセス制限（403・429・確認画面）で開けなかった。Theban Mapping Project、大英博物館、メトロポリタン美術館、エジプト考古学博物館（タハリール）の公式サイト、Walters、ジョンズ・ホプキンズ大学の頁。墓が今公開されているかは、観光考古省の頁に券の値段が出ているかで見た。頁の更新日は分からないので、「今も開いている」とは言い切らず【未確認】を付けた。既存の調べ [egypt-luxor-transport-20261129](../egypt-luxor-transport-20261129/README.md) には、次の記録がある。王家の谷の共通の券で入れるのは3つの墓。KV62（ツタンカーメン）と KV9（ラムセス6世）は別の券。
- **既存のクイズと重なる主題は避けた**（`grep -rh "^question:"` で確認）。避けたものは次のとおり。
  - カルナック：スカラベの像のまわりを回る習わし、ハトシェプストのオベリスクが壁に囲まれた話、カシェット、南北の軸。
  - 船と川：帆を張った船の文字（南へ行く）、上下エジプト、クックの蒸気船。
  - ハトシェプスト葬祭殿：設計者センエンムト、プント、像の壊され方。
  - 王家の谷とデイル・エル＝メディーナ：カーターの日誌、王家の谷にピラミッドがない理由、職人村の欠勤簿・穀物の給料・ストライキ。
  - ルクソール神殿：アブー・ル・ハッガーグのモスクの高い扉、パリのオベリスク、ローマ皇帝の壁画、アメンヘテプ3世の誕生の場面（「本当の父」）。
  - スフィンクス：鼻、夢の碑文が扉のまぐさ石の再利用だった話。
  - 大ピラミッド：メレルの日誌（「アケト・クフ」の名が答えの中に出る）、化粧石、働き手の墓、ピラミッドの戦い、マアムーンの黄金。
  - サッカラ：イムホテプ、ジョセルの開かない扉、本物の呪いの文。
  - セラペウム：マリエット。
  - 博物館：ツタンカーメンの呪い、隕鉄の短剣、クフの船、カイロ駅のラムセス像。
  - コプト地区：吊り下げ教会、ゲニザ。
- **既存の台本・調べと重なる所**：
  - 名前のカルトゥーシュの土産の場面（`eg_cairo_great_sphinx.ink`）は、「フランスの兵が鉄砲の弾の紙包みに似ているから」という名の由来を、もう使っている。G10 はその続きとして使う。
  - メムノンの巨像（依頼の B15）は、egypt-luxor-transport-20261129 の A5 で調べ済み（ストラボン、ユリア・バルビッラ、セウェルスの修理の言い伝え）。新しい話題にはせず、G01 で KV9 とのつながりだけ使う。
- 出典の書き方：`publisher` / `title` / `url` / `checkedAt` / `claimType` / 内容。Wikipedia は最後に置き、publisher に「Wikipedia」と書いた。
- 各話題に「観光地」（ゲームの場所のファイル名と、今そこで見られるか）と「台詞の芽」（人物が指さして気軽に言う一言の例）を足した。台詞の芽は書き方の見本で、話し手も言い方も制作者が決める。

---

### G01 二千年前の観光客も「ヒエログリフが読めない！」
- 観光地：ルクソール `valley_of_kings`、ラムセス6世の墓（KV9）。観光考古省の頁には外国人の券 EGP 220 が載っている（今の値段と公開は【未確認】）。落書きが壁のどこにあり、今どれだけ見えるかは【未確認】。`memnon`（メムノンの巨像）ともつながる。
- 話の入口：王家の谷の墓は、ギリシャ・ローマ時代にはもう観光地だった。旅人たちは壁に落書きを残した。
- 問い：KV9 の壁に古代の旅人が本当に書いた一文は、どれか。
- 種明かし：「ヒエログリフが読めない！」。KV9 には千を超える旅人の書き込みがある。旅人たちは、ここをトロイア戦争の英雄メムノンの墓だと思っていた。調べたウカシェヴィチ教授によれば、理由は二つある。メムノンの巨像があったこと。そして、巨像の王アメンヘテプ3世の名の一つが、ラムセス6世の名の一つと同じだったこと。ほかにも「石棺のほかは何も気に入らなかった！」と書いた人がいて、後から来た人が「この人がなぜそんなことを気にするのか分からない」と書き返している。旅人は医者・哲学者・役人のほか、アルメニアの王子までいた。多くの旅人は、エジプトの絵の上を避けて書いた。
- 3択の案：
  - 正解：「ヒエログリフが読めない！」
  - 誤り：「ここはラムセス6世の墓。名を覚えて帰れ」（旅人はメムノンの墓だと思っていた）
  - 誤り：「ツタンカーメンの墓はどこだ」（その墓が見つかったのは1922年）
- 出典：
  - Science in Poland（PAP）/ In a pharaoh tomb, archaeologist examines the inscriptions of ancient tourists / https://scienceinpoland.pl/en/news/news%2C414643%2Cin-a-pharaoh-tomb-archaeologist-examines-the-inscriptions--of-ancient-tourists.html / 2026-12-13 / documented_fact（落書きの文）・interpretation（メムノンと思った理由）/ （WebFetch）Prof. Adam Łukaszewicz の調査。千を超える書き込みがあり、旅人はメムノンの墓と考えた。理由は巨像と、王の名の一致。書き込みの例：「I visited and I did not like anything except the sarcophagus!」「I admired!」「I can not read the hieroglyphs!」。後の人の書き返し、医者・哲学者・長官、アルメニアの王子の名も出てくる。記事は2017年6月21日付。
  - Archaeology（Archaeological Institute of America）/ ancient graffiti の短報 / https://archaeology.org/news/2017/06/23/170623-egyptian-ancient-graffiti/ / 2026-12-13 / documented_fact / （WebFetch）1,000を超える書き込み。多くの旅人はエジプトの装飾の上に書くのを避けた。
  - 観光考古省 / Tomb of Ramesses VI (KV9) / https://egymonuments.gov.eg/en/monuments/tomb-of-ramesses-vi-kv9 / 2026-12-13 / documented_fact / 墓はラムセス5世が掘り始め、6世が広げて使った。門の書・洞窟の書・天の書・アムドゥアト・死者の書・大地の書。外国人の券は EGP 220。
  - Wikipedia / KV9 / https://en.wikipedia.org/wiki/KV9 / 2026-12-13 / documented_fact / 落書きは995、紀元前1世紀から紀元4世紀。
- 注：書き込みの英訳は記事の英訳で、ギリシャ語の原文は見ていない。数は「千を超える」（記事）と「995」（Wikipedia）で食い違うので、台詞では「千ほど」と言う。アムル・イブン・アル＝アースも訪れたと記事にあるが、WebFetch の要約なので、使うなら原文で確かめる。メムノンの巨像の「歌う石」の話は A5 にある。
- 台詞の芽：「見て、このギリシャ語の落書き。『ヒエログリフが読めない！』だって。二千年前の観光客も、わたしたちと同じ顔してたんだね」

### G02 渡し守に断られたら、トトの翼に飛び乗る
- 観光地：カイロ `saqqara`、ウナス王のピラミッドの玄室。観光考古省の頁はウナスのピラミッドを、ピラミッド・テキストが初めて刻まれた所として載せ、時間は 08:00〜17:00 とする。中に入れるかは書いていない。2020年の記事は公開と書く。今の公開は【未確認】。この呪文が玄室のどの壁にあるかも【未確認】。
- 話の入口：ピラミッドの中の文字は、王が空へ上がるための道案内でもある。梯子で上る道もあれば、舟で渡る道もある。
- 問い：天へ渡る舟の渡し守が、王を乗せるのを断ったら。王はどうすると書いてあるか。
- 種明かし：「ウナスを渡さないなら、彼は跳んでトトの翼に乗り、トトが向こう岸へ渡すだろう」。断られたときの二の手まで、ちゃんと書いてある。梯子の道では、アヌビスの娘とトトに「ウナスの道を開け、通せ」と頼む（304番の呪文）。
- 3択の案：
  - 正解：トト神の翼に飛び乗って渡る
  - 誤り：渡し守に金の指輪を払って乗せてもらう
  - 誤り：あきらめて、岸で夜明けを待つ
- 出典：
  - Wikipedia / Pyramid Texts / https://en.wikipedia.org/wiki/Pyramid_Texts / 2026-12-13 / legend（呪文の中身）/ 「If the boatman refuses to take him, the king has other plans: If you fail to ferry Unas, He will leap and sit on the wing of Thoth, Then he will ferry Unas to that side!」。梯子の304番「Comrade of Thoth, above the ladder's rails, Open Unas's path, let Unas pass!」。
  - 観光考古省 / Pyramid of Unas / https://egymonuments.gov.eg/en/monuments/pyramid-of-unas / 2026-12-13 / documented_fact / 玄室の壁にピラミッド・テキストの最初の例がある。王の来世の旅を、呪文で助けた。
  - ナショナル ジオグラフィック日本版（河江肖剰）/ 第13回 語呂合わせで生まれたエジプトの神々 / https://natgeo.nikkeibp.co.jp/atcl/web/15/072200015/093000013/ / 2026-12-13 / documented_fact / サッカラでは6人の王と4人の王妃の墓から同じ種類のテキストが見つかった。759の章に分けられ、ジグソーパズルのよう。分類の一つは、蛇や危ないものから身を守る「守護」の呪文。
  - Daily News Egypt / Earliest pyramid texts on view at lesser-known Saqqara pyramids / https://dailynewsegypt.com/2020/07/11/earliest-pyramid-texts-on-view-at-lesser-known-saqqara-pyramids/ / 2026-12-13 / documented_fact / （WebFetch）2020年7月の記事。訪れる人は、腰をかがめてしゃがむようにして入る。
- 注：Wikipedia は渡し守の呪文に番号を付けておらず、訳した人の名も書いていない（Lichtheim 1975 からの引用らしいが【未確認】）。「人食いの賛歌」は、この調べでは取り上げなかった（担当の判断）。ペピ1世の「呪いの賛歌」は、既存のサッカラの呪いのクイズと重なるので避けた。
- 台詞の芽：「渡し守に断られたら？『トトの翼に飛び乗る』って書いてあるの。王さま、あきらめないね」

### G03 怒った女神を、赤いビールで止めた
- 観光地：
  - ルクソール `valley_of_kings`：セティ1世の墓（KV17）。観光考古省の頁は外国人の券 EGP 2000 を載せ、壁の文に「天の牛の書」を挙げる。この書は玄室の脇の部屋にあるが、そこまで見られるかは【未確認】。KV9 にも抜き書きがある。
  - カイロ `gem`：ツタンカーメンのいちばん外の金の厨子（Griffith の記録 207：JE 60664、GEM 13）に、いちばん古い写しがある（欠けあり）。GEM の番号が付いていることまでは確かめた。いま展示されているかは【未確認】。
- 話の入口：年老いた太陽神ラーに、人間たちが逆らった。ラーは自分の「目」である女神ハトホルを送り、罰を与えさせた。
- 問い：人間を滅ぼしかけた女神を、ラーはどうやって止めたか。
- 種明かし：血のように赤く染めたビールを用意した。女神はそれを飲んで酔い、生き残った人間は救われた。この後ラーは天の牛（ヌト）の背に乗って空へ去り、人と神は離れて暮らすことになる。ハトホルには「酔いの祭り」があり、「ラーの目」が戻ったことを祝った。
- 3択の案：
  - 正解：血の色に染めたビールで酔わせた
  - 誤り：ナイルの流れを逆にして、道をふさいだ
  - 誤り：夜を一度だけ長くして、眠らせた
- 出典：
  - 観光考古省 / Tomb of Sety I (KV17) / https://egymonuments.gov.eg/en/monuments/tomb-of-sety-i-kv17 / 2026-12-13 / documented_fact / 壁の文として「ラーの連禱」「アムドゥアト」「門の書」「天の牛の書（Book of the Divine Cow）」、天文の天井を挙げる。外国人の券 EGP 2000。
  - Griffith Institute（Oxford）/ Tutankhamun Spatial Archive, object record 207 / https://tutankhamun.griffith.ox.ac.uk/object-records/207 / 2026-12-13 / documented_fact / いちばん外の厨子。Cairo JE 60664、GEM 13。
  - Wikipedia / Book of the Heavenly Cow / https://en.wikipedia.org/wiki/Book_of_the_Heavenly_Cow / 2026-12-13 / legend（話）・documented_fact（写しの場所）/ 「Ra tricked Hathor by putting dyed beer that resembled blood, which Hathor drinks, becoming intoxicated」。最古の写しはツタンカーメンのいちばん外の金の厨子（不完全）。完全な写しは、セティ1世・ラムセス2世・ラムセス3世の墓の、玄室の脇の専用の部屋にある。ラムセス6世には抜き書きがある。
  - Wikipedia / Hathor / https://en.wikipedia.org/wiki/Hathor / 2026-12-13 / documented_fact / 「ラーの目」の帰還を祝う「酔いの祭り（Festival of Drunkenness）」。トト月の20日に祝われた。
- 注：何で赤く染めたかは、開いた頁に書いていない（赤い土・マンドラゴラなどの説は検索で見ただけで未開封）。台詞では「赤く染めた」までにする。
- 台詞の芽：「この牛の絵の部屋の話、知ってる？ 怒った女神を止めたのは、赤いビールだったんだって」

### G04 見つけた人も読めなかった墓
- 観光地：ルクソール `valley_of_kings`、セティ1世の墓（KV17。券は G03 と同じ）。墓から出た石棺は、ロンドンのサー・ジョン・ソーン博物館にあり、エジプトでは見られない。
- 話の入口：1817年、ベルツォーニがこの墓に入った。壁は文字で埋まっていたが、まだ誰も読めなかった。解読は5年後の1822年。
- 問い：ベルツォーニは、この墓を最初、誰の墓だと考えたか。
- 種明かし：聖なる牛アピスの墓。中でミイラにされた牛を見つけたからだった。その後は「ネコの子プサンミスの墓」と呼んだ。のちに石棺の絵を本にした人も、王の名を「オイメネプタハ1世」と読み違えた。今はセティ1世の墓と分かっている。ベルツォーニは石棺の縁に自分の名「G BELZONI」を彫った。その N の字は裏返しで、理由は分からない。1821年にはロンドンで、この墓の壁画の再現が見せ物になった。
- 3択の案：
  - 正解：聖なる牛アピスの墓
  - 誤り：女王クレオパトラの墓
  - 誤り：アレクサンドロス大王の墓
- 出典：
  - Sir John Soane's Museum / Sarcophagus of Seti I（M470）/ https://collections.soane.org/object-m470 / 2026-12-13 / documented_fact / 1817年10月18日に入口を見つけて入った。「initially called the Tomb of Apis (having found a mummified bull). Soon after he called it the tomb of Psammis, son of Necho.」。縁の「G BELZONI」は、ベルツォーニが自分の手で彫った。「The capital N is carved in reverse」で、理由は分からない。1821年に大英博物館で展示され、1824年にソーンへ売られた。Sharpe 1864 は王を「Oimenepthah I」と取り違えた。
  - 観光考古省 / Tomb of Sety I (KV17) / https://egymonuments.gov.eg/en/monuments/tomb-of-sety-i-kv17 / 2026-12-13 / documented_fact / 「ベルツォーニの墓」とも呼ばれる。王家の谷で初めて全体を飾った墓。偽の部屋と、玄室の床からさらに下へ続く通路がある。1821年、ピカデリーのエジプシャン・ホールで、彩色の再現が展示された。
- 注：石棺の値段（2,000ポンド）、大英博物館が買わなかったこと、1825年のソーン邸の灯りの集まりは、検索で見ただけで未開封。
- 台詞の芽：「見つけた人は、ここを牛の墓だと思ってたんだって。字が読めるようになるのは、その5年後」

### G05 ツタンカーメンの玉座の「直し忘れ」
- 観光地：
  - カイロ `gem`：黄金の玉座（Griffith の記録 91：JE 62028、GEM 4573）。ナショジオの記事は、ツタンカーメンの墓の品は5,000点以上が GEM に展示されていると書く。玉座そのものが展示中かは【未確認】。
  - ルクソール `valley_of_kings`：KV62。観光考古省の頁で外国人 EGP 700。
- 話の入口：少年王は、生まれたとき「トゥトアンクアテン（アテンの生きた似姿）」と名づけられた。都がアテンの信仰をやめると、名を「トゥトアンクアメン」に変えた。
- 問い：玉座の背の、王と妃の名の輪（カルトゥーシュ）には、何が残っているか。
- 種明かし：直したものと、直していないものが混ざっている。アテンの部分を削ってアメンに書き直した輪がある一方で、アテンのままの輪も残っている。背の絵は、妃が王に香油を塗り、上から太陽が光を注ぐ場面。妃の名も、アンケセンパアテンからアンケセナーメンへ変わった。もう一つの小話として、ヒエログリフでは神の名「アメン」を先に書き、読むときは最後に回している（王名の綴りは imn が先頭、読みは twt-ꜥnḫ-jmn）。
- 3択の案：
  - 正解：アテンをアメンに直した名と、アテンのままの名が混ざっている
  - 誤り：名の輪は全部削られて、空っぽになっている
  - 誤り：妃の名だけで、王の名はどこにもない
- 出典：
  - Howard Carter（Griffith Institute の公開PDF）/ The Tomb of Tut.ankh.Amen, vol. 1（1923）/ https://tutankhamun.griffith.ox.ac.uk/sites/default/files/2026-03/Carter_The%20Tomb%20of%20Tut.ankh_.Amen_Volume%20I.pdf / 2026-12-13 / documented_fact（名の混ざり方）・interpretation（理由の推測）/ pp.117–119：妃が王に香油を塗り、太陽が光を放つ場面。「The cartouches, however, are curiously mixed. In some of them the Aten element has been erased and the Amen form substituted, whereas in others the Aten remains unchallenged.」
  - Griffith Institute / object record 91（throne）/ https://tutankhamun.griffith.ox.ac.uk/object-records/91 / 2026-12-13 / documented_fact / Cairo JE 62028、GEM 4573。
  - National Geographic（Zoey Goto）/ Highlights of Egypt's new Grand Egyptian Museum / https://www.nationalgeographic.com/travel/article/highlights-of-egypts-new-grand-egyptian-museum / 2026-12-13 / documented_fact / （WebFetch）「More than 5,000 objects from the boy king's tomb are on display in the GEM」。入口にラムセス2世の巨像、クフの船の展示室もある。
  - Wikipedia / Tutankhamun / https://en.wikipedia.org/wiki/Tutankhamun / 2026-12-13 / documented_fact / 生まれたときの名は Tutankhaten。即位名はネブケペルウラー。名の綴りの欄のヒエログリフは「𓇋𓏠𓈖（imn）」で始まり、読みは twt-ꜥnḫ-jmn。
- 注：神の名を先に書く理由（敬意で前に置く。英語で honorific transposition）は、開いた頁で説明を確かめられなかった【未確認】。Wikipedia にこの名の頁はなかった。台詞で言うなら「神さまの名前を先に書いて、読むときは後ろに回す」までにする。名を変えた理由をアテン信仰との関係で語るのは、よく知られた説明だが、開いた頁ではアテン→アメンの事実だけ確かめた。
- 台詞の芽：「この玉座の名前、直し忘れがあるの。アテンからアメンへ、名前を変えた途中が残ってる」

### G06 墓の中で動き出さないように、人の絵を書かない
- 観光地：カイロ `saqqara`。ウナス王とテティ王のピラミッドの玄室。テティの玄室は、観光考古省の頁によれば、暗い青に金の星の天井と全面のピラミッド・テキスト。どちらも今の公開は【未確認】。
- 話の入口：ヒエログリフは絵の文字。絵だから、生きて動き出すかもしれない、と考えた人たちがいた。
- 問い：ウナス王のピラミッドの文には、ある種類の文字がひとつも出てこない。それは何か。
- 種明かし：人の姿の文字（人を表す決定詞）。ウナスは、ふつうなら座った人の絵を添える言葉も、音の文字だけで書いた。後の王は人の絵を使ったが、テティとペピ1世では腕や足を切り、メルエンラーとペピ2世では上半身だけにした。中王国になると、鳥の足を消したり、蛇ののどを切ったりした書き方も出てくる。1913年にラコーは「生きている人には無害な絵も、墓の闇では死者に危ない」という説を出した。のちの研究では、この切り方は言葉の意味に関係なく（「座る」「食べる」でも）行われた。ラコーの年代の見立ても正確ではない、とされる。
- 3択の案：
  - 正解：人の姿の文字
  - 誤り：鳥の文字
  - 誤り：太陽の文字
- 出典：
  - Iannarilli, F.（Journal of Ancient Egyptian Interconnections 17, 2018）/ Write to Dominate Reality: Graphic Alteration of Anthropomorphic Signs in the Pyramid Texts / https://journals.librarypublishing.arizona.edu/jaei/article/1324/galley/1319/download / 2026-12-13 / documented_fact（どの王で何を切ったか）・hypothesis（なぜ切ったか）/ ウナスは人の決定詞をまったく使わず、音で書いた。テティとペピ1世は腕・足を残して切り、メルエンラーとペピ2世は上半身。ピラミッド・テキストでは、動物の文字を切るのは「recurrent but not systematic」。中王国の末（サッカラ、リシュト、ハワラ、ネフェルウプタハ王女の器）には、足を消した鳥や、のどを切った蛇がある。Lacau 1913 の説「dans la nuit du tombeau」を引きつつ、その年代は不正確で、切り方は言葉の意味によらないと述べる。
  - 観光考古省 / Pyramid Complex of Teti / https://egymonuments.gov.eg/en/monuments/pyramid-complex-of-teti/ / 2026-12-13 / documented_fact / 玄室の天井は暗い青に金の星。ピラミッド・テキストが全面にあり、装飾は仕上がっていない。マネトはテティが護衛に殺されたと書くが、証拠は少ない。近くにメレルカとカゲムニのマスタバ。
- 注：「蛇を真っ二つに切った」とよく言われるが、開いた論文は「繰り返し見られるが、決まりではない」とする。台詞では「蛇ののどを切った例もある」くらいにする。河江さんの第13回はウナスの石棺を「黒い玄武岩」と書き、Wikipedia（Pyramid of Unas）は greywacke と書く。石の種類はクイズにしない。
- 台詞の芽：「この部屋の字、人の絵がひとつもないんだって。王さまの隣で動き出したら困るから、かもしれない」

### G07 四千年前の吹き出し
- 観光地：カイロ `saqqara`。メレルカのマスタバは、観光考古省のサッカラの頁に券がある（外国人 EGP 200）。ティ、カゲムニ、プタハヘテプのマスタバが今入れるかは【未確認】（共通券の「Noble Tombs」に入るかも分からない）。セリフの彫られた場面が墓のどの部屋にあるかも【未確認】。
- 話の入口：古王国の役人の墓には、働く人の場面が彫られ、横に短いせりふが添えてある。
- 問い：カゲムニの墓の漁の場面。網を引く人が、もう一人にかけた言葉はどれか。
- 種明かし：「引け、相棒」。そばでは「しっかり漕げ、相棒。急げ」とも言っている。ティの墓では、パピルスを集める人が「持ち上げろ」と言い、相手は「はい、よし」と答える。肉をさばく場面では、「ぐっと手前へ引け」に「教わったとおりにやります」と返す。「相棒」と訳した言葉 nty-ḥnꜥ(.j) は、もとは「わたしと一緒にいる者」の意味。強い言い方でも失礼には聞こえず、仲間うちの親しさを表している、というのが研究者の読み方。
- 3択の案：
  - 正解：「引け、相棒」
  - 誤り：「王のために、死ぬまで引け」
  - 誤り：「神々が見ている。黙って引け」
- 出典：
  - Motte, A.（Brill, (Im)politeness in Ancient Egypt, 2025, doi:10.1163/9789004724235_005）著者の公開原稿 / Solidarity Politeness in Old Kingdom Speech Captions / https://orbi.uliege.be/bitstream/2268/336972/1/09_Ch%203_Motte_without%20figures_Postprint%20auteur.pdf / 2026-12-13 / documented_fact（せりふの文）・interpretation（仲間の丁寧さという読み）/ 例：ティのパピルス集め「Raise up.」—「Yes, alright.」。メレルカの肉さばき「Turn its head, comrade.」—「Yes, alright.」。カゲムニの漁「Pull, comrade.」「Row hard, comrade. Hurry up.」。カゲムニ「Give this heart straightaway.」—「Yes, alright.」。ティの肉さばき「Pull hard towards you.」—「I'll do as you teach.」。nty-ḥnꜥ(.j) は「(you) the one that is with me」の意味。
  - 観光考古省 / Saqqara / https://egymonuments.gov.eg/en/archaeological-sites/saqqara / 2026-12-13 / documented_fact / 外国人の券：遺跡 EGP 600、貴族の墓と新王国の墓 400、メレルカの墓 200、セラペウム 340、共通券 1400（遺跡・イムホテプ博物館・貴族の墓・新王国の墓・メレルカ・メフの墓）。
- 注：日本語の訳は Motte の英訳からの重訳。公開原稿は図なしの版なので、場面の絵は見ていない。
- 台詞の芽：「ここ、壁の人がしゃべってる。『引け、相棒』だって。四千年前の現場も、今と変わらないね」

### G08 わざと読みにくく書いた文字
- 観光地：
  - カイロ `gem`：ツタンカーメンの2番目の厨子（Griffith の記録 237：JE 60666、GEM 14）。展示中かは【未確認】。
  - ルクソール `valley_of_kings`：KV9 にも同じ種類の文がある。
- 話の入口：ヒエログリフが読める人にさえ、すぐには読ませない書き方があった。
- 問い：ツタンカーメンの2番目の厨子に書かれた、太陽神と冥界の文。どんな書き方か。
- 種明かし：ふつうとは違う読み方を、一つ一つの文字に当てた、暗号のようなヒエログリフ。ラムセス6世（KV9）とラムセス9世（KV6）の墓にも同じ種類の文があり、「謎の書」と呼ばれることがある。
- 3択の案：
  - 正解：ふつうと違う読み方を当てた、暗号のようなヒエログリフ
  - 誤り：ギリシャ文字
  - 誤り：文字がなく、絵だけ
- 出典：
  - Wikipedia / KV62 / https://en.wikipedia.org/wiki/KV62 / 2026-12-13 / documented_fact / 2番目の厨子の文は、KV9・KV6 と同じく「a cryptic form of hieroglyphic writing that uses non-standard meanings for each hieroglyphic sign」。「enigmatic books」と呼ばれることがある。
  - Griffith Institute / object record 237（Second (inner) shrine）/ https://tutankhamun.griffith.ox.ac.uk/object-records/237 / 2026-12-13 / documented_fact / Cairo JE 60666、GEM 14。
- 注：なぜ暗号のように書いたか（秘密にするため、神学の遊び、など）は、開いた頁に書いていない【未確認】。台詞では理由を言い切らない。博物館の頁で確かめたいが、開けなかった。
- 台詞の芽：「この金の箱の字、わざと読みにくく書いてあるんだって。神さまの話は、簡単には読ませないってこと？」

### G09 ヒエログリフには「送り仮名」がある
- 観光地：どこでも使える。カイロ `egyptian_museum`・`gem`、ルクソール `karnak`・`temple` で文字を見ながら。帰りの移動の場面の雑談にも向く。
- 話の入口：河江さんは大学でヒエログリフを習ったとき、日本人の自分には「なじみのある仕組み」だと感じた。
- 問い：河江さんが「同じ仕組みが日本語にもある」と言ったのは、何か。
- 種明かし：送り仮名。ヒエログリフには、1文字で2つや3つの子音を表す文字がある（「家」のペルは2子音、「生命」のアンクは3子音）。その後ろに、読み方を教える音の文字を添えることがある。アンクなら、後ろに「ン」と「ク」の文字を付ける。さらに、ペルやアンクは意味を表す文字でもあった。だから、漢字とかなを混ぜる日本語のように、音の文字と意味の文字が混ざる。ほかに、読まずに種類だけを示す「決定詞」もある。母音は書かない（rn と書いて「レン」＝名前）。
- 3択の案：
  - 正解：送り仮名
  - 誤り：ひらがなとカタカナの使い分け
  - 誤り：漢数字
- 出典：
  - ナショナル ジオグラフィック日本版（河江肖剰）/ 第9回 ヒエログリフが読みたい / https://natgeo.nikkeibp.co.jp/atcl/web/15/072200015/042100009/ / 2026-12-13 / documented_fact（文字の仕組み）・interpretation（日本語との比較）/ 基礎的な文字は500ほど。1文字で2子音・3子音の文字（ペル〈家〉、アンク〈生命〉）。読みを補う文字を付ける。「私たちの日本語には同じシステムがあるからである。送り仮名である」。漢字とひらがなを混ぜる日本語のように表音・表語が混ざり、決定詞もある。ヒエロス〈聖なる〉＋グリフォ〈彫る〉。表音を基礎とすることを最初に示したのはヤング、体系的に解読したのはシャンポリオン。カイロ・アメリカン大学でファイザ・ヘイカル教授に習った。いつか「読める！ 読めるぞ！！」と叫んでみたい、とも書く。2016年4月25日付。
  - British Museum（学校向けの手引き。教育関係者のサイトに置かれたPDF）/ Ancient Egyptian Hieroglyphs, KS2, Room 4 / https://eportfolios.capilanou.ca/judysnaydon/wp-content/uploads/sites/7204/2019/09/E-Handout-British-Museum-Hieroglyphs-Guide.pdf / 2026-12-13 / documented_fact / 「divine word」と呼ばれ、トトが授けたとされた。700を超える記号。書くのは子音だけ。盤の遊びの道具の絵 mn を「men」の音に使う。
  - Fitzwilliam Museum（学校向けの資料）/ Writing / https://schools.fitzmuseum.cam.ac.uk/wp-content/uploads/2022/03/fs_writing.pdf / 2026-12-13 / documented_fact / 子音だけを書き、「rn」は「ren」と読む。絵文字・音の文字（1〜3子音）・決定詞（書記と男、巻いたパピルス）の3つ。
  - Wikipedia / Egyptian hieroglyphs / https://en.wikipedia.org/wiki/Egyptian_hieroglyphs / 2026-12-13 / documented_fact / 1子音の文字は24。アルファベットだけに簡単にすることは、ついになかった。
- 注：既存のクイズに、帆を張った船（南へ行く）の文字がある。決定詞の例に船を使わない。基礎の文字の数は「500ほど」（河江）と「700を超える」（大英博物館）で数え方が違うので、数をクイズにしない。依頼にあった「フクロウ＝m、口＝r、外国の名の l にライオン」は、開いた頁で確かめられなかった【未確認】。この記事の正しい日付は2016年4月25日（頁の別の所に出る2017年1月27日は別の日付と見た）。
- 台詞の芽：「この丸いのと縦棒、送り仮名みたいなものなんだって。漢字の後ろに付くひらがな、あれ」

### G10 名前を輪で囲むお土産を始めたのは、シャンポリオン本人
- 観光地：カイロ `khan_el_khalili`（カルトゥーシュの名入れの土産）、`great_sphinx`（既存の、名前のカルトゥーシュを書いてもらう場面の続き）。ルクソールの土産物屋でも使える。
- 話の入口：観光地では、自分の名前をヒエログリフで書いて輪で囲む土産を売っている。
- 問い：シャンポリオンが、生まれ故郷に近いヴィフの家の、自分の部屋の梁に書いたものは何か。
- 種明かし：自分の名前をヒエログリフで書いてカルトゥーシュで囲んだもの。もう一つの輪には「神なる王、サギーラ」とある。サギーラは、アラビア語で「小さい人」という彼のあだ名。Collège de France の図録は、これが「カイロやルクソールの市場で、旅行者が取り入れた流行の始まり」だと書いている（洒落た見立て）。カルトゥーシュそのものは、永遠を表す輪（シェン）を伸ばした形。王は二つの名をこの輪に入れた。一つは即位名、もう一つは「ラーの息子」の後に続く生まれたときの名。
- 3択の案：
  - 正解：自分の名前を、ヒエログリフで書いて輪で囲んだ
  - 誤り：ロゼッタ・ストーンの写しを貼った
  - 誤り：「ここで解読した」と日付を彫った
- 出典：
  - Collège de France（図録の抜粋、序文 J.-L. Fournet）/ Champollion 1822 の図録の抜粋 / https://www.college-de-france.fr/sites/default/files/media/document/2022-09/Extrait-Catalogue-Champollion.pdf / 2026-12-13 / documented_fact（梁の書き込み）・interpretation（流行の始まりという見立て）/ ヴィフの家の梁に、自分の名と、もう一つの輪の「Divin roi, Saghira」（アラビア語のあだ名「小さい人」）。それが、カイロやルクソールの市場で旅行者が取り入れた流行の始まりだった、という趣旨。
  - Wikipedia / Cartouche / https://en.wikipedia.org/wiki/Cartouche / 2026-12-13 / documented_fact / エジプト語では shenu。シェンの輪を伸ばしたもの。スネフェルの時代から広く使われた。
  - Wikipedia / Pharaoh / https://en.wikipedia.org/wiki/Pharaoh / 2026-12-13 / documented_fact / 生まれたときの名（ノメン）の前に「ラーの息子」が付く。
  - British Museum（学校向けの手引き）/ Ancient Egyptian Hieroglyphs, KS2, Room 4 / https://eportfolios.capilanou.ca/judysnaydon/wp-content/uploads/sites/7204/2019/09/E-Handout-British-Museum-Hieroglyphs-Guide.pdf / 2026-12-13 / interpretation / 輪の下の棒は平らな大地、楕円は太陽のめぐる道、と「It is thought」の形で書く。
- 注：鉄砲の弾の紙包みが名の由来という話は、既存の `eg_cairo_great_sphinx.ink` でもう使っている。梁が今どこで見られるかは【未確認】。「市場の流行の始まり」は図録の書き手の機知のある見立てで、歴史の因果として言い切らない。
- 台詞の芽：「名前を輪に入れるお土産、最初にやったのはシャンポリオン本人なんだって。自分の部屋の梁に」

### G11 「つかんだぞ！」と叫んで倒れた？
- 観光地：
  - カイロ `egyptian_museum`（タハリール）：2008年の記事は、入口にロゼッタ・ストーンの複製があると書く。今もあるかは【未確認】。本物はロンドンの大英博物館。
  - カイロ `coptic_cairo`：解読の鍵になったコプト語の話をする場所。
- 話の入口：1822年9月14日、シャンポリオンは、アブ・シンベルから届いた写しで王の名を読んだ。
- 問い：シャンポリオンは兄のもとへ駆け込んで「つかんだぞ！」と叫んだ。その後どうなったと伝わるか。
- 種明かし：その場で倒れた（気を失った）と伝わる。ただし、もとは最初の伝記（1856年）の話。Collège de France の解説も条件法（「〜したという」）で書き、Smithsonian は「言い伝えでは」と書く。鍵はコプト語だった。パリの教会のコプト人の司祭に習ったコプト語の「生む」を、王の名の「ms」と結びつけた。そうしてラムセス（ラー＋ms＋s）が読めた。9月22日には「ダシエ氏への手紙」を書き上げ、5日後に学士院で発表した。
- 3択の案：
  - 正解：倒れて寝込んだ、と伝記は伝える
  - 誤り：すぐにロゼッタ・ストーンを見にロンドンへ発った
  - 誤り：誰にも言わず、一年のあいだ黙っていた
- 出典：
  - Collège de France（図録の抜粋）/ https://www.college-de-france.fr/sites/default/files/media/document/2022-09/Extrait-Catalogue-Champollion.pdf / 2026-12-13 / legend（倒れた話は伝記作者の伝え）・documented_fact（日付）/ 「Je tiens mon affaire, vois !」は「selon son premier biographe」（A. Rochas, 1856, p.9）。疲れて倒れた。手紙は9月22日に書き上げ、5日後に学士院で発表。コプト語はギリシャ文字に、デモティック由来の記号を足して書いたエジプト語。シャンポリオンはそれを使った。
  - Smithsonian Magazine（Meilan Solly, 2022年9月27日）/ https://www.smithsonianmag.com/history/rosetta-stone-hieroglyphs-champollion-decipherment-egypt-180980834/ / 2026-12-13 / legend / （WebFetch）5日間寝込んだ話は「According to popular lore」。アブ・シンベルのラムセスの名を「ra-?-s-s」と読んだ。
  - Wikipedia / Jean-François Champollion / https://en.wikipedia.org/wiki/Jean-Fran%C3%A7ois_Champollion / 2026-12-13 / documented_fact / パリのサン・ロック教会のコプト人の司祭ユハンナ・シフティシから、コプト語を習った。生まれを表す「MS」の音を、コプト語の動詞と照らした。1822年9月14日にアブ・シンベルの新しい写しと比べて気づき、「Je tiens mon affaire!」と叫んで倒れた（Robinson 2012 などを典拠とする）。
  - Wikipedia / Decipherment of ancient Egyptian scripts / https://en.wikipedia.org/wiki/Decipherment_of_ancient_Egyptian_scripts / 2026-12-13 / documented_fact / フィラエのオベリスクの写しの余白に、バンクスが「クレオパトラ」と書いていた。シャンポリオンは1822年1月にその写しを見た。p・l・o の3つの文字がクレオパトラの輪に合った。バンクスは手柄を取られたと怒った。女性の名の終わりの印はヤングの発見だったが、「ダシエ氏への手紙」はそれに触れていない。
  - Daily News Egypt（2008）/ For your information: there's more than one Rosetta Stone, says Egyptologist / https://www.dailynewsegypt.com/2008/10/13/for-your-information-theres-more-than-one-rosetta-stone-says-egyptologist / 2026-12-13 / documented_fact（2008年時点）/ （WebFetch）「only a modern replica of the Rosetta Stone is currently on display at the museum's entrance」。
- 注：2022年に国立エジプト文明博物館（`nmec`）でも複製が展示されたという報道（新華社）は、検索で見ただけで未開封。
- 台詞の芽：「解読した人、『つかんだぞ！』って叫んで倒れたんだって。……本当かどうかは、伝記を書いた人しか知らないけど」

### G12 くしゃみとつばで生まれた神
- 観光地：カイロ `saqqara`（ピラミッド・テキストの話として）。この呪文がどのピラミッドのものかは【未確認】（下の注）。
- 話の入口：ピラミッド・テキストには、世界の始まりの話がかけらになって散らばっている。そして、語呂合わせが多い。
- 問い：創造神アトゥムは、大気の神シュウを、どうやって生んだと書かれているか。
- 種明かし：くしゃみで。つばを吐いて湿気の女神テフネトを生んだ。エジプト語で、くしゃみは「イシェシュ」、つばを吐くのは「テフ」。神の名との音の重なりがそのまま神話になっている。古代エジプト人は自分たちの文字を「メドゥ・ネチェル〈神の言葉〉」と呼んだ。
- 3択の案：
  - 正解：くしゃみ
  - 誤り：あくび
  - 誤り：笑い声
- 出典：
  - ナショナル ジオグラフィック日本版（河江肖剰）/ 第13回 語呂合わせで生まれたエジプトの神々 / https://natgeo.nikkeibp.co.jp/atcl/web/15/072200015/093000013/ / 2026-12-13 / legend（神話）・documented_fact（テキストの文）/ N359章「御身（アトゥム）はくしゃみでシュウの神を、つばを吐いてテフネトの女神を生んだ」。くしゃみ（イシェシュ）、つば（テフ）の語呂合わせ。古代エジプト人はヒエログリフを「メドゥ・ネチェル〈神の言葉〉」と呼んだ。2016年10月5日付。
- 注：同じ回の、ピラミッドの形（ベンベン）にかけた語呂合わせ（性的な話）は、この調べでは取り上げなかった（担当の判断）。「N359」の N が、どの王のピラミッドの文を指す記号かは確かめていない（ペピ2世を表す記号の可能性がある【未確認】）。だからウナスの玄室の壁の文だとは言わない。
- 台詞の芽：「この神さま、くしゃみで生まれたんだって。『イシェシュ』で『シュウ』。神話もダジャレでできてる」

### G13 恋の願いを聞く女神ハトホル
- 観光地：ルクソール `hatshepsut`。観光考古省は、デイル・エル＝バハリの地をハトホルの聖地とする。葬祭殿の中段にハトホルの祠があり、ハトホルの顔を刻んだ柱頭もある。祠の中まで入れるかは【未確認】。`valley_of_kings` の山も「西の女主人」ハトホルの聖地。
- 話の入口：葬祭殿の柱の上の女の顔は、ハトホル。音楽と踊りと酔いの女神で、恋の女神でもあった。
- 問い：三千年前の恋の歌で、ハトホルに祈った人には何が起きたか。
- 種明かし：「女神は祈りを聞いてくれた。わたしの恋人を、わたしに定めてくれた。そして彼女は、自分から会いに来た」。第20王朝の恋の歌（パピルス・チェスター・ビーティー1号）で、男も女もハトホルに恋人を連れて来てと願う。葬祭殿には、牛の姿のハトホルが女王に乳を飲ませる場面もある。
- 3択の案：
  - 正解：女神が恋人を定め、恋人が自分から会いに来た
  - 誤り：女神が恋敵を牛に変えた
  - 誤り：女神は「王の許しをもらいなさい」と答えた
- 出典：
  - Wikipedia / Hathor / https://en.wikipedia.org/wiki/Hathor / 2026-12-13 / documented_fact（歌の文）/ 「mistress of love」。パピルス・チェスター・ビーティー1号の恋の歌（第20王朝）：「I prayed to her [Hathor] and she heard my prayer. She destined my mistress [loved one] for me. And she came of her own free will to see me.」。デイル・エル＝バハリの葬祭殿に、牛のハトホルがハトシェプストに乳を与える場面がある。音楽・踊り・花輪・没薬・酔いの女主人。
  - 観光考古省 / Deir al-Bahari / https://egymonuments.gov.eg/en/archaeological-sites/deir-al-bahari / 2026-12-13 / documented_fact / この地はハトホル（すべての王を育てた女神）に聖なる地。女神はこの山に宿るとされ、ハトホルへの祈りの碑には、牛の姿の女神が山から現れる絵がある。毎年の祭り（頁の書き方は「Opet festival (Beautiful Feast of the Valley)」）で、アメン・ムト・コンスの像が川を渡り、ハトシェプストの神殿などの葬祭殿を訪れた。外国人の券 EGP 360（ハトシェプスト神殿の頁は EGP 440 で、食い違う）。
  - 観光考古省 / Valley of the Kings / https://egymonuments.gov.eg/archaeological-sites/valley-of-the-kings/ / 2026-12-13 / documented_fact / 谷とピラミッドの形の山は、ハトホルの葬祭の姿「西の女主人」の聖地。
- 注：恋の歌はパピルスにあり、神殿の壁の文ではない。柱の前で話す小話として使う。パピルスが今どこにあるかは【未確認】。牛のハトホルの場面が祠のどの壁にあり、今見られるかも【未確認】。
- 台詞の芽：「この顔の女神、恋の神さまでもあるの。昔の恋の歌だと、祈ったら『あの人が自分から会いに来た』って」

### G14 「地平線」の字の形に、夕日が沈む
- 観光地：カイロ `giza_pyramids`・`great_sphinx`・`sound_and_light`。
- 話の入口：大ピラミッドの元の名は「アケト・クフ（クフの地平線）」。アケトは、二つの山の間に太陽がある形の文字。
- 問い：夏至の夕方、スフィンクスのあたりから見ると、太陽はどこへ沈むか。
- 種明かし：クフとカフラーのピラミッドの間。河江さんは夏至（6月21日ごろ）を勧めていて、二つのピラミッドの間に日が沈むと、地平線を表すヒエログリフ「アケト」の形になるという。観光考古省は、春分と秋分には夕日がスフィンクスの右肩に沈むと発表した。新王国の時代、スフィンクスは「ホルエムアケト（地平線のホルス）」と呼ばれた。わざとそう造ったのかは、学者の間で意見が分かれる。
- 3択の案：
  - 正解：クフとカフラーの、二つのピラミッドの間
  - 誤り：スフィンクスの頭の真上
  - 誤り：メンカウラーのピラミッドの頂上
- 出典：
  - National Geographic（Kitson Jazynka, 2018年5月29日）/ Cairo explorer's guide: Giza plateau pyramids / https://www.nationalgeographic.com/travel/article/cairo-explorer-guide-giza-plateau-pyramids / 2026-12-13 / documented_fact（河江さんの言葉）・interpretation（文字の形に見える）/ （WebFetch）河江さんが夏至（6月21日）を勧める。「the sun sets between pyramids」で、地平線を意味するヒエログリフ「Akhet」の形になる。足の間の夢の碑文、メルサンク3世のマスタバ（「You can still see the colors」）にも触れる。
  - Archaeology（2020年3月24日）/ equinox と Sphinx の短報 / https://archaeology.org/news/2020/03/24/200325-egypt-equinox-sphinx/ / 2026-12-13 / documented_fact / （WebFetch）省によれば、春分・秋分には夕日がスフィンクスの右肩に沈む。夏至には、クフとカフラーのピラミッドの間に沈む。
  - AERA（Ancient Egypt Research Associates）/ Mapping the Sphinx / https://aeraweb.org/?p=1079 / 2026-12-13 / hypothesis / （WebFetch）「Twice a year, on the equinoxes, the sun sets on this alignment」。線はカフラーのピラミッドの南の側へ続く。神殿の内部が仕上がっていたら、という仮定の言い方がある。
  - Wikipedia / Great Sphinx of Giza / https://en.wikipedia.org/wiki/Great_Sphinx_of_Giza / 2026-12-13 / documented_fact / 元の名は分からない。新王国の名は Hor-em-akhet（地平線のホルス）。
- 注：既存のメレルの日誌のクイズの答えに「アケト・クフ」が出る。ここは問いを夕日の位置にして重ねない。わざと合わせたかの議論は検索の要約で見ただけで未開封。レーナーの論文のPDFは取れなかった。
- 台詞の芽：「夏至の夕日は、あの二つのピラミッドの間に沈むの。それで『地平線』って字になるんだって」

### G15 牛を刺した王の話と、石の棺の碑文
- 観光地：カイロ `serapeum`。観光考古省の頁では外国人 EGP 340、08:00〜16:00。カンビュセスの時代の石棺が回廊のどれかは【未確認】。
- 話の入口：地下の回廊の大きな石の箱は、聖なる牛アピスの墓。アピスは一度に一頭だけで、体の印で選ばれた。
- 問い：ギリシャのヘロドトスは「ペルシアの王カンビュセスがアピスを剣で刺し、アピスは死んだ」と書いた。同じ王の時代のアピスの墓碑には、何と書いてあるか。
- 種明かし：カンビュセスがアピスのために石（花崗岩）の棺を捧げた、と書いてある（王の6年、前524年）。ギリシャの話は、のちに語られたペルシアの悪口だった、という見方がある。ヘロドトスはアピスの印も書いている。黒い体に額の白い三角、背に鷲の形、尾の毛が二重。舌の下には、ギリシャ語で「カンタロス（甲虫）」の形があるという。
- 3択の案：
  - 正解：カンビュセスが、アピスのために石の棺を捧げた
  - 誤り：カンビュセスが、アピスの墓を閉じさせた
  - 誤り：カンビュセスが、アピスの像をペルシアへ運ばせた
- 別の3択の案（印）：舌の下にあるとされた印は？ 正解：甲虫の形 ／ 誤り：三日月の形 ／ 誤り：金の輪の形
- 出典：
  - Perseus Digital Library / Herodotus, Histories 3.28（A. D. Godley 訳, 1920、ギリシャ語原文も）/ https://www.perseus.tufts.edu/hopper/text?doc=Hdt.+3.28 / 2026-12-13 / legend（ヘロドトスの話）/ 黒く、額に白い三角、背に鷲の姿、尾の毛が二重。Godley は「a knot under the tongue」と訳すが、原文は「ὑπὸ δὲ τῇ γλώσσῃ κάνθαρον」（甲虫）。光が天から降りて母牛が身ごもる。3.29 でカンビュセスが腿を刺し、アピスは死んだ。
  - Wikipedia / Cambyses II / https://en.wikipedia.org/wiki/Cambyses_II / 2026-12-13 / documented_fact（碑文）・interpretation（ギリシャの話の評価）/ 王の6年（前524年）のアピスの墓碑から、カンビュセスが花崗岩の石棺を捧げたと分かる。ブリアンによれば、これがヘロドトスの話を否定する。
  - Wikipedia / Apis (deity) / https://en.wikipedia.org/wiki/Apis_(deity) / 2026-12-13 / documented_fact / カンビュセスの4年にもアピスが葬られた。
  - 観光考古省 / Serapeum / https://egymonuments.gov.eg/en/monuments/serapeum / 2026-12-13 / documented_fact / 牛は体の印と神の誕生で選ばれた。アメンヘテプ3世の時代からプトレマイオス朝まで使われた。カエムワセトとメルエンプタハが牛を捧げた。
  - 観光考古省 / Saqqara / https://egymonuments.gov.eg/en/archaeological-sites/saqqara / 2026-12-13 / documented_fact / アピスはプタハの化身で、一度に一頭だけ。
- 注：墓碑（ルーヴル所蔵とされる）の頁は未開封。既存のセラペウムのクイズはマリエットの話なので、重ならない。
- 台詞の芽：「ヘロドトスは『ペルシアの王が牛を刺した』って書いた。でも、ここの碑には、その王が棺を贈ったって残ってるの」

### G16 ナマズとノミで書いた王の名
- 観光地：カイロ `egyptian_museum`（タハリール）。観光考古省の博物館の頁は、ナルメルのパレットを館の所蔵品に挙げる。今も展示されているかは【未確認】。
- 話の入口：名を輪（カルトゥーシュ）で囲む前、いちばん古い王たちは、名を宮殿の正面の形の枠（セレク）に書いた。
- 問い：ナルメル王の名は、どんな二つの絵で書かれているか。
- 種明かし：ナマズ（nꜥr）とノミ（mr）。絵の音をつないだ、当て字のような書き方。同じ面では、ハヤブサ（ホルス）がパピルスの茂みの上の人の頭に縄を掛けている。
- 3択の案：
  - 正解：ナマズとノミ
  - 誤り：ライオンと太陽
  - 誤り：蛇と羽根
- 出典：
  - 観光考古省 / The Egyptian Museum / https://egymonuments.gov.eg/en/museums/egyptian-museum / 2026-12-13 / documented_fact / 館の所蔵品にナルメルのパレットを挙げる。外国人 EGP 550、08:00〜17:00。
  - Wikipedia / Narmer Palette / https://en.wikipedia.org/wiki/Narmer_Palette / 2026-12-13 / documented_fact（名の綴り）・interpretation（場面の意味）/ セレクの中にナマズ nꜥr とノミ mr。ハヤブサが、パピルスの上の頭に縄を掛ける。JE 32169。館の最初の展示品の一つ。
  - Wikipedia / Cartouche / https://en.wikipedia.org/wiki/Cartouche / 2026-12-13 / documented_fact / カルトゥーシュが広く使われるのはスネフェルの時代から。前身はセレク。
- 注：パレットが GEM に移ったという話は確かめていない【未確認】。
- 台詞の芽：「この王さまの名前、ナマズとノミ。読み方は『ナルメル』。名前の当て字みたいでしょ」

### G17 宝石で書いた王の名
- 観光地：カイロ `gem` か `egyptian_museum`。Global Egyptian Museum の記録は、所在を「エジプト考古学博物館（カイロ）」とする。古い記録なので、今 GEM にあるかは【未確認】。
- 話の入口：ツタンカーメンの即位名「ネブケペルウラー」は、胸飾りの宝石でそのまま書かれている。
- 問い：胸飾りの真ん中の、青い石のフンコロガシ（スカラベ）は、王の名のどの部分か。
- 種明かし：「ケペル（生まれ出る）」。フンコロガシの下の3本の線は複数の印、前足の間の赤い円盤は太陽の「ラー」、いちばん下の籠は「ネブ（主）」。金の翼が名をぐるりと包んで守る。赤い円盤は、フンコロガシが転がす卵入りの玉を、太陽に見立てたもの。
- 3択の案：
  - 正解：「ケペル（生まれ出る）」の音と意味
  - 誤り：王の家族の紋章
  - 誤り：「夜」を表す印
- 出典：
  - The Global Egyptian Museum / Pectoral of Tutankhamun with the Winged Scarab / https://www.globalegyptianmuseum.org/detail.aspx?id=14836 / 2026-12-13 / documented_fact / 即位名「Neb-kheprew-re」を表す。ラピスラズリのスカラベ＝ケプリ、その下に複数の3本線、カーネリアンの日輪＝ラー（自然界では卵を入れて転がす糞の玉に当たる）、トルコ石の籠＝ネブ。金の翼が名を包んで守る。所在 Egyptian Museum Cairo、JE 61888。
- 注：Griffith の記録には別の胸飾り（256uuu、JE 61891、GEM 500）もあるが、JE の番号が違うので同じ物ではない。どの胸飾りを場面に出すかは、展示を確かめてから決める。
- 台詞の芽：「この青いフンコロガシと赤い丸と籠で、王さまの名前になるの。宝石で書いたサイン」

### G18 頭がフンコロガシの、朝の太陽の神ケプリ
- 観光地：
  - ルクソール `valley_of_kings`：夜明けの太陽の場面。どの墓のどの壁を指すかは【未確認】。
  - ルクソール `balloon`：日の出の場面の雑談に。
  - ルクソール `karnak`：スカラベの像。既存のクイズは「回る習わし」なので、ここは「なぜフンコロガシか」だけを話す。
- 話の入口：頭がまるごとフンコロガシの神がいる。朝の太陽の神ケプリ。
- 問い：なぜ、朝の太陽の神がフンコロガシなのか。
- 種明かし：フンコロガシが糞の玉を転がす姿を、太陽の玉を空へ押し上げる姿に重ねたから。名前のケプリは「なる・生まれ出る（ḫpr）」という言葉から来ている。冥界の書アムドゥアトの最後の第12時には、生まれ変わったケプリが太陽の舟の舵を取る。名前は、スカラベの文字に音の文字を添えて書く（G09 の送り仮名の実例）。セティ1世の石棺にも、スカラベが生まれたての太陽を支える場面がある。
- 3択の案：
  - 正解：糞の玉を転がす姿が、太陽を押し上げる姿に見えたから
  - 誤り：夜になると光る虫だと思われていたから
  - 誤り：砂漠でいちばん強い生き物とされたから
- 出典：
  - Wikipedia / Khepri / https://en.wikipedia.org/wiki/Khepri / 2026-12-13 / interpretation（重ね合わせ）・documented_fact（名の語源）/ ḫpr「develop / come into being」。糞の玉を転がす姿。「In hour twelve of the Amduat, a newly reborn Khepri helms the solar barque」。
  - Wikipedia / Egyptian hieroglyphs / https://en.wikipedia.org/wiki/Egyptian_hieroglyphs / 2026-12-13 / documented_fact / ケプリの綴りは ḫ＋p＋ḫpr＋r＋j。
  - Sir John Soane's Museum / Sarcophagus of Seti I（M470）/ https://collections.soane.org/object-m470 / 2026-12-13 / documented_fact / 最後の場面で、ヌンが水から太陽の舟を持ち上げる。舟の上でイシスとネフティスがスカラベを掲げ、スカラベが「newly risen, newly born sun」を支える。
- 注：`journey.ink` の用語「スカラベ」の説明にケプリが出る。心臓のスカラベ（死者の書30B章。裁きで心臓が不利な証言をしないように）は Wikipedia（Heart scarab）で確かめたが、博物館の頁が開けなかったので、ここでは扱わない。
- 台詞の芽：「頭がフンコロガシの神さま、ケプリ。玉を転がすみたいに、朝の太陽を押し上げるの」

### G19 夕日を飲み込み、朝日を産む天井の女神
- 観光地：ルクソール `valley_of_kings`、ラムセス6世の墓（KV9）の天井（券は G01）。`balloon`、`nile_felucca` の夕方・夜明けの雑談にも。
- 話の入口：KV9 の天井いっぱいに、体を弓なりに伸ばした女神がいる。空の女神ヌト。
- 問い：ヌトは、夕方の太陽をどうするか。
- 種明かし：夕方に飲み込み、夜のあいだ体の中を旅させ、朝に産む。KV9 では、天井の昼の書と夜の書をヌトが囲み、玄室の天井にはヌトが二人並ぶ。王も太陽と同じように、夜明けに生まれ変わることを願った。
- 3択の案：
  - 正解：飲み込んで、朝にまた産む
  - 誤り：夜のあいだ、腕に抱いて眠らせる
  - 誤り：星に分けて、空にまく
- 出典：
  - British Museum（学校向けの手引き）/ https://eportfolios.capilanou.ca/judysnaydon/wp-content/uploads/sites/7204/2019/09/E-Handout-British-Museum-Hieroglyphs-Guide.pdf / 2026-12-13 / legend / ヌトは「swallowed the sun every night (sunset) and gave birth to it in the morning (dawn)」。
  - 観光考古省 / Tomb of Ramesses VI (KV9) / https://egymonuments.gov.eg/en/monuments/tomb-of-ramesses-vi-kv9 / 2026-12-13 / documented_fact / 天井はすべて天文の図。王は太陽神のように夜明けに生まれ変わる。
  - Wikipedia / KV9 / https://en.wikipedia.org/wiki/KV9 / 2026-12-13 / documented_fact / 昼の書・夜の書をヌトが囲む。玄室の天井に二重のヌト。前室は「二つの真理の間」で、死者の書の124〜127章と129章。
- 台詞の芽：「天井の女神、夕日を飲んで、朝に産むの。だから毎朝の太陽は、生まれたて」

### G20 壁に広げた巻物（トトメス3世の墓）
- 観光地：ルクソール `valley_of_kings`。トトメス3世の墓（KV34）の公開は【未確認】（観光考古省の頁は開けなかった）。ツタンカーメンの墓（KV62）の玄室の壁は今も墓にある（EGP 700）。
- 話の入口：トトメス3世の墓は崖の高い所にあり、壁は古い紙のような色をしている。
- 問い：KV34 の玄室の壁の冥界の書（アムドゥアト）では、神々はどんな姿で描かれているか。
- 種明かし：棒のような線の、簡単な人の形。黄ばんだパピルスに似せた地に、巻物用の崩した書体で文字が書いてある。巻物を、そのまま壁に広げて貼ったように見える。玄室そのものがカルトゥーシュ（王の名の輪）の形で、そういう形の玄室は王の墓でこれが初めて。アムドゥアトが全部そろった写しとしても、いちばん古い。ツタンカーメンの墓の飾りは玄室だけで、アムドゥアトからは一場面だけ（西の壁の12匹のヒヒ）。
- 3択の案：
  - 正解：棒のような線で描いた、簡単な姿
  - 誤り：一人ずつ金箔を貼った姿
  - 誤り：等身大の、色あざやかな浮き彫り
- 出典：
  - Wikipedia / KV34 / https://en.wikipedia.org/wiki/KV34 / 2026-12-13 / documented_fact / 黄みを帯びた地（古いパピルスに似せた）に、アムドゥアトの初期の版。神々は「simple (almost naive) stick figures」で、文字は巻物用の崩したヒエログリフ。玄室はカルトゥーシュの形で、王の墓では最初。ラーの連禱もある。
  - Wikipedia / Amduat / https://en.wikipedia.org/wiki/Amduat / 2026-12-13 / documented_fact・interpretation / 完全なアムドゥアトの最古の写し。楕円の玄室は、カルトゥーシュか、ソカルの洞穴を表すとする解釈がある。
  - 観光考古省 / Tomb of Tutankhamun / https://egymonuments.gov.eg/monuments/tomb-of-tutankhamun/ / 2026-12-13 / documented_fact / 飾りは玄室の壁だけ。アムドゥアトからは一場面だけ。外国人 EGP 700。
  - Wikipedia / KV62 / https://en.wikipedia.org/wiki/KV62 / 2026-12-13 / documented_fact / 西の壁にアムドゥアトの12匹のヒヒ。
- 注：KV34 の「木の姿のイシスが王に乳を与える」場面は、信頼できる頁で確かめられなかった【未確認】。Theban Mapping Project の頁は開けなかった。
- 台詞の芽：「この壁、巻物を広げて貼ったみたいでしょ。神さまも、棒みたいな線で描いてある」

### G21 職人の天国は、畑仕事
- 観光地：
  - ルクソール `deir_el_medina`。de.wikivoyage（2024年11月時点）は、墓とハトホル神殿の券を LE 220 とする。センネジェムの墓（TT1）とインヘルカウの墓（TT359）はこの券で入れる。パシェドゥの墓（TT3）は別の券で、写真は禁止。今の値段と公開は【未確認】。
  - センネジェムの墓の木の扉は、カイロのエジプト考古学博物館にある（wikivoyage）。今の展示場所は【未確認】。
  - センネジェムの石棺は、観光考古省によれば国立エジプト文明博物館（`nmec`）にある。
- 話の入口：王の墓を掘った職人も、自分の墓を絵で飾った。
- 問い：センネジェムの墓の壁で、死後の楽園「葦の原」に着いた夫婦は、何をしているか。
- 種明かし：畑を耕し、麦を刈っている。天国でも畑仕事がある。だから墓に、身代わりの小さな人形（ウシャブティ）を入れた。仕事に呼ばれると「ここにおります」と答えて代わりに働く。墓によっては、一年の日の数の人形に、見張り役を足して入れた。扉の内側では、夫婦が盤のゲームのセネトをしている。死者の書の17章には、死者が見えない相手とセネトをする場面がある。戸口には、太陽神ラーが「大きな猫」になって蛇アペプの首を切る絵がある。インヘルカウの墓にも、猫が蛇を退治する絵がある。
- 3択の案：
  - 正解：畑を耕し、麦を刈っている
  - 誤り：王の墓の壁に、絵を描いている
  - 誤り：王の宴で、踊っている
- 出典：
  - Wikipedia / TT1 / https://en.wikipedia.org/wiki/TT1 / 2026-12-13 / documented_fact / 葦の原（Aaru）で夫婦が耕し、刈り入れる。扉の内側でセネト。戸口の左に地平線の二頭の獅子（アケル）、右に「The Great Cat」のラーがアペプの首を切る。1886年1月に地元の人が見つけた、手つかずの玄室。
  - Wikipedia / TT359 / https://en.wikipedia.org/wiki/TT359 / 2026-12-13 / documented_fact / インヘルカウの墓。門の書、王の名の列、猫のラーがアポピスを殺す場面。
  - Wikipedia / Senet / https://en.wikipedia.org/wiki/Senet / 2026-12-13 / documented_fact / 死者の書17章で、死者が見えない相手とセネトをする。ツタンカーメンの墓にもセネトがあった。
  - Art Institute of Chicago（API の作品データ, object 120268）/ Shabti / https://api.artic.edu/api/v1/artworks/120268 / 2026-12-13 / documented_fact / シャブティは呼ばれると「Here I am」と答えて働く。墓によっては一年の日ごとに1体、加えて36の見張り役。
  - 観光考古省 / Senndjem Sarcophagus / https://egymonuments.gov.eg/collections/senndjem-sarcophagus-6 / 2026-12-13 / documented_fact / 国立エジプト文明博物館にある。デイル・エル＝メディーナの彼の墓から。第19王朝。
  - Wikivoyage（ドイツ語）/ Deir el-Madīna / https://de.wikivoyage.org/wiki/Deir_el-Mad%C4%ABna / 2026-12-13 / documented_fact（2024年11月時点）/ 券は中央の売り場で LE 220（学生110）。TT1 と TT359 を含む。TT3 は別券。撮影禁止。センネジェムの扉はカイロのエジプト考古学博物館にある。
- 注：既存のクイズ（穀物の給料・ストライキ・欠勤簿）と重ならないよう、墓の絵の中身に絞った。TT1 の扉の絵に「相手」が描かれているかは、開いた頁では分からない【未確認】。「見えない相手」は死者の書17章の話として言う。TT3 の壁の中身は、開いた頁では確かめられなかった。
- 台詞の芽：「天国に行っても畑仕事。だから、代わりに働いてくれる小さな人形を一緒に入れたの」

### G22 文字を発明した神に、王が言い返した
- 観光地：ルクソール `karnak`（話の王タムスは「テーベの王、アモンと呼ばれる」）。カイロ `egyptian_museum` のトトの像の前でも使える（展示は【未確認】）。
- 話の入口：エジプトでは、文字はトキの頭の神トトが授けたものとされた。
- 問い：プラトンの書いた話で、トトが文字を見せたとき、テーベの王タムスは何と言ったか。
- 種明かし：「文字は人を忘れっぽくする。これは記憶の薬ではなく、思い出すきっかけの薬だ」。ただし、これはソクラテスが語る作り話。聞いていたパイドロスも「エジプトの話でも何でも、簡単に作るね」と言っている。
- 3択の案：
  - 正解：人を忘れっぽくすると心配した
  - 誤り：神官だけに使わせよと命じた
  - 誤り：石ではなく紙に書けと言った
- 出典：
  - Perseus Digital Library / Plato, Phaedrus 274c–275b（H. N. Fowler 訳, 1925）/ https://www.perseus.tufts.edu/hopper/text?doc=Perseus%3Atext%3A1999.01.0174%3Atext%3DPhaedrus%3Apage%3D274 / 2026-12-13 / legend（プラトンの作り話）/ ナウクラティスの神テウト（トキが聖鳥）が文字を発明。テーベの王タムス（神アモン）は、文字は忘れっぽさを生み、「an elixir not of memory, but of reminding」だと答える。275b でパイドロスが「Socrates, you easily make up stories of Egypt or any country you please」と言う。
  - British Museum（学校向けの手引き）/ https://eportfolios.capilanou.ca/judysnaydon/wp-content/uploads/sites/7204/2019/09/E-Handout-British-Museum-Hieroglyphs-Guide.pdf / 2026-12-13 / legend / 知恵の神トトが、書く知識を授けたとされた。
  - Fitzwilliam Museum / Writing / https://schools.fitzmuseum.cam.ac.uk/wp-content/uploads/2022/03/fs_writing.pdf / 2026-12-13 / documented_fact / ヒエログリフは「god's words」と呼ばれた。トトは書記の神。
- 注：エジプトの伝承そのものではなく、ギリシャの哲学者の書いた話。台詞でもそう言う。
- 台詞の芽：「文字を作った神さまに、王さまが『みんな忘れっぽくなる』って言い返したんだって。今のスマホみたい」

### G23 顔の向いている方から読む
- 観光地：どこでも。ルクソール `karnak`・`temple`、カイロ `egyptian_museum` で、目の前の文字を指して。
- 話の入口：ヒエログリフは、右からも左からも、縦にも横にも書く。
- 問い：どちらから読めばいいかは、何で分かるか。
- 種明かし：人や鳥の顔が向いている側から読み始める。顔は文の始まりの方を向く。上の段が先に来る。ふつうは右から左だが、場所に合わせて向きを変える。絵の横の説明の字は、その人物の方を向く。途中で向きが変わることもある。
- 3択の案：
  - 正解：人や鳥の顔が向いている側から
  - 誤り：いつも左から
  - 誤り：いちばん大きな字から
- 出典：
  - Wikipedia / Egyptian hieroglyphs / https://en.wikipedia.org/wiki/Egyptian_hieroglyphs / 2026-12-13 / documented_fact / 行や列は上が先。左から右はまれで、ふつうは右から左（エジプト人の好んだ向き）。向かい合う記号の向きで読む順が分かる。
  - British Museum（学校向けの手引き）/ https://eportfolios.capilanou.ca/judysnaydon/wp-content/uploads/sites/7204/2019/09/E-Handout-British-Museum-Hieroglyphs-Guide.pdf / 2026-12-13 / documented_fact / 動物や人は文の始まりを向く。「Text could be read in any direction, sometimes changing part way through」。
  - Fitzwilliam Museum / Writing / https://schools.fitzmuseum.cam.ac.uk/wp-content/uploads/2022/03/fs_writing.pdf / 2026-12-13 / documented_fact / 動物は文の始まりを向く。絵の説明の字は、その人物の方を向く。
- 注：Fitzwilliam の資料は「usually read from left to right but not always」と書き、Wikipedia の「ふつうは右から左」と食い違う。だから「ふつうはどちらからか」はクイズにしない。依頼にあった「戸口の左右で鏡のように向かい合う碑文」は、開いた頁で確かめられなかった【未確認】。
- 台詞の芽：「鳥の顔がこっち向いてるでしょ。だから、こっちから読むの」

### G24 ラムセスは、当時「リアメセサ」？
- 観光地：カイロ `gem`（入口のラムセス2世の巨像）。既存の「三度引っ越した像」のクイズの後に、名前の話として。ルクソール `temple`・`karnak` のラムセス2世の像でも使える。
- 話の入口：ヒエログリフは母音を書かない。だから「ラムセス」「ラメセス」は、学者の決めた読み方。
- 問い：ヒッタイトの都で見つかった楔形文字の手紙では、ラムセス2世の名はどう書かれていたか。
- 種明かし：「リアメセサ」に近い音。外国の文字は母音も書くので、当時の発音の手がかりになる。名前の意味は「ラーが彼を生んだ、アメンに愛された者」。ギリシャ語では「オジマンディアス」と呼ばれた。これは即位名「ウセルマアトラー」の前の部分から来ている。
- 3択の案：
  - 正解：リアメセサ
  - 誤り：ラムセス（今の呼び方と同じ）
  - 誤り：ラーメス
- 出典：
  - Wikipedia / Ramesses II / https://en.wikipedia.org/wiki/Ramesses_II / 2026-12-13 / documented_fact / ハットゥシャの楔形文字の手紙は「Riamessesa」を示す。称号の全体は「Wasmuriya Satepnaria Riamessesa Maiamana」。ノメン Rꜥ-ms-sw mrj-Jmn「Rê is the one who bore him, beloved of Amun」。ギリシャ語のオジマンディアスは Usermaatre Setepenre から。
- 注：依頼にあった「Riamašša」の形は、開いた頁では見つからなかった。宮川創さんの動画「実は“ラメセス”とは読まなかった!?」は見られず、文章の版も見つからなかった（未開封）。名の綴りでは、アメンの名を先に書いている（G05 と同じ）。
- 台詞の芽：「当時の外国の手紙だと『リアメセサ』。ラムセスって、実は今の呼び方なんだよ」

### G25 コプト語に残る、ファラオの言葉
- 観光地：カイロ `coptic_cairo`。
- 話の入口：コプト教会の礼拝では、今もファラオの時代の言葉の子孫が唱えられている。
- 問い：コプト語は、どの文字で書かれるか。
- 種明かし：ギリシャ文字に、エジプトの崩し字（デモティック）から取った7文字を足したもの。「コプト」は「エジプト」と同じ言葉から来ている（ギリシャ語アイギュプトス→アラビア語キブト）。「ファラオ」はもともと「大きな家」（pr-ꜥꜣ）で、王宮から王を指すようになった。生命の印アンクは、コプトの十字（取っ手つきの十字）になった。シャンポリオンが解読できたのも、コプト語を学んでいたから（G11）。
- 3択の案：
  - 正解：ギリシャ文字に、エジプトの崩し字から取った7文字を足したもの
  - 誤り：アラビア文字
  - 誤り：ヒエログリフを、そのまま簡単にしたもの
- 出典：
  - Wikipedia / Coptic language / https://en.wikipedia.org/wiki/Coptic_language / 2026-12-13 / documented_fact / 今も典礼の言葉（ボハイラ方言）。ギリシャ文字に、デモティック由来の7文字。Gyptios からアラビア語 qibṭ。借用語の例：adobe（tōbe→アラビア語 ṭūba）、oasis、ワニの timsāḥ（要出典の印つき）。
  - Wikipedia / Pharaoh / https://en.wikipedia.org/wiki/Pharaoh / 2026-12-13 / documented_fact / pr-ꜥꜣ「great house」。建物の名から、そこにいる王への敬称に変わった。
  - Wikipedia / Ankh / https://en.wikipedia.org/wiki/Ankh / 2026-12-13 / documented_fact / コプトの人々は、アンクを crux ansata（取っ手つきの十字）に取り入れた。
  - Collège de France（図録の抜粋）/ https://www.college-de-france.fr/sites/default/files/media/document/2022-09/Extrait-Catalogue-Champollion.pdf / 2026-12-13 / documented_fact / コプト語はギリシャ文字（にデモティック由来の記号を足したもの）で書いたエジプト語。「copte」はギリシャ語の Aigyptos から。最後のヒエログリフの碑文は394年（フィラエ）、最後のデモティックは452年。
- 注：既存のコプト地区のクイズ（吊り下げ教会・ゲニザ）とは重ならない。adobe などの借用語は Wikipedia で要出典の印が付いているので、クイズの正解にしない。
- 台詞の芽：「この教会のお祈りの言葉、ファラオの時代の言葉の子孫なんだって。字はギリシャ文字だけど」

### G26 カルナックの「植物の部屋」と、空いた壁の名前
- 観光地：ルクソール `karnak`。アク・メヌ（トトメス3世の祝祭殿）の「植物の部屋」と、コンス神殿。観光考古省の頁で、カルナックの券は外国人 EGP 600（野外博物館を含む）。植物の部屋に入れるかは【未確認】。
- 話の入口：トトメス3世は、遠征の先で見た珍しいものを、神殿の壁に彫らせた。
- 問い：アク・メヌの「植物の部屋」の壁に彫られているのは、何か。
- 種明かし：遠征で王が目にした、外国の珍しい草花と生き物。同じ神殿の「祖先の部屋」には、王の先祖にあたる61人の王が並んで座る。南西のコンス神殿（月の神コンス。アメンとムトの子）は、ラムセス3世が建て始めた。後の王や大神官たちが、空いていた広い壁に自分の名と姿を入れていった、という見方もある。
- 3択の案：
  - 正解：遠征で王が見た、外国の珍しい草花と生き物
  - 誤り：神殿の庭の野菜の育て方
  - 誤り：ナイルの魚の名前の一覧
- 出典：
  - Digital Karnak（UC Santa Cruz）/ Akhmenu / https://digitalkarnak.ucsc.edu/akhmenu/ / 2026-12-13 / documented_fact / 「Depictions of exotic flora and fauna sighted by the king on his military campaign are inscribed onto the walls of the famous "botanical room"」。「hall of ancestors」に61人の王。治世23年に建て始め、7年後に完成。いくつかの部屋の飾りは、アレクサンドロス大王の時代に変えられた。
  - Digital Karnak / Khonsu Temple / https://digitalkarnak.ucsc.edu/khonsu-temple/ / 2026-12-13 / documented_fact・interpretation / ラムセス3世が、子どもの神コンスの神殿を建て始めた。後の王と大神官が「took advantage of the large blank spaces to apply their names and images」とする学者と、別の見方の学者がいる。
  - 観光考古省 / Karnak / https://egymonuments.gov.eg/en/archaeological-sites/karnak / 2026-12-13 / documented_fact / イペト・スウト。トトメス3世のアク・メヌ、コンス神殿、オペト女神（カバの女神）の神殿、聖なる池。券。
  - Wikipedia / Temple of Khonsu / https://en.wikipedia.org/wiki/Temple_of_Khonsu / 2026-12-13 / documented_fact / 月の神コンス（アメンとムトの子）の神殿。
- 注：既存のカルナックのクイズ（スカラベの像、オベリスク、カシェット、南北の軸）とは重ならない。依頼の「羊の頭のスフィンクスの並木」は、開いた頁で、台詞に使える小話まで確かめられなかった。
- 台詞の芽：「この壁の草、王さまが遠征先で見た外国の植物なんだって。三千年前の植物図鑑」

### G27 オペト祭の舟と、今のお祭りの舟
- 観光地：ルクソール `temple`。大列柱廊のオペト祭の場面（観光考古省によれば、ツタンカーメンとホルエムヘブが仕上げた）。神殿の上のアブー・ル・ハッガーグのモスク。外国人 EGP 500。
- 話の入口：年に一度、カルナックの神々の像が舟に乗せられ、ルクソール神殿まで運ばれた（オペト祭）。
- 問い：今のルクソールで、聖者アブー・ル・ハッガーグの祭り（マウリド）のとき、町を練り歩くのは何か。
- 種明かし：舟。その行列がオペト祭の舟の行列によく似ているので、古い祭りの名残だと言う人もいる（解釈で、つながりは確かめられていない）。
- 3択の案：
  - 正解：舟
  - 誤り：牛
  - 誤り：大きな石のスカラベ
- 出典：
  - 観光考古省 / Luxor Temple / https://egymonuments.gov.eg/monuments/luxor-temple/ / 2026-12-13 / documented_fact / 神殿はオペト祭のためにカルナックを向く。大列柱廊のオペトの場面は、ツタンカーメンとホルエムヘブが仕上げた。外国人 EGP 500。
  - Digital Karnak / Processional Routes and Festivals / https://digitalkarnak.ucsc.edu/processional-routes-and-festivals/ / 2026-12-13 / documented_fact / オペト祭の行列の道。
  - Wikipedia / Opet Festival / https://en.wikipedia.org/wiki/Opet_Festival / 2026-12-13 / interpretation / 「The ancient festival survives in the present-day feast of Sheikh Yūsuf al-Haggāg」と言い切る書き方。
  - Wikipedia / Abu Haggag Mosque / https://en.wikipedia.org/wiki/Abu_Haggag_Mosque / 2026-12-13 / interpretation / マウリドの舟の行列は「strongly reminiscent of the Opet」。
- 注：既存のクイズに、モスクの高い扉と、カルナックの南北の軸（答えにオペト祭が出る）がある。ここは「今の祭りの舟」に絞る。Wikipedia の Opet Festival の頁は「生き残っている」と言い切るが、台詞では「似ていると言う人もいる」にとどめる。
- 台詞の芽：「今も、お祭りで舟を担いで回るの。昔の神さまの舟の行列に似てる、って言う人もいる」

### G28 ろくろで作られた女王と、扉の陰の役人
- 観光地：ルクソール `hatshepsut`。中段の北西の柱廊に、誕生の場面がある（外国人 EGP 440）。センエンムトの姿が「扉の陰」のどこにあり、今見られるかは【未確認】。カイロ `giza_pyramids`（クフ王の本名）にもつながる。
- 話の入口：女王ハトシェプストは、自分が神の子だという物語を壁に彫らせた。
- 問い：誕生の場面で、ろくろを回して子どもの体を作っている神は誰か。
- 種明かし：羊の頭の神クヌム。ろくろと粘土で人の体を作り、母の胎に入れる陶工の神で、妻はカエルの女神ヘケト。この種類の場面では、ここがいちばん古い。クヌムはクフ王の本名「クヌム・クフウイ（クヌムがわたしを守る）」にも入っている。神殿を設計したセンエンムトは、神殿の扉の陰に、自分の名と姿を置くことを許された。
- 3択の案：
  - 正解：羊の頭の神クヌム
  - 誤り：ジャッカルの頭の神アヌビス
  - 誤り：トキの頭の神トト
- 出典：
  - Wikipedia / Mortuary Temple of Hatshepsut / https://en.wikipedia.org/wiki/Mortuary_Temple_of_Hatshepsut / 2026-12-13 / documented_fact / 北西の柱廊に、アメン・ラーとしてのトトメス1世とアフメスから女王が生まれる場面。「This is the oldest known scene of its type」。南西の柱廊はプント。中段にハトホルとアヌビスの祠。
  - Wikipedia / Khnum / https://en.wikipedia.org/wiki/Khnum / 2026-12-13 / legend（神話）・documented_fact（名）/ 羊の頭。象徴はろくろ。妻にヘケトら。「Using a potter's wheel and clay, he fashioned these entities and placed them within their mothers' wombs」。クフの本名 Khnum-Khufwy「Khnum is my Protector」。
  - Wikipedia / Senenmut / https://en.wikipedia.org/wiki/Senenmut / 2026-12-13 / documented_fact（扉の陰の姿）・hypothesis（恋人説）/ 「allowed Senenmut to place his name and an image of himself behind one of the main doors」。いちばん古い天文の天井は、彼の墓（TT353）にある。
  - 観光考古省 / Hatshepsut Temple / https://egymonuments.gov.eg/monuments/hatshepsut-temple/ / 2026-12-13 / documented_fact / 設計はセンエンムト。中段の柱廊の左にプントの遠征。神の誕生の場面がある。
- 注：既存のクイズに「アメンヘテプ3世の本当の父」（ルクソール神殿の誕生の場面）と「葬祭殿の設計者はセンエンムト」がある。ここは父を問わず、ろくろの神に絞り、センエンムトは設計者のクイズの後の続きとして使う。女王の恋人だったという説は、学者の推測にすぎないので言い切らない（キャラクターの台詞で冗談めかすかは制作者が決める）。
- 台詞の芽：「ろくろを回してるのは羊の頭の神さま。女王の体は、焼き物みたいに作られたことになってる」

---

## 落とした話題と、確かめられなかったこと

- **ルクソール神殿のアレクサンドロス大王の祠**（依頼の B14）：Wikipedia の記述に要出典の印が付いていた。Minas-Nerpel の論文PDFは開けなかったので、話題にしなかった。Digital Karnak では、カルナックのアク・メヌの部屋の飾りがアレクサンドロスの時代に変えられたことまでは確かめた（G26）。
- **プントの女王の浮き彫り**（B12）：プントは既存のクイズにあり、元の石の場所（カイロにあるか）も確かめられなかった。
- **子どものラムセスとホルン神の像（名を絵で書いた像）**：エジプト考古学博物館の頁が開けなかった。JE の番号が資料によって違った（未開封の検索結果のみ）。
- **カノプスの厨子の四女神**（B19）：Griffith の記録 266（JE 60686、GEM 9）で、イシス・ネフティス・ネイト・セルケトの像が付いていることは確かめた。ただ、小話の種明かしにできる資料を開けなかったので、話題にしなかった。展示の目印には使える。
- **心臓のスカラベ**：Wikipedia（死者の書30B章）では確かめたが、博物館の頁は開けなかった（G18 の注）。
- **ヒエログリフの読み方の動画（河江さん・宮川創さん）**：見られなかった。
- **Theban Mapping Project・大英博物館・メトロポリタン美術館**：アクセス制限で開けなかった。墓の公開の状況は、観光考古省の頁の券の欄と、既存の調べから見た。
- **今の公開と展示が【未確認】のもの**：KV34、ウナスとテティの玄室、ティ・カゲムニ・プタハヘテプのマスタバ、KV17 の脇の部屋、ハトシェプスト葬祭殿のハトホルの祠、アク・メヌの植物の部屋、タハリールの博物館のナルメルのパレットとロゼッタ・ストーンの複製、GEM の玉座・厨子・胸飾り（GEM の番号があることまでは確かめた）、センネジェムの扉。

## 観光地 → 使える話題

| 観光地（場所のファイル） | 使える話題 |
|---|---|
| カイロ `saqqara` | G02, G06, G07, G12 |
| カイロ `serapeum` | G15 |
| カイロ `giza_pyramids` | G14, G28（クフの本名） |
| カイロ `great_sphinx` | G14, G10（既存のカルトゥーシュの場面の続き） |
| カイロ `sound_and_light` | G14 |
| カイロ `egyptian_museum`（タハリール） | G16, G11, G17, G21（センネジェムの扉）, G09, G23, G22 |
| カイロ `gem` | G05, G03, G08, G17, G24, G21（セネト） |
| カイロ `nmec` | G21（センネジェムの石棺） |
| カイロ `coptic_cairo` | G25, G11 |
| カイロ `khan_el_khalili` | G10 |
| ルクソール `valley_of_kings` | G01, G03, G04, G08, G19, G20, G18, G05（KV62） |
| ルクソール `deir_el_medina` | G21 |
| ルクソール `hatshepsut` | G13, G28 |
| ルクソール `karnak` | G26, G22, G18, G23 |
| ルクソール `temple`（ルクソール神殿） | G27, G23, G24 |
| ルクソール `memnon` | G01（KV9 をメムノンの墓と思った旅人） |
| ルクソール `balloon`・カイロ `nile_felucca` | G18, G19（日の出・夕日の雑談） |
| 移動・宿の場面（どこでも） | G09, G23, G24, G12 |
