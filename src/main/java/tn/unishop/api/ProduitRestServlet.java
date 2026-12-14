
package tn.unishop.api;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tn.unishop.model.Produit;
import tn.unishop.service.ProduitService;

@WebServlet("/api/produits")
public class ProduitRestServlet extends HttpServlet {

    private final ProduitService produitService = new ProduitService();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            String recherche = request.getParameter("recherche");

            List<Produit> produits;

            if (recherche == null || recherche.trim().isEmpty()) {
                produits = produitService.listerProduits();
            } else {
                produits = produitService.rechercherProduits(recherche);
            }

            response.setStatus(HttpServletResponse.SC_OK);
            response.getWriter().write(gson.toJson(produits));

        } catch (SQLException e) {

            response.setStatus(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR
            );

            response.getWriter().write(
                gson.toJson(Map.of(
                    "erreur", "Impossible de récupérer les produits."
                ))
            );

            getServletContext().log("Erreur API produits", e);
        }
    }
}
