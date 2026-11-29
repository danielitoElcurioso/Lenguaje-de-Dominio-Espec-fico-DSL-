package razonador;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

/**
 * Pruebas del razonador sin dependencias externas (no requiere JUnit).
 * Ejecutar: ver README.md. Termina con código 1 si alguna prueba falla.
 * En el Hito 3 estos mismos casos se convierten en pruebas jetbrains.mps.lang.test.
 */
public class RazonadorTest {

    private static int ok = 0;
    private static final List<String> fallos = new ArrayList<String>();

    public static void main(String[] args) {
        planValidoEsConsistente();
        planValidoOrdenTopologicoRespetaPrerrequisitos();
        planValidoSemestresMinimos();
        planValidoRutaCritica();
        planValidoCierreTransitivo();
        detectaPrerrequisitoRedundante();
        simulacionRespetaTopeYPrerrequisitos();
        detectaCicloYMateriaInalcanzable();
        detectaAutoPrerrequisito();
        detectaPrerrequisitoInexistente();
        detectaTopeExcedidoYCreditosInsuficientes();
        simulacionSeDetieneConCiclo();
        reporteJsonContieneDeducciones();
        verificadorMPSReportaPorMateria();
        topeInvalidoNoDuplicaError();
        consistenteConsideraTodosLosErrores();
        obligatoriaNoPuedeDependerDeElectiva();
        correquisitosValidos();
        planSugeridoRespetaPrerrequisitosYTope();
        puenteSeparaErroresDePlanYMateria();
        jsonEscapaYTraeNuevosCampos();

        System.out.println();
        System.out.println(ok + " pruebas OK, " + fallos.size() + " fallidas");
        for (String f : fallos) {
            System.out.println("  FALLO: " + f);
        }
        if (!fallos.isEmpty()) {
            System.exit(1);
        }
    }

    // ------------------------------------------------------------------ plan válido

    static void planValidoEsConsistente() {
        Razonador r = new Razonador(Ejemplos.sistemasValido());
        check("plan valido es consistente", r.esConsistente());
        check("plan valido sin errores", contar(r.verificar(), Razonador.ERROR) == 0);
        check("plan valido sin bloqueadas", r.materiasBloqueadas().isEmpty());
    }

    static void planValidoOrdenTopologicoRespetaPrerrequisitos() {
        PlanEstudios p = Ejemplos.sistemasValido();
        List<String> orden = new Razonador(p).ordenTopologico();
        check("orden incluye todas las materias", orden.size() == p.materias.size());
        boolean respeta = true;
        for (Materia m : p.materias.values()) {
            for (String pre : m.prerrequisitos) {
                if (orden.indexOf(pre) > orden.indexOf(m.codigo)) {
                    respeta = false;
                }
            }
        }
        check("cada prerrequisito va antes que su materia", respeta);
    }

    static void planValidoSemestresMinimos() {
        Razonador r = new Razonador(Ejemplos.sistemasValido());
        Map<String, Integer> n = r.niveles();
        check("nivel MAT1 = 1", n.get("MAT1") == 1);
        check("nivel EDD = 3", n.get("EDD") == 3);
        check("nivel TC = 4", n.get("TC") == 4);
        check("semestres minimos = 4", r.semestresMinimos() == 4);
    }

    static void planValidoRutaCritica() {
        List<String> ruta = new Razonador(Ejemplos.sistemasValido()).rutaCritica();
        check("ruta critica = LOG, DIS, EDD, ALG",
                ruta.equals(Arrays.asList("LOG", "DIS", "EDD", "ALG")));
    }

    static void planValidoCierreTransitivo() {
        Razonador r = new Razonador(Ejemplos.sistemasValido());
        check("TC exige transitivamente PRG1 y LOG",
                r.ancestros("TC").containsAll(Arrays.asList("PRG1", "PRG2", "LOG", "DIS", "EDD")));
        check("MAT1 no exige nada", r.ancestros("MAT1").isEmpty());
    }

    static void detectaPrerrequisitoRedundante() {
        List<String[]> red = new Razonador(Ejemplos.conRedundante()).prerrequisitosRedundantes();
        check("hay exactamente 1 redundante", red.size() == 1);
        check("en TC, DIS es redundante por EDD",
                red.size() == 1 && red.get(0)[0].equals("TC")
                        && red.get(0)[1].equals("DIS") && red.get(0)[2].equals("EDD"));
    }

    static void simulacionRespetaTopeYPrerrequisitos() {
        PlanEstudios p = Ejemplos.sistemasValido();
        Razonador.ResultadoSimulacion sim = new Razonador(p).simular();
        check("simulacion completa", sim.completo);
        check("simulacion en 4 semestres", sim.semestres.size() == 4);
        List<String> aprobadas = new ArrayList<String>();
        boolean topeOk = true;
        boolean prereqOk = true;
        for (Razonador.Semestre s : sim.semestres) {
            if (s.creditos > p.maxCreditosSemestre) topeOk = false;
            for (String m : s.inscritas) {
                if (!aprobadas.containsAll(p.get(m).prerrequisitos)) prereqOk = false;
            }
            aprobadas.addAll(s.inscritas);
        }
        check("ningun semestre pasa el tope", topeOk);
        check("nadie se inscribe sin prerrequisitos aprobados", prereqOk);
    }

    // ------------------------------------------------------------------ planes inválidos

    static void detectaCicloYMateriaInalcanzable() {
        Razonador r = new Razonador(Ejemplos.conCiclo());
        List<List<String>> ciclos = r.ciclos();
        check("hay un ciclo", ciclos.size() == 1);
        check("el ciclo es A, B, C", ciclos.size() == 1 && ciclos.get(0).equals(Arrays.asList("A", "B", "C")));
        check("bloqueadas = A, B, C, D",
                r.materiasBloqueadas().equals(new java.util.TreeSet<String>(Arrays.asList("A", "B", "C", "D"))));
        check("D marcada INALCANZABLE", tiene(r.verificar(), "INALCANZABLE", "D"));
        check("plan con ciclo no es consistente", !r.esConsistente());
    }

    static void detectaAutoPrerrequisito() {
        PlanEstudios p = new PlanEstudios("auto", 12, 0)
                .agregar(new Materia("X", "Se exige a si misma", 3, "X"));
        Razonador r = new Razonador(p);
        check("auto-prerrequisito es un ciclo", r.ciclos().size() == 1);
        check("X marcada CICLO", tiene(r.verificar(), "CICLO", "X"));
    }

    static void detectaPrerrequisitoInexistente() {
        PlanEstudios p = new PlanEstudios("fantasma", 12, 0)
                .agregar(new Materia("A", "A", 3, "NOEXISTE"));
        check("prerrequisito inexistente detectado",
                tiene(new Razonador(p).verificar(), "PRERREQUISITO_INEXISTENTE", "A"));
    }

    static void detectaTopeExcedidoYCreditosInsuficientes() {
        List<Razonador.Diagnostico> ds = new Razonador(Ejemplos.conTopeExcedido()).verificar();
        check("PG excede el tope", tiene(ds, "EXCEDE_TOPE", "PG"));
        check("creditos insuficientes", tiene(ds, "CREDITOS_INSUFICIENTES", "Plan con tope excedido"));
        Razonador.ResultadoSimulacion sim = new Razonador(Ejemplos.conTopeExcedido()).simular();
        check("PG queda sin cursar", sim.sinCursar.contains("PG") && !sim.completo);
    }

    static void simulacionSeDetieneConCiclo() {
        Razonador.ResultadoSimulacion sim = new Razonador(Ejemplos.conCiclo()).simular();
        check("solo se cursa BAS", sim.semestres.size() == 1
                && sim.semestres.get(0).inscritas.equals(Arrays.asList("BAS")));
        check("A, B, C, D sin cursar", sim.sinCursar.containsAll(Arrays.asList("A", "B", "C", "D")));
    }

    static void reporteJsonContieneDeducciones() {
        String json = Reporte.json(Ejemplos.sistemasValido());
        check("json trae semestresMinimos", json.contains("\"semestresMinimos\": 4"));
        check("json trae consistente true", json.contains("\"consistente\": true"));
        String jsonCiclo = Reporte.json(Ejemplos.conCiclo());
        check("json del ciclo trae CICLO", jsonCiclo.contains("\"tipo\": \"CICLO\""));
    }

    static void verificadorMPSReportaPorMateria() {
        VerificadorMPS v = new VerificadorMPS("Plan MPS", 12, 100);
        v.materia("A", "Materia A", 3);
        v.materia("B", "Materia B", 3);
        v.materia("C", "Materia C", 3);
        v.materia(null, null, 3);                 // materia sin código (como en MPS recién creada)
        v.prerrequisito("A", "B");
        v.prerrequisito("B", "A");
        v.prerrequisito("C", null);               // referencia vacía
        check("puente: A tiene error de ciclo", v.errores("A").length == 1 && v.errores("A")[0].contains("ciclo"));
        check("puente: B tiene error de ciclo", v.errores("B").length == 1);
        check("puente: sin advertencias en C", v.advertencias("C").length == 0);
        check("puente: creditos insuficientes es error del plan", v.erroresDelPlan().length == 1);
        check("puente: no falla con nulls", v.errores(null) != null);
        check("puente: genera JSON", v.reporteJson().contains("\"consistente\": false"));
    }

    static void topeInvalidoNoDuplicaError() {
        for (int tope : new int[]{0, -1}) {
            PlanEstudios p = new PlanEstudios("Tope invalido", tope, 3).agregar(new Materia("MAT1", "Calculo I", 3));
            check("tope " + tope + ": no se reporta EXCEDE_TOPE", !tiene(new Razonador(p).verificar(), "EXCEDE_TOPE", "MAT1"));
        }
    }

    static void consistenteConsideraTodosLosErrores() {
        check("tope excedido => no consistente", !new Razonador(Ejemplos.conTopeExcedido()).esConsistente());
        check("solo advertencias => consistente", new Razonador(Ejemplos.sistemasValido()).esConsistente());
    }

    static void obligatoriaNoPuedeDependerDeElectiva() {
        PlanEstudios p = new PlanEstudios("OE", 12, 0)
            .agregar(new Materia("A", "Base", 3))
            .agregar(new Materia("E", "Electiva", 3, "A"))
            .agregar(new Materia("X", "Intermedia", 3, "E"))
            .agregar(new Materia("O", "Obligatoria", 3, "X"));
        p.get("E").electiva = true;
        p.get("X").electiva = true;
        List<Razonador.Diagnostico> ds = new Razonador(p).verificar();
        check("obligatoria O depende (transitivamente) de electivas", tiene(ds, "OBLIGATORIA_DEPENDE_DE_ELECTIVA", "O"));
        check("electiva X puede depender de electiva E", !tiene(ds, "OBLIGATORIA_DEPENDE_DE_ELECTIVA", "X"));
        check("obligatoria A sin electivas previas", !tiene(ds, "OBLIGATORIA_DEPENDE_DE_ELECTIVA", "A"));
    }

    static void correquisitosValidos() {
        PlanEstudios p = new PlanEstudios("CO", 12, 0)
            .agregar(new Materia("F1", "Fisica I", 3))
            .agregar(new Materia("LF", "Laboratorio", 1));
        p.get("LF").correquisitos.add("F1");
        p.get("F1").correquisitos.add("F1");
        p.get("F1").correquisitos.add("NO");
        Razonador r = new Razonador(p);
        List<Razonador.Diagnostico> ds = r.verificar();
        check("correquisito propio", tiene(ds, "CORREQUISITO_PROPIO", "F1"));
        check("correquisito inexistente", tiene(ds, "CORREQUISITO_INEXISTENTE", "F1"));
        check("correquisitos no crean ciclos", r.ciclos().isEmpty());
    }

    static void planSugeridoRespetaPrerrequisitosYTope() {
        PlanEstudios ok = Ejemplos.sistemasValido();
        ok.sugerir(1, "PRG1").sugerir(1, "LOG").sugerir(1, "MAT1").sugerir(2, "PRG2").sugerir(2, "DIS")
          .sugerir(2, "MAT2").sugerir(3, "EDD").sugerir(4, "ALG").sugerir(4, "TC");
        check("plan sugerido correcto sin errores", new Razonador(ok).verificarPlanSugerido().isEmpty());

        PlanEstudios mal = Ejemplos.sistemasValido();
        mal.sugerir(1, "MAT1").sugerir(1, "MAT2").sugerir(1, "PRG1").sugerir(1, "LOG").sugerir(2, "DIS").sugerir(3, "DIS");
        List<Razonador.Diagnostico> ds = new Razonador(mal).verificarPlanSugerido();
        check("MAT2 sugerida junto a su prerrequisito", tiene(ds, "SUGERIDA_ANTES_DE_PRERREQUISITO", "MAT2"));
        check("semestre 1 excede el tope (15 > 12)", tiene(ds, "SEMESTRE_EXCEDE_TOPE", "1"));
        check("DIS sugerida dos veces", tiene(ds, "SUGERIDA_DOS_VECES", "DIS"));

        PlanEstudios co = new PlanEstudios("CO", 12, 0)
            .agregar(new Materia("F1", "Fisica I", 3)).agregar(new Materia("LF", "Laboratorio", 1));
        co.get("LF").correquisitos.add("F1");
        co.sugerir(1, "LF").sugerir(2, "F1");
        check("correquisito sugerido después", tiene(new Razonador(co).verificarPlanSugerido(), "CORREQUISITO_POSTERIOR", "LF"));
        co = new PlanEstudios("CO", 12, 0).agregar(new Materia("F1", "Fisica I", 3)).agregar(new Materia("LF", "Laboratorio", 1));
        co.get("LF").correquisitos.add("F1");
        co.sugerir(1, "LF").sugerir(1, "F1");
        check("correquisito en el mismo semestre es válido", new Razonador(co).verificarPlanSugerido().isEmpty());
    }

    static void puenteSeparaErroresDePlanYMateria() {
        VerificadorMPS v = new VerificadorMPS("MAT1", 12, 100);   // el plan se llama igual que una materia
        v.materia("MAT1", "Calculo I", 3);
        check("error del plan no cae en la materia homónima", v.errores("MAT1").length == 0);
        check("error del plan se reporta en el plan", v.erroresDelPlan().length == 1);
        v = new VerificadorMPS("P", 4, 0);
        v.materia("A", "A", 3);
        v.materia("B", "B", 3);
        v.sugerir(1, "A");
        v.sugerir(1, "B");
        check("puente: error de semestre", v.erroresSemestre(1).length == 1 && v.erroresSemestre(2).length == 0);
        v.marcarElectiva("A");
        v.prerrequisito("B", "A");
        check("puente: obligatoria que depende de electiva", v.errores("B").length >= 1);
    }

    static void jsonEscapaYTraeNuevosCampos() {
        PlanEstudios p = Ejemplos.sistemasValido();
        p.get("ALG").electiva = true;
        p.sugerir(1, "MAT1");
        String json = Reporte.json(new PlanEstudios("Plan \"con\" comillas\nnueva linea", 12, 0)
                .agregar(new Materia("A", "Tab\taqui", 3)));
        check("json escapa comillas y saltos", json.contains("\\\"con\\\"") && json.contains("comillas\\nnueva"));
        String json2 = Reporte.json(p);
        check("json trae electivas y plan sugerido", json2.contains("\"electivas\": [\"ALG\"]") && json2.contains("\"planSugerido\""));
    }

    // ------------------------------------------------------------------ utilidades

    private static int contar(List<Razonador.Diagnostico> ds, String severidad) {
        int n = 0;
        for (Razonador.Diagnostico d : ds) if (d.severidad.equals(severidad)) n++;
        return n;
    }

    private static boolean tiene(List<Razonador.Diagnostico> ds, String tipo, String materia) {
        for (Razonador.Diagnostico d : ds) {
            if (d.tipo.equals(tipo) && d.materia.equals(materia)) return true;
        }
        return false;
    }

    private static void check(String nombre, boolean condicion) {
        if (condicion) {
            ok++;
            System.out.println("OK    " + nombre);
        } else {
            fallos.add(nombre);
            System.out.println("FALLO " + nombre);
        }
    }
}
