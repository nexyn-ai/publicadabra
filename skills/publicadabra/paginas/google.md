# Google (fichas gratis)

Son las fichas de producto que Google muestra sin cobrar. Se manejan desde una cuenta de Google Merchant Center, y cada ficha lleva al comprador a la página del producto en tu tienda.

## 1. Países y para quién conviene
- prefijo: GG
- paises: argentina, mexico, chile, colombia, peru, uruguay
- canales: no_tiene

| País | Moneda | Pestaña Shopping |
|---|---|---|
| `argentina` | ARS | sí |
| `mexico` | MXN | sí |
| `chile` | CLP | sí |
| `colombia` | COP | sí |
| `peru` | PEN | no figura |
| `uruguay` | UYU | no figura |

- En Perú y Uruguay hay fichas gratis, pero la lista de Google no marca la pestaña Shopping ([países y monedas](https://support.google.com/merchants/answer/160637?hl=en), leída el 24-dic-2026).
- En Argentina, México, Chile y Colombia también pueden salir en el panel del producto ([fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en)).
- **Conviene** si ya tenés tienda propia (Tiendanube, Shopify, WooCommerce u otra): la ficha no cuesta nada y usa lo que ya cargaste ahí.
- **Si no tenés una página propia por producto, salteala.** Google pide ese link (`GG-22`).
- Podés mostrar un producto en otro país de la lista si configurás el envío hasta ahí. Los textos pueden ir en español ([países y monedas](https://support.google.com/merchants/answer/160637?hl=en)).

## 2. Tabla de reglas

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| GG-01 | foto | foto_min_px | 500x500 | obligatoria | todos | todos | Toda foto mide al menos 500 por 500. La guía de productos locales todavía dice 100, y 250 para ropa: va la más estricta | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | 31-ene-2027 |
| GG-02 | titulo | aviso_ia | campo:structured_title=trained_algorithmic_media | obligatoria | todos | cuando:texto_hecho_con_ia | Un título hecho con IA se manda en otro campo, que lo dice | oficial | confirmada_en_la_fuente | [contenido con IA](https://support.google.com/merchants/answer/14743464?hl=en) | 24-dic-2026 | |
| GG-03 | titulo | completar | si | obligatoria | todos | todos | Todo producto lleva título: en `title` o, si lo hizo una IA, en `structured_title` | oficial | confirmada_en_la_fuente | [título](https://support.google.com/merchants/answer/6324415?hl=en) | 24-dic-2026 | |
| GG-04 | titulo | max_caracteres | 150 | obligatoria | todos | todos | El título admite hasta 150 caracteres. Si se pasa, Google lo corta y avisa | oficial | confirmada_en_la_fuente | [título](https://support.google.com/merchants/answer/6324415?hl=en) | 24-dic-2026 | |
| GG-05 | titulo | a_mano | Lo que distingue al producto va al principio | recomendada | todos | todos | Conviene decir qué es, el material, la medida y el color, con lo importante primero | oficial | confirmada_en_la_fuente | [título](https://support.google.com/merchants/answer/6324415?hl=en) | 24-dic-2026 | |
| GG-06 | titulo | texto_prohibido | `clase:mayusculas` | obligatoria | todos | todos | El título no va todo en mayúsculas | oficial | confirmada_en_la_fuente | [título](https://support.google.com/merchants/answer/6324415?hl=en) | 24-dic-2026 | |
| GG-07 | titulo | a_mano | Sin promoción, precio, envío, nombre del negocio ni símbolos raros | obligatoria | todos | todos | Nada de eso va en el título. La oferta tiene su propio campo, `precio_oferta` | oficial | confirmada_en_la_fuente | [título](https://support.google.com/merchants/answer/6324415?hl=en) | 24-dic-2026 | |
| GG-08 | titulo | a_mano | El dato que cambia, también en el título | obligatoria | todos | cuando:tiene_variantes | Cada variante nombra en su título el color o la medida que la distingue | oficial | confirmada_en_la_fuente | [título](https://support.google.com/merchants/answer/6324415?hl=en) | 24-dic-2026 | |
| GG-09 | titulo | a_mano | Con `structured_title`, la columna `title` no va | obligatoria | todos | cuando:texto_hecho_con_ia + cuando:se_importa | Si llegan los dos títulos, Google usa `title`, que no dice que lo hizo una IA | oficial | confirmada_en_la_fuente | [título](https://support.google.com/merchants/answer/6324415?hl=en) | 24-dic-2026 | |
| GG-10 | descripcion | completar | si | obligatoria | todos | todos | Todo producto lleva descripción: en `description` o, si la hizo una IA, en `structured_description` | oficial | confirmada_en_la_fuente | [descripción](https://support.google.com/merchants/answer/6324468?hl=en) | 24-dic-2026 | |
| GG-11 | descripcion | max_caracteres | 5000 | obligatoria | todos | todos | La descripción admite hasta 5000 caracteres | oficial | confirmada_en_la_fuente | [descripción](https://support.google.com/merchants/answer/6324468?hl=en) | 24-dic-2026 | |
| GG-12 | descripcion | a_mano | Lo clave en los primeros 160 a 500 caracteres | recomendada | todos | todos | Lo más importante va al comienzo | oficial | confirmada_en_la_fuente | [descripción](https://support.google.com/merchants/answer/6324468?hl=en) | 24-dic-2026 | |
| GG-13 | descripcion | a_mano | Tamaño, material, edad y forma | recomendada | todos | todos | Son los datos que conviene contar, siempre que estén en la ficha. Sumar el uso y la terminación es un consejo nuestro | oficial | confirmada_en_la_fuente | [descripción](https://support.google.com/merchants/answer/6324468?hl=en) | 24-dic-2026 | |
| GG-14 | descripcion | texto_prohibido | `clase:link`, `clase:mayusculas` | obligatoria | todos | todos | La descripción no lleva links ni va en mayúsculas | oficial | confirmada_en_la_fuente | [descripción](https://support.google.com/merchants/answer/6324468?hl=en) | 24-dic-2026 | |
| GG-15 | descripcion | a_mano | Sin promociones ni comparaciones con otros productos | obligatoria | todos | todos | La descripción habla solo de este producto | oficial | confirmada_en_la_fuente | [descripción](https://support.google.com/merchants/answer/6324468?hl=en) | 24-dic-2026 | |
| GG-16 | descripcion | aviso_ia | campo:structured_description=trained_algorithmic_media | obligatoria | todos | cuando:texto_hecho_con_ia | Una descripción hecha con IA se manda en otro campo, que lo dice | oficial | confirmada_en_la_fuente | [contenido con IA](https://support.google.com/merchants/answer/14743464?hl=en) | 24-dic-2026 | |
| GG-17 | descripcion | a_mano | Con `structured_description`, la columna `description` no va | recomendada | todos | cuando:texto_hecho_con_ia + cuando:se_importa | Hacemos lo mismo que con el título, para que la marca de IA no se pierda | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| GG-18 | todos_los_textos | a_mano | La persona lee y corrige cada texto antes de publicarlo | recomendada | todos | cuando:texto_hecho_con_ia | Google Search pide revisar a mano lo que escribe una IA. Muchas páginas sin valor propio pueden contar como spam | oficial | confirmada_en_la_fuente | [uso de contenido con IA](https://developers.google.com/search/docs/fundamentals/using-gen-ai-content) | 24-dic-2026 | |
| GG-19 | codigo_propio | completar | si | obligatoria | todos | todos | Cada producto lleva un código tuyo, en la columna `id` | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-20 | codigo_propio | max_caracteres | 50 | obligatoria | todos | todos | El código admite hasta 50 caracteres | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-21 | codigo_propio | a_mano | Uno por variante, y siempre el mismo | obligatoria | todos | todos | El código no se cambia al corregir la ficha | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-22 | link_producto | completar | si | obligatoria | todos | todos | La ficha lleva a la página del producto en tu tienda | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-23 | link_producto | max_caracteres | 2000 | obligatoria | todos | todos | El link admite hasta 2000 caracteres | oficial | confirmada_en_la_fuente | [link](https://support.google.com/merchants/answer/6324416?hl=en) | 24-dic-2026 | |
| GG-24 | link_producto | a_mano | La página muestra lo mismo que la ficha | obligatoria | todos | todos | Producto, precio y disponibilidad coinciden en los dos lados | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-25 | link_producto | a_mano | Una página por producto, no una por cada forma de buscarlo | recomendada | todos | todos | Google aconseja escribir para personas y no repetir páginas para cada búsqueda | oficial | confirmada_en_la_fuente | [guía de IA de Google Search](https://developers.google.com/search/docs/fundamentals/ai-optimization-guide) | 24-dic-2026 | |
| GG-26 | foto_1 | completar | si | obligatoria | todos | todos | Todo producto lleva una foto principal | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-27 | foto | a_mano | El link de la foto, hasta 2000 caracteres | obligatoria | todos | cuando:se_importa | En la planilla va la dirección de cada foto, no el archivo | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-28 | foto | foto_min_px | 1500x1500 | recomendada | todos | todos | Google recomienda 1500 por 1500 o más | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-29 | foto | foto_max_megapixeles | 64 | obligatoria | todos | todos | Ninguna foto pasa los 64 megapíxeles | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-30 | foto | foto_max_mb | 16 | obligatoria | todos | todos | Cada foto pesa hasta 16 MB | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-31 | foto | foto_formatos | `jpg`, `png`, `webp`, `gif`, `bmp`, `tiff` | obligatoria | todos | todos | El GIF va sin animación, y la terminación del archivo es la verdadera | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-32 | foto | max_cantidad | 11 | obligatoria | todos | todos | Una principal y hasta 10 más. Las de ambiente se cuentan aparte | oficial | confirmada_en_la_fuente | [fotos adicionales](https://support.google.com/merchants/answer/6324370?hl=en) | 24-dic-2026 | |
| GG-33 | foto | a_mano | El producto ocupa de 75 % a 90 % de la foto | recomendada | todos | todos | Que se vea grande, sin llenar toda la foto | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-34 | foto | a_mano | Sin texto promocional, precio, QR, bordes, marcas de agua ni logos agregados | obligatoria | todos | todos | La foto va limpia: nada escrito ni pegado encima | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-35 | foto | a_mano | Sin logo en lugar de la foto, cartel de próximamente, ni dibujo o maqueta que no muestre el objeto real | obligatoria | todos | todos | Se tiene que ver el producto de verdad | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-36 | foto | a_mano | Solo productos que se venden juntos | obligatoria | todos | todos | No se mezclan en la foto productos que no vienen en la misma compra | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-37 | foto_1 | a_mano | Se ve la personalización | obligatoria | todos | todos | Vale solo para productos personalizados: la foto muestra cómo queda | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-38 | foto_1 | a_mano | Una foto propia por variante | obligatoria | todos | cuando:tiene_variantes | Cada color o medida lleva su foto | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-39 | foto_1 | a_mano | Foto de la pieza impresa, no el render | recomendada | todos | cuando:lo_fabrico | En impresión 3D, tomamos el render del programa de diseño como un dibujo: no reemplaza a la foto | criterio_nuestro | no_corresponde | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-40 | foto | foto_proporcion | no_publicado | no_corresponde | todos | todos | La página no fija una forma para la foto común | no_publicado | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-41 | foto | a_mano | no_publicado | no_corresponde | todos | todos | La página no menciona el color del fondo | no_publicado | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-42 | foto_de_ambiente | max_cantidad | 5 | obligatoria | todos | todos | Hasta 5 fotos del producto en uso o en un ambiente, aparte de las comunes | oficial | confirmada_en_la_fuente | [foto de ambiente](https://support.google.com/merchants/answer/9103186?hl=en) | 24-dic-2026 | |
| GG-43 | foto_de_ambiente | a_mano | Forma entre 2:1 y 2:3 | obligatoria | todos | todos | La foto de ambiente puede ser apaisada o vertical, dentro de ese rango | oficial | confirmada_en_la_fuente | [foto de ambiente](https://support.google.com/merchants/answer/9103186?hl=en) | 24-dic-2026 | |
| GG-44 | foto | aviso_ia | archivo:DigitalSourceType=TrainedAlgorithmicMedia | obligatoria | todos | cuando:foto_hecha_con_ia | Una imagen hecha con IA lleva esa marca adentro del archivo. Si salió de una fórmula, sin IA entrenada, el valor es `AlgorithmicMedia` | oficial | confirmada_en_la_fuente | [contenido con IA](https://support.google.com/merchants/answer/14743464?hl=en) | 24-dic-2026 | |
| GG-45 | foto | aviso_ia | archivo:DigitalSourceType=CompositeSynthetic | recomendada | todos | cuando:foto_retocada_con_ia | Si la foto retocada ya trae esta marca, no se borra. Google no pide agregarla | oficial | confirmada_en_la_fuente | [contenido con IA](https://support.google.com/merchants/answer/14743464?hl=en) | 24-dic-2026 | |
| GG-46 | foto | a_mano | No borrar la marca de IA ni los datos de origen (C2PA) | obligatoria | todos | todos | Si el archivo los trae, se quedan | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-47 | foto | a_mano | Mirar que la marca siga ahí después de achicar o exportar | recomendada | todos | todos | Vale para imágenes con IA. Muchos programas la borran al guardar (no lo medimos). Si no se puede comprobar, se usa una foto real | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| GG-48 | foto | a_mano | Sin ubicación ni datos de la cámara | recomendada | todos | todos | El comprador puede llegar a bajar la foto con sus datos ocultos. Se sacan esos y se deja la marca de IA | oficial | confirmada_en_la_fuente | [imagen](https://support.google.com/merchants/answer/6324350?hl=en) | 24-dic-2026 | |
| GG-49 | foto | aviso_ia | no_publicado | no_corresponde | todos | todos | No encontramos que las fichas gratis pidan un aviso a la vista del comprador. Su lista de leyes que obligan a avisar en anuncios no nombra países de Latinoamérica | no_publicado | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-50 | texto_alternativo | a_mano | Decir qué se ve en la foto, en la página de la tienda | recomendada | todos | todos | Para Google Search es el dato más importante que se le puede dar sobre una imagen. El nombre del archivo ayuda poco. Se carga en la tienda, no en esta página | oficial | confirmada_en_la_fuente | [imágenes en Google Search](https://developers.google.com/search/docs/appearance/google-images) | 24-dic-2026 | |
| GG-51 | video | a_mano | De 6 a 240 segundos, hasta 500 MB, 720p o más, forma 9:16, 16:9 o 1:1 | obligatoria | todos | todos | El video es opcional; si va, cumple esas medidas | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-52 | video | a_mano | Link de YouTube o directo al archivo, hasta 2000 caracteres | obligatoria | todos | todos | No sirve una página con otro reproductor. Acepta MP4, MOV, AVI y otros | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-53 | disponibilidad | completar | si | obligatoria | todos | todos | Todo producto dice si está disponible, igual que en la tienda | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-54 | disponibilidad | lista_de_valores | `in_stock`, `out_of_stock`, `preorder`, `backorder` | obligatoria | todos | todos | Va uno de estos valores, en inglés | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-55 | precio | completar | si | obligatoria | todos | todos | Todo producto lleva precio | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-56 | precio | formato_de_dato | numero_y_moneda | obligatoria | todos | todos | Número con punto para los centavos y la moneda en tres letras: 15000.00 ARS | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-57 | precio | a_mano | Igual al de la página y al del carrito | obligatoria | todos | todos | El precio no puede ser distinto en la tienda | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-58 | precio_oferta | formato_de_dato | numero_y_moneda | obligatoria | todos | todos | El precio con descuento va en su columna, escrito igual que el precio | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-59 | cuotas | a_mano | Meses, dos puntos y monto, sin anticipo | obligatoria | todos | todos | Las cuotas son opcionales. En Latinoamérica valen para todas las categorías, pero no se puede cargar un anticipo | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-60 | condicion | a_mano | Va siempre si es usado o reacondicionado | obligatoria | todos | todos | Google exige decirlo en esos dos casos | oficial | confirmada_en_la_fuente | [fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en) | 24-dic-2026 | |
| GG-61 | condicion | completar | si | obligatoria | todos | todos | La pedimos siempre: sin preguntar no se sabe si el producto cae en el caso anterior | criterio_nuestro | no_corresponde | [fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en) | 24-dic-2026 | |
| GG-62 | condicion | lista_de_valores | `new`, `refurbished`, `used` | obligatoria | todos | todos | Nuevo, reacondicionado o usado, en inglés | oficial | confirmada_en_la_fuente | [fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en) | 24-dic-2026 | |
| GG-63 | marca | a_mano | Va siempre si el producto es nuevo y tiene marca | obligatoria | todos | todos | Si no hay marca, el campo queda vacío y no se rellena. Google exceptúa libros, películas y música | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-64 | marca | max_caracteres | 70 | obligatoria | todos | todos | La marca admite hasta 70 caracteres | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-65 | marca | texto_prohibido | `genérico`, `sin marca`, `N/A`, `Generic`, `No brand`, `Does not exist` | obligatoria | todos | todos | Ninguna de esas palabras vale como marca | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-66 | marca | a_mano | El nombre de tu negocio | recomendada | todos | cuando:lo_fabrico | Es el camino que Google prefiere si lo fabricás y solo lo vendés vos | oficial | confirmada_en_la_fuente | [marca](https://support.google.com/merchants/answer/6324351?hl=en) | 24-dic-2026 | |
| GG-67 | codigo_de_barras | completar | si | obligatoria | todos | cuando:con_codigo_de_barras | Si el producto tiene código de barras, se carga. La especificación solo lo recomienda; vale esta página, que es la más estricta | oficial | confirmada_en_la_fuente | [datos obligatorios](https://support.google.com/merchants/answer/13889434?hl=en) | 24-dic-2026 | |
| GG-68 | codigo_de_barras | max_caracteres | 14 | obligatoria | todos | todos | El código tiene hasta 14 cifras | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-69 | codigo_de_barras | a_mano | No empieza con 2, 02 ni 04 | obligatoria | todos | todos | Google no acepta esos comienzos | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-70 | codigo_de_barras | a_mano | Nunca inventado: si no existe, vacío | obligatoria | todos | todos | Si revendés, van el código y la marca reales del producto | oficial | confirmada_en_la_fuente | [identificadores](https://support.google.com/merchants/answer/160161?hl=en) | 24-dic-2026 | |
| GG-71 | codigo_fabricante | completar | si | obligatoria | todos | cuando:sin_codigo_de_barras | Sin código de barras, Google pide el del fabricante. Lo hecho a medida es la excepción: ahí la ficha dice `no_tiene` | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-72 | codigo_fabricante | max_caracteres | 70 | obligatoria | todos | todos | El código del fabricante admite hasta 70 caracteres | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-73 | codigo_fabricante | a_mano | Un código tuyo, distinto en cada variante | recomendada | todos | cuando:lo_fabrico + cuando:sin_codigo_de_barras | Si lo fabricás, el fabricante sos vos: sirve tu código propio | oficial | confirmada_en_la_fuente | [identificadores](https://support.google.com/merchants/answer/160161?hl=en) | 24-dic-2026 | |
| GG-74 | codigo_fabricante | a_mano | No se adivina | obligatoria | todos | todos | Con un código adivinado, Google rechaza el producto | oficial | confirmada_en_la_fuente | [MPN](https://support.google.com/merchants/answer/6324482?hl=en) | 24-dic-2026 | |
| GG-75 | codigo_fabricante | a_mano | En un repuesto o accesorio compatible, marca y código de quien lo hizo | obligatoria | todos | todos | No van la marca ni el código del producto original | oficial | confirmada_en_la_fuente | [MPN](https://support.google.com/merchants/answer/6324482?hl=en) | 24-dic-2026 | |
| GG-76 | motivo_sin_codigo | lista_de_valores | `yes`, `no`, `true`, `false` | obligatoria | todos | todos | Es la columna `identifier_exists`. Va uno de estos valores, en inglés | oficial | confirmada_en_la_fuente | [identifier_exists](https://support.google.com/merchants/answer/6324478?hl=en) | 24-dic-2026 | |
| GG-77 | motivo_sin_codigo | a_mano | `no` solo si faltan los tres: marca, código de barras y código del fabricante | obligatoria | todos | cuando:sin_codigo_de_barras | Google da como ejemplo lo hecho a mano o a medida. Si alguno existe, no se pone `no` | oficial | confirmada_en_la_fuente | [identifier_exists](https://support.google.com/merchants/answer/6324478?hl=en) | 24-dic-2026 | |
| GG-78 | categoria | a_mano | Una sola: el número o la ruta de la lista de Google, no los dos | obligatoria | todos | todos | La categoría es opcional; si va, conviene el número | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-79 | categoria_propia | max_caracteres | 750 | obligatoria | todos | todos | Es opcional: la categoría de tu tienda, completa, como Hogar > Cocina > Organizadores | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-80 | grupo_de_variantes | completar | si | obligatoria | todos | cuando:tiene_variantes | Un mismo código une todas las variantes de un producto | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-81 | grupo_de_variantes | max_caracteres | 50 | obligatoria | todos | cuando:tiene_variantes | Ese código admite hasta 50 caracteres | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-82 | planilla | a_mano | Una fila por variante | obligatoria | todos | cuando:tiene_variantes | Cada color o medida va en su fila, con su código y su foto | oficial | confirmada_en_la_fuente | [grupo de variantes](https://support.google.com/merchants/answer/6324507?hl=en) | 24-dic-2026 | |
| GG-83 | color | completar | si | obligatoria | todos | categoria: Apparel & Accessories | Ropa y accesorios llevan color. Google incluye ahí la joyería: también aros y collares impresos | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-84 | color | a_mano | Cada variante lleva el suyo | obligatoria | todos | cuando:tiene_variantes | Vale para cualquier producto que se vende en varios colores | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-85 | color | max_caracteres | 100 | obligatoria | todos | todos | El campo admite hasta 100 caracteres, y hasta 40 por color | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-86 | color | texto_prohibido | `#` | obligatoria | todos | todos | Va el nombre del color, no un código como `#fff000` | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-87 | talle | completar | si | obligatoria | todos | categoria: Ropa; Calzado | Ropa y calzado llevan talle | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-88 | talle | a_mano | Cada variante lleva el suyo | obligatoria | todos | cuando:tiene_variantes | Vale para cualquier producto que se vende en varias medidas | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-89 | talle | max_caracteres | 100 | obligatoria | todos | todos | El talle o la medida admite hasta 100 caracteres | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-90 | material | a_mano | Cada variante lleva el suyo, si cambia | obligatoria | todos | cuando:tiene_variantes | Hace falta cuando el material distingue una variante de otra | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-91 | material | max_caracteres | 200 | obligatoria | todos | todos | El material admite hasta 200 caracteres. Si son dos, van con una barra: PETG/madera | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-92 | estampado | a_mano | Cada variante lleva el suyo, si cambia | obligatoria | todos | cuando:tiene_variantes | Hace falta cuando el estampado distingue una variante de otra | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-93 | estampado | max_caracteres | 100 | obligatoria | todos | todos | El estampado admite hasta 100 caracteres | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-94 | genero | completar | si | obligatoria | todos | categoria: Apparel & Accessories | Ropa y accesorios dicen para quién son, también la joyería impresa | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-95 | genero | lista_de_valores | `female`, `male`, `unisex` | obligatoria | todos | todos | Va uno de estos valores, en inglés | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-96 | edad | completar | si | obligatoria | todos | categoria: Apparel & Accessories | Ropa y accesorios dicen para qué edad son, también la joyería impresa | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-97 | edad | a_mano | Un valor de la lista de Google, como `adult` o `kids` | obligatoria | todos | todos | No anotamos la lista completa: se elige en la pantalla o en la página de la fuente | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-98 | es_conjunto | lista_de_valores | `yes`, `no` | obligatoria | todos | todos | Va `yes` si armaste un conjunto con un producto principal | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-99 | peso | a_mano | De 0 a 2000, con la unidad escrita: g o kg | obligatoria | todos | todos | El peso del producto es opcional | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-100 | medidas | a_mano | Número y unidad: cm | obligatoria | todos | todos | Las medidas del producto son opcionales | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-101 | vineta | max_caracteres | 150 | obligatoria | todos | todos | Cada punto destacado admite hasta 150 caracteres | oficial | confirmada_en_la_fuente | [puntos destacados](https://support.google.com/merchants/answer/9216100?hl=en) | 24-dic-2026 | |
| GG-102 | vineta | min_cantidad | 2 | obligatoria | todos | todos | Los destacados son opcionales; si van, son al menos 2 | oficial | confirmada_en_la_fuente | [puntos destacados](https://support.google.com/merchants/answer/9216100?hl=en) | 24-dic-2026 | |
| GG-103 | vineta | max_cantidad | 100 | obligatoria | todos | todos | Se aceptan hasta 100 destacados | oficial | confirmada_en_la_fuente | [puntos destacados](https://support.google.com/merchants/answer/9216100?hl=en) | 24-dic-2026 | |
| GG-104 | vineta | min_cantidad | 4 | recomendada | todos | todos | Google recomienda de 4 a 6: este es el mínimo | oficial | confirmada_en_la_fuente | [puntos destacados](https://support.google.com/merchants/answer/9216100?hl=en) | 24-dic-2026 | |
| GG-105 | vineta | max_cantidad | 6 | recomendada | todos | todos | Google recomienda de 4 a 6: este es el máximo | oficial | confirmada_en_la_fuente | [puntos destacados](https://support.google.com/merchants/answer/9216100?hl=en) | 24-dic-2026 | |
| GG-106 | vineta | a_mano | Sin listas de palabras clave, promociones ni frases repetidas de la descripción | obligatoria | todos | todos | Cada destacado cuenta un dato nuevo del producto | oficial | confirmada_en_la_fuente | [puntos destacados](https://support.google.com/merchants/answer/9216100?hl=en) | 24-dic-2026 | |
| GG-107 | caracteristicas | a_mano | Sección hasta 140 caracteres, nombre hasta 140 y valor hasta 1000 | obligatoria | todos | todos | La ficha técnica es opcional y cada dato lleva esas tres partes | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-108 | caracteristicas | a_mano | Sin repetir lo que ya va en otro campo | obligatoria | todos | todos | Va lo que no tiene un campo propio | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-109 | preguntas_y_respuestas | max_cantidad | 30 | obligatoria | todos | todos | Se aceptan hasta 30 pares de pregunta y respuesta | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-110 | preguntas_y_respuestas | a_mano | Hasta 1000 caracteres la pregunta y hasta 1000 la respuesta | obligatoria | todos | todos | El límite es para cada una | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-111 | preguntas_y_respuestas | max_caracteres_total | 10000 | obligatoria | todos | todos | Todos los pares juntos no pasan los 10000 caracteres | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-112 | preguntas_y_respuestas | a_mano | Dudas reales con su respuesta, no palabras clave sueltas | recomendada | todos | todos | La respuesta sale de la ficha, como todo lo demás | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | |
| GG-113 | preguntas_y_respuestas | a_mano | Sumar las que hacen tus clientes | recomendada | todos | todos | Ayudan a que te encuentren en las búsquedas con IA de Google. Son opcionales y no cambian la aprobación | oficial | confirmada_en_la_fuente | [atributos conversacionales](https://support.google.com/merchants/answer/17085370?hl=en) | 24-dic-2026 | |
| GG-114 | cuenta | a_mano | Política de devolución publicada en la tienda y cargada en la cuenta | recomendada | todos | todos | Google recomienda las dos cosas | oficial | confirmada_en_la_fuente | [fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en) | 24-dic-2026 | |
| GG-115 | cuenta | a_mano | Costo de envío configurado en la cuenta | recomendada | todos | todos | Conviene cargarlo aunque tu país no lo exija | oficial | confirmada_en_la_fuente | [fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en) | 24-dic-2026 | |
| GG-116 | planilla | a_mano | Archivo .txt, .tsv o .xml, de hasta 4 GB | obligatoria | todos | cuando:se_importa | El .txt y el .tsv van separados por tabulaciones, con los nombres de columna en inglés del punto 5 | oficial | confirmada_en_la_fuente | [archivo de productos](https://support.google.com/merchants/answer/12631822?hl=en) | 24-dic-2026 | |
| GG-117 | planilla | a_mano | Entregarla en .tsv | recomendada | todos | cuando:se_importa | Las páginas de cada campo nombran también el CSV, pero la del archivo no. Con .tsv se cumplen las dos | criterio_nuestro | no_corresponde | [archivo de productos](https://support.google.com/merchants/answer/12631822?hl=en) | 24-dic-2026 | |
| GG-118 | todos_los_textos | a_mano | Sin marcas ni logos iguales o casi iguales a los de otro | obligatoria | todos | todos | Vale para la ficha y para toda la tienda. Es falta grave: pueden suspender la cuenta | oficial | confirmada_en_la_fuente | [políticas](https://support.google.com/merchants/answer/6149970?hl=en) | 24-dic-2026 | |
| GG-119 | todos_los_textos | a_mano | Sin réplica, imitación, clon ni símil junto a una marca ajena | obligatoria | todos | todos | Si hacen pasar el producto por original, Google lo trata como falsificación | oficial | confirmada_en_la_fuente | [falsificaciones](https://support.google.com/merchants/answer/6149993?hl=en) | 24-dic-2026 | |
| GG-120 | todos_los_textos | a_mano | Compatible con, y aclarar que no es oficial | recomendada | todos | todos | Se puede nombrar otra marca para decir con qué funciona tu producto | oficial | confirmada_en_la_fuente | [falsificaciones](https://support.google.com/merchants/answer/6149993?hl=en) | 24-dic-2026 | |
| GG-121 | todos_los_textos | a_mano | Personajes, películas y juegos, solo con autorización | obligatoria | todos | todos | Google habla de contenido con derechos de autor; estos ejemplos los ponemos nosotros. Lo que frena la publicación está en `temas/marcas_y_personajes.md` | oficial | confirmada_en_la_fuente | [políticas](https://support.google.com/merchants/answer/6149970?hl=en) | 24-dic-2026 | |
| GG-122 | categoria | a_mano | Ni armas, municiones, tabaco ni accesorios para drogas | obligatoria | todos | todos | Son productos prohibidos | oficial | confirmada_en_la_fuente | [políticas](https://support.google.com/merchants/answer/6149970?hl=en) | 24-dic-2026 | |
| GG-123 | categoria | a_mano | Tampoco piezas de armas impresas en 3D | recomendada | todos | todos | Es nuestra lectura de la prohibición de armas: la página no nombra la impresión 3D | criterio_nuestro | no_corresponde | [políticas](https://support.google.com/merchants/answer/6149970?hl=en) | 24-dic-2026 | |
| GG-124 | categoria | a_mano | Lo que es para adultos se marca como tal | obligatoria | todos | todos | Ese contenido está restringido | oficial | confirmada_en_la_fuente | [políticas](https://support.google.com/merchants/answer/6149970?hl=en) | 24-dic-2026 | |
| GG-125 | categoria | a_mano | Productos, no servicios | obligatoria | todos | todos | Un servicio, como imprimir el archivo de otro, no se admite | oficial | confirmada_en_la_fuente | [contenido no admitido](https://support.google.com/merchants/answer/6150006?hl=en) | 24-dic-2026 | |
| GG-126 | categoria | a_mano | no_publicado | no_corresponde | todos | todos | La página no nombra los archivos STL. Los libros digitales y PDF quedan fuera de los anuncios, no de las fichas gratis | no_publicado | confirmada_en_la_fuente | [contenido no admitido](https://support.google.com/merchants/answer/6150006?hl=en) | 24-dic-2026 | |

## 3. Cómo ordena los resultados

**Qué dice Google**
- Cruza lo que la persona busca con los datos de tu ficha. Cumplir todo no garantiza aparecer ([fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en)).
- El título es de lo que más se ve. Si es específico y exacto, ayuda a mostrarlo a quien corresponde ([título](https://support.google.com/merchants/answer/6324415?hl=en)).
- La marca y los códigos reales ayudan. Si el código de barras existe y no lo cargás, la ficha puede mostrarse menos ([identificadores](https://support.google.com/merchants/answer/160161?hl=en)).
- Los datos de Merchant Center pueden ayudar a aparecer en las respuestas con IA de Google. No hace falta un archivo `llms.txt` ni textos especiales "para IA" ([guía de IA de Google Search](https://developers.google.com/search/docs/fundamentals/ai-optimization-guide), página del 2-dic-2026).
- Las fichas pueden salir en el buscador, la pestaña Shopping, Imágenes, Lens, Maps, Gemini y, en algunos países, YouTube ([fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en)).
- Aunque el producto no esté en Merchant Center, Google puede mostrar lo que leyó en tu tienda ([fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en)). Para eso la página trae, en un formato que Google entiende, al menos el nombre, la foto y el precio con su moneda ([datos estructurados de producto](https://developers.google.com/search/docs/appearance/structured-data/merchant-listing), página del 8-sep-2026).

**Qué no se sabe:** la fórmula del orden y cuánto pesa cada campo. Google no lo publica ([fichas gratis](https://support.google.com/merchants/answer/13889434?hl=en)).

**Qué se mejora con texto y fotos:** título, descripción, datos del producto, preguntas, fotos y texto alternativo.

**Qué no se mejora con texto:** precio, costo de envío, reseñas, historial de la cuenta y cuánta gente busca el producto.

La IA no promete más ventas ni un lugar en los resultados.

## 4. Cómo sacar y cargar los productos

No entramos a ninguna cuenta: los nombres de menú salen de la ayuda en inglés y tu pantalla puede decir otra cosa. Si no encontrás algo, mandale a la IA una captura sin datos de clientes.

**Sacar lo que ya tenés.** No tenemos investigado cómo bajar los productos desde Merchant Center. Bajalos de tu tienda: los pasos están en `tiendanube.md`, `shopify.md` o `woocommerce.md`.

**Cargar.** Elegí un camino:

| Camino | Para quién | Qué hacés vos |
|---|---|---|
| Tu tienda manda los productos | Tiendanube, Shopify o WooCommerce | Conectás tu cuenta de Google desde la tienda. Después corregís los textos en la tienda, no acá |
| Google lee tu tienda solo | Otra tienda con datos que Google pueda leer | Lo aceptás en la cuenta. Busca productos nuevos al menos cada 24 horas ([carga automática](https://support.google.com/merchants/answer/12158480?hl=en)) |
| Archivo | Quien quiere controlar cada campo, o marcar los textos hechos con IA | Subís el archivo que te arma la IA (`GG-116`, `GG-117`) |
| Archivo complementario | Quien ya tiene los productos cargados y quiere sumar destacados o preguntas | Subís un archivo con la columna `id` y solo las columnas nuevas ([atributos conversacionales](https://support.google.com/merchants/answer/17085370?hl=en)) |

Si los productos entran desde tu tienda, en Google no hay nada para pegar: la tabla del punto 2 sirve para revisar lo que cargás en la tienda. Con archivo, la `forma_de_carga` de la publicación es `importar`.

**Con archivo, paso a paso**
1. La IA arma el archivo con los nombres de columna del punto 5 y una fila por producto o variante. Un color o una medida sin su propia foto no va (`GG-38`): se suma cuando esté.
2. Guardás una copia de lo que tenías antes.
3. Abrís el archivo y mirás precio, link y código de cada fila.
4. Lo subís a tu cuenta de Merchant Center.
5. Mirás si la cuenta avisa algún problema y se lo pasás a la IA.

**Si los textos los escribió una IA**
- Google quiere saberlo (`GG-02`, `GG-16`). En el archivo se escribe así, con un producto inventado:

```
structured_title
trained_algorithmic_media:"Maceta con plato, PLA, 12 cm, blanca"
```

- Si los productos entran desde tu tienda, el título y la descripción viajan como texto común, sin esa marca. Los campos que la llevan solo van por archivo o por programa ([título](https://support.google.com/merchants/answer/6324415?hl=en)), y no encontramos cómo sumarlos a lo que manda la tienda. La IA te lo tiene que decir antes de que elijas.
- Leé y corregí cada texto igual (`GG-18`). Google no aclara si un texto de IA corregido por una persona deja de contar como hecho con IA.

**Si una foto la hizo o la retocó una IA**
- Google la acepta con una condición: la marca que lo dice va adentro del archivo, no escrita sobre la foto (`GG-44`, `GG-45`).
- La marca no se borra. Achicá o exportá primero, y mirá después si sigue ahí (`GG-46`, `GG-47`).
- La foto principal es siempre una foto real. Google acepta también una hecha con IA ([contenido con IA](https://support.google.com/merchants/answer/14743464?hl=en)); la condición es de este repositorio.

**Otros caminos que no hacen falta para empezar**
- Las reglas de atributos cambian o completan un campo sin tocar la tienda. Se activan en Settings > Add-ons, con el complemento "Advanced data source management" ([reglas de atributos](https://support.google.com/merchants/answer/14994083?hl=en)).
- Google tiene una conexión oficial para asistentes de IA, en versión de prueba. Deja mirar productos y problemas, pero no editar un producto, y pide un proyecto en Google Cloud: no es para quien no programa ([MCP de Merchant](https://developers.google.com/merchant/api/guides/agentic-tools/merchant-data-mcp), página del 14-dic-2026).

## 5. Orden de los campos en la pantalla

No vimos la pantalla de carga. El orden es el que proponemos para el archivo, y `en_la_planilla` es el nombre exacto de la columna.

| orden | campo | en_la_pantalla | en_la_planilla | accion | sale_de |
|---|---|---|---|---|---|
| 1 | `codigo_propio` | sin_confirmar | `id` | `pegar` | lista |
| 2 | `titulo` | sin_confirmar | `title` | `pegar` | lista |
| 3 | `descripcion` | sin_confirmar | `description` | `pegar` | lista |
| 4 | `link_producto` | sin_confirmar | `link` | `pegar` | lista |
| 5 | `foto_1` | sin_confirmar | `image_link` | `subir` | lista |
| 6 | `foto_2` | sin_confirmar | `additional_image_link` | `subir` | lista |
| 7 | `foto_de_ambiente` | sin_confirmar | sin_confirmar | `subir` | `fotos` |
| 8 | `video` | sin_confirmar | `video_link` | `subir` | lista |
| 9 | `disponibilidad` | sin_confirmar | `availability` | `elegir` | lista |
| 10 | `precio` | sin_confirmar | `price` | `pegar` | lista |
| 11 | `precio_oferta` | sin_confirmar | `sale_price` | `pegar` | lista |
| 12 | `cuotas` | sin_confirmar | `installment` | `pegar` | `otro_cuotas` |
| 13 | `condicion` | sin_confirmar | `condition` | `elegir` | lista |
| 14 | `marca` | sin_confirmar | `brand` | `pegar` | lista |
| 15 | `codigo_de_barras` | sin_confirmar | `gtin` | `pegar` | lista |
| 16 | `codigo_fabricante` | sin_confirmar | `mpn` | `pegar` | lista |
| 17 | `motivo_sin_codigo` | sin_confirmar | `identifier_exists` | `elegir` | lista |
| 18 | `categoria` | sin_confirmar | `google_product_category` | `elegir` | lista |
| 19 | `categoria_propia` | sin_confirmar | `product_type` | `pegar` | `categoria` |
| 20 | `grupo_de_variantes` | sin_confirmar | `item_group_id` | `pegar` | `codigo_propio` |
| 21 | `color` | sin_confirmar | `color` | `pegar` | lista |
| 22 | `talle` | sin_confirmar | `size` | `pegar` | `variantes` |
| 23 | `material` | sin_confirmar | `material` | `pegar` | lista |
| 24 | `estampado` | sin_confirmar | `pattern` | `pegar` | `variantes` |
| 25 | `genero` | sin_confirmar | `gender` | `elegir` | lista |
| 26 | `edad` | sin_confirmar | `age_group` | `elegir` | lista |
| 27 | `es_conjunto` | sin_confirmar | `is_bundle` | `elegir` | `que_incluye` |
| 28 | `peso` | sin_confirmar | `product_weight` | `pegar` | lista |
| 29 | `medidas` | sin_confirmar | sin_confirmar | `pegar` | lista |
| 30 | `vineta_1` | sin_confirmar | `product_highlight` | `pegar` | lista |
| 31 | `caracteristicas` | sin_confirmar | `product_detail` | `pegar` | lista |
| 32 | `preguntas_y_respuestas` | sin_confirmar | `question_and_answer` | `pegar` | `otro_preguntas` |
| 33 | `variantes` | sin_confirmar | `id`, `title`, `image_link`, `mpn`, `color`, `size` | `elegir` | lista |

**Para completar las columnas**
- **Textos hechos con IA:** en lugar de `title` y `description` van `structured_title` y `structured_description` (`GG-02`, `GG-09`, `GG-16`, `GG-17`).
- **Variantes:** en `id` va el `codigo_propio` de cada variante. En `item_group_id`, el `codigo_propio` del producto, igual en todas sus filas. Cada fila lleva además su título (`GG-08`), su foto en `image_link` (`GG-38`), su color o medida (`GG-84`) y su `mpn` (`GG-73`): salen de la tabla `variantes`.
- **Fotos y video:** en la planilla va la dirección, que está en la columna `link` de la tabla `fotos`. `foto_3` en adelante usan la misma columna que `foto_2`.
- **Si lo fabricás vos y no hay código de barras:** `brand` lleva el nombre de tu negocio y `mpn` tu código. `gtin` queda vacío y no se usa `identifier_exists` (`GG-66`, `GG-73`). Vale igual para lo que hacés a pedido. En Shopify es lo mismo (`SH-32`).
- **Si no hay marca ni ningún código:** `identifier_exists` lleva `no` (`GG-77`). La marca `sin_marca` de la ficha no se copia (`GG-65`).
- **Disponibilidad:** `in_stock` es en stock y `out_of_stock`, sin stock. En un producto a pedido sale de `otro_disponibilidad_en_la_tienda`. Si ahí dice en preventa o por encargo, la IA no elige sola: `preorder` y `backorder` están en la lista, pero no leímos cuándo va cada uno. Se los muestra a la persona, y lo que ella elija va también en `confirmar_antes_de_pegar`.
- **El envío** se configura en la cuenta (`GG-115`). También existe la columna `shipping`, pero la ficha no guarda ese costo.
- **Un campo opcional sin dato** queda vacío. No se rellena.

**Claves nuevas de esta página:** `foto_de_ambiente`, `cuotas`, `categoria_propia`, `grupo_de_variantes`, `talle`, `estampado`, `es_conjunto` y `preguntas_y_respuestas`. Las cuotas y las preguntas de tus clientes no tienen lugar fijo en la ficha: se agregan como `otro_cuotas` y `otro_preguntas`. Si hay un solo talle o estampado, no sale de `variantes`: sale de `otro_talle` u `otro_estampado`.

## 6. Qué no pudimos comprobar

- **Marcar los textos de IA cuando el producto entra desde la tienda.** El archivo complementario y las reglas de atributos parecen el camino, pero ninguna página lo confirma, y el título común gana si están los dos.
- **Qué pasa si un texto de IA va sin marcar.** No encontramos si Google lo detecta o lo sanciona.
- **Cómo agregar la marca de IA a una foto que no la trae.** No lo investigamos. Tampoco vimos aclarado si un arreglo chico, como la luz, también la necesita.
- **Qué disponibilidad va en un producto que se fabrica a pedido.** Leímos la lista de valores (`GG-54`), no qué quiere decir cada uno ni si `preorder` y `backorder` piden una fecha. La IA no elige sola: pregunta qué muestra la página de tu tienda y pone lo mismo (`GG-53`).
- **Si el envío es obligatorio en tu país.** En Argentina no figura como obligatorio. En los otros cinco no quedó anotado. Mirá si tu cuenta lo pide (`GG-115`).
- **Cómo se ven las fichas en Perú y Uruguay.** No lo probamos.
- **Si el encuadre de la foto es exigencia o consejo.** Lo pusimos como consejo (`GG-33`).
- **Los nombres de tres cosas en el archivo:** la columna de la foto de ambiente, las de las medidas y la lista completa de edades.
- **La categoría exacta que pide talle.** La anotamos en castellano; la lista de Google está en inglés (`GG-87`).
- **Si se acepta la venta de un archivo STL** (`GG-126`).
- **Los pasos dentro de la cuenta.** No entramos a ninguna.
