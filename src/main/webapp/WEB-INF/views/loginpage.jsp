<%@ include file="includes/header.jsp" %>

<div class="login-container">
    <div class="form-section">
        <h2>Login</h2>
        
        <form action="<c:url value='/authenticate'/>" method="post">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" class="form-control" required>
            </div>
            
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            
            <button type="submit" class="btn-login">Login</button>
        </form>
        
        <div class="register-link">
            New user? <a href="<c:url value='/register'/>">Register</a>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>