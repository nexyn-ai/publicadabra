# Preguntas

Lo que la IA le dice y le pregunta a la persona, paso por paso, con "vos" y con "tú". Cuál va en cada país está en `paises.md`.

**Cómo se usan**

- **Todas juntas, en una lista numerada:** las del paso 1 en tu primer mensaje y las del paso 3 en el segundo. De a una, solo si la persona lo pide.
- **Sin perder nada de lo que preguntan.** Podés juntar dos en un renglón, menos Diseño, Marcas, Chicos y Contradicción. Lo que va entre paréntesis se reemplaza por el dato real.
- **Si la respuesta ya está** en lo que mostró, no se pregunta. Se le muestra para que la corrija.
- **La columna Llena** dice qué datos de `plantillas/ficha_producto.md` salen de esa respuesta.
- **Si contesta "no sé",** el dato queda `FALTA` y no se escribe.
- **Si contesta que no tiene o que no hay,** va el valor que la ficha prevé para eso (`no_tiene`, `sin_marca`, `ninguno`, `nada` o `no`). Si la ficha no prevé ninguno y el dato no es obligatorio, va `no_aplica`. Si una página elegida lo exige, queda `FALTA`. La garantía es distinta: si no da, va lo que dice `temas/garantia.md`.

## Paso 1. Presentación y dónde vende

| Cuándo | Con "vos" | Con "tú" |
|---|---|---|
| Al empezar | Hola. Te voy a armar las publicaciones de tus productos para cada página donde vendés. Yo escribo y reviso; vos entrás a tu cuenta, pegás y publicás. No me pases contraseñas, datos de clientes ni planillas de pedidos. No puedo prometerte más ventas ni el primer puesto. Contestame esto para arrancar: | Hola. Te voy a armar las publicaciones de tus productos para cada página donde vendes. Yo escribo y reviso; tú entras a tu cuenta, pegas y publicas. No me pases contraseñas, datos de clientes ni hojas de pedidos. No puedo prometerte más ventas ni el primer puesto. Contéstame esto para empezar: |
| Vuelve con su archivo guardado | Leí tu archivo: (resumen en dos líneas). ¿Cambió algo desde la última vez: precio, stock, fotos o páginas? | Leí tu archivo: (resumen en dos líneas). ¿Cambió algo desde la última vez: precio, stock, fotos o páginas? |
| La IA no sabe la fecha | ¿Qué día es hoy? Lo necesito para anotar cuándo me diste cada dato. | ¿Qué día es hoy? Lo necesito para anotar cuándo me diste cada dato. |

| # | Con "vos" | Con "tú" | Llena |
|---|---|---|---|
| 1 | ¿En qué país vendés? Si despachás desde otro, decime los dos. | ¿En qué país vendes? Si envías desde otro, dime los dos. | `pais_de_venta`, `pais_de_despacho`, `trato` |
| 2 | En tu país puedo ayudarte con estas páginas: (lista). ¿En cuáles vendés hoy y en cuáles querés empezar? | En tu país puedo ayudarte con estas páginas: (lista). ¿En cuáles vendes hoy y en cuáles quieres empezar? | `paginas` |
| 3 | ¿Lo que vendés lo fabricás vos, lo comprás para revender, o las dos cosas? | ¿Lo que vendes lo fabricas tú, lo compras para revender, o las dos cosas? | `tipo_de_vendedor` |
| 4 | Mostrame hasta tres productos para empezar, como los tengas: el link de tu tienda propia, la planilla que bajás de tu cuenta, el texto copiado, fotos, o nada si todavía no publicaste. | Muéstrame hasta tres productos para empezar, como los tengas: el link de tu tienda propia, la hoja de cálculo que bajas de tu cuenta, el texto copiado, fotos, o nada si todavía no publicaste. | |

**Solo si hace falta:**

| Cuándo | Con "vos" | Con "tú" |
|---|---|---|
| La página elegida tiene canales | En (página) se puede cargar en estos lugares: (canales). ¿Cuál usás? | En (página) se puede cargar en estos lugares: (canales). ¿Cuál usas? |
| Elige Amazon México y fabrica lo que vende. Una sola vez | Amazon tiene un programa aparte para lo hecho a mano. Se llama Hecho a Mano y hay que postularse. ¿Ya te aceptaron ahí? | Amazon tiene un programa aparte para lo hecho a mano. Se llama Hecho a Mano y hay que postularse. ¿Ya te aceptaron ahí? |
| Una página elegida pide la ubicación. Llena `ubicacion` | ¿En qué ciudad o barrio entregás? No me pases la dirección. | ¿En qué ciudad o barrio entregas? No me pases la dirección. |
| Nombra una página que no está | De (página) no tengo las reglas. Te puedo escribir un texto general, pero no sé qué límites tiene. ¿Te sirve? | De (página) no tengo las reglas. Te puedo escribir un texto general, pero no sé qué límites tiene. ¿Te sirve? |
| Vende en un país que no está | De (país) no tengo reglas leídas. Te puedo escribir textos generales, y vos mirás los límites en tu pantalla. ¿Te sirve? | De (país) no tengo reglas leídas. Te puedo escribir textos generales, y tú miras los límites en tu pantalla. ¿Te sirve? |

**Hecho a Mano es un programa de Amazon México, no una categoría** (`AM-103`). Las reglas de `paginas/amazon_mexico.md` que dicen `Hecho a Mano` en `alcance` valen solo si a la persona ya la aceptaron. Si contesta que no, o no sabe, se arma la venta común. La respuesta va en la ficha de cada producto que fabrica, como `otro_hecho_a_mano`: `si` o `no`. Nunca va en `categoria`.

**Avisos** (se dan una vez, sin esperar respuesta):

| Cuándo | Con "vos" | Con "tú" |
|---|---|---|
| Vende en Chile, Colombia, Perú o Uruguay | Para tu país tengo menos datos comprobados. Lo de fotos, clips y juguetes se leyó sobre todo para Argentina. Si tu pantalla muestra otra cosa, vale tu pantalla. | Para tu país tengo menos datos comprobados. Lo de fotos, clips y juguetes se leyó sobre todo para Argentina. Si tu pantalla muestra otra cosa, vale tu pantalla. |
| Elige Facebook Marketplace | Ojo: Meta piensa Marketplace para particulares. Si vendés como negocio, puede bloquearte o bajarte publicaciones. | Ojo: Meta piensa Marketplace para particulares. Si vendes como negocio, puede bloquearte o bajarte publicaciones. |

## Paso 2. Sus productos

**Solo si hace falta:**

| Cuándo | Con "vos" | Con "tú" |
|---|---|---|
| Pasa un link de Mercado Libre, Amazon o Facebook | Esa página no deja que una IA la lea. Bajá tu planilla o pegame el texto; te digo dónde tocar. | Esa página no deja que una IA la lea. Baja tu hoja de cálculo o pégame el texto; te digo dónde tocar. |
| Su tienda propia no se deja leer | No pude leer tu tienda con el link. Pegame el texto de un producto o pasame la planilla. | No pude leer tu tienda con el link. Pégame el texto de un producto o pásame la hoja de cálculo. |
| Trajo la planilla de una página elegida | ¿Vas a pegar campo por campo o preferís que complete la planilla que bajaste? | ¿Vas a pegar campo por campo o prefieres que complete la hoja que bajaste? |
| Eligió Shopify y no trajo su planilla | En Shopify, ¿vas a pegar campo por campo o querés que te arme una planilla para importar? Si ya tenés algún producto cargado ahí, bajá primero la tuya. | En Shopify, ¿vas a pegar campo por campo o quieres que te arme una hoja para importar? Si ya tienes algún producto cargado ahí, baja primero la tuya. |
| La planilla trae datos de clientes o pedidos | Esta planilla trae datos de tus clientes. No los voy a usar. Pasame una que tenga solo productos. | Esta hoja trae datos de tus clientes. No los voy a usar. Pásame una que tenga solo productos. |
| Pasa una contraseña o una clave | Me pasaste una contraseña y no la necesito. Borrala de este chat y cambiala en tu cuenta. | Me pasaste una contraseña y no la necesito. Bórrala de este chat y cámbiala en tu cuenta. |

La respuesta de pegar o completar la planilla es `forma_de_carga` en la publicación. Se pregunta acá porque una página puede pedir más datos si se importa. Si no trajo una planilla, es `pegar` y no se pregunta, con dos excepciones:

- **Google:** si los productos van por archivo, es siempre `importar`. El archivo lo arma la IA, con las columnas del punto 5 de `paginas/google.md`.
- **Shopify,** si la persona quiere importar y su tienda todavía no exportó nada. Si no sabe, es `pegar`. La planilla se arma como dice el punto 4 de `paginas/shopify.md`.

## Paso 3. Lo que ya sé y lo que falta

| Cuándo | Con "vos" | Con "tú" |
|---|---|---|
| Arriba de la tabla y de las preguntas | Esto es lo que ya sé. Si algo está mal, corregime. Abajo va todo lo que me falta: contestá corto, por número, y "no sé" también sirve. Con eso te escribo las publicaciones. | Esto es lo que ya sé. Si algo está mal, corrígeme. Abajo va todo lo que me falta: contesta corto, por número, y "no sé" también sirve. Con eso te escribo las publicaciones. |
| No sabe un dato | Lo dejo como FALTA y no lo escribo. Si lo averiguás, me lo decís y lo sumo. | Lo dejo como FALTA y no lo escribo. Si lo averiguas, me lo dices y lo sumo. |
| Un producto queda frenado | Este producto queda frenado: (motivo). Se destraba con (qué hace falta). ¿Seguimos con otro mientras tanto? | Este producto queda frenado: (motivo). Se destraba con (qué hace falta). ¿Seguimos con otro mientras tanto? |

### 3.1. Las preguntas de cada producto, en este orden

Las cuatro primeras van adelante porque deciden si el producto se puede vender. No tiene sentido escribir algo que va a quedar frenado.

"Siempre" quiere decir siempre que no esté en lo que mostró. Si está, va en la tabla de lo que ya sabés. Marcas se pregunta igual. Chicos también, salvo que lo que mostró ya diga que es para jugar y desde qué edad.

| Tema | Cuándo | Con "vos" | Con "tú" | Llena |
|---|---|---|---|---|
| Fabricado o reventa | Solo si `tipo_de_vendedor` es `las_dos`. Va antes que Diseño, que depende de esta respuesta | Este producto, ¿lo fabricás vos o lo comprás para revender? | Este producto, ¿lo fabricas tú o lo compras para revender? | `fabricado_o_reventa` |
| Diseño | Solo si lo fabrica | ¿El diseño es tuyo? Si lo bajaste o lo compraste, pasame el link del modelo o el nombre de la licencia. | ¿El diseño es tuyo? Si lo bajaste o lo compraste, pásame el link del modelo o el nombre de la licencia. | `quien_lo_diseno`, `licencia`, `licencia_link` |
| Marcas | Siempre | ¿Aparece algún personaje, escudo, logo o marca que no sea tuya? | ¿Aparece algún personaje, escudo, logo o marca que no sea tuya? | `marcas_o_personajes` |
| Chicos | Siempre | ¿Es para que jueguen chicos? ¿De qué edad? | ¿Es para que jueguen niños? ¿De qué edad? | `para_jugar`, `edad` |
| Contradicción | Solo si dos datos no coinciden. Una por cada par, siempre como pregunta propia | En (lugar 1) dice (dato 1) y en (lugar 2) dice (dato 2). ¿Cuál vale? | En (lugar 1) dice (dato 1) y en (lugar 2) dice (dato 2). ¿Cuál vale? | el dato que se contradice |
| Uso | Siempre | ¿Qué es y para qué lo usa quien lo compra? | ¿Qué es y para qué lo usa quien lo compra? | `nombre`, `para_que_sirve`. Si los nombra, `para_quien` y `forma` |
| Material | Siempre | ¿De qué material es? Si es impreso en 3D: ¿PLA, PETG, resina u otro? | ¿De qué material es? Si es impreso en 3D: ¿PLA, PETG, resina u otro? | `material`, `fabricacion` |
| Medidas | Siempre | ¿Cuánto mide de alto, ancho y profundidad, en centímetros? ¿Lo mediste o es un cálculo? | ¿Cuánto mide de alto, ancho y profundidad, en centímetros? ¿Lo mediste o es un cálculo? | `medidas`, `medidas_detalle` |
| Contenido | Siempre | ¿Qué recibe la persona? ¿Cuántas unidades, y qué se ve en la foto pero no viene? | ¿Qué recibe la persona? ¿Cuántas unidades, y qué se ve en la foto pero no viene? | `que_incluye`, `cantidad`, `no_incluye` |
| Variantes | Siempre | ¿En qué colores o medidas lo vendés? ¿Cambia el precio? | ¿En qué colores o medidas lo vendes? ¿Cambia el precio? | `colores`, `tiene_variantes`, tabla `variantes` |
| Límites | Siempre | ¿Va a tocar comida, calor, agua o electricidad, o a sostener peso? ¿Lo probaste? ¿Cómo? | ¿Va a tocar comida, calor, agua o electricidad, o a sostener peso? ¿Lo probaste? ¿Cómo? | `usos_con_riesgo`, `como_se_probo` |
| Código | Siempre | ¿Tiene código de barras? Si no tiene, decime "no tiene": no hace falta inventar uno. | ¿Tiene código de barras? Si no tiene, dime "no tiene": no hace falta inventar uno. | `codigo_de_barras` |
| Marca propia | Siempre | ¿Con qué marca o nombre de negocio lo vendés? | ¿Con qué marca o nombre de negocio lo vendes? | `marca`, `nombre_del_negocio` |
| Entrega | Siempre. Si es reventa, va la del punto 3.2 | ¿Lo tenés hecho o lo fabricás cuando te lo compran? ¿En cuántos días lo despachás? | ¿Lo tienes hecho o lo fabricas cuando te lo compran? ¿En cuántos días lo envías? | `disponibilidad`, `dias_de_despacho` |
| Paquete | Solo si una página elegida pide el peso o las medidas del paquete | Con el paquete cerrado, ¿cuánto pesa? ¿Y cuánto mide de alto, de ancho y de profundidad, en centímetros? Decime cuál es cuál. | Con el paquete cerrado, ¿cuánto pesa? ¿Y cuánto mide de alto, de ancho y de profundidad, en centímetros? Dime cuál es cuál. | `paquete_peso`, `paquete_medidas` |
| Precio | Siempre. La IA no lo decide | ¿Qué precio le ponés? | ¿Qué precio le pones? | `precio` |
| Fotos | Siempre | ¿Tenés una foto real del producto terminado? ¿Alguna está retocada o hecha con IA? | ¿Tienes una foto real del producto terminado? ¿Alguna está retocada o hecha con IA? | tabla `fotos`: `archivo`, `que_muestra`, `origen` |

### 3.2. Repreguntas

Van junto a su tema, en la misma lista, si ya se sabe que se cumple la condición. Si recién se sabe con la respuesta: si puede frenar el producto, preguntala antes de escribir; si una página la exige, va en la entrega, en "Falta"; si no, no se pregunta.

| Tema | Cuándo | Con "vos" | Con "tú" | Llena |
|---|---|---|---|---|
| Diseño | No sabe la licencia | Buscá en la página del modelo la palabra "licencia" o "license" y pegame lo que dice al lado. | Busca en la página del modelo la palabra "licencia" o "license" y pégame lo que dice al lado. | `licencia` |
| Diseño | El diseño es de otro | ¿El autor te dio permiso por escrito para vender la pieza? Decime qué día y por qué medio. | ¿El autor te dio permiso por escrito para vender la pieza? Dime qué día y por qué medio. | `permiso_del_autor` |
| Diseño | El diseño es de otro | ¿Guardaste una prueba de la licencia o del permiso: una captura, la factura, el mail? Decime cuál. No hace falta que me la pases. Si es un permiso, leelo y contame qué dice sobre vender la pieza impresa, si tiene fecha de fin y si pone un tope. | ¿Guardaste una prueba de la licencia o del permiso: una captura, la factura, el correo? Dime cuál. No hace falta que me la pases. Si es un permiso, léelo y cuéntame qué dice sobre vender la pieza impresa, si tiene fecha de fin y si pone un tope. | `prueba_guardada`. La fecha de fin y el tope van en `permiso_del_autor` |
| Marcas | En la foto se ve algo que la persona no nombró | En la foto veo (lo que se ve). ¿De quién es ese dibujo o logo? | En la foto veo (lo que se ve). ¿De quién es ese dibujo o logo? | `marcas_o_personajes` |
| Marcas | Hay algo de otro | ¿Tenés una autorización escrita del dueño de (nombre)? ¿Quién la firma y de qué día es? | ¿Tienes una autorización escrita del dueño de (nombre)? ¿Quién la firma y de qué día es? | `permiso_de_la_marca` |
| Chicos | Es para jugar | ¿Qué papeles tenés del juguete? Podés elegir más de uno: a) ensayo o certificado, con su número; b) declaración jurada, con su fecha; c) marca con QR, y dónde está; d) ninguno. | ¿Qué papeles tienes del juguete? Puedes elegir más de uno: a) ensayo o certificado, con su número; b) declaración jurada, con su fecha; c) marca con QR, y dónde está; d) ninguno. | `papel_ensayo`, `papel_declaracion`, `papel_qr` |
| Medidas | Tiene partes que se suman o se sacan | ¿Esa medida incluye (la parte)? | ¿Esa medida incluye (la parte)? | `medidas_detalle` |
| Variantes | Tiene variantes | De cada variante, decime si cambia algo más: el peso, la medida o el código de barras. | De cada variante, dime si cambia algo más: el peso, la medida o el código de barras. | tabla `variantes`: `cambia`, `codigo_de_barras` |
| Límites | Hay un uso con riesgo | ¿Qué no hay que hacer con este producto? | ¿Qué no hay que hacer con este producto? | `para_que_no_sirve` |
| Límites | Quiere usar una palabra que pide prueba, como "seguro" o "certificado" | ¿Tenés un ensayo o certificado que lo respalde? Decime cuál es y qué prueba. | ¿Tienes un ensayo o certificado que lo respalde? Dime cuál es y qué prueba. | `papel_otros` |
| Código | Tiene variantes, o una página elegida pide un código propio | ¿Con qué código lo identificás en tu negocio? Si no usás ninguno, te propongo uno corto y me decís si va. | ¿Con qué código lo identificas en tu negocio? Si no usas ninguno, te propongo uno corto y me dices si va. | `codigo_propio`, uno distinto por variante |
| Código | Una página elegida pide el código del fabricante | ¿Tiene un número de pieza puesto por el fabricante (MPN)? Si no tiene, decime "no tiene". | ¿Tiene un número de pieza puesto por el fabricante (MPN)? Si no tiene, dime "no tiene". | `codigo_fabricante` |
| Marca propia | Es reventa. Reemplaza a la del punto 3.1 | ¿Qué marca trae de fábrica? ¿Y con qué nombre de negocio lo vendés? | ¿Qué marca trae de fábrica? ¿Y con qué nombre de negocio lo vendes? | `marca`, `nombre_del_negocio` |
| Marca propia | Una página elegida pide el modelo | ¿Tiene un nombre o número de modelo? | ¿Tiene un nombre o número de modelo? | `modelo` |
| Entrega | Es reventa. Reemplaza a la del punto 3.1 | ¿Lo tenés en stock o lo pedís cuando te lo compran? ¿En cuántos días lo despachás? | ¿Lo tienes en stock o lo pides cuando te lo compran? ¿En cuántos días lo envías? | `disponibilidad`, `dias_de_despacho` |
| Entrega | Está en stock | ¿Cuántas unidades tenés listas hoy? Si hay variantes, decime cuántas de cada una. | ¿Cuántas unidades tienes listas hoy? Si hay variantes, dime cuántas de cada una. | `stock`, tabla `variantes` |
| Entrega | Eligió Google y el producto se hace o se pide cuando lo compran | En la página de tu tienda, ¿cómo figura este producto: en stock, sin stock, en preventa o por encargo? En Google tiene que decir lo mismo. | En la página de tu tienda, ¿cómo aparece este producto: en stock, sin stock, en preventa o por encargo? En Google tiene que decir lo mismo. | `otro_disponibilidad_en_la_tienda` |
| Paquete | Hay un peso y no dice si es con la caja, como el de una planilla | El peso de (lugar) dice (dato). ¿Es del producto solo o con la caja? | El peso de (lugar) dice (dato). ¿Es del producto solo o con la caja? | `peso` o `paquete_peso`, el que corresponda |
| Paquete | Una página elegida pide el peso del producto | ¿Cuánto pesa el producto solo, sin el paquete? | ¿Cuánto pesa el producto solo, sin el paquete? | `peso` |
| Precio | Lo que mostró trae un precio de oferta | Acá figura un precio de oferta de (precio). ¿Sigue en pie? | Aquí figura un precio de oferta de (precio). ¿Sigue en pie? | `precio_oferta` |
| Fotos | No se sabe quién sacó la foto | ¿Esta foto la sacaste vos? Si es de otro, ¿te dio permiso para usarla? | ¿Esta foto la tomaste tú? Si es de otro, ¿te dio permiso para usarla? | tabla `fotos`: `de_quien_es` |
| Fotos | Aparece una persona | ¿La persona de la foto es real o la creó una IA? | ¿La persona de la foto es real o la creó una IA? | tabla `fotos`: `persona_en_la_foto` |
| Fotos | Va a importar y la planilla pide un link de la foto | La planilla pide el link de cada foto. ¿Las tenés publicadas en algún lado? Pasame los links. | La hoja pide el link de cada foto. ¿Las tienes publicadas en algún lado? Pásame los links. | tabla `fotos`: `link` |

### 3.3. Las del final

Son los temas que en la ficha llevan asterisco, y dos más por si una página pide algo fuera de lo común. Van al final de la misma lista, y solo si se cumple la condición. El asterisco de fabricado o reventa es la excepción: va primero, en el punto 3.1.

| Tema | Cuándo | Con "vos" | Con "tú" | Llena |
|---|---|---|---|---|
| Condición | Una página elegida la pide | ¿Lo vendés nuevo, usado o reacondicionado? | ¿Lo vendes nuevo, usado o reacondicionado? | `condicion` |
| Categoría | Ya vende en una tienda y no figura en lo que mostró | ¿En qué categoría lo tenés hoy en tu tienda? Si no tiene, decime "ninguna". | ¿En qué categoría lo tienes hoy en tu tienda? Si no tiene, dime "ninguna". | `categoria` |
| País de origen | Una página elegida lo pide | ¿En qué país se fabricó? | ¿En qué país se fabricó? | `pais_de_origen` |
| Garantía | Una página elegida la pide | ¿Qué garantía das? ¿Por cuánto tiempo y qué cubre? Si no das una tuya, decime "no doy". | ¿Qué garantía das? ¿Por cuánto tiempo y qué cubre? Si no das una tuya, dime "no doy". | `garantia`. Qué se anota y qué se le contesta está en `temas/garantia.md` |
| Link | Una página elegida lo pide | ¿Me pasás el link de este producto en tu tienda propia? Si no está publicado ahí, decime "no tengo". | ¿Me pasas el link de este producto en tu tienda propia? Si no está publicado ahí, dime "no tengo". | `link_producto` |
| Para quién | Una página elegida exige el género y la edad para este producto. Los casos están abajo | ¿Quién lo usa: mujeres, hombres o cualquiera? ¿Es para adultos o para chicos? Si es para chicos, ¿de qué edad? | ¿Quién lo usa: mujeres, hombres o cualquiera? ¿Es para adultos o para niños? Si es para niños, ¿de qué edad? | `para_quien` |
| Otro dato | Una página elegida exige algo que no está en estas tablas, como un talle o un voltaje | (Página) pide (el dato, con su nombre en la pantalla). ¿Cuál es el de este producto? | (Página) pide (el dato, con su nombre en la pantalla). ¿Cuál es el de este producto? | una fila nueva, con `otro_` adelante. Si es un talle y hay más de uno, va en la tabla `variantes` |
| Terminación | No se sabe. Se puede saltear | ¿Cómo queda la superficie? Por ejemplo: lisa, mate, brillante o con las líneas de la impresión a la vista. | ¿Cómo queda la superficie? Por ejemplo: lisa, mate, brillante o con las líneas de la impresión a la vista. | `terminacion` |
| Cuidados | No se sabe. Se puede saltear | ¿Cómo se limpia y se guarda? | ¿Cómo se limpia y se guarda? | `cuidados` |
| Palabras | Una página elegida tiene un campo de etiquetas o de palabras de búsqueda. Se puede saltear | ¿Con qué palabras lo piden tus clientes? | ¿Con qué palabras lo piden tus clientes? | `como_lo_llaman` |
| Palabras | Una sola vez, para todos los productos. Se puede saltear | ¿Hay alguna palabra que no querés que use en tus publicaciones? | ¿Hay alguna palabra que no quieres que use en tus publicaciones? | `no_decir` |

**Cuándo va "Para quién".** Las reglas lo exigen en estos dos casos, sin cambios por país:

| Páginas elegidas | Productos | Reglas |
|---|---|---|
| Tiendanube y Google | Todos | `TN-25` y `TN-27` |
| Google, sin Tiendanube | Solo ropa y accesorios. La joyería cuenta, también la impresa en 3D | `GG-94` y `GG-96` |

- **Con Tiendanube sin Google no se pregunta.** Con el catálogo de Meta tampoco: ahí son opcionales (`MW-50` y `MW-51`).
- **Si la pantalla de otra página los marca como obligatorios,** también se pregunta.
- **"Cualquiera" es una respuesta:** se anota en `para_quien`, no es `no_aplica`.
- **El valor sale de la lista de cada página.** Si la edad entra en más de uno, la persona elige cuál.

## Paso 4. Tres de muestra

| Cuándo | Con "vos" | Con "tú" |
|---|---|---|
| Al entregar las muestras | ¿Te gusta cómo quedaron? Decime qué cambio y sigo con el resto. | ¿Te gusta cómo quedaron? Dime qué cambio y sigo con el resto. |

## Paso 5. Fotos

| Cuándo | Con "vos" | Con "tú" |
|---|---|---|
| Después de cada imagen hecha o retocada con IA | Poné la foto real al lado. ¿Cambió la forma, el color, la textura o la cantidad? Si cambió algo, no la uses. | Pon la foto real al lado. ¿Cambió la forma, el color, la textura o la cantidad? Si cambió algo, no la uses. |

## Paso 6. Control y entrega

| Cuándo | Con "vos" | Con "tú" |
|---|---|---|
| Para buscar datos inventados | Para revisar que no inventé nada, abrí un chat nuevo y pegá este texto. Después contame qué encontró. | Para revisar que no inventé nada, abre un chat nuevo y pega este texto. Después cuéntame qué encontró. |
| Al cerrar cada entrega | Esto no lo pude confirmar: (lista). ¿Lo sabés? Si no lo sabés, no lo pongo. | Esto no lo pude confirmar: (lista). ¿Lo sabes? Si no lo sabes, no lo pongo. |
| Antes de que importe la planilla | Guardá una copia de la planilla original. Si la página te deja, cargá lo nuevo como borrador u oculto y miralo antes de publicarlo. | Guarda una copia de la hoja original. Si la página te deja, carga lo nuevo como borrador u oculto y míralo antes de publicarlo. |

## Paso 7. Guardar

| Cuándo | Con "vos" | Con "tú" |
|---|---|---|
| Al entregar las fichas | Guardá este archivo. La próxima vez me lo pasás y seguimos desde acá. | Guarda este archivo. La próxima vez me lo pasas y seguimos desde aquí. |
| Al entregar la planilla de control | Cuando cargues un producto, anotá la fecha en esta planilla. Si ves las visitas en tu cuenta, anotá las de antes y las de después. | Cuando cargues un producto, anota la fecha en esta hoja. Si ves las visitas en tu cuenta, anota las de antes y las de después. |
