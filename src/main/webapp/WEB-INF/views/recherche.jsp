
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>UniShop | Résultats de recherche</title>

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
                Retour à la boutique
            </a>

        </div>

    </header>


    <main>

        <!-- Bannière -->
        <section class="hero">

            <div class="hero-content">

                <span class="hero-label">
                    UNISHOP - RECHERCHE
                </span>

                <h1>
                    Trouvez votre
                    <span>produit idéal</span>
                </h1>

                <p>
                    Recherchez facilement un produit par son nom
                    ou par sa catégorie.
                </p>

                <a class="hero-button"
                   href="${pageContext.request.contextPath}/produits">
                    ← Voir tous les produits
                </a>

            </div>

        </section>


        <!-- Résultats -->
        <section class="catalogue-section">

            <div class="section-heading">

                <div>

                    <span class="section-label">
                        RECHERCHE DE PRODUITS
                    </span>

                    <h2>Résultats de recherche</h2>

                    <p>
                        Retrouvez les produits correspondant à votre recherche.
                    </p>

                </div>

                <span class="product-count">
                    <c:out value="${produits.size()}"/> résultats
                </span>

            </div>


            <!-- Formulaire de recherche -->
            <form class="search"
                  action="${pageContext.request.contextPath}/recherche"
                  method="get">

                <div class="search-input">

                    <span>⌕</span>

                    <input
                        type="text"
                        id="q"
                        name="q"
                        value="<c:out value='${terme}'/>"
                        placeholder="Rechercher par nom ou catégorie..."
                        aria-label="Rechercher un produit">

                </div>

                <button type="submit">
                    Rechercher
                </button>

            </form>


            <!-- Terme recherché -->
            <p style="margin: 25px 0; color: #7b857e;">

                Résultats pour :

                <strong style="color: #25332c;">
                    « <c:out value="${terme}"/> »
                </strong>

            </p>


            <!-- Liste des résultats -->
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


            <!-- Aucun résultat -->
            <c:if test="${empty produits}">

                <div class="empty-state">

                    <h3>Aucun résultat trouvé</h3>

                    <p>
                        Aucun produit ne correspond à votre recherche.
                        Essayez un autre nom ou une autre catégorie.
                    </p>

                    <a class="button"
                       href="${pageContext.request.contextPath}/produits"
                       style="margin-top: 20px;">

                        Retour au catalogue

                    </a>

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
