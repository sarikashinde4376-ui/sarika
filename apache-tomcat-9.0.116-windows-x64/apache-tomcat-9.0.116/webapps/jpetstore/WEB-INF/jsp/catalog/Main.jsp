<%@ include file="../common/IncludeTop.jsp"%>

<!-- Body ke end me (footer se pehle) -->
<c:if test="${sessionScope.accountBean != null && sessionScope.accountBean.authenticated}">
<div id="welcomeToast" style="position: fixed; top: 100px; right: 20px; background: linear-gradient(135deg, #fabff6, #1e1b21); color: white; padding: 20px 30px; border-radius: 15px; box-shadow: 0 15px 35px rgba(0,0,0,0.2); transform: translateX(400px); opacity: 0; transition: all 0.5s ease; z-index: 10000; max-width: 300px;">
    <div style="display: flex; align-items: center; gap: 15px;">
        <div style="font-size: 28px;"></div>
        <div>
            <div style="font-size: 20px; font-weight: 700; margin-bottom: 5px;">Welcome back!</div>
            <div style="font-size: 16px; opacity: 0.9;">${sessionScope.accountBean.account.firstName}</div>
        </div>
    </div>
</div>
<script>
setTimeout(() => {
    document.getElementById('welcomeToast').style.transform = 'translateX(0)';
    document.getElementById('welcomeToast').style.opacity = '1';
}, 500);
setTimeout(() => {
    document.getElementById('welcomeToast').style.transform = 'translateX(400px)';
    document.getElementById('welcomeToast').style.opacity = '0';
}, 5000);
</script>
</c:if>

<!--<div id="Main">
<div id="Sidebar">
<div id="SidebarContent"><stripes:link
	beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean"
	event="viewCategory">-->
	<!---<stripes:param name="categoryId" value="FISH" />
	<img src="../images/fish_icon.gif" />
</stripes:link> <br />
Saltwater, Freshwater <br />-->
<!--<stripes:link
	beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean"
	event="viewCategory">
	<stripes:param name="categoryId" value="DOGS" />
	<img src="../images/dogs_icon.gif" />
</stripes:link> <br />
Various Breeds <br />
<stripes:link
	beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean"
	event="viewCategory">
	<stripes:param name="categoryId" value="CATS" />
	<img src="../images/cats_icon.gif" />
</stripes:link> <br />
Various Breeds, Exotic Varieties <br />
<!---
<stripes:link
	beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean"
	event="viewCategory">
	<stripes:param name="categoryId" value="REPTILES" />
	<img src="../images/reptiles_icon.gif" />
</stripes:link> <br />
Lizards, Turtles, Snakes <br />-->
<!--<stripes:link
	beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean"
	event="viewCategory">
	<stripes:param name="categoryId" value="BIRDS" />
	<img src="../images/birds_icon.gif" />
</stripes:link> <br />
Exotic Varieties</div>
</div>-->

<!---<div id="MainImage">
<div id="MainImageContent">
  <map name="estoremap">
	<area alt="Birds" coords="72,2,280,250"
		href="Catalog.action?viewCategory=&categoryId=BIRDS" shape="RECT" />
	<area alt="Fish" coords="2,180,72,250"
		href="Catalog.action?viewCategory=&categoryId=FISH" shape="RECT" />
	<area alt="Dogs" coords="60,250,130,320"
		href="Catalog.action?viewCategory=&categoryId=DOGS" shape="RECT" />
	<area alt="Reptiles" coords="140,270,210,340"
		href="Catalog.action?viewCategory=&categoryId=REPTILES" shape="RECT" /
	<area alt="Cats" coords="225,240,295,310"
		href="Catalog.action?viewCategory=&categoryId=CATS" shape="RECT" />
	<area alt="Birds" coords="280,180,350,250"
		href="Catalog.action?viewCategory=&categoryId=BIRDS" shape="RECT" />
  </map> 
  <img height="355" src="../images/splash.gif" align="middle"
	usemap="#estoremap" width="350" /></div>
</div>

<div id="Separator">&nbsp;</div>

</div>/>-->



<!--<div class="card-container">

 <a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=DOGS" class="card">
    <img src="../images/dog.jpeg">
    <div class="card-title">For Dog</div>
  </a>

  <a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=CATS" class="card">
    <img src="../images/cat1.jpeg">
    <div class="card-title">For Cat</div>
  </a>

  <a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=BIRDS" class="card">
    <img src="../images/Bird1.jpeg">
    <div class="card-title">For Birds</div>
  </a>-->

  <!---<a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=FISH" class="card">
    <img src="../images/fish.jpeg">
    <div class="card-title">For Fish</div>
  </a>

</div>
<a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=FISH"></a>-->