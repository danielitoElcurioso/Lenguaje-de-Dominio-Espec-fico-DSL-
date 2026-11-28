<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:64467197-55e1-5f0c-b3cc-808ad0d0f5c6(planestudios.tests.semantica@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="dbe5d7f8-a785-4fd5-9e2a-2639aa7cbf2a" name="planestudios" version="0" />
  </languages>
  <imports />
  <registry>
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
      <concept id="1215607067978" name="jetbrains.mps.lang.test.structure.CheckNodeForErrorMessagesOperation" flags="ng" index="7OXhh">
        <property id="852155438140865197" name="allowErrors" index="G7GLQ" />
        <property id="852155438140865198" name="allowWarnings" index="G7GLP" />
        <property id="3743352646565420194" name="includeSelf" index="GvXf4" />
      </concept>
      <concept id="7835233914439520906" name="jetbrains.mps.lang.test.structure.AbstractNodeRuleCheckOperation" flags="ng" index="mZCkL">
        <child id="710597951278798299" name="expectedMessage" index="1DMPz9" />
      </concept>
      <concept id="710597951278798236" name="jetbrains.mps.lang.test.structure.ExpectedMessageContainer" flags="ng" index="1DMPye">
        <property id="710597951278798237" name="text" index="1DMPyf" />
      </concept>
      <concept id="511191073233700873" name="jetbrains.mps.lang.test.structure.ScopesTest" flags="ng" index="2rqxmr">
        <child id="3655334166513314307" name="nodes" index="3KTr4d" />
      </concept>
      <concept id="3655334166513314291" name="jetbrains.mps.lang.test.structure.ScopesExpectedNode" flags="ng" index="3KTrbX">
        <reference id="4052780437578824735" name="ref" index="3AHY9a" />
      </concept>
    </language>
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
    </language>
  </registry>
  <node concept="1lH9Xt" id="5d4i3nGm2sh">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="PruebasSemanticaEstatica" />
    <node concept="1qefOq" id="5d4i3nGm2sm" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2si" role="1qenE9">
        <property role="TrG5h" value="Semantica valida: un credito" />
        <property role="1Q9ENO" value="1" />
        <property role="1Q9ENT" value="1" />
        <node concept="1Q9ENJ" id="5d4i3nGm2sj" role="1Q9ENa">
          <property role="TrG5h" value="MIN" />
          <property role="1Q9EN3" value="Materia MIN" />
          <property role="1Q9EN0" value="1" />
        </node>
        <node concept="7CXmI" id="5d4i3nGm2sl" role="lGtFl">
          <node concept="7OXhh" id="5d4i3nGm2sk" role="7EUXB">
            <property role="TrG5h" value="plan_valido_credito_minimo" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2sr" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2sn" role="1qenE9">
        <property role="TrG5h" value="Plan externo para pruebas de identidad" />
        <property role="1Q9ENO" value="2" />
        <property role="1Q9ENT" value="1" />
        <node concept="1Q9ENJ" id="5d4i3nGm2so" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="1" />
        </node>
        <node concept="7CXmI" id="5d4i3nGm2sq" role="lGtFl">
          <node concept="7OXhh" id="5d4i3nGm2sp" role="7EUXB">
            <property role="TrG5h" value="mismo_codigo_permitido_en_otro_plan" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2s_" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2ss" role="1qenE9">
        <property role="TrG5h" value="Semantica valida: prerrequisito local" />
        <property role="1Q9ENO" value="2" />
        <property role="1Q9ENT" value="2" />
        <node concept="1Q9ENJ" id="5d4i3nGm2st" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="1" />
        </node>
        <node concept="1Q9ENJ" id="5d4i3nGm2su" role="1Q9ENa">
          <property role="TrG5h" value="MAT2" />
          <property role="1Q9EN3" value="Materia MAT2" />
          <property role="1Q9EN0" value="1" />
          <node concept="1Q9ENG" id="5d4i3nGm2sv" role="1Q9EN8">
            <ref role="1Q9ENd" node="5d4i3nGm2st" resolve="MAT1" />
            <node concept="2rqxmr" id="5d4i3nGm2sy" role="lGtFl">
              <node concept="3KTrbX" id="5d4i3nGm2sz" role="3KTr4d">
                <ref role="3AHY9a" node="5d4i3nGm2st" resolve="MAT1" />
              </node>
              <node concept="3KTrbX" id="5d4i3nGm2s$" role="3KTr4d">
                <ref role="3AHY9a" node="5d4i3nGm2su" resolve="MAT2" />
              </node>
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="5d4i3nGm2sx" role="lGtFl">
          <node concept="7OXhh" id="5d4i3nGm2sw" role="7EUXB">
            <property role="TrG5h" value="referencia_local_sin_errores" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
            <property role="GvXf4" value="true" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2sG" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2sA" role="1qenE9">
        <property role="TrG5h" value="Materia con creditos cero" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2sB" role="1Q9ENa">
          <property role="TrG5h" value="BASE" />
          <property role="1Q9EN3" value="Materia BASE" />
          <property role="1Q9EN0" value="4" />
        </node>
        <node concept="1Q9ENJ" id="5d4i3nGm2sC" role="1Q9ENa">
          <property role="TrG5h" value="ERR" />
          <property role="1Q9EN3" value="Materia ERR" />
          <property role="1Q9EN0" value="0" />
          <node concept="7CXmI" id="5d4i3nGm2sE" role="lGtFl">
            <node concept="1TM$A" id="5d4i3nGm2sD" role="7EUXB">
              <property role="TrG5h" value="creditos_cero_SEM07" />
              <node concept="1DMPye" id="5d4i3nGm2sF" role="1DMPz9">
                <property role="1DMPyf" value="Error: [SEM07] Los creditos de la materia deben ser mayores que cero." />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2sN" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2sH" role="1qenE9">
        <property role="TrG5h" value="Materia con creditos negativos" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2sI" role="1Q9ENa">
          <property role="TrG5h" value="BASE" />
          <property role="1Q9EN3" value="Materia BASE" />
          <property role="1Q9EN0" value="4" />
        </node>
        <node concept="1Q9ENJ" id="5d4i3nGm2sJ" role="1Q9ENa">
          <property role="TrG5h" value="ERR" />
          <property role="1Q9EN3" value="Materia ERR" />
          <property role="1Q9EN0" value="-1" />
          <node concept="7CXmI" id="5d4i3nGm2sL" role="lGtFl">
            <node concept="1TM$A" id="5d4i3nGm2sK" role="7EUXB">
              <property role="TrG5h" value="creditos_negativos_SEM07" />
              <node concept="1DMPye" id="5d4i3nGm2sM" role="1DMPz9">
                <property role="1DMPyf" value="Error: [SEM07] Los creditos de la materia deben ser mayores que cero." />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2sX" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2sO" role="1qenE9">
        <property role="TrG5h" value="Codigos duplicados en un plan" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2sP" role="1Q9ENa">
          <property role="TrG5h" value="DUP" />
          <property role="1Q9EN3" value="Materia DUP" />
          <property role="1Q9EN0" value="3" />
          <node concept="7CXmI" id="5d4i3nGm2sS" role="lGtFl">
            <node concept="1TM$A" id="5d4i3nGm2sR" role="7EUXB">
              <property role="TrG5h" value="primer_codigo_duplicado_SEM08" />
              <node concept="1DMPye" id="5d4i3nGm2sT" role="1DMPz9">
                <property role="1DMPyf" value="Error: [SEM08] El codigo de la materia debe ser unico dentro del plan." />
              </node>
            </node>
          </node>
        </node>
        <node concept="1Q9ENJ" id="5d4i3nGm2sQ" role="1Q9ENa">
          <property role="TrG5h" value="DUP" />
          <property role="1Q9EN3" value="Materia DUP" />
          <property role="1Q9EN0" value="3" />
          <node concept="7CXmI" id="5d4i3nGm2sV" role="lGtFl">
            <node concept="1TM$A" id="5d4i3nGm2sU" role="7EUXB">
              <property role="TrG5h" value="segundo_codigo_duplicado_SEM08" />
              <node concept="1DMPye" id="5d4i3nGm2sW" role="1DMPz9">
                <property role="1DMPyf" value="Error: [SEM08] El codigo de la materia debe ser unico dentro del plan." />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2t3" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2sY" role="1qenE9">
        <property role="TrG5h" value="Codigo obligatorio" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2sZ" role="1Q9ENa">
          <property role="TrG5h" value="" />
          <property role="1Q9EN3" value="Materia sin codigo" />
          <property role="1Q9EN0" value="3" />
          <node concept="7CXmI" id="5d4i3nGm2t1" role="lGtFl">
            <node concept="1TM$A" id="5d4i3nGm2t0" role="7EUXB">
              <property role="TrG5h" value="codigo_vacio_SEM04" />
              <node concept="1DMPye" id="5d4i3nGm2t2" role="1DMPz9">
                <property role="1DMPyf" value="Error: [SEM04] El codigo de la materia es obligatorio." />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2t9" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2t4" role="1qenE9">
        <property role="TrG5h" value="Codigo sin espacios de borde" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2t5" role="1Q9ENa">
          <property role="TrG5h" value=" MAT1 " />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="3" />
          <node concept="7CXmI" id="5d4i3nGm2t7" role="lGtFl">
            <node concept="1TM$A" id="5d4i3nGm2t6" role="7EUXB">
              <property role="TrG5h" value="codigo_con_espacios_SEM05" />
              <node concept="1DMPye" id="5d4i3nGm2t8" role="1DMPz9">
                <property role="1DMPyf" value="Error: [SEM05] El codigo de la materia no debe tener espacios al inicio o al final." />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2tf" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2ta" role="1qenE9">
        <property role="TrG5h" value="Nombre de materia obligatorio" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2tb" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="" />
          <property role="1Q9EN0" value="3" />
          <node concept="7CXmI" id="5d4i3nGm2td" role="lGtFl">
            <node concept="1TM$A" id="5d4i3nGm2tc" role="7EUXB">
              <property role="TrG5h" value="nombre_materia_vacio_SEM06" />
              <node concept="1DMPye" id="5d4i3nGm2te" role="1DMPz9">
                <property role="1DMPyf" value="Error: [SEM06] El nombre de la materia es obligatorio." />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2tl" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2tg" role="1qenE9">
        <property role="TrG5h" value="" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2th" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="3" />
        </node>
        <node concept="7CXmI" id="5d4i3nGm2tj" role="lGtFl">
          <node concept="1TM$A" id="5d4i3nGm2ti" role="7EUXB">
            <property role="TrG5h" value="nombre_plan_vacio_SEM01" />
            <node concept="1DMPye" id="5d4i3nGm2tk" role="1DMPz9">
              <property role="1DMPyf" value="Error: [SEM01] El nombre del plan es obligatorio." />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2tr" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2tm" role="1qenE9">
        <property role="TrG5h" value="Tope cero" />
        <property role="1Q9ENO" value="0" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2tn" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="3" />
        </node>
        <node concept="7CXmI" id="5d4i3nGm2tp" role="lGtFl">
          <node concept="1TM$A" id="5d4i3nGm2to" role="7EUXB">
            <property role="TrG5h" value="tope_cero_SEM02" />
            <node concept="1DMPye" id="5d4i3nGm2tq" role="1DMPz9">
              <property role="1DMPyf" value="Error: [SEM02] El tope de creditos por semestre debe ser mayor que cero." />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2tx" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2ts" role="1qenE9">
        <property role="TrG5h" value="Tope negativo" />
        <property role="1Q9ENO" value="-1" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2tt" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="3" />
        </node>
        <node concept="7CXmI" id="5d4i3nGm2tv" role="lGtFl">
          <node concept="1TM$A" id="5d4i3nGm2tu" role="7EUXB">
            <property role="TrG5h" value="tope_negativo_SEM02" />
            <node concept="1DMPye" id="5d4i3nGm2tw" role="1DMPz9">
              <property role="1DMPyf" value="Error: [SEM02] El tope de creditos por semestre debe ser mayor que cero." />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2tB" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2ty" role="1qenE9">
        <property role="TrG5h" value="Creditos de grado cero" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="0" />
        <node concept="1Q9ENJ" id="5d4i3nGm2tz" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="3" />
        </node>
        <node concept="7CXmI" id="5d4i3nGm2t_" role="lGtFl">
          <node concept="1TM$A" id="5d4i3nGm2t$" role="7EUXB">
            <property role="TrG5h" value="creditos_grado_cero_SEM03" />
            <node concept="1DMPye" id="5d4i3nGm2tA" role="1DMPz9">
              <property role="1DMPyf" value="Error: [SEM03] Los creditos de grado deben ser mayores que cero." />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2tH" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2tC" role="1qenE9">
        <property role="TrG5h" value="Creditos de grado negativos" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="-1" />
        <node concept="1Q9ENJ" id="5d4i3nGm2tD" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="3" />
        </node>
        <node concept="7CXmI" id="5d4i3nGm2tF" role="lGtFl">
          <node concept="1TM$A" id="5d4i3nGm2tE" role="7EUXB">
            <property role="TrG5h" value="creditos_grado_negativos_SEM03" />
            <node concept="1DMPye" id="5d4i3nGm2tG" role="1DMPz9">
              <property role="1DMPyf" value="Error: [SEM03] Los creditos de grado deben ser mayores que cero." />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2tO" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2tI" role="1qenE9">
        <property role="TrG5h" value="Prerrequisito sin seleccionar" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="3" />
        <node concept="1Q9ENJ" id="5d4i3nGm2tJ" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="3" />
          <node concept="1Q9ENG" id="5d4i3nGm2tK" role="1Q9EN8">
            <node concept="7CXmI" id="5d4i3nGm2tM" role="lGtFl">
              <node concept="1TM$A" id="5d4i3nGm2tL" role="7EUXB">
                <property role="TrG5h" value="referencia_ausente_SEM09" />
                <node concept="1DMPye" id="5d4i3nGm2tN" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [SEM09] Debe seleccionar una materia como prerrequisito." />
                </node>
              </node>
              <node concept="1TM$A" id="5d4i3nGm2uc" role="7EUXB">
                <property role="TrG5h" value="referencia_ausente_cardinalidad" />
                <node concept="1DMPye" id="5d4i3nGm2u9" role="1DMPz9">
                  <property role="1DMPyf" value="No reference in the obligatory role 'materia'" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2u0" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2tP" role="1qenE9">
        <property role="TrG5h" value="Prerrequisito duplicado" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="6" />
        <node concept="1Q9ENJ" id="5d4i3nGm2tQ" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="3" />
        </node>
        <node concept="1Q9ENJ" id="5d4i3nGm2tR" role="1Q9ENa">
          <property role="TrG5h" value="MAT2" />
          <property role="1Q9EN3" value="Materia MAT2" />
          <property role="1Q9EN0" value="3" />
          <node concept="1Q9ENG" id="5d4i3nGm2tS" role="1Q9EN8">
            <ref role="1Q9ENd" node="5d4i3nGm2tQ" resolve="MAT1" />
            <node concept="7CXmI" id="5d4i3nGm2tV" role="lGtFl">
              <node concept="1TM$A" id="5d4i3nGm2tU" role="7EUXB">
                <property role="TrG5h" value="primer_prerrequisito_repetido_SEM11" />
                <node concept="1DMPye" id="5d4i3nGm2tW" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [SEM11] El prerrequisito no debe repetirse en la misma materia." />
                </node>
              </node>
            </node>
          </node>
          <node concept="1Q9ENG" id="5d4i3nGm2tT" role="1Q9EN8">
            <ref role="1Q9ENd" node="5d4i3nGm2tQ" resolve="MAT1" />
            <node concept="7CXmI" id="5d4i3nGm2tY" role="lGtFl">
              <node concept="1TM$A" id="5d4i3nGm2tX" role="7EUXB">
                <property role="TrG5h" value="segundo_prerrequisito_repetido_SEM11" />
                <node concept="1DMPye" id="5d4i3nGm2tZ" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [SEM11] El prerrequisito no debe repetirse en la misma materia." />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="5d4i3nGm2u8" role="1SKRRt">
      <node concept="1Q9EGO" id="5d4i3nGm2u1" role="1qenE9">
        <property role="TrG5h" value="Referencia externa con codigo igual al local" />
        <property role="1Q9ENO" value="12" />
        <property role="1Q9ENT" value="6" />
        <node concept="1Q9ENJ" id="5d4i3nGm2u2" role="1Q9ENa">
          <property role="TrG5h" value="MAT1" />
          <property role="1Q9EN3" value="Materia MAT1" />
          <property role="1Q9EN0" value="3" />
        </node>
        <node concept="1Q9ENJ" id="5d4i3nGm2u3" role="1Q9ENa">
          <property role="TrG5h" value="MAT2" />
          <property role="1Q9EN3" value="Materia MAT2" />
          <property role="1Q9EN0" value="3" />
          <node concept="1Q9ENG" id="5d4i3nGm2u4" role="1Q9EN8">
            <ref role="1Q9ENd" node="5d4i3nGm2so" resolve="MAT1" />
            <node concept="7CXmI" id="5d4i3nGm2u6" role="lGtFl">
              <node concept="1TM$A" id="5d4i3nGm2u5" role="7EUXB">
                <property role="TrG5h" value="referencia_otro_plan_mismo_codigo_SEM10" />
                <node concept="1DMPye" id="5d4i3nGm2u7" role="1DMPz9">
                  <property role="1DMPyf" value="Error: [SEM10] El prerrequisito debe pertenecer al mismo plan de estudios." />
                </node>
              </node>
              <node concept="1TM$A" id="5d4i3nGm2ua" role="7EUXB">
                <property role="TrG5h" value="referencia_otro_plan_fuera_de_alcance" />
                <node concept="1DMPye" id="5d4i3nGm2ub" role="1DMPz9">
                  <property role="1DMPyf" value="The reference  MAT1 (materia) is out of search scope" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>
