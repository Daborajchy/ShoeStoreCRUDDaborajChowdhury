package com.example;

import entity.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/product/delete")
public class ProductDeleteServlet extends HttpServlet {
    private final ProductsDAO dao = new ProductsDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Optional<Products> p;
        try {
            p = dao.get(Integer.parseInt(req.getParameter("id")));
        } catch (NumberFormatException e) {
            p = Optional.empty();
        }
        if (p.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/product/read");
            return;
        }
        req.setAttribute("product", p.get());
        req.getRequestDispatcher("/product_delete.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            dao.get(id).ifPresent(dao::delete);
        } catch (NumberFormatException e) {
            resp.sendError(400, "Invalid id");
            return;
        }
        resp.sendRedirect(req.getContextPath() + "/product/read");
    }
}