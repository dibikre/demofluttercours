package ecole.dao;

import java.security.SecureRandom;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Générateur cryptographiquement aléatoire et non séquentiel de codes ESTEM.
 */
public final class GenerateurCodeEcole {

    public static final String PREFIXE = "ESTEM-";
    private static final Pattern REGEX_CHIFFRES = Pattern.compile("^\\d{4,5}$");
    private static final SecureRandom RANDOM = new SecureRandom();

    private GenerateurCodeEcole() {
    }

    public static boolean sontChiffresValides(String chiffres) {
        if (chiffres == null) return false;
        return REGEX_CHIFFRES.matcher(chiffres.trim()).matches();
    }

    public static String construireCode(String chiffres) {
        return PREFIXE + chiffres.trim();
    }

    public static String genererCodeUnique(Set<String> existants) {
        for (int essai = 0; essai < 500; essai++) {
            boolean cinqChiffres = RANDOM.nextInt(10) >= 2;
            int numero = cinqChiffres
                    ? 10000 + RANDOM.nextInt(90000)
                    : 1000 + RANDOM.nextInt(9000);
            String candidat = PREFIXE + numero;
            if (!existants.contains(candidat)) {
                return candidat;
            }
        }
        for (int n = 10000; n <= 99999; n++) {
            String candidat = PREFIXE + n;
            if (!existants.contains(candidat)) {
                return candidat;
            }
        }
        throw new IllegalStateException("Aucun code ESTEM disponible.");
    }

    public static String genererId(String prefixe) {
        long ts = System.currentTimeMillis();
        int sel = RANDOM.nextInt(0xFFFFFF);
        return prefixe + "_" + Long.toString(ts, 36) + "_" + Integer.toString(sel, 36);
    }
}
