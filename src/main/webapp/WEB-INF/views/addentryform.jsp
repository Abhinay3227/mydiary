<%@ include file="includes/header.jsp" %>

<div class="container mt-4">
  <div class="card p-4">
	<div class="d-flex justify-content-between align-items-center mb-3">
	  <h2>Add Entry</h2>
	  <a href="<c:url value='/userhome'/>" class="btn btn-secondary">Back</a>
	</div>
	<form action="<c:url value='/saveentry'/>" method="post" class="needs-validation" novalidate>
	  <div class="mb-3">
		<label class="form-label">Date</label>
		<input type="date" name="entrydate" class="form-control" required>
		<div class="invalid-feedback">Please select a date.</div>
	  </div>
	  <div class="mb-3">
		<label class="form-label">Description</label>
		<textarea name="description" rows="6" class="form-control" required></textarea>
		<div class="invalid-feedback">Please enter a description for your entry.</div>
	  </div>
	  <input type="hidden" name="userid" value="${user.id}">
	  <div class="d-grid">
		<button class="btn btn-success">Save Entry</button>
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