# インド編 絵のない登場人物の立ち絵（9枚・ChatGPT）

2026-12-02 のユーザーの判断「ChatGPT でやります」で、Krea 2 向けに書いた9人のプロンプトを ChatGPT 向けに書き直し、同じ日の「スキルを使って書き直して」で image-generation のスキルに沿って組み直した。人物の見た目・持ち物・表情は前の版と同じ。

スキルに沿って変えた所：

- 1つの長い文から、見出しを付けた短い段（Reference images・Style・Character・Pose and expression・Framing and lighting・Constraints）に分けた。
- 添える絵に番号と役目を1枚ずつ書いた（Image 1 が主な見本、Image 2 が2つ目の見本。まねるのは画風と枠の中での大きさだけ）。
- 画風を、見本の立ち絵を見て具体的な言葉にした（半写実のアニメ寄りの絵・細い焦げ茶の線と布のしわの軽い線影・粒の残る柔らかい塗り・落ち着いた土の色・年相応のしわ）。
- 見たい形を肯定で書いた（「床・地面の影なし」→「切り抜いた人物の絵で、足の下まで白一色」、入国審査官の「記章なし」→「無地の肩と胸ポケット」、女の子の靴とかばん→「無地」）。字・ロゴ・透かし・記章の禁止だけを最後の Constraints にまとめた。

## 頼み方

- 1人ごとに新しいチャットで頼む（前の人物の顔や服が移らないように）。下の枠の英文をそのまま貼り、添える絵2枚を一緒に送る。縦長（2:3）を選べるときは選ぶ。
- 添える絵は、今の立ち絵の元の PNG（1024×1536・透明）。画風と、枠の中での大きさ・置き方の見本にする。

| 人物 | Image 1 | Image 2 |
| --- | --- | --- |
| 男の人（ゴーヴィンド・ラフィーク・スンダル・入国審査官） | `authoring/journeys/golden_triangle/characters/gt_harbans/neutral.png` | `authoring/journeys/golden_triangle/characters/gt_kamla/neutral.png` |
| 女の人（スミトラー・ルクサーナ・パドマ・ヴィノードの母） | `authoring/journeys/golden_triangle/characters/gt_kamla/neutral.png` | `authoring/journeys/golden_triangle/characters/gt_harbans/neutral.png` |
| 隣の列の女の子 | `authoring/journeys/golden_triangle/characters/gt_sonia/neutral.png` | `authoring/journeys/golden_triangle/characters/gt_kamla/neutral.png` |

- 大きさは縦長 1024×1536（2:3）。背景は白一色で頼み、こちらで抜く（透明を頼むと市松模様が描かれることがある）。
- ファイル名は各項目の見出しの ID（例 `gt_govind_neutral.png`）。
- 直すとき：ほぼ良いなら、同じチャットで1か所だけ直してもらう。変えない物を毎回すべて書く（書かないと、頼んでいない所まで少しずつ変わる）。

  ```text
  Change: [one specific change, e.g. "the waistcoat colour from dark brown to dark green"].
  Keep unchanged: face, hair, body, clothes, props, pose, expression, art style, line work, colours, framing, the figure's size in the frame and the plain white background.
  ```

- 頼み直すとき：顔・画風・構図・人物が違うとき、または3回直しても近づかないときは、直さずに新しいチャットで頼み直す。

## 届いたら

背景を抜いて透明にし、1024×1536 の PNG にする（頭のてっぺんは上の端の少し下、足の裏は下の端。今の立ち絵とそろえる）。置き方・登録は [art-requests の README](README.md) の「絵のない人物の立ち絵：9人」。

## gt_govind_neutral（ゴーヴィンド・布の卸問屋）

```text
Create one image.

Reference images
Image 1: a finished standing character portrait from my visual-novel game. It is the main style reference.
Image 2: another finished portrait from the same game, a second style reference.
Copy only their art style and how much of the frame the figure fills. The new character is a different person with his own face, body, clothes and props.

Style
A semi-realistic, anime-influenced character illustration that matches Images 1 and 2: fine dark brown ink outlines with light hatching in the fabric folds, soft painted shading with a gentle grain, a muted earthy palette, and realistic adult proportions and faces with natural skin texture and age lines.

Character
A cloth wholesaler: a lean Indian man in his early sixties. Short, neatly combed grey hair, a thick white moustache and deep lines across his forehead. He wears a plain off-white cotton kurta reaching his knees, a sleeveless dark brown waistcoat buttoned over it with a ballpoint pen clipped to its breast pocket, loose white pyjama trousers, a steel wristwatch on his left wrist and dark brown leather slip-on shoes.

Pose and expression
He stands upright, facing the viewer. His right hand presses a black mobile phone to his right ear, and a second black phone pokes out of the waistcoat's breast pocket. Under his left arm, against his side, he holds a thick ledger with a plain cover of faded red cloth. His eyes glance sideways at the viewer over the phone, one white eyebrow slightly raised, his mouth set in a flat, busy line.

Framing and lighting
Portrait 2:3, 1024x1536. Full body from head to toe, seen straight on at eye level, centred. The top of his head sits just below the top edge and the soles of his shoes rest on the bottom edge. Soft, even daylight from the front. He is a cut-out character sprite on a pure, uniform white background that stays white all the way under his feet.

Constraints
A single figure only. No text, letters or numbers anywhere, including on the ledger and the phones. No logos, no watermark, no border.
```

## gt_rafiq_neutral（ラフィーク・刺繍の職人）

```text
Create one image.

Reference images
Image 1: a finished standing character portrait from my visual-novel game. It is the main style reference.
Image 2: another finished portrait from the same game, a second style reference.
Copy only their art style and how much of the frame the figure fills. The new character is a different person with his own face, body, clothes and props.

Style
A semi-realistic, anime-influenced character illustration that matches Images 1 and 2: fine dark brown ink outlines with light hatching in the fabric folds, soft painted shading with a gentle grain, a muted earthy palette, and realistic adult proportions and faces with natural skin texture and age lines.

Character
An embroidery craftsman: a slim Indian man in his late forties. Short black hair greying at the temples, a short, neatly trimmed salt-and-pepper beard, and thin rectangular reading glasses resting low on his nose. He wears a plain pale grey cotton kurta with the sleeves rolled to the forearms, loose white pyjama trousers and simple brown leather sandals, with a yellow cloth measuring tape draped around his neck.

Pose and expression
He stands facing the viewer, holding up in both hands at chest height a small square of deep maroon velvet with a half-finished flower embroidered in raised gold and silver thread. Between the fingers of his right hand he pinches a fine needle trailing a gold thread. His head tilts slightly down toward the work while his eyes lift shyly to the viewer, his mouth closed in a small, awkward line.

Framing and lighting
Portrait 2:3, 1024x1536. Full body from head to toe, seen straight on at eye level, centred. The top of his head sits just below the top edge and the soles of his sandals rest on the bottom edge. Soft, even daylight from the front. He is a cut-out character sprite on a pure, uniform white background that stays white all the way under his feet.

Constraints
A single figure only. No text, letters or numbers anywhere, including on the measuring tape. No logos, no watermark, no border.
```

## gt_sumitra_neutral（スミトラー・木版の染め手）

```text
Create one image.

Reference images
Image 1: a finished standing character portrait from my visual-novel game. It is the main style reference.
Image 2: another finished portrait from the same game, a second style reference.
Copy only their art style and how much of the frame the figure fills. The new character is a different person with her own face, body, clothes and props.

Style
A semi-realistic, anime-influenced character illustration that matches Images 1 and 2: fine dark brown ink outlines with light hatching in the fabric folds, soft painted shading with a gentle grain, a muted earthy palette, and realistic adult proportions and faces with natural skin texture and age lines.

Character
A block printer: a sturdy Indian woman in her late forties. Her black hair is parted in the middle and pulled into a low bun; she has a small red bindi and a small silver nose stud. She wears a white cotton saree hand-block-printed with neat rows of tiny red flowers and a thin red border, its end draped loosely over the back of her head, a short-sleeved red cotton blouse, several thin red and white glass bangles on each wrist and flat brown leather sandals.

Pose and expression
She stands facing the viewer, holding out on her right palm at waist height a carved teak printing block about the size of her hand, with a round wooden knob on top and a small carved flower on its face. Her left hand hangs relaxed at her side. The fingertips of both hands are stained deep indigo blue right up to the edges of the nails. She looks straight at the viewer with calm, level eyes, chin slightly raised, mouth firmly closed.

Framing and lighting
Portrait 2:3, 1024x1536. Full body from head to toe, seen straight on at eye level, centred. The top of her head sits just below the top edge and the soles of her sandals rest on the bottom edge. Soft, even daylight from the front. She is a cut-out character sprite on a pure, uniform white background that stays white all the way under her feet.

Constraints
A single figure only. No text, letters or numbers anywhere. No logos, no watermark, no border.
```

## gt_rukhsana_neutral（ルクサーナ・観光ガイド）

```text
Create one image.

Reference images
Image 1: a finished standing character portrait from my visual-novel game. It is the main style reference.
Image 2: another finished portrait from the same game, a second style reference.
Copy only their art style and how much of the frame the figure fills. The new character is a different person with her own face, body, clothes and props.

Style
A semi-realistic, anime-influenced character illustration that matches Images 1 and 2: fine dark brown ink outlines with light hatching in the fabric folds, soft painted shading with a gentle grain, a muted earthy palette, and realistic adult proportions and faces with natural skin texture and age lines.

Character
A tour guide: a slim Indian woman in her mid-thirties. Her glossy black hair is pulled back into a neat low bun; she wears small gold stud earrings and thin gold bangles. She wears a deep indigo-blue cotton saree with a narrow cream border, a matching indigo blouse with elbow-length sleeves, a cream wool shawl wrapped over her shoulders and fastened at the left shoulder with a small silver brooch, and flat black leather sandals. A navy blue lanyard around her neck holds a laminated guide card: a plain white card with a small portrait photo and a round blue stamp.

Pose and expression
She stands facing the viewer, holding the guide card up with her right hand. Her left hand is raised open at her side in a talking gesture. Her eyebrows are lifted and her lips parted mid-sentence in a bright, lively smile, as if she is about to start explaining.

Framing and lighting
Portrait 2:3, 1024x1536. Full body from head to toe, seen straight on at eye level, centred. The top of her head sits just below the top edge and the soles of her sandals rest on the bottom edge. Soft, even daylight from the front. She is a cut-out character sprite on a pure, uniform white background that stays white all the way under her feet.

Constraints
A single figure only. No text, letters or numbers anywhere, including on the guide card. No logos, no watermark, no border.
```

## gt_padma_neutral（パドマ・チェンナイの妻）

```text
Create one image.

Reference images
Image 1: a finished standing character portrait from my visual-novel game. It is the main style reference.
Image 2: another finished portrait from the same game, a second style reference.
Copy only their art style and how much of the frame the figure fills. The new character is a different person with her own face, body, clothes and props.

Style
A semi-realistic, anime-influenced character illustration that matches Images 1 and 2: fine dark brown ink outlines with light hatching in the fabric folds, soft painted shading with a gentle grain, a muted earthy palette, and realistic adult proportions and faces with natural skin texture and age lines.

Character
A plump South Indian woman in her mid-sixties. Her silver-white hair is parted in the middle and tied in a low bun wrapped with a string of white jasmine flowers. She has a round red kumkum dot on her forehead, a small diamond nose stud and gold jhumka earrings. She wears a mustard-yellow Kanchipuram silk saree with a wide deep maroon border woven with gold, a matching maroon blouse with elbow-length sleeves, several gold bangles on each wrist and plain, worn dark brown flat sandals.

Pose and expression
She stands facing the viewer, leaning slightly forward with both hands clasped in front of her waist and her head tilted a little to one side. Her eyes are crinkled and her mouth open in a warm, teasing laugh, as if telling an old family story for the hundredth time.

Framing and lighting
Portrait 2:3, 1024x1536. Full body from head to toe, seen straight on at eye level, centred. The top of her head sits just below the top edge and the soles of her sandals rest on the bottom edge. Soft, even daylight from the front. She is a cut-out character sprite on a pure, uniform white background that stays white all the way under her feet.

Constraints
A single figure only. No text, letters or numbers anywhere. No logos, no watermark, no border.
```

## gt_sundar_neutral（スンダル・チェンナイの夫）

```text
Create one image.

Reference images
Image 1: a finished standing character portrait from my visual-novel game. It is the main style reference.
Image 2: another finished portrait from the same game, a second style reference.
Copy only their art style and how much of the frame the figure fills. The new character is a different person with his own face, body, clothes and props.

Style
A semi-realistic, anime-influenced character illustration that matches Images 1 and 2: fine dark brown ink outlines with light hatching in the fabric folds, soft painted shading with a gentle grain, a muted earthy palette, and realistic adult proportions and faces with natural skin texture and age lines.

Character
A slim South Indian man in his late sixties. Neatly combed silver-white hair, a thin white moustache and thin gold-rimmed glasses. He wears a crisp white half-sleeved cotton shirt tucked into an ankle-length white veshti wrapped at the waist, with a thin gold border along its edge, a gold wristwatch on his left wrist and brown leather chappals. A brown cotton shoulder bag hangs at his left hip.

Pose and expression
He stands upright facing the viewer, his right hand tucked behind his back and his left hand resting on the strap of the shoulder bag. His chin is lifted, one eyebrow raised and his lips pressed into a stubborn, dignified half-smile, as if insisting for the fortieth year that he was right.

Framing and lighting
Portrait 2:3, 1024x1536. Full body from head to toe, seen straight on at eye level, centred. The top of his head sits just below the top edge and the soles of his chappals rest on the bottom edge. Soft, even daylight from the front. He is a cut-out character sprite on a pure, uniform white background that stays white all the way under his feet.

Constraints
A single figure only. No text, letters or numbers anywhere. No logos, no watermark, no border.
```

## gt_vinod_mother_neutral（ヴィノードの母）

```text
Create one image.

Reference images
Image 1: a finished standing character portrait from my visual-novel game. It is the main style reference.
Image 2: another finished portrait from the same game, a second style reference.
Copy only their art style and how much of the frame the figure fills. The new character is a different person with her own face, body, clothes and props.

Style
A semi-realistic, anime-influenced character illustration that matches Images 1 and 2: fine dark brown ink outlines with light hatching in the fabric folds, soft painted shading with a gentle grain, a muted earthy palette, and realistic adult proportions and faces with natural skin texture and age lines.

Character
A village woman: a tiny, thin Indian woman in her late sixties. Her grey hair is in a low bun; she has a small red bindi and a thin gold nose ring. She wears a faded marigold-orange cotton saree printed with small dark green leaves, its end draped over her head, a short-sleeved dark green blouse, green and red glass bangles on both wrists and simple black rubber chappals.

Pose and expression
She stands facing the viewer, a little stooped. In her right hand she holds up a charm of exactly one small lemon and seven green chillies threaded on a black string; her left hand pinches the large needle still on the end of the string. Her eyes look the viewer up and down with a shrewd, amused gaze, the corners of her mouth curling into a knowing smile, deep laugh lines fanning out from her eyes.

Framing and lighting
Portrait 2:3, 1024x1536. Full body from head to toe, seen straight on at eye level, centred. She is small, yet drawn large enough to fill the frame from top to bottom. The top of her head sits just below the top edge and the soles of her chappals rest on the bottom edge. Soft, even daylight from the front. She is a cut-out character sprite on a pure, uniform white background that stays white all the way under her feet.

Constraints
A single figure only. No text, letters or numbers anywhere. No logos, no watermark, no border.
```

## gt_delhi_airport_girl_neutral（隣の列の女の子）

```text
Create one image.

Reference images
Image 1: a finished standing character portrait from my visual-novel game. It is the main style reference.
Image 2: another finished portrait from the same game, a second style reference.
Copy only their art style and how much of the frame the figure fills. The new character is a different person with her own face, body, clothes and props.

Style
A semi-realistic, anime-influenced character illustration that matches Images 1 and 2: fine dark brown ink outlines with light hatching in the fabric folds, soft painted shading with a gentle grain, a muted earthy palette, and natural ten-year-old proportions and a lively child's face with natural skin texture.

Character
A ten-year-old Indian girl. Her long black hair is in a single thick braid tied with a red ribbon, and she wears small gold stud earrings. She wears a knee-length sky-blue cotton kurta with small white flower prints, white leggings, plain white canvas sneakers and a small plain pink backpack on her back.

Pose and expression
She stands facing the viewer. Her right hand is raised beside her face in a classical Indian dance gesture: the tips of her thumb and ring finger touch, and her other three fingers are held straight up together, like a peacock's beak and crest. Her left hand holds a shoulder strap of the backpack. She looks up at the viewer with a proud, mischievous grin and raised eyebrows, as if asking a riddle.

Framing and lighting
Portrait 2:3, 1024x1536. Full body from head to toe, seen straight on at eye level, centred. The top of her head sits just below the top edge and the soles of her sneakers rest on the bottom edge. Soft, even daylight from the front. She is a cut-out character sprite on a pure, uniform white background that stays white all the way under her feet.

Constraints
A single figure only. No text, letters or numbers anywhere. The sneakers and backpack are plain, with no brand marks. No logos, no watermark, no border.
```

## gt_delhi_immigration_officer_neutral（入国審査官）

```text
Create one image.

Reference images
Image 1: a finished standing character portrait from my visual-novel game. It is the main style reference.
Image 2: another finished portrait from the same game, a second style reference.
Copy only their art style and how much of the frame the figure fills. The new character is a different person with his own face, body, clothes and props.

Style
A semi-realistic, anime-influenced character illustration that matches Images 1 and 2: fine dark brown ink outlines with light hatching in the fabric folds, soft painted shading with a gentle grain, a muted earthy palette, and realistic adult proportions and faces with natural skin texture and age lines.

Character
An immigration officer: an Indian man in his mid-forties with a solid build. Short, neatly side-parted black hair, a trimmed black moustache and thin black-rimmed rectangular glasses. He wears ordinary office clothes: a crisp, plain light blue long-sleeved shirt with plain shoulders and plain breast pockets, tucked into dark navy trousers with a black belt, a plain white ID card on a dark blue lanyard around his neck, and polished black leather shoes.

Pose and expression
He stands upright facing the viewer, holding an open passport in his left hand and a wooden-handled rubber stamp in his right. His face is calm and unreadable, eyebrows level and lips closed, his head tilted very slightly to one side.

Framing and lighting
Portrait 2:3, 1024x1536. Full body from head to toe, seen straight on at eye level, centred. The top of his head sits just below the top edge and the soles of his shoes rest on the bottom edge. Soft, even daylight from the front. He is a cut-out character sprite on a pure, uniform white background that stays white all the way under his feet.

Constraints
A single figure only. No text, letters or numbers anywhere, including on the passport, the ID card and the stamp. No badges, emblems or insignia. No logos, no watermark, no border.
```
