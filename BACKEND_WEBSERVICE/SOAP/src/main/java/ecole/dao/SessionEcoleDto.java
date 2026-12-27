package ecole.dao;

/**
 * DTO sérialisable XML représentant une session authentifiée.
 */
public class SessionEcoleDto {

    private String utilisateurId;
    private String role;
    private String codeAcces;
    private String prenom;
    private String nom;
    private String connecteLeIso;

    public SessionEcoleDto() {
    }

    public SessionEcoleDto(
            String utilisateurId,
            String role,
            String codeAcces,
            String prenom,
            String nom,
            String connecteLeIso) {
        this.utilisateurId = utilisateurId;
        this.role = role;
        this.codeAcces = codeAcces;
        this.prenom = prenom;
        this.nom = nom;
        this.connecteLeIso = connecteLeIso;
    }

    public String getUtilisateurId() {
        return utilisateurId;
    }

    public void setUtilisateurId(String utilisateurId) {
        this.utilisateurId = utilisateurId;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getCodeAcces() {
        return codeAcces;
    }

    public void setCodeAcces(String codeAcces) {
        this.codeAcces = codeAcces;
    }

    public String getPrenom() {
        return prenom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getConnecteLeIso() {
        return connecteLeIso;
    }

    public void setConnecteLeIso(String connecteLeIso) {
        this.connecteLeIso = connecteLeIso;
    }
}
