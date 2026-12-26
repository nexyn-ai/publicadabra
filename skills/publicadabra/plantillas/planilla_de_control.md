# Planilla de control

Muestra de un vistazo qué está listo, qué falta y qué ya se cargó. Lleva una fila por producto y página.

La IA la completa cada vez que arma o corrige una publicación. La persona anota las tres últimas columnas. Las claves son fijas: van sin tildes ni espacios y no se traducen.

## 1. Columnas

Siempre estas, con estos nombres y en este orden:

| Columna | Qué va adentro | Quién la llena | Obligatorio | Ejemplo |
|---|---|---|---|---|
| `producto` | Código de la ficha | IA | sí | `P01` |
| `nombre` | El `nombre` de la ficha | IA | sí | Maceta con plato |
| `pagina` | Igual que en la publicación | IA | sí | `mercadolibre` |
| `canal` | Igual que en la publicación, o `no_tiene` | IA | sí | `no_tiene` |
| `pais` | Igual que en la publicación | IA | sí | `argentina` |
| `estado` | El de la publicación: `LISTA_PARA_PEGAR`, `FALTA_UN_DATO_TUYO` o `FRENADA` | IA | sí | `FALTA_UN_DATO_TUYO` |
| `faltantes` | Claves de la ficha que faltan o que destraban el freno, separadas por coma. Si no hay, `nada` | IA | sí | `medidas_detalle` |
| `avisos` | `id` de las reglas para confirmar en la pantalla, separados por coma. Si no hay, `nada` | IA | sí | `ML-01` |
| `fecha_de_armado` | La de la última versión de la publicación | IA | sí | `(fecha de hoy)` |
| `fecha_de_carga` | Día en que la persona la publicó. Vacía hasta ese momento | persona | no | `(fecha)` |
| `visitas_antes` | Visitas de la publicación vieja y en cuántos días. Si es nueva, `no_aplica` | persona | no | 40 en 30 días |
| `visitas_despues` | Visitas desde la carga, en la misma cantidad de días | persona | no | 55 en 30 días |

- **Una fila no se repite:** `producto`, `pagina`, `canal` y `pais` juntos la identifican. Si se corrige la publicación, se actualiza su fila.
- **`fecha_de_carga` se llena solo si `estado` es `LISTA_PARA_PEGAR`.**
- **Las visitas sirven para comparar, no prueban la causa:** también cambian por el precio, la época o la publicidad.
- **No lleva** datos de clientes, pedidos ni contraseñas.
- **Para abrirla en Excel o Google Sheets,** la IA la entrega como archivo CSV, con las mismas columnas en la primera fila.

## 2. Ejemplo

> EJEMPLO INVENTADO: los productos y los números de visitas están hechos para mostrar el formato.

| producto | nombre | pagina | canal | pais | estado | faltantes | avisos | fecha_de_armado | fecha_de_carga | visitas_antes | visitas_despues |
|---|---|---|---|---|---|---|---|---|---|---|---|
| P01 | Maceta con plato | mercadolibre | no_tiene | argentina | FALTA_UN_DATO_TUYO | medidas_detalle | ML-01 | (fecha de hoy) | | | |
| P02 | Soporte de auriculares | mercadolibre | no_tiene | argentina | FRENADA | permiso_del_autor | nada | (fecha de hoy) | | | |
| P03 | Organizador de cajón | woocommerce | no_tiene | argentina | LISTA_PARA_PEGAR | nada | nada | (fecha de hoy) | (fecha) | 40 en 30 días | 55 en 30 días |
