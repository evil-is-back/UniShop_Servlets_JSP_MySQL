
package tn.unishop.service;

import java.sql.SQLException;

import tn.unishop.dao.CommandeDAO;

public class CommandeService {

    private final CommandeDAO commandeDAO;

    public CommandeService() {
        this.commandeDAO = new CommandeDAO();
    }

    public int enregistrerCommande(
            String nom,
            String email,
            int produitId,
            int quantite) throws SQLException {

        // Validation du nom
        if (nom == null || nom.isBlank()) {
            throw new IllegalArgumentException(
                "Le nom du client est obligatoire."
            );
        }

        // Validation de l'e-mail
        if (email == null ||
                !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            throw new IllegalArgumentException(
                "Adresse e-mail invalide."
            );
        }

        // Validation du produit
        if (produitId <= 0) {
            throw new IllegalArgumentException(
                "Identifiant du produit invalide."
            );
        }

        // Validation de la quantité
        if (quantite <= 0) {
            throw new IllegalArgumentException(
                "La quantité doit être supérieure à zéro."
            );
        }

        return commandeDAO.enregistrer(
            nom.trim(),
            email.trim(),
            produitId,
            quantite
        );
    }
}
