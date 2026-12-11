<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Delete Product | Cleat Store</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-body-tertiary">
<nav class="navbar navbar-dark bg-dark">
  <div class="container d-flex gap-3">
    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/index.jsp">Cleat Store</a>
    <div class="d-flex align-items-center gap-3">
      <a class="text-white text-decoration-none" href="${pageContext.request.contextPath}/product/create">Create</a>
      <a class="text-white text-decoration-none" href="${pageContext.request.contextPath}/product/read">Products</a>
      <form action="${pageContext.request.contextPath}/logout" method="post" class="m-0"><button class="btn btn-outline-light btn-sm" type="submit">Logout</button></form>
    </div>
  </div>
</nav>
<main class="container py-5">
  <h1 class="fw-bold mb-4">Delete Cleat</h1>
  <div class="card border-0 shadow-sm"><div class="card-body p-4">
    <p class="mb-3">Are you sure you want to delete this product?</p>
    <table class="table mb-4">
      <tr><th class="w-25">ID</th><td><c:out value="${product.id}"/></td></tr>
      <tr><th>Name</th><td><c:out value="${product.name}"/></td></tr>
      <tr><th>Description</th><td><c:out value="${product.description}"/></td></tr>
      <tr><th>Color</th><td><c:out value="${product.color}"/></td></tr>
      <tr><th>Size</th><td><c:out value="${product.size}"/></td></tr>
      <tr><th>Price</th><td>$<c:out value="${product.price}"/></td></tr>
    </table>
    <form action="${pageContext.request.contextPath}/product/delete" method="post" class="d-flex gap-2">
      <input type="hidden" name="id" value="${product.id}">
      <button class="btn btn-danger" type="submit">Delete</button>
      <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/product/read">Cancel</a>
    </form>
  </div></div>
</main>
</body>
</html>