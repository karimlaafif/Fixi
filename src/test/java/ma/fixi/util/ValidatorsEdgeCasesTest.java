package ma.fixi.util;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.math.BigDecimal;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Tests de validation des entrées (cas limites et cas d'erreur) de {@link Validators}.
 * Complète {@code ValidatorsTest}, qui couvre les cas nominaux.
 */
class ValidatorsEdgeCasesTest {

    // ---------- required ----------

    @Test
    @DisplayName("required : le message contient le libellé du champ")
    void requiredMessageContainsLabel() {
        assertEquals("Le nom est obligatoire.", Validators.required("", "Le nom"));
        assertEquals("Le titre est obligatoire.", Validators.required(null, "Le titre"));
    }

    @Test
    @DisplayName("required : tabulations et retours à la ligne comptent comme vide")
    void requiredTreatsWhitespaceAsEmpty() {
        assertNotNull(Validators.required("\t\n ", "Le nom"));
    }

    // ---------- e-mail ----------

    @Test
    @DisplayName("e-mail : messages distincts pour vide et pour format invalide")
    void emailMessages() {
        assertEquals("L'e-mail est obligatoire.", Validators.email(null));
        assertEquals("L'e-mail est obligatoire.", Validators.email("   "));
        assertTrue(Validators.email("abc").startsWith("Saisissez un e-mail valide"));
    }

    @Test
    @DisplayName("e-mail : formats invalides refusés")
    void emailInvalidFormats() {
        String[] invalid = {
                "client@fixi", "@fixi.ma", "client@@fixi.ma", "client@fixi..ma", "client fixi@fixi.ma",
                "client@fixi.m", "client@.ma", "client@fixi.ma.", "client@fixi,ma", "client@fixi.123"};
        for (String value : invalid) {
            assertNotNull(Validators.email(value), "devrait être refusé : " + value);
        }
    }

    @Test
    @DisplayName("e-mail : formats valides acceptés (majuscules, espaces autour, sous-domaines, +tag)")
    void emailValidFormats() {
        String[] valid = {"CLIENT@FIXI.MA", "  client@fixi.ma  ", "a.b-c_d+tag@sub.domaine.fixi.ma", "x@y.co"};
        for (String value : valid) {
            assertNull(Validators.email(value), "devrait être accepté : " + value);
        }
    }

    // ---------- téléphone ----------

    @Test
    @DisplayName("téléphone : préfixes 5, 6 et 7 acceptés en format local et international")
    void phoneValidPrefixes() {
        String[] valid = {"0512345678", "0612345678", "0712345678", "+212512345678", "+212612345678",
                "+212712345678", "06 12 34 56 78", "06.12.34.56.78", "06-12-34-56-78", "+212 6 12 34 56 78"};
        for (String value : valid) {
            assertNull(Validators.optionalMoroccanPhone(value), "devrait être accepté : " + value);
        }
    }

    @Test
    @DisplayName("téléphone : mauvais préfixe, mauvaise longueur ou caractères interdits refusés")
    void phoneInvalid() {
        String[] invalid = {"0812345678", "0412345678", "061234567", "06123456789", "+21261234567",
                "+2126123456789", "00212612345678", "+212 0612345678", "06abcdefgh", "(06)12345678", "+33612345678"};
        for (String value : invalid) {
            assertNotNull(Validators.optionalMoroccanPhone(value), "devrait être refusé : " + value);
        }
    }

    @Test
    @DisplayName("téléphone : une saisie blanche est considérée comme absente (facultatif)")
    void phoneBlankIsOptional() {
        assertNull(Validators.optionalMoroccanPhone("   "));
    }

    @Test
    @DisplayName("normalizePhone : retire espaces, points et tirets, accepte null")
    void normalizePhone() {
        assertNull(Validators.normalizePhone(null));
        assertEquals("+212612345678", Validators.normalizePhone("+212 6 12-34.56 78"));
        assertEquals("", Validators.normalizePhone("  - . "));
    }

    // ---------- mot de passe ----------

    @Test
    @DisplayName("mot de passe : null et vide donnent le message « obligatoire »")
    void passwordRequiredMessage() {
        assertEquals("Le mot de passe est obligatoire.", Validators.password(null));
        assertEquals("Le mot de passe est obligatoire.", Validators.password(""));
    }

    @Test
    @DisplayName("mot de passe : frontière à 7 / 8 caractères et espaces seuls refusés")
    void passwordBoundary() {
        assertNotNull(Validators.password("1234567"));
        assertNotNull(Validators.password("        "));
        assertNull(Validators.password("12345678"));
        assertTrue(Validators.password("1234567").contains(String.valueOf(Validators.MIN_PASSWORD_LENGTH)));
    }

    @Test
    @DisplayName("confirmation du mot de passe : sensible à la casse, null refusé")
    void passwordConfirmationEdgeCases() {
        assertNotNull(Validators.passwordConfirmation("Fixi1234", "fixi1234"));
        assertNotNull(Validators.passwordConfirmation(null, null));
        assertNotNull(Validators.passwordConfirmation("fixi1234", null));
        assertNotNull(Validators.passwordConfirmation("fixi1234", ""));
    }

    // ---------- montants ----------

    @Test
    @DisplayName("montant : formats français (espace, espace insécable, virgule)")
    void amountFrenchFormats() {
        assertEquals(new BigDecimal("1500"), Validators.parseAmount("1\u00a0500"));
        assertEquals(new BigDecimal("1500"), Validators.parseAmount("1\u202f500"));
        assertEquals(new BigDecimal("1500.50"), Validators.parseAmount(" 1 500,50 "));
        assertEquals(new BigDecimal("0.5"), Validators.parseAmount("0,5"));
        assertEquals(new BigDecimal("12.34"), Validators.parseAmount("12.34"));
    }

    @Test
    @DisplayName("montant : saisies invalides (y compris notation scientifique) renvoient null")
    void amountInvalidInputsReturnNull() {
        String[] invalid = {"", "   ", "abc", "12abc", "1,5,0", "--5", "12.345", "1 2 3,456", "€500", "1e3"};
        for (String value : invalid) {
            assertNull(Validators.parseAmount(value), "devrait être refusé : " + value);
        }
        assertNull(Validators.parseAmount(null));
    }

    @Test
    @DisplayName("montant facultatif : vide accepté, zéro, négatif et dépassement DECIMAL(12,2) refusés")
    void optionalAmountMessages() {
        assertNull(Validators.optionalAmount(null));
        assertNull(Validators.optionalAmount("  "));
        assertNull(Validators.optionalAmount("0,01"));
        assertNull(Validators.optionalAmount("9999999999.99"));
        assertEquals("Le montant doit être supérieur à 0.", Validators.optionalAmount("0"));
        assertEquals("Le montant doit être supérieur à 0.", Validators.optionalAmount("0,00"));
        assertEquals("Le montant doit être supérieur à 0.", Validators.optionalAmount("-1"));
        assertNotNull(Validators.optionalAmount("99999999999.99"));
        assertTrue(Validators.optionalAmount("abc").startsWith("Saisissez un montant en chiffres"));
        assertTrue(Validators.optionalAmount("12,345").startsWith("Saisissez un montant en chiffres"));
        assertTrue(Validators.optionalAmount("1e3").startsWith("Saisissez un montant en chiffres"));
    }
}