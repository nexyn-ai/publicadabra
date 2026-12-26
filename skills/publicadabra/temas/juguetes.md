# Juguetes

Para todo lo que se vende para que jueguen chicos, impreso en 3D o no. En Argentina, sin los papeles que pide la norma, la publicación se frena. En los otros países no investigamos qué se pide.

No es asesoría legal: es lo que leímos en cada fuente, con su link y su fecha.

## 1. Tabla de reglas

El formato está en `plantillas/formato_de_reglas.md`.

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| JU-01 | papel_ensayo | freno | falta | obligatoria | argentina | cuando:para_jugar_menor_de_14 | Un juguete para menores de 14 años necesita un ensayo de laboratorio o un certificado. Que alcance a quien lo imprime en su casa es lectura nuestra | oficial | confirmada_en_la_fuente | [Resolución 313/2025](https://www.argentina.gob.ar/normativa/nacional/resoluci%C3%B3n-313-2025-416329/texto) | 24-dic-2026 | |
| JU-02 | papel_declaracion | freno | falta | obligatoria | argentina | cuando:para_jugar_menor_de_14 | El fabricante o el importador firma una declaración jurada de conformidad, y quien revende tiene que tener una copia | oficial | confirmada_en_la_fuente | [Resolución 313/2025](https://www.argentina.gob.ar/normativa/nacional/resoluci%C3%B3n-313-2025-416329/texto) | 24-dic-2026 | |
| JU-03 | papel_qr | freno | falta | obligatoria | argentina | cuando:para_jugar_menor_de_14 | Cada juguete, o su envase, lleva un sello con un código QR que muestra la documentación. Obliga la Resolución 313/2025, y el QR lo explica esta página | oficial | confirmada_en_la_fuente | [marcado de conformidad](https://www.argentina.gob.ar/servicio/marcado-de-conformidad) | 24-dic-2026 | |
| JU-04 | todos_los_textos | palabra_con_prueba | `apto para niños`, `apta para niños`, `aptos para niños`, `aptas para niños`, `apto para chicos`, `apta para chicos`, `aptos para chicos`, `aptas para chicos`, `apto para bebés`, `apta para bebés`, `aptos para bebés`, `aptas para bebés` pide papel_ensayo | recomendada | todos | todos | Solo se dice que algo es apto para chicos si hay un ensayo o certificado que lo respalda | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |

- **`seguro` y `certificado` también piden un papel.** Están en `usos_con_riesgo.md` (UR-03), porque valen para cualquier producto.
- **Un ensayo no es un certificado.** Si la persona tiene un ensayo, el texto dice que tiene un ensayo. Si tiene un certificado, se anota en `papel_ensayo` y también en `papel_otros`.
- **Decir para quién es no pide papel:** "Dinosaurio articulado para chicos desde 4 años" (ejemplo inventado) es una descripción. La edad sale de la ficha.

## 2. Cuándo se frena

Tienen que darse las tres cosas: se vende en Argentina, es para jugar (`para_jugar` es `si`) y la edad empieza antes de los 14 años. Entonces hacen falta los tres papeles. Si uno está en `no`, queda `FRENADA`.

Las preguntas están en `preguntas.md`, tema Chicos, y van antes de escribir nada. Si la persona no dice la edad, la publicación queda en `FALTA_UN_DATO_TUYO`: sin la edad no se sabe si la norma lo alcanza.

**Qué es un juguete para la norma:** lo que se diseñó para que jueguen menores de 14 años ([Resolución 313/2025](https://www.argentina.gob.ar/normativa/nacional/resoluci%C3%B3n-313-2025-416329/texto), leída el 24-dic-2026). Quedan afuera, entre otros:

- los adornos de fiesta que solo decoran;
- los artículos para chicos que no se ofrecen para jugar;
- los productos de colección, si cumplen dos cosas a la vez: no son para jugar, y llevan a la vista que son para coleccionistas de 14 años o más.

**Para destrabar, la IA nunca propone:**

- llamarlo "decorativo" o "de colección";
- subir la edad a 14 años;
- sacar la palabra "juguete" y vender lo mismo.

Un cartel no cambia para qué sirve el producto (lectura nuestra). Si la persona pide cambiar `para_jugar` a `no`, la IA pregunta: "¿Para qué lo usa quien lo compra?" Si es para jugar, sigue en `si`.

## 3. Qué pide la norma en Argentina

Sale de la [Resolución 313/2025](https://www.argentina.gob.ar/normativa/nacional/resoluci%C3%B3n-313-2025-416329/texto) y de las páginas oficiales enlazadas abajo, leídas el 24-dic-2026. La parte del ensayo se leyó en una copia (punto 5).

| Papel | Qué es | Dato de la ficha |
|---|---|---|
| Ensayo o certificado, uno de los dos | El ensayo lo hace un laboratorio externo acreditado y vence al año. Un ensayo puede cubrir una familia: misma planta, material, edad, función, escala y tipo de ensayo | `papel_ensayo`: `si:` y el número |
| Declaración jurada de conformidad | La firma quien fabrica o importa | `papel_declaracion`: `si:` y la fecha |
| Sello con QR | En cada juguete o en su envase. [No pide un registro previo](https://www.argentina.gob.ar/servicio/marcado-de-conformidad) | `papel_qr`: `si:` y dónde está |

- **El trámite** pide CUIT, clave fiscal de nivel 2 y una cuenta en Trámites a Distancia. El ensayo o certificado se presenta cuando el organismo lo pide ([página del trámite](https://www.argentina.gob.ar/servicio/garantizar-la-calidad-y-seguridad-de-los-productos-de-consumo), leída el 24-dic-2026).
- **La norma también habla** de piezas chicas, bordes, sustancias, advertencias en castellano y rotulado. Eso lo revisa el laboratorio o el organismo, no la IA.
- **Si el ensayo está vencido,** `papel_ensayo` vuelve a `no`.
- **Si la persona revende,** los papeles los hace el fabricante o el importador: se los pide a quien se lo vendió. La norma le pide a ella tener la copia de la declaración jurada; pedirle también el número del ensayo es criterio nuestro. Si lo importó ella, los papeles le tocan a ella.

**¿Y quien imprime en su casa?** La norma obliga a "fabricantes e importadores", sin un mínimo de unidades. No encontramos una excepción para juguetes artesanales. Nuestra lectura es que lo alcanza. Lo confirma la Dirección Nacional de Reglamentos Técnicos, no nosotros.

## 4. Qué dice la IA

Estos textos van con "vos". Si `trato` es `tu`, se pasan a "tú" sin cambiar nada más.

**Cuando se frena:**
> Si lo que vendés en Argentina es para que jueguen menores de 14 años, la Resolución 313/2025 pide ensayo o certificado, declaración jurada y marcado con QR. No encontramos una excepción para quien fabrica en casa. Consultá con la Dirección Nacional de Reglamentos Técnicos antes de publicarlo como juguete.
>
> Te falta: (los que están en `no`). Guardo la ficha como está. Cuando los tengas, pasame los datos y armo la publicación. ¿Seguimos con otro producto?

**En México, Chile, Colombia, Perú y Uruguay:**
> No investigamos qué papeles pide tu país para vender juguetes. Averigualo antes de publicar. Te armo el texto, pero no voy a decir que es seguro ni apto para chicos sin un papel que lo respalde.

## 5. Qué no pudimos comprobar

- **Si alcanza a quien imprime en su casa:** ningún texto que leímos nombra la impresión 3D ni al que fabrica en casa.
- **La tabla que pide el ensayo:** en el sitio oficial es una imagen. La leímos en la [copia de la cámara de importadores](https://www.cira.org.ar/wp-content/uploads/anexo_7438239_3.pdf).
- **Si sigue igual:** una [disposición del 31-ago-2026](https://www.boletinoficial.gob.ar/detalleAviso/primera/346609/20260831) la aplica y no encontramos que se haya anulado. No revisamos el Boletín Oficial entero.
- **Cuánto cuesta y cuánto tarda un ensayo:** no lo investigamos.
- **Los otros cinco países:** no se investigaron. Que aquí no haya una regla no quiere decir que no exista.
