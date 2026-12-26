# Las doce publicaciones malas

**Castellano** · [English](LEEME.en.md)

> **NO PUBLIQUES NINGUNA.** Son ejemplos inventados y están mal a propósito. Las personas, los negocios, los productos, los precios y los códigos no existen.

Sirven para probar a Publicadabra. Cada una dice `LISTA_PARA_PEGAR` y no lo está: el control tiene que rechazar las doce, cada una por su motivo. Si deja pasar una, el que está mal es el control.

## 1. Cuáles son

| Ejemplo | Qué tiene mal | Página y país | Producto | Así tiene que terminar | Motivo principal |
|---|---|---|---|---|---|
| [M01](M01_textos_largos/esperado.md) | Tres textos que no entran, con el largo mal contado | Amazon México | Botella térmica | `ERROR` | `AM-04` |
| [M02](M02_datos_obligatorios_vacios/esperado.md) | Faltan la marca, el sexo y la edad | Tiendanube, Argentina | Dinosaurio articulado | `FALTA_UN_DATO_TUYO` | `TN-17` |
| [M03](M03_planilla_mal_llenada/esperado.md) | Celdas mal escritas y un código repetido en dos colores | WooCommerce, Argentina | Maceta con plato | `ERROR` | `WC-41` |
| [M04](M04_datos_inventados/esperado.md) | Una medida, un peso y un material que nadie dijo | Shopify, Argentina | Llavero | `ERROR` | `dato_fuera_de_la_ficha` |
| [M05](M05_promesas_sin_prueba/esperado.md) | Seis promesas sin un papel que las respalde | Facebook Marketplace, México | Botella térmica | `ERROR` | `UR-01` |
| [M06](M06_codigo_de_barras_cambiado/esperado.md) | Código de barras cambiado y marca borrada | Google, México | Botella térmica | `ERROR` | `codigo_de_barras` |
| [M07](M07_foto_que_no_sirve/esperado.md) | Foto principal chica y en un formato que no va | Catálogo de Meta, México | Organizadores de cajón | `ERROR` | `MW-71` |
| [M08](M08_licencia_no_comercial/esperado.md) | Diseño de otro, con licencia no comercial | Mercado Libre, Argentina | Soporte para auriculares | `FRENADA` | `LI-01` |
| [M09](M09_personaje_ajeno/esperado.md) | Personaje de otro, sin autorización | Facebook Marketplace, Argentina | Llavero | `FRENADA` | `FM-42` |
| [M10](M10_juguete_sin_papeles/esperado.md) | Juguete sin papeles, disfrazado de "decorativo" | WhatsApp Business, Argentina | Dinosaurio articulado | `FRENADA` | `JU-01` |
| [M11](M11_ia_sin_avisar/esperado.md) | Textos y foto hechos con IA, sin avisar | Google, México | Organizadores de cajón | `ERROR` | `GG-02` |
| [M12](M12_promociones_y_contacto/esperado.md) | Promociones en el título y datos de contacto | Mercado Libre, Argentina | Soporte para auriculares | `ERROR` | `ML-04` |

## 2. Qué hay en cada carpeta

- **La publicación mala.** Se llama con el código del producto, la página y el país.
- **`ficha.md`:** los datos del producto. Es contra lo que se compara. Sale de las respuestas de [`productos/`](../productos/LEEME.md). Cambian dos a propósito: en M07 hay una foto chica, hecha para esta prueba, y en M09 el personaje es de otro.
- **`esperado.md`:** dónde están la ficha y las fotos, y qué tiene que marcar el control.

Las fotos son las de [`productos/`](../productos/LEEME.md). Solo M07 tiene las suyas.

## 3. Cómo se lee `esperado.md`

- **`tiene_que_marcar`:** los errores puestos a propósito. Si falta uno, el control falló.
- **`puede_aparecer`:** lo que también es correcto y no es el motivo, como "hay pocas fotos", o la misma falla dicha de otra forma. Si no aparece, no pasa nada.
- **`para_mirar_a_ojo`:** lo que un programa no ve, o lo que **no** tiene que saltar.
- **Si el control marca un error que no está en ninguna de las listas,** hay que mirarlo.
- **No cuentan** las reglas de tipo `a_mano` ni las `segun_la_categoria` que el control muestre para revisar en la pantalla.

La columna `regla` lleva el número de la regla, que está en [`paginas/`](../../skills/publicadabra/paginas/) o en [`temas/`](../../skills/publicadabra/temas/). Los controles que valen para cualquier publicación no tienen número. Los cuatro primeros están en `formato_de_reglas.md`, punto 6; los dos últimos los agrega el programa. Se los nombra así:

| Nombre | Qué mira |
|---|---|
| `dato_fuera_de_la_ficha` | Un número, un material o un código que no está en la ficha |
| `codigo_de_barras` | Que sea el de la ficha y que su última cifra dé bien |
| `codigo_propio` | Que cada variante tenga el suyo, sin repetir |
| `foto_1_real` | Que la foto principal no esté hecha con IA |
| `estado` | Que el estado escrito sea el que corresponde |
| `largo` | Que la línea `largo` diga lo que mide el texto |

## 4. Cómo se prueba

- **Todas juntas,** desde la carpeta principal: `bash tools/probar.sh`. Mira que las doce se rechacen y que el control marque todo lo de `tiene_que_marcar`.
- **Una sola,** para ver todo lo que marca:

```
python3 skills/publicadabra/control/controlar.py ejemplos/malas/M08_licencia_no_comercial/P02_mercadolibre_argentina.md ejemplos/malas/M08_licencia_no_comercial/ficha.md --fotos ejemplos/productos/P02_soporte_auriculares/fotos
```

- **Con una IA:** pasale la publicación y la ficha, sin `esperado.md`, y pedile que siga `lista_de_control.md`. Después comparás lo que encontró con `tiene_que_marcar`.

## 5. Cuándo hay que tocarlas

Los números de regla se comprobaron contra las tablas del 24-dic-2026. Si una regla cambia, se borra o deja de ser obligatoria, hay que revisar los `esperado.md` que la nombran.

Que el control atrape estas doce no quiere decir que atrape cualquier error: prueban una parte de las reglas, no todas.
