<%@ page import="java.util.*, com.model.Product" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>View Products</title>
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
    <h2>Product List</h2>

    <!-- SUCCESS / ERROR MESSAGE -->
    <%
        String msg = request.getParameter("msg");
        if (msg != null) {
    %>
    <div class="alert <%= msg.equals("error") ? "alert-error" : "alert-success" %>">
        <%
            if      (msg.equals("added"))   out.print("✅ Product added successfully!");
            else if (msg.equals("updated")) out.print("✅ Product updated successfully!");
            else if (msg.equals("deleted")) out.print("🗑️ Product deleted successfully!");
            else if (msg.equals("error"))   out.print("❌ Something went wrong. Try again.");
        %>
    </div>
    <% } %>

    <!-- SEARCH BOX -->
    <div class="search-wrapper">
        <input type="text" id="searchInput" onkeyup="searchTable()"
               placeholder="Search by name, price or quantity...">
    </div>

    <a class="add-btn" href="addProduct.jsp">+ Add New Product</a>

    <div class="table-wrapper">
        <table id="productTable">
            <thead>
                <tr>
                    <th onclick="sortTable(0)" class="sortable">ID &#8597;</th>
                    <th onclick="sortTable(1)" class="sortable">Name &#8597;</th>
                    <th onclick="sortTable(2)" class="sortable">Price (Rs.) &#8597;</th>
                    <th onclick="sortTable(3)" class="sortable">Quantity &#8597;</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody id="tableBody">
<%
List<Product> productList = (List<Product>) request.getAttribute("productList");
if (productList != null && !productList.isEmpty()) {
    for (Product p : productList) {
%>
                <tr>
                    <td><%= p.getId() %></td>
                    <td><%= p.getName() %></td>
                    <td><%= p.getPrice() %></td>
                    <td><%= p.getQuantity() %></td>
                    <td>
                        <a class="edit-btn" href="updateProduct.jsp?id=<%= p.getId() %>">Edit</a>
                        <a class="delete-btn" href="DeleteProductServlet?id=<%= p.getId() %>"
                           onclick="return confirmDelete()">Delete</a>
                    </td>
                </tr>
<%
    }
} else {
%>
                <tr><td colspan="5" style="text-align:center;color:#888;padding:30px;">No products found. Add one!</td></tr>
<%
}
%>
            </tbody>
        </table>
    </div>
</div>

<script>
// ✅ LIVE SEARCH
function searchTable() {
    var input = document.getElementById("searchInput").value.toLowerCase();
    var rows = document.getElementById("tableBody").getElementsByTagName("tr");
    for (var i = 0; i < rows.length; i++) {
        var cells = rows[i].getElementsByTagName("td");
        var found = false;
        for (var j = 0; j < cells.length; j++) {
            if (cells[j].innerText.toLowerCase().indexOf(input) > -1) {
                found = true; break;
            }
        }
        rows[i].style.display = found ? "" : "none";
    }
}

// ✅ SORT BY COLUMN
var sortDir = {};
function sortTable(col) {
    var table = document.getElementById("productTable");
    var tbody = table.getElementsByTagName("tbody")[0];
    var rows  = Array.from(tbody.getElementsByTagName("tr"));
    sortDir[col] = !sortDir[col];
    rows.sort(function(a, b) {
        var x = a.cells[col].innerText.trim();
        var y = b.cells[col].innerText.trim();
        var numX = parseFloat(x), numY = parseFloat(y);
        if (!isNaN(numX) && !isNaN(numY)) {
            return sortDir[col] ? numX - numY : numY - numX;
        }
        return sortDir[col] ? x.localeCompare(y) : y.localeCompare(x);
    });
    rows.forEach(function(row) { tbody.appendChild(row); });
}

// ✅ STYLED DELETE CONFIRM
function confirmDelete() {
    return confirm("Are you sure you want to delete this product?");
}

// ✅ AUTO HIDE ALERT after 3 seconds
window.onload = function() {
    var alert = document.querySelector(".alert");
    if (alert) {
        setTimeout(function() {
            alert.style.transition = "opacity 1s";
            alert.style.opacity = "0";
            setTimeout(function() { alert.style.display = "none"; }, 1000);
        }, 3000);
    }
}
</script>
</body>
</html>