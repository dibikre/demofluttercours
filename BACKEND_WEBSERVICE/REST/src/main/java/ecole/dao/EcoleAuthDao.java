package ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.Duration;
import java.time.Instant;
import java.util.HashSet;
import java.util.Set;

/**
 * DAO d'authentification et de sécurité d'accès pour « Gestion d'école » ESTEM.
 * Utilise exclusivement les tables ECOLE_* (jamais la table STUDENTS du cours).
 */
public class EcoleAuthDao {

    public static final int MAX_ECHECS = 5;
    public static final Duration DUREE_BLOCAGE = Duration.ofMinutes(1);

    private static class CompteTrouve {
        final String role;
        final String id;
        final String codeAcces;
        final String prenom;
        final String nom;
        final boolean actif;

        CompteTrouve(String role, String id, String codeAcces, String prenom, String nom, boolean actif) {
            this.role = role;
            this.id = id;
            this.codeAcces = codeAcces;
            this.prenom = prenom;
            this.nom = nom;
            this.actif = actif;
        }
    }

    private static class EtatSecurite {
        final int echecs;
        final String bloqueJusquaIso;

        EtatSecurite(int echecs, String bloqueJusquaIso) {
            this.echecs = echecs;
            this.bloqueJusquaIso = bloqueJusquaIso;
        }

        int secondesRestantes(Instant maintenant) {
            if (bloqueJusquaIso == null || bloqueJusquaIso.isEmpty()) return 0;
            Instant fin = Instant.parse(bloqueJusquaIso);
            if (!fin.isAfter(maintenant)) return 0;
            long ms = Duration.between(maintenant, fin).toMillis();
            return (int) Math.ceil(ms / 1000.0);
        }
    }

    private String normaliserRole(String role) {
        if (role == null) {
            throw new EcoleException(400, "Rôle obligatoire (admin, enseignant ou etudiant).");
        }
        String r = role.trim().toLowerCase();
        if (!"admin".equals(r) && !"enseignant".equals(r) && !"etudiant".equals(r)) {
            throw new EcoleException(400, "Rôle invalide : utilisez admin, enseignant ou etudiant.");
        }
        return r;
    }

    private String libelleRole(String role) {
        switch (role) {
            case "admin":
                return "Administration";
            case "enseignant":
                return "Enseignant";
            default:
                return "Étudiant";
        }
    }

    public boolean aUnAdministrateur() {
        String sql = "SELECT COUNT(*) FROM ECOLE_ADMINS";
        try (Connection con = ConnexionEcoleBd.ouvrir();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            return rs.next() && rs.getInt(1) > 0;
        } catch (Exception e) {
            throw new EcoleException(500, "Erreur base de données : " + e.getMessage());
        }
    }

    private Set<String> listerCodesExistants(Connection con) throws SQLException {
        Set<String> codes = new HashSet<>();
        String[] requetes = {
            "SELECT code_acces FROM ECOLE_ADMINS",
            "SELECT code_acces FROM ECOLE_ENSEIGNANTS",
            "SELECT code_acces FROM ECOLE_ETUDIANTS"
        };
        for (String sql : requetes) {
            try (PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String c = rs.getString(1);
                    if (c != null && !c.isEmpty()) {
                        codes.add(c.toUpperCase());
                    }
                }
            }
        }
        return codes;
    }

    public String genererCodeDisponible() {
        try (Connection con = ConnexionEcoleBd.ouvrir()) {
            return GenerateurCodeEcole.genererCodeUnique(listerCodesExistants(con));
        } catch (Exception e) {
            throw new EcoleException(500, "Erreur base de données : " + e.getMessage());
        }
    }

    public SessionEcoleDto creerPremierAdministrateur(RequetePremierAdminDto req) {
        if (req == null) {
            throw new EcoleException(400, "Corps de requête manquant.");
        }
        String prenom = req.getPrenom() != null ? req.getPrenom().trim() : "";
        String nom = req.getNom() != null ? req.getNom().trim() : "";
        String email = req.getEmail() != null ? req.getEmail().trim() : "";
        if (prenom.isEmpty() || nom.isEmpty()) {
            throw new EcoleException(400, "Le prénom et le nom sont obligatoires.");
        }

        try (Connection con = ConnexionEcoleBd.ouvrir()) {
            try (PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM ECOLE_ADMINS");
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) {
                    throw new EcoleException(403, "Le premier administrateur a déjà été créé.");
                }
            }

            Set<String> existants = listerCodesExistants(con);
            String chiffres = req.getChiffresPersonnalises() != null
                    ? req.getChiffresPersonnalises().trim()
                    : "";
            String codeFinal;
            if (chiffres.isEmpty()) {
                codeFinal = GenerateurCodeEcole.genererCodeUnique(existants);
            } else {
                if (!GenerateurCodeEcole.sontChiffresValides(chiffres)) {
                    throw new EcoleException(400, "Le code doit contenir 4 ou 5 chiffres après ESTEM-.");
                }
                String candidat = GenerateurCodeEcole.construireCode(chiffres);
                if (existants.contains(candidat)) {
                    throw new EcoleException(409, "Ce code est déjà utilisé.");
                }
                codeFinal = candidat;
            }

            String id = GenerateurCodeEcole.genererId("adm");
            String maintenantIso = Instant.now().toString();
            String sqlInsert =
                    "INSERT INTO ECOLE_ADMINS(id, code_acces, prenom, nom, email, actif, cree_le_iso, modifie_le_iso) "
                    + "VALUES(?,?,?,?,?,1,?,?)";
            try (PreparedStatement ps = con.prepareStatement(sqlInsert)) {
                ps.setString(1, id);
                ps.setString(2, codeFinal);
                ps.setString(3, prenom);
                ps.setString(4, nom);
                ps.setString(5, email);
                ps.setString(6, maintenantIso);
                ps.setString(7, maintenantIso);
                ps.executeUpdate();
            }

            reinitialiserSecurite(con, "admin");
            return new SessionEcoleDto(id, "admin", codeFinal, prenom, nom, maintenantIso);
        } catch (EcoleException e) {
            throw e;
        } catch (Exception e) {
            throw new EcoleException(500, "Erreur base de données : " + e.getMessage());
        }
    }

    private EtatSecurite lireSecurite(Connection con, String role) throws SQLException {
        String sql = "SELECT echecs_consecutifs, bloque_jusqua_iso FROM ECOLE_SECURITE_CONNEXION WHERE role_cle = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, role);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new EtatSecurite(rs.getInt(1), rs.getString(2));
                }
            }
        }
        return new EtatSecurite(0, null);
    }

    private void reinitialiserSecurite(Connection con, String role) throws SQLException {
        try (PreparedStatement ps = con.prepareStatement(
                "DELETE FROM ECOLE_SECURITE_CONNEXION WHERE role_cle = ?")) {
            ps.setString(1, role);
            ps.executeUpdate();
        }
    }

    private EcoleException enregistrerEchec(Connection con, String role, String messageBase) throws SQLException {
        Instant maintenant = Instant.now();
        EtatSecurite prec = lireSecurite(con, role);
        int echecs = prec.secondesRestantes(maintenant) > 0 ? prec.echecs : prec.echecs + 1;
        String bloqueIso = null;

        if (echecs >= MAX_ECHECS) {
            bloqueIso = maintenant.plus(DUREE_BLOCAGE).toString();
        }

        String sqlUpsert =
                "INSERT INTO ECOLE_SECURITE_CONNEXION(role_cle, echecs_consecutifs, bloque_jusqua_iso) "
                + "VALUES(?,?,?) "
                + "ON DUPLICATE KEY UPDATE echecs_consecutifs = VALUES(echecs_consecutifs), bloque_jusqua_iso = VALUES(bloque_jusqua_iso)";
        try (PreparedStatement ps = con.prepareStatement(sqlUpsert)) {
            ps.setString(1, role);
            ps.setInt(2, echecs);
            ps.setString(3, bloqueIso);
            ps.executeUpdate();
        }

        if (bloqueIso != null) {
            return new EcoleException(429, "Trop de tentatives. Accès bloqué pendant 1 minute.", 60);
        }
        int restants = MAX_ECHECS - echecs;
        return new EcoleException(
                401,
                messageBase + " (" + restants + " tentative" + (restants > 1 ? "s" : "") + " restante" + (restants > 1 ? "s" : "") + ").");
    }

    public int secondesBlocageRestantes(String roleBrut) {
        String role = normaliserRole(roleBrut);
        try (Connection con = ConnexionEcoleBd.ouvrir()) {
            EtatSecurite etat = lireSecurite(con, role);
            int sec = etat.secondesRestantes(Instant.now());
            if (sec == 0 && etat.bloqueJusquaIso != null) {
                reinitialiserSecurite(con, role);
            }
            return sec;
        } catch (EcoleException e) {
            throw e;
        } catch (Exception e) {
            throw new EcoleException(500, "Erreur base de données : " + e.getMessage());
        }
    }

    private CompteTrouve trouverParCode(Connection con, String codeComplet) throws SQLException {
        String cible = codeComplet.trim().toUpperCase();
        String[][] tables = {
            {"admin", "ECOLE_ADMINS"},
            {"enseignant", "ECOLE_ENSEIGNANTS"},
            {"etudiant", "ECOLE_ETUDIANTS"}
        };
        for (String[] t : tables) {
            String sql = "SELECT id, code_acces, prenom, nom, actif FROM " + t[1] + " WHERE code_acces = ?";
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setString(1, cible);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        return new CompteTrouve(
                                t[0],
                                rs.getString("id"),
                                rs.getString("code_acces"),
                                rs.getString("prenom"),
                                rs.getString("nom"),
                                rs.getInt("actif") == 1);
                    }
                }
            }
        }
        return null;
    }

    public SessionEcoleDto connecter(String roleBrut, String chiffres) {
        String role = normaliserRole(roleBrut);
        try (Connection con = ConnexionEcoleBd.ouvrir()) {
            Instant maintenant = Instant.now();
            EtatSecurite etat = lireSecurite(con, role);
            int blocage = etat.secondesRestantes(maintenant);
            if (blocage > 0) {
                throw new EcoleException(
                        429,
                        "Accès temporairement bloqué. Réessayez dans " + blocage + " s.",
                        blocage);
            }
            if (etat.bloqueJusquaIso != null) {
                reinitialiserSecurite(con, role);
            }

            if (!GenerateurCodeEcole.sontChiffresValides(chiffres)) {
                throw enregistrerEchec(
                        con,
                        role,
                        "Code invalide : saisissez 4 ou 5 chiffres après ESTEM-");
            }

            String codeComplet = GenerateurCodeEcole.construireCode(chiffres);
            CompteTrouve compte = trouverParCode(con, codeComplet);
            if (compte == null) {
                throw enregistrerEchec(con, role, "Code inconnu");
            }
            if (!compte.role.equals(role)) {
                throw enregistrerEchec(
                        con,
                        role,
                        "Ce code appartient à un autre rôle (" + libelleRole(compte.role) + ")");
            }
            if (!compte.actif) {
                throw enregistrerEchec(con, role, "Ce compte est désactivé");
            }

            reinitialiserSecurite(con, role);
            return new SessionEcoleDto(
                    compte.id,
                    compte.role,
                    compte.codeAcces,
                    compte.prenom,
                    compte.nom,
                    maintenant.toString());
        } catch (EcoleException e) {
            throw e;
        } catch (Exception e) {
            throw new EcoleException(500, "Erreur base de données : " + e.getMessage());
        }
    }
}
