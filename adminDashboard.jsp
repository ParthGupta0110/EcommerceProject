<%
    // Security Guard: Check if user is Admin
    Integer isAdmin = (Integer) session.getAttribute("isAdmin"); // Ye session set karna padega LoginServlet mein
    if (isAdmin == null || isAdmin == 0) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<form action="AddProductServlet" method="POST">
    <input type="text" name="name" placeholder="Product Name" required>
    <input type="number" name="price" placeholder="Price" required>
    <input type="text" name="image" placeholder="Image URL" required>
    <button type="submit">Add Product</button>
</form>