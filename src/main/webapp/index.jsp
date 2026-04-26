<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, com.db.DBConnection" %>
<%
    int totalProducts = 0;
    double totalValue = 0;
    int totalQuantity = 0;
    try {
        Connection con = DBConnection.getConnection();
        ResultSet rs = con.createStatement().executeQuery("SELECT COUNT(*) as cnt, SUM(price*quantity) as val, SUM(quantity) as qty FROM products");
        if (rs.next()) {
            totalProducts = rs.getInt("cnt");
            totalValue    = rs.getDouble("val");
            totalQuantity = rs.getInt("qty");
        }
        con.close();
    } catch(Exception e) { e.printStackTrace(); }
%>
<html>
<head>
    <title>Product Management System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <a class="brand" href="index.jsp">ProductMS</a>
    <div class="nav-links">
        <a href="addProduct.jsp">Add Product</a>
        <a href="ViewProductServlet">View Products</a>
    </div>
</nav>

<div class="page-wrapper">
    <h1>Product Management System</h1>
    <p class="subtitle">Manage your inventory easily and efficiently</p>

    <!-- DASHBOARD CARDS -->
    <div class="dashboard">
        <div class="dash-card">
            <div class="dash-icon">📦</div>
            <div class="dash-number"><%= totalProducts %></div>
            <div class="dash-label">Total Products</div>
        </div>
        <div class="dash-card">
            <div class="dash-icon">🔢</div>
            <div class="dash-number"><%= totalQuantity %></div>
            <div class="dash-label">Total Items</div>
        </div>
        <div class="dash-card">
            <div class="dash-icon">💰</div>
            <div class="dash-number">Rs. <%= String.format("%.0f", totalValue) %></div>
            <div class="dash-label">Inventory Value</div>
        </div>
    </div>

    <div class="hero-buttons">
        <a href="addProduct.jsp">+ Add Product</a>
        <a href="ViewProductServlet">View Products</a>
    </div>
</div>

</body>
</html>