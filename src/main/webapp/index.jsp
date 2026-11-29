<%
    // 'session' is an implicit JSP variable (type HttpSession)
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome</title>
</head>
<body>

<h2>Welcome, <%= session.getAttribute("user") %>!</h2>
<p>You are now logged in.</p>

<a href="sneaker.jsp">Order Sneakers</a>
<a href="customers">Customers</a>
<a href="products">Products</a>
<form action="logout" method="post"><button>Logout</button></form>

</body>
</html>