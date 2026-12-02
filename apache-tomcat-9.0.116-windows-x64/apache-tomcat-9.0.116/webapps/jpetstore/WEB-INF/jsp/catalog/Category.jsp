<%@ include file="../common/IncludeTop.jsp"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<meta charset="UTF-8">

<style>

/* HERO SECTION */
.category-hero {
    height: 300px;
    margin: 20px;
    border-radius: 20px;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;

    <c:choose>
        <c:when test="${actionBean.category.categoryId == 'DOGS'}">
            background: url('../images/slideshow 1.jpg') center/cover no-repeat;
        </c:when>
        <c:when test="${actionBean.category.categoryId == 'CATS'}">
            background: url('../images/slideshow2.jpg') center/cover no-repeat;
        </c:when>
        <c:when test="${actionBean.category.categoryId == 'BIRDS'}">
            background: url('../images/slideshow 3.jpg') center/cover no-repeat;
        </c:when>
        <c:otherwise>
            background: url('../images/banner.jpg') center/cover no-repeat;
        </c:otherwise>
    </c:choose>
}

.category-hero::after {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.6);
    border-radius: 20px;
}

.category-hero-content {
    position: relative;
    z-index: 2;
    color: white;
    text-align: center;
}

.category-hero h1 {
    font-size: 45px;
}

.category-hero p {
    font-size: 18px;
}

/* CONTAINER FIX */
#Catalog {
    width: 100%;
    max-width: 1200px;
    margin: auto;
}

/* GRID */
.product-container {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 25px;
    padding: 20px;
}

/* CARD */
.product-card {
    background: white;
    padding: 15px;
    border-radius: 15px;
    text-align: center;
    box-shadow: 0px 8px 20px rgba(0,0,0,0.1);
    transition: 0.3s;
}

.product-card:hover {
    transform: translateY(-10px) scale(1.03);
    box-shadow: 0px 15px 30px rgba(0,0,0,0.2);
}

.product-card img {
    width: 100%;
    height: 170px;
    object-fit: cover;
    border-radius: 12px;
}

.product-name {
    margin-top: 10px;
    font-weight: 600;
}

/* BUTTON */
.view-btn {
    display: inline-block;
    margin-top: 10px;
    padding: 8px 15px;
    background: #f0b400;
    color: white;
    border-radius: 20px;
    text-decoration: none;
}

/* BACK LINK */
#BackLink {
    text-align: right;
    margin: 20px;
}

</style>

<!-- HERO -->
<div class="category-hero">
    <div class="category-hero-content">
        <h1>${actionBean.category.name} </h1>
        <p>Find your perfect companion</p>
    </div>
</div>

<!-- BACK LINK -->
<div id="BackLink">
    <stripes:link beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean">
        Return to Main Menu
    </stripes:link>
</div>

<!-- PRODUCTS -->
<div id="Catalog">

<div class="product-container">

<c:forEach var="product" items="${actionBean.productList}">

    <div class="product-card">

        <stripes:link beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean"
                      event="viewProduct">
            <stripes:param name="productId" value="${product.productId}"/>

            <img src="/jpetstore/images/${product.productId}.jpg"
                 onerror="this.src='../images/banner.jpg'">
        </stripes:link>

        <div class="product-name">

            <c:choose>
                <c:when test="${product.productId == 'AV-SB-02'}">Budgerigar</c:when>
                <c:when test="${product.productId == 'AV-CB-01'}">Cockatiel</c:when>
                <c:when test="${product.productId == 'K9-BD-01'}">Labrador Retriever</c:when>
                <c:when test="${product.productId == 'K9-PO-02'}">Golden Retriever</c:when>
                <c:when test="${product.productId == 'K9-DL-01'}">German Shepherd</c:when>
                <c:when test="${product.productId == 'K9-RT-01'}">Pug</c:when>
                <c:when test="${product.productId == 'K9-RT-02'}">Beagle</c:when>
                <c:when test="${product.productId == 'K9-CW-01'}">Boxer</c:when>
                <c:when test="${product.productId == 'FL-DSH-01'}">Persian Cat</c:when>
                <c:when test="${product.productId == 'FL-DLH-02'}">Maine Coon</c:when>
                <c:otherwise>${product.name}</c:otherwise>
            </c:choose>

        </div>

        <a href="Catalog.action?viewProduct=&productId=${product.productId}" class="view-btn">
            View
        </a>

    </div>

</c:forEach>

</div>

</div>

<%@ include file="../common/IncludeBottom.jsp"%>