# Marcas y personajes

Un personaje, un escudo o un logo tienen dueño. Si son de otro y no hay un permiso escrito suyo, la publicación se frena.

No es asesoría legal: es lo que leímos en cada fuente, con su link y su fecha.

## 1. Tabla de reglas

El formato está en `plantillas/formato_de_reglas.md`. Lo que prohíbe cada página está en su archivo de `paginas/`, y el punto 4 dice qué regla mirar en cada una.

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| MP-01 | marcas_o_personajes | freno | contiene `ajeno` salvo permiso_de_la_marca | recomendada | todos | todos | Con un personaje, escudo o logo de otro, no se arma la publicación sin su permiso escrito. Google exige esa autorización (GG-121); frenar igual en todas las páginas es criterio nuestro | criterio_nuestro | no_corresponde | [políticas de Google](https://support.google.com/merchants/answer/6149970?hl=en) | 24-dic-2026 | |
| MP-02 | marcas_o_personajes | a_mano | El permiso lo da el dueño del personaje o la marca, no quien modeló el archivo | obligatoria | todos | cuando:lo_fabrico | Una licencia Creative Commons no da permiso sobre marcas ni patentes. Que alcance a un personaje es lectura nuestra | oficial | confirmada_en_la_fuente | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/legalcode.en) | 24-dic-2026 | |
| MP-03 | todos_los_textos | palabra_con_prueba | `oficial`, `oficiales`, `réplica`, `réplicas`, `autorizado por`, `autorizada por`, `con licencia de` pide permiso_de_la_marca | recomendada | todos | todos | Estas palabras dan a entender un vínculo con la marca, y solo se usan con el permiso de su dueño | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| MP-04 | todos_los_textos | palabra_con_prueba | `producto original`, `productos originales`, `100% original`, `100 % original`, `original de fábrica` pide prueba_guardada | recomendada | todos | cuando:lo_revendo | En una reventa, solo se dice que es original si la persona guarda la factura de compra | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| MP-05 | foto | a_mano | Sin logos ni personajes de otros a la vista | recomendada | todos | cuando:lo_fabrico | Si en la foto se ve el logo de otra marca, conviene sacarla de nuevo sin él. En Mercado Libre y en Google es más que un consejo: ML-75 y GG-118 | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |

- **MP-03 y MP-04 en una reventa.** Los dos datos suelen estar en `no_aplica`, y entonces la palabra no va. Si la persona la quiere usar y tiene con qué, se anota: en `permiso_de_la_marca`, `si:` y el papel que la nombra distribuidora; en `prueba_guardada`, `si:` y la factura de compra.
- **En MP-01** la IA no dice "la página no lo pide": usa el texto del punto 3. Es el freno al que mandan `GG-121`, `SH-76` y `AM-102`. Si la página tiene su propio `freno` por marcas, como `FM-42`, se nombran los dos.
- **`réplica` y MP-03.** Con permiso, MP-03 la deja pasar. Las reglas de Google, del catálogo de Meta y de WhatsApp Business no hacen esa salvedad: ahí no se usa, tampoco con permiso (`GG-119`, `MW-108`). `TN-81`, de Pago Nube, no lo aclara.

## 2. Qué se anota en la ficha

Las preguntas están en `preguntas.md`, tema Marcas. Si la persona contesta solo "lo dibujé yo", falta saber de quién es el personaje:
> ¿Lo inventaste vos, o es de una serie, una película, un juego, un club o una empresa?

| Caso | `marcas_o_personajes` | Qué pasa |
|---|---|---|
| No aparece nada de otros | `ninguno` | Sigue |
| Lo inventó y lo dibujó la persona | `propio:` y cuál | Sigue |
| Lo dibujó la persona, pero es de una serie, una película o un juego | `ajeno:` y cuál | Frena. Dibujarlo no cambia de quién es |
| Escudo de un club, logo de una empresa | `ajeno:` y cuál | Frena |
| Lleva el nombre o una imagen de una película, una serie o un juego, aunque no haya un personaje | `ajeno:` y cuál | Frena (`GG-121`) |
| Modelo con licencia para vender, de un personaje conocido | `ajeno:` y cuál | Frena (MP-02) |
| Copia de un producto o de un logo de marca, o parecida a propósito | `ajeno:` y cuál | Frena |
| Un cliente encarga piezas con su propio logo | `ajeno:` y cuál | Se destraba con el permiso escrito de ese cliente |
| Es compatible con otra marca y no lleva su logo | `ninguno` | Sigue. Dónde y cómo se nombra esa marca cambia con la página: punto 4 |
| Reventa de un producto de marca, comprado al fabricante o a un distribuidor | `ninguno` | Sigue. La marca va en `marca`. Si cobra con Pago Nube, en Argentina, falta algo más: mirá abajo |

La tabla es criterio nuestro, salvo lo que dicen MP-02 y las reglas de las páginas que nombra.

- **Reventa con Pago Nube, en Argentina.** Pago Nube es el medio de cobro de Tiendanube, y `TN-81` no acepta productos de marca sin autorización, tampoco en una reventa de originales. Preguntarlo es criterio nuestro. La IA pregunta si la persona tiene esa autorización. Si no la tiene, se lo avisa antes de entregar.
- **La IA mira las fotos.** Si ve un personaje, un escudo o un logo que la ficha no nombra, pregunta. No adivina de quién es.
- **Si la IA reconoce un personaje que ya existe,** lo dice, aunque la persona conteste que lo dibujó ella.
- **Qué permiso destraba:** uno escrito, del dueño de la marca o el personaje, que deje vender ese producto. Se anota `si:`, de quién y de qué día. El permiso de quien hizo el archivo no sirve para esto.

## 3. Qué dice la IA

Estos textos van con "vos". Si `trato` es `tu`, se pasan a "tú" sin cambiar nada más.

**Cuando se frena:**
> En este producto aparece (cuál), que es de otro. Sin un permiso escrito de su dueño no te armo la publicación: hay páginas que lo prohíben y pueden suspenderte la cuenta. Que el archivo del modelo se pueda vender no alcanza. Podés: a) pedirle el permiso al dueño; b) hacer una versión tuya, sin el personaje ni el logo; c) seguir con otro producto. ¿Qué preferís?

**Lo que la IA no hace:**

- Cambiarle o sacarle el nombre al personaje, o escribirlo con otras letras, y publicar lo mismo.
- Sacar la marca del texto y dejarla en la foto.
- Escribir "inspirado en" para nombrar una marca ajena.

**Cómo se aclara que no es de la marca.** El control busca palabras y no entiende un "no": "no es un producto oficial" también salta. Se escribe así, en la descripción: "Compatible con (marca), sin relación con esa marca." No nombra a tu negocio porque el catálogo de Meta aconseja no ponerlo ahí (`MW-22`).

## 4. Qué pide cada página

La regla completa, su link y su fecha están en el archivo de cada página. Donde piden cosas distintas, vale la de la página donde se publica.

| Página | Con algo de otro en el producto | Para decir con qué otra marca funciona |
|---|---|---|
| Mercado Libre | Sin réplicas ni marcas que no hicieron o no autorizaron el producto (`ML-98`). Fotos sin logos, personajes ni marcas ajenas (`ML-75`). Clips solo con lo propio o autorizado (`ML-92`) | "Para" o "compatible con", también en el título (`ML-07`). Nunca "tipo" ni "símil" (`ML-08`). Una pieza impresa no se une a la ficha del original (`ML-24`) |
| Tiendanube | Violar marcas o derechos de autor puede costar la cuenta (`TN-80`). Con Pago Nube, en Argentina, tampoco van réplicas, productos de marca sin autorización (`TN-81`) ni lo "inspirado en" una marca que use su nombre, su logo o sus fotos (`TN-82`) | Sin regla propia en su archivo |
| Shopify | Nada que infrinja marcas o derechos de autor (`SH-76`) | Sin regla propia en su archivo |
| WooCommerce | Sin regla propia. Lectura nuestra: cuentan la ley del país, el alojamiento y el medio de pago (punto 1 de su archivo) | Sin regla propia en su archivo |
| Google | Sin marcas ni logos iguales o casi iguales a los de otro (`GG-118`). Sin réplica, imitación, clon ni símil junto a una marca ajena (`GG-119`). Personajes, películas y juegos, solo con autorización (`GG-121`). Vender falsificaciones puede suspender la cuenta ([falsificaciones](https://support.google.com/merchants/answer/6149993?hl=en), leída el 24-dic-2026) | "Compatible con", y se aclara que no es de esa marca (`GG-120`). La marca y el código de fabricante son los de quien hizo el producto (`GG-75`) |
| Facebook Marketplace | Tiene su propio freno: ni falsificaciones, ni imitaciones, ni lo que sugiera un vínculo con una marca (`FM-42`) | Mejor no en el título (`FM-06`). En la descripción, con la frase del punto 3 |
| Catálogo de Meta y WhatsApp Business | Sin réplicas, imitaciones ni vínculos falsos con una marca (`MW-108`) | Sin regla propia en su archivo. Con la frase del punto 3, para no sugerir un vínculo |
| Amazon México | Sin copiar marcas, patentes, diseños ni obras de otros (`AM-102`) | "Compatible con" o "repuesto para", antes de la marca, en la descripción y las viñetas (`AM-35`). Nunca en los términos ocultos (`AM-37`) ni para compararse (`AM-22`) |

- **De dónde salen.** Son `oficial`, salvo dos grupos: `ML-08`, `ML-28`, `ML-75` y `ML-98` están `sin_confirmar`; `ML-24`, `FM-06` y `WC-26` son criterio nuestro.
- **Donde no hay regla propia,** se usa la frase del punto 3. Es criterio nuestro. Si la tienda manda el producto a Google, valen también las de Google.
- **Qué va en `marca` si no es reventa.** El nombre de tu negocio en Tiendanube, Shopify, WooCommerce, Google y el catálogo de Meta (`TN-18`, `SH-19`, `WC-26`, `GG-66`, `MW-34`). Tu marca o "Genérica" en Mercado Libre (`ML-28`). La que lleva puesta el producto, o genérico, en Amazon (`AM-47`). Google no acepta "genérico" (`GG-65`). La marca de otro no va en ninguna: lo dicen `ML-28`, `MW-34`, `AM-48` y `GG-75`, y en las demás es criterio nuestro.

## 5. Qué no pudimos comprobar

- **Mercado Libre:** su guía de [propiedad intelectual](https://vendedores.mercadolibre.com.ar/aprender/nota/como-publicar-sin-infringir-propiedad-intelectual?guideKeyId=GE31) no se abrió. `ML-08`, `ML-28`, `ML-75`, `ML-98` y `ML-99`, la de las denuncias de marca, están `sin_confirmar`.
- **Nombrar otra marca en Mercado Libre:** la página de `ML-98` no se abrió. La salvedad que trae, para decir "compatible con", no sale de ahí: la tomamos de `ML-07`, leída en la página oficial de Argentina. En los otros países no lo comprobamos.
- **El logo de fábrica en una reventa:** `ML-75` no aclara si alcanza al logo que el producto ya trae puesto.
- **Patentes y diseños registrados:** Amazon los nombra (`AM-102`), pero la ficha no los pregunta y ningún freno los detecta.
- **Dibujos de fans, parodias y personajes viejos:** no investigamos qué permite la ley de cada país. Se tratan como ajenos.
