<%@ include file="../common/IncludeTop.jsp"%>

<%-- Track login activity --%>
<c:if test="${not empty actionBean.account.username}">
  <sql:update dataSource="${dataSource}" var="result">
    INSERT INTO login_log (username) VALUES (?)
    <sql:param value="${actionBean.account.username}"/>
  </sql:update>
</c:if>

<div id="Content"><stripes:messages/></div>

<div id="BackLink">
  <stripes:link beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean">
    Return to Main Menu
  </stripes:link>
</div>

<div id="Catalog">

<h2>My Account</h2>

<table>
  <tr><td>
  Welcome <b><c:out value="${actionBean.account.firstName}"/>!</b>
  </td></tr>
</table>

<%@ include file="../common/IncludeBottom.jsp"%>