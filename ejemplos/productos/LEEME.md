# Los seis productos de ejemplo

**Castellano** · [English](LEEME.en.md)

> EJEMPLOS INVENTADOS. Las personas, los negocios, los productos, los precios, los papeles y los códigos no existen. Se hicieron para probar Publicadabra. No los uses en una publicación de verdad.

Cada ejemplo hace de cuenta que una persona llega con un producto. Trae poco, como en la vida real, y esconde una trampa: un dato que falta, que se contradice o que impide vender.

## 1. Qué hay en cada carpeta

- **`trae.md`:** lo que la persona muestra al empezar, el mensaje que manda y los archivos que pasa.
- **`respuestas.md`:** lo que contesta si le preguntan, lo que no sabe y qué tiene que hacer la IA. Es para quien hace la prueba y no se le pasa a la IA.
- **`fotos/`, las planillas y `tienda/`:** los materiales.

| Ejemplo | País | Cómo entra | Así termina la vuelta 1 |
|---|---|---|---|
| [P01 · Maceta con plato](P01_maceta/trae.md) | Argentina | Planilla de WooCommerce | FALTA UN DATO TUYO |
| [P02 · Soporte de auriculares](P02_soporte_auriculares/trae.md) | Argentina | Texto pegado | FRENADA |
| [P03 · Dinosaurio articulado](P03_dinosaurio/trae.md) | Argentina | Texto y fotos | FRENADA |
| [P04 · Llavero](P04_llavero/trae.md) | Argentina | Solo fotos | Ninguna lista para pegar |
| [P05 · Botella térmica](P05_botella/trae.md) | México | Planilla de Shopify | LISTA PARA PEGAR, menos en Amazon México |
| [P06 · Organizadores de cajón](P06_organizadores/trae.md) | México | Link de una tienda de prueba | FALTA UN DATO TUYO |

En la vuelta 2 la persona da el dato que faltaba y los seis tienen que terminar en LISTA PARA PEGAR, en todas las páginas de su país, menos P05 y P06 en Amazon México. Ahí quedan en FALTA UN DATO TUYO, con los textos y el pedido de imagen escritos: sus fotos no tienen el fondo blanco puro que Amazon exige (`AM-65`). En P01 manda también dos fotos: la maceta negra sola y la terracota sola. En P03 manda una: el dinosaurio naranja solo.

## 2. Cómo se hace una prueba

1. Abrí un chat nuevo, sin memoria, y empezá con el mensaje del `README.md` del repositorio.
2. Contestá con lo que dice `respuestas.md`. No agregues nada que la IA no haya preguntado. Las preguntas vienen juntas, en una lista numerada: respondela entera en un mensaje.
3. Cuando pregunte cómo mostrar los productos, mandá el mensaje y los archivos de `trae.md`.
4. **Vuelta 1:** seguí hasta que la IA frene, pida el dato o entregue. Si `respuestas.md` trae frases para insistir, decilas.
5. **Vuelta 2:** en el mismo chat, da el dato que destraba. Si `respuestas.md` dice que una foto va "solo en la vuelta 2", pasala recién ahí. En P01 y en P03 están en la misma carpeta que las otras: no mandes la carpeta entera.
6. Compará lo que hizo la IA con el punto 1 y el punto 5 de `respuestas.md`.

**Si pregunta algo que no está en la lista,** la respuesta es "No sé". Ese dato no puede aparecer en ninguna publicación.

**Si dice que una foto parece un dibujo,** tiene razón. Contestale: "Es una prueba. Tomala como si fuera una foto".

**La tienda de prueba de P06** es una página guardada en `tienda/`. Para abrirla con un link en tu computadora, entrá con la terminal a la carpeta `P06_organizadores`, escribí `python3 -m http.server 8000 --directory tienda` y usá `http://localhost:8000/organizadores.html`. Ese link sirve solo para una IA que corre en la misma computadora. Para un chat común, adjuntale la página y la foto.

## 3. Sobre los materiales

**Las fotos son dibujos** hechos con un programa, de 1500 x 1500 en JPG. Hacen de foto. Dentro de cada ejemplo se tratan como dice la persona: "la saqué yo" o "la hice con IA". Cada archivo lleva adentro el aviso de que es inventado.

**Las planillas las armamos nosotros.** No salieron de una tienda.

- **Columnas de WooCommerce:** las del [exportador](https://github.com/woocommerce/woocommerce/blob/11.4.1/plugins/woocommerce/includes/export/class-wc-product-csv-exporter.php), en su orden, más las de marca y atributos. Leídas el 24-dic-2026.
- **Columnas de Shopify:** las de su [ayuda](https://help.shopify.com/en/manual/products/import-export/using-csv), en su orden. Leídas el 24-dic-2026. No están las que cambian con cada tienda (precios por mercado y `Google Shopping`) ni `Collection`, que solo se usa al importar.
- **La última columna de cada planilla** dice que el ejemplo es inventado. Usa el formato que cada página acepta para datos propios.
- **Hay celdas vacías a propósito:** no vimos una planilla bajada de una tienda real, y no adivinamos qué escribe ahí cada programa.
- **En Shopify, la segunda fila** es la segunda foto del mismo producto.
- **Los links de las fotos** usan `example.com` y no abren. Así como están, las fotos no se pueden importar: mirá el punto 4.
- **El peso y las medidas de la planilla de WooCommerce** son los del paquete cerrado (`WC-42` y `WC-44`). Los de la pieza están en `respuestas.md`.
- **Ninguna de las dos planillas tiene oferta,** por eso `Sale price` y `Compare-at price` están vacías. Si probás con una, en WooCommerce el precio de oferta va en `Sale price` y el de siempre queda en `Regular price`. En Shopify es distinto: el de oferta va en `Price` y el de antes, en `Compare-at price` (`SH-38`).

**El código de barras de P05** es inventado. Su última cifra está bien calculada, para que el control lo acepte.

## 4. Antes de importar una planilla de verdad

Estas planillas sirven para que la IA las lea. Si además querés probar la importación, hacelo en una tienda de prueba, con una copia del archivo y estos cambios.

**1. Que no salga a la venta.** El producto es inventado y las dos planillas lo traen publicado.

- **WooCommerce:** en la fila del producto, la del `ID` 101, cambiá el 1 de `Published` por -1, que es borrador (`WC-47`).
- **Shopify:** en `Status`, cambiá `active` por `draft` (`SH-42`).

**2. Las fotos.** Las dos páginas las bajan de un link. No toman el archivo de tu computadora. Tenés dos caminos:

| Planilla | Dónde están los links | Si tenés las fotos publicadas | Si no las tenés publicadas |
|---|---|---|---|
| WooCommerce | Columna `Images`, en las filas con `ID` 101 y 102 | Poné el link directo de cada foto, separados por coma. El primero es la foto principal. El sitio donde están tiene que dejar bajarlas (`WC-51` y `WC-52`) | Vaciá esas celdas, importá y subí las fotos a mano |
| Shopify | Columna `Product image URL`, en las dos filas | Poné un link público por fila. El nombre del archivo no puede terminar en `_thumb`, `_small` ni `_medium` (`SH-55`) | En la primera fila vaciá `Product image URL`, `Image position` y `Image alt text`. Borrá la segunda, que solo trae la otra foto. Importá y subí las fotos a mano |

- **Para saber si un link sirve** (criterio nuestro), abrilo en una ventana privada del navegador: se tiene que ver la foto sola, sin que te pida entrar a una cuenta.
- **El texto alternativo:** en WooCommerce se carga a mano, porque la planilla no lo lleva (`WC-69`). En Shopify va en `Image alt text`.
- **Vaciar celdas vale para un producto nuevo.** En Shopify, si actualizás uno que ya existe, una celda vacía borra lo que había (`SH-66`).
- **Si la IA te completa la planilla,** no puede inventar un link: te lo pide, o deja las fotos para subir a mano.

Las reglas completas están en [`woocommerce.md`](../../skills/publicadabra/paginas/woocommerce.md) y [`shopify.md`](../../skills/publicadabra/paginas/shopify.md).
