package com.servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import com.db.DBConnection;

public class DeleteProductServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM products WHERE id=?"
            );
            ps.setInt(1, id);
            ps.executeUpdate();
            con.close();

            // ✅ Send success message
            res.sendRedirect(req.getContextPath() + "/ViewProductServlet?msg=deleted");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}