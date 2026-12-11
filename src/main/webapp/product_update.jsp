<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Update Product | Cleat Store</title>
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
  <h1 class="fw-bold mb-4">Update Cleat #<c:out value="${product.id}"/></h1>
  <div class="card border-0 shadow-sm"><div class="card-body p-4">
    <form action="${pageContext.request.contextPath}/product/update" method="post" class="row g-3">
      <input type="hidden" name="id" value="${product.id}">
      <div class="col-md-6"><label class="form-label" for="name">Name</label><input class="form-control" id="name" name="name" type="text" required maxlength="50" value="<c:out value='${product.name}'/>"></div>
      <div class="col-md-6"><label class="form-label" for="color">Color</label><input class="form-control" id="color" name="color" type="text" required maxlength="50" value="<c:out value='${product.color}'/>"></div>
      <div class="col-12"><label class="form-label" for="description">Description</label><input class="form-control" id="description" name="description" type="text" required maxlength="280" value="<c:out value='${product.description}'/>"></div>
      <div class="col-md-6"><label class="form-label" for="size">Size</label><input class="form-control" id="size" name="size" type="number" required min="0.5" max="99" step="0.5" value="${product.size}"></div>
      <div class="col-md-6"><label class="form-label" for="price">Price ($)</label><input class="form-control" id="price" name="price" type="number" required min="0" max="99999999" step="0.01" value="${product.price}"></div>
      <div class="col-12 d-flex gap-2">
        <button class="btn btn-primary" type="submit">Save Changes</button>
        <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/product/read">Cancel</a>
      </div>
    </form>
  </div></div>
</main>
</body>
</html>