<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:6b1d6c3e-2f0a-4d8b-9a51-3c7e5f2a9d10(planestudios.sandbox.invalidos)" doNotGenerate="true">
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
  <node concept="pe01" id="3Kjqe9aeI06">
    <property role="TrG5h" value="Plan con ciclo (invalido)" />
    <property role="pe11" value="12" />
    <property role="pe12" value="10" />
    <node concept="pe0O" id="3Kjqe9aeI01" role="pe13">
      <property role="TrG5h" value="BAS" />
      <property role="pe21" value="Basica" />
      <property role="pe22" value="3" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeI02" role="pe13">
      <property role="TrG5h" value="A" />
      <property role="pe21" value="Materia A" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeI07" role="pe23">
        <ref role="pe31" node="3Kjqe9aeI04" resolve="C" />
      </node>
      <node concept="pe03" id="3Kjqe9aeI08" role="pe23">
        <ref role="pe31" node="3Kjqe9aeI01" resolve="BAS" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeI03" role="pe13">
      <property role="TrG5h" value="B" />
      <property role="pe21" value="Materia B" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeI09" role="pe23">
        <ref role="pe31" node="3Kjqe9aeI02" resolve="A" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeI04" role="pe13">
      <property role="TrG5h" value="C" />
      <property role="pe21" value="Materia C" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeI0a" role="pe23">
        <ref role="pe31" node="3Kjqe9aeI03" resolve="B" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeI05" role="pe13">
      <property role="TrG5h" value="D" />
      <property role="pe21" value="Materia D" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeI0b" role="pe23">
        <ref role="pe31" node="3Kjqe9aeI04" resolve="C" />
      </node>
    </node>
  </node>
  <node concept="pe01" id="3Kjqe9aeI0e">
    <property role="TrG5h" value="Plan con tope excedido (invalido)" />
    <property role="pe11" value="10" />
    <property role="pe12" value="40" />
    <node concept="pe0O" id="3Kjqe9aeI0c" role="pe13">
      <property role="TrG5h" value="X1" />
      <property role="pe21" value="Introduccion" />
      <property role="pe22" value="3" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeI0d" role="pe13">
      <property role="TrG5h" value="PG" />
      <property role="pe21" value="Proyecto de Grado" />
      <property role="pe22" value="12" />
      <node concept="pe03" id="3Kjqe9aeI0f" role="pe23">
        <ref role="pe31" node="3Kjqe9aeI0c" resolve="X1" />
      </node>
    </node>
  </node>
  <node concept="pe01" id="3Kjqe9aeI0l">
    <property role="TrG5h" value="Plan sugerido inconsistente (invalido)" />
    <property role="pe11" value="8" />
    <property role="pe12" value="10" />
    <node concept="pe0O" id="3Kjqe9aeI0g" role="pe13">
      <property role="TrG5h" value="F1" />
      <property role="pe21" value="Fisica I" />
      <property role="pe22" value="4" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeI0h" role="pe13">
      <property role="TrG5h" value="LF" />
      <property role="pe21" value="Laboratorio de Fisica" />
      <property role="pe22" value="1" />
      <node concept="pe04" id="3Kjqe9aeI0m" role="pe24">
        <ref role="pe41" node="3Kjqe9aeI0g" resolve="F1" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeI0i" role="pe13">
      <property role="TrG5h" value="F2" />
      <property role="pe21" value="Fisica II" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeI0n" role="pe23">
        <ref role="pe31" node="3Kjqe9aeI0g" resolve="F1" />
      </node>
    </node>
    <node concept="pe0E" id="3Kjqe9aeI0j" role="pe13">
      <property role="TrG5h" value="OPT" />
      <property role="pe21" value="Optativa de Astronomia" />
      <property role="pe22" value="3" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeI0k" role="pe13">
      <property role="TrG5h" value="ASTRO" />
      <property role="pe21" value="Astrofisica" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeI0o" role="pe23">
        <ref role="pe31" node="3Kjqe9aeI0j" resolve="OPT" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeI0p" role="pe15">
      <property role="pe71" value="1" />
      <node concept="pe05" id="3Kjqe9aeI0q" role="pe72">
        <ref role="pe51" node="3Kjqe9aeI0h" resolve="LF" />
      </node>
      <node concept="pe05" id="3Kjqe9aeI0r" role="pe72">
        <ref role="pe51" node="3Kjqe9aeI0i" resolve="F2" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeI0s" role="pe15">
      <property role="pe71" value="2" />
      <node concept="pe05" id="3Kjqe9aeI0t" role="pe72">
        <ref role="pe51" node="3Kjqe9aeI0g" resolve="F1" />
      </node>
      <node concept="pe05" id="3Kjqe9aeI0u" role="pe72">
        <ref role="pe51" node="3Kjqe9aeI0j" resolve="OPT" />
      </node>
      <node concept="pe05" id="3Kjqe9aeI0v" role="pe72">
        <ref role="pe51" node="3Kjqe9aeI0k" resolve="ASTRO" />
      </node>
    </node>
  </node>
</model>
