# Facebook Marketplace

## 1. Países y para quién conviene

- prefijo: FM
- paises: argentina, mexico, chile, colombia, peru, uruguay
- canales: no_tiene

Sirve para vender cerca y arreglar por chat. No pide página web ni planilla. Los seis países están en la [lista de disponibilidad](https://www.facebook.com/help/1968285150185577/), leída en la página oficial el 24-dic-2026.

**Lo primero que la IA le avisa a la persona, siempre:** Meta piensa Marketplace para particulares. Si publica un negocio, lo puede bloquear o sacarle publicaciones (`FM-46`). Por eso conviene como un canal más, nunca como el único: esto último es consejo nuestro.

- **La prohibición con todas las letras** para negocios está escrita para el Espacio Económico Europeo, Filipinas e India. No nombra a Latinoamérica ([políticas de comercio](https://www.facebook.com/policies_center/commerce/), leídas el 24-dic-2026).
- **Quién puede entrar:** mayores de edad con la cuenta de Facebook activa (`FM-47`).
- **Qué no se vende acá,** aunque en otra página se pueda: archivos para descargar, armas y sus accesorios, imitaciones, servicios y productos de salud (`FM-41` a `FM-45`). Se mira antes de escribir nada.

## 2. Tabla de reglas

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FM-01 | titulo | completar | si | obligatoria | todos | todos | La ayuda pide completar los datos y no da la lista; tomamos el título como obligatorio | criterio_nuestro | no_corresponde | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-02 | titulo | max_caracteres | 65 | recomendada | todos | todos | Conviene un título de hasta 65 caracteres; la idea sale de los títulos del catálogo de Meta | criterio_nuestro | no_corresponde | [títulos del catálogo](https://www.facebook.com/business/help/2104231189874655) | 24-dic-2026 | |
| FM-03 | titulo | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de título, y los números de otros sitios no coinciden | no_publicado | la_abre_una_persona | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-04 | titulo | a_mano | Qué es, material o medida, y uso, con las palabras del comprador | recomendada | todos | todos | Meta compara las palabras del producto con lo que la gente busca; cómo armar el título es consejo nuestro | criterio_nuestro | no_corresponde | [orden de Marketplace](https://transparency.meta.com/features/explaining-ranking/fb-marketplace/) | 24-dic-2026 | |
| FM-05 | titulo | texto_prohibido | `clase:mayusculas` | recomendada | todos | todos | El título no va todo en mayúsculas | criterio_nuestro | no_corresponde | [títulos del catálogo](https://www.facebook.com/business/help/2104231189874655) | 24-dic-2026 | |
| FM-06 | titulo | a_mano | Sin palabras de relleno ni marcas ajenas | recomendada | todos | todos | El título no lleva relleno ni nombra marcas de otros | criterio_nuestro | no_corresponde | [títulos del catálogo](https://www.facebook.com/business/help/2104231189874655) | 24-dic-2026 | |
| FM-07 | precio | completar | si | obligatoria | todos | todos | La ayuda pide completar los datos y no da la lista; tomamos el precio como obligatorio | criterio_nuestro | no_corresponde | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-08 | precio | formato_de_dato | numero | recomendada | todos | todos | El precio va en cifras, sin palabras como "consultar" | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| FM-09 | precio | a_mano | El precio real, nunca 0 ni 1 para llamar la atención | recomendada | todos | todos | Se pone lo que se va a cobrar; la ayuda dice que con 0 la publicación aparece como gratis | criterio_nuestro | no_corresponde | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-10 | categoria | completar | si | obligatoria | todos | todos | La ayuda pide completar los datos y no da la lista; tomamos la categoría como obligatoria | criterio_nuestro | no_corresponde | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-11 | categoria | a_mano | La más específica que ofrezca la pantalla | recomendada | todos | todos | Meta usa la categoría para encontrar productos parecidos; elegir la más específica es consejo nuestro | criterio_nuestro | no_corresponde | [orden de Marketplace](https://transparency.meta.com/features/explaining-ranking/fb-marketplace/) | 24-dic-2026 | |
| FM-12 | condicion | completar | si | obligatoria | todos | todos | La ayuda pide completar los datos y no da la lista; tomamos el estado como obligatorio | criterio_nuestro | no_corresponde | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-13 | condicion | a_mano | Nuevo, si está recién hecho | recomendada | todos | cuando:lo_fabrico | Meta usa el estado para encontrar productos parecidos; una pieza recién hecha va como nueva | criterio_nuestro | no_corresponde | [orden de Marketplace](https://transparency.meta.com/features/explaining-ranking/fb-marketplace/) | 24-dic-2026 | |
| FM-14 | descripcion | completar | si | recomendada | todos | todos | La ayuda aconseja una descripción detallada | oficial | confirmada_en_la_fuente | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-15 | descripcion | min_caracteres | 300 | recomendada | todos | todos | Conviene llegar a 300 caracteres para que entren los datos de FM-18 | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| FM-16 | descripcion | max_caracteres | 1000 | recomendada | todos | todos | Conviene no pasar de 1000 caracteres | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| FM-17 | descripcion | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de descripción | no_publicado | la_abre_una_persona | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-18 | descripcion | a_mano | Medidas, material, color, cantidad, días de fabricación y cómo se entrega | recomendada | todos | todos | La descripción contesta lo que el comprador preguntaría por chat, solo con datos ciertos | criterio_nuestro | no_corresponde | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-19 | ubicacion | completar | si | obligatoria | todos | todos | La ayuda pide completar los datos y no da la lista; tomamos la ubicación como obligatoria | criterio_nuestro | no_corresponde | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-20 | ubicacion | a_mano | Ciudad o barrio, nunca la dirección exacta | recomendada | todos | todos | Meta usa la distancia al comprador; no dar la dirección es consejo nuestro | criterio_nuestro | no_corresponde | [orden de Marketplace](https://transparency.meta.com/features/explaining-ranking/fb-marketplace/) | 24-dic-2026 | |
| FM-21 | stock | a_mano | Cantidad solo si hay unidades iguales listas | recomendada | todos | todos | Con 10 unidades o menos, la publicación muestra cuántas quedan; cuándo cargarla es consejo nuestro | criterio_nuestro | no_corresponde | [editar una publicación](https://www.facebook.com/help/514314075439323/) | 24-dic-2026 | |
| FM-22 | codigo_de_barras | completar | no_publicado | no_corresponde | todos | todos | La guía para vender no pide código de barras | no_publicado | confirmada_en_la_fuente | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-23 | caracteristicas | a_mano | no_publicado | no_corresponde | todos | todos | No encontramos qué datos extra pide cada categoría | no_publicado | la_abre_una_persona | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-24 | variantes | a_mano | no_publicado | no_corresponde | todos | cuando:tiene_variantes | No encontramos cómo se cargan los colores o tamaños de un mismo producto | no_publicado | la_abre_una_persona | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-25 | variantes | a_mano | Una publicación por producto, con colores y medidas en la descripción | recomendada | todos | cuando:tiene_variantes | Como no sabemos si hay variantes en la pantalla, los colores y medidas se cuentan en el texto | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| FM-26 | foto_1 | completar | si | obligatoria | todos | todos | Agregar fotos es un paso de la guía para vender | oficial | confirmada_en_la_fuente | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-27 | foto | max_cantidad | 10 | obligatoria | todos | todos | Máximo de fotos que deja subir la pantalla de artículo en venta, contando la principal | sin_confirmar | la_abre_una_persona | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-28 | foto | min_cantidad | 4 | recomendada | todos | todos | Conviene subir al menos 4 fotos, como aconseja Meta para su catálogo | criterio_nuestro | no_corresponde | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| FM-29 | foto | a_mano | Varias, claras y sacadas por la persona | recomendada | todos | todos | La ayuda aconseja fotos propias y no las bajadas de la web de una empresa | oficial | confirmada_en_la_fuente | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-30 | foto | foto_min_px | no_publicado | no_corresponde | todos | todos | La ayuda no publica una medida de foto | no_publicado | confirmada_en_la_fuente | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-31 | foto | foto_min_px | 1024x1024 | recomendada | todos | todos | Conviene una foto de 1024 por 1024 o más, la medida del catálogo de Meta | criterio_nuestro | no_corresponde | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| FM-32 | foto | foto_proporcion | 1:1 | recomendada | todos | todos | Conviene la foto cuadrada: así la muestran las tiendas de Facebook e Instagram | criterio_nuestro | no_corresponde | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| FM-33 | foto | foto_max_mb | <8 | recomendada | todos | todos | Conviene que pese menos de 8 MB; la ayuda de Marketplace no publica un tope | criterio_nuestro | no_corresponde | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| FM-34 | foto | foto_formatos | `jpg` | recomendada | todos | todos | Conviene JPG; la ayuda de Marketplace no publica qué formatos acepta | criterio_nuestro | no_corresponde | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| FM-35 | foto | a_mano | Sin texto escrito encima | recomendada | todos | todos | Marketplace no dice nada de fondo, texto ni logos; el catálogo de Meta pide fotos sin texto encima | criterio_nuestro | no_corresponde | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| FM-36 | video | a_mano | no_publicado | no_corresponde | todos | todos | No encontramos en la ayuda si acepta video ni con qué límites | no_publicado | la_abre_una_persona | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |
| FM-37 | foto | a_mano | Solo como foto de ambiente; el producto se muestra con fotos reales | recomendada | todos | cuando:foto_hecha_con_ia | Una foto hecha con IA no se usa para mostrar cómo es el producto | criterio_nuestro | no_corresponde | [transparencia de IA](https://transparency.meta.com/enforcement/taking-action/transparency-for-ai-generated-media/) | 24-dic-2026 | |
| FM-38 | foto | aviso_ia | campo:descripcion=La foto de ambiente está hecha con IA | recomendada | todos | cuando:foto_hecha_con_ia | Meta exige avisar en publicaciones si algo parece real y lo hizo una IA; no nombra a Marketplace, y avisar en la descripción es consejo nuestro | criterio_nuestro | no_corresponde | [transparencia de IA](https://transparency.meta.com/enforcement/taking-action/transparency-for-ai-generated-media/) | 24-dic-2026 | |
| FM-39 | foto | a_mano | Avisar en la descripción si el retoque cambió algo importante | recomendada | todos | cuando:foto_retocada_con_ia | La regla general de Meta no pide aviso por retoques menores, como el color o desenfocar el fondo | criterio_nuestro | no_corresponde | [transparencia de IA](https://transparency.meta.com/enforcement/taking-action/transparency-for-ai-generated-media/) | 24-dic-2026 | |
| FM-40 | foto | aviso_ia | no_publicado | no_corresponde | todos | cuando:foto_hecha_con_ia | No sabemos si la pantalla de Marketplace trae una opción para avisar que una foto es de IA | no_publicado | la_abre_una_persona | [transparencia de IA](https://transparency.meta.com/enforcement/taking-action/transparency-for-ai-generated-media/) | 24-dic-2026 | |
| FM-41 | nombre | freno | contiene `STL`, `PDF`, `archivo digital`, `descargable` | obligatoria | todos | todos | No se venden archivos para descargar. Meta nombra PDF, música y juegos; que un STL entre ahí es lectura nuestra | oficial | confirmada_en_la_fuente | [productos digitales](https://www.facebook.com/policies_center/commerce/subscriptions_and_digital_products) | 24-dic-2026 | |
| FM-42 | marcas_o_personajes | freno | contiene `ajeno` salvo permiso_de_la_marca | obligatoria | todos | todos | No se venden falsificaciones, imitaciones ni lo que sugiera un vínculo con una marca. Que alcance a un personaje es lectura nuestra | oficial | confirmada_en_la_fuente | [derechos de terceros](https://www.facebook.com/policies_center/commerce/third_party_infringement) | 24-dic-2026 | |
| FM-43 | categoria | a_mano | Ningún arma, pieza o accesorio de arma, airsoft ni cuchillo | obligatoria | todos | todos | Las armas, sus piezas y accesorios, el airsoft y los cuchillos están prohibidos | oficial | confirmada_en_la_fuente | [armas](https://www.facebook.com/policies_center/commerce/weapons_ammunition_and_explosives) | 24-dic-2026 | |
| FM-44 | categoria | a_mano | Ningún servicio, tampoco el de imprimir en 3D por encargo | obligatoria | todos | todos | Un servicio no va como artículo; solo se ofrece en la sección de empleos | oficial | confirmada_en_la_fuente | [qué no se puede vender](https://www.facebook.com/help/130910837313345/) | 24-dic-2026 | |
| FM-45 | categoria | a_mano | Ningún producto médico o de salud | obligatoria | todos | todos | Los productos médicos y de salud están prohibidos | oficial | confirmada_en_la_fuente | [políticas de comercio](https://www.facebook.com/policies_center/commerce/) | 24-dic-2026 | |
| FM-46 | cuenta | a_mano | Avisar que es para particulares y que un negocio puede perder publicaciones | recomendada | todos | todos | Meta define Marketplace para particulares; a un negocio lo puede bloquear o sacarle publicaciones | oficial | confirmada_en_la_fuente | [disponibilidad](https://www.facebook.com/help/1968285150185577/) | 24-dic-2026 | |
| FM-47 | cuenta | a_mano | Mayor de edad y con la cuenta de Facebook activa | obligatoria | todos | todos | Una cuenta nueva, sin uso o un perfil adicional puede no tener acceso a Marketplace | oficial | confirmada_en_la_fuente | [disponibilidad](https://www.facebook.com/help/1968285150185577/) | 24-dic-2026 | |
| FM-48 | cuenta | a_mano | Ningún programa que entre o junte datos solo | obligatoria | todos | todos | Los términos prohíben el acceso automático sin permiso, aun con la cuenta propia | oficial | confirmada_en_la_fuente | [términos de Meta](https://www.facebook.com/legal/terms) | 24-dic-2026 | |
| FM-49 | planilla | a_mano | no_publicado | no_corresponde | todos | todos | No encontramos en la ayuda una planilla para que un particular cargue varios productos | no_publicado | confirmada_en_la_fuente | [vender algo](https://www.facebook.com/help/561376580709359/) | 24-dic-2026 | |

Un título armado así, de un producto inventado: `Soporte de auriculares para escritorio, PLA negro, 25 cm`.

Las palabras de `FM-41` las elegimos nosotros para que el control detecte un archivo. Si el producto es un archivo y su nombre no las usa, se frena igual.

## 3. Cómo ordena los resultados

Lo que sigue sale de la ficha de Meta sobre el [orden de Marketplace](https://transparency.meta.com/features/explaining-ranking/fb-marketplace/), con fecha 30-sep-2026 y leída en la página oficial el 24-dic-2026. Meta junta publicaciones nuevas y relevantes, se queda con unas mil y le pone un puntaje a cada una.

| Qué mira | Qué dice la página | ¿Se mejora con texto y fotos? |
|---|---|---|
| Palabras | Compara lo que la persona buscó o miró con las palabras del producto | Sí: título y descripción |
| Categoría y estado | Los usa para encontrar productos parecidos | Sí: elegirlos bien |
| Clics | Cuánta gente abre la publicación | Sí: primera foto, título y precio claro |
| Fotos | Si la gente las toca y pasa de una a otra | Sí: varias y útiles |
| Lectura | Cuánto baja la gente en la página | Sí: una descripción que contesta dudas |
| Mensajes, guardados y compartidos | Suman | En parte |
| Fraude, baja calidad o algo contra las reglas | La publicación baja o desaparece | Sí: no hacerlo |
| Novedad | Qué tan reciente es | No |
| Distancia | Qué tan cerca está el comprador | No |
| Precio | Es una de las señales | No |

**Qué no se sabe**

- Cuánto pesa cada cosa: Meta no lo publica. Nadie puede prometer un lugar en la lista.
- Si borrar y volver a publicar ayuda. No encontramos que Meta lo diga, y los [términos](https://www.facebook.com/legal/terms) prohíben el spam.
- Si contestar rápido cambia el orden. Lo que sí da es una [insignia de vendedor](https://www.facebook.com/help/1684084458520855/); también hay por ventas y por calificaciones.

Además, el comprador puede [ordenar la lista](https://www.facebook.com/help/1889067784738765) por sugeridos, por distancia o por fecha.

## 4. Cómo sacar y cargar los productos

**En corto:** se carga a mano, de a una publicación. La IA escribe y la persona pega. La `forma_de_carga` es siempre `pegar`.

### Sacar lo que ya está publicado

No encontramos una forma de exportar las publicaciones propias. Se hace a mano:

1. Abrí cada publicación tuya.
2. Copiá el título, el precio, la categoría, el estado y la descripción, y pegáselos a la IA.
3. Pasale también las fotos originales, si las tenés.
4. Guardá una copia de ese texto antes de cambiar nada.

### Cargar un producto

Los pasos salen de la ayuda [vender algo](https://www.facebook.com/help/561376580709359/), leída en inglés en la página oficial el 24-dic-2026. En castellano los botones pueden llamarse un poco distinto.

1. Entrá a Facebook con tu cuenta y abrí **Marketplace**.
2. Tocá **Crear publicación**.
3. Elegí **Artículo en venta**.
4. Subí las fotos en el orden que te dio la IA, con `foto_1` primero.
5. Pegá cada texto en su lugar y elegí la categoría, el estado y la ubicación.
6. Tocá **Siguiente**. Si el botón queda gris, falta completar algo obligatorio.
7. Revisá todo y tocá **Publicar**.
8. Anotá la fecha en la planilla de control.

**Si te rechazan una publicación,** podés pedir que la revisen hasta 180 días después ([publicación rechazada](https://www.facebook.com/help/2193854224216494/), leída el 24-dic-2026).

### Otros caminos, y por qué no

| Camino | Qué pasa |
|---|---|
| Programas o extensiones que publican, renuevan o leen solos | No usarlos. Los términos prohíben el acceso automático sin permiso (`FM-48`); que alcance a estas extensiones es lectura nuestra |
| Darle tu contraseña a la IA o a otro programa | Nunca. Para esto no hace falta |
| [App Seller](https://about.fb.com/news/2026/07/introducing-seller-app-facebook-marketplace/) de Meta, que carga varias juntas | Al 24-jul-2026, solo para iPhone y en Estados Unidos |
| [Ayudas con IA](https://about.fb.com/news/2026/03/facebook-marketplace-new-meta-ai-tools-make-selling-faster-and-easier/) dentro de Marketplace, como el borrador desde una foto | La nota, del 12-mar-2026, no dice en qué países. Si te aparece, compará lo que escribe con tu ficha antes de publicar |
| [Conexión para socios](https://developers.facebook.com/docs/marketplace/partnerships) | Es para empresas socias de Meta |
| [Conector de Meta para IA](https://developers.facebook.com/documentation/mcp) | Al 15-dic-2026, su lista es de catálogo y anuncios. No aparece Marketplace |

## 5. Orden de los campos en la pantalla

La ayuda dice que primero van las fotos y después los datos. El orden entre los datos no lo pudimos ver: este es el que usamos nosotros. Si tu pantalla muestra otro, seguí el de tu pantalla.

| orden | campo | en_la_pantalla | en_la_planilla | accion | sale_de |
|---|---|---|---|---|---|
| 1 | foto_1 | sin_confirmar | no_tiene | subir | lista |
| 2 | foto_2 | sin_confirmar | no_tiene | subir | lista |
| 3 | titulo | sin_confirmar | no_tiene | pegar | lista |
| 4 | precio | sin_confirmar | no_tiene | pegar | lista |
| 5 | categoria | sin_confirmar | no_tiene | elegir | lista |
| 6 | condicion | sin_confirmar | no_tiene | elegir | lista |
| 7 | descripcion | sin_confirmar | no_tiene | pegar | lista |
| 8 | ubicacion | sin_confirmar | no_tiene | elegir | lista |
| 9 | stock | sin_confirmar | no_tiene | pegar | lista |
| 10 | variantes | sin_confirmar | no_tiene | elegir | lista |

- **`foto_2`** vale para todas las que siguen: `foto_3`, `foto_4`.
- **`stock`** va solo si hay unidades iguales listas (`FM-21`).
- **Los colores y tamaños** van dentro de `descripcion` (`FM-25`). La tabla `variantes` queda en la publicación para controlarla: no se carga.

## 6. Qué no pudimos comprobar

Leímos la ayuda de Meta sin entrar a ninguna cuenta. Esto se ve recién en la pantalla de artículo en venta:

- **Cuántas fotos deja subir (`FM-27`).** Mientras esa fila diga `sin_confirmar`, su número es el más bajo de los que dan otros sitios, que no coinciden entre sí. Si tu pantalla muestra otro, vale el de tu pantalla.
- **El largo máximo del título y de la descripción** (`FM-03` y `FM-17`).
- **Qué campos son obligatorios,** cómo se llaman en castellano y en qué orden aparecen.
- **Si hay variantes** y qué datos extra pide cada categoría (`FM-23` y `FM-24`).
- **Si acepta video** y con qué límites (`FM-36`).
- **Si hay una opción para avisar que una foto es de IA** (`FM-40`).

**Las páginas de ayuda de Facebook se leyeron una sola vez,** el 24-dic-2026. Cuando quisimos comprobarlas con un programa, llegaron sin el texto.

Esto tampoco lo encontramos en las páginas que leímos:

- Qué medida, peso y formato de foto acepta (`FM-30`, `FM-33` y `FM-34`).
- Si hay un tope de publicaciones por día. Un sitio ajeno da un número sin decir de dónde sale, y no lo usamos.
- Si las ayudas con IA de Meta ya funcionan en Latinoamérica.
- Si volver a publicar mejora el lugar en la lista.
- Si Meta trata distinto a un producto que se fabrica a pedido. No lo investigamos.
