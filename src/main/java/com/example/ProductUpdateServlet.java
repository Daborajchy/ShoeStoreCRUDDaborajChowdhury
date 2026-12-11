package com.example;

import entity.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/product/update")
public class ProductUpdateServlet extends HttpServlet {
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
        req.getRequestDispatcher("/product_update.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id;
        double size, price;
        try {
            id = Integer.parseInt(req.getParameter("id"));
            size = Double.parseDouble(req.getParameter("size"));
            price = Double.parseDouble(req.getParameter("price"));
        } catch (RuntimeException e) {
            resp.sendError(400, "Invalid id, size or price");
            return;
        }
        String name = req.getParameter("name");
        String description = req.getParameter("description");
        String color = req.getParameter("color");
        if (name == null || name.isBlank() || name.length() > 50
                || description == null || description.isBlank() || description.length() > 280
                || color == null || color.isBlank() || color.length() > 50
                || size <= 0 || price < 0) {
            resp.sendError(400, "Invalid product");
            return;
        }
        dao.update(new Products(id, name, description, color, size, price));
        resp.sendRedirect(req.getContextPath() + "/product/read");
    }
}