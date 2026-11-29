<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:d5fe4803-edb4-4145-bec7-380716f7c6ca(planestudios.typesystem)">
  <persistence version="9" />
  <languages>
    <use id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem" version="5" />
    <devkit ref="00000000-0000-4000-0000-1de82b3a4936(jetbrains.mps.devkit.aspect.typesystem)" />
  </languages>
  <imports>
    <import index="u6h8" ref="r:4a1f0499-890e-4e4d-93a6-51e20f7da37a(planestudios.structure)" />
    <import index="ko7k" ref="43f03e70-0bde-4d08-ac41-fb8b91c25994/java:razonador(planestudios.razonador/)" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" implicit="true" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" implicit="true" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1154032098014" name="jetbrains.mps.baseLanguage.structure.AbstractLoopStatement" flags="nn" index="2LF5Ji">
        <child id="1154032183016" name="body" index="2LFqv$" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1145552977093" name="jetbrains.mps.baseLanguage.structure.GenericNewExpression" flags="nn" index="2ShNRf">
        <child id="1145553007750" name="creator" index="2ShVmc" />
      </concept>
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
        <property id="1176718929932" name="isFinal" index="3TUv4t" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="1225271177708" name="jetbrains.mps.baseLanguage.structure.StringType" flags="in" index="17QB3L" />
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
        <child id="1082485599094" name="ifFalseStatement" index="9aQIa" />
        <child id="1206060520071" name="elsifClauses" index="3eNLev" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068581242864" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclarationStatement" flags="nn" index="3cpWs8">
        <child id="1068581242865" name="localVariableDeclaration" index="3cpWs9" />
      </concept>
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
        <child id="4972241301747169160" name="typeArgument" index="3PaCim" />
      </concept>
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk" />
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
      </concept>
      <concept id="1144226303539" name="jetbrains.mps.baseLanguage.structure.ForeachStatement" flags="nn" index="1DcWWT">
        <child id="1144226360166" name="iterable" index="1DdaDG" />
      </concept>
      <concept id="1144230876926" name="jetbrains.mps.baseLanguage.structure.AbstractForStatement" flags="nn" index="1DupvO">
        <child id="1144230900587" name="variable" index="1Duv9x" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1068580123152" name="jetbrains.mps.baseLanguage.structure.EqualsExpression" flags="nn" index="3clFbC" />
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1080223426719" name="jetbrains.mps.baseLanguage.structure.OrExpression" flags="nn" index="22lmx$" />
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1068580320020" name="jetbrains.mps.baseLanguage.structure.IntegerConstant" flags="nn" index="3cmrfG">
        <property id="1068580320021" name="value" index="3cmrfH" />
      </concept>
      <concept id="1153422305557" name="jetbrains.mps.baseLanguage.structure.LessThanOrEqualsExpression" flags="nn" index="2dkUwp" />
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
      <concept id="1080120340718" name="jetbrains.mps.baseLanguage.structure.AndExpression" flags="nn" index="1Wc70l" />
      <concept id="1068581242878" name="jetbrains.mps.baseLanguage.structure.ReturnStatement" flags="nn" index="3cpWs6">
        <child id="1068581517676" name="expression" index="3cqZAk" />
      </concept>
      <concept id="1081516740877" name="jetbrains.mps.baseLanguage.structure.NotExpression" flags="nn" index="3fqX7Q">
        <child id="1081516765348" name="expression" index="3fr31v" />
      </concept>
      <concept id="1079359253375" name="jetbrains.mps.baseLanguage.structure.ParenthesizedExpression" flags="nn" index="1eOMI4">
        <child id="1079359253376" name="expression" index="1eOMHV" />
      </concept>
    </language>
    <language id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem">
      <concept id="1207055528241" name="jetbrains.mps.lang.typesystem.structure.WarningStatement" flags="nn" index="a7r0C">
        <child id="1207055552304" name="warningText" index="a7wSD" />
      </concept>
      <concept id="1175517767210" name="jetbrains.mps.lang.typesystem.structure.ReportErrorStatement" flags="nn" index="2MkqsV">
        <child id="1175517851849" name="errorString" index="2MkJ7o" />
      </concept>
      <concept id="1195213580585" name="jetbrains.mps.lang.typesystem.structure.AbstractCheckingRule" flags="ig" index="18hYwZ">
        <child id="1195213635060" name="body" index="18ibNy" />
      </concept>
      <concept id="1195214364922" name="jetbrains.mps.lang.typesystem.structure.NonTypesystemRule" flags="ig" index="18kY7G" />
      <concept id="3937244445246642777" name="jetbrains.mps.lang.typesystem.structure.AbstractReportStatement" flags="ng" index="1urrMJ">
        <child id="3937244445246642781" name="nodeToReport" index="1urrMF" />
      </concept>
      <concept id="1174642788531" name="jetbrains.mps.lang.typesystem.structure.ConceptReference" flags="ig" index="1YaCAy">
        <reference id="1174642800329" name="concept" index="1YaFvo" />
      </concept>
      <concept id="1174648085619" name="jetbrains.mps.lang.typesystem.structure.AbstractRule" flags="ng" index="1YuPPy">
        <child id="1174648101952" name="applicableNode" index="1YuTPh" />
      </concept>
      <concept id="1174650418652" name="jetbrains.mps.lang.typesystem.structure.ApplicableNodeReference" flags="nn" index="1YBJjd">
        <reference id="1174650432090" name="applicableNode" index="1YBMHb" />
      </concept>
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="1172008320231" name="jetbrains.mps.lang.smodel.structure.Node_IsNotNullOperation" flags="nn" index="3x8VRR" />
      <concept id="1138056022639" name="jetbrains.mps.lang.smodel.structure.SPropertyAccess" flags="nn" index="3TrcHB">
        <reference id="1138056395725" name="property" index="3TsBF5" />
      </concept>
      <concept id="1138056143562" name="jetbrains.mps.lang.smodel.structure.SLinkAccess" flags="nn" index="3TrEf2">
        <reference id="1138056516764" name="link" index="3Tt5mk" />
      </concept>
      <concept id="1138056282393" name="jetbrains.mps.lang.smodel.structure.SLinkListAccess" flags="nn" index="3Tsc0h">
        <reference id="1138056546658" name="link" index="3TtcxE" />
      </concept>
      <concept id="1171407110247" name="jetbrains.mps.lang.smodel.structure.Node_GetAncestorOperation" flags="nn" index="2Xjw5R" />
      <concept id="1144101972840" name="jetbrains.mps.lang.smodel.structure.OperationParm_Concept" flags="ng" index="1xMEDy">
        <child id="1207343664468" name="conceptArgument" index="ri$Ld" />
      </concept>
      <concept id="1177026924588" name="jetbrains.mps.lang.smodel.structure.RefConcept_Reference" flags="nn" index="chp4Y">
        <reference id="1177026940964" name="conceptDeclaration" index="cht4Q" />
      </concept>
      <concept id="1138411891628" name="jetbrains.mps.lang.smodel.structure.SNodeOperation" flags="nn" index="eCIE_">
        <child id="1144104376918" name="parameter" index="1xVPHs" />
      </concept>
      <concept id="1138055754698" name="jetbrains.mps.lang.smodel.structure.SNodeType" flags="in" index="3Tqbb2">
        <reference id="1138405853777" name="concept" index="ehGHo" />
      </concept>
      <concept id="1139621453865" name="jetbrains.mps.lang.smodel.structure.Node_IsInstanceOfOperation" flags="nn" index="1mIQ4w">
        <child id="1177027386292" name="conceptArgument" index="cj9EA" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
    <language id="83888646-71ce-4f1c-9c53-c54016f6ad4f" name="jetbrains.mps.baseLanguage.collections">
      <concept id="1153943597977" name="jetbrains.mps.baseLanguage.collections.structure.ForEachStatement" flags="nn" index="2Gpval">
        <child id="1153944400369" name="variable" index="2Gsz3X" />
        <child id="1153944424730" name="inputSequence" index="2GsD0m" />
      </concept>
      <concept id="1153944193378" name="jetbrains.mps.baseLanguage.collections.structure.ForEachVariable" flags="nr" index="2GrKxI" />
      <concept id="1153944233411" name="jetbrains.mps.baseLanguage.collections.structure.ForEachVariableReference" flags="nn" index="2GrUjf">
        <reference id="1153944258490" name="variable" index="2Gs0qQ" />
      </concept>
    </language>
  </registry>
  <node concept="18kY7G" id="3Kjqe9aeT1L">
    <property role="TrG5h" value="check_PlanEstudios_razonador" />
    <node concept="3clFbS" id="3Kjqe9aeT1K" role="18ibNy">
      <node concept="3clFbJ" id="5oaOMqBr04k" role="3cqZAp">
        <node concept="22lmx$" id="5oaOMqBr04i" role="3clFbw">
          <node concept="22lmx$" id="5oaOMqBr046" role="3uHU7B">
            <node concept="3clFbC" id="5oaOMqBr03Y" role="3uHU7B">
              <node concept="2OqwBi" id="5oaOMqBr03W" role="3uHU7B">
                <node concept="1YBJjd" id="5oaOMqBr03U" role="2Oq$k0">
                  <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
                </node>
                <node concept="3TrcHB" id="5oaOMqBr03V" role="2OqNvi">
                  <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                </node>
              </node>
              <node concept="10Nm6u" id="5oaOMqBr03X" role="3uHU7w" />
            </node>
            <node concept="2OqwBi" id="5oaOMqBr045" role="3uHU7w">
              <node concept="2OqwBi" id="5oaOMqBr043" role="2Oq$k0">
                <node concept="2OqwBi" id="5oaOMqBr041" role="2Oq$k0">
                  <node concept="1YBJjd" id="5oaOMqBr03Z" role="2Oq$k0">
                    <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
                  </node>
                  <node concept="3TrcHB" id="5oaOMqBr040" role="2OqNvi">
                    <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                  </node>
                </node>
                <node concept="liA8E" id="5oaOMqBr042" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
                </node>
              </node>
              <node concept="liA8E" id="5oaOMqBr044" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
              </node>
            </node>
          </node>
          <node concept="1eOMI4" id="5tI69W4XSqz" role="3uHU7w">
            <node concept="22lmx$" id="5oaOMqBr04h" role="1eOMHV">
              <node concept="2dkUwp" id="5oaOMqBr04b" role="3uHU7B">
                <node concept="2OqwBi" id="5oaOMqBr049" role="3uHU7B">
                  <node concept="1YBJjd" id="5oaOMqBr047" role="2Oq$k0">
                    <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
                  </node>
                  <node concept="3TrcHB" id="5oaOMqBr048" role="2OqNvi">
                    <ref role="3TsBF5" to="u6h8:3Kjqe9adsgm" resolve="maxCreditosSemestre" />
                  </node>
                </node>
                <node concept="3cmrfG" id="5oaOMqBr04a" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
              <node concept="2dkUwp" id="5oaOMqBr04g" role="3uHU7w">
                <node concept="2OqwBi" id="5oaOMqBr04e" role="3uHU7B">
                  <node concept="1YBJjd" id="5oaOMqBr04c" role="2Oq$k0">
                    <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
                  </node>
                  <node concept="3TrcHB" id="5oaOMqBr04d" role="2OqNvi">
                    <ref role="3TsBF5" to="u6h8:3Kjqe9adsgr" resolve="creditosGrado" />
                  </node>
                </node>
                <node concept="3cmrfG" id="5oaOMqBr04f" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr04l" role="3clFbx">
          <node concept="3cpWs6" id="5oaOMqBr04j" role="3cqZAp" />
        </node>
      </node>
      <node concept="2Gpval" id="5oaOMqBr04p" role="3cqZAp">
        <node concept="2GrKxI" id="5oaOMqBr04q" role="2Gsz3X">
          <property role="TrG5h" value="materiaGuard" />
        </node>
        <node concept="2OqwBi" id="5oaOMqBr04o" role="2GsD0m">
          <node concept="1YBJjd" id="5oaOMqBr04m" role="2Oq$k0">
            <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
          </node>
          <node concept="3Tsc0h" id="5oaOMqBr04n" role="2OqNvi">
            <ref role="3TtcxE" to="u6h8:3Kjqe9adsgC" resolve="materia" />
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr06c" role="2LFqv$">
          <node concept="3clFbJ" id="5oaOMqBr059" role="3cqZAp">
            <node concept="22lmx$" id="5oaOMqBr057" role="3clFbw">
              <node concept="22lmx$" id="5oaOMqBr04N" role="3uHU7B">
                <node concept="22lmx$" id="5oaOMqBr04B" role="3uHU7B">
                  <node concept="3clFbC" id="5oaOMqBr04v" role="3uHU7B">
                    <node concept="2OqwBi" id="5oaOMqBr04t" role="3uHU7B">
                      <node concept="2GrUjf" id="5oaOMqBr04r" role="2Oq$k0">
                        <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                      </node>
                      <node concept="3TrcHB" id="5oaOMqBr04s" role="2OqNvi">
                        <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                      </node>
                    </node>
                    <node concept="10Nm6u" id="5oaOMqBr04u" role="3uHU7w" />
                  </node>
                  <node concept="2OqwBi" id="5oaOMqBr04A" role="3uHU7w">
                    <node concept="2OqwBi" id="5oaOMqBr04$" role="2Oq$k0">
                      <node concept="2OqwBi" id="5oaOMqBr04y" role="2Oq$k0">
                        <node concept="2GrUjf" id="5oaOMqBr04w" role="2Oq$k0">
                          <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                        </node>
                        <node concept="3TrcHB" id="5oaOMqBr04x" role="2OqNvi">
                          <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                        </node>
                      </node>
                      <node concept="liA8E" id="5oaOMqBr04z" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
                      </node>
                    </node>
                    <node concept="liA8E" id="5oaOMqBr04_" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
                    </node>
                  </node>
                </node>
                <node concept="3fqX7Q" id="5oaOMqBr04M" role="3uHU7w">
                  <node concept="2OqwBi" id="5oaOMqBr04L" role="3fr31v">
                    <node concept="2OqwBi" id="5oaOMqBr04E" role="2Oq$k0">
                      <node concept="2GrUjf" id="5oaOMqBr04C" role="2Oq$k0">
                        <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                      </node>
                      <node concept="3TrcHB" id="5oaOMqBr04D" role="2OqNvi">
                        <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                      </node>
                    </node>
                    <node concept="liA8E" id="5oaOMqBr04K" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                      <node concept="2OqwBi" id="5oaOMqBr04J" role="37wK5m">
                        <node concept="2OqwBi" id="5oaOMqBr04H" role="2Oq$k0">
                          <node concept="2GrUjf" id="5oaOMqBr04F" role="2Oq$k0">
                            <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                          </node>
                          <node concept="3TrcHB" id="5oaOMqBr04G" role="2OqNvi">
                            <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                          </node>
                        </node>
                        <node concept="liA8E" id="5oaOMqBr04I" role="2OqNvi">
                          <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="1eOMI4" id="5tI69W4XSq$" role="3uHU7w">
                <node concept="22lmx$" id="5oaOMqBr056" role="1eOMHV">
                  <node concept="22lmx$" id="5oaOMqBr050" role="3uHU7B">
                    <node concept="3clFbC" id="5oaOMqBr04S" role="3uHU7B">
                      <node concept="2OqwBi" id="5oaOMqBr04Q" role="3uHU7B">
                        <node concept="2GrUjf" id="5oaOMqBr04O" role="2Oq$k0">
                          <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                        </node>
                        <node concept="3TrcHB" id="5oaOMqBr04P" role="2OqNvi">
                          <ref role="3TsBF5" to="u6h8:3Kjqe9adsgx" resolve="nombre" />
                        </node>
                      </node>
                      <node concept="10Nm6u" id="5oaOMqBr04R" role="3uHU7w" />
                    </node>
                    <node concept="2OqwBi" id="5oaOMqBr04Z" role="3uHU7w">
                      <node concept="2OqwBi" id="5oaOMqBr04X" role="2Oq$k0">
                        <node concept="2OqwBi" id="5oaOMqBr04V" role="2Oq$k0">
                          <node concept="2GrUjf" id="5oaOMqBr04T" role="2Oq$k0">
                            <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                          </node>
                          <node concept="3TrcHB" id="5oaOMqBr04U" role="2OqNvi">
                            <ref role="3TsBF5" to="u6h8:3Kjqe9adsgx" resolve="nombre" />
                          </node>
                        </node>
                        <node concept="liA8E" id="5oaOMqBr04W" role="2OqNvi">
                          <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
                        </node>
                      </node>
                      <node concept="liA8E" id="5oaOMqBr04Y" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
                      </node>
                    </node>
                  </node>
                  <node concept="2dkUwp" id="5oaOMqBr055" role="3uHU7w">
                    <node concept="2OqwBi" id="5oaOMqBr053" role="3uHU7B">
                      <node concept="2GrUjf" id="5oaOMqBr051" role="2Oq$k0">
                        <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                      </node>
                      <node concept="3TrcHB" id="5oaOMqBr052" role="2OqNvi">
                        <ref role="3TsBF5" to="u6h8:3Kjqe9adsgy" resolve="creditos" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="5oaOMqBr054" role="3uHU7w">
                      <property role="3cmrfH" value="0" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbS" id="5oaOMqBr05a" role="3clFbx">
              <node concept="3cpWs6" id="5oaOMqBr058" role="3cqZAp" />
            </node>
          </node>
          <node concept="2Gpval" id="5oaOMqBr05e" role="3cqZAp">
            <node concept="2GrKxI" id="5oaOMqBr05f" role="2Gsz3X">
              <property role="TrG5h" value="otraMateriaGuard" />
            </node>
            <node concept="2OqwBi" id="5oaOMqBr05d" role="2GsD0m">
              <node concept="1YBJjd" id="5oaOMqBr05b" role="2Oq$k0">
                <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
              </node>
              <node concept="3Tsc0h" id="5oaOMqBr05c" role="2OqNvi">
                <ref role="3TtcxE" to="u6h8:3Kjqe9adsgC" resolve="materia" />
              </node>
            </node>
            <node concept="3clFbS" id="5oaOMqBr05v" role="2LFqv$">
              <node concept="3clFbJ" id="5oaOMqBr05t" role="3cqZAp">
                <node concept="1Wc70l" id="5oaOMqBr05r" role="3clFbw">
                  <node concept="3y3z36" id="5oaOMqBr05i" role="3uHU7B">
                    <node concept="2GrUjf" id="5oaOMqBr05g" role="3uHU7B">
                      <ref role="2Gs0qQ" node="5oaOMqBr05f" resolve="otraMateriaGuard" />
                    </node>
                    <node concept="2GrUjf" id="5oaOMqBr05h" role="3uHU7w">
                      <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                    </node>
                  </node>
                  <node concept="2OqwBi" id="5oaOMqBr05q" role="3uHU7w">
                    <node concept="2OqwBi" id="5oaOMqBr05l" role="2Oq$k0">
                      <node concept="2GrUjf" id="5oaOMqBr05j" role="2Oq$k0">
                        <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                      </node>
                      <node concept="3TrcHB" id="5oaOMqBr05k" role="2OqNvi">
                        <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                      </node>
                    </node>
                    <node concept="liA8E" id="5oaOMqBr05p" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                      <node concept="2OqwBi" id="5oaOMqBr05o" role="37wK5m">
                        <node concept="2GrUjf" id="5oaOMqBr05m" role="2Oq$k0">
                          <ref role="2Gs0qQ" node="5oaOMqBr05f" resolve="otraMateriaGuard" />
                        </node>
                        <node concept="3TrcHB" id="5oaOMqBr05n" role="2OqNvi">
                          <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbS" id="5oaOMqBr05u" role="3clFbx">
                  <node concept="3cpWs6" id="5oaOMqBr05s" role="3cqZAp" />
                </node>
              </node>
            </node>
          </node>
          <node concept="2Gpval" id="5oaOMqBr05z" role="3cqZAp">
            <node concept="2GrKxI" id="5oaOMqBr05$" role="2Gsz3X">
              <property role="TrG5h" value="referenciaGuard" />
            </node>
            <node concept="2OqwBi" id="5oaOMqBr05y" role="2GsD0m">
              <node concept="2GrUjf" id="5oaOMqBr05w" role="2Oq$k0">
                <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
              </node>
              <node concept="3Tsc0h" id="5oaOMqBr05x" role="2OqNvi">
                <ref role="3TtcxE" to="u6h8:3Kjqe9adsgE" resolve="prerrequisitos" />
              </node>
            </node>
            <node concept="3clFbS" id="5oaOMqBr06b" role="2LFqv$">
              <node concept="3clFbJ" id="5oaOMqBr05P" role="3cqZAp">
                <node concept="22lmx$" id="5oaOMqBr05N" role="3clFbw">
                  <node concept="3clFbC" id="5oaOMqBr05D" role="3uHU7B">
                    <node concept="2OqwBi" id="5oaOMqBr05B" role="3uHU7B">
                      <node concept="2GrUjf" id="5oaOMqBr05_" role="2Oq$k0">
                        <ref role="2Gs0qQ" node="5oaOMqBr05$" resolve="referenciaGuard" />
                      </node>
                      <node concept="3TrEf2" id="5oaOMqBr05A" role="2OqNvi">
                        <ref role="3Tt5mk" to="u6h8:3Kjqe9adsgJ" resolve="materia" />
                      </node>
                    </node>
                    <node concept="10Nm6u" id="5oaOMqBr05C" role="3uHU7w" />
                  </node>
                  <node concept="3y3z36" id="5oaOMqBr05M" role="3uHU7w">
                    <node concept="2OqwBi" id="5oaOMqBr05K" role="3uHU7B">
                      <node concept="2OqwBi" id="5oaOMqBr05G" role="2Oq$k0">
                        <node concept="2GrUjf" id="5oaOMqBr05E" role="2Oq$k0">
                          <ref role="2Gs0qQ" node="5oaOMqBr05$" resolve="referenciaGuard" />
                        </node>
                        <node concept="3TrEf2" id="5oaOMqBr05F" role="2OqNvi">
                          <ref role="3Tt5mk" to="u6h8:3Kjqe9adsgJ" resolve="materia" />
                        </node>
                      </node>
                      <node concept="2Xjw5R" id="5oaOMqBr05H" role="2OqNvi">
                        <node concept="1xMEDy" id="5oaOMqBr05I" role="1xVPHs">
                          <node concept="chp4Y" id="5oaOMqBr05J" role="ri$Ld">
                            <ref role="cht4Q" to="u6h8:3Kjqe9adsfm" resolve="PlanEstudios" />
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="1YBJjd" id="5oaOMqBr05L" role="3uHU7w">
                      <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
                    </node>
                  </node>
                </node>
                <node concept="3clFbS" id="5oaOMqBr05Q" role="3clFbx">
                  <node concept="3cpWs6" id="5oaOMqBr05O" role="3cqZAp" />
                </node>
              </node>
              <node concept="2Gpval" id="5oaOMqBr05U" role="3cqZAp">
                <node concept="2GrKxI" id="5oaOMqBr05V" role="2Gsz3X">
                  <property role="TrG5h" value="otraReferenciaGuard" />
                </node>
                <node concept="2OqwBi" id="5oaOMqBr05T" role="2GsD0m">
                  <node concept="2GrUjf" id="5oaOMqBr05R" role="2Oq$k0">
                    <ref role="2Gs0qQ" node="5oaOMqBr04q" resolve="materiaGuard" />
                  </node>
                  <node concept="3Tsc0h" id="5oaOMqBr05S" role="2OqNvi">
                    <ref role="3TtcxE" to="u6h8:3Kjqe9adsgE" resolve="prerrequisitos" />
                  </node>
                </node>
                <node concept="3clFbS" id="5oaOMqBr06a" role="2LFqv$">
                  <node concept="3clFbJ" id="5oaOMqBr068" role="3cqZAp">
                    <node concept="1Wc70l" id="5oaOMqBr066" role="3clFbw">
                      <node concept="3y3z36" id="5oaOMqBr05Y" role="3uHU7B">
                        <node concept="2GrUjf" id="5oaOMqBr05W" role="3uHU7B">
                          <ref role="2Gs0qQ" node="5oaOMqBr05V" resolve="otraReferenciaGuard" />
                        </node>
                        <node concept="2GrUjf" id="5oaOMqBr05X" role="3uHU7w">
                          <ref role="2Gs0qQ" node="5oaOMqBr05$" resolve="referenciaGuard" />
                        </node>
                      </node>
                      <node concept="3clFbC" id="5oaOMqBr065" role="3uHU7w">
                        <node concept="2OqwBi" id="5oaOMqBr061" role="3uHU7B">
                          <node concept="2GrUjf" id="5oaOMqBr05Z" role="2Oq$k0">
                            <ref role="2Gs0qQ" node="5oaOMqBr05V" resolve="otraReferenciaGuard" />
                          </node>
                          <node concept="3TrEf2" id="5oaOMqBr060" role="2OqNvi">
                            <ref role="3Tt5mk" to="u6h8:3Kjqe9adsgJ" resolve="materia" />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="5oaOMqBr064" role="3uHU7w">
                          <node concept="2GrUjf" id="5oaOMqBr062" role="2Oq$k0">
                            <ref role="2Gs0qQ" node="5oaOMqBr05$" resolve="referenciaGuard" />
                          </node>
                          <node concept="3TrEf2" id="5oaOMqBr063" role="2OqNvi">
                            <ref role="3Tt5mk" to="u6h8:3Kjqe9adsgJ" resolve="materia" />
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3clFbS" id="5oaOMqBr069" role="3clFbx">
                      <node concept="3cpWs6" id="5oaOMqBr067" role="3cqZAp" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3cpWs8" id="3Kjqe9aeT0f" role="3cqZAp">
        <node concept="3cpWsn" id="3Kjqe9aeT02" role="3cpWs9">
          <property role="TrG5h" value="v" />
          <node concept="3uibUv" id="3Kjqe9aeT0c" role="1tU5fm">
            <ref role="3uigEE" to="ko7k:~VerificadorMPS" resolve="VerificadorMPS" />
          </node>
          <node concept="2ShNRf" id="3Kjqe9aeT0e" role="33vP2m">
            <node concept="1pGfFk" id="3Kjqe9aeT0d" role="2ShVmc">
              <ref role="37wK5l" to="ko7k:~VerificadorMPS.&lt;init&gt;(java.lang.String,int,int)" resolve="VerificadorMPS" />
              <node concept="2OqwBi" id="3Kjqe9aeT05" role="37wK5m">
                <node concept="1YBJjd" id="3Kjqe9aeT03" role="2Oq$k0">
                  <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
                </node>
                <node concept="3TrcHB" id="3Kjqe9aeT04" role="2OqNvi">
                  <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                </node>
              </node>
              <node concept="2OqwBi" id="3Kjqe9aeT08" role="37wK5m">
                <node concept="1YBJjd" id="3Kjqe9aeT06" role="2Oq$k0">
                  <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
                </node>
                <node concept="3TrcHB" id="3Kjqe9aeT07" role="2OqNvi">
                  <ref role="3TsBF5" to="u6h8:3Kjqe9adsgm" resolve="maxCreditosSemestre" />
                </node>
              </node>
              <node concept="2OqwBi" id="3Kjqe9aeT0b" role="37wK5m">
                <node concept="1YBJjd" id="3Kjqe9aeT09" role="2Oq$k0">
                  <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
                </node>
                <node concept="3TrcHB" id="3Kjqe9aeT0a" role="2OqNvi">
                  <ref role="3TsBF5" to="u6h8:3Kjqe9adsgr" resolve="creditosGrado" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="2Gpval" id="3Kjqe9aeT0k" role="3cqZAp">
        <node concept="2OqwBi" id="3Kjqe9aeT0i" role="2GsD0m">
          <node concept="1YBJjd" id="3Kjqe9aeT0g" role="2Oq$k0">
            <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
          </node>
          <node concept="3Tsc0h" id="3Kjqe9aeT0h" role="2OqNvi">
            <ref role="3TtcxE" to="u6h8:3Kjqe9adsgC" resolve="materia" />
          </node>
        </node>
        <node concept="2GrKxI" id="3Kjqe9aeT0j" role="2Gsz3X">
          <property role="TrG5h" value="m" />
        </node>
        <node concept="3clFbS" id="3Kjqe9aeT0y" role="2LFqv$">
          <node concept="3clFbF" id="3Kjqe9aeT0x" role="3cqZAp">
            <node concept="2OqwBi" id="3Kjqe9aeT0w" role="3clFbG">
              <node concept="37vLTw" id="3Kjqe9aeT0l" role="2Oq$k0">
                <ref role="3cqZAo" node="3Kjqe9aeT02" resolve="v" />
              </node>
              <node concept="liA8E" id="3Kjqe9aeT0v" role="2OqNvi">
                <ref role="37wK5l" to="ko7k:~VerificadorMPS.materia(java.lang.String,java.lang.String,int)" resolve="materia" />
                <node concept="2OqwBi" id="3Kjqe9aeT0o" role="37wK5m">
                  <node concept="2GrUjf" id="3Kjqe9aeT0m" role="2Oq$k0">
                    <ref role="2Gs0qQ" node="3Kjqe9aeT0j" resolve="m" />
                  </node>
                  <node concept="3TrcHB" id="3Kjqe9aeT0n" role="2OqNvi">
                    <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                  </node>
                </node>
                <node concept="2OqwBi" id="3Kjqe9aeT0r" role="37wK5m">
                  <node concept="2GrUjf" id="3Kjqe9aeT0p" role="2Oq$k0">
                    <ref role="2Gs0qQ" node="3Kjqe9aeT0j" resolve="m" />
                  </node>
                  <node concept="3TrcHB" id="3Kjqe9aeT0q" role="2OqNvi">
                    <ref role="3TsBF5" to="u6h8:3Kjqe9adsgx" resolve="nombre" />
                  </node>
                </node>
                <node concept="2OqwBi" id="3Kjqe9aeT0u" role="37wK5m">
                  <node concept="2GrUjf" id="3Kjqe9aeT0s" role="2Oq$k0">
                    <ref role="2Gs0qQ" node="3Kjqe9aeT0j" resolve="m" />
                  </node>
                  <node concept="3TrcHB" id="3Kjqe9aeT0t" role="2OqNvi">
                    <ref role="3TsBF5" to="u6h8:3Kjqe9adsgy" resolve="creditos" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="2Gpval" id="3Kjqe9aeT0D" role="3cqZAp">
        <node concept="2OqwBi" id="3Kjqe9aeT0B" role="2GsD0m">
          <node concept="1YBJjd" id="3Kjqe9aeT0z" role="2Oq$k0">
            <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
          </node>
          <node concept="3Tsc0h" id="3Kjqe9aeT0A" role="2OqNvi">
            <ref role="3TtcxE" to="u6h8:3Kjqe9adsgC" resolve="materia" />
          </node>
        </node>
        <node concept="2GrKxI" id="3Kjqe9aeT0C" role="2Gsz3X">
          <property role="TrG5h" value="m" />
        </node>
        <node concept="3clFbS" id="3Kjqe9aeT13" role="2LFqv$">
          <node concept="2Gpval" id="3Kjqe9aeT0I" role="3cqZAp">
            <node concept="2OqwBi" id="3Kjqe9aeT0G" role="2GsD0m">
              <node concept="2GrUjf" id="3Kjqe9aeT0E" role="2Oq$k0">
                <ref role="2Gs0qQ" node="3Kjqe9aeT0C" resolve="m" />
              </node>
              <node concept="3Tsc0h" id="3Kjqe9aeT0F" role="2OqNvi">
                <ref role="3TtcxE" to="u6h8:3Kjqe9adsgE" resolve="prerrequisitos" />
              </node>
            </node>
            <node concept="2GrKxI" id="3Kjqe9aeT0H" role="2Gsz3X">
              <property role="TrG5h" value="r" />
            </node>
            <node concept="3clFbS" id="3Kjqe9aeT12" role="2LFqv$">
              <node concept="3clFbJ" id="3Kjqe9aeT11" role="3cqZAp">
                <node concept="2OqwBi" id="3Kjqe9aeT0N" role="3clFbw">
                  <node concept="2OqwBi" id="3Kjqe9aeT0L" role="2Oq$k0">
                    <node concept="2GrUjf" id="3Kjqe9aeT0J" role="2Oq$k0">
                      <ref role="2Gs0qQ" node="3Kjqe9aeT0H" resolve="r" />
                    </node>
                    <node concept="3TrEf2" id="3Kjqe9aeT0K" role="2OqNvi">
                      <ref role="3Tt5mk" to="u6h8:3Kjqe9adsgJ" resolve="materia" />
                    </node>
                  </node>
                  <node concept="3x8VRR" id="3Kjqe9aeT0M" role="2OqNvi" />
                </node>
                <node concept="3clFbS" id="3Kjqe9aeT10" role="3clFbx">
                  <node concept="3clFbF" id="3Kjqe9aeT0Z" role="3cqZAp">
                    <node concept="2OqwBi" id="3Kjqe9aeT0Y" role="3clFbG">
                      <node concept="37vLTw" id="3Kjqe9aeT0O" role="2Oq$k0">
                        <ref role="3cqZAo" node="3Kjqe9aeT02" resolve="v" />
                      </node>
                      <node concept="liA8E" id="3Kjqe9aeT0X" role="2OqNvi">
                        <ref role="37wK5l" to="ko7k:~VerificadorMPS.prerrequisito(java.lang.String,java.lang.String)" resolve="prerrequisito" />
                        <node concept="2OqwBi" id="3Kjqe9aeT0R" role="37wK5m">
                          <node concept="2GrUjf" id="3Kjqe9aeT0P" role="2Oq$k0">
                            <ref role="2Gs0qQ" node="3Kjqe9aeT0C" resolve="m" />
                          </node>
                          <node concept="3TrcHB" id="3Kjqe9aeT0Q" role="2OqNvi">
                            <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="3Kjqe9aeT0W" role="37wK5m">
                          <node concept="2OqwBi" id="3Kjqe9aeT0U" role="2Oq$k0">
                            <node concept="2GrUjf" id="3Kjqe9aeT0S" role="2Oq$k0">
                              <ref role="2Gs0qQ" node="3Kjqe9aeT0H" resolve="r" />
                            </node>
                            <node concept="3TrEf2" id="3Kjqe9aeT0T" role="2OqNvi">
                              <ref role="3Tt5mk" to="u6h8:3Kjqe9adsgJ" resolve="materia" />
                            </node>
                          </node>
                          <node concept="3TrcHB" id="3Kjqe9aeT0V" role="2OqNvi">
                            <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="2Gpval" id="7mZq0005" role="3cqZAp">
        <node concept="2OqwBi" id="7mZq0003" role="2GsD0m">
          <node concept="1YBJjd" id="7mZq0001" role="2Oq$k0">
            <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
          </node>
          <node concept="3Tsc0h" id="7mZq0002" role="2OqNvi">
            <ref role="3TtcxE" to="u6h8:3Kjqe9adsgC" resolve="materia" />
          </node>
        </node>
        <node concept="2GrKxI" id="7mZq0004" role="2Gsz3X">
          <property role="TrG5h" value="m" />
        </node>
        <node concept="3clFbS" id="7mZq000I" role="2LFqv$">
          <node concept="3clFbJ" id="7mZq000i" role="3cqZAp">
            <node concept="2OqwBi" id="7mZq0009" role="3clFbw">
              <node concept="2GrUjf" id="7mZq0006" role="2Oq$k0">
                <ref role="2Gs0qQ" node="7mZq0004" resolve="m" />
              </node>
              <node concept="1mIQ4w" id="7mZq0008" role="2OqNvi">
                <node concept="chp4Y" id="7mZq0007" role="cj9EA">
                  <ref role="cht4Q" to="u6h8:5fbNEuiXv_0" resolve="MateriaElectiva" />
                </node>
              </node>
            </node>
            <node concept="3clFbS" id="7mZq000h" role="3clFbx">
              <node concept="3clFbF" id="7mZq000g" role="3cqZAp">
                <node concept="2OqwBi" id="7mZq000f" role="3clFbG">
                  <node concept="37vLTw" id="7mZq000a" role="2Oq$k0">
                    <ref role="3cqZAo" node="3Kjqe9aeT02" resolve="v" />
                  </node>
                  <node concept="liA8E" id="7mZq000e" role="2OqNvi">
                    <ref role="37wK5l" to="ko7k:~VerificadorMPS.marcarElectiva(java.lang.String)" resolve="marcarElectiva" />
                    <node concept="2OqwBi" id="7mZq000d" role="37wK5m">
                      <node concept="2GrUjf" id="7mZq000b" role="2Oq$k0">
                        <ref role="2Gs0qQ" node="7mZq0004" resolve="m" />
                      </node>
                      <node concept="3TrcHB" id="7mZq000c" role="2OqNvi">
                        <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="2Gpval" id="7mZq000n" role="3cqZAp">
            <node concept="2OqwBi" id="7mZq000l" role="2GsD0m">
              <node concept="2GrUjf" id="7mZq000j" role="2Oq$k0">
                <ref role="2Gs0qQ" node="7mZq0004" resolve="m" />
              </node>
              <node concept="3Tsc0h" id="7mZq000k" role="2OqNvi">
                <ref role="3TtcxE" to="u6h8:5fbNEuiXv_x" resolve="corequisitos" />
              </node>
            </node>
            <node concept="2GrKxI" id="7mZq000m" role="2Gsz3X">
              <property role="TrG5h" value="c" />
            </node>
            <node concept="3clFbS" id="7mZq000H" role="2LFqv$">
              <node concept="3clFbJ" id="7mZq000G" role="3cqZAp">
                <node concept="2OqwBi" id="7mZq000s" role="3clFbw">
                  <node concept="2OqwBi" id="7mZq000q" role="2Oq$k0">
                    <node concept="2GrUjf" id="7mZq000o" role="2Oq$k0">
                      <ref role="2Gs0qQ" node="7mZq000m" resolve="c" />
                    </node>
                    <node concept="3TrEf2" id="7mZq000p" role="2OqNvi">
                      <ref role="3Tt5mk" to="u6h8:5fbNEuiXv_8" resolve="materia" />
                    </node>
                  </node>
                  <node concept="3x8VRR" id="7mZq000r" role="2OqNvi" />
                </node>
                <node concept="3clFbS" id="7mZq000F" role="3clFbx">
                  <node concept="3clFbF" id="7mZq000E" role="3cqZAp">
                    <node concept="2OqwBi" id="7mZq000D" role="3clFbG">
                      <node concept="37vLTw" id="7mZq000t" role="2Oq$k0">
                        <ref role="3cqZAo" node="3Kjqe9aeT02" resolve="v" />
                      </node>
                      <node concept="liA8E" id="7mZq000C" role="2OqNvi">
                        <ref role="37wK5l" to="ko7k:~VerificadorMPS.correquisito(java.lang.String,java.lang.String)" resolve="correquisito" />
                        <node concept="2OqwBi" id="7mZq000w" role="37wK5m">
                          <node concept="2GrUjf" id="7mZq000u" role="2Oq$k0">
                            <ref role="2Gs0qQ" node="7mZq0004" resolve="m" />
                          </node>
                          <node concept="3TrcHB" id="7mZq000v" role="2OqNvi">
                            <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="7mZq000B" role="37wK5m">
                          <node concept="2OqwBi" id="7mZq000z" role="2Oq$k0">
                            <node concept="2GrUjf" id="7mZq000x" role="2Oq$k0">
                              <ref role="2Gs0qQ" node="7mZq000m" resolve="c" />
                            </node>
                            <node concept="3TrEf2" id="7mZq000y" role="2OqNvi">
                              <ref role="3Tt5mk" to="u6h8:5fbNEuiXv_8" resolve="materia" />
                            </node>
                          </node>
                          <node concept="3TrcHB" id="7mZq000A" role="2OqNvi">
                            <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="2Gpval" id="7mZq000N" role="3cqZAp">
        <node concept="2OqwBi" id="7mZq000L" role="2GsD0m">
          <node concept="1YBJjd" id="7mZq000J" role="2Oq$k0">
            <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
          </node>
          <node concept="3Tsc0h" id="7mZq000K" role="2OqNvi">
            <ref role="3TtcxE" to="u6h8:5fbNEuiXv_D" resolve="semestre" />
          </node>
        </node>
        <node concept="2GrKxI" id="7mZq000M" role="2Gsz3X">
          <property role="TrG5h" value="s" />
        </node>
        <node concept="3clFbS" id="7mZq001d" role="2LFqv$">
          <node concept="2Gpval" id="7mZq000S" role="3cqZAp">
            <node concept="2OqwBi" id="7mZq000Q" role="2GsD0m">
              <node concept="2GrUjf" id="7mZq000O" role="2Oq$k0">
                <ref role="2Gs0qQ" node="7mZq000M" resolve="s" />
              </node>
              <node concept="3Tsc0h" id="7mZq000P" role="2OqNvi">
                <ref role="3TtcxE" to="u6h8:5fbNEuiXv_r" resolve="materiasSugeridas" />
              </node>
            </node>
            <node concept="2GrKxI" id="7mZq000R" role="2Gsz3X">
              <property role="TrG5h" value="r" />
            </node>
            <node concept="3clFbS" id="7mZq001c" role="2LFqv$">
              <node concept="3clFbJ" id="7mZq001b" role="3cqZAp">
                <node concept="2OqwBi" id="7mZq000X" role="3clFbw">
                  <node concept="2OqwBi" id="7mZq000V" role="2Oq$k0">
                    <node concept="2GrUjf" id="7mZq000T" role="2Oq$k0">
                      <ref role="2Gs0qQ" node="7mZq000R" resolve="r" />
                    </node>
                    <node concept="3TrEf2" id="7mZq000U" role="2OqNvi">
                      <ref role="3Tt5mk" to="u6h8:5fbNEuiXv_a" resolve="materia" />
                    </node>
                  </node>
                  <node concept="3x8VRR" id="7mZq000W" role="2OqNvi" />
                </node>
                <node concept="3clFbS" id="7mZq001a" role="3clFbx">
                  <node concept="3clFbF" id="7mZq0019" role="3cqZAp">
                    <node concept="2OqwBi" id="7mZq0018" role="3clFbG">
                      <node concept="37vLTw" id="7mZq000Y" role="2Oq$k0">
                        <ref role="3cqZAo" node="3Kjqe9aeT02" resolve="v" />
                      </node>
                      <node concept="liA8E" id="7mZq0017" role="2OqNvi">
                        <ref role="37wK5l" to="ko7k:~VerificadorMPS.sugerir(int,java.lang.String)" resolve="sugerir" />
                        <node concept="2OqwBi" id="7mZq0011" role="37wK5m">
                          <node concept="2GrUjf" id="7mZq000Z" role="2Oq$k0">
                            <ref role="2Gs0qQ" node="7mZq000M" resolve="s" />
                          </node>
                          <node concept="3TrcHB" id="7mZq0010" role="2OqNvi">
                            <ref role="3TsBF5" to="u6h8:5fbNEuiXv_o" resolve="numero" />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="7mZq0016" role="37wK5m">
                          <node concept="2OqwBi" id="7mZq0014" role="2Oq$k0">
                            <node concept="2GrUjf" id="7mZq0012" role="2Oq$k0">
                              <ref role="2Gs0qQ" node="7mZq000R" resolve="r" />
                            </node>
                            <node concept="3TrEf2" id="7mZq0013" role="2OqNvi">
                              <ref role="3Tt5mk" to="u6h8:5fbNEuiXv_a" resolve="materia" />
                            </node>
                          </node>
                          <node concept="3TrcHB" id="7mZq0015" role="2OqNvi">
                            <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="2Gpval" id="3Kjqe9aeT18" role="3cqZAp">
        <node concept="2OqwBi" id="3Kjqe9aeT16" role="2GsD0m">
          <node concept="1YBJjd" id="3Kjqe9aeT14" role="2Oq$k0">
            <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
          </node>
          <node concept="3Tsc0h" id="3Kjqe9aeT15" role="2OqNvi">
            <ref role="3TtcxE" to="u6h8:3Kjqe9adsgC" resolve="materia" />
          </node>
        </node>
        <node concept="2GrKxI" id="3Kjqe9aeT17" role="2Gsz3X">
          <property role="TrG5h" value="m" />
        </node>
        <node concept="3clFbS" id="3Kjqe9aeT1z" role="2LFqv$">
          <node concept="1DcWWT" id="3Kjqe9aeT1h" role="3cqZAp">
            <node concept="2OqwBi" id="3Kjqe9aeT1e" role="1DdaDG">
              <node concept="37vLTw" id="3Kjqe9aeT19" role="2Oq$k0">
                <ref role="3cqZAo" node="3Kjqe9aeT02" resolve="v" />
              </node>
              <node concept="liA8E" id="3Kjqe9aeT1d" role="2OqNvi">
                <ref role="37wK5l" to="ko7k:~VerificadorMPS.errores(java.lang.String)" resolve="errores" />
                <node concept="2OqwBi" id="3Kjqe9aeT1c" role="37wK5m">
                  <node concept="2GrUjf" id="3Kjqe9aeT1a" role="2Oq$k0">
                    <ref role="2Gs0qQ" node="3Kjqe9aeT17" resolve="m" />
                  </node>
                  <node concept="3TrcHB" id="3Kjqe9aeT1b" role="2OqNvi">
                    <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWsn" id="3Kjqe9aeT1g" role="1Duv9x">
              <property role="TrG5h" value="mensaje" />
              <node concept="17QB3L" id="3Kjqe9aeT1f" role="1tU5fm" />
            </node>
            <node concept="3clFbS" id="3Kjqe9aeT1l" role="2LFqv$">
              <node concept="2MkqsV" id="3Kjqe9aeT1k" role="3cqZAp">
                <node concept="37vLTw" id="3Kjqe9aeT1j" role="2MkJ7o">
                  <ref role="3cqZAo" node="3Kjqe9aeT1g" resolve="mensaje" />
                </node>
                <node concept="2GrUjf" id="3Kjqe9aeT1i" role="1urrMF">
                  <ref role="2Gs0qQ" node="3Kjqe9aeT17" resolve="m" />
                </node>
              </node>
            </node>
          </node>
          <node concept="1DcWWT" id="3Kjqe9aeT1u" role="3cqZAp">
            <node concept="2OqwBi" id="3Kjqe9aeT1r" role="1DdaDG">
              <node concept="37vLTw" id="3Kjqe9aeT1m" role="2Oq$k0">
                <ref role="3cqZAo" node="3Kjqe9aeT02" resolve="v" />
              </node>
              <node concept="liA8E" id="3Kjqe9aeT1q" role="2OqNvi">
                <ref role="37wK5l" to="ko7k:~VerificadorMPS.advertencias(java.lang.String)" resolve="advertencias" />
                <node concept="2OqwBi" id="3Kjqe9aeT1p" role="37wK5m">
                  <node concept="2GrUjf" id="3Kjqe9aeT1n" role="2Oq$k0">
                    <ref role="2Gs0qQ" node="3Kjqe9aeT17" resolve="m" />
                  </node>
                  <node concept="3TrcHB" id="3Kjqe9aeT1o" role="2OqNvi">
                    <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWsn" id="3Kjqe9aeT1t" role="1Duv9x">
              <property role="TrG5h" value="aviso" />
              <node concept="17QB3L" id="3Kjqe9aeT1s" role="1tU5fm" />
            </node>
            <node concept="3clFbS" id="3Kjqe9aeT1y" role="2LFqv$">
              <node concept="a7r0C" id="3Kjqe9aeT1x" role="3cqZAp">
                <node concept="37vLTw" id="3Kjqe9aeT1w" role="a7wSD">
                  <ref role="3cqZAo" node="3Kjqe9aeT1t" resolve="aviso" />
                </node>
                <node concept="2GrUjf" id="3Kjqe9aeT1v" role="1urrMF">
                  <ref role="2Gs0qQ" node="3Kjqe9aeT17" resolve="m" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="1DcWWT" id="3Kjqe9aeT1F" role="3cqZAp">
        <node concept="2OqwBi" id="3Kjqe9aeT1C" role="1DdaDG">
          <node concept="37vLTw" id="3Kjqe9aeT1A" role="2Oq$k0">
            <ref role="3cqZAo" node="3Kjqe9aeT02" resolve="v" />
          </node>
          <node concept="liA8E" id="3Kjqe9aeT1B" role="2OqNvi">
            <ref role="37wK5l" to="ko7k:~VerificadorMPS.erroresDelPlan()" resolve="erroresDelPlan" />
          </node>
        </node>
        <node concept="3cpWsn" id="3Kjqe9aeT1E" role="1Duv9x">
          <property role="TrG5h" value="mensaje" />
          <node concept="17QB3L" id="3Kjqe9aeT1D" role="1tU5fm" />
        </node>
        <node concept="3clFbS" id="3Kjqe9aeT1J" role="2LFqv$">
          <node concept="2MkqsV" id="3Kjqe9aeT1I" role="3cqZAp">
            <node concept="37vLTw" id="3Kjqe9aeT1H" role="2MkJ7o">
              <ref role="3cqZAo" node="3Kjqe9aeT1E" resolve="mensaje" />
            </node>
            <node concept="1YBJjd" id="3Kjqe9aeT1G" role="1urrMF">
              <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
            </node>
          </node>
        </node>
      </node>
      <node concept="2Gpval" id="7mZq001i" role="3cqZAp">
        <node concept="2OqwBi" id="7mZq001g" role="2GsD0m">
          <node concept="1YBJjd" id="7mZq001e" role="2Oq$k0">
            <ref role="1YBMHb" node="3Kjqe9aeT01" resolve="plan" />
          </node>
          <node concept="3Tsc0h" id="7mZq001f" role="2OqNvi">
            <ref role="3TtcxE" to="u6h8:5fbNEuiXv_D" resolve="semestre" />
          </node>
        </node>
        <node concept="2GrKxI" id="7mZq001h" role="2Gsz3X">
          <property role="TrG5h" value="s" />
        </node>
        <node concept="3clFbS" id="7mZq001w" role="2LFqv$">
          <node concept="1DcWWT" id="7mZq001r" role="3cqZAp">
            <node concept="2OqwBi" id="7mZq001o" role="1DdaDG">
              <node concept="37vLTw" id="7mZq001j" role="2Oq$k0">
                <ref role="3cqZAo" node="3Kjqe9aeT02" resolve="v" />
              </node>
              <node concept="liA8E" id="7mZq001n" role="2OqNvi">
                <ref role="37wK5l" to="ko7k:~VerificadorMPS.erroresSemestre(int)" resolve="erroresSemestre" />
                <node concept="2OqwBi" id="7mZq001m" role="37wK5m">
                  <node concept="2GrUjf" id="7mZq001k" role="2Oq$k0">
                    <ref role="2Gs0qQ" node="7mZq001h" resolve="s" />
                  </node>
                  <node concept="3TrcHB" id="7mZq001l" role="2OqNvi">
                    <ref role="3TsBF5" to="u6h8:5fbNEuiXv_o" resolve="numero" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWsn" id="7mZq001q" role="1Duv9x">
              <property role="TrG5h" value="mensaje" />
              <node concept="17QB3L" id="7mZq001p" role="1tU5fm" />
            </node>
            <node concept="3clFbS" id="7mZq001v" role="2LFqv$">
              <node concept="2MkqsV" id="7mZq001u" role="3cqZAp">
                <node concept="37vLTw" id="7mZq001s" role="2MkJ7o">
                  <ref role="3cqZAo" node="7mZq001q" resolve="mensaje" />
                </node>
                <node concept="2GrUjf" id="7mZq001t" role="1urrMF">
                  <ref role="2Gs0qQ" node="7mZq001h" resolve="s" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1YaCAy" id="3Kjqe9aeT01" role="1YuTPh">
      <property role="TrG5h" value="plan" />
      <ref role="1YaFvo" to="u6h8:3Kjqe9adsfm" resolve="PlanEstudios" />
    </node>
  </node>
  <node concept="18kY7G" id="5oaOMqBr001">
    <property role="TrG5h" value="check_PlanEstudios_parametros" />
    <node concept="3clFbS" id="5oaOMqBr00D" role="18ibNy">
      <node concept="3clFbJ" id="5oaOMqBr00j" role="3cqZAp">
        <node concept="22lmx$" id="5oaOMqBr00f" role="3clFbw">
          <node concept="3clFbC" id="5oaOMqBr007" role="3uHU7B">
            <node concept="2OqwBi" id="5oaOMqBr005" role="3uHU7B">
              <node concept="1YBJjd" id="5oaOMqBr003" role="2Oq$k0">
                <ref role="1YBMHb" node="5oaOMqBr002" resolve="plan" />
              </node>
              <node concept="3TrcHB" id="5oaOMqBr004" role="2OqNvi">
                <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
              </node>
            </node>
            <node concept="10Nm6u" id="5oaOMqBr006" role="3uHU7w" />
          </node>
          <node concept="2OqwBi" id="5oaOMqBr00e" role="3uHU7w">
            <node concept="2OqwBi" id="5oaOMqBr00c" role="2Oq$k0">
              <node concept="2OqwBi" id="5oaOMqBr00a" role="2Oq$k0">
                <node concept="1YBJjd" id="5oaOMqBr008" role="2Oq$k0">
                  <ref role="1YBMHb" node="5oaOMqBr002" resolve="plan" />
                </node>
                <node concept="3TrcHB" id="5oaOMqBr009" role="2OqNvi">
                  <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                </node>
              </node>
              <node concept="liA8E" id="5oaOMqBr00b" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
              </node>
            </node>
            <node concept="liA8E" id="5oaOMqBr00d" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr00k" role="3clFbx">
          <node concept="2MkqsV" id="5oaOMqBr00h" role="3cqZAp">
            <node concept="Xl_RD" id="5oaOMqBr00i" role="2MkJ7o">
              <property role="Xl_RC" value="[SEM01] El nombre del plan es obligatorio." />
            </node>
            <node concept="1YBJjd" id="5oaOMqBr00g" role="1urrMF">
              <ref role="1YBMHb" node="5oaOMqBr002" resolve="plan" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="5oaOMqBr00t" role="3cqZAp">
        <node concept="2dkUwp" id="5oaOMqBr00p" role="3clFbw">
          <node concept="2OqwBi" id="5oaOMqBr00n" role="3uHU7B">
            <node concept="1YBJjd" id="5oaOMqBr00l" role="2Oq$k0">
              <ref role="1YBMHb" node="5oaOMqBr002" resolve="plan" />
            </node>
            <node concept="3TrcHB" id="5oaOMqBr00m" role="2OqNvi">
              <ref role="3TsBF5" to="u6h8:3Kjqe9adsgm" resolve="maxCreditosSemestre" />
            </node>
          </node>
          <node concept="3cmrfG" id="5oaOMqBr00o" role="3uHU7w">
            <property role="3cmrfH" value="0" />
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr00u" role="3clFbx">
          <node concept="2MkqsV" id="5oaOMqBr00r" role="3cqZAp">
            <node concept="Xl_RD" id="5oaOMqBr00s" role="2MkJ7o">
              <property role="Xl_RC" value="[SEM02] El tope de creditos por semestre debe ser mayor que cero." />
            </node>
            <node concept="1YBJjd" id="5oaOMqBr00q" role="1urrMF">
              <ref role="1YBMHb" node="5oaOMqBr002" resolve="plan" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="5oaOMqBr00B" role="3cqZAp">
        <node concept="2dkUwp" id="5oaOMqBr00z" role="3clFbw">
          <node concept="2OqwBi" id="5oaOMqBr00x" role="3uHU7B">
            <node concept="1YBJjd" id="5oaOMqBr00v" role="2Oq$k0">
              <ref role="1YBMHb" node="5oaOMqBr002" resolve="plan" />
            </node>
            <node concept="3TrcHB" id="5oaOMqBr00w" role="2OqNvi">
              <ref role="3TsBF5" to="u6h8:3Kjqe9adsgr" resolve="creditosGrado" />
            </node>
          </node>
          <node concept="3cmrfG" id="5oaOMqBr00y" role="3uHU7w">
            <property role="3cmrfH" value="0" />
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr00C" role="3clFbx">
          <node concept="2MkqsV" id="5oaOMqBr00_" role="3cqZAp">
            <node concept="Xl_RD" id="5oaOMqBr00A" role="2MkJ7o">
              <property role="Xl_RC" value="[SEM03] Los creditos de grado deben ser mayores que cero." />
            </node>
            <node concept="1YBJjd" id="5oaOMqBr00$" role="1urrMF">
              <ref role="1YBMHb" node="5oaOMqBr002" resolve="plan" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1YaCAy" id="5oaOMqBr002" role="1YuTPh">
      <property role="TrG5h" value="plan" />
      <ref role="1YaFvo" to="u6h8:3Kjqe9adsfm" resolve="PlanEstudios" />
    </node>
  </node>
  <node concept="18kY7G" id="5oaOMqBr00E">
    <property role="TrG5h" value="check_Materia_datos" />
    <node concept="3clFbS" id="5oaOMqBr02H" role="18ibNy">
      <node concept="3clFbJ" id="5oaOMqBr01s" role="3cqZAp">
        <node concept="22lmx$" id="5oaOMqBr01o" role="3clFbw">
          <node concept="3clFbC" id="5oaOMqBr01g" role="3uHU7B">
            <node concept="2OqwBi" id="5oaOMqBr01e" role="3uHU7B">
              <node concept="1YBJjd" id="5oaOMqBr01c" role="2Oq$k0">
                <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
              </node>
              <node concept="3TrcHB" id="5oaOMqBr01d" role="2OqNvi">
                <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
              </node>
            </node>
            <node concept="10Nm6u" id="5oaOMqBr01f" role="3uHU7w" />
          </node>
          <node concept="2OqwBi" id="5oaOMqBr01n" role="3uHU7w">
            <node concept="2OqwBi" id="5oaOMqBr01l" role="2Oq$k0">
              <node concept="2OqwBi" id="5oaOMqBr01j" role="2Oq$k0">
                <node concept="1YBJjd" id="5oaOMqBr01h" role="2Oq$k0">
                  <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                </node>
                <node concept="3TrcHB" id="5oaOMqBr01i" role="2OqNvi">
                  <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                </node>
              </node>
              <node concept="liA8E" id="5oaOMqBr01k" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
              </node>
            </node>
            <node concept="liA8E" id="5oaOMqBr01m" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr01t" role="3clFbx">
          <node concept="2MkqsV" id="5oaOMqBr01q" role="3cqZAp">
            <node concept="Xl_RD" id="5oaOMqBr01r" role="2MkJ7o">
              <property role="Xl_RC" value="[SEM04] El codigo de la materia es obligatorio." />
            </node>
            <node concept="1YBJjd" id="5oaOMqBr01p" role="1urrMF">
              <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="5oaOMqBr01V" role="3cqZAp">
        <node concept="1Wc70l" id="5oaOMqBr01R" role="3clFbw">
          <node concept="3fqX7Q" id="5oaOMqBr01F" role="3uHU7B">
            <node concept="1eOMI4" id="5tI69W4XSqx" role="3fr31v">
              <node concept="22lmx$" id="5oaOMqBr01E" role="1eOMHV">
                <node concept="3clFbC" id="5oaOMqBr01y" role="3uHU7B">
                  <node concept="2OqwBi" id="5oaOMqBr01w" role="3uHU7B">
                    <node concept="1YBJjd" id="5oaOMqBr01u" role="2Oq$k0">
                      <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                    </node>
                    <node concept="3TrcHB" id="5oaOMqBr01v" role="2OqNvi">
                      <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                    </node>
                  </node>
                  <node concept="10Nm6u" id="5oaOMqBr01x" role="3uHU7w" />
                </node>
                <node concept="2OqwBi" id="5oaOMqBr01D" role="3uHU7w">
                  <node concept="2OqwBi" id="5oaOMqBr01B" role="2Oq$k0">
                    <node concept="2OqwBi" id="5oaOMqBr01_" role="2Oq$k0">
                      <node concept="1YBJjd" id="5oaOMqBr01z" role="2Oq$k0">
                        <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                      </node>
                      <node concept="3TrcHB" id="5oaOMqBr01$" role="2OqNvi">
                        <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                      </node>
                    </node>
                    <node concept="liA8E" id="5oaOMqBr01A" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
                    </node>
                  </node>
                  <node concept="liA8E" id="5oaOMqBr01C" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3fqX7Q" id="5oaOMqBr01Q" role="3uHU7w">
            <node concept="2OqwBi" id="5oaOMqBr01P" role="3fr31v">
              <node concept="2OqwBi" id="5oaOMqBr01I" role="2Oq$k0">
                <node concept="1YBJjd" id="5oaOMqBr01G" role="2Oq$k0">
                  <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                </node>
                <node concept="3TrcHB" id="5oaOMqBr01H" role="2OqNvi">
                  <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                </node>
              </node>
              <node concept="liA8E" id="5oaOMqBr01O" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                <node concept="2OqwBi" id="5oaOMqBr01N" role="37wK5m">
                  <node concept="2OqwBi" id="5oaOMqBr01L" role="2Oq$k0">
                    <node concept="1YBJjd" id="5oaOMqBr01J" role="2Oq$k0">
                      <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                    </node>
                    <node concept="3TrcHB" id="5oaOMqBr01K" role="2OqNvi">
                      <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                    </node>
                  </node>
                  <node concept="liA8E" id="5oaOMqBr01M" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr01W" role="3clFbx">
          <node concept="2MkqsV" id="5oaOMqBr01T" role="3cqZAp">
            <node concept="Xl_RD" id="5oaOMqBr01U" role="2MkJ7o">
              <property role="Xl_RC" value="[SEM05] El codigo de la materia no debe tener espacios al inicio o al final." />
            </node>
            <node concept="1YBJjd" id="5oaOMqBr01S" role="1urrMF">
              <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="5oaOMqBr02d" role="3cqZAp">
        <node concept="22lmx$" id="5oaOMqBr029" role="3clFbw">
          <node concept="3clFbC" id="5oaOMqBr021" role="3uHU7B">
            <node concept="2OqwBi" id="5oaOMqBr01Z" role="3uHU7B">
              <node concept="1YBJjd" id="5oaOMqBr01X" role="2Oq$k0">
                <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
              </node>
              <node concept="3TrcHB" id="5oaOMqBr01Y" role="2OqNvi">
                <ref role="3TsBF5" to="u6h8:3Kjqe9adsgx" resolve="nombre" />
              </node>
            </node>
            <node concept="10Nm6u" id="5oaOMqBr020" role="3uHU7w" />
          </node>
          <node concept="2OqwBi" id="5oaOMqBr028" role="3uHU7w">
            <node concept="2OqwBi" id="5oaOMqBr026" role="2Oq$k0">
              <node concept="2OqwBi" id="5oaOMqBr024" role="2Oq$k0">
                <node concept="1YBJjd" id="5oaOMqBr022" role="2Oq$k0">
                  <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                </node>
                <node concept="3TrcHB" id="5oaOMqBr023" role="2OqNvi">
                  <ref role="3TsBF5" to="u6h8:3Kjqe9adsgx" resolve="nombre" />
                </node>
              </node>
              <node concept="liA8E" id="5oaOMqBr025" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
              </node>
            </node>
            <node concept="liA8E" id="5oaOMqBr027" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr02e" role="3clFbx">
          <node concept="2MkqsV" id="5oaOMqBr02b" role="3cqZAp">
            <node concept="Xl_RD" id="5oaOMqBr02c" role="2MkJ7o">
              <property role="Xl_RC" value="[SEM06] El nombre de la materia es obligatorio." />
            </node>
            <node concept="1YBJjd" id="5oaOMqBr02a" role="1urrMF">
              <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="5oaOMqBr02n" role="3cqZAp">
        <node concept="2dkUwp" id="5oaOMqBr02j" role="3clFbw">
          <node concept="2OqwBi" id="5oaOMqBr02h" role="3uHU7B">
            <node concept="1YBJjd" id="5oaOMqBr02f" role="2Oq$k0">
              <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
            </node>
            <node concept="3TrcHB" id="5oaOMqBr02g" role="2OqNvi">
              <ref role="3TsBF5" to="u6h8:3Kjqe9adsgy" resolve="creditos" />
            </node>
          </node>
          <node concept="3cmrfG" id="5oaOMqBr02i" role="3uHU7w">
            <property role="3cmrfH" value="0" />
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr02o" role="3clFbx">
          <node concept="2MkqsV" id="5oaOMqBr02l" role="3cqZAp">
            <node concept="Xl_RD" id="5oaOMqBr02m" role="2MkJ7o">
              <property role="Xl_RC" value="[SEM07] Los creditos de la materia deben ser mayores que cero." />
            </node>
            <node concept="1YBJjd" id="5oaOMqBr02k" role="1urrMF">
              <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3cpWs8" id="5oaOMqBr00L" role="3cqZAp">
        <node concept="3cpWsn" id="5oaOMqBr00M" role="3cpWs9">
          <property role="TrG5h" value="plan" />
          <node concept="3Tqbb2" id="5oaOMqBr00N" role="1tU5fm">
            <ref role="ehGHo" to="u6h8:3Kjqe9adsfm" resolve="PlanEstudios" />
          </node>
          <node concept="2OqwBi" id="5oaOMqBr00K" role="33vP2m">
            <node concept="1YBJjd" id="5oaOMqBr00G" role="2Oq$k0">
              <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
            </node>
            <node concept="2Xjw5R" id="5oaOMqBr00H" role="2OqNvi">
              <node concept="1xMEDy" id="5oaOMqBr00I" role="1xVPHs">
                <node concept="chp4Y" id="5oaOMqBr00J" role="ri$Ld">
                  <ref role="cht4Q" to="u6h8:3Kjqe9adsfm" resolve="PlanEstudios" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="5oaOMqBr02F" role="3cqZAp">
        <node concept="1Wc70l" id="5oaOMqBr02E" role="3clFbw">
          <node concept="3y3z36" id="5oaOMqBr02r" role="3uHU7B">
            <node concept="37vLTw" id="5oaOMqBr02p" role="3uHU7B">
              <ref role="3cqZAo" node="5oaOMqBr00M" resolve="plan" />
            </node>
            <node concept="10Nm6u" id="5oaOMqBr02q" role="3uHU7w" />
          </node>
          <node concept="3fqX7Q" id="5oaOMqBr02D" role="3uHU7w">
            <node concept="1eOMI4" id="5tI69W4XSqy" role="3fr31v">
              <node concept="22lmx$" id="5oaOMqBr02C" role="1eOMHV">
                <node concept="3clFbC" id="5oaOMqBr02w" role="3uHU7B">
                  <node concept="2OqwBi" id="5oaOMqBr02u" role="3uHU7B">
                    <node concept="1YBJjd" id="5oaOMqBr02s" role="2Oq$k0">
                      <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                    </node>
                    <node concept="3TrcHB" id="5oaOMqBr02t" role="2OqNvi">
                      <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                    </node>
                  </node>
                  <node concept="10Nm6u" id="5oaOMqBr02v" role="3uHU7w" />
                </node>
                <node concept="2OqwBi" id="5oaOMqBr02B" role="3uHU7w">
                  <node concept="2OqwBi" id="5oaOMqBr02_" role="2Oq$k0">
                    <node concept="2OqwBi" id="5oaOMqBr02z" role="2Oq$k0">
                      <node concept="1YBJjd" id="5oaOMqBr02x" role="2Oq$k0">
                        <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                      </node>
                      <node concept="3TrcHB" id="5oaOMqBr02y" role="2OqNvi">
                        <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                      </node>
                    </node>
                    <node concept="liA8E" id="5oaOMqBr02$" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
                    </node>
                  </node>
                  <node concept="liA8E" id="5oaOMqBr02A" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr02G" role="3clFbx">
          <node concept="2Gpval" id="5oaOMqBr00R" role="3cqZAp">
            <node concept="2GrKxI" id="5oaOMqBr00S" role="2Gsz3X">
              <property role="TrG5h" value="otra" />
            </node>
            <node concept="2OqwBi" id="5oaOMqBr00Q" role="2GsD0m">
              <node concept="37vLTw" id="5oaOMqBr00O" role="2Oq$k0">
                <ref role="3cqZAo" node="5oaOMqBr00M" resolve="plan" />
              </node>
              <node concept="3Tsc0h" id="5oaOMqBr00P" role="2OqNvi">
                <ref role="3TtcxE" to="u6h8:3Kjqe9adsgC" resolve="materia" />
              </node>
            </node>
            <node concept="3clFbS" id="5oaOMqBr01b" role="2LFqv$">
              <node concept="3clFbJ" id="5oaOMqBr019" role="3cqZAp">
                <node concept="1Wc70l" id="5oaOMqBr014" role="3clFbw">
                  <node concept="3y3z36" id="5oaOMqBr00V" role="3uHU7B">
                    <node concept="2GrUjf" id="5oaOMqBr00T" role="3uHU7B">
                      <ref role="2Gs0qQ" node="5oaOMqBr00S" resolve="otra" />
                    </node>
                    <node concept="1YBJjd" id="5oaOMqBr00U" role="3uHU7w">
                      <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                    </node>
                  </node>
                  <node concept="2OqwBi" id="5oaOMqBr013" role="3uHU7w">
                    <node concept="2OqwBi" id="5oaOMqBr00Y" role="2Oq$k0">
                      <node concept="1YBJjd" id="5oaOMqBr00W" role="2Oq$k0">
                        <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                      </node>
                      <node concept="3TrcHB" id="5oaOMqBr00X" role="2OqNvi">
                        <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                      </node>
                    </node>
                    <node concept="liA8E" id="5oaOMqBr012" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                      <node concept="2OqwBi" id="5oaOMqBr011" role="37wK5m">
                        <node concept="2GrUjf" id="5oaOMqBr00Z" role="2Oq$k0">
                          <ref role="2Gs0qQ" node="5oaOMqBr00S" resolve="otra" />
                        </node>
                        <node concept="3TrcHB" id="5oaOMqBr010" role="2OqNvi">
                          <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbS" id="5oaOMqBr01a" role="3clFbx">
                  <node concept="2MkqsV" id="5oaOMqBr016" role="3cqZAp">
                    <node concept="Xl_RD" id="5oaOMqBr017" role="2MkJ7o">
                      <property role="Xl_RC" value="[SEM08] El codigo de la materia debe ser unico dentro del plan." />
                    </node>
                    <node concept="1YBJjd" id="5oaOMqBr015" role="1urrMF">
                      <ref role="1YBMHb" node="5oaOMqBr00F" resolve="materia" />
                    </node>
                  </node>
                  <node concept="3cpWs6" id="5oaOMqBr018" role="3cqZAp" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1YaCAy" id="5oaOMqBr00F" role="1YuTPh">
      <property role="TrG5h" value="materia" />
      <ref role="1YaFvo" to="u6h8:3Kjqe9adsgd" resolve="Materia" />
    </node>
  </node>
  <node concept="18kY7G" id="5oaOMqBr02I">
    <property role="TrG5h" value="check_RefPrerrequisito_validez" />
    <node concept="3clFbS" id="5oaOMqBr03T" role="18ibNy">
      <node concept="3cpWs8" id="5oaOMqBr02N" role="3cqZAp">
        <node concept="3cpWsn" id="5oaOMqBr02O" role="3cpWs9">
          <property role="TrG5h" value="destino" />
          <node concept="3Tqbb2" id="5oaOMqBr02P" role="1tU5fm">
            <ref role="ehGHo" to="u6h8:3Kjqe9adsgd" resolve="Materia" />
          </node>
          <node concept="2OqwBi" id="5oaOMqBr02M" role="33vP2m">
            <node concept="1YBJjd" id="5oaOMqBr02K" role="2Oq$k0">
              <ref role="1YBMHb" node="5oaOMqBr02J" resolve="referencia" />
            </node>
            <node concept="3TrEf2" id="5oaOMqBr02L" role="2OqNvi">
              <ref role="3Tt5mk" to="u6h8:3Kjqe9adsgJ" resolve="materia" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="5oaOMqBr03y" role="3cqZAp">
        <node concept="3clFbC" id="5oaOMqBr03t" role="3clFbw">
          <node concept="37vLTw" id="5oaOMqBr03r" role="3uHU7B">
            <ref role="3cqZAo" node="5oaOMqBr02O" resolve="destino" />
          </node>
          <node concept="10Nm6u" id="5oaOMqBr03s" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="5oaOMqBr03z" role="3clFbx">
          <node concept="2MkqsV" id="5oaOMqBr03v" role="3cqZAp">
            <node concept="Xl_RD" id="5oaOMqBr03w" role="2MkJ7o">
              <property role="Xl_RC" value="[SEM09] Debe seleccionar una materia como prerrequisito." />
            </node>
            <node concept="1YBJjd" id="5oaOMqBr03u" role="1urrMF">
              <ref role="1YBMHb" node="5oaOMqBr02J" resolve="referencia" />
            </node>
          </node>
          <node concept="3cpWs6" id="5oaOMqBr03x" role="3cqZAp" />
        </node>
      </node>
      <node concept="3cpWs8" id="5oaOMqBr02V" role="3cqZAp">
        <node concept="3cpWsn" id="5oaOMqBr02W" role="3cpWs9">
          <property role="TrG5h" value="plan" />
          <node concept="3Tqbb2" id="5oaOMqBr02X" role="1tU5fm">
            <ref role="ehGHo" to="u6h8:3Kjqe9adsfm" resolve="PlanEstudios" />
          </node>
          <node concept="2OqwBi" id="5oaOMqBr02U" role="33vP2m">
            <node concept="1YBJjd" id="5oaOMqBr02Q" role="2Oq$k0">
              <ref role="1YBMHb" node="5oaOMqBr02J" resolve="referencia" />
            </node>
            <node concept="2Xjw5R" id="5oaOMqBr02R" role="2OqNvi">
              <node concept="1xMEDy" id="5oaOMqBr02S" role="1xVPHs">
                <node concept="chp4Y" id="5oaOMqBr02T" role="ri$Ld">
                  <ref role="cht4Q" to="u6h8:3Kjqe9adsfm" resolve="PlanEstudios" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="5oaOMqBr03M" role="3cqZAp">
        <node concept="22lmx$" id="5oaOMqBr03I" role="3clFbw">
          <node concept="3clFbC" id="5oaOMqBr03A" role="3uHU7B">
            <node concept="37vLTw" id="5oaOMqBr03$" role="3uHU7B">
              <ref role="3cqZAo" node="5oaOMqBr02W" resolve="plan" />
            </node>
            <node concept="10Nm6u" id="5oaOMqBr03_" role="3uHU7w" />
          </node>
          <node concept="3y3z36" id="5oaOMqBr03H" role="3uHU7w">
            <node concept="2OqwBi" id="5oaOMqBr03F" role="3uHU7B">
              <node concept="37vLTw" id="5oaOMqBr03B" role="2Oq$k0">
                <ref role="3cqZAo" node="5oaOMqBr02O" resolve="destino" />
              </node>
              <node concept="2Xjw5R" id="5oaOMqBr03C" role="2OqNvi">
                <node concept="1xMEDy" id="5oaOMqBr03D" role="1xVPHs">
                  <node concept="chp4Y" id="5oaOMqBr03E" role="ri$Ld">
                    <ref role="cht4Q" to="u6h8:3Kjqe9adsfm" resolve="PlanEstudios" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="37vLTw" id="5oaOMqBr03G" role="3uHU7w">
              <ref role="3cqZAo" node="5oaOMqBr02W" resolve="plan" />
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="5oaOMqBr03N" role="3clFbx">
          <node concept="2MkqsV" id="5oaOMqBr03K" role="3cqZAp">
            <node concept="Xl_RD" id="5oaOMqBr03L" role="2MkJ7o">
              <property role="Xl_RC" value="[SEM10] El prerrequisito debe pertenecer al mismo plan de estudios." />
            </node>
            <node concept="1YBJjd" id="5oaOMqBr03J" role="1urrMF">
              <ref role="1YBMHb" node="5oaOMqBr02J" resolve="referencia" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3cpWs8" id="5oaOMqBr033" role="3cqZAp">
        <node concept="3cpWsn" id="5oaOMqBr034" role="3cpWs9">
          <property role="TrG5h" value="materia" />
          <node concept="3Tqbb2" id="5oaOMqBr035" role="1tU5fm">
            <ref role="ehGHo" to="u6h8:3Kjqe9adsgd" resolve="Materia" />
          </node>
          <node concept="2OqwBi" id="5oaOMqBr032" role="33vP2m">
            <node concept="1YBJjd" id="5oaOMqBr02Y" role="2Oq$k0">
              <ref role="1YBMHb" node="5oaOMqBr02J" resolve="referencia" />
            </node>
            <node concept="2Xjw5R" id="5oaOMqBr02Z" role="2OqNvi">
              <node concept="1xMEDy" id="5oaOMqBr030" role="1xVPHs">
                <node concept="chp4Y" id="5oaOMqBr031" role="ri$Ld">
                  <ref role="cht4Q" to="u6h8:3Kjqe9adsgd" resolve="Materia" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="5oaOMqBr03R" role="3cqZAp">
        <node concept="3y3z36" id="5oaOMqBr03Q" role="3clFbw">
          <node concept="37vLTw" id="5oaOMqBr03O" role="3uHU7B">
            <ref role="3cqZAo" node="5oaOMqBr034" resolve="materia" />
          </node>
          <node concept="10Nm6u" id="5oaOMqBr03P" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="5oaOMqBr03S" role="3clFbx">
          <node concept="2Gpval" id="5oaOMqBr039" role="3cqZAp">
            <node concept="2GrKxI" id="5oaOMqBr03a" role="2Gsz3X">
              <property role="TrG5h" value="otraReferencia" />
            </node>
            <node concept="2OqwBi" id="5oaOMqBr038" role="2GsD0m">
              <node concept="37vLTw" id="5oaOMqBr036" role="2Oq$k0">
                <ref role="3cqZAo" node="5oaOMqBr034" resolve="materia" />
              </node>
              <node concept="3Tsc0h" id="5oaOMqBr037" role="2OqNvi">
                <ref role="3TtcxE" to="u6h8:3Kjqe9adsgE" resolve="prerrequisitos" />
              </node>
            </node>
            <node concept="3clFbS" id="5oaOMqBr03q" role="2LFqv$">
              <node concept="3clFbJ" id="5oaOMqBr03o" role="3cqZAp">
                <node concept="1Wc70l" id="5oaOMqBr03j" role="3clFbw">
                  <node concept="3y3z36" id="5oaOMqBr03d" role="3uHU7B">
                    <node concept="2GrUjf" id="5oaOMqBr03b" role="3uHU7B">
                      <ref role="2Gs0qQ" node="5oaOMqBr03a" resolve="otraReferencia" />
                    </node>
                    <node concept="1YBJjd" id="5oaOMqBr03c" role="3uHU7w">
                      <ref role="1YBMHb" node="5oaOMqBr02J" resolve="referencia" />
                    </node>
                  </node>
                  <node concept="3clFbC" id="5oaOMqBr03i" role="3uHU7w">
                    <node concept="2OqwBi" id="5oaOMqBr03g" role="3uHU7B">
                      <node concept="2GrUjf" id="5oaOMqBr03e" role="2Oq$k0">
                        <ref role="2Gs0qQ" node="5oaOMqBr03a" resolve="otraReferencia" />
                      </node>
                      <node concept="3TrEf2" id="5oaOMqBr03f" role="2OqNvi">
                        <ref role="3Tt5mk" to="u6h8:3Kjqe9adsgJ" resolve="materia" />
                      </node>
                    </node>
                    <node concept="37vLTw" id="5oaOMqBr03h" role="3uHU7w">
                      <ref role="3cqZAo" node="5oaOMqBr02O" resolve="destino" />
                    </node>
                  </node>
                </node>
                <node concept="3clFbS" id="5oaOMqBr03p" role="3clFbx">
                  <node concept="2MkqsV" id="5oaOMqBr03l" role="3cqZAp">
                    <node concept="Xl_RD" id="5oaOMqBr03m" role="2MkJ7o">
                      <property role="Xl_RC" value="[SEM11] El prerrequisito no debe repetirse en la misma materia." />
                    </node>
                    <node concept="1YBJjd" id="5oaOMqBr03k" role="1urrMF">
                      <ref role="1YBMHb" node="5oaOMqBr02J" resolve="referencia" />
                    </node>
                  </node>
                  <node concept="3cpWs6" id="5oaOMqBr03n" role="3cqZAp" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1YaCAy" id="5oaOMqBr02J" role="1YuTPh">
      <property role="TrG5h" value="referencia" />
      <ref role="1YaFvo" to="u6h8:3Kjqe9adsge" resolve="RefPrerrequisito" />
    </node>
  </node>
</model>
