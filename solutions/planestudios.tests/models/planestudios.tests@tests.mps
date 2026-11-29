<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:9c2e4a71-5d3b-4f86-b0e2-7a1d8c6f4e59(planestudios.tests@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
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
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1215507671101" name="jetbrains.mps.lang.test.structure.NodeErrorCheckOperation" flags="ng" index="1TM$A" />
      <concept id="1215511704609" name="jetbrains.mps.lang.test.structure.NodeWarningCheckOperation" flags="ng" index="29bkU" />
      <concept id="1215603922101" name="jetbrains.mps.lang.test.structure.NodeOperationsContainer" flags="ng" index="7CXmI">
        <child id="1215604436604" name="nodeOperations" index="7EUXB" />
      </concept>
      <concept id="1216913645126" name="jetbrains.mps.lang.test.structure.NodesTestCase" flags="lg" index="1lH9Xt">
        <property id="2616911529524314943" name="accessMode" index="3DII0k" />
        <child id="1217501822150" name="nodesToCheck" index="1SKRRt" />
      </concept>
      <concept id="1216989428737" name="jetbrains.mps.lang.test.structure.TestNode" flags="ng" index="1qefOq">
        <child id="1216989461394" name="nodeToCheck" index="1qenE9" />
      </concept>
    </language>
  </registry>
  <node concept="1lH9Xt" id="3Kjqe9aeU01">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="PruebasRazonador" />
    <node concept="1qefOq" id="3Kjqe9aeU02" role="1SKRRt">
      <node concept="pe01" id="3Kjqe9aeU05" role="1qenE9">
        <property role="TrG5h" value="Plan minimo valido" />
        <property role="pe11" value="12" />
        <property role="pe12" value="8" />
        <node concept="pe0O" id="3Kjqe9aeU03" role="pe13">
          <property role="TrG5h" value="MAT1" />
          <property role="pe21" value="Calculo I" />
          <property role="pe22" value="4" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU04" role="pe13">
          <property role="TrG5h" value="MAT2" />
          <property role="pe21" value="Calculo II" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU06" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU03" resolve="MAT1" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="3Kjqe9aeU07" role="1SKRRt">
      <node concept="pe01" id="3Kjqe9aeU0h" role="1qenE9">
        <property role="TrG5h" value="Ingenieria de Sistemas" />
        <property role="pe11" value="12" />
        <property role="pe12" value="30" />
        <node concept="pe0O" id="3Kjqe9aeU08" role="pe13">
          <property role="TrG5h" value="MAT1" />
          <property role="pe21" value="Calculo I" />
          <property role="pe22" value="4" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU09" role="pe13">
          <property role="TrG5h" value="PRG1" />
          <property role="pe21" value="Programacion I" />
          <property role="pe22" value="4" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0a" role="pe13">
          <property role="TrG5h" value="LOG" />
          <property role="pe21" value="Logica" />
          <property role="pe22" value="3" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0b" role="pe13">
          <property role="TrG5h" value="MAT2" />
          <property role="pe21" value="Calculo II" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU0i" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU08" resolve="MAT1" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0c" role="pe13">
          <property role="TrG5h" value="PRG2" />
          <property role="pe21" value="Programacion II" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU0j" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU09" resolve="PRG1" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0d" role="pe13">
          <property role="TrG5h" value="DIS" />
          <property role="pe21" value="Matematicas Discretas" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU0k" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0a" resolve="LOG" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0e" role="pe13">
          <property role="TrG5h" value="EDD" />
          <property role="pe21" value="Estructuras de Datos" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU0l" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0c" resolve="PRG2" />
          </node>
          <node concept="pe03" id="3Kjqe9aeU0m" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0d" resolve="DIS" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0f" role="pe13">
          <property role="TrG5h" value="TC" />
          <property role="pe21" value="Teoria de la Computacion" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU0n" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0d" resolve="DIS" />
          </node>
          <node concept="pe03" id="3Kjqe9aeU0o" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0e" resolve="EDD" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU0p" role="lGtFl">
            <node concept="29bkU" id="3Kjqe9aeU0q" role="7EUXB" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0g" role="pe13">
          <property role="TrG5h" value="ALG" />
          <property role="pe21" value="Complejidad Algoritmica" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU0r" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0e" resolve="EDD" />
          </node>
          <node concept="pe03" id="3Kjqe9aeU0s" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0b" resolve="MAT2" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU0t" role="pe14">
          <property role="pe61" value="Matematicas" />
          <node concept="pe05" id="3Kjqe9aeU0u" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU08" resolve="MAT1" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0v" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU0b" resolve="MAT2" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0w" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU0a" resolve="LOG" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0x" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU0d" resolve="DIS" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU0y" role="pe14">
          <property role="pe61" value="Programacion" />
          <node concept="pe05" id="3Kjqe9aeU0z" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU09" resolve="PRG1" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0A" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU0c" resolve="PRG2" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0B" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU0e" resolve="EDD" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU0C" role="pe14">
          <property role="pe61" value="Teoria" />
          <node concept="pe05" id="3Kjqe9aeU0D" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU0f" resolve="TC" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0E" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU0g" resolve="ALG" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU0F" role="pe15">
          <property role="pe71" value="1" />
          <node concept="pe05" id="3Kjqe9aeU0G" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU08" resolve="MAT1" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0H" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU09" resolve="PRG1" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0I" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU0a" resolve="LOG" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU0J" role="pe15">
          <property role="pe71" value="2" />
          <node concept="pe05" id="3Kjqe9aeU0K" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU0b" resolve="MAT2" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0L" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU0c" resolve="PRG2" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0M" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU0d" resolve="DIS" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU0N" role="pe15">
          <property role="pe71" value="3" />
          <node concept="pe05" id="3Kjqe9aeU0O" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU0e" resolve="EDD" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU0P" role="pe15">
          <property role="pe71" value="4" />
          <node concept="pe05" id="3Kjqe9aeU0Q" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU0f" resolve="TC" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU0R" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU0g" resolve="ALG" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="3Kjqe9aeU0S" role="1SKRRt">
      <node concept="pe01" id="3Kjqe9aeU0Y" role="1qenE9">
        <property role="TrG5h" value="Plan con ciclo" />
        <property role="pe11" value="12" />
        <property role="pe12" value="10" />
        <node concept="pe0O" id="3Kjqe9aeU0T" role="pe13">
          <property role="TrG5h" value="BAS" />
          <property role="pe21" value="Basica" />
          <property role="pe22" value="3" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0U" role="pe13">
          <property role="TrG5h" value="A" />
          <property role="pe21" value="Materia A" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU0Z" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0W" resolve="C" />
          </node>
          <node concept="pe03" id="3Kjqe9aeU10" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0T" resolve="BAS" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU11" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU12" role="7EUXB" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0V" role="pe13">
          <property role="TrG5h" value="B" />
          <property role="pe21" value="Materia B" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU13" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0U" resolve="A" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU14" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU15" role="7EUXB" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0W" role="pe13">
          <property role="TrG5h" value="C" />
          <property role="pe21" value="Materia C" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU16" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0V" resolve="B" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU17" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU18" role="7EUXB" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU0X" role="pe13">
          <property role="TrG5h" value="D" />
          <property role="pe21" value="Materia D" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU19" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU0W" resolve="C" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU1a" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU1b" role="7EUXB" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="3Kjqe9aeU1c" role="1SKRRt">
      <node concept="pe01" id="3Kjqe9aeU1e" role="1qenE9">
        <property role="TrG5h" value="Plan con auto-prerrequisito" />
        <property role="pe11" value="12" />
        <property role="pe12" value="3" />
        <node concept="pe0O" id="3Kjqe9aeU1d" role="pe13">
          <property role="TrG5h" value="X" />
          <property role="pe21" value="Se exige a si misma" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU1f" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1d" resolve="X" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU1g" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU1h" role="7EUXB" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="3Kjqe9aeU1i" role="1SKRRt">
      <node concept="pe01" id="3Kjqe9aeU1l" role="1qenE9">
        <property role="TrG5h" value="Plan con tope excedido" />
        <property role="pe11" value="10" />
        <property role="pe12" value="40" />
        <node concept="pe0O" id="3Kjqe9aeU1j" role="pe13">
          <property role="TrG5h" value="X1" />
          <property role="pe21" value="Introduccion" />
          <property role="pe22" value="3" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1k" role="pe13">
          <property role="TrG5h" value="PG" />
          <property role="pe21" value="Proyecto de Grado" />
          <property role="pe22" value="12" />
          <node concept="pe03" id="3Kjqe9aeU1m" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1j" resolve="X1" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU1n" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU1o" role="7EUXB" />
          </node>
        </node>
        <node concept="7CXmI" id="3Kjqe9aeU1p" role="lGtFl">
          <node concept="1TM$A" id="3Kjqe9aeU1q" role="7EUXB" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="3Kjqe9aeU1r" role="1SKRRt">
      <node concept="pe01" id="3Kjqe9aeU1E" role="1qenE9">
        <property role="TrG5h" value="Ciencias de la Computacion" />
        <property role="pe11" value="10" />
        <property role="pe12" value="40" />
        <node concept="pe0O" id="3Kjqe9aeU1s" role="pe13">
          <property role="TrG5h" value="MAT1" />
          <property role="pe21" value="Calculo I" />
          <property role="pe22" value="4" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1t" role="pe13">
          <property role="TrG5h" value="AL" />
          <property role="pe21" value="Algebra Lineal" />
          <property role="pe22" value="3" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1u" role="pe13">
          <property role="TrG5h" value="MAT2" />
          <property role="pe21" value="Calculo II" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU1F" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1s" resolve="MAT1" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1v" role="pe13">
          <property role="TrG5h" value="DIS" />
          <property role="pe21" value="Matematicas Discretas" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU1G" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1s" resolve="MAT1" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1w" role="pe13">
          <property role="TrG5h" value="EDD" />
          <property role="pe21" value="Estructuras de Datos" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU1H" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1v" resolve="DIS" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1x" role="pe13">
          <property role="TrG5h" value="TC" />
          <property role="pe21" value="Teoria de la Computacion" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU1I" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1w" resolve="EDD" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1y" role="pe13">
          <property role="TrG5h" value="ALG" />
          <property role="pe21" value="Complejidad Algoritmica" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU1J" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1w" resolve="EDD" />
          </node>
          <node concept="pe03" id="3Kjqe9aeU1K" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1u" resolve="MAT2" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1z" role="pe13">
          <property role="TrG5h" value="SO" />
          <property role="pe21" value="Sistemas Operativos" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU1L" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1w" resolve="EDD" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1A" role="pe13">
          <property role="TrG5h" value="ALGO" />
          <property role="pe21" value="Analisis de Algoritmos" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU1M" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1y" resolve="ALG" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU1B" role="pe13">
          <property role="TrG5h" value="MN" />
          <property role="pe21" value="Metodos Numericos" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU1N" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1u" resolve="MAT2" />
          </node>
          <node concept="pe03" id="3Kjqe9aeU1O" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1t" resolve="AL" />
          </node>
        </node>
        <node concept="pe0E" id="3Kjqe9aeU1C" role="pe13">
          <property role="TrG5h" value="RED" />
          <property role="pe21" value="Redes" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU1P" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1z" resolve="SO" />
          </node>
        </node>
        <node concept="pe0E" id="3Kjqe9aeU1D" role="pe13">
          <property role="TrG5h" value="SI" />
          <property role="pe21" value="Seguridad Informatica" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU1Q" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU1C" resolve="RED" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU1R" role="pe14">
          <property role="pe61" value="Matematicas" />
          <node concept="pe05" id="3Kjqe9aeU1S" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1s" resolve="MAT1" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU1T" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1t" resolve="AL" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU1U" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1u" resolve="MAT2" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU1V" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1v" resolve="DIS" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU1W" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1B" resolve="MN" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU1X" role="pe14">
          <property role="pe61" value="Computacion" />
          <node concept="pe05" id="3Kjqe9aeU1Y" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1w" resolve="EDD" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU1Z" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1x" resolve="TC" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU20" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1y" resolve="ALG" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU21" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1A" resolve="ALGO" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU22" role="pe14">
          <property role="pe61" value="Sistemas" />
          <node concept="pe05" id="3Kjqe9aeU23" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1z" resolve="SO" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU24" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1C" resolve="RED" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU25" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU1D" resolve="SI" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU26" role="pe15">
          <property role="pe71" value="1" />
          <node concept="pe05" id="3Kjqe9aeU27" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1s" resolve="MAT1" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU28" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1t" resolve="AL" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU29" role="pe15">
          <property role="pe71" value="2" />
          <node concept="pe05" id="3Kjqe9aeU2a" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1u" resolve="MAT2" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2b" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1v" resolve="DIS" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU2c" role="pe15">
          <property role="pe71" value="3" />
          <node concept="pe05" id="3Kjqe9aeU2d" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1w" resolve="EDD" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2e" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1B" resolve="MN" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU2f" role="pe15">
          <property role="pe71" value="4" />
          <node concept="pe05" id="3Kjqe9aeU2g" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1x" resolve="TC" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2h" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1y" resolve="ALG" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2i" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1z" resolve="SO" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU2j" role="pe15">
          <property role="pe71" value="5" />
          <node concept="pe05" id="3Kjqe9aeU2k" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1A" resolve="ALGO" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2l" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1C" resolve="RED" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU2m" role="pe15">
          <property role="pe71" value="6" />
          <node concept="pe05" id="3Kjqe9aeU2n" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU1D" resolve="SI" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="3Kjqe9aeU2o" role="1SKRRt">
      <node concept="pe01" id="3Kjqe9aeU2w" role="1qenE9">
        <property role="TrG5h" value="Tecnologia de Software" />
        <property role="pe11" value="12" />
        <property role="pe12" value="18" />
        <node concept="pe0O" id="3Kjqe9aeU2p" role="pe13">
          <property role="TrG5h" value="PRG1" />
          <property role="pe21" value="Programacion I" />
          <property role="pe22" value="4" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU2q" role="pe13">
          <property role="TrG5h" value="MAT1" />
          <property role="pe21" value="Calculo I" />
          <property role="pe22" value="4" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU2r" role="pe13">
          <property role="TrG5h" value="POO" />
          <property role="pe21" value="Programacion Orientada a Objetos" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU2x" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU2p" resolve="PRG1" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU2s" role="pe13">
          <property role="TrG5h" value="BDA" />
          <property role="pe21" value="Bases de Datos" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU2y" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU2p" resolve="PRG1" />
          </node>
          <node concept="pe03" id="3Kjqe9aeU2z" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU2q" resolve="MAT1" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU2t" role="pe13">
          <property role="TrG5h" value="LBD" />
          <property role="pe21" value="Laboratorio de Bases de Datos" />
          <property role="pe22" value="1" />
          <node concept="pe03" id="3Kjqe9aeU2A" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU2p" resolve="PRG1" />
          </node>
          <node concept="pe04" id="3Kjqe9aeU2B" role="pe24">
            <ref role="pe41" node="3Kjqe9aeU2s" resolve="BDA" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU2u" role="pe13">
          <property role="TrG5h" value="ISW" />
          <property role="pe21" value="Ingenieria de Software" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU2C" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU2r" resolve="POO" />
          </node>
          <node concept="pe03" id="3Kjqe9aeU2D" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU2s" resolve="BDA" />
          </node>
        </node>
        <node concept="pe0E" id="3Kjqe9aeU2v" role="pe13">
          <property role="TrG5h" value="WEB" />
          <property role="pe21" value="Desarrollo Web" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU2E" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU2r" resolve="POO" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU2F" role="pe14">
          <property role="pe61" value="Programacion" />
          <node concept="pe05" id="3Kjqe9aeU2G" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU2p" resolve="PRG1" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2H" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU2r" resolve="POO" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2I" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU2v" resolve="WEB" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU2J" role="pe14">
          <property role="pe61" value="Datos" />
          <node concept="pe05" id="3Kjqe9aeU2K" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU2s" resolve="BDA" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2L" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU2t" resolve="LBD" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU2M" role="pe14">
          <property role="pe61" value="Fundamentos" />
          <node concept="pe05" id="3Kjqe9aeU2N" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU2q" resolve="MAT1" />
          </node>
        </node>
        <node concept="pe06" id="3Kjqe9aeU2O" role="pe14">
          <property role="pe61" value="Ingenieria" />
          <node concept="pe05" id="3Kjqe9aeU2P" role="pe62">
            <ref role="pe51" node="3Kjqe9aeU2u" resolve="ISW" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU2Q" role="pe15">
          <property role="pe71" value="1" />
          <node concept="pe05" id="3Kjqe9aeU2R" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU2p" resolve="PRG1" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2S" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU2q" resolve="MAT1" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU2T" role="pe15">
          <property role="pe71" value="2" />
          <node concept="pe05" id="3Kjqe9aeU2U" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU2r" resolve="POO" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2V" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU2s" resolve="BDA" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2W" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU2t" resolve="LBD" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU2X" role="pe15">
          <property role="pe71" value="3" />
          <node concept="pe05" id="3Kjqe9aeU2Y" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU2u" resolve="ISW" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU2Z" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU2v" resolve="WEB" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="3Kjqe9aeU30" role="1SKRRt">
      <node concept="pe01" id="3Kjqe9aeU36" role="1qenE9">
        <property role="TrG5h" value="Plan sugerido inconsistente" />
        <property role="pe11" value="8" />
        <property role="pe12" value="10" />
        <node concept="pe0O" id="3Kjqe9aeU31" role="pe13">
          <property role="TrG5h" value="F1" />
          <property role="pe21" value="Fisica I" />
          <property role="pe22" value="4" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU32" role="pe13">
          <property role="TrG5h" value="LF" />
          <property role="pe21" value="Laboratorio de Fisica" />
          <property role="pe22" value="1" />
          <node concept="pe04" id="3Kjqe9aeU37" role="pe24">
            <ref role="pe41" node="3Kjqe9aeU31" resolve="F1" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU38" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU39" role="7EUXB" />
          </node>
        </node>
        <node concept="pe0O" id="3Kjqe9aeU33" role="pe13">
          <property role="TrG5h" value="F2" />
          <property role="pe21" value="Fisica II" />
          <property role="pe22" value="4" />
          <node concept="pe03" id="3Kjqe9aeU3a" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU31" resolve="F1" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU3b" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU3c" role="7EUXB" />
          </node>
        </node>
        <node concept="pe0E" id="3Kjqe9aeU34" role="pe13">
          <property role="TrG5h" value="OPT" />
          <property role="pe21" value="Optativa de Astronomia" />
          <property role="pe22" value="3" />
        </node>
        <node concept="pe0O" id="3Kjqe9aeU35" role="pe13">
          <property role="TrG5h" value="ASTRO" />
          <property role="pe21" value="Astrofisica" />
          <property role="pe22" value="3" />
          <node concept="pe03" id="3Kjqe9aeU3d" role="pe23">
            <ref role="pe31" node="3Kjqe9aeU34" resolve="OPT" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU3e" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU3f" role="7EUXB" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU3g" role="pe15">
          <property role="pe71" value="1" />
          <node concept="pe05" id="3Kjqe9aeU3h" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU32" resolve="LF" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU3i" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU33" resolve="F2" />
          </node>
        </node>
        <node concept="pe07" id="3Kjqe9aeU3j" role="pe15">
          <property role="pe71" value="2" />
          <node concept="pe05" id="3Kjqe9aeU3k" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU31" resolve="F1" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU3l" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU34" resolve="OPT" />
          </node>
          <node concept="pe05" id="3Kjqe9aeU3m" role="pe72">
            <ref role="pe51" node="3Kjqe9aeU35" resolve="ASTRO" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU3n" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU3o" role="7EUXB" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="3Kjqe9aeU3p" role="1SKRRt">
      <node concept="pe01" id="3Kjqe9aeU3r" role="1qenE9">
        <property role="TrG5h" value="Correquisito de si misma" />
        <property role="pe11" value="12" />
        <property role="pe12" value="3" />
        <node concept="pe0O" id="3Kjqe9aeU3q" role="pe13">
          <property role="TrG5h" value="Q" />
          <property role="pe21" value="Quimica" />
          <property role="pe22" value="3" />
          <node concept="pe04" id="3Kjqe9aeU3s" role="pe24">
            <ref role="pe41" node="3Kjqe9aeU3q" resolve="Q" />
          </node>
          <node concept="7CXmI" id="3Kjqe9aeU3t" role="lGtFl">
            <node concept="1TM$A" id="3Kjqe9aeU3u" role="7EUXB" />
          </node>
        </node>
      </node>
    </node>
  </node>
</model>
