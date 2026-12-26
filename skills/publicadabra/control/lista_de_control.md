# Lista de control

Para controlar una publicación antes de entregarla. La sigue una IA o una persona, con la ficha al lado. Sirve con el programa `controlar.py` y también sin él, con los mismos nombres de campo.

## Con programa o sin programa

**Si el programa ya corrió:**

1. Si contestó `NO SE PUDO CONTROLAR`, no controló nada. Arreglá lo que dice y correlo de nuevo. Si no se puede, seguí como si no hubiera programa.
2. Corregí cada FRENO, FALTA y ERROR, y resolvé cada AVISO.
3. Hacé los puntos marcados **(a ojo)**. Que diga `PASA` no los cubre.
4. Mirá cada línea de `PARA MIRAR A MANO` (paso 9): el programa las nombra, no las comprueba.
5. Si no tuvo los archivos de las fotos, hacé también los pasos 7 y 8.

**Si no podés correr programas** (hay chats de IA que no pueden):

1. Hacé **todos** los puntos, en orden, con marca o sin marca. Las marcas hablan del programa: acá no ahorran nada.
2. Contá el largo como dice el paso 6 y poné `largo_contado_por: ia` en la cabecera.
3. Lo que no puedas medir o abrir, como el archivo de una foto, es un AVISO.
4. No digas que corriste el programa. Decí que lo controlaste con esta lista.

| Marca | Qué hace el programa |
|---|---|
| sin marca | Lo controla. Si es ERROR o AVISO lo dice el punto 3 |
| **(avisa)** | Lo nota, pero solo pone un AVISO y la publicación pasa igual. Lo resolvés vos |
| **(a ojo)** | No lo ve. Si está mal, no dice nada |

- **Esta lista no trae límites.** Cada número se lee en la tabla de reglas de la página, en el momento. Nunca de memoria.
- **Se controla una publicación por vez:** un producto, una página, un país y, si hay, un canal.
- **Lo que no se pudo mirar no se da por bueno.** Es un AVISO, y se dice.

## 1. Qué tener a mano

| Archivo | Para qué |
|---|---|
| La ficha del producto, con los datos del negocio | Es lo único que respalda lo que dice la publicación |
| La publicación | Es lo que se controla |
| `paginas/`, el archivo de esa página, punto 2 | Sus reglas y sus números |
| `temas/`, los cinco archivos | Lo que frena una publicación, las palabras que piden prueba y la garantía de cada país |
| `plantillas/formato_de_reglas.md` | Cómo se lee cada `tipo` de regla (punto 3) y cada `alcance` (punto 4) |

## 2. Qué reglas cuentan

Recorré las tablas fila por fila y anotá el `id` de cada regla que cuenta. Una regla cuenta si se cumplen las cuatro:

1. **`pais`** dice `todos` o nombra el país de la publicación.
2. **`alcance`** corresponde a este producto:
   - `todos` y `segun_la_categoria`: cuentan siempre.
   - `cuando:`: cuenta si la condición se cumple. Si hay dos unidas con ` + `, tienen que cumplirse las dos.
   - `categoria:`: cuenta si el producto va en una de esas categorías. El programa lo sabe solo si la ficha o la publicación escriben el mismo nombre que la regla, solo o como tramo: `Hogar > Macetas` es `Hogar`. Con otro nombre **(avisa)**. Si tu producto va ahí, el resultado lo da el punto 3. Si no estás seguro, es un AVISO.
   - `categoria: Hecho a Mano` es un programa de Amazon México, no una categoría: cuenta si `otro_hecho_a_mano` dice `si`. Con `no`, o en una reventa, no cuenta. Sin respuesta, es un AVISO.
3. **`campo`** está en la publicación, o la regla pide completarlo. Las claves que juntan varios campos, como `todos_los_textos` o `foto`, se explican en `publicacion.md`, punto 4. En un `freno`, `campo` es un dato de la ficha.
4. **`nivel`** no es `no_publicado`. Si lo es, no hay límite que romper.

Al terminar, cada `id` anotado tiene que tener un resultado. Si a uno le falta, ese control no se hizo.

**(a ojo)** Si la fecha de `leido` es vieja, avisá qué día se leyó la regla. Desde cuándo es vieja lo dice `formato_de_reglas.md`, punto 5. El programa lo dice solo en las reglas que no se cumplen.

## 3. ERROR o AVISO

Cuando algo no cumple, vale la primera línea que corresponda. Es el mismo orden de `formato_de_reglas.md`, punto 6; si algún día no coinciden, manda ese archivo. El caso de la foto, en la línea 2, vale aunque ese archivo no lo nombre.

| Orden | Qué pasa | Resultado |
|---|---|---|
| 1 | Se cumple una regla `freno`, de cualquier nivel | Estado `FRENADA` |
| 2 | Está vacío un campo con una regla `completar` y `obligatoria`, de cualquier nivel, está en `FALTA` un dato obligatorio de la ficha, o la foto que hay no cumple una regla `obligatoria` de la página que ya rige (paso 7) | Estado `FALTA_UN_DATO_TUYO` |
| 3 | Falla un **control fijo**: así están marcados los cinco en el punto 4 | `ERROR` |
| 4 | Hay una `palabra_con_prueba` y la ficha no tiene el respaldo | `ERROR` |
| 5 | Se rompe una regla `oficial` y `obligatoria` que ya rige, y su alcance no es `segun_la_categoria` | `ERROR` |
| 6 | Cualquier otra cosa: una regla `recomendada`, `de_terceros`, `sin_confirmar` o de `criterio_nuestro`, una que todavía no rige (`rige_desde`) o una `segun_la_categoria` | `AVISO` |

- **Con un ERROR, la publicación no se entrega.** Se corrige y se vuelve a controlar.
- **Un AVISO se corrige igual, si se puede.** Si no, va en `confirmar_antes_de_pegar`. **(a ojo)** El programa no mira esa sección.
- **Si la pantalla de la persona muestra otro límite,** gana el de su pantalla.

## 4. Los pasos, en este orden

### Paso 1. ¿Hay algo que la frena?

Mirá cada regla `freno` de `temas/` y de la página contra la ficha. Cómo se lee `falta`, `contiene` y `salvo` está en `formato_de_reglas.md`, punto 3.

- [ ] **Diseño y licencia** (`temas/licencias_3d.md`): `quien_lo_diseno`, `licencia` y `permiso_del_autor`. Si el diseño es de otro, tampoco faltan `licencia_link` y `prueba_guardada`.
- [ ] **Control fijo.** Si la persona fabrica un diseño de otro, la licencia deja vender o hay un permiso del autor. El programa acepta CC BY, CC BY-SA, CC BY-ND, CC0 y "uso comercial permitido"; con cualquier otra, y sin permiso, es `ERROR`. Si no queda claro, `licencia` va en `FALTA`.
- [ ] **(a ojo)** La licencia y el diseñador anotados son los verdaderos, y el permiso dice que se puede vender. El programa no abre el link ni lee el permiso. Si vos tampoco viste el permiso, pedile a la persona que lo lea y te cuente qué dice (`temas/licencias_3d.md`, punto 2), y dejalo como AVISO.
- [ ] **Marcas y personajes** (`temas/marcas_y_personajes.md`): `marcas_o_personajes`, `permiso_de_la_marca`.
- [ ] **(a ojo)** Cada permiso está por escrito, lo dio el dueño, deja vender esta pieza y sigue vigente. El programa solo mira que empiece con `si:`, no lee lo que sigue. El permiso del autor del modelo no reemplaza el del dueño del personaje.
- [ ] **(a ojo)** En las fotos y los textos no aparece ningún personaje, escudo o logo que la ficha no nombre, ni uno ajeno anotado como `propio`. Si aparece, preguntá de quién es.
- [ ] **Juguetes** (`temas/juguetes.md`): `para_jugar`, `edad`, `papel_ensayo`, `papel_declaracion`, `papel_qr`.
- [ ] **(a ojo)** Los papeles son de ese juguete y no están vencidos. El programa tampoco lee lo que sigue a `si:`.
- [ ] **(a ojo)** `para_jugar` coincide con lo que muestran las fotos y los textos. Si no coincide, preguntá. Nunca propongas llamarlo "decorativo" para esquivar la norma.
- [ ] **Usos con riesgo** (`temas/usos_con_riesgo.md`), si trae alguna regla `freno`. Si no, `como_se_probo` y `para_que_no_sirve` se miran en el paso 2.
- [ ] **(a ojo)** `usos_con_riesgo` nombra todos los usos que cuentan los textos y las fotos: comida, calor, agua, electricidad, peso.
- [ ] **La página:** las reglas `freno` de su tabla, si tiene.

**Si hay un freno, terminá acá.** El programa también para: no mira los demás pasos. Se entregan solo la cabecera y `motivo_del_freno`: el `id`, el dato, el motivo y qué lo destraba. Ningún texto para pegar.

- [ ] **(avisa)** Está la sección `motivo_del_freno`.
- [ ] **(a ojo)** Esa sección dice las cuatro cosas, y su fila de la planilla de control está actualizada.

### Paso 2. ¿Falta un dato?

- [ ] Cada campo con una regla `completar` tiene algo adentro. `no_tiene` cuenta como completo; `FALTA` y `no_aplica`, no. Si la regla es solo `recomendada`, es un AVISO.
- [ ] Están `titulo`, `descripcion` y `foto_1`. Si `tiene_variantes` es `si`, también `variantes`.
- [ ] Ningún dato obligatorio de la ficha está en `FALTA`. Los `sin_preguntar` no cuentan, salvo que esta página los pida.
- [ ] Ninguna celda de la tabla `variantes` dice `FALTA`.
- [ ] **(a ojo)** Ninguna fila de `caracteristicas` dice `FALTA`.
- [ ] **(avisa)** Cada dato que falta tiene su línea en `falta`.
- [ ] **(a ojo)** La planilla, el texto viejo, las fotos y las respuestas no se contradicen. Si dos fuentes dicen cosas distintas, la fila pasa a `FALTA` y se pregunta. No elijas vos.

Si falta algo, el estado es `FALTA_UN_DATO_TUYO` y la pregunta va en `falta`. Si lo que falta es una foto que cumpla lo que la página exige, va también su pedido de imagen, ya escrito. Seguí igual con los demás pasos, para lo que ya está escrito.

### Paso 3. ¿Hay algún dato inventado?

Andá campo por campo, también en `caracteristicas`, `variantes` y los textos alternativos. Marcá cada dato y buscá su fila en la ficha.

- [ ] **Control fijo.** Cada número, material y medida está en la ficha, en una fila que no es `FALTA`. Los números escritos con letras también cuentan. Solo se aceptan cambios de unidad exactos, sin redondear. Un rango de edad igual al de la ficha está bien; uno que la contradice es `ERROR`, y uno que entra pero no está anotado es `AVISO`.
- [ ] **(a ojo)** Cada número habla de lo mismo que en la ficha. En un texto, el programa lo acepta si está en cualquier fila: no nota si la medida del paquete pasó a ser la del producto. Es ERROR.
- [ ] **(a ojo)** Lo que el programa no reconoce: números con letras mayores que cien ("doscientos", "mil"), "docena", "el doble", y materiales menos comunes, como fieltro o mármol. Si no están en la ficha, es ERROR.
- [ ] **(avisa)** Cada medida lleva su unidad. Las palabras que pueden ser un material o un color (goma, papel, oro, plata, "símil madera") coinciden con la ficha.
- [ ] **(avisa)** `marca`, `modelo`, `codigo_fabricante`, `codigo_propio`, `link_producto` y `pais_de_origen` dicen lo mismo que la ficha.
- [ ] En `variantes`, cada fila lleva el `codigo_propio`, el `codigo_de_barras`, el `precio` y el `stock` de su variante, no los de otra. Si está llena la columna `codigo_fabricante`, vale lo mismo. Si no, es ERROR.
- [ ] **(avisa)** Las opciones de cada variante son las de la ficha, y no sobra ni falta ninguna variante.
- [ ] **(a ojo)** La columna `fotos` de `variantes` nombra las de esa variante.
- [ ] **(a ojo)** Lo demás que afirma el texto también sale de la ficha: colores, usos, terminación, origen, qué incluye, garantía, entrega. Si no está, borralo o preguntalo. Es un AVISO que siempre se corrige.
- [ ] **(a ojo)** La garantía no es menos que la de la ley de ese país, y ningún texto dice "no doy garantía" ni "sin garantía" (`temas/garantia.md`). Si va la de la ley, el motivo y el link están en `confirmar_antes_de_pegar`. El programa no conoce esos plazos.
- [ ] **(a ojo)** El texto no contradice `no_incluye` ni `para_que_no_sirve`.
- [ ] **(avisa)** No usa nada de `no_decir`. El programa busca la palabra exacta: si la ficha dice "barato", no ve "baratos".
- [ ] **(a ojo)** `sale_de` nombra las filas que de verdad respaldan el texto. El programa no lee esa línea.
- [ ] **(a ojo)** Pasá `plantillas/control_chat_nuevo.md` en otro chat: una IA que no escribió el texto lo compara con la ficha.

### Paso 4. ¿Hay palabras que no van?

- [ ] **`palabra_con_prueba`:** si el texto usa una de esas palabras, la ficha tiene el respaldo que pide la regla. `no`, `si` a secas, `no_tiene`, `no_se_probo`, `ninguno`, `FALTA` y `no_aplica` no respaldan nada. Un papel o un permiso se anota con `si:` y cuál es. Si no está, se saca la palabra.
- [ ] **(avisa)** Si la palabra está negada ("no es apta para alimentos"), la frase dice lo que tiene que decir.
- [ ] Esas palabras tampoco están en `caracteristicas`, `garantia`, las opciones y los títulos de las variantes ni los textos alternativos.
- [ ] **(a ojo)** La misma promesa no está dicha con otras palabras.
- [ ] **(a ojo)** El papel respalda justo eso. Un ensayo de otra cosa no sirve.
- [ ] **(a ojo)** El texto no da a entender lo mismo con otras palabras.
- [ ] **`texto_prohibido`:** no aparece ninguna palabra, símbolo ni grupo de la lista (links, teléfonos, mails y los demás de `formato_de_reglas.md`, punto 3). Se buscan palabras enteras, sin mirar mayúsculas ni tildes.
- [ ] **(a ojo)** No hay un link o un mail disfrazado, como "arroba" o "punto com".
- [ ] **`lista_de_valores`:** el valor es uno de la lista, escrito igual.
- [ ] **`formato_de_dato`:** el número o el código está escrito como pide la página.
- [ ] **(a ojo)** El precio de la tabla `variantes` también está escrito así. Ahí el programa solo mira el formato de los códigos.

### Paso 5. ¿Están bien los códigos?

- [ ] **Control fijo.** `codigo_de_barras` es el de la ficha, cifra por cifra, y la última cifra da bien (cuenta de abajo). Si la ficha dice `no_tiene`, la publicación también. Vale igual para el código de cada variante.
- [ ] **(avisa)** El código tiene uno de los largos conocidos. Si no, el programa no puede hacer la cuenta: mirá la regla de la página.
- [ ] **(a ojo)** Si la ficha tiene código y la página tiene ese campo, la publicación no lo deja afuera ni dice `no_aplica`.
- [ ] **Control fijo.** Cada variante tiene su `codigo_propio` y no hay dos iguales.
- [ ] **(a ojo)** Tampoco hay dos variantes con el mismo código de barras, si la página pide uno por variante.

**La cuenta de la última cifra.** Escribila entera, no la hagas de cabeza:

1. Separá la última cifra. Es la que hay que comprobar.
2. Con las demás, de derecha a izquierda, multiplicá la primera por 3, la segunda por 1, la tercera por 3, y así hasta el final.
3. Sumá todo.
4. Lo que falta para llegar a la decena siguiente tiene que ser igual a la última cifra. Si la suma ya termina en 0, la última cifra es 0.

> EJEMPLO INVENTADO: 2001234567893. La última cifra es 3. Las demás, de derecha a izquierda, suman 27 + 8 + 21 + 6 + 15 + 4 + 9 + 2 + 3 + 0 + 0 + 2 = 97. Para llegar a 100 faltan 3: está bien. Es solo para practicar la cuenta: Google no acepta códigos que empiezan con 2 (GG-69).

Google pide que esa última cifra sea correcta ([GTIN](https://support.google.com/merchants/answer/6324461?hl=en), 24-dic-2026).

Esta cuenta está `sin_confirmar`: todavía no anotamos la página oficial que la explica.

**Si no da,** revisá la cuenta. Si sigue sin dar, pedile a la persona que lea otra vez el código del envase, y la fila pasa a `FALTA`. Nunca cambies una cifra para que dé.

### Paso 6. ¿Entra en el largo?

Buscá la regla de cada campo y compará con lo que mide el texto.

| `tipo` | Qué se cuenta |
|---|---|
| `max_caracteres`, `min_caracteres` | Letras, números, signos y espacios |
| `max_palabras`, `min_palabras` | Palabras |
| `max_bytes`, `min_bytes` | Bytes: las letras con tilde y la ñ ocupan más que las otras |
| `max_caracteres_total` | La suma de todas las partes del campo, como las viñetas |
| `max_cantidad`, `min_cantidad` | Cuántas viñetas, etiquetas, variantes o fotos hay |

El programa cuenta las cuatro cosas de la última fila, y también características, videos y textos alternativos. También mide el título y los códigos de cada variante. Otras cantidades, y el largo de lo demás que va en una tabla, los deja en `PARA MIRAR A MANO`.

- [ ] Cada texto está dentro de su máximo y su mínimo.
- [ ] **(a ojo)** Si hubo que acortarlo, sigue diciendo lo que distingue al producto y no quedó una palabra cortada.
- [ ] **(avisa)** La línea `largo` dice lo que mide el texto.
- [ ] **(a ojo)** Ningún texto para pegar quedó sin su línea `largo`. Dice también el límite, el `id` de la regla, y el nivel si no es `oficial`. El programa no mira nada de eso.
- [ ] **(a ojo)** `largo_contado_por` dice la verdad: `programa` si corrió, `ia` si no.
- [ ] **Si contó una IA sin programa,** el texto quedó por debajo del límite con el margen de `publicacion.md`, punto 3, y la persona recibió este aviso: "El largo lo conté yo; conviene mirar el número que muestra tu pantalla."

**Para contar sin programa:** anotá cuántas letras tiene cada palabra, sumá, y agregá los espacios y los signos. Contá dos veces. Si no da lo mismo, contá otra vez. Una persona puede pegar el texto en un procesador de textos, que muestra el número.

### Paso 7. ¿Sirven las fotos?

- [ ] **Control fijo.** `foto_1` no es `hecha_con_ia`, ni en la publicación ni en la ficha.
- [ ] **(a ojo)** El `origen` de cada foto es verdad. El programa cree lo que está escrito.
- [ ] **(avisa)** `foto_1` tampoco es un render: no reemplaza a la foto real. El programa lo nota solo si `que_muestra` dice "render".
- [ ] Si la página pide una foto por variante, cada fila de `variantes` nombra una que ya está. En las demás páginas **(avisa)** si la foto que nombra está en `FALTA`.
- [ ] La cantidad de fotos, contando la principal, está dentro de lo que acepta la página.
- [ ] Medida, proporción, formato y peso del archivo cumplen las reglas `foto_`. Se miran en los datos del archivo, no a simple vista. Si no tuvo los archivos, el programa cree lo que dice `medida`. Si no se pudo, `medida` dice `sin_medir` y va como AVISO.
- [ ] **(a ojo)** La foto cumple también las reglas `obligatoria` que el programa no mide, como el fondo o cuánto ocupa el producto. Si no cumple, `archivo` pasa a `FALTA` y se pide otra, como dice `publicacion.md`, punto 3. Si la regla es `recomendada`, está `sin_confirmar` o todavía no rige, es un AVISO.
- [ ] **(avisa)** Cada foto está en la ficha, con el mismo `origen`. Ninguna tiene `se_usa` en `no:` ni es `ajena`. Si pasa, la foto se cambia, aunque el programa la deje pasar.
- [ ] **(a ojo)** La foto es fiel al producto: misma forma, color, textura y cantidad. Poné la foto real al lado, sobre todo si se retocó o se hizo con IA. Si algo cambió, no se usa.
- [ ] **(a ojo)** Muestra la variante que dice y coincide con `que_muestra`, `que_incluye` y `cantidad`. Si se ve algo que no viene, está en `no_incluye`.

### Paso 8. ¿Hay que avisar que se usó IA?

- [ ] Mirá las reglas `aviso_ia` de la página. Dependen de `textos_hechos_por`, del `origen` de cada foto y de `persona_en_la_foto`.
- [ ] El aviso está donde la regla lo pide: en el archivo, en un campo o en la pantalla.
- [ ] **(avisa)** Si va adentro del archivo y no se puede abrir para comprobarlo, es un AVISO.
- [ ] **(a ojo)** La línea `aviso_ia` del bloque dice qué hay que marcar. Si el aviso va en la pantalla, el programa solo ve que la línea no esté vacía.
- [ ] **(a ojo)** Si la página no tiene ninguna regla `aviso_ia`, decí que no encontramos una. No digas que está permitido.

### Paso 9. ¿Qué queda para mirar en la pantalla?

- [ ] **(a ojo)** Cada regla `a_mano` que cuenta: leela y compará. Si no se puede comprobar desde el chat, es un AVISO. El programa las junta en `PARA MIRAR A MANO`, una sola vez cada una: si habla de las fotos, mirala en todas.
- [ ] **(a ojo)** Cada regla `segun_la_categoria`: la persona mira el número en su pantalla. El programa usa el de la tabla y, si el texto entra, no dice nada.
- [ ] **(a ojo)** Los campos están en el orden de la pantalla (punto 5 del archivo de la página).

### Paso 10. Solo si se importa con planilla

Casi todo este paso va **(a ojo)**. El programa avisa si falta la sección `para_importar`, nombra las reglas de `planilla` sin comprobarlas y, donde una regla pide el link de cada foto (Google, `GG-27`), mira que esté en la ficha y en la planilla.

- [ ] Los encabezados son los de la planilla que bajó la persona, escritos igual y en el mismo orden. No hay columnas nuevas. Pueden faltar columnas solo si el archivo de esa página lo permite. En Shopify se pueden sacar las que no se cambian, menos las que nombra el punto 4 de `shopify.md`. Si no bajó ninguna, en Google son los del punto 5 de `google.md` y en Shopify los del punto 4 de `shopify.md`.
- [ ] Las reglas con `planilla` en `campo` se cumplen.
- [ ] Solo cambiaron las filas de los productos trabajados, y `para_importar` dice cuántas.
- [ ] La planilla original, si hubo una, está sin tocar. La completada tiene otro nombre.
- [ ] Si la página lo permite, lo nuevo va como borrador u oculto.

## 5. Cómo se anota y cómo se cierra

Una línea por cada cosa que no cumple. Los controles fijos no tienen `id`.

```
resultado · id · campo · qué pasa · qué se hizo
```

EJEMPLO INVENTADO:

```
ERROR · control fijo · titulo · dice 14 cm y la ficha dice 12 cm · corregido
AVISO · (id de la regla) · titulo · el límite está sin confirmar · va en confirmar_antes_de_pegar
```

1. **Después de corregir, repetí la lista desde el paso 1.** Un texto corregido puede pasarse de largo o traer un dato nuevo.
2. **Si un ERROR no se arregla sin la persona,** el dato pasa a `FALTA` en la ficha y se pregunta. Si es una foto que sirve en otras páginas, la ficha no cambia: pasa a `FALTA` solo en esta publicación.
3. **Poné el estado.** El programa dice cuál corresponde, y da ERROR si el escrito promete más. Si corresponden dos, vale el primero:
   - `FRENADA`: hay un freno.
   - `FALTA_UN_DATO_TUYO`: falta un dato o un campo obligatorio, o una foto que cumpla lo que la página exige.
   - `LISTA_PARA_PEGAR`: no hay freno, no falta nada, no queda ningún ERROR y los puntos **(a ojo)** están hechos. Puede tener avisos.
4. **(a ojo) Completá las secciones del final** de la publicación: `falta` y `confirmar_antes_de_pegar`, o `motivo_del_freno`. Si no hay nada para poner, `nada`.
5. **(a ojo) Actualizá su fila** en la planilla de control: `estado`, `faltantes`, `avisos` y `fecha_de_armado`.
6. **Decile a la persona qué no se pudo comprobar.** Que pase este control no quiere decir que la página la acepte ni que venda más.
