# Publicación terminada

Es lo que la persona copia y pega, o importa, en una página. Se arma una por producto y página (si la página tiene canales y la persona usa más de uno, una por canal), solo con datos de `ficha_producto.md` y con los límites de `paginas/`.

Las claves (nombres de campo, de sección y valores de lista) son fijas: van sin tildes ni espacios y no se traducen. El título que va después del punto medio (`·`) y los textos sí van en el idioma de la persona.

## 1. Partes, siempre en este orden

1. `# publicacion P01 · (nombre) · (página)`
2. Tabla de cabecera (punto 2)
3. Un bloque por campo, en el orden de la pantalla de esa página (puntos 3 y 4)
4. Las secciones del final (punto 5)

Si está `FRENADA`, solo van el título, la cabecera y `## motivo_del_freno`.

Si se guardan como archivos, llevan estos nombres. La publicación, la ficha, la planilla para importar y la de control van en la misma carpeta:

| Archivo | Cómo se llama | Ejemplo |
|---|---|---|
| La publicación | Código, página y país. Si hay canal, se agrega al final | `P01_mercadolibre_argentina.md`, `P01_meta_whatsapp_mexico_whatsapp_business.md` |
| La ficha | Siempre igual. Es una sola, con los datos del negocio y todos los productos | `ficha.md` |
| La planilla para importar | Código, página y la palabra `importar`. Si lleva más de un producto, `productos` en lugar del código | `P01_shopify_importar.csv`, `P01_google_importar.tsv` |
| La copia de la planilla que trajo la persona | El nombre que traía, sin tocar | `productos_export.csv` |
| La planilla de control | Siempre igual | `planilla_de_control.csv` |

**Solo en los ejemplos de este repositorio** (`ejemplos/salidas/`), antes del título van dos comentarios que lee `tools/probar.sh`. En la publicación de una persona no van.

- `<!-- fotos: ../../productos/P01_maceta/fotos -->`: la carpeta donde están las fotos, contada desde la publicación. Es una sola. Si las fotos están en dos carpetas, se nombra la del producto, que tiene adentro a las dos: `../../productos/P06_organizadores`. En `archivo` va la ruta desde ahí, `fotos_vuelta_2/organizadores_02.jpg`, escrita igual en la publicación y en la ficha.
- `<!-- ficha: ficha.md -->`: cuál es su ficha. Hace falta solo si en la carpeta hay más de una ficha de ese producto.

## 2. Cabecera

Una tabla de dos columnas, `dato` y `valor`.

| Dato | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `producto` | Código de la ficha | sí | `P01` |
| `pagina` | Nombre del archivo de la página, sin `.md` | sí | `mercadolibre` |
| `canal` | Uno de los `canales` de esa página, el que usa la persona. Si no hay, `no_tiene` | sí | `no_tiene` |
| `pais` | El `pais_de_venta` de los datos del negocio | sí | `argentina` |
| `estado` | Uno de los tres de abajo | sí | `LISTA_PARA_PEGAR` |
| `forma_de_carga` | `pegar` o `importar` | sí | `pegar` |
| `textos_hechos_por` | `ia`, `persona` o `ia_y_persona` | sí | `ia` |
| `largo_contado_por` | `programa` o `ia` | sí | `programa` |
| `fecha_de_armado` | Día en que se armó, escrito como `5-ene-2027`. Es la fecha de hoy, no la de un ejemplo | sí | `(fecha de hoy)` |

| `estado` | Se le muestra así | Cuándo | Qué se entrega |
|---|---|---|---|
| `FRENADA` | FRENADA | Se cumple una regla de tipo `freno` | Ningún texto para pegar: solo la cabecera y `motivo_del_freno` |
| `FALTA_UN_DATO_TUYO` | FALTA UN DATO TUYO | No hay freno, pero un dato obligatorio de la ficha para esa página está en `FALTA`, quedó vacío un campo que la página exige, o la foto que hay no cumple una regla `obligatoria` de la página | Los campos que ya se pueden escribir, y las preguntas en `falta`. Si falta una foto, van todos los textos y su pedido de imagen ya escrito |
| `LISTA_PARA_PEGAR` | LISTA PARA PEGAR | No hay freno, no falta nada y no queda ningún `ERROR` | Todo. Los avisos van en `confirmar_antes_de_pegar` |

Si corresponden dos, vale el que está más arriba en la tabla.

## 3. Bloque de un campo

Empieza con `### (clave) · (nombre en la pantalla)`. Debajo, estas líneas:

| Línea | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `accion` | `pegar`, `elegir` o `subir` | sí | `pegar` |
| `largo` | Lo que mide y el límite, con el `id` de la regla y su nivel si no es `oficial`. Sin límite, solo lo que mide | si se pega un texto | 54 de 60 caracteres (ML-01, sin_confirmar) |
| `sale_de` | Datos de la ficha que se usaron, separados por coma | sí | `nombre, material` |
| `aviso_ia` | Lo que hay que marcar, según la regla `aviso_ia` | si hay una regla | usar la columna structured_title |
| `valor` | Qué elegir en la pantalla | si la acción es `elegir` | La categoría más específica |

- **Si la acción es `pegar`,** el texto va solo, en un bloque para copiar, sin nada más adentro.
- **Un campo que se repite** lleva un bloque por cada uno, con número: `vineta_1`, `vineta_2`, `foto_1`, `foto_2`.
- **Si falta el dato,** el bloque para copiar dice `FALTA` y la pregunta va en `falta`.
- **Si el largo lo contó una IA sin programa,** escribe un 10 % por debajo del límite y avisa: "El largo lo conté yo; conviene mirar el número que muestra tu pantalla."
- **Si la pantalla de la persona muestra otro límite,** se usa ese: `54 de 80 caracteres (pantalla de la persona)`.
- **Cada número, material y medida** de un texto está en la ficha, en una fila que no es `FALTA`. Solo se aceptan cambios de unidad exactos: 0.35 kg y 350 g, 12 cm y 120 mm.

**`caracteristicas` y `variantes` llevan una tabla** en lugar del bloque para copiar o de la línea `valor`:

- `caracteristicas`: columnas `caracteristica` (el nombre que muestra la pantalla), `valor` y `sale_de`.
- `variantes`: columnas `variante`, `opcion_1`, `opcion_2`, `opcion_3`, `codigo_propio`, `codigo_de_barras`, `precio`, `stock` y `fotos`. Al final, dos más: `titulo` y `codigo_fabricante`.

**Las dos últimas columnas de `variantes`** se llenan si la página carga cada variante por separado y pide ese dato en cada una, como Google (`GG-08` y `GG-73`). En Amazon México, `titulo`. Si no, llevan `no_aplica`. Una tabla sin esas dos columnas también vale.

- `titulo`: el título entero de esa variante, con el dato que cambia. Cumple las mismas reglas que el campo `titulo`.
- `codigo_fabricante`: el de esa variante. Sale de la columna `cambia` de la ficha.
- Con esas columnas llenas, los bloques `titulo`, `codigo_fabricante`, `color` y `foto_1` llevan lo de la primera variante. Si la planilla tiene además una fila para el producto entero, como la de WooCommerce, `titulo` y `codigo_fabricante` llevan lo de esa fila. La `descripcion` es una sola y sirve para todas: no habla de un solo color.

**En `fotos`** va el bloque de la foto de esa variante: `foto_1`, o varios separados por coma. Si todavía no está, se nombra igual el bloque que la pide. Si la página exige una foto por variante (`GG-38`), una variante sin la suya no va en la planilla: el control da `ERROR`.

**Un bloque de foto** cambia `largo` y `valor` por estas líneas:

| Línea | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `archivo` | Nombre del archivo, o `FALTA` si hay que sacarla | sí | maceta_01.jpg |
| `que_muestra` | Lo que tiene que verse, con la cantidad | sí | 1 maceta blanca con su plato |
| `origen` | `real`, `retocada_con_ia` o `hecha_con_ia`. `foto_1` nunca es `hecha_con_ia` | sí | `real` |
| `medida` | Ancho x alto, formato y peso. Lo que no se sabe, `sin_medir` | sí | 1500x1500, jpg, 0.4 MB |
| `pedido` | El texto para mejorarla o crearla, en un bloque para copiar, o `no_hace_falta` | sí | `no_hace_falta` |

- **Si hay un `pedido`,** la línea queda vacía y el texto va debajo, en su bloque para copiar.
- **Si hay que sacar la foto,** `archivo` dice `FALTA`, `que_muestra` dice qué se tiene que ver, `medida` es `sin_medir` y la foto se pide en `falta`.
- **Si la foto que hay no cumple una regla `obligatoria` de la página,** como el fondo blanco puro de Amazon (`AM-65`), falta una foto:
  - `archivo` dice `FALTA` y `medida`, `sin_medir`. La foto que hay queda en la ficha: puede servir en otras páginas.
  - Si se arregla con un pedido de `fotos/pedidos_de_imagen.md`, `origen` dice `retocada_con_ia` y el `pedido` va debajo, ya escrito. Si no, se pide una foto nueva.
  - En `falta` va el nombre del bloque y qué foto hay que adjuntar: `foto_1`: ¿Me mandás la foto con fondo blanco puro? Se hace con maceta_01.jpg y el pedido que está en `foto_1`.
  - Si es una foto secundaria que la página no exige, se saca y no falta nada.
  - Si la regla es `recomendada`, está `sin_confirmar` o todavía no rige, la foto va igual y es un aviso.

## 4. Lista de campos

Es la única lista de claves de `campo`: la usan las reglas, las páginas y las publicaciones. "Según la página" quiere decir que manda la regla `completar` de esa página.

| Campo | Qué va adentro | Obligatorio | Ejemplo | Sale de |
|---|---|---|---|---|
| **Textos** | | | | |
| `titulo` | Qué es y lo que lo distingue | sí | Maceta con plato, PLA, 12 cm | `nombre`, `material`, `medidas`, `fabricacion`, `forma`, `marca`, `modelo`, `colores` |
| `nombre_de_familia` | El título sin lo que cambia entre variantes, si la pantalla lo pide en su lugar | según la página | Maceta con plato, PLA | los mismos, sin `colores` |
| `titulo_seo` | Título para buscadores | según la página | Maceta con plato para interior | `nombre`, `para_que_sirve` |
| `descripcion_corta` | Resumen de una o dos frases | según la página | Maceta de PLA con plato incluido | `nombre`, `material`, `que_incluye` |
| `descripcion` | Qué es, medidas, material, qué incluye, usos, cuidados y entrega | sí | Ver el punto 6 | toda la ficha |
| `descripcion_seo` | Resumen para buscadores | según la página | Maceta de 12 cm con plato | `nombre`, `medidas` |
| `vineta_1`, `vineta_2`… | Un dato por viñeta | según la página | Material: PLA | toda la ficha |
| `destacados` | Lo que no entró en el título, en un solo campo | según la página | Con plato, terminación mate | `que_incluye`, `terminacion` |
| `terminos_ocultos` | Palabras de búsqueda que el comprador no ve | según la página | macetero portamaceta | `como_lo_llaman` |
| `etiquetas` | Palabras separadas por coma | según la página | maceta, interior | `nombre`, `como_lo_llaman` |
| **Datos** | | | | |
| `categoria` | La más específica que ofrezca la pantalla | según la página | Hogar > Macetas | `nombre`, `categoria` |
| `condicion` | Nuevo, usado o reacondicionado | según la página | Nuevo | `condicion` |
| `marca` | La marca, o lo que esa página pide si no hay | según la página | Taller Ejemplo | `marca` |
| `modelo` | El modelo | según la página | Prisma | `modelo` |
| `codigo_de_barras` | El de la ficha, con la acción `pegar`. Si no hay, `no_tiene`, con la acción `elegir`. Nunca uno inventado | según la página | `no_tiene` | `codigo_de_barras` |
| `motivo_sin_codigo` | Lo que se marca si no hay código | según la página | Artesanal | `codigo_de_barras`, `fabricado_o_reventa` |
| `codigo_fabricante` | MPN | según la página | MAC-PRISMA | `codigo_fabricante` |
| `codigo_propio` | SKU | según la página | MAC-PRISMA | `codigo_propio` |
| `caracteristicas` | Tabla con los atributos que muestra la pantalla de la persona. No se inventan atributos | según la página | Material: PLA | toda la ficha |
| `color`, `material`, `medidas`, `peso` | Cuando la página los pide en un campo propio | según la página | PLA | `colores`, `material`, `medidas`, `peso` |
| `genero`, `edad` | Para quién es, con los valores de esa página | según la página | Unisex | `para_quien`, `edad` |
| `pais_de_origen` | Dónde se fabricó | según la página | Argentina | `pais_de_origen` |
| `variantes` | Tabla con una fila por variante | si hay variantes | Color: Blanco | tabla `variantes` |
| **Venta** | | | | |
| `precio` | El que decidió la persona, escrito como pide la página | según la página | 15000.00 ARS | `precio` |
| `precio_oferta` | El de oferta | según la página | 13500 ARS | `precio_oferta` |
| `stock` | Unidades | según la página | 8 | `stock` |
| `disponibilidad` | En stock o a pedido, con los valores de esa página | según la página | in stock | `disponibilidad` |
| `dias_de_despacho` | Días hasta el despacho | según la página | 3 | `dias_de_despacho` |
| `garantia` | La que da la persona, nunca menos que la de la ley de su país (`temas/garantia.md`) | según la página | 6 meses por fallas | `garantia` |
| `paquete_peso`, `paquete_medidas` | Peso y medidas del paquete cerrado, en la unidad de la página | según la página | 0.35 | `paquete_peso`, `paquete_medidas` |
| `ubicacion` | Ciudad o barrio | según la página | Rosario | `ubicacion` |
| `link_producto` | Dirección del producto en la tienda propia | según la página | https://example.com/maceta | `link_producto` |
| `url_corta` | Final de la dirección, sin tildes ni espacios | según la página | maceta-con-plato-pla | `nombre`, `material` |
| `visibilidad` | Borrador u oculto cuando la página lo permite | según la página | draft | no sale de la ficha |
| **Fotos y video** | | | | |
| `foto_1`, `foto_2`… | `foto_1` es la principal, y es una foto real del producto | sí, `foto_1` | maceta_01.jpg | tabla `fotos` |
| `texto_alternativo_1`… | Qué se ve en la foto con ese número | según la página | Maceta blanca con su plato | `que_muestra` |
| `video` | Un video del producto | según la página | maceta.mp4 | tabla `fotos` |

**Estas claves se usan solo en las reglas,** para hablar de varios campos a la vez:

| Clave | Quiere decir |
|---|---|
| `todos_los_textos` | Todos los campos del grupo Textos |
| `vineta`, `texto_alternativo` | Cada una de las viñetas, cada uno de los textos alternativos |
| `foto` | Todas las fotos, con la principal |
| `foto_secundaria` | Todas menos `foto_1` |
| `planilla` | El archivo que se importa: filas, formato, columnas |
| `cuenta` | Topes o requisitos de la cuenta, no del producto |

Las reglas de tipo `freno` usan en `campo` un dato de la ficha, no uno de esta lista. Las de tipo `a_mano` que están en `temas/` pueden usar cualquiera de los dos.

**Si una página pide un campo que no está,** su archivo le pone una clave nueva: minúsculas, sin tildes ni ñ, con guion bajo. La anota en su punto 5, "Orden de los campos en la pantalla", y ahí mismo dice de qué dato de la ficha sale. Si otra página ya tiene una clave para lo mismo, se usa esa.

## 5. Secciones del final

| Sección | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `## falta` | Una línea por dato: la clave de la ficha y la pregunta. Si la foto que hay no cumple, el nombre de su bloque, como `foto_1`. Si no falta nada, `nada`. No se listan los `sin_preguntar` | sí, salvo `FRENADA` | `medidas_detalle`: ¿Los 12 cm incluyen el plato? |
| `## confirmar_antes_de_pegar` | Una línea por aviso: el `id` de la regla, el campo y qué mirar. Si no hay, `nada` | sí, salvo `FRENADA` | `ML-01`, `titulo`: confirmar si la pantalla acepta 60 |
| `## motivo_del_freno` | El `id` de la regla, el dato de la ficha, el motivo y qué lo destraba | solo si está `FRENADA` | `LI-01`, `licencia`: es NC. Se destraba con el permiso escrito del autor |
| `## para_importar` | Nombre de la planilla completada, nombre de la copia de la original, y cuántas filas se tocaron. Los encabezados no se cambian. En Shopify se pueden sacar columnas que no se tocan | solo si `forma_de_carga` es `importar` | P01_woocommerce_importar.csv; productos_export.csv; 4 filas |

## 6. Ejemplo completo

> EJEMPLO INVENTADO: sale de la ficha P01 de `ficha_producto.md`.

````
# publicacion P01 · Maceta con plato · Mercado Libre Argentina

| dato | valor |
|---|---|
| producto | P01 |
| pagina | mercadolibre |
| canal | no_tiene |
| pais | argentina |
| estado | FALTA_UN_DATO_TUYO |
| forma_de_carga | pegar |
| textos_hechos_por | ia |
| largo_contado_por | programa |
| fecha_de_armado | (fecha de hoy) |

### titulo · Título
- accion: pegar
- largo: 51 de 60 caracteres (ML-01, sin_confirmar)
- sale_de: nombre, fabricacion, material, medidas, forma

```
Maceta con plato geométrica impresa en 3D PLA 12 cm
```

### nombre_de_familia · Nombre de familia (si la pantalla lo pide en lugar del título)
- accion: pegar
- largo: 45 de 60 caracteres (ML-13, sin_confirmar)
- sale_de: nombre, fabricacion, material, forma

```
Maceta con plato geométrica impresa en 3D PLA
```

### categoria · Categoría
- accion: elegir
- sale_de: nombre
- valor: La más específica que ofrezca la pantalla para una maceta

### foto_1 · Foto principal
- accion: subir
- sale_de: foto_1
- archivo: maceta_01.jpg
- que_muestra: 1 maceta blanca con su plato, de frente
- origen: real
- medida: 1500x1500, jpg, 0.4 MB
- pedido: no_hace_falta

### foto_2 · Foto 2
- accion: subir
- sale_de: variantes
- archivo: FALTA
- que_muestra: 1 maceta negra con su plato, de frente
- origen: real
- medida: sin_medir
- pedido: no_hace_falta

### foto_3 · Foto 3
- accion: subir
- sale_de: variantes
- archivo: FALTA
- que_muestra: 1 maceta terracota con su plato, de frente
- origen: real
- medida: sin_medir
- pedido: no_hace_falta

### caracteristicas · Características
- accion: elegir
- sale_de: marca, modelo, material

| caracteristica | valor | sale_de |
|---|---|---|
| Marca | Taller Ejemplo | marca |
| Modelo | Prisma | modelo |
| Material | PLA | material |

### codigo_de_barras · Código universal
- accion: elegir
- sale_de: codigo_de_barras
- valor: no_tiene

### variantes · Variantes
- accion: elegir
- sale_de: variantes

| variante | opcion_1 | opcion_2 | opcion_3 | codigo_propio | codigo_de_barras | precio | stock | fotos | titulo | codigo_fabricante |
|---|---|---|---|---|---|---|---|---|---|---|
| v1 | Color: Blanco | no_aplica | no_aplica | MAC-PRISMA-BLA | no_tiene | 15000 ARS | a_pedido | foto_1 | no_aplica | no_aplica |
| v2 | Color: Negro | no_aplica | no_aplica | MAC-PRISMA-NEG | no_tiene | 15000 ARS | a_pedido | foto_2 | no_aplica | no_aplica |
| v3 | Color: Terracota | no_aplica | no_aplica | MAC-PRISMA-TER | no_tiene | 15000 ARS | a_pedido | foto_3 | no_aplica | no_aplica |

### precio · Precio
- accion: pegar
- largo: 5 caracteres
- sale_de: precio

```
15000
```

### descripcion · Descripción
- accion: pegar
- largo: 397 caracteres
- sale_de: nombre, fabricacion, material, forma, para_que_sirve, medidas, que_incluye, no_incluye, terminacion, colores, cuidados, para_que_no_sirve, dias_de_despacho, garantia

```
Maceta geométrica con plato, impresa en 3D en PLA, para plantas chicas de interior.

Medidas: 12 cm de alto, 12 cm de ancho y 12 cm de profundidad.
Incluye: 1 maceta y 1 plato. La planta no viene.
Terminación: mate.
Colores: blanco, negro y terracota.
Cuidados: limpiar con un paño húmedo. No dejar al sol fuerte.
Entrega: se fabrica a pedido y se despacha en 3 días.
Garantía: 6 meses por fallas.
```

## falta
- medidas_detalle: ¿Los 12 cm incluyen el plato? ¿Lo mediste o es un cálculo?
- fotos: ¿Me mandás una foto de la maceta negra y otra de la terracota, cada una sola y con su plato?

## confirmar_antes_de_pegar
- ML-01, titulo: confirmar si la pantalla acepta 60 caracteres. Si muestra otro número, vale ese.
- ML-13, nombre_de_familia: lo mismo que el título.
- ML-09, titulo: la página aconseja que lleve la marca. Con la marca queda así, en 52 caracteres: Maceta con plato geométrica Taller Ejemplo PLA 12 cm
- ML-67, foto: la foto de los tres colores juntos (foto_2 de la ficha) no va en esta página. Cada color lleva la suya.
````

Con la respuesta, la fila `medidas_detalle` deja de ser `FALTA`. Con eso y las dos fotos, la publicación pasa a `LISTA_PARA_PEGAR`.

## 7. Cómo se le muestra a la persona

Las claves de este formato son para el control y para guardar. Quien vende no las necesita. En el chat, cada publicación se muestra así:

1. **Arriba:** producto, página y estado, escrito como dice el punto 2 ("LISTA PARA PEGAR").
2. **Un campo por vez,** en el orden de su pantalla: el nombre que tiene ahí, el largo con su límite, y el texto solo, en un bloque para copiar. Si hay que elegir de una lista, qué elegir. Si el límite no es de nivel `oficial`, al lado va la frase de su nivel (punto 5 de `formato_de_reglas.md`), como en el ejemplo de abajo.
3. **Las fotos:** qué archivo va en cada lugar. Si falta una, qué se tiene que ver y su pedido de imagen.
4. **Al final:** "Falta", con las preguntas, y "Confirmar antes de pegar", con los avisos y sus links. Todo con palabras comunes.

No se muestran `accion`, `sale_de`, `largo_contado_por`, `no_aplica` ni los `id` de las reglas. Si pregunta de dónde sale un límite, se le da el link. Si el largo lo contó una IA, la clave no se muestra, pero el aviso va siempre: "El largo lo conté yo; conviene mirar el número que muestra tu pantalla."

> EJEMPLO INVENTADO, con el principio de la publicación del punto 6. Es de Argentina, por eso va con "vos". En México va con "tú": "elige", "sube".

````
**Maceta con plato · Mercado Libre Argentina · FALTA UN DATO TUYO**

**Título** (51 de 60 caracteres; el 60 no lo pudimos confirmar)
```
Maceta con plato geométrica impresa en 3D PLA 12 cm
```

**Categoría:** elegí la más específica que te ofrezca para una maceta.

**Foto principal:** subí maceta_01.jpg.
````

**La versión completa,** con todas las claves, se arma para el programa `controlar.py`, si podés correrlo, y para el texto de `control_chat_nuevo.md`. También si la persona la pide o si la guardás como archivo.
