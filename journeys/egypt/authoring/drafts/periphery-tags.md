# エジプト編 台本に付ける札の一覧（旅の図鑑・旅のことば・アルバムの写真）（2026-11-29）

周りの仕上げの担当が作った一覧です。台本の編集が終わった後に、この一覧のとおり `journeys/egypt/content/stories/places/*.ink` に札を足します。

- 行番号は、コミット `23d2391` の時点の行です。編集で動くので、**引用の文で行を探します**（文が変わっていたら、同じ意味の行に置く）。
- 札は、その台詞・地の文の行の**すぐ上に、行と同じ字下げで**置きます（CONTENT_GUIDE「旅の図鑑の言葉」6）。選択肢の文には置きません。
- 置いた後は `git diff` で、足したのが札の行だけかを確かめます。1行のカードは `# term:` と `# local_word:` 合わせて2枚まで。
- 分かれ道（`{ cond… }`・クイズの正解／不正解・選択肢）では、それぞれの道に置きます（ビルドは注意を出しません）。
- 言葉の中身は `journeys/egypt/content/glossary/terms.json`・`learning/local-words.json`（コミット `7ee2c9d`）。

---

## 1. 旅の図鑑の言葉 `# term:`（31語）

### クイズの答えとの関係（先に読む）

| 言葉 | 気をつけること |
| --- | --- |
| `eg_term_imhotep`・`eg_term_djoser` | サッカラの1問目の答え（ジェセル王の大臣で設計者）に当たる。**1問目に答えた後の行にだけ**置く（正解・不正解の両方の道） |
| `eg_term_obelisk` | 説明はルクソール神殿の2本だけ。シタデルの1問目・ルクソールのフィナーレの2問目の答え（パリ・フランスの持ち物）は書いていない。シタデルでは1問目の後の行にだけ置く |
| `eg_term_thutmose_iv` | ルクソールのフィナーレの4問目（アメンヘテプ3世の父）の答えは書いていない。ルクソール神殿では4問目の後の行にだけ置く |
| `eg_term_casing_stone` | ギザのフィナーレの1問目の答え（トゥーラの白い石灰岩）を避けて、石の産地と色を書いていない。ギザでは1問目の後の行にだけ置く |
| `eg_term_scarab`・`eg_term_heart_scarab` | カルナックの1問目の答え（7回まわる習わしは新しい）は書いていない |
| `eg_term_howard_carter` | 王家の谷の1問目（日誌の言葉）・博物館の2問目（tommy-rot）の答えは書いていない。宿の馬の名「カーター」で札が出ないよう `mentionsJa: []` にした。**ルクソールの宿の到着の行（馬の名）には置かない** |
| `eg_term_amun` | ルクソールのフィナーレの4問目の答え（アメン・ラーが父）に触れない説明にした |

### 置く行

| 言葉ID | ファイル（knot） | 行 | 引用 | 備考 |
| --- | --- | --- | --- | --- |
| `eg_term_ahwa` | `eg_cairo_khan_el_khalili.ink`（`eg_cairo_khan_el_khalili_guide`） | 35 | どこかのアフワから、ラジオの歌が流れてくる。 | 旅のことば `eg_cairo_word_ahwa` は寄り道の行（下の2） |
| `eg_term_ahwa` | 同（`eg_cairo_khan_ahwa`） | 309 | 有名なカフェの前は、席が空くのを待つ人でいっぱいだった。一本入った路地に、小さなアフワがある。 | 案内を読まずに寄り道だけ見る道のため |
| `eg_term_fanous` | 同（`eg_cairo_khan_fanous`） | 56 | ファヌース。ランタンのことだよ。 | 同じ行に `# local_word: eg_cairo_word_fanous`（2枚） |
| `eg_term_galabeya` | `eg_cairo_cloth_shop.ink`（`eg_cairo_cloth_shop_intro`） | 27 | ハナーンよ。ここで、ガラベーヤを売ってるの | 同じ行に `# local_word: eg_cairo_word_galabeya`。服を買うと `termIds` からも入る |
| `eg_term_galabeya` | `eg_luxor_karnak.ink`（`eg_luxor_main_karnak_battle`） | 52 | スカラベの台座のまわりを、灰色のガラベーヤの老人が歩いていた。 | ルクソールが先のとき。同じ行に `# term: eg_term_scarab` も置くなら2枚（下） |
| `eg_term_minaret` | `eg_cairo_azhar_park.ink`（`eg_cairo_date_azhar_park`） | 18 | 芝生の向こうに、城塞の丸屋根と、ミナレットがいくつも並んで見える。 | |
| `eg_term_minaret` | `eg_cairo_muizz_street.ink`（`eg_cairo_date_muizz_street`） | 26 | 丸屋根、細いミナレット、格子の窓。 | |
| `eg_term_minaret` | `eg_cairo_islamic_cairo.ink`（`eg_cairo_main_islamic_cairo_battle`） | 243 | スルタン・ハサンのモスクは、ミナレットが四本の計画だったそうです。 | 3問目の問いの前置き。説明は答え（倒れた）に触れない |
| `eg_term_minaret` | `eg_cairo_ibn_tulun.ink`（`eg_cairo_ibn_tulun_minaret`） | 270 | 屋根と屋根の向こうに、ミナレットがいくつも立っている。 | |
| `eg_term_minaret` | `eg_cairo_hotel.ink`（`eg_cairo_date_answer`） | 502 | 屋根の向こうに、ミナレットが何本も立っている。 | |
| `eg_term_alabaster` | `eg_cairo_citadel.ink`（`eg_cairo_citadel_guide`） | 28 | 壁も柱も、乳白色の石でできていた。アラバスターだ。 | |
| `eg_term_alabaster` | `eg_cairo_tour_dahshur.ink`（`eg_cairo_tour_dahshur_memphis`） | 157 | カード十一番。アラバスターのスフィンクスです | ツアーが先のとき |
| `eg_term_muhammad_ali` | `eg_cairo_citadel.ink`（`eg_cairo_citadel_guide`） | 35 | 奥に眠るのは、このモスクを建てたムハンマド・アリーだ。 | |
| `eg_term_sultan_hasan` | `eg_cairo_islamic_cairo.ink`（`eg_cairo_islamic_scarf`） | 19 | スルタン・ハサン・モスクの門の前で、靴を脱いで預ける。 | |
| `eg_term_sultan_hasan` | 同（`eg_cairo_islamic_cairo_guide`） | 90 | このモスクを建てさせたスルタンの名を取って、スルタン・ハサン・モスクと呼ばれている。 | 案内だけ読み直す道 |
| `eg_term_bab_zuwayla` | `eg_cairo_muizz_street.ink` | 81 | 大きな門が見えてきた。ズワイラ門だ。 | |
| `eg_term_dream_stele` | `eg_cairo_hotel.ink`（`eg_cairo_hotel_bar`） | 106 | 夢の碑文か。……わたしの本には、呪いしか出てこない | |
| `eg_term_dream_stele` | `eg_cairo_great_sphinx.ink`（`eg_cairo_main_great_sphinx_battle`） | 72 | 前脚の間に立つのが、夢の碑文。 | 説明は2問目の答え（扉の石の再利用）に触れない |
| `eg_term_dream_stele` | `eg_cairo_tour_dahshur.ink`（`eg_cairo_tour_dahshur_memphis`） | 163・170 | トトメス4世って……夢の碑文の王子？／ギザの大きなスフィンクスの足もとに、夢の石を建てた王です。 | `cond` の両方の道。同じ行に `eg_term_thutmose_iv`（2枚） |
| `eg_term_dream_stele` | `eg_luxor_hotel.ink`（`eg_luxor_arrival`） | 42 | 裏には、夢の碑文の一節と、何も書いていない余白。 | ルクソールが先のとき |
| `eg_term_dream_stele` | `eg_luxor_depart.ink`（`eg_luxor_depart_edmund`） | 185 | 夢の碑文の、割れた後半の話 | |
| `eg_term_horus` | `eg_cairo_great_sphinx.ink`（`eg_cairo_great_sphinx_guide`） | 30 | スフィンクスは太陽の神、地平線のホルスと見なされました。 | |
| `eg_term_thutmose_iv` | `eg_cairo_tour_dahshur.ink`（`eg_cairo_tour_dahshur_memphis`） | 159 | アメンヘテプ2世か、トトメス4世の時代に彫られたものだろう | |
| `eg_term_thutmose_iv` | `eg_luxor_valley_of_kings.ink`（`eg_luxor_valley_of_kings_guide`） | 109 | ……ない。トトメス四世のお墓。今日は、開いてないんだ | |
| `eg_term_thutmose_iv` | `eg_luxor_temple.ink`（`eg_luxor_finale_battle`） | 181 | トトメス4世……。待ってください。それ、夢の碑文の王子です | 4問目の後（両方の道が通る行） |
| `eg_term_amenhotep_iii` | `eg_luxor_memnon.ink` | 23 | 二体とも、アメンヘテプ三世の像だ。 | |
| `eg_term_amenhotep_iii` | `eg_luxor_temple.ink`（`eg_luxor_finale_battle`） | 169 | 王さまの、生まれたときの話だよ。アメンヘテプ3世。 | 説明は4問目の答えに触れない |
| `eg_term_ramesses_ii` | `eg_cairo_nmec.ink` | 40 | 名札の一つに、ラムセス2世の名があった。 | |
| `eg_term_ramesses_ii` | `eg_cairo_tour_dahshur.ink`（`eg_cairo_tour_dahshur_memphis`） | 129 | ラムセス2世です。もとは二体で一組の像でした。 | 写真の注記に場所（メンフィス）を書かず、GEM の1問目の答えを先に見せない |
| `eg_term_ptah` | 同 | 182 | カード十二番。メンフィスという名前は、この町の大神殿、プタハの神殿の名前から生まれました | ターレクの言い間違いの行。説明は神のことだけで、言い間違いを先に正さない |
| `eg_term_serdab` | `eg_cairo_saqqara.ink`（`eg_cairo_saqqara_guide`） | 120 | ピラミッドの北の側に回ると、斜めに傾いた石の箱があった。 | |
| `eg_term_djoser` | 同（`eg_cairo_main_saqqara_battle`） | 189・192 | （正解）……そうです。石で建てることを始めた、と伝えられる人。／（不正解）本物は、ジェセル王の大臣です。 | 1問目の後の両方の道。同じ行に `eg_term_imhotep`（2枚） |
| `eg_term_imhotep` | 同 | 189・192 | （同上） | |
| `eg_term_horemheb` | 同 | 328 | ホルエムヘブ。行くなら、名前を覚えておいてください。 | |
| `eg_term_horemheb` | `eg_luxor_valley_of_kings.ink`（`eg_luxor_main_valley_of_kings_battle`） | 236 | ホルエムヘブか。古いのを捨てて、ここへ来た。 | `cond` の中。ルクソールが先のとき |
| `eg_term_casing_stone` | `eg_cairo_tour_dahshur.ink`（`eg_cairo_tour_dahshur_bent`） | 263 | 外を覆っていた化粧石です。 | |
| `eg_term_casing_stone` | `eg_cairo_giza_pyramids.ink`（`eg_cairo_finale_battle`） | 77 | このピラミッドも、もとは外側を白い石で覆われていました | 1問目の後 |
| `eg_term_tutankhamun` | `eg_cairo_hotel.ink`（`eg_cairo_hotel_bar`） | 109 | 『ツタンカーメンの呪い』の、新しい本を書いている | |
| `eg_term_tutankhamun` | `eg_cairo_saqqara.ink`（`eg_cairo_main_saqqara_battle`） | 236 | ツタンカーメンの呪い、ってやつ | |
| `eg_term_tutankhamun` | `eg_cairo_egyptian_museum.ink`（`eg_cairo_egyptian_museum_guide`） | 41 | ツタンカーメンの宝も、ギザへ | |
| `eg_term_tutankhamun` | `eg_luxor_valley_of_kings.ink`（`eg_luxor_valley_of_kings_guide`） | 113 | 別の券の墓が書いてあった。ツタンカーメン王の墓。 | |
| `eg_term_howard_carter` | `eg_luxor_valley_of_kings.ink`（`eg_luxor_valley_edmund`） | 39 | カーターが、ろうそくで墓をのぞいた日だよ | |
| `eg_term_howard_carter` | 同（`eg_luxor_main_valley_of_kings_battle`） | 191 | カーターは、ろうそくで、扉の穴から中をのぞいた | |
| `eg_term_howard_carter` | `eg_luxor_depart.ink`（`eg_luxor_depart_edmund`） | 176 | カーターがろうそくをかざして、扉の穴をのぞいた日だ | |
| `eg_term_howard_carter` | `eg_cairo_giza_pyramids.ink`（`eg_cairo_finale_battle`） | 149 | カーターさんもそうだった。 | |
| `eg_term_mariette` | `eg_cairo_egyptian_museum.ink`（`eg_cairo_egyptian_museum_guide`） | 36 | マリエットさん。この博物館のもとを作った、フランスの考古学者だって | |
| `eg_term_felucca` | `eg_cairo_nile_felucca.ink` | 19 | 川岸の石段の下で、木の帆船が一艘、波に揺れていた。 | 台本に「ファルーカ」の語はない。台本の担当が語を足すなら、その行に |
| `eg_term_obelisk` | `eg_cairo_gem.ink`（`eg_cairo_gem_guide`） | 27 | 正門の前には、一本のオベリスクが、台の上に少し浮かせて据えてあった。 | |
| `eg_term_obelisk` | `eg_cairo_citadel.ink`（`eg_cairo_main_citadel_battle`） | 102・107 | （正解）そう。ルクソールの神殿の、石の柱だ。／（不正解）オベリスクだよ。 | 1問目の後の両方の道 |
| `eg_term_obelisk` | `eg_luxor_karnak.ink`（`eg_luxor_main_karnak_battle`） | 89 | 空を刺すような石の柱が立っていた。オベリスクだ。 | |
| `eg_term_obelisk` | `eg_luxor_temple.ink`（`eg_luxor_temple_walk`） | 24 | オベリスク……。あれ、一本だけ？ | |
| `eg_term_ram_sphinx` | `eg_luxor_karnak.ink`（`eg_luxor_karnak_guide`） | 17 | 羊の頭のスフィンクスが二列に並び、 | |
| `eg_term_scarab` | 同 | 35 | 池のほとりに、石でできた大きなスカラベがのっていた。 | |
| `eg_term_scarab` | 同（`eg_luxor_main_karnak_battle`） | 52 | スカラベの台座のまわりを、灰色のガラベーヤの老人が歩いていた。 | 案内を読まない道 |
| `eg_term_heart_scarab` | 同（`eg_luxor_karnak_scarab_stall`） | 248 | 字のあるのは、心臓のスカラベ。 | |
| `eg_term_amun` | `eg_luxor_hatshepsut.ink` | 32 | 本当の父はアメン神だ、と。 | |
| `eg_term_amun` | `eg_luxor_temple.ink`（`eg_luxor_finale_battle`） | 219・222 | （正解）こっちのアメンに会いに来たんだ／（不正解）年に一度のオペトの祭りで | 5問目の後の両方の道 |
| `eg_term_punt` | `eg_luxor_hatshepsut.ink` | 27 | 香りの国プントへの船旅だ。 | |
| `eg_term_false_beard` | 同 | 41 | あごの先に、細く長い付けひげ。 | |
| `eg_term_strabo` | `eg_luxor_memnon.ink` | 25 | 地理学者のストラボンがここを訪ね、 | |

### 写真がなく、今回 terms.json に入れなかった言葉（写真が届いたら足す）

`tourism/catalog.json` に、言葉そのものの写真もゆかりの写真もないので、入れていません（新しい写真は落とさない指示のため）。写真を足したら、下の説明で入れられます（説明はクイズの答えに触れていない）。

| 言葉ID（案） | 名前 | 分類 | 説明の案（lineJa） | 出典 | 置く行 |
| --- | --- | --- | --- | --- | --- |
| `eg_term_karkade` | カルカデ | food | ハイビスカスの赤いお茶。エジプトでは結婚の祝いを、これで乾杯する。 | 文化 S44 | `eg_cairo_citadel.ink` 222「カルカデ！　冷たいのがあるよ。」・`eg_cairo_khan_el_khalili.ink` 322・`eg_cairo_muizz_street.ink` 96 |
| `eg_term_taameya` | ターメイヤ | food | エジプトの豆の揚げ団子。ひよこ豆より、そら豆で作ることが多い。 | 文化 S40 | `eg_cairo_saqqara.ink` 35「俺の昼めしだ。ターメイヤ。」 |
| `eg_term_shai` | シャイ | food | 細いグラスで飲む紅茶。アフワでも、駅の売店でも出る。 | 文化 W24（「駅の売店」は台本の場面。出典で確かめるなら S45 のアフワまで） | `eg_cairo_khan_el_khalili.ink` 326・`eg_cairo_depart.ink` 406 |
| `eg_term_papyrus` | パピルス | thing | 葦の芯を縦横に重ねて叩いた紙。一度絶え、1962年に作り直された。 | 文化 S52 | `eg_cairo_great_sphinx.ink` 225「台地を下りた町の通りに、パピルスの店が何軒も並んでいた。」 |
| `eg_term_cartouche` | カルトゥーシュ | design | 王の名を囲む輪。名はフランス兵が弾の紙の包みに似ていると付けた。 | 文化 S55 | `eg_cairo_great_sphinx.ink` 290 |
| `eg_term_shisha` | シーシャ（別名：水たばこ） | thing | 水を通して煙を吸うたばこ。エジプトのふつうの呼び名はシーシャ。 | 文化 S46 | `eg_cairo_khan_el_khalili.ink` 311「隣の卓では、年配の客が水たばこの煙を」 |
| `eg_term_umm_kulthum` | ウンム・クルスーム | person | 20世紀のエジプトの歌手。毎月第一木曜に、何時間もの演奏会を開いた。 | 文化 S32 | `eg_cairo_khan_el_khalili.ink` 352 |

入れなかった言葉と理由：ヘブ・セド（サッカラの2問目の答え）、ゲニザ（コプト地区の2問目の答え）、オストラコン（王家の谷の3問目の答えの品。台本に語がない）、セルダブ以外の周壁の偽の扉（台本が説明していて「へー」の切り口が答えと重なる）、ナギーブ・マフフーズ（ハーン・ハリーリの3問目の答え）、メレル（ギザのフィナーレの1問目の答え）、スネフェル（ダハシュールの2・3問目の答えに近い）、マリー・コレッリ・カーナーヴォン卿（博物館の1問目の答え）、オペト祭（ルクソールのフィナーレの5問目の答え）、ハトシェプスト（台本に名がなく、付けひげ・プントの説明に入れた）、コシャリ・フール・アエーシ・オム・アリ・バクシーシ（台本に語がない。台本の担当が語を出せば入れられる）。

---

## 2. 旅のことば `# local_word:`（16語）

| 語ID | ファイル（knot） | 行 | 引用 |
| --- | --- | --- | --- |
| `eg_cairo_word_ahlan_wa_sahlan` | `eg_cairo_hotel.ink`（`eg_cairo_arrival`） | 28 | アハラン・ワ・サハラン。ようこそ、お客さま。 |
| `eg_cairo_word_sabah_el_kheir` | 同（`eg_cairo_hotel_morning_greeting`） | 175 | おはようございます。サバーフ・イル＝ヘール |
| `eg_cairo_word_sabah_el_nour` | 同 | 180 | お上手です。返すときは、サバーフ・インヌール。光の朝を、と |
| `eg_cairo_word_sabah_el_kheir`・`_nour` | 同（`eg_cairo_date_answer`） | 505・512 | サバーフ・イル＝ヘール／おはよう、って意味。返すときは、サバーフ・インヌール。（512は `cond` の else の道） |
| `eg_cairo_word_sabah_el_kheir` | `eg_luxor_hotel.ink`（`eg_luxor_arrival`） | 21 | サバーフ・イル＝ヘール！　宿まで？ |
| `eg_cairo_word_sabah_el_nour` | 同 | 27 | あ、返事は「サバーフ・インヌール」。光の朝を、って意味 |
| `eg_cairo_word_shukran` | `eg_cairo_nile_felucca.ink` | 222 | シュクラン、アッバースさん。 |
| `eg_cairo_word_shukran` | `eg_luxor_karnak.ink`（`eg_luxor_main_karnak_battle`） | 165 | シュクラン。……あなたたち、いい客だ（五十ポンドを渡す道）。もう一つの道は 168 の地の文「アブドゥは手を引っこめて、声を上げて笑った。」（選択肢の文には置かない） |
| `eg_cairo_word_yalla` | `eg_cairo_great_sphinx.ink`（`eg_cairo_main_great_sphinx_battle`） | 185 | ヤッラ、皆さん。バスへ |
| `eg_cairo_word_yalla` | `eg_cairo_saqqara.ink`（`eg_cairo_trip_saqqara_taxi`） | 23 | サッカラ？　遠いよ。でも、いい道を知ってる。ヤッラ！ |
| `eg_cairo_word_yalla` | `eg_cairo_nile_felucca.ink` | 40 | ヤッラ |
| `eg_cairo_word_itfaddal`・`eg_cairo_word_taameya` | `eg_cairo_saqqara.ink`（`eg_cairo_trip_saqqara_taxi`） | 35 | 俺の昼めしだ。ターメイヤ。……食べるか？　イトファッダル（2枚） |
| `eg_cairo_word_taameya` | 同（`eg_cairo_main_saqqara_battle`） | 299 | ……ターメイヤ。いいんですか |
| `eg_cairo_word_kam` | `eg_cairo_khan_el_khalili.ink`（`eg_cairo_khan_el_khalili_guide`） | 31 | ランタンを指さして「カーム？」と聞いた。いくら、という意味らしい。 |
| `eg_cairo_word_khalas` | 同（`eg_cairo_main_khan_el_khalili_battle`） | 231 | 三百六十。ハラース |
| `eg_cairo_word_fanous` | 同（`eg_cairo_khan_fanous`） | 56 | ファヌース。ランタンのことだよ。 |
| `eg_cairo_word_ahwa` | 同（`eg_cairo_khan_ahwa`） | 314 | アフワへ、ようこそ |
| `eg_cairo_word_karkade` | `eg_cairo_citadel.ink`（`eg_cairo_citadel_karkade`） | 222 | カルカデ！　冷たいのがあるよ。温かいのもある |
| `eg_cairo_word_karkade` | `eg_cairo_khan_el_khalili.ink`（`eg_cairo_khan_ahwa`） | 322 | カリームです。お茶も、カルカデもあります。 |
| `eg_cairo_word_shai` | 同 | 326 | 細いグラスのお茶が二つ来た。（Shai, please の道） |
| `eg_cairo_word_shai` | `eg_cairo_depart.ink`（`eg_cairo_return_makeup`） | 406 | シャイ。……一つ、あげる |
| `eg_cairo_word_shai` | `eg_cairo_hotel.ink`（`eg_cairo_hotel_morning_after_deferral`） | 294 | 湯気の立つシャイのグラスが二つ置いてあった。 |
| `eg_cairo_word_galabeya` | `eg_cairo_cloth_shop.ink`（`eg_cairo_cloth_shop_intro`） | 27 | ハナーンよ。ここで、ガラベーヤを売ってるの |
| `eg_cairo_word_mabrouk` | `eg_cairo_hotel.ink`（`eg_cairo_epilogue`） | 446 | それから……マブルーク。おめでとうございます、と |
| `eg_luxor_word_aywa` | `eg_luxor_temple.ink`（`eg_luxor_finale_battle`） | 110・157・174 | アイワ。動いたのは、扉じゃない。／アイワ。ローマの人たちが／アイワ。父親の姿を借りた神さまが（どれも正解の道。最初に通った1つで覚える） |

- 「シャイ」は語の札が「シャイマー」の名に出ないか、置いた後に画面で確かめる（長いカタカナの一部には出ない決まり。CONTENT_GUIDE）。
- 「カーター」（馬の名）は図鑑の言葉にしていないので、札は出ない。

---

## 3. アルバムの写真 `# photo:`（設計 7章の18場面と、SNS のヒロインの投稿に要る写真）

- 絵は `journeys/egypt/content/cities/<都市>/photos/album/<ID>.webp`（配信は `assets/album/`）、横長 3:2（1536×1024 か 1600×1067）、大事なものは真ん中、**字や名前は絵に入れない**（絵はがきの英語・カルトゥーシュの名前・彼女の書いた二行も、字は読めない描き方にする）。（2026-12-10：ここにあった「彼女の顔は正面に描かない（主人公が撮った写真なので、彼女は後ろ姿・横顔・手もと）」は、この一覧を作った担当がユーザーに聞かずに決めたもので、ユーザー判断で消した。[場面の選び方の8章](../../../../authoring/ALBUM_SCENES_GUIDE.md#8-消した決まり2026-12-10)）
- ID は物語のおおよその順（c＝カイロ、l＝ルクソール）。アルバムは都市の順、同じ都市では ID の番号順に並ぶ。
- 写真の行と品物の札（`# item_show:`）の行は分ける（同じ行だと写真だけが出る）。表の「品物の札」に当たる行は、前後の地の文に写真を置く。
- 「SNS」の欄：ヒロインの投稿の下書き（`drafts/posts/*.ink`）に載せる写真。

| ID | ファイル（knot） | 行 | 引用 | 説明（`# photo_caption:` の案） | 絵の中身（何・誰・いつ） | SNS |
| --- | --- | --- | --- | --- | --- | --- |
| `eg_album_c01` | `eg_cairo_hotel.ink`（`eg_cairo_arrival`） | 58 | その下は、何も書いていない。余白が、はがきの半分を占めている。 | 半分が余白の絵はがき | 夜の古い宿の受付の台。真鍮の電気スタンドの光の下に、スフィンクスの絵はがき（裏返して、余白が見える。鉛筆の字は読めない線）。台の奥に紙の台帳と万年筆。ナビールの白い袖口だけが端に入る。深夜 | 到着 |
| `eg_album_c02` | `eg_cairo_great_sphinx.ink`（`eg_cairo_great_sphinx_guide`） | 39 | スフィンクスの前脚の間に、石板が一枚立っていた。 | 前脚の間の、夢の碑文 | 見物の台から見たスフィンクスの前脚と、間に立つ石板。手前の柵に、絵はがきを持った彼女の手（写真の左下）。昼の強い光と砂ぼこり | スフィンクス |
| `eg_album_c03` | 同（`eg_cairo_sphinx_papyrus`） | 332 | シャイマーは乾いた一枚に、細い筆で輪を二つ描いた。 | 二人分の輪 | パピルスの作業台の上の乾いた一枚に、細い筆で描かれた二つの輪（中の絵の字はぼかす）。シャイマーの手と筆。店の奥は暗い。昼過ぎ。**買う道だけで撮れる**ので、写真の行は `written` の中に置く | スフィンクス |
| `eg_album_c04` | `eg_cairo_gem.ink`（`eg_cairo_main_gem_battle`） | 221 | 階段を上りきると、大きなガラスの向こうに、ギザのピラミッドが並んで見えた。 | 階段のてっぺんの窓 | 大階段の上の大きなガラス窓と、遠くに並ぶ三つのピラミッド。窓の前に立つ彼女の後ろ姿。昼 | |
| `eg_album_c05` | `eg_cairo_saqqara.ink`（`eg_cairo_saqqara_guide`） | 115 | 中庭の向こうに、六つの段を重ねたピラミッドが立っている。 | 最初は、階段だった | 列柱の廊下の出口から見た、六段の階段ピラミッド。砂と石の色だけ。昼 | |
| `eg_album_c06` | `eg_cairo_saqqara.ink`（`eg_cairo_trip_saqqara_taxi`） | 39 | {heroine_name}は両手で受け取って、ひと口かじった。 | 運転手さんの昼ごはん | タクシーの後ろの席から。薄いパンにはさんだターメイヤを両手で持つ彼女の手もと。窓の外に建物がまばら。昼。`# photo_show: small`。**Thank you の道だけ** | |
| `eg_album_c07` | `eg_cairo_citadel.ink`（`eg_cairo_citadel_guide`） | 46 | 足場の隙間から、大きな文字盤が見えた。針は、さっきから同じ所を指したままだった。 | 止まったままの針 | 足場に囲まれた鉄の時計塔の文字盤（数字は描かない）。手前にモスクの中庭の泉亭の屋根。昼 | |
| `eg_album_c08` | 同（`eg_cairo_citadel_karkade`） | 262 | 彼女はコップの中の赤を、日に透かして見た。 | 乾杯の色 | 坂の下の屋台。赤いカルカデのコップを日に透かす彼女の手。後ろに大きなガラスの器。昼 | |
| `eg_album_c09` | `eg_cairo_islamic_cairo.ink`（`eg_cairo_main_islamic_cairo_battle`） | 188 | 床屋さんの門。学校の門なのに、急に暮らしの匂いがするね | 床屋の門の前の段 | アズハル・モスクの正面の門と、前の低い石の段。段の端にリュック（アマルは後ろ姿）。昼。**1問目の後の行**（説明が答えを先に言わないように） | |
| `eg_album_c10` | `eg_cairo_khan_el_khalili.ink`（`eg_cairo_khan_el_khalili_guide`） | 24 | 真鍮の皿、色ガラスのランタン、刺繍の布、細いガラスの小瓶。 | 屋根の下の路地 | ガウリー門の先の屋根のかかった路地。両側の店の真鍮の皿・ランタン・布。奥へ灯りが続く。人は小さな後ろ姿だけ。昼の薄暗さ | ハーン |
| `eg_album_c11` | 同（`eg_cairo_khan_fanous`） | 72・84 | 色ガラスの模様が、屋台の板壁と、彼女の頬にまで広がった。 | 頬の上の模様 | 屋台の陰で灯した小さなファヌース。赤と青の模様が板壁と彼女の横顔（頬だけ）に落ちる。夕方。**買う2つの道**に置く | ハーン |
| `eg_album_c12` | 同（`eg_cairo_khan_ahwa`） | 350 | ラジオから、長い前奏が流れはじめた。 | 終わらない一曲 | 路地の小さなアフワ。椅子が四つ、棚の上の古いラジオ、卓の細いグラス。カリームの盆を持つ手。隣の卓の煙（吸う人は描かない）。夕方 | ハーン |
| `eg_album_c13` | `eg_cairo_coptic_cairo.ink`（`eg_cairo_coptic_cairo_guide`） | 31 | 入口へは、細い階段がまっすぐ上っている。 | 二十九段の手前 | 吊り下げ教会の入口へまっすぐ上る細い階段と、二つの鐘楼の白い正面。階段の上に黒い服の年配の女性の小さな後ろ姿。昼 | |
| `eg_album_c14` | 同（`eg_cairo_main_coptic_cairo_battle`） | 211 | 金は一度だけふるえて、それから、音もなく板に伏せた。 | 息を止めた一枚 | 膝の板の聖人の肩の後ろに伏せた金箔の一枚と、筆の先。デミアナの指先。聖人の顔は描かない（板の端だけ）。昼の壁ぎわの光 | |
| `eg_album_c15` | `eg_cairo_ibn_tulun.ink`（`eg_cairo_ibn_tulun_minaret`） | 268 | 階段は、塔の外を回りながら上へ細くなっていく。 | 外を回る階段 | らせんの塔の外の階段を、上の段から見下ろす。先を上る彼女の足もと。屋根の向こうにミナレットがいくつも。午後 | |
| `eg_album_c16` | 同 | 295・298 | 水面が揺れて、二つの影が一つに重なる。／水面に、二つの影が並んだ。 | 何が見えたかは、ないしょ | 隣の家の中庭の井戸の水面。木の格子窓が映る。二つの頭の影（段階で重なる／並ぶ。絵は2枚にせず、影がにじんでどちらにも読める1枚に）。午後 | |
| `eg_album_c17` | `eg_cairo_muizz_street.ink` | 157 | 振り返ると、二本のミナレットが、灯りの上の暗い空に立っていた。 | 二つの誓いの門 | 夜のズワイラ門。門の上の二本のミナレットが灯りに照らされ、暗い空に立つ。門をくぐる人の流れ（小さく）。夜 | ムイッズ |
| `eg_album_c18` | `eg_cairo_nile_felucca.ink` | 38 | 帆が上がった。風を受けた布が、ばん、と鳴る。 | 帆が鳴った | ファルーカの舟の上から見上げた、ふくらんだ三角の帆。帆の端にアッバースの手と綱。川面。昼か夕方（デートの時刻に合わせて一つに決める。決めないなら夕方） | |
| `eg_album_c19` | `eg_cairo_azhar_park.ink` | 18 | 芝生の向こうに、城塞の丸屋根と、ミナレットがいくつも並んで見える。 | がれきの丘の上 | 丘の公園の芝生の先に、城塞の丸屋根とミナレットの並び。夕暮れ | |
| `eg_album_c20` | `eg_cairo_tower.ink` | 46 | 川だけ、暗い。灯りの中に、黒い道が一本通ってるみたい | 灯りの中の黒い道 | 展望台の手すり越しの夜のカイロ。灯りの海の中を、暗いナイルが一本通る。手すりに置いた彼女の肘。夜 | |
| `eg_album_c21` | `eg_cairo_sound_and_light.ink` | 31 | 光が一筋、スフィンクスの顔に当たった。 | 語らされるスフィンクス | 暗い台地で、光の一筋に照らされたスフィンクスの顔。手前に客席の椅子の背の影。夜 | |
| `eg_album_c22` | `eg_cairo_cloth_shop.ink`（`eg_cairo_cloth_shop_mirror`） | 83 | 彼女は二着を順に体に当てて、鏡の前に立った。 | 鏡の前の二着 | 布の店の古い鏡。体に長い服を当てた彼女の後ろ姿と、鏡の中の服（顔は鏡の外へ切る）。吊るされた色とりどりのガラベーヤ。昼 | |
| `eg_album_c23` | `eg_cairo_depart.ink`（`eg_cairo_depart_first`） | 103 | 夜の上エジプト駅。真新しいホームに、南へ向かう長い列車が入ってくる。 | 南へ向かう夜 | 新しい駅の明るいホームに入ってくる長い寝台列車。柱のそばに、古い型の上着の老人（ムスタファ）の小さな後ろ姿。夜 | 寝台列車 |
| `eg_album_c24` | 同 | 195・253 | スイッチを入れると、色ガラスの模様が、個室の天井に散らばった。／膝の上で、…ファヌースを一度だけ灯して | 部屋が、ちょっとだけ市場 | 寝台の個室の天井に散らばる色ガラスの模様（座席の道では膝の上の小さな灯り）。夜。**ファヌースを持っているときだけ** | 寝台列車 |
| `eg_album_c25` | `eg_cairo_tour_dahshur.ink`（`eg_cairo_tour_dahshur_bent`） | 228 | 下の方は急な坂。途中から、角度がふっとゆるくなる。 | 肩をすくめたピラミッド | 砂の上の屈折ピラミッド。下の方に白っぽい化粧石。遠くに赤いピラミッド。風の砂。昼前 | |
| `eg_album_c26` | 同（`eg_cairo_tour_dahshur_memphis`） | 127 | 屋根の下に、石の王が一人、仰向けに横たわっていた。 | 寝ている王 | 屋根の下に横たわる巨像を、足の先から頭の方へ見る。カードの束を持つターレクの手が端に入る。朝 | |
| `eg_album_c27` | `eg_cairo_giza_pyramids.ink`（`eg_cairo_finale_battle`） | 34 | クフ王のピラミッドの北側に、団体が一つ、輪になっていた。 | 三分じゃない案内 | 大ピラミッドの北側で輪になった団体の後ろ姿と、真ん中のダリア（紙を持たない手）。輪の外で腕時計を見る男。昼 | |
| `eg_album_c28` | 同（`eg_cairo_date_confession`） | 291 | 柵の向こうで、スフィンクスは、初めて来た日と同じ顔をしていた。 | 閉場の前の台地 | 人の少なくなった見物の台。柵の向こうのスフィンクスと前脚の間の石板。夕方の低い光。台地を下りていくバスの列 | |
| `eg_album_c29` | 同 | 317 | 彼女は石板と同じ向きに絵はがきを持ち、余白にペンを当てた。 | 続きを書く手 | 柵にのせた絵はがきとペンを持つ彼女の手（字は読めない）。奥にぼけたスフィンクス。夕方 | |
| `eg_album_c30` | `eg_cairo_depart.ink`（`eg_cairo_return_makeup`） | 404 | 彼女は駅の売店へ歩いていって、湯気の立つグラスを二つ持って戻ってきた。 | 仲直りのお茶 | まだ薄暗い駅の改札の外。湯気の立つ細いシャイのグラス二つを持つ彼女の手。夜明け前 | |
| `eg_album_c31` | `eg_cairo_hotel.ink`（`eg_cairo_date_answer`） | 500 | 宿の屋上には、干した敷布と、古いアンテナと、朝の光があった。 | 洗濯物の横で | 宿の屋上。干した白い敷布、古いアンテナ、屋根の向こうのミナレット。手すりのそばに立つ彼女の後ろ姿。朝 | |
| `eg_album_c32` | 同（`eg_cairo_epilogue`） | 328 | 受付へ降りると、ナビールが台の下の引き出しを、底が見えるまで空けていた。 | 空になった引き出し | 夜の受付の台の下の、空になった木の引き出し（置いた物は描かない。置いたかは道で違うため）。台の明かり。夜 | |
| `eg_album_l01` | `eg_luxor_hotel.ink`（`eg_luxor_arrival`） | 36 | ユースフは馬の手綱を引いたまま、二人と並んで、川沿いの道を歩きだした。 | 乗らずに、並んで | 朝のルクソールの川沿いの道（コルニーシュ）。手綱を引くユースフと馬、並んで歩く彼女の後ろ姿。川の向こうに茶色の山並み。朝 | 到着 |
| `eg_album_l02` | `eg_luxor_karnak.ink`（`eg_luxor_karnak_guide`） | 35 | 池のほとりに、石でできた大きなスカラベがのっていた。 | 池のほとりの大きなスカラベ | 聖なる池のほとりの石のスカラベ像と台座。まわりを同じ向きに歩く人の小さな影。昼 | カルナック |
| `eg_album_l03` | 同（`eg_luxor_main_karnak_battle`） | 89 | 空を刺すような石の柱が立っていた。オベリスクだ。 | 空を刺す石 | 柱の間から見上げた女王のオベリスク。根もとは画面の外（2問目の答えを絵で先に見せない）。昼 | カルナック |
| `eg_album_l04` | 同（`eg_luxor_karnak_scarab_stall`） | 236 | 小さなスカラベを並べた台があった。青、緑、灰色の石。 | 手のひらのスカラベ | 道ばたの台に並ぶ青・緑・灰色の小さなスカラベ。灰色の一つに伸びる彼女の指。昼 | カルナック |
| `eg_album_l05` | `eg_luxor_valley_of_kings.ink`（`eg_luxor_valley_of_kings_guide`） | 151 | 谷の上に、ピラミッドのような形の峰が、ひとつそびえていた。 | 谷の上の峰 | 白い谷の底から見上げた、ピラミッドの形の峰。崖と道。昼の強い光。**2問目の答えの説明（盗掘を避けて隠した）は書かない** | |
| `eg_album_l06` | `eg_luxor_temple.ink`（`eg_luxor_temple_walk`） | 21 | 塔門の前に、先のとがった細い石の柱が一本。 | 一本だけのオベリスク | 夕方のルクソール神殿の塔門と、前に一本だけ立つオベリスク。反対側には何もない。夕方 | ルクソール神殿 |
| `eg_album_l07` | 同 | 37 | 古い石の壁の上から、モスクの塔が一本、空へ伸びていた。 | 神殿の上のモスク | 神殿の古い石の壁の上に乗るように建つモスクの塔。夕方の影。**扉の高さの理由（1問目の答え）は説明に書かない** | ルクソール神殿 |
| `eg_album_l08` | 同（`eg_luxor_finale_battle`） | 252 | 手のひらほどの木の船を取り出した。帆はなく、舳先に小さな旗が一本立っている。 | 祭りの船 | ザイナブの皺の手のひらにのった木の船の模型（帆なし、舳先に小さな旗）。後ろに参道のスフィンクスがぼける。夕方。品物の札（254 の `# item_show:`）とは別の行 | ルクソール神殿 |
| `eg_album_l09` | `eg_luxor_balloon.ink` | 106 | 地平のふちから、日が顔を出した。ナイルが、一本の光る線になった。 | 生まれた朝 | 気球のかごの縁越しの夜明け。地平の日と、一本の光る線のナイル。ほかの気球の影。夜明け | 熱気球 |
| `eg_album_l10` | `eg_luxor_hatshepsut.ink` | 15 | 切り立った崖の前に、白い段が三つ重なっていた。 | 崖を背にした段 | 崖の前の三段の葬祭殿と、真ん中のまっすぐな長い坂。坂を上る二人の小さな後ろ姿。昼 | |
| `eg_album_l11` | `eg_luxor_memnon.ink` | 16 | 畑の中を抜ける道のわきに、石の巨人が二人、並んで座っていた。 | 信号待ちの巨人 | 畑の中の道ばたに座る二体の巨像。すぐそばを走る小さなトラック。朝 | |
| `eg_album_l12` | `eg_luxor_hotel.ink`（`eg_luxor_epilogue`） | 166 | 岸に残った二人が、小さくなっていく。 | 西の岸に残る二人 | 青い渡し船の上から見た西の岸。大きく手を振る若い男と、杖を一度上げた老婦人（小さく）。夕方の日が山の向こうへ | |

- 設計 7章の18場面との対応：1→c01、2→c02、3→c04、4→c05、5→c07、6→c09、7→c10、8→c13、9→c15、10→c23、11→l01、12→l02、13→l05、14→l06、15→l09、16→c18、17→c28、18→c32。ほかは SNS の投稿と、場面の大事な一瞬のために足した。
- 撮れる道が限られる写真（c03・c06・c11・c24）は、旅を終えたときに灰色で並ぶ（CONTENT_GUIDE「写真の札」）。

---

## 4. 台本の担当・メインの会話へ

- `# term:` と `# local_word:` は、台本の編集が終わってから、この一覧で一度に足す（行の途中に札が入らないよう `git diff` で確かめる）。
- `# photo:` は、絵（`cities/<都市>/photos/album/`）ができてからでないと `content:build` が止まる。絵の依頼は上の表の「絵の中身」を使う。
