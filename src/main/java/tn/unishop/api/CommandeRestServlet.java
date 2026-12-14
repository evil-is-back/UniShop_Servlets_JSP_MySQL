
package tn.unishop.api;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tn.unishop.service.CommandeService;

@WebServlet("/api/commandes")
public class CommandeRestServlet extends HttpServlet {

    private final CommandeService commandeService = new CommandeService();
    private final Gson gson = new Gson();

    private static class CommandeRequest {
        String nom;
        String email;
        int produitId;
        int quantite;
    }

    private void envoyerErreur(
            HttpServletResponse response,
            int code,
            String message) throws IOException {

        response.setStatus(code);
        response.getWriter().write(
            gson.toJson(Map.of("erreur", message))
        );
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            CommandeRequest commande = gson.fromJson(
                request.getReader(),
                CommandeRequest.class
            );

            if (commande == null) {
                envoyerErreur(
                    response,
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Données manquantes."
                );
                return;
            }

            int commandeId = commandeService.enregistrerCommande(
                commande.nom,
                commande.email,
                commande.produitId,
                commande.quantite
            );

            response.setStatus(HttpServletResponse.SC_CREATED);

            response.getWriter().write(
                gson.toJson(Map.of(
                    "message", "Commande enregistrée avec succès.",
                    "commandeId", commandeId
                ))
            );

        } catch (JsonSyntaxException e) {

            envoyerErreur(
                response,
                HttpServletResponse.SC_BAD_REQUEST,
                "Format JSON invalide."
            );

        } catch (IllegalArgumentException e) {

            envoyerErreur(
                response,
                HttpServletResponse.SC_BAD_REQUEST,
                e.getMessage()
            );

        } catch (SQLException e) {

            String message = e.getMessage() == null
                    ? ""
                    : e.getMessage().toLowerCase();

            if (message.contains("produit introuvable")) {

                envoyerErreur(
                    response,
                    HttpServletResponse.SC_NOT_FOUND,
                    "Produit introuvable."
                );

            } else if (message.contains("stock insuffisant")
                    || message.contains("stock a changé")) {

                envoyerErreur(
                    response,
                    HttpServletResponse.SC_CONFLICT,
                    "Stock insuffisant ou modifié. Veuillez réessayer."
                );

            } else {

                getServletContext().log(
                    "Erreur API création commande",
                    e
                );

                envoyerErreur(
                    response,
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Erreur interne lors de l'enregistrement de la commande."
                );
            }
        }
    }
}
