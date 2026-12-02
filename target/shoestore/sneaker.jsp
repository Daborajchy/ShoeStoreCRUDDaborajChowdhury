<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%-- JSP directives configure encoding and enable JSTL tags. JSP comments are not sent to the browser. --%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Classic sneakers | ShoeStore</title>
  <%-- Bootstrap provides responsive grids, cards, forms and utility classes. --%>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
</head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">
<%-- Context-relative links work even when the WAR is deployed under /shoestore. --%>
<nav class="navbar navbar-dark bg-dark shadow-sm">
  <div class="container py-2 d-flex flex-wrap gap-3">
    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/index.jsp">SOLE / ShoeStore</a>
    <div class="d-flex flex-wrap align-items-center gap-3">
      <a class="text-white text-decoration-none" href="${pageContext.request.contextPath}/sneaker.jsp">Order</a>
      <a class="text-white text-decoration-none" href="${pageContext.request.contextPath}/customers">Customers</a>
      <a class="text-white text-decoration-none" href="${pageContext.request.contextPath}/products">Products</a>
      <%-- POST invokes LogoutServlet rather than changing session state through a GET link. --%>
      <form action="${pageContext.request.contextPath}/logout" method="post" class="m-0"><button class="btn btn-outline-light btn-sm" type="submit">Logout</button></form>
    </div>
  </div>
</nav>
<main class="container py-5 flex-grow-1">
  <%-- Responsive two-column product card uses the existing local image. --%>
  <div class="card border-0 shadow-sm rounded-4 overflow-hidden"><div class="row g-0 align-items-center">
    <div class="col-md-6 p-4 bg-white"><img src="${pageContext.request.contextPath}/sneaker_image.jpg" alt="Classic Sneakers" class="img-fluid rounded-3 d-block mx-auto"></div>
    <div class="col-md-6"><div class="card-body p-4 p-lg-5">
      <p class="text-primary fw-bold small text-uppercase">Everyday essentials</p><h1 class="fw-bold">Classic Sneakers</h1>
      <p class="text-secondary">A stylish and comfortable sneaker for everyday wear.</p><p class="display-6 fw-bold">$80.00 <span class="fs-6 text-secondary fw-normal">per unit</span></p>
      <%-- These discount tiers describe the existing DiscountServlet rules; calculation remains server-side. --%>
      <div class="alert alert-info">Buy 5–9 pairs: 5% off. Buy 10 or more: 10% off.</div>
      <%-- The quantity parameter is parsed and validated by DiscountServlet. --%>
      <form action="${pageContext.request.contextPath}/calculateDiscount" method="post"><label class="form-label" for="quantity">Quantity</label><input class="form-control mb-3" type="number" id="quantity" name="quantity" min="1" step="1" value="1" required><button class="btn btn-primary w-100" type="submit">Calculate order</button></form>
    </div></div>
  </div></div>
</main>
<footer class="border-top bg-white py-3 text-center text-secondary small">ShoeStore &middot; Java Web Application</footer>
</body>
</html>
