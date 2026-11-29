<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:5eafa541-9f0d-4b27-8d02-927047baf238(planestudios.sandbox.TecnologiaSoftware)">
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
  <node concept="pe01" id="3Kjqe9aeW08">
    <property role="TrG5h" value="Tecnologia de Software" />
    <property role="pe11" value="12" />
    <property role="pe12" value="18" />
    <node concept="pe0O" id="3Kjqe9aeW01" role="pe13">
      <property role="TrG5h" value="PRG1" />
      <property role="pe21" value="Programacion I" />
      <property role="pe22" value="4" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeW02" role="pe13">
      <property role="TrG5h" value="MAT1" />
      <property role="pe21" value="Calculo I" />
      <property role="pe22" value="4" />
    </node>
    <node concept="pe0O" id="3Kjqe9aeW03" role="pe13">
      <property role="TrG5h" value="POO" />
      <property role="pe21" value="Programacion Orientada a Objetos" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeW09" role="pe23">
        <ref role="pe31" node="3Kjqe9aeW01" resolve="PRG1" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeW04" role="pe13">
      <property role="TrG5h" value="BDA" />
      <property role="pe21" value="Bases de Datos" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeW0a" role="pe23">
        <ref role="pe31" node="3Kjqe9aeW01" resolve="PRG1" />
      </node>
      <node concept="pe03" id="3Kjqe9aeW0b" role="pe23">
        <ref role="pe31" node="3Kjqe9aeW02" resolve="MAT1" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeW05" role="pe13">
      <property role="TrG5h" value="LBD" />
      <property role="pe21" value="Laboratorio de Bases de Datos" />
      <property role="pe22" value="1" />
      <node concept="pe03" id="3Kjqe9aeW0c" role="pe23">
        <ref role="pe31" node="3Kjqe9aeW01" resolve="PRG1" />
      </node>
      <node concept="pe04" id="3Kjqe9aeW0d" role="pe24">
        <ref role="pe41" node="3Kjqe9aeW04" resolve="BDA" />
      </node>
    </node>
    <node concept="pe0O" id="3Kjqe9aeW06" role="pe13">
      <property role="TrG5h" value="ISW" />
      <property role="pe21" value="Ingenieria de Software" />
      <property role="pe22" value="4" />
      <node concept="pe03" id="3Kjqe9aeW0e" role="pe23">
        <ref role="pe31" node="3Kjqe9aeW03" resolve="POO" />
      </node>
      <node concept="pe03" id="3Kjqe9aeW0f" role="pe23">
        <ref role="pe31" node="3Kjqe9aeW04" resolve="BDA" />
      </node>
    </node>
    <node concept="pe0E" id="3Kjqe9aeW07" role="pe13">
      <property role="TrG5h" value="WEB" />
      <property role="pe21" value="Desarrollo Web" />
      <property role="pe22" value="3" />
      <node concept="pe03" id="3Kjqe9aeW0g" role="pe23">
        <ref role="pe31" node="3Kjqe9aeW03" resolve="POO" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeW0h" role="pe14">
      <property role="pe61" value="Programacion" />
      <node concept="pe05" id="3Kjqe9aeW0i" role="pe62">
        <ref role="pe51" node="3Kjqe9aeW01" resolve="PRG1" />
      </node>
      <node concept="pe05" id="3Kjqe9aeW0j" role="pe62">
        <ref role="pe51" node="3Kjqe9aeW03" resolve="POO" />
      </node>
      <node concept="pe05" id="3Kjqe9aeW0k" role="pe62">
        <ref role="pe51" node="3Kjqe9aeW07" resolve="WEB" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeW0l" role="pe14">
      <property role="pe61" value="Datos" />
      <node concept="pe05" id="3Kjqe9aeW0m" role="pe62">
        <ref role="pe51" node="3Kjqe9aeW04" resolve="BDA" />
      </node>
      <node concept="pe05" id="3Kjqe9aeW0n" role="pe62">
        <ref role="pe51" node="3Kjqe9aeW05" resolve="LBD" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeW0o" role="pe14">
      <property role="pe61" value="Fundamentos" />
      <node concept="pe05" id="3Kjqe9aeW0p" role="pe62">
        <ref role="pe51" node="3Kjqe9aeW02" resolve="MAT1" />
      </node>
    </node>
    <node concept="pe06" id="3Kjqe9aeW0q" role="pe14">
      <property role="pe61" value="Ingenieria" />
      <node concept="pe05" id="3Kjqe9aeW0r" role="pe62">
        <ref role="pe51" node="3Kjqe9aeW06" resolve="ISW" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeW0s" role="pe15">
      <property role="pe71" value="1" />
      <node concept="pe05" id="3Kjqe9aeW0t" role="pe72">
        <ref role="pe51" node="3Kjqe9aeW01" resolve="PRG1" />
      </node>
      <node concept="pe05" id="3Kjqe9aeW0u" role="pe72">
        <ref role="pe51" node="3Kjqe9aeW02" resolve="MAT1" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeW0v" role="pe15">
      <property role="pe71" value="2" />
      <node concept="pe05" id="3Kjqe9aeW0w" role="pe72">
        <ref role="pe51" node="3Kjqe9aeW03" resolve="POO" />
      </node>
      <node concept="pe05" id="3Kjqe9aeW0x" role="pe72">
        <ref role="pe51" node="3Kjqe9aeW04" resolve="BDA" />
      </node>
      <node concept="pe05" id="3Kjqe9aeW0y" role="pe72">
        <ref role="pe51" node="3Kjqe9aeW05" resolve="LBD" />
      </node>
    </node>
    <node concept="pe07" id="3Kjqe9aeW0z" role="pe15">
      <property role="pe71" value="3" />
      <node concept="pe05" id="3Kjqe9aeW0A" role="pe72">
        <ref role="pe51" node="3Kjqe9aeW06" resolve="ISW" />
      </node>
      <node concept="pe05" id="3Kjqe9aeW0B" role="pe72">
        <ref role="pe51" node="3Kjqe9aeW07" resolve="WEB" />
      </node>
    </node>
  </node>
</model>
