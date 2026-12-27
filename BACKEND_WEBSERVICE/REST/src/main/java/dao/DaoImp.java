package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

public class DaoImp implements IDao {

	private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
	// Vérifier le port (3306 par défaut, 3400 si vous l'avez changé dans Laragon)
	private static final String URL = "jdbc:mysql://localhost:3400/eclipse_bd?useUnicode=true&serverTimezone=UTC";
	private static final String USER = "root";
	private static final String PASSWORD = "";

	private Connection getConnection() throws Exception {
		Class.forName(DRIVER);
		return DriverManager.getConnection(URL, USER, PASSWORD);
	}

	private Student lireStudent(ResultSet rs) throws Exception {
		Student st = new Student();
		st.setIdStudent(rs.getInt("ID_STUDENT"));
		st.setFirstNameStudent(rs.getString("FIRST_NAME_STUDENT"));
		st.setLastNameStudent(rs.getString("LAST_NAME_STUDENT"));
		st.setDateBirthStudent(rs.getDate("DATE_BIRTH_STUDENT"));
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
		ps.setDate(3, s.getDateBirthStudent());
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
		String sql = "INSERT INTO STUDENTS(FIRST_NAME_STUDENT, LAST_NAME_STUDENT, DATE_BIRTH_STUDENT, ENSEIGNANT, MATIERE, NOTE, STATUT) VALUES(?,?,?,?,?,?,?)";
		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			remplirParametres(ps, s);
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public Student getStudentById(int id) {
		String sql = "SELECT * FROM STUDENTS WHERE ID_STUDENT = ?";
		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return lireStudent(rs);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null; // aucun étudiant avec cet id
	}

	@Override
	public List<Student> getAllStudent() {
		List<Student> stds = new ArrayList<>();
		String sql = "SELECT * FROM STUDENTS";
		try (Connection con = getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				stds.add(lireStudent(rs));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return stds;
	}

	@Override
	public void deleteStudent(int id) {
		String sql = "DELETE FROM STUDENTS WHERE ID_STUDENT = ?";
		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, id);
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public void updateStudent(int id, Student s) {
		String sql = "UPDATE STUDENTS SET FIRST_NAME_STUDENT = ?, LAST_NAME_STUDENT = ?, DATE_BIRTH_STUDENT = ?, ENSEIGNANT = ?, MATIERE = ?, NOTE = ?, STATUT = ? WHERE ID_STUDENT = ?";
		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			remplirParametres(ps, s);
			ps.setInt(8, id);
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}