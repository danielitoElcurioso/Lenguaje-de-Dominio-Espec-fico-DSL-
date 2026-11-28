<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:ead58caa-e05d-52f9-b4d9-0b13994472bc(planestudios.sandbox.semantica_invalida)">
  <persistence version="9" />
  <attribute name="doNotGenerate" value="true" />
  <languages>
    <use id="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a" name="planestudios" version="0" />
  </languages>
  <imports>
    <import index="8x8a" ref="r:da94d0a2-ad27-454c-93d8-4fcd6288ba19(planestudios.sandbox)" />
  </imports>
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
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1Q9EGO" id="5d4i3nGm2u9">
    <property role="TrG5h" value="SEM07 - Materia con cero creditos" />
    <property role="1Q9ENO" value="12" />
    <property role="1Q9ENT" value="3" />
    <node concept="1Q9ENJ" id="5d4i3nGm2ua" role="1Q9ENa">
      <property role="TrG5h" value="BASE" />
      <property role="1Q9EN3" value="Materia de apoyo" />
      <property role="1Q9EN0" value="3" />
    </node>
    <node concept="1Q9ENJ" id="5d4i3nGm2ub" role="1Q9ENa">
      <property role="TrG5h" value="ERR" />
      <property role="1Q9EN3" value="Materia con credito invalido" />
      <property role="1Q9EN0" value="0" />
    </node>
  </node>
  <node concept="1Q9EGO" id="5d4i3nGm2uc">
    <property role="TrG5h" value="SEM08 - Codigo de materia duplicado" />
    <property role="1Q9ENO" value="12" />
    <property role="1Q9ENT" value="3" />
    <node concept="1Q9ENJ" id="5d4i3nGm2ud" role="1Q9ENa">
      <property role="TrG5h" value="DUP" />
      <property role="1Q9EN3" value="Primera materia" />
      <property role="1Q9EN0" value="3" />
    </node>
    <node concept="1Q9ENJ" id="5d4i3nGm2ue" role="1Q9ENa">
      <property role="TrG5h" value="DUP" />
      <property role="1Q9EN3" value="Segunda materia" />
      <property role="1Q9EN0" value="3" />
    </node>
  </node>
  <node concept="1Q9EGO" id="5d4i3nGm2uf">
    <property role="TrG5h" value="SEM10 - Prerrequisito de otro plan" />
    <property role="1Q9ENO" value="12" />
    <property role="1Q9ENT" value="6" />
    <node concept="1Q9ENJ" id="5d4i3nGm2ug" role="1Q9ENa">
      <property role="TrG5h" value="MAT1" />
      <property role="1Q9EN3" value="Materia MAT1 de este plan" />
      <property role="1Q9EN0" value="3" />
    </node>
    <node concept="1Q9ENJ" id="5d4i3nGm2uh" role="1Q9ENa">
      <property role="TrG5h" value="MAT2" />
      <property role="1Q9EN3" value="Materia que apunta fuera del plan" />
      <property role="1Q9EN0" value="3" />
      <node concept="1Q9ENG" id="5d4i3nGm2ui" role="1Q9EN8">
        <ref role="1Q9ENd" to="8x8a:3Kjqe9aeS01" resolve="MAT1" />
      </node>
    </node>
  </node>
</model>

