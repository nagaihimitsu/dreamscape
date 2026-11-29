# ダハシュールのツアーの報告（2026-11-29）

本体 `/home/user/dreamscape`（ブランチ `claude/lucid-goldberg-u4fxm2`）で作業。元のコミット 23d2391（作業中に fee6623 が入った）。

## したこと（メインの会話の決定 1〜5）

1. **ダハシュールの見学をエピソード `eg_cairo_main_dahshur` にした**（観光地 `cairo_dahshur`、バトル `eg_cairo_main_dahshur_battle`、クイズ `eg_cairo_main_dahshur_quiz`、相手ターレク）。`manifest.json` のカイロの `mainTourismCount` を 7 → 8。
2. **メンフィスは見学の行程から外した**。地図の出来事 `eg_cairo_tour_memphis_visit` を消し、ツアーの行程を out（宿→メンフィス 60分）→ to_dahshur（→ダハシュール 30分）→ dahshur（見学）→ back（→宿 80分）にした。メンフィスは out の後（+1）の場面 `eg_cairo_tour_dahshur_memphis`（前の担当の台本のまま）と、to_dahshur の語りで語る。語りに「石切り場になった都」（研究 sub X2。都の石でフスタートが、のちにはカイロが建った）を足した。
3. 地図の出来事 `eg_cairo_tour_dahshur_visit` を `eg_cairo_main_dahshur` に替え、制作中の印を外した（`activityMinutes` 90、`admissionCost` 400。ツアーの見学では払わない）。`travel/cairo.json` の地点 `cairo_dahshur` に `landmarkIds: ["cairo_dahshur"]` を足した（エピソードに要る）。
4. `stories/places/eg_cairo_dahshur.ink`（新）に案内とクイズを書いた。
5. 全部を読み返して推敲した（言い回しの重なり、はの重なり、事実の言い過ぎ、近さの言い方「すぐ隣」→「すぐ近く」など）。

## 書いた・直した knot

| ファイル | knot | 中身 |
| --- | --- | --- |
| `eg_cairo_dahshur.ink` | `eg_cairo_dahshur_guide`（案内） | 風の音だけの台地。肩をすくめた形。サッカラの階段ピラミッドと競った王（サッカラを見ていれば一言変わる）。急すぎて盗めなかった化粧石。「人見知りのピラミッド」（1996年まで軍の土地だったことを受けて）。最後に「どうして途中で折れちゃったんだろう」で問1の入口を作る。クイズの答えは言わない |
| 同 | `eg_cairo_main_dahshur_battle`（クイズ3問） | ターレクがカードを扇に広げ、読む声で「カード二十一〜二十三番」を出す（予約サイトなら「運転手は話しません。……問題を出すだけなら」）。問1の後にほかの説（王の死が近く急いだ説）。問2の後に赤いピラミッド、彼女「折れた方を壊さないで、すぐ近くで、もう一回やったんだ」にターレクの親指が止まる。問3の後に叔父の言葉「ギザは清書で、ダハシュールは下書き」、彼女「下書きを見るの、好きです。どこで迷ったか、分かるから」。叔父の言い間違いを全部聞いてから四十二枚書いた、「……それでも」で言葉が切れる |
| `eg_cairo_tour_dahshur.ink` | `eg_cairo_tour_dahshur_to_leg`（直した） | 先頭に石切り場になった都の話（彼女「カイロの街を歩いてたら、メンフィスを踏んでたかもしれないんだ」／「かもしれない、です」） |
| 同 | `eg_cairo_tour_dahshur_to_car`（新。dahshur の後 +1） | 前の担当の `eg_cairo_tour_dahshur_bent` の後半を移した。車へ戻る道で赤いピラミッドを振り返る（コウモリのピラミッド）。言い間違いを伝えるかの3択（主人公／彼女／言わない。フラグは前のまま）。「言わない」の彼女の台詞を、クイズの「それでも」を受ける形にした |
| 同 | `eg_cairo_tour_dahshur_bent` | 消した（中身は上の案内・クイズ・to_car へ） |
| 同 | 頭の説明 | 新しい流れに書き直した |

ほかの knot（morning・out_leg・memphis・back_leg・back_car）は変えていない。

## 登録したもの

- `progression/journey.json`：エピソード `eg_cairo_main_dahshur`（コプト地区の後）。題「途中で角度を変えた王」、終えた後「下書きのピラミッド」。
- `battles/catalog.json`：`eg_cairo_main_dahshur_battle`（相手 ターレク、肩書「運転手兼ガイド」、portrait abstract）。
- `tourism/catalog.json`：観光地 `cairo_dahshur`（写真 `eg_img_cairo_dahshur`、`order: ["guide","battle","observe"]`）と、写真で指せる観察2つ：`eg_obs_cairo_dahshur_bend`（折れ目。写真の斜面の角度が変わる帯）・`eg_obs_cairo_dahshur_casing`（残った化粧石。左下のなめらかな面）。factId は `eg_fact_cairo_dahshur_bend`・`eg_fact_cairo_dahshur_casing`。観察はクイズの後なので答えを先に見せない（問1と結ぶ `relatedQuestionIds` は、付けると「クイズの後でしか見つからない」注意が出るので空にした）。
- `scenes/catalog.json`：`eg_cairo_tour_dahshur_bent` を `eg_cairo_tour_dahshur_to_car` に替えた（赤いピラミッドとコウモリの名：Wikipedia Red Pyramid）。`to_leg` に Wikipedia Memphis の石切り場の出典を足した。
- 案内とクイズの事実の出典：問いの答えはクイズの出典、サッカラと競った王・角度のほかの説・化粧石は観察2つの出典（観光・考古省 The Bent Pyramid／Dahshur、Wikipedia Bent Pyramid。どれも前の担当がこの日に確かめた出典の写し。私は開き直していない）。
- `tours/eg_cairo_tour_dahshur.json`：行程の memphis を消し、dahshur の `eventId` を替えた。予約サイトの値段の仮定の文を「メンフィスに寄る時間を含めた行程の約5時間分」と直した（値段は同じ）。
- 足した ID：上の観察2つと factId 2つだけ。人物・フラグ・品物は足していない。

## 条件の確かめ

- カイロのフィナーレは `episodesCompleted cairo atLeast 4`（＋スフィンクス・ルクソール）のまま。デート・推理クイズの `episodes cairo >= 1`・`>= 2` も変えていない。ダハシュールは数に入る（道が一つ増えるだけで、条件は厳しくならない）。
- ツアーに `when` はない。予約すれば、見学はエピソードなのでツアーの検査を通る（制作中の出来事はもうない）。時刻：9:00 発 → 10:00 メンフィス → 10:30 ダハシュール → 12:00 → 13:20 宿。

## `content:build` と単体テスト

- `content:build`：通る（最初は `presentation.json` の `memories` の鍵が2つで止まっていたが、fee6623 で直った）。注意は4件で、私の変えた所のものは1件：**「Tour-only place without a tour: cairo/cairo_memphis」**（下の「メインの会話へ」1）。ほかの3件（ルクソールの出発の `# until:`、エドマンド・ユースフの `# leave:`）は前からのもの。
- `npx vitest run scripts/tour-validation.test.ts`：35件通る。`scripts/tour-pipeline.test.ts`・`src/content/tourism-content.test.ts` も流した（結果はコミットの前に確かめた）。

## メインの会話へ

1. **メンフィスの注意は、今の仕組みでは消せない。** 地点 `cairo_memphis` はツアー専用（`"access": "tour"`）で、出来事が一つもないので、`scripts/tour-validation.ts` の「ツアー専用の地点を、どのツアーも開かない」注意が出る（止めない）。通過点のまま注意を出さないには、次のどれかが要る：
   - (a) 仕組み：ツアーの区間の行き先（`leg.toPlaceId`）になっているツアー専用の地点は、出来事がなくても注意しない（tour-validation.ts の「Tour-only places (check 6)」で、`content.tours` の区間の行き先を数える）。いちばん小さい直し。
   - (b) 地点 `cairo_memphis` を消し、行きを宿→ダハシュールの一つの区間にする（メンフィスの場面の背景に `placeJa: "メンフィス"` を書く）。地点の札は合うが、「着いてから見る」場面が車の中の扱いになり、台本の流れが崩れる。
   私は (a) を勧める。決まるまで、`cities/cairo.json` の `landmarkIdsPlanned` の `cairo_memphis` も残してある（観光地にはしていない）。
2. メンフィスに寄る間は、ゲームの時刻が進まない（見学の行程ではないため）。ツアーは前より45分早く宿に戻る。気になるなら、out の区間の分を延ばすか、ダハシュールの `activityMinutes` を増やす（最後のバランス調整でよい）。
3. 地点 `cairo_dahshur` の `heroineLinesJa`・`recapLinesJa` は書いていない（地点のひと言の担当へ）。
