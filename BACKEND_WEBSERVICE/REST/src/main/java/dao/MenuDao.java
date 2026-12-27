package dao;

import java.sql.Date;
import java.util.List;
import java.util.Scanner;

public class MenuDao {

	private static final Scanner sc = new Scanner(System.in);
	private static final DaoImp dao = new DaoImp();

	public static void main(String[] args) {
		int choix;
		do {
			afficherMenu();
			choix = lireEntier("Votre choix : ");
			switch (choix) {
			case 1:
				ajouter();
				break;
			case 2:
				afficherTous();
				break;
			case 3:
				chercher();
				break;
			case 4:
				modifier();
				break;
			case 5:
				supprimer();
				break;
			case 0:
				System.out.println("Au revoir !");
				break;
			default:
				System.out.println("Choix invalide, tapez un nombre entre 0 et 5.");
			}
		} while (choix != 0);
		sc.close();
	}

	private static void afficherMenu() {
		System.out.println("\n===== GESTION DES ETUDIANTS =====");
		System.out.println("1 - Ajouter un étudiant");
		System.out.println("2 - Afficher tous les étudiants");
		System.out.println("3 - Chercher un étudiant par id");
		System.out.println("4 - Modifier un étudiant");
		System.out.println("5 - Supprimer un étudiant");
		System.out.println("0 - Quitter");
	}

	private static void ajouter() {
		System.out.println("\n--- Ajouter ---");
		Student s = lireStudent();
		if (s != null) {
			dao.addStudent(s);
			System.out.println("Étudiant ajouté.");
		}
	}

	private static void afficherTous() {
		System.out.println("\n--- Liste des étudiants ---");
		List<Student> liste = dao.getAllStudent();
		if (liste.isEmpty()) {
			System.out.println("Aucun étudiant dans la base.");
		} else {
			liste.forEach(System.out::println);
		}
	}

	private static void chercher() {
		System.out.println("\n--- Chercher ---");
		int id = lireEntier("Id de l'étudiant : ");
		Student s = dao.getStudentById(id);
		System.out.println(s != null ? s : "Aucun étudiant avec l'id " + id);
	}

	private static void modifier() {
		System.out.println("\n--- Modifier ---");
		int id = lireEntier("Id de l'étudiant à modifier : ");
		Student ancien = dao.getStudentById(id);
		if (ancien == null) {
			System.out.println("Aucun étudiant avec l'id " + id);
			return;
		}
		System.out.println("Actuel : " + ancien);
		System.out.println("Saisissez les nouvelles valeurs :");
		Student nouveau = lireStudent();
		if (nouveau != null) {
			dao.updateStudent(id, nouveau);
			System.out.println("Étudiant modifié.");
		}
	}

	private static void supprimer() {
		System.out.println("\n--- Supprimer ---");
		int id = lireEntier("Id de l'étudiant à supprimer : ");
		Student s = dao.getStudentById(id);
		if (s == null) {
			System.out.println("Aucun étudiant avec l'id " + id);
			return;
		}
		System.out.println(s);
		System.out.print("Confirmer la suppression ? (o/n) : ");
		if (sc.nextLine().trim().equalsIgnoreCase("o")) {
			dao.deleteStudent(id);
			System.out.println("Étudiant supprimé.");
		} else {
			System.out.println("Suppression annulée.");
		}
	}

	// Lit les informations d'un étudiant (avec enseignant, matière et note). Renvoie null si saisie invalide.
	private static Student lireStudent() {
		System.out.print("Prénom : ");
		String prenom = sc.nextLine().trim();
		System.out.print("Nom : ");
		String nom = sc.nextLine().trim();
		System.out.print("Date de naissance (AAAA-MM-JJ) : ");
		String dateTexte = sc.nextLine().trim();
		System.out.print("Enseignant : ");
		String enseignant = sc.nextLine().trim();
		System.out.print("Matière : ");
		String matiere = sc.nextLine().trim();
		System.out.print("Note (0 à 20, vide si non saisie) : ");
		String noteTexte = sc.nextLine().trim();
		try {
			Date date = Date.valueOf(dateTexte);
			Double note = noteTexte.isEmpty() ? null : Double.parseDouble(noteTexte.replace(',', '.'));
			return new Student(prenom, nom, date, enseignant.isEmpty() ? null : enseignant,
					matiere.isEmpty() ? null : matiere, note);
		} catch (IllegalArgumentException e) {
			System.out.println("Date ou note invalide. Exemple : date 2000-05-21, note 14.5");
			return null;
		}
	}

	// Redemande jusqu'à obtenir un nombre entier
	private static int lireEntier(String message) {
		while (true) {
			System.out.print(message);
			String ligne = sc.nextLine().trim();
			try {
				return Integer.parseInt(ligne);
			} catch (NumberFormatException e) {
				System.out.println("Veuillez entrer un nombre.");
			}
		}
	}
}