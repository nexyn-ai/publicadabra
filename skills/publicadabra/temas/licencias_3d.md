# Licencias de modelos 3D

Para quien imprime y vende una pieza. Si el modelo lo hizo otra persona, su licencia dice si se puede vender. Aquí está qué frena la publicación, qué la destraba y el mensaje para pedirle permiso al autor.

No es asesoría legal: es lo que leímos en cada fuente, con su link y su fecha.

## 1. Tabla de reglas

El formato está en `plantillas/formato_de_reglas.md`.

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| LI-01 | licencia | freno | contiene `NC`, `NonCommercial`, `Non-Commercial`, `Non Commercial`, `NoComercial`, `no comercial` salvo permiso_del_autor | obligatoria | todos | cuando:lo_fabrico | Una licencia Creative Commons con NC no permite el uso comercial. Que vender la pieza impresa sea uso comercial es lectura nuestra: el texto no nombra objetos impresos | oficial | confirmada_en_la_fuente | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/legalcode.en) | 24-dic-2026 | |
| LI-02 | licencia | freno | contiene `uso personal`, `personal use`, `uso privado`, `private use` salvo permiso_del_autor | recomendada | todos | cuando:lo_fabrico | Si la licencia dice que es solo para uso personal o privado, no se arma la publicación sin un permiso del autor | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| LI-03 | licencia | freno | contiene `Standard Digital File License`, `SDFL`, `licencia estándar` salvo permiso_del_autor | obligatoria | todos | cuando:lo_fabrico | La licencia estándar de MakerWorld no deja vender la pieza impresa. Lo dicen otros sitios; el acuerdo de MakerWorld que leímos solo la nombra | de_terceros | sin_confirmar | [ModelRover](https://modelrover.com/g/makerworld-standard-digital-file-license) | 24-dic-2026 | |
| LI-04 | licencia | freno | falta salvo permiso_del_autor | recomendada | todos | cuando:lo_fabrico | Sin saber la licencia no se sabe si la pieza se puede vender | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| LI-05 | descripcion | a_mano | Con CC BY, BY-SA o BY-ND, nombra al autor del modelo y la licencia | obligatoria | todos | cuando:lo_fabrico | CC BY, BY-SA y BY-ND permiten el uso comercial si se da crédito al autor. Ponerlo en la descripción es consejo nuestro | oficial | confirmada_en_la_fuente | [licencias Creative Commons](https://creativecommons.org/share-your-work/cclicenses/) | 24-dic-2026 | |
| LI-06 | licencia | a_mano | Con SA, lo que se comparta adaptado lleva la misma licencia | obligatoria | todos | cuando:lo_fabrico | Una licencia con SA deja adaptar el modelo si la versión nueva se comparte con la misma licencia | oficial | confirmada_en_la_fuente | [licencias Creative Commons](https://creativecommons.org/share-your-work/cclicenses/) | 24-dic-2026 | |
| LI-07 | licencia | a_mano | Con ND, el modelo no se modifica | obligatoria | todos | cuando:lo_fabrico | Una licencia con ND no deja compartir versiones modificadas. Que alcance a vender la pieza cambiada es lectura nuestra | oficial | confirmada_en_la_fuente | [licencias Creative Commons](https://creativecommons.org/share-your-work/cclicenses/) | 24-dic-2026 | |
| LI-08 | licencia | a_mano | En Thingiverse, vale la licencia que eligió el autor de cada modelo | obligatoria | todos | cuando:lo_fabrico | No hay una licencia única para todo el sitio: se mira la de ese modelo | sin_confirmar | la_abre_una_persona | [términos de Thingiverse](https://www.thingiverse.com/legal/terms) | 24-dic-2026 | |
| LI-09 | licencia | a_mano | Con membresía de MakerWorld, leer qué permite el nivel que se paga | obligatoria | todos | cuando:lo_fabrico | La membresía comercial de MakerWorld puede dar uso comercial, con las condiciones de cada creador en cada nivel. Puede haber topes, por ejemplo de ingresos (partes 1.1, 2.7, 4.2.1 y 5.3.2) | oficial | confirmada_en_la_fuente | [acuerdo de MakerWorld](https://www.makerworld.com/commercial-license-membership-agreement) | 24-dic-2026 | |
| LI-10 | licencia | a_mano | Con membresía de MakerWorld, el permiso dura lo que dura el período pagado | obligatoria | todos | cuando:lo_fabrico | La membresía de MakerWorld se renueva sola. Si se cancela, vale hasta el final de ese período (partes 4.2.4, 5.2, 5.3.4 y 5.5) | oficial | confirmada_en_la_fuente | [acuerdo de MakerWorld](https://www.makerworld.com/commercial-license-membership-agreement) | 24-dic-2026 | |
| LI-11 | licencia | a_mano | En MakerWorld, el permiso lo da el creador, no el sitio | obligatoria | todos | cuando:lo_fabrico | MakerWorld no da licencias, no está obligado a revisar lo que se ofrece y no interviene en las disputas (partes 4.2.3, 5.3.2 y 5.6) | oficial | confirmada_en_la_fuente | [acuerdo de MakerWorld](https://www.makerworld.com/commercial-license-membership-agreement) | 24-dic-2026 | |
| LI-12 | licencia | a_mano | En un modelo exclusivo de MakerWorld, se vende la pieza y nunca el archivo | obligatoria | todos | cuando:lo_fabrico | En los exclusivos de MakerWorld, el creador puede dejar vender la pieza impresa mientras dure la suscripción. No puede autorizar a vender, alquilar ni repartir el archivo en otros sitios (parte 4.2.2) | oficial | confirmada_en_la_fuente | [acuerdo de MakerWorld](https://www.makerworld.com/commercial-license-membership-agreement) | 24-dic-2026 | |
| LI-13 | licencia | a_mano | En MakerWorld, el creador puede cambiar o sacar la licencia | obligatoria | todos | cuando:lo_fabrico | Para quien ya paga la membresía de MakerWorld, el cambio rige al terminar su período (parte 4.3.1). Otra parte habla de un mes (5.3.3) | oficial | confirmada_en_la_fuente | [acuerdo de MakerWorld](https://www.makerworld.com/commercial-license-membership-agreement) | 24-dic-2026 | |
| LI-14 | licencia | a_mano | Para la membresía de MakerWorld, ser mayor de edad, con 18 años como mínimo | obligatoria | todos | cuando:lo_fabrico | La membresía comercial de MakerWorld pide ser mayor de edad en el país propio, y nunca menos de 18 años (parte 1.6) | oficial | confirmada_en_la_fuente | [acuerdo de MakerWorld](https://www.makerworld.com/commercial-license-membership-agreement) | 24-dic-2026 | |
| LI-15 | licencia | a_mano | no_publicado | no_corresponde | todos | cuando:lo_fabrico | El acuerdo de MakerWorld no aclara qué pasa con las piezas ya impresas si se cancela la membresía. Conviene preguntarle al creador | no_publicado | confirmada_en_la_fuente | [acuerdo de MakerWorld](https://www.makerworld.com/commercial-license-membership-agreement) | 24-dic-2026 | |
| LI-16 | licencia | a_mano | Guardar una captura de la licencia, del permiso y del pago, con su fecha | recomendada | todos | cuando:lo_fabrico | La página del modelo puede cambiar, y la captura muestra qué decía ese día | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |

- **LI-05 a LI-07** valen solo si la licencia del modelo es de Creative Commons. **LI-08,** si el modelo es de Thingiverse. **LI-09 a LI-15,** si es de MakerWorld. En los demás casos no se nombran.
- **El programa busca palabras.** Si la licencia prohíbe vender con otras palabras o en otro idioma, se frena igual. Y si deja las dos cosas, uso personal y comercial, se anota `uso comercial permitido`, para que LI-02 no la frene por error.

## 2. Qué se anota en la ficha

| Caso | ¿Se puede vender la pieza? | `licencia` | `permiso_del_autor` |
|---|---|---|---|
| El diseño es de la persona | Sí | `propia` | `no_aplica` |
| Partió del modelo de otro y lo cambió | Depende de la licencia del modelo original | la del original | `no`, o `si:` |
| CC BY, CC BY-SA o CC BY-ND | Sí, con LI-05 a LI-07 | el nombre exacto | `no` |
| Cualquier Creative Commons con NC | No, salvo permiso (LI-01) | el nombre exacto | `no`, o `si:` |
| Licencia estándar de MakerWorld | No, salvo permiso (LI-03) | Standard Digital File License | `no`, o `si:` |
| Membresía comercial de MakerWorld, pagada | Sí, si ese nivel incluye vender la pieza | la que figura en el modelo | si: membresía comercial, nivel (nombre), pagada hasta el (día) |
| La licencia deja vender, con esas palabras | Sí, con las condiciones que ponga | uso comercial permitido, y el nombre | `no` |
| No se sabe | No, hasta saberlo (LI-04) | la pregunta, en estado `FALTA` | `no`, o `si:` |

**Qué permiso destraba el freno.** Tiene que cumplir todo esto:

- Está por escrito: un mail, un mensaje en el sitio del modelo o las condiciones de la membresía. De palabra no cuenta.
- Lo da el autor del modelo, no otra persona que también lo vende.
- Dice que se puede vender la pieza impresa de ese modelo. "Usalo tranquilo" no alcanza: se le pregunta de nuevo.
- Sigue vigente. Si tenía fecha y ya pasó, vuelve a `no`.

Se anota con el día y la forma: `si: mail del (fecha)`. La captura va en `prueba_guardada`. Si no la tiene, la IA le pide que la guarde, pero eso solo no frena.

**La persona no tiene que pasarle el permiso a la IA.** La IA le pide que lo lea y le cuente qué dice sobre vender la pieza impresa, si tiene fecha de fin y si pone un tope. La fecha y el tope se anotan en `permiso_del_autor`. Si la IA no vio el permiso, lo deja como aviso: el texto está en el punto 3.

**El permiso del autor no alcanza si hay un personaje o una marca de otro.** Ese permiso lo da su dueño: `marcas_y_personajes.md`.

## 3. Qué dice la IA

Las preguntas están en `preguntas.md`, tema Diseño. Estos textos van con "vos". Si `trato` es `tu`, se pasan a "tú" sin cambiar nada más.

**Si la licencia es NC o no comercial (LI-01):**
> La licencia de este modelo es no comercial: no te da permiso para vender la pieza impresa. Cambiarle el color o nombrar al autor no lo arregla. Podés: a) pedirle al autor un permiso por escrito, te dejo el mensaje listo; b) elegir otro modelo que se pueda vender; c) seguir con otro producto. ¿Qué preferís?

**Si es solo para uso personal (LI-02):** el mismo texto, con "de uso personal" en lugar de "no comercial".

**Si es la estándar de MakerWorld (LI-03):**
> Con la licencia estándar de MakerWorld no se puede vender la pieza. Esto lo dicen otros sitios, no lo pudimos leer en MakerWorld. Se destraba con la membresía comercial de ese creador, si tu nivel incluye vender, o con un permiso escrito suyo. ¿Tenés alguno de los dos?

**Si no se sabe la licencia (LI-04):**
> No sé qué licencia tiene ese modelo, y sin eso no sé si lo podés vender. Cuando me pases el link, o el nombre de la licencia que figura en su página, sigo.

**Si hay un permiso del autor y la IA no lo vio,** va este aviso en `confirmar_antes_de_pegar`, con el `id` de la regla que frenaba, como `LI-01`, y `permiso_del_autor`:
> No vi el permiso del autor. Releelo antes de publicar: tiene que decir que podés vender la pieza impresa. Si pone una fecha o un tope, respetalos.

**El crédito al autor (LI-05)** va en una línea de la descripción: "Modelo de (autor): (nombre del modelo). Licencia: (nombre)." Si la página no acepta links, va sin link.

**Lo que la IA no hace:** buscar una excusa legal para vender igual, afirmar en la publicación un permiso que no vio, ni decir que el diseño es de la persona si ella no lo dijo.

## 4. Mensaje para pedirle permiso al autor

La IA completa lo que está entre paréntesis y la persona lo manda. Se envía por el sitio donde está el modelo o por el contacto que publica el autor.

```
Hola, (autor). Quiero pedirte permiso para vender piezas impresas de tu modelo (nombre del modelo): (link).

Vendo con el nombre (nombre del negocio) en (páginas de venta). Vendería solo la pieza ya impresa: el archivo no lo comparto ni lo vendo. En cada publicación te nombro como autor del modelo.

¿Me das permiso por escrito para venderlas? Si la respuesta es sí, necesito saber:
- desde qué día vale, y si hay un límite de tiempo o de cantidad;
- si puedo cambiar el color o el tamaño;
- si hay que pagar algo, y cuánto;
- si el modelo es todo tuyo o usa partes de otro autor.

Me alcanza con una respuesta a este mensaje. Gracias.
(nombre de quien vende)
```

Si el autor publica en inglés:

```
Hi (autor). I would like to ask for your permission to sell printed copies of your model (nombre del modelo): (link).

I sell as (nombre del negocio) on (páginas de venta). I would only sell the finished printed piece. I will not share or sell the file. Each listing will credit you as the author of the model.

Would you give me written permission to sell them? If so, please tell me:
- the start date, and any limit on time or quantity;
- whether I can change the color or the size;
- whether there is a fee, and how much;
- whether the whole model is yours or uses parts by another author.

A reply to this message is enough. Thank you.
(nombre de quien vende)
```

**Cuando contesta:** si es sí, se anota en `permiso_del_autor` con las condiciones que puso y se arma la publicación. Si es no, o si no contesta, sigue `FRENADA`.

## 5. Qué no pudimos comprobar

- **Thingiverse:** sus términos rechazan a los programas y todavía no se leyeron. LI-08 está `sin_confirmar`.
- **La licencia estándar de MakerWorld:** no leímos su texto, solo el acuerdo de la membresía comercial.
- **Printables y Cults3D:** no pudimos leer sus licencias propias. Vale la que figura en cada modelo. Si no queda claro que deja vender, se trata como desconocida (LI-04).
- **CC0:** la página de Creative Commons que leímos no la detalla. No frena, pero la IA avisa que no lo confirmamos.
- **Modelos hechos con una IA:** no investigamos qué permite cada programa.
- **Las leyes de cada país:** no las investigamos.
