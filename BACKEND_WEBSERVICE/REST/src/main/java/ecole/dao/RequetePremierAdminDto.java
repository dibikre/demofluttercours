package ecole.dao;

/**
 * Requête de création du premier administrateur.
 */
public class RequetePremierAdminDto {

    private String prenom;
    private String nom;
    private String email;
    private String chiffresPersonnalises;

    public RequetePremierAdminDto() {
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

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getChiffresPersonnalises() {
        return chiffresPersonnalises;
    }

    public void setChiffresPersonnalises(String chiffresPersonnalises) {
        this.chiffresPersonnalises = chiffresPersonnalises;
    }
}
