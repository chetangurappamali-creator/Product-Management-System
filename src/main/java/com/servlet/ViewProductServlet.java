package com.servlet;

import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;
import com.db.DBConnection;
import com.model.Product;

public class ViewProductServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        List<Product> productList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM products");

            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setPrice(rs.getDouble("price"));
                p.setQuantity(rs.getInt("quantity"));
                productList.add(p);
            }
            rs.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("productList", productList);
        RequestDispatcher rd = req.getRequestDispatcher("viewProducts.jsp");
        rd.forward(req, res);
    }
}