
package tn.unishop.service;

import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

import tn.unishop.dao.ProduitDAO;
import tn.unishop.model.Produit;

public class ProduitService {

    private final ProduitDAO produitDAO;

    public ProduitService() {
        this.produitDAO = new ProduitDAO();
    }

    public List<Produit> listerProduits() throws SQLException {
        return produitDAO.lister();
    }

    public List<Produit> rechercherProduits(String terme) throws SQLException {
        if (terme == null || terme.trim().isEmpty()) {
            return produitDAO.lister();
        }

        return produitDAO.rechercher(terme.trim());
    }

    public Optional<Produit> trouverProduitParId(int id) throws SQLException {
        if (id <= 0) {
            throw new IllegalArgumentException("Identifiant invalide.");
        }

        return produitDAO.trouverParId(id);
    }
}
