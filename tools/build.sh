#!/bin/bash
# Arma los archivos para la IA, en los dos idiomas:
#
#   castellano   para_tu_ia/    con lo que hay en skills/publicadabra/
#   inglés       for_your_ai/   con lo que hay en skills/publicadabra-en/
#
# Uso: bash tools/build.sh   (sin red; anda con el bash 3.2 de la Mac y en Linux)
# Correrlo dos veces da lo mismo. Los archivos de esas dos carpetas no se editan a mano. Lo que se les
# agrega arriba de cada parte está en tools/textos/, un archivo por idioma. En los dos se llaman igual:
#
#   argentina.md, mexico.md   todas las páginas de venta de ese país
#   completo.md               todas las páginas de venta, para los demás países
#   solo_<pagina>.md          una sola página de venta, para cuando el otro no entra
#   liviano_<pagina>.md       una sola página de venta y solo lo principal, para un chat gratis.
#                             Si la tabla cambia mucho según el país, uno por país: liviano_<pagina>_<pais>.md
#
# También copia el número de VERSION en gemini-extension.json y en .claude-plugin/plugin.json, y arma el
# programa de control en inglés: es el de castellano con otra palabra en la línea IDIOMA.
set -euo pipefail
export LC_ALL=C

raiz=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)

idioma=''
fallar() { printf 'No se armó nada nuevo. %s%s\n' "${idioma:+($idioma) }" "$1" >&2; exit 1; }

version=$(tr -d '[:space:]' < "$raiz/VERSION")
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fallar 'VERSION tiene que llevar tres números, como 1.0.0.'

temporal=$(mktemp -d)
trap 'rm -rf -- "$temporal"' EXIT

# de_idioma <es o en>: de dónde sale cada idioma, a dónde va y cómo se llama su archivo de textos.
de_idioma() {
    idioma=$1
    case "$1" in
        es) skill=skills/publicadabra carpeta=para_tu_ia ;;
        en) skill=skills/publicadabra-en carpeta=for_your_ai ;;
    esac
    origen="$raiz/$skill"
    . "$raiz/tools/textos/$1.sh"
}
idiomas=(es en)

# La descarga liviana lleva, en este orden: la guía, la tabla de reglas compacta y estos trozos.
# Guía: archivos enteros. Se puede cambiar por una guía corta; si es un archivo que usan solo los
# livianos, alcanza con nombrarlo acá.
guia_liviana=(SKILL.md preguntas.md paises.md)
# Trozos: archivo, dos puntos y el número del punto. PAGINA se cambia por la página de venta.
trozos_livianos=(temas/garantia.md:1 plantillas/publicacion.md:7)
# Páginas con un liviano por país: las que así bajan más de un 15 % su tabla (Mercado Libre, 52 % en México).
livianos_por_pais=(mercadolibre)

titulo_de() { sed -n 's/^# //p' "$origen/paginas/$1.md" | head -n 1; }

# tabla_compacta <página> [país] [nombre del país] [con_fuentes]: las reglas de la página sin las columnas rotulo, fuente y leido.
# Con país, solo las filas que valen ahí. La columna pais se saca si no distingue nada. Lo que se
# perdería va al final de la columna regla: rige_desde, y leido si no es la fecha de casi todas.
# Con "con_fuentes", cada fila lleva el número de su link y los links van una sola vez, en una lista abajo.
# Los textos salen de tools/textos/. Arriba de la tabla dice cuántas están sin confirmar y, con país, cuántas oficiales de otro quedaron afuera.
tabla_compacta() {
    awk -v carpeta="$carpeta" -v pagina="$1" -v pais="${2:-}" -v nombre="${3:-}" -v fuentes="${4:-}" '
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
            if (pais != "") printf ENVIRON["T_PAIS"], nombre
            else if (distingue) printf "%s", ENVIRON["T_TODAS_VARIOS"]
            else printf "%s", ENVIRON["T_TODAS"]
            if (fuentes != "") printf ENVIRON["T_CUANTAS"], filas, celda[filas, "id"]
            else printf ENVIRON["T_SIN_LINK"], pagina
            printf ENVIRON["T_REVISADAS"], comun, varias ? ENVIRON["T_SALVO"] : ""
            if (dudosas) printf ENVIRON["T_DUDOSAS"], dudosas, filas
            if (afuera) printf ENVIRON["T_AFUERA"], afuera, nombre, (fuentes != "" ? carpeta "/completo.md" : "paginas/" pagina ".md")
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
                    if (c == "regla" && rige[f] != "") s = s ENVIRON["T_RIGE"] rige[f]
                    if (c == "regla" && leido[f] != comun) s = s (celda[f, "nivel"] == "sin_confirmar" ? ENVIRON["T_ANOTADA"] : ENVIRON["T_LEIDA"]) leido[f]
                    renglon = renglon " " s " |"
                }
                print renglon
            }
            if (links) print "\n" ENVIRON["T_FUENTES"] "\n"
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
    local salida="$temporal/$idioma/$1" pais="$2" titulo="$3" trae="$4" p f
    shift 4
    local partes=("${antes[@]}")
    for p in "$@"; do partes+=("paginas/$p.md"); done
    partes+=("${despues[@]}")
    {
        principio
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
# armar_pais <país> <cómo se le habla al comprador>
armar_pais() {
    local lista paginas nombre
    lista=$(paginas_de "$1") || fallar 'A un archivo de paginas/ le falta la línea "- paises:".'
    [ -n "$lista" ] || fallar "Ninguna página de venta sirve en $1."
    nombre=$(nombre_de_pais "$1")
    [ -n "$nombre" ] || fallar "paises.md no dice cómo se llama $1."
    IFS=$'\n' read -r -d '' -a paginas <<< "$lista" || true
    armar "$1.md" "$1" "$nombre" "$(trae_pais "$nombre" "$2")" "${paginas[@]}"
}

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
        principio_liviano
        for f in "${guia_liviana[@]}"; do
            printf '\n\n# === ARCHIVO: %s ===\n\n' "$f"
            cat "$origen/$f"
            [ -z "$(tail -c 1 "$origen/$f")" ] || printf '\n'
        done
        printf '\n\n# === ARCHIVO: paginas/%s.md (%s) ===\n\n%s\n' "$p" "$texto_solo_reglas" "$reglas"
        for t in "${trozos_livianos[@]}"; do
            f=${t%:*}; f=${f//PAGINA/$p}; punto=${t##*:}
            printf "\n\n# === ARCHIVO: %s ($texto_solo_el_punto) ===\n\n" "$f" "$punto"
            trozo "$f" "$punto"
        done
        printf '\n\n=== FIN ===\n'
    } > "$temporal/$idioma/$archivo"
}

# armar_todo: todos los archivos del idioma elegido, en una carpeta temporal. Todavía no cambia nada.
armar_todo() {
    local f t p pais subcarpeta hay van
    mkdir "$temporal/$idioma"

    # Lo común a todas las páginas de venta, en el orden del recorrido. Las reglas de cada página van
    # entre "antes" y "despues": si a una IA le llega cortado, que lo primero sea lo que más importa.
    antes=(SKILL.md preguntas.md paises.md)
    despues=()
    for subcarpeta in temas fotos plantillas control; do
        for f in "$origen/$subcarpeta"/*.md; do
            [ -f "$f" ] || fallar "No hay archivos .md en $skill/$subcarpeta/."
            despues+=("$subcarpeta/$(basename "$f")")
        done
    done
    todas=()
    for f in "$origen"/paginas/*.md; do
        [ -f "$f" ] || fallar "No hay archivos en $skill/paginas/."
        todas+=("$(basename "$f" .md)")
    done
    for f in "${antes[@]}"; do
        [ -f "$origen/$f" ] || fallar "Falta $skill/$f."
    done

    for f in "${guia_liviana[@]}"; do
        [ -f "$origen/$f" ] || fallar "Falta $skill/$f, que va en la guía liviana."
    done

    # Si aparece un archivo nuevo que este programa no conoce, mejor frenar que dejarlo afuera callado.
    hay=$(find "$origen" -type f -name '*.md' | wc -l | tr -d ' ')
    van=$(( ${#antes[@]} + ${#todas[@]} + ${#despues[@]} ))
    for f in "${guia_liviana[@]}"; do
        case " ${antes[*]} ${despues[*]} " in *" $f "*) ;; *) van=$((van + 1)) ;; esac
    done
    [ "$hay" = "$van" ] || fallar "En $skill/ hay $hay archivos .md y se iban a unir $van. Sumá el que falta en build.sh."
    if grep -rq --include='*.md' '=== ARCHIVO: ' "$origen"; then
        fallar "Un archivo de $skill/ usa la marca \"=== ARCHIVO: \", que es la que separa las partes."
    fi

    armar_pais argentina 'vos'
    armar_pais mexico 'tú'
    armar completo.md '' "$texto_todos" "$(trae_todos)" "${todas[@]}"
    for p in "${todas[@]}"; do
        t=$(titulo_de "$p")
        [ -n "$t" ] || fallar "paginas/$p.md no empieza con un título."
        armar "solo_$p.md" '' "$t" "$(trae_una "$t")" "$p"
    done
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
    for f in "$raiz/$carpeta"/*; do
        [ -e "$f" ] || continue
        [ -f "$temporal/$idioma/$(basename "$f")" ] || fallar "En $carpeta/ sobra $(basename "$f"): este programa no lo arma. Sacalo y corré de nuevo."
    done
}
for i in "${idiomas[@]}"; do
    de_idioma "$i"
    armar_todo
done

idioma=''

# El control en inglés: el mismo programa, con otra palabra en la línea IDIOMA.
control=control/controlar.py
[ "$(grep -c "^IDIOMA = 'es'$" "$raiz/skills/publicadabra/$control")" = 1 ] || fallar "En skills/publicadabra/$control tiene que haber una sola línea IDIOMA = 'es'."
sed "s/^IDIOMA = 'es'$/IDIOMA = 'en'/" "$raiz/skills/publicadabra/$control" > "$temporal/controlar.py"

# Cada archivo se cambia de una sola vez, y solo si es distinto.
poner() {
    cmp -s "$1" "$2" && return 0
    cp "$1" "$2.nuevo" && mv -f "$2.nuevo" "$2"
}
for f in gemini-extension.json .claude-plugin/plugin.json; do
    sed -E "s/(\"version\": *\")[^\"]*\"/\\1$version\"/" "$raiz/$f" > "$temporal/$(basename "$f")"
    grep -q "\"version\": *\"$version\"" "$temporal/$(basename "$f")" || fallar "$f no tiene la línea de la versión."
done
for i in "${idiomas[@]}"; do
    de_idioma "$i"
    mkdir -p "$raiz/$carpeta"
    for f in "$temporal/$i"/*; do poner "$f" "$raiz/$carpeta/$(basename "$f")"; done
done
for f in gemini-extension.json .claude-plugin/plugin.json; do poner "$temporal/$(basename "$f")" "$raiz/$f"; done
poner "$temporal/controlar.py" "$raiz/skills/publicadabra-en/$control"

for i in "${idiomas[@]}"; do
    de_idioma "$i"
    printf 'Publicadabra %s: %s archivos en %s/\n' "$version" "$(ls "$raiz/$carpeta" | wc -l | tr -d ' ')" "$carpeta"
    for f in "$raiz/$carpeta"/*; do
        printf '  %4s KB  %s\n' "$(( ($(wc -c < "$f") + 512) / 1024 ))" "$(basename "$f")"
    done
done
