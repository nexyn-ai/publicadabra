#!/usr/bin/env python3
"""Mira que el castellano y el inglés digan lo mismo. Uso: python3 tools/idiomas.py (lo corre probar.sh).

- Las reglas: todo igual menos la columna regla y, en las de tipo a_mano, la frase de valor. Esas dos se
  traducen, pero tienen que llevar los mismos números y los mismos textos entre acentos graves.
- El control: un solo programa. La copia en inglés cambia nada más que la línea IDIOMA, y cada mensaje
  tiene su traducción.
- Los links entre archivos del repositorio: que lleven a algo que existe.

Lo que no puede ver es si una frase quedó bien traducida. Sale 0 si está todo bien y 1 si algo falla.
"""
import ast
import re
import sys
import unicodedata
from pathlib import Path

raiz = Path(__file__).resolve().parents[1]
sys.dont_write_bytecode = True
sys.path.insert(0, str(raiz / 'skills/publicadabra/control'))
import controlar

CASTELLANO, INGLES = raiz / 'skills/publicadabra', raiz / 'skills/publicadabra-en'
# Frases que el control busca en una regla para saber qué revisar: si falta en un idioma, ahí no revisa.
FRASES = (('por variante', 'per variant'), ('link de la foto', 'link to the photo'))
fallas = []


def anotar(nombre, problemas, bien):
    if problemas:
        fallas.append(nombre)
    print('{}: {}'.format(nombre, 'falló\n- ' + '\n- '.join(problemas) if problemas else 'anduvo, ' + bien))


def numeros(texto):
    """Los números de un texto. 1.000 y 1,000 son el mismo, y 7,5 y 7.5 también."""
    hallados = re.findall(r'\d+(?:[.,]\d+)*', texto)
    return sorted(re.sub(r'[.,](?=\d{3}(?!\d))', '', x).replace(',', '.') for x in hallados)


def literales(texto):
    return sorted(re.findall(r'`([^`]*)`', texto))


def cargar(base):
    filas, paginas, _, errores = controlar.cargar_reglas(base)
    if errores:
        raise ValueError('\n'.join(errores))
    return filas, paginas


def comparar_reglas(castellano, ingles):
    """Qué tienen distinto las dos listas de reglas, además de las frases traducidas. Si nada, nada."""
    problemas = []
    grupos = [{}, {}]
    for grupo, filas in zip(grupos, (castellano, ingles)):
        for fila in filas:
            grupo.setdefault('{}/{}'.format(fila['carpeta'], fila['archivo'].name), []).append(fila)
    for archivo in sorted(set(grupos[0]) | set(grupos[1])):
        filas_es, filas_en = (grupo.get(archivo, []) for grupo in grupos)
        ids_es, ids_en = [x['id'] for x in filas_es], [x['id'] for x in filas_en]
        if ids_es != ids_en:
            solo_es = [x for x in ids_es if x not in ids_en]
            solo_en = [x for x in ids_en if x not in ids_es]
            problemas.append('{}: solo en castellano: {}; solo en inglés: {}{}'.format(
                archivo, ', '.join(solo_es) or 'ninguna', ', '.join(solo_en) or 'ninguna',
                '' if solo_es or solo_en else ' (están en otro orden, o repetidas)'))
            continue
        for es, en in zip(filas_es, filas_en):
            for columna in controlar.COLUMNAS:
                uno, otro = es[columna], en[columna]
                if columna == 'regla' or (columna == 'valor' and es['tipo'] == en['tipo'] == 'a_mano'):
                    if not uno.strip() or not otro.strip():
                        distinto = uno.strip() != otro.strip()
                    else:
                        distinto = numeros(uno) != numeros(otro) or literales(uno) != literales(otro)
                    if columna == 'valor':
                        distinto = distinto or any(bool(controlar.buscar_termino(uno, a)) != bool(controlar.buscar_termino(otro, b))
                                                   for a, b in FRASES)
                else:
                    distinto = uno != otro
                if distinto:
                    problemas.append('{}, {}: en castellano «{}» y en inglés «{}»'.format(es['id'], columna, uno, otro))
    return problemas


def comparar_paginas(castellano, ingles):
    """Prefijo, países, canales, campos y columnas de la planilla de cada página."""
    problemas = []
    for clave in sorted(set(castellano) | set(ingles)):
        uno, otro = castellano.get(clave, {}), ingles.get(clave, {})
        for dato in ('prefijo', 'paises', 'canales', 'campos', 'columnas'):
            if uno.get(dato) != otro.get(dato):
                problemas.append('{}/{}: {} no es igual en los dos idiomas'.format(clave[0], clave[1], dato))
    return problemas


def probar_reglas():
    try:
        (es, paginas_es), (en, paginas_en) = cargar(CASTELLANO), cargar(INGLES)
    except ValueError as exc:
        anotar('Reglas iguales en los dos idiomas', [str(exc)], '')
        return
    anotar('Reglas iguales en los dos idiomas', comparar_reglas(es, en) + comparar_paginas(paginas_es, paginas_en),
           '{} reglas'.format(len(es)))
    # Y una copia con algo tocado en un solo idioma no puede pasar.
    def tocada(condicion, columna, cambio):
        copia = [dict(x) for x in en]
        fila = next(x for x in copia if condicion(x))
        fila[columna] = cambio(fila[columna])
        return copia
    tocadas = [('una regla de menos', en[:-1]), ('una regla repetida', en + en[-1:]), ('dos en otro orden', [en[1], en[0]] + en[2:])]
    for columna in controlar.COLUMNAS:
        if columna not in ('regla', 'valor'):
            tocadas.append(('otro dato en ' + columna, tocada(lambda x: True, columna, lambda v: v + ' otro')))
    tocadas += [
        ('otro valor', tocada(lambda x: x['tipo'] == 'max_caracteres', 'valor', lambda v: v + '0')),
        ('otro número en regla', tocada(lambda x: numeros(x['regla']), 'regla', lambda v: re.sub(r'\d+', '987', v, count=1))),
        ('otro número en una a_mano', tocada(lambda x: x['tipo'] == 'a_mano' and numeros(x['valor']), 'valor', lambda v: re.sub(r'\d+', '987', v, count=1))),
        ('una regla sin texto', tocada(lambda x: x['regla'], 'regla', lambda v: '')),
    ]
    tocadas += [('sin la frase «{}»'.format(frase), tocada(lambda x: x['tipo'] == 'a_mano' and controlar.buscar_termino(x['valor'], frase), 'valor',
                                                         lambda v: 'Something else')) for _, frase in FRASES]
    sin_notar = [detalle for detalle, copia in tocadas if not comparar_reglas(es, copia)]
    anotar('Reglas iguales, copias tocadas', ['no se notó: ' + x for x in sin_notar], 'se notaron las {}'.format(len(tocadas)))


def probar_control():
    texto = (CASTELLANO / 'control/controlar.py').read_text(encoding='utf-8')
    copia = INGLES / 'control/controlar.py'
    problemas = []
    if not copia.is_file() or copia.read_text(encoding='utf-8') != texto.replace("\nIDIOMA = 'es'\n", "\nIDIOMA = 'en'\n") or "\nIDIOMA = 'es'\n" not in texto:
        problemas.append('la copia en inglés no es la del castellano. Los cambios van en skills/publicadabra/ y después: bash tools/build.sh')
    usados = set()
    for nodo in ast.walk(ast.parse(texto)):
        if isinstance(nodo, ast.Call) and isinstance(nodo.func, ast.Name) and nodo.func.id == 'T':
            if len(nodo.args) == 1 and isinstance(nodo.args[0], ast.Constant):
                usados.add(nodo.args[0].value)
            else:
                problemas.append('línea {}: adentro de T() va el mensaje escrito, no una cuenta'.format(nodo.lineno))
    for idioma, mensajes in controlar.MENSAJES.items():
        problemas += ['sin traducir ({}): {}'.format(idioma, x) for x in sorted(usados - set(mensajes))]
        problemas += ['traducido y sin usar ({}): {}'.format(idioma, x) for x in sorted(set(mensajes) - usados)]
        problemas += ['la traducción no lleva los mismos huecos ({}): {}'.format(idioma, x) for x, y in mensajes.items()
                      if sorted(re.findall(r'\{\d*\}', x)) != sorted(re.findall(r'\{\d*\}', y))]
    anotar('El mismo control en los dos idiomas', problemas, '{} mensajes'.format(len(usados)))


def anclas(archivo):
    """Cómo llama GitHub a cada título: minúsculas, sin signos y con guiones."""
    vistas = set()
    for _, linea in controlar.lineas_visibles(archivo.read_text(encoding='utf-8')):
        titulo = re.match(r'#{1,6} +(.*?) *$', linea)
        if titulo:
            limpio = ''.join(c for c in titulo.group(1).lower() if c in ' -_' or unicodedata.category(c)[0] in 'LMN')
            vistas.add(limpio.replace(' ', '-'))
    return vistas


def probar_links():
    archivos = [x for x in sorted(raiz.rglob('*.md')) if x.relative_to(raiz).parts[0] not in ('para_tu_ia', 'for_your_ai', 'dist')]
    problemas, cuantos = [], 0
    for archivo in archivos:
        texto = '\n'.join(re.sub(r'`[^`]*`', '', x) for _, x in controlar.lineas_visibles(archivo.read_text(encoding='utf-8')))
        for link in re.findall(r'\]\(([^)\s]+)\)', texto):
            if re.match(r'[a-z]+:', link):
                continue
            cuantos += 1
            ruta, _, ancla = link.partition('#')
            destino = (archivo.parent / ruta).resolve() if ruta else archivo
            if not destino.exists():
                problemas.append('{}: no existe {}'.format(archivo.relative_to(raiz), link))
            elif ancla and ancla not in anclas(destino):
                problemas.append('{}: no hay un título para {}'.format(archivo.relative_to(raiz), link))
    anotar('Links entre archivos', problemas, '{} links'.format(cuantos))


probar_reglas()
probar_control()
probar_links()
print('FALLÓ: {}.'.format(', '.join(fallas)) if fallas else 'TODO BIEN. Los dos idiomas coinciden.')
sys.exit(1 if fallas else 0)
