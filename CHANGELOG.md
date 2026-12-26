# Cambios / Changes

Lo más nuevo va arriba. Cómo se anota está en [`docs/actualizacion_mensual.md`](docs/actualizacion_mensual.md), paso 7.

Newest first. Under each entry is the same one in English, which starts with `EN:`.

## 1.0.0 (26-dic-2026): primera versión · first version

**Qué trae** · What's in it

- Ocho páginas de venta: Mercado Libre, Tiendanube, Shopify, WooCommerce, Google, catálogo de Meta y WhatsApp Business, Facebook Marketplace y Amazon México.
  - EN: Eight selling platforms: Mercado Libre, Tiendanube, Shopify, WooCommerce, Google, Meta catalog and WhatsApp Business, Facebook Marketplace, and Amazon Mexico.
- Seis países: Argentina, México, Chile, Colombia, Perú y Uruguay. En los últimos cuatro hay menos datos comprobados.
  - EN: Six countries: Argentina, Mexico, Chile, Colombia, Peru, and Uruguay. The last four have less verified information.
- Reglas sobre licencias de modelos 3D, marcas y personajes, juguetes y usos con riesgo.
  - EN: Rules on 3D model licenses, brands and characters, toys, and risky uses.
- Lista de fotos y pedidos listos para mejorarlas o crearlas con IA.
  - EN: A photo checklist, plus ready-made prompts to improve or create photos with AI.
- Un control automático, y la misma revisión para hacerla a mano.
  - EN: An automatic check, and the same review to do by hand.
- Archivos ya armados para darle a la IA: uno por país, uno por página de venta (`solo_`) y uno más corto por página (`liviano_`).
  - EN: Ready-made files to give your AI: one per country, one per selling platform (`solo_`), and a shorter one per platform (`liviano_`).
- Las fuentes se leyeron el 24-dic-2026. Las reglas que no se pudieron confirmar están en [`docs/para_abrir_a_mano.md`](docs/para_abrir_a_mano.md).
  - EN: The sources were read on 24-dic-2026. The rules we couldn't confirm are in [`docs/para_abrir_a_mano.md`](docs/para_abrir_a_mano.md).

**Qué cambió el 26-dic-2026, después de probarlo de punta a punta** · What changed on 26-dic-2026, after testing it end to end

- La IA hace todas las preguntas juntas, en una sola lista. Antes iba una por mensaje.
  - EN: The AI asks all its questions at once, in a single list. Before, it asked one per message.
- Con lo que contesta la persona, la IA entrega. Lo que falta queda anotado, y una duda con una foto no demora los textos.
  - EN: The AI delivers with whatever the person answers. Anything missing gets noted, and a question about a photo doesn't hold up the text.
- Las tablas de reglas de los archivos para la IA son más cortas: cada enlace va una sola vez, en una lista abajo. Los de Argentina y México traen solo las reglas de su país.
  - EN: The rule tables in the files for the AI are shorter: each link appears only once, in a list below. The Argentina and Mexico files carry only their own country's rules.
- La IA lee una página de venta por vez y empieza la entrega diciendo si le llegaron todas las reglas.
  - EN: The AI reads one selling platform at a time and starts its delivery by saying whether it received all the rules.
- Si un producto queda frenado, la IA tiene la instrucción de no entregar tampoco un borrador. No siempre la cumple: con un personaje ajeno, si la persona insiste, puede ceder. Quien vende es responsable de tener el permiso.
  - EN: If a product is stopped, the AI is instructed not to hand over a draft either. It doesn't always comply: with someone else's character, it may give in if the person insists. The seller is responsible for having permission.
- Se cambiaron las instrucciones por cuatro errores que cometió una IA al probarlas: una cualidad inventada ("antiderrame"), el peso del producto mezclado con el peso con la caja, la categoría que faltaba sin aviso y la fecha de la ficha de ejemplo copiada como propia.
  - EN: The instructions were changed because of four mistakes an AI made while testing them: a made-up quality ("antiderrame", spill-proof), the product weight mixed up with the boxed weight, a missing category with no warning, and the date on the sample sheet copied as if it were its own.
- La IA tiene la instrucción de hablar de "tú" en México, Chile, Colombia y Perú, y de "vos" en Argentina y Uruguay, en todo lo que escribe.
  - EN: The AI is instructed to use "tú" in Mexico, Chile, Colombia, and Peru, and "vos" in Argentina and Uruguay, in every listing it writes. It talks to the seller in English.
- El título de Mercado Libre va sin signos, como consejo sin confirmar.
  - EN: The Mercado Libre title goes without punctuation, as unconfirmed advice.
- El README explica cómo descargar un archivo, cuál elegir y qué escribirle a la IA, con un ejemplo de antes y después.
  - EN: The README explains how to download a file, which one to choose, and what to tell the AI, with a before-and-after example.
- Los ejemplos avisan que sus fotos son dibujos. Dos títulos de ejemplo para Mercado Libre ya no llevan coma.
  - EN: The examples say that their photos are drawings. Two sample titles for Mercado Libre no longer have a comma.

**Qué se sumó después: la versión en inglés** · What was added later: the English version

- La misma guía, para quien vende en Latinoamérica y prefiere hablar en inglés. La IA conversa en inglés y escribe las publicaciones en castellano. Las reglas son las mismas. **No se probó con ninguna IA:** las pruebas de arriba se hicieron con la versión en castellano.
  - EN: The same guide, for people who sell in Latin America and would rather talk in English. The AI talks to you in English and writes the listings in Spanish. The rules are the same. **It hasn't been tested with any AI:** the tests above were done with the Spanish version.
- Está en [`README.en.md`](README.en.md), `for_your_ai/` y `skills/publicadabra-en/`. Los archivos en castellano siguen donde estaban.
  - EN: It's in [`README.en.md`](README.en.md), `for_your_ai/`, and `skills/publicadabra-en/`. The files in Spanish are still where they were.

**Qué falta** · What's left to do

- Repetir las pruebas con una IA: las instrucciones cambiaron después.
  - EN: Repeat the tests with an AI: the instructions changed afterward.
- Probar si las apps de ChatGPT, Claude y Gemini abren el enlace y si les entran estos archivos. Lo que se probó está en [`docs/pruebas.md`](docs/pruebas.md).
  - EN: Test whether the ChatGPT, Claude, and Gemini apps open the link and accept these files. What has been tested is in [`docs/pruebas.en.md`](docs/pruebas.en.md).
