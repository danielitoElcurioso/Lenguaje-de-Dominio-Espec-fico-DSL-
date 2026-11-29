# DSL de Planes de Estudio con Razonador (JetBrains MPS)

Proyecto de Teoría de la Computación: un Lenguaje de Dominio Específico para describir planes de
estudio (materias obligatorias y electivas, créditos, prerrequisitos, correquisitos, áreas y un
plan sugerido por semestres) con un **razonador** que verifica el plan, deduce
información nueva y simula el avance semestre a semestre.

El reto central: el proyecto no consiste únicamente en crear una sintaxis agradable, sino en dotar al
lenguaje de un razonador capaz de analizar los modelos escritos por un usuario, verificar propiedades
formales, detectar inconsistencias o deducir nueva información de forma automática.

**Versión de MPS:** 2026.2 (todo el equipo debe usar la misma).

## Estructura del repositorio

```
.mps/                             proyecto de MPS (abrir esta carpeta raíz con File → Open)
languages/planestudios/           el lenguaje: structure, editor, constraints, typesystem, behavior
solutions/planestudios.razonador/ el razonador empaquetado (lib/razonador.jar) para usarlo desde MPS
solutions/planestudios.sandbox/   modelos de ejemplo: válidos (se generan) e inválidos (no se generan)
solutions/planestudios.tests/     pruebas automáticas jetbrains.mps.lang.test
razonador-java/                   código fuente del razonador y sus 62 pruebas (fuera de MPS)
docs/                             validación y guía de la semántica estática (Andrés)
```

## Cómo trabajar

1. `git pull`
2. Abrir la carpeta raíz en MPS (**File → Open**).
3. Clic derecho en el lenguaje `planestudios` → **Rebuild Language**, luego **Build → Rebuild Project**.
4. Al terminar: `git add . && git commit -m "..." && git push`.

No subir archivos por la web de GitHub ni las carpetas `source_gen` / `classes_gen` (el `.gitignore`
ya las excluye). Si MPS muestra "Perform Quick Fixes" en la validación, **no** aplicarlo sin revisar:
puede borrar datos de los modelos.

## El lenguaje

**9 conceptos y 2 interfaces propias**, con herencia, composición y referencias:

| Concepto | Tipo | Qué representa | Contenido |
|---|---|---|---|
| `PlanEstudios` (raíz) | concepto | Un plan de estudios | `name`, `maxCreditosSemestre`, `creditosGrado`; hijos: materias, áreas, semestres |
| `Materia` | concepto | Una materia | `name` (código, ej. MAT1), `nombre`, `creditos`; hijos: prerrequisitos, correquisitos |
| `MateriaObligatoria` | **extends Materia** | Materia que todo estudiante debe ver | hereda todo de `Materia` |
| `MateriaElectiva` | **extends Materia** | Materia opcional | hereda todo de `Materia` |
| `RefPrerrequisito` | referencia | "esta materia exige aquella antes" | referencia a una `Materia` |
| `RefCorequisito` | referencia | "esta materia se ve junto con aquella (o después)" | referencia a una `Materia` |
| `RefMateria` | referencia | materia incluida en un área o un semestre | referencia a una `Materia` |
| `Area` | concepto | Área de formación | `nombre`; hijos: materias del área |
| `Semestre` | concepto | Semestre del plan sugerido | `numero`; hijos: materias sugeridas |
| `INombrable` | interfaz | elementos con nombre | la implementan `PlanEstudios`, `Materia`, `Area` |
| `IConCreditos` | interfaz | elementos que suman créditos | la implementa `Materia` |

`PlanEstudios` y `Materia` implementan además `INamedConcept` (de MPS) para que los prerrequisitos se
elijan por código.

**Editor:** el plan se muestra con un encabezado, una **tabla** (`jetbrains.mps.lang.editor.table`)
con una fila por materia —la primera columna es la materia, con su etiqueta `[obligatoria]` o
`[electiva]` y sus correquisitos (`co:`), y las siguientes sus prerrequisitos— y debajo las secciones
**áreas de formación** y **plan sugerido por semestres**. Las filas nuevas se crean como
`MateriaObligatoria`.

## El razonador

El plan se modela como un grafo dirigido (prerrequisito → materia). Un plan es consistente sii ese
grafo es un DAG, es decir, "debe verse antes de" es un orden parcial estricto.

V = número de materias, E = número de relaciones de prerrequisito, S = número de semestres simulados (S ≤ V).

| Función | Algoritmo | Complejidad |
|---|---|---|
| Lista de adyacencia de sucesores | se construye una vez al crear el razonador | O(V+E) |
| Ciclos de prerrequisitos | Tarjan (componentes fuertemente conexas) | O(V+E) |
| Materias inalcanzables | Kahn (lo que no entra al orden topológico) | O(V log V + E) |
| Prerrequisitos transitivos | BFS desde cada materia (cierre transitivo) | O(V·(V+E)) |
| Prerrequisitos redundantes | Reducción transitiva, reutilizando el cierre | O(V·(V+E)) |
| Semestres mínimos y ruta crítica | Camino más largo en un DAG (sobre el orden de Kahn) | O(V log V + E) |
| Simulación semestre a semestre | Sistema de transición con heurística voraz por ruta crítica | O(S·(V log V + E)) |

La verificación completa que corre en el editor queda en O(V·(V+E)), dominada por el cierre
transitivo. El log V de Kahn viene de usar un `TreeSet` para que el orden sea determinista
(alfabético); con una cola simple sería O(V+E).

**Limitación conocida:** Tarjan está implementado de forma recursiva, así que una cadena de
prerrequisitos de varios miles de materias desborda la pila de Java (medido: ~5 000). Un plan real
tiene del orden de 50 a 100 materias, así que no afecta, pero una versión iterativa lo evitaría.

Con tope de créditos, el reparto óptimo es NP-difícil (scheduling con precedencias); por eso el
simulador usa una heurística. Detalle completo en [`razonador-java/README.md`](razonador-java/README.md).

Además, el razonador da significado a los conceptos de herencia y de plan sugerido:

| Verificación | Cómo se decide | Complejidad |
|---|---|---|
| Una **obligatoria** no puede depender (directa o transitivamente) de una **electiva** | cierre transitivo | O(V·(V+E)) |
| **Correquisitos**: no propios ni inexistentes; no crean orden estricto (no forman ciclos) | recorrido | O(V+E) |
| **Plan sugerido**: cada prerrequisito en un semestre anterior, cada correquisito en el mismo o anterior, ningún semestre sobre el tope, ninguna materia en dos semestres | tabla materia → semestre | O(V+E) |

**En MPS:** la regla de Typesystem `check_PlanEstudios_razonador` llama al razonador cada vez que se
edita un plan y marca en rojo los ciclos, materias inalcanzables, materias que exceden el tope,
obligatorias que dependen de electivas, errores de correquisitos y del plan sugerido (sobre la
materia o sobre el semestre); en amarillo los prerrequisitos redundantes; y como error del plan los
créditos insuficientes. Antes, las reglas de Andrés (SEM01–SEM11) validan los datos de entrada.

## Generador (TextGen)

Cada plan válido de la Sandbox se genera como un archivo `<nombre del plan>.json` con el reporte
completo del razonador: diagnósticos, electivas, plan sugerido, orden topológico, semestres mínimos,
ruta crítica, prerrequisitos transitivos de cada materia y la simulación semestre a semestre. Para
verlo: clic derecho en el modelo → **Preview Generated Text** (o **Generate Model**). El archivo queda en
`solutions/planestudios.sandbox/source_gen/` (no se sube a git; se regenera).

## Pruebas automáticas (`jetbrains.mps.lang.test`)

Hay dos casos de prueba en `solutions/planestudios.tests`. En ambos, cada nodo marcado con
*has error* / *has warning* debe recibir ese mensaje y los demás no deben tener ninguno.

**`PruebasRazonador`** (Gabriel) — 9 planes, 13 verificaciones:

| Plan de prueba | Qué verifica |
|---|---|
| Plan minimo valido | un plan correcto no produce errores ni advertencias |
| Ingenieria de Sistemas | inferencia: en TC el prerrequisito DIS es redundante (warning) |
| Plan con ciclo | ciclo A → B → C → A (error en las tres) y D inalcanzable (error) |
| Plan con auto-prerrequisito | una materia que se exige a sí misma es un ciclo |
| Plan con tope excedido | PG supera el tope (error) y el plan no suma los créditos del grado (error del plan) |
| Ciencias de la Computacion | electivas, áreas y plan sugerido correctos: sin errores |
| Tecnologia de Software | correquisito en el mismo semestre: sin errores |
| Plan sugerido inconsistente | correquisito posterior, prerrequisito en el mismo semestre, obligatoria que depende de una electiva y semestre sobre el tope |
| Correquisito de si misma | una materia no puede ser su propio correquisito |

**`PruebasSemanticaEstatica`** (Andrés) — scoping y reglas SEM01–SEM11; ver
[`docs/VALIDACION.md`](docs/VALIDACION.md).

Para correrlas: clic derecho en la solución `planestudios.tests` → **Run Tests**.

## Modelos de la Sandbox

| Modelo | Tipo | Qué demuestra |
|---|---|---|
| `sandbox` — Ingenieria de Sistemas | válido | 9 obligatorias, 3 áreas y plan sugerido en 4 semestres; advertencia: en TC el prerrequisito DIS es redundante |
| `CienciasComputacion` — Ciencias de la Computacion | válido | 12 materias (2 electivas), 3 áreas, plan sugerido en 6 semestres con tope de 10 |
| `TecnologiaSoftware` — Tecnologia de Software | válido | correquisito (laboratorio junto con Bases de Datos), 1 electiva, 4 áreas |
| `invalidos` — Plan con ciclo | inválido | ciclo A → B → C → A y D inalcanzable |
| `invalidos` — Plan con tope excedido | inválido | materia de 12 créditos con tope de 10 y créditos insuficientes |
| `invalidos` — Plan sugerido inconsistente | inválido | errores del plan sugerido, de correquisitos y de obligatoria que depende de electiva |
| `semantica_invalida` (Andrés) | inválido | créditos en cero, código duplicado, prerrequisito de otro plan |

Los modelos `invalidos` y `semantica_invalida` están marcados para no generarse (MPS no genera
modelos con errores).

## Avance del proyecto

| Parte | Responsable | Estado |
|---|---|---|
| `.gitignore` para MPS y Java | Miguel Ángel Cortés | ✅ hecho |
| Structure: 9 conceptos, herencia (obligatoria/electiva) e interfaces | Daniel Mauricio Jiménez | ✅ hecho |
| Editor con proyección tabular, áreas y plan sugerido | Gabriel Felipe Ruiz | ✅ hecho |
| Constraints (scoping) y reglas de tipos SEM01–SEM11 | Andrés Felipe Camargo | ✅ hecho |
| Razonador (verificación, inferencia, simulación) e integración en MPS | Gabriel Felipe Ruiz | ✅ hecho |
| Generator / TextGen (reporte JSON) | Gabriel Felipe Ruiz | ✅ hecho |
| Sandbox: 3 planes válidos y 6 inválidos | Daniel, Andrés y Gabriel | ✅ hecho |
| Pruebas `lang.test` (razonador y semántica estática) | Gabriel y Andrés | ✅ hecho |
| PDF del Hito 1, tabla de teoría y guion del video | Miguel Ángel Cortés | fuera del repositorio |

### Aportes de Gabriel Felipe Ruiz (rol: Razonador y generador)

- **25-nov — Razonador en Java** (`razonador-java/`): modelo del plan como grafo; verificación de
  ciclos (Tarjan), materias inalcanzables (Kahn), prerrequisitos inexistentes, tope de créditos y
  créditos de grado; inferencia del cierre transitivo, prerrequisitos redundantes, semestres mínimos y
  ruta crítica; simulador semestre a semestre; reporte JSON. Pruebas automáticas sin dependencias.
- **25-nov — Reconstrucción del proyecto MPS:** se restauraron desde el historial de git los modelos
  del lenguaje que se habían borrado, se agregaron el descriptor del lenguaje (`.mpl`) y la carpeta
  `.mps/`, se quitó el código generado que se había subido y se corrigió `cretitosGrado → creditosGrado`.
- **25-nov — Editor:** proyección del plan con encabezado y tabla de materias × prerrequisitos;
  `PlanEstudios` y `Materia` pasan a implementar `INamedConcept` para poder elegir los prerrequisitos
  por código.
- **25-nov — Integración del razonador en MPS:** clase puente `VerificadorMPS`, solución
  `planestudios.razonador` con el jar, y la regla de Typesystem `check_PlanEstudios_razonador`.
  Verificado en MPS 2026.2: detecta el ciclo A → B → C → A, la materia D inalcanzable y el
  prerrequisito redundante de TC.
- **25-nov — Generador y pruebas:** TextGen que convierte cada plan válido en un reporte JSON con
  las deducciones del razonador; separación de la Sandbox en modelos válidos e inválidos; solución
  `planestudios.tests` con el caso `PruebasRazonador` (5 planes, 8 verificaciones de errores y
  advertencias).
- **28-nov — Revisión e integración final:** complejidades corregidas (lista de adyacencia; Tarjan
  pasa de cuadrático a O(V+E)); el razonador ya no repite el error de tope cuando el tope es inválido;
  semántica para los conceptos nuevos de Daniel (obligatorias/electivas, correquisitos, plan sugerido
  por semestres); editor para áreas, semestres y correquisitos; diagnósticos con ámbito (materia,
  plan o semestre); Sandbox con un modelo por plan y sin códigos duplicados; pruebas ampliadas
  (62 en Java, 13 verificaciones en `PruebasRazonador`).

### Limitaciones conocidas

- Tarjan es recursivo: una cadena de ~5 000 materias desborda la pila (un plan real tiene < 100).
- La simulación usa una heurística: el reparto óptimo con tope de créditos es NP-difícil. La
  simulación no tiene en cuenta los correquisitos; el plan sugerido sí se verifica contra ellos.
- En el editor, una materia se crea como obligatoria; cambiarla a electiva requiere crearla de nuevo
  (MPS no cambia el concepto de un nodo conservando las referencias que apuntan a él).
- El alcance (scoping) por plan está implementado para prerrequisitos; correquisitos, áreas y
  semestres usan el alcance por defecto (todas las materias del modelo). Por eso la Sandbox tiene un
  plan por modelo.
