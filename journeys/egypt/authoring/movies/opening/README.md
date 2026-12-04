# エジプト編のオープニングムービーの元

「旅をはじめる」を押したときに流れる15秒の動画（`journeys/egypt/content/public/assets/movies/eg_opening.mp4`）を作った元のファイルです。ゲームはこのフォルダを読み込みません。

- 2026-11-29 にゲームに入れました（`manifest.json` の `openingMovie`。写真7枚と音楽1曲を `credits` に書いた）。ゲームの動画は、下の「作り直す」の命令で作ったもの（CRF 25、4,268,493 バイト。全編で灯りが動くので、インド編の上限 2.99MB には収めず、`--max-samples 8 --step 3 --crf 24 --max-bytes 4500000` で作った。sha256 は `sources.json` の `movieFile`）。

- 案はユーザーと決めた「ナイルをさかのぼる、太陽の一日」（2026-11-29）。
- 絵は描いていません。実物の写真と文字と、緯度・経度から引いた線を、コードで1枚の canvas に組み立てて動画にします。インド編（[golden_triangle/movies/opening](../../../../golden_triangle/authoring/movies/opening/README.md)）と同じ作り方で、動画を作る命令（`src/render.mjs`）はインド編のものを元にしています。
- 見た目は今の[デザインの決まり](../../../../../docs/14_DESIGN_RULES.md)に合わせています。面は煙ったすりガラスで、ガラスの板・字・写真のプリントは白と灰色。光の演出（灯り・閃光・光の輪・火花・進む線）だけは色を付ける（下の「2026-11-29 のユーザーの判断」。docs/14 にも書いた）。写真は白い縁で角の四角い、少し傾いたプリントで、名前は手書きの字（Klee One）。そのほかの字は Noto Sans JP。インド編の紙の地図と金の線は、この決まりの前に作ったものなので使っていません。

## 15秒の流れ

曲（"Desert City"、86 BPM）の小節に合わせています。1小節は8分音符8つで約2.79秒、小節の頭は 0.03・2.82・5.61・8.40・11.19・13.98 秒です。

| 秒 | 場面 | 画面 |
|---|---|---|
| 0.0–2.8 | 夜（光の中へ） | 計算で描いた夜のナイル。谷の灯りの筋と、花のように開くデルタの灯りを、上エジプトの高い空から立体で見下ろす。灯りの上には光の粒が浮かび、カイロからは光が噴き上がる。カメラは川に沿って落ち、カイロの光の中へ飛び込む |
| 2.8 | 閃光 | 小節の頭で画面が金色から白へ光り、晴れるとカイロの上に浮かんでいる（南を向き、足もとをデルタの灯りが流れる）。カイロには光の柱が立ち、光の輪が広がる |
| 2.8–5.4 | 朝のギザ | 「ギザ」「大スフィンクス」の写真が、焼き付けたばかりのように白く光って落ち、火花が散る。スフィンクスが前に出て、1行「スフィンクスの陰で眠った王子は、夢を見た。」、少し遅れて「――と、碑は語る」 |
| 5.8–6.9 | 昼のカイロ | 「ナイルとカイロ」「イブン・トゥールーン・モスク」 |
| 6.8–8.4 | 南へ | カメラが低く速く、灯りの谷をさかのぼる。先を行く光の頭が金の線を地面に引き、光の筋が流れる。背景が夕方の写真に替わる。ルクソールに着くと光の柱が立ち、光の輪と火花 |
| 8.4–10.2 | ルクソール | 「ナイル西岸の夕日」→「ルクソール神殿」（夜）→「ハトシェプスト女王葬祭殿」（朝） |
| 10.2–11.2 | カイロへ帰る | 写真が去り、カメラが上がりながら西回りに向きを変え、北へ飛んで帰る。帰り道のトルコ石色の点線が先に伸びる。カイロの南に着くと、カイロの光の柱の向こうに、デルタの灯りが扇のように開いている |
| 10.7–15.0 | 題名 | 帰り着く小節の頭で光の輪と火花。すりガラスの板に「Dreamscape」「旅の余白」「カイロ・ギザ ⇄ ルクソール」「エジプト編」。題字が光り、ガラスを光が横切る |

- 2026-11-29 のユーザーの判断：はじめは冒頭に宇宙ステーションからの写真（NASA ISS025-E-9858）を使ったが、「画質が荒い」「数式で実現して」「全体的にもっと派手に、光り輝くデルタの立体的な光の中に飛び込んでいくように」「一目でカッコいい感じに」「白黒なのがだめ」との指示で、冒頭を計算で描く立体の灯りに替え、全体に光の演出（閃光・光の輪・火花・光の筋・漂う光の粒）を足し、光に色を付けた。宇宙からの写真は使わなくなった。続けて「最後カイロに帰る流れも」「後半の光は立体的ではないので、もっとかっこよく」との指示で、地図の場面も冒頭と同じ立体のカメラ（`cam3`）で描き直し、最後にカイロへ飛んで帰るようにした（2026-11-30）。平らな地図と緯度の数字はなくなり、地面の緯度・経度の網目になった。さらに「せっかく立体的なら、ピラミッド程度の簡単な立体的な巨大建造物も」との指示で、ギザの三大ピラミッドと、ルクソールの塔門・オベリスクを、光の立体で建てた（`SOLIDS`）。
- 光の色は、夜の街の金と琥珀色、いちばん明るい所の白、差し色にトルコ石と瑠璃の青（古代エジプトのファイアンスの色）。夜空は瑠璃から黒へ。`movie.js` の `COL`。
- 灯りの場所は、人が住む所（川沿いの帯と町、デルタの扇と2つの支流、カイロ、ファイユーム、海岸、運河）を緯度・経度から決め、決まった種の乱数で散らしています（毎回同じ絵になる）。本物の夜景の写しではなく、様子を表した図です。
- 夢の碑文の文は、碑が語る話（伝説。王の正しさを示すための話とする見方もある）であることが分かるように、「――と、碑は語る」で結んでいます。碑の話の出典は、観光の台本を作る作業で確かめます（[計画](../../PLAN.md)の「まだ確かめていないこと」）。
- ゲームの「スキップ」の場所（画面の右上）には、大事な物を置いていません（`?guide=1` で枠を出せます）。
- 「旅の余白」は、ゲームのタイトルで「Dreamscape」に添えている言葉です。旅の名前は、#483 の `manifest.json` の `nameJa`（「エジプト編」）に合わせました。

## 写真の選び方

ムービーの素材は、自作・CC0・パブリックドメイン・CC BY のものを使います（[新しい都市の手引き](../../../../../authoring/NEW_CITY_GUIDE.md)の手順20）。#483 がゲームに入れた写真は、ギザの三大ピラミッド・大スフィンクス・夜のルクソール神殿などで CC BY-SA だったので、ムービーには Commons から CC BY・CC0 の別の写真を選びました（2026-11-29）。

- ギザの三大ピラミッド：V Manninen（CC BY 2.0）。晴れた日の3つのピラミッドと王妃のピラミッド。
- 大スフィンクス：Hesham Ebaid（CC0）。顔と、後ろのメンカウラー王のピラミッド。足もとの夢の碑文は写っていない。
- ナイル西岸の夕日：ianpudsey（CC BY 3.0）。夕日とミナレットとヤシの影。
- 夜のルクソール神殿：Vyacheslav Argenberg（CC BY 4.0）。照らされたオベリスクとラムセス2世の像。右端の人影は切り落とした。

写真を替えるときは、元の写真を `photos/`（このフォルダの中。Git には入れない）に置き、`src/tools/prepare_photos.py` の表に切り抜く範囲を書いて実行し、下の命令で作り直します。`sources.json` と、ゲームの `manifest.json` の `openingMovie.credits` を直します。写真がないあいだは灰色の札で描かれます（写真が届く前の仮の色は灰色）。

## 作り直す

リポジトリのいちばん上で、次の1つの命令を実行します（光の粒が多いので時間がかかる。ゲームの動画は `--max-samples 8 --step 3` を付けて作った）。できた動画を確かめてから、自分で `journeys/egypt/content/public/assets/movies/eg_opening.mp4` に写し、`npm run content:build` を実行します。

```
node journeys/egypt/authoring/movies/opening/src/render.mjs
```

1. `src/` を 127.0.0.1 で配り（フォントと写真を http で読むため）、`index.html` を Playwright の Chromium で開く（720×1280、倍率1）。インターネットは使いません。
2. 時間を 1/30 秒ずつ進めて、450コマを `out/frames/` に保存する。動きの速いコマは、シャッターの間の何枚かを重ねて、動きのぶれを付ける。
3. ffmpeg で `out/eg_opening.mp4` を作る。音楽は `music/segment.flac`。
4. 長さとファイルの大きさを表示する。

指定（`--frames-only`・`--encode-only`・`--from`・`--to`・`--shutter`・`--crf`・`--max-bytes`・`--gain`）は、インド編の README と同じです。音楽の大きさの調整は `--gain -7.0`（この曲の切り出しは約 -13 LUFS。ゲームの音楽と同じ約 -20 LUFS にする）が初めから入っています。

`src/index.html` をブラウザで開いて見るときは、`src/` を http で配ってください（例：`npx http-server journeys/egypt/authoring/movies/opening/src`。`file://` ではフォントと写真を読めないことがあります）。再生ボタンとつまみで、音楽つきで見られます。

Playwright が求める版の Chromium がないときは、`CHROMIUM_PATH=<Chromium の場所>` を付けて実行します。

必要なもの：Node.js と、リポジトリの `npm install` で入る Playwright（E2E テストと同じ Chromium）、ffmpeg（libx264 と AAC）。写真を切り直すときは Python 3 と Pillow、フォントを作り直すときは fontTools と brotli。

## 変えるとき

絵は時刻だけで決まります。タイマー、CSS のアニメーション、乱数は使っていません。

| 変えたいもの | 書く場所（`src/js/movie.js`） |
|---|---|
| できごとの時間 | 先頭の `S`。`at(n)` は n 番目の8分音符 |
| 写真・名前・場所・大きさ・傾き | `PHOTOS` と `PRINTS` |
| 背景の写真が替わる時 | `BACKDROP` |
| カメラ（全編） | `cam3(t)`（飛び込み・カイロの上・南へ・ルクソールの上・カイロへ帰る） |
| ナイルの線 | `NILE`（緯度・経度） |
| 夢の碑文の文 | `DREAM1`・`DREAM2` |
| 灯り | `LIGHTS`（灯りの場所）・`MOTES`（浮かぶ光と、カイロ・ルクソールの光の噴き上がり）・`drawField`・`drawDive` |
| 地面の線・都市の印 | `drawRoute` |
| 立体の建物（ピラミッド・塔門・オベリスク） | `SOLIDS`・`drawSolids` |
| 光の色 | `COL` |
| 光の演出 | `ring`・`burst`・`drawWarp`・`drawDrift`・`drawFlash` |
| 題名 | `drawTitle` |

画面に出る字を変えたら、`src/tools/make_fonts.py` でフォントを作り直します（`movie.js` の中の `"…"` の字を集めて、その字だけのフォントを作る）。元のフォントは `npm pack @fontsource/noto-sans-jp@5.3.1` と `npm pack @fontsource/klee-one@5.3.1` で取り出した `files/` です。

## 地図

- 2つの都市（カイロ 30.044°N 31.236°E、ルクソール 25.687°N 32.639°E）は、本当の緯度・経度から置いています（北が上。北緯28度で横幅を縮める正距円筒図法）。
- ナイルの線は、川のほとりの町（ヘルワン、ベニ・スエフ、ミニヤ、アシュート、ソハーグ、ナグ・ハマディ、ケナなど）の緯度・経度を結んだ近似です。川の細かい曲がりは描いていません。国境・海岸線・地図タイルは使っていません。
- 地面の網目は緯度・経度0.5度ごと。
- 立体の建物は、空から見て分かるように、実物よりずっと大きく描いています（大ピラミッドの底辺が約27kmに当たる大きさ）。三大ピラミッドの並び（北東からクフ・カフラー・メンカウラー）と、カイロの西という向きだけ合わせています。場所と大きさは図としてのものです。

## フォルダの中身

| 場所 | 中身 |
|---|---|
| `README.md` | この説明 |
| `sources.json` | 素材の記録（出典、作者、ライセンス、確かめた日と根拠、変えたところ、ファイルの sha256）と、ゲームに入れた動画の sha256 |
| `music/segment.flac` | 動画の音楽（15.0 秒、48 kHz、ステレオ、16 bit） |
| `src/index.html`・`src/css/movie.css` | 720×1280 の舞台と、フォントの読み込み |
| `src/js/movie.js` | 時間の表・地図・カメラ・写真の動き・描くことの全部。`window.renderAt(秒)` |
| `src/js/preview.js` | ブラウザで見るための再生ボタン（インド編のもの） |
| `src/render.mjs` | 動画を作る命令 |
| `src/photos/` | 動画で使う写真（切り抜いて縮めたもの） |
| `src/fonts/` | ムービーの字だけにしたフォント3つと、ライセンス文（`OFL-*.txt`） |
| `src/tools/prepare_photos.py` | 写真を切り抜いて `src/photos/` に入れる |
| `src/tools/make_fonts.py` | 字だけのフォントを作る |
| `.gitignore` | `out/`（作ったコマと動画）と `photos/`（元の写真）を Git に入れない |

## 使った素材とライセンス

くわしくは `sources.json`。動画の中には出典の字を出さず、ゲームの「出典・権利の一覧」の「オープニングムービー」に出します（`journeys/egypt/content/manifest.json` の `openingMovie.credits`）。

| 素材 | 作者 | ライセンス | 入手元 |
|---|---|---|---|
| ギザの三大ピラミッド | V Manninen | CC BY 2.0 | [Commons](https://commons.wikimedia.org/wiki/File:Giza_pyramids,_Egypt_(2744339260).jpg) |
| 大スフィンクス | Hesham Ebaid | CC0 1.0 | [Commons](https://commons.wikimedia.org/wiki/File:Sphinx_with_the_third_pyramid.jpg) |
| カイロタワーから見たナイル | David Berkowitz | CC BY 2.0 | [Commons](https://commons.wikimedia.org/wiki/File:Gezira_Tower_-_Cairo,_Egypt.jpg) |
| イブン・トゥールーン・モスク | Berthold Werner | CC BY 3.0（GFDL との選択。CC BY 3.0 を使う） | [Commons](https://commons.wikimedia.org/wiki/File:Kairo_Ibn_Tulun_Moschee_BW_5.jpg) |
| ナイル西岸の夕日 | ianpudsey | CC BY 3.0 | [Commons](https://commons.wikimedia.org/wiki/File:Sunset_over_the_West_Bank_of_the_Nile_-_panoramio.jpg) |
| 夜のルクソール神殿 | Vyacheslav Argenberg（「© Vyacheslav Argenberg」と書く） | CC BY 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Luxor_Temple_at_night,_lights,_Luxor,_Egypt.jpg) |
| ハトシェプスト女王葬祭殿 | Vyacheslav Argenberg（同じ） | CC BY 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Temple_of_Hatshepsut_2,_Deir_el-Bahari,_Luxor,_Egypt.jpg) |
| 音楽 "Desert City" | Kevin MacLeod（incompetech.com） | CC BY 4.0 | [incompetech](https://incompetech.com/music/royalty-free/index.html?isrc=USUAN1100564) |
| Noto Sans JP（500・700）、Klee One（600） | Google ほか、Fontworks | SIL Open Font License 1.1 | `@fontsource` の npm パッケージ |

- Commons の写真7枚は、2026-11-29 に Commons の API で、ページの値とライセンスの札を確かめました。カイロタワー・イブン・トゥールーン・ハトシェプストの3枚は、ゲームの観光写真（#483）と同じものです。
- 写真には、切り抜き・縮小のほか何もしていません（色の調整・修整・描き足しなし）。背景には、同じ写真を大きくぼかして暗くしたものを使っています。
- 写真の中に知らない人が大きく写らないようにしています（夜のルクソール神殿は右端の人影を切り落とした）。
- 音は音楽だけです。
