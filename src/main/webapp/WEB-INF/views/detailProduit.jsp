
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>UniShop | Détail produit</title>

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

        <!-- Bannière -->
        <section class="hero">

            <div class="hero-content">

                <span class="hero-label">
                    UNISHOP - NOS PRODUITS
                </span>

                <h1>
                    Découvrez les
                    <span>détails du produit</span>
                </h1>

                <p>
                    Retrouvez toutes les informations
                    concernant votre produit sélectionné.
                </p>

                <a class="hero-button"
                   href="${pageContext.request.contextPath}/produits">
                    ← Retour au catalogue
                </a>

            </div>

        </section>


        <!-- Détail du produit -->
        <section class="catalogue-section">

            <div class="section-heading">

                <div>

                    <span class="section-label">
                        INFORMATIONS DU PRODUIT
                    </span>

                    <h2>Détail du produit</h2>

                    <p>
                        Consultez les caractéristiques et la disponibilité.
                    </p>

                </div>

            </div>


            <section class="detail">

                <!-- Catégorie et disponibilité -->
                <div class="product-top">

                    <span class="category">
                        <c:out value="${produit.categorie}"/>
                    </span>

                    <span class="product-stock">

                        <c:choose>

                            <c:when test="${produit.stock gt 0}">
                                Disponible
                            </c:when>

                            <c:otherwise>
                                Rupture de stock
                            </c:otherwise>

                        </c:choose>

                    </span>

                </div>


                <!-- Illustration -->
                <div class="product-icon">
                    <span>▣</span>
                </div>


                <!-- Informations -->
                <div class="product-info">

                    <h2>
                        <c:out value="${produit.nom}"/>
                    </h2>

                    <p class="product-description">
                        <c:out value="${produit.description}"/>
                    </p>


                    <!-- Prix et stock -->
                    <div class="product-footer">

                        <div>

                            <span class="price-label">
                                Prix du produit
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


                    <!-- Action -->
                    <div style="margin-top: 25px;">

                        <c:choose>

                            <c:when test="${produit.stock gt 0}">

                                <a class="button"
                                   href="${pageContext.request.contextPath}/commande?id=${produit.id}">

                                    Commander maintenant →

                                </a>

                            </c:when>

                            <c:otherwise>

                                <div class="error">
                                    Ce produit est actuellement indisponible.
                                </div>

                                <a class="button"
                                   href="${pageContext.request.contextPath}/produits">

                                    Retour au catalogue

                                </a>

                            </c:otherwise>

                        </c:choose>

                    </div>

                </div>

            </section>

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
