# エジプト編 旅の図鑑と旅のことばを足し、台本に札を付ける（2026-12-15〜16）

## 頼まれたこと
- 2026-12-15「エジプト編、シナリオに登場するのに札のない旅の言葉や旅の図鑑を徹底的に追加しまくって下さい　また、アハラン・ワ・サハランなど、データはあるがシナリオに札がついていないものも多い(表示されない)です」
- 途中で台本が大きく整理された（[PR #810](https://github.com/nagaihimitsu/dreamscape/pull/810)）ので、整理後の台本に札を付け直した。
- 2026-12-16「wikimediaはすぐ制限に引っかかるので、第一選択はwikimedia以外を探しどうしてもなければ使う、としてください。またこれはやり方に明記して下さい。」「白黒の写真はなるべく使わず、カラーの写真を使うようにして下さい」。やり方は[無料の素材の探し方 7.13・7.14](../../../../../authoring/FREE_ASSETS_GUIDE.md#713-wikimedia-以外を先に探す2026-12-16)と[制作の手引き](../../../../../authoring/CONTENT_GUIDE.md)の「言葉の選び方と書き方」に書いた。

## したこと
1. 登録済みの言葉に札を付けた（[PR #811](https://github.com/nagaihimitsu/dreamscape/pull/811)。札92か所を足し、6か所を外した）。
2. 旅のことばを13語足した（アハラン・ウンム・キブト・アエーシ・シャムシ・シャムス・バイナル・カスライン・ヘイト・エル＝グラーブ・ワーキフ・セルダブ・アロー・バーブ・アル＝ハディード・デイル・エル＝バハリ・クルン）。出典は各都市の `cairo.data.json`・`luxor.data.json` の `sources` に、言葉のIDで書いた（Wiktionary・Wikipedia 英語版、2026-12-16確認）。札は17か所。
3. 旅の図鑑を166語足した（人物 41・神話・伝説 26・物 20・生き物 17・場所 15・建物 12・習わし 8・模様・意匠 8・食べ物 7・乗り物 5・服 4・音楽 3）。写真は159枚（7語は、ほかの語と同じ写真を使う）。札は383か所。台本の変更は札の行だけで、台詞・地の文は変えていない（`npm run voice:changes -- --journey egypt` の結果が、変える前と同じであることを確かめた）。

### 札の置き方
- 言葉が出る行の上に札を置いた。1行に3つ以上の言葉が重なる所は、3つ目からをすぐ次の行に回した（同じ場面の続きで出る）。
- ビルドが「同じ場面の同じ道に、同じ言葉の札がもう1つあります」と出した11か所（布の店のポンドと値切り、出発の太陽の舟・上エジプト・パンの自転車）は外した。
- クイズの答えや手がかりになる言葉は、クイズの前の行に札を付けず、答えが出た後の行だけに付けた：ピネジェム・ウジャホルレスネト・コショウ・セド祭・トゥーラ・ウジャトの目・ラージーン・レバノン杉・キュービット。
- ラブソングはムイッズ通りの場面には付けない。ハヤブサは王家の谷の「門の書」のクイズの行（ヒントが「ハヤブサの頭の神」）には付けない。
- マフフーズ・門の書・天の牝牛の書・石臼は、はじめはクイズの後だけに付けるつもりだったが、札の一文と写真が答えを明かさないことを確かめて、ふつうに付けた。

### 入れなかった語
- アエーシ・シャムシ：旅のことば（`eg_cairo_word_aish_shamsi`）にしたので、図鑑には入れない。
- 腰布（キルト）：大エジプト博物館のクイズの答えが「王の腰布」で、クイズの前の行に札を付けると答えの手がかりになるため。
- ヘカト（升）・隊商宿：整理後の台本の文に出てこない。
- ファイアンス：展示品の説明の欄にだけ出て、台詞・地の文に出てこないので、札を付けられない。
- マブルーク（`eg_cairo_word_mabrouk`）：旅のことばとして登録はあるが、整理後の台本に出てこない。

## 写真
- 出どころ：Wikimedia Commons 94枚・メトロポリタン美術館 64枚・米国議会図書館 1枚。
- 2026-12-16 からは、Wikimedia 以外を先に探した（メトロポリタン美術館の API、米国議会図書館の検索、LACMA、Flickr の検索ページ。Openverse はこの日、制限で約12時間使えなかった）。ナセル（スエズ運河）は、米国議会図書館のカラーで刷った写真（フォトクローム）にした。聖シモン修道院・マフフーズ・ウンム・クルスーム・ジュメル（エジプト綿）・ナマズ・カデシュの戦いは、これらの所で自由なライセンスのカラーの写真が見つからず、Wikimedia Commons の写真を使った。それより前に選んだ写真は、Commons から選んだもの。
- カラーにした写真：ナセルは、Flickr でカラーにした写真の権利が「all rights reserved」だったので、米国議会図書館のフォトクロームに替えた。ウンム・クルスームは、1967年パリの白黒の写真（パブリックドメインの根拠が弱い）をやめ、カイロのウンム・クルスーム博物館のカラーの写真に替えた。マフフーズもカラーの写真にした。日干し煉瓦はメトロポリタン美術館の煉瓦（カラー）にした。
- 白黒のまま残したもの：
  - カーミット・ルーズベルト：見つかった写真は1953年の白黒だけ。
  - ナイルの増水：1900年の写真（白黒）。増水した水がはっきり写っている。米国議会図書館のフォトクロームのギザの写真には、増水と書かれたものがなく、メトロポリタン美術館にもなかった。
  - アンケセナーメン：写真ではなく、浮彫を写した線画。
- 弱い所：葦は海辺の葦（ダンチク）の写真、西岸はバスが写った写真、レバノン杉はトルコ、ヘンナはインド、ジュメルの綿の木はハワイで撮った写真。
- 札の一文の事実の出典は、ほとんどが Wikipedia（英語版）。ほかに、メトロポリタン美術館・ノーベル賞の公式サイト・ARCE・ペンシルベニア大学博物館・エジプト探検協会・ピット・リヴァース博物館・ヘロドトス『歴史』（ペルセウス電子図書館）など。
- ラクダの一文は、はじめ「五、六千年前に飼われ始めた」と書いたが、Wikipedia の Dromedary の記事の中で年代が食い違っていた（冒頭は約4000年前、本文は紀元前4000〜3000年）ので、こぶの中身（脂肪）の話に替えた。

## 札の数（ファイルごと）
| ファイル | 足した札 |
|---|---|
| `cities/cairo/eg_cairo_azhar_park.ink` | 3 |
| `cities/cairo/eg_cairo_citadel.ink` | 9 |
| `cities/cairo/eg_cairo_cloth_shop.ink` | 3 |
| `cities/cairo/eg_cairo_coptic_cairo.ink` | 12 |
| `cities/cairo/eg_cairo_dahshur.ink` | 8 |
| `cities/cairo/eg_cairo_depart.ink` | 20 |
| `cities/cairo/eg_cairo_egyptian_museum.ink` | 11 |
| `cities/cairo/eg_cairo_gem.ink` | 15 |
| `cities/cairo/eg_cairo_giza_pyramids.ink` | 9 |
| `cities/cairo/eg_cairo_great_sphinx.ink` | 20 |
| `cities/cairo/eg_cairo_hotel.ink` | 15 |
| `cities/cairo/eg_cairo_ibn_tulun.ink` | 8 |
| `cities/cairo/eg_cairo_islamic_cairo.ink` | 15 |
| `cities/cairo/eg_cairo_khan_el_khalili.ink` | 14 |
| `cities/cairo/eg_cairo_muizz_street.ink` | 7 |
| `cities/cairo/eg_cairo_nazlet_el_samman.ink` | 5 |
| `cities/cairo/eg_cairo_nile_felucca.ink` | 5 |
| `cities/cairo/eg_cairo_nmec.ink` | 10 |
| `cities/cairo/eg_cairo_saqqara.ink` | 13 |
| `cities/cairo/eg_cairo_serapeum.ink` | 10 |
| `cities/cairo/eg_cairo_sound_and_light.ink` | 7 |
| `cities/cairo/eg_cairo_tour_dahshur.ink` | 13 |
| `cities/cairo/eg_cairo_tower.ink` | 3 |
| `cities/luxor/eg_luxor_balloon.ink` | 9 |
| `cities/luxor/eg_luxor_cloth_shop.ink` | 7 |
| `cities/luxor/eg_luxor_deir_el_medina.ink` | 25 |
| `cities/luxor/eg_luxor_depart.ink` | 8 |
| `cities/luxor/eg_luxor_hatshepsut.ink` | 27 |
| `cities/luxor/eg_luxor_hotel.ink` | 7 |
| `cities/luxor/eg_luxor_karnak.ink` | 21 |
| `cities/luxor/eg_luxor_memnon.ink` | 6 |
| `cities/luxor/eg_luxor_temple.ink` | 11 |
| `cities/luxor/eg_luxor_valley_of_kings.ink` | 27 |

## 足した語の一覧
各語の写真の作者・ライセンス・加工は、`journeys/egypt/content/journey.data.json` の観光写真の項目（`eg_img_term_…`）に書いた。

| 名前 | 分類 | 札の一文 | 事実の出典 | 写真 |
|---|---|---|---|---|
| セト | 神話・伝説 | 古代エジプトの神（神話の存在）。砂漠と嵐の神。カナンの嵐の神バアルと重ねられた。 | [Set (deity)](https://en.wikipedia.org/wiki/Set_(deity)) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/557847) |
| イシス | 神話・伝説 | 古代エジプトの女神（神話の存在）。その信仰は、のちにローマ世界にまで広まった。 | [Isis](https://en.wikipedia.org/wiki/Isis) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/553002) |
| オシリス | 神話・伝説 | 古代エジプトの神（神話の存在）。冥界の王。ミイラのように布を巻いた姿で描かれた。 | [Osiris](https://en.wikipedia.org/wiki/Osiris) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/553005) |
| ネフティス | 神話・伝説 | 古代エジプトの女神（神話の存在）。イシスの妹で、イシスと並びミイラを守った。 | [Nephthys](https://en.wikipedia.org/wiki/Nephthys) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/551772) |
| アヌビス | 神話・伝説 | 古代エジプトの神（神話の存在）。墓の守り神で、犬の仲間の頭の姿で描かれた。 | [Anubis](https://en.wikipedia.org/wiki/Anubis) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/570675) |
| ラー | 神話・伝説 | 古代エジプトの神（神話の存在）。太陽の神。エジプトの最初の王、とも考えられた。 | [Ra](https://en.wikipedia.org/wiki/Ra) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/551042) |
| ケプリ | 神話・伝説 | 古代エジプトの神（神話の存在）。名は「生まれ出る」の意味で、スカラベの姿をとる。 | [Khepri](https://en.wikipedia.org/wiki/Khepri) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/549700) |
| アトゥム | 神話・伝説 | 古代エジプトの神（神話の存在）。世界で最初の神で、自分で自分を作った、とされた。 | [Atum](https://en.wikipedia.org/wiki/Atum) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/550808) |
| ヌト | 神話・伝説 | 古代エジプトの女神（神話の存在）。空の女神。名も「空」の意味。大地の神ゲブの妻。 | [Nut (goddess)](https://en.wikipedia.org/wiki/Nut_(goddess)) | [Public domain（PD-Art／PD-old-100）](https://commons.wikimedia.org/wiki/File:Coffin_fragment,_1200-1000_BCE,_of_the_sky_goddess_Nut,_Smithsonian.jpg) |
| トト | 神話・伝説 | 古代エジプトの神（神話の存在）。知恵と文字の神。トキの頭や、ヒヒの姿で描かれた。 | [Thoth](https://en.wikipedia.org/wiki/Thoth) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/552689) |
| ハトホル | 神話・伝説 | 古代エジプトの女神（神話の存在）。牛の角と太陽の冠。音楽と踊りの女主人でもある。 | [Hathor](https://en.wikipedia.org/wiki/Hathor) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/570646) |
| セクメト | 神話・伝説 | 古代エジプトの女神（神話の存在）。雌ライオンの頭で、病を起こし、治すともされた。 | [Sekhmet](https://en.wikipedia.org/wiki/Sekhmet) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544484) |
| メレトセゲル | 神話・伝説 | 古代エジプトの女神（神話の存在）。王家の谷の墓を作った職人たちの村の守り神。 | [Meretseger](https://en.wikipedia.org/wiki/Meretseger) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/549256) |
| クヌム | 神話・伝説 | 古代エジプトの神（神話の存在）。羊の頭の神。ろくろで人の体を作る、とされた。 | [Khnum](https://en.wikipedia.org/wiki/Khnum) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/551325) |
| ムト | 神話・伝説 | 古代エジプトの女神（神話の存在）。名は「母」の意味。ハゲワシの翼の姿で描かれた。 | [Mut](https://en.wikipedia.org/wiki/Mut) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/550784) |
| コンス | 神話・伝説 | 古代エジプトの神（神話の存在）。月の神。名は「旅する者」。月の旅を表すとされる。 | [Khonsu](https://en.wikipedia.org/wiki/Khonsu) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/570650) |
| コブラ | 生き物 | 王の額のコブラの飾りは、敵に火を吐いて王を守る、と信じられた。 | [Uraeus](https://en.wikipedia.org/wiki/Uraeus) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/546039) |
| ヒヒ | 生き物 | マントヒヒ。今のエジプトにはいない。トト神の聖なる動物。 | [Hamadryas baboon](https://en.wikipedia.org/wiki/Hamadryas_baboon) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/555622) |
| ワニ | 生き物 | ナイルワニ。セベク神の聖獣で、ワニのミイラも作られた。 | [Sobek](https://en.wikipedia.org/wiki/Sobek) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/546797) |
| トキ | 生き物 | アフリカクロトキ。トト神の鳥で、今のエジプトでは見られない。 | [African sacred ibis](https://en.wikipedia.org/wiki/African_sacred_ibis) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/570712) |
| 猫 | 生き物 | 女神バステトの聖獣。猫のミイラを葬る墓地が、各地に作られた。 | [Cats in ancient Egypt](https://en.wikipedia.org/wiki/Cats_in_ancient_Egypt) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/570749) |
| ハヤブサ | 生き物 | ホルス神の鳥。王は、この世に現れたホルスだと考えられた。 | [Horus](https://en.wikipedia.org/wiki/Horus) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544887) |
| カバ | 生き物 | 雄は混乱の化身として王に狩られ、雌は子を守る神として拝まれた。 | [Taweret](https://en.wikipedia.org/wiki/Taweret) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544227) |
| サソリ | 生き物 | サソリの女神セルケトの名は、「のどに息をさせる者」という意味。 | [Serket](https://en.wikipedia.org/wiki/Serket) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/548560) |
| 寝台列車 | 乗り物 | カイロとルクソール・アスワンを夜に結ぶ。エジプトの鉄道は、アフリカ最古。 | [Train travel in Egypt](https://www.seat61.com/Egypt.htm)<br>[Egyptian National Railways](https://en.wikipedia.org/wiki/Egyptian_National_Railways) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Cairo-Aswan_train.JPG) |
| 渡し舟 | 乗り物 | ルクソールの東岸と西岸を結ぶ舟。乗る人がそろうまで出ないことが多い。 | [Luxor](https://en.wikivoyage.org/wiki/Luxor) | [CC BY-SA 2.0](https://commons.wikimedia.org/wiki/File:The_Baladi_Ferry_to_the_West_Bank_..._(36518913795).jpg) |
| 観光馬車 | 乗り物 | ルクソールの東岸に多い馬車。夜の町を走るのがとくに楽しい、と言われる。 | [Luxor](https://en.wikivoyage.org/wiki/Luxor) | [CC BY 2.0](https://commons.wikimedia.org/wiki/File:Egypt_(Luxor)_Caleches,_horse_carriages,_waiting_for_travellers_(25709030843).jpg) |
| カイロの地下鉄 | 乗り物 | 1987年に開業した、アフリカ初の本格的な地下鉄。女性専用の車両がある。 | [Cairo Metro](https://en.wikipedia.org/wiki/Cairo_Metro) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Cairo_Metro_Line_2_Maadi_Jan-2006.jpg) |
| スカーフ | 服 | 頭にかぶる布。エジプトでは、イスラム教の女性も、コプト教会の女性もかぶる。 | [Hijab](https://en.wikipedia.org/wiki/Hijab)<br>[Christian head covering](https://en.wikipedia.org/wiki/Christian_head_covering) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:National_Museum_of_Ethnology,_Osaka_-_Various_styles_of_veils_-_Cairo_in_Egypt_-_Collected_in_2002.jpg) |
| ナイルの増水 | 習わし | 毎年、夏から秋にナイルがあふれた。1970年にダムで止まった。 | [Inundation of the Nile](https://en.wikipedia.org/wiki/Inundation_of_the_Nile)<br>[9812 - Inundation of the Nile, Egypt (card back)](https://commons.wikimedia.org/wiki/File:Inundation_of_the_Nile,_Egypt._(30451148352).jpg) | [Public domain（1900年刊。Flickr Commons の「著作権の制限は知られていない」）](https://commons.wikimedia.org/wiki/File:Inundation_of_the_Nile,_Egypt._(30451148352).jpg) |
| アテン | 神話・伝説 | 古代エジプトの神（神話の存在）。光の先が手になった、太陽の円盤。 | [Aten](https://en.wikipedia.org/wiki/Aten) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Relief_depicting_Akhenaton_and_Nefertiti_with_three_of_their_daughters_under_the_rays_of_Aton_01_(cropped).jpg) |
| アペプ | 神話・伝説 | 古代エジプトの大蛇（神話の存在）。神官は蛇の像や絵を燃やして退治した。 | [Apophis (Apep)](https://en.wikipedia.org/wiki/Apophis) | [Public domain（PD-Art／PD-old-100）](https://commons.wikimedia.org/wiki/File:Set_speared_Apep.jpg) |
| ネムティ | 神話・伝説 | 古代エジプトの神（神話の存在）。名は「旅する者」で、渡し守の神。 | [Nemty](https://en.wikipedia.org/wiki/Nemty) | [CC0 1.0](https://commons.wikimedia.org/wiki/File:Nemty.svg) |
| メジェド | 神話・伝説 | 古代エジプトの神（神話の存在）。2012年、日本の展覧会でネットの人気者に。 | [Medjed](https://en.wikipedia.org/wiki/Medjed) | [Public domain（PD-Art／PD-old-100）](https://commons.wikimedia.org/wiki/File:Medjed_Cairo_95658.png)（ほかの語と同じ写真） |
| カー | 神話・伝説 | 人の生きる力。体から離れると死ぬと考えられ、両腕を上げた形の字で書いた。 | [Ancient Egyptian conception of the soul](https://en.wikipedia.org/wiki/Ancient_Egyptian_conception_of_the_soul) | [CC BY 2.0](https://commons.wikimedia.org/wiki/File:Statue_of_the_ka_of_Awibra_Hor_from_Dahshur,_13th_Dynasty,_first_half_of_17th_century_BCE;_Egyptian_Museum,_Cairo_(1).jpg) |
| マアト | 神話・伝説 | 古代エジプトの女神（神話の存在）。その羽根が、死者の心臓をはかる基準だった。 | [Maat](https://en.wikipedia.org/wiki/Maat) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Maat-E_4436-IMG_7942-white.jpg) |
| 葦の原 | 神話・伝説 | 死者の楽園（神話の世界）。太陽がのぼる東にあると考えられた。 | [Aaru (Field of Reeds)](https://en.wikipedia.org/wiki/Aaru) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/548354)（ほかの語と同じ写真） |
| 太陽の舟 | 神話・伝説 | 太陽神が乗る舟（神話）。大ピラミッドの横の穴から、実物大の舟が見つかった。 | [Solar barque](https://en.wikipedia.org/wiki/Solar_barque)<br>[Khufu ship](https://en.wikipedia.org/wiki/Khufu_ship) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/553484) |
| 門の書 | 物 | 王の墓の壁に書かれた書。ホレムヘブ王の墓に、いちばん古い一部がある。 | [Book of Gates](https://en.wikipedia.org/wiki/Book_of_Gates) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:KV9_Tomb_of_Ramses_V-VI_DSCF2767.jpg) |
| アムドゥアト | 物 | 王の墓の壁の書。最初の全文は、古い巻物に見せたトトメス3世の墓の壁にある。 | [Amduat](https://en.wikipedia.org/wiki/Amduat)<br>[KV34 (tomb of Thutmose III)](https://en.wikipedia.org/wiki/KV34) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/551100) |
| 天の牝牛の書 | 物 | 人間が太陽神に背く神話の書。最古の写しは、ツタンカーメンの厨子にある。 | [Book of the Heavenly Cow](https://en.wikipedia.org/wiki/Book_of_the_Heavenly_Cow) | [Public domain（PD-Art／PD-old-100）](https://commons.wikimedia.org/wiki/File:Book_of_the_Heavenly_Cow_KV17.jpg) |
| ウジャト | 模様・意匠 | ホルスの目の印。古王国からローマ時代まで、ずっと作られた人気のお守り。 | [Eye of Horus](https://en.wikipedia.org/wiki/Eye_of_Horus) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/547767) |
| オジマンディアス | 物 | ラムセス2世のギリシア語の呼び名。シェリーは同じ題で友人と詩を競った。 | [Ozymandias (poem)](https://en.wikipedia.org/wiki/Ozymandias)<br>[Younger Memnon](https://en.wikipedia.org/wiki/Younger_Memnon) | [Public domain（撮影者 Jon Bodsworth が著作権を放棄）](https://commons.wikimedia.org/wiki/File:Colossal_bust_of_Ramesses_II,_the_%27Younger_Memnon%27.jpg) |
| 皮なめしのシモン | 神話・伝説 | 言い伝えの人物。祈りでモカッタムの山を動かしたという、コプトの聖人。 | [Simon the Tanner](https://en.wikipedia.org/wiki/Simon_the_Tanner) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Deer_Samaan_El_kharaz_-_Mokattam_-_Sherif_Louis.jpg) |
| オイディプス | 神話・伝説 | 物語の人物。ギリシア神話の王で、翼のある女のスフィンクスのなぞを解いた。 | [Oedipus](https://en.wikipedia.org/wiki/Oedipus)<br>[Sphinx](https://en.wikipedia.org/wiki/Sphinx) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Oedipus_Sphinx_BM_Vase_E696.jpg) |
| 死者の書 | 物 | 墓に納めた呪文の巻物。「昼に出ていく書」という題を付けた物もある。 | [Book of the Dead](https://en.wikipedia.org/wiki/Book_of_the_Dead) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/548344) |
| アンク | 物 | 「命」を表す字。同じ形の字は、「鏡」や「花束」を書く言葉にも使われた。 | [Ankh](https://en.wikipedia.org/wiki/Ankh) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/546309) |
| 厨子 | 物 | 神の像を納める小さな祠。奥の聖域に置かれ、入れるのは神官だけだった。 | [Cult image](https://en.wikipedia.org/wiki/Cult_image) | [CC0 1.0](https://commons.wikimedia.org/wiki/File:Naos_des_d%C3%A9cades_-_Mus%C3%A9e_du_Louvre_Antiquit%C3%A9s_Egyptiennes_N_389_;_D_37_;_LL_91.jpg) |
| キュビト | 物 | ひじから中指の先までの長さ。物差しは、手のひらと指の幅で目盛りを付けた。 | [Cubit](https://en.wikipedia.org/wiki/Cubit) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/557017) |
| 石棺 | 物 | 石の棺。名はギリシア語で「肉を食べる石」。遺体を早く朽ちさせるとされた石から。 | [Sarcophagus](https://en.wikipedia.org/wiki/Sarcophagus) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/552235) |
| ミイラ | 物 | 日本語の「ミイラ」は、ポルトガル語で没薬をさす言葉が元になった。 | [ミイラ](https://ja.wikipedia.org/wiki/%E3%83%9F%E3%82%A4%E3%83%A9) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/552096) |
| 石臼 | 物 | 鞍の形の石臼。エジプトの粉ひきは、石を回さず前後に動かした。 | [Ancient Egyptian cuisine](https://en.wikipedia.org/wiki/Ancient_Egyptian_cuisine) | [Public domain（ロサンゼルス郡立美術館が「パブリックドメイン」として公開）](https://commons.wikimedia.org/wiki/File:Model_of_a_Woman_Grinding_Grain_LACMA_51.15.10.jpg) |
| トルコ石 | 物 | 青緑の石。エジプト人はシナイ半島で掘り、その地はハトホル女神と結びついた。 | [Turquoise](https://en.wikipedia.org/wiki/Turquoise)<br>[Hathor](https://en.wikipedia.org/wiki/Hathor) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/546742) |
| シェン | 模様・意匠 | ひもの輪の字。守りと永遠の印で、王の名を囲む輪の元の形。 | [Shen ring](https://en.wikipedia.org/wiki/Shen_ring) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544803) |
| 偽扉 | 模様・意匠 | 彫っただけの開かない扉。死者があの世から出入りする戸口とされた。 | [False door](https://en.wikipedia.org/wiki/False_door) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/543863) |
| ネメス | 服 | 王のしま模様の頭巾。両側を肩へ垂らす。スフィンクスもこれをかぶる。 | [Nemes](https://en.wikipedia.org/wiki/Nemes)<br>[Great Sphinx of Giza](https://en.wikipedia.org/wiki/Great_Sphinx_of_Giza) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544179) |
| 白い冠と赤い冠 | 服 | 上エジプトの白い冠と、下エジプトの赤い冠。重ねた二重冠は国を治める印。 | [Pschent](https://en.wikipedia.org/wiki/Pschent) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Head_of_pharaoh_Amenhotep_III_wearing_the_double_crown_of_Egypt,_Pschent._C._1360_BCE._Neues_Museum.jpg) |
| メナト | 服 | ハトホルの首飾り。手に持って振り、楽器のように鳴らした。 | [Menat](https://en.wikipedia.org/wiki/Menat) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/553685) |
| ハトシェプスト | 人物 | 新王国の女の王。20年あまり治め、プントへ船団を送った。 | [Hatshepsut](https://en.wikipedia.org/wiki/Hatshepsut) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544450) |
| センエンムト | 人物 | ハトシェプストに仕えた役人。王女ネフェルウレの世話役でもあった。 | [Senenmut](https://en.wikipedia.org/wiki/Senenmut) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544469) |
| イアフメス王妃 | 人物 | トトメス1世の王妃で、ハトシェプストの母。名は「月から生まれた」の意味。 | [Ahmose (queen)](https://en.wikipedia.org/wiki/Ahmose_(queen)) | [Public domain（1896年刊。著者エドゥアール・ナヴィルは1926年没）](https://archive.org/details/the-temple-of-deir-el-bahari-pt.-2)（ほかの語と同じ写真） |
| トトメス1世 | 人物 | 新王国の王。ハトシェプストの父で、王家の谷に墓を造った最初の王とされる。 | [Thutmose I](https://en.wikipedia.org/wiki/Thutmose_I) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544561) |
| トトメス2世 | 人物 | 新王国の王。ハトシェプストの夫で、異母きょうだいでもあった。 | [Thutmose II](https://en.wikipedia.org/wiki/Thutmose_II) | [CC0 1.0](https://commons.wikimedia.org/wiki/File:Stone_block_with_relief_at_Karnak_Temple_Thutmosis_II.jpg) |
| トトメス3世 | 人物 | 新王国の王。何度も遠征し、国をいちばん大きく広げた。 | [Thutmose III](https://en.wikipedia.org/wiki/Thutmose_III) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/553922) |
| メンチュヘテプ2世 | 人物 | 中王国の王。分かれていた国を再び一つにした。 | [Mentuhotep II](https://en.wikipedia.org/wiki/Mentuhotep_II) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544008) |
| セティ1世 | 人物 | ラムセス2世の父。王家の谷でも指折りに大きく深い墓を造った。 | [Tomb of Seti I](https://en.wikipedia.org/wiki/Tomb_of_Seti_I)<br>[Seti I](https://en.wikipedia.org/wiki/Seti_I) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544765) |
| ラムセス6世 | 人物 | 第20王朝の王。墓を掘ったときの小屋が、ツタンカーメンの墓の入口を隠した。 | [Ramesses VI](https://en.wikipedia.org/wiki/Ramesses_VI) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/545924) |
| ラムセス3世 | 人物 | 第20王朝の王。治世に、記録に残る最古のストライキが起きた。 | [Ramesses III](https://en.wikipedia.org/wiki/Ramesses_III) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/548357) |
| ラムセス1世 | 人物 | 新王国の王。ホルエムヘブの後を継ぎ、治世は二年足らず。孫がラムセス2世。 | [Ramesses I](https://en.wikipedia.org/wiki/Ramesses_I) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/551896) |
| パネジェム | 人物 | テーベの有力者で、のちに王を名乗った。 | [Pinedjem I](https://en.wikipedia.org/wiki/Pinedjem_I) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/553548) |
| ベントアナト | 人物 | ラムセス2世の娘。のちに「大王妃」の位にもついた。 | [Bintanath](https://en.wikipedia.org/wiki/Bintanath) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Louxor_Bentanat_I_0805.jpg) |
| タハルカ | 人物 | 第25王朝の王。南のクシュ（ヌビア）から来て、エジプトを治めた。 | [Taharqa](https://en.wikipedia.org/wiki/Taharqa) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544882) |
| センネジェム | 人物 | 職人の村の人。墓は1886年に、荒らされないまま見つかった。 | [Sennedjem](https://en.wikipedia.org/wiki/Sennedjem) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544700) |
| インヘルカウ | 人物 | 王墓を掘る職人たちの頭。ラムセス3世と4世のころの人。 | [TT359](https://en.wikipedia.org/wiki/TT359) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Tomb_of_Inerkhau_DSCF3596.jpg) |
| クフ王 | 人物 | 古王国の王。大ピラミッドを造らせた。そばの穴から、解体された船が出た。 | [Khufu ship](https://en.wikipedia.org/wiki/Khufu_ship) | [Public domain（1903年刊。著作権の保護期間が切れている）](https://archive.org/details/abydos24petr)（ほかの語と同じ写真） |
| カフラー王 | 人物 | クフ王の子。ギザの二番目のピラミッドは、土台が高く、父のより高く見える。 | [Pyramid of Khafre](https://en.wikipedia.org/wiki/Pyramid_of_Khafre) | [CC0 1.0](https://archiviofotografico.museoegizio.it/en/archive/cairo/egyptian-museum-cairo/antiquities/)（ほかの語と同じ写真） |
| ナルメル王 | 人物 | 初期の王。国を一つにした最初の王とされ、伝説のメネス王と同じ人とする説が多い。 | [Narmer](https://en.wikipedia.org/wiki/Narmer) | [CC0 1.0](https://archiviofotografico.museoegizio.it/en/archive/cairo/egyptian-museum-cairo/antiquities/)（ほかの語と同じ写真） |
| ラーヘテプとネフェレト | 人物 | 古王国の王子とその妻。像の目には水晶がはめてあり、生きているように見える。 | [The Statues of Rahotep and Nofret](https://arce.org/?p=3574) | [CC BY 2.0](https://commons.wikimedia.org/wiki/File:Statues_of_Rahotep_and_Nofret_from_Meidum,_Fourth_Dynasty,_reign_of_Snofru,_2575-2551_BCE;_Egyptian_Museum,_Cairo_(1).jpg) |
| アクエンアテン | 人物 | 新王国の王。太陽の円盤アテンだけを神とし、新しい都アマルナを造った。 | [Akhenaten](https://en.wikipedia.org/wiki/Akhenaten) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544676) |
| アンケセナーメン | 人物 | ツタンカーメンの王妃。夫の死後、ヒッタイトの王に手紙を送ったとされる。 | [Ankhesenamun](https://en.wikipedia.org/wiki/Ankhesenamun) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Tutankhamun_and_his_wife_-_gilded_shrine.jpg) |
| ダレイオス1世 | 人物 | ペルシアの王。エジプトの王も兼ね、ナイルと紅海を結ぶ運河を掘らせた。 | [Darius the Great](https://en.wikipedia.org/wiki/Darius_the_Great) | [CC BY 4.0](https://commons.wikimedia.org/wiki/File:Statue_of_Darius_the_Great_from_Susa_National_Museum_of_Iran.jpg) |
| ウジャホルレスネト | 人物 | ペルシア支配の時代のエジプトの高官。像には自分の経歴が長く刻まれている。 | [Udjahorresnet](https://en.wikipedia.org/wiki/Udjahorresnet) | [Public Domain Mark 1.0](https://commons.wikimedia.org/wiki/File:Statue_of_Egyptian_Chief_Physician_Udja%E1%B8%A5orresnet,_Dynasty_27,_525-404_BC_(48464817136).jpg) |
| アメンヘテプ2世 | 人物 | 新王国の王。自分は馬にも弓にもすぐれていたと記した。 | [Amenhotep II](https://en.wikipedia.org/wiki/Amenhotep_II) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/545891) |
| ヒエログリフ | 模様・意匠 | 古代エジプトの文字。名は「聖なる刻み文字」の意味のギリシア語。 | [Egyptian hieroglyphs](https://en.wikipedia.org/wiki/Egyptian_hieroglyphs) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544320) |
| コプト語 | 模様・意匠 | 古代エジプト語のいちばん新しい形。今も教会の祈りで使われる。 | [Coptic language](https://en.wikipedia.org/wiki/Coptic_language) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:By_ovedc_-_Hanging_Church_(Cairo)_-_01.jpg)（ほかの語と同じ写真） |
| シャンポリオン | 人物 | フランスの学者。ヒエログリフを読み解き、旅で体を壊して41歳で亡くなった。 | [Jean-François Champollion](https://en.wikipedia.org/wiki/Jean-Fran%C3%A7ois_Champollion) | [Public domain（PD-Art。作者のコニエは1880年没）](https://commons.wikimedia.org/wiki/File:Jean-Fran%C3%A7ois_Champollion,_by_L%C3%A9on_Cogniet.jpg) |
| ベルツォーニ | 人物 | イタリア生まれの探検家。もとは身長2メートルほどの、怪力の芸人だった。 | [Giovanni Battista Belzoni](https://en.wikipedia.org/wiki/Giovanni_Battista_Belzoni) | [Public domain（PD-Art。作者のクルックシャンクは1878年没）](https://commons.wikimedia.org/wiki/File:Portrait_of_Belzoni_as_the_Strong_Man.jpg) |
| バルビッラ | 人物 | ローマ帝国の女性詩人。祖父は、エジプト長官を務めた学者だった。 | [Julia Balbilla](https://en.wikipedia.org/wiki/Julia_Balbilla) | [Public domain（PD-old。レプシウスは1884年没）](https://commons.wikimedia.org/wiki/File:Griechische_Inschriften_No._107-118-_Westl._Theben_(Western_Thebes)._Koloss_des_Memnon_(Amenophis_III)_(NYPL_b14291191-44309).jpg) |
| ハドリアヌス | 人物 | ローマ皇帝。130年のナイルの旅で愛した青年を失い、その名の町を建てた。 | [Hadrian](https://en.wikipedia.org/wiki/Hadrian) | [Public domain（撮影者 Jastrow が著作権を放棄）](https://commons.wikimedia.org/wiki/File:Bust_Hadrian_Musei_Capitolini_MC817.jpg) |
| ラージーン | 人物 | マムルーク朝のスルタン。買われた兵士の出で、ギリシャ系とする説が多い。 | [Lajin](https://en.wikipedia.org/wiki/Lajin) | [CC0 1.0](https://commons.wikimedia.org/wiki/File:Gold_dinar_of_Lajin.jpg) |
| ガウリー | 人物 | マムルーク朝の終わりごろのスルタン。推されて、いやいや王になったとされる。 | [Qansuh al-Ghuri](https://en.wikipedia.org/wiki/Qansuh_al-Ghuri) | [Public domain（PD-Art／PD-old-100）](https://commons.wikimedia.org/wiki/File:Mamluk_Sultan_Al-Ashraf_Qansuh_al-Ghuri_by_Florentine_painter_Cristofano_dell'Altissimo_Galleria_degli_Uffizi.jpg) |
| ナセル | 人物 | 1956年に大統領になり、同じ年、演説でスエズ運河の会社を国のものにした。 | [Gamal Abdel Nasser](https://en.wikipedia.org/wiki/Gamal_Abdel_Nasser) | [Public domain（1890〜1910年ごろの印刷。米国議会図書館は「公表に制限は知られていない」としている）](https://www.loc.gov/item/2017656984/) |
| キャーミット・ルーズベルト | 人物 | アメリカの情報機関CIAの人。1953年のイランの政変で、中心になって動いた。 | [Kermit Roosevelt Jr.](https://en.wikipedia.org/wiki/Kermit_Roosevelt_Jr.) | [Public domain（PD-USGov-CIA。CIA が2014年に公開）](https://commons.wikimedia.org/wiki/File:Kermit_Roosevelt_Jr._in_Tehran_in_1953.jpg) |
| ナギーブ・マフフーズ | 人物 | カイロの下町を書いた作家。アラビア語を母語とする人で初のノーベル文学賞。 | [Press release: The 1988 Nobel Prize in Literature](https://www.nobelprize.org/prizes/literature/1988/press-release/)<br>[Naguib Mahfouz – Facts](https://www.nobelprize.org/prizes/literature/1988/mahfouz/facts/) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:ElDessoukiMahfouz.jpg) |
| ウンム・クルスーム | 人物 | アラブ世界の国民的な歌手。ふつう一晩に二、三曲を、三、四時間かけて歌った。 | [Umm Kulthum](https://en.wikipedia.org/wiki/Umm_Kulthum) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Umm_Kulthum_Museum,_World_Heritage_Day,_Cairo_03.jpg) |
| アーガー・ハーン | 人物 | イスマーイール派の指導者の称号。4世は2025年に亡くなり、アスワンに葬られた。 | [Aga Khan IV](https://en.wikipedia.org/wiki/Aga_Khan_IV) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Aswan_Aga_Khan_Mausoleum_R04.jpg) |
| サラディン | 人物 | アイユーブ朝を開いた王。本名はユースフ。「サラディン」は「信仰の正しさ」の意味。 | [Saladin](https://en.wikipedia.org/wiki/Saladin) | [CC BY-SA 2.5](https://commons.wikimedia.org/wiki/File:Saladin_portrait_from_his_coinage.jpg) |
| ジュメル | 人物 | フランス人。1817年にエジプトへ招かれて渡り、綿の品種に名を残した。 | [Louis Alexis Jumel](https://fr.wikipedia.org/wiki/Louis_Alexis_Jumel)<br>[Egyptian cotton](https://en.wikipedia.org/wiki/Egyptian_cotton) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Starr_070221-4800_Gossypium_barbadense.jpg) |
| カリフ | 人物 | 預言者ムハンマドの後継者の称号。バグダード陥落後、カイロにもカリフが立てられた。 | [Caliphate](https://en.wikipedia.org/wiki/Caliphate) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/457209) |
| スルタン | 人物 | 「力・権威」を意味するアラビア語から来た称号。マムルーク朝の君主も名乗った。 | [Sultan](https://en.wikipedia.org/wiki/Sultan)<br>[Mamluk](https://en.wikipedia.org/wiki/Mamluk) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/444565) |
| マムルーク | 人物 | 「所有された者」の意味。買われた少年が兵士になり、1250年に王になった。 | [Mamluk](https://en.wikipedia.org/wiki/Mamluk) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/416411) |
| マシュラビーヤ | 模様・意匠 | 木の格子で囲んだ張り出し窓。水がめを置くと、通る風が涼しくなる。 | [Mashrabiya](https://en.wikipedia.org/wiki/Mashrabiya) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Mashrabiya_in_al-Ghouryia.jpg) |
| 唐草 | 模様・意匠 | つる草を連ねた模様。特定の植物は写さず、枠の外へ果てしなく続くように描く。 | [Arabesque](https://en.wikipedia.org/wiki/Arabesque) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/444787) |
| アブラク | 模様・意匠 | 色の違う石を交互に積む技。アラビア語で「まだら」を意味する。 | [Ablaq](https://en.wikipedia.org/wiki/Ablaq) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Cairo,_moschea_di_al-muayyad,_intarsi_02.JPG) |
| モスクのランプ | 物 | 油を入れて灯す、ガラスの吊りランプ。コーランの「光の節」を書いた物も多い。 | [Mosque lamp](https://en.wikipedia.org/wiki/Mosque_lamp) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/447002) |
| 書見台 | 物 | 大きなコーランを載せる台。折りたためる台は、モスクの古く貴重な備品の一つ。 | [Qur'an stand, Iran](https://www.prm.ox.ac.uk/node/341671) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/446151) |
| シタデルの時計塔 | 建物 | 鉄でできた時計塔。いちばん上の階には、お茶を飲む部屋がある。 | [Mosque of Muhammad Ali](https://en.wikipedia.org/wiki/Mosque_of_Muhammad_Ali) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:02010_05924_Clock_Tower_in_Great_Mosque_of_Muhammad_Ali_Pasha_at_Cairo_Citadel.jpg) |
| バルキーヤ門 | 建物 | アイユーブ朝の城壁の東の門。門の外の野は、マムルークの馬の競技場だった。 | [Bab al-Barqiyya](https://en.wikipedia.org/wiki/Bab_al-Barqiyya) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Bab_al-barqiyya.jpg) |
| ベシュタク宮殿 | 建物 | マムルーク朝の貴族の館の跡。もとは5階建てで、全部の階に水道があった。 | [Beshtak Palace](https://en.wikipedia.org/wiki/Beshtak_Palace) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Bashtak_palace_exterior.jpg) |
| クレタの女の家 | 建物 | 二軒の古い家をつないだ博物館。映画『007 私を愛したスパイ』の撮影地。 | [Gayer-Anderson Museum](https://en.wikipedia.org/wiki/Gayer-Anderson_Museum) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Gayer-Anderson_Museum_0W11.jpg) |
| アズハル・モスク | 建物 | 新しい都カイロで最初に建ったモスク。名は、預言者の娘の呼び名から来たとされる。 | [Al-Azhar Mosque](https://en.wikipedia.org/wiki/Al-Azhar_Mosque) | [CC BY 2.0](https://commons.wikimedia.org/wiki/File:Al-Azhar_Mosque_(8590203917).jpg) |
| 日干し煉瓦 | 物 | 泥とわらを日に干した煉瓦。古代の建物の多くはこれで、肥料にされた遺跡もある。 | [Mudbrick](https://en.wikipedia.org/wiki/Mudbrick) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/553768) |
| レバノン杉 | 生き物 | 杉の油は、ミイラ作りに使われたと、ギリシャの歴史家ヘロドトスが書いている。 | [Herodotus, Histories 2.87](https://www.perseus.tufts.edu/hopper/text?doc=Perseus:text:1999.01.0126:book=2:chapter=87)<br>[Cedar oil](https://en.wikipedia.org/wiki/Cedar_oil) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Cedrus_libani_-_Lebanon_cedar_01.jpg) |
| パピルス | 生き物 | 茎の芯から紙を作った草。英語の「ペーパー」は、この名から来た。 | [Papyrus](https://en.wikipedia.org/wiki/Papyrus) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/549233) |
| 黄金のマスク | 物 | ツタンカーメン王の金のマスク。十キロ余りの金製で、肩に死者の書の呪文が刻まれた。 | [Mask of Tutankhamun](https://en.wikipedia.org/wiki/Mask_of_Tutankhamun) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Mask_of_Tutankhamun_2003-12-07.jpg) |
| ヘンナ | 物 | 葉の粉で髪や爪を染める植物。古代エジプトでは、ミイラの髪や爪も染めた。 | [Henna](https://en.wikipedia.org/wiki/Henna) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Lawsonia_inermis.jpg) |
| イコン | 物 | 聖人を描いた板の絵。コプトのイコンは、ローマ時代のミイラの肖像画の流れとされる。 | [Coptic art](https://en.wikipedia.org/wiki/Coptic_art) | [Public domain（撮影者が著作権を放棄）](https://commons.wikimedia.org/wiki/File:Coptic_icon_with_an_archangel.jpg) |
| 花崗岩 | 物 | アスワン産の堅い石。オベリスクの切り出しでは、石の玉でたたいて溝を掘った。 | [Unfinished obelisk](https://en.wikipedia.org/wiki/Unfinished_obelisk) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Obelisks_Egyptian_-_Aswan_quarry_with_dolorite_balls_used_to_pound_out_the_pink_granite_slabs.JPG) |
| スイレン | 生き物 | 古代エジプトの「ハス」は実はスイレン。朝開いて夕方閉じるので、太陽の印とされた。 | [Nymphaea nouchali var. caerulea (Blue lotus / Nymphaea caerulea)](https://en.wikipedia.org/wiki/Nymphaea_nouchali_var._caerulea) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Nymphaea_caerulea-20091014-RM-115245.jpg) |
| ナマズ | 生き物 | ナイルには電気を出すナマズがいる。古代エジプトの人は知っていて、墓にも描いた。 | [Electric catfish](https://en.wikipedia.org/wiki/Electric_catfish) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Electric_catfish_in_Mastaba_of_Ti_bas-relief_colour.jpg) |
| ロバ | 生き物 | 五千年以上前のエジプトの遺跡から、飼われていたロバの骨が見つかっている。 | [Donkey](https://en.wikipedia.org/wiki/Donkey) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Donkey_cart_R01.jpg) |
| ラクダ | 生き物 | こぶが一つのラクダ。こぶの中身は水ではなく脂肪で、食べ物がない時の力になる。 | [Dromedary](https://en.wikipedia.org/wiki/Dromedary) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Dromedary_camel_dahab_egypt.jpg) |
| ナツメヤシ | 生き物 | 実はデーツ。古代エジプトでは酒にもされ、今もラマダンの断食明けに最初に食べる。 | [Date palm](https://en.wikipedia.org/wiki/Date_palm) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Date_palm_from_the_tree.jpg) |
| 葦 | 生き物 | ナイルの岸に茂る背の高い草。中が空っぽの茎は、古くから笛の材料になった。 | [Ney](https://en.wikipedia.org/wiki/Ney) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Arundo_donax_005.jpg) |
| ヤグルマギク | 生き物 | 青い野の花。ツタンカーメン王の葬儀の品から、この花を編んだ首飾りが見つかった。 | [Floral collar from Tutankhamun's Embalming Cache (09.184.215)](https://www.metmuseum.org/art/collection/search/548832)<br>[Floral Collar from Tutankhamun's Embalming Cache (09.184.214)](https://www.metmuseum.org/art/collection/search/548831) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Centaurea_cyanus_-_Keila.jpg) |
| 塔門 | 建物 | 神殿の入口の、台形の塔が二つ並んだ門。昔の絵では、長い旗ざおに旗がはためく。 | [Pylon (architecture)](https://en.wikipedia.org/wiki/Pylon_(architecture)) | [CC BY 4.0](https://commons.wikimedia.org/wiki/File:Temple_of_Edfu,_Pylon,_Egypt.jpg) |
| 聖なる池 | 建物 | 神殿の中の池。神官は、神に仕える前に、ここで水浴びをして身を清めた。 | [Temples in ancient Egypt](https://www.ees.ac.uk/temples-in-ancient-egypt) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Templo_de_Karnak,_Luxor,_Egipto,_2022-04-03,_DD_156.jpg) |
| 職人の墓の小さなピラミッド | 建物 | デイル・エル＝メディナの職人は、自分の墓の上に小さなピラミッドを載せた。 | [Deir el-Medina](https://en.wikipedia.org/wiki/Deir_el-Medina) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Site_Deir_El_M%C3%A9dineh_-_Louxor_(EG)_-_2025-12-11_-_133.jpg) |
| 玄室 | 建物 | 王の棺を納める部屋。古代エジプトの人は、これを「金の家」と呼んだ。 | [Mortuary Art and Architecture in the Royal Tombs of New Kingdom Egypt (Roberson)](https://penn.museum/documents/publications/expedition/50-2/Roberson.pdf) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Tutankhamun_KV62_burial_chamber_procession.jpg) |
| 葬祭殿 | 建物 | 王の死後の祭りの神殿。新王国では「百万年の家」と呼ばれ、墓とは離して建てた。 | [Mortuary temple](https://en.wikipedia.org/wiki/Mortuary_temple) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Medinet_Habu_Temple_R01.jpg) |
| 赤いピラミッド | 建物 | スネフェル王の三つ目のピラミッド。地元では「コウモリのピラミッド」とも呼ばれる。 | [Red Pyramid](https://en.wikipedia.org/wiki/Red_Pyramid) | [CC BY 4.0](https://commons.wikimedia.org/wiki/File:Red_Pyramid_at_Dahshur,_Egypt,_2020.jpg) |
| ラメセウム | 建物 | ラムセス2世の葬祭殿。「ラメセウム」の名は、シャンポリオンが1829年に付けた。 | [Ramesseum](https://en.wikipedia.org/wiki/Ramesseum) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Luxor_Ramesseum_R02.jpg) |
| クフ王の船 | 乗り物 | ピラミッドのそばの穴に、千二百あまりの部品に分けて埋められていた、王の船。 | [Khufu ship](https://en.wikipedia.org/wiki/Khufu_ship) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Giza_pyramids_and_Khufu_boat_pit.jpg) |
| 上エジプト | 場所 | ナイルの南の地方。ルクソールやアスワンがあり、古代には白い冠がその印だった。 | [Hedjet](https://en.wikipedia.org/wiki/Hedjet)<br>[Theban Necropolis](https://en.wikipedia.org/wiki/Theban_Necropolis) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/329906) |
| 下エジプト | 場所 | 地中海に近い、三角州の地方。古代には赤い冠がその印だった。 | [Lower Egypt](https://en.wikipedia.org/wiki/Lower_Egypt)<br>[Deshret](https://en.wikipedia.org/wiki/Deshret) | [Public domain（NASA）](https://commons.wikimedia.org/wiki/File:Satellite_picture_of_the_Nile_Delta,_Egypt.jpg) |
| ナイルの西岸と東岸 | 場所 | ルクソールでは、大神殿が東岸に、王家の谷などの墓の地が西岸にある。 | [Theban Necropolis](https://en.wikipedia.org/wiki/Theban_Necropolis)<br>[Thebes, Egypt](https://en.wikipedia.org/wiki/Thebes,_Egypt) | [CC BY 4.0](https://commons.wikimedia.org/wiki/File:Thebes,_Luxor,_Egypt,_Theban_Necropolis_in_Deir_el-Medina.jpg) |
| カデシュ | 場所 | シリアにあった町。ラムセス2世とヒッタイトが史上最大級の戦車戦をしたとされる。 | [Battle of Kadesh](https://en.wikipedia.org/wiki/Battle_of_Kadesh)<br>[Kadesh (Syria)](https://en.wikipedia.org/wiki/Kadesh_(Syria)) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:AbydosR2QadeshBattle-81.jpg) |
| ヒッタイト | 場所 | 今のトルコにあった王国。エジプトと結んだ平和条約は、今に残る最古の条約とされる。 | [Egyptian–Hittite peace treaty](https://en.wikipedia.org/wiki/Egyptian%E2%80%93Hittite_peace_treaty) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Kadesh_Treaty,_written_in_Akkadian._1269_BCE._From_Boğazköy,_Turkey._Clay_tablet._Museum_of_the_Ancient_Orient,_Istanbul,_Turkey.jpg) |
| ヌビア | 場所 | アスワンより南の地方。弓の名手が多く、古代エジプトでは「弓の国」と呼ばれた。 | [Nubia](https://en.wikipedia.org/wiki/Nubia) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Nubian_village_Elephantine_Island.JPG) |
| メンフィス | 場所 | 古王国の都。「エジプト」という国の名は、この町の神殿の名に由来するとされる。 | [Memphis, Egypt](https://en.wikipedia.org/wiki/Memphis,_Egypt) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Sphinx_of_Memphis_2010.jpg) |
| サーマッラー | 場所 | イラクの町。9世紀にカリフが都を置き、らせん形の高い塔が今も立つ。 | [Samarra](https://en.wikipedia.org/wiki/Samarra) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Malwiya_03.jpg) |
| フスタート | 場所 | 641年にアラブ軍が築いた町。将軍の天幕に鳩が卵を産んだ所が選ばれた、と伝わる。 | [Fustat](https://en.wikipedia.org/wiki/Fustat) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:CairoFustatLandscape.jpg) |
| モカッタム | 場所 | カイロの東の岩山。名は「切り離された」の意味で、丘が三つに分かれるからとされる。 | [Mokattam](https://en.wikipedia.org/wiki/Mokattam) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Mokattam_from_Civilization_museum._Cairo,_Egypt.jpg) |
| トゥーラ | 場所 | カイロ南の石切り場。エジプトで最上の白い石灰岩を、地下のトンネルで切り出した。 | [Tura, Egypt](https://en.wikipedia.org/wiki/Tura,_Egypt) | [Public domain（PD-old。レプシウスは1884年没）](https://commons.wikimedia.org/wiki/File:Lepsius-Projekt_tw_1-1-52_Tourah.jpg) |
| アレクサンドリア | 場所 | 前331年、アレクサンドロス大王が築いた港町。世界の七不思議の灯台が立っていた。 | [Alexandria](https://en.wikipedia.org/wiki/Alexandria)<br>[Citadel of Qaitbay](https://en.wikipedia.org/wiki/Citadel_of_Qaitbay) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Alexandria_-_Citadel_of_Qaitbay_from_the_Corniche.JPG) |
| ペルシア | 場所 | 今のイランにあった大帝国。前525年から百二十年ほど、エジプトを治めた。 | [Twenty-seventh Dynasty of Egypt](https://en.wikipedia.org/wiki/Twenty-seventh_Dynasty_of_Egypt) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Persepolis_stairs_of_the_Apadana_relief.jpg) |
| オスマン帝国 | 場所 | トルコの大帝国。1517年から、エジプトを州として治めた。 | [Ottoman Egypt](https://en.wikipedia.org/wiki/Ottoman_Egypt) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Mosque_of_Muhammad_Ali,_Cairo_Citadel.jpg) |
| ダウンタウン | 場所 | 19世紀、当時の統治者がパリを手本に造った中心街。「ナイルのパリ」と呼ばれた。 | [Downtown Cairo](https://en.wikipedia.org/wiki/Downtown_Cairo) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Cairo_-_Downtown_-_Talaat_Harb_Square.JPG) |
| 値切り | 習わし | エジプトの市場には、決まった値段のない品が多い。言い値から交渉するのが習わし。 | [Haggling in Egypt](http://www.alternativeegypt.com/Money/Haggling-in-Egypt.html)<br>[Bargaining (Haggling)](https://en.wikipedia.org/wiki/Bargaining) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Khan_el-Khalili_souk,_Cairo_66.jpg) |
| モスクで靴を脱ぐ | 習わし | モスクでは靴を脱いで入る。祈りのじゅうたんを、外の土やほこりで汚さないため。 | [Praying in shoes inside mosques](https://www.dar-alifta.org/en/fatwa/details/8355/) | [CC BY-SA 2.0](https://commons.wikimedia.org/wiki/File:Flickr_-_archer10_(Dennis)_-_Egypt-13A-042.jpg) |
| ラマダン | 習わし | 断食の月。月の暦なので、毎年10日ほど早まり、やがて季節を一周する。 | [Ramadan](https://en.wikipedia.org/wiki/Ramadan) | [CC BY 4.0](https://commons.wikimedia.org/wiki/File:Ramadan_lighting_in_Alexandria_01.jpg) |
| オペト祭 | 習わし | アメン神がカルナックから神殿を訪ねる祭り。日数は11日から27日に延びた。 | [Opet Festival](https://en.wikipedia.org/wiki/Opet_Festival) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Luxor_Dromos_R03.jpg) |
| エジプト・ポンド | 習わし | 1ポンドは100ピアストル。昔は、その千分の一の「ミリーム」という単位もあった。 | [Egyptian pound](https://en.wikipedia.org/wiki/Egyptian_pound) | [CC BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Egyptian_pound_001.JPG) |
| セド祭 | 習わし | 王の力を新しくする祭り。ラムセス2世は、十回以上も開いた。 | [Ramesses II](https://en.wikipedia.org/wiki/Ramesses_II)<br>[Sed festival](https://en.wikipedia.org/wiki/Sed_festival) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/548209) |
| 自転車のパン配達 | 習わし | カイロでは、焼きたてのパンを頭の上の大きな板に載せ、自転車で配る人がいる。 | [Delivering Bread in Cairo Is a Balance of Life and Death](https://www.vice.com/en/article/delivering-bread-in-cairo-is-a-balance-of-life-and-death) | [CC BY-SA 2.0](https://commons.wikimedia.org/wiki/File:2008_bread_Cairo_3155462679.jpg) |
| リク | 音楽 | エジプトのタンバリン。ウードなどと並ぶ、古典音楽の楽団「タクト」の楽器。 | [Arabic music](https://en.wikipedia.org/wiki/Arabic_music)<br>[Riq (Tambourine), Egyptian, late 19th century, 89.4.323](https://www.metmuseum.org/art/collection/search/500950) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/500950) |
| 竪琴弾きの歌 | 音楽 | 墓の壁やパピルスに残る歌の仲間。竪琴を弾く人の絵が添えられ、その名がついた。 | [Harper's Songs](https://en.wikipedia.org/wiki/Harper%27s_Songs) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/546194) |
| 古代の恋の歌 | 音楽 | 3000年以上前のパピルスに残る恋の歌。恋人を「兄さん」「姉さん」と呼ぶ。 | [Egyptian Love Poetry, Ancient](https://faculty.washington.edu/snoegel/PDFs/articles/noegel-egyptian-love-poetry-2006.pdf) | [CC0 1.0](https://commons.wikimedia.org/wiki/File:Papyrus_with_some_love_poems_known_as_'Songs_from_the_Grove'_on_the_recto_and_several_administrative_texts_on_the_verso_-_Museo_Egizio_Turin_C_1966_p01.jpg) |
| アエーシ | 食べ物 | エジプトの丸く平たいパン。高い熱で焼くと大きくふくらみ、割ると中が袋になる。 | [Egyptian cuisine (Bread)](https://en.wikipedia.org/wiki/Egyptian_cuisine) | [CC BY 2.0](https://commons.wikimedia.org/wiki/File:Eish_baladi.jpg) |
| カルカデ | 食べ物 | ハイビスカスの赤いお茶。熱くても冷たくても飲み、結婚の祝いの乾杯にも使う。 | [Hibiscus tea](https://en.wikipedia.org/wiki/Hibiscus_tea) | [CC BY 3.0](https://commons.wikimedia.org/wiki/File:Karkadeh,Cairo_souq.jpg) |
| ターメイヤ | 食べ物 | そら豆の揚げ団子。ひよこ豆で作るファラフェルは、これが元になったとされる。 | [Falafel](https://en.wikipedia.org/wiki/Falafel) | [CC BY 2.0](https://commons.wikimedia.org/wiki/File:Falafels_frying_in_egypt.jpg) |
| サトウキビジュース | 食べ物 | サトウキビを搾った甘いジュース。エジプトでは「アサブ」。ミニヤ産が最上とされる。 | [Sugarcane juice (Egypt)](https://en.wikipedia.org/wiki/Sugarcane_juice) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:EgFoodSugarCane.jpg) |
| 水たばこ | 物 | 水をくぐらせた煙を吸う、たばこ。「シーシャ」は、ペルシア語の「ガラスの器」が元。 | [Hookah](https://en.wikipedia.org/wiki/Hookah) | [CC BY-SA 2.0](https://commons.wikimedia.org/wiki/File:Shisha_in_a_Cairo_market_(2715600240).jpg) |
| エジプトの紅茶 | 食べ物 | エジプトの国民的な飲み物。客に出すお茶には、「義務」というあだ名がある。 | [Egyptian cuisine (Tea)](https://en.wikipedia.org/wiki/Egyptian_cuisine) | [CC BY 2.0](https://commons.wikimedia.org/wiki/File:Mint_Tea_at_El_Fishawy's.jpg) |
| 古代のビール | 食べ物 | 麦で作る、毎日の飲み物。古代エジプトでは、お金の代わりにも使われた。 | [Egyptian cuisine (Ancient)](https://en.wikipedia.org/wiki/Egyptian_cuisine) | [CC0 1.0（メトロポリタン美術館のオープンアクセス）](https://www.metmuseum.org/art/collection/search/544258) |
| 黒コショウ | 食べ物 | インド南西部の海岸が故郷の香辛料。熟す前の緑の実をゆでて干すと、黒くなる。 | [Black pepper](https://en.wikipedia.org/wiki/Black_pepper) | [CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Black_Pepper_(Piper_nigrum)_fruits.jpg) |
