package demosoap.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

public class DaoImpl implements IDao {

	private final String s1 = "com.mysql.cj.jdbc.Driver";

	private final String s2 = "jdbc:mysql://localhost:3400/eclipse_bd?useUnicode=true&serverTimezone=UTC";
	private final String s3 = "root";
	private final String s4 = "";

	private Student lireStudent(ResultSet rs) throws Exception {
		Student st = new Student();
		st.setIdStudent(rs.getInt("ID_STUDENT"));
		st.setFirstNameStudent(rs.getString("FIRST_NAME_STUDENT"));
		st.setLastNameStudent(rs.getString("LAST_NAME_STUDENT"));
		st.setDateBirthStudent(rs.getString("DATE_BIRTH_STUDENT"));
		st.setEnseignant(rs.getString("ENSEIGNANT"));
		st.setMatiere(rs.getString("MATIERE"));
		double noteBrute = rs.getDouble("NOTE");
		if (rs.wasNull()) {
			st.setNote(null);
			st.setStatut(rs.getString("STATUT"));
		} else {
			st.setNote(noteBrute);
			String statutBd = rs.getString("STATUT");
			st.setStatut(statutBd != null && !statutBd.isEmpty() ? statutBd : Student.calculerStatut(noteBrute));
		}
		return st;
	}

	private void remplirParametres(PreparedStatement ps, Student s) throws Exception {
		s.mettreAJourStatut();
		ps.setString(1, s.getFirstNameStudent());
		ps.setString(2, s.getLastNameStudent());
		ps.setDate(3, s.getDateBirthStudent() == null ? null
				: java.sql.Date.valueOf(s.getDateBirthStudent()));
		ps.setString(4, s.getEnseignant());
		ps.setString(5, s.getMatiere());
		if (s.getNote() == null) {
			ps.setNull(6, Types.DOUBLE);
		} else {
			ps.setDouble(6, s.getNote());
		}
		ps.setString(7, s.getStatut());
	}

	@Override
	public void addStudent(Student s) {
		try {
			Class.forName(s1);
			try (Connection con = DriverManager.getConnection(s2, s3, s4);
					PreparedStatement ps = con.prepareStatement(
							"insert into STUDENTS(FIRST_NAME_STUDENT, LAST_NAME_STUDENT, DATE_BIRTH_STUDENT, ENSEIGNANT, MATIERE, NOTE, STATUT) values(?,?,?,?,?,?,?)")) {
				remplirParametres(ps, s);
				ps.executeUpdate();
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public Student getStudentById(int id) {
		Student st = new Student();
		try {
			Class.forName(s1);
			try (Connection con = DriverManager.getConnection(s2, s3, s4);
					PreparedStatement ps = con.prepareStatement("select * from STUDENTS where ID_STUDENT = ?")) {
				ps.setInt(1, id);
				try (ResultSet rs = ps.executeQuery()) {
					if (rs.next()) {
						return lireStudent(rs);
					}
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return st;
	}

	@Override
	public List<Student> getAllStudent() {
		List<Student> stds = new ArrayList<Student>();
		try {
			Class.forName(s1);
			try (Connection con = DriverManager.getConnection(s2, s3, s4);
					PreparedStatement ps = con.prepareStatement("select * from STUDENTS");
					ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					stds.add(lireStudent(rs));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return stds;
	}

	@Override
	public void deleteStudent(int id) {
		try {
			Class.forName(s1);
			try (Connection con = DriverManager.getConnection(s2, s3, s4);
					PreparedStatement ps = con.prepareStatement("delete from STUDENTS where ID_STUDENT = ?")) {
				ps.setInt(1, id);
				ps.executeUpdate();
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public void updateStudent(int id, Student s) {
		try {
			Class.forName(s1);
			try (Connection con = DriverManager.getConnection(s2, s3, s4);
					PreparedStatement ps = con.prepareStatement(
							"UPDATE STUDENTS SET FIRST_NAME_STUDENT = ?, LAST_NAME_STUDENT = ?, DATE_BIRTH_STUDENT = ?, ENSEIGNANT = ?, MATIERE = ?, NOTE = ?, STATUT = ? WHERE ID_STUDENT = ?")) {
				remplirParametres(ps, s);
				ps.setInt(8, id);
				ps.executeUpdate();
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}