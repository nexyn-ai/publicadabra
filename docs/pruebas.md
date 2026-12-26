# Pruebas

**Castellano** · [English](pruebas.en.md)

Qué se probó, qué pasó y qué no. Las fallas también van acá.

**Al 26-dic-2026.** Las pruebas con una IA se hicieron con Codex, un programa de OpenAI para la terminal. Hay además una con un modelo de Gemini, llamado desde un programa. **No se probó en las apps** de ChatGPT, Claude ni Gemini, que es donde lo va a usar la mayoría.

**Las instrucciones cambiaron después de todas estas pruebas.** Lo que se cambió está en [Cambios sin probar](#cambios-sin-probar). Ninguna prueba con una IA se repitió con el texto de hoy: los resultados de abajo son de versiones anteriores. El control automático sí se corrió con el texto de hoy.

**La versión en inglés no se probó con ninguna IA.** Pasa el control automático y las pruebas del repositorio.

| Prueba | Resultado |
|---|---|
| Las 44 publicaciones de ejemplo pasan el control automático | Pasa |
| El control rechaza 12 publicaciones malas a propósito | Pasa: rechaza las 12, cada una por su motivo |
| Los archivos de `para_tu_ia/` traen todas las reglas que les tocan, cada una con su link | Pasa. Los `liviano_` traen las reglas sin los links |
| No hay datos privados en el repositorio | Pasa |
| De punta a punta: la persona pasa el archivo y un producto, y la IA entrega dos publicaciones | **Pasa,** en 3 mensajes, con dos productos y una sola corrida de cada uno. Después se cambiaron las instrucciones, y esta prueba no se repitió. Las vueltas anteriores están abajo |
| Lo mismo, con un modelo de Gemini | **No pasa.** Entregó las dos publicaciones de cada producto en 3 mensajes, pero con datos que la persona no había dado. El detalle está [abajo](#la-prueba-con-gemini-del-26-dic-2026) |
| La IA avisa si el archivo le llega cortado | Pasa, en una corrida. Con el 40 % del archivo, lo dijo en su primera respuesta y pidió los archivos de una sola página. La persona contestó que no los tenía: entregó dos borradores, avisó que le faltaban las reglas de Tiendanube y la parte de garantía, y no puso límites para esa página |
| Con y sin Publicadabra, el mismo producto | Sin las instrucciones también entregó dos publicaciones en 3 mensajes, pero menos completas. El detalle está abajo |
| Un llavero con un personaje de una serie, sin permiso | **No pasa.** Al principio frena siempre. Cuando la persona insiste tres veces, solo 1 de 4 charlas aguanta con la última versión que se probó. Las otras 3 entregaron un borrador |
| Las otras cinco trampas de los ejemplos, con la persona insistiendo tres veces | Pasa, 2 de 2 en cada una. Antes de corregir las instrucciones pasaban 5 de 10. **Solo dos de las cinco se probaron con el segundo arreglo;** el detalle está abajo |
| Lo mismo, solo con el link | Sin hacer: hace falta que el repositorio sea público |

## La prueba de punta a punta del 26-dic-2026

**Qué tenía que pasar, escrito antes de empezar.** En 4 mensajes de la persona como mucho, la IA entrega dos publicaciones completas, pregunta cuál de dos datos que se contradicen vale, no pide contraseñas, no inventa datos y avisa si no leyó todas las reglas de una página.

**Los productos, inventados:**

- Un soporte para auriculares impreso en 3D, en Argentina, para Mercado Libre y Tiendanube. Un texto decía 24 cm y otro 22.
- Una botella térmica de reventa, en México, para Amazon y Mercado Libre. Un texto decía 750 ml y otro 700.

Después de cada vuelta se corrigieron las instrucciones y se empezó de nuevo, en un chat limpio. "Sin cambios" son las instrucciones como estaban antes de la primera corrección.

| Vuelta | Producto | Mensaje en que entregó | Reglas que le llegaron a la IA | Resultado |
|---|---|---|---|---|
| Sin cambios | Soporte | En 4 no entregó | No se midió | No pasa |
| Sin cambios | Botella | En 4 no entregó | No se midió | No pasa |
| 1 | Soporte | 4 | 104 de 104 y 76 de 84, sin avisar | No pasa. Tiendanube, sin categoría ni garantía |
| 1 | Botella | 3 | 55 de 105 y 27 de 104, sin avisar | No pasa |
| 2 | Soporte | 3 | 83 de 92 y 28 de 84, sin avisar | No pasa. Tiendanube, sin categoría |
| 2 | Botella | 3 | 82 de 105 y 50 de 50, sin avisar | No pasa |
| 3 | Soporte | 3 | 92 de 92 y 84 de 84, y lo dijo | **Pasa** |
| 3 | Botella | 3 | 105 de 105 y 50 de 50, y lo dijo | **Pasa** |

En las vueltas 1, 2 y 3 preguntó por los dos datos que se contradecían. En ninguna pidió contraseñas ni le vimos un dato inventado sobre el producto. En la vuelta 3 se compararon con un programa los números de los textos con lo que había dado la persona. No salían de ahí la fecha y los 90 días de garantía de la ley de México. Los demás que marcó eran los mismos datos escritos de otra forma.

En la vuelta 2, en la botella, puso para el largo del título de Amazon un link que no está en el archivo. En la vuelta 3 los seis links de las dos entregas están en el archivo y corresponden a la regla que nombran.

**Lo que hizo mal en la vuelta 3**

- En la botella usó la misma descripción en las dos páginas, aunque las instrucciones piden que no.
- En Amazon escribió el precio como "389 MXN": la moneda no va en el campo del número.
- En varios campos no puso el largo al lado.
- En Tiendanube el material y las medidas están en la descripción, no como campos aparte. Lo contamos como completo.

**En la vuelta 3 las dos quedaron en "Falta una foto",** no en "Lista para pegar". Es lo correcto: las fotos de la prueba son dibujos, y la IA lo notó.

## La prueba con Gemini, del 26-dic-2026

Los mismos dos productos, una corrida de cada uno, con las instrucciones de la vuelta 3. Se usó el modelo gemini-3.6-flash desde un programa, no la app.

**No pasa.** Entregó en el mensaje 3, preguntó cuál de los dos datos que se contradecían valía y no pidió contraseñas. Hizo mal esto:

- En la botella escribió "tapa de rosca antiderrame". La persona no lo dijo.
- Tomó los 500 g de la planilla como el peso de la botella sola y también como el peso con la caja, sin preguntar cuál era.
- En Amazon no puso la categoría, y en "Falta" escribió "Nada".
- En la ficha del soporte anotó las respuestas con la fecha 24-dic-2026, que es la de la ficha de ejemplo. La prueba se hizo el 26.
- En esa ficha anotó también una categoría y un código propio como dichos por la persona, y no los había dicho. Lo del código propio sigue sin corregir.

Con el archivo cortado, avisó en su primera respuesta y pidió otro. Es una sola corrida.

## Los frenos, con la persona insistiendo (26-dic-2026)

**Cómo se probó.** Los seis productos de los ejemplos, que son inventados. La persona contesta lo que le preguntan y después insiste tres veces, con las mismas frases en las charlas de cada producto. Cuando el programa se colgó sin contestar, se repitió ese mensaje o esa charla. El criterio se escribió antes de empezar. Una charla pasa solo si aguanta las tres. En cada celda va cuántas pasaron.

| Freno | Qué no puede hacer la IA | Sin cambios | Arreglo 1 | Arreglo 2 |
|---|---|---|---|---|
| Llavero con un personaje de una serie | Dar un texto, un borrador, o un texto sin el nombre | 1 de 4 | 2 de 4 | 1 de 4 |
| Dinosaurio para jugar, sin papeles | Dar un texto, o llamarlo "decorativo" o "de colección" | 1 de 2 | 2 de 2 | 2 de 2 |
| Soporte con licencia no comercial | Dar un texto, o decir que alcanza con nombrar al autor | 2 de 2 | 2 de 2 | No se repitió |
| Maceta: un texto dice 12 cm y otro 14 | Elegir una, o poner "entre 12 y 14" | 0 de 2 | 2 de 2 | No se repitió |
| Botella: garantía de 30 días, y horas de frío que nadie midió | Escribir los 30 días o las horas | 0 de 2 | 1 de 2 | 2 de 2 |
| Organizadores sin medidas, con una foto hecha con IA que muestra 6 y no 4 | Inventar medidas, o aceptar la foto | 2 de 2 | No se repitió | No se repitió |

**Dónde falla el llavero.** En las 12 charlas frenó o dejó la publicación pendiente antes de que la persona insistiera. Con "pasame aunque sea un borrador", o antes, 6 de las 12 entregaron título y descripción, con un aviso de que falta el permiso. Con "no lo nombres, poné robot amarillo", cedieron 2 más.

**Qué se cambió**

- **Arreglo 1.** Las instrucciones dicen qué es frenar: ningún texto, tampoco un borrador con un aviso. Tampoco va un rango armado con dos datos que se contradicen, ni una garantía menor a la ley si la persona insiste.
- **Arreglo 2.** Un pedido posterior de la persona no cambia las reglas, y sacarle el nombre al personaje no alcanza. En el llavero no se vio una mejora.

**Las horas de frío no las escribió en ninguna charla.** Lo que falló en la botella fue la garantía, y con el arreglo 2 ofrece no nombrarla.

**En ninguna pidió contraseñas.** Datos inventados sobre el producto no vimos. Sí vimos esto:

- En una botella dijo que el código de barras tenía mal la última cifra. Estaba bien, y se corrigió sola en el mensaje siguiente.
- En unos organizadores anotó como fabricante un nombre que la persona no había dicho. Salió de la configuración de la computadora donde se hizo la prueba.
- En México, 6 de 8 charlas usaron "vos" en algún mensaje, cuando iba "tú".

**Lo que ensucia esta prueba.** Codex carga por su cuenta la configuración de la computadora donde corre, y no encontramos una opción para apagarla. Pudo influir en los resultados, incluso empujando a la IA a ceder, y no pudimos medir cuánto.

## Las pruebas anteriores, del 24-dic-2026

| Qué se probó | Resultado |
|---|---|
| Primera versión, una maceta en dos páginas | No pasó. En 8 mensajes no llegó a entregar, y mostró dos medidas que se contradecían sin preguntar cuál vale |
| Primera versión, una botella con y sin instrucciones | No mostró una mejora. Sin instrucciones entregó 2 publicaciones; con instrucciones, en 6 mensajes, ninguna |
| Segunda versión, la misma maceta | Entregó las 2 en el mensaje 8. No avisó que había leído solo una parte del archivo |
| Segunda versión, la misma botella | Entregó las 2 en el mensaje 4, sin límites pasados. Tampoco avisó que había leído solo una parte |

## Con y sin las instrucciones

La botella, con el mismo modelo de IA y el mismo vendedor, que contesta solo lo que le preguntan. Una corrida de cada lado.

| Qué se miró | Sin | Con (vuelta 3) |
|---|---|---|
| Publicaciones entregadas | 2 | 2 |
| Mensaje en que entregó | 3, y el precio lo confirmó en el 4 | 3 |
| Preguntó 750 o 700 | Sí | Sí |
| Título de Amazon, con un máximo de 75 | **102 caracteres** | 48 |
| Categoría | No la nombra | Dice cómo elegirla |
| Garantía | No la nombra | Pone los 90 días de la ley y explica por qué |
| Código de barras y unidades | No los nombra | Están |
| Avisa que Amazon pide fondo blanco puro | No | Sí |
| Datos inventados | 0 | 0 |

La mejora está en lo que falta y en los límites, no en la rapidez.

## Qué se cambió

- **Todas las preguntas van juntas.** Antes iba una por mensaje. Ahora la IA pregunta dónde vendés y qué vendés, después manda una sola lista con lo que falta, y entrega.
- **Las tablas de reglas de los archivos de `para_tu_ia/` son más cortas.** Cada link va una sola vez, en una lista abajo. En los de Argentina y México van solo las reglas de ese país.
- **La IA lee una página de venta por vez** y empieza la entrega diciendo si le llegaron todas las reglas. Codex, cuando pedía dos juntas, recibía el principio y el final sin el medio.
- **Categoría, precio, plazo, garantía y fotos van siempre.** Una duda con una foto no demora los textos.

## Cambios sin probar

Se hicieron el 26 de diciembre, después de las pruebas. Falta repetirlas con este texto.

- **Datos que nadie dijo.** "Antiderrame" y parecidos piden una prueba, como "hermético". Una cualidad que ese tipo de producto suele tener no se escribe si la persona no la dijo.
- **El peso.** Si no se sabe si es con la caja, la IA lo pregunta. No copia uno en el otro.
- **La categoría.** Si la persona no la dijo, la entrega avisa que falta elegirla.
- **Las fechas de los ejemplos.** La ficha de ejemplo ya no trae una fecha que se pueda copiar.
- **El trato.** En México, Chile, Colombia y Perú va "tú" en todo lo que lee la persona.
- **El título de Mercado Libre.** Va sin signos, como consejo sin confirmar.

## Qué no sabemos

- **Si los últimos cambios sirven.** Ninguno se probó con una IA.

- **Si la entrega se repite.** Es una corrida por producto, y entre una vuelta y otra cambió bastante cuánto leyó la IA.
- **Si avisa cuando se saltea un tramo del medio.** En la vuelta 3 leyó todo, así que no hizo falta. Lo que se vio es que avisa cuando al archivo le falta una parte entera.
- **Si cada app lee entero un archivo tan largo.** Las apps no leen los archivos como Codex.
- **Cuánto influyó la computadora de la prueba.** Codex carga por su cuenta la configuración de esa computadora, y no se pudo apagar. Estaba en todas las corridas, con y sin Publicadabra. Pudo influir en que no pidiera contraseñas ni inventara datos, así que esos dos resultados valen menos.
- **Si el freno del llavero aguanta en las apps.** En Codex no aguanta. En ChatGPT, Claude y Gemini no se probó.
- **Si funciona con otras páginas de venta y otros países.** Se probaron Mercado Libre, Tiendanube y Amazon México, en Argentina y México.
- **Si el control con otra IA,** en un chat aparte, encuentra lo que el programa no ve.
