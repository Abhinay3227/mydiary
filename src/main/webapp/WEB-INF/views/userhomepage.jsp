<%@ include file="includes/header.jsp" %>

<div class="container">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h1 class="h4">Welcome <span class="username">${user.username}</span></h1>
    <a href="<c:url value='/addentry'/>" class="btn btn-primary">Add Entry</a>
  </div>

  <div class="card p-3">
    <h5 class="mb-3">List of Past Entries</h5>
    <c:if test="${entrieslist == null or entrieslist.size() == 0}">
      <div class="alert alert-info">No diary entries yet. Use "Add Entry" to create one.</div>
    </c:if>

    <c:if test="${not empty entrieslist}">
      <div class="table-responsive">
        <table class="table table-striped table-bordered align-middle">
          <thead class="table-success">
            <tr>
              <th>Date</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach items="${entrieslist}" var="e">
              <tr>
                <td><fmt:formatDate value="${e.entrydate}" pattern="dd/MM/yyyy"/></td>
                <td>
                  <a href="<c:url value='/viewentry?id=${e.id}'/>" class="btn btn-sm btn-outline-primary me-1">View</a>
                  <a href="<c:url value='/updateentry?id=${e.id}'/>" class="btn btn-sm btn-outline-secondary me-1">Update</a>
                  <a href="<c:url value='/deleteentry?id=${e.id}'/>" class="btn btn-sm btn-outline-danger" onclick="return confirm('Delete this entry?');">Delete</a>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </c:if>
  </div>
</div>

<%@ include file="includes/footer.jsp" %>