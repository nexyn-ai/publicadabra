# WooCommerce

Todo lo que dice `oficial` se leyó en la página oficial el 24-dic-2026, sobre la versión 11.4.1 de WooCommerce. No se entró a ninguna cuenta.

## 1. Países y para quién conviene

- prefijo: WC
- paises: argentina, mexico, chile, colombia, peru, uruguay
- canales: no_tiene

**Qué es.** Un programa que convierte un sitio hecho con WordPress en una tienda. La tienda es tuya y está en tu propio sitio, no en una página compartida con otros vendedores.

**Dónde sirve.** Se instala en tu sitio, así que no depende del país (es una lectura nuestra). Los cobros y los envíos de cada país van con complementos aparte, que no revisamos.

**Te conviene si** ya tenés un sitio en WordPress y alguien que lo mantenga.

**Pensalo dos veces si** no querés ocuparte de la parte técnica. Las copias de seguridad, las actualizaciones y que los buscadores te encuentren corren por tu cuenta.

**Quién responde por lo que vendés.** Vos, como dueño del sitio (lectura nuestra). También cuentan la ley de tu país, el servicio donde está alojado tu sitio y el medio de pago. Que la tienda sea propia no habilita a vender personajes, escudos o logos ajenos: ver `temas/marcas_y_personajes.md`.

## 2. Tabla de reglas

WooCommerce casi no publica largos máximos. Por eso hay muchas filas `no_publicado`: buscamos el dato y no está.

Las filas con `cuando:va_a_google` valen solo si también elegiste Google. Las que tienen fuente salen sobre todo de la extensión Google for WooCommerce. Las reglas propias de Google están en `paginas/google.md`. Las filas con `cuando:se_importa` valen solo si cargás con la planilla.

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| WC-01 | titulo | completar | si | obligatoria | todos | todos | El nombre es obligatorio en la planilla | oficial | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-02 | titulo | max_caracteres | no_publicado | no_corresponde | todos | todos | No encontramos un largo máximo para el nombre | no_publicado | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-03 | descripcion_corta | completar | si | recomendada | todos | todos | Conviene cargarla siempre: si existe, es la que WooCommerce les pasa a los buscadores, en lugar de la larga | criterio_nuestro | no_corresponde | [código de datos para buscadores](https://github.com/woocommerce/woocommerce/blob/11.4.1/plugins/woocommerce/includes/class-wc-structured-data.php) | 24-dic-2026 | |
| WC-04 | descripcion_corta | max_caracteres | no_publicado | no_corresponde | todos | todos | No encontramos un largo máximo para la descripción corta | no_publicado | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-05 | descripcion | completar | si | obligatoria | todos | todos | Pedimos siempre la larga. Para viajar a Google hace falta al menos una de las dos | criterio_nuestro | no_corresponde | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-06 | descripcion | max_caracteres | no_publicado | no_corresponde | todos | todos | No encontramos un largo máximo para la descripción dentro de la tienda | no_publicado | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-07 | descripcion | max_caracteres | 5000 | recomendada | todos | cuando:va_a_google | A Google llegan hasta 5000 caracteres: lo que sobra se corta. En tu tienda se ve entera | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-08 | titulo_seo | max_caracteres | no_publicado | no_corresponde | todos | todos | WooCommerce solo no trae este campo. Lo agrega un complemento de SEO, con su propio límite | no_publicado | confirmada_en_la_fuente | [código del exportador](https://github.com/woocommerce/woocommerce/blob/11.4.1/plugins/woocommerce/includes/export/class-wc-product-csv-exporter.php) | 24-dic-2026 | |
| WC-09 | descripcion_seo | max_caracteres | no_publicado | no_corresponde | todos | todos | WooCommerce solo no trae este campo. Lo agrega un complemento de SEO, con su propio límite | no_publicado | confirmada_en_la_fuente | [código del exportador](https://github.com/woocommerce/woocommerce/blob/11.4.1/plugins/woocommerce/includes/export/class-wc-product-csv-exporter.php) | 24-dic-2026 | |
| WC-10 | etiquetas | max_caracteres | no_publicado | no_corresponde | todos | todos | No encontramos un largo máximo para las etiquetas | no_publicado | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-11 | etiquetas | a_mano | Separadas por coma | obligatoria | todos | cuando:se_importa | En la planilla, las etiquetas van separadas por coma | oficial | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-12 | todos_los_textos | a_mano | Cumplir también los límites de `paginas/google.md` | recomendada | todos | cuando:va_a_google | Lo que cargás en tu tienda es lo que viaja a Google: tiene que entrar en los límites de los dos | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| WC-13 | todos_los_textos | a_mano | Leer cada texto entero antes de publicar | recomendada | todos | cuando:texto_hecho_con_ia | Google Search pide revisar a mano lo que escribe una IA, también los textos alternativos. Lo tomamos como consejo para tu tienda | criterio_nuestro | no_corresponde | [uso de contenido con IA, Google Search](https://developers.google.com/search/docs/fundamentals/using-gen-ai-content) | 24-dic-2026 | |
| WC-14 | todos_los_textos | aviso_ia | no_publicado | no_corresponde | todos | todos | No encontramos una regla que limite los textos hechos con IA en tu propia tienda, ni que obligue a avisar | no_publicado | sin_confirmar | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-15 | tipo_de_producto | a_mano | `variable` en la fila del producto y `variation` en la de cada variante | obligatoria | todos | cuando:tiene_variantes + cuando:se_importa | En la planilla, un producto con variantes lleva una fila propia y otra por cada combinación | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-16 | codigo_propio | completar | si | recomendada | todos | todos | Conviene ponerle un código propio a cada producto: con él lo encontrás para actualizarlo por planilla | criterio_nuestro | no_corresponde | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-17 | codigo_propio | a_mano | Uno distinto por producto y por variante | obligatoria | todos | todos | El código propio no se repite | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-18 | codigo_propio | max_caracteres | no_publicado | no_corresponde | todos | todos | No encontramos un largo máximo para el código propio | no_publicado | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-19 | codigo_de_barras | formato_de_dato | digitos:8,12,13,14 | obligatoria | todos | cuando:con_codigo_de_barras + cuando:va_a_google | El código de barras que viaja a Google tiene 8, 12, 13 o 14 cifras | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-20 | codigo_de_barras | a_mano | Dejar el campo vacío | recomendada | todos | cuando:sin_codigo_de_barras | Si el producto no tiene código de barras, el campo va vacío. No se escribe `no_tiene` ni se inventa uno | criterio_nuestro | no_corresponde | [identificadores, ayuda de Google](https://support.google.com/merchants/answer/160161?hl=en) | 24-dic-2026 | |
| WC-21 | codigo_fabricante | completar | si | recomendada | todos | cuando:sin_codigo_de_barras + cuando:va_a_google | Sin código de barras, conviene mandar marca y código de fabricante. Si lo fabricás, sirve tu código propio, uno por variante. Si lo revendés, solo el del fabricante | criterio_nuestro | no_corresponde | [identificadores, ayuda de Google](https://support.google.com/merchants/answer/160161?hl=en) | 24-dic-2026 | |
| WC-22 | codigo_fabricante | max_caracteres | 70 | obligatoria | todos | cuando:va_a_google | El código de fabricante que viaja a Google admite hasta 70 caracteres | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-23 | codigo_fabricante | a_mano | Cargarlo en la pestaña Google for WooCommerce, o con una regla para todos | recomendada | todos | cuando:va_a_google | La extensión de Google lo pide en su propia pestaña. Una regla puede tomarlo del código propio de cada producto | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-24 | codigo_fabricante | a_mano | Mirar que no se pierdan los ceros de adelante | recomendada | todos | cuando:se_importa | Un programa de planillas puede borrar los ceros con que empieza el código | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-25 | codigo_fabricante | a_mano | WooCommerce 11.4 o más nuevo | recomendada | todos | cuando:se_importa | La columna MPN existe desde la versión 11.4 | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-26 | marca | completar | si | recomendada | todos | todos | Conviene cargarla siempre. Si lo fabricás, es el nombre de tu negocio | criterio_nuestro | no_corresponde | [identificadores, ayuda de Google](https://support.google.com/merchants/answer/160161?hl=en) | 24-dic-2026 | |
| WC-27 | marca | max_caracteres | no_publicado | no_corresponde | todos | todos | No encontramos un largo máximo para la marca | no_publicado | confirmada_en_la_fuente | [código de marcas](https://github.com/woocommerce/woocommerce/blob/11.4.1/plugins/woocommerce/includes/admin/class-wc-admin-brands.php) | 24-dic-2026 | |
| WC-28 | marca | a_mano | Cargarla en la pestaña Google for WooCommerce, o con una regla para todos | recomendada | todos | cuando:va_a_google | La marca no pasa sola a Google desde los atributos | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-29 | color | a_mano | Cargarlo en la pestaña Google for WooCommerce, o con una regla para todos | recomendada | todos | cuando:va_a_google | El color no pasa solo a Google desde los atributos | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-30 | material | a_mano | Cargarlo en la pestaña Google for WooCommerce, o con una regla para todos | recomendada | todos | cuando:va_a_google | El material no pasa solo a Google desde los atributos | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-31 | caracteristicas | a_mano | Si hay talle, cargarlo en la pestaña Google for WooCommerce, o con una regla para todos | recomendada | todos | cuando:va_a_google | El talle no pasa solo a Google desde los atributos | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-32 | caracteristicas | max_caracteres | no_publicado | no_corresponde | todos | todos | No encontramos un largo máximo para el nombre ni el valor de un atributo | no_publicado | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-33 | categoria | max_caracteres | no_publicado | no_corresponde | todos | todos | No encontramos un largo máximo. Las categorías las creás vos | no_publicado | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-34 | categoria | a_mano | Niveles con `>` y varias categorías con coma. Una coma dentro del nombre se escribe `\,` | obligatoria | todos | cuando:se_importa | Así se escriben las categorías en la planilla: Hogar > Cocina | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-35 | variantes | a_mano | En `Parent`, el código propio del producto | obligatoria | todos | cuando:tiene_variantes + cuando:se_importa | La columna Parent une cada variante con su producto | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-36 | descripcion_aduana | max_caracteres | 35 | obligatoria | todos | todos | Solo si vendés a otro país: descripción para la aduana, en texto simple, de hasta 35 caracteres | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-37 | precio | completar | si | obligatoria | todos | todos | Pedimos siempre el precio: hace falta para vender. Lo decide la persona | criterio_nuestro | no_corresponde | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-38 | precio | a_mano | Mayor a cero | obligatoria | todos | cuando:va_a_google | Un producto con precio cero no viaja a Google | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-39 | precio | formato_de_dato | numero | obligatoria | todos | cuando:se_importa | En la planilla el precio es solo un número, sin moneda: 15000.00 | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-40 | precio_oferta | formato_de_dato | numero | obligatoria | todos | cuando:se_importa | En la planilla el precio de oferta es solo un número, sin moneda | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-41 | disponibilidad | lista_de_valores | `1`, `0` | obligatoria | todos | cuando:se_importa | Las columnas de sí o no se llenan con 1 para sí y 0 para no | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-42 | paquete_peso | completar | si | recomendada | todos | todos | Hace falta si tu tienda calcula el envío por peso. Va el del paquete cerrado | criterio_nuestro | no_corresponde | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-43 | paquete_peso | formato_de_dato | numero | obligatoria | todos | cuando:se_importa | Solo el número, sin letras. La unidad es la de tu tienda y figura en el nombre de la columna | oficial | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-44 | paquete_medidas | completar | si | recomendada | todos | todos | Hacen falta si tu tienda calcula el envío por medidas. Van las del paquete cerrado | criterio_nuestro | no_corresponde | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-45 | paquete_medidas | a_mano | Un número por columna, sin letras: largo, ancho y alto | obligatoria | todos | cuando:se_importa | Cada medida va en su columna. La unidad es la de tu tienda | oficial | confirmada_en_la_fuente | [esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema) | 24-dic-2026 | |
| WC-46 | paquete_medidas | a_mano | Cargar las tres | recomendada | todos | cuando:va_a_google | A Google viajan solo si están las tres: largo, ancho y alto | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-47 | visibilidad | lista_de_valores | `1`, `0`, `-1`, `2` | obligatoria | todos | cuando:se_importa | 1 es publicado, 0 es privado, -1 es borrador y 2 es pendiente | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-48 | visibilidad | a_mano | Producto nuevo: borrador. Producto que ya está publicado: dejar el valor que trae | recomendada | todos | todos | Conviene cargar lo nuevo como borrador y publicarlo después de revisarlo | criterio_nuestro | no_corresponde | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-49 | visibilidad | a_mano | Publicado y visible, después de revisarlo | recomendada | todos | cuando:va_a_google | Mientras esté en borrador, privado u oculto, el producto no viaja a Google | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-50 | foto_1 | completar | si | obligatoria | todos | cuando:va_a_google | Sin foto, el producto no viaja a Google | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-51 | foto_1 | a_mano | El primer link de la columna Images | obligatoria | todos | cuando:se_importa | La primera foto de la lista queda como principal | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-52 | foto | a_mano | Links directos a cada foto, separados por coma | obligatoria | todos | cuando:se_importa | Por planilla las fotos entran con su link. Si el sitio donde están bloquea la descarga, no entran | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-53 | foto | foto_min_px | 800x800 | recomendada | todos | todos | La página recomienda al menos 800 por 800, y más si hay detalle fino | oficial | confirmada_en_la_fuente | [fotos y galerías](https://woocommerce.com/document/adding-product-images-and-galleries/) | 24-dic-2026 | |
| WC-54 | foto | foto_proporcion | no_publicado | no_corresponde | todos | todos | No encontramos una forma obligatoria | no_publicado | confirmada_en_la_fuente | [fotos y galerías](https://woocommerce.com/document/adding-product-images-and-galleries/) | 24-dic-2026 | |
| WC-55 | foto | foto_proporcion | 1:1 | recomendada | todos | todos | Conviene cuadrada: la misma foto sirve para otras páginas | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| WC-56 | foto | foto_max_mb | no_publicado | no_corresponde | todos | todos | No hay un número fijo: el tope lo pone el servidor de cada tienda | no_publicado | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-57 | foto | foto_formatos | no_publicado | no_corresponde | todos | todos | La guía de fotos no nombra los formatos | no_publicado | confirmada_en_la_fuente | [fotos y galerías](https://woocommerce.com/document/adding-product-images-and-galleries/) | 24-dic-2026 | |
| WC-58 | foto | foto_formatos | `jpg`, `png`, `webp` | recomendada | todos | todos | Conviene usar uno de estos tres, que también acepta Google | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| WC-59 | foto | max_cantidad | no_publicado | no_corresponde | todos | todos | No encontramos un tope de fotos por producto | no_publicado | confirmada_en_la_fuente | [fotos y galerías](https://woocommerce.com/document/adding-product-images-and-galleries/) | 24-dic-2026 | |
| WC-60 | foto | max_cantidad | 11 | recomendada | todos | cuando:va_a_google | A Google viajan la principal y hasta 10 más. Las otras quedan solo en tu tienda | oficial | confirmada_en_la_fuente | [productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/) | 24-dic-2026 | |
| WC-61 | foto_1 | a_mano | no_publicado | no_corresponde | todos | todos | No encontramos regla sobre el fondo de la foto principal | no_publicado | confirmada_en_la_fuente | [fotos y galerías](https://woocommerce.com/document/adding-product-images-and-galleries/) | 24-dic-2026 | |
| WC-62 | foto | a_mano | no_publicado | no_corresponde | todos | todos | No encontramos regla sobre texto, logos o marcas de agua | no_publicado | confirmada_en_la_fuente | [fotos y galerías](https://woocommerce.com/document/adding-product-images-and-galleries/) | 24-dic-2026 | |
| WC-63 | foto | a_mano | Cumplir también las reglas de fotos de `paginas/google.md` | recomendada | todos | cuando:va_a_google | La foto de tu tienda es la que viaja a Google, que sí pone reglas | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| WC-64 | foto | aviso_ia | no_publicado | no_corresponde | todos | todos | No encontramos una regla que prohíba las fotos hechas con IA en tu propia tienda, ni que obligue a avisar | no_publicado | sin_confirmar | [fotos de producto](https://woocommerce.com/document/adding-product-images-and-galleries/) | 24-dic-2026 | |
| WC-65 | foto | a_mano | Mirar que la foto ya subida conserve su marca de IA | recomendada | todos | cuando:foto_hecha_con_ia + cuando:va_a_google | Google pide que esa marca siga dentro del archivo. WordPress, al hacer las copias más chicas, la borra o la deja según cómo esté armado el servidor: está en `fotos/pedidos_de_imagen.md`, punto 8 | criterio_nuestro | no_corresponde | [contenido con IA, ayuda de Google](https://support.google.com/merchants/answer/14743464?hl=en) | 24-dic-2026 | |
| WC-66 | foto | a_mano | Mirar que la foto ya subida conserve su marca de IA | recomendada | todos | cuando:foto_retocada_con_ia + cuando:va_a_google | Google pide que esa marca siga dentro del archivo. WordPress, al hacer las copias más chicas, la borra o la deja según cómo esté armado el servidor: está en `fotos/pedidos_de_imagen.md`, punto 8 | criterio_nuestro | no_corresponde | [contenido con IA, ayuda de Google](https://support.google.com/merchants/answer/14743464?hl=en) | 24-dic-2026 | |
| WC-67 | texto_alternativo | completar | si | recomendada | todos | todos | Conviene decir en cada foto qué se ve | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| WC-68 | texto_alternativo | max_caracteres | no_publicado | no_corresponde | todos | todos | No encontramos un largo máximo para el texto alternativo | no_publicado | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-69 | texto_alternativo | a_mano | Cargarlo a mano, foto por foto, después de importar | recomendada | todos | cuando:se_importa | La planilla no puede agregar ni cambiar el texto alternativo | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-70 | video | a_mano | Un archivo propio, mejor en MP4. No sirven los links de YouTube ni de Vimeo | obligatoria | todos | todos | El video en la galería es una función experimental y viene apagada | oficial | confirmada_en_la_fuente | [fotos y galerías](https://woocommerce.com/document/adding-product-images-and-galleries/) | 24-dic-2026 | |
| WC-71 | video | a_mano | Subirlo a mano | recomendada | todos | cuando:se_importa | El video no entra por planilla | oficial | confirmada_en_la_fuente | [fotos y galerías](https://woocommerce.com/document/adding-product-images-and-galleries/) | 24-dic-2026 | |
| WC-72 | planilla | a_mano | Archivo CSV en UTF-8, separado por comas | obligatoria | todos | cuando:se_importa | Es el formato que lee el importador | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-73 | planilla | a_mano | Partir de la planilla que exportaste de tu tienda | recomendada | todos | cuando:se_importa | La guía aconseja empezar por ese archivo | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-74 | planilla | a_mano | Hacer una copia de seguridad y probar antes con un archivo chico | recomendada | todos | cuando:se_importa | La guía lo aconseja antes de importar todo | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-75 | planilla | a_mano | El peso máximo es el que muestra tu pantalla de carga | recomendada | todos | cuando:se_importa | No hay un número fijo: lo pone el servidor. Si no entra, se divide en tandas | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-76 | planilla | a_mano | Para cambiar productos que ya existen, marcar Update existing products | recomendada | todos | cuando:se_importa | Los busca por ID o por código propio. Desde la versión 11.2, si faltan los dos, también por código de barras | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-77 | planilla | a_mano | Lo nuevo y lo que se actualiza, en dos archivos | recomendada | todos | cuando:se_importa | Al actualizar, las filas que no coinciden con un producto se saltean: lo nuevo no entraría | criterio_nuestro | no_corresponde | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-78 | planilla | a_mano | No agregar columnas inventadas | recomendada | todos | cuando:se_importa | El importador ignora las columnas que no conoce, salvo que se emparejen a mano | oficial | confirmada_en_la_fuente | [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/) | 24-dic-2026 | |
| WC-79 | cuenta | a_mano | Sitio con https, un medio de pago, política de devolución fácil de encontrar y un dato de contacto | obligatoria | todos | cuando:va_a_google | Lo pide la extensión Google for WooCommerce | oficial | confirmada_en_la_fuente | [requisitos para Google](https://woocommerce.com/document/google-for-woocommerce/get-started/) | 24-dic-2026 | |
| WC-80 | cuenta | a_mano | Un solo complemento que mande productos a Google | obligatoria | todos | cuando:va_a_google | Si ya hay otro, se apaga: los productos se duplican | oficial | confirmada_en_la_fuente | [requisitos para Google](https://woocommerce.com/document/google-for-woocommerce/get-started/) | 24-dic-2026 | |
| WC-81 | cuenta | a_mano | no_publicado | no_corresponde | todos | todos | No encontramos una lista de productos prohibidos para el programa instalado en un sitio propio | no_publicado | sin_confirmar | no_hay | 24-dic-2026 | |

## 3. Cómo ordena los resultados

**Qué dice la página**

- **Dentro de tu tienda, el orden lo ponés vos** con la columna `Position`, o el comprador cuando elige cómo ordenar ([esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema)).
- **Más detalle ayuda.** WooCommerce dice que cargar más información del producto ayuda en los buscadores ([manejar productos](https://woocommerce.com/document/managing-products/)).
- **Arma solo un resumen para los buscadores.** Lleva nombre, descripción, foto, código propio, código de barras, código de fabricante, marca, precio, oferta y stock. Si hay descripción corta, usa esa y no la larga. Si el código de barras está mal formado, no lo incluye ([código de datos para buscadores](https://github.com/woocommerce/woocommerce/blob/11.4.1/plugins/woocommerce/includes/class-wc-structured-data.php)).

**Fuera de tu tienda**

- **Google:** cómo ordena está en `paginas/google.md`. La marca, el color, el talle y el material no pasan solos desde los atributos ([productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/)).
- **ChatGPT:** llega a tu tienda recorriendo la web, si tu sitio no bloquea a su buscador, `OAI-SearchBot` ([buscadores de OpenAI](https://developers.openai.com/api/docs/bots)). El envío directo de productos a OpenAI hoy apunta a Estados Unidos ([envío de productos](https://developers.openai.com/commerce/specs/file-upload/products)).

**Qué no se sabe.** En qué lugar va a aparecer tu producto en un buscador o en la respuesta de una IA. Nadie puede prometerte un puesto.

| Se mejora con texto y fotos | No se mejora con texto ni fotos |
|---|---|
| Nombre, descripción corta y descripción larga | Precio y envío |
| Marca y atributos | Reseñas |
| Fotos y textos alternativos | Velocidad y seguridad del sitio |

## 4. Cómo sacar y cargar los productos

Los menús van en inglés, como están en la [guía de importación](https://woocommerce.com/document/product-csv-importer-exporter/). Si tu WordPress está en castellano, pueden tener otro nombre.

**Sacar tus productos**

1. Entrá a tu WordPress.
2. Andá a `Products > All Products`.
3. Tocá `Export`. Baja una planilla CSV con tus productos y los links a tus fotos.
4. Guardá una copia sin tocar.
5. Pasale la otra a tu IA. No le pases planillas de pedidos ni de clientes, ni contraseñas.

**Cargar de a uno, pegando**

1. Entrá a `Products > All Products` y abrí el producto. Para uno nuevo, usá el botón de agregar de esa pantalla (no pudimos ver su nombre exacto).
2. Pegá cada campo en su lugar. Guiate por el nombre: el orden de tu pantalla puede ser otro.
3. Subí las fotos, con la principal primero, y cargá el texto alternativo de cada una.
4. Si es nuevo, guardalo como borrador, revisalo y recién después publicalo. Si ya estaba publicado, guardá los cambios sin pasarlo a borrador.

**Cargar muchos juntos, con la planilla**

1. Hacé una copia de seguridad de tu tienda.
2. La IA completa la planilla que exportaste. No cambia los encabezados ni agrega columnas.
3. Separá en dos archivos: uno con los productos nuevos y otro con los que ya existen.
4. Andá a `Products > All Products > Import` y elegí un archivo chico, con dos o tres productos, para probar.
5. Si el archivo es de productos que ya existen, marcá `Update existing products`.
6. En la pantalla que empareja columnas, mirá que cada una vaya con su campo.
7. Revisá cómo quedaron esos productos. Si están bien, importá el resto.
8. Cargá a mano los textos alternativos y el video: por planilla no entran.
9. Publicá los que dejaste en borrador.

**Cuidado con esto**

- **Los encabezados.** Una tienda en castellano baja la planilla con los encabezados traducidos ([código del exportador](https://github.com/woocommerce/woocommerce/blob/11.4.1/plugins/woocommerce/includes/export/class-wc-product-csv-exporter.php)). Se dejan como vinieron. El importador también reconoce los nombres en inglés ([código del importador](https://github.com/woocommerce/woocommerce/blob/11.4.1/plugins/woocommerce/includes/admin/importers/class-wc-product-csv-importer-controller.php)).
- **El peso y las medidas.** Sirven para calcular el envío, por eso pedimos los del paquete cerrado. Si tu planilla ya trae números ahí, la IA te pregunta si son del producto o del paquete antes de cambiarlos. El largo (`Length`) lleva la profundidad de la ficha: es criterio nuestro.
- **Un producto ya publicado.** Se deja el valor que trae en `Published`. Si se cambia a borrador, deja de estar publicado.
- **Un archivo digital,** como un modelo para imprimir, lleva `virtual, downloadable` en la columna `Type` ([esquema de la planilla](https://github.com/woocommerce/woocommerce/wiki/Product-CSV-Import-Schema)).

**Conectar una IA a la tienda.** WooCommerce lo permite, pero está en prueba y puede cambiar ([conexión con IA](https://developer.woocommerce.com/docs/features/mcp/)). Esa conexión también puede borrar para siempre y devolver dinero de pedidos ([lista de acciones](https://github.com/woocommerce/woocommerce/blob/trunk/docs/features/mcp/abilities.md)). Acá no la usamos: cargás vos. Nunca pegues una clave en el chat.

**Si también vendés en Google.** La extensión Google for WooCommerce manda los productos desde tu tienda. En cada producto tiene una pestaña propia, donde van marca, código de fabricante, color, talle y material. También se pueden cargar para todos juntos, con una regla ([productos en Google](https://woocommerce.com/document/google-for-woocommerce/products-on-google/)).

## 5. Orden de los campos en la pantalla

No pudimos ver la pantalla. El orden es el de las columnas de la planilla ([código del exportador](https://github.com/woocommerce/woocommerce/blob/11.4.1/plugins/woocommerce/includes/export/class-wc-product-csv-exporter.php)); las que agrega cada tienda y lo que no tiene columna van al final. Por eso `en_la_pantalla` dice `sin_confirmar`. Los encabezados están en inglés: si los de tu planilla son otros, valen los tuyos.

| orden | campo | en_la_pantalla | en_la_planilla | accion | sale_de |
|---|---|---|---|---|---|
| 1 | tipo_de_producto | sin_confirmar | Type | elegir | `tiene_variantes` |
| 2 | codigo_propio | sin_confirmar | SKU | pegar | lista |
| 3 | codigo_de_barras | sin_confirmar | `GTIN, UPC, EAN, or ISBN` | pegar | lista |
| 4 | codigo_fabricante | sin_confirmar | MPN | pegar | lista |
| 5 | titulo | sin_confirmar | Name | pegar | lista |
| 6 | visibilidad | sin_confirmar | Published | elegir | lista |
| 7 | descripcion_corta | sin_confirmar | Short description | pegar | lista |
| 8 | descripcion | sin_confirmar | Description | pegar | lista |
| 9 | disponibilidad | sin_confirmar | In stock? | elegir | lista |
| 10 | stock | sin_confirmar | Stock | pegar | lista |
| 11 | paquete_peso | sin_confirmar | Weight (kg) | pegar | lista |
| 12 | paquete_medidas | sin_confirmar | `Length (cm)`, `Width (cm)`, `Height (cm)` | pegar | lista |
| 13 | precio_oferta | sin_confirmar | Sale price | pegar | lista |
| 14 | precio | sin_confirmar | Regular price | pegar | lista |
| 15 | categoria | sin_confirmar | Categories | elegir | lista |
| 16 | etiquetas | sin_confirmar | Tags | pegar | lista |
| 17 | foto_1 | sin_confirmar | Images | subir | lista |
| 18 | foto_2 | sin_confirmar | Images | subir | lista |
| 19 | pais_de_origen | sin_confirmar | Country of origin | elegir | lista |
| 20 | descripcion_aduana | sin_confirmar | Customs description | pegar | `nombre`, `material` |
| 21 | marca | sin_confirmar | Brands | pegar | lista |
| 22 | caracteristicas | sin_confirmar | `Attribute 1 name`, `Attribute 1 value(s)` | elegir | lista |
| 23 | variantes | sin_confirmar | `Parent`, `Attribute 1 name`, `Attribute 1 value(s)` | elegir | lista |
| 24 | texto_alternativo_1 | sin_confirmar | no_tiene | pegar | lista |
| 25 | video | sin_confirmar | no_tiene | subir | lista |
| 26 | color | sin_confirmar | no_tiene | pegar | lista |
| 27 | material | sin_confirmar | no_tiene | pegar | lista |

- **Claves nuevas de esta página:** `tipo_de_producto` dice si el producto lleva variantes. `descripcion_aduana` es una descripción muy corta para la aduana.
- **Fila 18:** vale también para `foto_3` y las que siguen. En la planilla van todas en la misma columna, separadas por coma.
- **Filas 19 y 20:** solo si vendés a otro país. La planilla también trae `Commodity code (HS code)`, el código de aduana: la IA no lo inventa.
- **Fila 22:** el segundo atributo usa `Attribute 2 name` y `Attribute 2 value(s)`, y así con los demás. Los valores van separados por coma.
- **Filas 26 y 27:** solo si también vendés en Google. Van en la pestaña Google for WooCommerce. En tu tienda, el color y el material se cargan como atributos.
- **Título y descripción para buscadores:** aparecen solo si tu tienda tiene un complemento de SEO. Si tu pantalla los muestra, pedíselos a tu IA y decile qué límite ves.
- **Días de despacho y garantía:** no vimos una columna para eso. Van en la descripción.

## 6. Qué no pudimos comprobar

| Qué | Qué hacemos mientras tanto |
|---|---|
| El largo máximo del nombre, las descripciones, el código propio, las categorías, las etiquetas, la marca, los atributos y el texto alternativo | Textos cortos, y si tu pantalla muestra un límite, vale ese |
| Cómo se llaman los campos en la pantalla y en qué orden están | Seguimos el orden de la planilla |
| Cómo quedan los encabezados en castellano. Hace falta una planilla exportada de una tienda en ese idioma | Se usan los de tu planilla, tal como vinieron |
| Qué valor lleva `Type` en un producto sin variantes | Se copia el de un producto parecido de tu planilla |
| Cómo conviene cargar el stock de un producto que se fabrica a pedido | Te lo preguntamos, y los días de despacho van en la descripción |
| Cómo se escribe el país en `Country of origin` | Se copia la forma que ya use tu planilla |
| Si el código de fabricante que entra por planilla llega solo a Google | Cargalo también en la pestaña Google for WooCommerce |
| Si la extensión de Google puede avisar que un producto no tiene código de barras, o que un texto lo hizo una IA. No figura en su lista de campos | Sin código de barras, van la marca y el código de fabricante. Lo del texto, según `paginas/google.md` |
| Si tu servidor, o un complemento que achica fotos, borra la marca de IA | Probá con una foto antes de subir todas |
| Cómo se llaman las columnas de cada complemento de SEO | Se pega a mano |
| Si hay reglas propias sobre productos prohibidos o sobre contenido hecho con IA | No encontramos ninguna. Valen las de Google si vendés ahí, y las leyes de tu país |
| Los complementos de cobro y de envío de cada país | No los revisamos |
