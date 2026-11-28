# Guía de Andrés: semántica estática del DSL

Esta guía explica tu aporte y cómo demostrarlo. **El proyecto actualizado se generó, compiló y probó con MPS 2026.2.** Consulta los resultados en el apartado de validación y en [VALIDACION.md](VALIDACION.md).

## 1. Entender el proyecto

El DSL `planestudios` permite describir planes académicos mediante materias, créditos y prerrequisitos. En MPS, el usuario edita una representación del modelo: el editor crea y modifica directamente un árbol de sintaxis abstracta, o AST. No escribe un archivo de texto que posteriormente deba interpretar un parser.

El modelo actual tiene tres conceptos propios:

- `PlanEstudios`: nombre, máximo de créditos por semestre, créditos exigidos para graduarse y materias.
- `Materia`: código —propiedad `name`—, nombre descriptivo, créditos y prerrequisitos.
- `RefPrerrequisito`: referencia a una materia que debe cursarse antes.

El árbol contiene planes, materias y nodos de referencia. Las referencias entre materias forman, además, el grafo que analiza el razonador.

**Tu responsabilidad es comprobar el significado básico de esos datos y sus referencias.** Gabriel tiene asignados los algoritmos del razonador, su integración, la simulación y la generación. Tu aporte prepara modelos semánticamente coherentes para que esos componentes trabajen sobre información válida.

### Dónde está cada parte

| Archivo | Para qué abrirlo |
|---|---|
| [Structure](../languages/planestudios/models/planestudios.structure.mps) | Identificar los conceptos, propiedades, hijos y referencias. |
| [Constraints](../languages/planestudios/models/planestudios.constraints.mps) | Revisar el alcance de los prerrequisitos. |
| [Typesystem](../languages/planestudios/models/planestudios.typesystem.mps) | Revisar las tres reglas nuevas y la protección previa al razonador. |
| [Sandbox de semántica](../solutions/planestudios.sandbox/models/planestudios.sandbox.semantica_invalida.mps) | Mostrar tres errores y corregirlos en vivo. |
| [Pruebas de semántica](../solutions/planestudios.tests/models/planestudios.tests.semantica@tests.mps) | Ejecutar `PruebasSemanticaEstatica`. |
| [Puente Java](../razonador-java/src/razonador/VerificadorMPS.java) | Entender cómo se trasladan los datos al razonador existente. |

Para recorrer y explicar las reglas, abre los archivos `.mps` dentro de MPS.

## 2. Las tres Checking Rules

Se usan **Checking Rules** del aspecto `Typesystem`: inspeccionan nodos y emiten diagnósticos. El DSL actual no tiene expresiones aritméticas ni condiciones booleanas; no corresponde atribuirle inferencia de esos tipos. El enunciado permite reglas de comprobación semántica.

| Regla | Código | Condición exigida |
|---|---|---|
| `check_PlanEstudios_parametros` | `SEM01` | Nombre del plan no vacío. |
| La misma | `SEM02` | Tope de créditos por semestre mayor que cero. |
| La misma | `SEM03` | Créditos de grado mayores que cero. |
| `check_Materia_datos` | `SEM04` | Código de materia no vacío. |
| La misma | `SEM05` | Código sin espacios al principio o al final. |
| La misma | `SEM06` | Nombre descriptivo de materia no vacío. |
| La misma | `SEM07` | Créditos de materia mayores que cero. |
| La misma | `SEM08` | Código único entre las materias del mismo plan. |
| `check_RefPrerrequisito_validez` | `SEM09` | Destino del prerrequisito seleccionado. |
| La misma | `SEM10` | Destino perteneciente al mismo plan de estudios. |
| La misma | `SEM11` | Destino no repetido entre los prerrequisitos de una materia. |

Las reglas emiten mensajes como `[SEM07] Los creditos de la materia deben ser mayores que cero.` MPS antepone `Error: ` al reporte; las pruebas comparan exactamente el mensaje completo, incluido ese prefijo.

Dos materias de planes diferentes pueden compartir código. La unicidad se exige dentro de cada plan. Cuando hay una duplicación, se señalan las dos materias; con prerrequisitos repetidos, se señalan las dos referencias.

## 3. Alcance, identidad y protección del razonador

El *scoping* ofrece como destinos las materias del **ancestro `PlanEstudios` de la referencia**. Esta elección importa en las pruebas: varios planes pueden estar contenidos dentro de un mismo `NodesTestCase`. Buscar únicamente la raíz física del modelo confundiría esos contextos.

La pertenencia se comprueba por identidad de nodos. Un `MAT1` del plan A y otro `MAT1` del plan B son materias diferentes, aunque se vean iguales por código. La regla `SEM10` detecta una referencia cruzada incluso si procede de copiar un modelo y el selector ya limita las opciones.

El alcance incluye la materia propietaria. Un autorrequisito continúa siendo representable, y el razonador de Gabriel lo denuncia como ciclo; así se conserva esa demostración existente.

La regla que llama al razonador contiene una **comprobación previa**, también llamada *guard*. Si encuentra datos básicos inválidos, termina esa llamada. Las tres reglas anteriores siguen siendo responsables de explicar el error al usuario.

Esto evita, por ejemplo, trasladar dos materias con igual código al [mapa Java del plan](../razonador-java/src/razonador/PlanEstudios.java), donde una sustituiría a la otra. También evita calcular el grafo a partir de destinos ausentes o ajenos. La protección no depende de que MPS ejecute primero una Checking Rule determinada: examina directamente las condiciones antes de construir el puente.

## 4. Tres ejemplos para tu demostración

Abre `planestudios.sandbox.semantica_invalida` en la Sandbox.

| Plan | Qué mostrar | Corrección |
|---|---|---|
| `SEM07 - Materia con cero creditos` | `ERR` tiene cero créditos. | Cambiar sus créditos a `3`. |
| `SEM08 - Codigo de materia duplicado` | Dos materias tienen código `DUP`. | Cambiar el código de la segunda a `DUP2`. |
| `SEM10 - Prerrequisito de otro plan` | `MAT2` apunta al `MAT1` de Ingeniería de Sistemas, pese a existir un `MAT1` local. | Volver a seleccionar el `MAT1` del plan actual. |

Los modelos inválidos tienen `doNotGenerate=true`; sirven para observar diagnósticos. Guarda una copia antes de corregirlos si deseas repetir la demostración. Para generar un reporte utiliza un modelo válido, como se explica a continuación.

## 5. Abrir, construir, probar y generar

Usa **MPS 2026.2**, la versión indicada por el repositorio.

1. Descomprime el proyecto y elige **File → Open** sobre la carpeta raíz, que contiene `.mps`, `languages` y `solutions`.
2. En el árbol del proyecto localiza el lenguaje `planestudios` y las soluciones `planestudios.razonador`, `planestudios.sandbox` y `planestudios.tests`.
3. Sobre el lenguaje `planestudios` (icono de lenguaje, no la raíz del proyecto) usa **Rebuild Language** y después **Check Language**. Este módulo debe quedar sin errores. La revisión global del proyecto también incluye los ejemplos inválidos de la Sandbox y, por diseño, muestra sus diagnósticos.
4. En `planestudios.tests`, abre el modelo `planestudios.tests.semantica@tests` y el caso `PruebasSemanticaEstatica`. Ejecuta **Run Tests** desde su menú contextual; también puedes ejecutar los tests de la solución completa para incluir los de Gabriel.
5. Abre los tres ejemplos de la sección anterior, observa sus diagnósticos y ensaya las correcciones.
6. Para generar, selecciona el modelo válido `planestudios.sandbox` y usa **Generate Model**. Busca los JSON bajo `solutions/planestudios.sandbox/source_gen/`. Ese resultado pertenece al TextGen y razonador existentes.

### Cómo interpretar los avisos de MPS

El panel **Run** informa si pasaron las pruebas ejecutadas. El **ModelChecker** comprueba los modelos seleccionados, incluido el código que implementa el lenguaje. Son verificaciones distintas: ejecutar correctamente las pruebas del DSL no sustituye revisar su implementación con **Check Language**.

En la revisión del 28 de noviembre se corrigieron cuatro expresiones del `Typesystem` que necesitaban agrupación explícita en el AST: dos negaciones de disyunciones y dos disyunciones situadas como operando derecho de otra disyunción. Se añadieron nodos `ParenthesizedExpression`; las condiciones y los mensajes se conservaron. La generación y las 28 pruebas iniciales habían pasado, pero esa validación del código del lenguaje estaba pendiente.

Los errores de los modelos `semantica_invalida` e `invalidos` son intencionales. `doNotGenerate=true` evita generar esos modelos; no elimina sus errores cuando se revisan con el comprobador. Conserva esos ejemplos para demostrar las validaciones.

Dentro de las pruebas, **Suppressed: Error** significa que el diagnóstico está declarado como esperado. Las pruebas exigen que aparezca en el nodo correspondiente. También se declararon explícitamente los mensajes estructurales de referencia ausente y de referencia fuera de alcance, manteniendo las comprobaciones de `SEM09` y `SEM10`.

Los avisos informativos de **API.Experimental** pertenecen a `ExpectedMessageContainer` de MPS. La advertencia **DIS ya está implicado por EDD** demuestra la detección de un prerrequisito redundante: no es un fallo de compilación.

### Qué comprueban las pruebas nuevas

La suite contiene 17 planes y 22 operaciones declaradas: 18 expectativas de mensaje exacto (16 del dominio y dos de estructura/alcance), tres comprobaciones de árbol completo sin errores ni advertencias y una comprobación del conjunto exacto del alcance. Incluye valores cero y negativos, casos válidos y un código idéntico usado en planes distintos.

Exigir el mensaje exacto evita que un error diferente haga pasar la prueba. Comprobar planes válidos ayuda a detectar falsos positivos. La prueba de alcance verifica que aparezcan todas las materias locales y ninguna ajena.

### Resultados de ejecución

| Verificación | Resultado |
|---|---|
| Comprobador de modelos sobre el lenguaje y los tests | **0 errores y 0 advertencias** en los seis aspectos del lenguaje y los dos modelos de pruebas. Los ejemplos inválidos de la Sandbox conservan sus diagnósticos. |
| Compilación y reconstrucción en MPS | **BUILD SUCCESSFUL**, MPS 2026.2, build MPS-262.11879.701. |
| Pruebas nativas de semántica y alcance | **22/22 aprobadas**, incluidos mensajes exactos, casos válidos y scope. |
| Pruebas nativas existentes del razonador | **8/8 aprobadas**; 30 pruebas nativas en total, sin fallos ni omitidas. |
| Pruebas Java y generación de reportes | **44/44 aprobadas** sobre fuentes compiladas con `--release 17` y sobre el JAR incluido; **3 JSON** generados por TextGen y leídos correctamente. |

Validación ejecutada el **28 de noviembre de 2026**, desde una copia limpia y mediante las tareas oficiales de Ant de MPS. Las pruebas conservan sus aserciones completas. Los ejemplos JSON están en [ejemplos](ejemplos).

## 6. Fundamento formal para la sustentación

Sea `M(P)` el conjunto de materias contenidas en el plan `P`; `R(m)`, sus referencias de prerrequisito; y `dest(r)`, la materia destino.

**Positividad:** los créditos de cada materia, el tope y los créditos de grado deben pertenecer a los enteros positivos: `n ∈ ℤ` y `n > 0`. Tener una propiedad entera no garantiza que su valor sea válido para este dominio.

**Unicidad:** para `a,b ∈ M(P)`, si `codigo(a) = codigo(b)`, entonces `a = b`. Dos nodos distintos del mismo plan no pueden representar el mismo código.

**Pertenencia:** para cada `r ∈ R(m)`, el destino existe y `dest(r) ∈ M(P)`, siendo `P` el plan de `m`. Esta condición depende del contexto del AST.

**Ausencia de duplicados:** para referencias diferentes `r,s ∈ R(m)`, debe cumplirse `dest(r) ≠ dest(s)`.

Las reglas recorren un modelo finito y comparan valores o nodos, por lo que terminan: estas propiedades son decidibles. Las referencias pueden formar ciclos, pero estas comprobaciones no recorren indefinidamente las referencias transitivas.

Con `V` materias y `d(m)` prerrequisitos por materia, las comparaciones por pares cuestan `O(V² + Σ d(m)²)`, considerando acotada la longitud de los textos y la profundidad del árbol de este metamodelo. Si se contabiliza el tamaño de los códigos, también debe incluirse el costo de compararlos. El alcance enumera las materias locales en `O(V)`; la búsqueda del ancestro depende de la profundidad del árbol.

Esto conecta `Structure` con AST y gramáticas de árboles, `Constraints` con alcance contextual y `Typesystem` con análisis estático y predicados de validez. La detección de ciclos y la simulación corresponden a la fundamentación del razonador de Gabriel.

## 7. Guion sugerido para tus 2–3 minutos

> Mi responsabilidad fue la semántica estática. El lenguaje representa planes de estudio y mi parte comprueba los datos básicos antes de que el razonador analice los prerrequisitos.
>
> Implementé el alcance de las referencias: cada prerrequisito puede seleccionar materias de su propio plan. Busco el ancestro PlanEstudios porque las pruebas pueden contener varios planes bajo una misma raíz. También compruebo la identidad del destino: compartir un código no convierte dos materias de planes diferentes en la misma materia.
>
> Organicé las comprobaciones en tres reglas: parámetros del plan, datos de la materia y validez del prerrequisito. Aquí muestro una materia con cero créditos, dos materias con el mismo código y una referencia a otro plan. Cada caso produce un mensaje identificable; al corregir su causa, esa validación deja de fallar.
>
> Antes de llamar al razonador se revisan estas condiciones. Esto evita convertir datos incompletos o ambiguos al modelo Java. Los algoritmos de ciclos, inferencias, simulación y el reporte son el aporte de Gabriel; mi parte establece las condiciones básicas de entrada.
>
> Las pruebas comprueban mensajes concretos, modelos válidos y el conjunto exacto del alcance. Formalmente revisamos positividad, unicidad y pertenencia sobre conjuntos finitos. El proceso termina y su costo principal proviene de las comparaciones por pares.

Presenta el trabajo integrado y verificado, sus resultados reales y las validaciones pendientes.

## 8. Pendientes del proyecto completo

El metamodelo sigue teniendo **tres conceptos propios**: faltan los 10–15 solicitados y una jerarquía de herencia propia del dominio; implementar `INamedConcept` no aumenta ese conteo. El PDF del Hito 1 y el video no vienen en el ZIP revisado.

Los ejemplos de Tecnología de Software y Ciencias de la Computación se repararon quitando referencias vacías. Actualmente tienen **cero prerrequisitos**: sirven como planes sin dependencias, pero conviene enriquecerlos con relaciones acordadas por el equipo para una demostración más representativa.

## Fuentes oficiales

- [MPS: Constraints](https://www.jetbrains.com/help/mps/constraints.html).
- [MPS: Scopes](https://www.jetbrains.com/help/mps/scopes.html).
- [MPS: Typesystem y Checking Rules](https://www.jetbrains.com/help/mps/typesystem.html).
- [MPS: Testing languages](https://www.jetbrains.com/help/mps/testing-languages.html).
- [MPS: estructura del proyecto](https://www.jetbrains.com/help/mps/mps-project-structure.html).

