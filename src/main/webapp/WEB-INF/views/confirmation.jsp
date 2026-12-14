
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>UniShop | Confirmation de commande</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/style.css?v=20261214">
</head>

<body>

    <!-- Navigation -->
    <header class="navbar">

        <div class="nav-container">

            <a class="brand"
               href="${pageContext.request.contextPath}/produits">

                <span class="brand-icon">U</span>
                UniShop

            </a>

            <nav class="nav-links">

                <a href="${pageContext.request.contextPath}/produits">
                    Accueil
                </a>

                <a href="${pageContext.request.contextPath}/produits">
                    Catalogue
                </a>

            </nav>

            <a class="nav-button"
               href="${pageContext.request.contextPath}/produits">
                Continuer les achats
            </a>

        </div>

    </header>


    <main>

        <!-- Bannière -->
        <section class="hero">

            <div class="hero-content">

                <span class="hero-label">
                    UNISHOP - COMMANDE
                </span>

                <h1>
                    Merci pour
                    <span>votre confiance !</span>
                </h1>

                <p>
                    Votre commande a bien été enregistrée.
                    Retrouvez ci-dessous les informations de confirmation.
                </p>

            </div>

        </section>


        <!-- Confirmation -->
        <section class="catalogue-section">

            <div class="detail">

                <div style="text-align: center;">

                    <div style="
                        width: 75px;
                        height: 75px;
                        margin: 0 auto 25px;
                        border-radius: 50%;
                        background: #e7f3e9;
                        color: #28734a;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 38px;
                        font-weight: bold;
                    ">
                        ✓
                    </div>

                    <span class="section-label">
                        CONFIRMATION
                    </span>

                    <h1 style="margin-top: 12px;">
                        Commande enregistrée !
                    </h1>

                    <p>
                        Merci
                        <strong>
                            <c:out value="${nomClient}"/>
                        </strong>,
                        votre commande a été enregistrée avec succès.
                    </p>

                </div>


                <!-- Numéro de commande -->
                <div style="
                    background: #f8f6f0;
                    border: 1px solid #e9e7df;
                    border-radius: 12px;
                    padding: 25px;
                    margin: 30px 0;
                    text-align: center;
                ">

                    <span class="price-label">
                        NUMÉRO DE COMMANDE
                    </span>

                    <h2 style="
                        color: #e98b45;
                        font-size: 32px;
                        margin: 12px 0;
                    ">
                        #<c:out value="${commandeId}"/>
                    </h2>

                    <p>
                        Le stock du produit a été mis à jour.
                    </p>

                </div>


                <!-- Bouton retour -->
                <div style="text-align: center;">

                    <a class="button"
                       href="${pageContext.request.contextPath}/produits">

                        ← Retour au catalogue

                    </a>

                </div>

            </div>

        </section>

    </main>


    <!-- Pied de page -->
    <footer class="footer">

        <div>

            <strong>UniShop</strong>

            <p>
                Votre boutique en ligne de produits informatiques.
            </p>

        </div>

        <p>
            © 2026 UniShop — Application pédagogique Servlets / JSP / JDBC.
        </p>

    </footer>

</body>

</html>
