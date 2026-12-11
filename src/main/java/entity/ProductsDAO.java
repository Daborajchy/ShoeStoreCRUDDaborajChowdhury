package entity;

import core.DB;
import java.sql.*;
import java.util.*;

public class ProductsDAO implements DAO<Products> {

    private Products read(ResultSet rs) throws SQLException {
        return new Products(
                rs.getInt("product_id"),
                rs.getString("product_name"),
                rs.getString("product_description"),
                rs.getString("product_color"),
                rs.getDouble("product_size"),
                rs.getDouble("product_price"));
    }

    @Override
    public Optional<Products> get(int id) {
        String sql = "SELECT * FROM product WHERE product_id = ?";
        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? Optional.of(read(rs)) : Optional.empty();
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Database read failed", e);
        }
    }

    @Override
    public List<Products> getAll() {
        List<Products> result = new ArrayList<>();
        String sql = "SELECT * FROM product ORDER BY product_id";
        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) result.add(read(rs));
            return result;
        } catch (SQLException e) {
            throw new IllegalStateException("Database read failed", e);
        }
    }

    @Override
    public void insert(Products p) {
        String sql = "INSERT INTO product (product_name, product_description, product_color, product_size, product_price) VALUES (?, ?, ?, ?, ?)";
        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setString(1, p.getName());
            stmt.setString(2, p.getDescription());
            stmt.setString(3, p.getColor());
            stmt.setDouble(4, p.getSize());
            stmt.setDouble(5, p.getPrice());
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Database insert failed", e);
        }
    }

    @Override
    public void update(Products p) {
        String sql = "UPDATE product SET product_name=?, product_description=?, product_color=?, product_size=?, product_price=? WHERE product_id=?";
        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setString(1, p.getName());
            stmt.setString(2, p.getDescription());
            stmt.setString(3, p.getColor());
            stmt.setDouble(4, p.getSize());
            stmt.setDouble(5, p.getPrice());
            stmt.setInt(6, p.getId());
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Database update failed", e);
        }
    }

    @Override
    public void delete(Products p) {
        String sql = "DELETE FROM product WHERE product_id=?";
        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setInt(1, p.getId());
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Database delete failed", e);
        }
    }

    @Override
    public List<String> getColumnNames() {
        return Arrays.asList("product_id", "product_name", "product_description",
                "product_color", "product_size", "product_price");
    }
}