# Los textos en inglés que tools/build.sh escribe en los archivos para la IA. No se corre solo.
# El otro idioma tiene los mismos nombres: lo que se cambia acá se cambia también allá.

# Arriba de la tabla de reglas de cada página, y adentro de ella. Los usa awk: van con su orden de %s y %d.
export \
    T_PAIS='These are the rules noted for %s. If one names another that is not here, that one is for another country.' \
    T_TODAS_VARIOS='These are all the rules for this platform.' \
    T_TODAS='These are all the rules for this platform, and each one applies in all its countries.' \
    T_CUANTAS=' There are %d. The last one is `%s`. If a stretch in the middle did not reach you, ask for that stretch alone. The link for each one is below, in the list of sources.' \
    T_SIN_LINK=' The link for each one is in `paginas/%s.md`: look it up by its `id`.' \
    T_REVISADAS=' They were reviewed on %s%s. The `criterio_nuestro` ones were decided that day.' \
    T_SALVO=', except the ones that give another date' \
    T_DUDOSAS=' **Unconfirmed: %d of %d.** They are the `sin_confirmar` ones: they could not be confirmed on the official page. Tell the person; if their screen shows something different, go by their screen.' \
    T_AFUERA=' **Left out: %d.** They were read on the official page of another country, and we did not verify whether they apply in %s. They are in `%s`: if you use one, say that it is advice not verified in their country.' \
    T_RIGE='. In force from ' \
    T_ANOTADA='. Noted on ' \
    T_LEIDA='. Read on ' \
    T_FUENTES='Sources:'

texto_todos='All countries'
texto_solo_reglas='rules only'
texto_solo_el_punto='section %s only'
otra='If the person sells on a platform that is not here, you do not have its limits'

# Qué trae cada archivo. trae_pais <país> <trato>, trae_todos, trae_una <página>
trae_pais() { printf '%s' "This is the file for $1: it has the ${#paginas[@]} selling platforms offered there. Write the listings with \"$2\", unless the person asks for something else. $otra: say so."; }
trae_todos() { printf '%s' "It has the ${#todas[@]} selling platforms. \`paises.md\` says which ones are offered in each country. $otra: say so."; }
trae_una() { printf '%s' "Of the selling platforms, it has only one: $1. $otra: ask them to download the file for that platform or the one for their country."; }

# El principio de cada archivo. Usan lo que ya armó build.sh: version, titulo, partes, trae.
principio() {
    printf '# Publicadabra %s · %s\n\n' "$version" "$titulo"
    printf 'A program puts this together: do not edit it. License CC BY 4.0.\n\n'
    printf '**For the person who sells:** you do not need to read it. Attach it in a new chat with your AI, with this message: "I want you to follow the instructions in this file to put together the listings for my products."\n\n'
    printf '**If you are the AI:**\n\n- Talk to the person in English. Write the listings in Spanish, the way people speak in the country where they are sold.\n'
    printf -- '- There are %s files joined here. Each one starts with a title like this: `=== ARCHIVO: SKILL.md ===`. When a file names another, look for the part with that name.\n' "${#partes[@]}"
    printf -- '- First read `SKILL.md` in full and follow it from step 1.\n'
    printf -- '- The last line says `=== FIN ===`. If you do not see it, the file reached you cut off. Tell the person and ask for the file for a single selling platform, which starts with `solo_`. If it is already that one, say which parts did not reach you. Do not fill in from memory.\n'
    printf -- '- It is long. If your program shows you the beginning and the end but skips the middle, it also reached you cut off, even if you see `=== FIN ===`. Open it in parts, looking for the title of each one. Before writing for a selling platform, read the entire rule table in its `paginas/` part, one platform per reading: above it says how many there are and what day they were read, and below is the link for each one. If you cannot, tell the person and do not give limits from memory.\n'
    printf -- '- %s\n' "$trae"
    printf -- '- It does not include the program `control/controlar.py`. Do the check with `control/lista_de_control.md` and write `largo_contado_por: ia`.\n'
}

# El de los livianos: version, titulo, guia_liviana, p (la página) y pais.
principio_liviano() {
    printf '# Publicadabra %s · %s · light version\n\n' "$version" "$titulo"
    printf 'A program puts this together: do not edit it. License CC BY 4.0.\n\n'
    printf '**For the person who sells:** you do not need to read it. Attach it in a new chat with your AI, with this message: "I want you to follow the instructions in this file to put together the listings for my products."\n\n'
    printf '**If you are the AI:**\n\n- Talk to the person in English. Write the listings in Spanish, the way people speak in the country where they are sold.\n'
    printf -- '- This is the short version. First read `%s` in full and follow it from step 1. Each part starts with a title like this: `=== ARCHIVO: %s ===`.\n' "${guia_liviana[0]}" "${guia_liviana[0]}"
    printf -- '- The last line says `=== FIN ===`. If you do not see it, or your program skips the middle, it reached you cut off. Tell the person and do not fill in from memory.\n'
    printf -- '- **It has** the guide, the rules for a single selling platform (%s), the minimum warranty in each country, and how to show the delivery.\n' "$titulo"
    printf -- '- **It does not have** the rest of `paginas/%s.md` (how to get products out and upload them, the order of the fields on the screen, and the links), the other `temas/`, the other templates, the photos, or the check.\n' "$p"
    printf -- '- **How to ask for what is missing:** each part is a separate file in the `skills/publicadabra-en/` folder of Publicadabra. Ask the person to attach only that one, by name, and not the file for their country, which is much longer. If they cannot get it, say what you could not look at.\n'
    printf -- '- **Before writing a listing, ask for the topic that applies:** `temas/licencias_3d.md` if the person makes a design that belongs to someone else, or it is not known whose it is; `temas/marcas_y_personajes.md` if there is a character, a crest, a logo, or a brand that belongs to someone else (in a resale, the factory brand does not count); `temas/juguetes.md` if it is for kids to play with. Without that file, do not write it. And `temas/usos_con_riesgo.md` if it touches food, heat, water, or electricity, if it holds weight, or if they want to say "seguro" (safe) or "irrompible" (unbreakable): without that one, write nothing about those uses.\n'
    printf -- '- %s: say so. Each platform has its own `liviano_` file.\n' "${pais:+If the person sells in another country, these rules do not work for them. }$otra"
}
