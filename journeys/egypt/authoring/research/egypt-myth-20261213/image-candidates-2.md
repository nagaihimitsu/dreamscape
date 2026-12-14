# エジプト編：使える画像の候補・2回目（コモンズ以外の所蔵、2026-12-13）

[image-candidates.md](image-candidates.md)（1回目）で見つからなかった物を、ユーザーの言葉「wikipediaコモンズ以外も探す」に合わせて、ウィキメディア・コモンズ以外の所蔵で探した一覧。1回目に載せた物は、ここには書いていない。画像のファイルはダウンロードしていない。

## この資料について

- 確かめた日は、すべて 2026-12-13。
- 使えるライセンス：CC0・PD（PDM を含む）・CC BY・CC BY-SA・アメリカ政府の作品（1回目と同じ）。NC・ND の付いた物、「all rights reserved」、教育だけに使える物、決まりがはっきりしない物は、表に入れず「使えない」に書いた。
- 「何が写っているか」は1回目と同じ書き方（実物の写真・古い写真・模写・実物）。画像そのものは開いていないので、写っている中身は、所蔵の説明の文（英語・フランス語・ドイツ語・オランダ語・スウェーデン語）を訳して書いた。説明にない中身は【未確認】。
- 「メモ」には、今その観光地で見られる物か、別の場所にある物かを書いた。公開・展示の今の様子は【未確認】。
- メモの「3-3 の文1」などは [REDESIGN_20261213.md](../../drafts/REDESIGN_20261213.md) の節、「V30」「GEM10」「M18」などは同じ資料と1回目で使っている話題の番号。
- 調べた所と、ライセンスの確かめ方（どれも、その品の記録そのものを読んだ）：
  - アムステルダム国立美術館（Rijksmuseum）：Linked Art の API。画像の `subject_to`（PDM）。
  - ヨーロピアナ（Europeana）の API（公開の見本の鍵 `api2demo`）：記録ごとの `edmRights`。ここから、スウェーデン 地中海・近東古代博物館（SMVK）、ライデン 国立古代博物館、ベルリン工科大学建築博物館、ドイツ・フォトテーク、ルーヴァン・カトリック大学の物を見つけた。建築博物館と SMVK（1件）は、所蔵の頁も開いた。
  - メトロポリタン美術館（Met）の API：`isPublicDomain`。
  - ゲッティ美術館：SPARQL で探し、Linked Art の記録の「Rights Statement」。
  - ウェルカム・コレクション（Wellcome Collection）の API：`locations` の `license`。
  - クリーブランド美術館の API：`share_license_status`。
  - シカゴ美術館（ARTIC）の API：`is_public_domain`。
  - インターネット・アーカイブ（IA）：項目の情報の `possible-copyright-status` と `licenseurl`。本の中の検索で頁を探した。
  - ほかに試して読めなかった所・使えなかった所は、5章と7章。
- 見つかった数（表に載せた物）：王家の谷 5件＋KV62 の玄室の写真 10件、館の品 9件＋写し 4件＋本 2冊＋館の写真 4件、カルナック 20件、ギザ・サッカラ・アブ・シンベル 6件。KV9 は1件（RP-F-F00992-BC）、KV17 は4件（1-1）。メジェドは、使えるライセンスと確かめられた物がなく、1912年の本（5-2）だけ。

## 1. 王家の谷（KV9・KV17・KV62）
観光地：ルクソール 王家の谷

### 1-1. KV17（セティ1世）・KV9（ラメセス5世と6世）の古い写真（アムステルダム国立美術館）

確かめ方：アムステルダム国立美術館（Rijksmuseum）の Linked Art の API（`https://id.rijksmuseum.nl/<番号>`）で1件ずつ読んだ。画像の権利は、作品が見せる画像（VisualItem）の `subject_to` が「Public Domain」（`https://creativecommons.org/publicdomain/mark/1.0/`、PDM）。説明の文（データ）は CC0。作品の頁と画像の URL は、API の `subject_of` にあった物。どれも、作品の頁そのものは開いていない。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Rijksmuseum RP-F-F00992-AY | Tombe van Seti I (KV17) in de Vallei der Koningen, Thebe (Luxor)（写真に書かれた題「Thebes Interieur de tombeau de grand Sesostrio」） | 古い写真（1870〜1890年ごろ、C. & G. Zangaki、鶏卵紙、ネガ番号938）。KV17 の中。どの部屋・どの壁かは説明になく【未確認】 | PDM（API の VisualItem の `subject_to`） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-F00992-AY--8e3c755743ca39aa327ddd7b6ca4c96f | https://iiif.micr.io/KjTkB/full/max/0/default.jpg | 今の KV17 で見られる壁（墓の公開と券は【未確認】）。80枚の旅のアルバムの1枚 |
| Rijksmuseum RP-F-F00992-BB | 同上（写真の題「Thebes Tombe du grand Sesotris」） | 古い写真（1870〜1890年ごろ、Zangaki、ネガ番号943）。KV17 の中。写っている所は【未確認】 | PDM（同上） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-F00992-BB--73d02547798df15e587e59068932d0f6 | https://iiif.micr.io/PTous/full/max/0/default.jpg | 「大セソストリス」は、当時の呼び名をそのまま写した |
| Rijksmuseum RP-F-F00992-BD | 同上（写真の題「Thebes Interieur de temple roi N. 17」） | 古い写真（1870〜1890年ごろ、Zangaki、ネガ番号940）。KV17 の中。写っている所は【未確認】 | PDM（同上） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-F00992-BD--ecd9da1704ac4749a68f6384f791a826 | https://iiif.micr.io/ezhFj/full/max/0/default.jpg | |
| Rijksmuseum RP-F-F00992-BC | Tombe van Ramses V en VI (KV9) in de Vallei der Koningen, Thebe (Luxor)（写真の題「Thebes tombe de roi N. 9」） | 古い写真（1870〜1890年ごろ、Zangaki、ネガ番号941、縦長 278×219mm）。KV9。中か入口か、天井が写るかは【未確認】 | PDM（同上） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-F00992-BC--de0c3cb7a0674e8c33c25eff52764612 | https://iiif.micr.io/KcDVT/full/max/0/default.jpg（HEAD で 200、jpeg、約1.3MB） | 今の KV9（公開と券は【未確認】）。KV9 で見つかった、ただ1枚の使える画像 |
| Rijksmuseum RP-F-1997-28-20 | Wandschildering in het graf van farao Seti I in Thebe（台紙の題「E 85. Wandschildering in het graf van koning Seti I te Thebes, (1400 v. C.) Opper-Egypte.」） | 古い写真（1890〜1895年ごろ）。作り手の欄は「naar schilderij van anoniem」（名の分からない人の絵を写した）。KV17 の壁の絵を、誰かが描き写した絵の写真らしい。どの壁かは【未確認】 | PDM（同上） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-1997-28-20--e915b893e524d0e1fc73d813164893f4 | https://iiif.micr.io/bxHjL/full/max/0/default.jpg | 写真家 Richard Polak が旅で集めた写真の1枚 |

- 2026-12-13 に、上の5枚を小さく（幅800画素、IIIF の `full/800,/0/default.jpg`）取り寄せて開き、見えた物を書き取った（説明の文ではなく、見た様子。どの書の何時間目の場面かは【未確認】）：
  - BC（KV9）：まっすぐな廊下を、奥まで見通した写真。いちばん奥に部屋の壁が見える。手前の天井と左右の壁に絵と字があるが、細かくは見分けられない。玄室の天井（ヌト）は写っていない。
  - AY（KV17）：浮き彫りの、立つ人と神々の列。右端にジャッカルの頭の神。上に王の名の輪と聖刻文字の帯。
  - BB（KV17）：3段の場面。下の段に長い蛇と、その背から出る人の頭。中の段に、ミイラの姿の像の列。
  - BD（KV17）：3段の場面。中の段に、蛇が囲む祠を載せた舟と、それを引く人の列。上と下の段も人の行列。下の段の左に、横たわる人の姿と、それに向かう神の姿。
  - RP-F-1997-28-20：BD と同じ壁を、ほぼ同じ向きから写した物に見える（台紙の説明は「描き写した絵」）。

- ドイツ・フォトテーク（Deutsche Fotothek）に、1913年の Oswald Lübeck の王家の谷の写真がある（ヨーロピアナの `edmRights` が PDM。df_pos-2006-b_0000508・0000509、作品の頁の1つは http://www.deutschefotothek.de/documents/obj/87717022）。谷の眺めで、どの墓かは【未確認】。
- ほかに同じアルバムに、KV6（ラメセス9世）の入口（RP-F-F00992-AJ、写真の題「Thebes Entrée de tombe de roi N. 6」、画像 https://iiif.micr.io/TRsHQ/full/max/0/default.jpg、PDM）がある。ゲームの墓ではない。
- ベルリン工科大学建築博物館（Architekturmuseum der TU Berlin）に「Grab Ramses IV. im Tal der Könige, Luxor (Theben-West): Innenansicht」（KV2 の中の写真、写真家は不明、Inv. Nr. F 7400）がある。ライセンスは CC0（ヨーロピアナの `edmRights` と、説明の文「Werk und Digitalisat sind gemeinfrei」）。作品の頁 https://doi.org/10.25645/8cpa-8p4w 、画像 https://architekturmuseum.ub.tu-berlin.de/index.php?BEX=14700599 。KV2 の玄室の天井にヌトの書と夜の書がある、というのは担当の知識で【未確認】。写真に写っている所も【未確認】。

### 1-2. KV62（ツタンカーメン）の玄室：ハリー・バートンの写真（スウェーデン 地中海・近東古代博物館）

確かめ方：ヨーロピアナ（Europeana）の API（公開の見本の鍵 `api2demo` を使った）で、記録ごとに `edmRights` を読んだ。どれも `http://creativecommons.org/publicdomain/mark/1.0/`（PDM）。所蔵はストックホルムの地中海・近東古代博物館（Medelhavsmuseet、SMVK）。所蔵の頁（collections.smvk.se）は HB11 の1枚だけ開き、画像の横の「PD」の印が PDM 1.0 へリンクしていることと、撮った人が「Burton, Harry (1879 - 1940), photographer」とあることを確かめた。ほかは API の記録だけで確かめた。説明の英文は、写真が新聞に出たときの説明文らしい（「The Times」の記事の日付が書かれている）。

所蔵の略：`SM/` = `http://collections.smvk.se/carlotta-mhm/web/`（作品の頁は `SM/object/<番号>`、画像は `SM/image/zoom/<番号>/image.jpg`）。画像は HB11 に HEAD を送り、200、jpeg、約150KB（小さい）。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| SMVK 3982565（HB11） | Tutankhamun, arkeologi, Photograph | 古い写真（1920年代、Harry Burton）。仕切りの壁を取った後に、前室から初めて見えた玄室の大きな厨子。玄室の壁の絵が写るかは【未確認】 | PDM（API と所蔵の頁） | `SM/object/3982565` | `SM/image/zoom/3982643/image.jpg` | 厨子は今の墓にはなく、カイロへ移された、というのは担当の知識（【未確認】） |
| SMVK 3982566（HB12） | 同上 | 古い写真。玄室の大きな厨子の、いちばん外の厨子の扉を開けた所 | PDM（API） | `SM/object/3982566` | `SM/image/zoom/3982647/image.jpg` | 同上 |
| SMVK 3982561（HB07） | 同上 | 古い写真。入れ子の厨子の折り戸。説明では、2番目の扉に拝む王、3番目に冥界の神々、4番目に…（説明の文は途中で切れている） | PDM（API） | `SM/object/3982561` | `SM/image/zoom/3982627/image.jpg` | |
| SMVK 3982560（HB06） | 同上 | 古い写真。4番目の厨子の扉を開ける所。カーターが膝をつき、カレンダーが立つ。扉に翼を広げた守りの女神 | PDM（API） | `SM/object/3982560` | `SM/image/zoom/3982623/image.jpg` | |
| SMVK 3982559（HB05） | 同上 | 古い写真。厨子の中の石棺を初めて見る所。カーター、メース、カレンダーと、2人のエジプト人の頭（ライス） | PDM（API） | `SM/object/3982559` | `SM/image/zoom/3982619/image.jpg` | 石棺は今も墓の中にある（担当の知識、【未確認】） |
| SMVK 3982562（HB08） | 同上 | 古い写真。扉の間に見える石棺と、守りの神の腕（説明では砂岩の石棺） | PDM（API） | `SM/object/3982562` | `SM/image/zoom/3982631/image.jpg` | |
| SMVK 3982569（HB15） | 同上 | 古い写真。いちばん外の厨子の屋根の内側。4羽の金のハゲワシと、その上の金の太陽の光 | PDM（API） | `SM/object/3982569` | `SM/image/zoom/3982659/image.jpg` | |
| SMVK 3982555（HB01） | 同上 | 古い写真。玄室の外の厨子を崩す作業。屋根の東の部分を外す | PDM（API） | `SM/object/3982555` | `SM/image/zoom/3982603/image.jpg` | HB02（3982556、画像 `SM/image/zoom/3982607/image.jpg`）は、同じ屋根をカーターたちが下ろす所 |
| SMVK 3982567（HB13） | 同上 | 古い写真。玄室から続く「宝物庫」（store-chamber）の中を初めて写した写真。中に何が写るか（アヌビスの厨子など）は説明になく【未確認】 | PDM（API） | `SM/object/3982567` | `SM/image/zoom/3982651/image.jpg` | |
| SMVK 3982568（HB14） | 同上 | 古い写真。見つかったままの、象眼の箱の中。盗掘の後に役人が物をぞんざいに戻したことを示す、という説明 | PDM（API） | `SM/object/3982568` | `SM/image/zoom/3982655/image.jpg` | 盗掘の話（V30）の参考に |

- 見つからなかった：KV62 の玄室の壁（12頭のヒヒ・ヌト・アイの口開け）を主に写した、使えるライセンスの写真や模写。上の写真の奥に壁が写っているかは、画像を開いて確かめていない。

## 2. エジプト考古学博物館（タハリール）と大エジプト博物館（GEM）の品
観光地：カイロ エジプト考古学博物館、大エジプト博物館、国立エジプト文明博物館（NMEC）。どの品が今どの館のどこにあるかは【未確認】。

### 2-1. ツタンカーメンの品：ハリー・バートンの写真（スウェーデン 地中海・近東古代博物館）

確かめ方は 1-2 と同じ（ヨーロピアナの `edmRights` が PDM）。所蔵の略 `SM/` も 1-2 と同じ。マスク・棺・玉座・セネトを写した物は、この集まりには見つからなかった。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| SMVK 3982563（HB09） | Tutankhamun, arkeologi, Photograph | 古い写真（1920年代、Harry Burton）。前室で見つかった王の番人の像の1体を、作業所で手当てする所。メースが机の上に立ち、ルーカスと金箔を固める | PDM（API） | `SM/object/3982563` | `SM/image/zoom/3982635/image.jpg` | 番人の像は今の展示の場所が【未確認】 |
| SMVK 3982564（HB10） | 同上 | 古い写真。玄室の封じた扉の前に立っていた番人の像を、カーターとカレンダーが荷造りする所 | PDM（API） | `SM/object/3982564` | `SM/image/zoom/3982639/image.jpg` | |
| SMVK 3982590（HB36） | 同上 | 古い写真。前室のハトホル（牛の頭）の寝台の、牛の頭。金の角の間に太陽の円盤 | PDM（API） | `SM/object/3982590` | `SM/image/zoom/3982743/image.jpg` | 寝台の話（GEM10・M18）に。説明の文は「Hathor or cow-headed couch」と書く |
| SMVK 3982593（HB39） | 同上 | 古い写真。彩色の箱（C）の端。スフィンクスの姿の王がアフリカの敵を踏む。中央に王の2つの名の輪と翼のある太陽 | PDM（API） | `SM/object/3982593` | `SM/image/zoom/3982755/image.jpg` | |
| SMVK 3982587（HB33） | 同上 | 古い写真。青いファイアンスとガラスを嵌め、金で飾った木の箱。つまみに王の名 | PDM（API） | `SM/object/3982587` | `SM/image/zoom/3982731/image.jpg` | |
| SMVK 3982591（HB37） | 同上 | 古い写真。王の姿の木のシャブティを真横から。額にネクベトとウアジェトの印 | PDM（API） | `SM/object/3982591` | `SM/image/zoom/3982747/image.jpg` | シャブティの話（M06）に |
| SMVK 3982597（HB43） | 同上 | 古い写真。王の衣に縫い付けた金のスカラベの留め金。形は王の名「ネブ・ケペルウ・ラー」 | PDM（API） | `SM/object/3982597` | `SM/image/zoom/3982771/image.jpg` | ケプリ・「ケペル＝なる」の字（M12・G18）に |
| SMVK 3982580（HB26） | 同上 | 古い写真。前室で見つかった戦車の本体の正面 | PDM（API） | `SM/object/3982580` | `SM/image/zoom/3982703/image.jpg` | 戦車の細部は HB25・HB27〜HB32 にもある |
| SMVK 3982573（HB19） | 同上 | 古い写真。墓の宝を王家の谷から運び出す列の、谷の難しい曲がり角。後ろにカーター。年は「1922」と書かれているが、説明の文と合うかは【未確認】 | PDM（API） | `SM/object/3982573` | `SM/image/zoom/3982675/image.jpg` | 宝を運ぶ人（3-3 の本筋）に。運ぶ列の写真は HB17〜HB21 |

- 同じ集まりのほかの写真（どれも PDM）：HB33 の箱のほか、折りたたみの足台（HB38）、足台の上の手袋と捕虜の絵（HB34）、白い腰掛け（HB42）、赤い木の腰掛け（HB41）、サンダルの留め金（HB44）、ヒョウの頭の留め金（HB45）、封印のある前室の厨子（HB46）、カゴ（HB35）、ファイアンスの首飾り（HB40）。番号は Europeana の記録の `dcIdentifier`。
- 4059390（ext-0047）「Baskets and other containers as found in the tomb of Tutankhamun, KV62 (Photo: Harry Burton).」も PDM（画像 `SM/image/zoom/4059399/Burton+baskets.jpg`）。

### 2-2. ツタンカーメンの品の写し（ライデン 国立古代博物館）

本物ではなく、写し（複製品）を撮った写真。確かめ方：ヨーロピアナの記録の `edmRights` が `http://creativecommons.org/licenses/by/4.0/`（CC BY 4.0）。所蔵の頁（hdl.handle.net）は開いていない。画像の URL は `maxwidth=500` の付いた物しか API になかった（幅500画素まで）。写しそのものを作った人の権利は【未確認】。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Rijksmuseum van Oudheden F 1984/3.20a/b | kopie ; masker | 写しの写真。ツタンカーメンのマスクの写し（2点）。写しの年は「modern 1926-1928」 | CC BY 4.0（Europeana の `edmRights`） | https://hdl.handle.net/21.12126/19735 | http://img.rmo.nl/imageproxy/proxy.aspx?maxwidth=500&cache=yes&filename=234077.jpg | 本物はカイロ（今の館は【未確認】）。これは写し |
| Rijksmuseum van Oudheden F 1984/3.13 | kopie ; troon | 写しの写真。玉座の写し（modern 1926-1928） | CC BY 4.0（同上） | https://hdl.handle.net/21.12126/19728 | http://img.rmo.nl/imageproxy/proxy.aspx?maxwidth=500&cache=yes&filename=234075.jpg | 写しに背もたれの場面（GEM3）があるかは【未確認】 |
| Rijksmuseum van Oudheden F 2009/3.11 | replica van jakhalsschrijn | 写しの写真。アヌビスの厨子の写し（2009年）。説明では、そりの上の厨子、その上に前足を伸ばして頭を上げたジャッカル、首に結んだ帯 | CC BY 4.0（同上） | https://hdl.handle.net/21.12126/189261 | http://img.rmo.nl/imageproxy/proxy.aspx?maxwidth=500&cache=yes&filename=234072.jpg | 伏せたアヌビス（GEM6・M20）の写し |
| Rijksmuseum van Oudheden F 1984/3.5 | kopie ; grafkist | 写しの写真。棺の写し（modern 1926-1928）。どの棺の写しかは【未確認】 | CC BY 4.0（同上） | https://hdl.handle.net/21.12126/19714 | http://img.rmo.nl/imageproxy/proxy.aspx?maxwidth=500&cache=yes&filename=234062.jpg | 棺の写しは F 1984/3.10 もある。石棺の写しは F 1984/3.11a・b・c、3.18 |

### 2-3. 本の図版（クフ王の象牙の小像・イウヤの「死者の書」）

インターネット・アーカイブ（Internet Archive、IA）のスキャン。確かめ方：IA の項目の情報（`https://archive.org/metadata/<ID>`）の `possible-copyright-status` を読んだ。図版の何枚目かは、IA の「本の中の検索」（fulltext の inside.php）で探した。図版そのものは開いていない。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| IA abydos24petr（ニューヨーク大学の本） | Abydos（エジプト探検基金の第24冊。著者に W. M. Flinders Petrie ほか。IA の日付は1902） | 古い写真（本の図版）。図版の一覧に「46. Statuette of Khufu. Pl. xiii」。本文に「The ivory statuette of Khufu is the first figure of that monarch that has come to light」、頭を大きく写した写真も見るように、とある | `possible-copyright-status` が `NOT_IN_COPYRIGHT` | https://archive.org/details/abydos24petr | 【未確認】（本の図版。IA の本の中の検索で、図版の一覧は15枚目、「KHUFU.」の字は97枚目） | 今カイロの館にある小像 JE 36143（展示は【未確認】）の、見つかった当時の写真 |
| IA gri_33125008399897（ゲッティ研究所の本） | The funeral papyrus of Iouiya（1908） | 本の図版（写真か線画かは【未確認】）。本文に「Under the end of Chapter 146 there is a representation … the weighing of the soul」 | `possible-copyright-status` が `NOT_IN_COPYRIGHT` | https://archive.org/details/gri_33125008399897 | 【未確認】（心臓の秤の説明は IA の本の中の検索で28枚目。図版の頁は【未確認】） | 今カイロの館にあるイウヤの「死者の書」（館8）。104枚のスキャン |

- メジェドの図版のある1912年の本（IA greenfieldpapyru00ness）は、IA の項目にライセンスの欄がないので、5-2「決まりがはっきりしない物」に書いた。
- 1923年の Carter と Carnarvon の本「The tomb of Tut-ankh-Amen」第1巻（IA tomboftutankhame00cart_1、MIT の本）は `possible-copyright-status` が「No Copyright- United States」。どの図版に何が写るかは見ていない（【未確認】）。第2巻（1927年）・第3巻（1933年）の IA の写し（in.ernet.dli.2015.77328 ほか）には、ライセンスの欄も `possible-copyright-status` もない。
- メジェドの JE 95637（アンクセンムト）と S.R. VII 10222（タバケンコンス）、JE 95658 の模写・線画は、見つからなかった。

### 2-4. 館の建物と、昔の展示（アムステルダム国立美術館ほか）

確かめ方：アムステルダム国立美術館の物は 1-1 と同じ（PDM）。ドイツ・フォトテークとルーヴァン・カトリック大学の物は、ヨーロピアナの `edmRights` が PDM。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Rijksmuseum RP-F-1997-27-22 | Deksel van de sarcofaag van farao Ramses II（台紙の題「E 22. Deksel der mummiekist van Koning Ramses II. Gizeh museum. Caïro.」） | 古い写真（1890〜1895年ごろ）。ラメセス2世の棺のふた（当時はギザの館にあった） | PDM（API） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-1997-27-22--f2896401c8627a503099d8110b23475c | https://iiif.micr.io/jOLjc/full/max/0/default.jpg | 棺の書き付け（3-3 の文2）の棺かは【未確認】。今は NMEC にあるかも【未確認】 |
| Rijksmuseum RP-F-F01148-FW | Mummie van farao Ramses II in het museum van Caïro（写真の題「Musée du Caire: Momie de Ramses II.」） | 古い写真（1895〜1905年ごろ、網版の印刷）。ラメセス2世のミイラ | PDM（API） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-F01148-FW--15a359ab6f88368d6b316ea94487eccd | https://iiif.micr.io/yrgAw/full/max/0/default.jpg | 3-3 の文1（ミイラ）に関わる写真 |
| Rijksmuseum RP-F-F01148-FX | Mummie van farao Seti I in het museum van Caïro（写真の題「Musée du Caire: Momie de Seti Ir.」） | 古い写真（同上）。セティ1世のミイラ | PDM（API） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-F01148-FX--43c45303606fca57e11cc47b1aafe168 | https://iiif.micr.io/CHPHq/full/max/0/default.jpg | KV17 の主。3-3 の文1（ミイラ）に関わる写真 |
| Deutsche Fotothek 87716988（df_lb_0000351） | Kairo, Ägypten. Ägyptisches Museum. 1859 von Auguste Mariette gegründet. | 古い写真（1913年、Oswald Lübeck、ガラス）。エジプト考古学博物館 | PDM（Europeana の `edmRights`） | http://www.deutschefotothek.de/documents/obj/87716988 | http://fotothek.slub-dresden.de/fotos/df_lb_0000351.jpg | 建物の外か中かは【未確認】 |

- ルーヴァン・カトリック大学（KU Leuven）のガラスのスライド「Cairo. Egyptian Museum Exterior: Frontage」（ヨーロピアナ /2024903/photography_ProvidedCHO_KU_Leuven_9992119696301488、`edmRights` が PDM）。古い写真（スライドの作られた年は1910〜1939、撮った人は不明）。エジプト考古学博物館の正面。所蔵の頁はヨーロピアナの記録になく、画像は https://lib.is/IE2841503/stream?quality=LOW（小さい版）。

## 3. カルナック
観光地：ルクソール カルナック神殿

目当ての物（ハトシェプストの赤い祠堂、「アンクの水」の場面、第1塔門の裏の日干しれんがの坂、パネジェムの巨像、カデシュと平和条約の壁、タハルカの柱）のうち、使えるライセンスで名前まで分かったのは、タハルカの柱だけだった。ほかは、近くを写した古い写真があるが、目当ての物が写っているかは説明になく、【未確認】。

### 3-1. 古い写真と石版画（5つの所蔵）

確かめ方：
- メトロポリタン美術館（Met）：Met の API（`/public/collection/v1/objects/<番号>`）の `isPublicDomain` が True。作品の頁と画像の URL は API の `objectURL` と `primaryImage`。作品の頁は開いていない。
- ゲッティ美術館（J. Paul Getty Museum）：Linked Art の記録（`https://data.getty.edu/museum/collection/object/<UUID>`）の「Rights Statement」が `http://creativecommons.org/publicdomain/zero/1.0/`（中身の字は「No Copyright」）。説明の文は CC BY 4.0（「Text provided by the J. Paul Getty Museum」）。作品の頁と画像の URL は記録の `subject_of` と `representation`。86.XA.750.38 の画像に HEAD を送り、200、jpeg。作品の頁は 86.XA.750.38 の1つだけ取り寄せ、「Open Content Program」の字があることだけ見た（頁の中身は読み込みの後に出るらしく、説明の文は読めなかった）。
- ウェルカム・コレクション（Wellcome Collection）：Wellcome の API（`/catalogue/v2/images/<ID>`・`/works/<ID>`）の `locations` の `license`。作品の頁は取り寄せて 200 を見ただけで、中身は読んでいない。画像の URL は API にあった IIIF の情報（info.json）。N0028550 の info.json に HEAD を送り、200。
- ベルリン工科大学建築博物館（Architekturmuseum der TU Berlin）：ヨーロピアナの `edmRights` が CC0。作品の頁（DOI から開いた頁）を4つとも開き、「Werk und Digitalisat sind gemeinfrei (CC0 1.0 Universal …)」の字と、Inv. Nr. を確かめた。画像の URL はヨーロピアナの `edmIsShownBy`。
- アムステルダム国立美術館：1-1 と同じ（PDM）。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Getty 86.XA.750.38 | Karnak. 1er pylône du grand Temple, Égypte | 古い写真（1870年代、Félix Bonfils）。ゲッティの説明では「崩れた石の門の向こうに、開いたパピルスの柱の列。門の前に、タハルコのキオスクの柱として知られる1本の柱。そばに土地の男が立つ」 | CC0（Linked Art の Rights Statement） | https://www.getty.edu/art/collection/object/1092XT | https://media.getty.edu/iiif/image/e6f60982-1aca-405a-bcee-35a70115406a/full/full/0/default.jpg（HEAD で 200、jpeg） | 今もカルナックの第1中庭に立つ柱（担当の知識、【未確認】）。題は「第1塔門」だが、説明の門が第1塔門か第2塔門かは【未確認】 |
| Getty 84.XO.1167.11 | Égypte: Cour et 2me pylône du grand Temple de Karnak | 古い写真（1877年、Félix Bonfils）。説明では「崩れた彫刻のある石の門。門の先にオベリスク。柱の並ぶ所。門の前に1本の柱と、その根元に立つ土地の男」 | CC0（同上） | https://www.getty.edu/art/collection/object/104JDY | https://media.getty.edu/iiif/image/9efa516a-82da-4f2d-9360-c6bc3a208b3a/full/full/0/default.jpg | 門の前の1本の柱がタハルカの柱かは説明になく【未確認】。パネジェムの巨像（第2塔門の前）が写るかも【未確認】 |
| Getty 84.XM.473.8 | [Upper Egypt - Column in the Great Court of Temple Karnak] | 古い写真（1880〜1889年、Antonio Beato）。説明の文はない | CC0（同上） | https://www.getty.edu/art/collection/object/1045H7 | https://media.getty.edu/iiif/image/254e9532-25dd-4e0d-bbba-b52a241eb406/full/full/0/default.jpg | 大中庭の柱。タハルカの柱かは【未確認】 |
| Wellcome V0049339（作品 k35rhczc） | Column of the pharaoh Taharqa, with temple ruins at Karnac, Thebes, Egypt. Coloured lithograph by Louis Haghe after David Roberts, 1849. | 石版画（1849年、デヴィッド・ロバーツの絵を Louis Haghe が石版に）。タハルカの柱と神殿の跡 | PDM（API の license が `pdm`） | https://wellcomecollection.org/works/k35rhczc | https://iiif.wellcomecollection.org/image/V0049339/info.json（IIIF の情報。画像はここから取り出す） | 絵なので、実際の様子と違う所があるかは【未確認】 |
| Architekturmuseum F 7396 | Tempel des Amun-Re in Karnak, Luxor (Theben-Ost): Ansicht, Säule des Taharka | 古い写真（写真家は不明、年は【未確認】）。タハルカの柱 | CC0（所蔵の頁とヨーロピアナ） | https://doi.org/10.25645/hr4z-d45（開くと https://architekturmuseum.ub.tu-berlin.de/P/146506.php） | https://architekturmuseum.ub.tu-berlin.de/index.php?BEX=14650699 | |
| Architekturmuseum F 7398 | Tempel des Amun-Re in Karnak: Ansicht, Tempel des Ramses III. mit Säule des Taharka im Hintergrund | 古い写真（写真家は不明）。ラメセス3世の神殿と、後ろにタハルカの柱 | CC0（同上） | https://doi.org/10.25645/dyys-pg56（開くと P/146511.php） | https://architekturmuseum.ub.tu-berlin.de/index.php?BEX=14651199 | ラメセス3世の神殿は第1中庭の中（担当の知識、【未確認】） |
| Architekturmuseum F 7395 | Tempel des Amun-Re in Karnak: Ansicht, Großer Hof | 古い写真（写真家は不明）。大中庭 | CC0（同上） | https://doi.org/10.25645/az0f-v06k（開くと P/146505.php） | https://architekturmuseum.ub.tu-berlin.de/index.php?BEX=14650599 | 第1塔門の裏の坂やパネジェムの巨像が写るかは【未確認】 |
| Architekturmuseum F 7399 | Tempel des Amun-Re in Karnak: Feldzüge Sethos I. gegen Syrien und Palästina, gegen die Libyer und Hethiter | 古い写真（Antonio Beato）。セティ1世のシリア・パレスチナ、リビア人、ヒッタイトへの戦いの浮き彫り | CC0（同上） | https://doi.org/10.25645/4b13-g0qv（開くと P/146507.php） | https://architekturmuseum.ub.tu-berlin.de/index.php?BEX=14650799 | ラメセス2世のカデシュの戦い・平和条約の壁ではない。セティ1世の戦いの壁は大列柱室の外の壁（担当の知識、【未確認】）。ヒッタイトとの戦いの話の参考に |
| Wellcome N0028550（作品 ep6vs9wj） | Queen Hatshepsut dancing before a representation of Min | 実物の写真（1989年、Carole Reeves）。説明では「カルナックの、解体されたハトシェプストの神殿の砂岩の石材の浮き彫り」 | CC BY 4.0（API の license が `cc-by`。クレジットは Carole Reeves） | https://wellcomecollection.org/works/ep6vs9wj | https://iiif.wellcomecollection.org/image/N0028550/info.json（HEAD で 200） | 赤い祠堂は赤い珪岩と黒い花崗岩でできている（担当の知識、【未確認】）ので、「砂岩」のこの石材が赤い祠堂の物かは【未確認】。見られる場所（野外博物館か）も【未確認】 |
| Met 287129（2005.100.376.65） | Sculptures extérieures du Sanctuaire de granit du Palais de Karnac (Thèbes) (Philippe-Aridée conduisant la Barc de Mauth…) | 古い写真（1849〜50年、Maxime Du Camp、塩紙の焼き付け）。花崗岩の至聖所の外の壁。題では、フィリッポス・アリダイオスがムトの舟を導く場面 | `isPublicDomain` True（Met API） | https://www.metmuseum.org/art/collection/search/287129 | https://images.metmuseum.org/CRDImages/ph/original/DP131880.jpg | 花崗岩の至聖所は、赤い祠堂がもとあった場所に建てられた、というのは担当の知識（【未確認】）。赤い祠堂そのものではない |
| Met 291422（2005.100.967.1 (16)） | Palais de Karnak, sculptures extérieures du sanctuaire de granit. | 古い写真（1849〜51年、Maxime Du Camp）。花崗岩の至聖所の外の壁の浮き彫り | 同上 | https://www.metmuseum.org/art/collection/search/291422 | https://images.metmuseum.org/CRDImages/ph/original/DP-30374-018.jpg | 同じ題の写真が Met 263234・291428 にもある |
| Met 261862（1976.607.61） | Karnak (Thèbes), Palais - Construction de Granit - Décoration Sculptée et Piente au Point R | 古い写真（1851〜52年撮影、1853〜54年焼き付け、Félix Teynard）。花崗岩の建物の、彫って色を塗った飾り | 同上 | https://www.metmuseum.org/art/collection/search/261862 | https://images.metmuseum.org/CRDImages/ph/original/DP71380.jpg | 題の綴りは API のまま（「Piente」）。同じ建物の柱（Point P）は Met 261861 |
| Met 261867（1976.607.66） | Karnak (Thèbes), Premier Pylône - Ruines de la Porte et des Colosses, Vues du Point E | 古い写真（同上、Teynard）。第1塔門の門と巨像の崩れた跡 | 同上 | https://www.metmuseum.org/art/collection/search/261867 | https://images.metmuseum.org/CRDImages/ph/original/DP71384.jpg | 「第1塔門」が今の呼び方の第1塔門と同じかは【未確認】。日干しれんがの坂が写るかも【未確認】 |
| Met 261851（1976.607.51） | Karnak (Thèbes), Cour du Palais - Vue Prise de Point I | 古い写真（同上、Teynard）。神殿の中庭 | 同上 | https://www.metmuseum.org/art/collection/search/261851 | https://images.metmuseum.org/CRDImages/ph/original/DP71356.jpg | どの中庭かは【未確認】。同じ写真がゲッティにもある（65fafc0d-9c10-4140-aac2-29f48802e260、細かくは見ていない） |
| Met 287133（2005.100.376.69） | Promenoir de Thoutmès III - Dernières galeries du Palais de Karnac (Thèbes) | 古い写真（1849〜50年、Du Camp）。トトメス3世の祝祭殿（アク・メヌ） | 同上 | https://www.metmuseum.org/art/collection/search/287133 | https://images.metmuseum.org/CRDImages/ph/original/DP131884.jpg | 「Promenoir」を祝祭殿と訳したのは担当（【未確認】） |
| Getty 84.XB.1233.27 | [Relief scenes on temple walls at Karnak] | 古い写真（1859〜60年撮影、1862年焼き付け、Henry Cammas と André Lefèvre）。説明では「カルナックの神殿の石の壁。彫った聖刻文字と浮き彫りの場面で覆われる」 | CC0（Linked Art） | https://www.getty.edu/art/collection/object/108ZMV | https://media.getty.edu/iiif/image/0a03b752-14af-4cfa-b889-188d37de68df/full/full/0/default.jpg | どの壁かは【未確認】 |
| Getty 84.XM.1382.47 | [Karnak, The Prisoners of Thutmose III] / [Karnak, Les Prissoniers de Toutmes III] | 古い写真（1880〜1889年、Antonio Beato）。説明の文はない | CC0（同上） | https://www.getty.edu/art/collection/object/104BQ6 | https://media.getty.edu/iiif/image/5c239549-6574-4d03-9eb9-ee86a9008e1a/full/full/0/default.jpg | トトメス3世が征服した土地の名の列（捕虜の姿で書く）らしい。どの塔門かは【未確認】 |
| Getty 84.XM.1382.50 | [Karnak, The Sanctuary, Taken in 1875] / [Karnak, Le Sanctuaire, Prise en 1875] | 古い写真（1875年、Antonio Beato）。至聖所 | CC0（同上） | https://www.getty.edu/art/collection/object/104BQ8 | https://media.getty.edu/iiif/image/7c1b9d1f-823f-4ff1-869f-bf0cea7dc955/full/full/0/default.jpg | 花崗岩の至聖所かは【未確認】。Beato の「[Karnak - The Sanctuary]」（84.XM.473.11、https://www.getty.edu/art/collection/object/1045HA）もある |
| Rijksmuseum RP-F-1997-28-17 | Reliëfs op de oude tempel van Karnak（台紙の題「E 82. Bas-reliëfs, Tempel van Karnak」） | 古い写真（1862〜1895年ごろ）。カルナックの浮き彫り | PDM（1-1 と同じ） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-1997-28-17--6549bb43b9d086213e265a31ba4a8c33 | https://iiif.micr.io/DyEWt/full/max/0/default.jpg | どの壁かは【未確認】 |
| Rijksmuseum RP-F-F00992-AP | Karnak. Pylone, côté nord（写真の題） | 古い写真（1870〜1898年ごろ）。塔門の北側 | PDM（同上） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-F00992-AP--55741c12f6e5f2152634e0a22a62933e | https://iiif.micr.io/UJBSH/full/max/0/default.jpg | どの塔門かは【未確認】 |

- ほかに、カルナックの古い写真がたくさんある（細かくは見ていない）：Met の Félix Teynard の写真（1976.607.43〜1976.607.68 の並び。大列柱室、スフィンクスの参道、第3塔門の「Colosse de Spath Calcaire」〔261866〕など）、Maxime Du Camp の写真（コンス神殿、オベリスク、大列柱室の門など。Met の写真はどれも API の `isPublicDomain` が True）、ゲッティの Bonfils・Beato の写真（オベリスク、聖なる池、大列柱室など）、アムステルダム国立美術館の 200346122（トトメス1世とハトシェプストのオベリスク）・200353335（Francis Frith「Zaal van Shishak」）。ゲッティとアムステルダムのこれらは、ライセンスを1件ずつは見ていない（【未確認】）。Met の Du Camp の「sanctuaire de granit」の写真は、シカゴ美術館（ARTIC）にも同じ版がある（144238〜144240。API の `is_public_domain` が True。画像の URL は取っていない）。
- クリーブランド美術館（Cleveland Museum of Art）の API（`share_license_status` が CC0）で「Karnak」を探すと、アクエンアテンの時代の石材（タラタート）が4点出た：1959.188「Talatat: Portrait of Nefertiti」（`find_spot` が East Karnak。https://clevelandart.org/art/1959.188 、画像 https://openaccess-cdn.clevelandart.org/1959.188/1959.188_web.jpg）、1959.187「Talatat: Men Hoeing the Earth」（来歴の欄に「Karnak」）、1976.4（1959.188 と同じ題）、1959.186「Talatat: Nefertiti Offers to the Aten」（この2点の見つかった所は見ていない）。実物の写真。API の記録だけで確かめ、作品の頁は開いていない。タラタートが後の王の塔門の中に詰め物として使われた、というのは担当の知識（【未確認】）。どれもクリーブランドにある物で、カルナックでは見られない。

## 4. ギザ・サッカラ・ダハシュール・カデシュ
観光地：ギザ、サッカラ、ダハシュール。カデシュの戦いの浮き彫りは、アブ・シンベル・ラメセウム・ルクソール神殿など。

目当ての物（セラペウム、ウナスのピラミッド・テキスト、重さを逃がす部屋の落書き〔クフの名〕、パン作りの浮き彫り〔ティのマスタバなど〕、カデシュの戦いの浮き彫り）のうち、使えるライセンスで名前まで分かったのは、セラペウムの中の写真だけだった。

### 4-1. 古い写真と図面

確かめ方：ベルリン工科大学建築博物館は 3-1 と同じ（作品の頁を開いて「Werk und Digitalisat sind gemeinfrei (CC0 1.0 Universal …)」を確かめた）。アムステルダム国立美術館は 1-1 と同じ（PDM、作品の頁は開いていない）。ウェルカム・コレクションは 3-1 と同じ（API の license。作品の頁は開いていない）。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| Architekturmuseum F 7351 | Serapeum, Sakkara: Innenansicht mit Sarg | 古い写真（Félix Bonfils、年は【未確認】）。セラペウムの中と、石の棺 | CC0（所蔵の頁とヨーロピアナ） | https://doi.org/10.25645/1ze4-dhyy（開くと https://architekturmuseum.ub.tu-berlin.de/P/146942.php） | https://architekturmuseum.ub.tu-berlin.de/index.php?BEX=14694299（HEAD で 200、jpeg） | 今のサッカラのセラペウム（公開と券は【未確認】） |
| Architekturmuseum F 17804 | Mastaba des Ti, Sakkara: Ansicht, Relief | 古い写真（Jean Pascal Sébah。ヨーロピアナの記録の年は1890）。ティのマスタバの浮き彫り。どの壁・どの場面かは説明になく【未確認】 | CC0（所蔵の頁とヨーロピアナ） | https://doi.org/10.25645/5fge-ptkv（開くと https://architekturmuseum.ub.tu-berlin.de/P/399441.php） | https://architekturmuseum.ub.tu-berlin.de/index.php?BEX=39944199 | パン作りの場面かは【未確認】。今のサッカラにある墓（公開は【未確認】） |
| Rijksmuseum RP-F-F01148-DV | Interieur van een graftombe te Sakkara（写真の題「Interieur du tombe de (...) Sakkara」） | 古い写真（1895〜1905年ごろ、C. & G. Zangaki）。サッカラの墓の中。どの墓かは、題の名が読めない所（「(...)」）があり【未確認】 | PDM（1-1 と同じ） | https://www.rijksmuseum.nl/nl/collectie/object/RP-F-F01148-DV--eb6ddb40ec62512e157b005ee11b8467 | https://iiif.micr.io/pdmsT/full/max/0/default.jpg | |
| Architekturmuseum Inv. Nr. 44842 | Cheops-Pyramide, Gizeh. »Campbells Grab«: Grundriss und Schnitt der sog. Campbell-Kammer, Maßstabsleiste, 3 echte und 1 unechtes Gewölbe (2 Blätter, linkes Blatt Nach- oder Durchzeichnung nach Howard Vyse II, 131) | 図面（Ferdinand Alexander von Quast、鉛筆、透かし紙。左の紙は Howard Vyse の本の第2巻131頁を写した物） | CC0（所蔵の頁とヨーロピアナ） | https://doi.org/10.25645/jbnk-gfg3（開くと https://architekturmuseum.ub.tu-berlin.de/P/168417.php） | https://architekturmuseum.ub.tu-berlin.de/index.php?BEX=16841799 | 題は「クフのピラミッド」の下に「キャンベルの墓」と書く。大ピラミッドのいちばん上の重さを逃がす部屋（キャンベルの部屋）の図か、スフィンクスの近くの別の墓（キャンベルの墓）の図かは【未確認】。クフの名の落書きが描かれているかも【未確認】 |
| Architekturmuseum Inv. Nr. 44836 | Cheops-Pyramide, Gizeh: Querschnitt mit Bezeichnungen, Türsturz, Gangquerschnitt, Maßstabsleiste (Nach- oder Durchzeichnung …) | 図面（Ferdinand Alexander von Quast）。クフのピラミッドの断面と名前の書き込み | CC0（同上） | https://doi.org/10.25645/8pcp-93hm（開くと https://architekturmuseum.ub.tu-berlin.de/P/168332.php） | https://architekturmuseum.ub.tu-berlin.de/index.php?BEX=16833299 | 重さを逃がす部屋が描かれているかは【未確認】 |
| Wellcome V0038637（作品 yfdqywj9） | The Abou Simbel temple (the Sun Temple of Ramesses II), Nubia, Egypt: interior with standing colossi. Photograph by Jean Sébah, ca. 1890. | 古い写真（1890年ごろ、Jean Sébah）。アブ・シンベル大神殿の中と、立つ巨像 | PDM（API の license が `pdm`） | https://wellcomecollection.org/works/yfdqywj9（取り寄せて 200 を見ただけ） | https://iiif.wellcomecollection.org/image/V0038637/info.json（IIIF の情報） | カデシュの戦いの浮き彫りが写るかは【未確認】 |

- セラペウムに関わる物として、メトロポリタン美術館のアピスの牛の小像（Met API の `isPublicDomain` が True）：545261（17.190.62「Apis Bull Statuette」、象牙、664〜343 BCE、https://www.metmuseum.org/art/collection/search/545261 、画像 https://images.metmuseum.org/CRDImages/eg/original/17.190.62_rp.jpg）、553243（90.6.86「Coffin Footboard depicting Apis bull carrying mummy」、ca. 721〜525 BCE、https://www.metmuseum.org/art/collection/search/553243 、画像 https://images.metmuseum.org/CRDImages/eg/original/LC-90_6_86_EGDP033976.jpg）。ほかに銅の合金のアピス像（570723・570724・552470・570725・570713・570714、552603 はファイアンス）。実物の写真。どれもニューヨークにある物で、サッカラでは見られない。
- アムステルダム国立美術館に、セラペウムで見つかった品を写した Charles Marville の写真（RP-F-2001-7-1613-1・-2・-3・-5・-6。番号 200736596、200736804、200736808、200736814、200736815）がある。ライセンスと中身は細かく見ていない（【未確認】）。
- ラメセウム（カデシュの浮き彫りがある神殿の1つ、というのは担当の知識）の古い写真は、アムステルダム国立美術館に9件（Bonfils の RP-F-F00992-AL・-BA、Frith の RP-F-F25403-T「Osirispijlers en de kolos van Ramses II van het Ramesseum」など）ある。題はどれも外観や柱・巨像で、カデシュの浮き彫りを写した物は見つからなかった。ライセンスは細かく見ていない（【未確認】）。
- アブ・シンベルの外観の古い写真は、クリーブランド美術館に7件（CC0。1992.234「Large Speos - View taken from the Sand Slope (Temple of Ramesses II), Abu Simbel」〔1851〜52年〕など）ある。中の浮き彫りの写真はなかった。
- インターネット・アーカイブに Howard Vyse の「Operations carried on at the pyramids of Gizeh」がある。operationscarri00vysegoog（Google がオックスフォードの本をスキャンした物）は `possible-copyright-status` が `NOT_IN_COPYRIGHT`、operationscarrie01howa（第1巻、ピッツバーグ大学の本）は欄がない。重さを逃がす部屋の石の印（クフの名）を写した図版がどの頁にあるかは見つけられなかった（【未確認】）。

## 5. 使えない物

### 5-1. ライセンスが合わない物

| 所蔵とID | 題・中身 | 使えない理由と確かめ方 |
| --- | --- | --- |
| ハレ大学・州立図書館（ULB Sachsen-Anhalt）の Lepsius「Denkmäler aus Aegypten und Aethiopien」の電子版（https://edoc3.bibliothek.uni-halle.de/lepsius/） | レプシウスの図版集。王家の谷の墓の壁の模写が入っているかは【未確認】（どの図版も見ていない） | サイトの使い方の頁に「Die auf dieser Website angebotenen Inhalte dienen ausschliesslich privaten Studienzwecken. Eine Veröffentlichung in jedweder (auch elektronischer) Form bedarf der ausdrücklichen vorherigen Genehmigung …」（個人の勉強だけ。公開には前もって許しが要る） |
| Wellcome 作品 dx43umdb（画像 n33ep346・ajy764c3） | Egypt: the "statues of Memnon". Colour lithograph by G.W. Seitz, ca. 1878, after Carl Werner, 1871. | API の license が `cc-by-nc`（NC） |
| Met 591847 | ベルゾーニの本（「Belzoni」の検索で出た物。題は細かく見ていない） | Met API の `isPublicDomain` が False |
| Met 555206・558600・555114 | 「Khufu」の検索で出た品（クフの名のスカラベなど。題は細かく見ていない） | Met API の `isPublicDomain` が False |
| 大英博物館 EA 10554（グリーンフィールド・パピルス）の今の画像 | メジェドの挿絵のあるパピルス | 1回目の7章のとおり CC BY-NC-SA（NC） |

### 5-2. 決まりがはっきりしない物

この節の昔の本の図版は、この一覧を書いた後のユーザーの判断「昔の本の図版を使ってよい」（2026-12-13、[FREE_ASSETS_GUIDE.md 7.12](../../../../../authoring/FREE_ASSETS_GUIDE.md#712-昔の本の図版2026-12-13)）で、使える物になった。

| 所蔵とID | 題 | 何が写っているか | ライセンスと確かめ方 | 作品の頁 | 画像のURL | メモ |
| --- | --- | --- | --- | --- | --- | --- |
| IA greenfieldpapyru00ness（イリノイ大学の本） | The Greenfield papyrus in the British museum（1912、E. A. Wallis Budge） | パピルスの図版。本文の「PLATE XV (Sheet 12)」の項に「A human form shrouded in a covering … from the upper part of the covering two eyes … look out. This figure probably represents the god Metchet」 | 【未確認】IA の項目（`https://archive.org/metadata/greenfieldpapyru00ness`）にライセンスの欄も `possible-copyright-status` もない。本は1912年の出版、Budge は1934年没（どちらも IA の記録と担当の知識。著作権が切れているかの判断はしていない） | https://archive.org/details/greenfieldpapyru00ness | 【未確認】（説明は IA の本の中の検索で61枚目。図版 XV の頁は【未確認】） | 大英博物館のパピルス（EA 10554）の本。大英博物館の今の画像は CC BY-NC-SA（1回目の7章）だが、これは1912年の本の図版。参考資料 |
| IA india.history.resource.100529 | Plates illustrative of the Researches and Operations of G. Belzoni in Egypt and Nubia（IA の日付は1822） | ベルゾーニの図版集。KV17 の壁の模写が入っているかは【未確認】（どの図版も見ていない） | 【未確認】IA の項目にライセンスの欄も `possible-copyright-status` もない | https://archive.org/details/india.history.resource.100529 | 【未確認】 | KV17 の「ベルゾーニの墓」の名のもとになった人の本 |

- ほかに IA の項目で欄がなかった物：Carter の本の第2巻・第3巻の写し（in.ernet.dli.2015.77328 ほか）、Vyse の本の operationscarrie01howa。
- 反対に、IA の Lepsius「Denkmäler aus Aegypten und Aethiopien」（denkmaler-aus-aegypten-und-aethiopien）は `licenseurl` が PDM だが、上げた人は個人で、どこのスキャンかは書かれていない。KV9・KV17 の図版がどの頁にあるかは見つけられなかった（【未確認】）。

## 6. 見つからなかった物

使えるライセンスで、目当ての物そのものが写っていると説明に書かれた画像は、次の物について見つからなかった。

- 王家の谷：KV9 の天井のヌト（昼の書・夜の書）、洞窟の書、大地の書。KV17 の天文の天井、牡羊の頭の太陽、門の書、井戸の竪穴、「ベルゾーニ」の浮き彫り（1-1 の写真のどれかに写っている見込みはあるが、説明には書かれていない）。KV62 の玄室の壁（12頭のヒヒ、ヌト、アイの口開け）。
- エジプト考古学博物館・GEM：ツタンカーメンのマスク・棺・玉座・アヌビスの厨子・セネトの本物の写真（2-2 の写しの写真だけ）。クフの船。メジェドの JE 95637（アンクセンムト）・S.R. VII 10222（タバケンコンス）と、JE 95658 の模写・線画。クフの象牙の小像とイウヤの「死者の書」は、本の図版がどの頁にあるかまで確かめられていない（2-3）。
- カルナック：ハトシェプストの赤い祠堂（3-1 の砂岩の石材が赤い祠堂の物かは【未確認】）、「アンクの水」の場面、第1塔門の裏の日干しれんがの坂、パネジェムの巨像、カデシュの戦いと平和条約の壁（セティ1世の戦いの壁の写真はある）。
- ギザ・サッカラ・ダハシュール：ウナスのピラミッド・テキスト、重さを逃がす部屋のクフの名の落書き（4-1 の図面は中身が【未確認】）、パン作りの浮き彫り（4-1 のティのマスタバの浮き彫りの写真は、どの場面か【未確認】）、ダハシュールの物。
- カデシュの戦いの浮き彫り（アブ・シンベル・ラメセウム・ルクソール神殿のどれも）。

## 7. 読めなかった所

- ウィキメディア・コモンズ：API に1回だけ問い合わせ（「KV9 Ramesses VI ceiling」）、すぐ HTTP 429（問い合わせが多すぎる）が返ったので、そこでやめた。
- Openverse の API：HTTP 429。
- アメリカ議会図書館（LOC）の写真（Matson の集まり）：429 が何度も返り、大きな返事は途中で切れた。「Tutankhamen」で12件（「Items from Tutenchamun's tomb. Copies」、番号 2019700139・2019700162・2019700164・2019700166〜2019700174）が出たが、権利の文は読めなかった。「Seti tomb」「Rameses VI」は0件。
- metmuseum.org の検索の頁：429（Vercel の確認の画面）。Met API の古い検索の口（`/public/collection/v1/search`）は 410（もう使えない）で、新しい `/public/collection/v1.1/search` を使った。検索で出た番号のうち、`objects/<番号>` が 404 になる物がいくつかあった。
- ゲッティの SPARQL：正規表現の問い合わせは切られた。「Biban」「Seti」「Sethi」「Tomb of S」「Sakkarah」も、つながりが切られて答えがなかった。「Karnak」「Belzoni」「Valley of the Kings」「Tombeau」は答えがあった（王家の谷は谷の眺めと KV1〔ラメセス7世〕の中の写真で、目当ての墓はなかった）。「Ramesseum」「Abu Simbel」は、答えが遅いので途中でやめた。
- ハイデルベルク大学の電子図書館（https://digi.ub.uni-heidelberg.de/diglit/lepsius 、レプシウスの図版集）：機械よけの確認（Anubis）の画面が出て、読めなかった。確認を避ける操作はしていない。
- ニューヨーク公共図書館の Digital Collections：機械よけ（Incapsula）で「Request unsuccessful」。
- 試していない所：スミソニアン（API に鍵が要る）、ブルックリン美術館、ウォルターズ美術館、ルーヴル、ベルリン国立博物館、ペトリー博物館、シカゴ大学の古代文化研究所（ISAC）。
- 作品の頁を開かず、API やヨーロピアナの記録だけで確かめた物が多い（各節の「確かめ方」に書いた）。画像の中身は、どれも開いて見ていない。
