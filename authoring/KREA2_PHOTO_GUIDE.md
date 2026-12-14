# Krea 2 で写真を作るやり方（アルバム・SNS）

アルバムの写真と SNS の写真を、画像を作る AI（Krea 2）で作るときの、プロンプト（英文）の書き方と、頼み方・受け取り方の手引きです。インド編の作り直し（02〜09）で分かったことを、2026-11-27 にまとめ直しました。アルバムと SNS の Krea 2 の依頼は、この手引きに従って書きます。

- インド編・エジプト編で、アルバムの写真にする場面（どの行を絵にするか）を選んだやり方は [アルバムの写真にする場面の選び方](ALBUM_SCENES_GUIDE.md) にあります。
- エジプト編のアルバムの写真にあった「主人公を写さない・ヒロインの顔を正面から描かない」決まりは、ユーザーに聞かずに作られたもので、2026-12-10 にユーザー判断で消しました（[場面の選び方の8章](ALBUM_SCENES_GUIDE.md#8-消した決まり2026-12-10)）。
- 人に描いてもらう絵（立ち絵・ミニゲームの絵など）の依頼書は [発注マニュアルの5章](ORDERING_MANUAL.md#5-絵の依頼書) です。この手引きは、ユーザーが ComfyUI で Krea 2 を回して作る写真だけを扱います。
- 人物の外見の英文は、旅行編ごとの `journeys/<旅行編ID>/authoring/album-photos/00_characters.txt` にあります（インド編は[こちら](../journeys/golden_triangle/authoring/album-photos/00_characters.txt)）。
- 写真の決め手・画角・光を、ポーズ・アングル・光などの部品の組み合わせで考えるやり方と、部品の英文の案は11章です（2026-12-11 のユーザーの言葉「このような考え方をしてもらいたいです」）。
- これまでの生成の記録と原因の調べは [album-photos/README.md](../journeys/golden_triangle/authoring/album-photos/README.md) と [08_strategy_krea2.md](../journeys/golden_triangle/authoring/album-photos/08_strategy_krea2.md) です。この手引きと食い違うときは、この手引きに従います。

## 0. 外見の文と絵柄の文を縮めない（2026-12-02 の失敗）

2026-12-02、FLUX.2 の手引きの「30〜80語がよい・主役を先に・質の語は効かない」を当てはめて、作り直しの17件を短く書き直した（絵柄の文を `Clean anime illustration, thin line art, soft cel shading…` に替え、ヒロインの外見文を約27語、ほかの人物を1行、クオッカを服1語に縮めた）。ユーザーが J-122 を回すと、**絵柄がまったく違う絵（平たい塗りの別の画風）になり、ヒロインの服も崩れた**（帽子が別の形、ボタン・プリーツのスカートがない、バッグが丸い肩掛け）。17件は元の書き方に戻した。

- 縮めてはいけない：5.1 の絵柄の文（`sparkling eyes with bright highlights` を含む。外すのは 5.1 の目を閉じる顔の絵だけ）、5.2 のヒロインの外見文（プリーツのスカート・ボタン3つ・ひじまでの袖・足首までの丈・黒いサンダル・一色の髪・琥珀色の目・野球帽）、00_characters.txt のほかの人物の英文、5.3 のクオッカの文（LoRA を使うときも服・尾・大きさの文は残す）。これらは、採用された絵を作った文で、1章の結論（縮めない）は正しかった。
- Krea 2 の公式の手引きは「長く詳しいプロンプトが一番よい」と書く（[krea-ai/krea-2 の prompting.md](https://github.com/krea-ai/krea-2/blob/main/docs/prompting.md)）。FLUX.2 の30〜80語の目安を Krea 2 に当てはめない。
- **描かない物を決める**（2026-12-02 のユーザーの指摘「窓越しの祖母の存在を一切プロンプトに書いてはいけません。窓越しに見上げてるカムラとそばにいるヒロインの存在だけでいいのです」）：場面の全部を1枚に描こうとしない。描きにくい人・重なりやすい人・移りやすい物は、プロンプトに一切書かず、写る人の視線や動作で、その存在を分からせる（J-122 は、窓の中の祖母を書かず、窓を見上げるカムラと、そばのヒロインだけにした）。書いた人は、たとえ「影だけ」「窓の奥」と書いても描かれ、2人になったり、はっきり出すぎたりする。
- 調べて使えること：決め手の動作は人ごとに位置・相手との関係と一緒に、画角のすぐ後に書く（4章の順のまま）。場面と背景の文に、ぼんやりした語を足さない。

## 目次

- [0. 外見の文と絵柄の文を縮めない（2026-12-02 の失敗）](#0-外見の文と絵柄の文を縮めない2026-12-02-の失敗)
- [1. 画風が変わった原因（2026-11-27）](#1-画風が変わった原因2026-11-27)
- [2. 決まり（10か条）](#2-決まり10か条)
- [3. 生成の設定](#3-生成の設定)
- [4. プロンプトの組み立て](#4-プロンプトの組み立て)
- [5. 決まった文（そのまま貼る）](#5-決まった文そのまま貼る)
- [6. 場面の文の書き方](#6-場面の文の書き方)
- [7. SNS の写真](#7-sns-の写真)
- [8. 依頼ファイルの形](#8-依頼ファイルの形)
- [9. 届いたら点検すること](#9-届いたら点検すること)
- [10. 画風の確かめ（試作3枚）](#10-画風の確かめ試作3枚)
- [11. 部品を組み合わせる（2026-12-11）](#11-部品を組み合わせる2026-12-11)

## 1. 画風が変わった原因（2026-11-27）

09（2026-11-27 に67枚を差し替えた作り直し）の絵から、ヒロインの見た目と絵の塗りが、それまでの絵と変わっています。ゲームに入っている絵を、02（ヒロイン1人の183枚）・05（ほかの人物も写る絵の作り直し）・09 に分けて見比べました。

| | 02・05 の絵（見本にする） | 09 の絵（変わった） |
| --- | --- | --- |
| 髪 | まっすぐ寄りのボブで、毛先だけ軽くはねる | 強いくせ毛・巻き毛。量が増えて暗い |
| 服の襟 | 立ち襟に小さなボタンが3つ | 丸首。Tシャツのようなワンピース |
| バッグ | 胸の前に斜めに掛けた小さな黒いボディバッグ（立ち絵と同じ） | 腰の横に下がる四角い肩掛けのバッグ |
| 目 | 大きく、光が入る | 小さめで、光が少ない |
| 線と塗り | 細い線、明るい色 | 太い線、ざらついた質感、濃い茶色の影。顔が写実寄り |
| クオッカ | 丸い顔の、ぬいぐるみのような姿 | 本物の動物に近い頭と毛 |

プロンプトを比べると、変わったのは 09 からです。

| | 02 | 05 | 09 |
| --- | --- | --- | --- |
| 画風の文 | `sparkling eyes with bright highlights` あり | あり | **外した** |
| ヒロインの外見文 | 立ち絵を見て書いた長い文（約75語） | 同じ | **短くした**（`wavy brown bob`・`long white dress`・`black crossbody bag`） |
| クオッカの外見文 | （写さない） | 長い文（約60語） | **短くした**（`gentle smile`・`big glossy dark-brown eyes` などが消えた） |
| ほかの人物 | — | 00_characters.txt の英文をそのまま | 15〜25語に縮めた（絵ごとに違う縮め方） |
| 1件の長さ（平均） | 172語 | 334語 | 149語 |

- **原因は、決まった文を短くしたこと**です。`wavy brown bob` が巻き毛に、`long white dress` が丸首のワンピースに、`black crossbody bag` が肩掛けのバッグになりました。`sparkling eyes` を外したことで、目と顔の描き方も変わりました。
- 短くしたのは、同じ人物が2人出る絵を減らすため（[08 の作戦1](../journeys/golden_triangle/authoring/album-photos/08_strategy_krea2.md#作戦1書き方を変える費用なし全部の作り直しに使う)）でした。けれども、重なりが直ったのは主に「否定の文を消した」ほうの効き目で、09 でも重なりは残りました（J-091・J-097 など）。
- `sparkling eyes` を外したのは、目を閉じる絵（眠る・くしゃみ）とぶつかると考えたからでした。けれども、外しても A-062（眠る）・D-111・A-070（くしゃみ）は出ませんでした。外した得はなく、画風が変わっただけでした。
  - 2026-12-11：09 は全件で外し、外見の文も一緒に縮めた。目を閉じる顔とぶつかる所だけは直す、とユーザーが決めた（5.1）。
- 05 は長い文のままで、画風は 02 とそろっています。決め手の文を外見の文より前に置いても、画風は変わっていません。

**結論：画風の文と、ヒロイン・クオッカ・ほかの人物の外見文は、決まった文を全件そのまま使い、絵ごとに縮めたり言い換えたりしない。** 否定の文を書かないこと、表情を体の形で書くことなど、09 で効いた書き方は続けます。

> 2026-11-29：10章の試作で、決まった文をそのまま使っても画風は戻らなかった（髪が長く波打つ・バッグが腰の横・塗りが濃い・クオッカが本物の動物寄り）。上の見立てだけでは足りず、原因はまだ分かっていない（[album-photos/README.md の「10 の結果」](../journeys/golden_triangle/authoring/album-photos/README.md#10-の結果試作3件2026-11-29)）。

## 2. 決まり（10か条）

1. **画風の文は、決まった4つのどれかをそのまま使う**（5.1）。語を足したり外したりしない。目を閉じる顔の絵だけ、5.1 のとおり目のきらめきの語を外す。
2. **ヒロインとクオッカの外見文は、決まった文をそのまま使う**（5.2・5.3）。変えてよいのは、決めた所（服を替える・腰から上で足もとを外す・裸足でサンダルを外す・クオッカの表情）だけ。
3. **ほかの人物の外見文は、00_characters.txt の英文をそのまま使う**（5.4）。外すのは、手に持つ物の句（`holding …`・`carrying …`）だけ。
4. **否定の文を一切書かない**（`no`・`not`・`only`・`without`・`faceless`・`close-up`・`each appearing only once`・`No text, no logos …`）。欲しいものだけを書く（6.1）。
5. **人・持ち物・位置は1度だけ書く**。決め手の文で位置と動作を書き、外見の文で見た目を書く。同じ物を2つの文に書かない。
6. **決め手（その写真の見どころ）を、外見の文より前に書く**（4章の順）。
7. **表情は、顔と体の形で書く**。感情の語（surprised など）だけにしない。出にくい表情は、同じ場面の別の瞬間に替える（6.3）。
8. **画角は人数で決める**。3人以上は全身か膝から上。腰から上は2人まで。`close-up` の語は使わない（6.2）。
9. **字の出やすい物は、なるべく画面に出さない**。出すときは色・模様・形だけを書く（6.4）。
10. **種は1つ**（3章）。うまくいかなければ、種を増やさずプロンプトごと書き直す。書き方は1通り（文で書く。09 の A の形）にする。
    - 2026-12-14 のユーザーの言葉「戦略的に訂正しないのもありですし、少し変えたものを入れて一枚の写真を2つ,3つ、4つのプロンプトとかで作ってみるのもありです。もっとも効率的なのは、何をどのように出したいかでプロンプトに効く言葉を調べることです。ヒロインのバッグの言葉のように」。作り直しでは、1枚に少し違うプロンプトを2〜4通り書いてもよく、前と同じ文をもう一度回してもよい。エジプト編の 12 は、1枚に2通り（ファイル名の後ろに `_a`・`_b`）で書いた（[エジプト編の README の「12」](../journeys/egypt/authoring/album-photos/README.md#12重いものが残った絵の作り直しの依頼2026-12-14)）。

## 3. 生成の設定

これまでと同じにし、変えません。設定を変えると画風も変わるためです（変えるときは、10章の試作で先に確かめる）。

| 項目 | 値 |
| --- | --- |
| モデル | `krea2_turbo_bf16-Q5_1.gguf`（Krea 2 Turbo） |
| 文の読み取り | `qwen3vl_4b_fp8_scaled` |
| 手順 | 8ステップ、cfg 1.0、`er_sde` ＋ `simple` |
| 大きさ | 1344×896（3:2。アルバムも SNS も枠は 3:2） |
| 負のプロンプト | 空（cfg 1.0 では効かない） |
| 参照画像 | 使わない（文だけで作る） |
| 種 | `batch_size` 1（どの項目も。2026-12-01 のユーザー判断「種は1つで良い。うまくいかなければプロンプトごとやり直した方が経済的」） |
| ファイル名 | SaveImage の `filename_prefix` を、依頼ファイルの「ファイル名」の行にする |

送るとき：zip は1つ25MBくらいまでに分けます（約29MBを超えると途中が切れた）。届いた絵は全部送ります。

## 4. プロンプトの組み立て

1つの文（英文）を、次の順に並べます。

1. **画風の文**（5.1 の4つのどれか）
2. **写真の文**（SNS だけ。7章）
3. **人数と画角と場所の一言**：`Two full figures by a lake, head to toe at eye level.`・`Three figures at an arched entrance, a medium-wide shot at eye level, full figures.`・`A young woman seen from the waist up in a narrow Delhi lane.`
4. **決め手**：人ごとに1文。位置（左・中・右）、動作、顔と体の形。いちばん大事な人から。
5. **外見の文**：人ごとに1文。決まった文をそのまま。4 と同じ呼び名・同じ順で。
6. **場所**：名所の名前と、見て分かる形・色・材料。
7. **光**：最後の1文（時間・光の向き・空気）。

- **呼び名をそろえる**：ヒロインは `the young woman`、主人公は `the quokka`。ほかの人物は役の語（`the elderly woman`・`the tea stall owner`・`the bride`）で、4 と 5 で同じ語を使います。ほかの若い女性を `young woman` と呼ばない（ヒロインと混ざる）。
- **長さの目安**：決まった文が長いので、1人で約150〜200語、2人で約200〜270語、3人で約260〜340語になります。縮めるのは決め手・場所・光の文だけです。
- 1人の絵も同じ順にします：`A young woman seen from the waist up …` → 決め手 → `The young woman has …`（外見）→ 場所 → 光。

## 5. 決まった文（そのまま貼る）

### 5.1 画風の文

| どの絵か | 文 |
| --- | --- |
| 顔の写る人がいる・日が当たる（屋外の昼・夕方、日の差す屋内） | `Detailed modern anime illustration with rich soft shading, fine detailed hair strands, sparkling eyes with bright highlights, warm sunlight, highly detailed background.` |
| 顔の写る人がいる・日が当たらない（夜・雨・曇り・暗い屋内・明け方） | `Detailed modern anime illustration with rich soft shading, fine detailed hair strands, sparkling eyes with bright highlights, highly detailed background.` |
| 顔の写る人がいない・日が当たる（人のいない絵、手だけ・後ろ姿だけの絵） | `Detailed modern anime illustration with rich soft shading, warm sunlight, highly detailed background.` |
| 顔の写る人がいない・日が当たらない | `Detailed modern anime illustration with rich soft shading, highly detailed background.` |

- **目を閉じる顔の絵**（2026-12-11 のユーザー判断「目を閉じる表情とぶつかるので、これはぶつかったところは修正してもらいたい」）：決め手の顔が、目を閉じる（眠る・目をつぶる）、目を細めて笑う（`eyes crinkled`・`eyes creased`）、まぶたが下りる（`half-lowered eyelids`・`heavy eyelids`・`eyelids drooping`）のどれかの絵は、上の文から `sparkling eyes with bright highlights, ` を外します（`Detailed modern anime illustration with rich soft shading, fine detailed hair strands, warm sunlight, highly detailed background.` と、`warm sunlight, ` のない形）。目が開いている顔（`eyes narrowed` の目を凝らす顔、`eyes lowered` の目を伏せる顔）は外しません。1章のとおり、09 では外した絵で目と顔の描き方が変わったので、届いたら画風（9章）を見本と見比べます。
- 人のいない絵で髪と目の語を書くと、人が描かれやすくなります。だから顔の写る人がいない絵だけ、その2語を外します。

### 5.2 ヒロイン

> 2026-11-29：髪とバッグの所を、ユーザーが送った立ち絵に合わせて直した。前の文の `shoulder-length … bob hair with slightly wavy tips`（肩までの長さ・毛先が波打つ）と `with the bag resting at her front hip`（バッグが腰の前）が、髪が長く波打つ絵とバッグが腰に下がる絵（[12 の一覧](../journeys/golden_triangle/authoring/album-photos/12_heroine_redo_list.md)）のもとになっていたと見て、立ち絵のとおり「あごまでの長さ・一色の焦げ茶・前髪・毛先が少し内に巻く」「細い黒いボディバッグを胸の高い所に」にした。服の文は変えていない。11 の対照の試作は、前の文のまま（見本の絵を作ったときと同じ文で比べるため）。

> 2026-12-13：バッグの所を、エジプト編の 05 で替えた `fanny pack` の文にした（2026-12-11 のユーザーの言葉「バッグ(ウエストポーチ)のプロンプトは、fanny packが良いようですね」。2026-12-13、前の `sling bag` の文で書いたエジプト編の 08・09 を、ユーザーが「05で直す前の sling bag の書き方だった という致命的なもの」とした）。前の文 `a small slim black crossbody sling bag worn high across her chest` では、縦長のポーチ・片掛けのリュック・四角い鞄になる絵が多く、05 の文では身につけた44枚がどれも横長の丸いポーチを斜めに掛けた形で出た（[エジプト編の README](../journeys/egypt/authoring/album-photos/README.md)）。

いつもの服・全身（足もとまで写る絵）：

```text
The young woman has chin-length bob hair in one even dark brown color with soft bangs, the ends curling slightly inward, and warm amber-brown eyes, and wears a light grey baseball cap, a long white A-line dress reaching her ankles with a band collar and three small buttons at the chest, loose elbow-length sleeves, and a light grey pleated underskirt peeking out below the hem, a small black fabric fanny pack worn crossbody, its flat black strap running from her left shoulder diagonally down across her chest and the slim curved pouch with a zip along its top resting on the right side of her chest, and black flat sandals.
```

いつもの服・腰から上（足もとが写らない絵。足もとの語があると、全身の彼女がもう1人出やすい）：

```text
The young woman has chin-length bob hair in one even dark brown color with soft bangs, the ends curling slightly inward, and warm amber-brown eyes, and wears a light grey baseball cap, a long white A-line dress with a band collar, three small buttons at the chest and loose elbow-length sleeves, and a small black fabric fanny pack worn crossbody, its flat black strap running from her left shoulder diagonally down across her chest and the slim curved pouch with a zip along its top resting on the right side of her chest.
```

服を替えるとき：髪と目の所までを残し、`and wears` の後ろだけを替えます。

```text
The young woman has chin-length bob hair in one even dark brown color with soft bangs, the ends curling slightly inward, and warm amber-brown eyes, and wears <服の文>.
```

| 服 | `<服の文>` |
| --- | --- |
| 夜のパーカー | `a light grey hoodie over her long white A-line dress with a band collar, and a light grey pleated underskirt peeking out below the hem`（フードをかぶるなら `a light grey hoodie with the hood up over …`） |
| 帽子を外す | 全身か腰から上の文から `a light grey baseball cap, ` だけを外す |
| 店で買った服 | 旅行編の服の英文（インド編は [02 の頭](../journeys/golden_triangle/authoring/album-photos/02_heroine_only_krea2.txt)：青いサリー・紺のサルワール・カミーズ・木版プリントのクルタ・翡翠色のアナルカリ） |
| 髪を覆う布（モスクのスカーフなど） | 髪と目の所はほかの服と同じに残し、`and wears` の後ろを布の文にする（2026-12-11 のユーザーの言葉「髪の指定を入れた上で、髪を覆う布の文を入れた方がいいかもしれない」。髪の所を外したエジプト編の `C-267b` と 09 の借りた布の5枚は、布の下から長い髪が胸まで出た） |
| 手の模様（メヘンディ）・腕輪 | 服の文は替えず、決め手の文に書く（例 `her palms covered in fresh dark-brown henna patterns`） |
| 裸足 | 全身の文から `, and black flat sandals` だけを外し、決め手の文に書く（例 `barefoot on the marble`・`holding her black sandals by their straps in one hand`）。サンダルを外見の文にも書くと、足と手の両方にサンダルが出るおそれがある（2章の5。2026-12-11 の点検） |

- バッグは、この文のほかに書きません（ほかの人物やクオッカに移るため）。
- 座る絵（2026-12-01）：座ると、身につけたバッグがお腹の前に下がる。（2026-12-14：エジプト編の 11 で置くと書いた21枚のうち8枚は、置いた袋と身につけた袋の2つが出た。置いた袋は箱形にもなりやすかった。12 では、置かずに身につけた文で試した。結果は [エジプト編の README の「12」](../journeys/egypt/authoring/album-photos/README.md#12重いものが残った絵の作り直しの依頼2026-12-14)）座る絵だけ、外見の文のバッグの句（`a small black fabric fanny pack worn crossbody, its flat black strap running from her left shoulder diagonally down across her chest and the slim curved pouch with a zip along its top resting on the right side of her chest`）を外し、決め手の文に `her small black fabric fanny pack, a slim curved zipped pouch on a flat black strap, lies on the seat beside her` と1度だけ書く（置く所は場面に合わせる）。
- 立った腰から上の絵：上の腰から上の文のまま。2026-12-01 に前の `sling bag` の文へ足した `its strap crossing her collarbone and the bag resting just below her collar` は、2026-12-13 の文では使わない（今の文が袋の位置まで書いている）。
- 立ち絵：`public/assets/characters/heroine/default_01/standing_01/neutral.webp`。

### 5.3 主人公（クオッカ）

> 2026-11-29：ユーザーが送った参考画像（[authoring/characters/quokka/reference.jpg](characters/quokka/reference.jpg)。正面・横・後ろの3面）に合わせて書き直した。前の文（ふわふわの毛・短く太い尾・白いスニーカー・白いリュック）は使わない。参考画像の見どころ：頭が大きい2頭身半くらいの姿、内側の濃い大きな丸い耳、星形の光が入る大きな目、猫のような小さな口、灰色のパーカー（白いひも・前のポケット・首まわりにたまったフード）、裾を折り返した濃い灰色のズボン、黒い靴、細長い尾。リュックは背負っていない。

```text
The quokka is a small anthropomorphic quokka traveler about 95 centimetres tall, the top of his head reaching her waist, with cute chibi proportions and an oversized round head, large round ears with darker brown insides and small fur tufts, smooth warm caramel-brown fur, big round glossy dark-brown eyes with small white star-shaped highlights, a small dark-brown button nose, a tiny cat-like smile, small paws and a long slender tapering tail, wearing a loose light grey pullover hoodie with the hood bunched around his neck, white drawstrings and a front pouch pocket, dark charcoal-grey trousers with rolled-up cuffs, and black shoes.
```

- クオッカの表情が決め手の絵（照れる・固まる・にやりとする）だけ、`, a tiny cat-like smile` を外します。
- 大きさ：ヒロインの腰まで（2026-11-29 のユーザー判断）。ヒロインの身長は決まっていないので、20代の日本の女性の平均くらいの約158cmと置き、腰の高さ（身長の約6割）から約95cmとした（3歳くらいの子どもの背）。AI は数字だけだと大きさを外しやすいので、数字とヒロインとの比べ方の両方を書く。
- 大きさを体の関係でも書く（2026-12-01。数字だけでは、彼女の肩から頭まで届く絵が多かった）：決め手の文に、ヒロインがクオッカを見下ろす・話しかけるのにかがむ、など目で分かる形を1つ書く（`she looks down at the quokka`・`she bends down toward the quokka`）。並んで立つときは、クオッカを彼女の半歩前に置く。
- 並んで立つ絵を腰から上にしない（2026-12-11 の点検）：腰から上の枠では、腰までの背のクオッカは枠の下の端にしか入らず、大きく描かれやすい。腰から上にするのは、二人とも座る絵と、クオッカが段や台の上に立つ絵だけ。
- ヒロインが写らない絵では、`, the top of his head reaching her waist` を `, about the height of a three-year-old child` にします。
- 持ち物は文に書きません（参考画像のクオッカは何も持たず、リュックも背負っていない）。場面で物を持つときだけ、決め手の文に1度書きます。バッグの話をクオッカの文に書きません（ヒロインのバッグが移る）。

### 5.4 ほかの人物

```text
The <呼び名> is <00_characters.txt の en>.
```

- en は立ち絵を見て書いた文です。そのまま使い、縮めません。
- en の終わりの、手に持つ物の句（`holding a black smartphone`・`carrying a steaming plate of noodles`・`with a canvas tote bag stuffed with papers` など）は外します。持ち物は、その場面で要るときだけ決め手の文に1度書きます（同じ物を2回書くと2つ出る。杖が2本になった A-131）。ただし、いつも身につけている物（杖・カメラなど）がその人の目印なら、en に残して決め手の文には書きません。
- 服が立ち絵と違う絵（SNS の過去の投稿のふだん着・制服など）：en の `wearing` から後ろの服の所だけを替え、年・体つき・髪・顔の目印の所は残します。
- 主な人物は3人まで en を全部書きます。4人目からと群衆は、外見の文を書かず、決め手の文で `a crowd of listeners`・`a few passers-by in the background` と書きます。

## 6. 場面の文の書き方

### 6.1 否定を書かない（言い換え）

Krea 2 Turbo（cfg 1.0）では、否定の文が効かず、否定した物がかえって出ます（[08 の 2-1](../journeys/golden_triangle/authoring/album-photos/08_strategy_krea2.md#2-1-禁止の文が禁じたものを呼んでいるいちばん大きい)）。

| 書きたくなる文 | 代わりにする |
| --- | --- |
| `She is the only person in the frame.`・`each appearing only once` | 人数を肯定で数える（`Two figures …`）。ほかの人に触れない |
| `no black bag`・`only one cane` | その物に触れない。1度だけ書く |
| `not smiling`・`no smile` | 欲しい顔の形を書く（`lips pressed into a tight line`） |
| `faceless background figures` | `a few passers-by in the background`（顔に触れない） |
| `No text, no signs, no logos, no watermark` | 書かない。字の出やすい物を出さない（6.4） |
| `no close-up`・`no inset panels` | 画角を1つだけ肯定で書く（6.2） |
| `No people` | 人に触れない（人のいない絵は 5.1 の「顔の写る人がいない」の画風の文） |

### 6.2 人数と画角

| 人数 | 画角 | 書き方 |
| --- | --- | --- |
| 1人 | 全身か腰から上 | `seen from the waist up`・`full figure, head to toe` |
| 2人 | 全身か腰から上 | `Two figures from the waist up …`・`Two full figures …` |
| 3人以上 | 全身か膝から上 | `Three full figures, a medium-wide shot at eye level` |

- 重なり（同じ人が2人）の割合は、全身12%・腰から上26%・大写し4枚中3枚でした（05）。近い画角ほど、大写しの彼女がもう1人出ます。
- `close-up` の語は、否定でも使いません。顔に寄った絵が要るときは、全身か腰から上で作って、後で切り抜きます（約2/3を切り出して拡大。少しぼやける）。
- 位置は、人ごとに `On the left, …`・`In the center, …`・`On the right, …` で1度だけ書きます。
- 群衆や通行人は、`in the background`・`in the distance` と奥にいることを書きます（手前に大きくぼけた人が出た D-053・D-096）。
- 群衆の服と色を、ヒロインと違うものとして具体的に書きます（2026-12-01。`people` とだけ書くと、白いワンピース・黒いバッグ・ボブの彼女が群衆に並んだ D-091・D-094・J-116・J-128）。例：`local women in bright red and orange saris and men in white kurtas`。人数は書ける数（十人ほど）にし、遠くに置きます。

### 6.3 表情と動作

顔と体の形で書きます（感情の語だけにしない）。

| 表情・動作 | 書き方の例 |
| --- | --- |
| 驚く | `eyes wide open, eyebrows shot up, mouth open in a round O, leaning back` |
| 慌てて打ち消す | `both hands waving fast in front of her chest, eyes wide, mouth open mid-shout` |
| 心配する | `eyebrows drawn together and tilted up, lips parted, leaning toward him` |
| しょんぼり | `shoulders drooped, head hung, eyes cast down` |
| むくれる | `cheeks puffed out, lips pushed into a pout, eyebrows drawn together` |
| 大笑い | `bent forward laughing, eyes crinkled shut, mouth wide open, one hand on her stomach` |
| 気まずい | `lips pressed together, eyes glancing aside, a sweat drop on her temple, rubbing the back of her neck` |
| 眉を寄せて聞く | `knitted eyebrows, a troubled frown, lips pressed together` |

**出にくい表情**：赤面・照れ、くしゃみ、眠る、辛さで赤い顔、お腹を壊した顔、おびえ、苦笑い、ため息、片目を開ける、目を閉じてうなずく、は 05〜09 で4回まで直しても出ませんでした。驚き・慌て・むくれ・しょんぼりの顔も、13〜15 でほとんど出ませんでした（[album-photos/README.md](../journeys/golden_triangle/authoring/album-photos/README.md) の「14 の結果」）。上の表の顔の語は、体の形と一緒に書いたときに体の形のほうが出ます。同じ文を繰り返さず、**その気持ちが体の向きや手で分かる別の瞬間**に替えます（下は案。10章の試作3で1つ確かめる）。

| 出にくい表情 | 替える瞬間の例 |
| --- | --- |
| 照れ・赤面 | 顔をそむけて、両手で帽子のつばを引き下げる／手のひらで顔の下半分を隠す |
| 眠る | 帽子が目の上までずり落ち、頭が相手の肩に落ち、手が膝の上でだらりとする（目を見せない） |
| くしゃみ | 舞う赤い粉の中で、両手で鼻と口を覆い、体を前に折る |
| おびえ | 相手の背中に隠れて袖をつかみ、肩越しにのぞく |
| 辛さ | 水のコップを両手で持って一気にあおる／手で口をあおぐ |
| お腹を壊した | ベッドの端でお腹を両手で押さえ、前かがみになる／毛布にくるまる |
| 苦笑い・ため息 | 肩を落とし、片手を額に当てる |

- `smile` の語は、笑顔が決め手の絵のほかは使いません（立ち絵の穏やかな微笑みに戻りやすい）。
- **顔の表情が決め手の絵を全身にしない**（2026-12-11 の点検）：全身の絵では顔が小さく、立ち絵の顔に戻ります（インド編の D-077・A-087 は腰から上にして直った）。全身や引きの構図にするときは、決め手を体の形と手（のけぞる・両手を上げる・口を手でふさぐ・指さす）で書き、顔の語はその後に短く添えます。顔そのものが決め手で、2人までで、クオッカが写らず、全身でなくてよい構図なら、腰から上にします。

### 6.4 字を出さない

- 看板・貼り紙・名札・新聞・地図・封筒・本は、字のような線が出やすい物です。場面に要らなければ書きません。
- 要るときは、色・模様・形・たたみ方だけを書きます（`brown cardboard boxes`・`a folded newspaper`・`a red and yellow painted board`）。`plain`・`blank` は書きません（字の話題に触れることになる）。（2026-12-14：この見立ては確かめた記録がない。エジプト編の 12 の `_b` の3件で `blank` を試した）
- 携帯の画面は、写すなら `glowing screen` とだけ書きます。
- 字の出る面（新聞・暦・帳面・身分証・電池・秤の目盛り・駅の看板・ナンバーの板）は、こちらに向けません（2026-12-01）。たたむ・裏返す・横から見る・遠くに置く、のどれかで書きます（`a newspaper folded in half, seen edge-on`・`an ID card lying face down`）。

### 6.5 そのほか

- 名所は、名前と、見て分かる形・色・材料を書きます（`the red sandstone Tomb of Mariam-uz-Zamani with its arched entrance`）。名前だけだと別の建物になりやすい（大日時計が黄色い円錐になった J-020）。
- 物の数が大事なときは、数を1度だけ書きます（`three brown cardboard boxes`）。
- 古い壁は `smooth` を付けて書きます（2026-12-01。`old plastered walls in faded …` で、壁が絵の具をまだらに置いた質感になった）。例：`smooth pale pink plaster walls`。
- 1枚を2つ以上のこまに分けたくなる場面（朝ごはんを並べる・見比べる）は、1つの画角の中に並べて書きます（`side by side on the table`）。

## 7. SNS の写真

SNS の写真は、出会った人が携帯で撮った日常の写真です。画風はアルバムと同じにします（5.1）。

- **写真の文は書かない**（2026-12-01）：前は画風の文の後に `Framed like a casual everyday snapshot.` を書いていたが、白い縁のプリントを撮った絵（持つ指も写る）が多く出た。`snapshot`・`photo`・`framed`・`print` の語を使わない。手で撮った傾きが要るときは、構図で書く：`The camera is tilted a few degrees to the right.`。`smartphone` の語は、携帯が写る絵だけに書きます（携帯そのものが描かれやすい）。
- **撮る位置はカメラで書く**（2026-12-01）：前は `at a seated person's eye level`・`Standing at the edge of …` のように人で書いていたが、座った人・立った人の膝や背中・頭が写る絵が多く出た。`person`・`someone`・`seated`・`sitting`・`standing`・`photographer` の語を使わず、カメラの高さ・角度・距離だけを書く（`a low camera angle about seventy centimetres above the ground`・`a high-angle view looking down`・`from about one metre away`）。手だけが写る絵は `First-person view, …`、または「画面の端から腕が入る」（`an arm reaches in from the bottom edge of the frame`）と書きます。
- **写さないもの**（依頼書の「写さないもの」の行）：文に書きません。顔を枠の外にしたいときは、写る所だけを書きます（`his arm and the chest of his grey shirt reach in from the top edge of the frame`）。撮った本人・ヒロイン・主人公は、項目に写ると書いてあるときだけ書きます。
- **写る人**：5.4 のとおり 00_characters.txt の en を使います。ふだん着・制服などは服の所だけ替えます。
- **画面で重なる所**：投稿の写真の左上に顔アイコン、右下に場所の名前が重なります。見どころは真ん中に置き、`in the center of the frame` と書きます。人物ページでは真ん中の約2/3が正方形に切り抜かれます。

## 8. 依頼ファイルの形

依頼ファイルは、アルバムは `journeys/<旅行編ID>/authoring/album-photos/<番号>_<名前>_krea2.txt`、SNS は `journeys/<旅行編ID>/authoring/art-requests/<日付>-sns-<名前>-krea2.txt` に置きます。頭に次の3行を書きます。

```text
<何の写真か>（<枚数>枚）
生成: 1344×896、batch_size 1。filename_prefix は各項目の1行目。
送るもの: 全部。zip は25MBくらいまで。
```

- 2026-12-01 のユーザー判断「最重要なのは渡す書類に無駄な言葉が書かれてないか」：作り直しの依頼ファイルは、頭の数行と、各項目の「ファイル名」と「prompt」だけにする（下の短い形）。場面・直す所などの説明は、依頼ファイルに書かず README の結果に書く。

```text
<ファイル名>
<英文1つ>
```

1項目の形：

```text
[<ID>] <題>
  ファイル名: <filename_prefix にする名前>
  場面: <日本語1〜2行。写真の見どころ>
  写る人: <人物（人物ID）と位置。左・中・右>
  服: <いつもの服／…>
  画角: <全身／膝から上／腰から上>
  直す所: <作り直しのときだけ。前の絵で直っていない所>
  前の絵: <作り直しのときだけ。今ゲームにある絵のファイル名>
  prompt: <英文1つ>
```

- 種は どの項目も1つ（3章）。★ は付けません。
- 届いた絵をゲームに入れる手順は、アルバムは [art-requests の README](../journeys/golden_triangle/authoring/art-requests/README.md) の「アルバムの絵」、SNS は同じ README の SNS の節です（WebP 品質80にして、同じ名前で置く）。
- 届いたら、結果（直った・一部だけ直った・直っていない）を `album-photos/README.md` に書き足します。

## 9. 届いたら点検すること

見本の絵と並べて見ます。

- 見本の絵：立ち絵（5.2）と、`journeys/golden_triangle/content/cities/<都市>/photos/album/` の `gt_album_d054.webp`・`gt_album_j056.webp`（02。ヒロイン1人）、`gt_album_d123.webp`（05。2人）、`gt_album_a091.webp`（05。ヒロイン・クオッカ・ほかの人）。

**画風（全件）**

- [ ] 髪：あごまでの長さのボブで、一色の焦げ茶。ほぼまっすぐで、毛先が少し内に巻く（波打つ・肩まで伸びる・毛先だけ明るい二色でない）
- [ ] 服：立ち襟に小さなボタン3つ、肘までの袖。全身なら裾の下にグレーのプリーツ
- [ ] バッグ：細い黒いボディバッグを斜めにかけている。位置がずれる（お腹の前に下がる）のはよい。形が変わる（四角い肩掛け・大きな鞄）のはだめ（2026-12-01・02 のユーザー判断「バッグがズレるは許容、バッグの形が変わるはアウト」）。ほかの人に移っていない
- [ ] 目：大きく、光が入る（5.1 の目を閉じる顔の絵は、目のほかの顔の描き方と塗りが見本とそろうか）
- [ ] 線と塗り：細い線、明るい色（太い線・ざらついた質感・濃い茶色の影でない）
- [ ] クオッカ：参考画像（`authoring/characters/quokka/reference.jpg`）のとおり、頭の大きい姿で、灰色のパーカー・濃い灰色のズボン・黒い靴、細長い尾。頭のてっぺんが彼女の腰くらい（約95cm）
- [ ] ほかの人物：立ち絵と同じ髪・ひげ・服の色

**場面（全件）**

- [ ] 同じ人物が2人以上いない。こまに分かれていない
- [ ] 持ち物が別の人に移っていない（黒いバッグ・帽子・ワンピース）。物の数が合う
- [ ] 字・ロゴ・字のような線がない
- [ ] 決め手の表情・動作が出ている
- [ ] 名所が、その名所に見える

**SNS だけ**

- [ ] 左上と右下の角に見どころがない。真ん中の約2/3に見どころが入る
- [ ] 撮った本人・ヒロイン・主人公が、項目に書いたとき以外に写っていない

## 10. 画風の確かめ（試作3枚）

大きな依頼の前に、この手引きの書き方で画風が 02・05 に戻るかを確かめるための3件です。どれも、09 で画風が変わった絵、または直っていない絵の作り直しです。batch_size 2（計6枚）。ファイル名は `T1_J-063` のように試作番号と ID にします。

- 見るもの：試作1・2は、今の絵（09）と見本の絵（9章）を並べ、9章の「画風」の7つがそろっているか。試作3は、眠っているように見えるか（6.3 の替え方が効くか）。試作1・3は、新しいクオッカの文（5.3、2026-11-29）で参考画像の姿に見えるかも見る。
- 良い絵は、そのまま今の絵と差し替えます。
- 貼って使う形のファイル：[album-photos/10_trial_krea2.txt](../journeys/golden_triangle/authoring/album-photos/10_trial_krea2.txt)（下の3件と同じプロンプト。8章の形）。

### 試作1 J-063「いじわる！」（ヒロインとクオッカ。今の `gt_album_j063` は髪・襟が変わった絵）

```text
Detailed modern anime illustration with rich soft shading, fine detailed hair strands, sparkling eyes with bright highlights, warm sunlight, highly detailed background. Two full figures by a lake, head to toe at eye level. On the left, the quokka stands facing right with a teasing grin, holding a charred roasted corn cob behind his back at arm's length. On the right, the young woman pouts at him: cheeks puffed out, lips pushed into a pout, eyebrows drawn together, both hands held up stiffly at her chest with fingers spread, her palms and the backs of her hands covered in fresh dark-brown henna patterns. The quokka is a small anthropomorphic quokka traveler about 95 centimetres tall, the top of his head reaching her waist, with cute chibi proportions and an oversized round head, large round ears with darker brown insides and small fur tufts, smooth warm caramel-brown fur, big round glossy dark-brown eyes with small white star-shaped highlights, a small dark-brown button nose, small paws and a long slender tapering tail, wearing a loose light grey pullover hoodie with the hood bunched around his neck, white drawstrings and a front pouch pocket, dark charcoal-grey trousers with rolled-up cuffs, and black shoes. The young woman has shoulder-length brown bob hair with slightly wavy tips and warm amber-brown eyes, and wears a light grey baseball cap, a long white A-line dress reaching her ankles with a band collar and three small buttons at the chest, loose elbow-length sleeves, and a light grey pleated underskirt peeking out below the hem, a black crossbody body bag worn diagonally across her torso with the bag resting at her front hip, and black flat sandals. Behind them, the honey-colored Jal Mahal palace floats in the middle of Man Sagar Lake in Jaipur, with low hills beyond. Golden late-afternoon light glitters on the water.
```

### 試作2 A-082 ヴィムラー先生、ふたたび（3人。今の `gt_album_a082` はバッグ・髪が変わった絵）

```text
Detailed modern anime illustration with rich soft shading, fine detailed hair strands, sparkling eyes with bright highlights, warm sunlight, highly detailed background. Three full figures at an arched entrance, a medium-wide shot at eye level. On the left, the young woman has just spotted the teacher: frozen mid-step, eyes wide open, eyebrows shot up, mouth open in a round O, one hand pointing at her. In the center, the elderly teacher holds out a clipboard of signature sheets to the father with a brisk, determined look. On the right, the father hugs a round stainless steel lidded food container against his belly and leans back with a stiff, awkward grin. The young woman has shoulder-length brown bob hair with slightly wavy tips and warm amber-brown eyes, and wears a light grey baseball cap, a long white A-line dress reaching her ankles with a band collar and three small buttons at the chest, loose elbow-length sleeves, and a light grey pleated underskirt peeking out below the hem, a black crossbody body bag worn diagonally across her torso with the bag resting at her front hip, and black flat sandals. The elderly teacher is a thin elderly Indian woman around seventy with white hair in a low bun, thin wire-rimmed glasses, deep wrinkles, tiny gold stud earrings and a thin gold chain, wearing a dusty lavender-purple saree with a block-printed leaf pattern and border, a thin gold bangle on each wrist and black flip-flops. The father is a heavyset Indian man around fifty, with a round face, short thick black hair and a thick black moustache, wearing an untucked short-sleeved grey and white gingham check shirt with a chest pocket, grey trousers and brown leather sandals, a black wristwatch. Behind them, the red sandstone Tomb of Mariam-uz-Zamani in Agra, with a tall arched entrance and carved stone panels, on a sunny lawn. Warm afternoon light.
```

### 試作3 ★ A-062 帰りの車、こつんと落ちる頭（眠る。6.3 の替え方。batch_size 4）

```text
Detailed modern anime illustration with rich soft shading, fine detailed hair strands, sparkling eyes with bright highlights, highly detailed background. Two figures from the waist up on the back seat of a moving car, seen from the side at seat level. On the left, the young woman has dozed off: her head has dropped onto the quokka's shoulder, her cap has slid down over her eyes, her mouth hangs slightly open, and her hands lie limp in her lap as her whole body leans slack against him. On the right, the quokka sits bolt upright and frozen stiff, cheeks flushed pink, eyes round, holding his breath. The young woman has shoulder-length brown bob hair with slightly wavy tips and warm amber-brown eyes, and wears a light grey baseball cap, a long white A-line dress with a band collar, three small buttons at the chest and loose elbow-length sleeves, and a black crossbody body bag worn diagonally across her torso with the bag resting at her front hip. The quokka is a small anthropomorphic quokka traveler about 95 centimetres tall, the top of his head reaching her waist, with cute chibi proportions and an oversized round head, large round ears with darker brown insides and small fur tufts, smooth warm caramel-brown fur, big round glossy dark-brown eyes with small white star-shaped highlights, a small dark-brown button nose, small paws and a long slender tapering tail, wearing a loose light grey pullover hoodie with the hood bunched around his neck, white drawstrings and a front pouch pocket, dark charcoal-grey trousers with rolled-up cuffs, and black shoes. Through the car window, flat dusty North Indian fields and flat-roofed village houses slide past. Soft late-afternoon light.
```

## 11. 部品を組み合わせる（2026-12-11）

2026-12-11、エジプト編のアルバムの依頼書を作る話の中で、ユーザーが、ほかの人が作ったプロンプトの参考文（ポーズ・アングル・距離・光・手と目線の54の部品）を送り、こう言いました。「例えば㉗テーブル越し＋㊻頬杖＋㊵窓の光のような使い方をすれば、向かいの席の1枚になります」「このような考え方をしてもらいたいです」。

- 考え方：写真の決め手を、部品（アングルと距離、立つ・座る形、手と目線、光）の組み合わせで考える。部品は4章の順の入る所に置く（アングルと距離は3、立つ・座る形と手と目線は4、光は7）。
- 部品は場面に合わせて選び、場面に合わせて変える（11.8 の例では、夜の場面なので㊵の窓の光を街の灯りにした）。
- 11.2 の表の「参考文」は、ユーザーが送った文をそのまま写したもの（SDXL 系のタグの書き方。△は参考文の作者が「強めても効きにくかったもの」と書いた印）。「Krea 2 の文（案）」は、担当（AI）が参考文と調べた資料（11.9）から書いた案で、**まだ Krea 2 で試していない**。「インド編」の欄は、インド編の生成の記録（[album-photos/README.md](../journeys/golden_triangle/authoring/album-photos/README.md)）に、その形が出た・出なかったと書いてある絵。
- 11.3〜11.7 は、調べた資料の部品と助言をまとめたもの（同じ日のユーザーの依頼「このへんもまとめて足してください」「特に構図は面白いと思います」）。資料の語は、どれも Krea 2 で試していない。

### 11.1 参考文を Krea 2 で使うときに違う所

- タグでなく文で書く。Krea 2 の公式の手引きは文を勧める（"We recommend users to use natural language prompts"。[krea-ai/krea-2 の prompting.md](https://github.com/krea-ai/krea-2/blob/main/docs/prompting.md)）。この手引きの書き方も文（2章の10）。
- 重みの書き方（`(kneeling:1.3)` など）は、Krea 2 に効くか確かめていない。案の文には書いていない。Krea 2 を比べた記事（11.7）は、重みの書き方をやめ、より具体的な語で言い直すよう勧める。
- 負のプロンプトは効かない（3章。cfg 1.0）。⑮の負のプロンプトは使えないので、欲しい形を肯定で書いた。
- 参考文の部品の終わりの `looking at viewer`・`smile` などは、目線と表情の部品として分けた（11.2 の「目線」と6.3）。
- これまでの生成で困った語は、案の文に入れていない：`close-up`（㉘㉙。同じ人がもう1人出た。6.2）、`smile`（立ち絵の顔に戻りやすい。6.3）、`blush`・目を閉じる・片目の形（出にくかった。6.3）。
- カメラの位置は、人で書かず、カメラの高さ・角度・距離で書く（7章。「座った人の目の高さ」と書くと、その人の膝や背中が写った）。㉗はこの書き方にした。
- 参考文の `cowboy shot`（太ももから上）と㉚胸から上は、6.2 の画角（全身・腰から上・膝から上）にない。

### 11.2 部品の表

文の `her` は、ほかの人物の部品にするときは `his` などに替える。`<呼び名>` には4章の呼び名を入れる。

**立つ（4 決め手。画角は3）**

| 部品 | 参考文 | Krea 2 の文（案） | 注意・インド編 |
| --- | --- | --- | --- |
| 01 コントラポスト | `contrapposto,standing,full body,weight on one leg,looking at viewer,light smile` | `stands with her weight on one leg, the other knee bent and relaxed, her hips tilted to one side` | 全身 |
| 02 見返り | `looking back,from behind,cowboy shot,looking at viewer,smile` | `stands with her back to the camera and looks back over her shoulder` | |
| 03 伸び | `stretching,arms up,closed eyes,full body,standing,smile` | `stretches both arms high above her head with her fingers laced, rising onto her toes` | 全身。目を閉じる形は入れていない |
| 04 腰に手 | `hands on own hips,standing,cowboy shot,confident,smile` | `stands with both hands on her hips, her chest pushed out` | 出た（J-093） |
| 05 後ろ手 | `arms behind back,standing,cowboy shot,looking at viewer,smile` | `stands with her hands clasped behind her back, leaning slightly forward` | |
| 06 前かがみ | `leaning forward,hands on own knees,cowboy shot,looking at viewer,smile` | `leans forward with both hands on her knees` | 膝が写る画角 |
| 07 腕組み | `crossed arms,standing,cowboy shot,pout,looking at viewer` | `stands with her arms folded across her chest` | 出た（A-016・A-077）。むくれ顔は6.3 |
| 08 歩く | `walking,full body,looking at viewer,smile` | `walks toward the camera mid-stride, one foot lifted off the ground` | 全身 |
| 09 片足立ち | `standing on one leg,full body,leg up,arms spread out,smile` | `balances on one leg with the other knee raised and both arms spread out to the sides` | 全身 |

**座る・寝る（4 決め手。画角は3）**

座る絵はバッグの書き方が変わる（5.2「座る絵」）。

| 部品 | 参考文 | Krea 2 の文（案） | 注意・インド編 |
| --- | --- | --- | --- |
| 10 体育座り | `hugging own legs,sitting,full body,on floor,looking at viewer` | `sits on the ground hugging her knees to her chest` | 出た（D-088）・出なかった（A-129） |
| 11 正座 | `seiza,sitting,full body,on floor,hands on own lap,looking at viewer` | `kneels in seiza, sitting back on her heels with her hands resting on her thighs` | |
| 12 女の子座り | `wariza,sitting,on floor,full body,looking at viewer,smile` | `sits on the floor with her legs folded out to either side of her hips` | |
| 13 足を組んで座る | `sitting,on chair,crossed legs,full body,looking at viewer` | `sits on a chair with one leg crossed over the other` | |
| 14 しゃがむ | `squatting,full body,hands on own knees,looking at viewer,smile` | `crouches low with her hands on her knees` | 出た（D-107・J-044） |
| 15 ひざ立ち | `(kneeling:1.3),(standing on knees:1.2),upright,full body,on floor,looking at viewer`（ネガティブに `seiza,sitting on heels,wariza`） | `kneels upright on both knees, her back and thighs held straight` | 参考文は負のプロンプトで正座・女の子座りを抑えた。案は太ももが立つ形を肯定で書いた |
| 16 うつ伏せ | `lying on stomach,on bed,head rest,feet up,full body,looking at viewer,smile`（背景：`bedroom,white bed sheet`） | `lies on her stomach on a bed, propped up on her elbows with her chin in her hands, her feet raised and crossed in the air` | |
| 17 仰向け | `lying on back,on bed,from above,hair spread out,upper body,looking at viewer,smile`（背景：`white bed sheet`） | `lies on her back with her hair spread out around her head`（3に `seen from directly above`） | |
| 18 横向きに寝る | `lying on side,on bed,full body,looking at viewer,smile`（背景：`bedroom,white bed sheet`） | `lies on her side on a bed, her head resting on her bent arm` | 眠る形は出にくかった（6.3） |

**アングル（3 人数と画角）**

| 部品 | 参考文 | Krea 2 の文（案） | 注意・インド編 |
| --- | --- | --- | --- |
| 19 ローアングル | `from below,cowboy shot,looking down at viewer,smile` | `seen from a low camera angle about fifty centimetres above the ground, looking up at her` | 見下ろす目線は11.2の「目線」 |
| 20 ハイアングル | `from above,looking up at viewer,full body,standing,smile` | `seen from a high camera angle, looking down at her from about two metres above` | |
| 21 ダッチアングル | `(dutch angle:1.6),tilted frame,cowboy shot,looking at viewer,smile` | `The camera is tilted about fifteen degrees, so the horizon runs diagonally across the frame.` | 7章の傾きの書き方と同じ形 |
| 22 真横 | `from side,profile,cowboy shot,standing` | `seen exactly from the side, her face in profile` | |
| 23 後ろ姿 | `from behind,facing away,cowboy shot,standing` | `seen from directly behind, her back to the camera` | 出た（J-113）・出なかった（D-033） |
| 24 一人称視点 | `pov,reaching towards viewer,outstretched hand,upper body,smile,looking at viewer` | `First-person view: she reaches one hand out toward the camera` | 7章の `First-person view` |
| 25 真正面 | `straight-on,looking at viewer,upper body,symmetry,light smile` | `seen straight on from the front at eye level, the frame symmetrical` | |
| 26 斜め45度 | `three-quarter view,upper body,looking at viewer,smile` | `seen from a three-quarter angle, her body turned about forty-five degrees away from the camera` | |
| 27 テーブル越し△ | `pov across table,sitting,table,cup,looking at viewer,smile`（背景：`cafe,indoors`） | `seen across a small table from a camera at table height about one metre away` | 人で書かずカメラの高さと距離で（7章）。店は6 場所に |

**距離・構図（3 人数と画角）**

| 部品 | 参考文 | Krea 2 の文（案） | 注意・インド編 |
| --- | --- | --- | --- |
| 28 顔のアップ | `(close-up:1.4),(face focus:1.2),portrait,looking at viewer,smile`（先頭の `black socks,brown loafers` を外す） | 腰から上で作って、後で切り抜く（6.2） | `close-up` は使わない（6.2） |
| 29 目のアップ | `(extreme close-up:1.4),(eye focus:1.3),face,looking at viewer`（出た画像の目の周りを切り出し） | 同じ（6.2） | 同じ |
| 30 胸から上 | `(upper body:1.4),portrait,looking at viewer,smile` | `seen from the chest up` | 腰から上より近い。近い画角ほど同じ人がもう1人出やすかった（6.2） |
| 31 太ももから上 | `cowboy shot,standing,looking at viewer,smile` | `seen from the mid-thigh up` | 6.2 にない画角 |
| 32 全身 | `full body,standing,looking at viewer,smile` | `full figure, head to toe` | 6.2 と同じ |
| 33 引き | `wide shot,very wide shot,full body,standing,park,trees,looking at viewer`（背景：`outdoors,park`） | `a wide shot, her full figure small in the frame with <場所> all around her` | |
| 34 手前を大きく | `foreshortening,pointing at viewer,upper body,smile,looking at viewer` | `she points straight at the camera, her hand and forearm looming large in the foreground` | |
| 35 前ボケ | `(blurry foreground:1.4),(depth of field:1.2),(flowers in foreground:1.3),upper body,looking at viewer,smile`（先頭の `black socks,brown loafers` を外す）（背景：`outdoors,garden`） | `seen past out-of-focus flowers in the foreground, with a shallow depth of field` | 手前のぼけは物で書く。手前に大きくぼけた人が出た（6.2。D-053・D-096） |
| 36 魚眼 | `(fisheye:1.4),distorted,full body,from above,looking at viewer,smile` | `seen through a fisheye lens from above, the edges of the frame curving outward` | |

**光（7 光）**

画風の文（5.1）の「日が当たる・当たらない」を、光の部品と合わせる。

| 部品 | 参考文 | Krea 2 の文（案） | 注意・インド編 |
| --- | --- | --- | --- |
| 37 リムライト△ | `(rim lighting:1.4),(backlighting:1.2),glowing edges,dark background,upper body,looking at viewer`（背景：`dark background`） | `Strong light from behind outlines her hair and shoulders with a thin bright rim against a dark background.` | |
| 38 逆光 | `backlighting,sunlight,upper body,looking at viewer,smile`（背景：`outdoors`） | `The sun is behind her, glowing through the edges of her hair, and her face falls into soft shade.` | |
| 39 夕日 | `sunset,orange sky,upper body,looking at viewer,smile`（背景：`outdoors`） | `The low orange sun of late afternoon lights her from the side, and the sky behind glows orange.` | |
| 40 窓の光 | `sunlight through window,window,upper body,looking at viewer,smile`（背景：`indoors,room`） | `Daylight from a window on the left falls across her face and shoulders.` | 格子窓の光の模様が出た（A-034） |
| 41 明暗くっきり | `chiaroscuro,dramatic lighting,upper body,looking at viewer`（背景：`dark background`） | `A single hard light from one side leaves half the scene in deep shadow, a strong chiaroscuro.` | |
| 42 やわらかい光 | `soft lighting,upper body,looking at viewer,smile` | `Soft, diffused light with gentle shadows.` | |
| 43 木もれ日 | `dappled sunlight,upper body,looking at viewer,smile`（背景：`outdoors,forest`） | `Dappled sunlight falls through the leaves overhead, scattering small patches of light over her.` | |
| 44 ネオン | `neon lights,night,upper body,looking at viewer`（背景：`city,night`） | `At night, coloured neon tubes cast their light on her face.` | 看板は字が出やすい（6.4）ので、光る管と書いた |
| 45 スポットライト | `spotlight,stage,upper body,looking at viewer`（背景：`dark background,stage`） | `A single spotlight from above lights her on a dark stage.` | |

**手と目線（4 決め手）**

| 部品 | 参考文 | Krea 2 の文（案） | 注意・インド編 |
| --- | --- | --- | --- |
| 46 頬杖 | `head rest,elbow on table,sitting,table,upper body,looking at viewer,smile` | `rests her chin in one hand, her elbow on the table` | 出た（J-114） |
| 47 しーっ | `index finger raised,finger to mouth,shushing,upper body,looking at viewer,wink` | `raises her index finger to her lips` | 片目の形（wink）は入れていない（6.3） |
| 48 ピース | `v,peace sign,upper body,looking at viewer,smile` | `holds up a peace sign with one hand` | |
| 49 手を振る | `waving,upper body,looking at viewer,smile,open mouth` | `waves one hand high above her shoulder` | 出た（A-056・A-064） |
| 50 髪を触る | `hand in own hair,adjusting hair,upper body,looking at viewer` | `tucks a strand of hair behind her ear with one hand` | |
| 51 口元を隠す | `covering mouth,hand over own mouth,blush,upper body,looking at viewer` | `covers her mouth with one hand` | 出た（A-099・D-085・J-071）・出なかった（D-068）。赤面は入れていない（6.3） |
| 52 目をそらす | `looking away,blush,upper body` | `turns her eyes away to the side` | 照れは6.3の替え方 |
| 53 見上げる | `(looking up:1.4),(eyes looking up:1.2),upper body,from above,smile` | `looks up with her chin raised`（3に `seen from above`） | 出た（A-052） |
| 54 首をかしげる | `head tilt,upper body,looking at viewer,light smile` | `tilts her head to one side` | |

**目線（4 決め手。参考文の部品の終わりから分けたもの）**

| 部品 | 参考文の語 | Krea 2 の文（案） |
| --- | --- | --- |
| カメラを見る | `looking at viewer` | `looks straight into the camera` |
| カメラを見下ろす | `looking down at viewer`（19） | `looks down into the camera` |
| カメラを見上げる | `looking up at viewer`（20） | `looks up into the camera` |
| よそを見る | `looking away`（52） | `looks away to the side` |
| 相手を見る | — | `looks at the <呼び名>` |

**2人以上（4 決め手。参考文にはない。[Danbooru の姿勢の一覧](https://danbooru.donmai.us/wiki_pages/tag_group:posture)の「2人以上の姿勢」と[仕草の一覧](https://danbooru.donmai.us/wiki_pages/tag_group:gestures)から）**

3人以上の画角は6.2。

| 部品 | タグ | Krea 2 の文（案） | 注意・インド編 |
| --- | --- | --- | --- |
| 向かい合う | `face-to-face` | `stand face to face, looking at each other` | 出た（D-107 しゃがんで向き合う、J-050 鼻先を突き合わせる） |
| 目が合う | `eye contact` | `look into each other's eyes` | |
| 肩を並べる | `shoulder-to-shoulder` | `stand shoulder to shoulder, side by side` | クオッカと並ぶときは5.3 |
| 背中合わせ | `back-to-back` | `stand back to back` | |
| 手をつなぐ | `holding hands` | `hold hands` | 出た（D-053・J-129） |
| 額を寄せる | `forehead-to-forehead` | `lean in until their foreheads almost touch` | かがんで額が近い距離が出た（A-096） |
| 腕を組んで歩く | `locked arms` | `walk arm in arm` | |
| 相手を指さす | `pointing at another` | `points at the <呼び名>` | 指さす形は出た（D-024・J-084・J-106） |
| 手招き | `beckoning` | `beckons the <呼び名> with one hand` | 出た（D-083） |
| 帽子に手 | `hat tip` | `touches the brim of her cap` | 照れの替え方として出た（D-063・J-085。6.3） |

### 11.3 構図の部品

構図は、画面のどこに何を置くか・どう見せるかの部品。4章の順では、3（人数と画角と場所の一言）、4（人の位置）、6（場所）、7（光）にまたがる。

**[atlabs の42の構図](https://www.atlabs.ai/ja/blog/42-映画的-ai-構図-プロンプト-ガイド)**（7つの章。名前は資料のもの。「何をするか」は資料の説明を短くしたもの。例文は資料の英文の抜粋）

1章 フレーミング

| 名前 | 何をするか | 資料の例文（抜粋） |
| --- | --- | --- |
| 1 黄金比（Golden Ratio） | 渦巻きの線に沿って置き、自然な釣り合いにする | `golden ratio composition, Fibonacci spiral flow` |
| 2 三分割法（Rule of Thirds） | 縦横を3つに分けた線の交わる所に主役を置く。資料は、迷ったらまずこれ、とする | `subject positioned at the bottom right intersection` |
| 3 シンメトリー（Symmetry） | 左右対称で、真ん中に置く。秩序・建物 | `centered composition, mirror image balance` |
| 4 アシンメトリー（Asymmetry） | 片側の大きな物を、反対側の小さな物で釣り合わせる | `large ancient tree on the left foreground balanced by a distant moon on the right` |
| 5 奇数の法則（Rule of Odds） | 物を3・5・7個にすると動きが出る | `Three ceramic vases sitting on a rustic table, rule of odds` |
| 6 フレームいっぱいに収める（Fill the Frame） | 主役で画面を埋め、背景を消す。近さ | `fill the frame, high texture detail` |
| 7 ネガティブスペース（Negative Space） | 広い余白で、孤独・大きさ・簡素を出す | `A tiny silhouette of a person walking on a massive white sand dune, vast negative space` |
| 8 空間の法則（Rule of Space） | 主役が向く側・進む側に空きを残す | `Side profile of a woman looking to the right, negative space on the right side of the frame` |
| 9 フレーム・イン・フレーム（Frame within a Frame） | 窓・アーチ・戸口の枠の中に主役を置く | `View through a broken circular spaceship window …, framing within a frame` |
| 10 ゴールデン・トライアングル（Golden Triangle） | 角から角への斜めの線に沿わせて、動きを出す | `golden triangle composition, diagonal limb alignment` |
| 11 中央に目を置く構図（Center Eye Dominance） | 利き目を画面のまん中に置き、まっすぐ見つめさせる | `dominant eye perfectly centered in frame, direct gaze` |

2章 幾何学とライン

| 名前 | 何をするか | 資料の例文（抜粋） |
| --- | --- | --- |
| 12 誘導線（Leading Lines） | 道・桟橋・列などの実際の線が、主役へ目を導く | `strong leading lines pointing to a lighthouse in the distance` |
| 13 暗示的な線（Implied Lines） | 人の視線や並びが、見えない線を作る | `A group of people all looking up at a flying saucer, implied lines directing attention upward` |
| 14 収束線（Converging Lines） | 平行な線が地平の一点に集まり、奥行きが出る | `railroad tracks converging at the horizon` |
| 15 斜めの線（Diagonal Lines） | 傾いた線で、動き・不安を出す | `strong diagonal lines created by neon signs, dutch angle` |
| 16 水平線（Horizontal Lines） | 落ち着き・安定 | `calm ocean horizon at sunrise, distinct horizontal lines` |
| 17 垂直線（Vertical Lines） | 高さ・強さ・権威 | `Looking up at towering redwood trees, strong vertical lines` |
| 18 S字・C字カーブ（S-Curve and C-Curve） | 曲がりくねる流れ | `Aerial view of a winding mountain road, S-curve composition` |
| 19 幾何学的な形（Geometric Shapes） | 三角・円・四角で骨組みを作る | `triangles and circles formed by shadows and light` |

3章 遠近法と奥行き

| 名前 | 何をするか | 資料の例文（抜粋） |
| --- | --- | --- |
| 20 視点（ハイアングル・ローアングル） | 見上げると強く大きく、見下ろすと弱く小さく見える | `Extreme low angle shot looking up at a giant superhero` |
| 21 前景・中景・背景 | 3つの層で奥行きを出す | `blurred red flowers in foreground, river in middle ground, snowy mountains in background` |
| 22 重なり合う要素（Overlapping Elements） | 物や人を一部重ねて、奥行きと混み具合を出す | `people and stalls layered over each other` |
| 23 スケールのコントラスト（Scale Contrast） | 小さな主役を巨大な物の横に置く | `A tiny human diver swimming next to a colossal whale, extreme scale contrast` |
| 24 誘導する前景の見どころ（Leading Foreground Interest） | 手前の質感のある物から奥へ目を入れる | `detailed textured rock formation in immediate foreground leading eye into the valley` |

4章 バランスと視線の流れ

| 名前 | 何をするか | 資料の例文（抜粋） |
| --- | --- | --- |
| 25 視覚的バランス（Visual Balance） | 重い物（暗い・大きい・細かい）と軽い物を反対の側に置く | `large dark cliff on the left balanced by a bright detailed boat on the right` |
| 26 繰り返し（Repetition） | 同じ形の並びで、リズムと秩序を出す | `repetition of shapes, rhythmic pattern` |
| 27 パターンを崩す（Breaking the Pattern） | 並びの中で1つだけ違う物を主役にする | `A field of yellow sunflowers with one single red rose in the center` |
| 28 視線の流れ（Visual Path） | 目がたどる道筋を作る | `A stream of water flowing over rocks leading to a waterfall, clear visual path` |
| 29 ダイナミックな緊張感（Dynamic Tension） | 逆の向きの動きをぶつける | `Dancers moving in opposite directions, dynamic tension` |

5章 ライティング・6章 色彩・7章 関係性とストーリーテリング

| 名前 | 何をするか | 資料の例文（抜粋） |
| --- | --- | --- |
| 30 キアロスクーロ（Chiaroscuro） | 明暗の強い対比 | `face illuminated by a single slit of light` |
| 31 ハイキーとローキー（High Key / Low Key） | 明るく影の少ない絵／暗く影の多い絵 | `High key photography, white room, bright soft lighting`・`Low key photography, …, rim lighting only` |
| 32 シルエット（Silhouette） | 逆光で主役を黒い形にする | `Silhouette of a cowboy on a horse against a giant setting sun` |
| 33 補色（Complementary Colors） | 反対の色で強い対比 | `teal and orange color grading, warm street lights vs cool shadows` |
| 34 類似色（Analogous Colors） | となりの色で調和させる | `shades of green, teal, and yellow, harmonious palette` |
| 35 トライアド配色（Triadic Color Scheme） | 等しく離れた3色 | `vibrant red blue and yellow` |
| 36 暖色と寒色（Warm vs Cool Colors） | 温度の対比で、気持ちの張りを出す | `A cozy warm campfire in a freezing blue snow landscape` |
| 37 支配色（Color Dominance） | 1つの色が画面の6〜8割を占める | `red color dominance, red shirt, red wall` |
| 38 モノクローム構図（Monochrome Composition） | 1つの色の濃淡だけにする（白黒とは違う） | `Monochrome blue composition, rainy city street` |
| 39 ポップな差し色（Selective Color） | くすんだ画面に、1つだけ鮮やかな色 | `a single bright yellow taxi, pop of color, selective color` |
| 40 対比（Juxtaposition） | 反対の物を並べて、意味を出す | `a child holding a balloon standing next to a riot police officer` |
| 41 ストーリーテリング構図（Storytelling Composition） | 置かれた物の手がかりで、前後の話を思わせる | `A messy desk with …, a spilled glass of whiskey, and a lipstick stain` |
| 42 ミニマリズム（Minimalism） | 要る物だけにする | `A single red chair in an empty white concrete room, minimalism` |

- 資料の助言：まず三分割から始め、補色や誘導線を足す。組み合わせるのは3〜5つほど（例：三分割＋補色＋誘導線＋手前の物）。よくある失敗は、何でも真ん中に置く・背景を考えない・見どころがない・技を入れすぎる。
- 6・11 は顔や物に寄る構図。人に寄るときは6.2（`close-up` の語は使わない。腰から上で作って切り抜く）。
- 13 の暗示的な線は、0章の「描かない物を決める」（窓の中の祖母を書かず、窓を見上げるカムラの視線で分からせた J-122）と同じ形。

**[FLUX の構図の語](https://docs.bfl.ai/guides/prompting_unified_reference)**（Black Forest Labs の公式。何をするかは資料の説明）

| 語 | 何をするか |
| --- | --- |
| Rule of thirds（三分割） | 自然で釣り合った置き方 |
| Leading lines（誘導線） | 目を絵の中へ導く |
| Foreground/background layers（手前と奥の層） | 奥行きと厚みを出す |
| Low angle（worm's eye） | 主役を大きく強く見せる |
| High angle（bird's eye） | 模様や、物の位置の関係を見せる |
| Dutch angle | 緊張・心の不安 |
| Symmetrical（左右対称） | かしこまった・釣り合った・建物 |
| Negative space（余白） | 簡素で、主役に目が集まる |

**[Danbooru の構図の一覧](https://danbooru.donmai.us/wiki_pages/tag_group:image_composition)**（タグの形）

- 並び：`circle formation`（輪になる）・`lineup`（横に並ぶ）・`column lineup`（縦一列）・`grid lineup`（升目に並ぶ）・`opposing sides`（二手に分かれて向き合う）・`group profile`（横顔の列）・`symmetry`。
- 遠近と奥行き：`atmospheric perspective`（遠くがかすむ）・`depth of field`・`fisheye`・`forced perspective`（遠近のだまし絵）・`foreshortening`（手前が大きく見える）・`vanishing point`・`panorama`・`isometric`・`from inside`（内から）・`from outside`（外から）・`POV`・`cut-away`（断面）・`diorama`・`split depth`。
- こまに分かれる形：`cut-in`・`collage`・`triptych`・`multiple views`。9章の点検で外す形（こまに分かれていない）なので、この手引きの絵には使わない形。

**前の計画の48枚にある構図**（[01_album_krea2.txt](../journeys/egypt/authoring/album-photos/01_album_krea2.txt)。顔を描かない決まりで書いたものだが、構図の例として）

- `eg_album_c04`：大エジプト博物館の大階段の上。床から天井までの窓の枠の向こうにピラミッド、左右の端に巨像の足（9 フレーム・イン・フレーム、23 スケールのコントラスト）。
- `eg_album_c05`：サッカラの列柱の暗い出口から見る階段ピラミッド（9 フレーム・イン・フレーム）。
- `eg_album_c10`：ハーン・ハリーリの路地が奥へ細くなり、灯りが奥まで続く（14 収束線、12 誘導線）。
- `eg_album_c13`：吊り下げ教会へまっすぐ上る長い階段（12 誘導線）。

### 11.4 画角とアングルの名前

- **[Danbooru の構図の一覧](https://danbooru.donmai.us/wiki_pages/tag_group:image_composition)の体の入り方**（括弧は資料の説明）：`head only`（首も入らない）・`portrait`（顔から肩）・`upper body`（顔から胴）・`cowboy shot`（顔から太もも）・`feet out of frame`（顔から膝の下）・`full body`（全身）・`lower body`（胴から下）。体の一部だけが外れる形：`eyes out of frame`（鼻から下）・`head out of frame`（首から下）・`knees out of frame`（足は写る。足が写らなければ cowboy shot）。
- **Danbooru のアングル**：`bird's eye view`・`from above`・`from below`・`from behind`・`from side`（`profile`）・`straight-on`・`dutch angle`・`worm's eye view`・`upside-down`・`sideways`・`wide shot`・`very wide shot`。
- **[Learn Prompting の画角の名前](https://learnprompting.org/docs/image_prompting/shot_type)**（名前だけで説明はない）：wide shot / establishing shot・long shot・full shot・medium shot・cowboy shot・medium close-up・close-up・extreme close-up・two-shot（2人を1枚に）・over-the-shoulder shot（肩越し）・point-of-view shot・reaction shot（受けの顔）・low angle・high angle・dutch angle・aerial shot・bird's eye view・worm's eye view・underwater shot・reverse shot（切り返し）。動きと編集の語の中に insert shot（物の寄り）・cutaway shot もある。
- **[dream-textures の prompt_engineering.py](https://github.com/carson-katri/dream-textures/blob/main/prompt_engineering.py)**：画角（extreme close-up・close-up・medium close up・medium shot・long shot・extra long shot）とアングル（overhead view・aerial view・low angle・dutch angle・over-the-shoulder shot）を別の部品にし、`A {framing} {position} {film_type} {camera_settings} {shooting_context} of {subject}, {lighting}` の形で組み立てる。
- **[ai-rise のカメラアングルの記事](https://ai-rise.net/column/image-generation-camera-angle-prompt/)**：

  | アングル | 語 | 資料の説明 |
  | --- | --- | --- |
  | 正面 | `from front`・`front view` | 顔がいちばん安定する。AI の得意な形 |
  | 正面でカメラを見る | `looking at viewer`・`facing camera` | 目線が決まり、目も細かくなりやすい |
  | 真横 | `profile`・`profile view` | 目線をカメラに向ける語を足さない |
  | 後ろ | `from behind`・`from back` | 顔が出ないよう負のプロンプトと組む（Krea 2 では負のプロンプトが効かない。3章） |
  | ローアングル | `low angle`・`from below`・`worm's-eye view` | 力・大きさ・存在感。`low angle` だけだと無視されやすい |
  | ハイアングル（俯瞰） | `high angle`・`from above`・`bird's-eye view` | 小ささ・かわいさ、広さ |

### 11.5 光とカメラの部品

- **[FLUX の光の語](https://docs.bfl.ai/guides/prompting_unified_reference)**（公式。何をするかは資料の説明）：

  | 語 | 何をするか |
  | --- | --- |
  | Golden hour | 暖かく、やわらかい。日の出の後・日の入りの前 |
  | Blue hour | 冷たく、沈んだ気分。日の出の前・日の入りの後 |
  | Overcast | 平らで、影がない |
  | Rembrandt lighting | 顔に三角の光ができる、劇的な光 |
  | Split lighting | 顔の半分だけが明るい、強い対比 |
  | Chiaroscuro | 光と影の強い劇 |
  | Backlit / rim light | 主役の縁が光る |
  | Soft box / key light | 写真室の、整った均一な光 |
  | Practical lighting | 灯りの元（ランプ・ネオン・火）が画面に写る |
  | Diffused light | やわらかく回り込み、影が少ない |
  | Harsh direct light | 影が強く、対比が強い |

- **FLUX のカメラとレンズの語**（公式）：f/1.4〜f/2.8（背景がぼける）・f/8〜f/16（全部くっきり）・24mm（広角で広く写る）・35mm（自然な記録写真の見え方）・50mm（目の高さの、癖のない見え方）・85mm（人を撮るのに向く。背景が少し詰まる）・135mm 以上（望遠。背景が強く詰まる）・macro（ごく近くの細部）・anamorphic（横長の映画の見え方、楕円のぼけ）。写真の語なので、この手引きの絵柄（アニメの絵）に効くかは分からない。
- **[dream-textures](https://github.com/carson-katri/dream-textures/blob/main/prompt_engineering.py) の光とカメラ**：光は golden hour・blue hour・midday・overcast・mostly silhouetted・warm lighting 2700K・fluorescent lighting 4800K・harsh flash・ambient lighting・dramatic lighting・backlit・studio lighting と、光の向き（lit from above・lit from below・lit from the left・lit from the right）。カメラは fast shutter speed・long exposure・shallow depth of field・deep depth of field・tilt shift・motion blur・telephoto lens・macro lens・wide angle lens・fish-eye lens。
- **[avaray/stable-diffusion-simple-wildcards の lighting.txt](https://github.com/avaray/stable-diffusion-simple-wildcards)**（46語。写真向け）：accent lighting・ambient lighting・backlight・bright neon lighting・broad lighting・candlelight・chiaroscuro・clamshell lighting・color temperature lighting・contre-jour lighting・direct flash photography・fluorescent lighting・fresnel lighting・gelled lighting・glowy luminescence・glowy translucency・hard shadows・high-key lighting・hmi lighting・iridescent light・led panel lighting・light painting・loop lighting・low-key lighting・luminescence・moody low-light・motivated lighting・paramount lighting・practical lighting・radiant god rays・rembrandt lighting・rim lighting・short lighting・silhouetted against the bright window・soft bounced lighting・soft diffused lighting・soft fill lighting・soft natural lighting・specular lighting・split lighting・strobe lighting・strong side key lights・three-point lighting・translucency・tungsten lighting・warm golden hour lighting。
- **[chriscsc/sd-wildcards](https://github.com/chriscsc/sd-wildcards)**（CC0）：カメラの機種・メーカー・焦点距離（fisheye・wide angle・standard・short telephoto・medium telephoto・macro）・f 値・画面の縦横の比。ポーズ・構図・光のファイルは、見た範囲になかった。画面の比は、この手引きでは 3:2 に決まっている（3章）。
- **Danbooru の光のタグ**（構図の一覧の技法）：`backlighting`・`sidelighting`・`underlighting`・`overlighting`・`silhouette`・`chiaroscuro`・`lens flare`・`bokeh`・`vignetting`・`caustics`（水を通った光の網）・`bloom`・`high contrast`。

### 11.6 姿勢と仕草の一覧（Danbooru）

[姿勢の一覧](https://danbooru.donmai.us/wiki_pages/tag_group:posture)と[仕草の一覧](https://danbooru.donmai.us/wiki_pages/tag_group:gestures)から、人の形に使えるものを写した（性的なもの・特定の作品のポーズ・ネットの決まりの形は除いた）。タグの形なので、使うときは11.2のように文にする。

**姿勢**

- 基本：`standing`・`standing on one leg`・`balancing`・`bending knees`・`legs apart`・`sitting`・`seiza`・`wariza`・`yokozuwari`（横座り）・`indian style`（あぐら）・`lotus position`・`hugging own legs`・`sitting on lap`・`reclining`・`kneeling`・`on one knee`・`lying`・`on back`・`on side`・`on stomach`・`fetal position`（丸まる）。
- 動き：`walking`・`running`・`jumping`・`hopping`・`crawling`・`midair`・`falling`・`floating`。
- 全身：`squatting`・`stretching`・`all fours`・`forward fold`・`cowering`（すくむ）・`fighting stance`・`handstand`・`upside-down`。
- 体を預ける：`head rest`（頬杖）・`arm support`（腕で体を支える）。
- 頭：`head tilt`・`head down`・`head back`。
- 胴：`leaning forward`・`leaning back`・`bent over`・`arched back`・`slouching`・`twisted torso`。
- 腕：`arm up`・`arms up`・`arm behind back`・`arms behind back`・`arm behind head`・`arms behind head`・`outstretched arm`・`outstretched arms`・`spread arms`・`arms at sides`・`crossed arms`・`reaching`・`shrugging`・`flexing`。
- 手：`stroking own chin`・`outstretched hand`・`interlocked fingers`・`own hands clasped`・`own hands together`。
- 腰と脚：`contrapposto`・`crossed legs`・`crossed ankles`・`knees to chest`・`leg up`・`knee up`・`knees together feet apart`・`pigeon-toed`（内股）・`tiptoes`（つま先立ち）。
- 2人以上：`back-to-back`・`cheek-to-cheek`・`eye contact`・`face-to-face`・`forehead-to-forehead`・`head on chest`・`heads together`・`holding hands`・`locked arms`・`noses touching`・`shoulder-to-shoulder`。3人以上：`circle formation`・`group hug`。
- 抱く：`hug`・`hugging object`・`arm hug`・`hug from behind`・`waist hug`。運ぶ：`carrying`・`piggyback`（おんぶ）・`princess carry`（お姫様抱っこ）・`shoulder carry`（肩車）・`child carry`・`carrying under arm`。

**仕草**

- 両手：`own hands clasped`・`heart hands`・`high five`・`fist bump`・`fist in hand`・`clenched hands`・`cupping hands`（手で器を作る）・`finger frame`（指で枠を作る）・`finger counting`・`index fingers together`・`steepled fingers`（指先を合わせる）・`open hands`・`hand glasses`・`pinky swear`（指切り）・`air quotes`・`x arms`（腕で×）。
- 指1本：`index finger raised`・`shushing`・`beckoning`（手招き）・`twirling hair`・`thumbs up`・`thumbs down`・`akanbe`（あかんべえ）。
- 指さす：`pointing`・`pointing at another`・`pointing at self`・`pointing at viewer`・`pointing up`・`pointing down`・`pointing forward`。
- 指2〜3本：`v`・`v over eye`・`crossed fingers`・`finger gun`・`finger heart`・`two-finger salute`・`ok sign`・`money gesture`・`pinching gesture`。
- 手のひら・拳：`waving`・`salute`・`open hand`・`spread fingers`・`stop (gesture)`・`reaching`・`facepalm`・`raised fist`・`fist pump`・`clenched hand`。
- そのほか：`hat tip`（帽子に手）・`stroking own chin`・`bowing`（お辞儀）・`curtsey`・`no (gesture)`・`shrugging`。

### 11.7 組み立て方の助言（資料から）

- **[Krea の公式の手引き](https://github.com/krea-ai/krea-2/blob/main/docs/prompting.md)**：文で書くことを勧め、長く詳しいほどよい、と書く。語の一覧はなく、例文が約25本ある（人物の例文の言い方：`high-angle perspective`・`tightly framed medium shot`・`shallow depth of field`・`soft directional studio lighting`・`bright high-key lighting`・`looking over her bare shoulder to the right`・`one hand outstretched mid-dance towards the camera`）。
- **Krea の公式の expansion.txt**（プロンプトを長くするときに、ほかの AI に渡す指示。上の手引きが紹介している）：書く前に、主役と気分を考え、画風・媒体・光の案を2〜3考えてから、構図・画角・細部を決める。元のプロンプトの主役・動作・色・位置の関係は全部残す。はっきり頼まれていない物・人・動物を足さない。箇条書きや JSON にせず、1段落の文で書く。足さないことは、0章の「描かない物を決める」と同じ向き。
- **[Krea 2 と Z-Image Turbo を比べた記事](https://civarchive.com/articles/33736)**（Cyberdelia、2026-08。Civitai の記事の写し）：
  - Krea 2 の順：主役 → 場所 → 構図とカメラ → 光 → 気分 → 媒体と画風 → 質感。媒体が主題なら媒体を先にする。この手引きの4章の順（画風 → 画角 → 決め手 → 外見 → 場所 → 光）とは違う。4章で決め手を外見の文より前に書くのは、インド編の生成で分かったことから決めた（2章の6、[album-photos/README.md](../journeys/golden_triangle/authoring/album-photos/README.md) の「生成で分かったこと」）。
  - 重みの書き方 `(word:1.3)` はやめ、より具体的な語で言い直す（例：`red` より `Oxblood`）。
  - 負のプロンプトはほとんど効かず、困ったときの手直し用。欲しいことを肯定で書く（6.1 と同じ）。
  - 30〜80語で手堅い結果、と書く。この手引きは決まった文を縮めない（0章。縮めると画風と服が崩れた）。
  - 設定：Krea の道具では8ステップ・cfg 0.0、ComfyUI の KSampler では cfg 1.0（この手引きの3章と同じ）。2048×2048 まで学んでいる。
  - 2つのモデルの間でプロンプトを写さず、書き直す。
- **[FLUX.2 の公式の手引き](https://docs.bfl.ai/guides/prompting_guide_flux2)**（別のモデル）：主役＋動作＋画風＋場面の形。先に書いた語ほど重く見る。JSON で書く形もあり、欄は scene・subjects（description・position・action）・style・color_palette・lighting・mood・background・composition・camera（angle・lens・depth_of_field）。この手引きは文で書く（2章の10）。
- **FLUX の公式の語の手引き**：光は、光の元・向き・やわらかさを書く（"Describe the light source, its direction, and whether it is soft or harsh"）。この手引きの4章の7の光の1文と同じ。画角の語は1つにし、詰め込まない（"Start with one framing term, one movement term, and one clear subject action"・"Too many camera instructions in a single sentence usually make the shot less readable"）。6.2 の「画角を1つだけ」と同じ。
- **[ai-rise のカメラアングルの記事](https://ai-rise.net/column/image-generation-camera-angle-prompt/)**：
  - AI は正面の顔を中心に置いた絵で多く学んでいるので、アングルを書いても正面の寄りになりやすい（正面バイアス）。
  - 先に書いた語ほど重く見るので、カメラの指示を前に書く。
  - アングルを、目線と体の向きの語で支える。食い違う語（横顔と `looking at viewer`）を一緒に書かない。
  - 後ろ姿の構図でも、AI は顔を入れたがる（インド編でも D-033 が後ろ姿にならなかった）。
  - ローアングルは背景に空・雲・天井を書く。
  - 全身は縦長の枠が向く、と書く。アルバムの枠は 3:2 に決まっている（3章）。
  - 負のプロンプトと重み（1.1〜1.4）の助言は Stable Diffusion の話（Krea 2 では、負のプロンプトは効かず、重みは確かめていない）。
- **[atlabs の42の構図](https://www.atlabs.ai/ja/blog/42-映画的-ai-構図-プロンプト-ガイド)**：構図は3〜5つほどを組み合わせる（11.3）。
- FLUX の手引きの「30〜80語がよい」は Krea 2 に当てはめない（0章）。

### 11.8 例：C-471「おかえり、わたしたちのお茶」

エジプト編の [03_selected_scenes.txt](../journeys/egypt/authoring/album-photos/03_selected_scenes.txt) の C-471（カイロタワーの回る食堂。夜のデート）に、ユーザーの例の㉗＋㊻＋㊵を当てた案。夜なので、㊵の窓の光を街の灯りに替えた。これも試していない。

| 部品 | 入る所 | 文の案 |
| --- | --- | --- |
| ㉗テーブル越し | 3 人数と画角 | `Two figures from the waist up, seen across a small round table from a camera at table height about one metre away.` |
| ㊻頬杖 | 4 決め手 | `On the left, the young woman rests her chin in her right hand, her elbow on the table, …` |
| ㊵窓の光 → 夜の窓 | 7 光 | `The glow of the city lights through the tall window beside the table falls softly across her cheek.` |

### 11.9 調べた資料（2026-12-11）

Krea 2 向けに部品を文で書き、試した結果まで付けた一覧は見つからなかった。

| 資料 | 中身 | 使った所 |
| --- | --- | --- |
| [krea-ai/krea-2 の prompting.md](https://github.com/krea-ai/krea-2/blob/main/docs/prompting.md)（Krea の公式）と expansion.txt | 文で書くことの勧め・例文約25本／プロンプトを長くする指示 | 11.1・11.7 |
| [fal.ai の Krea 2 の手引き](https://fal.ai/learn/tools/krea-2-prompting-guide)（fal の記事、2026-05） | 例文（`contrapposto pose`・`wide angle`・`closed eyes and head tilted back`・`dramatic rim lighting` など）と、手法の4つ（質感と描き方をはっきり書く・画風の参照の絵・creativity の値・カメラと構図を書く）。参照の絵と creativity は fal の道具の話 | この表だけ |
| [FLUX の語の一覧](https://docs.bfl.ai/guides/prompting_unified_reference)（Black Forest Labs の公式） | 構図・光・カメラとレンズの語と効き目 | 11.3・11.5・11.7 |
| [FLUX のカメラの語](https://docs.bfl.ai/guides/prompting_video_camera_terms)（同、動画向け） | 語の分け方（画角・アングル・構図・焦点・レンズ・光・POV など）と助言。語の表は画面で読み込む形で、取り出せなかった | 11.7 |
| [FLUX.2 の手引き](https://docs.bfl.ai/guides/prompting_guide_flux2)（同） | 主役＋動作＋画風＋場面の形、語の順、JSON の欄 | 11.7 |
| [Danbooru の構図の一覧](https://danbooru.donmai.us/wiki_pages/tag_group:image_composition)・[姿勢の一覧](https://danbooru.donmai.us/wiki_pages/tag_group:posture)・[仕草の一覧](https://danbooru.donmai.us/wiki_pages/tag_group:gestures) | 参考文の語の元。タグの形 | 11.2・11.3・11.4・11.5・11.6 |
| [Learn Prompting の画角の名前](https://learnprompting.org/docs/image_prompting/shot_type) | 画角の名前だけ | 11.4 |
| [avaray/stable-diffusion-simple-wildcards](https://github.com/avaray/stable-diffusion-simple-wildcards) | 写真向けの部品集。`lighting.txt` の46語。使用条件の記載は見つからなかった | 11.5 |
| [chriscsc/sd-wildcards](https://github.com/chriscsc/sd-wildcards)（CC0） | ChatGPT で作った部品集。カメラの機種・焦点距離・f 値・画面の比 | 11.5 |
| [dream-textures の prompt_engineering.py](https://github.com/carson-katri/dream-textures/blob/main/prompt_engineering.py) | 画角・アングル・カメラ・光を別の部品にして、決まった形に入れて組み立てる | 11.4・11.5 |
| [ai-rise のカメラアングルの記事](https://ai-rise.net/column/image-generation-camera-angle-prompt/)（2026-07） | アングルの語と効き目、正面バイアスと対し方 | 11.4・11.7 |
| [atlabs の42の構図](https://www.atlabs.ai/ja/blog/42-映画的-ai-構図-プロンプト-ガイド) | 42の構図（7つの章）、組み合わせ方とよくある失敗 | 11.3 |
| [Civitai の記事 33736](https://civitai.com/articles/33736)（[写し](https://civarchive.com/articles/33736)） | Krea 2 と Z-Image Turbo の書き方の違い。Civitai は拒否（403）されたので、写しで読んだ | 11.1・11.7 |
