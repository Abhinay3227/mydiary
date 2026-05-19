<%@ include file="includes/header.jsp" %>

<div class="container mt-4">
  <div class="card p-4">
	<div class="d-flex justify-content-between align-items-center mb-3">
	  <h2>View Entry</h2>
	  <a href="<c:url value='/userhome'/>" class="btn btn-secondary">Back to Home</a>
	</div>
	<table class="table">
	  <tr>
		<td class="fw-bold" style="width:25%">Date:</td>
		<td><fmt:formatDate value="${entry.entrydate}" pattern="dd/MM/yyyy"/></td>
	  </tr>
	  <tr>
		<td class="fw-bold">Description:</td>
		<td><pre style="white-space:pre-wrap">${entry.description}</pre></td>
	  </tr>
	</table>
  </div>
</div>

<%@ include file="includes/footer.jsp" %>