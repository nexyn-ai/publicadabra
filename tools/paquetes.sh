#!/bin/bash
# Arma los paquetes para instalar Publicadabra como skill: dos en castellano, con lo que hay en
# skills/publicadabra/, y dos en inglés, con lo que hay en skills/publicadabra-en/.
# Uso: bash tools/paquetes.sh   (sin red; anda con el bash 3.2 de la Mac y en Linux)
# Pide zip, unzip y python3. Correrlo dos veces da lo mismo, byte por byte.
#
#   dist/publicadabra-skill-claude_vX.Y.Z.zip   la carpeta publicadabra/ adentro: así la pide Claude
#   dist/publicadabra-skill-gemini_vX.Y.Z.zip   SKILL.md arriba de todo: así lo pide la app de Gemini
#
# Los de inglés empiezan con publicadabra-en-skill-. Los dos de un idioma traen los mismos archivos.
# dist/ no se sube al repositorio: los paquetes se publican con cada versión
# (.github/workflows/version.yml). Los de una versión anterior no se borran.
set -euo pipefail
export LC_ALL=C TZ=UTC

raiz=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)
destino="$raiz/dist"

fallar() { printf 'No se armó ningún paquete. %s\n' "$1" >&2; exit 1; }

for programa in zip unzip python3; do
    command -v "$programa" >/dev/null 2>&1 || fallar "No se encontró $programa."
done
version=$(tr -d '[:space:]' < "$raiz/VERSION")
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fallar 'VERSION tiene que llevar tres números, como 1.0.0.'

temporal=$(mktemp -d)
trap 'rm -rf -- "$temporal"' EXIT

# empaquetar <archivo> <desde qué carpeta> <qué>
empaquetar() {
    ( cd "$2" && find "$3" ! -name . | sed 's#^\./##' | sort | zip -q -X -9 "$1" -@ )
}

# armar_paquetes <nombre de la skill>: los dos de ese idioma, en una carpeta temporal.
armar_paquetes() {
    local nombre="$1" origen="$raiz/skills/$1" temporal="$temporal/$1" descripcion copia para_claude para_gemini f abierto
    mkdir "$temporal"

    # Lo que piden las dos apps: el nombre igual al de la carpeta y una descripción de hasta 1024 caracteres.
    # Acá se cuentan bytes, que son más que los caracteres cuando hay tildes: si entra así, entra seguro.
    [ -f "$origen/SKILL.md" ] || fallar "Falta skills/$nombre/SKILL.md."
    [ "$(sed -n 's/^name: *//p' "$origen/SKILL.md" | head -n 1)" = "$nombre" ] || fallar "En SKILL.md, name tiene que ser $nombre."
    descripcion=$(sed -n 's/^description: *//p' "$origen/SKILL.md" | head -n 1)
    [ -n "$descripcion" ] || fallar 'A SKILL.md le falta la descripción.'
    [ "${#descripcion}" -le 1024 ] || fallar "La descripción de SKILL.md mide ${#descripcion} bytes y el máximo es 1024."

    copia="$temporal/armado/$nombre"
    mkdir -p "$copia"

    # Afuera quedan los archivos ocultos y los que crea Python. Si aparece un tipo nuevo, mejor frenar:
    # la app de Gemini rechaza varios.
    ( cd "$origen" && find . \( -name '.?*' -o -name '__pycache__' \) -prune -o ! -type d ! -name '*.pyc' -print ) \
        | sed 's#^\./##' | sort > "$temporal/lista"
    while IFS= read -r f; do
        [ -f "$origen/$f" ] && [ ! -L "$origen/$f" ] || fallar "skills/$nombre/$f no es un archivo común."
        case "$f" in
            *.md|*.py) ;;
            *) fallar "skills/$nombre/$f es de un tipo que todavía no se probó. Sumalo en paquetes.sh si las apps lo aceptan." ;;
        esac
        mkdir -p "$copia/$(dirname "$f")"
        cp "$origen/$f" "$copia/$f"
    done < "$temporal/lista"
    [ -f "$copia/control/controlar.py" ] || fallar 'Falta control/controlar.py.'

    # Permisos y fecha fijos, para que el paquete dependa solo de lo que dicen los archivos.
    find "$copia" -type d -exec chmod 755 {} +
    find "$copia" -type f -exec chmod 644 {} +
    find "$copia" -exec touch -t 198001010000 {} +

    para_claude="$nombre-skill-claude_v$version.zip"
    para_gemini="$nombre-skill-gemini_v$version.zip"
    empaquetar "$temporal/$para_claude" "$temporal/armado" "$nombre"
    empaquetar "$temporal/$para_gemini" "$copia" .

    # Se abre cada paquete y se mira que traiga lo mismo, en su lugar, y que el control corra desde ahí.
    mkdir "$temporal/claude" "$temporal/gemini"
    unzip -q "$temporal/$para_claude" -d "$temporal/claude"
    unzip -q "$temporal/$para_gemini" -d "$temporal/gemini"
    [ "$(ls -A "$temporal/claude")" = "$nombre" ] || fallar "El paquete de Claude tiene que traer solo la carpeta $nombre/."
    for abierto in "$temporal/claude/$nombre" "$temporal/gemini"; do
        diff -r "$copia" "$abierto" >/dev/null || fallar 'Un paquete no trae lo mismo que la carpeta de la skill.'
        ( cd "$abierto" && python3 control/controlar.py --revisar-reglas ) > "$temporal/control" 2>&1 \
            || { cat "$temporal/control" >&2; fallar 'El control no anduvo desde el paquete abierto.'; }
    done
    mkdir "$temporal/listos"
    mv "$temporal/$para_claude" "$temporal/$para_gemini" "$temporal/listos/"
}
skills=(publicadabra publicadabra-en)
for s in "${skills[@]}"; do armar_paquetes "$s"; done

mkdir -p "$destino"
for s in "${skills[@]}"; do
    printf 'Publicadabra %s: 2 paquetes en dist/, con %s archivos cada uno\n' "$version" "$(wc -l < "$temporal/$s/lista" | tr -d ' ')"
    for f in "$temporal/$s"/listos/*.zip; do
        f=$(basename "$f")
        cp "$temporal/$s/listos/$f" "$destino/$f.nuevo" && mv -f "$destino/$f.nuevo" "$destino/$f"
        printf '  %4s KB  %s\n' "$(( ($(wc -c < "$destino/$f") + 512) / 1024 ))" "$f"
    done
done
