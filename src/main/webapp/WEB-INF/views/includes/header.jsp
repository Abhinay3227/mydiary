<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>MyDiary App</title>
  <!-- Bootstrap for quick modern styling -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" integrity="" crossorigin="anonymous">
  <link rel="stylesheet" href="<c:url value='/resources/styles/style.css'/>">
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="" crossorigin="anonymous"></script>
</head>
<body>

<header class="header">
  <div class="first d-flex align-items-center">
    <img src="<c:url value='/resources/images/diary.jpg'/>" alt="logo" class="logo-img">
    <div class="second title">MyDiary App</div>
  </div>
  <div class="d-flex align-items-center">
    <c:if test="${not empty user}">
      <div class="me-3">Welcome, <strong class="username">${user.username}</strong></div>
      <a href="<c:url value='/signout'/>" class="btn btn-outline-light btn-sm">Sign out</a>
    </c:if>
  </div>
</header>

<main class="main-content container">
