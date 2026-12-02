<%@ include file="../common/IncludeTop.jsp"%>

<style>
.product-box {
    max-width: 650px;
    margin: 30px auto;
    background: #fff;
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
}

.product-title {
    text-align: center;
    font-size: 26px;
    font-weight: bold;
    margin-bottom: 15px;
}

.product-img {
    width: 220px;
    border-radius: 15px;
    display: block;
    margin: 10px auto 20px auto;
}

.product-table {
    width: 100%;
    border-collapse: collapse;
}

.product-table th {
    background: #f3f3f3;
    padding: 10px;
}

.product-table td {
    padding: 10px;
    text-align: center;
}

.product-table tr:hover {
    background: #f9f9f9;
}

.add-btn {
    background: #ff9b77;
    color: white;
    padding: 8px 12px;
    border-radius: 10px;
    text-decoration: none;
    transition: 0.3s;
}

</style>

<div id="BackLink">
    <stripes:link
        beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean"
        event="viewCategory">
        <stripes:param name="categoryId"
            value="${actionBean.product.categoryId}" />
         Return to ${actionBean.product.categoryId}
    </stripes:link>
</div>

<div id="Catalog">

<div class="product-box">

    <div class="product-title">
         ${actionBean.product.name}
    </div>

    <!-- Product Image -->
    <img class="product-img"
         src="/jpetstore/images/${actionBean.product.productId}.jpg">

    <table class="product-table">

        <tr>
            <th>Item ID</th>
            <th>Description</th>
            <th>Price</th>
            <th></th>
        </tr>

        <c:forEach var="item" items="${actionBean.itemList}">

            <tr>
                <td>
                    <stripes:link
                        beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean"
                        event="viewItem">
                        <stripes:param name="itemId" value="${item.itemId}" />
                        ${item.itemId}
                    </stripes:link>
                </td>

                <td style="text-align:left;">
                    <strong>${item.attribute2}</strong>  ${item.attribute1}<br/>
                    <span style="color:#666; font-size:12px;">
                         ${item.attribute3}   ${item.attribute4}<br/>
                         ${item.attribute5}
                    </span>
                </td>

                <td>
                    <strong style="color:#18371a; font-size:16px;">Rs<fmt:formatNumber value="${item.listPrice}" pattern="#,##0"/></strong>
                </td>

                <td>
                    <stripes:link
                        beanclass="org.mybatis.jpetstore.web.actions.CartActionBean"
                        event="addItemToCart">
                        <stripes:param name="workingItemId" value="${item.itemId}" />
                        <span class="add-btn"> Adopt</span>
                    </stripes:link>
                </td>
            </tr>

        </c:forEach>

    </table>

</div>

</div>

<%@ include file="../common/IncludeBottom.jsp"%>