<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, com.db.DBConnection" %>
<html>
<head>
    <title>Update Product</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <a class="brand" href="index.jsp">🛒 ProductMS</a>
    <div class="nav-links">
        <a href="addProduct.jsp">Add Product</a>
        <a href="ViewProductServlet">View Products</a>
    </div>
</nav>

<div class="page-wrapper">
    <h2>Update Product</h2>

    <div class="card">
<%
    int id = Integer.parseInt(request.getParameter("id"));
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement("SELECT * FROM products WHERE id=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();
    rs.next();
%>
        <form action="UpdateProductServlet" method="post" onsubmit="return validateForm()">
            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

            <div class="form-group">
                <label for="name">Name</label>
                <input type="text" id="name" name="name" value="<%= rs.getString("name") %>">
            </div>

            <div class="form-group">
                <label for="price">Price</label>
                <input type="text" id="price" name="price" value="<%= rs.getDouble("price") %>">
            </div>

            <div class="form-group">
                <label for="quantity">Quantity</label>
                <input type="text" id="quantity" name="quantity" value="<%= rs.getInt("quantity") %>">
            </div>

            <input type="submit" value="Update Product">
        </form>
    </div>
</div>

<script>
function validateForm() {
    var name = document.getElementById("name").value.trim();
    var price = document.getElementById("price").value.trim();
    var quantity = document.getElementById("quantity").value.trim();

    if (name === "") {
        alert("Name cannot be empty!"); return false;
    }
    if (price === "" || isNaN(price) || parseFloat(price) <= 0) {
        alert("Enter a valid price!"); return false;
    }
    if (quantity === "" || isNaN(quantity) || parseInt(quantity) <= 0) {
        alert("Enter a valid quantity!"); return false;
    }
    return true;
}
</script>
</body>
</html>