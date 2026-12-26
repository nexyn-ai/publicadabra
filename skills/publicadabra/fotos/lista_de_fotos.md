# Lista de fotos

Qué foto va en cada lugar de la publicación y cómo sacarla con el celular. Para mejorar una foto o crear otra con IA, está `pedidos_de_imagen.md`.

- **De dónde sale.** Lo que lleva link es de una página oficial, leída el día que se indica. Todo lo demás es `criterio_nuestro` (24-dic-2026): la página no lo pide, lo recomendamos nosotros.
- **Los números no están acá.** Medida, peso, formato, cantidad de fotos, encuadre y duración del video están en el archivo de cada página, en `paginas/`.
- **Los mensajes van con "vos".** Si en los datos del negocio `trato` es `tu`, la IA los dice con "tú".

## 1. Qué hace la IA antes de pedir fotos

1. Mira la tabla `fotos` de la ficha. Lo que ya está no se vuelve a pedir.
2. Abre el archivo de cada página elegida y lee las reglas de `foto`, `foto_1`, `foto_secundaria` y `video`, y las de otro campo de foto que tenga esa página, como `foto_de_ambiente`. Mira también si dependen de la categoría.
3. Arma una sola lista para todas las páginas, en el orden del punto 2, sin repetir. Así la persona saca las fotos una sola vez.
4. La pide por producto, con este mensaje:

> De (nombre) me faltan estas fotos: (lista, en orden). Podés sacarlas todas juntas, con el celular y al lado de una ventana. ¿Te paso cómo, paso a paso?

Si la persona no puede sacar una, la fila queda en `FALTA` y se sigue con las que hay. Sin una foto real para `foto_1`, el estado es `FALTA_UN_DATO_TUYO`. También si la foto es real pero no cumple una regla `obligatoria` de esa página: ahí se entrega con el pedido de imagen ya escrito.

## 2. Qué foto va en cada lugar

El orden es el de importancia. Si la página acepta menos fotos, se corta desde abajo. Los colores no se cortan: cada uno va en su variante.

| Orden | Foto | Qué se tiene que ver | Dónde va | Cuándo |
|---|---|---|---|---|
| 1 | Portada lisa | El producto entero, de frente y centrado, en la cantidad que se vende. Fondo liso y claro. Nada que no venga | `foto_1`; o secundaria, si la página pide la portada en ambiente | Siempre |
| 2 | En ambiente | El mismo producto, entero y de frente, en un lugar real donde se usa. Pocas cosas alrededor | `foto_1` donde la página lo pide; si no, secundaria o `foto_de_ambiente` | Siempre que se pueda. Es necesaria si una página la pide de portada |
| 3 | Tamaño | El producto al lado de una regla, con los centímetros a la vista, o en tu mano | Secundaria | Siempre |
| 4 | De cerca | La superficie: terminación, textura y, si es impreso en 3D, las líneas de capa | Secundaria | Siempre |
| 5 | Otros lados | Atrás, costado, base y encastres. Una foto por lado | Secundaria | Si hay algo distinto que ver |
| 6 | Qué recibe | Todas las piezas que llegan, separadas, desde arriba. La cantidad coincide con `que_incluye` | Secundaria | Si llega más de una pieza o hay que armarlo |
| 7 | En uso | El producto haciendo lo que dice `para_que_sirve` | Secundaria | Si la foto en ambiente no lo muestra |
| 8 | Cada color o medida | Una foto por variante, sola, con la misma luz y desde el mismo lugar | La variante que corresponde | Si `tiene_variantes` es `si` |
| 9 | Video | Ver el punto 7 | `video` | Si la página lo acepta |

**Con poco tiempo, tres fotos:** la portada que pide esa página, la de tamaño y la de cerca.

**Los colores, todos juntos en una foto:** puede servir en tu tienda propia. No va donde la página pide mostrar solo el artículo en venta, como [Mercado Libre](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas) (`oficial`, página de Argentina, leída el 24-dic-2026). Tampoco si tu tienda manda los productos a Google: su regla está en `paginas/google.md`.

## 3. Qué fondo lleva la portada

El fondo blanco no es una regla general. Cambia según la página y, a veces, según la categoría.

| Qué dice el archivo de la página | Qué portada va |
|---|---|
| Pide fondo blanco | La lisa. Una cartulina blanca suele salir gris o amarilla en la foto: si la página pide blanco puro, se usa el pedido A1 de `pedidos_de_imagen.md` |
| Pide el producto en ambiente | La foto en ambiente, sacada de verdad en un lugar real. Una escena inventada por una IA no va de portada |
| No pide un fondo | La lisa, con el mismo fondo en todos tus productos |

**Ejemplo.** En las páginas de Mercado Libre de Argentina, el blanco es obligatorio solo en [algunos rubros](https://vendedores.mercadolibre.com.ar/aprender/nota/fotos-de-calidad-la-clave-para-destacar-y-vender-mas). En [hogar y muebles](https://vendedores.mercadolibre.com.ar/nota/requisitos-de-fotos-para-sillones), la portada va en el ambiente donde se usa el producto. Las dos son `oficial`, leídas el 24-dic-2026. No comprobamos si vale igual en otros países. El detalle está en `paginas/mercadolibre.md`.

Por eso conviene sacar las dos portadas el mismo día: la que no va de portada en una página sirve como secundaria.

## 4. Cómo sacarla con el celular

**Preparar**

1. Elegí una pieza igual a las que mandás. Si le sacás hilos o restos de soporte para la foto, sacáselos también a las que vendés.
2. Limpiá la pieza y la lente del celular.
3. Apagá la ubicación en la cámara. Una foto puede guardar el lugar donde la sacaste, y ese lugar puede ser tu casa.
4. Poné una mesa al lado de una ventana, de día, sin sol directo. Apagá las luces del cuarto, para que no se mezclen los colores.
5. Para el fondo liso, usá una cartulina clara apoyada en la mesa y levantada contra la pared, en curva y sin doblarla.

**Sacar**

6. Apoyá el celular en unos libros o una taza, a la altura del producto. Usá el temporizador para que no se mueva.
7. No uses flash, zoom, filtros ni modo retrato. El modo retrato puede borrar los bordes de la pieza.
8. Alejate un poco y dejá espacio alrededor. Después se recorta. De muy cerca, la pieza se deforma.
9. Tocá el producto en la pantalla para que enfoque ahí. Subí o bajá el brillo hasta que se vean los detalles.
10. Sacá tres de cada una sin mover la mesa ni el celular. Entre un color y otro, cambiá solo la pieza.

**Revisar**

11. Agrandá la foto en la pantalla. ¿Está nítida? ¿Se ve entera? ¿Sale tu cara en un reflejo, una dirección, un papel o una marca ajena?
12. Poné la pieza al lado de la pantalla. Si el color no se parece, sacala de nuevo con otra luz. Es mejor que corregirlo después.
13. Guardá el original. Si se la pasás a la IA o a otra persona por chat, mandala como archivo: al mandarla como foto puede perder calidad.

## 5. Según cómo es el producto

| Si es | Hacé esto |
|---|---|
| Impreso en 3D | Para la foto de cerca, poné la pieza de costado a la ventana: la luz de lado muestra las líneas de capa. No las escondas: quien compra las va a ver |
| Blanco o muy claro | Usá una cartulina apenas gris para que se note el borde |
| Negro o muy oscuro | Usá fondo claro y subí el brillo hasta que se vea la forma, sin que quede gris |
| Brillante | Movete hasta que el reflejo no tape la pieza. Que se note que brilla |
| Transparente o translúcido | Una foto con la luz de adelante y otra con la luz de atrás |
| Muy chico | Una foto en la mano y otra al lado de la regla. Acercá el celular hasta donde todavía enfoque |
| Grande | Alejate y sacala con la cámara derecha, a media altura del producto |
| Una lámpara | Apagada y prendida. La prendida, con el foco que probaste |
| Algo que se arma | Una foto armado y otra con todas las piezas separadas |
| Un accesorio para otro producto | Una foto solo y otra colocado. Tapá o evitá el logo del otro producto, y aclará en el texto que ese no viene |
| Un pack | Todas las unidades que se venden, ni una más. Antes de sacar la portada, mirá la regla de `foto_1` de cada página |
| De reventa | Sacale fotos a la unidad que tenés. La foto del fabricante se usa solo si te dio permiso |

## 6. La foto de tamaño

- **Sin nada escrito encima.** Con una regla al lado, el tamaño se entiende igual y no hace falta poner texto sobre la foto.
- **La regla y el producto, a la misma distancia del celular.** Si la regla queda adelante, engaña.
- **La medida sale de la ficha, no de la foto.** Si `medidas` está en `FALTA`, se pregunta.
- **En Mercado Libre,** la guía de [hogar y muebles](https://vendedores.mercadolibre.com.ar/nota/requisitos-de-fotos-para-sillones) pide una foto que muestre las dimensiones (`oficial`, página de Argentina, leída el 24-dic-2026). Si van escritas encima, y si se puede en otras categorías, está `sin_confirmar`.
- **Si la persona quiere las medidas escritas,** primero se mira si esa página acepta texto en las fotos secundarias. En la portada, nunca.

## 7. El video

- **Real y de tu producto.** Mostralo girando en tu mano, funcionando, y con todo lo que trae.
- **Con la misma luz que las fotos,** sin cortes raros ni texto con precios o contactos.
- **No hay un solo video que sirva para todas las páginas.** La duración, la forma y el peso cambian: mirá la regla de `video` de cada una antes de filmar.
- **En Mercado Libre,** según su [página de clips](https://vendedores.mercadolibre.com.ar/nota/conoce-los-requisitos-para-que-tus-clips-sean-aprobados) (`oficial`, página de Argentina, leída el 24-dic-2026):
  - Tiene que ser una filmación. No acepta animaciones ni fotos fijas.
  - El audio no es obligatorio: si falta, la página le agrega música.
  - El mismo clip sirve en otra publicación del mismo producto. No se sube dos veces a la misma.

## 8. La foto también promete

Lo que se ve en una foto lo tratamos como si estuviera escrito. Antes de usarla, la IA la compara con la ficha.

| Si la foto muestra | Tiene que estar en la ficha |
|---|---|
| Comida o bebida adentro | `usos_con_riesgo` con `comida`, y en `como_se_probo` o `papel_otros` algo que lo respalde |
| Agua, sol fuerte o el producto al aire libre | Que se probó, y que `para_que_no_sirve` no lo desaconseja |
| Algo pesado apoyado o colgado | Cuánto peso se probó |
| Una luz prendida o algo enchufado | Con qué se probó |
| Un chico, o el producto entre juguetes | `para_jugar` en `si`, con su `edad` |
| Objetos que no vienen | Cuáles son, en `no_incluye`, y el texto lo dice |

Si no está, se pregunta. Si la persona no lo sabe, esa foto no se usa.

## 9. Fotos que no se usan

Se dejan anotadas en la ficha, con `se_usa` en `no:` y el motivo.

| Foto | Por qué | Qué hacer |
|---|---|---|
| Un render o una captura del programa de diseño | No muestra la pieza que llega. Mercado Libre [lo desaconseja](https://vendedores.mercadolibre.com.ar/nota/requisitos-de-fotos-para-sillones) en hogar y muebles, y Google [no acepta](https://support.google.com/merchants/answer/6324350?hl=en) un dibujo que no muestre el producto físico (`oficial`, leídas el 24-dic-2026) | Imprimir una y sacarle fotos |
| La foto de la página donde bajaste el modelo | Es de otra persona y muestra su pieza, no la tuya | Sacar una propia |
| Una foto de internet o de otro vendedor | No tenés permiso | Sacar una propia |
| De otra variante o con otra cantidad | Muestra algo distinto de lo que llega | Una foto por variante, con la cantidad exacta |
| Con texto, precio, teléfono, sello o marca de agua | Muchas páginas no los aceptan | Usar el original, sin nada encima |
| Con un personaje, un escudo o un logo ajeno | Puede frenar la publicación entera | Ver `temas/marcas_y_personajes.md` |
| Con la cara de un cliente o de un chico | Es de su vida privada | Sacar otra, sin personas |
| Movida, oscura o muy chica | No se ve qué se vende. Agrandarla no le agrega detalle | Sacarla de nuevo |

## 10. Guardar, recortar y anotar

1. **Guardá siempre el original,** tal como salió del celular.
2. **Hacé una foto madre de cada una:** cuadrada, de 1500 × 1500 y en JPG. Entra en los límites que conocemos de las ocho páginas (`criterio_nuestro`, 24-dic-2026). Facebook Marketplace no publica los suyos. Si el archivo de una página dice otra cosa, o aconseja una más grande, vale ese archivo.
3. **Si una página pide otra forma u otro encuadre,** recortá de nuevo desde el original, no desde la foto madre.
4. **Nunca agrandes una foto chica.** Si no llega a la medida, se saca de nuevo.
5. **Poné nombres simples,** sin espacios ni tildes: `maceta_01.jpg`.
6. **Medila.** Si la IA puede abrir el archivo, anota medida, formato y peso. Si no puede, escribe `sin_medir` y dice: "Fijate en los detalles de la foto, en tu celular, cuánto mide y cuánto pesa."
7. **Anotala en la tabla `fotos` de la ficha.** Una foto recortada o achicada sin IA sigue siendo `real`. Si se ve tu mano, `persona_en_la_foto` es `real`.

## 11. Ejemplo

> EJEMPLO INVENTADO: es la maceta P01 de `plantillas/ficha_producto.md`.

La ficha ya tiene `foto_1` (la maceta blanca con su plato) y `foto_2` (los tres colores juntos). La IA contesta:

> De la maceta con plato ya tengo la portada lisa. Me faltan estas fotos:
> 1. En ambiente: la maceta blanca con su plato, vacía y entera, en un mueble de tu casa.
> 2. Tamaño: la maceta con su plato, al lado de una regla.
> 3. De cerca: la superficie, con luz de costado.
> 4. Qué recibe: la maceta y el plato, separados, desde arriba.
> 5. Colores: una foto de la negra y otra de la terracota, cada una sola.
> 6. Video, si querés: la maceta girando en tu mano.
>
> La de los tres colores juntos la dejo para tu tienda. Podés sacarlas todas juntas, con el celular y al lado de una ventana. ¿Te paso cómo, paso a paso?

La planta no viene, así que la maceta va vacía en las portadas. En la foto en uso puede llevar una, y el texto aclara que no está incluida.
