
package tn.unishop.api;

import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

import tn.unishop.model.Produit;
import tn.unishop.service.ProduitService;

@WebServlet("/api/produit")
public class ProduitDetailRestServlet extends HttpServlet {

    private final ProduitService produitService = new ProduitService();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            String idParam = request.getParameter("id");

            if (idParam == null || idParam.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write(
                    gson.toJson(Map.of("erreur", "L'identifiant est obligatoire."))
                );
                return;
            }

            int id;

            try {
                id = Integer.parseInt(idParam);
            } catch (NumberFormatException e) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write(
                    gson.toJson(Map.of("erreur", "Identifiant invalide."))
                );
                return;
            }

            Produit produit = produitService.trouverProduitParId(id)
                    .orElse(null);

            if (produit == null) {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.getWriter().write(
                    gson.toJson(Map.of("erreur", "Produit introuvable."))
                );
                return;
            }

            response.setStatus(HttpServletResponse.SC_OK);
            response.getWriter().write(gson.toJson(produit));

        } catch (IllegalArgumentException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write(
                gson.toJson(Map.of("erreur", e.getMessage()))
            );

        } catch (SQLException e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write(
                gson.toJson(Map.of("erreur", "Erreur lors de la récupération du produit."))
            );
            getServletContext().log("Erreur API détail produit", e);
        }
    }
}
