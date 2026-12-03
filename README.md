# CI-3661 — Tarea 2 (Prolog)

**Nombre:** Cristina Puyosa
**Carnet:** 23-10395
**Curso:** CI-3661, Septiembre–Diciembre 2026

## Contenido

- `prelaciones.pl`: Problema 1. Prelaciones entre materias: `prelacion_total/2`,
  `cadena/3`, `no_miembro/2` y `cadena_segura/3`.
- `academico.pl`: Problema 2. Base de datos académica: `profesor_de/2`,
  `aprobado/2`, `aplazado/1`, `aprobo_todas/2`, `puede_inscribir/2` y
  `companeros/2`.
- `listas.pl`: Problema 3. Compresión de listas por longitud de corridas:
  `comprimir/2` y `expandir/2`, con los auxiliares `count/4` y `expand/3`.
- `respuestas.txt`: respuestas escritas (1(c), 2(c), 2(e) y 3(c)) y declaración de
  uso de asistentes de IA.
- `pruebas_tarea2.pl`: pruebas públicas.

## Cómo ejecutar

Cada archivo carga en SWI-Prolog sin errores ni advertencias:

    swipl prelaciones.pl
    swipl academico.pl
    swipl listas.pl

Pruebas públicas:

    swipl -g run_tests -t halt pruebas_tarea2.pl

## Notas

- Solo se usó lo visto en la clase 8, sin `\+`, `not/1`, corte, `findall/3`,
  `bagof/3`, `setof/3`, `forall/2`, `assert/retract` ni predicados de biblioteca que
  resuelvan el problema. Solo se usan `append/3` y `\==` donde corresponde.
- Los hechos de las plantillas no se modificaron.
- La declaración de uso de IA está al inicio de `respuestas.txt`.
