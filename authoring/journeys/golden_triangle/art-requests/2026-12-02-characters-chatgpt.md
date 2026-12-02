# インド編 立ち絵の手直し（2枚・ChatGPT）

絵のなかった9人の立ち絵は、Krea 2 の[プロンプト](2026-12-02-characters-krea2.txt)で作り、9人とも入れた（[README](README.md) の「絵のない人物の立ち絵：9人」）。そのうち、気になる所が残る2枚（隣の列の女の子・入国審査官）を ChatGPT で直すためのプロンプト。直すかは任意。

ほとんど合っている絵なので、image-generation のスキルの「ほぼ良いなら作り直さずに直す」に沿って、今の絵を添えて1か所だけ直してもらう。変えない物を毎回すべて書く（書かないと、頼んでいない所まで少しずつ変わる）。

## 頼み方

- 1枚ごとに新しいチャットで頼む。下の枠の英文を貼り、今の立ち絵の PNG を1枚添える。縦長（2:3）を選べるときは選ぶ。
- 添える絵：女の子は `authoring/journeys/golden_triangle/characters/gt_delhi_airport_girl/neutral.png`、入国審査官は `authoring/journeys/golden_triangle/characters/gt_delhi_immigration_officer/neutral.png`（どちらも背景を抜いた透明の PNG。返ってくる絵は白い背景で頼む）。
- まだ違うときは、同じチャットで「Change: ……」の行だけ言い直す。顔・服・画風が変わってしまったときや、3回直しても近づかないときは、新しいチャットで頼み直す。
- 届いたら、前と同じやり方で背景を抜き、`characters/<人物ID>/neutral.png` と WebP を置き換える（登録は済んでいるので要らない）。

## gt_delhi_airport_girl_neutral（隣の列の女の子：手の形）

今の絵の右手が「OK」の形（親指と人さし指の輪）になっている。台詞は「これ、なーんだ」「ちがうよ。くじゃく！」なので、くじゃくのムドラー（親指と薬指）に直す。

```text
Edit Image 1.

Image 1: a finished standing character portrait from my game, a ten-year-old girl. Keep it exactly as it is except for her right hand.

Change: her right hand shows the peacock gesture of Indian classical dance. The hand is raised beside her face at shoulder height, palm facing the viewer. Her ring finger bends down so its tip presses against the tip of her thumb. Her index finger, middle finger and little finger stand straight up, pressed side by side, like a peacock's crest. Her index finger stays straight and apart from the thumb.

Keep unchanged: her face, proud mischievous grin and raised eyebrows, braid and red ribbon, earrings, sky-blue kurta, white leggings, white sneakers, pink backpack, her left hand on the backpack strap, body pose, art style, line work, colours, lighting, framing and the figure's size in the frame.

Background: pure, uniform white, staying white under her feet.

A single figure only. No text, letters or numbers anywhere. No logos, no watermark, no border.
```

## gt_delhi_immigration_officer_neutral（入国審査官：字を消す）

今の絵のパスポートの表紙に「PASSPORT INDIA」と紋章、首の札に「IMMIGRATION」の字が出ている。パスポートを閉じて無地の裏表紙を向け、札も無地の裏を向ける。

```text
Edit Image 1.

Image 1: a finished standing character portrait from my game, an immigration officer. Keep it exactly as it is except for the passport and the ID card.

Change: in his left hand he holds a closed burgundy passport with its plain, blank back cover turned toward the viewer. The card on his dark blue lanyard is turned around so its plain white back faces outward.

Keep unchanged: his face, calm expression, glasses, moustache and hair, light blue shirt, navy trousers, belt, shoes, the rubber stamp in his right hand, body pose, art style, line work, colours, lighting, framing and the figure's size in the frame.

Background: pure, uniform white, staying white under his feet.

A single figure only. No text, letters, numbers, emblems or insignia anywhere, including on the passport, the card and the stamp. No logos, no watermark, no border.
```
