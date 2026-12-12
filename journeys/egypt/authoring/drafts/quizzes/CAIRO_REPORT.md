# カイロのクイズの報告（2026-11-29）

設計書 [STORY_DESIGN.md](../STORY_DESIGN.md) 4章のカイロの分を、本番と同じ形のJSONにした下書き。`journeys/egypt/content/` へ移すのはメインの会話（`quizzes/` に10ファイル、`learning/translations.json`・`learning/word-meanings.json` に中身を足す）。

## 作ったもの

| ファイル | 観光地 | 問い（正解の位置） |
| --- | --- | --- |
| `eg_cairo_main_great_sphinx_quiz.json` | `cairo_great_sphinx` | 神が夢で頼んだこと（B）・石板はカフラー王の神殿の扉の石（C）・王子は本当の跡継ぎか＝分からない（A） |
| `eg_cairo_main_gem_quiz.json` | `cairo_gem` | ラムセス2世の像はメンフィスで6つに割れて（B）・隕石の鉄の短剣（A）・壁画と模型から造船を学んで組み直した船（C） |
| `eg_cairo_main_saqqara_quiz.json` | `cairo_saqqara` | 本物のイムホテプ（A）・入れない礼拝堂＝死後の祭りの舞台（B）・本物の呪いの文は墓の神官に（C） |
| `eg_cairo_main_citadel_quiz.json` | `cairo_citadel` | 時計とオベリスクの交換（C）・1811年に閉まった門（A）・馬ごと跳んだ男の言い伝え（B） |
| `eg_cairo_main_islamic_cairo_quiz.json` | `cairo_islamic_cairo` | 床屋の門（C）・主のいない墓（A）・ミナレットが2本の理由（B） |
| `eg_cairo_main_khan_el_khalili_quiz.json` | `cairo_khan_el_khalili` | 市場の下のカリフの墓（A）・庶民に閉じた宮殿の町（C）・エル・フィシャウィの客（B） |
| `eg_cairo_main_coptic_cairo_quiz.json` | `cairo_coptic_cairo` | バビロン要塞の門の塔（B）・神の名を捨てられないゲニザ（C）・モーセとマリアの井戸（A） |
| `eg_cairo_finale_quiz.json`（5問、`scope: city_finale`、`cityId: cairo`） | — | メレルの日誌（A）・造った人々の墓（C）・ピラミッドの戦いの場所（B）・鼻を壊したのはナポレオンではない（C）・砂は報い（A） |
| `eg_cairo_special_b_egyptian_museum_quiz.json` | `cairo_egyptian_museum` | コレッリの手紙（C）・カーターの「tommy-rot」（B、推理の結論）・58人のうち8人（A） |
| `eg_cairo_special_c_ibn_tulun_quiz.json` | `cairo_ibn_tulun` | 指に巻いた羊皮紙（C）・サーマッラーに倣った塔（A）・二つの言い伝えを合わせた井戸の話（B、推理の結論） |
| `translations.json` | — | 全32問 × B1・A2・B2 ＝ 96件（`source` は問いの写し） |
| `word-meanings.json` | — | 共通の辞書 `content/learning/word-meanings.json` にない語 755語（下の注意） |
| `special-notes.md` | — | 推理クイズB・Cの `reasoning` と手がかり10件の案 |

- 正解の位置：A 11・B 10・C 11。どのクイズの中でも同じ位置が続かない。
- 正解の選択肢が長さで目立たないよう、どの段階（B1・A2・B2）でも、正解が他より5文字以上長くならないようにした（正解がいちばん長いのは B1 で 11/32 問）。
- 難しさ：easy 9・medium 19・hard 4。
- 全ファイル `JSON.parse` を通り、10のクイズは `npx tsx scripts/inspect-content.ts --type quiz <ファイル>` の単体検証を通った。`content:build` は流していない。
- 問いの英文は相手を役目（the guide・the restorer・the student・the old man・the perfume seller・the young woman・the writer）で呼び、名前を使っていない（名乗る前の場面でも使える）。主人公・ヒロインの名前は出さない。
- 書いていないもの：`hintHeroineJa`・`heroineCorrectJa`（彼女の言葉はバイブルに照らして台本の担当が書く）、`revealRegion`（写真が決まってから）、英語ノートの解説 `details.json`。

## 設計書から変えた所と理由

1. **推理クイズBの第2問と第3問を入れ替えた**（第2問＝tommy-rot、第3問＝58人のうち8人）。`roundIndex` の問いは、選んだ資料から答えが出る問いにする（見本の形）ため。主張は「扉に呪いが刻まれていた」の一点に絞るよう台本へ申し送った（`special-notes.md`）。
2. **推理クイズCの第3問を、2枚をつないだ結論の問いに変えた**（「誰が伝説を集めたか」から「二つの話を合わせると井戸について何が分かるか」へ）。ガイヤー・アンダーソンとクレタの女の家の話は、解説と資料1枚に移した。
3. スフィンクス2：石板の元の神殿を「千年前」→「千年以上前」（カフラー王は前26世紀ごろ、石板は前1401年ごろ）。
4. GEM 1：「20世紀に三度」→「この70年ほどで三度」（2006年・2018年は21世紀）。
5. シタデル1：オベリスクとの交換は「is said to」（と言われる）で問う（設計書でお返しが【解釈】のため）。時計は「長く動かなかった」までにし、「一度も動かなかった」は書いていない。
6. イスラーム地区2：「国じゅうの富を注いだ墓」は出典にないので外した。
7. コプト地区1：地面が上がった高さ（約6m）は要出典の印があるので数を書かなかった。2の年（1888・1896）も書かない。
8. フィナーレ2：「骨に関節炎の跡」は出典の主張（AP の記事。監督オカーシャが重労働だったと述べた）に合わせ「重い仕事だったとも述べています」にした。奴隷説が俗説という言い方は、ヴィルドゥング（ベルリンのエジプト博物館の元館長）の言葉として書いた。
9. フィナーレ4：鼻を壊した時期は、マクリーズィーの1378年の説を書き、「ほかの時代とする書き手もいます」を添えた。
10. イブン・トゥールーン2：今の塔は「のちの時代の建て直しと考えられる」まで。B2 の英文で「大部分が」と強めた案は、出典より強いので外した。
11. ハーン・ハリーリ3：「24時間、毎日開いている」は Wikipedia だけなので「開いているそうです」とした。

## 確かめられなかった事実・注意

- 出典の多くは英語版 Wikipedia（二次資料）で、記事が引く原典（マクリーズィー、Petrie、Behrens-Abouseif、Winstone など）は開いていない（調査の README のとおり）。この作業で 2026-11-29 に Wikipedia の元の文を開き直して要の一文を確かめたのは、「Dream Stele」（砂の頼み・3.6m 15トン・まぐさ石の再利用・簒奪説と反論）、「Curse of the pharaohs」（呪いの文はない・コレッリの手紙・58人中8人・カナリア・サッカラの呪いの文とカーの神官）、「Howard Carter」（tommy-rot・respect and awe）、「Gayer-Anderson Museum」（洪水の水が井戸から引いた・恋人の顔の井戸）、「Mosque of Ibn Tulun」（方舟の丘・サーマッラー）。ほかは調査の資料の写し。
- 要出典の印がある所を使っている：ガイヤー・アンダーソンの家の伝説の節（推理C。伝説としてだけ使う）、1811年の虐殺の段落の一部（シタデル2）、吊り下げ教会の地面の上がり方（数は使っていない）。公開前に原典か公的資料で確かめ直すのがよい。
- 推理Bの第1問の「ニューヨークの雑誌」：Wikipedia は『New York World』の magazine と書き、文化の調査は「新聞」と書く。英文は「published in New York」にして、新聞か雑誌かを問わない形にした。
- カーナーヴォン卿の死因は資料で書き方が違う（設計書の注意）。問いにも解説にも死因を書いていない（「1923年4月、カイロで」まで）。
- 誤りの選択肢の中身（200頭のアラブ馬、カタツムリの紋章、計算機で組み直した、など）は作り話で、解説では事実として書いていない。
- `word-meanings.json`：755語のうち 231語は、インド編（`golden_triangle`）・見本の編・今の `journeys/egypt/content/learning/word-meanings.json`（仮の中身）の辞書に同じ語があったので、意味を一字も変えずに写した（同じ語の意味が食い違うと `content:build` が止まるため）。残りは新しく書いた。インド編と同じ語は、共通の辞書へ移してもよい（その判断はメインの会話で）。`journeys/egypt/content/` に今ある仮のクイズ（`eg_cairo_main_clock_tower_quiz` など）とその訳・語は触っていない。
- 単語の意味の検査（`Missing word meaning`）は、`content:build` と同じ切り方（`src/content/word-meanings.ts` の `wordPattern`・`normalizeWord`）で、共通の辞書とこの `word-meanings.json` に全語があることを確かめた。引用符の閉じ（`'dire punishment'` など）で語の後ろに `'` が付く語（`punishment'`・`warning'`・`tommy-rot'`・`matter'`・`pyramids'`）も、インド編と同じく登録した。

## 追加：ダハシュールの見学のクイズ（2026-11-29、本番の場所に直接）

- `journeys/egypt/content/quizzes/eg_cairo_main_dahshur_quiz.json`（`cairo_dahshur`、相手：ターレク。問いは「運転手」と呼ぶ）。3問・B1＋A2・B2。和訳9件を `learning/translations.json` に、語43件（ほかの旅行編の単語帳にない語は新しく書き、ある語は同じ文字列）を `learning/word-meanings.json` に足した。単体検証は通過、`content:build` は流していない。
  1. `eg_cairo_dahshur_bent_angle`（B）：途中で角度を変えた理由＝急な下が不安定になり上を緩めた（観光・考古省の案内、Wikipedia「Bent Pyramid」。ほかの説もあると解説に書いた）。
  2. `eg_cairo_dahshur_red_pyramid`（C）：王は1km北に、初めから43度の赤いピラミッドを造らせた。なめらかな面で初めて成功（観光・考古省、Wikipedia「Red Pyramid」）。
  3. `eg_cairo_dahshur_son_khufu`（A）：父スネフェルの三つの試しの先で、大ピラミッドを造ったのは息子クフ（Wikipedia「Bent Pyramid」の解釈）。
- **設計書から変えた所**：設計書の3問目「なぜ白い化粧石が多く残ったか（急すぎて盗みに登れなかった）」は、調査が Wikipedia から引いた一文（「made stone robbery too dangerous」）が、2026-11-29 に開いた今の記事に見つからなかった（化粧石の残りぐあいの記述もない）。確かめられない事実を正解にしないため、「父の失敗の先に息子の大ピラミッド」の問いに替えた。化粧石の話を使うなら、原典か別の資料で確かめてから。
- 角度の数は、観光・考古省が55度、Wikipedia が54度と食い違うので、英文と選択肢には数を出さず、解説で「約54〜55度」とした。メンフィスはクイズにしていない。
