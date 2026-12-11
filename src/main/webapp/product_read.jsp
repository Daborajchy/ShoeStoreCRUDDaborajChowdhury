<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Products | Cleat Store</title>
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
  <div class="d-flex justify-content-between align-items-center mb-4">
    <h1 class="fw-bold m-0">Products</h1>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/product/create">+ Add Cleat</a>
  </div>
  <div class="card border-0 shadow-sm mb-4"><div class="card-body p-4">
    <form action="${pageContext.request.contextPath}/product/read" method="post" class="row g-2 align-items-end">
      <div class="col-auto"><label class="form-label" for="id">Find by ID</label><input class="form-control" id="id" name="id" type="number" min="1" required></div>
      <div class="col-auto"><button class="btn btn-outline-primary" type="submit">Search</button></div>
    </form>
    <c:if test="${notFound}"><div class="alert alert-warning mt-3 mb-0">No product found with that ID.</div></c:if>
    <c:if test="${not empty found}">
      <div class="alert alert-success mt-3 mb-0">
        <strong>#<c:out value="${found.id}"/> <c:out value="${found.name}"/></strong>
        &middot; <c:out value="${found.description}"/> &middot; <c:out value="${found.color}"/>
        &middot; Size <c:out value="${found.size}"/> &middot; $<c:out value="${found.price}"/>
      </div>
    </c:if>
  </div></div>
  <div class="card border-0 shadow-sm"><div class="card-body p-4">
    <div class="table-responsive"><table class="table table-striped table-hover align-middle mb-0">
      <thead class="table-dark"><tr><th>ID</th><th>Name</th><th>Description</th><th>Color</th><th>Size</th><th>Price</th><th></th></tr></thead>
      <tbody>
        <c:forEach var="p" items="${products}">
          <tr>
            <td><c:out value="${p.id}"/></td>
            <td><c:out value="${p.name}"/></td>
            <td><c:out value="${p.description}"/></td>
            <td><c:out value="${p.color}"/></td>
            <td><c:out value="${p.size}"/></td>
            <td>$<c:out value="${p.price}"/></td>
            <td class="text-end text-nowrap">
              <a class="btn btn-sm btn-outline-secondary" href="${pageContext.request.contextPath}/product/update?id=${p.id}">Update</a>
              <a class="btn btn-sm btn-outline-danger" href="${pageContext.request.contextPath}/product/delete?id=${p.id}">Delete</a>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty products}"><tr><td colspan="7" class="text-center text-secondary py-4">No products yet.</td></tr></c:if>
      </tbody>
    </table></div>
  </div></div>
</main>
</body>
</html>