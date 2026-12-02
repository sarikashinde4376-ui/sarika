<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="stripes" uri="http://stripes.sourceforge.net/stripes.tld"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="StyleSheet" href="../css/jpetstore.css" type="text/css" media="screen" />
    <title>🐾 Paws and Claws - Find Your Perfect Companion</title>
    <meta content="text/html; charset=windows-1252" http-equiv="Content-Type" />
    <meta http-equiv="Cache-Control" content="max-age=0" />
    <meta http-equiv="Cache-Control" content="no-cache" />
    <meta http-equiv="expires" content="0" />
    <meta http-equiv="Expires" content="Tue, 01 Jan 1980 1:00:00 GMT" />
    <meta http-equiv="Pragma" content="no-cache" />
    
    <!-- NEW STYLING - BASE CODE SAME -->
    <style>
        #SearchContent input[type="text"]{
    padding:8px 12px;
    border-radius:8px;
    border:none;
}

#SearchContent input[type="submit"]{
    padding:8px 15px;
    border:none;
    border-radius:8px;
    background:#f4b400;
    color:white;
    font-weight:bold;
    cursor:pointer;
}
    .modern-hero { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
    .hero-slideshow { 
        height: 500px; position: relative; border-radius: 20px; overflow: hidden; 
        box-shadow: 0 25px 50px rgba(0,0,0,0.3); margin-bottom: 60px;
    }
    .hero-slide { position: absolute; top: 0; left: 0; width: 100%; height: 100%; display: none; }
    .hero-slide.active { display: block !important; }
    .hero-slide img { width: 100%; height: 100%; object-fit: cover; }
    .hero-overlay { 
        position: absolute; bottom: 0; left: 0; right: 0; 
        background: linear-gradient(transparent, rgba(0,0,0,0.9)); padding: 60px 40px 40px; color: white; 
    }
    .hero-title { font-size: 48px; font-weight: bold; margin: 0 0 15px 0; }
    .hero-desc { font-size: 20px; margin: 0 0 25px 0; }
    .hero-btn { 
        display: inline-block; padding: 15px 35px; background: linear-gradient(135deg, #f0b400, #ff8c00); 
        color: white; text-decoration: none; border-radius: 30px; font-weight: 600; 
    }
    .hero-prev, .hero-next { 
        position: absolute; top: 50%; transform: translateY(-50%); width: 50px; height: 50px; 
        background: rgba(255,255,255,0.3); color: white; text-align: center; line-height: 50px; 
        font-size: 22px; cursor: pointer; border-radius: 50%; 
    }
    .hero-prev { left: 20px; } .hero-next { right: 20px; }
    .hero-dots { position: absolute; bottom: 20px; width: 100%; text-align: center; }
    .hero-dot { display: inline-block; width: 12px; height: 12px; margin: 0 5px; background: rgba(255,255,255,0.5); border-radius: 50%; cursor: pointer; }
    .hero-dot.active { background: #f0b400; }
    
    /* Adoption Section */
    .adoption-section { 
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); 
        color: white; padding: 60px 20px; text-align: center; border-radius: 20px; 
        margin: 60px 20px; box-shadow: 0 20px 40px rgba(0,0,0,0.2);
    }
    
    /* Steps */
    .steps-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 40px; margin: 60px 20px; }
    .step-box { text-align: center; padding: 40px 30px; background: white; border-radius: 20px; box-shadow: 0 15px 35px rgba(0,0,0,0.1); border-top: 5px solid #f0b400; }
    .step-number { width: 80px; height: 80px; background: linear-gradient(135deg, #f0b400, #ff8c00); color: white; border-radius: 50%; line-height: 80px; font-size: 32px; font-weight: bold; margin: 0 auto 25px; }
    
    /* Categories */
    .cat-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(350px, 1fr)); gap: 30px; margin: 60px 20px; }
    .cat-card { position: relative; height: 400px; border-radius: 20px; overflow: hidden; box-shadow: 0 20px 40px rgba(0,0,0,0.15); cursor: pointer; }
    .cat-card:hover { transform: translateY(-15px); box-shadow: 0 30px 60px rgba(0,0,0,0.25); }
    .cat-img { width: 100%; height: 100%; object-fit: cover; }
    .cat-overlay { position: absolute; bottom: 0; left: 0; right: 0; background: linear-gradient(transparent, rgba(0,0,0,0.95)); padding: 40px 30px 30px; color: white; }
    .cat-icon { font-size: 48px; margin-bottom: 15px; }
    .cat-title { font-size: 32px; font-weight: 700; margin: 0 0 10px 0; }
    
    @media (max-width: 768px) { .hero-slideshow { height: 350px; } .hero-title { font-size: 32px; } }
    </style>
</head>

<body>
    <!-- YOUR ORIGINAL NAVBAR - UNCHANGED -->
    <div style="background:#2c2c2c; 
            padding:30px 40px; 
            display:flex; 
            align-items:center; 
            justify-content:space-between; 
            border-radius:20px; 
            margin:20px;
            position:relative;
            overflow:visible;">

        <!-- LOGO -->
    <div style="
        position:absolute;
        top:-30px;
        left: -150px;
        z-index:1000;">
        
        <a href="/jpetstore/actions/Catalog.action">
            <img src="../images/logo-topbar.gif"
                 style="
                 height:195px;
                 width:auto;
                 filter:drop-shadow(0px 8px 20px rgba(0,0,0,0.35));">
        </a>
    </div>



        <div id="SearchContent" style="margin-left:280px;"><stripes:form beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean">
            <stripes:text name="keyword" size="14" />
            <stripes:submit name="searchProducts" value="Search"  />
        </stripes:form></div>


        <div style="display:flex; gap:30px; align-items:center;">
            <a href="/jpetstore/actions/Catalog.action" style="color:white; text-decoration:none;">Home</a>
            <a href="../about.html" style="color:white; text-decoration:none;">About Us</a>
            <a href="../contact.html" style="color:white; text-decoration:none;">Contact Us</a>
            <a href="../help.html" style="color:white; text-decoration:none;">Help</a>
            <c:if test="${sessionScope.accountBean == null}">
                <a href="/jpetstore/actions/Account.action?signonForm=" style="color:#f0b400;">Login</a>
            </c:if>
            <c:if test="${sessionScope.accountBean != null}">
                <a href="/jpetstore/actions/Order.action?listOrders=" style="color:#f0b400;">My Orders</a>
                <a href="/jpetstore/actions/Account.action?signoff=" style="color:#f0b400;">Logout</a>
            </c:if>
        </div>
    </div>

    <!-- NEW MODERN HERO SECTION - BASE CODE SAME, LOOK CHANGED -->
    <c:if test="${param.viewCategory == null 
             && param.viewProduct == null 
             && param.addItemToCart == null 
             && param.viewCart == null
             && param.newOrderForm == null
             && param.newOrder == null
             && param.confirmed == null
             && param.listOrders == null
             && param.signonForm == null
             && param.signoff == null
             && param.newAccountForm == null}">
        
        <!-- 1. SLIDESHOW -->
        <div class="modern-hero">
            <div class="hero-slideshow">
                <div class="hero-slide active">
                    <img src="../images/slideshow 1.jpg" alt="Dogs" onerror="this.src='../images/banner.jpg'">
                    <div class="hero-overlay">
                        <h2 class="hero-title">🐶 Perfect Puppies</h2>
                        <p class="hero-desc">Healthy & ready for love</p>
                        <a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=DOGS" class="hero-btn">Shop Dogs</a>
                    </div>
                </div>
                <div class="hero-slide">
                    <img src="../images/slideshow2.jpg" alt="Cats" onerror="this.src='../images/banner.jpg'">
                    <div class="hero-overlay">
                        <h2 class="hero-title">🐱 Adorable Kitties</h2>
                        <p class="hero-desc">Purebred & playful</p>
                        <a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=CATS" class="hero-btn">Shop Cats</a>
                    </div>
                </div>
                <div class="hero-slide">
                    <img src="../images/slideshow 3.jpg" alt="Birds" onerror="this.src='../images/banner.jpg'">
                    <div class="hero-overlay">
                        <h2 class="hero-title">🐦 Colorful Birds</h2>
                        <p class="hero-desc">Vibrant & musical</p>
                        <a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=BIRDS" class="hero-btn">Shop Birds</a>
                    </div>
                </div>
                <div class="hero-prev" onclick="plusSlide(-1)">❮</div>
                <div class="hero-next" onclick="plusSlide(1)">❯</div>
                <div class="hero-dots">
                    <span class="hero-dot active" onclick="currentSlide(1)"></span>
                    <span class="hero-dot" onclick="currentSlide(2)"></span>
                    <span class="hero-dot" onclick="currentSlide(3)"></span>
                </div>
            </div>
        </div>

        <!-- 2. ADOPTION HERO -->
        <div class="adoption-section">
            <h2 style="font-size:36px;color:#0e0e0e; margin:0 0 20px 0;">We have friends waiting to meet you 🐾</h2>
            <p style="font-size:20px; max-width:800px; margin:0 auto 40px;">
                Paws & Claws finds perfect pet matches! First step: View pets, then meet them!
            </p>
        </div>

        <!-- 3. STEPS -->
        <div class="steps-grid">
            <div class="step-box">
                <div class="step-number">1</div>
                <h3 style="font-size:24px; margin:0 0 15px 0;">Browse Pets</h3>
                <p style="color:#666;">View dogs, cats, birds. Find your match!</p>
            </div>
            <div class="step-box">
                <div class="step-number">2</div>
                <h3 style="font-size:24px; margin:0 0 15px 0;">Visit Us</h3>
                <p style="color:#666;">Meet your favorites in person!</p>
            </div>
            <div class="step-box">
                <div class="step-number">3</div>
                <h3 style="font-size:24px; margin:0 0 15px 0;">Take Home</h3>
                <p style="color:#666;">Simple process, home today!</p>
            </div>
        </div>

        <!-- 4. CATEGORIES -->
        <div class="modern-hero">
            <h2 style="text-align:center; font-size:40px; margin:40px 0 20px 0;">Available Pets</h2>
            <div class="cat-grid">
                <div class="cat-card" onclick="window.location='/jpetstore/actions/Catalog.action?viewCategory=&categoryId=DOGS'">
                    <img src="../images/slideshow 1.jpg" class="cat-img" onerror="this.src='../images/banner.jpg'">
                    <div class="cat-overlay">
                        <div class="cat-icon">🐶</div>
                        <h3 class="cat-title">Dogs</h3>
                        <p style="font-size:18px;"> 6 Available</p>
                    </div>
                </div>
                <div class="cat-card" onclick="window.location='/jpetstore/actions/Catalog.action?viewCategory=&categoryId=CATS'">
                    <img src="../images/slideshow2.jpg" class="cat-img" onerror="this.src='../images/banner.jpg'">
                    <div class="cat-overlay">
                        <div class="cat-icon">🐱</div>
                        <h3 class="cat-title">Cats</h3>
                        <p style="font-size:18px;">8 Available</p>
                    </div>
                </div>
                <div class="cat-card" onclick="window.location='/jpetstore/actions/Catalog.action?viewCategory=&categoryId=BIRDS'">
                    <img src="../images/slideshow 3.jpg" class="cat-img" onerror="this.src='../images/banner.jpg'">
                    <div class="cat-overlay">
                        <div class="cat-icon">🐦</div>
                        <h3 class="cat-title">Birds</h3>
                        <p style="font-size:18px;">5 Available</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- SLIDESHOW JS -->
        <script>
        let slideIndex = 1;
        showSlides(slideIndex);
        function plusSlide(n) { showSlides(slideIndex += n); }
        function currentSlide(n) { showSlides(slideIndex = n); }
        function showSlides(n) {
            let i, slides = document.getElementsByClassName("hero-slide"), dots = document.getElementsByClassName("hero-dot");
            if (n > slides.length) {slideIndex = 1}
            if (n < 1) {slideIndex = slides.length}
            for (i = 0; i < slides.length; i++) { slides[i].style.display = "none"; }
            for (i = 0; i < dots.length; i++) { dots[i].className = dots[i].className.replace(" active", ""); }
            slides[slideIndex-1].style.display = "block";
            dots[slideIndex-1].className += " active";
        }
        setInterval(() => plusSlide(1), 4000);
        </script>
    </c:if>






    
<!-- =====================================================
     THEZOOPETS.COM STYLE ATTRACTIVE FOOTER
     ===================================================== -->
     <%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
     <c:if test="${param.viewCategory == null 
         && param.viewProduct == null 
         && param.addItemToCart == null 
         && param.viewCart == null
         && param.newOrderForm == null
         && param.newOrder == null
         && param.confirmed == null
         && param.listOrders == null
         && param.signonForm == null
         && param.signoff == null
         && param.newAccountForm == null}">
    
    <!-- YOUR FOOTER CODE -->
    

<footer style="background: linear-gradient(135deg, #1a1a1a 0%, #2d2d2d 100%); color: white; padding: 80px 20px 40px; margin-top: 100px;">
    <div style="max-width: 1200px; margin: 0 auto;">
        
        <!-- Top Footer Links -->
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 40px; margin-bottom: 50px;">
            
            <!-- Logo & Description -->
            <div>
                <a href="/jpetstore/actions/Catalog.action" style="display: block; margin-bottom: 20px;">
                    <img src="../images/logo-topbar.gif" style="height: 50px; filter: brightness(0) invert(1);">
                </a>
                <p style="font-size: 16px; line-height: 1.6; opacity: 0.8; max-width: 280px;">
                    Your trusted pet store for healthy, happy pets. 
                    Find your perfect companion today! 🐾
                </p>
            </div>
            
            <!-- Quick Links -->
            <div>
                <h3 style="font-size: 20px; font-weight: 700; margin-bottom: 25px; color: #f0b400;">Quick Links</h3>
                <ul style="list-style: none; padding: 0;">
                    <li><a href="/jpetstore/actions/Catalog.action" style="color: white; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; opacity: 0.9; transition: opacity 0.3s;">🏠 Home</a></li>
                    <li><a href="../about.html" style="color: white; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; opacity: 0.9; transition: opacity 0.3s;">📖 About Us</a></li>
                    <li><a href="../contact.html" style="color: white; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; opacity: 0.9; transition: opacity 0.3s;">📧 Contact</a></li>
                    <li><a href="../help.html" style="color: white; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; opacity: 0.9; transition: opacity 0.3s;">❓ Help</a></li>
                </ul>
            </div>
            
            <!-- Account Links (Login based) -->
            <div>
                <h3 style="font-size: 20px; font-weight: 700; margin-bottom: 25px; color: #f0b400;">Account</h3>
                <c:if test="${sessionScope.accountBean == null}">
                    <ul style="list-style: none; padding: 0;">
                        <li><a href="/jpetstore/actions/Account.action?signonForm=" style="color: #f0b400; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; font-weight: 600;">🔐 Login</a></li>
                        <li><a href="/jpetstore/actions/Account.action?newAccountForm=" style="color: white; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; opacity: 0.9;">➕ New Account</a></li>
                    </ul>
                </c:if>
                <c:if test="${sessionScope.accountBean != null}">
                    <ul style="list-style: none; padding: 0;">
                        <li><a href="/jpetstore/actions/Order.action?listOrders=" style="color: #f0b400; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; font-weight: 600;">📋 My Orders</a></li>
                        <li><a href="/jpetstore/actions/Account.action?editAccountForm=" style="color: white; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; opacity: 0.9;">👤 My Account</a></li>
                        <li><a href="/jpetstore/actions/Account.action?signoff=" style="color: #ff6b6b; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; font-weight: 600;">🚪 Logout</a></li>
                    </ul>
                </c:if>
            </div>
            
            <!-- Categories -->
            <div>
                <h3 style="font-size: 20px; font-weight: 700; margin-bottom: 25px; color: #f0b400;">Shop by Pet</h3>
                <ul style="list-style: none; padding: 0;">
                    <li><a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=DOGS" style="color: white; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; opacity: 0.9;">🐶 Dogs</a></li>
                    <li><a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=CATS" style="color: white; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; opacity: 0.9;">🐱 Cats</a></li>
                    <li><a href="/jpetstore/actions/Catalog.action?viewCategory=&categoryId=BIRDS" style="color: white; text-decoration: none; font-size: 16px; display: block; padding: 8px 0; opacity: 0.9;">🐦 Birds</a></li>
                </ul>
            </div>
            
        </div>
        
        <!-- Bottom Bar -->
        <div style="border-top: 1px solid #444; padding-top: 40px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 20px;">
            <p style="margin: 0; opacity: 0.7; font-size: 14px;">© 2024 Paws & Claws. All rights reserved. 🐾</p>
            <div style="display: flex; gap: 20px;">
                <a href="../webapps/jpetstore/privacy.jsp" style="color: #f0b400; text-decoration: none; font-size: 14px; opacity: 0.9;">Privacy Policy</a>
                <a href="../webapps/jpetstore/terms.html" style="color: #f0b400; text-decoration: none; font-size: 14px; opacity: 0.9;">Terms of Service</a>
            </div>
        </div>
        
    </div>
</footer>
</c:if>
<style>
footer a:hover { opacity: 1 !important; transform: translateX(5px); }
footer ul li { transition: all 0.3s ease; }
footer ul li:hover { transform: translateX(8px); }
@media (max-width: 768px) {
    footer { padding: 60px 20px 30px !important; }
    footer h3 { font-size: 18px !important; }
}
</style>



    <!-- YOUR ORIGINAL COMMENTED CODE - UNCHANGED -->
    <!--<div id="Header"> ... (sab same rakh) -->
</body>
</html>