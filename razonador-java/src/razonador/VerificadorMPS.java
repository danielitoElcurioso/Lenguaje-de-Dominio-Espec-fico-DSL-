package razonador;

import java.util.ArrayList;
import java.util.List;

/**
 * Puente entre MPS y el razonador.
 * La regla de Typesystem de MPS arma el plan llamando materia(...) y prerrequisito(...)
 * con los datos del modelo que el usuario escribe, y luego pide los mensajes de cada materia.
 * Solo usa String, int y String[] para que llamarlo desde baseLanguage sea simple.
 */
public class VerificadorMPS {

    private final PlanEstudios plan;
    private List<Razonador.Diagnostico> diagnosticos;

    public VerificadorMPS(String nombre, int maxCreditosSemestre, int creditosGrado) {
        this.plan = new PlanEstudios(texto(nombre), maxCreditosSemestre, creditosGrado);
    }

    public void materia(String codigo, String nombre, int creditos) {
        plan.agregar(new Materia(texto(codigo), texto(nombre), creditos));
        diagnosticos = null;
    }

    public void prerrequisito(String materia, String prerrequisito) {
        Materia m = plan.get(texto(materia));
        if (m != null) {
            m.prerrequisitos.add(texto(prerrequisito));
        }
        diagnosticos = null;
    }

    /** Marca la materia como electiva (MateriaElectiva en MPS); por defecto es obligatoria. */
    public void marcarElectiva(String codigo) {
        Materia m = plan.get(texto(codigo));
        if (m != null) {
            m.electiva = true;
        }
        diagnosticos = null;
    }

    public void correquisito(String materia, String correquisito) {
        Materia m = plan.get(texto(materia));
        if (m != null) {
            m.correquisitos.add(texto(correquisito));
        }
        diagnosticos = null;
    }

    /** Plan sugerido: la materia se propone en ese semestre (concepto Semestre en MPS). */
    public void sugerir(int semestre, String codigo) {
        plan.sugerir(semestre, texto(codigo));
        diagnosticos = null;
    }

    /** Errores de un semestre del plan sugerido (por ejemplo, que supere el tope). */
    public String[] erroresSemestre(int numero) {
        List<String> res = new ArrayList<String>();
        for (Razonador.Diagnostico d : diagnosticos()) {
            if (d.ambito.equals(Razonador.SEMESTRE) && d.materia.equals(String.valueOf(numero))) {
                res.add(d.mensaje);
            }
        }
        return res.toArray(new String[0]);
    }

    /** Errores (ciclo, inalcanzable, tope, prerrequisito inexistente) de una materia. */
    public String[] errores(String codigoMateria) {
        return mensajes(texto(codigoMateria), Razonador.ERROR);
    }

    /** Advertencias (prerrequisito redundante) de una materia. */
    public String[] advertencias(String codigoMateria) {
        return mensajes(texto(codigoMateria), Razonador.ADVERTENCIA);
    }

    /** Errores que son del plan completo y no de una materia (créditos insuficientes). */
    public String[] erroresDelPlan() {
        List<String> res = new ArrayList<String>();
        for (Razonador.Diagnostico d : diagnosticos()) {
            if (d.severidad.equals(Razonador.ERROR) && d.ambito.equals(Razonador.PLAN)) {
                res.add(d.mensaje);
            }
        }
        return res.toArray(new String[0]);
    }

    /** Reporte JSON completo (lo usará el generador). */
    public String reporteJson() {
        return Reporte.json(plan);
    }

    private String[] mensajes(String codigo, String severidad) {
        List<String> res = new ArrayList<String>();
        for (Razonador.Diagnostico d : diagnosticos()) {
            if (d.ambito.equals(Razonador.MATERIA) && d.severidad.equals(severidad) && d.materia.equals(codigo)) {
                res.add(d.mensaje);
            }
        }
        return res.toArray(new String[0]);
    }

    private List<Razonador.Diagnostico> diagnosticos() {
        if (diagnosticos == null) {
            diagnosticos = new Razonador(plan).verificar();
        }
        return diagnosticos;
    }

    private static String texto(String s) {
        return s == null ? "" : s;
    }
}
