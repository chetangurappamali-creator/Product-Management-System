<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>Add Product</title>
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
    <h2>Add New Product</h2>

    <div class="card">
        <form action="AddProductServlet" method="post" onsubmit="return validateForm()">

            <div class="form-group">
                <label for="name">Name</label>
                <input type="text" id="name" name="name" placeholder="Enter product name">
            </div>

            <div class="form-group">
                <label for="price">Price</label>
                <input type="text" id="price" name="price" placeholder="Enter price">
            </div>

            <div class="form-group">
                <label for="quantity">Quantity</label>
                <input type="text" id="quantity" name="quantity" placeholder="Enter quantity">
            </div>

            <input type="submit" value="Add Product">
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
        alert("Enter a valid price greater than 0!"); return false;
    }
    if (quantity === "" || isNaN(quantity) || parseInt(quantity) <= 0) {
        alert("Enter a valid quantity greater than 0!"); return false;
    }
    return true;
}
</script>
</body>
</html>