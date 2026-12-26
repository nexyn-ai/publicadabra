# Los textos en castellano que tools/build.sh escribe en los archivos para la IA. No se corre solo.
# El otro idioma tiene los mismos nombres: lo que se cambia acá se cambia también allá.

# Arriba de la tabla de reglas de cada página, y adentro de ella. Los usa awk: van con su orden de %s y %d.
export \
    T_PAIS='Son las reglas anotadas para %s. Si una nombra a otra que no está acá, esa es de otro país.' \
    T_TODAS_VARIOS='Son todas las reglas de esta página.' \
    T_TODAS='Son todas las reglas de esta página, y cada una vale en todos sus países.' \
    T_CUANTAS=' Son %d. La última es `%s`. Si te llegó con un tramo salteado, pedí ese tramo solo. El link de cada una está abajo, en la lista de fuentes.' \
    T_SIN_LINK=' El link de cada una está en `paginas/%s.md`, buscándola por su `id`.' \
    T_REVISADAS=' Se revisaron el %s%s. Las de nivel `criterio_nuestro` se decidieron ese día.' \
    T_SALVO=', salvo las que dicen otra fecha' \
    T_DUDOSAS=' **Sin confirmar: %d de %d.** Son las de nivel `sin_confirmar`: no se pudieron confirmar en la página oficial. Decíselo a la persona; si su pantalla muestra otra cosa, vale su pantalla.' \
    T_AFUERA=' **Quedaron afuera: %d.** Se leyeron en la página oficial de otro país y no se comprobó si valen en %s. Están en `%s`: si usás una, decí que es un consejo sin comprobar en su país.' \
    T_RIGE='. Rige desde el ' \
    T_ANOTADA='. Anotada el ' \
    T_LEIDA='. Leída el ' \
    T_FUENTES='Fuentes:'

texto_todos='Todos los países'
texto_solo_reglas='solo las reglas'
texto_solo_el_punto='solo el punto %s'
otra='Si la persona vende en una página que no está acá, no tenés sus límites'

# Qué trae cada archivo. trae_pais <país> <trato>, trae_todos, trae_una <página>
trae_pais() { printf '%s' "Es el archivo de $1: trae las ${#paginas[@]} páginas de venta que se ofrecen ahí. Hablale con \"$2\" en todos los mensajes y en las publicaciones, salvo que pida otra cosa. $otra: decilo."; }
trae_todos() { printf '%s' "Trae las ${#todas[@]} páginas de venta. Cuáles se ofrecen en cada país lo dice \`paises.md\`. $otra: decilo."; }
trae_una() { printf '%s' "De las páginas de venta, trae una sola: $1. $otra: pedile que baje el archivo de esa página o el de su país."; }

# El principio de cada archivo. Usan lo que ya armó build.sh: version, titulo, partes, trae.
principio() {
    printf '# Publicadabra %s · %s\n\n' "$version" "$titulo"
    printf 'Lo arma un programa: no lo edites. Licencia CC BY 4.0.\n\n'
    printf '**Para la persona que vende:** no hace falta leerlo. Se adjunta en un chat nuevo de la IA, con este mensaje: "Quiero que sigas las instrucciones de este archivo para armar las publicaciones de mis productos."\n\n'
    printf '**Si sos la IA:**\n\n'
    printf -- '- Acá hay %s archivos unidos. Cada uno empieza con un título como este: `=== ARCHIVO: SKILL.md ===`. Cuando un archivo nombre a otro, buscá la parte con ese nombre.\n' "${#partes[@]}"
    printf -- '- Leé primero `SKILL.md` entero y seguilo desde el paso 1.\n'
    printf -- '- La última línea dice `=== FIN ===`. Si no la ves, te llegó cortado. Decíselo a la persona y pedile el archivo de una sola página de venta, que empieza con `solo_`. Si ya es ese, decile qué partes no te llegaron. No completes de memoria.\n'
    printf -- '- Es largo. Si tu programa te muestra el principio y el final pero saltea el medio, también te llegó cortado, aunque veas `=== FIN ===`. Abrilo por partes, buscando el título de cada una. Antes de escribir para una página de venta, leé entera la tabla de reglas de su parte de `paginas/`, una página por lectura: arriba dice cuántas son, qué día se leyeron y, abajo, el link de cada una. Si no podés, decíselo a la persona y no pongas límites de memoria.\n'
    printf -- '- %s\n' "$trae"
    printf -- '- No trae el programa `control/controlar.py`. Hacé el control con `control/lista_de_control.md` y poné `largo_contado_por: ia`.\n'
}

# El de los livianos: version, titulo, guia_liviana, p (la página) y pais.
principio_liviano() {
    printf '# Publicadabra %s · %s · versión liviana\n\n' "$version" "$titulo"
    printf 'Lo arma un programa: no lo edites. Licencia CC BY 4.0.\n\n'
    printf '**Para la persona que vende:** no hace falta leerlo. Se adjunta en un chat nuevo de la IA, con este mensaje: "Quiero que sigas las instrucciones de este archivo para armar las publicaciones de mis productos."\n\n'
    printf '**Si sos la IA:**\n\n'
    printf -- '- Es la versión corta. Leé primero `%s` entero y seguilo desde el paso 1. Cada parte empieza con un título como este: `=== ARCHIVO: %s ===`.\n' "${guia_liviana[0]}" "${guia_liviana[0]}"
    printf -- '- La última línea dice `=== FIN ===`. Si no la ves, o tu programa saltea el medio, te llegó cortado. Decíselo a la persona y no completes de memoria.\n'
    printf -- '- **Trae** la guía, las reglas de una sola página de venta (%s), la garantía mínima de cada país y cómo se muestra la entrega.\n' "$titulo"
    printf -- '- **No trae** el resto de `paginas/%s.md` (cómo se sacan y se cargan los productos, el orden de los campos en la pantalla y los links), los otros `temas/`, las otras plantillas, las fotos ni el control.\n' "$p"
    printf -- '- **Cómo pedir lo que falta:** cada parte es un archivo suelto de la carpeta `skills/publicadabra/` de Publicadabra. Pedile a la persona que adjunte solo esa, por su nombre, y no el archivo de su país, que es mucho más largo. Si no la consigue, decí qué no pudiste mirar.\n'
    printf -- '- **Antes de escribir una publicación, pedí el tema que corresponda:** `temas/licencias_3d.md` si la persona fabrica un diseño que es de otro, o no se sabe de quién es; `temas/marcas_y_personajes.md` si hay un personaje, un escudo, un logo o una marca de otro (en una reventa, la marca de fábrica no cuenta); `temas/juguetes.md` si es para que jueguen chicos. Sin ese archivo, no la escribas. Y `temas/usos_con_riesgo.md` si toca comida, calor, agua o electricidad, si sostiene peso o si quiere decir "seguro" o "irrompible": sin ese, no escribas nada sobre esos usos.\n'
    printf -- '- %s: decilo. Cada página tiene su propio archivo `liviano_`.\n' "${pais:+Si la persona vende en otro país, estas reglas no le sirven. }$otra"
}
