# Validación y estado del proyecto

**Fecha:** 28 de noviembre de 2026. **Herramienta:** JetBrains MPS 2026.2, build `MPS-262.11879.701`.

Se generó, compiló y ejecutó una copia limpia del proyecto con las tareas oficiales de Ant de MPS.
Las fuentes críticas de esa copia se compararon con las entregadas. La última ejecución no contiene
el código temporal de diagnóstico utilizado durante el desarrollo.

## Resultados comprobados

| Comprobación | Resultado |
|---|---|
| ModelChecker estándar sobre los seis aspectos del lenguaje | 0 errores y 0 advertencias. |
| ModelChecker estándar sobre los dos modelos de pruebas | 0 errores y 0 advertencias; 44 mensajes informativos esperados. |
| Generación y compilación del lenguaje y soluciones | `BUILD SUCCESSFUL`. |
| Suite nativa `PruebasRazonador` | 8/8 pruebas aprobadas. |
| Suite nativa `PruebasSemanticaEstatica` | 22/22 pruebas aprobadas. |
| Total JUnit de MPS | 30 ejecutadas, 0 errores, 0 fallos, 0 omitidas. |
| Compilación Java independiente | Correcta con `javac --release 17 -encoding UTF-8`. |
| Suite Java sobre fuentes compiladas | 44/44 comprobaciones aprobadas. |
| La misma suite Java sobre el JAR distribuido | 44/44 comprobaciones aprobadas. No son 88 casos distintos. |
| Generación TextGen | 3 reportes JSON; los dos modelos marcados `doNotGenerate` no se generan. |
| Lectura de los reportes JSON | Correcta; los tres tienen simulación completa. |

Las 22 pruebas nuevas comprueban 18 mensajes de error concretos (16 del dominio y dos de
estructura/alcance), tres árboles sin errores ni advertencias y el conjunto exacto del scope.
MPS añade `Error: ` al texto de los diagnósticos emitidos por nuestras Checking Rules; las
expectativas incluyen ese prefijo. Los mensajes estructurales conservan el texto exacto del
comprobador de MPS. No se sustituyeron por comprobaciones de «cualquier error».

El [resumen JUnit de la ejecución](resultados_mps.xml) conserva los 30 casos y sus resultados.

### Corrección después de la revisión en el IDE

La primera validación confirmó generación, compilación y 28 pruebas de comportamiento; no
incluyó el comprobador de modelos sobre la implementación del lenguaje. La revisión posterior
en el IDE mostró avisos de precedencia y paréntesis en `planestudios.typesystem`.

Se añadieron cuatro nodos `ParenthesizedExpression`: dos para agrupar disyunciones negadas y dos
para agrupar disyunciones en el operando derecho de otra disyunción. Se conservaron los nodos,
condiciones, mensajes y referencias originales. Además, se añadieron dos expectativas exactas
para la referencia ausente y la referencia fuera de alcance de los fixtures, manteniendo las
expectativas de `SEM09` y `SEM10`. La versión corregida se generó y compiló desde una nueva copia,
y sus **30 pruebas** se ejecutaron correctamente.

Se ejecutó además `ModelCheckerBuilder` con los siete comprobadores estándar de MPS sobre los
seis aspectos del lenguaje y los dos modelos de pruebas. La copia anterior reprodujo cuatro
diagnósticos únicos de precedencia en `Typesystem` y dos de referencias en los fixtures. La
copia corregida produjo **cero errores y cero advertencias** en esos ocho modelos, con 44
mensajes informativos. La captura del IDE agrupaba ocho entradas de precedencia; el comprobador
nativo identificó las cuatro posiciones distintas que se corrigieron. El resumen está en
[`resultados_modelchecker.json`](resultados_modelchecker.json).

Los diagnósticos de los modelos inválidos de la Sandbox se conservan: su presencia demuestra las
reglas del DSL. `doNotGenerate` controla la generación, no la revisión de esos modelos. Los
mensajes `Suppressed: Error` dentro de los tests son diagnósticos que las pruebas exigen.

## Salidas reales de TextGen

Las copias de estos reportes se conservan en `docs/ejemplos/` como evidencia; las carpetas de
código generado siguen excluidas de Git.

| Plan | Créditos totales | Tope semestral | Créditos de grado | Mínimo por prerrequisitos | Semestres simulados |
|---|---:|---:|---:|---:|---:|
| [Ingeniería de Sistemas](ejemplos/ingenieria_sistemas.json) | 32 | 12 | 30 | 4 | 4 |
| [Ciencias de la Computación](ejemplos/ciencias_computacion.json) | 44 | 10 | 40 | 1 | 6 |
| [Tecnología de Software](ejemplos/tecnologia_software.json) | 18 | 12 | 18 | 1 | 2 |

`semestresMinimos` es la cota basada en prerrequisitos **sin aplicar el tope de créditos**. La
simulación sí aplica ese tope y usa una heurística; no garantiza un calendario óptimo. Ciencias y
Tecnología son actualmente planes sin prerrequisitos. Ingeniería conserva una advertencia por el
prerrequisito redundante `DIS` de `TC`: ya está implicado por `EDD`.

## Reproducir la validación

La vía habitual para el equipo es abrir la carpeta raíz en MPS 2026.2, usar **Rebuild Language**
y **Check Language** sobre `planestudios`, y ejecutar **Run Tests** sobre `planestudios.tests`.
Para el reporte, generar un modelo válido de la Sandbox. Una revisión global también muestra
los diagnósticos intencionales de los ejemplos inválidos. La [guía de Andrés](GUIA_ANDRES.md)
describe el recorrido de demostración.

El archivo [`build.xml`](../build.xml) permite la misma generación y ejecución por terminal,
utilizando el Java y Ant que incluye MPS. Ejemplo Bash, desde la raíz del repositorio:

```bash
mps_dir="/ruta/a/MPS-2026.2"
"$mps_dir/jbr/bin/java" \
  -cp "$mps_dir/lib/ant/lib/*:$mps_dir/lib/*" \
  org.apache.tools.ant.Main -f build.xml \
  "-Dmps.home=$mps_dir" make test
```

Ejemplo PowerShell:

```powershell
$mpsDir = "C:\ruta\a\MPS 2026.2"
& "$mpsDir\jbr\bin\java.exe" `
  -cp "$mpsDir\lib\ant\lib\*;$mpsDir\lib\*" `
  org.apache.tools.ant.Main -f build.xml `
  "-Dmps.home=$mpsDir" make test
```

Los reportes JUnit se escriben en `build/qa/test-results/`, excluido de Git. En un servidor Linux
sin escritorio, el lanzador oficial de pruebas de esta versión necesita una pantalla X11 virtual
o disponible, incluso al utilizar el modo headless. Esta condición del entorno no afecta al uso
habitual desde MPS en un escritorio.

## Estado frente al enunciado

| Requisito | Estado de esta entrega |
|---|---|
| 10–15 conceptos propios, herencia e interfaces | **Pendiente del equipo:** hay 3 conceptos; todos heredan directamente de `BaseConcept`. `PlanEstudios` y `Materia` implementan `INamedConcept`. |
| Proyección no puramente textual | Existe editor tabular. |
| Scoping | Implementado y comprobado con una prueba de conjunto exacto. |
| Reglas de semántica estática | Tres Checking Rules nuevas; 11 diagnósticos identificados. |
| Tres ejemplos válidos | Existen y generan JSON tras eliminar cinco referencias vacías. |
| Tres ejemplos inválidos de la parte de Andrés | Agregados; se conservan además los dos ejemplos inválidos del razonador. |
| Razonador y generación | Existían; se conservaron sus algoritmos y se corrigió el escape JSON. |
| Pruebas automatizadas nativas | 30 operaciones ejecutadas satisfactoriamente. |
| PDF formal del Hito 1 y video | No incluidos en el ZIP recibido; confirmar su estado con el responsable de documentación. |

Que las pruebas pasen no completa por sí mismo la rúbrica: siguen pendientes el metamodelo exigido,
la documentación formal y la sustentación. La navegación y exposición deben ensayarse en el IDE.

## Observaciones para coordinar con Gabriel

Las reglas nuevas evitan que el puente reciba códigos repetidos, créditos no positivos y
prerrequisitos duplicados o ajenos. Quien use directamente las clases Java debe respetar esas
precondiciones: sus estructuras internas no las hacen cumplir por sí solas.

La auditoría también encontró puntos que no se modificaron en los algoritmos:

- `esConsistente()` solo expresa ausencia de ciclos y referencias inexistentes; los errores de
  créditos se consultan en los diagnósticos.
- `sucesores()` vuelve a recorrer las materias. Las cotas estándar O(V+E) de Tarjan y Kahn asumen
  acceso eficiente a la adyacencia y no representan automáticamente el coste de este código.
- Si el nombre del plan coincide exactamente con un código de materia, el puente puede atribuir
  a esa materia un error global del plan. Conviene separar ambos destinos al mejorar el puente.
- Las ocho pruebas nativas originales comprueban severidad, sin texto exacto; ampliarlas a
  inferencias numéricas concretas fortalecería la evidencia del razonador.

La parte de Andrés se explica y fundamenta en [GUIA_ANDRES.md](GUIA_ANDRES.md).

## Actualización 28-nov (integración final)

Después de esta validación se integraron en una sola versión la rama de complejidades, la corrección
del tope inválido y los conceptos nuevos de Daniel. Los puntos abiertos de esta auditoría quedaron
así:

| Punto | Estado |
|---|---|
| `sucesores()` recorría las materias (las cotas O(V+E) no se cumplían) | Corregido: lista de adyacencia construida una vez. |
| `esConsistente()` solo miraba ciclos y referencias | Corregido: ahora es falso si hay cualquier error. |
| Un error del plan podía caer en una materia con el mismo código que el nombre del plan | Corregido: los diagnósticos llevan ámbito (MATERIA, PLAN, SEMESTRE). |
| Escape JSON | Corregido en `Reporte` (comillas, barra invertida y caracteres de control). |
| Con tope 0 o negativo el razonador repetía el error sobre cada materia | Corregido: lo reporta solo SEM02. |
| 3 conceptos propios | Ahora 9 conceptos y 2 interfaces, con herencia (`MateriaObligatoria`, `MateriaElectiva`). |
| Planes de ejemplo sin prerrequisitos | Reemplazados: los tres planes válidos tienen prerrequisitos, áreas y plan sugerido. |

Los números de la tabla de resultados de arriba corresponden a la validación anterior. Con la
integración, la suite Java tiene 62 comprobaciones y `PruebasRazonador` 13 verificaciones; hay que
volver a ejecutar **Rebuild Project** y **Run Tests** en MPS 2026.2 para confirmar los totales.
