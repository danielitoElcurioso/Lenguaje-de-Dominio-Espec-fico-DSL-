<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:023dc56e-aa02-46c3-9b9a-8f21d99a5db1(planestudios.sandbox.CienciasComputacion)">
  <persistence version="9" />
  <languages>
    <use id="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a" name="planestudios" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a" name="planestudios">
      <concept id="4328918987950113750" name="planestudios.structure.PlanEstudios" flags="ng" index="pe01">
        <property id="4328918987950113814" name="maxCreditosSemestre" index="pe11" />
        <property id="4328918987950113819" name="creditosGrado" index="pe12" />
        <child id="4328918987950113832" name="materia" index="pe13" />
        <child id="6038146944540735845" name="areas" index="pe14" />
        <child id="6038146944540735849" name="semestre" index="pe15" />
      </concept>
      <concept id="4328918987950113805" name="planestudios.structure.Materia" flags="ng" index="pe02">
        <property id="4328918987950113825" name="nombre" index="pe21" />
        <property id="4328918987950113826" name="creditos" index="pe22" />
        <child id="4328918987950113834" name="prerrequisitos" index="pe23" />
        <child id="6038146944540735841" name="corequisitos" index="pe24" />
      </concept>
      <concept id="6038146944540735807" name="planestudios.structure.MateriaObligatoria" flags="ng" index="pe0O" />
      <concept id="6038146944540735808" name="planestudios.structure.MateriaElectiva" flags="ng" index="pe0E" />
      <concept id="4328918987950113806" name="planestudios.structure.RefPrerrequisito" flags="ng" index="pe03">
        <reference id="4328918987950113839" name="materia" index="pe31" />
      </concept>
      <concept id="6038146944540735810" name="planestudios.structure.RefCorequisito" flags="ng" index="pe04">
        <reference id="6038146944540735816" name="materia" index="pe41" />
      </concept>
      <concept id="6038146944540735814" name="planestudios.structure.RefMateria" flags="ng" index="pe05">
        <reference id="6038146944540735818" name="materia" index="pe51" />
      </concept>
      <concept id="6038146944540735820" name="planestudios.structure.Area" flags="ng" index="pe06">
        <property id="6038146944540735823" name="nombre" index="pe61" />
        <child id="6038146944540735826" name="materias" index="pe62" />
      </concept>
      <concept id="6038146944540735829" name="planestudios.structure.Semestre" flags="ng" index="pe07">
        <property id="6038146944540735832" name="numero" index="pe71" />
        <child id="6038146944540735835" name="materiasSugeridas" index="pe72" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <child id="5169995583184591170" name="smodelAttribute" index="lGtFl" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="pe01" id="3Kjqe9aeC0d">
    <property role="TrG5h" value="Ciencias de la Computacion" />
    <property role="pe11" value="10" />
    <property role="pe12" value="40" />
    <node concept="pe0O" id="3Kjqe9aeC01" role="pe13">
      <property role="TrG5h" value="MAT1" />
      <property role="pe21" value="Calculo I" />
      <property role="pe22" value="4" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeC02" role="pe13">
      <property role="TrG5h" value="AL" />
      <property role="pe21" value="Algebra Lineal" />
      <property role="pe22" value="3" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeC03" role="pe13">
      <property role="TrG5h" value="MAT2" />
      <property role="pe21" value="Calculo II" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeC0e" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC01" resolve="MAT1" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeC04" role="pe13">
      <property role="TrG5h" value="DIS" />
      <property role="pe21" value="Matematicas Discretas" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeC0f" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC01" resolve="MAT1" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeC05" role="pe13">
      <property role="TrG5h" value="EDD" />
      <property role="pe21" value="Estructuras de Datos" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeC0g" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC04" resolve="DIS" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeC06" role="pe13">
      <property role="TrG5h" value="TC" />
      <property role="pe21" value="Teoria de la Computacion" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeC0h" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC05" resolve="EDD" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeC07" role="pe13">
      <property role="TrG5h" value="ALG" />
      <property role="pe21" value="Complejidad Algoritmica" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeC0i" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC05" resolve="EDD" />
      </node>
      <node concept="pe03" id="3Kjqe9aeC0j" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC03" resolve="MAT2" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeC08" role="pe13">
      <property role="TrG5h" value="SO" />
      <property role="pe21" value="Sistemas Operativos" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeC0k" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC05" resolve="EDD" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeC09" role="pe13">
      <property role="TrG5h" value="ALGO" />
      <property role="pe21" value="Analisis de Algoritmos" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeC0l" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC07" resolve="ALG" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeC0a" role="pe13">
      <property role="TrG5h" value="MN" />
      <property role="pe21" value="Metodos Numericos" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeC0m" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC03" resolve="MAT2" />
      </node>
      <node concept="pe03" id="3Kjqe9aeC0n" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC02" resolve="AL" />
      </node>
    </node>
    <node concept="pe0E" id="3Kjqe9aeC0b" role="pe13">
      <property role="TrG5h" value="RED" />
      <property role="pe21" value="Redes" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeC0o" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC08" resolve="SO" />
      </node>
    </node>
    <node concept="pe0E" id="3Kjqe9aeC0c" role="pe13">
      <property role="TrG5h" value="SI" />
      <property role="pe21" value="Seguridad Informatica" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeC0p" role="pe23">
        <ref role="pe31" node="3Kjqe9aeC0b" resolve="RED" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeC0q" role="pe14">
      <property role="pe61" value="Matematicas" />
      <node concept="pe05" id="3Kjqe9aeC0r" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC01" resolve="MAT1" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0s" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC02" resolve="AL" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0t" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC03" resolve="MAT2" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0u" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC04" resolve="DIS" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0v" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC0a" resolve="MN" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeC0w" role="pe14">
      <property role="pe61" value="Computacion" />
      <node concept="pe05" id="3Kjqe9aeC0x" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC05" resolve="EDD" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0y" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC06" resolve="TC" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0z" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC07" resolve="ALG" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0A" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC09" resolve="ALGO" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeC0B" role="pe14">
      <property role="pe61" value="Sistemas" />
      <node concept="pe05" id="3Kjqe9aeC0C" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC08" resolve="SO" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0D" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC0b" resolve="RED" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0E" role="pe62">
        <ref role="pe51" node="3Kjqe9aeC0c" resolve="SI" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeC0F" role="pe15">
      <property role="pe71" value="1" />
      <node concept="pe05" id="3Kjqe9aeC0G" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC01" resolve="MAT1" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0H" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC02" resolve="AL" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeC0I" role="pe15">
      <property role="pe71" value="2" />
      <node concept="pe05" id="3Kjqe9aeC0J" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC03" resolve="MAT2" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0K" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC04" resolve="DIS" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeC0L" role="pe15">
      <property role="pe71" value="3" />
      <node concept="pe05" id="3Kjqe9aeC0M" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC05" resolve="EDD" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0N" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC0a" resolve="MN" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeC0O" role="pe15">
      <property role="pe71" value="4" />
      <node concept="pe05" id="3Kjqe9aeC0P" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC06" resolve="TC" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0Q" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC07" resolve="ALG" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0R" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC08" resolve="SO" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeC0S" role="pe15">
      <property role="pe71" value="5" />
      <node concept="pe05" id="3Kjqe9aeC0T" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC09" resolve="ALGO" />
      </node>
      <node concept="pe05" id="3Kjqe9aeC0U" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC0b" resolve="RED" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeC0V" role="pe15">
      <property role="pe71" value="6" />
      <node concept="pe05" id="3Kjqe9aeC0W" role="pe72">
        <ref role="pe51" node="3Kjqe9aeC0c" resolve="SI" />
      </node>
    </node>
  </node>
</model>
