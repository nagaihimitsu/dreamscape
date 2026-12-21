INCLUDE modules.ink
-> DONE

// ハトシェプスト女王葬祭殿の場所のファイル。デート「付けひげの命令」だけを置く。

::: memory eg_luxor_date_hatshepsut_memory
title: 付けひげの命令
description: 坂の下の土産物屋で見つけた、紐の付いた付けひげ。上の段の女王の像の前で、像と同じようにひげをあごに当てて、彼女は王として命令を一つ出した。
:::

// デート「付けひげの命令」。ここが何か：西岸の崖の前に三段に建つ、女の人で王になったハトシェプストの葬祭殿。
// 見どころ（歩く順）：中段の柱廊の、プントへの船旅の壁と、向かいの「本当の父は神アメン」の壁 → 上の段の、付けひげを着けた女王の像。コツ：朝6時に開くので、涼しいうちに上る。
// 芯：坂の下の土産物屋の「外国の人は、着けても上に着く前に外す」に、彼女が「わたしがその初めての人になる」と言い返し、上の段で、ひげのまま「王の命令」を一つ出す。
// 1回目の選択で着けたまま上るか（フラグ eg_luxor_beard_dare）が決まり、2回目の選択と組み合わせて、帰り道の主人とのやりとりが変わる。
=== eg_luxor_date_hatshepsut ===
# scene
# title: 付けひげの命令
# when: count luxor_stories >= 1
# hint: ルクソールで観光の話を一つ終えたら
# on_done: count dates
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
# term: eg_term_mortuary_temple
ナイルの西岸。切り立った崖の前に、白い神殿が三段に重なって建っていた。まん中を、長い坂がまっすぐ上っていく。
# speaker: heroine
# term: eg_term_hatshepsut
ここがハトシェプスト女王葬祭殿。三千五百年くらい前に、女の人で王さまになったハトシェプストの神殿だよ
# speaker: heroine
# emotion: teasing
見たいのは二つ。中段の、遠い国への船旅の壁と、いちばん上の、女王さまの像
# speaker: heroine
朝の六時から開いてるんだって。崖が日差しを跳ね返す前の、涼しいうちに上ろうね
# speaker: narrator
# photo: eg_album_l069 # photo_caption: 籠いっぱいの、ファラオの付けひげ
坂の下の土産物屋の店先には籠が一つあって、紐の付いた、細く編んだ黒いひげが何本も入っていた。
# speaker: eg_luxor_beard_seller
ファラオのひげ、どうだい。着ければ、十秒で王さまになれるよ
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_luxor_date_hatshepsut_027
ひげ……？
# speaker: eg_luxor_beard_seller
# term: eg_term_false_beard
ひげは王さまの印さ。女王さまも着けてたんだ。上の段の像を見てきな。ちゃんと、あごに着けてるから
# speaker: eg_luxor_beard_seller
……まあ、外国の人は、買っても着けないけどね。着けたとしても、上に着く前に外しちまう
# speaker: narrator
# photo: eg_album_l070 # photo_caption: ひげと坂を見比べて、笑いかけた口もと
彼女は、籠のひげと長い坂を順番に見た。口もとが、もう笑いかけている。
# speaker: heroine
# emotion: teasing
じゃあ、わたしがその初めての人になる。ひげを着けたまま上まで行って、着けたまま戻ってくるから
# speaker: eg_luxor_beard_seller
おもしろい。一本、貸してやるよ。……どうせ坂の途中で、返しに戻ってくるだろうけどね
{ romance_stage >= 3:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    # voice: eg_luxor_date_hatshepsut_031
    言っちゃった。……止めないの？
- else:
    # speaker: heroine
    # reaction: heroine,shy,sweat
    言っちゃった……。ほんとにやる？
}
* [「言ったんだから、やろう」 # option: first_wanted]
    # profile: bold
    # set: eg_luxor_beard_dare
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        そこで背中を押すんだ……。押されると、かえって照れちゃうんだけど
    - else:
        # speaker: heroine
        # emotion: happy
        言ったね？　じゃあ、やる。言い出したのは、わたしだし
    }
    # speaker: narrator
    # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳にかける
    彼女はひげの紐を自分で耳にかけ、あごの下で、きゅっと位置を直した。
* [「着けて上るのはやめて、ひげは買おう」 # option: first_made]
    # profile: honest
    # money: -50
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # emotion: worried
        やめるの？　……言い出したのは、わたしなのに。いいよ、今日は買うだけにしてあげる。でも、上で一回は当ててみるからね
    - else:
        # speaker: heroine
        # emotion: smile
        うん、それがいい。言ってはみたけど、上までずっと着けてるのは、ちょっと大変だもん
    }
    # speaker: eg_luxor_beard_seller
    買った人は、たいてい着けないんだよな。……まあ、いいさ
* [「本当に、やりたい？」 # option: first_ask]
    # profile: attentive
    # set: eg_luxor_beard_dare
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        そう聞かれると、迷っちゃう……。止めてくれるかと思ったのに
    - else:
        # speaker: heroine
        やりたい。……ひげを着けたまま、上まで行きたい
    }
    # speaker: narrator
    # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳にかける
    彼女は自分でひげの紐を耳にかけた。店の主人が「一人目だ」というように、指を一本立てて笑った。
-
{ cond("flag eg_luxor_beard_dare"):
    # speaker: heroine
    これ、編んだ毛のところがちくちくする。……でも、ここで外したら、言い出したわたしが格好悪いもん
- else:
    # speaker: heroine
    手に持ってるだけでも、編んだ毛がちくちくする。……女王さまのひげも、ちくちくしたのかな
}
# speaker: narrator
坂を上りきって中段の柱廊に入ると、日陰の壁に、船と、見慣れない国の景色が彫られていた。
# speaker: heroine
これが船旅の壁。女王さまは、プントっていう遠い国へ船を出したの。今のエリトリアのあたりだと考えられてるんだって
# speaker: heroine
# reaction: heroine,surprised,sparkle
ほら、向こうの国の人たちと、その家。持って帰った宝物や、珍しい動物まで描いてある
# speaker: narrator
# photo: eg_album_l074 # photo_caption: 女王が自分を売り込んだ壁
向かいの壁にも、人の姿と文字が、びっしり彫られていた。
# speaker: heroine
# emotion: teasing
# term: eg_term_amun
こっちは売り込みの壁。「父の王に跡継ぎに選ばれた。それに、本当の父は神さまのアメンだ」って書いてあるんだって
# speaker: heroine
冒険の自慢と、王さまになっていい理由が、向かい合わせ。……念には念を入れたんだね
# speaker: narrator
いちばん上の段まで上ると、柱の前に女王の像が並んでいた。腕を胸の前で組み、あごの先に細く長いひげを着けている。
# speaker: heroine
# reaction: heroine,surprised,exclamation
ほんとだ。ひげ、着けてる
{ cond("flag eg_luxor_beard_dare"):
    # speaker: narrator
    # photo: eg_album_l075 # photo_caption: 像と同じように、腕を組む
    彼女は、ひげを着けたまま、像と同じように腕を組んだ。
- else:
    # speaker: narrator
    # photo: eg_album_l075 # photo_caption: 像と同じように、腕を組む
    彼女は、像と同じように腕を組み、手の中のひげを、そっとあごに当てた。
}
# speaker: heroine
# emotion: teasing
# local_word: eg_cairo_word_karkade
# voice: eg_luxor_date_hatshepsut_046
# term: eg_term_karkade
……こほん。王の命令です。帰りに、冷たいカルカデを飲みます
# speaker: narrator
# photo: eg_album_l078 # photo_caption: 腕を組んで「王の命令です」
言ってから、彼女は腕をほどいた。耳が少し赤くなっている。
# speaker: heroine
ねえ。今の命令、ひげを外して、もう一回言ったほうがいい？
* [「ひげのままでいい」 # option: second_decide]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        それだと、ずっとひげに言わせることになっちゃう。……言いたいことを、ひげのせいにしてるみたい
    - else:
        # speaker: heroine
        # emotion: teasing
        じゃあ、今日は一日、王さまでいる。命令がどんどん増えても、知らないよ
    }
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、土産物屋の主人が、彼女のあごを見て、両手を空へ突き上げた。
        # speaker: eg_luxor_beard_seller
        着けたまま戻ってきた！　外国の人では、初めてだ。……返さなくていいよ。その顔で町を歩いてもらうほうが、うちの売り込みになる
    - else:
        # speaker: narrator
        彼女はひげの紐を耳にかけて、そのまま坂を下りた。
        # speaker: eg_luxor_beard_seller
        買った人が、本当に着けて下りてきた。……こんなのは初めてだ
    }
    # speaker: narrator
    # photo: eg_album_l080 # photo_caption: ひげの先が、グラスに浸かった
    角の売店で、冷たいカルカデを二つ買った。彼女はひげを着けたまま飲もうとして、ひげの先をグラスに浸してしまった。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    ……王さまって、不便だね
* [「ひげなしで聞きたい」 # option: second_unknown]
    # profile: honest
    # speaker: narrator
    # photo: eg_album_l081 # photo_caption: ひげを手の中に握って
    彼女はひげをあごから離して、手の中に握った。
    { romance_result == "negative":
        # speaker: heroine
        冷たいカルカデ、飲みたい。……声は小さいけど、ひげなしで言ったよ
    - else:
        # speaker: heroine
        # reaction: heroine,shy,blush
        冷たいカルカデ、飲みたい。……あなたと。……ひげなしで言ったら、最後の一言が勝手に付いちゃった
    }
    # speaker: narrator
    # photo: eg_album_l082 # photo_caption: 指を二本立てて、カルカデを頼む
    坂の下の角の売店で、彼女は自分から指を二本立てて、冷たいカルカデを頼んだ。
* [「僕にも、何か命令して」 # option: second_doubt]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        命令されたいの？　……変なの。じゃあ、帰りの坂は、あなたがこのひげを着けて
    - else:
        # speaker: heroine
        # emotion: happy
        じゃあ、命令。帰りの坂は、あなたがこのひげを着けて。……わたしは後ろから見てるから
    }
    # speaker: narrator
    彼女は、そのひげの紐を、こちらの耳にかけてくれた。
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、店の主人は、こちらのあごを指さして、しばらく考えこんだ。
        # speaker: eg_luxor_beard_seller
        着けたまま戻ってはきた。……でも、着けてる人が替わってる。こういうときは、どうなるんだ
        # speaker: heroine
        # reaction: heroine,teasing,music
        王さまの命令で、家来が着けたんです。だから、王さまが着けたのと同じですよね
    - else:
        # speaker: narrator
        坂の下に戻ると、店の主人は、こちらのあごを見て、腹を抱えて笑った。女の人が買ったひげを、男の人が着けて下りてきたのだ。
    }
    # speaker: narrator
    角の売店で、彼女は冷たいカルカデを二つ頼んだ。一つを、ひげを着けたこちらの前に置く。家来の分らしい。
-
# speaker: narrator
# photo: eg_album_l085 # photo_caption: 冷たいグラスを手に、葬祭殿を振り返る
冷たいグラスを手に、彼女は一度だけ、葬祭殿を振り返った。
{ romance_stage >= 3:
    # speaker: heroine
    # emotion: smile
    王の命令、一つ目はかなったね。……二つ目は、まだ考えてない。次は、ひげなしでも言えるような命令にする
- else:
    # speaker: heroine
    # emotion: smile
    王の命令、一つ目はかなったね。……二つ目は、何にしようかな
}
-> END
