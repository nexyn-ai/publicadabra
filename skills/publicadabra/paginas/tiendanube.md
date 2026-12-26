# Tiendanube

Los links de este archivo se leyeron en la página oficial el 24-dic-2026. La ayuda de Tiendanube se leyó en su versión argentina; los dos largos que vienen de la ayuda de Brasil lo dicen. No se entró a ninguna cuenta.

## 1. Países y para quién conviene
- prefijo: TN
- paises: argentina, mexico, chile, colombia
- canales: no_tiene

**Dónde funciona.** Sus [términos](https://www.tiendanube.com/terminos-de-uso) nombran a Argentina, México, Colombia, Chile y Brasil. No vimos una versión para Perú ni para Uruguay. En Brasil se llama Nuvemshop y no entra en esta versión.

**Conviene si** querés una tienda propia sin programar.

**Tené en cuenta** que la tienda no trae compradores sola: hay que conectarla con Google y con las redes.

## 2. Tabla de reglas

Las reglas propias de Google están en `google.md`. Aquí están las que la ayuda de Tiendanube da para mandar productos a Google. Lo que frena una publicación por personajes o marcas ajenas está en `temas/marcas_y_personajes.md`.

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| TN-01 | titulo | completar | si | obligatoria | todos | todos | Sin nombre no hay producto para vender. La ayuda no da una lista de campos obligatorios: es lectura nuestra | criterio_nuestro | no_corresponde | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-02 | titulo | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de nombre. Si el producto va a Google, rige el de `google.md` | no_publicado | confirmada_en_la_fuente | [nombre del producto](https://ayuda.tiendanube.com/es_AR/nombre-y-descripcion-del-producto/como-colocar-el-nombre-de-mis-productos) | 24-dic-2026 | |
| TN-03 | titulo | a_mano | Dice qué es, claro, corto y sin palabras técnicas | recomendada | todos | todos | El nombre dice qué es el producto con palabras que cualquiera entiende | oficial | confirmada_en_la_fuente | [nombre del producto](https://ayuda.tiendanube.com/es_AR/nombre-y-descripcion-del-producto/como-colocar-el-nombre-de-mis-productos) | 24-dic-2026 | |
| TN-04 | titulo | texto_prohibido | `clase:mayusculas` | obligatoria | todos | cuando:va_a_google | Google no acepta un nombre todo en mayúsculas | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-84 | descripcion | texto_prohibido | `clase:mayusculas` | obligatoria | todos | cuando:va_a_google | Google no acepta una descripción toda en mayúsculas | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-05 | descripcion | max_caracteres | 500000 | obligatoria | todos | todos | Lo que pasa de ese largo se corta. Acepta HTML | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-06 | descripcion | max_caracteres | 32759 | recomendada | todos | cuando:se_importa | Excel corta la celda en ese largo. Google Sheets la vacía si pasa de 50000 | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-07 | titulo_seo | max_caracteres | 70 | obligatoria | todos | todos | El título para buscadores admite hasta 70 caracteres | oficial | confirmada_en_la_fuente | [SEO del producto](https://ayuda.tiendanube.com/es_AR/160435-seo-del-producto/que-son-las-opciones-avanzadas-de-seo-de-mis-productos) | 24-dic-2026 | |
| TN-08 | titulo_seo | max_caracteres | 56 | recomendada | todos | todos | Conviene no pasar de 56. La idea sale de la ayuda de Brasil, que aconseja ese largo | criterio_nuestro | no_corresponde | [planilla de Nuvemshop](https://atendimento.nuvemshop.com.br/pt_BR/importar-e-exportar-produtos/como-preencher-os-campos-da-planilha-de-carga-em-massa) | 24-dic-2026 | |
| TN-09 | titulo_seo | completar | si | recomendada | todos | todos | Es el título que toma Google. Si queda vacío, se usa el nombre | criterio_nuestro | no_corresponde | [SEO del producto](https://ayuda.tiendanube.com/es_AR/160435-seo-del-producto/que-son-las-opciones-avanzadas-de-seo-de-mis-productos) | 24-dic-2026 | |
| TN-10 | descripcion_seo | max_caracteres | 160 | obligatoria | todos | todos | La descripción para buscadores admite hasta 160. La página para programadores dice 320: va la más estricta | oficial | confirmada_en_la_fuente | [SEO del producto](https://ayuda.tiendanube.com/es_AR/160435-seo-del-producto/que-son-las-opciones-avanzadas-de-seo-de-mis-productos) | 24-dic-2026 | |
| TN-11 | descripcion_seo | max_caracteres | 156 | recomendada | todos | todos | Conviene no pasar de 156. La idea sale de la ayuda de Brasil, que aconseja ese largo | criterio_nuestro | no_corresponde | [planilla de Nuvemshop](https://atendimento.nuvemshop.com.br/pt_BR/importar-e-exportar-produtos/como-preencher-os-campos-da-planilha-de-carga-em-massa) | 24-dic-2026 | |
| TN-12 | descripcion_seo | completar | si | recomendada | todos | todos | Es el resumen que toma Google. Si queda vacío, se usa la descripción | criterio_nuestro | no_corresponde | [SEO del producto](https://ayuda.tiendanube.com/es_AR/160435-seo-del-producto/que-son-las-opciones-avanzadas-de-seo-de-mis-productos) | 24-dic-2026 | |
| TN-13 | etiquetas | completar | si | recomendada | todos | todos | El buscador de la tienda usa las etiquetas para encontrar el producto | criterio_nuestro | no_corresponde | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-14 | etiquetas | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de etiquetas | no_publicado | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-15 | categoria | a_mano | `Hogar > Cocina`; si van varias, separadas por coma | obligatoria | todos | cuando:se_importa | El signo mayor separa niveles y la coma separa categorías. Si el nombre lleva uno de esos signos, va con una barra invertida adelante | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-16 | categoria | a_mano | Elegir la categoría de Google para cada categoría de la tienda | recomendada | todos | cuando:va_a_google | La categoría de Google se configura en la tienda, por categoría | oficial | confirmada_en_la_fuente | [vincular Google Shopping](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-vincular-tu-tiendanube-con-google-shopping) | 24-dic-2026 | |
| TN-17 | marca | completar | si | obligatoria | todos | cuando:va_a_google | Para mandar el producto a Google hay que completar la marca | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-18 | marca | a_mano | El nombre de tu negocio | obligatoria | todos | cuando:lo_fabrico + cuando:va_a_google | Si el producto lo fabricás vos, la marca es el nombre de tu negocio | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-19 | marca | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de marca | no_publicado | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-20 | codigo_de_barras | a_mano | Dejar el campo vacío | recomendada | todos | cuando:sin_codigo_de_barras | Se carga solo el código real. Si el producto no tiene, el campo queda vacío | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-21 | codigo_fabricante | a_mano | Dejarlo vacío si no estás seguro | recomendada | todos | todos | Lo hecho a mano puede quedar sin este código (MPN) | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-22 | codigo_fabricante | a_mano | Usar tu código propio, solo si fabricás la pieza y nadie más la vende | recomendada | todos | cuando:lo_fabrico + cuando:va_a_google | Google prefiere un código puesto por quien fabrica. Tiendanube acepta que falte. Usar el SKU es propuesta nuestra | criterio_nuestro | no_corresponde | [identificadores de Google](https://support.google.com/merchants/answer/160161?hl=en) | 24-dic-2026 | |
| TN-23 | codigo_fabricante | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de MPN | no_publicado | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-24 | codigo_propio | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de SKU | no_publicado | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-25 | genero | completar | si | obligatoria | todos | cuando:va_a_google | Para mandar el producto a Google hay que completar el sexo | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-26 | genero | lista_de_valores | `Femenino`, `Masculino`, `Unisex` | obligatoria | todos | todos | El sexo acepta solo estos tres valores | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-27 | edad | completar | si | obligatoria | todos | cuando:va_a_google | Para mandar el producto a Google hay que completar el rango de edad | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-28 | edad | lista_de_valores | `0 a 3 meses`, `3 a 12 meses`, `1 a 5 años`, `5 a 13 años`, `Adulto` | obligatoria | todos | todos | El rango de edad acepta solo estos cinco valores | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-29 | variantes | a_mano | Hasta 3 propiedades | obligatoria | todos | cuando:tiene_variantes | Una propiedad es lo que cambia: color, tamaño, material | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-30 | variantes | max_cantidad | 1000 | obligatoria | todos | cuando:tiene_variantes | Un producto admite hasta 1000 variantes | oficial | confirmada_en_la_fuente | [API de productos](https://tiendanube.github.io/api-documentation/resources/product) | 24-dic-2026 | |
| TN-31 | variantes | a_mano | Sin nombres de propiedad repetidos ni valores vacíos | obligatoria | todos | cuando:tiene_variantes + cuando:se_importa | Cada propiedad tiene un nombre distinto y un valor en cada fila | oficial | confirmada_en_la_fuente | [errores de la carga masiva](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/errores-comunes-de-la-carga-masiva) | 24-dic-2026 | |
| TN-32 | variantes | a_mano | Una fila por combinación, todas con el mismo identificador de URL | obligatoria | todos | cuando:tiene_variantes + cuando:se_importa | Nombre, descripción, categorías y marca van solo en la primera fila del producto | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-33 | variantes | a_mano | No sumar variantes con la planilla a un producto que ya las tiene | obligatoria | todos | cuando:tiene_variantes + cuando:se_importa | Esta página dice que no se puede. Otra de la misma ayuda dice que se pueden agregar valores a una propiedad: va la más estricta. Hacelo a mano | oficial | confirmada_en_la_fuente | [qué se puede hacer con la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/que-se-puede-hacer-con-carga-masiva-de-productos-en-excel) | 24-dic-2026 | |
| TN-34 | precio | completar | si | obligatoria | todos | todos | Sin precio el producto no queda a la venta. La ayuda no da una lista de campos obligatorios: es lectura nuestra | criterio_nuestro | no_corresponde | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-35 | precio | formato_de_dato | numero | obligatoria | todos | cuando:se_importa | Va con punto para los decimales, sin coma y sin el signo de pesos | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-36 | precio_oferta | a_mano | Menor que el precio | recomendada | todos | todos | El precio promocional tiene que ser más bajo que el precio | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| TN-37 | precio_oferta | a_mano | Pedir la aprobación de Google sin descuentos activos | obligatoria | todos | cuando:va_a_google | A Google viaja solo el precio original. Con una promoción o un descuento por transferencia, puede rechazar el producto | oficial | confirmada_en_la_fuente | [productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta) | 24-dic-2026 | |
| TN-38 | stock | formato_de_dato | entero | obligatoria | todos | cuando:se_importa | Los decimales se cortan y los negativos quedan en 0 | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-39 | stock | a_mano | Vacío solo si querés stock infinito | obligatoria | todos | cuando:se_importa | En un producto nuevo, la celda vacía se carga como stock infinito | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-40 | paquete_peso | completar | si | recomendada | todos | todos | El peso hace falta para calcular el costo de envío | oficial | confirmada_en_la_fuente | [subir un producto](https://ayuda.tiendanube.com/es_AR/122699-agregar-un-nuevo-producto/como-subir-un-producto-nuevo) | 24-dic-2026 | |
| TN-41 | paquete_peso | formato_de_dato | numero_kg | obligatoria | todos | cuando:se_importa | En kilos y sin la unidad: `0.35`. Si se escribe `350g`, se guarda 0.00 sin avisar | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-42 | paquete_medidas | completar | si | recomendada | todos | todos | Alto, ancho y profundidad hacen falta para calcular el costo de envío | oficial | confirmada_en_la_fuente | [subir un producto](https://ayuda.tiendanube.com/es_AR/122699-agregar-un-nuevo-producto/como-subir-un-producto-nuevo) | 24-dic-2026 | |
| TN-43 | paquete_medidas | formato_de_dato | entero_cm | obligatoria | todos | cuando:se_importa | En centímetros, sin decimales. Las columnas aparecen solo si la tienda tiene un envío integrado | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-44 | url_corta | formato_de_dato | sin_tildes_ni_espacios | obligatoria | todos | cuando:se_importa | Tampoco lleva ñ ni mayúsculas. Ejemplo inventado: `maceta-geometrica-pla` | oficial | confirmada_en_la_fuente | [errores comunes](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/errores-comunes-de-la-carga-masiva) | 24-dic-2026 | |
| TN-45 | url_corta | a_mano | No cambiarla en un producto que ya existe | obligatoria | todos | cuando:se_importa | El identificador de URL es la llave de la planilla: si cambia, se crea otro producto | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-46 | visibilidad | lista_de_valores | `Visible`, `No listado`, `Oculto` | obligatoria | todos | cuando:se_importa | Si también está la columna Mostrar en tienda, manda esta | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-47 | visibilidad | a_mano | Lo nuevo entra como `Oculto` | recomendada | todos | todos | Cargá oculto lo nuevo, revisalo y recién después publicalo | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| TN-48 | envio_sin_cargo | lista_de_valores | `SI`, `NO` | obligatoria | todos | cuando:se_importa | En mayúsculas y sin tilde | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-49 | producto_fisico | lista_de_valores | `SI`, `NO` | obligatoria | todos | cuando:se_importa | En mayúsculas y sin tilde. Un producto digital, como un archivo STL, lleva `NO` | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-50 | foto | foto_min_lado_corto_px | 1280 | recomendada | todos | todos | La ayuda recomienda 1280 en el lado corto, sea cuadrada o vertical | oficial | confirmada_en_la_fuente | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-51 | foto | foto_min_px | no_publicado | no_corresponde | todos | todos | La ayuda recomienda una medida, pero no publica un mínimo exigido | no_publicado | confirmada_en_la_fuente | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-52 | foto | foto_min_px | 1500x1500 | recomendada | todos | cuando:va_a_google | Una foto de esta medida sirve a la vez para Tiendanube y para Google | criterio_nuestro | no_corresponde | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-53 | foto | foto_proporcion | 1:1 | recomendada | todos | cuando:va_a_google | La foto cuadrada sirve a la vez para Tiendanube y para Google | criterio_nuestro | no_corresponde | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-54 | foto | a_mano | Todas las fotos con la misma proporción | recomendada | todos | todos | La tienda no adapta la proporción de las fotos: tienen que venir iguales | oficial | confirmada_en_la_fuente | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-55 | foto | foto_max_mb | 0.5 | recomendada | todos | todos | La ayuda recomienda entre 100 y 500 KB por foto | oficial | confirmada_en_la_fuente | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-56 | foto | foto_max_mb | 10 | obligatoria | todos | todos | Es el tope por API, el camino de los programas. El tope al subir a mano no está publicado | oficial | confirmada_en_la_fuente | [API de imágenes](https://tiendanube.github.io/api-documentation/resources/product-image) | 24-dic-2026 | |
| TN-57 | foto | foto_formatos | `webp`, `jpg`, `png`, `gif` | obligatoria | todos | todos | No acepta AVIF | oficial | confirmada_en_la_fuente | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-58 | foto | foto_formatos | `webp`, `jpg` | recomendada | todos | todos | De los formatos que acepta, la ayuda prefiere estos dos | oficial | confirmada_en_la_fuente | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-59 | foto | a_mano | Color sRGB | recomendada | todos | todos | La ayuda recomienda guardar la foto en ese modo de color | oficial | confirmada_en_la_fuente | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-60 | foto | max_cantidad | 250 | obligatoria | todos | todos | Hasta 250 por producto. El número sale de un mensaje de error de la API; para la carga a mano no se publica otro | oficial | confirmada_en_la_fuente | [API de imágenes](https://tiendanube.github.io/api-documentation/resources/product-image) | 24-dic-2026 | |
| TN-61 | foto | a_mano | no_publicado | no_corresponde | todos | todos | La ayuda no pone regla sobre el fondo, ni sobre texto o logos en la foto. Si va a Google, rige `google.md` | no_publicado | confirmada_en_la_fuente | [formato de foto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/cual-es-el-formato-ideal-de-la-fotografia-de-producto) | 24-dic-2026 | |
| TN-62 | foto | aviso_ia | no_publicado | no_corresponde | todos | todos | La tienda trae un editor de fotos con IA. No encontramos una regla que obligue a avisar. Si va a Google, rige `google.md` | no_publicado | confirmada_en_la_fuente | [editar fotos con IA](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/editar-imagenes-para-tus-productos-tiendanube-usando-inteligencia-artificial) | 24-dic-2026 | |
| TN-63 | texto_alternativo | completar | si | recomendada | todos | todos | Ayuda a Google a saber cuándo mostrar la foto. No está en la planilla: se carga en la tienda | oficial | confirmada_en_la_fuente | [API de imágenes](https://tiendanube.github.io/api-documentation/resources/product-image) | 24-dic-2026 | |
| TN-64 | texto_alternativo | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de texto alternativo | no_publicado | confirmada_en_la_fuente | [editar fotos con IA](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/editar-imagenes-para-tus-productos-tiendanube-usando-inteligencia-artificial) | 24-dic-2026 | |
| TN-65 | video | max_cantidad | 1 | obligatoria | todos | todos | Va un solo video por producto | oficial | confirmada_en_la_fuente | [video del producto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/como-agregar-un-video-en-el-detalle-de-mis-productos) | 24-dic-2026 | |
| TN-66 | video | a_mano | Archivo MP4 o MOV, o link de YouTube o Vimeo | obligatoria | todos | todos | Se puede subir el archivo o pegar un link público. Otra página de la ayuda, más vieja, nombra solo el link | oficial | confirmada_en_la_fuente | [subir un producto](https://ayuda.tiendanube.com/es_AR/122699-agregar-un-nuevo-producto/como-subir-un-producto-nuevo) | 24-dic-2026 | |
| TN-67 | video | a_mano | De 15 a 30 segundos, mejor vertical | recomendada | todos | todos | Conviene un video corto y vertical | oficial | confirmada_en_la_fuente | [video del producto](https://ayuda.tiendanube.com/es_AR/fotos-del-producto/como-agregar-un-video-en-el-detalle-de-mis-productos) | 24-dic-2026 | |
| TN-68 | video | a_mano | no_publicado | no_corresponde | todos | todos | La ayuda no publica un peso máximo para el archivo de video | no_publicado | confirmada_en_la_fuente | [subir un producto](https://ayuda.tiendanube.com/es_AR/122699-agregar-un-nuevo-producto/como-subir-un-producto-nuevo) | 24-dic-2026 | |
| TN-69 | planilla | a_mano | CSV separado por comas, en UTF-8 | obligatoria | todos | cuando:se_importa | No acepta archivos XLS ni XLSX | oficial | confirmada_en_la_fuente | [importar cambios](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-modificar-los-productos-de-forma-masiva) | 24-dic-2026 | |
| TN-70 | planilla | max_cantidad | 20000 | obligatoria | todos | cuando:se_importa | Son filas por archivo, y cada variante cuenta como una fila | oficial | confirmada_en_la_fuente | [errores comunes](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/errores-comunes-de-la-carga-masiva) | 24-dic-2026 | |
| TN-71 | planilla | a_mano | No borrar ninguna columna ni la primera fila | obligatoria | todos | cuando:se_importa | La planilla vuelve con las mismas columnas con que salió | oficial | confirmada_en_la_fuente | [errores comunes](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/errores-comunes-de-la-carga-masiva) | 24-dic-2026 | |
| TN-72 | planilla | a_mano | Marcar "Modificar productos ya existentes" al corregir | obligatoria | todos | cuando:se_importa | Si no se marca, los productos se duplican | oficial | confirmada_en_la_fuente | [importar cambios](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-modificar-los-productos-de-forma-masiva) | 24-dic-2026 | |
| TN-73 | planilla | a_mano | Vacío no cambia nada; un guion (`-`) borra | obligatoria | todos | cuando:se_importa | Vale al modificar un producto que ya existe. El guion borra el precio, o deja el stock infinito | oficial | confirmada_en_la_fuente | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-74 | planilla | a_mano | Las fotos se suben aparte | obligatoria | todos | cuando:se_importa | La planilla no carga fotos | oficial | confirmada_en_la_fuente | [qué se puede hacer con la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/que-se-puede-hacer-con-carga-masiva-de-productos-en-excel) | 24-dic-2026 | |
| TN-75 | planilla | a_mano | Probar con un producto antes de subir el resto | recomendada | todos | cuando:se_importa | La ayuda aconseja evitar tildes y ñ, porque Excel puede romperlas. Nosotros las dejamos, guardamos en UTF-8 y probamos primero. La dirección va siempre sin tildes | criterio_nuestro | no_corresponde | [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos) | 24-dic-2026 | |
| TN-76 | cuenta | a_mano | La planilla pide un plan pago | obligatoria | todos | cuando:se_importa | No funciona en el plan Inicial o gratis | oficial | confirmada_en_la_fuente | [qué se puede hacer con la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/que-se-puede-hacer-con-carga-masiva-de-productos-en-excel) | 24-dic-2026 | |
| TN-77 | cuenta | a_mano | Tener ya un producto cargado a mano | obligatoria | todos | cuando:se_importa | Hace falta antes de importar la primera planilla | oficial | confirmada_en_la_fuente | [importar cambios](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-modificar-los-productos-de-forma-masiva) | 24-dic-2026 | |
| TN-78 | cuenta | a_mano | Hasta 100000 productos por tienda | obligatoria | todos | todos | Es el tope de productos de una tienda | oficial | confirmada_en_la_fuente | [API de productos](https://tiendanube.github.io/api-documentation/resources/product) | 24-dic-2026 | |
| TN-79 | cuenta | a_mano | Página de devoluciones y datos de contacto al pie | obligatoria | todos | cuando:va_a_google | La tienda los necesita para conectarse con Google Shopping | oficial | confirmada_en_la_fuente | [vincular Google Shopping](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-vincular-tu-tiendanube-con-google-shopping) | 24-dic-2026 | |
| TN-80 | cuenta | a_mano | No violar marcas ni derechos de autor | obligatoria | todos | todos | Cada dueño responde por lo que vende. Puede haber advertencia, suspensión o baja de la cuenta | oficial | confirmada_en_la_fuente | [términos](https://www.tiendanube.com/terminos-de-uso) | 24-dic-2026 | |
| TN-81 | cuenta | a_mano | Sin réplicas ni productos de marca sin autorización | obligatoria | argentina | todos | Vale si cobrás con Pago Nube, el medio de cobro de Tiendanube. También alcanza a revender productos originales sin un canal autorizado | oficial | confirmada_en_la_fuente | [rubros sin Pago Nube](https://ayuda.tiendanube.com/es_AR/pago-nube-2/industrias-no-permitidas-para-operar-con-pago-nube) | 24-dic-2026 | |
| TN-82 | cuenta | a_mano | Sin productos "inspirados en" una marca que usen su nombre, su logo o sus fotos | obligatoria | argentina | todos | Vale si cobrás con Pago Nube | oficial | confirmada_en_la_fuente | [rubros sin Pago Nube](https://ayuda.tiendanube.com/es_AR/pago-nube-2/industrias-no-permitidas-para-operar-con-pago-nube) | 24-dic-2026 | |
| TN-83 | cuenta | a_mano | Sin armas, partes de armas ni réplicas de armas | obligatoria | argentina | todos | Vale si cobrás con Pago Nube | oficial | confirmada_en_la_fuente | [rubros sin Pago Nube](https://ayuda.tiendanube.com/es_AR/pago-nube-2/industrias-no-permitidas-para-operar-con-pago-nube) | 24-dic-2026 | |

**Pago Nube y la impresión 3D.** La lista de Pago Nube vale para cobrar con ese medio; no es una lista general de la tienda. Un llavero con el escudo de un club, una figura de una película o una pieza con el logo de una marca quedan afuera si no hay licencia. Eso último es lectura nuestra de las reglas TN-81 y TN-82.

## 3. Cómo ordena los resultados

**Dentro de tu tienda**
- El orden lo decidís vos, a mano o con la opción "Organizar" ([Lumi](https://ayuda.tiendanube.com/es_AR/consejos-de-uso/como-me-puede-ayudar-lumi-a-gestionar-mi-catalogo-de-productos)).
- El buscador de la tienda usa las etiquetas para encontrar el producto ([cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos)).
- Un producto "No listado" no sale en búsquedas, ni en el mapa del sitio que leen los buscadores, ni en los canales de venta ([API de productos](https://tiendanube.github.io/api-documentation/resources/product)).

**En Google**
- Un nombre que describe el producto ayuda en los buscadores ([nombre del producto](https://ayuda.tiendanube.com/es_AR/nombre-y-descripcion-del-producto/como-colocar-el-nombre-de-mis-productos)).
- Google toma el título y la descripción para buscadores. Si están vacíos, se usan el nombre y la descripción ([SEO del producto](https://ayuda.tiendanube.com/es_AR/160435-seo-del-producto/que-son-las-opciones-avanzadas-de-seo-de-mis-productos)).
- El texto alternativo le ayuda a saber cuándo mostrar una foto ([API de imágenes](https://tiendanube.github.io/api-documentation/resources/product-image)).
- Para sus respuestas con IA, Google pide buen contenido, una página que se pueda encontrar en el buscador y Merchant Center ([guía de IA de Google](https://developers.google.com/search/docs/fundamentals/ai-optimization-guide)).

**En ChatGPT**
- La conexión de Tiendanube con ChatGPT es para anuncios pagos, y no pasa tu catálogo sola ([ChatGPT Ads](https://ayuda.tiendanube.com/es_AR/chatgpt-ads/que-es-chatgpt-ads-y-como-funciona-con-tiendanube)).
- Para salir sin pagar, ChatGPT depende de lo que lee en la web y de otros proveedores de datos ([compras en ChatGPT](https://help.openai.com/en/articles/11128490-shopping-with-chatgpt-search)).

**Qué no se sabe**
- En qué orden muestra Google Shopping los productos. Lo que Google cuenta está en `google.md`.
- Si el diseño de tu tienda le pasa a Google los datos del producto en un formato que lee solo. No encontramos una página oficial que lo diga.

| Se mejora con texto y fotos | No se mejora con texto y fotos |
|---|---|
| Nombre, descripción, título y descripción para buscadores | Precio y costo de envío |
| Etiquetas y marca | Reseñas |
| Fotos y texto alternativo | Velocidad del diseño de la tienda |
| | Antigüedad de la dirección web |

Nada de esto asegura ventas ni un lugar en los resultados.

## 4. Cómo sacar y cargar los productos

La IA prepara los textos y la planilla. Vos entrás a tu cuenta y cargás. Nunca le pases tu contraseña.

| Camino | Sirve para | Qué necesitás |
|---|---|---|
| A mano | Pocos productos, y siempre para las fotos | Tu cuenta |
| Planilla | Muchos productos, o corregir los que ya están | Lo que piden TN-76 y TN-77, una computadora y permiso para exportar |
| Conector de IA | Que la IA cargue o corrija desde el chat | Claude, ChatGPT u otro programa compatible |
| Lumi, la IA de Tiendanube | Crear desde una foto, escribir los textos para buscadores y el texto alternativo | Está en todas las tiendas; lo que hace depende del plan |

### Sacar los productos
1. En la computadora, entrá a Productos > Lista de productos > Importar y exportar.
2. Exportá todo el catálogo, o solo lo que filtraste.
3. Marcá la casilla de las descripciones. Si no, el archivo sale sin ellas.
4. Guardá el CSV. Hacé una copia y no la toques: es tu respaldo.
5. Pasale el CSV a la IA. Las fotos no vienen en el archivo: mandalas aparte.

Fuente: [descargar la lista](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-descargar-la-lista-de-productos-de-mi-tiendanube). Si tu plan no trae la planilla, copiá y pegá en el chat el texto de cada producto.

### Cargar a mano
1. Abrí el producto en tu tienda, o creá uno nuevo.
2. Pegá cada campo. La publicación te los da uno por uno.
3. Subí las fotos en el orden indicado y escribí el texto alternativo de cada una.
4. Sumá el video, si tenés: el archivo o el link (TN-66).
5. Revisá todo antes de dejarlo visible.

### Cargar con la planilla
1. La IA completa el CSV que sacaste de tu tienda y no cambia la primera fila. Si no tenés ese archivo, no puede armar uno de memoria: los encabezados exactos no están publicados.
2. Primero probá con un archivo de un solo producto (TN-75).
3. Entrá a Productos > Lista de productos > Importar y exportar, y elegí el archivo nuevo.
4. Si corregís productos que ya están, marcá "Modificar productos ya existentes" (TN-72).
5. Si no querés tocar una columna, marcá "Ignorar esta columna". No la borres del archivo.
6. Importá. Una vez que empieza, no se puede cancelar ([qué se puede hacer con la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/que-se-puede-hacer-con-carga-masiva-de-productos-en-excel)).
7. Mirá el producto de prueba: tildes, precio, peso, stock y variantes. Si está bien, subí el resto.
8. Subí las fotos a mano. Para muchas, hay aplicaciones de otras empresas ([fotos en cantidad](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-cargar-fotos-de-productos-de-forma-masiva-en-mi-tiendanube)).

La planilla crea y modifica productos, pero no los borra. Fuente de los pasos: [importar cambios](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-modificar-los-productos-de-forma-masiva).

**Las columnas, como las nombra la ayuda.** Sirven para reconocerlas. El encabezado de tu archivo puede ser distinto, y cambia si tu tienda tiene más de un idioma: vale el de tu archivo. Fuente: [cómo completar la planilla](https://ayuda.tiendanube.com/es_AR/122710-importar-y-exportar-productos/como-completar-el-excel-de-carga-masiva-de-productos).

| Columna en la ayuda | Clave en la publicación |
|---|---|
| Identificador de URL | `url_corta` |
| Nombre | `titulo` |
| Categorías | `categoria` |
| Nombre y Valor de propiedad 1, 2 y 3 | `variantes` |
| Precio | `precio` |
| Precio promocional | `precio_oferta` |
| Peso | `paquete_peso` |
| Alto, Ancho, Profundidad | `paquete_medidas` |
| Stock | `stock` |
| SKU | `codigo_propio` |
| Código de barras | `codigo_de_barras` |
| Mostrar en tienda | `visibilidad`, con `SI` o `NO`. Manda la columna Visibilidad |
| Envío sin cargo | `envio_sin_cargo` |
| Descripción | `descripcion` |
| Tags | `etiquetas` |
| Título para SEO | `titulo_seo` |
| Descripción para SEO | `descripcion_seo` |
| Marca | `marca` |
| Producto físico | `producto_fisico` |
| MPN | `codigo_fabricante` |
| Sexo | `genero` |
| Rango de edad | `edad` |
| Costo | Ninguna. Es un dato tuyo: la IA no lo pide ni lo cambia |
| Visibilidad | `visibilidad` |

### Cargar con el conector de IA
Es opcional. Tiendanube tiene un conector oficial para que una IA cree y edite productos desde el chat ([conector de IA](https://ayuda.tiendanube.com/es_AR/conectores-de-ia/como-gestionar-mi-tiendanube-con-herramientas-de-ia-sin-entrar-al-administrador)).

1. Seguí la guía de Tiendanube para tu programa: [conectar a Claude](https://ayuda.tiendanube.com/es_AR/conectores-de-ia/como-conectar-mi-tiendanube-a-claude) u [otras herramientas de IA](https://ayuda.tiendanube.com/es_AR/conectores-de-ia/como-conectar-mi-tiendanube-con-herramientas-de-ia-compatibles-con-mcp).
2. Iniciás sesión en la página de Tiendanube. La IA no ve tu contraseña.
3. Pedile que primero te muestre qué va a cambiar.
4. Los cambios de productos van directo a la tienda, sin borrador. Pedile que cree lo nuevo oculto (TN-47).
5. Mirá cada pedido de confirmación antes de aceptar: en Claude, el conector también tiene acciones que borran.

El conector no genera imágenes ([conector de IA](https://ayuda.tiendanube.com/es_AR/conectores-de-ia/como-gestionar-mi-tiendanube-con-herramientas-de-ia-sin-entrar-al-administrador)). La guía para Claude se contradice ([conectar a Claude](https://ayuda.tiendanube.com/es_AR/conectores-de-ia/como-conectar-mi-tiendanube-a-claude)): en una parte dice que anda solo en la aplicación de escritorio y en otra, que también anda en la web con un plan Pro o Max.

### Cargar con Lumi
Lumi trabaja con hasta 20 productos por vez, y con hasta 50 variantes para precio y stock ([Lumi](https://ayuda.tiendanube.com/es_AR/consejos-de-uso/como-me-puede-ayudar-lumi-a-gestionar-mi-catalogo-de-productos)). Lo que escriba se compara con la ficha antes de publicarlo: no puede sumar datos que no estén ahí.

### Conectar con Google y con las redes
- **Google:** se conecta en Canales de venta > Google Shopping ([vincular Google Shopping](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-vincular-tu-tiendanube-con-google-shopping)). Antes, revisá TN-37 y TN-79.
- **Instagram y Facebook Shopping:** de los cuatro países de este archivo, la ayuda los da solo para México ([productos para canales de venta](https://ayuda.tiendanube.com/es_AR/123352-google-shopping/como-configurar-mis-productos-para-los-canales-de-venta)).

## 5. Orden de los campos en la pantalla

No vimos la pantalla de carga por dentro. Este orden es el de las columnas de la planilla en la ayuda, con las fotos y el video al final. Si tu pantalla muestra otro orden, seguí el de tu pantalla. Donde dice `sin_confirmar`, la IA usa como título del campo el nombre de la tabla de columnas del punto 4; para lo que no está en la planilla, Foto 1, Texto alternativo 1 y Video.

| orden | campo | en_la_pantalla | en_la_planilla | accion | sale_de |
|---|---|---|---|---|---|
| 1 | url_corta | sin_confirmar | sin_confirmar | pegar | lista |
| 2 | titulo | sin_confirmar | sin_confirmar | pegar | lista |
| 3 | categoria | sin_confirmar | sin_confirmar | elegir | lista |
| 4 | variantes | sin_confirmar | sin_confirmar | elegir | lista |
| 5 | precio | sin_confirmar | sin_confirmar | pegar | lista |
| 6 | precio_oferta | sin_confirmar | sin_confirmar | pegar | lista |
| 7 | paquete_peso | sin_confirmar | sin_confirmar | pegar | lista |
| 8 | paquete_medidas | sin_confirmar | sin_confirmar | pegar | lista |
| 9 | stock | sin_confirmar | sin_confirmar | pegar | lista |
| 10 | codigo_propio | sin_confirmar | sin_confirmar | pegar | lista |
| 11 | codigo_de_barras | sin_confirmar | sin_confirmar | pegar | lista |
| 12 | envio_sin_cargo | sin_confirmar | sin_confirmar | elegir | otro_envio_sin_cargo |
| 13 | descripcion | sin_confirmar | sin_confirmar | pegar | lista |
| 14 | etiquetas | sin_confirmar | sin_confirmar | pegar | lista |
| 15 | titulo_seo | sin_confirmar | sin_confirmar | pegar | lista |
| 16 | descripcion_seo | sin_confirmar | sin_confirmar | pegar | lista |
| 17 | marca | sin_confirmar | sin_confirmar | pegar | lista |
| 18 | producto_fisico | sin_confirmar | sin_confirmar | elegir | otro_producto_fisico |
| 19 | codigo_fabricante | sin_confirmar | sin_confirmar | pegar | lista |
| 20 | genero | sin_confirmar | sin_confirmar | elegir | lista |
| 21 | edad | sin_confirmar | sin_confirmar | elegir | lista |
| 22 | visibilidad | sin_confirmar | sin_confirmar | elegir | lista |
| 23 | foto_1 | sin_confirmar | no_tiene | subir | lista |
| 24 | texto_alternativo_1 | sin_confirmar | no_tiene | pegar | lista |
| 25 | foto_2 | sin_confirmar | no_tiene | subir | lista |
| 26 | texto_alternativo_2 | sin_confirmar | no_tiene | pegar | lista |
| 27 | video | sin_confirmar | no_tiene | subir | lista |

- **Dos claves son nuevas:** `envio_sin_cargo` y `producto_fisico`. Salen de datos que se agregan al final de la ficha, con `otro_` adelante. `envio_sin_cargo` lo decide la persona. `producto_fisico` es `NO` solo si se vende un archivo digital.
- **`url_corta` se genera sola** al cargar a mano. En la planilla es la llave del producto (TN-45).
- **`genero` y `edad` no se adivinan.** Si la ficha no dice para quién es el producto, se pregunta. Que se use `Adulto` o `Unisex` lo decide la persona.
- **El video puede ir de dos formas:** como archivo se sube; como link se pega (TN-66).
- **Peso y medidas:** usamos los del paquete cerrado, porque de ahí sale el envío. Es criterio nuestro.

## 6. Qué no pudimos comprobar

- **Los encabezados exactos de la planilla** y los nombres de los campos en la pantalla. Hace falta un archivo exportado de una tienda real.
- **Los largos máximos** de nombre, SKU, marca, MPN, etiquetas y texto alternativo. La ayuda tampoco publica los de categorías y dirección.
- **El peso máximo** de una foto subida a mano y el de un video.
- **Si el peso y las medidas** se piden con paquete o sin él.
- **Si se pueden sumar variantes** con la planilla a un producto que ya las tiene: dos páginas de la ayuda se contradicen (TN-33).
- **Si el conector de IA** puede cargar fotos desde un link, texto alternativo, textos para buscadores o MPN.
- **Si la tienda conserva la marca de IA** que va dentro de una foto. Google la pide: la regla está en `google.md`. Falta probarlo con una foto.
- **Si la conexión con Google** avisa que un producto no tiene código de barras, o que un texto está hecho con IA.
- **Si los términos completos** dicen algo sobre textos o fotos hechos con IA. En la página de resumen no encontramos una prohibición ([términos](https://www.tiendanube.com/terminos-de-uso)).
- **Si las reglas de Pago Nube** son iguales fuera de Argentina. Si vendés en otro país, preguntale a Tiendanube.
- **Cuánto cuestan** las aplicaciones que cargan muchas fotos, y qué tope tienen.
