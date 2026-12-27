package ecole.dao;

/**
 * Exception métier typée pour le service SOAP « Gestion d'école » ESTEM.
 */
public class EcoleException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    private final Integer secondesBlocage;

    public EcoleException(String message) {
        this(message, null);
    }

    public EcoleException(String message, Integer secondesBlocage) {
        super(message);
        this.secondesBlocage = secondesBlocage;
    }

    public Integer getSecondesBlocage() {
        return secondesBlocage;
    }
}
