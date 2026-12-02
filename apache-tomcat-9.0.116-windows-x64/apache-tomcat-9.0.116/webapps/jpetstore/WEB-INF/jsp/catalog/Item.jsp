<%@ include file="../common/IncludeTop.jsp"%>

<style>
.pet-detail-container {
    max-width: 900px;
    margin: 20px auto;
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.1);
    overflow: hidden;
}
.pet-header {
    background: linear-gradient(135deg, #18371a 0%, #2d5a3d 100%);
    color: white;
    padding: 25px 30px;
}
.pet-title {
    font-size: 28px;
    margin: 0 0 10px 0;
}
.pet-breed {
    font-size: 18px;
    opacity: 0.9;
}
.pet-main {
    display: flex;
    flex-wrap: wrap;
    padding: 30px;
    gap: 30px;
}
.pet-image-section {
    flex: 1;
    min-width: 300px;
}
.pet-image {
    width: 100%;
    height: 350px;
    object-fit: cover;
    border-radius: 10px;
    background: #f5f5f5;
}
.pet-info-section {
    flex: 1;
    min-width: 300px;
}
.info-card {
    background: #f9f9f9;
    padding: 20px;
    border-radius: 10px;
    margin-bottom: 20px;
}
.info-row {
    display: flex;
    justify-content: space-between;
    padding: 12px 0;
    border-bottom: 1px solid #eee;
}
.info-label {
    font-weight: 600;
    color: #555;
}
.info-value {
    color: #18371a;
    font-weight: 500;
}
.price-section {
    background: #fff8e7;
    padding: 20px;
    border-radius: 10px;
    border: 2px solid #f0b400;
    margin: 20px 0;
}
.price-label {
    font-size: 14px;
    color: #666;
    margin-bottom: 5px;
}
.price-amount {
    font-size: 32px;
    font-weight: bold;
    color: #18371a;
}
.price-range {
    font-size: 14px;
    color: #666;
    margin-top: 5px;
}
.adopt-btn {
    display: inline-block;
    width: 100%;
    padding: 18px 30px;
    background: linear-gradient(135deg, #f0b400 0%, #e6a300 100%);
    color: #18371a;
    text-align: center;
    text-decoration: none;
    font-size: 20px;
    font-weight: bold;
    border-radius: 10px;
    border: none;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
}
.adopt-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(240, 180, 0, 0.4);
}
.reviews-section {
    padding: 25px 30px;
    background: #fafafa;
    border-top: 1px solid #eee;
}
.review-card {
    background: white;
    padding: 15px;
    border-radius: 8px;
    margin-bottom: 15px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.05);
}
.review-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 10px;
}
.reviewer-name {
    font-weight: 600;
    color: #333;
}
.stars {
    color: #f0b400;
    font-size: 18px;
}
.review-text {
    color: #666;
    line-height: 1.6;
}
.seller-badge {
    display: inline-flex;
    align-items: center;
    background: #e8f5e9;
    padding: 8px 15px;
    border-radius: 20px;
    font-size: 14px;
    color: #2e7d32;
}
.health-tags {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    margin-top: 10px;
}
.health-tag {
    background: #e3f2fd;
    color: #1565c0;
    padding: 6px 12px;
    border-radius: 15px;
    font-size: 13px;
}
.health-tag.verified {
    background: #e8f5e9;
    color: #2e7d32;
}
</style>

<div class="pet-detail-container">
    <div class="pet-header">
        <h1 class="pet-title">${actionBean.product.name}</h1>
        <p class="pet-breed">${actionBean.item.attribute1} • Breed: ${actionBean.item.attribute2}</p>
    </div>
    
    <div class="pet-main">
        <div class="pet-image-section">
            <img src="../images/${actionBean.product.productId}.jpg" 
                 alt="${actionBean.product.name}" 
                 class="pet-image"
                 onerror="this.src='../images/placeholder-pet.jpg'"/>
        </div>
        
        <div class="pet-info-section">
            <div class="info-card">
                <div class="info-row">
                    <span class="info-label">Age</span>
                    <span class="info-value">${actionBean.item.attribute3}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Vaccination</span>
                    <span class="info-value">${actionBean.item.attribute4}</span>
                </div>
                
            </div>
            
            <div class="price-section">
                <div class="price-label"> Adoption Fee</div>
                <div class="price-amount">₹<fmt:formatNumber value="${actionBean.item.listPrice}" pattern="#,##0"/></div>
                <div class="price-range">
                    <span style="color:#2e7d32; font-weight:600;"> Price includes:</span><br/>
                     Complete Vaccination Records<br/>
                     Microchip Registration<br/>
                     Starter Kit (Food, Bed, Toys)<br/>
                     Health Certificate<br/>
                     Lifetime Support
                </div>
            </div>
            
            <div class="info-card">
                <h3 style="margin-top:0; color:#18371a;"> Pet Description</h3>
                <p style="color:#555; line-height:1.7;">${actionBean.product.description}</p>
                
                <h4 style="margin:20px 0 10px 0; color:#18371a;"> Health Information</h4>
                <div class="health-tags">
                    <span class="health-tag verified"> Health Checked</span>
                    <span class="health-tag verified"> Dewormed</span>
                    <span class="health-tag"> Microchipped</span>
                </div>
            </div>
            
            <div class="seller-badge">
                <strong>${actionBean.item.supplier == 1 ? 'Pet Haven India' : actionBean.item.supplier == 2 ? 'Paws & Claws Mumbai' : 'Delhi Pet Paradise'}</strong> 
                <span style="margin-left:8px; color:#2e7d32;"> Verified Seller</span>
            </div>
            
            <br/>
            <stripes:link class="adopt-btn"
                beanclass="org.mybatis.jpetstore.web.actions.CartActionBean"
                event="addItemToCart">
                <stripes:param name="workingItemId" value="${actionBean.item.itemId}" />
                 Adopt Now
            </stripes:link>
        </div>
    </div>
    
    <div class="reviews-section">
        <h3 style="color:#18371a; margin-bottom:20px;">Customer Reviews (127 verified reviews)</h3>
        
        <div class="review-card">
            <div class="review-header">
                <span class="reviewer-name">Priya Sharma</span>
                <span class="stars"></span>
            </div>
            <p class="review-text">Adopted my Labrador from Pet Haven India last month. Max is extremely healthy and well-trained. The team provided complete vaccination records and even gave me a starter kit. Highly recommend for anyone looking for a genuine pet!</p>
            <p style="color:#888; font-size:12px; margin-top:8px;">Date: March 2026</p>
        </div>
        
        <div class="review-card">
            <div class="review-header">
                <span class="reviewer-name">Rahul Verma</span>
                <span class="stars"></span>
            </div>
            <p class="review-text">Excellent experience! Got my German Shepherd from Delhi Pet Paradise. They were very professional - provided health certificate, showed vaccination records, and even arranged home delivery. My Max is now 2 months with us and absolutely loves his new home.</p>
            <p style="color:#888; font-size:12px; margin-top:8px;">Date: February 2026</p>
        </div>
        
        <div class="review-card">
            <div class="review-header">
                <span class="reviewer-name">Anjali Patel</span>
                <span class="stars"></span>
            </div>
            <p class="review-text">Very happy with my Golden Retriever puppy from Paws & Claws Mumbai. The pet was exactly as described - healthy, playful, and well-socialized. Delivery was smooth and on time. Only suggestion would be more breed options. Overall highly satisfied!</p>
            <p style="color:#888; font-size:12px; margin-top:8px;">Date: April 2026</p>
        </div>
        
        <div class="review-card">
            <div class="review-header">
                <span class="reviewer-name">Vikram Singh</span>
                <span class="stars"></span>
            </div>
            <p class="review-text">Best decision ever! Got a healthy Persian cat for my daughter. The seller was transparent about the pet's history and health condition. They even provided tips for cat care. Value for money with all the inclusions. Will definitely recommend to friends!</p>
            <p style="color:#888; font-size:12px; margin-top:8px;">Date: January 2026</p>
        </div>
    </div>
</div>

<div id="BackLink" style="margin:20px;">
<stripes:link
	beanclass="org.mybatis.jpetstore.web.actions.CatalogActionBean"
	event="viewProduct">
	<stripes:param name="productId" value="${actionBean.product.productId}" />
	← Back to ${actionBean.product.productId}
</stripes:link>
</div>

<%@ include file="../common/IncludeBottom.jsp"%>



