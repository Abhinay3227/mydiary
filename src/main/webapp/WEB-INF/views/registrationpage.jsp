<%@ include file="includes/header.jsp" %>

<div class="container mt-4">
  <div class="row justify-content-center">
	<div class="col-md-6">
	  <div class="card p-4">
		<h2 class="mb-3 text-center">Register</h2>
		<form action="<c:url value='/saveuser'/>" method="post" class="needs-validation" novalidate>
		  <div class="mb-3">
			<label class="form-label">Username</label>
			<input type="text" name="username" class="form-control" required>
			<div class="invalid-feedback">Please choose a username.</div>
		  </div>
		  <div class="mb-3">
			<label class="form-label">Password</label>
			<input type="password" name="password" class="form-control" required>
			<div class="invalid-feedback">Please provide a password.</div>
		  </div>
		  <div class="d-grid">
			<button class="btn btn-success" type="submit">Register</button>
		  </div>
		</form>
		<div class="mt-3 text-center">Existing user? <a href="<c:url value='/home'/>">Login</a></div>
	  </div>
	</div>
  </div>
</div>

<script>
// reuse client-side validation
(function () {
  'use strict'
  const forms = document.querySelectorAll('.needs-validation')
  Array.from(forms).forEach(function (form) {
	form.addEventListener('submit', function (event) {
	  if (!form.checkValidity()) {
		event.preventDefault()
		event.stopPropagation()
	  }
	  form.classList.add('was-validated')
	}, false)
  })
})()
</script>

<%@ include file="includes/footer.jsp" %>