package com.example;

import entity.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/product/create")
public class ProductCreateServlet extends HttpServlet {
    private final ProductsDAO dao = new ProductsDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/product_create.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name = req.getParameter("name");
        String description = req.getParameter("description");
        String color = req.getParameter("color");
        double size, price;
        try {
            size = Double.parseDouble(req.getParameter("size"));
            price = Double.parseDouble(req.getParameter("price"));
        } catch (RuntimeException e) {
            resp.sendError(400, "Invalid size or price");
            return;
        }
        if (name == null || name.isBlank() || name.length() > 50
                || description == null || description.isBlank() || description.length() > 280
                || color == null || color.isBlank() || color.length() > 50
                || size <= 0 || price < 0) {
            resp.sendError(400, "Invalid product");
            return;
        }
        dao.insert(new Products(0, name, description, color, size, price));
        resp.sendRedirect(req.getContextPath() + "/product/read");
    }
}