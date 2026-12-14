
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>UniShop | Boutique en ligne</title>

    <!-- Chargement du nouveau CSS -->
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
                <a class="active"
                   href="${pageContext.request.contextPath}/produits">
                    Accueil
                </a>

                <a href="${pageContext.request.contextPath}/produits">
                    Catalogue
                </a>
            </nav>

            <a class="nav-button" href="#catalogue">
                Découvrir les produits
            </a>

        </div>
    </header>

    <main>

        <!-- Bannière principale -->
        <section class="hero">
            <div class="hero-content">

                <span class="hero-label">
                    BIENVENUE CHEZ UNISHOP
                </span>

                <h1>
                    Découvrez notre collection
                    <span>de produits</span>
                </h1>

                <p>
                    Retrouvez les meilleurs produits informatiques
                    et accessoires au meilleur prix.
                </p>

                <a class="hero-button" href="#catalogue">
                    Explorer le catalogue →
                </a>

            </div>
        </section>

        <!-- Catalogue -->
        <section class="catalogue-section" id="catalogue">

            <div class="section-heading">
                <div>
                    <span class="section-label">
                        NOTRE SÉLECTION
                    </span>

                    <h2>Nos produits</h2>

                    <p>
                        Découvrez les produits disponibles dans notre boutique.
                    </p>
                </div>

                <span class="product-count">
                    <c:out value="${produits.size()}"/> produits
                </span>
            </div>

            <!-- Recherche -->
            <form class="search"
                  action="${pageContext.request.contextPath}/recherche"
                  method="get">

                <div class="search-input">
                    <span>⌕</span>

                    <input
                        type="text"
                        id="q"
                        name="q"
                        value="${param.q}"
                        placeholder="Rechercher par nom ou catégorie..."
                        aria-label="Rechercher un produit">
                </div>

                <button type="submit">
                    Rechercher
                </button>

            </form>

            <!-- Liste des produits -->
            <div class="products">

                <c:forEach var="p" items="${produits}">

                    <article class="product">

                        <div class="product-top">

                            <span class="category">
                                <c:out value="${p.categorie}"/>
                            </span>

                            <span class="product-stock">
                                <c:choose>
                                    <c:when test="${p.stock > 0}">
                                        Disponible
                                    </c:when>
                                    <c:otherwise>
                                        Rupture de stock
                                    </c:otherwise>
                                </c:choose>
                            </span>

                        </div>

                        <!-- Illustration du produit -->
                        <div class="product-icon">
                            <span>▣</span>
                        </div>

                        <div class="product-info">

                            <h3>
                                <c:out value="${p.nom}"/>
                            </h3>

                            <p class="product-description">
                                <c:out value="${p.description}"/>
                            </p>

                            <div class="product-footer">

                                <div>
                                    <span class="price-label">
                                        Prix
                                    </span>

                                    <p class="price">
                                        <c:out value="${p.prix}"/>
                                        <span>TND</span>
                                    </p>
                                </div>

                                <a class="button"
                                   href="${pageContext.request.contextPath}/produit?id=${p.id}">
                                    Voir détails →
                                </a>

                            </div>

                            <p class="stock-info">
                                Stock disponible :
                                <strong>
                                    <c:out value="${p.stock}"/>
                                </strong>
                            </p>

                        </div>

                    </article>

                </c:forEach>

            </div>

            <!-- Catalogue vide -->
            <c:if test="${empty produits}">
                <div class="empty-state">
                    <h3>Aucun produit disponible</h3>

                    <p>
                        Notre catalogue ne contient actuellement aucun produit.
                    </p>
                </div>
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
