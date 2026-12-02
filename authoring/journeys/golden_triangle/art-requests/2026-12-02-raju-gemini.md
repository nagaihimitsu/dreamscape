# インド編 ラージューの姿4枚（Gemini）

2026-12-02 のユーザーの依頼「ラージューとカムラの絵のプロンプトを書いて」で、道具は Gemini、範囲はラージューの4枚と決めた（ユーザーの判断。カムラの絵は今回は頼まない）。[2026-11-16.md](2026-11-16.md) の 1・2・5・6（背を向ける・振り返る・胸を張る・目が泳ぐ）を、Gemini に貼るプロンプトに書き直したもの。2026-11-16.md の描く内容（服・地図・向き・背の高さ）はそのまま引き継いだ。

書き方は image-generation のスキルに合わせた。文で書き、添える絵には番号と役目を付けた。1枚に1人だけを描かせ、透明な背景は頼まずに無地の背景（あとで抜く）にした。描かないものは最後にまとめた。背景はマゼンタにした。今の絵の深緑の T シャツが、緑の背景だと抜けてしまうため。

## 添える絵と描く順

| 順 | 絵 | Image 1 | Image 2 |
| --- | --- | --- | --- |
| ① | 背を向けて歩き出す（`gt_raju_back`） | 今の立ち絵 `content/journeys/golden_triangle/public/assets/characters/gt_raju/neutral.webp` | （なし） |
| ② | 肩越しに振り返る（`gt_raju_peek`） | 同上 | ①で届いた絵 |
| ③ | 胸を張って自慢する（`gt_raju_boast`） | 同上 | （なし） |
| ④ | 目が泳ぐ（`gt_raju_wobble`） | 同上 | （なし） |

- ②は①と入れ替えて見せる絵なので、①が決まってから、①の絵を Image 2 に添えて作る（腰から下を①と同じにする）。
- 今の立ち絵の地図には英字（MARKET・TEMPLE など）があるが、新しい絵では字を描かせない（字は崩れやすいため。2026-11-16.md も「地図の字も描かない」）。

## プロンプト

### ① 背を向けて歩き出す

```text
Image 1 is Raju, a 10-year-old boy who sells hand-drawn treasure maps at a fort gate in Jaipur. Draw this same boy again, in the same art style, with the same clothes and the same height.

Style: match Image 1 exactly — a hand-drawn comic illustration with confident dark ink outlines, light ink hatching in the shadows, muted earthy colours and soft daylight shading.

The moment: a customer has haggled his price down, so he sulks and pretends to leave — "Fine. I'll find another customer." He doesn't really mean it, and his walk is a little theatrical.

Pose: full body, seen from behind at eye level. He walks away into the distance towards the upper left of the picture, his body turned slightly to the left so a little of his right side and right arm show on the right of the picture. Mid-stride with long, exaggerated steps: one foot forward, the heel of the back foot lifted. Shoulders squared, chin raised. His folded paper map is tucked under his arm on the right side of the picture, its edges peeking out in front of and behind the arm. His other arm swings loosely at his side with a relaxed fist. His face is turned away; only the outline of his ear and cheek shows, and the end of the yellow pencil behind his ear pokes out through his hair.

Him: messy, springy black curls, sun-tanned brown skin, a yellow pencil with a pink eraser tucked behind his ear. An oversized, slightly faded dark-green short-sleeved T-shirt with a long hem, dusty khaki shorts with rolled cuffs, dark-brown leather strap sandals. The map is a torn notebook page — white with pale-blue ruled lines and ragged edges — folded in four, with a few pencil lines and the corner of a red-pen X showing on the outside.

Canvas: portrait 2:3. One single boy alone in the frame, centred, the same size as in Image 1: the top of his hair just below the top edge and the soles of his sandals touching the bottom edge. The background is one solid flat pure magenta (#FF00FF), perfectly uniform, with no ground and no cast shadow, so he can be cut out cleanly.

No other people, no scenery, no text or letters anywhere (also none on the map), no watermark.
```

### ② 肩越しに振り返る

```text
Image 1 is Raju, a 10-year-old boy who sells hand-drawn treasure maps at a fort gate in Jaipur. Image 2 is the same boy walking away from us. Draw the next moment of Image 2, in the same art style.

The moment: he sulked and walked off, but he wants to know whether the two travellers will follow him, so he glances back over his shoulder. The bluff is already half seen through. His face still sulks; only his eyes are hopeful.

Keep exactly as in Image 2: the canvas size, his position and height, his legs, feet and everything from the waist down, the direction he walks, the map under his arm and his clothes. His steps have nearly stopped: the toes of his back foot stay on the ground.

Change only his shoulders and head: he twists his upper body and looks back over the shoulder on the right side of the picture, towards us. About three quarters of his face shows — his right cheek, his right eye, the tip of his nose and the corner of his mouth, with the other eye half hidden behind his nose. His hand on the right side of the picture lightly presses the map against his side; the other arm hangs at his side.

His face: lips pushed out in a pout, one eyebrow a little raised, a sidelong glance straight at us, cheeks slightly puffed. Not angry — curious. Brown eyes and faint freckles on both cheeks as in Image 1, the yellow pencil with a pink eraser behind his ear.

Style: match Image 1 and Image 2 exactly — a hand-drawn comic illustration with confident dark ink outlines, light ink hatching in the shadows, muted earthy colours and soft daylight shading.

Canvas: portrait 2:3. One single boy alone in the frame: the top of his hair just below the top edge and the soles of his sandals touching the bottom edge, as in Image 2. The background is one solid flat pure magenta (#FF00FF), perfectly uniform, with no ground and no cast shadow.

No other people, no scenery, no sweat drops or comic symbols, no text or letters anywhere (also none on the map), no watermark.
```

### ③ 胸を張って自慢する

```text
Image 1 is Raju, a 10-year-old boy who sells hand-drawn treasure maps at a fort gate in Jaipur. Draw this same boy again, in the same art style, with the same clothes and the same height, in a new pose.

Style: match Image 1 exactly — a hand-drawn comic illustration with confident dark ink outlines, light ink hatching in the shadows, muted earthy colours and soft daylight shading.

The moment: "All hand-drawn! It's a real treasure map!" He puffs out his chest and refuses to drop his price even one rupee.

Pose: full body, front view at eye level, facing us. Feet planted shoulder-width apart, chin up, chest out, leaning back a little. His hand on the left side of the picture holds the opened map high beside his head, its drawn side facing us; the map sits in the upper left of the picture, clear of his face. His other hand rests on his hip.

His face: eyes half closed and a smug, lopsided grin with the corners of his mouth turned up, nostrils slightly flared. Brown eyes and faint freckles on both cheeks as in Image 1.

Him: messy, springy black curls, sun-tanned brown skin, a yellow pencil with a pink eraser tucked behind his ear. An oversized, slightly faded dark-green short-sleeved T-shirt with a long hem, dusty khaki shorts with rolled cuffs, dark-brown leather strap sandals. The map is a torn notebook page — white with pale-blue ruled lines and ragged edges — with winding pencil roads, a few tiny pencil sketches of domed buildings and a big red-pen X in the upper right; pictures only, no words.

Canvas: portrait 2:3. One single boy alone in the frame, centred, the same size as in Image 1: the top of his hair just below the top edge and the soles of his sandals touching the bottom edge. The background is one solid flat pure magenta (#FF00FF), perfectly uniform, with no ground and no cast shadow.

No other people, no scenery, no sweat drops or comic symbols, no text or letters anywhere (also none on the map), no watermark.
```

### ④ 目が泳ぐ

```text
Image 1 is Raju, a 10-year-old boy who sells hand-drawn treasure maps at a fort gate in Jaipur. Draw this same boy again, in the same art style, with the same clothes and the same height, in a new pose.

Style: match Image 1 exactly — a hand-drawn comic illustration with confident dark ink outlines, light ink hatching in the shadows, muted earthy colours and soft daylight shading.

The moment: a traveller stares at him in silence and his confidence wobbles. He is wondering whether to lower his price, and he fidgets with the map.

Pose: full body, front view at eye level. His weight is on one leg while the toes of the other foot scuff the ground. His shoulders droop a little and his upper body leans back slightly. He holds the map low in front of his chest with both hands, the back of the page towards us, and the fingers of his hand on the left side of the picture curl one corner of the page into a little roll.

His face: his eyes slide away to the right side of the picture, the pupils at the corners of his eyes; his mouth is pressed into a wavy line and his eyebrows dip a little. Brown eyes and faint freckles on both cheeks as in Image 1.

Him: messy, springy black curls, sun-tanned brown skin, a yellow pencil with a pink eraser tucked behind his ear. An oversized, slightly faded dark-green short-sleeved T-shirt with a long hem, dusty khaki shorts with rolled cuffs, dark-brown leather strap sandals. The map is a torn notebook page — white with pale-blue ruled lines and ragged edges — seen from the back, with the pencil lines and the red X showing faintly through the paper.

Canvas: portrait 2:3. One single boy alone in the frame, centred, the same size as in Image 1: the top of his hair just below the top edge and the soles of his sandals touching the bottom edge. The background is one solid flat pure magenta (#FF00FF), perfectly uniform, with no ground and no cast shadow.

No other people, no scenery, no sweat drops or comic symbols, no text or letters anywhere (also none on the map), no watermark.
```

## 届いたら

1. 元の絵を `authoring/journeys/golden_triangle/characters/gt_raju/<back|peek|boast|wobble>.png` に置く（背景を抜いた 1024×1536 の透明な PNG にする。抜き方は `minigame-parts/cut_sheet.py <絵> <出力のフォルダ> magenta`。いちばん大きい部品が本人。鉛筆や地図の端が別の部品に分かれていないかを `preview.png` で見る）。頭のてっぺんが上から約2%、足の裏が下の端になるように、今の立ち絵と同じ背の高さにそろえる。
2. WebP にし、`content/journeys/golden_triangle/public/assets/minigames/gt_raju_<back|peek|boast|wobble>.webp` に置き、`presentation/own-artwork.json` に載せる。
3. ミニゲーム「地図の値段」（`gt_jaipur_jaigarh_fort.ink` の `# minigame: raju_haggle` の行）につなぐ。
   - ③・④はコードを変えずに入れられる：今の気分の枠 `raju_glad`（胸を張る・戻ってくる様子で出る）に③、`raju_unsure`（目が泳ぐなど迷う様子で出る）に④を入れ、行に `art.raju_glad gt_raju_boast art.raju_unsure gt_raju_wobble` を足す（`src/minigames/raju_haggle/Skin.tsx` の `moodOf`）。`raju_sulky`（すねる）の枠は空いたままで、すねる間は今の立ち絵が出る。
   - ①・②はコードの作業が要る：様子ごとの枠 `raju_back`（様子 `turn` と、へそを曲げて去るとき）・`raju_peek`（様子 `peek`）を `definition.ts` の `artSlots` に足す。`Skin.tsx` は、様子の絵があればそれ、なければ気分の絵、どちらもなければ立ち絵の順に出す。様子の絵には `skin.css` の左右の反転（`[data-look="turn"]`・`[data-look="peek"]` の `scale(-…)`）をかけない（絵が初めから絵の左の奥へ歩く向きのため）。
4. デートの場面（`gt_jaipur_date_jaigarh_fort`）で背を向ける行にも①を出したいときは、2026-11-16 の記録（[README](README.md) の「2026-11-16.md」）の「コードを変えずに出す道」（別名の人物で絵を替える）を使う。
