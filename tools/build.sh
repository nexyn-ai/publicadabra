#!/bin/bash
# Arma los archivos de para_tu_ia/ con lo que hay en skills/publicadabra/.
# Uso: bash tools/build.sh   (sin red; anda con el bash 3.2 de la Mac y en Linux)
# Correrlo dos veces da lo mismo. Los archivos de para_tu_ia/ no se editan a mano.
#
#   argentina.md, mexico.md   todas las páginas de venta de ese país
#   completo.md               todas las páginas de venta, para los demás países
#   solo_<pagina>.md          una sola página de venta, para cuando el otro no entra
#   liviano_<pagina>.md       una sola página de venta y solo lo principal, para un chat gratis.
#                             Si la tabla cambia mucho según el país, uno por país: liviano_<pagina>_<pais>.md
#
# También copia el número de VERSION en gemini-extension.json y en .claude-plugin/plugin.json.
set -euo pipefail
export LC_ALL=C

raiz=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)
origen="$raiz/skills/publicadabra"
destino="$raiz/para_tu_ia"

fallar() { printf 'No se armó nada nuevo. %s\n' "$1" >&2; exit 1; }

version=$(tr -d '[:space:]' < "$raiz/VERSION")
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fallar 'VERSION tiene que llevar tres números, como 1.0.0.'

temporal=$(mktemp -d)
trap 'rm -rf -- "$temporal"' EXIT
mkdir "$temporal/salida"

# Lo común a todas las páginas de venta, en el orden del recorrido. Las reglas de cada página van
# entre "antes" y "despues": si a una IA le llega cortado, que lo primero sea lo que más importa.
antes=(SKILL.md preguntas.md paises.md)
despues=()
for carpeta in temas fotos plantillas control; do
    for f in "$origen/$carpeta"/*.md; do
        [ -f "$f" ] || fallar "No hay archivos .md en skills/publicadabra/$carpeta/."
        despues+=("$carpeta/$(basename "$f")")
    done
done
todas=()
for f in "$origen"/paginas/*.md; do
    [ -f "$f" ] || fallar 'No hay archivos en skills/publicadabra/paginas/.'
    todas+=("$(basename "$f" .md)")
done
for f in "${antes[@]}"; do
    [ -f "$origen/$f" ] || fallar "Falta skills/publicadabra/$f."
done

# La descarga liviana lleva, en este orden: la guía, la tabla de reglas compacta y estos trozos.
# Guía: archivos enteros. Se puede cambiar por una guía corta; si es un archivo que usan solo los
# livianos, alcanza con nombrarlo acá.
guia_liviana=(SKILL.md preguntas.md paises.md)
# Trozos: archivo, dos puntos y el número del punto. PAGINA se cambia por la página de venta.
trozos_livianos=(temas/garantia.md:1 plantillas/publicacion.md:7)
# Páginas con un liviano por país: las que así bajan más de un 15 % su tabla (Mercado Libre, 52 % en México).
livianos_por_pais=(mercadolibre)
for f in "${guia_liviana[@]}"; do
    [ -f "$origen/$f" ] || fallar "Falta skills/publicadabra/$f, que va en la guía liviana."
done

# Si aparece un archivo nuevo que este programa no conoce, mejor frenar que dejarlo afuera callado.
hay=$(find "$origen" -type f -name '*.md' | wc -l | tr -d ' ')
van=$(( ${#antes[@]} + ${#todas[@]} + ${#despues[@]} ))
for f in "${guia_liviana[@]}"; do
    case " ${antes[*]} ${despues[*]} " in *" $f "*) ;; *) van=$((van + 1)) ;; esac
done
[ "$hay" = "$van" ] || fallar "En skills/publicadabra/ hay $hay archivos .md y se iban a unir $van. Sumá el que falta en build.sh."
if grep -rq --include='*.md' '=== ARCHIVO: ' "$origen"; then
    fallar 'Un archivo de skills/publicadabra/ usa la marca "=== ARCHIVO: ", que es la que separa las partes.'
fi

titulo_de() { sed -n 's/^# //p' "$origen/paginas/$1.md" | head -n 1; }

# tabla_compacta <página> [país] [nombre del país] [con_fuentes]: las reglas de la página sin las columnas rotulo, fuente y leido.
# Con país, solo las filas que valen ahí. La columna pais se saca si no distingue nada. Lo que se
# perdería va al final de la columna regla: rige_desde, y leido si no es la fecha de casi todas.
# Con "con_fuentes", cada fila lleva el número de su link y los links van una sola vez, en una lista abajo.
# Arriba de la tabla dice cuántas están sin confirmar y, con país, cuántas oficiales de otro quedaron afuera.
tabla_compacta() {
    awk -v pagina="$1" -v pais="${2:-}" -v nombre="${3:-}" -v fuentes="${4:-}" '
        function limpiar(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
        # Una barra escrita \| es parte del texto: se guarda aparte y se devuelve igual.
        function con_barras(s,   x, k, i, r) {
            k = split(s, x, "\001"); r = x[1]
            for (i = 2; i <= k; i++) r = r "\\|" x[i]
            return r
        }
        BEGIN { quedan = split("id campo tipo valor exigencia pais alcance regla nivel" (fuentes != "" ? " fuente" : ""), va, " ") }
        { linea = $0; gsub(/\\\|/, "\001", linea) }
        !en_tabla && linea ~ /^\| *id *\| *campo *\|/ {
            n = split(linea, x, "|")
            for (i = 2; i < n; i++) lugar[limpiar(x[i])] = i
            en_tabla = 1; next
        }
        en_tabla && linea !~ /^\|/ { en_tabla = 0; next }
        en_tabla && linea !~ /^\|[-: |]+$/ {
            if (split(linea, x, "|") != n) { roto = 1; exit }
            p = limpiar(x[lugar["pais"]]); donde = "," p ","; gsub(/ /, "", donde)
            if (pais != "" && p != "todos" && !index(donde, "," pais ",")) {
                if (limpiar(x[lugar["nivel"]]) == "oficial") afuera++
                next
            }
            if (p != "todos") distingue = 1
            filas++
            for (i = 1; i <= quedan; i++) celda[filas, va[i]] = limpiar(x[lugar[va[i]]])
            if (celda[filas, "nivel"] == "sin_confirmar") dudosas++
            f = celda[filas, "fuente"]
            if (fuentes != "" && f ~ /http/) {
                if (!(f in numero)) { numero[f] = ++links; link[links] = f }
                celda[filas, "fuente"] = "F" numero[f]
            }
            leido[filas] = limpiar(x[lugar["leido"]])
            rige[filas] = limpiar(x[lugar["rige_desde"]])
            if (++veces[leido[filas]] > veces[comun]) comun = leido[filas]
            if (leido[filas] != leido[1]) varias = 1
        }
        END {
            for (i = 1; i <= quedan; i++) if (!(va[i] in lugar)) roto = 1
            if (!("leido" in lugar) || !("rige_desde" in lugar) || roto || !filas) exit 1
            if (pais != "") printf "Son las reglas anotadas para %s. Si una nombra a otra que no está acá, esa es de otro país.", nombre
            else if (distingue) printf "Son todas las reglas de esta página."
            else printf "Son todas las reglas de esta página, y cada una vale en todos sus países."
            if (fuentes != "") printf " Son %d. La última es `%s`. Si te llegó con un tramo salteado, pedí ese tramo solo. El link de cada una está abajo, en la lista de fuentes.", filas, celda[filas, "id"]
            else printf " El link de cada una está en `paginas/%s.md`, buscándola por su `id`.", pagina
            printf " Se revisaron el %s%s. Las de nivel `criterio_nuestro` se decidieron ese día.", comun, varias ? ", salvo las que dicen otra fecha" : ""
            if (dudosas) printf " **Sin confirmar: %d de %d.** Son las de nivel `sin_confirmar`: no se pudieron confirmar en la página oficial. Decíselo a la persona; si su pantalla muestra otra cosa, vale su pantalla.", dudosas, filas
            if (afuera) printf " **Quedaron afuera: %d.** Se leyeron en la página oficial de otro país y no se comprobó si valen en %s. Están en `%s`: si usás una, decí que es un consejo sin comprobar en su país.", afuera, nombre, (fuentes != "" ? "para_tu_ia/completo.md" : "paginas/" pagina ".md")
            printf "\n\n"
            if (pais != "") distingue = 0
            for (f = -1; f <= filas; f++) {
                renglon = "|"
                for (i = 1; i <= quedan; i++) {
                    c = va[i]
                    if (c == "pais" && !distingue) continue
                    if (f == -1) { renglon = renglon " " c " |"; continue }
                    if (f == 0) { renglon = renglon "---|"; continue }
                    s = con_barras(celda[f, c])
                    if (c == "regla" && rige[f] != "") s = s ". Rige desde el " rige[f]
                    if (c == "regla" && leido[f] != comun) s = s (celda[f, "nivel"] == "sin_confirmar" ? ". Anotada el " : ". Leída el ") leido[f]
                    renglon = renglon " " s " |"
                }
                print renglon
            }
            if (links) print "\nFuentes:\n"
            for (i = 1; i <= links; i++) print "- F" i ": " con_barras(link[i])
        }' "$origen/paginas/$1.md"
}

# pagina_corta <página> [país] [nombre]: el archivo de la página, con la tabla compacta en lugar de la suya.
# La tabla entera repite el link en cada fila y no entra de una vez en la lectura de muchas IA.
pagina_corta() {
    tabla_compacta "$1" "${2:-}" "${3:-}" con_fuentes > "$temporal/tabla" || return 1
    awk -v tabla="$temporal/tabla" '
        !hecha && /^\| *id *\| *campo *\|/ { while ((getline l < tabla) > 0) print l; hecha = en_tabla = 1; next }
        en_tabla && /^\|/ { next }
        { en_tabla = 0; print }
        END { if (!hecha) exit 1 }' "$origen/paginas/$1.md"
}

# armar <archivo> <país o ""> <título> <frase sobre qué trae> <página>...
armar() {
    local salida="$temporal/salida/$1" pais="$2" titulo="$3" trae="$4" p f
    shift 4
    local partes=("${antes[@]}")
    for p in "$@"; do partes+=("paginas/$p.md"); done
    partes+=("${despues[@]}")
    {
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
        for f in "${partes[@]}"; do
            printf '\n\n# === ARCHIVO: %s ===\n\n' "$f"
            case "$f" in
                paginas/*) pagina_corta "$(basename "$f" .md)" "$pais" "${pais:+$titulo}" || fallar "No se entiende la tabla de reglas de $f." ;;
                *) cat "$origen/$f" ;;
            esac
            # Si el archivo no termina en un renglón nuevo, se agrega.
            [ -z "$(tail -c 1 "$origen/$f")" ] || printf '\n'
        done
        printf '\n\n=== FIN ===\n'
    } > "$salida"
}

# Qué páginas van en cada país lo dice la línea "- paises:" de cada archivo de paginas/.
paginas_de() {
    local p lista
    for p in "${todas[@]}"; do
        lista=$(sed -n 's/^- paises: *//p' "$origen/paginas/$p.md" | head -n 1 | tr -d ' ')
        [ -n "$lista" ] || return 1
        case ",$lista," in *",$1,"*) printf '%s\n' "$p" ;; esac
    done
}
otra='Si la persona vende en una página que no está acá, no tenés sus límites'
armar_pais() {
    local lista paginas
    lista=$(paginas_de "$1") || fallar 'A un archivo de paginas/ le falta la línea "- paises:".'
    [ -n "$lista" ] || fallar "Ninguna página de venta sirve en $1."
    IFS=$'\n' read -r -d '' -a paginas <<< "$lista" || true
    armar "$1.md" "$1" "$2" "Es el archivo de $2: trae las ${#paginas[@]} páginas de venta que se ofrecen ahí. Hablale con \"$3\" en todos los mensajes y en las publicaciones, salvo que pida otra cosa. $otra: decilo." "${paginas[@]}"
}
armar_pais argentina 'Argentina' 'vos'
armar_pais mexico 'México' 'tú'
armar completo.md '' 'Todos los países' "Trae las ${#todas[@]} páginas de venta. Cuáles se ofrecen en cada país lo dice \`paises.md\`. $otra: decilo." "${todas[@]}"
for p in "${todas[@]}"; do
    t=$(titulo_de "$p")
    [ -n "$t" ] || fallar "paginas/$p.md no empieza con un título."
    armar "solo_$p.md" '' "$t" "De las páginas de venta, trae una sola: $t. $otra: pedile que baje el archivo de esa página o el de su país." "$p"
done

# trozo <archivo> <número>: ese punto del archivo, con su título, hasta el punto que sigue.
trozo() { awk -v punto="$2." '/^## [0-9]+\. / { va = ($2 == punto) } va' "$origen/$1"; }

nombre_de_pais() { sed -n "s/^| *\([^|]*[^| ]\) *| *\`$1\` *|.*/\1/p" "$origen/paises.md" | head -n 1; }

# armar_liviano <página> [país]
armar_liviano() {
    local p="$1" pais="${2:-}" archivo="liviano_$1${2:+_$2}.md" nombre='' titulo reglas f t punto
    titulo=$(titulo_de "$p")
    if [ -n "$pais" ]; then
        nombre=$(nombre_de_pais "$pais")
        [ -n "$nombre" ] || fallar "paises.md no dice cómo se llama $pais."
        titulo="$titulo, $nombre"
    fi
    reglas=$(tabla_compacta "$p" "$pais" "$nombre") || fallar "No se entiende la tabla de reglas de paginas/$p.md."
    {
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
        for f in "${guia_liviana[@]}"; do
            printf '\n\n# === ARCHIVO: %s ===\n\n' "$f"
            cat "$origen/$f"
            [ -z "$(tail -c 1 "$origen/$f")" ] || printf '\n'
        done
        printf '\n\n# === ARCHIVO: paginas/%s.md (solo las reglas) ===\n\n%s\n' "$p" "$reglas"
        for t in "${trozos_livianos[@]}"; do
            f=${t%:*}; f=${f//PAGINA/$p}; punto=${t##*:}
            printf '\n\n# === ARCHIVO: %s (solo el punto %s) ===\n\n' "$f" "$punto"
            trozo "$f" "$punto"
        done
        printf '\n\n=== FIN ===\n'
    } > "$temporal/salida/$archivo"
}
for t in "${trozos_livianos[@]}"; do
    for p in "${todas[@]}"; do
        f=${t%:*}; f=${f//PAGINA/$p}
        [ -f "$origen/$f" ] && [ -n "$(trozo "$f" "${t##*:}")" ] || fallar "No está el punto ${t##*:} de $f, que va en los livianos."
    done
done
for p in "${todas[@]}"; do
    case " ${livianos_por_pais[*]:-} " in
        *" $p "*)
            for pais in $(sed -n 's/^- paises: *//p' "$origen/paginas/$p.md" | head -n 1 | tr ',' ' '); do
                armar_liviano "$p" "$pais"
            done ;;
        *) armar_liviano "$p" ;;
    esac
done

# Un archivo viejo que ya no se arma confunde: se avisa y se frena, no se borra solo.
mkdir -p "$destino"
for f in "$destino"/*; do
    [ -e "$f" ] || continue
    [ -f "$temporal/salida/$(basename "$f")" ] || fallar "En para_tu_ia/ sobra $(basename "$f"): este programa no lo arma. Sacalo y corré de nuevo."
done

# Cada archivo se cambia de una sola vez, y solo si es distinto.
poner() {
    cmp -s "$1" "$2" && return 0
    cp "$1" "$2.nuevo" && mv -f "$2.nuevo" "$2"
}
for f in gemini-extension.json .claude-plugin/plugin.json; do
    sed -E "s/(\"version\": *\")[^\"]*\"/\\1$version\"/" "$raiz/$f" > "$temporal/$(basename "$f")"
    grep -q "\"version\": *\"$version\"" "$temporal/$(basename "$f")" || fallar "$f no tiene la línea de la versión."
done
for f in "$temporal"/salida/*; do poner "$f" "$destino/$(basename "$f")"; done
for f in gemini-extension.json .claude-plugin/plugin.json; do poner "$temporal/$(basename "$f")" "$raiz/$f"; done

printf 'Publicadabra %s: %s archivos en para_tu_ia/\n' "$version" "$(ls "$destino" | wc -l | tr -d ' ')"
for f in "$destino"/*; do
    printf '  %4s KB  %s\n' "$(( ($(wc -c < "$f") + 512) / 1024 ))" "$(basename "$f")"
done
