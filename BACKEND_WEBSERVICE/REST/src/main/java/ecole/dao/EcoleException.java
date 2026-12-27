package ecole.dao;

/**
 * Exception métier typée pour le module « Gestion d'école » ESTEM.
 */
public class EcoleException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    private final int statutHttp;
    private final Integer secondesBlocage;

    public EcoleException(int statutHttp, String message) {
        this(statutHttp, message, null);
    }

    public EcoleException(int statutHttp, String message, Integer secondesBlocage) {
        super(message);
        this.statutHttp = statutHttp;
        this.secondesBlocage = secondesBlocage;
    }

    public int getStatutHttp() {
        return statutHttp;
    }

    public Integer getSecondesBlocage() {
        return secondesBlocage;
    }
}
