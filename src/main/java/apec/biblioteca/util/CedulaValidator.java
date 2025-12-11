package apec.biblioteca.util;

public class CedulaValidator {

    public static boolean validarCedula(String cedula) {
        if (cedula == null || cedula.isEmpty()) {
            return false;
        }

        int total = 0;
        String limpia = cedula.replace("-", "").trim();

        if (limpia.length() != 11) {
            return false;
        }

        int[] multiplicadores = {1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1};

        for (int i = 0; i < limpia.length(); i++) {
            if (!Character.isDigit(limpia.charAt(i))) {
                return false;
            }

            int digito = Character.getNumericValue(limpia.charAt(i)) * multiplicadores[i];

            if (digito < 10) {
                total += digito;
            } else {
                total += (digito / 10) + (digito % 10);
            }
        }

        return total % 10 == 0;
    }
}
