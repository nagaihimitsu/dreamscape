# クリケットの直し R1〜R13（記録）

[ミニゲームの仕組み](../13_MINIGAMES.md)の8章から移した、2026-11-13 に入れ終えた直しの計画です（2026-12-11）。今の仕組みは13の各章にあります。


大きさ：S は約100行まで、M は約400行まで、L はそれより大きい。

| # | 直すこと | 大きさ |
| --- | --- | --- |
| R1 | `src/content/mini-games.ts` を `src/minigames/`（`contract.ts`・`tag.ts`・`registry.ts`・`registry-list.ts`）へ移す。札の引数（`params`）と `TagContext` を足す。読む所（`tags.ts`・`frame-reader.ts`・`runtime.ts`・`scene-walk.ts` とテスト）を直す | M |
| R2 | `cue_tap` のエンジンを作る：`src/domain/cricket-batting.ts` の時刻の規則を一般にし（前置き・近づく・ちょうど・近い・押さない）、`CricketBatting.tsx` からメーターと「振る」と時刻の扱いを移す | M |
| R3 | クリケットを皮にする：`src/minigames/cricket_batting/`（定義、写しの表、場の絵の `Skin.tsx`、`skin.css`。class を `mg-cricket-batting-…` に）。今の規則のテストを雛形とエンジンのテストへ | M |
| R4 | 枠：`MiniGame.tsx` と `CricketBatting.tsx` の枠の部分（層、結果の文、読み上げ、フォーカス、裏に回ったとき）を `host/` へ移す。足すもの：時計と一時停止、中断、おまかせを押して飛ばす、読み込みと失敗のとき、`seed`、`status`、`MiniGameProvider`。`minigame.css` を枠と皮に分ける | L |
| R5 | 5つの画面に `ChoicePoint`・`MiniGameSlot`・`cast`。RomanceScene の特別な所を消す。GameApp は `MiniGameProvider` と `onOutcome` を1つ | M |
| R6 | ゲームの関数：`src/domain/minigame.ts`（`openMiniGame`・`chooseMiniGameOutcome`）、`player-action.ts` に `minigame` の操作 | S |
| R7 | フレームの保存の形：`minigame.params`（任意）と、登録と札を読む関数での検査 | S |
| R8 | ビルド：全ての `walkScene` で `miniGames: true`、告白のデートで `false`（理由の文）。引数の zod、おまかせの輪のエラー、`later` の注意、`minigame-uses.json` | M |
| R9 | 保証の検査を広げる（お金を、道の上の条件と先の支払いまで）。今の内容で新しく止まる所が出たら、その場面の頭の条件を直す | S〜M |
| R10 | テスト：登録・雛形・使い所（6.1〜6.3）。`scene-walk-minigame.test.ts` を一般の形に、`MiniGame.test.ts` を枠のテストに、メヘターブ・バーグのテストを `chooseMiniGameOutcome` に | M |
| R11 | Debug の「ミニゲームの見本」と E2E（補助） | M |
| R12 | 本番ビルドの検査の目印（登録から作る） | S |
| R13 | 文書：制作ガイドの「デートのミニゲーム」を「ミニゲーム」に（どの場面でも、一般の札、保証の決まり、関係値の決まり、Debug の部屋）。新しい都市の手引きの手順19と「まだ無い仕組み」、docs/02 の説明、docs/10 の E2E の表、この文書の状態の行 | S〜M |

合計はおよそ L が1つ、M が7つ、S（S〜M を含む）が5つ。共通の所が多いので、1人で順に入れる。2026-11-13 に全て入れた（R1〜R13 の順に1つずつのコミット。R6 は R5 の前）。R9 で新しく止まる場面は無かった。
