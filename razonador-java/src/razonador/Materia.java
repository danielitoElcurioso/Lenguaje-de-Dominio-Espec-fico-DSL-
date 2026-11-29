package razonador;

import java.util.ArrayList;
import java.util.List;

/**
 * Nodo del grafo del plan de estudios.
 * En MPS corresponde al concepto "Materia" (propiedades: codigo, nombre, creditos;
 * referencias: prerrequisitos -> Materia).
 */
public class Materia {
    public final String codigo;
    public final String nombre;
    public final int creditos;
    public final List<String> prerrequisitos = new ArrayList<String>();
    /** Correquisitos: materias que deben cursarse en el mismo semestre o antes (no crean orden estricto). */
    public final List<String> correquisitos = new ArrayList<String>();
    /** true = electiva, false = obligatoria (MateriaElectiva / MateriaObligatoria en MPS). */
    public boolean electiva = false;

    public Materia(String codigo, String nombre, int creditos, String... prerrequisitos) {
        this.codigo = codigo;
        this.nombre = nombre;
        this.creditos = creditos;
        for (String p : prerrequisitos) {
            this.prerrequisitos.add(p);
        }
    }

    @Override
    public String toString() {
        return codigo;
    }
}
