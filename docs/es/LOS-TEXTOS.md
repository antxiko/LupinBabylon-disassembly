# Los textos

Todos los textos del cartucho son las palabras de **la mujer de Babilonia**, en japonés (hiragana y katakana), y
los pocos del marcador. No hay más: lo que falta (STAGE, START, CONTINUE, GAME OVER) son losetas de las imágenes.

Cada texto es una ficha de p02:8577 en el banco 2: la ventana (19 letras de ancho, 3 líneas) y todas sus filas;
cada línea lleva encima otra fila con los ゛ y ゜ que van sobre sus letras. La ventana va subiendo una línea en
cada paso (p02:8689). Las letras son las del banco 12 (70h-9Fh hiragana, A0h-CFh katakana; ver
[Los gráficos](LOS-GRAFICOS.html)). `tools/formatos.py` (ficha_texto, lineas_texto) los saca de la ROM y los junta.

## La presentación (p02:91F5)

> あなたがルパンね。わたし、バビロンのおうごんを、てにいれたいの。そのためには、せかいじゅうにちらばっている、7つのロゼッタ・ストーンがひつようなの。おねがい、ルパン、わたしのために、ロゼッタ・ストーンをさがしてほしいの。

*«Así que tú eres Lupin. Quiero hacerme con el oro de Babilonia. Para eso necesito las 7 Rosetas que hay
repartidas por el mundo. Por favor, Lupin, busca las Rosetas por mí.»*

## Al acabar la fase 1 (p02:9306)

> ルパン、あなたのうごきをしって、マフィアのマルチアーノいっかが、ロゼッダ・ストーンをねらいはじめたわ。かれらは、さきまわりして、さばくへむかったらしいの。いそいで、ルパン。

*«Lupin, la familia mafiosa de los Maruchiano se ha enterado de lo que haces y va también a por las Rosetas. Parece
que se han adelantado y van hacia el desierto. Date prisa, Lupin.»* (ロゼッダ, con ゛: una errata del juego, ver
[Curiosidades](CURIOSIDADES.html).)

## Al acabar la fase 2 (p02:93CB)

> このさきのどうくつは、バビロンのいせきにつながっているの。どうくつでは、とてもおそろしいことが、あなたをまちうけている。そんなきがするの。きをつけてルパン、きをつけて・・。

*«La cueva que hay más adelante lleva a las ruinas de Babilonia. En la cueva te espera algo terrible. Tengo esa
sensación. Ten cuidado, Lupin, ten cuidado...»*

## Al acabar la fase 3 (p02:9490)

> このむこうが、バビロンのいせきよ。わたしはここで、ながいねむりについていたの。そして、76ねんにいちど、ハレーすいせいが、ちきゅうにちかづくたびに、わたしはめざめて、せかいをさまようの。

*«Ahí delante están las ruinas de Babilonia. Aquí dormía yo un sueño muy largo. Y una vez cada 76 años, cada vez
que el cometa Halley se acerca a la Tierra, me despierto y vago por el mundo.»*

## Al acabar la fase 4 (p02:9555)

> ルパン、ここは、つきのかみ「ナンナル」のしんでんよ。ロゼッタ・ストーンはあと3つ、バビロンのおうごんのなぞがあきらかになるのは、もうすぐよ。でも・・。

*«Lupin, este es el templo del dios de la luna, Nannar. Quedan 3 Rosetas: pronto se desvelará el misterio del oro
de Babilonia. Pero...»*

## Al acabar la fase 5 (p02:95F4)

> マルチアーノはニューヨークにかえっていったわ。のこされたロゼッタ・ストーンのありかをしったらしいの。ルパン、マルチアーノのあとをおいかけて

*«Maruchiano ha vuelto a Nueva York. Parece que sabe dónde están las Rosetas que quedan. Lupin, síguele»*

## Al acabar la fase 6 (p02:9693)

> ロゼッタ・ストーンはあとひとつ。でも、いそがなければ、ハレーすいせいがいってしまうわ。もしそうなったら、わたしは、また76ねん、またなければならないの。おねがいルパン。わたしをたすけて。

*«Solo queda una Roseta. Pero si no te das prisa, el cometa Halley se irá. Y si se va, tendré que esperar otros 76
años. Por favor, Lupin. Ayúdame.»*

## El final (p02:9758)

> ありがとう、ルパン。あなたをあいしているわ。でも、バビロンのおうごんが、わたしをむかえにやってきた・・。わたしは、じぶんがうまれたほしに、かえらなければならないの。さよなら、ルパン。あなたを、あいさなければよかった・・。さよなら、さよなら・・。

*«Gracias, Lupin. Te quiero. Pero el oro de Babilonia ha venido a buscarme... Tengo que volver a la estrella en la
que nací. Adiós, Lupin. Ojalá no me hubiera enamorado de ti... Adiós, adiós...»*

## El marcador (p01:728D, 7299, 729D)

`STAGE・` y `LIFE` (FE salta de línea), `GUM` y `$・000000`: las mismas letras del banco 12; las cifras son F7h
(el 0) y EEh-F6h (1-9), en p01:71A6.
