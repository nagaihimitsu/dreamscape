INCLUDE modules.ink
-> DONE

// ハトシェプスト女王葬祭殿の場所のファイル。デート「付けひげの命令」だけを置く。

::: memory eg_luxor_date_hatshepsut_memory
title: 付けひげの命令
description: 坂の下の土産物屋で見つけた、紐の付いた付けひげ。上の段の女王の像の前で、像と同じようにひげをあごに当てて、彼女は王として命令を一つ出した。
:::

// デート「付けひげの命令」。坂の下の土産物屋の主人の「外国の人は、着けても上に着く前に外す」に、彼女が「わたしがその初めての人になる」と言い返す。
// 小話は二つ：付けひげは王の印（女王の像もひげを着けている）、壁には「本当の父は神アメン」と自分を売り込む文。上の段で、彼女はひげのまま「王の命令」を一つ出す。
// 1回目の選択で着けたまま上るか（フラグ eg_luxor_beard_dare）が決まり、2回目の選択と組み合わせて、帰り道の主人とのやりとりが変わる。
=== eg_luxor_date_hatshepsut ===
# scene
# title: 付けひげの命令
# when: count luxor_stories >= 1
# hint: ルクソールで観光の話を一つ終えたら
# on_done: count dates
# background: eg_bg_luxor_hatshepsut
# speaker: narrator
# term: eg_term_hatshepsut
# term: eg_term_mortuary_temple
ナイルの西岸の、切り立った崖の前に、白い神殿が三段に重なって建っている。ハトシェプスト女王葬祭殿。三千五百年ほど前、王妃から王（ファラオ）になった女の人が、自分を祀らせるために建てた神殿だ。
# speaker: narrator
# photo: eg_album_l069 # photo_caption: 籠いっぱいの、ファラオの付けひげ
まん中を、長い坂がまっすぐ上っていく。坂の下の土産物屋の店先には籠が一つあって、紐の付いた、細く編んだ黒いひげが何本も入っていた。
# speaker: eg_luxor_beard_seller
ファラオのひげ、どうだい。着ければ、十秒で王さまになれるよ
# speaker: heroine
# reaction: heroine,surprised,question
# voice: eg_luxor_date_hatshepsut_027
ひげ……？
# speaker: eg_luxor_beard_seller
# term: eg_term_false_beard
ひげは王さまの印さ。女王さまも着けてたんだ。上の段の像を見てきな。ちゃんと、あごに着けてるから
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_date_hatshepsut_028
売り込みが上手ですね
# speaker: eg_luxor_beard_seller
上の女王さまには、かなわないよ。……まあ、外国の人は、買っても着けないけどね。着けたとしても、上に着く前に外しちまう
# speaker: narrator
# photo: eg_album_l070 # photo_caption: ひげと坂を見比べて、笑いかけた口もと
彼女は、籠のひげと長い坂を順番に見た。口もとが、もう笑いかけている。
# speaker: heroine
# emotion: teasing
# voice: eg_luxor_date_hatshepsut_030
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
    # voice: eg_luxor_date_hatshepsut_032
    言っちゃった……。ほんとにやる？
}
* [「言ったんだから、やろう」 # option: first_wanted]
    # profile: bold
    # set: eg_luxor_beard_dare
    # memory: eg_luxor_date_hatshepsut_memory
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_luxor_date_hatshepsut_033
        そこで背中を押すんだ……。押されると、かえって照れちゃうんだけど
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: eg_luxor_date_hatshepsut_034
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
        # voice: eg_luxor_date_hatshepsut_035
        やめるの？　……言い出したのは、わたしなのに
    - else:
        # speaker: heroine
        # emotion: smile
        # voice: eg_luxor_date_hatshepsut_036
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
        # voice: eg_luxor_date_hatshepsut_037
        そう聞かれると、迷っちゃう……。止めてくれるかと思ったのに
    - else:
        # speaker: heroine
        # voice: eg_luxor_date_hatshepsut_038
        やりたい。……ひげを着けたまま、上まで行きたい
    }
    # speaker: narrator
    # photo: eg_album_l071 # photo_caption: ひげの紐を、自分で耳にかける
    彼女は自分でひげの紐を耳にかけた。店の主人が「一人目だ」というように、指を一本立てて笑った。
-
# speaker: narrator
長いまっすぐな坂を上っていく。崖に照り返した日差しが、横からも当たる。
{ cond("flag eg_luxor_beard_dare"):
    # speaker: heroine
    # voice: eg_luxor_date_hatshepsut_040
    これ、編んだ毛のところがちくちくする。……でも、ここで外したら、言い出したわたしが格好悪いもん
- else:
    # speaker: heroine
    # voice: eg_luxor_date_hatshepsut_041
    これ、編んだ毛のところがちくちくする。……女王さまのひげも、ちくちくしたのかな
}
# speaker: narrator
# photo: eg_album_l074 # photo_caption: 女王が自分を売り込んだ壁
中段の柱廊の壁には、人の姿と文字が、びっしり彫られていた。
# speaker: heroine
# emotion: teasing
# term: eg_term_amun
これが、お店の人が言ってた売り込みの壁だね。「本当のお父さんは神さまのアメンだ」って書いてあるんだって。……王さまになるのに、念には念を入れたんだ
# speaker: narrator
いちばん上の段まで上ると、柱の前に女王の像が並んでいた。腕を胸の前で組み、あごの先に細く長いひげを着けている。
# speaker: heroine
# reaction: heroine,surprised,exclamation
# voice: eg_luxor_date_hatshepsut_044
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
# speaker: narrator
# photo: eg_album_l076 # photo_caption: 自分のあごをつまむ、年配の女の人
通りかかった年配の女の人が、それを見て、声を出して笑った。それから自分のあごを指でつまんで、大きくうなずいてみせた。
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
# voice: eg_luxor_date_hatshepsut_047
ねえ。今の命令、ひげを外して、もう一回言ったほうがいい？
* [「ひげのままでいい」 # option: second_decide]
    # profile: provocative
    { romance_result == "negative":
        # speaker: heroine
        # emotion: serious
        # voice: eg_luxor_date_hatshepsut_048
        それだと、ずっとひげに言わせることになっちゃう。……言いたいことを、ひげのせいにしてるみたい
    - else:
        # speaker: heroine
        # emotion: teasing
        # voice: eg_luxor_date_hatshepsut_049
        じゃあ、今日は一日、王さまでいる。命令がどんどん増えても、知らないよ
    }
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、土産物屋の主人が、彼女のあごを見て、両手を空へ突き上げた。
        # speaker: eg_luxor_beard_seller
        着けたまま戻ってきた！　外国の人では、初めてだ。……返さなくていいよ。その顔で町を歩いてもらうほうが、うちの売り込みになる
    - else:
        # speaker: narrator
        彼女は、手に持っていたひげの紐を、ようやく耳にかけた。坂の下に戻ると、土産物屋の主人が目を丸くした。
        # speaker: eg_luxor_beard_seller
        買った人が、本当に着けて下りてきた。……こんなのは初めてだ
    }
    # speaker: narrator
    # photo: eg_album_l080 # photo_caption: ひげの先が、グラスに浸かった
    角の売店で、冷たいカルカデを二つ買った。彼女はひげを着けたまま飲もうとして、ひげの先をグラスに浸してしまった。
    # speaker: heroine
    # reaction: heroine,exasperated,sweat
    # voice: eg_luxor_date_hatshepsut_050
    ……王さまって、不便だね
* [「ひげなしで聞きたい」 # option: second_unknown]
    # profile: honest
    { romance_result == "negative":
        # speaker: narrator
        # photo: eg_album_l081 # photo_caption: ひげを手の中に握って
        彼女は少し言いにくそうに、ひげをあごから離して、手の中に握った。
        # speaker: heroine
        # voice: eg_luxor_date_hatshepsut_052
        冷たいカルカデ、飲みたい。……声は小さいけど、ひげなしで言ったよ
    - else:
        # speaker: narrator
        # photo: eg_album_l081 # photo_caption: ひげを手の中に握って
        彼女はひげをあごから離して、手の中に握った。
        # speaker: heroine
        # reaction: heroine,shy,blush
        冷たいカルカデ、飲みたい。……あなたと。……ひげなしで言ったら、最後の一言が勝手に付いちゃった
    }
    { cond("flag eg_luxor_beard_dare"):
        # speaker: narrator
        坂の下に戻ると、店の主人がにやりとして、手のひらを差し出した。上で外したのは、お見通しらしい。
        # speaker: narrator
        # photo: eg_album_l082 # photo_caption: 指を二本立てて、カルカデを頼む
        ひげを返すと、彼女は角の売店の前に立ち、自分から指を二本立てて、冷たいカルカデを頼んだ。
    - else:
        # speaker: narrator
        # photo: eg_album_l082 # photo_caption: 指を二本立てて、カルカデを頼む
        坂の下の角の売店で、彼女は自分から指を二本立てて、冷たいカルカデを頼んだ。
    }
* [「僕にも、何か命令して」 # option: second_doubt]
    # profile: playful
    { romance_result == "negative":
        # speaker: heroine
        # reaction: heroine,exasperated,sweat
        # voice: eg_luxor_date_hatshepsut_056
        命令されたいの？　……変なの。じゃあ、帰りの坂は、あなたがこのひげを着けて
    - else:
        # speaker: heroine
        # emotion: happy
        # voice: eg_luxor_date_hatshepsut_057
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
        # voice: eg_luxor_date_hatshepsut_058
        王さまの命令で、家来が着けたんです。だから、王さまが着けたのと同じですよね
        # speaker: eg_luxor_beard_seller
        ……口のうまい王さまだ。そのまま家来に着けさせて、町を歩いてくれ。うちの売り込みになる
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
    # voice: eg_luxor_date_hatshepsut_060
    王の命令、一つ目はかなったね。……二つ目は、何にしようかな
}
-> END
