# インド編 ミニゲームの部品（Gemini、ミニゲームごとに5枚）

2026-12-02 のユーザーの判断「ミニゲームごとに部品セットを gemini に依頼する」「あなたはそれを受け取ったら切り取って使ってください」で書いた、Gemini に貼るプロンプト5つ。[2026-12-02-minigame-parts.md](2026-12-02-minigame-parts.md)（ChatGPT 向けの45個を1枚）の代わり。部品は、各ミニゲームのコード（`src/minigames/<id>/Skin.tsx`）が今描いている物と、その様子（猿の4つの姿、子どもの立つ・跳ぶなど）に合わせて選び直した。書き方は image-generation のスキル（文で書く・添える絵に番号と役目・1枚の物の数を減らす・透明は頼まず無地の背景で抜く・否定は最後にまとめる）。

同じ日のユーザーの判断「ミニゲームの部品、日傘のものを作ります」で、初めは外した日傘探しの部品を⑥〜⑨の4枚で足した（描く物が多いので、傘・屋台と売り手・客・子どもと窓に分けた）。日傘探しは窓から真下を見下ろす遊びなので、⑥〜⑨の部品はどれも真上から見た形で頼む。

添える絵（どれも Image 1 は画風の見本）：

| 依頼 | Image 1 | Image 2 |
| --- | --- | --- |
| ① クリケット | `journeys/golden_triangle/content/public/assets/items/gt_delhi_rain_attar.webp` | `…/assets/characters/gt_sonia/neutral.webp` |
| ② 猿の落とし物 | 同上 | `authoring/characters/quokka/reference.jpg` |
| ③ 鳩の役 | 同上 | `authoring/characters/quokka/reference.jpg` |
| ④ ローティーとゴルガッパ | 同上 | `…/assets/characters/gt_harbans/neutral.webp` |
| ⑤ ジャイプール | 同上 | `authoring/characters/quokka/reference.jpg` |
| ⑥ 日傘探し：傘 | 同上 | `…/assets/characters/gt_gaura/neutral.webp` |
| ⑦ 日傘探し：屋台と売り手 | 同上 | `…/assets/characters/gt_gaura/neutral.webp` |
| ⑧ 日傘探し：客 | 同上 | （なし） |
| ⑨ 日傘探し：子どもと窓 | 同上 | （なし） |

## 頼まなかったもの

- 日傘探しの牛・オートリキシャ・自転車リキシャ（通りの写真 `art.street` があると描かない。物語の札はいつも写真を渡す）。
- 日傘探しの印（₹! ・♪! ・ん〜 の吹き出し、？・♪ の小さな吹き出し、見つけた輪）。字と輪なので、コードの絵のまま。
- 名前のある人物の全身（ヒロイン・カムラ・ラージュー・ジャスミート）。立ち絵の大きさ・画風に合わせる絵なので、別に頼む。
- 手のひらの模様の手（模様・文字の置き場がコードの手の形に合わせてある）。
- かくれんぼの部屋の壁の絵（目がヒロインの側へ動く手がかり。止まった絵では働かないので、コードの絵のまま）。
- 背景（どれも写真が入っている）。

## 前の45個の依頼から変えた所

- 猿に「下をのぞき込む」姿を足した（外したときの様子 `peer`）。猿の姿は、持つ・放す・笑う・のぞく の4つ。
- かくれんぼの鳩は、真上から歩く鳩をやめ、③の飛ぶ鳩（羽を上げる・下げる）を使い回す（部屋の鳩は、驚いて飛び立つ）。
- 扉の板は、ただの長方形にした（アーチの形は、コードが戸口の形で切る）。
- ハルバンスの手は、真上から見て指先が左を向く形にした（コードが回して使う）。
- ゴルガッパの屋台の手は、玉を持つ・空の2つ（コードの `data-holding`）。

## 届いたら

1. 元の絵を `minigame-parts/gt_mgparts_<名前>.jpg` に置く。
2. `python3 -I minigame-parts/cut_sheet.py <絵> <出力のフォルダ> <green|magenta>` で、背景を抜いて読む順（上の行から、左から）に `part_<番号>.png` に切り分ける（`preview.png` で切れ目を見る）。
3. 使う大きさに縮めて WebP（品質85）にし、`journeys/golden_triangle/content/public/assets/minigames/gt_mg_<ゲーム>_<部品>.webp` に置き、`presentation/own-artwork.json` に載せる。
4. 枠がなければ、ゲームの `definition.ts` の `artSlots` に枠を足し、`Skin.tsx` で絵があれば絵、なければ今の描き方にする。`# minigame:` の行に `art.<枠> <絵のID>` を足す。

## 届いた絵

- ① クリケット（2026-12-02）：`gt_mgparts_cricket.jpg`。11個とも使った。枠 `kid1`〜`kid4`（立つ）・`kid1_cheer`〜`kid4_cheer`（跳ぶ）・`bat`・`ball`・`brick` を足した（`kid1`・`kid2` は打者の側、`kid3`（白い帽子の子）・`kid4`（ソニア）は投げる側）。子どもは立つ絵と跳ぶ絵を同じ大きさの絵（足が下の端）にしてあるので、入れ替えても位置がずれない。煉瓦は少し上から見た形で届いたので、上の面に次の煉瓦を重ねて3つ積む。

- ② 猿の落とし物（2026-12-02）：`gt_mgparts_monkey.jpg`。10個のうち9個を使った。枠 `monkey`（持つ）・`monkey_open`・`monkey_laugh`・`monkey_peer`・`ledge`・`bottle`・`glasses`・`shell`・`hand_left`・`hand_right` を足した（`monkey` は前からの枠）。猿の4つの姿は、持つ姿の手を枠の (20%, 50%)、座る所を83%に置いた同じ大きさの絵で、笑う・のぞく姿は座る所をそろえた。尾は枠の下にはみ出す（絵は枠と同じ幅で、縦が長い）。受ける両手（9番）は左右がつながって届いたので、真ん中で左手と右手に分けた。閉じた両手（10番）は、指の間に落花生が見えるので使っていない（落ちてくる物は小瓶・サングラスもあるため）。

- ③ 鳩の役（2026-12-02）：`gt_mgparts_stepwell.jpg`。6個とも使った。枠 `cloth_spread`・`cloth_folded`・`fist`・`pigeon_up`・`pigeon_down`・`boy` を足した。布は生成りがかって届いたので、デザインの決まり（クリーム色を使わない）に合わせて色を白に寄せた。鳩の2つの羽の形は、くちばしの位置をそろえた同じ大きさの絵にして、交互に出す（`gt_mg_pigeon_up`・`gt_mg_pigeon_down` は、かくれんぼの部屋の鳩にも使える）。拳は左手の形で、右はゲームが左右を返す。切り分けの手順は、部品の内側の色を抜かないように直した（桃色の背景で、鳩の首の紫が透けないように）。

- ④ ローティーとゴルガッパ（2026-12-02）：`gt_mgparts_food.jpg`。10個とも使った。ローティーは前からの枠 `board`・`pin`・`dough` に入れ、枠 `tava`・`hand`・`hand_flour` を足した（鉄板は、熱い時に絵の色を赤く変える。ハルバンスの手の2枚は同じ縮尺で、袖の右と上の端をそろえて置く）。生地のきめは、届いた四角の真ん中を切り、半分ずらした自分と重ねて、並べても継ぎ目が出ない模様にした（左右上下に折り返すと、対称の形が目立ったため）。ゴルガッパは前からの枠 `bowl`・`puri` に入れ、枠 `hand_hold`・`hand_open` を足した（腕が場の上の端から入り、持つ時と持たない時で絵を替える。器は横2:縦1の絵にした）。

- ⑤ ジャイプール（2026-12-02）：`gt_mgparts_jaipur.jpg`。7個とも使った。
  - かくれんぼ：枠 `door`・`fingers`・`curtain`・`pigeon_up`・`pigeon_down` を足した（鳩は③の絵を使い回す）。扉の板は左右の板に入れ、左は左右を返す（取っ手の輪が合わせ目に来る）。絵の輪が取っ手の代わりなので、描いた取っ手は隠し、ヒントで揺れる時は絵ごと揺らす。指先は、絵に描かれた扉の縁の線を上下で切り、左右を返して、爪が扉の表に乗る向きにした（縁の線が絵の左から46%）。
  - 手のひらの模様：前からの枠 `lamp` に入れた。ガラスが緑で届いた（背景の色）ので、透明なガラスの色に寄せた。
  - 花婿の行列：前からの枠 `drummer` に入れ、枠 `drummer_rest`（休みの間）・`hand` を足した。太鼓打ちの2枚は、足と太鼓の右の縁をそろえた同じ大きさの絵で、太鼓の面の中心（左から66%・上から55%）を線の輪の上に置き、数をそこに書く。上げる手は、肉球と爪のある動物の手で届いた（②・③の人に近い手と描き方が違う。作り直すかはユーザーが決める）。
  - 画面で確かめていないもの：ヒロインの指先とランプ（自動で遊ぶ見本では出なかった）。

- ⑥〜⑨ 日傘探し（2026-12-02）：`gt_mgparts_parasol.jpg`・`gt_mgparts_stalls.jpg`・`gt_mgparts_customers.jpg`・`gt_mgparts_children.jpg`。45個とも使った。枠は `src/minigames/parasol_search/art.ts` にまとめた（`canopy_<傘>` 13・`stall_<品>` 8・`seller`・`handover`・`vendor_man`・`vendor_woman`・`customer_<客>` 11・`child_<子>` 6・`jali`・`arch`・`sill`）。
  - 傘は正方形の絵。白い傘は少しクリーム色で届いたので、灰色に寄せた（古い日傘3つと新しい日傘も半分寄せた）。野菜の屋台の絵はガウラの店と新しい日傘の店に、花輪の屋台の絵は2つの花輪の店に使う（見分けは傘の古さと繕い）。屋台の絵は横長約1.4:1で届いたので、描いた布より奥行きを取り、傘の下から外へ出して置いた（品が傘に隠れない）。
  - 傘の下の人：ガウラの店は `seller`、ほかの屋台は `vendor_man`・`vendor_woman`、車道を行く3人は客の腕を下ろした絵（伸びをする・喜ぶ・手を振る客）を使う（1回目に傘をのけた時だけ見える）。
  - 客は高い窓から見下ろした絵で届いた（真上ではなく、顔が見える）。上下を返さず、どの歩道でも頭を上にして使う。300×250 の絵に、体の真ん中を横の中央、足を下の端から4pxに置いた。腕を上げる4人は、下ろした絵と上げた絵を同じ置き方にし、言い争いや身ぶりの間だけ入れ替える。
  - 子どもは真上からの後ろ姿で、180×230 の絵に頭を下の端から4pxに置いた。トマトの子は、受け取る前の空の手の絵から、受け取ったら持つ絵に替わる。
  - 窓：格子は穴が緑がかって届いたので、穴を白い光にし、真ん中から穴の横4つ・縦4段をちょうど切って、並べても継ぎ目の出ない四角にした（14pxに1つの穴）。アーチは柱と上の線を落とし、窓の幅に伸ばす（伸びが小さいように、描いたアーチより深くした）。窓台は両端を落として伸ばす。
  - 画面で確かめた（Debug の「ミニゲームの見本」、幅390）：3回とも、傘・屋台・ガウラ・客の入れ替え・子どもの持つ物・格子・アーチ・窓台。確かめていないもの：トマトを渡す腕（短い間だけ出る）、練習の4つの傘。

## プロンプト

### ① クリケット

```text
Image 1 is the style reference. Image 2 is the girl Sonia.

Create a sprite sheet of separate parts for a browser mini-game. Landscape 3:2.

Style: match Image 1 exactly — a hand-painted game illustration with thin warm dark-brown outlines, soft painterly shading and gentle highlights, light coming from the upper left. People are drawn in the same style.

Layout: 11 separate parts in a grid of 4 columns and 3 rows, read left to right, top to bottom. Each part is complete, fully inside the canvas, drawn once, and separated from its neighbours by generous empty space. The background is one solid flat pure green (#00FF00), perfectly uniform, with no floor and no cast shadows, so each part can be cut out cleanly.

Row 1 — four village children watching a street cricket game, each full body, front view, standing still with arms relaxed at their sides:
1. A thin boy with short black hair, a faded red T-shirt, grey shorts and rubber sandals.
2. A girl with long black hair tied in one ponytail, a light-blue kurta, dark grey trousers, barefoot.
3. Sonia from Image 2: messy top-knot bun, freckles, mud-smudged mustard T-shirt, her cargo shorts and worn brown sandals as in Image 2, empty hands.
4. A small boy in a white cloth cap, an orange T-shirt, brown shorts, barefoot.
Row 2 — the same four children in the same order, now jumping with both arms straight up, mouths wide open, cheering, full body, front view.
Row 3:
9. A rough flat wooden plank used as a cricket bat, standing upright, front view: pale brown wood, splintered edges, one knot, the handle at the bottom wrapped in dark brown cloth tape. Tall and narrow.
10. A homemade cricket ball tightly wound with white vinyl tape crossing diagonally, a little dirty. Small.
11. One old red brick, long side facing the viewer, chipped corners, rough dusty surface. Small.

No text, no numbers, no labels, no frames, no watermark.
```

### ② 猿の落とし物

```text
Image 1 is the style reference and also shows the small perfume bottle. Image 2 is the quokka hero; only his paws appear here.

Create a sprite sheet of separate parts for a browser mini-game. Landscape 3:2.

Style: match Image 1 exactly — a hand-painted game illustration with thin warm dark-brown outlines, soft painterly shading and gentle highlights, light coming from the upper left.

Layout: 10 separate parts in a grid of 4 columns and 3 rows, read left to right, top to bottom. Each part is complete, fully inside the canvas, drawn once, and separated from its neighbours by generous empty space. The background is one solid flat pure green (#00FF00), perfectly uniform, with no cast shadows, so each part can be cut out cleanly.

Row 1 — the same rhesus macaque four times, full body, seen from slightly below, sitting as if on the top edge of a high wall with its hind legs and long tail hanging straight down. Only the monkey is drawn. Shaggy grey-brown fur, hairless pink face, pink palms. Its outstretched hand is always about halfway up the figure, at the left side.
1. Leaning forward, one arm stretched straight out to the left, that hand loosely closed as if holding something small; the other hand on its knee; mouth closed, mischievous eyes.
2. The same pose, but the outstretched hand now open with fingers spread and palm down, as if it has just let go; a sly grin.
3. Leaning back laughing hard, small teeth showing, both hands slapping its knees.
4. Bending forward and down over the edge, peering down toward the bottom of the image with curious wide eyes.
Row 2:
5. A short horizontal strip of carved red sandstone cornice seen from slightly below: a rounded front edge catching the light, one thin white marble inlay line, a row of small square brackets underneath. Wide, about 6:1.
6. The small perfume bottle from Image 1: clear glass, cork stopper, half full of pale amber oil, standing upright. Small.
7. A pair of sunglasses, front view, arms open, dark grey lenses, thin black frame. Small.
8. One empty peanut shell, dull light brown with ridges. Very small.
Row 3 — the quokka's paws from Image 2, seen from his own eyes (first person): small paws with smooth caramel-brown fur and the cuffs of a light grey hoodie at the wrists.
9. Both paws held together, palms up and tilted toward the viewer, fingers pointing up and away, forming a cup ready to catch.
10. The same two paws closed together, fingers overlapping, gently wrapped around a small hidden object.

No text, no numbers, no labels, no frames, no watermark.
```

### ③ 鳩の役（階段井戸）

```text
Image 1 is the style reference. Image 2 is the quokka hero; only his paw appears here.

Create a sprite sheet of separate parts for a browser mini-game. Landscape 3:2.

Style: match Image 1 exactly — a hand-painted game illustration with thin warm dark-brown outlines, soft painterly shading and gentle highlights, light coming from the upper left.

Layout: 6 separate parts in two rows, read left to right, top to bottom. Each part is complete, fully inside the canvas, drawn once, and separated from its neighbours by generous empty space. The background is one solid flat pure magenta (#FF00FF), perfectly uniform, with no cast shadows, so each part can be cut out cleanly.

Row 1:
1. A white cotton dupatta stretched wide as if held by its two top corners, front view: soft vertical folds, the bottom hem rippling, a row of small white tassels along the bottom edge. Wide landscape shape, about 2.3:1. Large.
2. The same white dupatta folded into a thick soft bundle about the width of two hands, a few tassels hanging down. Small.
3. One paw of the quokka from Image 2, seen from behind (the player's own view): caramel-brown fur, the cuff of a light grey hoodie at the wrist, clenched into a small firm fist as if gripping the corner of a cloth. Small.
Row 2:
4. A rock pigeon in flight, side view, facing right, both wings raised high above its back: blue-grey plumage, two black bars on each wing. Small.
5. The same pigeon, same side view facing right, both wings swept down below its body. Small.
6. A thin boy about ten years old, full body, side view, running downhill to the right: teal T-shirt, dark grey shorts, red cap, bare feet, arms swinging, laughing with his mouth open. Medium.

No text, no numbers, no labels, no frames, no watermark.
```

### ④ ローティーとゴルガッパ

```text
Image 1 is the style reference. Image 2 is Harbans, an older Sikh cook; only his right hand appears here.

Create a sprite sheet of separate parts for a browser mini-game. Landscape 3:2.

Style: match Image 1 exactly — a hand-painted game illustration with thin warm dark-brown outlines, soft painterly shading and gentle highlights, light coming from the upper left.

Layout: 10 separate parts in a grid of 4 columns and 3 rows, read left to right, top to bottom. Each part is complete, fully inside the canvas, drawn once, and separated from its neighbours by generous empty space. The background is one solid flat pure magenta (#FF00FF), perfectly uniform, with no cast shadows, so each part can be cut out cleanly.

Row 1 — seen from directly above:
1. A round wooden board for rolling roti: honey-coloured fine grain, a slightly darker rim, a light dusting of flour. A perfect circle. Large.
2. A round flat black iron griddle (tava) with a low rim. A perfect circle. Medium.
3. A long slim rolling pin lying horizontally: smooth pale wood, thin handles at both ends. Very long and thin, about 15:1.
Row 2 — seen from directly above:
4. Harbans's broad brown right hand from Image 2, lying flat, fingers together and pointing to the left, thumb tucked underneath; his rolled-up white kurta sleeve, dusted with flour, extends to the right; a thin steel bangle at the wrist. Horizontal.
5. The same hand and sleeve, same direction, fingertips pinched together, a few specks of white flour falling from them. Horizontal.
6. A square swatch of rolled-out roti dough filling the square edge to edge: pale wheat colour, matte, shallow dimples, tiny air bubbles, a light dusting of flour, evenly lit.
Row 3:
7. A small bowl made of dried green sal leaves stitched together with thin twigs, seen from slightly above, empty. About twice as wide as it is tall.
8. One golgappa seen from slightly above: a golden-brown, crisp, hollow puffed ball the size of a ping-pong ball, with a hole on top showing spiced potato, chickpeas and bright green mint water. Small.
9. A street vendor's lean brown right hand reaching down from above, back of the hand toward the viewer, holding one golgappa between thumb and fingertips; a thin black thread around the wrist. Small.
10. The same hand reaching down from above, open, fingers spread, empty. Small.

No text, no numbers, no labels, no frames, no watermark.
```

### ⑤ ジャイプール（かくれんぼ・手のひらの模様・花婿の行列）

```text
Image 1 is the style reference. Image 2 is the quokka hero; only his paw appears here.

Create a sprite sheet of separate parts for a browser mini-game. Landscape 3:2.

Style: match Image 1 exactly — a hand-painted game illustration with thin warm dark-brown outlines, soft painterly shading and gentle highlights, light coming from the upper left. People are drawn in the same style.

Layout: 7 separate parts in two rows, read left to right, top to bottom. Each part is complete, fully inside the canvas, drawn once, and separated from its neighbours by generous empty space. The background is one solid flat pure green (#00FF00), perfectly uniform, with no floor and no cast shadows, so each part can be cut out cleanly.

Row 1:
1. One leaf of an old palace double door, front view, a plain tall rectangle about 1:2.5: dark teak planks, rows of round grey iron studs, an iron ring handle near the left edge at mid-height. Large.
2. Four fingertips of a young woman's hand with light skin, stacked vertically, curled as if gripping the edge of a door from behind, fingertips pointing to the right. Only the fingers are drawn. Small.
3. A faded salmon-pink cotton curtain gathered on a thin rod, hanging and softly rippling, front view. Tall.
4. A small hand-held oil lantern: a ring handle on top, silver-grey metal cap and base, a glass chimney with a small white flame inside. Small.
Row 2:
5. A wedding-band drummer, full body, front view: a thin middle-aged man with a thick black moustache, a bright red band jacket with white braid across the chest, white trousers, a red-and-white peaked cap, black shoes. A large round drum hangs in front of his body with its white drumhead facing the viewer and a red rim. He swings a short wooden stick down onto the drumhead, mouth open, calling out.
6. The same drummer, same view, stick raised high above his head, waiting, chin up, smiling.
7. One paw of the quokka from Image 2, raised high, palm facing the viewer, fingers spread, caramel-brown fur, the light grey hoodie sleeve slipping down the forearm. Tall and narrow.

No text, no numbers, no labels, no frames, no watermark.
```

### 日傘探し（⑥〜⑨）の部品の決め方

- 見え方：コードは通りを真上から描く（傘は8本の骨の丸、人は頭と肩）。部品も真上から頼み、絵の上の向きを「店（向かいの歩道）の側」にそろえた。手前の歩道の客は、コードが上下を返して使う。
- 古い日傘は3つ（ガウラの野菜の店・チャイの屋台・花輪の店）。ゲームは「野菜を並べた、古い日傘」を探させるので、3つは同じ古さの似た傘にし、違いは繕いの場所だけにした。見分けの決め手は屋台の品（⑦）。新しい日傘（もう一つの野菜の店）は、古い傘と同じ色の新品にした。
- 色：デザインの決まり（クリーム・セピアを使わない）に合わせ、古い日傘と新しい日傘の布は「灰色がかった薄茶」と書いた（ガウラの立ち絵の閉じた日傘に合わせる）。生成りがかって届いたら、③の布と同じく灰色に寄せる。
- 客の服の色は、名前（読み上げ）に色を使っていないので、背景の緑と紛れないように選び直した（手を振る客を緑から空色に、聞く客を青から えんじに）。紺・藍は使わない。
- 子どもの服も同じ。赤いボールの子は緑から灰色にした。トマトの子は、受け取る前（空の手）と後（トマトを持つ）の2枚にした（コードは受け取った時に持つ物を出す）。
- 客の「腕を上げる」3人（揉める・喜ぶ・伸びをする）と手を振る1人は、腕を下ろした絵と上げた絵を同じ大きさ・同じ頭の位置で頼んだ（コードが言い争いの間だけ入れ替える）。

### ⑥ 日傘探し：傘

```text
Image 1 is the style reference. Image 2 is Gaura, an old vegetable seller; the closed parasol she holds is the old parasol to draw open here.

Create a sprite sheet of separate parts for a browser mini-game. Landscape 3:2.

Style: match Image 1 exactly — a hand-painted game illustration with thin warm dark-brown outlines, soft painterly shading and gentle highlights, light coming from the upper left.

View: every part is an open umbrella seen from directly above, as if looking straight down from a high palace window onto a busy street. Each canopy is the same size: a round eight-panel canopy, the panel edges dipping slightly between the eight ribs, the ribs running from the centre tip to the rim, a small knob at the centre. Only the canopy is drawn; no pole, no person, no ground.

Layout: 13 separate parts in a grid of 5 columns and 3 rows (the last row has three), read left to right, top to bottom. Each part is complete, fully inside the canvas, drawn once, and separated from its neighbours by generous empty space. The background is one solid flat pure magenta (#FF00FF), perfectly uniform, with no cast shadows, so each part can be cut out cleanly.

Row 1:
1. A juice seller's umbrella: panels alternating bright red and white, new and clean.
2. An old parasol: faded, dusty greyish light-brown cloth with sun-bleached streaks, one panel replaced by a slightly paler piece of cloth on the left side.
3. A fruit cart's umbrella: plain bright cobalt blue.
4. A bangle shop's umbrella: plain sunflower yellow.
5. A spice shop's umbrella: plain rust brown.
Row 2:
6. A vegetable shop's umbrella: plain leaf green.
7. Gaura's old parasol from Image 2, open: the same faded, dusty greyish light-brown cloth as item 2, sun-bleached streaks, a darker brown square patch sewn on the panel nearest the bottom of the image with visible white stitches, and one bent rib.
8. A garland shop's umbrella: plain marigold orange.
9. Another old parasol of the same faded greyish light-brown cloth, its rim frayed and torn on the upper side, a small hole near the top.
10. A brand-new parasol of the same greyish light-brown cotton as the old ones, but crisp, clean and evenly coloured, the ribs perfectly straight.
Row 3:
11. A plain black umbrella with a slight sheen.
12. A pink umbrella printed with small white five-petal flowers.
13. A plain white umbrella.

No text, no numbers, no labels, no frames, no watermark.
```

### ⑦ 日傘探し：屋台と売り手

```text
Image 1 is the style reference. Image 2 is Gaura, an old vegetable seller in a red sari with grey hair.

Create a sprite sheet of separate parts for a browser mini-game. Landscape 3:2.

Style: match Image 1 exactly — a hand-painted game illustration with thin warm dark-brown outlines, soft painterly shading and gentle highlights, light coming from the upper left.

View: every part is seen from directly above, as if looking straight down from a high palace window onto a street market.

Layout: 12 separate parts in a grid of 4 columns and 3 rows, read left to right, top to bottom. Each part is complete, fully inside the canvas, drawn once, and separated from its neighbours by generous empty space. The background is one solid flat pure magenta (#FF00FF), perfectly uniform, with no cast shadows, so each part can be cut out cleanly.

Rows 1 and 2 — eight street stalls, each a flat rectangle of cloth or a cart bed laid on the pavement, about 2.3 times as wide as it is tall, all the same size, with goods in two heaps, one on the left half and one on the right half:
1. Juice stall: a green cloth; a bundle of long sugarcane stalks on the left, a round iron hand-crank juicer wheel on the right.
2. Chai stall: a brown cloth; a small black stove with a steel kettle on the left, rows of small glass chai cups on the right.
3. Fruit cart: a wooden cart bed; bunches of yellow bananas on the left, red pomegranates and oranges on the right.
4. Bangle shop: a purple velvet cloth; stacks of shiny glass bangles in red, blue and yellow.
5. Spice shop: open jute sacks rolled down at the top, filled with turmeric yellow, chilli red, dark brown and orange ground spices.
6. Vegetable shop: a brown cloth; cauliflowers with green leaves on the left, purple aubergines and red onions on the right.
7. Gaura's vegetable stall: a faded blue cloth; white radishes with green tops on the left, a heap of red tomatoes and green okra on the right.
8. Garland shop: a dark red cloth; coiled marigold garlands in orange and yellow.
Row 3:
9. Gaura from Image 2, seen from directly above, sitting cross-legged: the end of her red sari drawn over her grey hair, her shoulders and knees in the red sari, both hands resting on her knees. Compact and round.
10. Gaura's thin brown forearm and hand from directly above, reaching straight up toward the top of the image, holding one red tomato out between her fingers; a thin gold bangle at the wrist and the red sari's edge at the bottom. Tall and narrow.
11. A middle-aged male vendor seen from directly above, sitting cross-legged: black hair, a white kurta, hands on his knees. Compact and round.
12. A female vendor seen from directly above, sitting cross-legged: black hair in a bun, a green sari, hands in her lap. Compact and round.

No text, no numbers, no labels, no frames, no watermark.
```

### ⑧ 日傘探し：客

```text
Image 1 is the style reference.

Create a sprite sheet of separate parts for a browser mini-game. Landscape 3:2.

Style: match Image 1 exactly — a hand-painted game illustration with thin warm dark-brown outlines, soft painterly shading and gentle highlights, light coming from the upper left. People are drawn in the same style.

View: every part is one adult shopper seen from directly above, as if looking straight down from a high palace window: the top of the head, the shoulders, and the arms. Each shopper faces the top of the image, where the stall they are buying from would be. All shoppers are the same size, with the head at the centre of the part.

Layout: 11 separate parts in a grid of 4 columns and 3 rows, read left to right, top to bottom. Each part is complete, fully inside the canvas, drawn once, and separated from its neighbours by generous empty space. Parts 1 and 2, 3 and 4, 5 and 6, 7 and 8 are pairs: the same person, drawn at exactly the same size with the head in exactly the same place, only the arms changing. The background is one solid flat pure green (#00FF00), perfectly uniform, with no cast shadows, so each part can be cut out cleanly.

Row 1:
1. A man in a mustard-yellow kurta, black hair, arms down at his sides.
2. The same man arguing over a price: both arms thrown up and forward toward the top of the image, hands wide open.
3. A woman in an orange sari, black hair in a bun, arms down at her sides.
4. The same woman, delighted: both arms raised up and forward toward the top of the image.
Row 2:
5. A man in a purple shirt, black hair, arms down at his sides.
6. The same man stretching: both arms straight up and close together above his head, toward the top of the image.
7. A man in a sky-blue shirt, grey hair, arms down at his sides.
8. The same man waving: only his right arm raised up and forward, the hand open.
Row 3:
9. A woman in a maroon sari, black hair in a braid, her right arm held out toward the top of the image with three fingers raised, asking a price.
10. A young woman in a pink kurta, black hair loose, laughing with her head tipped back and one hand at her mouth.
11. A woman in a white sari carrying a round woven basket full of green vegetables on her head, both hands steadying it.

No text, no numbers, no labels, no frames, no watermark.
```

### ⑨ 日傘探し：子どもと窓

```text
Image 1 is the style reference.

Create a sprite sheet of separate parts for a browser mini-game. Landscape 3:2.

Style: match Image 1 exactly — a hand-painted game illustration with thin warm dark-brown outlines, soft painterly shading and gentle highlights, light coming from the upper left. People are drawn in the same style.

Layout: 9 separate parts in a grid of 4 columns and 3 rows (the last row has one), read left to right, top to bottom. Each part is complete, fully inside the canvas, drawn once, and separated from its neighbours by generous empty space. The background is one solid flat pure green (#00FF00), perfectly uniform, with no cast shadows, so each part can be cut out cleanly.

Parts 1 to 6 — village children walking along a street, each seen from directly above, as if looking straight down from a high palace window: the top of the head with black hair, the shoulders, and both arms held out in front toward the top of the image. All children are the same size, with the head at the centre of the part.
1. A girl in a yellow T-shirt, both hands cupped and empty, held out as if about to receive something.
2. The same girl, same size and position, now holding one red tomato with a green crown in both hands.
3. A boy in a light-blue T-shirt holding a small yellow diamond kite with a short tail.
4. A girl in a pink T-shirt holding a blue rubber ball with one white stripe.
5. A boy in a grey T-shirt holding a red rubber ball with one white stripe.
6. A girl in a purple T-shirt holding one red flower with a yellow centre on a green stem.
Parts 7 to 9 — the palace window seen from inside, front view:
7. A square swatch of carved pink sandstone lattice (jali) filling the square edge to edge: a regular honeycomb of small pierced hexagonal holes in rows, warm daylight glowing pale through every hole, the stone dusty pink with soft carved edges, evenly lit so it can be repeated as a tile.
8. The top of a small window: a wide strip of the same pink sandstone whose lower edge is cut into a cusped arch — a row of eight small rounded lobes running from the left end, up through the middle, and down to the right end. The opening under the arch is left as background. Very wide, about 6:1.
9. A window sill: a plain horizontal slab of the same pink sandstone, its front edge rounded and worn smooth by hands. Very wide and thin, about 10:1.

No text, no numbers, no labels, no frames, no watermark.
```
