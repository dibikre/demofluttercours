package demosoap.dao;

import java.sql.Date;

public class Student {

	private int idStudent;
	private String firstNameStudent, lastNameStudent;
	private String dateBirthStudent; // format AAAA-MM-JJ
	private String enseignant;
	private String matiere;
	private Double note;
	private String statut; // "validée" ou "échouée"

	public int getIdStudent() {
		return idStudent;
	}

	public void setIdStudent(int idStudent) {
		this.idStudent = idStudent;
	}

	public String getFirstNameStudent() {
		return firstNameStudent;
	}

	public void setFirstNameStudent(String firstNameStudent) {
		this.firstNameStudent = firstNameStudent;
	}

	public String getLastNameStudent() {
		return lastNameStudent;
	}

	public void setLastNameStudent(String lastNameStudent) {
		this.lastNameStudent = lastNameStudent;
	}

	public String getDateBirthStudent() {
		return dateBirthStudent;
	}

	public void setDateBirthStudent(String dateBirthStudent) {
		this.dateBirthStudent = dateBirthStudent;
	}

	public String getEnseignant() {
		return enseignant;
	}

	public void setEnseignant(String enseignant) {
		this.enseignant = enseignant;
	}

	public String getMatiere() {
		return matiere;
	}

	public void setMatiere(String matiere) {
		this.matiere = matiere;
	}

	public Double getNote() {
		return note;
	}

	public void setNote(Double note) {
		this.note = note;
		if (note != null) {
			this.statut = calculerStatut(note);
		}
	}

	public String getStatut() {
		return statut;
	}

	public void setStatut(String statut) {
		this.statut = statut;
	}

	public static String calculerStatut(Double note) {
		if (note == null) {
			return null;
		}
		return note >= 10.0 ? "validée" : "échouée";
	}

	public void mettreAJourStatut() {
		if (this.note != null) {
			this.statut = calculerStatut(this.note);
		}
	}

	public Student(String firstNameStudent, String lastNameStudent, Date dateBirthStudent, String enseignant,
			String matiere, Double note) {
		super();
		this.firstNameStudent = firstNameStudent;
		this.lastNameStudent = lastNameStudent;
		this.dateBirthStudent = (dateBirthStudent == null) ? null : dateBirthStudent.toString();
		this.enseignant = enseignant;
		this.matiere = matiere;
		this.note = note;
		this.statut = calculerStatut(note);
	}

	public Student(String firstNameStudent, String lastNameStudent, Date dateBirthStudent) {
		this(firstNameStudent, lastNameStudent, dateBirthStudent, null, null, null);
	}

	public Student() {
		super();
	}

	@Override
	public String toString() {
		return "Student [idStudent=" + idStudent + ", firstNameStudent=" + firstNameStudent + ", lastNameStudent="
				+ lastNameStudent + ", dateBirthStudent=" + dateBirthStudent + ", enseignant=" + enseignant
				+ ", matiere=" + matiere + ", note=" + note + ", statut=" + statut + "]";
	}

}