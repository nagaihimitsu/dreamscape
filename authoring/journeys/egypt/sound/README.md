# エジプト編の音（BGM・環境音・効果音）の記録（2026-11-29）

エジプト編に、BGM 9曲・環境音 6つ・効果音 1つを入れ、台本に札を足した記録です。手順は [新しい都市を1つ足す手引きの手順17](../../../NEW_CITY_GUIDE.md#手順17-bgm環境音効果音) と [無料の素材の探し方](../../../FREE_ASSETS_GUIDE.md)、形はインド編（`content/journeys/golden_triangle/presentation/`）に合わせました。

- 一覧：`content/journeys/egypt/presentation/music.json`・`ambience.json`・`sounds.json`（出典・ライセンス・`creditJa`・`fromJa`）。「出典・権利の一覧」の「音楽」「環境音」「効果音」に出ます。
- ファイル：`content/journeys/egypt/public/assets/bgm/`（15MB）・`ambience/`（2.8MB）・`se/`（28KB）。
- 作り方：`tools/mkbgm.py`（曲。loudnorm 2回で −20 LUFS・最大 −1.5 dBTP、MP3 ステレオ 96kbps・44.1kHz、メタデータと表紙の絵を外す）、`tools/mkloop.py`（環境音。切り出し、終わりに続く3秒を頭へ等パワーで重ねてループ化、モノラル・帯域調整、−24 LUFS、強い音の頭を −4〜−2 dBFS でやわらかく抑える、MP3 モノラル 64kbps）、`tools/burner.py`（効果音の合成）。元のファイルは置いていません（下の URL から取れます）。
- **私（AI）は音を聞いていません。** 曲は説明・楽器・長さ・測った大きさから、環境音は録った場所・時刻と、大きさ・鋭い音・持続する高さのある音（歌や呼びかけ）の分析で選びました。耳で確かめてほしい所は、最後の「聞いて確かめてほしいこと」に書きました。

## BGM（9曲）

| ID | 曲（作者・ライセンス） | 加工 | 鳴る所 |
| --- | --- | --- | --- |
| `eg_ave_marimba` | "Ave Marimba" Kevin MacLeod（CC BY 4.0、[incompetech USUAN1700024](https://incompetech.com/music/royalty-free/index.html?isrc=USUAN1700024)） | 全体（2分46秒） | `place`（地点の曲を書いていない場面）、ナイルのファルーカ・アズハル公園・カイロタワー |
| `eg_old_road` | "Old Road" Kevin MacLeod（CC BY 4.0、[USUAN1100725](https://incompetech.com/music/royalty-free/index.html?isrc=USUAN1100725)） | 全体（1分54秒） | `arrival`（カイロ・ルクソールへの到着）、イスラーム地区・ハーン・ハリーリ・ムイッズ通り |
| `eg_tabuk` | "Tabuk" Kevin MacLeod（CC BY 4.0、[USUAN1100818](https://incompetech.com/music/royalty-free/index.html?isrc=USUAN1100818)） | 全体（2分37秒） | 大スフィンクス、ギザの三大ピラミッド（カイロのフィナーレ）、ダハシュール |
| `eg_ibn_al_noor` | "Ibn Al-Noor" Kevin MacLeod（CC BY 4.0、[USUAN1100706](https://incompetech.com/music/royalty-free/index.html?isrc=USUAN1100706)） | 頭から2分（終わり4秒を小さく）。作者の説明で3分目から重く激しくなるので、その手前で切った | エジプト考古学博物館（推理クイズB）、イブン・トゥールーン・モスク（推理クイズC）、王家の谷 |
| `eg_temple_of_the_manes` | "Temple of the Manes" Kevin MacLeod（CC BY 4.0、[USUAN1100053](https://incompetech.com/music/royalty-free/index.html?isrc=USUAN1100053)） | 全体（2分31秒） | サッカラ、メンフィス、カルナック神殿 |
| `eg_teller_of_the_tales` | "Teller of the Tales" Kevin MacLeod（CC BY 4.0、[USUAN1400020](https://incompetech.com/music/royalty-free/index.html?isrc=USUAN1400020)） | 頭から3分（終わり4秒を小さく） | シタデル、オールド・カイロのコプト地区 |
| `eg_desert_city` | "Desert City" Kevin MacLeod（CC BY 4.0、[USUAN1100564](https://incompetech.com/music/royalty-free/index.html?isrc=USUAN1100564)） | 全体（1分29秒。くり返し用の曲） | ルクソール神殿、熱気球の発着場 |
| `eg_egyptian_meditation` | "Egyptian meditation music" brandon75689（投稿 HaelDB）（CC0 1.0。OGA-BY 3.0 との二重ライセンスで CC0 を選んだ、[OpenGameArt](https://opengameart.org/content/egyptian-meditation-music)） | 全体（2分4秒） | ピラミッドの音と光のショー、メムノンの巨像 |
| `eg_temple_of_the_mystics` | "Temple of the Mystics" jdagenet（Jason Dagenet）（CC BY-SA 3.0、[OpenGameArt](https://opengameart.org/content/temple-of-the-mystics)。作者の求める表記「jdagenet or Jason Dagenet」） | 全体（3分3秒）。加工版も CC BY-SA 3.0 と `creditJa` に書いた | 大エジプト博物館、国立エジプト文明博物館、ハトシェプスト女王葬祭殿 |

- 宿（`cairo_hotel`・`luxor_hotel`）はインド編の宿と同じく共通の `late_night_radio`。宿の朝の `# bgm: morning`、バーの `late_night_radio`、カイロのエピローグの `inner_light` は前からあった札のまま（共通の曲を指している）。
- タイトル・街歩き・夜の画面・エピローグ（ルクソール）・エンドロールは、インド編と同じく共通の曲のまま（旅行編の `play` に書いていない）。
- **オープニングムービーとの分け方**：「Desert City」はムービー（`authoring/journeys/egypt/movies/opening/`）の曲です。ムービーのすぐ後のカイロ到着には使わず（到着は Old Road）、旅の後半のルクソールの2地点だけで流します。ムービーの曲が、ルクソールの砂の上で戻ってくる形です。
- 告白のデート（`eg_cairo_date_confession`、ギザ）は地点の曲（Tabuk）が告白に合わないので、頭に `# bgm: immersed`（インド編の告白の屋上と同じ共通の曲）を書きました。結果では変えません。
- 曲の大きさ：−20.3〜−20.8 LUFS（Temple of the Manes だけ最大の大きさの決まりで −20.8）。
- 確認日：incompetech の曲のページ・一覧（pieces.json）・よくある質問（CC BY 4.0）と、OpenGameArt の2つのページを 2026-11-29 に読んだ。

## 環境音（6つ）

どれも Internet Archive にある radio aporee ::: maps の、エジプトで録った録音です。60秒を切り出してループにし、−24 LUFS にしました（`fromJa` に区間・時刻・場所を書いた）。

| ID | 録音（作者・ライセンス） | 鳴る所 |
| --- | --- | --- |
| `eg_amb_tahrir_square` | Tahrir Square（Robert Rehnig、CC BY 3.0、[aporee_13522_15774](https://archive.org/details/aporee_13522_15774)）。2012年4月30日 21時30分ごろの広場の人通り。救急車のサイレンの区間を避けた | エジプト考古学博物館（タハリール広場に面する） |
| `eg_amb_tahrir_traffic` | Tahrir Square Traffic（Robert Rehnig、CC BY 3.0、[aporee_13529_15781](https://archive.org/details/aporee_13529_15781)）。21時15分ごろの車の流れ | カイロ到着の場面の頭（札。夜のダウンタウンの宿） |
| `eg_amb_taxi_traffic` | Kobri Al Azhar Traffic Jam（Robert Rehnig、CC BY 3.0、[aporee_13530_15782](https://archive.org/details/aporee_13530_15782)）。渋滞のタクシーの車内 | サッカラへのタクシー（`eg_cairo_trip_saqqara_taxi`）、ダハシュールのツアーの行きと帰りの車（札） |
| `eg_amb_old_street` | Walk sound on Sayeda Zainab Cairo（arckibuz、CC BY-SA 3.0、[aporee_12477_14581](https://archive.org/details/aporee_12477_14581)）。旧市街の路地の歩き録り。加工版も CC BY-SA 3.0 | イスラーム地区、ハーン・ハリーリ、ムイッズ通り（録ったのはその南のサイイダ・ザイナブ地区と `fromJa` に書いた） |
| `eg_amb_desert_wind` | wind & stones（ludger hennig・Robert Rehnig と soundArtWorkShop の参加者、CC BY 3.0、[aporee_13434_15684](https://archive.org/details/aporee_13434_15684)）。ニューカイロ（カイロ東の砂漠を開いた街）の風 | 大スフィンクス、ギザの三大ピラミッド、サッカラ、ダハシュール、音と光のショー、王家の谷、ハトシェプスト女王葬祭殿 |
| `eg_amb_night_train` | Départ intérieur train（manoufaivre、CC BY 3.0、[aporee_26343_30432](https://archive.org/details/aporee_26343_30432)）。アレクサンドリアを出るディーゼル列車の車内（2001年）。走り出した後の区間 | カイロ発の寝台列車・夜行の座席の場面（`# background: eg_bg_cairo_night_train` の4か所）、ルクソール発の北行きの列車が動きだす所（札） |

- 共通の環境音も使った：`amb_crowd_outdoor`（大エジプト博物館・カルナック神殿・ルクソール神殿。ルクソール神殿のフィナーレの頭には前から札があった）、`amb_wind`（シタデル・ファルーカ・カイロタワー・イブン・トゥールーン・メムノン・熱気球）、`amb_birds_park`（コプト地区・アズハル公園・メンフィス）。宿と国立エジプト文明博物館には付けていない。
- 作者名：Internet Archive の作者の欄は、2件がメールアドレスの頭だけ（`ludger@schwingkre...`・`manoufaivre@gma...`）でした。wind & stones は説明の「soundArtWorkShop held by ludger hennig + rober rehnig @ GUC activityWeek 2012」から名前を書き、列車は公開されている名前の部分 `manoufaivre` を作者にしました。radio aporee のサイトの作者のページは、この環境から中身を読めませんでした（JavaScript で読み込むページ）。

### 礼拝の呼びかけ（アザーン）について

アザーンの録音は使っていません。アザーンは決まった時刻に一度だけ響く祈りの呼びかけで、60秒ごとに同じ所をくり返す環境音にすると、祈りを背景の飾りとして何度も鳴らすことになるからです（設計の「礼拝する人を背景の小道具にしない」と同じ考え）。

- 外した録音：「Maadi … early morning prayer」「Maadi … prayers singing」（ludger hennig、CC BY 3.0）、「Hurghada, El Fondok street, mullah singing …」（CC BY-SA 3.0）、「shali, siwa, friday sermon」「Domino player with quran reading」（CC BY-SA 3.0）。
- 街の録音も、呼びかけが入るおそれのある時刻（Zamalek の「Cairo ambience」は 2014年4月3日 19時22分からの20分。夜の礼拝の時刻と重なりうる）は使わず、使った録音でも、持続する高さのある声が出る区間を音の分析で避けました。耳では確かめていないので、下の「聞いて確かめてほしいこと」に入れました。

## 効果音（1つ）と、共通の効果音の札

- `eg_balloon_burner`（新しく合成、`own`）：熱気球のバーナーの「ごうっ」。低いうなり・中ほどの轟き・細かいノイズを重ねて2.6秒、−21 LUFS。熱気球のデート（`eg_luxor_balloon.ink`）の「ごうっと火が鳴った」「火が鳴るたびに」の2行。
- 共通の効果音の札を足した所：ギザのフィナーレの拍手の2行（`applause`）、ファルーカの帆が「ばん、と鳴る」行（`cloth_flap`）、サッカラのタクシーで運転手の携帯が鳴る行（`phone_ring`）、カイロのエピローグの最後「窓の下では…クラクションが鳴っていた」（`car_horn`。到着の夜の `car_horn` と対になる）。
- 付けなかった所：スフィンクスの「無線機が短く鳴った」（合う音がなく、合成するほどの場面ではない）、告白の答えの屋上の朝のクラクション・自転車のベル（`# quiet: scene` の場面）、ルクソールの馬車の鈴（台詞の中の言葉）。

## 探した所と外したもの

- 曲：incompetech の一覧（pieces.json、1443曲）から、World（ジャンル25）と、説明に Middle East・Arab・Egypt・Cairo・desert・bazaar のある曲を拾った。OpenGameArt の音楽を egypt・egyptian・arabian・middle eastern・desert・oud・pharaoh で探した（ライセンスを CC0・CC BY・CC BY-SA に絞った）。
- 外した曲：「Return of the Mummy」（タール・カーヌーンでいちばんエジプトらしいが、合唱の声が入るので次点）、「Finding the Balance」（声が入る）、「Curse of the Scarab」「Desert of Lost Souls」（激しい・電子音。後者は共通の一覧で使用中）、「Mystery Bazaar」「Hidden Wonders」（インド編で使っているので、旅の音を分けるために外した）、「Arid Foothills」（金管が前に出る）、OpenGameArt の「Snake charmer」（11秒）・「Nomads」（42秒。短い）・「Desert_mystic」（56秒まで）・「Another Egyptian Theme」（作者が音が薄いと書いている）。
- 環境音：Internet Archive の検索（aporee cairo・egypt・luxor・giza・nile・aswan・alexandria、Ägypten・Égypte、khan khalili・felucca・luxor の音声）。
- 外した環境音：「Luxor Streetnoise」（hotblack）と「City of the Dead」はパブリックドメイン・マーク（PDM）で、一覧に書けるライセンスにないので外した（ルクソールの街の音はそのため共通の音で代えた）。「The Prophet's Birthday, Sufi Procession」（CC BY-NC-SA。非営利だけ。宗教行事でもある）。「Egyptian Clashes」「Funeral of a victim of the clashes」「Sound of a Tank」（2011年の衝突の録音。観光の背景にしない）。「Orgue électrique au marché de Bab el-Louk」（音楽が主）。「Evening over aswan」（アスワン。持続する高さのある音が多く、中身を確かめられない）。「surrounded by sand, water, camels…」（アスワンのモーターボート。帆のファルーカに合わない）。「Singing on a sailingboat」（歌）。「metal & wind」（金属を打つ音が大きい）。

## 聞いて確かめてほしいこと

1. `eg_amb_old_street`（旧市街の路地）と `eg_amb_tahrir_square`（タハリール広場）に、礼拝の呼びかけや歌の声が入っていないか。入っていたら区間を選び直します。
2. `eg_amb_desert_wind` が、風に聞こえるか（ワークショップの録音なので、石を使った音が混じるかもしれません。鋭い音のない区間を選びました）。
3. `eg_old_road`（到着の曲）が、カイロの夜遅い到着に強すぎないか。強ければ、`music.json` の `play.arrival` を書き替えるだけで、到着だけ Ave Marimba か Teller of the Tales に替えられます。
4. `eg_ibn_al_noor` の2分の切り所と、くり返しのつなぎ目。
5. 環境音のつなぎ目（60秒ごと）。
6. `eg_balloon_burner` がバーナーの音に聞こえるか。
