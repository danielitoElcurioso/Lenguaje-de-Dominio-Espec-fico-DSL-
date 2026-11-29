<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:da94d0a2-ad27-454c-93d8-4fcd6288ba19(planestudios.sandbox)">
  <persistence version="9" />
  <languages>
    <use id="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a" name="planestudios" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a" name="planestudios">
      <concept id="4328918987950113750" name="planestudios.structure.PlanEstudios" flags="ng" index="1Q9EGO">
        <property id="4328918987950113814" name="maxCreditosSemestre" index="1Q9ENO" />
        <property id="4328918987950113819" name="creditosGrado" index="1Q9ENT" />
        <child id="4328918987950113832" name="materia" index="1Q9ENa" />
      </concept>
      <concept id="4328918987950113806" name="planestudios.structure.RefPrerrequisito" flags="ng" index="1Q9ENG">
        <reference id="4328918987950113839" name="materia" index="1Q9ENd" />
      </concept>
      <concept id="4328918987950113805" name="planestudios.structure.Materia" flags="ng" index="1Q9ENJ">
        <property id="4328918987950113826" name="creditos" index="1Q9EN0" />
        <property id="4328918987950113825" name="nombre" index="1Q9EN3" />
        <child id="4328918987950113834" name="prerrequisitos" index="1Q9EN8" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <child id="5169995583184591170" name="smodelAttribute" index="lGtFl" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
      <concept id="3717301156197626279" name="jetbrains.mps.lang.core.structure.BasePlaceholder" flags="ng" index="3DQ70j" />
      <concept id="709746936026466394" name="jetbrains.mps.lang.core.structure.ChildAttribute" flags="ng" index="3VBwX9">
        <property id="709746936026609031" name="linkId" index="3V$3ak" />
        <property id="709746936026609029" name="role_DebugInfo" index="3V$3am" />
      </concept>
    </language>
  </registry>
  <node concept="1Q9EGO" id="3Kjqe9aeS0a">
    <property role="TrG5h" value="Ingenieria de Sistemas" />
    <property role="1Q9ENO" value="12" />
    <property role="1Q9ENT" value="30" />
    <node concept="1Q9ENJ" id="3Kjqe9aeS01" role="1Q9ENa">
      <property role="TrG5h" value="MAT1" />
      <property role="1Q9EN3" value="Calculo I" />
      <property role="1Q9EN0" value="4" />
    </node>
    <node concept="1Q9ENJ" id="3Kjqe9aeS02" role="1Q9ENa">
      <property role="TrG5h" value="PRG1" />
      <property role="1Q9EN3" value="Programacion I" />
      <property role="1Q9EN0" value="4" />
    </node>
    <node concept="1Q9ENJ" id="3Kjqe9aeS03" role="1Q9ENa">
      <property role="TrG5h" value="LOG" />
      <property role="1Q9EN3" value="Logica" />
      <property role="1Q9EN0" value="3" />
    </node>
    <node concept="1Q9ENJ" id="3Kjqe9aeS04" role="1Q9ENa">
      <property role="TrG5h" value="MAT2" />
      <property role="1Q9EN3" value="Calculo II" />
      <property role="1Q9EN0" value="4" />
      <node concept="1Q9ENG" id="3Kjqe9aeS0b" role="1Q9EN8">
        <ref role="1Q9ENd" node="3Kjqe9aeS01" resolve="MAT1" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3Kjqe9aeS05" role="1Q9ENa">
      <property role="TrG5h" value="PRG2" />
      <property role="1Q9EN3" value="Programacion II" />
      <property role="1Q9EN0" value="4" />
      <node concept="1Q9ENG" id="3Kjqe9aeS0c" role="1Q9EN8">
        <ref role="1Q9ENd" node="3Kjqe9aeS02" resolve="PRG1" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3Kjqe9aeS06" role="1Q9ENa">
      <property role="TrG5h" value="DIS" />
      <property role="1Q9EN3" value="Matematicas Discretas" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="3Kjqe9aeS0d" role="1Q9EN8">
        <ref role="1Q9ENd" node="3Kjqe9aeS03" resolve="LOG" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3Kjqe9aeS07" role="1Q9ENa">
      <property role="TrG5h" value="EDD" />
      <property role="1Q9EN3" value="Estructuras de Datos" />
      <property role="1Q9EN0" value="4" />
      <node concept="1Q9ENG" id="3Kjqe9aeS0e" role="1Q9EN8">
        <ref role="1Q9ENd" node="3Kjqe9aeS05" resolve="PRG2" />
      </node>
      <node concept="1Q9ENG" id="3Kjqe9aeS0f" role="1Q9EN8">
        <ref role="1Q9ENd" node="3Kjqe9aeS06" resolve="DIS" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3Kjqe9aeS08" role="1Q9ENa">
      <property role="TrG5h" value="TC" />
      <property role="1Q9EN3" value="Teoria de la Computacion" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="3Kjqe9aeS0g" role="1Q9EN8">
        <ref role="1Q9ENd" node="3Kjqe9aeS06" resolve="DIS" />
      </node>
      <node concept="1Q9ENG" id="3Kjqe9aeS0h" role="1Q9EN8">
        <ref role="1Q9ENd" node="3Kjqe9aeS07" resolve="EDD" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3Kjqe9aeS09" role="1Q9ENa">
      <property role="TrG5h" value="ALG" />
      <property role="1Q9EN3" value="Complejidad Algoritmica" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="3Kjqe9aeS0i" role="1Q9EN8">
        <ref role="1Q9ENd" node="3Kjqe9aeS07" resolve="EDD" />
      </node>
      <node concept="1Q9ENG" id="3Kjqe9aeS0j" role="1Q9EN8">
        <ref role="1Q9ENd" node="3Kjqe9aeS04" resolve="MAT2" />
      </node>
    </node>
  </node>
  <node concept="1Q9EGO" id="3H1WcF7keO4">
    <property role="TrG5h" value="Ciencias de la Computación" />
    <property role="1Q9ENO" value="10" />
    <property role="1Q9ENT" value="40" />
    <node concept="1Q9ENJ" id="3H1WcF7keO5" role="1Q9ENa">
      <property role="TrG5h" value="MAT1" />
      <property role="1Q9EN3" value="Calculo I" />
      <property role="1Q9EN0" value="4" />
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keO6" role="1Q9ENa">
      <property role="TrG5h" value="AL" />
      <property role="1Q9EN3" value="Algebra Lineal" />
      <property role="1Q9EN0" value="3" />
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keO7" role="1Q9ENa">
      <property role="TrG5h" value="MAT2" />
      <property role="1Q9EN3" value="Calculo II" />
      <property role="1Q9EN0" value="4" />
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keO8" role="1Q9ENa">
      <property role="TrG5h" value="MAT2" />
      <property role="1Q9EN3" value="Calculo II" />
      <property role="1Q9EN0" value="4" />
      <node concept="1Q9ENG" id="3H1WcF7keO9" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keO5" resolve="MAT1" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOa" role="1Q9ENa">
      <property role="TrG5h" value="MD" />
      <property role="1Q9EN3" value="Matematicas Discretas" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="3H1WcF7keOb" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keO6" resolve="AL" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOc" role="1Q9ENa">
      <property role="TrG5h" value="DIS" />
      <property role="1Q9EN3" value="Matematicas Discretas" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="3H1WcF7keOd" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keO5" resolve="MAT1" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOe" role="1Q9ENa">
      <property role="TrG5h" value="EDD" />
      <property role="1Q9EN3" value="Estructuras de Datos" />
      <property role="1Q9EN0" value="4" />
      <node concept="1Q9ENG" id="3H1WcF7keOf" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOa" resolve="MD" />
      </node>
      <node concept="1Q9ENG" id="3H1WcF7keOg" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOc" resolve="DIS" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOh" role="1Q9ENa">
      <property role="TrG5h" value="TC" />
      <property role="1Q9EN3" value="Teoria de la Computacion" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="3H1WcF7keOi" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOc" resolve="DIS" />
      </node>
      <node concept="1Q9ENG" id="3H1WcF7keOj" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOe" resolve="EDD" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOk" role="1Q9ENa">
      <property role="TrG5h" value="ALG" />
      <property role="1Q9EN3" value="Complejidad Algoritmica" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="3H1WcF7keOl" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOe" resolve="EDD" />
      </node>
      <node concept="1Q9ENG" id="3H1WcF7keOm" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keO8" resolve="MAT2" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOX" role="1Q9ENa">
      <property role="TrG5h" value="SO" />
      <property role="1Q9EN3" value="Sistemas Operativos" />
      <property role="1Q9EN0" value="4" />
      <node concept="1Q9ENG" id="3H1WcF7keOY" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOe" resolve="EDD" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOZ" role="1Q9ENa">
      <property role="TrG5h" value="ALGO" />
      <property role="1Q9EN3" value="Analisis de Algoritmos" />
      <property role="1Q9EN0" value="4" />
      <node concept="1Q9ENG" id="3H1WcF7keP0" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOe" resolve="EDD" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keP1" role="1Q9ENa">
      <property role="TrG5h" value="RED" />
      <property role="1Q9EN3" value="Redes" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="3H1WcF7keP2" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOX" resolve="SO" />
      </node>
      <node concept="1Q9ENG" id="3H1WcF7keP3" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOZ" resolve="ALGO" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keP4" role="1Q9ENa">
      <property role="TrG5h" value="SI" />
      <property role="1Q9EN3" value="Seguridad Informatica" />
      <property role="1Q9EN0" value="2" />
      <node concept="1Q9ENG" id="3H1WcF7keP5" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keP1" resolve="RED" />
      </node>
    </node>
  </node>
  <node concept="1Q9EGO" id="3H1WcF7keOp">
    <property role="TrG5h" value="Tecnologia de Software" />
    <property role="1Q9ENO" value="12" />
    <property role="1Q9ENT" value="18" />
    <node concept="1Q9ENJ" id="3H1WcF7keOq" role="1Q9ENa">
      <property role="TrG5h" value="PRG1" />
      <property role="1Q9EN3" value="Programacion I" />
      <property role="1Q9EN0" value="4" />
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOs" role="1Q9ENa">
      <property role="TrG5h" value="MAT1" />
      <property role="1Q9EN3" value="Calculo I" />
      <property role="1Q9EN0" value="4" />
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOt" role="1Q9ENa">
      <property role="TrG5h" value="POO" />
      <property role="1Q9EN3" value="Programacion orientada a Objetos" />
      <property role="1Q9EN0" value="4" />
      <node concept="3DQ70j" id="3H1WcF7keOR" role="lGtFl">
        <property role="3V$3am" value="prerrequisitos" />
        <property role="3V$3ak" value="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a/4328918987950113805/4328918987950113834" />
      </node>
      <node concept="3DQ70j" id="3H1WcF7keOQ" role="lGtFl">
        <property role="3V$3am" value="prerrequisitos" />
        <property role="3V$3ak" value="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a/4328918987950113805/4328918987950113834" />
      </node>
      <node concept="3DQ70j" id="3H1WcF7keOP" role="lGtFl">
        <property role="3V$3am" value="prerrequisitos" />
        <property role="3V$3ak" value="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a/4328918987950113805/4328918987950113834" />
      </node>
      <node concept="3DQ70j" id="3H1WcF7keOO" role="lGtFl">
        <property role="3V$3am" value="prerrequisitos" />
        <property role="3V$3ak" value="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a/4328918987950113805/4328918987950113834" />
      </node>
      <node concept="3DQ70j" id="3H1WcF7keON" role="lGtFl">
        <property role="3V$3am" value="prerrequisitos" />
        <property role="3V$3ak" value="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a/4328918987950113805/4328918987950113834" />
      </node>
      <node concept="3DQ70j" id="3H1WcF7keOM" role="lGtFl">
        <property role="3V$3am" value="prerrequisitos" />
        <property role="3V$3ak" value="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a/4328918987950113805/4328918987950113834" />
      </node>
      <node concept="3DQ70j" id="3H1WcF7keOL" role="lGtFl">
        <property role="3V$3am" value="prerrequisitos" />
        <property role="3V$3ak" value="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a/4328918987950113805/4328918987950113834" />
      </node>
      <node concept="1Q9ENG" id="3H1WcF7keP9" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOq" resolve="PRG1" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOy" role="1Q9ENa">
      <property role="TrG5h" value="BDA" />
      <property role="1Q9EN3" value="Bases de Datos" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="3H1WcF7keP7" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOq" resolve="PRG1" />
      </node>
      <node concept="1Q9ENG" id="3H1WcF7keP8" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOs" resolve="MAT1" />
      </node>
    </node>
    <node concept="1Q9ENJ" id="3H1WcF7keOz" role="1Q9ENa">
      <property role="TrG5h" value="ISW" />
      <property role="1Q9EN3" value="Ingenieria de Software" />
      <property role="1Q9EN0" value="4" />
      <node concept="1Q9ENG" id="3H1WcF7keOU" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOt" resolve="POO" />
      </node>
      <node concept="1Q9ENG" id="3H1WcF7keOV" role="1Q9EN8">
        <ref role="1Q9ENd" node="3H1WcF7keOy" resolve="BDA" />
      </node>
    </node>
  </node>
</model>

