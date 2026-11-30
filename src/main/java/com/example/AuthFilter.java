package com.example;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebFilter("/*")
public class AuthFilter implements Filter {
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req=(HttpServletRequest)request;
        HttpServletResponse resp=(HttpServletResponse)response;
        String path=req.getServletPath();
        HttpSession session=req.getSession(false);
        if (path.equals("/login") || path.equals("/login.jsp") || path.equals("/sneaker_image.jpg") || (session!=null && session.getAttribute("user")!=null)) chain.doFilter(request,response);
        else resp.sendRedirect(req.getContextPath()+"/login.jsp");
    }
}
