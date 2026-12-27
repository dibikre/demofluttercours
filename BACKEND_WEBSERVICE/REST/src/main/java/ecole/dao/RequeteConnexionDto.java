package ecole.dao;

/**
 * Requête de connexion par rôle et chiffres du code ESTEM.
 */
public class RequeteConnexionDto {

    private String role;
    private String chiffres;

    public RequeteConnexionDto() {
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getChiffres() {
        return chiffres;
    }

    public void setChiffres(String chiffres) {
        this.chiffres = chiffres;
    }
}
