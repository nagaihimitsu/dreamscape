# 単位5 オールド・カイロとイブン・トゥールーン（2026-11-29）

台本の担当（単位5）の報告。元のコミット `a7d193a`（作業木は `0dffa1f` だったので、`a7d193a` へ早送りしてから作業した）。

## 書いた knot

| ファイル | knot | 種類・時点 | 中身 |
| --- | --- | --- | --- |
| `eg_cairo_coptic_cairo.ink` | `eg_cairo_coptic_cairo_guide` | 観光案内 | 鉄の門・二つの鐘楼・祈りに来た女性・29段。「上に答えがある気がする」で止める（クイズ1の答えを言わない） |
| 同 | `eg_cairo_main_coptic_cairo_battle` | 本筋（相手デミアナ） | 階段の上で金箔を貼るデミアナに聖画を譲ってほしいと頼み、断られる → Q1（要塞の門の塔。「上じゃなくて、足の下」）→ 祖母の口調でモカッタムの話を始めて途中で止める（「どうせ旅の人は『おとぎ話ね』って言う」）→ 金箔の間の紙を捨てない缶 → Q2（ゲニザ）→「書いた物を、捨てないでいるのも、信じることなのかもね」で彼女の手が鞄の絵はがきの所で止まる → Q3（モーセの井戸）→ 彼女が「おとぎ——」と言いかけて言い直す → デミアナが話の続きを終え、自分の言葉（「山を動かしたのは、市場で誰も気にとめない人」）で締め、金を一枚貼るところを見せる。聖画は売らない |
| 同 | `eg_cairo_trip_metro` | 会話（`# at: trip metro`、-1、`not rides metro >= 1`） | 中ほどの2両は女性専用。3択（一緒の車両／女性専用を勧める／「どっちでもいいよ」）。3つ目は彼女が「それ、わたしがいつも言うやつ」と気づいて自分で決める。効果なし。行き先は言わない（どこから乗っても最初の1回） |
| `eg_cairo_ibn_tulun.ink`（新） | `eg_cairo_ibn_tulun_guide` | 観光案内 | 靴を脱いで中庭へ。外に階段のある塔に「内側に作り忘れたのかな」。問いで止める |
| 同 | `eg_cairo_special_c_ibn_tulun` | 推理クイズC（相手ラナ）。頭に `# when: episodes cairo >= 2` | 塔の下でラナに「恋人同士？」と聞かれ、隣の家の井戸をのぞいてと頼まれる → Q1・Q2（塔）→ 隣の家の中庭の井戸 → 主張 → 2枚をつなぐ → Q3 → ラナの本音（アレクサンドリアの婚約者のもとへ移るか）→ 彼女「しるしに決めてもらうのは、ちょっと、もったいないかも」→ ラナ「あなたもでしょ。さっきから『どっちでも』ばっかり」→ ラナが婚約者に電話（「会って話したい」）→ 3択（気にしてる？ trust+1／ああいう人だよ／二回言ってたね spark+1。どれもフラグ `eg_cairo_rana_called`）→ 彼女「……当たってた」 |
| 同 | `eg_cairo_special_c_ibn_tulun_claim` | 主張 | 「この井戸は恋人どうしが顔を見るために作られた。だから見えなかったのは、しるし。悪いほうの」 |
| 同 | `eg_cairo_ibn_tulun_minaret` | 会話（`# at: visit cairo_ibn_tulun`、+1、`# sources: none`） | 彼女が先に「上ってみたい」と言い、「今の、『どっちでも』じゃなかったよね」。塔の上で「自分で言ったこと、取り消さない」。帰りに井戸を二人でのぞく（`stage >= 3` で距離の書き方を変える。何が見えたかは書かない）。2択、効果なし |

- 彼女の「どっちでも」は推理クイズCの中に2回置いた（誰がのぞくか・先に井戸でいいか）。ラナの返しと、3択の「二回言ってたね」はこの2回を指す。ほかの場面の口ぐせに頼らない。
- 字数は一行60字以内（いちばん長い行は53字）。

## 設計から変えた所と理由

1. **コプト地区の出会いの場所**：設計は「聖画の店先で」。クイズ1の問いが「29段上ってきましたね」なので、デミアナを吊り下げ教会の階段の上の壁ぎわに置いた（「店の中は暗くて、金の色がよく見えないの。だから、ここで」）。店は「下の路地」に残した。
2. **観察の手がかり**：設計の `eg_obs_cairo_coptic_ceiling`（舟の天井）はデータにないので使っていない（データの担当の観察は鐘楼・階段・高い所の教会）。舟の天井の話は台本に入れていない。
3. **イブン・トゥールーンの出会い方**：設計は「井戸の前で言い張っている」。クイズ1の問いが「塔を見上げて」なので、モスクの塔の下で会い、ラナが井戸をのぞいてと頼む形にした（「のぞき込み」は頼みとして残した）。Q1・Q2は塔の下、主張・資料・Q3は隣の家の中庭。
4. **フラグ `eg_cairo_rana_called` の立て方**：ラナはどの道でも電話するので、電話の後の3択のどれにも `# set:` を書いた（実質いつも立つ）。
5. **観光案内をイブン・トゥールーンにも置いた**（設計では書かれていない）。見本の図書室・ミラノのブレラの推理クイズと同じく、案内 → 観察 → クイズの順。
6. **家の入場料**（ガイヤー・アンダーソン博物館 1人100）は払う場面にしていない（入場料はデータの担当の地図の出来事で0）。台本も券に触れていない。
7. 『007』の撮影の話は使っていない（出典を載せる場所が推理クイズの場面にないため）。

## 足した ID

- 推理クイズ：`eg_cairo_special_c_ibn_tulun`（バトル・地図の出来事・storyBattles 共通。knot も同じ名前。設計どおり `_battle` を付けない。見本の形）
- 観光地：`cairo_ibn_tulun`
- 手がかり：`eg_obs_cairo_ibn_tulun_spiral`（観察、写真の範囲 x0.19 y0.2 w0.15 h0.4）、`eg_clue_cairo_ibn_tulun_ark_hill`・`_flood_well`（正解の2枚）・`_samarra`・`_cretan_house`。`factId` は `eg_fact_cairo_ibn_tulun_<同じ語>`（設計にない名前）。
- 人物：`eg_demiana`・`eg_rana`（絵なし）。フラグ：`eg_cairo_rana_called`。
- 場面：`eg_cairo_trip_metro`・`eg_cairo_ibn_tulun_minaret`（どちらも設計の名前）。選択肢の ID：metro `together`・`suggest_women`・`either`、推理C `ask`・`soothe`・`tease`、塔 `together`・`you_first`。

## 共有カタログで足した・直した項目

- `battles/catalog.json`：`eg_cairo_main_coptic_cairo_battle` の `descriptionJa`・`enemyTitleJa`（聖画の店の娘）・`enemyDescriptionJa` を書いた。`eg_cairo_special_c_ibn_tulun` を足した（形式C、`reasoning` は special-notes.md のとおり、`roundIndex: 2`）。
- `progression/journey.json`：`eg_cairo_main_coptic_cairo` の `descriptionJa`・`clearDescriptionJa`。`storyBattles` に `eg_cairo_special_c_ibn_tulun`（地図に出る条件は Ink の頭の `# when:` から、ビルドが `episodesCompleted cairo >= 2` にする）。
- `tourism/catalog.json`：`cairo_coptic_cairo` の `descriptionJa`（「（仮）」を直した）。観光地 `cairo_ibn_tulun` と手がかり5つを足した。
- `travel/cairo.json`：`events` に `eg_cairo_special_c_ibn_tulun`（90分、入場料なし）。**それに加えて、地点 `cairo_ibn_tulun` に `"landmarkIds": ["cairo_ibn_tulun"]` を足した**（ないと `content:build` が「Travel landmark place mismatch」で止まるため。指示の「events だけ」から外れた1行）。
- `progression/story.json`（新規）：人物2・フラグ1だけ。
- `scenes/catalog.json`（新規）：`eg_cairo_trip_metro` の出典（Wikivoyage「Cairo」、中ほどの2両が女性用。交通の調査 B1）。

## 事実の元

- コプト地区：main P1（クイズ1）・P5（クイズ2）・P6（クイズ3）、モカッタムの話は文化 S08／main P2（伝説として、デミアナの祖母の語り。カリフの改宗の続きは使わない。カリフの脅しの部分も台詞にしていない）。29段・「階段の教会」は main P1。
- イブン・トゥールーン：sub B1・B2、special-notes.md の資料の文。恋人の顔の井戸は要出典の伝説なので、ラナの「言い伝え」として言わせ、資料にはしていない。
- 地下鉄：交通 B1（Wikivoyage。調査では「要約で読んだ」とある）。
- 台本だけの設定（架空）：デミアナの父・祖母・缶、ラナの婚約者がアレクサンドリアで働いていること。金箔の間に薄い紙が挟まっていること・息で金が飛ぶことは一般的な手仕事の描写として書いた（出典なし）。

## content:build の結果

通る。注意は9件で、どれもこの単位のものではない（クイズ・単語の「日本語の欄に日本語がありません」7件と、ツアーのない地点2件）。この単位で増えた注意はない。単体テスト（`journeys/egypt/tests/`）はまだないので流していない。

## 残ったこと

- 人物 `eg_demiana`・`eg_rana` は絵がなく、どの場面の `# person:` にも書いていない（クイズの相手は `enemy` で話す）。`met` で読む予定がなければ、登録は名前の帳面のためだけ。
- 推理クイズCの第3問の前のラナの台詞と、クイズの問い（「she insists」）は合わせてあるが、ヒントの `hintHeroineJa`・`heroineCorrectJa` は書いていない（クイズの文は変えない決まり）。
- ガイヤー・アンダーソン博物館の入場料を払う形にするかは未定（上の6）。

## メインの会話へ

- **地点の紹介文がクイズ1の答えを言っている**：`travel/cairo.json` の `cairo_coptic_cairo` の `descriptionJa`「吊り下げ教会は要塞の門の上に建ち」と、観察 `eg_obs_cairo_coptic_cairo_raised_church` の説明が、コプト地区のクイズ1（何の上に建つか）の答え。地点の紹介文は行き先を選ぶときに出るので、「要塞の門の上に建ち」を外すのがよい（travel は触らない決まりなので直していない）。観察は任意なので、そのままでもよい。
- 推理クイズB（`cairo_egyptian_museum`）も、地点に `landmarkIds` がないので、同じ所で止まるはず（単位3へ）。
- `progression/story.json`・`scenes/catalog.json` は、ほかの単位も新しく作るので、項目の ID ごとに合わせてほしい。
- 絵はがき（`eg_cairo_postcard_dream_stele`）は、カイロ到着で必ず手に入る前提で、コプト地区の本筋の地の文に「宿でもらった絵はがき」と一行だけ書いた（品物の札は使っていない）。到着の場面で渡し方が変わったら、ここも見直す。
