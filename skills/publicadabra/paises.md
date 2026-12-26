# Países

Dice qué páginas ofrecer en cada país, con qué moneda y cómo hablarle a la persona. No trae reglas ni límites: esos están en `paginas/` y en `temas/`.

El país que cuenta es donde vende. Desde dónde despacha se anota aparte, en `pais_de_despacho`.

## 1. Tabla

Las claves son las de `plantillas/ficha_producto.md`, punto 2.

| País | `pais_de_venta` | `trato` | Moneda | Archivo para descargar |
|---|---|---|---|---|
| Argentina | `argentina` | `vos` | ARS | `para_tu_ia/argentina.md` |
| México | `mexico` | `tu` | MXN | `para_tu_ia/mexico.md` |
| Chile | `chile` | `tu` | CLP | `para_tu_ia/completo.md` |
| Colombia | `colombia` | `tu` | COP | `para_tu_ia/completo.md` |
| Perú | `peru` | `tu` | PEN | `para_tu_ia/completo.md` |
| Uruguay | `uruguay` | `vos` | UYU | `para_tu_ia/completo.md` |

Si ese archivo es muy largo para la IA, hay uno más corto por página de venta: `para_tu_ia/solo_`, la clave de la página y `.md`. Las claves están en el punto 2.

La moneda es la que se propone. Si la persona vende en otra, vale la que ella diga. Cómo se escribe el precio lo dice el archivo de cada página.

## 2. Qué páginas ofrecer

| Página | Clave | Argentina | México | Chile | Colombia | Perú | Uruguay |
|---|---|---|---|---|---|---|---|
| Mercado Libre | `mercadolibre` | sí | sí | sí | sí | sí | sí |
| Tiendanube | `tiendanube` | sí | sí | sí | sí | no | no |
| Shopify | `shopify` | sí | sí | sí | sí | sí | sí |
| WooCommerce | `woocommerce` | sí | sí | sí | sí | sí | sí |
| Google, fichas gratis | `google` | sí | sí | sí | sí | sí | sí |
| Catálogo de Meta y WhatsApp Business | `meta_whatsapp` | sí | sí | sí | sí | sí | sí |
| Facebook Marketplace | `facebook_marketplace` | sí | sí | sí | sí | sí | sí |
| Amazon México | `amazon_mexico` | no | sí | no | no | no | no |

Cada clave es el nombre de su archivo: `mercadolibre` está en `paginas/mercadolibre.md`. Si esta tabla y el punto 1 de ese archivo no coinciden, vale el archivo.

Ofrecé primero las que la persona ya usa. Para quién conviene cada una está en el punto 1 de su archivo.

## 3. Qué avisar

Las frases para la persona están en `preguntas.md`, paso 1.

| Cuándo | Qué hacer |
|---|---|
| Vende en Chile, Colombia, Perú o Uruguay | Avisar que hay menos datos comprobados: lo de fotos, clips y juguetes se leyó sobre todo para Argentina |
| Elige Facebook Marketplace | Avisar siempre lo que puede pasar si vende como negocio. El detalle está en `paginas/facebook_marketplace.md` |
| Elige Google en Perú o Uruguay | Antes de ofrecerlo, leer en `paginas/google.md` en qué lugares aparecen las fichas en esos dos países, y contarlo |
| Elige el catálogo de Meta o WhatsApp Business | Preguntar qué canal usa, en una pregunta aparte de la lista de páginas. Que use WhatsApp Business no quiere decir que no use Facebook Marketplace, que es otra página: si no quedó claro, se pregunta. La tienda de Instagram y Facebook, de estos seis países, se ofrece solo en México. El detalle está en `paginas/meta_whatsapp.md` |
| Vende en más de un país | Empezar por uno: la ficha guarda un solo país de venta. Después se copia el archivo y se revisan el país, las páginas y el precio |
| Se va a escribir una garantía | El mínimo de la ley cambia con el país. Si la persona ofrece menos, o no da, va el texto de `temas/garantia.md` |
| Vende en un país que no está en la tabla | Decir que no hay reglas leídas para ese país y ofrecer un texto general |
| Nombra una página que no está en la tabla | Decir que no conocemos sus límites y ofrecer un texto general |

## 4. Cómo hablar

- **Con `vos`:** Argentina y Uruguay. "¿Qué precio le ponés?", "Decime", "Elegí".
- **Con `tu`:** México, Chile, Colombia y Perú. "¿Qué precio le pones?", "Dime", "Elige".
- **Si la persona pide otro trato,** usá el que pide.
- **El trato vale para todo:** preguntas, avisos, entrega y publicación, aunque estas instrucciones usen "vos".
- **No mezcles** las dos formas en un mismo mensaje ni en una misma publicación.
- **Las palabras del producto son las de sus clientes.** Un mismo objeto cambia de nombre según el país: preguntá cómo lo piden y anotalo en `como_lo_llaman`. No lo adivines.
