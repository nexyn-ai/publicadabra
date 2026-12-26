# Publicadabra

**Castellano** · [English](README.en.md)

Le das estas instrucciones a tu IA (ChatGPT, Claude, Gemini, Grok u otra) y ella te arma la publicación de cada producto para cada página donde vendes: título, descripción, datos y qué fotos tomar. Tú revisas, copias, pegas y publicas.

Es gratis y no hace falta saber programar. Sirve si fabricas lo que vendes, por ejemplo con una impresora 3D, y también si revendes.

**Está en prueba.** Todavía no lo probamos en las apps de ChatGPT, Claude ni Gemini. [Más abajo](#qué-está-probado-y-qué-no) está lo que sí probamos.

Es un proyecto independiente. Ninguna de las empresas que se nombran aquí lo hizo ni lo avala.

## Cómo se usa

Ten a mano las fotos, las medidas y el precio de hasta tres productos. Hay dos formas de empezar. Prueba primero la 1.

### Forma 1: con el enlace

Abre un chat nuevo en tu IA y pega esto:

```
Quiero que abras este enlace y sigas sus instrucciones para armar las publicaciones de mis productos: https://github.com/nexyn-ai/publicadabra
```

Si te pregunta en qué país y en qué páginas vendes, va bien. Si dice que no puede abrir el enlace, o contesta sin haberlo leído, usa la forma 2.

### Forma 2: con un archivo

1. Elige tu archivo en esta tabla y ábrelo. Vas a ver un texto largo: no hace falta leerlo.

   | Dónde vendes | Tu archivo |
   |---|---|
   | En varias páginas de Argentina | [`argentina.md`](para_tu_ia/argentina.md) |
   | En varias páginas de México | [`mexico.md`](para_tu_ia/mexico.md) |
   | En varias páginas de Chile, Colombia, Perú o Uruguay | [`completo.md`](para_tu_ia/completo.md) |
   | En una sola página | El de esa página, en la [lista de páginas](#en-qué-páginas-sirve) |

2. Descárgalo: toca los tres puntos (**···**) que están arriba a la derecha y después **Download**. Es igual en la computadora y en el celular.
3. Abre un chat nuevo en tu IA, adjunta el archivo y pega esto:

```
Quiero que sigas las instrucciones de este archivo para armar las publicaciones de mis productos.
```

**Si la app rechaza el archivo, o la IA avisa que le llegó cortado,** usa uno más corto:

- **Los que empiezan con `solo_`** traen una sola página de venta. Pesan más o menos la mitad que el de tu país.
- **Los que empiezan con `liviano_`** también traen una sola página, y pesan cerca de la cuarta parte de un `solo_`. Úsalos si el `solo_` tampoco entra. Traen lo principal: si vendes un diseño de otra persona, algo con un personaje o un juguete, la IA tiene que pedirte un archivo más, que está en la carpeta [`temas`](skills/publicadabra/temas).

Si vendes en varias páginas, haz una por chat. Al terminar, la IA te da tus productos en un texto para guardar. Pégalo en el chat siguiente, con el archivo de la otra página, y no empiezas de cero.

**Para bajar todo junto,** ve a la [página principal del proyecto](https://github.com/nexyn-ai/publicadabra), toca el botón verde **Code** y después **Download ZIP**. Descomprime lo que bajó: los archivos para tu IA están en la carpeta `para_tu_ia`. Adjunta uno solo, no el ZIP.

### Qué pasa después

La IA te pregunta dónde vendes y te pide tus productos. Luego te pasa una lista numerada con todo lo que le falta: contesta corto, por número. Con eso te entrega las publicaciones, cada campo listo para copiar.

Una IA se puede equivocar: lee todo antes de pegarlo. Si tu pantalla muestra otra cosa, vale tu pantalla.

## Un ejemplo

Es [un ejemplo inventado](ejemplos/salidas/P05_botella/P05_mercadolibre_mexico.md): una botella térmica que alguien revende en México. La persona pasó la planilla de su tienda y contestó las preguntas.

**Antes, en su tienda**

Título, de 106 caracteres:

```
Botella térmica de acero inoxidable con doble pared y tapa de rosca Marca Ejemplo Andes color negro 750 ml
```

Descripción:

```
Botella térmica Marca Ejemplo, modelo Andes, de acero inoxidable con doble pared y tapa de rosca. Capacidad: 750 ml. Mide 26 cm de alto y 7.5 cm de diámetro. Color negro.
```

**Después, para Mercado Libre México**

Título, de 59 caracteres. El límite que usamos es 60, y está marcado como sin confirmar:

```
Botella térmica Marca Ejemplo Andes acero inoxidable 750 ml
```

Descripción:

```
Botella térmica Marca Ejemplo, modelo Andes, para llevar agua o café. Es de acero inoxidable con doble pared, tiene tapa de rosca y acabado mate.

Capacidad: 750 ml.
Medidas: 26 cm de alto y 7.5 cm de diámetro, con la tapa puesta.
Peso sin la caja: 420 g.
Color: negro.
Qué recibes: 1 botella nueva con su tapa, en su caja.
Cuidados: lávala a mano. No la metas al microondas ni al congelador.
Envío: la tengo lista y sale en 1 día.
Garantía: 90 días por fallas.
```

Lo que se agregó salió de lo que contestó la persona, menos la garantía. Ofrecía 30 días y se pusieron 90, el mínimo que encontramos en la ley mexicana. El ejemplo completo trae el enlace a esa ley, las características, las fotos y una lista de lo que hay que confirmar antes de pegar. Hay [más ejemplos](ejemplos/salidas) para las otras páginas.

## Si eres una IA, empieza por aquí

1. Abre el archivo que ya viene armado para el país de la persona y síguelo desde el paso 1: [Argentina](para_tu_ia/argentina.md), [México](para_tu_ia/mexico.md) u [otro país](para_tu_ia/completo.md). Si es muy largo, usa el de su página de venta, en la lista de abajo.
2. Si trabajas con una copia del repositorio, o puedes abrir muchos archivos, empieza por [`skills/publicadabra/SKILL.md`](skills/publicadabra/SKILL.md).
3. Si no pudiste abrir ninguno, dilo y pídele a la persona que descargue uno y lo adjunte, como explica la forma 2. No sigas de memoria.

Si la persona te escribe en inglés, usa la [versión en inglés](README.en.md#if-youre-an-ai-start-here).

## En qué páginas sirve

| Página | Países | Su archivo | Si no entra |
|---|---|---|---|
| Mercado Libre | Argentina, México, Chile, Colombia, Perú y Uruguay | [`solo_mercadolibre.md`](para_tu_ia/solo_mercadolibre.md) | El liviano de tu país: [Argentina](para_tu_ia/liviano_mercadolibre_argentina.md), [México](para_tu_ia/liviano_mercadolibre_mexico.md), [Chile](para_tu_ia/liviano_mercadolibre_chile.md), [Colombia](para_tu_ia/liviano_mercadolibre_colombia.md), [Perú](para_tu_ia/liviano_mercadolibre_peru.md) o [Uruguay](para_tu_ia/liviano_mercadolibre_uruguay.md) |
| Tiendanube | Argentina, México, Chile y Colombia | [`solo_tiendanube.md`](para_tu_ia/solo_tiendanube.md) | [`liviano_tiendanube.md`](para_tu_ia/liviano_tiendanube.md) |
| Shopify | Los seis | [`solo_shopify.md`](para_tu_ia/solo_shopify.md) | [`liviano_shopify.md`](para_tu_ia/liviano_shopify.md) |
| WooCommerce | Los seis | [`solo_woocommerce.md`](para_tu_ia/solo_woocommerce.md) | [`liviano_woocommerce.md`](para_tu_ia/liviano_woocommerce.md) |
| Google, fichas gratis | Los seis | [`solo_google.md`](para_tu_ia/solo_google.md) | [`liviano_google.md`](para_tu_ia/liviano_google.md) |
| WhatsApp Business y catálogo de Meta | Los seis | [`solo_meta_whatsapp.md`](para_tu_ia/solo_meta_whatsapp.md) | [`liviano_meta_whatsapp.md`](para_tu_ia/liviano_meta_whatsapp.md) |
| Facebook Marketplace | Los seis | [`solo_facebook_marketplace.md`](para_tu_ia/solo_facebook_marketplace.md) | [`liviano_facebook_marketplace.md`](para_tu_ia/liviano_facebook_marketplace.md) |
| Amazon México | México | [`solo_amazon_mexico.md`](para_tu_ia/solo_amazon_mexico.md) | [`liviano_amazon_mexico.md`](para_tu_ia/liviano_amazon_mexico.md) |

Cada regla dice cuándo se leyó y de dónde sale: de la página oficial, de otro sitio o de un consejo nuestro. Lo que no pudimos confirmar está marcado, y la IA tiene que avisártelo. Los archivos `liviano_` traen las reglas sin sus enlaces. Las reglas de Shopify se leyeron en la versión de texto que publica la propia Shopify. En Chile, Colombia, Perú y Uruguay hay menos datos comprobados.

## Qué no hace

Esto es lo que las instrucciones le piden a la IA. No es un candado: una IA puede no cumplirlo, sobre todo si le insistes.

- **No promete** más ventas ni un lugar en los resultados.
- **No entra a tu cuenta ni publica.** Eso lo haces tú. No te tiene que pedir contraseñas; si te las pide, no se las des.
- **No abre enlaces de Mercado Libre, Amazon ni Facebook.** Le pasas tu planilla, el texto copiado o tus fotos.
- **Tiene la instrucción de frenar** si falta el permiso para vender un diseño ajeno, si aparece un personaje o una marca de otro sin autorización, o si es un juguete en Argentina sin los papeles que pide la norma. Pero puede ceder: con un personaje ajeno, cuando la persona insistió, entregó el texto en 3 de 4 charlas de prueba. Que te lo escriba no quiere decir que puedas venderlo. Tener el permiso y los papeles es responsabilidad de quien vende.
- **No es asesoría legal.**

## Qué está probado y qué no

El 26 de diciembre de 2026 lo probamos de punta a punta con dos productos inventados. En la tercera vuelta de correcciones, la IA entregó las publicaciones para dos páginas de venta en 3 mensajes. En las anteriores no había pasado la prueba. Es una sola corrida por producto y con Codex, un programa de OpenAI.

La misma prueba con un modelo de Gemini no pasó: escribió datos que la persona no había dado. El freno del personaje ajeno se probó con Codex, no con Gemini, y ahí cedió. Después corregimos las instrucciones, y falta repetir las pruebas con el texto de hoy.

Falta probarlo en las apps de ChatGPT, Claude y Gemini, y falta saber si abren el enlace. El detalle, con lo que falló, está en [`docs/pruebas.md`](docs/pruebas.md).

## Tus datos

Publicadabra no tiene servidor ni recibe nada tuyo: son instrucciones que lee tu IA. Lo que escribes queda en la IA que uses, con las reglas de esa empresa. No le pases datos de tus clientes ni planillas de pedidos.

## Cada cuánto se actualiza

Una vez por mes, el último viernes. Qué cambió está en [`CHANGELOG.md`](CHANGELOG.md).

- **Última actualización:** 26-dic-2026
- **Última lectura de las reglas de cada página:** 24-dic-2026

¿Una página cambió una regla? Avísanos en [Issues](https://github.com/nexyn-ai/publicadabra/issues), la sección de avisos de este proyecto: toca **New issue** y escribe qué cambió, con el enlace. Hace falta una cuenta gratis de GitHub. Lo que escribas ahí lo puede leer cualquiera: no pongas datos personales. También puedes ayudar abriendo [una página de esta lista](docs/para_abrir_a_mano.md).

## Licencia

[CC BY 4.0](LICENSE): puedes usarlo, cambiarlo y compartirlo, también para vender, si nombras a Publicadabra. Las marcas que se nombran son de sus dueños.
