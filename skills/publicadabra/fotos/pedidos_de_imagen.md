# Pedidos de imagen

Textos listos para copiar en una IA que hace imágenes, junto con la foto real del producto. Sirven para mejorar esa foto o para crear una escena alrededor.

- **La regla que manda:** la imagen nunca muestra algo que el producto no tiene. Si después de la IA la pieza cambió, esa imagen no se usa.
- **De dónde sale.** Lo que lleva link es de una página oficial, leída el día que se indica. Todo lo demás es `criterio_nuestro` (24-dic-2026).
- **Los números de cada página** (medida, forma, encuadre, peso) y su aviso de IA están en `paginas/`.

## 1. Antes de pedir

1. **Primero, la foto real.** Se saca como dice `lista_de_fotos.md`. Si ya quedó bien, `pedido` es `no_hace_falta`.
2. **Sin foto real de la pieza terminada no hay pedido.** Un render, una captura del programa de diseño o una descripción no alcanzan.
3. **La foto es tuya o tenés permiso,** y no muestra clientes, chicos, direcciones ni papeles.
4. **Se elige el tipo de pedido:**

| Tipo | Qué hace la IA | `origen` | ¿Puede ser `foto_1`? |
|---|---|---|---|
| A. Mejorar | Deja el producto como está en tu foto. Cambia el fondo por uno liso, la luz o el recorte, o saca algo del fondo | `retocada_con_ia` | Sí, si pasa la comparación del punto 6 |
| B. Crear | Inventa el lugar alrededor del producto, o vuelve a dibujar la imagen entera | `hecha_con_ia` | Nunca. Solo como secundaria |

Si hay duda entre los dos, se anota `hecha_con_ia`.

## 2. Lo que nunca puede cambiar

| Qué | Cómo se nota que cambió |
|---|---|
| Forma y proporciones | Bordes más redondos, paredes más finas, un hueco de más o de menos |
| Color | El blanco pasó a crema, o el color es más vivo que el de la pieza |
| Textura y terminación | Desaparecieron las líneas de capa o las uniones, o lo mate ahora brilla |
| Material | El plástico parece cerámica, metal, vidrio o madera |
| Cantidad y piezas | Hay una unidad más, falta una tapa, apareció un tornillo |
| Tamaño frente a otras cosas | Una maceta chica parece grande al lado de la silla |
| Textos, grabados y dibujos de la pieza | Letras cambiadas o borradas |
| Marcas de fabricación | Se borró una raya o una mancha. Si esa pieza salió mal, se le saca la foto a otra |
| Lo que hace | Da luz, lleva comida, sostiene peso o está bajo la lluvia, y la ficha no lo dice |

**Lo que sí puede cambiar:** el fondo, la luz general sin tocar el color, el recorte y lo que esté en el fondo y no sea del producto.

## 3. Cómo los completa la IA

- **Lo que va entre paréntesis se reemplaza** por el dato de la ficha con ese nombre. La persona recibe el texto sin paréntesis, listo para copiar.
- **Si el dato es `FALTA`, `no_aplica` o `nada`,** se borra la frase entera. No se completa a ojo.
- **`(que_muestra)`** y **`(archivo)`** salen de la tabla `fotos`. **`(color)`** es el de la variante que se ve en esa foto.
- **`(que_hay_que_sacar)`, `(que_cambio)`** y **`(fecha)`** los dice la persona.
- **`(forma)`** (cuadrada, vertical) y **`(encuadre)`** salen de las reglas de foto de esa página, en `paginas/`. Si la página no los publica, va cuadrada y se borra lo del encuadre.
- **`(lugar)`** es un lugar común que coincide con `para_que_sirve` y no contradice `para_que_no_sirve`.
- **Si no es impreso en 3D,** se borra "las líneas de capa".
- **Un pedido, una foto, un cambio.** Con varios cambios juntos es más difícil ver qué se modificó.

Si la IA del chat puede hacer imágenes, ofrece hacerla ahí mismo, con este mismo texto y la foto real adjunta. Si no puede, lo entrega con este mensaje:

> Abrí tu IA de imágenes, subí el archivo (archivo) y pegá este texto. Cuando la tengas, no la publiques todavía: primero la comparamos con la foto real.

## 4. Pedidos para mejorar (tipo A)

### A1. Fondo blanco
Para una página que pide fondo blanco.

```
Usa la foto adjunta. Es una foto real de un producto que vendo: (que_muestra).
Cambia solo el fondo: blanco puro, parejo, sin objetos, sin degradado y sin sombras marcadas.
No cambies el producto: ni la forma, ni las proporciones, ni el color, ni el brillo, ni la textura, ni la cantidad. Deja a la vista las líneas de capa, las uniones, los grabados y las marcas que tenga.
No agregues texto, logos, sellos, bordes, marcas de agua, personas ni otros objetos.
Si no puedes hacerlo sin tocar el producto, dímelo y no hagas la imagen.
```

### A2. Fondo liso y claro
Para una tienda propia, o una página que no pide un fondo.

```
Usa la foto adjunta. Es una foto real de un producto que vendo: (que_muestra).
Cambia solo el fondo por uno liso, claro y de un solo color, que deje ver bien el borde del producto. Mantén una sombra suave debajo, como en la foto.
No cambies el producto: ni la forma, ni las proporciones, ni el color, ni el brillo, ni la textura, ni la cantidad. Deja a la vista las líneas de capa, las uniones, los grabados y las marcas que tenga.
No agregues texto, logos, sellos, bordes, marcas de agua, personas ni otros objetos.
Si no puedes hacerlo sin tocar el producto, dímelo y no hagas la imagen.
```

### A3. Luz
Para una foto un poco oscura. Si está muy oscura o el color salió mal, se saca de nuevo.

```
Usa la foto adjunta. Es una foto real de un producto que vendo: (que_muestra).
Aclara la foto de forma pareja, como si tuviera más luz de día. No uses filtros ni efectos.
El color real del producto es (color) y la terminación es (terminacion): tienen que verse así, ni más vivos ni más brillantes.
No cambies la forma, las proporciones, la textura ni la cantidad. No alises la superficie: deja a la vista las líneas de capa, las uniones, los grabados y las marcas que tenga.
No agregues ni saques nada.
```

### A4. Sacar algo del fondo
Solo para cosas que no son del producto: un cable, una miga, otra pieza atrás.

```
Usa la foto adjunta. Es una foto real de un producto que vendo: (que_muestra).
Saca solo esto del fondo: (que_hay_que_sacar). Rellena ese lugar con el mismo fondo que ya tiene la foto.
No toques el producto ni nada que esté apoyado sobre él: ni la forma, ni el color, ni la textura, ni las marcas, ni la cantidad.
No agregues nada.
```

### A5. Encuadre
Para que entre en la forma que pide la página. Si la foto tiene espacio alrededor, alcanza con recortarla en el celular, sin IA.

```
Usa la foto adjunta. Es una foto real de un producto que vendo: (que_muestra).
Deja el producto entero y centrado, en una imagen (forma). El producto ocupa (encuadre).
Si falta lugar a los costados, agrega más del mismo fondo. No estires, no achates y no cortes el producto.
No cambies nada más: ni la forma, ni el color, ni la textura, ni la cantidad.
```

## 5. Pedidos para crear (tipo B)

Van solo como foto secundaria. Si la página pide la portada en ambiente, esa se saca de verdad.

### B1. El producto en su lugar de uso

```
Usa la foto adjunta como única referencia. Es una foto real de un producto que vendo: (que_muestra).
Muestra ese mismo producto en este lugar: (lugar). Luz suave de día, pocas cosas alrededor, el producto entero y en primer plano.
El producto mide (medidas): respeta ese tamaño frente a los muebles y objetos.
Es de (material) y su terminación es (terminacion). Tiene que verse así, con las líneas de capa, las uniones y las marcas de la foto. No lo mejores.
Hay (cantidad) en total. No agregues otras unidades, piezas ni accesorios.
No muestres esto: (no_incluye).
No lo muestres en uso de una forma que no esté en la foto: sin comida, agua, fuego, luces prendidas ni peso encima.
Sin personas, manos, animales, marcas, personajes, texto ni logos.
Si no puedes mantener el producto igual, dímelo y no hagas la imagen.
```

### B2. Escena para una fecha
Para una publicación de temporada en tu tienda.

```
Usa la foto adjunta como única referencia. Es una foto real de un producto que vendo: (que_muestra).
Pon ese mismo producto sobre una mesa, con una decoración sencilla de (fecha) en el fondo, un poco desenfocada y separada del producto. Tiene que quedar claro que la decoración no viene con la compra.
No cambies el producto: ni la forma, ni las proporciones, ni el color, ni el brillo, ni la textura, ni la cantidad. Deja a la vista las líneas de capa, las uniones y las marcas que tenga. No lo decores.
Sin personas, marcas, personajes, texto, precios ni logos.
```

## 6. La comparación

Mercado Libre, que tiene su propio generador de fotos, le deja a quien vende [revisar que el producto no haya cambiado](https://vendedores.mercadolibre.com.ar/nota/agrega-fotos-con-ia-mas-facil-y-rapido) (`oficial`, página de Argentina, leída el 24-dic-2026). Acá se hace siempre, con cualquier IA y para cualquier página. Después de cada imagen, la IA dice:

> Poné la foto real al lado. ¿Cambió la forma, el color, la textura o la cantidad? Si cambió algo, no la uses.

Para mirar con calma, en este orden:

1. Contá las unidades y las piezas.
2. Seguí el borde con el dedo: huecos, puntas y espesor.
3. Agrandá la superficie: ¿siguen las líneas de capa y la terminación?
4. Compará el color con la pieza en la mano, no solo con la otra foto.
5. Leé las letras y los grabados.
6. En una escena, mirá el tamaño frente a lo que hay al lado.
7. Buscá lo que no pediste: un logo, una sombra rara, un objeto que parece venir incluido.

- **Si la IA del chat puede ver las dos imágenes,** también las compara y dice qué encontró. La decisión final es de la persona, que tiene la pieza.
- **Si falló,** se usa C1 una vez. Si vuelve a fallar, se publica la foto real.
- **Si pasó,** falta medirla: se compara con la medida, el formato y el peso que pide la página. Si quedó chica, no se agranda: va la foto real.
- **La imagen descartada** se anota en la ficha con `se_usa` en `no:` y el motivo.

### C1. Corregir una imagen que salió mal
Sirve para A y para B. Se usa una sola vez por imagen.

```
En tu imagen cambió el producto: (que_cambio).
Vuelve a la foto original que te pasé y empieza de nuevo desde ahí, no desde tu última imagen.
Haz el mismo pedido, con el producto exactamente igual al de la foto. Si no puedes, dímelo.
```

## 7. Lo que no se pide

| No se pide | Por qué | Qué hacer |
|---|---|---|
| Cambiar el color para mostrar otra variante | Nadie comprobó que la pieza salga de ese color | Una foto real de cada color |
| Borrar líneas de capa, uniones o fallas | Muestra una terminación que no llega | La foto de cerca, honesta |
| Borrar un logo o un personaje ajeno de la pieza | La pieza lo sigue teniendo | Ver `temas/marcas_y_personajes.md` |
| Poner personas, manos o chicos | Puede engañar con el tamaño, y alguna página pide avisarlo | Una foto real con tu mano |
| Escribir medidas sobre la foto | Una IA de imágenes puede cambiar los números | La foto con la regla. Si la página acepta texto, se escribe con un editor de fotos, copiado de la ficha |
| Agregar sellos, estrellas, descuentos o "más vendido" | Es publicidad sobre la foto, y a veces es falso | Nada: la foto va limpia |
| Hacer la pieza a partir de un render | No muestra la pieza impresa | Imprimir una y sacarle fotos |
| Agrandar una foto chica | Inventa detalles que no estaban | Sacarla de nuevo |
| Partir de la foto de otro vendedor o del autor del modelo | No es tuya, aunque la IA la cambie | Una foto propia |
| Un video animado o hecho con IA | No muestra la pieza real | Filmarla, como dice `lista_de_fotos.md` |

## 8. Avisar que es de IA

1. **La IA mira las reglas `aviso_ia`** de cada página elegida, en `paginas/`, y las de `foto` que hablen de IA o de retoques. Ahí dice si hay que avisar, en qué casos y cómo.
2. **El pedido no pone el aviso.** Es un paso aparte, después de la comparación:

| La regla dice | Qué se hace |
|---|---|
| `archivo:` | El aviso va guardado dentro de la imagen. Si la IA del chat puede trabajar con el archivo, lo escribe y vuelve a abrirlo para comprobar que quedó. Si no puede, esa imagen no va a esa página: va la foto real. Para Google, los pasos están abajo, en "La marca de Google" |
| `campo:` | Se completa ese campo como dice la regla: en la planilla o en el texto |
| `pantalla:` | La persona marca la opción al publicar |
| No hay regla, o su valor es `no_publicado` | Se le dice: "No encontramos que esta página pida avisarlo. Tampoco leímos que diga que no hace falta." |

3. **El aviso no se borra.** Google no deja sacarlo: la regla está en `paginas/google.md`. Se pone al final, después de recortar y achicar. Desde ahí, no le saques una captura ni la mandes por chat como foto: el aviso puede perderse. Más abajo está qué lo borra.
4. **Sin regla, igual se puede ser claro.** Para una escena creada, la IA ofrece sumar esta frase a la descripción: "La foto de ambiente está hecha con IA. El producto es el de las otras fotos."
5. **Avisar no arregla una imagen que engaña.** Si el producto cambió, no se usa aunque tenga el aviso.

### La marca de Google, dentro del archivo

Es un dato que no se ve en la foto y dice que la hizo o la retocó una IA. Se llama `DigitalSourceType`. Qué palabra va en cada caso está en `paginas/google.md` (GG-44 y GG-45). Google la exige en una foto hecha con IA. En una foto real retocada solo pide no borrarla, si ya la trae. En el archivo se guarda una dirección que termina en esa palabra: `http://cv.iptc.org/newscodes/digitalsourcetype/(valor)` ([guía de IPTC](https://www.iptc.org/std/photometadata/documentation/userguide/), 24-dic-2026).

Hay otra marca, C2PA: un certificado de origen que va adentro del archivo. Google pide no sacarla (GG-46). No encontramos que diga si alcanza con esa sola.

**Qué pone sola cada IA, según su ayuda**

| IA | Qué dice que pone | ¿Dice que pone `DigitalSourceType`? | Fuente |
|---|---|---|---|
| ChatGPT | C2PA y una marca invisible, SynthID. Puede variar según el producto y el tipo de archivo | no publicado | [ayuda de OpenAI](https://help.openai.com/en/articles/8912793-provenance-signals-in-openai-generated-content), 24-dic-2026 |
| Gemini | C2PA, SynthID y una marca a la vista, que se puede apagar en Settings, Media Watermark | no publicado | [ayuda de Gemini](https://support.google.com/gemini/answer/17405358?hl=en), 24-dic-2026 |
| Grok | Una marca de agua a la vista. No se puede apagar y no deja sacarla ni taparla. De C2PA no dice nada | no publicado | [ayuda de Grok](https://grok.com/help/imagine/why-do-my-generated-images-videos-have-a-grok-watermark-can), 24-dic-2026 |
| Claude | [No genera fotos](https://support.claude.com/en/articles/9002504-can-claude-produce-images). A los PNG y JPEG que arma les pone C2PA | no publicado | [ayuda de Claude](https://support.claude.com/en/articles/16266773-how-claude-marks-ai-generated-content), 24-dic-2026 |

- **IPTC, que creó la marca,** contó el 18-mar-2026 que ChatGPT y Gemini la escriben adentro del C2PA, no en el lugar habitual ([nota de IPTC](https://iptc.org/news/ai-disclosure-on-social-media-a-work-in-progress/), 24-dic-2026).
- **Una marca de agua a la vista** no sirve en una página que pide la foto limpia. No la borres ni la recortes: usá la foto real.

**Qué la puede borrar**

| Qué hacés | Qué pasa | Fuente |
|---|---|---|
| Una captura de pantalla | La captura no trae el C2PA de la imagen original | [preguntas de Content Authenticity](https://opensource.contentauthenticity.org/docs/getting-started/faqs/), 24-dic-2026 |
| Editar, convertir o compartir el archivo | Se puede perder el C2PA | [guía de OpenAI](https://developers.openai.com/api/docs/guides/content-provenance), 24-dic-2026 |
| Guardarla de nuevo, achicarla o convertirla con un programa | Depende del programa. En nuestra prueba, uno borró la marca de Google sin avisar (Pillow) y otro la dejó (sips, de Mac) | prueba nuestra con imágenes inventadas, 24-dic-2026 |
| Mandarla por WhatsApp | Sin confirmar: no pudimos leer su ayuda. Por las dudas, no la mandes por ahí | no hay |
| Subirla a WordPress o WooCommerce | Al hacer las copias más chicas, depende de cómo esté armado el servidor: [con GD la borra](https://developer.wordpress.org/reference/hooks/image_strip_meta/) y [con Imagick la deja](https://developer.wordpress.org/reference/classes/wp_image_editor_imagick/strip_meta/). No sabemos qué hace cada complemento | referencia de WordPress, 24-dic-2026 |
| Subirla a Shopify | Sin confirmar. Hubo quejas de que la borraba. El 27-jul-2026 una cuenta de Shopify contestó que ya debería estar arreglado, y nadie contó si anduvo | [foro de Shopify](https://community.shopify.dev/t/shopify-cdn-stripping-iptc-metadata-of-images/33886), no es su ayuda, 24-dic-2026 |
| Subirla a Tiendanube | No publicado | no hay |

**Cómo mirarla, gratis y sin instalar nada**

1. Abrí [el visor de IPTC](https://getpmd.iptc.org/) (leído el 24-dic-2026) en la computadora y elegí el archivo. Buscá la línea `Digital Source Type`. Si no está, la marca no está en el lugar habitual.
2. Si la foto ya está publicada, pegá ahí el link de la foto. Así ves la copia que quedó en tu tienda.
3. Para ver el C2PA, subí el archivo a [Content Credentials Verify](https://verify.contentauthenticity.org/), que es [gratis](https://c2pa.org/wp-content/uploads/sites/33/2026/07/Content-Credentials-Deployment-Guidance.pdf) (24-dic-2026).

El archivo se sube a esas páginas: no lo hagas con una foto que muestre personas o datos privados. Que no aparezca ninguna marca no prueba que la imagen no sea de IA.

**Cómo agregarla**

No encontramos una manera simple, gratis y segura de agregarla sin instalar nada. **Para Google, lo más seguro es la foto real** (criterio nuestro). Si la persona igual quiere usar la imagen con IA, esto es lo que se puede intentar:

1. **Se deja la imagen lista,** ya recortada y achicada, y se mira en el visor de IPTC. Si la marca está y termina en la palabra de la regla, no se toca más.
2. **Si no está, se agrega.** Se sube el archivo a la IA del chat con el texto de abajo. `(valor)` es la palabra de la regla de Google, con la primera letra en minúscula. Si la imagen traía C2PA, avisale antes a la persona: sumar un dato [deja ese certificado sin validez](https://iptc.org/news/iptc-photo-metadata-standard-2025-1-adds-ai-properties/) (24-dic-2026), y no encontramos qué hace Google en ese caso. No se borra a propósito.

```
Agrega un dato a este archivo, sin cambiar la imagen: la propiedad XMP Iptc4xmpExt:DigitalSourceType, con el valor http://cv.iptc.org/newscodes/digitalsourcetype/(valor)
No vuelvas a guardar la foto con un programa de imágenes: inserta el dato en el archivo tal como está y conserva los otros datos que tenga.
Después abre el archivo nuevo, muéstrame el dato que quedó escrito y dame el archivo para bajarlo.
Si no puedes trabajar con archivos, dímelo. No digas que lo hiciste si no lo comprobaste.
```

3. **Se comprueba en el visor de IPTC,** aunque la IA diga que quedó. Si la línea no aparece, o termina en otra palabra, a Google va la foto real.
4. **Se mira otra vez con la foto ya publicada.** Si la tienda la borró, se cambia por la foto real.

En nuestra prueba (24-dic-2026), insertar el dato así en un JPG y un PNG no cambió la imagen, y otro programa lo pudo leer. No lo probamos dentro de cada IA, ni en el visor de IPTC, ni en Google. Si la página tiene una casilla para avisar, se marca igual: la marca guardada [no reemplaza un aviso a la vista](https://help.openai.com/en/articles/8912793-provenance-signals-in-openai-generated-content) (24-dic-2026).

### Se anota siempre

Cada imagen terminada es una fila nueva en la tabla `fotos` de la ficha, con su `origen` y de qué foto salió. En la publicación van `origen` y, si hay regla, `aviso_ia`.

## 9. Ejemplo completo

> EJEMPLO INVENTADO: es la maceta P01 de `plantillas/ficha_producto.md`.

La persona quiere una escena para su tienda propia. Es el pedido B1. La IA parte de `foto_1` y lo entrega así:

```
Usa la foto adjunta como única referencia. Es una foto real de un producto que vendo: 1 maceta blanca con su plato, de frente.
Muestra ese mismo producto en este lugar: un estante de madera en el interior de una casa, lejos de la ventana. Luz suave de día, pocas cosas alrededor, el producto entero y en primer plano.
El producto mide 12 x 12 x 12 cm: respeta ese tamaño frente a los muebles y objetos.
Es de PLA y su terminación es mate. Tiene que verse así, con las líneas de capa, las uniones y las marcas de la foto. No lo mejores.
Hay 1 en total. No agregues otras unidades, piezas ni accesorios.
No muestres esto: la planta.
No lo muestres en uso de una forma que no esté en la foto: sin comida, agua, fuego, luces prendidas ni peso encima.
Sin personas, manos, animales, marcas, personajes, texto ni logos.
Si no puedes mantener el producto igual, dímelo y no hagas la imagen.
```

El lugar está lejos de la ventana porque la ficha dice "No dejar al sol fuerte".

La primera imagen salió con el plato más ancho. Se usó C1 y la segunda pasó la comparación. En la ficha quedan las dos:

| foto | archivo | que_muestra | variante | origen | persona_en_la_foto | de_quien_es | se_usa | link | de_donde_salio | estado |
|---|---|---|---|---|---|---|---|---|---|---|
| foto_3 | maceta_03.jpg | 1 maceta blanca con su plato, en un estante | v1 | hecha_con_ia | no | propia | no: el plato salió más ancho | no_aplica | pedido B1 sobre foto_1, (fecha de hoy) | lo_dijo_la_persona |
| foto_4 | maceta_04.jpg | 1 maceta blanca con su plato, en un estante | v1 | hecha_con_ia | no | propia | si | no_aplica | pedido C1 sobre foto_1, (fecha de hoy) | lo_dijo_la_persona |
