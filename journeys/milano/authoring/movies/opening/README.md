# ミラノ編のオープニングムービーの元

「旅をはじめる」を押したときに流れる15秒の動画（`journeys/milano/content/public/assets/movies/milano_opening.mp4`）を作った元のファイルです。ゲームはこのフォルダを読み込みません。

- 2026-11-30 にゲームに入れました（`manifest.json` の `openingMovie`。写真7枚と音楽1曲を `credits` に書いた）。ゲームの動画は、下の「作り直す」の命令で作ったもの（CRF 25.5、3,907,885 バイト。線と写真が全編で動くので、インド編の上限 2.99MB には収めず 3.99MB 以下にした。sha256 は `sources.json` の `movieFile`）。
- 案は「消失点」（2026-11-30。ユーザーの依頼「写真を取り入れつつ、他とは違うアプローチ」）。インド編は紙の地図に線を引き、エジプト編は夜の灯りの上を飛んだ。ミラノ編は、**ルネサンスの画家が部屋を描くやり方そのもの**で1本を作る。画面の線は、最初のコマから最後のコマまで、すべて画面の1点に集まる。その点は、終わりに『最後の晩餐』の消失点（キリストの右のこめかみ）だったと分かる。
- 絵は描いていません。実物の写真と文字と、透視図法で計算した線を、コードで1枚の canvas に組み立てて動画にします。作り方と動画を作る命令（`src/render.mjs`）は、エジプト編（[egypt/movies/opening](../../../../egypt/authoring/movies/opening/README.md)）のものを元にしています。
- 見た目は今の[デザインの決まり](../../../../../docs/14_DESIGN_RULES.md)のとおりで、白と灰色だけです（エジプト編の光の色のような例外はない）。色は写真の色だけ。糸と光は白、面は煙ったすりガラス。写真は白い縁で角の四角い、少し傾いたプリントで、名前は手書きの字（Klee One）。そのほかの字は Noto Sans JP。

## 15秒の流れ

曲（バッハ「ブランデンブルク協奏曲第4番」第1楽章、Kevin MacLeod の演奏。3/8拍子）の1小節は、ちょうど1.00秒です。小節の頭は 0.05・1.05・2.05…14.05 秒、8分音符は1/3秒ごと。

| 秒 | 場面 | 画面 |
|---|---|---|
| 0.0–3.0 | 一点 | 暗がりに光の点が1つ。8分音符ごとに脈打ち、そこから白い糸が1本ずつ（数本ずつ）画面の端へ走る。糸は長い広間の四隅・天井の梁・床・壁の線になり、2小節目から、横の線が奥から手前へ並ぶ |
| 3.05–9.0 | 広間を飛ぶ | カメラが広間を奥へ進む。小節の頭ごとに、奥で写真が1枚、白から浮かび上がり（焼き付けたばかりのプリントのように）、天井から2本の糸で吊られて近づき、幕のように脇へ開いて過ぎる。ドゥオモ→ガッレリア→スカラ座→スフォルツェスコ城→サン・サティロ教会→ナヴィリオ。背景のすりガラスの色が写真ごとに替わる。左右に少し揺れても、線の集まる点は動かない |
| 9.05–10.7 | 突き当たりの壁 | 突き当たりの暗い壁が白から浮かび上がり、『最後の晩餐』になる。壁の上を点へ向かっていた糸は、絵の天井の梁の線に重なって消える。広間の天井の糸は、絵の梁の続きになる（画家が食堂の部屋を絵の中へ続けたのと同じ形）。光が絵の梁を点へ走り、10.05 秒の小節の頭で、キリストのこめかみで交わって光の輪 |
| 9.72–12.0 | 種明かし | 「すべての線は、ひとつの点へ。」、少し遅れて「『最後の晩餐』の消失点は、キリストの右のこめかみ」 |
| 12.05–15.0 | 題名 | カメラは止まりかけ、絵の下のすりガラスの板に「Dreamscape」「旅の余白」「芸術と天才の街」「ミラノ編」。13.05 秒にガラスを光が横切る |

- 写真は、どれも「奥へ向かう線」の見える物を選んだ：正面から見たドゥオモ、ガラスの天井が一点へ伸びるガッレリア、遠近法で奥行きを描いたサン・サティロの祭壇（ブラマンテの偽の後陣）、一点に消えていく運河。
- 消失点の場所：写真（2560×1422px）の天井の梁の線を計算で延ばして交わる所を探し、(1280, 718) にした（明るい梁の線が最もそろう点。`movie.js` の `PAINT`）。美術館の公式の解説（[A powerful theatrical machine](https://cenacolovinciano.org/en/story/a-powerful-theatrical-machine/)。ゲームの観察 `last_supper_perspective` の出典）は、消失点をキリストの右のこめかみ付近とする。画面の2行目は、この出典の言うことだけを書いている。
- 広間は、絵と同じ幅・高さで、絵の消失点を通る軸に沿って延びる（`HALL`）。カメラは軸の上を進むので、軸に平行な線は、どれも画面の (360, 520) に集まる。止まったとき、絵は画面の幅の約1.9倍の大きさ（キリストの頭が画面の真ん中）。
- ゲームの「スキップ」の場所（画面の右上）には、大事な物を置いていません（`?guide=1` で枠を出せます）。

## 写真の選び方

ムービーの素材は、自作・CC0・パブリックドメイン・CC BY のものを使います（[新しい都市の手引き](../../../../../authoring/NEW_CITY_GUIDE.md)の手順20）。ゲームの観光写真のうち、ガッレリア（CC0）・スカラ座（CC BY 2.0）・『最後の晩餐』（パブリックドメイン）はそのまま使い、CC BY-SA だったドゥオモ・スフォルツェスコ城・サン・サティロ・ナヴィリオは、Commons から CC0・CC BY の別の写真を選びました（2026-11-30）。

写真を替えるときは、元の写真を `photos/`（このフォルダの中。Git には入れない）に置き、`src/tools/prepare_photos.py` の表に切り抜く範囲を書いて実行し、下の命令で作り直します。`sources.json` と、ゲームの `manifest.json` の `openingMovie.credits` を直します。写真がないあいだは灰色の札で描かれます（写真が届く前の仮の色は灰色）。

## 作り直す

リポジトリのいちばん上で、次の命令を実行します。できた動画を確かめてから、自分で `journeys/milano/content/public/assets/movies/milano_opening.mp4` に写し、`npm run content:build` を実行します。

```
node journeys/milano/authoring/movies/opening/src/render.mjs --max-samples 8 --step 3 --crf 22 --max-bytes 3990000
```

1. `src/` を 127.0.0.1 で配り（フォントと写真を http で読むため）、`index.html` を Playwright の Chromium で開く（720×1280、倍率1）。インターネットは使いません。
2. 時間を 1/30 秒ずつ進めて、450コマを `out/frames/` に保存する。動きの速いコマは、シャッターの間の何枚かを重ねて、動きのぶれを付ける。
3. ffmpeg で `out/milano_opening.mp4` を作る。音楽は `music/segment.flac`（ゲームの音楽と同じ約 -20 LUFS にしてあるので、`--gain` は 0）。
4. 長さとファイルの大きさを表示する。

ほかの指定（`--frames-only`・`--encode-only`・`--from`・`--to`・`--shutter`）は、エジプト編の README と同じです。`src/index.html` をブラウザで見るときは、`src/` を http で配ってください（例：`npx http-server journeys/milano/authoring/movies/opening/src`）。再生ボタンとつまみで、音楽つきで見られます。

必要なもの：Node.js と、リポジトリの `npm install` で入る Playwright、ffmpeg（libx264 と AAC）。写真を切り直すときは Python 3 と Pillow、フォントを作り直すときは fontTools と brotli。

## 変えるとき

絵は時刻だけで決まります。タイマー、CSS のアニメーション、乱数は使っていません（ほこりの粒は決まった種の乱数で、毎回同じ）。

| 変えたいもの | 書く場所（`src/js/movie.js`） |
|---|---|
| できごとの時間 | 先頭の `S`。`at(n)` は n 番目の8分音符 |
| 写真・名前・吊るす場所・大きさ・傾き | `PHOTOS` と `PRINTS` |
| 背景の写真が替わる時 | `BACKDROP` |
| 絵と消失点、広間の大きさ | `PAINT`・`HALL`・`BEAMS_AT_200`（絵の梁の線） |
| 線の集まる画面の点、焦点距離 | `SX`・`SY`・`FOCAL` |
| カメラの速さ・止まる所・揺れ | `V`・`speed`・`PASS`・`DFIN`・`camXY` |
| 糸（奥へ向かう線） | `THREADS`・`drawThreads` |
| 横の線 | `STEP`・`drawCross` |
| 2行の言葉 | `LINE1`・`LINE2` |
| 題名 | `drawTitle` |

画面に出る字を変えたら、`src/tools/make_fonts.py` でフォントを作り直します（`movie.js` の中の `"…"` の字を集めて、その字だけのフォントを作る）。元のフォントは `npm pack @fontsource/noto-sans-jp@5.3.1` と `npm pack @fontsource/klee-one@5.3.1` で取り出した `files/` です。

## フォルダの中身

| 場所 | 中身 |
|---|---|
| `README.md` | この説明 |
| `sources.json` | 素材の記録（出典、作者、ライセンス、確かめた日と根拠、変えたところ、ファイルの sha256）と、ゲームに入れた動画の sha256 |
| `music/segment.flac` | 動画の音楽（15.0 秒、48 kHz、ステレオ、16 bit） |
| `src/index.html`・`src/css/movie.css` | 720×1280 の舞台と、フォントの読み込み |
| `src/js/movie.js` | 時間の表・広間・カメラ・写真の動き・描くことの全部。`window.renderAt(秒)` |
| `src/js/preview.js` | ブラウザで見るための再生ボタン |
| `src/render.mjs` | 動画を作る命令 |
| `src/photos/` | 動画で使う写真（切り抜いて縮めたもの） |
| `src/fonts/` | ムービーの字だけにしたフォント3つと、ライセンス文（`OFL-*.txt`） |
| `src/tools/prepare_photos.py` | 写真を切り抜いて `src/photos/` に入れる |
| `src/tools/make_fonts.py` | 字だけのフォントを作る |
| `.gitignore` | `out/`（作ったコマと動画）と `photos/`（元の写真）を Git に入れない |

## 使った素材とライセンス

くわしくは `sources.json`。動画の中には出典の字を出さず、ゲームの「出典・権利の一覧」の「オープニングムービー」に出します（`journeys/milano/content/manifest.json` の `openingMovie.credits`）。

| 素材 | 作者 | ライセンス | 入手元 |
|---|---|---|---|
| ドゥオモの正面 | Julian Lupyan | CC0 1.0 | [Commons](https://commons.wikimedia.org/wiki/File:Milan_Cathedral,_Fa%C3%A7ade,_2025.jpg) |
| ガッレリア | Gerda Arendt | CC0 1.0 | [Commons](https://commons.wikimedia.org/wiki/File:Galleria_Vittorio_Emanuele_II,_Milan,_interior.jpg) |
| スカラ座 | John Picken | CC BY 2.0 | [Commons](https://commons.wikimedia.org/wiki/File:Exterior_Teatro_Alla_Scala_high_quality_01.jpg) |
| スフォルツェスコ城 | Meri Valenti (TCI) | CC BY 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Veduta_del_Castello_Sforzesco_di_Milano.jpg) |
| サン・サティロ教会の内部 | Radosław Botev | CC BY 3.0 PL | [Commons](https://commons.wikimedia.org/wiki/File:Santa_Maria_presso_San_Satiro_(Milan)_-_Interior_(1).jpg) |
| ナヴィリオ・グランデ | Wynyard | CC BY 3.0 | [Commons](https://commons.wikimedia.org/wiki/File:Naviglio_Grande.jpg) |
| 『最後の晩餐』 | レオナルド・ダ・ヴィンチ（写真 Paris Orlando） | パブリックドメイン（PD-Art） | [Commons](https://commons.wikimedia.org/wiki/File:Last_Supper_by_Leonardo_da_Vinci.jpg) |
| 音楽 "Brandenburg Concerto No. 4 in G, Movement I (Allegro), BWV 1049" | Kevin MacLeod（incompetech.com） | CC BY 4.0 | [incompetech](https://incompetech.com/music/royalty-free/index.html?isrc=USUAN1100303) |
| Noto Sans JP（500・700）、Klee One（600） | Google ほか、Fontworks | SIL Open Font License 1.1 | `@fontsource` の npm パッケージ |

- Commons の新しい写真4枚は、2026-11-30 に Commons の API で、ライセンス・作者を確かめました。ほかの3枚は、ゲームの観光写真と同じものです。
- 写真には、切り抜き・縮小のほか何もしていません（色の調整・修整・描き足しなし）。背景には、同じ写真を大きくぼかして暗くしたものを使っています。
- 写真の中に知らない人が大きく写らないようにしています。
- 音は音楽だけです。
