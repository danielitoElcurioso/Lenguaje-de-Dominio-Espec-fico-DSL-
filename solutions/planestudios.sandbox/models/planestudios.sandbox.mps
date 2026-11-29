<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:da94d0a2-ad27-454c-93d8-4fcd6288ba19(planestudios.sandbox)">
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
  <node concept="pe01" id="3Kjqe9aeS0a">
    <property role="TrG5h" value="Ingenieria de Sistemas" />
    <property role="pe11" value="12" />
    <property role="pe12" value="30" />
    <node concept="pe0O" id="3Kjqe9aeS01" role="pe13">
      <property role="TrG5h" value="MAT1" />
      <property role="pe21" value="Calculo I" />
      <property role="pe22" value="4" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeS02" role="pe13">
      <property role="TrG5h" value="PRG1" />
      <property role="pe21" value="Programacion I" />
      <property role="pe22" value="4" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeS03" role="pe13">
      <property role="TrG5h" value="LOG" />
      <property role="pe21" value="Logica" />
      <property role="pe22" value="3" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeS04" role="pe13">
      <property role="TrG5h" value="MAT2" />
      <property role="pe21" value="Calculo II" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeS0b" role="pe23">
        <ref role="pe31" node="3Kjqe9aeS01" resolve="MAT1" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeS05" role="pe13">
      <property role="TrG5h" value="PRG2" />
      <property role="pe21" value="Programacion II" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeS0c" role="pe23">
        <ref role="pe31" node="3Kjqe9aeS02" resolve="PRG1" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeS06" role="pe13">
      <property role="TrG5h" value="DIS" />
      <property role="pe21" value="Matematicas Discretas" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeS0d" role="pe23">
        <ref role="pe31" node="3Kjqe9aeS03" resolve="LOG" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeS07" role="pe13">
      <property role="TrG5h" value="EDD" />
      <property role="pe21" value="Estructuras de Datos" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeS0e" role="pe23">
        <ref role="pe31" node="3Kjqe9aeS05" resolve="PRG2" />
      </node>
      <node concept="pe03" id="3Kjqe9aeS0f" role="pe23">
        <ref role="pe31" node="3Kjqe9aeS06" resolve="DIS" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeS08" role="pe13">
      <property role="TrG5h" value="TC" />
      <property role="pe21" value="Teoria de la Computacion" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeS0g" role="pe23">
        <ref role="pe31" node="3Kjqe9aeS06" resolve="DIS" />
      </node>
      <node concept="pe03" id="3Kjqe9aeS0h" role="pe23">
        <ref role="pe31" node="3Kjqe9aeS07" resolve="EDD" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeS09" role="pe13">
      <property role="TrG5h" value="ALG" />
      <property role="pe21" value="Complejidad Algoritmica" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeS0i" role="pe23">
        <ref role="pe31" node="3Kjqe9aeS07" resolve="EDD" />
      </node>
      <node concept="pe03" id="3Kjqe9aeS0j" role="pe23">
        <ref role="pe31" node="3Kjqe9aeS04" resolve="MAT2" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeS0k" role="pe14">
      <property role="pe61" value="Matematicas" />
      <node concept="pe05" id="3Kjqe9aeS0l" role="pe62">
        <ref role="pe51" node="3Kjqe9aeS01" resolve="MAT1" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0m" role="pe62">
        <ref role="pe51" node="3Kjqe9aeS04" resolve="MAT2" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0n" role="pe62">
        <ref role="pe51" node="3Kjqe9aeS03" resolve="LOG" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0o" role="pe62">
        <ref role="pe51" node="3Kjqe9aeS06" resolve="DIS" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeS0p" role="pe14">
      <property role="pe61" value="Programacion" />
      <node concept="pe05" id="3Kjqe9aeS0q" role="pe62">
        <ref role="pe51" node="3Kjqe9aeS02" resolve="PRG1" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0r" role="pe62">
        <ref role="pe51" node="3Kjqe9aeS05" resolve="PRG2" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0s" role="pe62">
        <ref role="pe51" node="3Kjqe9aeS07" resolve="EDD" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeS0t" role="pe14">
      <property role="pe61" value="Teoria" />
      <node concept="pe05" id="3Kjqe9aeS0u" role="pe62">
        <ref role="pe51" node="3Kjqe9aeS08" resolve="TC" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0v" role="pe62">
        <ref role="pe51" node="3Kjqe9aeS09" resolve="ALG" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeS0w" role="pe15">
      <property role="pe71" value="1" />
      <node concept="pe05" id="3Kjqe9aeS0x" role="pe72">
        <ref role="pe51" node="3Kjqe9aeS01" resolve="MAT1" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0y" role="pe72">
        <ref role="pe51" node="3Kjqe9aeS02" resolve="PRG1" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0z" role="pe72">
        <ref role="pe51" node="3Kjqe9aeS03" resolve="LOG" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeS0A" role="pe15">
      <property role="pe71" value="2" />
      <node concept="pe05" id="3Kjqe9aeS0B" role="pe72">
        <ref role="pe51" node="3Kjqe9aeS04" resolve="MAT2" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0C" role="pe72">
        <ref role="pe51" node="3Kjqe9aeS05" resolve="PRG2" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0D" role="pe72">
        <ref role="pe51" node="3Kjqe9aeS06" resolve="DIS" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeS0E" role="pe15">
      <property role="pe71" value="3" />
      <node concept="pe05" id="3Kjqe9aeS0F" role="pe72">
        <ref role="pe51" node="3Kjqe9aeS07" resolve="EDD" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeS0G" role="pe15">
      <property role="pe71" value="4" />
      <node concept="pe05" id="3Kjqe9aeS0H" role="pe72">
        <ref role="pe51" node="3Kjqe9aeS08" resolve="TC" />
      </node>
      <node concept="pe05" id="3Kjqe9aeS0I" role="pe72">
        <ref role="pe51" node="3Kjqe9aeS09" resolve="ALG" />
      </node>
    </node>
  </node>
</model>
