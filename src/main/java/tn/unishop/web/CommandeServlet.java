
package tn.unishop.web;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tn.unishop.model.Produit;
import tn.unishop.service.CommandeService;
import tn.unishop.service.ProduitService;

@WebServlet("/commande")
public class CommandeServlet extends HttpServlet {

    private final ProduitService produitService = new ProduitService();
    private final CommandeService commandeService = new CommandeService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            Produit produit = produitService
                    .trouverProduitParId(id)
                    .orElse(null);

            if (produit == null) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Produit introuvable."
                );
                return;
            }

            request.setAttribute("produit", produit);

            request.getRequestDispatcher(
                "/WEB-INF/views/commande.jsp"
            ).forward(request, response);

        } catch (IllegalArgumentException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Identifiant du produit invalide."
            );

        } catch (SQLException e) {
            throw new ServletException(
                "Impossible de charger le produit.",
                e
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String nom = request.getParameter("nom");
            String email = request.getParameter("email");

            int produitId = Integer.parseInt(
                request.getParameter("produitId")
            );

            int quantite = Integer.parseInt(
                request.getParameter("quantite")
            );

            int commandeId = commandeService.enregistrerCommande(
                nom,
                email,
                produitId,
                quantite
            );

            request.setAttribute("commandeId", commandeId);

            request.getRequestDispatcher(
                "/WEB-INF/views/confirmation.jsp"
            ).forward(request, response);

        } catch (IllegalArgumentException e) {
            request.setAttribute("erreur", e.getMessage());

            request.getRequestDispatcher(
                "/WEB-INF/views/catalogue.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                "Impossible d'enregistrer la commande.",
                e
            );
        }
    }
}
