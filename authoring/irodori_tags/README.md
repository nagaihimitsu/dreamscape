# ヒロインの声のタグの表（Irodori-TTS v5）

ヒロインの声の依頼書の「入力：」に書くタグ（`[…]`）を選ぶ表です。使い方は[発注マニュアルの3.5.3](../ORDERING_MANUAL.md#353-入力本文とタグ)にあります。

- 元：Irodori-TTS のタグの一覧（[docs/tags.csv](https://github.com/Aratako/Irodori-TTS/blob/main/docs/tags.csv)、17425語。SHA-256 `ae64b4fc5737c9a07749a483f36bcc0bd7d147924135114c5c9f17722eb1e2ea`）。モデルが学習でよく見た言い方の一覧で、性的な声の語も入っています。
- 一覧の語を全部、音の形・音・声の具合・気持ちのまとまりに分けました。英語の語の頭で分けたので、1つの語が、当たるまとまりの全部に入っています（例：`soft breathy giggle` は「笑い」「息まじりの声」「小声」）。どのまとまりにも当たらない語は `other.txt` にあります。
- どのファイルも、細かい言い方（語の多いもの・長いもの）が先、短い語が後です。tier は語の後ろの数字です（1 よく学習した語・2・3 まれな語）。
- 開く順：行を言い方の変わる所で区切り、区切りごとに、まず「音の形」から選び、隣の区切りと形をはっきり変えます。音は鳴る所に置きます。気持ちは演技に書き、タグには、区切りで気持ちが変わるときだけ入れます（発注マニュアルの3.5.3）。
- このフォルダは `npx tsx scripts/irodori-tag-table.ts --from <tags.csv>` が作ります。手で直さず、一覧が新しくなったら作り直します。

## 音の形（抑揚・長さ・速さ・強さ・大きさ。まずここから選ぶ）

| ファイル | まとまり | 語 |
| --- | --- | --- |
| [contour.txt](contour.txt) | 抑揚（上がる・下がる・平坦・一本調子・節をつける） | 136 |
| [length_cut.txt](length_cut.txt) | 長さ・切り方（伸ばす・短く切る・途切れる・消える） | 371 |
| [speed.txt](speed.txt) | 速さ・間合い・流れ（速い・ゆっくり・ためる・たたみかける・切り替える） | 278 |
| [emphasis.txt](emphasis.txt) | 強調・強弱（はっきり・強める・言い切る・軽く流す） | 308 |
| [quiet_whisper.txt](quiet_whisper.txt) | 大きさ：小声・ささやき・つぶやき・静か | 3007 |
| [loud_strong.txt](loud_strong.txt) | 大きさ：強く・張る・呼びかける・叫ぶ | 949 |

## 音（その音がする所に置く）

| ファイル | まとまり | 語 |
| --- | --- | --- |
| [breath.txt](breath.txt) | 音：息（吸う・吐く・息切れ） | 2910 |
| [gasp.txt](gasp.txt) | 音：息をのむ | 1999 |
| [sigh.txt](sigh.txt) | 音：ため息 | 1532 |
| [pause.txt](pause.txt) | 音：間・沈黙 | 173 |
| [cry_sound.txt](cry_sound.txt) | 音：泣き声・すすり泣き・鼻をすする | 1524 |
| [voice_sound.txt](voice_sound.txt) | 音：うなる・うめく・声をもらす・叫び声 | 3636 |
| [hum_sing.txt](hum_sing.txt) | 音：鼻歌・歌・口笛・あいづち | 626 |
| [mouth_sound.txt](mouth_sound.txt) | 音：口・のど・鼻の音（舌打ち・飲みこむ・せき・あくび・キス） | 1374 |

## 声の具合

| ファイル | まとまり | 語 |
| --- | --- | --- |
| [breathy.txt](breathy.txt) | 息まじりの声 | 3188 |
| [stammer.txt](stammer.txt) | 言いよどむ・つかえる・言い直す | 809 |
| [storytelling.txt](storytelling.txt) | 語り・説明・読み上げ・演じる・歌う | 1350 |
| [voice_quality.txt](voice_quality.txt) | 声の質・高さ・年ごろ（声そのもの） | 2282 |
| [tremble_strain.txt](tremble_strain.txt) | 声のふるえ・つまる・力む | 2719 |
| [body_state.txt](body_state.txt) | 体の具合（眠い・疲れ・酔い・痛い・寒い） | 519 |

## 気持ち（ふつうは演技に書く。区切りで気持ちが変わるときだけ）

| ファイル | まとまり | 語 |
| --- | --- | --- |
| [smile_warm.txt](smile_warm.txt) | ほほえみ・あたたかさ・やさしさ | 905 |
| [happy_bright.txt](happy_bright.txt) | うれしい・はずむ・元気 | 971 |
| [relief_calm.txt](relief_calm.txt) | 落ち着き・ほっとする・ふつうの会話 | 624 |
| [tease_playful.txt](tease_playful.txt) | からかい・いたずら・すまし顔 | 1040 |
| [laugh.txt](laugh.txt) | 笑い（笑う言い方と笑い声） | 709 |
| [surprise.txt](surprise.txt) | 驚き・あっけにとられる | 400 |
| [realize_wonder.txt](realize_wonder.txt) | はっとする・気づく・感心する・見とれる | 518 |
| [shy.txt](shy.txt) | 照れ・恥ずかしさ・はにかみ | 584 |
| [serious.txt](serious.txt) | 真剣・決意・まっすぐ | 680 |
| [worry_fear.txt](worry_fear.txt) | 心配・不安・こわい・あわてる | 798 |
| [sad_lonely.txt](sad_lonely.txt) | 悲しみ・さびしさ・なつかしさ・傷つく | 1051 |
| [angry_sulky.txt](angry_sulky.txt) | 怒り・不満・すねる・言い返す | 651 |
| [wry_weary.txt](wry_weary.txt) | あきれ・苦笑い・皮肉・うんざり | 788 |
| [love_sweet.txt](love_sweet.txt) | 甘え・愛情・恋しさ | 560 |
| [sensual.txt](sensual.txt) | 色っぽさ・誘い・性的な声 | 1008 |
| [think_question.txt](think_question.txt) | 考える・迷う・問いかける・ためらう | 1079 |
| [proud_confident.txt](proud_confident.txt) | 得意・自信・いばる・きっぱり | 513 |
| [polite_reserved.txt](polite_reserved.txt) | ていねい・かしこまる・控えめ | 315 |
| [distant_cold.txt](distant_cold.txt) | よそよそしい・冷たい・気まずい・そっけない | 281 |

## そのほか

| ファイル | まとまり | 語 |
| --- | --- | --- |
| [other.txt](other.txt) | そのほか（どのまとまりにも当たらない語） | 89 |

## 一覧の著作権

Irodori-TTS のタグの一覧は MIT License です。

```text
MIT License

Copyright (c) 2026 Aratako

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
