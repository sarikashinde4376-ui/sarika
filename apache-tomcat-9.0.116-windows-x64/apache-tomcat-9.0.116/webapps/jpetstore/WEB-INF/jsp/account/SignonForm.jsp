<%@ include file="../common/IncludeTop.jsp"%>

<style>
#Catalog {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: 
        linear-gradient(rgba(248, 224, 224, 0.7), rgba(0,0,0,0.5)),
        url('https://images.unsplash.com/photo-1573865526739-10659fec78a5?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80') center/cover no-repeat;
    padding: 20px;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

stripes\\:form {
    display: inline-block !important;
    padding: 60px 50px !important;
    background: rgba(255, 255, 255, 1) !important;
    border-radius: 10px !important;
    box-shadow: 0 0 30px rgba(0,0,0,0.3) !important;
    max-width: 400px !important;
    width: 100% !important;
    border-top: 6px solid #27ae60 !important;
    position: relative !important;
    overflow: hidden !important;
}

stripes\\:form::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 6px;
    background: linear-gradient(90deg, #27ae60, #2ecc71, #27ae60);
    animation: shine 3s infinite;
}

@keyframes shine {
    0%, 100% { background-position: -200% center; }
    50% { background-position: 200% center; }
}

#Catalog .login-header {
    text-align: center;
    margin-bottom: 40px;
}

.login-icon {
    width: 80px;
    height: 80px;
    background: linear-gradient(135deg, #27ae60, #2ecc71);
    border-radius: 50%;
    margin: 0 auto 20px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 36px;
    box-shadow: 0 10px 30px rgba(39, 174, 96, 0.4);
}

#Catalog p:first-of-type {
    font-size: 22px !important;
    color: #0d0d0e !important;
    font-weight: 600 !important;
    margin: 0 0 30px 0 !important;
    text-align: center !important;
}

.form-group {
    margin-bottom: 25px;
}

#Catalog label {
    color: #161717 !important;
    font-weight: 600 !important;
    font-size: 14px !important;
    display: block !important;
    margin-bottom: 8px !important;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

#Catalog stripes\\:text, 
#Catalog stripes\\:password {
    padding: 15px 20px !important;
    width: 100% !important;
    border: 2px solid #ecf0f1 !important;
    border-radius: 5px !important;
    font-size: 16px !important;
    background: #fdfdfd !important;
    transition: all 0.3s ease !important;
    box-sizing: border-box !important;
    margin-bottom: 5px !important;
    font-weight: 500 !important;
}

#Catalog stripes\\:text:focus, 
#Catalog stripes\\:password:focus {
    outline: none !important;
    border-color: #202020 !important;
    box-shadow: 0 0 0 3px rgba(15, 15, 15, 0.1) !important;
    background: white !important;
}

#Catalog stripes\\:submit {
    background: linear-gradient(135deg, #27ae60 0%, #2ecc71 100%) !important;
    color: white !important;
    padding: 15px 30px !important;
    border: none !important;
    border-radius: 5px !important;
    cursor: pointer !important;
    font-size: 16px !important;
    font-weight: 700 !important;
    width: 100% !important;
    transition: all 0.3s ease !important;
    text-transform: uppercase !important;
    letter-spacing: 1px !important;
    box-shadow: 0 4px 15px rgba(39, 174, 96, 0.4);
}

#Catalog stripes\\:submit:hover {
    transform: translateY(-2px) !important;
    box-shadow: 0 8px 25px rgba(39, 174, 96, 0.5) !important;
}

#Catalog > p:last-of-type {
    margin-top: 30px !important;
    text-align: center !important;
    color: #0f0f0f !important;
    font-size: 14px !important;
}

#Catalog stripes\\:link {
    color: #27ae60 !important;
    font-weight: 700 !important;
    text-decoration: none !important;
    transition: all 0.3s ease !important;
}

#Catalog stripes\\:link:hover {
    color: #2ecc71 !important;
    text-decoration: underline !important;
}

@media (max-width: 480px) {
    stripes\\:form {
        margin: 20px !important;
        padding: 40px 30px !important;
    }
}
</style>

<div id="Catalog">

<stripes:form beanclass="org.mybatis.jpetstore.web.actions.AccountActionBean">

    <div class="login-header">
        
        <p>Please enter your username and password.</p>
    </div>

    <div class="form-group">
        <label>Username:</label>
        <stripes:text name="username"/>
    </div>
    
    <div class="form-group">
        <label>Password:</label>
        <stripes:password name="password"/>
    </div>

    <stripes:submit name="signon" value="Login"/>

</stripes:form>

<p>
Need a user name and password?
<stripes:link beanclass="org.mybatis.jpetstore.web.actions.AccountActionBean"
event="newAccountForm">
Register Now!
</stripes:link>
</p>

</div>

<%@ include file="../common/IncludeBottom.jsp"%>