# Cambios

Lo más nuevo va arriba. Cómo se anota está en [`docs/actualizacion_mensual.md`](docs/actualizacion_mensual.md), paso 7.

## 1.0.0 (26-dic-2026): primera versión

**Qué trae**

- Ocho páginas de venta: Mercado Libre, Tiendanube, Shopify, WooCommerce, Google, catálogo de Meta y WhatsApp Business, Facebook Marketplace y Amazon México.
- Seis países: Argentina, México, Chile, Colombia, Perú y Uruguay. En los últimos cuatro hay menos datos comprobados.
- Reglas sobre licencias de modelos 3D, marcas y personajes, juguetes y usos con riesgo.
- Lista de fotos y pedidos listos para mejorarlas o crearlas con IA.
- Un control automático, y la misma revisión para hacerla a mano.
- Archivos ya armados para darle a la IA: uno por país, uno por página de venta (`solo_`) y uno más corto por página (`liviano_`).
- Las fuentes se leyeron el 24-dic-2026. Las reglas que no se pudieron confirmar están en [`docs/para_abrir_a_mano.md`](docs/para_abrir_a_mano.md).

**Qué cambió el 26-dic-2026, después de probarlo de punta a punta**

- La IA hace todas las preguntas juntas, en una sola lista. Antes iba una por mensaje.
- Con lo que contesta la persona, la IA entrega. Lo que falta queda anotado, y una duda con una foto no demora los textos.
- Las tablas de reglas de los archivos para la IA son más cortas: cada enlace va una sola vez, en una lista abajo. Los de Argentina y México traen solo las reglas de su país.
- La IA lee una página de venta por vez y empieza la entrega diciendo si le llegaron todas las reglas.
- Si un producto queda frenado, la IA tiene la instrucción de no entregar tampoco un borrador. No siempre la cumple: con un personaje ajeno, si la persona insiste, puede ceder. Quien vende es responsable de tener el permiso.
- Se cambiaron las instrucciones por cuatro errores que cometió una IA al probarlas: una cualidad inventada ("antiderrame"), el peso del producto mezclado con el peso con la caja, la categoría que faltaba sin aviso y la fecha de la ficha de ejemplo copiada como propia.
- La IA tiene la instrucción de hablar de "tú" en México, Chile, Colombia y Perú, y de "vos" en Argentina y Uruguay, en todo lo que escribe.
- El título de Mercado Libre va sin signos, como consejo sin confirmar.
- El README explica cómo descargar un archivo, cuál elegir y qué escribirle a la IA, con un ejemplo de antes y después.
- Los ejemplos avisan que sus fotos son dibujos. Dos títulos de ejemplo para Mercado Libre ya no llevan coma.

**Qué falta**

- Repetir las pruebas con una IA: las instrucciones cambiaron después.
- Probar si las apps de ChatGPT, Claude y Gemini abren el enlace y si les entran estos archivos. Lo que se probó está en [`docs/pruebas.md`](docs/pruebas.md).
