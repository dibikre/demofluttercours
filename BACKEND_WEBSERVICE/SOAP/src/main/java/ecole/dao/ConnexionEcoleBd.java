package ecole.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Fabrique de connexions JDBC dédiée au service SOAP « Gestion d'école » ESTEM.
 * Séparée de demosoap.dao.DaoImpl (utilisée uniquement par le CRUD du cours).
 */
public final class ConnexionEcoleBd {

    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String URL_DEFAUT =
            "jdbc:mysql://localhost:3400/eclipse_bd?useUnicode=true&serverTimezone=UTC";
    private static final String USER_DEFAUT = "root";
    private static final String PASSWORD_DEFAUT = "";

    private ConnexionEcoleBd() {
    }

    public static Connection ouvrir() throws SQLException, ClassNotFoundException {
        Class.forName(DRIVER);
        String url = lireEnv("ECOLE_DB_URL", URL_DEFAUT);
        String user = lireEnv("ECOLE_DB_USER", USER_DEFAUT);
        String password = System.getenv("ECOLE_DB_PASSWORD");
        if (password == null) {
            password = PASSWORD_DEFAUT;
        }
        return DriverManager.getConnection(url, user, password);
    }

    private static String lireEnv(String cle, String valeurDefaut) {
        String val = System.getenv(cle);
        return (val != null && !val.trim().isEmpty()) ? val.trim() : valeurDefaut;
    }
}
