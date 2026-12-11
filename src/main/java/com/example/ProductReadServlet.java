package com.example;

import entity.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/product/read")
public class ProductReadServlet extends HttpServlet {
    private final ProductsDAO dao = new ProductsDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("products", dao.getAll());
        req.getRequestDispatcher("/product_read.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            dao.get(id).ifPresentOrElse(
                    p -> req.setAttribute("found", p),
                    () -> req.setAttribute("notFound", true));
        } catch (NumberFormatException e) {
            req.setAttribute("notFound", true);
        }
        req.setAttribute("products", dao.getAll());
        req.getRequestDispatcher("/product_read.jsp").forward(req, resp);
    }
}