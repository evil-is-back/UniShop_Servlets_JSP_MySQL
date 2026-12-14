
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>UniShop | Passer une commande</title>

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

                <a class="active"
                   href="${pageContext.request.contextPath}/produits">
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

        <!-- Titre -->
        <section class="hero">

            <div class="hero-content">

                <span class="hero-label">
                    UNISHOP - COMMANDE
                </span>

                <h1>
                    Finalisez votre
                    <span>commande</span>
                </h1>

                <p>
                    Remplissez les informations ci-dessous
                    pour confirmer votre achat.
                </p>

                <a class="hero-button"
                   href="${pageContext.request.contextPath}/produits">
                    Retour au catalogue
                </a>

            </div>

        </section>


        <!-- Formulaire de commande -->
        <section class="catalogue-section">

            <div class="section-heading">

                <div>

                    <span class="section-label">
                        VOTRE ACHAT
                    </span>

                    <h2>Informations de commande</h2>

                    <p>
                        Vérifiez votre produit et renseignez vos coordonnées.
                    </p>

                </div>

            </div>


            <!-- Message d'erreur -->
            <c:if test="${not empty erreur}">

                <div class="error">
                    <c:out value="${erreur}"/>
                </div>

            </c:if>


            <c:if test="${not empty produit}">

                <section class="detail">

                    <!-- Produit sélectionné -->
                    <div class="product-top">

                        <span class="category">
                            <c:out value="${produit.categorie}"/>
                        </span>

                        <span class="product-stock">
                            Produit sélectionné
                        </span>

                    </div>


                    <div class="product-icon">
                        <span>▣</span>
                    </div>


                    <h2>
                        <c:out value="${produit.nom}"/>
                    </h2>


                    <p class="product-description">
                        <c:out value="${produit.description}"/>
                    </p>


                    <div class="product-footer">

                        <div>

                            <span class="price-label">
                                Prix unitaire
                            </span>

                            <p class="price">
                                <c:out value="${produit.prix}"/>
                                <span>TND</span>
                            </p>

                        </div>

                        <div>

                            <span class="price-label">
                                Stock disponible
                            </span>

                            <p class="price">
                                <c:out value="${produit.stock}"/>
                            </p>

                        </div>

                    </div>


                    <!-- Formulaire -->
                    <h3 style="margin-top: 30px; color: var(--dark);">
                        Vos informations
                    </h3>

                    <form action="${pageContext.request.contextPath}/commande"
                          method="post">

                        <input type="hidden"
                               name="produitId"
                               value="${produit.id}">


                        <label for="nom">
                            Nom complet
                        </label>

                        <input
                            id="nom"
                            name="nom"
                            type="text"
                            placeholder="Entrez votre nom complet"
                            maxlength="120"
                            required>


                        <label for="email">
                            Adresse e-mail
                        </label>

                        <input
                            id="email"
                            name="email"
                            type="email"
                            placeholder="exemple@email.com"
                            maxlength="180"
                            required>


                        <label for="quantite">
                            Quantité
                        </label>

                        <input
                            id="quantite"
                            name="quantite"
                            type="number"
                            min="1"
                            max="${produit.stock}"
                            value="1"
                            required>


                        <button type="submit"
                                style="width: 100%; margin-top: 20px;
                                       padding: 14px; background: var(--dark);
                                       color: white; border: none;
                                       border-radius: 7px; font-weight: 700;">

                            Confirmer la commande →

                        </button>

                    </form>

                </section>

            </c:if>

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
