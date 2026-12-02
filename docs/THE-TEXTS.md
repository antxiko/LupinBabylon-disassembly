# The texts

All the texts in the cartridge are the words of **the woman from Babylon**, in Japanese (hiragana and katakana),
plus the few of the marker. There are no more: the rest (STAGE, START, CONTINUE, GAME OVER) are tiles of the
pictures.

Each text is a p02:8577 record in bank 2: the window (19 letters wide, 3 lines) and all its rows; each line has
another row above it with the ゛ and ゜ that go over its letters. The window rises one line at each step
(p02:8689). The letters are those of bank 12 (70h-9Fh hiragana, A0h-CFh katakana; see
[The graphics](THE-GRAPHICS.html)). `tools/formatos.py` (ficha_texto, lineas_texto) takes them out of the ROM and
joins them.

## The intro (p02:91F5)

> あなたがルパンね。わたし、バビロンのおうごんを、てにいれたいの。そのためには、せかいじゅうにちらばっている、7つのロゼッタ・ストーンがひつようなの。おねがい、ルパン、わたしのために、ロゼッタ・ストーンをさがしてほしいの。

*"So you're Lupin. I want to get hold of the gold of Babylon. For that I need the 7 Rosetta stones scattered around the world. Please, Lupin, find the Rosetta stones for me."*

## After stage 1 (p02:9306)

> ルパン、あなたのうごきをしって、マフィアのマルチアーノいっかが、ロゼッダ・ストーンをねらいはじめたわ。かれらは、さきまわりして、さばくへむかったらしいの。いそいで、ルパン。

*"Lupin, the Maruchiano mafia family has found out what you are doing and is after the Rosetta stones too. It seems they got ahead and are heading for the desert. Hurry, Lupin."*

(ロゼッダ, with ゛: a typo in the game, see [Curiosities](CURIOSITIES.html).)

## After stage 2 (p02:93CB)

> このさきのどうくつは、バビロンのいせきにつながっているの。どうくつでは、とてもおそろしいことが、あなたをまちうけている。そんなきがするの。きをつけてルパン、きをつけて・・。

*"The cave ahead leads to the ruins of Babylon. Something terrible is waiting for you in the cave. I have that feeling. Be careful, Lupin, be careful..."*

## After stage 3 (p02:9490)

> このむこうが、バビロンのいせきよ。わたしはここで、ながいねむりについていたの。そして、76ねんにいちど、ハレーすいせいが、ちきゅうにちかづくたびに、わたしはめざめて、せかいをさまようの。

*"Over there are the ruins of Babylon. This is where I was sleeping a very long sleep. And once every 76 years, every time Halley's comet comes close to the Earth, I wake up and wander the world."*

## After stage 4 (p02:9555)

> ルパン、ここは、つきのかみ「ナンナル」のしんでんよ。ロゼッタ・ストーンはあと3つ、バビロンのおうごんのなぞがあきらかになるのは、もうすぐよ。でも・・。

*"Lupin, this is the temple of the moon god, Nannar. There are 3 Rosetta stones left: the mystery of the gold of Babylon will soon be revealed. But..."*

## After stage 5 (p02:95F4)

> マルチアーノはニューヨークにかえっていったわ。のこされたロゼッタ・ストーンのありかをしったらしいの。ルパン、マルチアーノのあとをおいかけて

*"Maruchiano has gone back to New York. It seems he knows where the remaining Rosetta stones are. Lupin, go after Maruchiano"*

## After stage 6 (p02:9693)

> ロゼッタ・ストーンはあとひとつ。でも、いそがなければ、ハレーすいせいがいってしまうわ。もしそうなったら、わたしは、また76ねん、またなければならないの。おねがいルパン。わたしをたすけて。

*"Only one Rosetta stone left. But if you don't hurry, Halley's comet will leave. And if it does, I will have to wait another 76 years. Please, Lupin. Help me."*

## The ending (p02:9758)

> ありがとう、ルパン。あなたをあいしているわ。でも、バビロンのおうごんが、わたしをむかえにやってきた・・。わたしは、じぶんがうまれたほしに、かえらなければならないの。さよなら、ルパン。あなたを、あいさなければよかった・・。さよなら、さよなら・・。

*"Thank you, Lupin. I love you. But the gold of Babylon has come for me... I must go back to the star where I was born. Goodbye, Lupin. I wish I had never fallen in love with you... Goodbye, goodbye..."*

## The marker (p01:728D, 7299, 729D)

`STAGE・` and `LIFE` (FE goes to the next line), `GUM` and `$・000000`: the same letters of bank 12; the digits are
F7h (0) and EEh-F6h (1-9), at p01:71A6.
