# Usos con riesgo

Para un producto que va a tocar comida, calor, agua o electricidad, o que va a sostener peso. Aquí está qué se pregunta, qué no se afirma sin respaldo y cómo se dice lo que sí se sabe.

No es asesoría legal ni técnica. **No investigamos qué normas hay** sobre comida, calor, electricidad o peso en ningún país: todo este archivo es criterio nuestro.

## 1. Tabla de reglas

El formato está en `plantillas/formato_de_reglas.md`.

| id | campo | tipo | valor | exigencia | pais | alcance | regla | nivel | rotulo | fuente | leido | rige_desde |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| UR-01 | todos_los_textos | palabra_con_prueba | `apto para alimentos`, `apta para alimentos`, `aptos para alimentos`, `aptas para alimentos`, `apto para comida`, `apta para comida`, `aptos para comida`, `aptas para comida`, `apto para contacto con alimentos`, `apta para contacto con alimentos`, `aptos para contacto con alimentos`, `aptas para contacto con alimentos`, `grado alimenticio`, `grado alimentario`, `food safe`, `food grade` pide papel_otros | recomendada | todos | todos | Que sirve para tocar comida se dice solo con un papel que hable de esa pieza | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| UR-02 | todos_los_textos | palabra_con_prueba | `no tóxico`, `no tóxica`, `no tóxicos`, `no tóxicas`, `atóxico`, `atóxica`, `atóxicos`, `atóxicas`, `libre de BPA`, `sin BPA`, `BPA free`, `hipoalergénico`, `hipoalergénica`, `antibacterial`, `antibacteriano`, `antibacteriana` pide papel_otros | recomendada | todos | todos | Lo que promete cuidar la salud se dice solo con un papel | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| UR-03 | todos_los_textos | palabra_con_prueba | `seguro`, `segura`, `seguros`, `seguras`, `certificado`, `certificada`, `certificados`, `certificadas`, `certificación`, `homologado`, `homologada`, `homologados`, `homologadas` pide papel_otros | recomendada | todos | todos | Seguro, certificado y homologado se dicen solo con el papel, y nombrando qué papel es | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| UR-04 | todos_los_textos | palabra_con_prueba | `irrompible`, `irrompibles`, `indestructible`, `indestructibles`, `no se rompe`, `no se rompen`, `para toda la vida` pide papel_otros | recomendada | todos | todos | No se promete que algo no se rompe nunca | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| UR-05 | todos_los_textos | palabra_con_prueba | `ignífugo`, `ignífuga`, `ignífugos`, `ignífugas`, `no inflamable`, `no inflamables`, `aislante`, `aislantes`, `apto para microondas`, `apta para microondas`, `aptos para microondas`, `aptas para microondas`, `apto para horno`, `apta para horno`, `aptos para horno`, `aptas para horno` pide papel_otros | recomendada | todos | todos | Lo que puede causar un incendio, una quemadura o una descarga si no es cierto se dice solo con un papel | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| UR-06 | todos_los_textos | palabra_con_prueba | `resistente`, `resistentes`, `impermeable`, `impermeables`, `hermético`, `hermética`, `herméticos`, `herméticas`, `a prueba de agua`, `apto para exterior`, `apta para exterior`, `aptos para exterior`, `aptas para exterior`, `apto para lavavajillas`, `apta para lavavajillas`, `aptos para lavavajillas`, `aptas para lavavajillas`, `antiderrame`, `antiderrames`, `a prueba de derrames`, `no se derrama`, `no se derraman`, `no derrama`, `no gotea` pide como_se_probo | recomendada | todos | todos | Que aguanta calor, agua, sol o golpes, o que no se derrama, se dice solo si se probó, y contando la prueba | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |
| UR-07 | todos_los_textos | palabra_con_prueba | `soporta`, `soportan`, `aguanta`, `aguantan`, `resiste`, `resisten`, `carga máxima`, `peso máximo` pide como_se_probo | recomendada | todos | todos | Cuánto peso sostiene se dice solo si se probó, con el número de la prueba | criterio_nuestro | no_corresponde | no_hay | 24-dic-2026 | |

**Este tema no tiene ningún `freno`.** La publicación se arma, pero sin las palabras que no tienen respaldo.

## 2. Qué cuenta como respaldo

| Dato de la ficha | Respalda | No respalda |
|---|---|---|
| `papel_otros` | `si:` y qué papel es: ensayo, certificado o ficha técnica | `no`, `no_aplica`, `FALTA` |
| `como_se_probo` | Qué se hizo y qué pasó: "1 kg colgado durante 7 días, no se dobló" | `no_se_probo`, `no_aplica`, `FALTA` |

- **El respaldo tiene que ser de eso mismo.** Una prueba de peso no dice nada del calor. El programa solo ve que hay algo anotado: que coincida lo mira la IA.
- **Un papel del material no es un papel de la pieza.** Si la ficha técnica es del filamento o de la resina, el texto lo dice así y no se lo atribuye al producto.
- **En una reventa** vale lo que el fabricante dice por escrito en la etiqueta, el manual o la ficha técnica. Se anota dónde lo dice, y en el texto va "según el fabricante".
- **Con `no_se_probo`,** la IA no nombra ese uso como ventaja y pone el límite en la descripción.

## 3. Qué se pregunta

La primera pregunta está en `preguntas.md`, tema Límites. Si la respuesta no alcanza para saber qué se probó, se repregunta solo por ese uso. Van con "vos"; si `trato` es `tu`, se pasan a "tú" sin cambiar nada más.

| `usos_con_riesgo` | Si falta, se pregunta |
|---|---|
| `comida` | ¿La comida lo toca directo, o va envuelta o en otro recipiente? ¿Tenés un papel que diga que la pieza sirve para eso? |
| `calor` | ¿Qué tan cerca va a estar del calor y cuánto tiempo? ¿Qué le pasó cuando lo probaste? |
| `agua` | ¿Va a tener agua adentro o solo se moja? ¿Lo dejaste con agua? ¿Cuánto tiempo, y perdió? |
| `electricidad` | ¿Trae cable, enchufe, foco o batería, o vendés solo la pieza? ¿Quién fabricó la parte eléctrica y qué papeles tiene? |
| `peso` | ¿Cuánto peso le pusiste, durante cuánto tiempo y cómo estaba sujeto? |

Si no sabe si el producto entra en alguno, la IA pregunta para qué lo usa quien lo compra.

## 4. Cómo se escribe

**El control busca palabras y no entiende un "no".** "No es apto para alimentos" también salta. Una advertencia se escribe con otras palabras, y nunca se borra para pasar el control.

> EJEMPLOS INVENTADOS. Cada frase se usa solo si la ficha lo dice.

| En lugar de | Se escribe |
|---|---|
| No es apto para alimentos | No usar en contacto directo con comida |
| No es apto para lavavajillas | Lavar a mano, con agua fría |
| No es resistente al calor | No dejar al sol fuerte ni cerca del fuego |
| No es impermeable | Puede perder agua: usar con un plato abajo |
| Tapa de rosca antiderrame | Tapa de rosca |
| Muy resistente, soporta mucho peso | Soporta 1 kg: lo probamos 7 días colgado de dos tornillos |
| Lámpara segura | Se vende sin foco ni cable |
| Irrompible | Se saca. Se cuenta el material y el espesor, si están en la ficha |

- **Si hay un uso con riesgo, `para_que_no_sirve` va siempre en la descripción,** aunque la página no lo pida.
- **En `caracteristicas`,** un "sí" en una fila como "apto para microondas" pide el mismo respaldo. Sin respaldo no se marca "sí": se le pregunta a la persona.
- **"Seguro" salta también en "cierre seguro" o "envío seguro".** Se cambia por lo que hace: "cierra con traba".

**Cuando saca una palabra, la IA lo cuenta:**
> Saqué "(palabra)" porque no tenemos cómo probarlo. Si tenés un papel o una prueba, contame cuál y lo escribo con ese dato.

**Si trae una parte eléctrica o va a tocar comida, avisa:**
> No investigamos qué papeles pide tu país para vender esto. Averigualo antes de publicar.

**Si una falla puede lastimar a alguien** (algo que cuelga sobre una cama, una pieza de un auto, algo médico), la IA lo dice y recomienda que lo revise alguien que sepa del tema. No escribe nada que dé a entender que es seguro.

## 5. Qué no pudimos comprobar

- **Las normas** sobre productos que tocan comida, eléctricos, que dan calor o que sostienen peso: no se investigaron en ningún país. Que aquí no haya una regla no quiere decir que no exista.
- **Qué aguanta cada material** (PLA, PETG, ABS, resina): no lo leímos en una fuente oficial. La IA no lo dice de memoria: pregunta y usa lo que contestó la persona.
- **Los requisitos de cada página** para estos productos, si los publica, están en su archivo de `paginas/`.
