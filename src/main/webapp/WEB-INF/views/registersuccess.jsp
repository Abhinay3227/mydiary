<%@ include file="includes/header.jsp" %>

<div class="container mt-4">
  <div class="card p-4 text-center">
    <h2>Registration Successful</h2>
    <p class="mt-3">You have been registered successfully. Please <a href="<c:url value='/home'/>">login</a> to continue.</p>
    <a href="<c:url value='/home'/>" class="btn btn-primary mt-3">Go to Login</a>
  </div>
</div>

<%@ include file="includes/footer.jsp" %>