# Formato de una regla

Una regla es algo que una página de venta pide, recomienda o prohíbe: "el título admite hasta 70 caracteres". Este archivo dice cómo se escribe, para que la entiendan igual una persona, una IA y el control automático.

- **Cada regla vive en un solo lugar:** el archivo de su página (`paginas/`) o de su tema (`temas/`). En los demás archivos se la nombra por su `id`; no se copia.
- **El control automático no tiene números propios:** lee estas tablas. Lo que no está en una tabla no se controla.
- **Las claves son fijas.** Los nombres de columna, de campo y los valores de lista cerrada van sin tildes ni espacios, y no se traducen aunque el archivo esté en otro idioma. Lo que se traduce es el texto libre: la columna `regla`, las explicaciones y los títulos.
- **Las filas de ejemplo de este archivo muestran la forma.** La regla que vale es la del archivo de su página.

## 1. Las 13 columnas

Una regla es una fila. La tabla lleva siempre estas columnas, con estos nombres y en este orden. El control la reconoce por ese encabezado.

```
| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
```

| Columna | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `id` | Prefijo del archivo (punto 2), guion y un número de dos cifras o más. No se repite, y el de una regla borrada no se vuelve a usar | sí | `TN-07` |
| `campo` | A qué parte de la publicación se aplica. Sale de la lista de campos de `publicacion.md`. Un `freno` lleva un dato de la ficha; una `a_mano` de `temas/` puede llevar cualquiera de los dos | sí | `titulo_seo` |
| `tipo` | Qué se mide. Sale de la lista cerrada del punto 3 | sí | `max_caracteres` |
| `valor` | El número o la lista exactos, escritos como pide su `tipo` (punto 3) | sí | `70` |
| `exigencia` | `obligatoria` (la página lo exige), `recomendada` (lo aconseja) o `no_corresponde` (solo si el nivel es `no_publicado`) | sí | `obligatoria` |
| `pais` | `todos`, o uno o más separados por coma: `argentina`, `mexico`, `chile`, `colombia`, `peru`, `uruguay`. `todos` son los países que nombra el punto 1 del archivo de la página | sí | `argentina, uruguay` |
| `alcance` | A qué productos o situaciones se aplica (punto 4) | sí | `todos` |
| `regla` | La regla en una frase corta y con palabras propias, sin copiar párrafos. Si otra página oficial dice otro número, se anota aquí | sí | El título para buscadores admite hasta 70 caracteres |
| `nivel` | Quién lo dice (punto 5) | sí | `oficial` |
| `rotulo` | Si se pudo comprobar (punto 5) | sí | `confirmada_en_la_fuente` |
| `fuente` | Un solo link, puesto sobre el nombre de la página que muestra el dato. Si no existe, `no_hay` | sí | `[SEO del producto](https://…)` |
| `leido` | Día en que se leyó la fuente. En `criterio_nuestro`, día en que se decidió | sí | `24-dic-2026` |
| `rige_desde` | Solo para un cambio anunciado que todavía no empezó. Si la regla ya rige, queda vacía. Es la única columna que puede quedar vacía | no | `31-ene-2027` |

**Fechas:** siempre día-mes-año, con el mes en tres letras: `ene`, `feb`, `mar`, `abr`, `may`, `jun`, `jul`, `ago`, `sep`, `oct`, `nov`, `dic`. Tampoco se traducen.

## 2. Prefijos

| Archivo | Prefijo | Archivo | Prefijo |
|---|---|---|---|
| `paginas/mercadolibre.md` | `ML` | `paginas/facebook_marketplace.md` | `FM` |
| `paginas/tiendanube.md` | `TN` | `paginas/amazon_mexico.md` | `AM` |
| `paginas/shopify.md` | `SH` | `temas/licencias_3d.md` | `LI` |
| `paginas/woocommerce.md` | `WC` | `temas/juguetes.md` | `JU` |
| `paginas/google.md` | `GG` | `temas/marcas_y_personajes.md` | `MP` |
| `paginas/meta_whatsapp.md` | `MW` | `temas/usos_con_riesgo.md` | `UR` |

## 3. Lista cerrada de tipos y cómo se escribe el valor

**Números:** solo cifras, sin punto de miles y con punto para los decimales (`50000`, `0.5`). La unidad ya la dice el tipo. Un máximo incluye su número: `70` acepta 70. Si la página dice "menos de", se pone `<` adelante: `<200` acepta 199.

**Listas:** cada elemento entre acentos graves, separados por coma.

| Tipo | Qué controla | Cómo se escribe el valor | Ejemplo |
|---|---|---|---|
| `completar` | El campo no puede quedar vacío | `si` | `si` |
| `max_caracteres`, `min_caracteres` | Largo, con espacios. Una letra con tilde cuenta 1 | número | `70` |
| `max_palabras`, `min_palabras` | Cantidad de palabras | número | `15` |
| `max_bytes`, `min_bytes` | Largo en bytes (UTF-8): una letra con tilde o una ñ cuentan 2 | número | `<200` |
| `max_caracteres_total` | Suma de todas las partes de un campo que se repite, como las viñetas | número | `1000` |
| `max_cantidad`, `min_cantidad` | Cuántas fotos, viñetas, variantes o etiquetas. En fotos cuenta también la principal | número | `11` |
| `texto_prohibido` | Palabras o símbolos que no pueden aparecer | lista; admite los grupos de abajo | `` `oferta`, `!`, `clase:link` `` |
| `palabra_con_prueba` | Palabras que solo se usan si la ficha tiene el respaldo | lista, la palabra `pide` y el dato de la ficha | `` `apto para alimentos` pide papel_otros `` |
| `lista_de_valores` | Solo se acepta uno de la lista, tal cual | lista | `` `new`, `refurbished`, `used` `` |
| `formato_de_dato` | Cómo se escribe un número o un código | uno de estos: `numero`, `entero`, `numero_kg`, `entero_g`, `numero_cm`, `entero_cm`, `numero_y_moneda`, `sin_tildes_ni_espacios`, o `digitos:` y los largos que se aceptan | `digitos:8,12,13,14` |
| `foto_min_px`, `foto_max_px` | Ancho y alto de la foto | ancho, la letra x y alto, sin espacios | `500x500` |
| `foto_min_lado_largo_px`, `foto_max_lado_largo_px`, `foto_min_lado_corto_px` | Un solo lado de la foto | número | `1000` |
| `foto_max_megapixeles`, `foto_max_mb` | Tamaño total y peso. 1 MB se cuenta como 1000000 de bytes | número | `<8` |
| `foto_formatos` | Tipos de archivo aceptados. `jpg` incluye `jpeg` | lista, en minúsculas | `` `jpg`, `png` `` |
| `foto_proporcion` | Forma de la foto | ancho y alto con dos puntos | `1:1` |
| `aviso_ia` | Cómo se avisa que algo está hecho con IA | dónde (`archivo:`, `campo:` o `pantalla:`) y qué | `archivo:DigitalSourceType=TrainedAlgorithmicMedia` |
| `freno` | Frena la publicación entera. Aquí `campo` es un dato de `ficha_producto.md` | `falta`, o `contiene` y una lista. Puede terminar en `salvo` y el dato que lo destraba | `` contiene `NC` salvo permiso_del_autor `` |
| `a_mano` | Lo que el programa no puede medir: fondo, encuadre, video, topes de la cuenta | frase corta, con el número exacto si lo hay | El producto ocupa de 75 % a 90 % |

- **Un rango son dos filas:** una con el mínimo y otra con el máximo. "Hasta 70, ideal 60" también: `70` obligatoria y `60` recomendada.
- **Grupos para `texto_prohibido`:** `clase:link`, `clase:telefono`, `clase:mail`, `clase:html`, `clase:emoji`, `clase:mayusculas` (todo el texto en mayúsculas) y `clase:repetida_3` (la misma palabra 3 veces o más).
- **En `completar`,** el valor `no_tiene` cuenta como completo; `FALTA` y `no_aplica`, no.
- **Las palabras se buscan enteras,** sin distinguir mayúsculas ni tildes.
- **La barra vertical** se escribe `\|`, porque sola rompe la tabla.
- **`freno` con `falta`** se cumple si el dato está en `FALTA` o su valor es `no`. Con `salvo`, se destraba si ese otro dato empieza con `si:`.
- **`a_mano` con un dato de la ficha en `campo`,** como `licencia`, se acepta solo en `temas/`. Se muestra si ese dato está completo y no es `propia` ni `ninguno`.
- **Una foto por variante** se escribe siempre igual, como `GG-38`: tipo `a_mano`, `foto_1` o `foto` en `campo`, `cuando:tiene_variantes` en `alcance` y las palabras "por variante" en `valor`. Así el programa la reconoce y mira que cada fila de `variantes` nombre una foto que ya está. Si falta, el resultado sale del punto 6.
- **El link de cada foto** también se escribe siempre igual, como `GG-27`: tipo `a_mano`, `foto`, `foto_1` o `foto_secundaria` en `campo`, `cuando:se_importa` en `alcance` y las palabras "link de la foto" en `valor`. Así el programa mira que cada foto usada tenga su link en la tabla `fotos` de la ficha y en la planilla que nombra `para_importar`. Se escribe así solo si la página no deja subir la foto de otra forma. Si se puede importar el texto y subir las fotos a mano, como en Shopify (`SH-55`), va con otras palabras.
- **Las reglas de texto y de largo de `titulo`, y las de largo de `codigo_fabricante`,** valen también para esas columnas de la tabla `variantes`.
- **Si ningún tipo sirve,** la regla va como `a_mano`. No se inventan tipos.

## 4. Alcance

| Se escribe | Quiere decir | Quién lo comprueba |
|---|---|---|
| `todos` | Vale para cualquier producto | Programa |
| `segun_la_categoria` | El número cambia con la categoría; el valor es el que se vio en la fuente | La persona, en su pantalla |
| `categoria:` y los nombres | Solo esas categorías, separadas por punto y coma y escritas como en la página: `categoria: Tecnología; Belleza` | Programa, si la ficha o la publicación escriben la categoría igual que la regla. Si no, la persona |
| `cuando:` y una condición | Solo si se cumple una condición de la lista de abajo: `cuando:tiene_variantes` | Programa |

**`categoria: Hecho a Mano` es la excepción:** nombra un programa de Amazon México, no una categoría. Cuenta según lo que diga `otro_hecho_a_mano` en la ficha (punto 6 de este archivo).

Si tienen que cumplirse dos cosas a la vez, se unen con ` + `: `cuando:tiene_variantes + cuando:va_a_google`. Si alcanza con una de las dos, son dos filas.

| Condición | Se cumple cuando |
|---|---|
| `tiene_variantes` | en la ficha, `tiene_variantes` es `si` |
| `con_codigo_de_barras`, `sin_codigo_de_barras` | `codigo_de_barras` trae cifras, o es `no_tiene` |
| `lo_fabrico`, `lo_revendo` | es el valor de `fabricado_o_reventa` |
| `para_jugar` | `para_jugar` es `si` |
| `para_jugar_menor_de_14` | además, la `edad` empieza antes de los 14 años |
| `a_pedido` | `disponibilidad` es `a_pedido` |
| `va_a_google` | `paginas`, en los datos del negocio, incluye `google` |
| `foto_hecha_con_ia`, `foto_retocada_con_ia` | es el valor de `origen` de esa foto, sin la palabra `foto_` |
| `persona_creada_con_ia` | `persona_en_la_foto` de esa foto es `creada_con_ia` |
| `texto_hecho_con_ia` | en la publicación, `textos_hechos_por` es `ia` o `ia_y_persona` |
| `se_pega`, `se_importa` | en la publicación, `forma_de_carga` es `pegar` o `importar` |
| `canal_` y el nombre | es el valor de `canal` de la publicación: `cuando:canal_whatsapp_business` |

**No hay una condición para "el diseño es de otro".** Una regla `a_mano` que depende de eso lleva `licencia` en `campo`: si el diseño es de la persona, `licencia` es `propia` y la regla no se muestra. Si tiene que ir en otro campo, se muestra siempre, y por eso su `valor` empieza diciendo para qué licencia es: "Con CC BY, nombra al autor".

## 5. Nivel y rótulo

Son dos preguntas distintas. El **nivel** dice quién lo afirma; el **rótulo**, si se pudo abrir y comprobar.

| `nivel` | Qué significa | Qué le dice la IA a la persona |
|---|---|---|
| `oficial` | Lo dice la propia página y se leyó ahí | Lo usa, y da el link si se lo piden |
| `de_terceros` | Lo dice otro sitio, no la página | "Esto lo dice (quién), no la página." |
| `sin_confirmar` | Parece ser regla de la página, pero no se pudo leer ahí o no quedó claro qué dice | "Este dato no lo pudimos confirmar en la página oficial. Si tu pantalla muestra otro, vale el de tu pantalla." |
| `criterio_nuestro` | No es regla de la página: es un consejo de este repositorio | En `paginas/`: "La página no lo pide; lo recomendamos nosotros." En `temas/`: "Es criterio nuestro para todas las páginas; puede que la tuya también lo pida." |
| `no_publicado` | Se buscó y la página no publica el dato. En `valor` va `no_publicado` | "La página no publica un máximo. Lo dejé corto a propósito." |

| `rotulo` | Cuándo se usa |
|---|---|
| `confirmada_en_la_fuente` | Se abrió el link de la fila y dice eso |
| `sin_confirmar` | No se abrió, o salió del resumen de un buscador. Una IA puede volver a intentarlo |
| `la_abre_una_persona` | La tiene que abrir una persona: la página no deja que la lea una IA, o su texto se puede entender de dos formas. De aquí sale la lista para abrir a mano |
| `no_corresponde` | Solo para `criterio_nuestro`, que no tiene fuente que comprobar |

**Combinaciones que se aceptan.** Cualquier otra es un error de carga.

| `nivel` | `rotulo` | `exigencia` | `fuente` |
|---|---|---|---|
| `oficial` | `confirmada_en_la_fuente`. Pasa a `la_abre_una_persona` cuando toca releerla y la IA no puede; conserva su fecha vieja | `obligatoria` o `recomendada` | link |
| `de_terceros` | `confirmada_en_la_fuente` (se abrió ese otro sitio) o `sin_confirmar` | `obligatoria` o `recomendada` | link al otro sitio |
| `sin_confirmar` | `sin_confirmar` o `la_abre_una_persona` | `obligatoria` o `recomendada` | link |
| `criterio_nuestro` | `no_corresponde` | `recomendada`. Solo con el tipo `completar` puede ser `obligatoria` | `no_hay`, o el link de donde se tomó la idea |
| `no_publicado` | cualquiera de los tres primeros | `no_corresponde` | link de la página donde se buscó, o `no_hay` |

- **Si dos páginas oficiales chocan,** va una sola fila con el valor más estricto y su link; el otro número se cuenta en `regla`.
- **Si la lectura tiene más de 60 días,** la IA avisa la fecha.
- **Si un `freno` de `criterio_nuestro` está en un tema con una tabla por página,** como `marcas_y_personajes.md`, en lugar de la frase fija se dice lo que esa tabla cuenta de la página elegida.

## 6. Qué pasa si una publicación no cumple

Se aplica la primera línea que corresponda.

| Caso | Resultado |
|---|---|
| Se cumple un `freno`, de cualquier nivel | Estado `FRENADA` |
| `completar` + `obligatoria`, de cualquier nivel, y el campo está vacío. También si falta el link de una foto y una regla `obligatoria` lo pide (punto 3), o si la foto que hay no cumple una regla `obligatoria` de la página, como el fondo: eso lo mira la IA, no el programa | Estado `FALTA_UN_DATO_TUYO` |
| `palabra_con_prueba` sin el respaldo en la ficha | `ERROR`: se saca la palabra |
| `no_publicado` | Nada: no hay límite que romper |
| `oficial` + `obligatoria`, con `rige_desde` en el futuro | `AVISO` hasta ese día; `ERROR` desde ese día |
| `oficial` + `obligatoria`, y el alcance no es `segun_la_categoria` | `ERROR`: no se entrega hasta corregir |
| Todo lo demás | `AVISO`: se corrige igual, o se muestra en "Confirmar antes de pegar" |

**Con `categoria:`, primero se mira si la categoría está clara.** Lo está si `categoria`, en la ficha o en la publicación, trae ese mismo nombre, solo o como tramo: `Hogar > Macetas` es `Hogar`. Ahí se aplica la tabla. Si no se sabe, es `AVISO`. `Ropa` y `Calzado` cuentan solo si la ficha dice que el producto lo es, en `categoria`, `nombre` o `para_que_sirve`: "Remera lisa" sí, "Organizador de zapatos" no. Si no lo dice, la regla no se muestra. `Hecho a Mano` sale de `otro_hecho_a_mano`: con `si` se aplica la tabla; con `no`, o en reventa, la regla no cuenta; sin respuesta, es `AVISO`.

**Con `rige_desde` en el futuro, tres tipos se aplican igual desde hoy:** un `freno` frena, un `completar` obligatorio pide el dato y una `palabra_con_prueba` es `ERROR`. El mensaje avisa que la regla todavía no rige y qué día empieza. Los demás son `AVISO` hasta ese día, menos `a_mano`, que se muestra como siempre.

Si la pantalla de la persona muestra otro límite, gana el de su pantalla.

**Cinco controles valen siempre,** en todas las páginas y sin una fila en ninguna tabla. Si fallan, son `ERROR`:

- Cada número, material y medida de un texto está en la ficha, en una fila que no es `FALTA`.
- El código de barras es el de la ficha y su última cifra (la de control) es correcta.
- Cada variante tiene su `codigo_propio`, sin repetir.
- `foto_1` no es `hecha_con_ia`.
- Si la persona fabrica, la licencia deja vender la pieza o hay un permiso del autor.

## 7. Ejemplos

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| TN-07 | titulo_seo | max_caracteres | 70 | obligatoria | todos | todos | El título para buscadores admite hasta 70 caracteres | oficial | confirmada_en_la_fuente | [SEO del producto](https://ayuda.tiendanube.com/es_AR/160435-seo-del-producto/que-son-las-opciones-avanzadas-de-seo-de-mis-productos) | 24-dic-2026 | |
| ML-01 | titulo | max_caracteres | 60 | obligatoria | todos | segun_la_categoria | El largo lo fija cada categoría; en los ejemplos vistos es 60 | sin_confirmar | la_abre_una_persona | [publicar productos](https://developers.mercadolibre.com.ar/es_ar/sobre-nuestra-api/publica-productos) | 24-dic-2026 | |
| ML-02 | foto_1 | a_mano | Fondo blanco | obligatoria | argentina | categoria: Tecnología; Belleza; Salud; Supermercado | En estos cuatro rubros el fondo blanco es obligatorio. En los demás, no | oficial | confirmada_en_la_fuente | [Fotos de calidad](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) | 24-dic-2026 | |
| FM-02 | titulo | max_caracteres | 65 | recomendada | todos | todos | Conviene un título de hasta 65 caracteres | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| SH-01 | titulo | max_caracteres | no_publicado | no_corresponde | todos | todos | La ayuda no publica un largo máximo de título | no_publicado | confirmada_en_la_fuente | [columnas del CSV](https://help.shopify.com/en/manual/products/import-export/using-csv) | 24-dic-2026 | |
| GG-01 | foto | foto_min_px | 500x500 | obligatoria | todos | todos | Toda foto mide al menos 500 por 500 | oficial | confirmada_en_la_fuente | [especificación](https://support.google.com/merchants/answer/7052112?hl=en) | 24-dic-2026 | 31-ene-2027 |
| GG-02 | titulo | aviso_ia | campo:structured_title=trained_algorithmic_media | obligatoria | todos | cuando:texto_hecho_con_ia | Un título hecho con IA se manda en otro campo, que lo dice | oficial | confirmada_en_la_fuente | [contenido con IA](https://support.google.com/merchants/answer/14743464?hl=en) | 24-dic-2026 | |
| AM-01 | terminos_ocultos | max_bytes | <200 | obligatoria | todos | todos | Desde 200 bytes da error. Otra página de Amazon dice menos de 250: va la más estricta | oficial | confirmada_en_la_fuente | [atributos](https://sellercentral.amazon.com.mx/help/hub/reference/external/GBWHYLJ7NNQMXBAQ?locale=es-MX) | 24-dic-2026 | |
| AM-02 | titulo | texto_prohibido | `!`, `$`, `?`, `_`, `{`, `}`, `^`, `¬`, `¦` | obligatoria | todos | todos | El título no lleva estos símbolos | oficial | confirmada_en_la_fuente | [títulos](https://sellercentral.amazon.com.mx/help/hub/reference/external/GYTR6SYGFA5E3EQC?locale=es-MX) | 24-dic-2026 | |
| LI-01 | licencia | freno | contiene `NC` salvo permiso_del_autor | obligatoria | todos | cuando:lo_fabrico | Una licencia Creative Commons con NC no permite el uso comercial | oficial | confirmada_en_la_fuente | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/legalcode.en) | 24-dic-2026 | |

## 8. Cómo se arma el archivo de una página

Siempre con estos seis puntos, numerados y en este orden:

```
# (nombre de la página)

## 1. Países y para quién conviene
- prefijo: TN
- paises: argentina, mexico, chile, colombia
- canales: no_tiene

## 2. Tabla de reglas
## 3. Cómo ordena los resultados
## 4. Cómo sacar y cargar los productos
## 5. Orden de los campos en la pantalla
## 6. Qué no pudimos comprobar
```

- **Punto 1.** `canales` es para una página con lugares de carga distintos, como el catálogo de Meta y la app WhatsApp Business. Son claves sin tildes ni espacios, separadas por coma: `whatsapp_business, catalogo_de_meta`.
- **Punto 2.** Una sola tabla, con las 13 columnas. Las reglas de fotos y de aviso de IA de esa página también van ahí.
- **Punto 3.** Qué dice la página, qué no se sabe, y qué se mejora con texto y fotos y qué no.
- **Punto 5.** Una tabla con estas columnas:

| Columna | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `orden` | Lugar en la pantalla, desde 1 | sí | `1` |
| `campo` | Clave de la lista de `publicacion.md` | sí | `titulo` |
| `en_la_pantalla` | Cómo se llama ahí, tal cual. Si no se pudo ver, `sin_confirmar` | sí | `Nombre` |
| `en_la_planilla` | Encabezado de la columna, tal cual. Si no hay columna, `no_tiene`; si no se conoce, `sin_confirmar` | sí | `Title` |
| `accion` | `pegar`, `elegir` o `subir` | sí | `pegar` |
| `sale_de` | De qué dato de la ficha sale, si la clave no está en la lista de `publicacion.md`. Si está, `lista` | sí | `lista` |

Un archivo de `temas/` tiene la misma tabla de 13 columnas; el resto es libre. Ahí, `todos` en `pais` son los seis países, y el país que cuenta es donde se vende.
