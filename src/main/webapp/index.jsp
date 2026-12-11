<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%-- JSP directives configure encoding and enable JSTL tags. JSP comments are not sent to the browser. --%>
<%-- Check authentication before writing HTML so redirects can still be sent. --%>
<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Dashboard | ShoeStore</title>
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
      <a class="text-white text-decoration-none" href="${pageContext.request.contextPath}/product/read">Products</a>
      <%-- POST invokes LogoutServlet rather than changing session state through a GET link. --%>
      <form action="${pageContext.request.contextPath}/logout" method="post" class="m-0"><button class="btn btn-outline-light btn-sm" type="submit">Logout</button></form>
    </div>
  </div>
</nav>
<main class="container py-5 flex-grow-1">
  <%-- c:out escapes the session username before rendering it in HTML. --%>
  <section class="bg-dark text-white rounded-4 p-4 p-md-5 mb-4">
    <p class="text-uppercase text-white-50 small fw-bold">Store dashboard</p>
    <h1 class="display-6 fw-bold">Welcome, <c:out value="${sessionScope.user}"/>!</h1>
    <p class="lead mb-0">Manage customers, products and sneaker orders.</p>
  </section>
  <%-- Responsive cards link to the existing JSP and servlet routes. --%>
  <div class="row g-4"><div class="col-md-4"><div class="card h-100 border-0 shadow-sm"><div class="card-body p-4 d-flex flex-column"><span class="text-primary fw-bold small">01</span><h2 class="h4 mt-2">Sneaker orders</h2><p class="text-secondary flex-grow-1">Calculate volume discounts on classic sneakers.</p><a class="btn btn-outline-primary" href="${pageContext.request.contextPath}/sneaker.jsp">Order sneakers</a></div></div></div><div class="col-md-4"><div class="card h-100 border-0 shadow-sm"><div class="card-body p-4 d-flex flex-column"><span class="text-primary fw-bold small">02</span><h2 class="h4 mt-2">Customers</h2><p class="text-secondary flex-grow-1">View and add customer records.</p><a class="btn btn-outline-primary" href="${pageContext.request.contextPath}/customers">Manage customers</a></div></div></div><div class="col-md-4"><div class="card h-100 border-0 shadow-sm"><div class="card-body p-4 d-flex flex-column"><span class="text-primary fw-bold small">03</span><h2 class="h4 mt-2">Products</h2><p class="text-secondary flex-grow-1">View and add inventory records.</p><a class="btn btn-outline-primary" href="${pageContext.request.contextPath}/product/read">Manage products</a></div></div></div></div>
</main>
<footer class="border-top bg-white py-3 text-center text-secondary small">ShoeStore &middot; Java Web Application</footer>
</body>
</html>
