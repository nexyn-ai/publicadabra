# Mercado Libre

## 1. Países y para quién conviene

- prefijo: ML
- paises: argentina, mexico, chile, colombia, peru, uruguay
- canales: no_tiene

**Para quién conviene (criterio nuestro).** Para quien vende algo que la gente ya busca por su nombre y puede despachar rápido. Un producto propio impreso en 3D también entra, casi siempre como publicación tradicional y no dentro de una ficha compartida del catálogo.

**Qué vale en tu país.** Las páginas oficiales que se pudieron abrir son las de Argentina.

- **Argentina:** lo que dice `oficial` se leyó en la página oficial el 24-dic-2026.
- **México, Chile, Colombia, Perú y Uruguay:** las medidas de fotos y clips y las palabras que no van en el título están repetidas en filas aparte, como `sin_confirmar`. Si tu pantalla muestra otra cosa, vale tu pantalla.
- **Una fila que dice solo `argentina`** y no tiene su par para los demás países no se comprobó afuera. La IA la puede proponer como consejo, y lo avisa.

## 2. Tabla de reglas

Están agrupadas por campo. Los `id` son fijos, por eso no siempre van seguidos.

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ML-01 | titulo | max_caracteres | 60 | obligatoria | todos | segun_la_categoria | El largo lo fija cada categoría; en los ejemplos vistos es 60. La guía de títulos no da un número | sin_confirmar | la_abre_una_persona | [Publicar productos](https://developers.mercadolibre.com.ar/es_ar/sobre-nuestra-api/publica-productos) | 24-dic-2026 | |
| ML-03 | titulo | a_mano | Producto, marca, modelo y los datos que lo identifican | recomendada | argentina | todos | El título se arma con qué es, la marca, el modelo y lo que lo distingue | oficial | confirmada_en_la_fuente | [Cómo hacer un buen título](https://vendedores.mercadolibre.com.ar/nota/como-hacer-un-buen-titulo-para-tu-publicacion) | 24-dic-2026 | |
| ML-04 | titulo | texto_prohibido | `usado`, `usada`, `reacondicionado`, `reacondicionada`, `envío gratis`, `cuotas`, `devolución`, `devoluciones`, `descuento`, `descuentos`, `oferta`, `ofertas`, `promo`, `promoción`, `promociones`, `llega hoy`, `llega mañana` | obligatoria | argentina | todos | En el título no van la condición, el envío, las cuotas, las devoluciones, las promociones ni el plazo de llegada | oficial | confirmada_en_la_fuente | [Cómo hacer un buen título](https://vendedores.mercadolibre.com.ar/nota/como-hacer-un-buen-titulo-para-tu-publicacion) | 24-dic-2026 | |
| ML-05 | titulo | a_mano | Sin la palabra nuevo para decir la condición | obligatoria | argentina | todos | Que el producto es nuevo no va en el título. Se mira a mano porque "Año Nuevo" es otra cosa (lectura nuestra) | oficial | confirmada_en_la_fuente | [Cómo hacer un buen título](https://vendedores.mercadolibre.com.ar/nota/como-hacer-un-buen-titulo-para-tu-publicacion) | 24-dic-2026 | |
| ML-06 | titulo | a_mano | Sin el color | obligatoria | argentina | cuando:tiene_variantes | Si la publicación tiene variantes, el color no va en el título | oficial | confirmada_en_la_fuente | [Cómo hacer un buen título](https://vendedores.mercadolibre.com.ar/nota/como-hacer-un-buen-titulo-para-tu-publicacion) | 24-dic-2026 | |
| ML-07 | titulo | a_mano | Si sirve para un producto de otra marca, decirlo con "para" o "compatible con" | recomendada | argentina | todos | Así queda claro que la otra marca no es la del producto. En autopartes, los vehículos van en su propia sección | oficial | confirmada_en_la_fuente | [Cómo hacer un buen título](https://vendedores.mercadolibre.com.ar/nota/como-hacer-un-buen-titulo-para-tu-publicacion) | 24-dic-2026 | |
| ML-08 | titulo | texto_prohibido | `tipo`, `símil` | obligatoria | todos | todos | No se usan para comparar con otra marca. Si "tipo" nombra otra cosa, como un conector, se deja | sin_confirmar | la_abre_una_persona | [Publicar sin infringir propiedad intelectual](https://vendedores.mercadolibre.com.ar/aprender/nota/como-publicar-sin-infringir-propiedad-intelectual?guideKeyId=GE31) | 24-dic-2026 | |
| ML-09 | titulo | a_mano | Con la marca propia, o la aclaración de que es genérico | recomendada | argentina | todos | El título dice la marca de quien vende, o que el producto es genérico | oficial | confirmada_en_la_fuente | [Cómo hacer un buen título](https://vendedores.mercadolibre.com.ar/nota/como-hacer-un-buen-titulo-para-tu-publicacion) | 24-dic-2026 | |
| ML-10 | titulo | a_mano | Que coincida con las características y no repita lo ya cargado | recomendada | argentina | todos | Repetir en el título lo que ya está cargado no mejora la posición | oficial | confirmada_en_la_fuente | [Cómo hacer un buen título](https://vendedores.mercadolibre.com.ar/nota/como-hacer-un-buen-titulo-para-tu-publicacion) | 24-dic-2026 | |
| ML-11 | titulo | a_mano | Dejarlo definitivo antes de la primera venta | recomendada | todos | todos | Según esta página, que no se abrió, el título se cambia solo mientras no haya ventas. La guía de títulos dice que se puede cambiar en cualquier momento. Está sin resolver | sin_confirmar | la_abre_una_persona | [Sincronizar y modificar publicaciones](https://developers.mercadolibre.com.ar/es_ar/producto-sincroniza-modifica-publicaciones) | 24-dic-2026 | |
| ML-12 | titulo | texto_prohibido | `usado`, `usada`, `reacondicionado`, `reacondicionada`, `envío gratis`, `cuotas`, `devolución`, `devoluciones`, `descuento`, `descuentos`, `oferta`, `ofertas`, `promo`, `promoción`, `promociones`, `llega hoy`, `llega mañana` | obligatoria | mexico, chile, colombia, peru, uruguay | todos | Lo mismo que ML-04. Se leyó solo en la página de Argentina | sin_confirmar | la_abre_una_persona | [Cómo hacer un buen título](https://vendedores.mercadolibre.com.ar/nota/como-hacer-un-buen-titulo-para-tu-publicacion) | 24-dic-2026 | |
| ML-105 | titulo | a_mano | Sin signos de puntuación ni símbolos | recomendada | todos | todos | Lo pediría una ayuda de México que no pudimos abrir y puede ser vieja. La guía de títulos de Argentina no lo nombra | sin_confirmar | la_abre_una_persona | [Hacer un buen título](https://www.mercadolibre.com.mx/ayuda/hacer-un-buen-titulo_677) | 26-dic-2026 | |
| ML-13 | nombre_de_familia | max_caracteres | 60 | obligatoria | todos | segun_la_categoria | Usa el mismo máximo que el título. El 60 sale de los ejemplos vistos | sin_confirmar | la_abre_una_persona | [Publicar productos](https://developers.mercadolibre.com.ar/es_ar/sobre-nuestra-api/publica-productos) | 24-dic-2026 | |
| ML-14 | nombre_de_familia | a_mano | Igual o más corto que el máximo de título de ese tipo de producto | obligatoria | argentina | segun_la_categoria | El máximo depende del tipo de producto; la página no da un número | oficial | confirmada_en_la_fuente | [User Products](https://developers.mercadolibre.com.ar/es_ar/user-products) | 24-dic-2026 | |
| ML-15 | nombre_de_familia | a_mano | Dejarlo definitivo antes de la primera venta | obligatoria | argentina | todos | Se puede cambiar solo si ese producto no tuvo ventas en ninguna de sus condiciones de venta | oficial | confirmada_en_la_fuente | [User Products](https://developers.mercadolibre.com.ar/es_ar/user-products) | 24-dic-2026 | |
| ML-16 | nombre_de_familia | a_mano | Usarlo si la pantalla lo pide en lugar del título | obligatoria | argentina | todos | Las cuentas que ya pasaron al modelo nuevo publican con nombre de familia. El cambio empezó en octubre de 2024, de a poco, con plan de llegar a todas en 2025. La página no dice si se cumplió | oficial | confirmada_en_la_fuente | [User Products](https://developers.mercadolibre.com.ar/es_ar/user-products) | 24-dic-2026 | |
| ML-17 | nombre_de_familia | a_mano | Sin color, talle ni otro dato que cambie entre variantes | recomendada | todos | cuando:tiene_variantes | Es un texto general que tiene que servir para todas las variantes | sin_confirmar | la_abre_una_persona | [User Products](https://developers.mercadolibre.com.ar/es_ar/user-products) | 24-dic-2026 | |
| ML-18 | categoria | completar | si | obligatoria | todos | todos | Toda publicación va en una categoría | sin_confirmar | la_abre_una_persona | [Categorizar bien](https://vendedores.mercadolibre.com.ar/nota/tips-para-categorizar-bien-tus-publicaciones-en-mercado-libre) | 24-dic-2026 | |
| ML-19 | categoria | a_mano | La más específica que ofrezca la pantalla | recomendada | todos | todos | Una categoría equivocada hace perder visibilidad | sin_confirmar | la_abre_una_persona | [Categorizar bien](https://vendedores.mercadolibre.com.ar/nota/tips-para-categorizar-bien-tus-publicaciones-en-mercado-libre) | 24-dic-2026 | |
| ML-20 | categoria | a_mano | No se publican armas, tampoco de colección o que no disparan | obligatoria | todos | todos | Las armas están prohibidas. No encontramos qué dice de piezas de armas impresas: la IA no ayuda a publicarlas (criterio nuestro) | sin_confirmar | la_abre_una_persona | [Productos prohibidos](https://www.mercadolibre.com.ar/seguro_prohibidos.html) | 24-dic-2026 | |
| ML-21 | categoria | a_mano | Con los permisos que exija la autoridad para ese producto | obligatoria | todos | todos | No se vende un producto al que le falta una habilitación. Para juguetes, ver `temas/juguetes.md` | sin_confirmar | la_abre_una_persona | [Productos prohibidos](https://www.mercadolibre.com.ar/seguro_prohibidos.html) | 24-dic-2026 | |
| ML-22 | catalogo | a_mano | Usar una ficha del catálogo solo si es exactamente el mismo producto | obligatoria | todos | todos | El catálogo es una ficha única que comparten varios vendedores. Si ninguna coincide, no se asocia | sin_confirmar | la_abre_una_persona | [Publicar en catálogo](https://developers.mercadolibre.com.ar/es_ar/publicacion-en-catalogo) | 24-dic-2026 | |
| ML-23 | catalogo | a_mano | Si el rubro lo exige y el producto no está, marcar que no se encontró | obligatoria | todos | segun_la_categoria | En algunos rubros el catálogo es obligatorio y la publicación tradicional queda en revisión. No encontramos cuáles son | sin_confirmar | la_abre_una_persona | [Publicaciones requeridas en catálogo](https://developers.mercadolibre.com.ar/publicaciones-requeridas-en-catalogo) | 24-dic-2026 | |
| ML-24 | catalogo | a_mano | Nunca unir una pieza impresa a la ficha del producto original | recomendada | todos | cuando:lo_fabrico | Es otro producto, y unirlos puede traer reclamos | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| ML-25 | caracteristicas | completar | si | obligatoria | todos | todos | Cada categoría marca cuáles son obligatorias; sin esas no deja publicar | sin_confirmar | la_abre_una_persona | [Validaciones](https://developers.mercadolibre.com.ar/es_ar/validaciones) | 24-dic-2026 | |
| ML-26 | caracteristicas | a_mano | Completar todas las que muestre la pantalla y tengan un dato real en la ficha | recomendada | todos | todos | Las obligatorias que quedan sin cargar afectan la posición. Lo que falta se pregunta, no se inventa | sin_confirmar | la_abre_una_persona | [Atributos](https://developers.mercadolibre.com.ar/en_us/attributes) | 24-dic-2026 | |
| ML-27 | caracteristicas | a_mano | No marcar "No aplica" si el dato existe | recomendada | todos | todos | Lo aconseja Base en su blog. No lo vimos en una página de Mercado Libre | de_terceros | sin_confirmar | [Atributos de publicación, Base](https://base.com/es-AR/blog/atributos-publicacion-mercado-libre/) | 24-dic-2026 | |
| ML-28 | caracteristicas | a_mano | Marca: la propia, o "Genérica" si no tiene | obligatoria | todos | todos | La marca es obligatoria. Lo hecho a mano sin marca va como genérico. Nunca se pone una marca ajena | sin_confirmar | la_abre_una_persona | [Brand Central](https://developers.mercadolibre.com.ar/en_us/brand-central) | 24-dic-2026 | |
| ML-29 | codigo_de_barras | completar | si | obligatoria | argentina | cuando:sin_codigo_de_barras | Si es artesanal o vino sin código de fábrica, se indica que el código no aplica. No hace falta comprar uno | oficial | confirmada_en_la_fuente | [Códigos universales](https://www.mercadolibre.com.ar/codigos-universales) | 24-dic-2026 | |
| ML-30 | codigo_de_barras | formato_de_dato | digitos:8,9,10,11,12,13,14 | obligatoria | argentina | cuando:con_codigo_de_barras | De 8 a 14 cifras, registrado en GS1. No es el código propio (SKU). Solo en autopartes puede llevar letras | oficial | confirmada_en_la_fuente | [Códigos universales](https://www.mercadolibre.com.ar/codigos-universales) | 24-dic-2026 | |
| ML-31 | codigo_de_barras | formato_de_dato | digitos:8,10,12,13,14 | obligatoria | todos | cuando:con_codigo_de_barras | Otra página, que no se abrió, no nombra los códigos de 9 ni de 11 cifras | sin_confirmar | la_abre_una_persona | [Validaciones, en inglés](https://developers.mercadolibre.com.ar/en_us/validations) | 24-dic-2026 | |
| ML-32 | codigo_de_barras | a_mano | Cargarlo si el producto ya trae uno | recomendada | argentina | cuando:con_codigo_de_barras | Cargarlo da más exposición. No tenerlo no perjudica, salvo que otro venda el mismo producto exacto con código | oficial | confirmada_en_la_fuente | [Códigos universales](https://www.mercadolibre.com.ar/codigos-universales) | 24-dic-2026 | |
| ML-33 | codigo_de_barras | a_mano | Un código por variante | obligatoria | argentina | cuando:tiene_variantes + cuando:con_codigo_de_barras | Cada variante lleva el suyo | oficial | confirmada_en_la_fuente | [Códigos universales](https://www.mercadolibre.com.ar/codigos-universales) | 24-dic-2026 | |
| ML-34 | codigo_de_barras | a_mano | Indicar "No aplica" | obligatoria | mexico | cuando:sin_codigo_de_barras | Así se carga un producto artesanal sin código. La página tiene unos 6 años | sin_confirmar | la_abre_una_persona | [Códigos universales, México](https://www.mercadolibre.com.mx/codigos-universales) | 24-dic-2026 | |
| ML-35 | codigo_de_barras | a_mano | Escribir "no aplica"; nunca dejarlo vacío | obligatoria | chile | cuando:sin_codigo_de_barras | Así se carga un producto artesanal sin código | sin_confirmar | la_abre_una_persona | [Cargar tu catálogo, Chile](https://vendedores.mercadolibre.cl/aprender/nota/como-cargar-y-modificar-tu-catalogo-de-productos?guideKeyId=GE99) | 24-dic-2026 | |
| ML-36 | codigo_de_barras | a_mano | Elegir "Mi producto no lo tiene" y el motivo | obligatoria | colombia | cuando:sin_codigo_de_barras | El código se pide en la mayoría de las categorías. La página tiene unos 6 años | sin_confirmar | la_abre_una_persona | [Códigos universales, Colombia](https://vendedores.mercadolibre.com.co/nota/todo-lo-que-tienes-que-saber-sobre-los-codigos-universales-de-producto) | 24-dic-2026 | |
| ML-37 | motivo_sin_codigo | lista_de_valores | `Artesanal`, `Kit`, `No registrado`, `Otro` | obligatoria | todos | segun_la_categoria + cuando:sin_codigo_de_barras | Algunas categorías piden decir por qué no hay código. La lista sale de un ejemplo viejo | sin_confirmar | la_abre_una_persona | [Identificadores de productos](https://developers.mercadolibre.com.ar/es_ar/identificadores-de-productos) | 24-dic-2026 | |
| ML-38 | motivo_sin_codigo | a_mano | Artesanal | recomendada | todos | cuando:sin_codigo_de_barras + cuando:lo_fabrico | Es el motivo más cercano para algo que hiciste vos. Ninguna página que vimos nombra la impresión 3D | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| ML-39 | variantes | a_mano | Los otros colores o modelos van como variantes | obligatoria | argentina | cuando:tiene_variantes | No se muestran todos juntos en una foto: cada uno es una variante | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| ML-40 | variantes | a_mano | Una sola publicación por producto, con sus colores y talles adentro | obligatoria | todos | cuando:tiene_variantes | Las publicaciones repetidas se ocultan o se anulan | sin_confirmar | la_abre_una_persona | [Publicaciones duplicadas](https://vendedores.mercadolibre.com.ar/nota/publicaciones-duplicadas-que-son-y-como-evitarlas) | 24-dic-2026 | |
| ML-41 | variantes | max_cantidad | 100 | obligatoria | todos | segun_la_categoria | En la mayoría de los casos no habría límite; en moda y deporte sería 250 y en otras categorías, 100 | sin_confirmar | la_abre_una_persona | [Cargar variantes](https://vendedores.mercadolibre.com.ar/aprender/nota/aprende-a-cargar-variantes) | 24-dic-2026 | |
| ML-42 | variantes | a_mano | Un precio distinto por variante, solo si la pantalla lo ofrece | recomendada | argentina | cuando:tiene_variantes | En las cuentas del modelo nuevo, cada variante puede tener su precio, entrega, cuotas y promoción | oficial | confirmada_en_la_fuente | [User Products](https://developers.mercadolibre.com.ar/es_ar/user-products) | 24-dic-2026 | |
| ML-43 | codigo_propio | completar | si | recomendada | todos | todos | Sirve para reconocer cada producto en la planilla | criterio_nuestro | no_corresponde | [Modificar desde Excel](https://vendedores.mercadolibre.com.ar/nota/modifica-tus-publicaciones-desde-excel) | 24-dic-2026 | |
| ML-44 | precio | completar | si | obligatoria | todos | todos | Lo decide la persona, nunca la IA | criterio_nuestro | no_corresponde | [Modificar desde Excel](https://vendedores.mercadolibre.com.ar/nota/modifica-tus-publicaciones-desde-excel) | 24-dic-2026 | |
| ML-45 | stock | completar | si | recomendada | todos | todos | Las unidades listas. Si es a pedido, no leímos qué se carga: vale lo que muestre la pantalla | criterio_nuestro | no_corresponde | [Modificar desde Excel](https://vendedores.mercadolibre.com.ar/nota/modifica-tus-publicaciones-desde-excel) | 24-dic-2026 | |
| ML-46 | condicion | completar | si | recomendada | todos | todos | Va en su propio campo, no en el título | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| ML-47 | garantia | completar | si | recomendada | todos | todos | La que da la persona. Si es menos que la de la ley de su país, o no da, va el texto de `temas/garantia.md` | criterio_nuestro | no_corresponde | [Modificar desde Excel](https://vendedores.mercadolibre.com.ar/nota/modifica-tus-publicaciones-desde-excel) | 24-dic-2026 | |
| ML-48 | descripcion | max_caracteres | 50000 | obligatoria | todos | segun_la_categoria | Es el máximo que aparece en los ejemplos de categorías | sin_confirmar | la_abre_una_persona | [Categorías y atributos](https://developers.mercadolivre.com.br/en_us/categories-attributes) | 24-dic-2026 | |
| ML-49 | descripcion | texto_prohibido | `clase:html` | obligatoria | todos | todos | Va en texto simple, con saltos de línea. Sin negrita ni código | sin_confirmar | la_abre_una_persona | [Descripción de artículos](https://developers.mercadolibre.com.ar/es_ar/descripcion-de-articulos) | 24-dic-2026 | |
| ML-50 | descripcion | texto_prohibido | `clase:telefono`, `clase:mail`, `clase:link` | obligatoria | todos | todos | Sin datos de contacto ni links a otros comercios. Tampoco dirección, datos bancarios ni palabras ajenas al producto | sin_confirmar | la_abre_una_persona | [Políticas de publicación](https://www.mercadolibre.com.ar/seguro_publicacion.html) | 24-dic-2026 | |
| ML-51 | descripcion | a_mano | Medidas, material, qué incluye, qué no incluye y, si es a pedido, la demora | recomendada | todos | todos | Son los datos que más ayudan a evitar consultas y reclamos | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| ML-52 | foto_1 | completar | si | obligatoria | todos | todos | Siempre va al menos una foto. La página dice que puede ser obligatoria según el tipo de publicación | criterio_nuestro | no_corresponde | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-53 | foto_1 | a_mano | Foto real de la pieza terminada, no un render ni una captura del modelo | recomendada | todos | todos | Quien compra tiene que ver lo que va a recibir | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| ML-02 | foto_1 | a_mano | Fondo blanco | obligatoria | argentina | categoria: Tecnología; Belleza; Salud; Supermercado | En estos cuatro rubros el fondo blanco es obligatorio. En los demás, no | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| ML-54 | foto | foto_formatos | `jpg`, `png` | obligatoria | argentina | todos | JPG, JPEG o PNG. Prefiere el color RGB antes que el CMYK | oficial | confirmada_en_la_fuente | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-55 | foto | foto_max_mb | 10 | obligatoria | argentina | todos | Cada foto pesa hasta 10 MB | oficial | confirmada_en_la_fuente | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-56 | foto | foto_min_px | 500x500 | obligatoria | argentina | todos | Una foto más chica da error. La nota para vendedores pide otra cosa: lado largo de 500 o más y lado corto de 50 o más (250 si el producto es muy fino). Va la más estricta | oficial | confirmada_en_la_fuente | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-57 | foto | foto_min_px | 1200x1200 | recomendada | argentina | todos | Es la medida que aconseja. El zoom funciona con más de 800 px de ancho | oficial | confirmada_en_la_fuente | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-58 | foto | foto_max_px | 1920x1920 | recomendada | argentina | todos | Es el máximo. Si la foto es más grande, Mercado Libre la achica, así que no frena la carga | oficial | confirmada_en_la_fuente | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-59 | foto | foto_proporcion | 1:1 | recomendada | argentina | todos | Cuadrada o casi cuadrada | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| ML-60 | foto | a_mano | El producto centrado, en el 95 % de la imagen y sin márgenes | recomendada | argentina | todos | El producto llena casi toda la foto | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| ML-61 | foto | max_cantidad | no_publicado | no_corresponde | argentina | segun_la_categoria | El máximo por publicación y por variante lo fija cada categoría. La página no da un número | no_publicado | confirmada_en_la_fuente | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-62 | foto | max_cantidad | 10 | recomendada | todos | todos | Hasta 10 para no pasarse. Si la pantalla admite menos, vale la pantalla | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| ML-63 | foto | min_cantidad | 3 | recomendada | todos | todos | El puntaje de calidad pide al menos 3, desde distintos ángulos | sin_confirmar | la_abre_una_persona | [Calidad de publicaciones, en inglés](https://developers.mercadolibre.com.ar/en_us/listings-quality?nocache=true) | 24-dic-2026 | |
| ML-64 | foto | a_mano | Sin logo del negocio, marca de agua, borde, QR, contacto, instrucciones de compra o entrega, texto ajeno al producto ni sellos de Mercado Libre | obligatoria | argentina | todos | Los sellos son los que pone la propia página: más vendido, Full, MercadoLíder, oferta relámpago | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| ML-65 | foto | a_mano | Sin ningún texto encima; las medidas van en la descripción | recomendada | todos | todos | Esta página, que no se abrió, no admitiría texto sobre la foto. En Hogar y muebles de Argentina manda ML-73 | sin_confirmar | la_abre_una_persona | [Diagnóstico de imágenes](https://developers.mercadolibre.com.ar/es_ar/diagnostico-imagenes) | 24-dic-2026 | |
| ML-66 | foto | a_mano | Propia o con autorización; de internet, solo si es de uso libre | obligatoria | argentina | todos | No se usa la foto de otro vendedor sin su permiso | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| ML-67 | foto | a_mano | Solo el artículo que se vende, no varios juntos | obligatoria | argentina | todos | Una foto con todos los colores juntos no va: cada color es una variante | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| ML-68 | foto_secundaria | a_mano | El empaque y los otros ángulos, desde la segunda foto | recomendada | argentina | todos | La primera foto queda para el producto | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| ML-69 | foto | a_mano | Mostrar el producto en su ambiente de uso | recomendada | argentina | categoria: Juguetes; Deportes; Accesorios para vehículos; Herramientas y construcción; Libros y entretenimiento; Moda; Hogar | La página aconseja evitar el fondo blanco en estos rubros, aunque lo permite. En otra parte deja la foto en ambiente para la segunda en adelante | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| ML-70 | foto_1 | a_mano | En su ambiente de uso, con el producto entero, de frente y centrado; foto cuadrada | obligatoria | argentina | categoria: Hogar y muebles | Así pide la portada la nota de Hogar y muebles | oficial | confirmada_en_la_fuente | [Fotos de hogar y muebles](https://vendedores.mercadolibre.com.ar/nota/requisitos-de-fotos-para-sillones) | 24-dic-2026 | |
| ML-71 | foto_1 | foto_min_px | 1200x1200 | obligatoria | argentina | categoria: Hogar y muebles | En este rubro, 1200 por 1200 es el mínimo de la portada, no un consejo | oficial | confirmada_en_la_fuente | [Fotos de hogar y muebles](https://vendedores.mercadolibre.com.ar/nota/requisitos-de-fotos-para-sillones) | 24-dic-2026 | |
| ML-72 | foto_secundaria | a_mano | Con fondo blanco: frente, atrás, costados, detalles y textura | recomendada | argentina | categoria: Hogar y muebles | Además se pueden sumar otras en ambiente | oficial | confirmada_en_la_fuente | [Fotos de hogar y muebles](https://vendedores.mercadolibre.com.ar/nota/requisitos-de-fotos-para-sillones) | 24-dic-2026 | |
| ML-73 | foto_secundaria | a_mano | Una foto que muestre las medidas del producto | recomendada | argentina | categoria: Hogar y muebles | La página la considera clave para tener menos consultas y reclamos. No vimos sus dibujos: no sabemos si las medidas van escritas encima | oficial | confirmada_en_la_fuente | [Fotos de hogar y muebles](https://vendedores.mercadolibre.com.ar/nota/requisitos-de-fotos-para-sillones) | 24-dic-2026 | |
| ML-74 | foto | a_mano | Sin renders 3D, collages, logos, marcas de agua ni fotos oscuras o quemadas | recomendada | argentina | categoria: Hogar y muebles | La nota lo desaconseja. Importa en impresión 3D: la imagen del modelo no reemplaza a la foto de la pieza | oficial | confirmada_en_la_fuente | [Fotos de hogar y muebles](https://vendedores.mercadolibre.com.ar/nota/requisitos-de-fotos-para-sillones) | 24-dic-2026 | |
| ML-75 | foto | a_mano | Sin logos, personajes ni marcas ajenas | obligatoria | todos | todos | Tampoco dibujos oficiales ni capturas de series. No sabemos si alcanza al logo de fábrica en una reventa. Ver `temas/marcas_y_personajes.md` | sin_confirmar | la_abre_una_persona | [Publicar sin infringir propiedad intelectual](https://vendedores.mercadolibre.com.ar/aprender/nota/como-publicar-sin-infringir-propiedad-intelectual?guideKeyId=GE31) | 24-dic-2026 | |
| ML-76 | foto | a_mano | Revisar que el producto no haya cambiado | obligatoria | argentina | cuando:foto_hecha_con_ia | Mercado Libre ofrece su propio generador, que parte de la portada. Lo que se publica lo decide y lo revisa quien vende. No usarlo no penaliza | oficial | confirmada_en_la_fuente | [Fotos con IA](https://vendedores.mercadolibre.com.ar/nota/agrega-fotos-con-ia-mas-facil-y-rapido) | 24-dic-2026 | |
| ML-77 | foto | a_mano | Revisar que el producto no haya cambiado | obligatoria | argentina | cuando:foto_retocada_con_ia | Lo mismo que ML-76, para una foto real retocada | oficial | confirmada_en_la_fuente | [Fotos con IA](https://vendedores.mercadolibre.com.ar/nota/agrega-fotos-con-ia-mas-facil-y-rapido) | 24-dic-2026 | |
| ML-78 | foto | a_mano | Con IA se cambia solo el fondo o el ambiente: nunca la forma, el color, la textura ni la cantidad | recomendada | todos | todos | Así la foto sigue mostrando lo que llega | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| ML-79 | foto | aviso_ia | no_publicado | no_corresponde | todos | todos | La página habla solo de su generador. No dice si hay que avisar que una foto es de IA, ni qué pasa con las hechas en ChatGPT, Gemini u otra | no_publicado | confirmada_en_la_fuente | [Fotos con IA](https://vendedores.mercadolibre.com.ar/nota/agrega-fotos-con-ia-mas-facil-y-rapido) | 24-dic-2026 | |
| ML-80 | foto | foto_formatos | `jpg`, `png` | obligatoria | mexico, chile, colombia, peru, uruguay | todos | Lo mismo que ML-54. Se leyó solo en la página de Argentina | sin_confirmar | la_abre_una_persona | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-81 | foto | foto_max_mb | 10 | obligatoria | mexico, chile, colombia, peru, uruguay | todos | Lo mismo que ML-55. Se leyó solo en la página de Argentina | sin_confirmar | la_abre_una_persona | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-82 | foto | foto_min_px | 500x500 | obligatoria | mexico, chile, colombia, peru, uruguay | todos | Lo mismo que ML-56. Se leyó solo en la página de Argentina | sin_confirmar | la_abre_una_persona | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-83 | foto | foto_min_px | 1200x1200 | recomendada | mexico, chile, colombia, peru, uruguay | todos | Lo mismo que ML-57. Se leyó solo en la página de Argentina | sin_confirmar | la_abre_una_persona | [Trabajar con imágenes](https://developers.mercadolibre.com.ar/es_ar/trabajar-con-imagenes) | 24-dic-2026 | |
| ML-84 | foto_1 | a_mano | Fondo blanco | obligatoria | uruguay | categoria: Tecnología; Belleza; Salud; Supermercado | Serían los mismos cuatro rubros que en Argentina, con blanco digital y no una pared o una sábana | sin_confirmar | la_abre_una_persona | [Las fotos, Uruguay](https://vendedores.mercadolibre.com.uy/nota/las-fotos-son-la-cara-de-tu-negocio-lucite-en-ellas) | 24-dic-2026 | |
| ML-85 | foto | foto_min_px | 1200x1540 | recomendada | uruguay | categoria: Moda; Accesorios | En moda y accesorios la foto sería vertical | sin_confirmar | la_abre_una_persona | [Fotos de accesorios, Uruguay](https://vendedores.mercadolibre.com.uy/nota/requisitos-de-fotos-para-vender-accesorios) | 24-dic-2026 | |
| ML-86 | video | a_mano | Vertical 9:16, sin bordes negros | obligatoria | argentina | todos | Mercado Libre los llama clips. No acepta el video horizontal | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-87 | video | a_mano | De 10 a 60 segundos | obligatoria | argentina | todos | El clip dura entre 10 segundos y 1 minuto | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-88 | video | a_mano | 480 x 854 px como mínimo y hasta 280 MB | obligatoria | argentina | todos | Recomienda el formato MP4 | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-89 | video | a_mano | Audio claro y sin ruidos | recomendada | argentina | todos | No es obligatorio: si el clip no trae audio, Mercado Libre le pone música | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-90 | video | a_mano | Sin contacto, redes, precios, promociones, cupones, condiciones de venta ni sorteos | obligatoria | argentina | todos | Vale para lo que se ve, lo que se lee y lo que se dice (lectura nuestra) | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-91 | video | a_mano | Video real del producto publicado: sin animaciones, imágenes fijas ni capturas de pantalla | obligatoria | argentina | todos | Si es un kit, muestra todo lo que trae | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-92 | video | a_mano | Sin música, imágenes ni videos ajenos sin permiso | obligatoria | argentina | todos | Todo lo que aparece es propio o está autorizado | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-93 | video | a_mano | No dirigido a menores, salvo autorización en las categorías que lo permiten | obligatoria | argentina | todos | Importa si el producto es un juguete. Lo que limita es a quién le habla el clip | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-94 | video | a_mano | Sin marca de agua grande o permanente, y con los textos lejos de los botones | obligatoria | argentina | todos | Sí acepta un logo chico en una esquina | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-95 | video | a_mano | No subir dos veces el mismo clip a una publicación | obligatoria | argentina | todos | Puede haber varios por publicación. El mismo sirve en otras publicaciones del mismo producto y en sus variantes de color o talle | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-96 | video | a_mano | Contar con hasta 48 horas de revisión | recomendada | argentina | todos | Mercado Libre revisa cada clip antes de mostrarlo | oficial | confirmada_en_la_fuente | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-97 | video | a_mano | Vertical 9:16, de 10 a 60 segundos | obligatoria | mexico, chile, colombia, peru, uruguay | todos | Lo mismo que ML-86 y ML-87. Se leyó solo en la página de Argentina | sin_confirmar | la_abre_una_persona | [Requisitos de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) | 24-dic-2026 | |
| ML-98 | todos_los_textos | a_mano | Sin réplicas ni nombres de marcas que no hicieron o no autorizaron el producto, salvo para decir compatibilidad, como en ML-07 | obligatoria | todos | todos | Las falsificaciones y las réplicas sin permiso están prohibidas. Ver `temas/marcas_y_personajes.md` | sin_confirmar | la_abre_una_persona | [Propiedad intelectual, México](https://www.mercadolibre.com.mx/seguro_violppi.html) | 24-dic-2026 | |
| ML-99 | cuenta | a_mano | Ante una denuncia de marca, responder dentro de los 4 días corridos | obligatoria | argentina | todos | La publicación se pausa y hay una sola respuesta. Repetir la falta puede suspender la cuenta. En otro país el plazo sería de 3 días; no sabemos en cuál | sin_confirmar | la_abre_una_persona | [Programa de protección de marcas](https://vendedores.mercadolibre.com.ar/nota/brand-protection-program-que-es-y-como-usarlo/) | 24-dic-2026 | |
| ML-100 | cuenta | a_mano | 5 publicaciones con fotos pendientes, una venta y reputación verde | obligatoria | argentina | todos | Es lo que pide para usar su generador de fotos con IA en muchas publicaciones juntas | oficial | confirmada_en_la_fuente | [Fotos con IA](https://vendedores.mercadolibre.com.ar/nota/agrega-fotos-con-ia-mas-facil-y-rapido) | 24-dic-2026 | |
| ML-101 | planilla | a_mano | No cambiar el nombre ni el orden de las columnas | obligatoria | todos | cuando:se_importa | Vale para la planilla de publicaciones que ya existen | sin_confirmar | la_abre_una_persona | [Modificar desde Excel](https://vendedores.mercadolibre.com.ar/nota/modifica-tus-publicaciones-desde-excel) | 24-dic-2026 | |
| ML-102 | planilla | a_mano | No tocar las pestañas ni las filas de color | obligatoria | todos | cuando:se_importa | Vale para la planilla de productos nuevos: una pestaña por categoría y una fila por publicación o variante | sin_confirmar | la_abre_una_persona | [Publicar muchos productos a la vez](https://vendedores.mercadolibre.com.ar/nota/publica-muchos-productos-a-la-vez) | 24-dic-2026 | |
| ML-103 | planilla | a_mano | Hasta 10000 publicaciones nuevas por día | obligatoria | mexico, chile | cuando:se_importa | El tope apareció en las páginas de Chile y México. En los demás países no lo encontramos | sin_confirmar | la_abre_una_persona | [Publicar muchos productos, Chile](https://vendedores.mercadolibre.cl/nota/publica-muchos-productos-a-la-vez/?suScope=prod) | 24-dic-2026 | |
| ML-104 | planilla | a_mano | Direcciones de las fotos separadas por comas; se suben antes, en grupos de hasta 10, y vencen a los 2 días | obligatoria | todos | cuando:se_importa | Las fotos se suben primero al gestor de fotos de Mercado Libre, y de ahí se copia la dirección | sin_confirmar | la_abre_una_persona | [Imágenes en Excel](https://www.mercadolibre.com.ar/ayuda/imagenesexcel_5121) | 24-dic-2026 | |

- **ML-04 y ML-12:** la lista de palabras la armamos nosotros con los temas que nombra la página. Si aparece otra forma de decir lo mismo, también se saca.
- **Exigencia:** va `recomendada` cuando la página aconseja, o cuando no quedó claro si exige o aconseja.
- **Licencia del diseño y juguetes:** lo que frena una publicación está en `temas/licencias_3d.md`, `temas/marcas_y_personajes.md` y `temas/juguetes.md`.

## 3. Cómo ordena los resultados

Mercado Libre no publica el orden exacto ni cuánto pesa cada cosa. Nadie puede prometer un puesto. Todo lo de esta sección se leyó el 24-dic-2026.

**Qué dice la página**

| Qué mira | Qué dice | nivel | ¿Se mejora con texto y fotos? | fuente |
|---|---|---|---|---|
| Código de barras | Cargarlo da más exposición | oficial | Solo si el producto ya tiene uno | [Códigos universales](https://www.mercadolibre.com.ar/codigos-universales) |
| Título | Repetir lo que ya está en las características no mejora la posición | oficial | Sí: se usa ese lugar para otro dato | [Cómo hacer un buen título](https://vendedores.mercadolibre.com.ar/nota/como-hacer-un-buen-titulo-para-tu-publicacion) |
| Categoría | Una búsqueda no muestra avisos de otra categoría. Se vio en la página de Brasil | sin_confirmar | Sí | [Posicionar productos, Brasil](https://vendedores.mercadolivre.com.br/nota/como-posicionar-seus-produtos-nos-resultados-de-busca-nuevo) |
| Fotos | Si no cumplen los requisitos, la publicación no queda entre los primeros resultados. Se vio en la página de Brasil | sin_confirmar | Sí | [Posicionar productos, Brasil](https://vendedores.mercadolivre.com.br/nota/como-posicionar-seus-produtos-nos-resultados-de-busca-nuevo) |
| Características | Las obligatorias sin cargar afectan la posición | sin_confirmar | Sí | [Atributos](https://developers.mercadolibre.com.ar/en_us/attributes) |
| Catálogo | Las publicaciones de catálogo salen primero. La nota tiene unos 6 años | sin_confirmar | No, salvo que exista la ficha exacta de tu producto | [Posicionar productos](https://vendedores.mercadolibre.com.ar/nota/como-posicionar-tus-productos-en-los-listados) |
| Experiencia de compra | Con reclamos, demoras o cancelaciones se pierde exposición, y la publicación se puede pausar o anular | sin_confirmar | En parte: medidas claras y fotos fieles evitan reclamos | [Buena experiencia de compra](https://vendedores.mercadolibre.com.ar/aprender/nota/como-brindar-buena-experiencia-de-compra) |
| Reputación | En rojo, menos exposición | sin_confirmar | No | [Posicionar productos](https://vendedores.mercadolibre.com.ar/nota/como-posicionar-tus-productos-en-los-listados) |
| Tipo de publicación | Clásica tiene exposición alta; Premium, la máxima | sin_confirmar | No: es un costo | [Publicar por primera vez](https://vendedores.mercadolibre.com.ar/nota/como-publicar-en-mercado-libre-por-primera-vez/?suScope=prod) |
| Precio, ventas y envío | Lo dicen empresas que asesoran a vendedores. No encontramos una página de Mercado Libre que lo diga | de_terceros | No | [Algoritmo de posicionamiento, Base](https://base.com/es-AR/blog/algoritmo-posicionamiento-mercado-libre-2026/) |

**El puntaje de calidad.** Cada publicación tendría un puntaje de 0 a 100, con un nivel (Básica, Estándar o Profesional en Argentina) y una lista de objetivos pendientes. Es `sin_confirmar`: [Calidad de publicaciones](https://developers.mercadolibre.com.ar/calidad-de-publicaciones). Si la persona ve esa lista en su cuenta, conviene que la pegue en el chat: la IA trabaja sobre eso (criterio nuestro).

**Qué no se sabe**
- Cuánto pesa cada cosa.
- Si un clip cambia la posición.
- La lista completa de objetivos del puntaje, y si entran los clips, la descripción o las cuotas.

**Qué se mejora con texto y fotos:** la categoría, el título, las características, las fotos y las medidas claras.

**Qué no:** la reputación, el precio, el envío, el tipo de publicación y las ventas que ya tenés.

## 4. Cómo sacar y cargar los productos

**La IA no entra a Mercado Libre.** El 24-dic-2026 la página rechazó a los programas que la quisieron leer, así que un link a tu publicación no alcanza. Además, sus términos para desarrolladores prohibirían usar robots para sacar contenido (`sin_confirmar`: [Términos y condiciones](https://developers.mercadolibre.com.ar/es-ar-terminos-y-condiciones)). La IA no saltea el bloqueo, no recorre publicaciones de otros vendedores y no pide tu contraseña. Vos bajás, pegás y subís.

Lo que sigue es `sin_confirmar`: sale de resúmenes de la ayuda, no de una cuenta abierta. No pudimos ver los menús clic por clic. Si no encontrás un paso, mandale a la IA una captura de tu pantalla, sin datos de compradores.

**Sacar lo que ya tenés publicado**
1. Entrá a tu cuenta y abrí tus publicaciones.
2. Buscá la opción para modificarlas desde Excel y descargá la planilla ([Modificar desde Excel](https://vendedores.mercadolibre.com.ar/nota/modifica-tus-publicaciones-desde-excel)).
3. Guardá una copia sin tocar.
4. Pasale el archivo a la IA. Trae precio, entrega, stock, título, código propio, descripción, garantía y características.

Si son pocos productos, alcanza con copiar y pegar en el chat el título, la descripción y las características, y adjuntar las fotos.

**Cargar de a uno (lo más simple)**
1. En tu cuenta, empezá una publicación nueva.
2. Si te ofrece una ficha de catálogo, usala solo si es exactamente tu producto (ML-22 y ML-24). Si no, seguí con una publicación tradicional.
3. Elegí la categoría más específica. Mirá qué te pide: título o nombre de familia, y con qué máximo. Si el número es otro, pasáselo a la IA antes de pegar.
4. Copiá cada bloque de la publicación en su campo.
5. Subí las fotos en el orden indicado. El clip se puede sumar después.
6. Si la pantalla te sugiere un título, una descripción o características, comparalos con tu ficha antes de aceptar. Pueden traer datos que no son de tu producto.
7. Revisá todo y publicá. Anotá la fecha en la planilla de control.

**Cargar muchos juntos**
1. Buscá la opción para publicar muchos productos a la vez, elegí las categorías y descargá la planilla vacía ([Publicar muchos productos a la vez](https://vendedores.mercadolibre.com.ar/nota/publica-muchos-productos-a-la-vez)).
2. Subí primero las fotos al gestor de fotos y copiá sus direcciones (ML-104).
3. Pasale la planilla a la IA. Completa las filas sin tocar encabezados, pestañas ni filas de color (ML-102).
4. Probá con una sola fila. Si sale bien, subí el resto.
5. Mercado Libre devuelve un archivo con los errores: pasáselo a la IA para corregirlos.

Esta planilla solo crea publicaciones. Para cambiar las que ya existen se usa la otra.

**Traerlos de otra página.** La ayuda de México nombra una importación desde el Excel de otra página de venta o desde links de productos propios (`sin_confirmar`: [Publicar muchos productos, México](https://vendedores.mercadolibre.com.mx/nota/publica-muchos-productos-a-la-vez?moduleKeyId=MO210&guideKeyId=GE29)). Cambia según el país. Si la usás, compará con tu ficha lo que completa sola.

**Las columnas cambian con la categoría.** No hay una lista fija: la IA lee los encabezados de tu planilla y nunca inventa una columna.

## 5. Orden de los campos en la pantalla

No pudimos ver la pantalla de carga. Este es el orden en que la IA entrega los campos (criterio nuestro). Si el tuyo es otro, seguí el de tu pantalla.

| orden | campo | en_la_pantalla | en_la_planilla | accion | sale_de |
|---|---|---|---|---|---|
| 1 | `titulo` | sin_confirmar | sin_confirmar | pegar | lista |
| 2 | `nombre_de_familia` | sin_confirmar | sin_confirmar | pegar | lista |
| 3 | `categoria` | sin_confirmar | sin_confirmar | elegir | lista |
| 4 | `catalogo` | sin_confirmar | sin_confirmar | elegir | `nombre`, `marca`, `modelo`, `codigo_de_barras` |
| 5 | `foto_1` | Fotos | sin_confirmar | subir | lista |
| 6 | `foto_2` | Fotos | sin_confirmar | subir | lista |
| 7 | `video` | sin_confirmar | sin_confirmar | subir | lista |
| 8 | `caracteristicas` | sin_confirmar | sin_confirmar | elegir | lista |
| 9 | `codigo_de_barras` | sin_confirmar | sin_confirmar | pegar | lista |
| 10 | `motivo_sin_codigo` | sin_confirmar | sin_confirmar | elegir | lista |
| 11 | `variantes` | sin_confirmar | sin_confirmar | elegir | lista |
| 12 | `codigo_propio` | sin_confirmar | sin_confirmar | pegar | lista |
| 13 | `precio` | sin_confirmar | sin_confirmar | pegar | lista |
| 14 | `stock` | sin_confirmar | sin_confirmar | pegar | lista |
| 15 | `condicion` | sin_confirmar | sin_confirmar | elegir | lista |
| 16 | `garantia` | sin_confirmar | sin_confirmar | elegir | lista |
| 17 | `descripcion` | sin_confirmar | sin_confirmar | pegar | lista |

- **`titulo` o `nombre_de_familia`:** la IA entrega los dos. Va uno solo, el que pida la pantalla.
- **`catalogo`** es una clave propia de esta página: qué hacer si la pantalla ofrece una ficha compartida. Se elige una ficha o "ninguna coincide".
- **`caracteristicas`** lleva adentro la marca, el modelo, el material, las medidas y lo demás que pida la categoría.
- **`codigo_de_barras`:** con un código real, la acción es `pegar`. Si el producto no tiene, la acción es `elegir` y el valor, `no_tiene`.
- **Desde `foto_3`,** igual que `foto_2`. Si hay variantes, cada una lleva sus propias fotos.

## 6. Qué no pudimos comprobar

**Sin confirmar, y conviene mirarlo en tu pantalla**
- **Los 60 caracteres del título (ML-01) y del nombre de familia (ML-13).** Salen de ejemplos. Ni la guía de títulos ni la página del nombre de familia dan un número.
- **Si el título puede llevar comas, puntos u otros signos (ML-105).** Por las dudas, no los ponemos.
- **Si el título se puede cambiar después de vender (ML-11).** Dos páginas dicen cosas distintas. Para el nombre de familia sí está claro: solo sin ventas (ML-15).
- **Qué cuentas ya usan el nombre de familia,** y desde cuándo en cada país.
- **Cuántas fotos entran.** Depende de la categoría.
- **Si se puede escribir algo sobre la foto,** como las medidas, fuera de Hogar y muebles.
- **Si el fondo blanco de ML-02 vale solo para la primera foto.** Lo anotamos para la primera.
- **El largo de la descripción y si es obligatoria.**

**No lo encontramos**
- Reglas para fotos hechas con otra IA, y si hay que avisarlo.
- Qué rubros exigen catálogo, y si un producto artesanal puede entrar.
- Cómo se carga un producto a pedido: qué stock se pone y dónde va la demora.
- Si deja guardar un borrador antes de publicar.
- Los nombres exactos de los campos y de las columnas de las planillas.
- Una regla que nombre la impresión 3D. Valen las generales.
- Qué se indica en Perú y en Uruguay cuando no hay código de barras.
- Los costos de vender en 2026.

**Sobre las páginas que se leyeron**
- Son las de Argentina. La de imágenes muestra fecha del 24-mar-2026 y la del nombre de familia, del 18-jun-2026. Las notas para vendedores no muestran fecha.
- La de códigos universales parece vieja: al pie dice 1999-2020.
- De las notas de fotos se leyó el texto, no los dibujos.
- Todo lo que dice `sin_confirmar` con el rótulo `la_abre_una_persona` espera que alguien abra ese link en su navegador.
