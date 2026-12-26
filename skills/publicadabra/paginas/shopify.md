# Shopify

Shopify es un servicio para armar tu tienda propia en internet sin programar. Todo lo de este archivo se leyó el 24-dic-2026. La ayuda de Shopify está en inglés, por eso los nombres de botones y columnas van en inglés.

## 1. Países y para quién conviene

- prefijo: SH
- paises: argentina, mexico, chile, colombia, peru, uruguay
- canales: no_tiene

**Conviene** (criterio nuestro) a quien vende a otros países o quiere que una IA le maneje la tienda con un conector oficial.

**Antes de elegirla,** mirá dos cosas que no revisamos: cuánto cuesta el plan y con qué medios de pago podés cobrar en tu país.

**La tienda puede estar en cualquier país.** Si vendés solo en el tuyo, quedás afuera de algunos asistentes de IA que piden vender a otros países, como Estados Unidos ([vender en ChatGPT](https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/chatgpt)). El detalle está en el punto 3.

## 2. Tabla de reglas

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SH-01 | titulo | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de título | no_publicado | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-02 | titulo | completar | si | obligatoria | todos | todos | Es el único dato que la planilla exige para crear un producto | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-03 | descripcion | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de descripción | no_publicado | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-04 | descripcion | completar | si | obligatoria | todos | cuando:va_a_google | Google no acepta un producto con la descripción vacía | oficial | confirmada_en_la_fuente | [sincronizar con Google](https://help.shopify.com/en/manual/online-sales-channels/marketplaces/google/getting-setup/syncing-products) | 24-dic-2026 | |
| SH-05 | descripcion | a_mano | Especificaciones, materiales, medidas, cuidados y en qué se diferencia de productos parecidos | recomendada | todos | todos | Es lo que Shopify aconseja contar para que lo entiendan las personas y los asistentes de IA. Solo con datos de la ficha | oficial | confirmada_en_la_fuente | [optimizar para IA](https://help.shopify.com/en/manual/promoting-marketing/seo/optimizing-store-for-ai) | 24-dic-2026 | |
| SH-06 | descripcion | a_mano | Para qué no sirve el producto | recomendada | todos | todos | Conviene decirlo si la ficha lo tiene: puede evitar un reclamo | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| SH-07 | titulo_seo | max_caracteres | 70 | obligatoria | todos | todos | El título para buscadores admite hasta 70 caracteres | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-08 | titulo_seo | max_caracteres | 60 | recomendada | todos | todos | Lo ideal para ese título es no pasar de 60 | oficial | confirmada_en_la_fuente | [título y meta](https://help.shopify.com/en/manual/promoting-marketing/seo/adding-keywords) | 24-dic-2026 | |
| SH-09 | titulo_seo | a_mano | La palabra más buscada va al principio | recomendada | todos | todos | Shopify aconseja empezar por lo que la gente busca | oficial | confirmada_en_la_fuente | [título y meta](https://help.shopify.com/en/manual/promoting-marketing/seo/adding-keywords) | 24-dic-2026 | |
| SH-10 | titulo_seo | completar | si | recomendada | todos | todos | No es obligatorio. Conviene escribirlo: Shopify lo cuenta entre los campos más valiosos para buscadores | criterio_nuestro | no_corresponde | [título y meta](https://help.shopify.com/en/manual/promoting-marketing/seo/adding-keywords) | 24-dic-2026 | |
| SH-11 | descripcion_seo | max_caracteres | 320 | obligatoria | todos | todos | El resumen para buscadores admite hasta 320 caracteres | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-12 | descripcion_seo | max_caracteres | 160 | recomendada | todos | todos | Lo ideal para ese resumen es no pasar de 160 | oficial | confirmada_en_la_fuente | [título y meta](https://help.shopify.com/en/manual/promoting-marketing/seo/adding-keywords) | 24-dic-2026 | |
| SH-13 | descripcion_seo | completar | si | recomendada | todos | todos | No es obligatorio. Conviene escribirlo, con el dato que ayuda a decidir | criterio_nuestro | no_corresponde | [título y meta](https://help.shopify.com/en/manual/promoting-marketing/seo/adding-keywords) | 24-dic-2026 | |
| SH-14 | url_corta | formato_de_dato | sin_tildes_ni_espacios | obligatoria | todos | cuando:se_importa | Lleva letras, números y guiones, sin espacios. Es lo que identifica al producto en la planilla: la de uno que ya existe no se cambia | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-15 | url_corta | completar | si | obligatoria | todos | cuando:se_importa + cuando:tiene_variantes | Con variantes, la planilla la exige | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-16 | etiquetas | max_cantidad | 250 | obligatoria | todos | todos | Un producto lleva hasta 250 etiquetas | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-17 | etiquetas | a_mano | Solo letras, números y guiones, separadas por coma, sin tildes ni símbolos | recomendada | todos | todos | Así indica la ayuda que se escriban | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-18 | marca | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de marca | no_publicado | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-19 | marca | a_mano | El nombre de la tienda | recomendada | todos | cuando:lo_fabrico | Si el producto lo fabrica quien vende, la marca es el nombre de su tienda | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-20 | marca | completar | si | recomendada | todos | todos | No es obligatoria. Conviene cargarla: es uno de los datos que Shopify les pasa a los asistentes de IA | criterio_nuestro | no_corresponde | [optimizar productos para IA](https://help.shopify.com/en/manual/shopify-catalog/optimizing-products) | 24-dic-2026 | |
| SH-21 | categoria | a_mano | Una de la lista de Shopify, con la ruta completa o con su código | obligatoria | todos | todos | La categoría no se inventa. La lista está en inglés | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-22 | categoria | completar | si | recomendada | todos | todos | No es obligatoria. Conviene elegirla: un producto sin categoría reconocible queda afuera de Shopify Catalog | criterio_nuestro | no_corresponde | [requisitos de Shopify Catalog](https://help.shopify.com/en/manual/shopify-catalog/requirements) | 24-dic-2026 | |
| SH-23 | categoria | a_mano | Quedan afuera de Shopify Catalog: armas, réplicas, armas de juguete, espadas y armas de colección, accesorios para fumar, contenido adulto y dinero de utilería | recomendada | todos | todos | Es el catálogo que leen los asistentes de IA. Alcanza a la utilería y al cosplay impresos en 3D. La fila habla de ese catálogo, no de la tienda propia | oficial | confirmada_en_la_fuente | [requisitos de Shopify Catalog](https://help.shopify.com/en/manual/shopify-catalog/requirements) | 24-dic-2026 | |
| SH-24 | tipo_de_producto | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo. Es un nombre propio de la tienda, no sale de una lista | no_publicado | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-25 | codigo_propio | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de código propio (SKU) | no_publicado | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-26 | codigo_de_barras | max_cantidad | 20 | obligatoria | todos | todos | Se pueden cargar hasta 20 códigos | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-27 | codigo_de_barras | max_caracteres | 255 | obligatoria | todos | todos | Vale para los códigos de tipo Custom y NS-PID. Un código de fábrica tiene sus propias cifras | oficial | confirmada_en_la_fuente | [códigos de barras](https://help.shopify.com/en/manual/products/details/barcodes) | 24-dic-2026 | |
| SH-28 | codigo_de_barras | formato_de_dato | digitos:8,12,13,14 | obligatoria | todos | cuando:con_codigo_de_barras | Un código de barras internacional (GTIN) tiene 8, 12, 13 o 14 cifras | oficial | confirmada_en_la_fuente | [códigos de barras](https://help.shopify.com/en/manual/products/details/barcodes) | 24-dic-2026 | |
| SH-29 | codigo_de_barras | a_mano | Un código que no es de GS1 no se carga como gtin: | obligatoria | todos | todos | GS1 es la organización que da los códigos de barras oficiales. Uno propio Shopify lo guarda como tipo Custom | oficial | confirmada_en_la_fuente | [códigos de barras](https://help.shopify.com/en/manual/products/details/barcodes) | 24-dic-2026 | |
| SH-30 | motivo_sin_codigo | a_mano | Si tampoco hay código de fabricante: marcar This is a custom product en la app Google & YouTube | obligatoria | todos | cuando:sin_codigo_de_barras + cuando:va_a_google | Es para un producto que no tiene código de barras ni código de fabricante | oficial | confirmada_en_la_fuente | [app Google & YouTube](https://support.google.com/merchants/answer/13693394?hl=en) | 24-dic-2026 | |
| SH-31 | codigo_fabricante | a_mano | Se carga junto con la marca en la app Google & YouTube | obligatoria | todos | cuando:sin_codigo_de_barras + cuando:va_a_google | Es el otro camino para un producto sin código de barras. La planilla no tiene columna para este dato | oficial | confirmada_en_la_fuente | [app Google & YouTube](https://support.google.com/merchants/answer/13693394?hl=en) | 24-dic-2026 | |
| SH-32 | codigo_fabricante | a_mano | Un solo camino: si hay marca y código, aunque sea tu código propio, van los dos. Custom product, solo si no hay ningún código | recomendada | todos | cuando:sin_codigo_de_barras + cuando:va_a_google | Vale igual para lo que se hace a pedido. Son dos caminos distintos y no se combinan | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| SH-33 | variantes | a_mano | Hasta 3 opciones por producto | obligatoria | todos | todos | Una opción es lo que cambia: color, tamaño, material. No es el máximo de variantes, que no encontramos | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-34 | variantes | a_mano | No cambiar por planilla el valor de una opción que ya está cargada | obligatoria | todos | cuando:se_importa + cuando:tiene_variantes | Si se cambia, por ejemplo, Blanco por Blanco mate, Shopify crea una variante nueva y borra la vieja | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-35 | precio | formato_de_dato | numero | obligatoria | todos | cuando:se_importa | Va sin símbolo de moneda, con punto para los decimales: 15000.00 | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-36 | precio | completar | si | obligatoria | todos | todos | Si falta, la planilla lo deja en 0.00 | criterio_nuestro | no_corresponde | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-37 | precio_anterior | formato_de_dato | numero | obligatoria | todos | cuando:se_importa | Se escribe igual que el precio | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-38 | precio_anterior | a_mano | Es el precio de antes, no el de oferta | obligatoria | todos | todos | Sirve para mostrar un descuento. El precio que se cobra va en precio | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-39 | peso | formato_de_dato | entero_g | obligatoria | todos | cuando:se_importa | El peso va en gramos, sin decimales y sin escribir la unidad | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-40 | paquete_medidas | a_mano | Las cuatro columnas completas, o ninguna | obligatoria | todos | cuando:se_importa | Son largo, ancho, alto y unidad del paquete | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-41 | visibilidad | completar | si | obligatoria | todos | cuando:se_importa | Si la planilla no trae la columna Status, el producto entra activo y a la venta | criterio_nuestro | no_corresponde | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-42 | visibilidad | lista_de_valores | `active`, `draft`, `archived` | obligatoria | todos | cuando:se_importa | Activo, borrador o archivado, escritos en inglés | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-43 | visibilidad | a_mano | draft en un producto nuevo; en uno que ya existe, el valor que trae la planilla exportada | recomendada | todos | todos | Lo nuevo se revisa como borrador antes de publicarlo. Pasar a borrador algo publicado lo saca de la venta | criterio_nuestro | no_corresponde | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-44 | foto | max_cantidad | 250 | obligatoria | todos | todos | Hasta 250 archivos por producto, contando juntos fotos, videos y modelos 3D | oficial | confirmada_en_la_fuente | [agregar fotos](https://help.shopify.com/en/manual/products/product-media/add-media) | 24-dic-2026 | |
| SH-45 | foto | foto_max_px | 5000x5000 | obligatoria | todos | todos | Ninguna foto pasa de 5000 por 5000 | oficial | confirmada_en_la_fuente | [fotos y videos](https://help.shopify.com/en/manual/products/product-media/product-media-types) | 24-dic-2026 | |
| SH-46 | foto | foto_max_megapixeles | 25 | obligatoria | todos | todos | Ninguna foto pasa de 25 megapíxeles | oficial | confirmada_en_la_fuente | [fotos y videos](https://help.shopify.com/en/manual/products/product-media/product-media-types) | 24-dic-2026 | |
| SH-47 | foto | foto_max_mb | <20 | obligatoria | todos | todos | Cada foto pesa menos de 20 MB | oficial | confirmada_en_la_fuente | [fotos y videos](https://help.shopify.com/en/manual/products/product-media/product-media-types) | 24-dic-2026 | |
| SH-48 | foto | foto_max_mb | 0.2 | recomendada | todos | todos | Lo ideal es que pese 200 KB o menos | oficial | confirmada_en_la_fuente | [blog de Shopify](https://www.shopify.com/uk/blog/image-sizes) | 24-dic-2026 | |
| SH-49 | foto | a_mano | 2048 x 2048 px, cuadrada | recomendada | todos | todos | Es la medida que aconseja. Es un consejo, no un mínimo | oficial | confirmada_en_la_fuente | [fotos y videos](https://help.shopify.com/en/manual/products/product-media/product-media-types) | 24-dic-2026 | |
| SH-50 | foto | a_mano | Más de 800 x 800 px | recomendada | todos | todos | Por debajo de eso no funciona el zoom de la foto | oficial | confirmada_en_la_fuente | [blog de Shopify](https://www.shopify.com/uk/blog/image-sizes) | 24-dic-2026 | |
| SH-51 | foto | foto_proporcion | 1:1 | recomendada | todos | todos | La guía pone la foto cuadrada como ejemplo | oficial | confirmada_en_la_fuente | [blog de Shopify](https://www.shopify.com/uk/blog/image-sizes) | 24-dic-2026 | |
| SH-52 | foto | a_mano | Proporción entre 100:1 y 1:100 | obligatoria | todos | todos | Es lo más ancho y lo más alto que acepta | oficial | confirmada_en_la_fuente | [agregar fotos](https://help.shopify.com/en/manual/products/product-media/add-media) | 24-dic-2026 | |
| SH-53 | foto | foto_formatos | `jpg`, `png`, `webp`, `heic`, `gif`, `tiff`, `bmp`, `svg` | obligatoria | todos | todos | Son los tipos de archivo que acepta | oficial | confirmada_en_la_fuente | [fotos y videos](https://help.shopify.com/en/manual/products/product-media/product-media-types) | 24-dic-2026 | |
| SH-54 | foto | foto_formatos | `jpg`, `png` | recomendada | todos | todos | Son los dos que pone primero | oficial | confirmada_en_la_fuente | [fotos y videos](https://help.shopify.com/en/manual/products/product-media/product-media-types) | 24-dic-2026 | |
| SH-55 | foto | a_mano | Un link público por foto, con un nombre de archivo que no termine en _thumb, _small ni _medium | obligatoria | todos | cuando:se_importa | Shopify baja la foto desde ese link y guarda su propia copia | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-56 | foto | a_mano | no_publicado | no_corresponde | todos | todos | En las páginas leídas no hay regla sobre el fondo, el texto ni el logo en la foto. Si el producto va a Google, valen las de paginas/google.md | no_publicado | confirmada_en_la_fuente | [fotos y videos](https://help.shopify.com/en/manual/products/product-media/product-media-types) | 24-dic-2026 | |
| SH-57 | foto | aviso_ia | no_publicado | no_corresponde | todos | todos | No encontramos que pida avisarle al comprador que una foto se hizo o se retocó con IA. Si va a Google, vale el aviso de paginas/google.md | no_publicado | confirmada_en_la_fuente | [imágenes con IA](https://help.shopify.com/en/manual/ai-powered-tools/media-generation) | 24-dic-2026 | |
| SH-58 | texto_alternativo | max_caracteres | 512 | obligatoria | todos | todos | El texto que describe la foto admite hasta 512 caracteres | oficial | confirmada_en_la_fuente | [texto alternativo](https://help.shopify.com/en/manual/products/product-media/add-alt-text) | 24-dic-2026 | |
| SH-59 | texto_alternativo | max_caracteres | 125 | recomendada | todos | todos | Lo ideal es no pasar de 125 | oficial | confirmada_en_la_fuente | [texto alternativo](https://help.shopify.com/en/manual/products/product-media/add-alt-text) | 24-dic-2026 | |
| SH-60 | texto_alternativo | completar | si | recomendada | todos | todos | No es obligatorio. Conviene uno por foto: describe la imagen a quien no puede verla | criterio_nuestro | no_corresponde | [texto alternativo](https://help.shopify.com/en/manual/products/product-media/add-alt-text) | 24-dic-2026 | |
| SH-61 | video | a_mano | Hasta 10 minutos, 1 GB y 4K, en mp4, mov o webm; o un link de YouTube o Vimeo | obligatoria | todos | todos | Son los límites de un video de producto | oficial | confirmada_en_la_fuente | [fotos y videos](https://help.shopify.com/en/manual/products/product-media/product-media-types) | 24-dic-2026 | |
| SH-62 | modelo_3d | a_mano | Archivo glb o usdz de hasta 500 MB | obligatoria | todos | todos | Es un modelo que el comprador puede girar en la pantalla. No es obligatorio | oficial | confirmada_en_la_fuente | [fotos y videos](https://help.shopify.com/en/manual/products/product-media/product-media-types) | 24-dic-2026 | |
| SH-63 | modelo_3d | a_mano | Pensarlo antes de subir el modelo de una pieza que se vende impresa | recomendada | todos | cuando:lo_fabrico | Mostrar el modelo puede facilitar que alguien lo copie | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| SH-64 | planilla | a_mano | Hasta 15 MB | obligatoria | todos | cuando:se_importa | Es el peso máximo del archivo que se importa | oficial | confirmada_en_la_fuente | [importar productos](https://help.shopify.com/en/manual/products/import-export/import-products) | 24-dic-2026 | |
| SH-65 | planilla | a_mano | CSV guardado en UTF-8 | obligatoria | todos | cuando:se_importa | Es el formato de texto que respeta tildes y eñes | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-66 | planilla | a_mano | Ninguna celda vacía en una columna que no se quiere tocar | obligatoria | todos | cuando:se_importa | Al actualizar, una celda vacía borra el dato que había. Para no tocar un dato se saca la columna entera | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-67 | planilla | a_mano | Para actualizar: URL handle, Title y la casilla Overwrite products with matching handles | obligatoria | todos | cuando:se_importa | Sin las dos columnas y la casilla marcada, no se actualiza lo que ya está cargado | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-68 | planilla | a_mano | Option1 name y Option1 value van siempre | obligatoria | todos | cuando:se_importa + cuando:tiene_variantes | Si faltan esas columnas, se borran las variantes | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-69 | planilla | a_mano | Barcode o Barcodes, nunca las dos columnas a la vez | obligatoria | todos | cuando:se_importa | En Barcodes cada código va con su tipo adelante, como gtin: y las cifras, y se separan con punto y coma | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-70 | planilla | a_mano | No ordenar las filas en Excel | obligatoria | todos | cuando:se_importa | Se pueden perder fotos y variantes | oficial | confirmada_en_la_fuente | [exportar productos](https://help.shopify.com/en/manual/products/import-export/export-products) | 24-dic-2026 | |
| SH-71 | planilla | a_mano | No completar las columnas Google Shopping / para mandar datos a Google | recomendada | todos | cuando:se_importa + cuando:va_a_google | La app Google & YouTube no las usa | oficial | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| SH-72 | cuenta | a_mano | Plan Starter o mayor, y cada producto publicado, con título, una foto, precio mayor a cero y sin contenido sensible | recomendada | todos | todos | Es lo que pide Shopify Catalog. También cuentan el historial y la antigüedad de la cuenta | oficial | confirmada_en_la_fuente | [requisitos de Shopify Catalog](https://help.shopify.com/en/manual/shopify-catalog/requirements) | 24-dic-2026 | |
| SH-73 | cuenta | a_mano | Políticas de la tienda completas y al día | recomendada | todos | todos | Los asistentes de IA las consultan para responderle al comprador | oficial | confirmada_en_la_fuente | [optimizar productos para IA](https://help.shopify.com/en/manual/shopify-catalog/optimizing-products) | 24-dic-2026 | |
| SH-74 | cuenta | a_mano | Política de devolución, términos, un dato de contacto a la vista y un medio de pago | obligatoria | todos | cuando:va_a_google | Es lo que pide el canal de Google para mandar los productos | oficial | confirmada_en_la_fuente | [requisitos del canal Google](https://help.shopify.com/en/manual/online-sales-channels/marketplaces/google/requirements) | 24-dic-2026 | |
| SH-75 | cuenta | a_mano | Nada que sea ilegal donde se vende | obligatoria | todos | todos | Responde quien vende, no Shopify | oficial | confirmada_en_la_fuente | [política de uso](https://www.shopify.com/legal/aup) | 24-dic-2026 | |
| SH-76 | cuenta | a_mano | Nada que infrinja marcas o derechos de autor | obligatoria | todos | todos | Va contra los términos. Lo que frena una publicación está en temas/marcas_y_personajes.md y temas/licencias_3d.md | oficial | confirmada_en_la_fuente | [términos de servicio](https://www.shopify.com/legal/terms) | 24-dic-2026 | |
| SH-77 | cuenta | a_mano | Ningún robot que entre a Shopify o copie información | obligatoria | todos | todos | Los términos lo prohíben. Para cargar productos se usa la planilla o el conector oficial | oficial | confirmada_en_la_fuente | [términos de servicio](https://www.shopify.com/legal/terms) | 24-dic-2026 | |

**Tres aclaraciones**

- **`tipo_de_producto`, `precio_anterior` y `modelo_3d`** son claves propias de este archivo. El punto 5 dice de dónde sale cada una.
- **Título sin máximo publicado.** Si el producto también va a Google, el título cumple el límite de `paginas/google.md`.
- **Fotos con IA.** Shopify tiene su propio editor con IA y deja usar el resultado para vender. A esas imágenes les pone una marca invisible que no se puede sacar ([imágenes con IA](https://help.shopify.com/en/manual/ai-powered-tools/media-generation)). No dice nada de las hechas con otra IA.

## 3. Cómo ordena los resultados

**Qué dice Shopify**

- **Asistentes de IA.** Shopify Catalog es el catálogo que les pasa los productos. Usa título, descripción, imágenes, tipo, marca, colecciones, etiquetas, código de barras y variantes ([optimizar productos para IA](https://help.shopify.com/en/manual/shopify-catalog/optimizing-products)).
- **Buscadores.** El título para buscadores es uno de los campos más valiosos, con la palabra importante al principio ([título y meta](https://help.shopify.com/en/manual/promoting-marketing/seo/adding-keywords)).
- **Datos que leen las máquinas.** El diseño de la tienda (el "tema") puede publicar los datos del producto en un formato para buscadores. El tema Horizon ya lo hace ([filtro de datos estructurados](https://shopify.dev/docs/api/liquid/filters/structured_data)).
- **`agents.md` y `llms.txt`.** Son archivos para las IA. La tienda los publica sola: no hay que hacer nada ([catálogo y canales de IA](https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/products)). Google dice que no los usa ([guía de IA de Google Search](https://developers.google.com/search/docs/fundamentals/ai-optimization-guide)).

**En qué asistentes puede aparecer**

| Dónde | Qué pide | Fuente |
|---|---|---|
| ChatGPT | Vender a clientes de Estados Unidos. La tienda puede estar en otro país. Los productos entran solos por Shopify Catalog, sin comisión extra | [vender en ChatGPT](https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/chatgpt) |
| Modo IA de Google y Gemini, con compra adentro | Vender a clientes de Estados Unidos, Canadá o Australia | [vender en Modo IA y Gemini](https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/google) |

Quien vende solo en su país no entra a esos dos. Igual lo pueden encontrar porque los buscadores y las IA recorren la web ([catálogo y canales de IA](https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/products)), y por las fichas gratis de Google (`paginas/google.md`).

**Qué no se sabe:** cuánto pesa cada dato. Shopify no lo publica y aclara que cada asistente suma factores propios ([optimizar productos para IA](https://help.shopify.com/en/manual/shopify-catalog/optimizing-products)).

**Se mejora con texto y fotos:** título, descripción, tipo, marca, etiquetas, variantes bien cargadas, fotos, texto alternativo y los dos campos para buscadores.

**No se mejora con texto ni fotos:** precio, envío, reseñas, y el historial y la antigüedad de la cuenta.

Completar todo ayuda a que entiendan el producto. No asegura un lugar ni una venta.

## 4. Cómo sacar y cargar los productos

No entramos a ninguna cuenta: los nombres de botones y columnas salen de la ayuda, y los consejos para no perder datos son nuestros. Si tu pantalla está en castellano, los botones se llaman distinto.

### Sacar lo que ya tenés

1. Entrá al administrador de tu tienda y abrí `Products`.
2. Tocá `Export` y elegí que traiga todos los productos en un archivo CSV (una planilla de texto).
3. Bajá el archivo. Si tenés productos con más de 100 variantes, te llega por mail ([exportar productos](https://help.shopify.com/en/manual/products/import-export/export-products)).
4. Guardá una copia sin tocar, con el nombre que trae. Te sirve si algo sale mal.
5. Pasale el archivo a tu IA. No le pases clientes ni pedidos: no hacen falta.

La planilla trae el catálogo con los links a las fotos, el texto alternativo y los campos para buscadores.

### Cargar con la planilla

1. La IA completa una copia de tu planilla y no cambia los encabezados. Si tu tienda todavía no exportó nada, la arma como dice la parte que sigue. Si tu planilla tiene columnas con otros nombres, valen los tuyos: Shopify sigue aceptando los viejos ([columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv)).
2. **Producto nuevo:** `Status` va en `draft` (`SH-43`).
3. **Producto que ya existe:** `URL handle` y `Status` quedan como vinieron. En la planilla van solo las columnas que se cambian, más `URL handle`, `Title`, `Status` y las de opciones si hay variantes. Si tu planilla trae un peso, queda como está.
4. Revisá que no haya celdas vacías en lo que no querés tocar: borran el dato (`SH-66`).
5. En `Products`, tocá `Import` y subí el archivo ([importar productos](https://help.shopify.com/en/manual/products/import-export/import-products)).
6. Si estás actualizando, marcá `Overwrite products with matching handles`. Si es todo nuevo, no la marques (criterio nuestro).
7. Probá primero con un solo producto (criterio nuestro). Abrilo, comparalo con la publicación y recién ahí cargá el resto.
8. Cuando lo nuevo esté bien, pasalo de borrador a activo.

**Armar la planilla desde cero.** Solo para una tienda que todavía no exportó nada. Si ya tenés algún producto cargado, exportalo y usá tu planilla.

Los encabezados son estos 42, en este orden ([columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv)). Quedaron afuera `Collection` y las que cambian con cada tienda: precios por mercado, `Included /` y `Google Shopping /`.

```
Title,URL handle,Description,Vendor,Product category,Type,Tags,Published on online store,Status,SKU,Barcodes,Option1 name,Option1 value,Option1 LinkedTo,Option2 name,Option2 value,Option2 LinkedTo,Option3 name,Option3 value,Option3 LinkedTo,Price,Compare-at price,Cost per item,Charge tax,Inventory tracker,Inventory quantity,Continue selling when out of stock,Weight value (grams),Weight unit for display,Packed product length,Packed product width,Packed product height,Packed product dimension unit,Requires shipping,Fulfillment service,Product image URL,Image position,Image alt text,Variant image URL,Gift card,SEO title,SEO description
```

Lo que leímos explica las columnas, no cómo se reparten las filas. **Este reparto es criterio nuestro y no lo probamos en una tienda:**

| Fila | Qué lleva |
|---|---|
| La primera del producto | Todos los datos del producto, la primera variante y `foto_1`. `Status` va en `draft` |
| Una más por cada variante que sigue | El mismo `URL handle`, y lo de esa variante: `Option1 name` y `Option1 value`, `SKU`, `Barcodes`, `Price`, peso y las cuatro columnas del paquete |
| Una más por cada foto que no entró | Solo `URL handle`, `Product image URL`, `Image position` e `Image alt text` |

- **La foto de cada variante** va en su fila dos veces: en `Product image URL`, con su `Image position` y su `Image alt text`, y en `Variant image URL`.
- **Sin variantes,** las columnas `Option` quedan vacías.
- **Lo que la ficha no dice queda vacío,** también en `Inventory tracker` y `Continue selling when out of stock`. Miralo en la pantalla antes de activar el producto.
- **Importá primero un solo producto,** en borrador, y mirá que estén todas las variantes, cada una con su foto.

**Fotos por planilla.** Cada foto necesita un link público (`SH-55`). Si las tenés solo en el celular o en la computadora, importá los textos y subí las fotos a mano.

**Lo que no se escribe en la planilla.** `no_tiene`, `no_aplica` y `FALTA` son palabras de la ficha. Si el producto no tiene código de barras, en un producto nuevo esa celda queda vacía.

### Cargar a mano

Sirve para pocos productos. Esa pantalla no la vimos: guiate por los nombres del punto 5 y por lo que muestre la tuya. Creá el producto en `Products` y pegá cada bloque de la publicación en su campo. Si te deja elegir el estado, dejalo en borrador, revisalo y después activalo.

### Cargar con el conector de IA

Es un permiso para que tu IA trabaje adentro de tu tienda. Es optativo.

- **Dónde está.** En Claude se instala desde su lista de conectores, en una computadora. No está en la tienda de apps de Shopify, y Shopify no cobra extra. Hay parecidos para ChatGPT y Gemini ([conector para Claude](https://help.shopify.com/en/manual/ai-powered-tools/connecting-ai-tools/shopify-connector-for-claude)).
- **Qué permiso das.** Entrás a tu cuenta y elegís solo lectura, o también cambios. Para bajar el permiso hay que desinstalarlo y volver a instalarlo ([autorizar acceso](https://help.shopify.com/en/manual/ai-powered-tools/connecting-ai-tools/authorizing-access)).
- **Qué hace.** Crea y edita productos, precios, descripciones, colecciones, stock, descuentos y diseño. Recibe fotos de hasta 20 MB cada una en el chat, o por link público. No recibe video ni modelos 3D ([conector para Claude](https://help.shopify.com/en/manual/ai-powered-tools/connecting-ai-tools/shopify-connector-for-claude)).
- **Qué no hace.** No mueve ni devuelve dinero, y no cambia el plan, los pagos, los impuestos ni el dominio ([consideraciones sobre IA](https://help.shopify.com/en/manual/ai-powered-tools/connecting-ai-tools/considerations)).
- **Quién responde.** Vos: Shopify no revisa lo que cambia la IA. Lo que compartís queda bajo las reglas de la empresa de esa IA ([consideraciones sobre IA](https://help.shopify.com/en/manual/ai-powered-tools/connecting-ai-tools/considerations)).
- **Con muchos productos.** Los cambia de a uno, y un lote grande puede quedar por la mitad ([consideraciones sobre IA](https://help.shopify.com/en/manual/ai-powered-tools/connecting-ai-tools/considerations)). Con más de 20 o 30 conviene la planilla (criterio nuestro).

Antes de que la IA cambie algo, pedile que te muestre qué va a tocar y guardá la planilla exportada.

### Mandar los productos a Google

Se hace con la app Google & YouTube, que los pasa a Merchant Center, la cuenta de Google para productos. Lo que pide Google está en `paginas/google.md`. Para elegir qué dato va a cada canal sin cambiar la tienda existe el [mapeo por canal](https://help.shopify.com/en/manual/shopify-catalog/mapping).

## 5. Orden de los campos en la pantalla

No vimos la pantalla de carga. **Este es el orden de las columnas de la planilla.** Si tu pantalla los muestra en otro orden, seguí el de tu pantalla.

| orden | campo | en_la_pantalla | en_la_planilla | accion | sale_de |
|---|---|---|---|---|---|
| 1 | titulo | sin_confirmar | Title | pegar | lista |
| 2 | url_corta | sin_confirmar | URL handle | pegar | lista |
| 3 | descripcion | sin_confirmar | Description | pegar | lista |
| 4 | marca | sin_confirmar | Vendor | pegar | lista |
| 5 | categoria | sin_confirmar | Product category | elegir | lista |
| 6 | tipo_de_producto | sin_confirmar | Type | pegar | nombre, categoria |
| 7 | etiquetas | sin_confirmar | Tags | pegar | lista |
| 8 | visibilidad | sin_confirmar | Status | elegir | lista |
| 9 | codigo_propio | sin_confirmar | SKU | pegar | lista |
| 10 | codigo_de_barras | sin_confirmar | Barcodes | pegar | lista |
| 11 | variantes | sin_confirmar | Option1 name, Option1 value, Option2 name, Option2 value, Option3 name, Option3 value | elegir | lista |
| 12 | precio | sin_confirmar | Price | pegar | lista |
| 13 | precio_anterior | sin_confirmar | Compare-at price | pegar | precio |
| 14 | stock | sin_confirmar | Inventory quantity | pegar | lista |
| 15 | peso | sin_confirmar | Weight value (grams) | pegar | lista |
| 16 | paquete_medidas | sin_confirmar | Packed product length, Packed product width, Packed product height, Packed product dimension unit | pegar | lista |
| 17 | foto_1 | sin_confirmar | Product image URL | subir | lista |
| 18 | texto_alternativo_1 | sin_confirmar | Image alt text | pegar | lista |
| 19 | video | sin_confirmar | no_tiene | subir | lista |
| 20 | modelo_3d | sin_confirmar | no_tiene | subir | otro_modelo_3d |
| 21 | titulo_seo | sin_confirmar | SEO title | pegar | lista |
| 22 | descripcion_seo | sin_confirmar | SEO description | pegar | lista |
| 23 | codigo_fabricante | sin_confirmar | no_tiene | pegar | lista |
| 24 | motivo_sin_codigo | This is a custom product | no_tiene | elegir | lista |

- **Fotos que siguen.** `foto_2` y las demás usan la misma columna, y `Image position` dice el lugar de cada una. La foto de una variante va en `Variant image URL`. Cada foto lleva su texto alternativo.
- **Si hay oferta.** En `precio` va el `precio_oferta` de la ficha, que es lo que se cobra. En `precio_anterior` va el `precio` de la ficha. Si no hay oferta, `precio_anterior` no se completa.
- **Los dos últimos campos** se cargan en la app Google & YouTube y solo si el producto va a Google. Se usa uno de los dos: con marca y un código, aunque sea el tuyo, va `codigo_fabricante`; `This is a custom product` se marca solo si no hay ningún código (`SH-32`). Es la misma forma que en `google.md`.
- **Lo que no tiene columna propia** en la lista que leímos (material, medidas del producto, qué incluye, cuidados, días de despacho, garantía) va en la descripción.
- **Campos agregados por tu tienda.** Si tu planilla exportada trae columnas con `product.metafields` en el nombre, la IA las completa con datos de la ficha. Si no las trae, no las inventa.

**Otras columnas que vas a ver:** `Collection` (solo al importar), `Published on online store`, `Option1 LinkedTo` (y lo mismo con 2 y 3), `Price / International`, `Compare-at price / International`, `Cost per item`, `Charge tax`, `Inventory tracker`, `Continue selling when out of stock`, `Weight unit for display`, `Requires shipping`, `Fulfillment service`, `Included / [Primary]`, `Included / International`, `Gift card` y las que empiezan con `Google Shopping /` ([columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv)). La IA no las completa ni las cambia por su cuenta.

## 6. Qué no pudimos comprobar

**De la cuenta y la pantalla**

- Los nombres y el orden de los campos en la pantalla de carga, las opciones que aparecen al tocar `Export` y cómo se llaman los botones en castellano.
- Los pasos para cargar un producto a mano.
- Los encabezados reales de una tienda: pueden cambiar un poco. Por eso se parte de una planilla exportada, si la hay.
- Cómo se reparten en filas las variantes y las fotos, y cómo se escriben los saltos de línea de la descripción. Se copia el armado de la planilla exportada. Si no hay una, el del punto 4 es nuestro y está sin probar.
- Qué se pone en `Inventory tracker` y `Continue selling when out of stock` para un producto que se fabrica a pedido.
- El precio de los planes y los medios de cobro de cada país.

**De los límites**

- El largo máximo de título, descripción, marca, tipo de producto, SKU y `URL handle`: la página de la planilla no lo dice.
- El máximo de variantes por producto: no lo encontramos en las páginas leídas. Puede estar en otra.
- Si el peso de la planilla es con el paquete o sin él. En un producto nuevo usamos el del producto solo. Si ya está cargado y tu planilla trae un peso, ese queda como está.
- Qué lado del paquete es el largo. Ponemos la profundidad en `Packed product length`, el ancho en `width` y el alto en `height`. Es criterio nuestro. Si el producto ya está cargado, sus tres medidas quedan como están.
- Si una etiqueta con tilde da error o solo funciona peor.
- Los números del título y del resumen para buscadores, y los del código de barras, salen de dos páginas de la ayuda. Cada fila lleva un solo link; falta volver a mirar cuál de las dos trae cada número.

**De Google y de la IA**

- **Dos páginas que no dicen lo mismo.** Una página de Shopify nombra las fichas gratis solo para quien vende en Estados Unidos ([sincronizar con Google](https://help.shopify.com/en/manual/online-sales-channels/marketplaces/google/getting-setup/syncing-products)). La tabla de Google incluye a los seis países de este archivo ([países y monedas](https://support.google.com/merchants/answer/160637?hl=en)), y otra página de Shopify manda a esa tabla ([requisitos del canal Google](https://help.shopify.com/en/manual/online-sales-channels/marketplaces/google/requirements)). Tomamos la de Google.
- Si la app Google & YouTube le avisa a Google que un título o una descripción se hicieron con IA.
- Si la marca invisible que Shopify les pone a sus imágenes con IA es la que pide Google.
- Si el código de fabricante puede entrar por la planilla. `Barcodes` acepta un tipo `NS-PID` para el código del fabricante, pensado para aduanas de la Unión Europea ([códigos de barras](https://help.shopify.com/en/manual/products/details/barcodes)). No dice que Google lo tome.
- Si los nombres de las opciones tienen que ir en inglés para Google. La ayuda de la app lo dice al hablar de libros y no aclara si vale para todo ([app Google & YouTube](https://support.google.com/merchants/answer/13693394?hl=en)). Conviene probar con un producto.
- Qué temas, además de Horizon, publican los datos para buscadores completos.

**Cómo se leyó:** la ayuda de Shopify, en la versión de texto que la misma empresa publica para programas. Esas páginas no muestran la fecha de su último cambio.
