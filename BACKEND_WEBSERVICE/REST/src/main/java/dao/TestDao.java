package dao;

import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

public class TestDao {

	// Mettre à false après la première exécution pour ne pas dupliquer les données de départ
	private static final boolean NOURRIR_BD = true;

	public static void main(String[] args) {
		DaoImp d = new DaoImp();

		// 1. NOURRIR LA BD (addStudent)
		System.out.println("=== 1. addStudent ===");
		if (NOURRIR_BD) {
			d.addStudent(new Student("ANWAR", "ANWAR", Date.valueOf(LocalDate.of(1996, 3, 16)), "Pr. Alami", "Java JEE", 15.5));
			d.addStudent(new Student("Samah", "Samha", Date.valueOf(LocalDate.of(2003, 3, 16)), "Pr. Bennani", "Flutter", 8.5));
		}
		int avant = d.getAllStudent().size();
		d.addStudent(new Student("Test", "Temporaire", Date.valueOf(LocalDate.of(2004, 3, 16)), "Pr. Idrissi", "REST", 9.0));
		List<Student> liste = d.getAllStudent();
		verifier("ajout d'un étudiant", liste.size() == avant + 1);

		// 2. AFFICHER TOUT (getAllStudent)
		System.out.println("\n=== 2. getAllStudent ===");
		liste.forEach(System.out::println);
		verifier("liste non vide", !liste.isEmpty());

		// id du dernier étudiant ajouté (le temporaire)
		int id = liste.get(liste.size() - 1).getIdStudent();

		// 3. CHERCHER PAR ID (getStudentById)
		System.out.println("\n=== 3. getStudentById(" + id + ") ===");
		Student s = d.getStudentById(id);
		System.out.println(s);
		verifier("étudiant trouvé et échoué", s != null && "Test".equals(s.getFirstNameStudent())
				&& "échouée".equals(s.getStatut()));

		// 4. MODIFIER (updateStudent)
		System.out.println("\n=== 4. updateStudent(" + id + ") ===");
		d.updateStudent(id, new Student("Asmae", "ELBAZE", Date.valueOf(LocalDate.of(2004, 3, 16)), "Pr. Idrissi", "REST", 14.0));
		s = d.getStudentById(id);
		System.out.println(s);
		verifier("étudiant modifié et validé", s != null && "Asmae".equals(s.getFirstNameStudent())
				&& "ELBAZE".equals(s.getLastNameStudent()) && "validée".equals(s.getStatut()));

		// 5. SUPPRIMER (deleteStudent)
		System.out.println("\n=== 5. deleteStudent(" + id + ") ===");
		d.deleteStudent(id);
		verifier("étudiant supprimé", d.getStudentById(id) == null);

		// Résultat final
		System.out.println("\n=== Liste finale ===");
		d.getAllStudent().forEach(System.out::println);
	}

	private static void verifier(String test, boolean ok) {
		System.out.println((ok ? "[OK]     " : "[ECHEC]  ") + test);
	}
}