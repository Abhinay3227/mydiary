<%@ include file="includes/header.jsp" %>

<div class="container mt-4">
  <div class="card p-4">
	<div class="d-flex justify-content-between align-items-center mb-3">
	  <h2>Update Entry</h2>
	  <a href="<c:url value='/userhome'/>" class="btn btn-secondary">Cancel</a>
	</div>
	<form action="<c:url value='/processentryupdate'/>" method="post" class="needs-validation" novalidate>
	  <div class="mb-3">
		<label class="form-label">Date</label>
		<input type="date" name="entrydate" class="form-control" value="<fmt:formatDate value='${entry.entrydate}' pattern='yyyy-MM-dd'/>" required>
		<div class="invalid-feedback">Please select a date.</div>
	  </div>
	  <div class="mb-3">
		<label class="form-label">Description</label>
		<textarea name="description" rows="6" class="form-control" required>${entry.description}</textarea>
		<div class="invalid-feedback">Please enter a description.</div>
	  </div>
	  <input type="hidden" name="userid" value="${user.id}">
	  <input type="hidden" name="id" value="${entry.id}">
	  <div class="d-grid">
		<button class="btn btn-primary">Update Entry</button>
	  </div>
	</form>
  </div>
</div>

<script>
// client-side validation reuse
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