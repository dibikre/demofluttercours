package demosoap.dao;

import java.sql.Date;
import java.time.LocalDate;

public class TestDao {

	public static void main(String[] args) {
		DaoImpl d = new DaoImpl();

		// CREATE
		d.addStudent(new Student("Anwar", "Test", Date.valueOf(LocalDate.of(1996, 3, 16)), "Pr. Alami", "SOAP", 16.0));
		d.addStudent(new Student("Samah", "Test", Date.valueOf(LocalDate.of(2003, 3, 16)), "Pr. Bennani", "XML", 8.0));
		System.out.println("=== Après ajout ===");
		d.getAllStudent().forEach(System.out::println);

		// READ
		int id = d.getAllStudent().get(0).getIdStudent();
		System.out.println("=== Lecture id=" + id + " ===");
		System.out.println(d.getStudentById(id));

		// UPDATE
		d.updateStudent(id, new Student("Asmae", "ELBAZE", Date.valueOf(LocalDate.of(2004, 3, 16)), "Pr. Idrissi", "JAX-WS", 13.5));
		System.out.println("=== Après modification ===");
		System.out.println(d.getStudentById(id));

		// DELETE
		d.deleteStudent(id);
		System.out.println("=== Après suppression ===");
		d.getAllStudent().forEach(System.out::println);
	}

}