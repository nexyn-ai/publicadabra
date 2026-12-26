# Ficha del producto

Guarda todo lo que se sabe de un producto, una sola vez, para usarlo en todas las páginas. Si un dato no está en la ficha, no se escribe en ninguna publicación.

Las claves (nombres de dato, de columna y valores de lista) son fijas: van sin tildes ni espacios y no se traducen. Lo demás se escribe en el idioma de la persona.

## 1. Cómo se guarda

Un solo archivo de texto, que la persona guarda y vuelve a pasar la próxima vez:

1. `# datos_del_negocio`: una vez, arriba de todo.
2. `# ficha P01 · (nombre)`: una por producto. El código es la letra P y un número de dos cifras o más, no se repite y no cambia. Debajo van su tabla de datos, `## variantes` y `## fotos`.

Cada tabla de datos tiene cuatro columnas:

| Columna | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `dato` | La clave, tal como está en los puntos 2 y 3 | sí | `material` |
| `valor` | El dato. Si falta, la pregunta pendiente. Si hay dos versiones que se contradicen, las dos y de dónde salió cada una | sí | PLA |
| `de_donde_salio` | El lugar exacto: qué columna, qué foto, qué respuesta y de qué día. En los ejemplos, `(fecha de hoy)` se cambia por la fecha real | sí | planilla, columna Description |
| `estado` | Uno de los cinco de abajo | sí | `leido_en_tu_publicacion` |

| `estado` | Cuándo se usa |
|---|---|
| `lo_dijo_la_persona` | Lo contestó en el chat |
| `leido_en_tu_publicacion` | Estaba en su planilla, su tienda o el texto que pegó |
| `visto_en_la_foto` | Se ve en una foto suya. Material, medidas y edad nunca salen de una foto: se preguntan |
| `FALTA` | No se sabe, hay dos versiones que se contradicen, o todavía no se preguntó porque ninguna página elegida lo pide (en ese caso, el valor es `sin_preguntar`). Nada de esa fila se usa en una publicación |
| `no_aplica` | La pregunta no corresponde a este producto, en ninguna página: la edad, si no es para jugar |

**Si dos datos se contradicen,** la fila queda así hasta que la persona conteste:

| dato | valor | de_donde_salio | estado |
|---|---|---|---|
| medidas | 12 cm (descripción corta) o 14 cm (descripción): ¿cuál es? | planilla, columnas Short description y Description | FALTA |

- **Ninguna fila se borra ni queda vacía.** Un dato que no se sabe es `FALTA`; uno que no corresponde es `no_aplica`. Si la persona suma una página, se repasan los `sin_preguntar`.
- **La ficha no lleva** contraseñas, datos de clientes, pedidos ni direcciones.
- **Las medidas van en centímetros y el peso en kilos o gramos,** con la unidad escrita.

## 2. Datos del negocio

| Dato | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `pais_de_venta` | Dónde vende: `argentina`, `mexico`, `chile`, `colombia`, `peru` o `uruguay` | sí | `argentina` |
| `pais_de_despacho` | Desde dónde envía. Si es el mismo, se repite | sí | `argentina` |
| `paginas` | Páginas elegidas, separadas por coma, con el nombre de su archivo: `mercadolibre`, `tiendanube`, `shopify`, `woocommerce`, `google`, `meta_whatsapp`, `facebook_marketplace`, `amazon_mexico` | sí | `mercadolibre, woocommerce` |
| `tipo_de_vendedor` | `fabrica`, `revende` o `las_dos` | sí | `fabrica` |
| `trato` | Cómo hablarle: `vos` en Argentina y Uruguay, `tu` en los demás | sí | `vos` |
| `nombre_del_negocio` | El nombre con el que vende | sí | Taller Ejemplo |
| `ubicacion` | Ciudad o barrio. Nunca la dirección | solo si la página lo pide | Rosario |

## 3. Datos del producto

"Solo si la página lo pide" quiere decir que alguna página elegida tiene una regla `completar` para ese dato. La columna Pregunta nombra el tema con que se pide; los que llevan asterisco se preguntan al final, y solo si hacen falta.

| Dato | Qué va adentro | Obligatorio | Ejemplo | Pregunta |
|---|---|---|---|---|
| **Qué es** | | | | |
| `nombre` | Qué es, en pocas palabras | sí | Maceta con plato | Uso |
| `para_que_sirve` | Para qué lo usa quien lo compra | sí | Plantas chicas de interior | Uso |
| `para_quien` | Quién lo usa, si importa: mujeres, hombres o cualquiera, y de qué edad. Si no es para jugar, la edad va acá y no en `edad` | no | Adultos | Uso. Si una página lo exige, Para quién * |
| `que_incluye` | Todo lo que recibe la persona | sí | 1 maceta y 1 plato | Contenido |
| `no_incluye` | Lo que se ve en la foto y no viene, cada cosa con su nombre: "la planta", "el cajón". Nunca "lo que aparece en la imagen": esa foto puede no usarse. Si no hay nada, `nada` | sí | La planta | Contenido |
| `cantidad` | Unidades que se venden juntas | sí | 1 | Contenido |
| `condicion` | `nuevo`, `usado` o `reacondicionado` | solo si la página lo pide | `nuevo` | Condición * |
| `categoria` | La que ya usa en su tienda. Si no la dijo, `FALTA`: no pongas la que te parezca | no | Hogar > Macetas | Categoría * |
| **Cómo es** | | | | |
| `material` | De qué está hecho | sí | PLA | Material |
| `fabricacion` | Cómo está hecho | no | Impresa en 3D | Material |
| `forma` | Estilo o forma que se quiera nombrar | no | Geométrica | Uso |
| `colores` | Los que se venden | sí | Blanco, negro, terracota | Variantes |
| `tiene_variantes` | `si` o `no`. Con `si`, se llena la tabla del punto 4 | sí | `si` | Variantes |
| `medidas` | Alto x ancho x profundidad, en cm | sí | 12 x 12 x 12 cm | Medidas |
| `medidas_detalle` | Si se midió o se calculó, y qué parte | sí | Medido, sin el plato | Medidas |
| `peso` | Peso del producto solo, sin la caja | solo si la página lo pide | 180 g | Paquete |
| `terminacion` | Cómo queda la superficie | no | Mate, con líneas de capa a la vista | Terminación * |
| `cuidados` | Cómo se limpia o se guarda | no | Limpiar con un paño húmedo | Cuidados * |
| `usos_con_riesgo` | Con qué va a estar en contacto: `comida`, `calor`, `agua`, `electricidad`, `peso`, separados por coma, o `ninguno` | sí | `agua` | Límites |
| `como_se_probo` | Qué prueba hizo y qué pasó, o `no_se_probo` | si hay un uso con riesgo | `no_se_probo` | Límites |
| `para_que_no_sirve` | Lo que no hay que hacer con el producto | si hay un uso con riesgo | No dejar al sol fuerte | Límites |
| **De quién es** | | | | |
| `fabricado_o_reventa` | `lo_fabrico` o `lo_revendo` | sí | `lo_fabrico` | Sale de `tipo_de_vendedor`; si es `las_dos`, se pregunta por producto * |
| `marca` | La marca del producto, o el nombre del negocio si lo fabrica. Si no hay, `sin_marca` | sí | Taller Ejemplo | Marca propia |
| `modelo` | Nombre o número de modelo | no | Prisma | Marca propia |
| `codigo_de_barras` | Las cifras, sin espacios, o `no_tiene`. Nunca se inventa | sí | `no_tiene` | Código |
| `codigo_propio` | El código con que lo identifica (SKU) | solo si la página lo pide | MAC-PRISMA | Código |
| `codigo_fabricante` | Código de quien lo fabrica (MPN), si existe. Si lo fabrica la persona, sirve su `codigo_propio`. Si cada variante tiene el suyo, va además en `cambia` | solo si la página lo pide | MAC-PRISMA | Código |
| `pais_de_origen` | Dónde se fabricó | solo si la página lo pide | Argentina | País de origen * |
| **Permisos** | | | | |
| `quien_lo_diseno` | `la_persona`, o el nombre de quien hizo el diseño | si lo fabrica | `la_persona` | Diseño |
| `licencia` | `propia` si el diseño es suyo; si no, el nombre exacto de la licencia | si lo fabrica | `propia` | Diseño |
| `licencia_link` | Link al modelo o a la licencia | si el diseño es de otro | `no_aplica` | Diseño |
| `permiso_del_autor` | `no`, o `si:` y de qué día y cómo. Si tiene fecha de fin o tope, también. Solo cuenta si está por escrito | si el diseño es de otro | si: mail del (fecha) | Diseño |
| `prueba_guardada` | `no`, o `si:` y qué guardó: captura de la licencia, factura, mail | si el diseño es de otro | si: captura de la licencia | Diseño |
| `marcas_o_personajes` | Personajes, escudos o logos que aparecen: `ninguno`; `propio:` y cuál; o `ajeno:` y cuál. En una reventa, la marca de fábrica va en `marca` y aquí no cuenta | sí | `ninguno` | Marcas |
| `permiso_de_la_marca` | Autorización escrita del dueño del personaje o la marca: `no`, o `si:` y de quién | si hay algo ajeno | si: carta del dueño, (fecha) | Marcas |
| `para_jugar` | `si` o `no`: si es para que jueguen chicos | sí | `no` | Chicos |
| `edad` | Desde qué edad, con la palabra desde y el número | si es para jugar | Desde 4 años | Chicos |
| `papel_ensayo` | Ensayo o certificado del juguete: `no`, o `si:` y el número | si es para jugar | `no` | Chicos |
| `papel_declaracion` | Declaración jurada del juguete: `no`, o `si:` y la fecha | si es para jugar | `no` | Chicos |
| `papel_qr` | Marca con QR en el juguete o el envase: `no` o `si:` y dónde | si es para jugar | `no` | Chicos |
| `papel_otros` | Otro ensayo o certificado, y qué respalda: `no`, o `si:` y cuál | no | `no` | Límites |
| **Venta** | | | | |
| `precio` | Número y moneda en tres letras. Lo decide la persona. Si cambia con la variante, `segun_variante` | sí | 15000 ARS | Precio |
| `precio_oferta` | Igual que el precio, si hay oferta | no | `no_aplica` | Precio |
| `disponibilidad` | `en_stock` o `a_pedido` | sí | `a_pedido` | Entrega |
| `stock` | Unidades listas | si está en stock | 8 | Entrega |
| `dias_de_despacho` | Días hasta que lo despacha | sí | 3 | Entrega |
| `paquete_peso` | Peso con el paquete cerrado. No es el mismo que `peso` | solo si la página lo pide | 0.35 kg | Paquete |
| `paquete_medidas` | Alto, ancho y profundidad del paquete cerrado, en ese orden y con el nombre de cada lado | solo si la página lo pide | 16 cm de alto x 16 cm de ancho x 16 cm de profundidad | Paquete |
| `garantia` | La garantía que da. Si es menos que la de la ley de su país, o no da, el texto que dice `temas/garantia.md` | solo si la página lo pide | 6 meses por fallas | Garantía * |
| `link_producto` | Dirección del producto en su tienda propia | solo si la página lo pide | https://example.com/maceta | Link * |
| **Palabras** | | | | |
| `como_lo_llaman` | Palabras que usan sus clientes | no | Macetero, portamaceta | Palabras * |
| `no_decir` | Lo que la persona no quiere que diga | no | Barato | Palabras * |

**Datos que no están en la lista** (capacidad, voltaje, compatibilidad): se agregan al final con `otro_` adelante. Ejemplo: `otro_capacidad`, 500 ml. Se preguntan solo si una página elegida los exige.

- **Talle:** si hay más de uno, va en la tabla de variantes. Si hay uno solo, es `otro_talle`. Lo exigen Google (`GG-87`) y, en México, el catálogo de Meta (`MW-47`), para ropa y calzado.
- **Envío sin cargo:** es `otro_envio_sin_cargo`, con `si` o `no`. Lo decide la persona. Hace falta solo si se importa la planilla de Tiendanube (`TN-48`).
- **Disponibilidad en la tienda:** es `otro_disponibilidad_en_la_tienda`, con lo que muestra la página del producto: en stock, sin stock, en preventa o por encargo. Hace falta solo si se elige Google y el producto se hace o se pide cuando lo compran (`GG-53`).
- **Rango de edad:** si la página da una lista y la edad entra en más de un valor, el que elige la persona es `otro_rango_de_edad`. Pasa en Tiendanube (`TN-28`).
- **Hecho a Mano:** es `otro_hecho_a_mano`, con `si` o `no`. Dice si Amazon ya aceptó a la persona en ese programa, como explica `preguntas.md`. Hace falta solo si se elige Amazon México y el producto lo fabrica ella. Nunca va en `categoria`.
- **Patentes y diseños registrados:** la ficha no los pregunta, porque ninguna regla usa ese dato. Amazon prohíbe copiarlos y queda para mirar a mano (`AM-102`).

## 4. Variantes

Solo si `tiene_variantes` es `si`. Una fila por combinación que se vende. Una celda sin dato lleva `FALTA`.

| Columna | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `variante` | `v1`, `v2`, en orden | sí | `v1` |
| `opcion_1` | Qué cambia (color, talle, medida) y su valor, con dos puntos | sí | Color: Blanco |
| `opcion_2`, `opcion_3` | Lo mismo, si cambia algo más. Si no, `no_aplica` | sí | `no_aplica` |
| `codigo_propio` | Uno distinto por variante | sí | MAC-PRISMA-BLA |
| `codigo_de_barras` | El de esa variante, o `no_tiene` | sí | `no_tiene` |
| `precio` | Número y moneda | sí | 15000 ARS |
| `stock` | Unidades, o `a_pedido` | sí | `a_pedido` |
| `cambia` | Otros datos distintos en esta variante: dato, signo igual y valor, separados por punto y coma. Si no hay, `nada` | sí | peso = 210 g; codigo_fabricante = MAC-PRISMA-BLA |
| `de_donde_salio`, `estado` | Como en el punto 1 | sí | `lo_dijo_la_persona` |

## 5. Fotos

Una fila por foto o video que la persona ya tiene. Si no tiene ninguna, una sola fila `foto_1` con estado `FALTA`.

| Columna | Qué va adentro | Obligatorio | Ejemplo |
|---|---|---|---|
| `foto` | `foto_1`, `foto_2`; los videos, `video_1` | sí | `foto_1` |
| `archivo` | Nombre del archivo | sí | maceta_01.jpg |
| `que_muestra` | Lo que se ve, con la cantidad de unidades | sí | 1 maceta blanca con su plato, de frente |
| `variante` | Cuál muestra, o `todas` | sí | `v1` |
| `origen` | `real`, `retocada_con_ia` o `hecha_con_ia`. Un render del programa de diseño se aclara en `que_muestra` y no cuenta como `real` | sí | `real` |
| `persona_en_la_foto` | `no`, `real` o `creada_con_ia` | sí | `no` |
| `de_quien_es` | `propia`, `con_permiso` o `ajena` | sí | `propia` |
| `se_usa` | `si`, o `no:` y el motivo. Una foto rechazada se deja anotada para no volver a usarla | sí | no: muestra 6 y se venden 4 |
| `link` | Dirección pública de la foto, si hay que importarla con planilla. Si no, `no_aplica` | sí | `no_aplica` |
| `de_donde_salio`, `estado` | Como en el punto 1 | sí | `lo_dijo_la_persona` |

## 6. Ejemplo completo

> EJEMPLO INVENTADO: producto, marca y precio hechos para mostrar el formato.

```
# datos_del_negocio

| dato | valor | de_donde_salio | estado |
|---|---|---|---|
| pais_de_venta | argentina | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| pais_de_despacho | argentina | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| paginas | mercadolibre, woocommerce | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| tipo_de_vendedor | fabrica | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| trato | vos | por el país de venta | lo_dijo_la_persona |
| nombre_del_negocio | Taller Ejemplo | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| ubicacion | sin_preguntar | ninguna página elegida lo pide | FALTA |

# ficha P01 · Maceta con plato

| dato | valor | de_donde_salio | estado |
|---|---|---|---|
| nombre | Maceta con plato | planilla, columna Name | leido_en_tu_publicacion |
| para_que_sirve | Plantas chicas de interior | planilla, columna Description | leido_en_tu_publicacion |
| para_quien | no_aplica | sirve para cualquiera | no_aplica |
| que_incluye | 1 maceta y 1 plato | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| no_incluye | La planta | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| cantidad | 1 | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| condicion | nuevo | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| categoria | Hogar > Macetas | planilla, columna Categories | leido_en_tu_publicacion |
| material | PLA | planilla, columna Description | leido_en_tu_publicacion |
| fabricacion | Impresa en 3D | planilla, columna Description | leido_en_tu_publicacion |
| forma | Geométrica | planilla, columna Description | leido_en_tu_publicacion |
| colores | Blanco, negro, terracota | planilla, columna Attribute 1 value(s) | leido_en_tu_publicacion |
| tiene_variantes | si | planilla, 3 filas | leido_en_tu_publicacion |
| medidas | 12 x 12 x 12 cm | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| medidas_detalle | ¿Los 12 cm incluyen el plato? ¿Lo mediste o es un cálculo? | no está en la planilla | FALTA |
| peso | sin_preguntar | ninguna página elegida lo pide | FALTA |
| terminacion | Mate | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| cuidados | Limpiar con un paño húmedo | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| usos_con_riesgo | agua | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| como_se_probo | no_se_probo | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| para_que_no_sirve | No dejar al sol fuerte | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| fabricado_o_reventa | lo_fabrico | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| marca | Taller Ejemplo | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| modelo | Prisma | planilla, columna Name | leido_en_tu_publicacion |
| codigo_de_barras | no_tiene | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| codigo_propio | MAC-PRISMA | planilla, columna SKU | leido_en_tu_publicacion |
| codigo_fabricante | sin_preguntar | ninguna página elegida lo pide | FALTA |
| pais_de_origen | sin_preguntar | ninguna página elegida lo pide | FALTA |
| quien_lo_diseno | la_persona | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| licencia | propia | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| licencia_link | no_aplica | el diseño es propio | no_aplica |
| permiso_del_autor | no_aplica | el diseño es propio | no_aplica |
| prueba_guardada | no_aplica | el diseño es propio | no_aplica |
| marcas_o_personajes | ninguno | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| permiso_de_la_marca | no_aplica | no hay nada ajeno | no_aplica |
| para_jugar | no | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| edad | no_aplica | no es para jugar | no_aplica |
| papel_ensayo | no_aplica | no es para jugar | no_aplica |
| papel_declaracion | no_aplica | no es para jugar | no_aplica |
| papel_qr | no_aplica | no es para jugar | no_aplica |
| papel_otros | no | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| precio | 15000 ARS | planilla, columna Regular price | leido_en_tu_publicacion |
| precio_oferta | no_aplica | no hay oferta | no_aplica |
| disponibilidad | a_pedido | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| stock | no_aplica | se fabrica a pedido | no_aplica |
| dias_de_despacho | 3 | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| paquete_peso | 0.35 kg | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| paquete_medidas | 16 cm de alto x 16 cm de ancho x 16 cm de profundidad | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| garantia | 6 meses por fallas | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| link_producto | https://example.com/maceta | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| como_lo_llaman | Macetero, portamaceta | respuesta del (fecha de hoy) | lo_dijo_la_persona |
| no_decir | Barato | respuesta del (fecha de hoy) | lo_dijo_la_persona |

## variantes

| variante | opcion_1 | opcion_2 | opcion_3 | codigo_propio | codigo_de_barras | precio | stock | cambia | de_donde_salio | estado |
|---|---|---|---|---|---|---|---|---|---|---|
| v1 | Color: Blanco | no_aplica | no_aplica | MAC-PRISMA-BLA | no_tiene | 15000 ARS | a_pedido | nada | planilla | leido_en_tu_publicacion |
| v2 | Color: Negro | no_aplica | no_aplica | MAC-PRISMA-NEG | no_tiene | 15000 ARS | a_pedido | nada | planilla | leido_en_tu_publicacion |
| v3 | Color: Terracota | no_aplica | no_aplica | MAC-PRISMA-TER | no_tiene | 15000 ARS | a_pedido | nada | planilla | leido_en_tu_publicacion |

## fotos

| foto | archivo | que_muestra | variante | origen | persona_en_la_foto | de_quien_es | se_usa | link | de_donde_salio | estado |
|---|---|---|---|---|---|---|---|---|---|---|
| foto_1 | maceta_01.jpg | 1 maceta blanca con su plato, de frente | v1 | real | no | propia | si | no_aplica | foto que mandó el (fecha de hoy) | lo_dijo_la_persona |
| foto_2 | maceta_02.jpg | 3 macetas, una de cada color | todas | real | no | propia | si | no_aplica | foto que mandó el (fecha de hoy) | lo_dijo_la_persona |
```
