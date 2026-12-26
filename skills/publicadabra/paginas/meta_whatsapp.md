# Catálogo de Meta y WhatsApp Business

## 1. Países y para quién conviene
- prefijo: MW
- paises: argentina, mexico, chile, colombia, peru, uruguay
- canales: whatsapp_business, catalogo_de_meta

Las reglas se leyeron en las páginas oficiales de Meta y de WhatsApp el 24-dic-2026. Facebook Marketplace es otra cosa y tiene su propio archivo.

| Canal | Qué es | Para quién conviene |
|---|---|---|
| `whatsapp_business` | El catálogo que se arma en la app WhatsApp Business y se comparte por chat | Para quien vende por chat y para quien no tiene página web: el link es opcional |
| `catalogo_de_meta` | La lista de productos que se carga en Commerce Manager, el panel de Meta para negocios. Alimenta la tienda y las etiquetas de Instagram y Facebook, y los anuncios | Para quien tiene página web. También se puede conectar a la app WhatsApp Business |

**Qué hay en cada país**

| País | Tienda y etiquetas en Instagram y Facebook | Dónde se paga | Qué usar |
|---|---|---|---|
| Argentina, Chile, Colombia, Perú, Uruguay | [No hay](https://www.facebook.com/business/help/549256849084694) | En tu web, o como lo acuerdes por chat | El catálogo de WhatsApp Business. En Instagram, publicaciones comunes con tu link o un "escribime" |
| México | [Sí, en beta abierta](https://www.facebook.com/business/help/549256849084694) | [En tu web](https://www.facebook.com/business/help/1314349509894768) | La tienda con etiquetas, y el catálogo de WhatsApp Business |

- **Lo primero es el país.** Fuera de México, la IA no promete tienda ni etiquetas en Instagram.
- **Si no hay página web,** la IA propone `whatsapp_business`. Es un consejo nuestro (MW-68).
- **No encontramos una lista oficial de países** para el catálogo de WhatsApp ni para el catálogo de anuncios. Tampoco vimos una restricción para estos seis.

## 2. Tabla de reglas

Los valores de ejemplo son inventados. Las reglas de personajes, marcas ajenas, licencias y juguetes están en `temas/`.

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| MW-01 | cuenta | a_mano | Sin tienda ni etiquetas de producto | obligatoria | argentina, chile, colombia, peru, uruguay | cuando:canal_catalogo_de_meta | Estos países no figuran en la lista de Meta con tienda y etiquetas de producto en Instagram y Facebook | oficial | confirmada_en_la_fuente | [países con tienda](https://www.facebook.com/business/help/549256849084694) | 24-dic-2026 | |
| MW-02 | cuenta | a_mano | Tienda y etiquetas, en beta abierta | obligatoria | mexico | cuando:canal_catalogo_de_meta | En México sí hay tienda y etiquetas, todavía como función en prueba | oficial | confirmada_en_la_fuente | [países con tienda](https://www.facebook.com/business/help/549256849084694) | 24-dic-2026 | |
| MW-03 | cuenta | a_mano | Negocio, dominio y datos verdaderos | obligatoria | mexico | cuando:canal_catalogo_de_meta | Para la tienda, la cuenta es confiable, cumple las políticas y representa a tu negocio y a tu dominio | oficial | confirmada_en_la_fuente | [requisitos de comercio](https://www.facebook.com/business/help/2347002662267537) | 24-dic-2026 | |
| MW-04 | cuenta | a_mano | El pago es en tu web | obligatoria | mexico | cuando:canal_catalogo_de_meta | La tienda manda a pagar a la web del vendedor; no se paga dentro de la app | oficial | confirmada_en_la_fuente | [pago en la web](https://www.facebook.com/business/help/1314349509894768) | 24-dic-2026 | |
| MW-05 | cuenta | a_mano | Hasta 500 productos | obligatoria | todos | cuando:canal_whatsapp_business | El catálogo de la app admite hasta 500 productos | oficial | confirmada_en_la_fuente | [crear el catálogo de WhatsApp](https://faq.whatsapp.com/405903568419894) | 24-dic-2026 | |
| MW-06 | cuenta | a_mano | A mano, con menos de 50 productos | recomendada | todos | cuando:canal_catalogo_de_meta | La carga a mano se aconseja para menos de 50 productos; con más, planilla | oficial | confirmada_en_la_fuente | [carga a mano](https://www.facebook.com/business/help/1670875312991238) | 24-dic-2026 | |
| MW-07 | cuenta | a_mano | Hasta 100 apelaciones por vez | obligatoria | todos | cuando:canal_catalogo_de_meta | Si Meta rechaza productos, se puede apelar por hasta 100 a la vez | oficial | confirmada_en_la_fuente | [revisión de productos](https://www.facebook.com/business/help/2741254916111768) | 24-dic-2026 | |
| MW-08 | titulo | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta | El título es obligatorio | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-09 | titulo | max_caracteres | 200 | obligatoria | todos | cuando:canal_catalogo_de_meta | El título admite hasta 200 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-10 | titulo | max_caracteres | 65 | recomendada | todos | cuando:canal_catalogo_de_meta | Se aconseja un título de hasta 65 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-11 | titulo | texto_prohibido | `oferta`, `envío gratis`, `más vendido`, `regalo ideal`, `clase:mayusculas` | recomendada | todos | cuando:canal_catalogo_de_meta | El título no lleva promociones, elogios ni todo en mayúsculas | oficial | confirmada_en_la_fuente | [títulos](https://www.facebook.com/business/help/2104231189874655) | 24-dic-2026 | |
| MW-12 | titulo | texto_prohibido | `clase:repetida_3` | recomendada | todos | cuando:canal_catalogo_de_meta | Meta pide no rellenar el título con palabras. Contar tres repeticiones es la medida que elegimos nosotros | criterio_nuestro | no_corresponde | [títulos](https://www.facebook.com/business/help/2104231189874655) | 24-dic-2026 | |
| MW-13 | titulo | a_mano | Qué es y el dato que lo distingue | recomendada | todos | cuando:canal_catalogo_de_meta | El título dice qué es el producto y qué lo hace distinto de los otros | oficial | confirmada_en_la_fuente | [títulos](https://www.facebook.com/business/help/2104231189874655) | 24-dic-2026 | |
| MW-14 | titulo | completar | si | obligatoria | todos | cuando:canal_whatsapp_business | El nombre es obligatorio | oficial | confirmada_en_la_fuente | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-15 | titulo | a_mano | Distinto en cada producto | obligatoria | todos | cuando:canal_whatsapp_business | No puede haber dos productos con el mismo nombre en el catálogo | oficial | confirmada_en_la_fuente | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-16 | titulo | max_caracteres | no_publicado | no_corresponde | todos | cuando:canal_whatsapp_business | No encontramos publicado el largo máximo del nombre | no_publicado | confirmada_en_la_fuente | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-17 | titulo | max_caracteres | <65 | recomendada | todos | cuando:canal_whatsapp_business | Con menos de 65, el mismo título sirve en WhatsApp y en el catálogo de Meta | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| MW-18 | descripcion | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta | La descripción es obligatoria | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-19 | descripcion | min_caracteres | 30 | obligatoria | todos | cuando:canal_catalogo_de_meta | La descripción lleva por lo menos 30 caracteres | oficial | confirmada_en_la_fuente | [descripciones](https://www.facebook.com/business/help/2302017289821154) | 24-dic-2026 | |
| MW-20 | descripcion | max_caracteres | 9999 | obligatoria | todos | cuando:canal_catalogo_de_meta | La descripción admite hasta 9999 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-21 | descripcion | texto_prohibido | `clase:html`, `clase:link`, `clase:mayusculas` | obligatoria | todos | cuando:canal_catalogo_de_meta | La descripción es texto simple, sin links ni todo en mayúsculas | oficial | confirmada_en_la_fuente | [descripciones](https://www.facebook.com/business/help/2302017289821154) | 24-dic-2026 | |
| MW-110 | descripcion | texto_prohibido | `clase:telefono`, `clase:mail`, `!!!`, `envío`, `envíos` | recomendada | todos | cuando:canal_catalogo_de_meta | Meta aconseja no poner datos de contacto, información de envío ni signos repetidos | oficial | confirmada_en_la_fuente | [descripciones](https://www.facebook.com/business/help/2302017289821154) | 24-dic-2026 | |
| MW-22 | descripcion | a_mano | Sin datos del negocio ni de la entrega | recomendada | todos | cuando:canal_catalogo_de_meta | La descripción habla del producto. Quién lo vende, el envío y los días de despacho no van ahí | oficial | confirmada_en_la_fuente | [descripciones](https://www.facebook.com/business/help/2302017289821154) | 24-dic-2026 | |
| MW-23 | descripcion | a_mano | Más larga que el título y distinta | recomendada | todos | cuando:canal_catalogo_de_meta | La descripción no repite el título: suma material, medidas, uso y cuidados | oficial | confirmada_en_la_fuente | [descripciones](https://www.facebook.com/business/help/2302017289821154) | 24-dic-2026 | |
| MW-24 | descripcion | max_caracteres | no_publicado | no_corresponde | todos | cuando:canal_whatsapp_business | No encontramos publicado el largo máximo de la descripción, que en WhatsApp es opcional | no_publicado | confirmada_en_la_fuente | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-25 | codigo_propio | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | Cada fila lleva tu código, sin repetir | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-26 | codigo_propio | max_caracteres | 100 | obligatoria | todos | cuando:canal_catalogo_de_meta | El código propio admite hasta 100 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-27 | codigo_propio | a_mano | Siempre escrito igual y distinto del código de grupo | obligatoria | todos | cuando:canal_catalogo_de_meta | Meta distingue mayúsculas de minúsculas: `mac-01` y `MAC-01` son dos códigos distintos | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-28 | grupo_de_variantes | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa + cuando:tiene_variantes | Todas las variantes de un producto llevan el mismo código de grupo | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-29 | grupo_de_variantes | max_caracteres | 100 | obligatoria | todos | cuando:canal_catalogo_de_meta | El código de grupo admite hasta 100 caracteres | oficial | confirmada_en_la_fuente | [campos, para programadores](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-30 | variantes | a_mano | Una fila por combinación | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa + cuando:tiene_variantes | Cada variante va en su fila, con su código y por lo menos un dato que cambie | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-31 | variantes | a_mano | Un producto con las opciones en la descripción; si cambia el precio, uno por opción | recomendada | todos | cuando:canal_whatsapp_business + cuando:tiene_variantes | No encontramos cómo carga variantes la app; así el comprador ve todo y ningún nombre se repite | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| MW-32 | marca | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | La ayuda exige la marca. La documentación técnica acepta en su lugar el código de barras o el de fabricante: va la más estricta | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-33 | marca | max_caracteres | 100 | obligatoria | todos | cuando:canal_catalogo_de_meta | La marca admite hasta 100 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-34 | marca | a_mano | Tu marca o el nombre de tu negocio | obligatoria | todos | cuando:canal_catalogo_de_meta | La página pide la marca. Poner el nombre del negocio cuando la ficha dice `sin_marca` es criterio nuestro. Nunca va una marca ajena que el producto no tiene | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-35 | codigo_de_barras | formato_de_dato | digitos:8,12,13,14 | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:con_codigo_de_barras | El código de barras va solo con cifras, y es el real del producto | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-36 | codigo_de_barras | a_mano | Columna `gtin` afuera | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa + cuando:sin_codigo_de_barras | Sin código de barras alcanza con la marca. No se inventa uno | oficial | confirmada_en_la_fuente | [campos, documentación técnica](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-37 | motivo_sin_codigo | a_mano | `no`, solo si faltan marca, código de barras y código de fabricante | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | La columna `identifier_exists` avisa que no hay ninguno de los tres; vacía da error. Con la marca puesta no hace falta | oficial | confirmada_en_la_fuente | [campos, documentación técnica](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-38 | codigo_fabricante | max_caracteres | 100 | obligatoria | todos | cuando:canal_catalogo_de_meta | El código de fabricante es opcional y admite hasta 100 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-39 | condicion | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | La condición es obligatoria | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-40 | condicion | lista_de_valores | `new`, `refurbished`, `used` | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | La condición va en inglés, tal cual. La documentación técnica acepta más valores; usamos los tres que están en las dos páginas | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-41 | categoria | a_mano | La más específica de la lista de Google o de Facebook | recomendada | todos | cuando:canal_catalogo_de_meta | La categoría es opcional; si se pone, conviene la más específica y no "Otros" | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-42 | categoria_propia | max_caracteres | 1000 | obligatoria | todos | cuando:canal_catalogo_de_meta | Tu propia categoría es opcional y admite hasta 1000 caracteres | oficial | confirmada_en_la_fuente | [campos, para programadores](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-43 | color | max_caracteres | 200 | obligatoria | todos | cuando:canal_catalogo_de_meta | El color admite hasta 200 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-44 | color | a_mano | En palabras | obligatoria | todos | cuando:canal_catalogo_de_meta | El color se escribe con su nombre, como rojo, y no con un código | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-45 | material | max_caracteres | 200 | obligatoria | todos | cuando:canal_catalogo_de_meta | El material admite hasta 200 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-46 | estampado | max_caracteres | 100 | obligatoria | todos | cuando:canal_catalogo_de_meta | El estampado admite hasta 100 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-47 | talle | completar | si | obligatoria | mexico | cuando:canal_catalogo_de_meta + categoria: Ropa; Calzado | En la tienda, la ropa y el calzado llevan talle | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-48 | talle | max_caracteres | 200 | obligatoria | todos | cuando:canal_catalogo_de_meta | El talle admite hasta 200 caracteres | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-49 | otras_opciones | max_cantidad | 3 | obligatoria | todos | cuando:canal_catalogo_de_meta | Para lo que cambia y no tiene columna propia: hasta tres opciones, escritas como `Altura:12 cm` | oficial | confirmada_en_la_fuente | [campos, para programadores](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-50 | genero | a_mano | Un valor de la lista de Meta, como `unisex` | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | El género es opcional y no admite texto libre | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-51 | edad | a_mano | Un valor de la lista de Meta, como `adult` o `kids` | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | El grupo de edad es opcional y no admite texto libre | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-52 | pais_de_origen | completar | si | obligatoria | todos | cuando:canal_whatsapp_business | Al crear o editar un producto se elige el país donde se hizo. Lo leímos en los pasos para WhatsApp Web | oficial | confirmada_en_la_fuente | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-53 | precio | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta | El precio es obligatorio | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-54 | precio | formato_de_dato | numero_y_moneda | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | Número con punto, espacio y moneda en tres letras: `15000.00 ARS`. Sin el signo pesos y sin coma | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-55 | precio | formato_de_dato | numero | obligatoria | todos | cuando:canal_whatsapp_business | El precio es opcional y va como número | oficial | confirmada_en_la_fuente | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-56 | precio_oferta | formato_de_dato | numero_y_moneda | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | El precio de oferta se escribe igual que el precio | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-57 | precio_oferta | a_mano | Menor que el precio | obligatoria | todos | cuando:canal_catalogo_de_meta | El precio de oferta es más bajo que el común; si es igual o mayor, falla | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-58 | fechas_de_oferta | a_mano | Inicio, barra y fin, con hora y huso horario | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | Las fechas de la oferta son opcionales. El inicio se escribe como `2026-12-24T00:00-03:00` | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-59 | disponibilidad | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | La disponibilidad es obligatoria | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-60 | disponibilidad | lista_de_valores | `in stock`, `out of stock` | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | La disponibilidad va en inglés, tal cual. `preorder` queda para integraciones habilitadas | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-61 | disponibilidad | a_mano | `in stock` si hoy podés tomar el pedido; si no, `out of stock` | recomendada | todos | cuando:canal_catalogo_de_meta + cuando:a_pedido | No encontramos qué valor pide Meta para lo que se fabrica a pedido | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| MW-62 | stock | formato_de_dato | entero | obligatoria | todos | cuando:canal_catalogo_de_meta | Las unidades son opcionales y van con un número entero | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-63 | paquete_peso | a_mano | Número, espacio y unidad: `0.35 kg` o `350 g` | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | El peso para el envío es opcional y lleva escrita la unidad | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-64 | visibilidad | lista_de_valores | `active`, `archived` | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | El estado es opcional y solo acepta uno de estos dos valores | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-65 | link_producto | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | La ayuda exige el link. La documentación técnica lo recomienda, y lo exige solo para la tienda: va la más estricta | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-66 | link_producto | a_mano | La página de ese producto en tu web, con `http://` o `https://` | obligatoria | todos | cuando:canal_catalogo_de_meta | El link abre ese producto. No sirven la portada ni una página de Facebook | oficial | confirmada_en_la_fuente | [campos, documentación técnica](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-67 | link_producto | a_mano | De tu propio dominio | obligatoria | mexico | cuando:canal_catalogo_de_meta | En la tienda, el link solo puede ser de tu dominio | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-68 | link_producto | a_mano | Sin página web, usar WhatsApp Business | recomendada | todos | cuando:canal_catalogo_de_meta | En la app de WhatsApp el link es opcional; en el catálogo de Meta no sabemos si deja guardar sin link | criterio_nuestro | no_corresponde | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-69 | foto_1 | completar | si | obligatoria | todos | cuando:canal_catalogo_de_meta | Hace falta por lo menos una foto. Una imagen de relleno no sirve | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-70 | foto_1 | completar | si | obligatoria | todos | cuando:canal_whatsapp_business | Hace falta por lo menos una foto o un video. Nosotros pedimos siempre la foto | oficial | confirmada_en_la_fuente | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-71 | foto | foto_min_px | 500x500 | obligatoria | todos | cuando:canal_catalogo_de_meta | Toda foto mide al menos 500 por 500 | oficial | confirmada_en_la_fuente | [campos, documentación técnica](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-72 | foto | foto_min_px | 1024x1024 | recomendada | todos | cuando:canal_catalogo_de_meta | Se aconseja 1024 por 1024 | oficial | confirmada_en_la_fuente | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| MW-73 | foto | foto_proporcion | 1:1 | recomendada | todos | cuando:canal_catalogo_de_meta | Las tiendas de Facebook e Instagram muestran la foto cuadrada | oficial | confirmada_en_la_fuente | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| MW-74 | foto | foto_max_mb | <8 | obligatoria | todos | cuando:canal_catalogo_de_meta | La foto pesa menos de 8 MB | oficial | confirmada_en_la_fuente | [campos, documentación técnica](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-75 | foto | foto_formatos | `jpg`, `png` | obligatoria | todos | cuando:canal_catalogo_de_meta | La foto va en JPEG o PNG | oficial | confirmada_en_la_fuente | [campos, documentación técnica](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-76 | foto | min_cantidad | 4 | recomendada | todos | cuando:canal_catalogo_de_meta | Se aconsejan cuatro fotos o más | oficial | confirmada_en_la_fuente | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| MW-77 | foto | max_cantidad | 21 | obligatoria | todos | cuando:canal_catalogo_de_meta | Una principal y hasta 20 más en la planilla. La documentación técnica dice 50 más: va la más estricta | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-78 | foto_1 | a_mano | Un link a la imagen; si cambia la foto, cambia el link | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | En la planilla, la foto va como link. Una foto nueva con el link viejo no alcanza | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-79 | foto | a_mano | Sin texto, llamados a comprar, códigos ni marcas de agua que tapen el producto, ni datos que vencen | recomendada | todos | cuando:canal_catalogo_de_meta | La foto va limpia, sin nada encima del producto | oficial | confirmada_en_la_fuente | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| MW-80 | foto | a_mano | Representa el producto que se entrega | obligatoria | todos | cuando:canal_catalogo_de_meta | Lo que se ve en la foto es lo que recibe la persona | oficial | confirmada_en_la_fuente | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| MW-81 | foto | a_mano | Fondo blanco | recomendada | todos | cuando:canal_catalogo_de_meta | El fondo blanco se aconseja, pero no es obligatorio | oficial | confirmada_en_la_fuente | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| MW-82 | foto | a_mano | Producto entero, otros ángulos, detalle y uso | recomendada | todos | cuando:canal_catalogo_de_meta | Conviene mostrar el producto completo, de varios lados, de cerca y en uso | oficial | confirmada_en_la_fuente | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| MW-83 | foto | max_cantidad | 10 | obligatoria | todos | cuando:canal_whatsapp_business | Hasta 10 entre fotos y videos: cada video ocupa el lugar de una foto | oficial | confirmada_en_la_fuente | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-84 | foto | foto_min_px | 1024x1024 | recomendada | todos | cuando:canal_whatsapp_business | No encontramos una medida para WhatsApp: usamos la que se aconseja para el catálogo de Meta | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| MW-85 | foto | a_mano | Sin texto encima y fiel al producto | recomendada | todos | cuando:canal_whatsapp_business | La misma foto del catálogo de Meta sirve para WhatsApp | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| MW-86 | video | max_cantidad | 20 | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | La planilla admite hasta 20 videos por producto | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-87 | video | a_mano | Hasta 200 MB cada uno | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | Cada video de la planilla pesa hasta 200 MB | oficial | confirmada_en_la_fuente | [campos, documentación técnica](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-88 | video | a_mano | Link de descarga directa | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | El link baja el archivo. Uno de YouTube no sirve | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-89 | video | a_mano | Proporción 4:5 | recomendada | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | Se aconseja un video un poco más alto que ancho | oficial | confirmada_en_la_fuente | [campos, documentación técnica](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-90 | video | a_mano | Hasta 100 MB y desde 500 x 500 | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_pega | Cargado a mano, el video tiene otro tope de peso | oficial | confirmada_en_la_fuente | [carga a mano](https://www.facebook.com/business/help/1670875312991238) | 24-dic-2026 | |
| MW-91 | video | a_mano | Hasta 50 MB | obligatoria | todos | cuando:canal_whatsapp_business | En la app, cada video pesa hasta 50 MB | oficial | confirmada_en_la_fuente | [cargar un ítem en WhatsApp](https://faq.whatsapp.com/833697274483076/) | 24-dic-2026 | |
| MW-92 | foto | aviso_ia | pantalla:aviso de contenido hecho con IA, solo en publicaciones, reels e historias | obligatoria | todos | cuando:foto_hecha_con_ia | Si la foto o el video parece real y se comparte ahí, se avisa. Sin aviso, Meta deja de recomendarlo | oficial | confirmada_en_la_fuente | [transparencia de IA](https://transparency.meta.com/enforcement/taking-action/transparency-for-ai-generated-media/) | 24-dic-2026 | |
| MW-93 | foto | a_mano | Avisar si el cambio fue importante y parece real | obligatoria | todos | cuando:foto_retocada_con_ia | Vale para publicaciones, reels e historias. Desenfocar el fondo, corregir color o usar filtros no se avisa | oficial | confirmada_en_la_fuente | [transparencia de IA](https://transparency.meta.com/enforcement/taking-action/transparency-for-ai-generated-media/) | 24-dic-2026 | |
| MW-94 | foto | aviso_ia | no_publicado | no_corresponde | todos | cuando:canal_catalogo_de_meta | No encontramos una regla sobre fotos hechas con IA dentro del catálogo. Rige que la foto sea fiel al producto | no_publicado | confirmada_en_la_fuente | [fotos de producto](https://www.facebook.com/business/help/686259348512056) | 24-dic-2026 | |
| MW-95 | todos_los_textos | aviso_ia | no_publicado | no_corresponde | todos | cuando:texto_hecho_con_ia | No encontramos que Meta prohíba textos hechos con IA ni que pida avisarlo | no_publicado | sin_confirmar | [descripciones](https://www.facebook.com/business/help/2302017289821154) | 24-dic-2026 | |
| MW-96 | cuenta | a_mano | Etiqueta de IA en el perfil | obligatoria | todos | todos | Una cuenta que muestra a una persona creada con IA lleva la etiqueta en su perfil | oficial | confirmada_en_la_fuente | [transparencia de IA](https://transparency.meta.com/enforcement/taking-action/transparency-for-ai-generated-media/) | 24-dic-2026 | |
| MW-97 | planilla | a_mano | CSV, TSV, XLSX, Google Sheets o XML | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | La planilla va en uno de estos formatos | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-98 | planilla | a_mano | Hasta 100 MB por carga; 4 GB si es programada | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | El tope de peso depende de si la subís vos o Meta la lee sola | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-99 | planilla | a_mano | Los nombres de la fila 1 no se tocan | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | Las columnas quedan con su nombre en inglés, tal como vienen en la plantilla | oficial | confirmada_en_la_fuente | [plantilla](https://www.facebook.com/business/help/1898524300466211) | 24-dic-2026 | |
| MW-100 | planilla | a_mano | Una sola moneda por archivo | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | No se mezclan monedas en la misma planilla | oficial | confirmada_en_la_fuente | [campos del catálogo](https://www.facebook.com/business/help/120325381656392) | 24-dic-2026 | |
| MW-101 | planilla | a_mano | Si falta el dato, la columna no va | obligatoria | todos | cuando:canal_catalogo_de_meta + cuando:se_importa | Un dato opcional que no se sabe se deja afuera; no se inventa | oficial | confirmada_en_la_fuente | [campos, documentación técnica](https://developers.facebook.com/documentation/ads-commerce/commerce-platform/catalog/fields) | 24-dic-2026 | |
| MW-102 | planilla | a_mano | Precio y stock al día, una vez por día o más | recomendada | todos | cuando:canal_catalogo_de_meta | Se aconseja actualizar precio y stock por lo menos una vez por día | oficial | confirmada_en_la_fuente | [calidad del catálogo](https://www.facebook.com/business/help/2086567618225367) | 24-dic-2026 | |
| MW-103 | categoria | a_mano | Nada para descargar | obligatoria | todos | todos | No se venden archivos digitales, como PDF, música o juegos | oficial | confirmada_en_la_fuente | [productos digitales](https://www.facebook.com/policies_center/commerce/subscriptions_and_digital_products) | 24-dic-2026 | |
| MW-104 | categoria | a_mano | Tampoco archivos STL | recomendada | todos | todos | La regla no nombra los STL. Entendemos que entran: vendé la pieza impresa, no el archivo | criterio_nuestro | no_corresponde | [productos digitales](https://www.facebook.com/policies_center/commerce/subscriptions_and_digital_products) | 24-dic-2026 | |
| MW-105 | categoria | a_mano | Nada de armas, sus piezas ni accesorios | obligatoria | todos | todos | Incluye empuñaduras, cargadores, miras, airsoft, cuchillos y espadas | oficial | confirmada_en_la_fuente | [armas](https://www.facebook.com/policies_center/commerce/weapons_ammunition_and_explosives) | 24-dic-2026 | |
| MW-106 | categoria | a_mano | Nada para tabaco o drogas, ni productos médicos | obligatoria | todos | todos | No se venden accesorios para tabaco o drogas ni productos médicos | oficial | confirmada_en_la_fuente | [políticas de comercio](https://www.facebook.com/policies_center/commerce/) | 24-dic-2026 | |
| MW-107 | categoria | a_mano | Nada de airbags, catalizadores ni anuladores de emisiones | obligatoria | todos | todos | Son las autopartes que la política prohíbe | oficial | confirmada_en_la_fuente | [autopartes](https://www.facebook.com/policies_center/commerce/vehicle_parts) | 24-dic-2026 | |
| MW-108 | marca | a_mano | Sin réplicas, imitaciones ni vínculos falsos con una marca | obligatoria | todos | todos | No se vende nada que imite a una marca o haga creer que hay una relación con ella | oficial | confirmada_en_la_fuente | [derechos de terceros](https://www.facebook.com/policies_center/commerce/third_party_infringement) | 24-dic-2026 | |
| MW-109 | categoria | a_mano | Los servicios no van en este catálogo | obligatoria | todos | cuando:canal_catalogo_de_meta | Imprimir por encargo es un servicio: va en la app WhatsApp Business o como turnos | oficial | confirmada_en_la_fuente | [políticas de comercio](https://www.facebook.com/policies_center/commerce/) | 24-dic-2026 | |
**Dos casos en los que Meta pone el aviso de IA por su cuenta:** cuando el archivo ya trae la [marca técnica de IA](https://transparency.meta.com/enforcement/taking-action/transparency-for-ai-generated-media/) y cuando la imagen va en un [anuncio](https://about.fb.com/news/2025/02/gen-ai-transparency-metas-ads-products/). Los anuncios de política y temas sociales tienen reglas aparte.

## 3. Cómo ordena los resultados

**Qué dice Meta**
- Los datos completos y exactos [mejoran los anuncios](https://www.facebook.com/business/help/2086567618225367) y la presencia en las compras con ayuda de IA.
- Aconseja un solo catálogo, con las variantes agrupadas y la categoría más específica (misma página).
- El [buscador de Instagram](https://transparency.meta.com/features/explaining-ranking/ig-search/) mira las palabras buscadas, el tipo de contenido y con qué interactúa esa persona. Para las cuentas, compara la búsqueda con el nombre de usuario y el nombre del perfil.

**Qué no se sabe**
- Cómo se ordenan los productos dentro de la tienda, o entre un vendedor y otro. No lo encontramos en las [explicaciones de Meta](https://transparency.meta.com/features/explaining-ranking/).
- Cómo ordena los productos el catálogo de WhatsApp.

**Qué se mejora con texto y fotos, y qué no** (es nuestra lectura)
- **Sí:** título, descripción, material, categoría y fotos. En Instagram, decir qué vendés en el nombre del perfil.
- **No:** el precio, la antigüedad y la confianza de la cuenta, y con quién interactúa el comprador.

Nada de esto asegura ventas ni un lugar en la lista.

## 4. Cómo sacar y cargar los productos

Leímos la ayuda en inglés y sin entrar a una cuenta. Por eso no damos el nombre exacto de cada botón: en tu pantalla puede ser otro.

### Sacar lo que ya tenés
- No encontramos una forma de bajar el catálogo de Meta a una planilla desde la pantalla.
- Si tus productos ya están en una tienda propia, sacalos de ahí: los pasos están en el archivo de esa tienda.
- Si solo están en WhatsApp o en Meta, copiá el texto de cada producto, pegáselo a la IA y sumá las fotos.

### Cargar en WhatsApp Business
1. Abrí el catálogo en la app WhatsApp Business y agregá un producto.
2. Subí las fotos.
3. Pegá el nombre y elegí el país de origen.
4. Si querés, completá precio, oferta, descripción, link y código. Son opcionales.
5. Guardá. WhatsApp [revisa cada producto](https://faq.whatsapp.com/833697274483076/) antes de mostrarlo.
6. Compartilo: cada producto y el catálogo entero tienen [su link](https://faq.whatsapp.com/487917009931629/) para mandar por chat, estado o mail.

No encontramos una carga de muchos productos juntos dentro de la app. Si ya tenés un catálogo de Meta, se le [puede conectar](https://faq.whatsapp.com/405903568419894).

### Cargar en el catálogo de Meta con planilla
1. Entrá a Commerce Manager con tu cuenta comercial y abrí o creá el catálogo.
2. Bajá [la plantilla](https://www.facebook.com/business/help/1898524300466211) y guardá una copia sin tocar.
3. Pasale la plantilla a la IA. Ella completa las filas y deja la fila 1 como está (MW-99).
4. Subí la planilla vos, en el mismo catálogo.
5. Si aparece un error, copiá el mensaje y pegáselo a la IA.

En la planilla, las fotos y los videos van como links (MW-78). Si tus fotos no están en internet, te conviene cargar a mano.

Meta también puede releer sola una planilla que esté en internet, cada hora, día o semana. Si es de Google Sheets, lee la primera pestaña y el link tiene que estar abierto. Cualquiera que tenga ese link la ve: no pongas datos de clientes ni costos.

### Otras formas
- **A mano:** producto por producto, con foto, título, descripción y precio (MW-06).
- **Con tu tienda conectada:** Shopify, WooCommerce y Wix están en [la lista de Meta](https://www.facebook.com/business/help/365831587397584). Tiendanube no figura ahí.
- **Con el conector oficial de Meta para IA:** es [opcional](https://developers.facebook.com/documentation/mcp). Acá lo usamos solo para [ver los productos](https://developers.facebook.com/documentation/ads-commerce/ads-ai-connectors/ads-mcp-server/ads-mcp-server-tools-catalog-creation-and-management), con permiso de lectura. Meta no publica en qué países anda, y el permiso se puede sacar cuando quieras.

### Antes de cambiar algo que ya está cargado
- Si cambiás el título, la descripción o las fotos, el producto [vuelve a revisión](https://www.facebook.com/business/help/2086567618225367). Con el precio y el stock no pasa.
- No cambies el código propio de un producto cargado (MW-27).

**La IA no entra a tu Facebook, tu Instagram ni tu WhatsApp.** Los [términos de Meta](https://www.facebook.com/legal/terms) prohíben entrar con programas automáticos sin permiso, aunque sea con tu propia sesión. Tampoco te pide la contraseña: cargás vos.

## 5. Orden de los campos en la pantalla

No pudimos ver las pantallas. El orden es el que usamos para entregarte los campos, y puede no ser el de la tuya. De `foto_3` en adelante van en el mismo lugar que `foto_2`.

### Canal whatsapp_business

| orden | campo | en_la_pantalla | en_la_planilla | accion | sale_de |
|---|---|---|---|---|---|
| 1 | foto_1 | sin_confirmar | no_tiene | subir | lista |
| 2 | foto_2 | sin_confirmar | no_tiene | subir | lista |
| 3 | video | sin_confirmar | no_tiene | subir | lista |
| 4 | titulo | sin_confirmar | no_tiene | pegar | lista |
| 5 | pais_de_origen | sin_confirmar | no_tiene | elegir | lista |
| 6 | precio | sin_confirmar | no_tiene | pegar | lista |
| 7 | precio_oferta | sin_confirmar | no_tiene | pegar | lista |
| 8 | descripcion | sin_confirmar | no_tiene | pegar | lista |
| 9 | link_producto | sin_confirmar | no_tiene | pegar | lista |
| 10 | codigo_propio | sin_confirmar | no_tiene | pegar | lista |
| 11 | variantes | sin_confirmar | no_tiene | elegir | lista |

- **`variantes`** queda en la publicación para controlarla: no se carga. Los colores y medidas van en `descripcion` (`MW-31`).

### Canal catalogo_de_meta

| orden | campo | en_la_pantalla | en_la_planilla | accion | sale_de |
|---|---|---|---|---|---|
| 1 | codigo_propio | sin_confirmar | id | pegar | lista |
| 2 | titulo | sin_confirmar | title | pegar | lista |
| 3 | descripcion | sin_confirmar | description | pegar | lista |
| 4 | disponibilidad | sin_confirmar | availability | elegir | lista |
| 5 | condicion | sin_confirmar | condition | elegir | lista |
| 6 | precio | sin_confirmar | price | pegar | lista |
| 7 | link_producto | sin_confirmar | link | pegar | lista |
| 8 | foto_1 | sin_confirmar | image_link | subir | lista |
| 9 | marca | sin_confirmar | brand | pegar | lista |
| 10 | foto_2 | sin_confirmar | additional_image_link | subir | lista |
| 11 | video | sin_confirmar | video[0].url | subir | lista |
| 12 | codigo_de_barras | sin_confirmar | gtin | pegar | lista |
| 13 | codigo_fabricante | sin_confirmar | mpn | pegar | lista |
| 14 | motivo_sin_codigo | sin_confirmar | identifier_exists | elegir | lista |
| 15 | categoria | sin_confirmar | google_product_category | elegir | lista |
| 16 | categoria_propia | sin_confirmar | product_type | pegar | categoria |
| 17 | grupo_de_variantes | sin_confirmar | item_group_id | pegar | codigo_propio |
| 18 | color | sin_confirmar | color | pegar | lista |
| 19 | material | sin_confirmar | material | pegar | lista |
| 20 | talle | sin_confirmar | size | pegar | variantes |
| 21 | estampado | sin_confirmar | pattern | pegar | variantes |
| 22 | otras_opciones | sin_confirmar | additional_variant_attribute | pegar | variantes |
| 23 | genero | sin_confirmar | gender | elegir | lista |
| 24 | edad | sin_confirmar | age_group | elegir | lista |
| 25 | precio_oferta | sin_confirmar | sale_price | pegar | lista |
| 26 | fechas_de_oferta | sin_confirmar | sale_price_effective_date | pegar | otro_fechas_de_oferta |
| 27 | stock | sin_confirmar | quantity_to_sell_on_facebook | pegar | lista |
| 28 | paquete_peso | sin_confirmar | shipping_weight | pegar | lista |
| 29 | visibilidad | sin_confirmar | status | elegir | lista |
| 30 | variantes | sin_confirmar | id, color, size, image_link | elegir | lista |

- **Claves nuevas de esta página:** `grupo_de_variantes`, `categoria_propia`, `talle`, `estampado`, `otras_opciones` y `fechas_de_oferta`.
- **`grupo_de_variantes`** es el `codigo_propio` del producto. Cada variante va en su fila (`MW-30`) y usa en `id` el suyo, el de la tabla `variantes`. Sin variantes, `item_group_id` no va.
- **`identifier_exists`** queda afuera si la marca está puesta (MW-37).
- **`condicion`:** `nuevo` es `new`, `reacondicionado` es `refurbished` y `usado` es `used`.
- **`disponibilidad`:** `en_stock` es `in stock`. Para `a_pedido`, ver MW-61.
- **`talle` y `estampado`** salen de la tabla `variantes`. Si hay uno solo, de `otro_talle` y `otro_estampado`.
- **Las medidas del producto van en la descripción.** `size` es para el talle.
- **`additional_image_link`** lleva todas las fotos extra en una celda, separadas por coma. Los otros videos van en `video[1].url`, `video[2].url` y así.
- **Para la categoría** se usa `google_product_category` o `fb_product_category`.
- **Columnas que no usamos:** `rich_text_description`, porque no se ve en los anuncios, y las etiquetas internas `internal_label` y `custom_label_0` a `custom_label_4`, porque el comprador no las ve.

## 6. Qué no pudimos comprobar

- **El largo máximo del nombre y de la descripción en WhatsApp Business.** Si tu pantalla muestra un número, vale ese.
- **Si el catálogo de Meta deja guardar un producto sin link,** con planilla o a mano, y si acepta un link de WhatsApp en su lugar.
- **En qué países funcionan** el catálogo de WhatsApp, el catálogo de anuncios y el conector de Meta para IA.
- **Los pasos de WhatsApp en el celular.** Leímos los de WhatsApp Web.
- **Los nombres de los botones en castellano,** el del aviso de IA incluido, y el orden de los campos en los dos canales.
- **Si Meta rechaza un producto por no seguir sus guías** de títulos, descripciones y fotos. Las anotamos como obligatorias para ir a lo seguro.
- **Qué disponibilidad corresponde a lo que se fabrica a pedido.**
- **Cómo carga las variantes la app de WhatsApp,** y qué medida de foto pide.
- **Si el tope de productos de WhatsApp** (MW-05) vale también cuando se conecta un catálogo de Meta.
- **Qué ve el comprador cuando un producto está en `archived`.**
- **Si hay que avisar que una foto del catálogo está hecha con IA.** La regla que encontramos habla de publicaciones, reels e historias.
- **Cómo ordena Meta los productos** dentro de una tienda.

**Las reglas de la app WhatsApp Business y las del aviso de IA (`MW-92`, `MW-93` y `MW-96`) se leyeron una sola vez,** el 24-dic-2026. Cuando quisimos comprobarlas con un programa, las páginas llegaron sin el texto.

Para releer la ayuda de Meta puede hacer falta una persona: a algunos programas la página les llega sin el texto.
