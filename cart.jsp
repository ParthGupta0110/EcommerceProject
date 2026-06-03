<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Cart | ShopKaro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
        .cart-container { background: #ffffff; border-radius: 16px; padding: 30px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        .product-thumb { width: 60px; height: 60px; object-fit: cover; border-radius: 8px; }
        .qty-btn { padding: 2px 8px; font-size: 0.9rem; border-radius: 5px; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container mt-5">
        <div class="cart-container">
            <h2 class="mb-4 fw-bold">Shopping Cart 🛒</h2>
            <hr>

            <%
                @SuppressWarnings("unchecked")
                ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");
                
                if (cart == null || cart.isEmpty()) {
            %>
                    <div class="text-center py-5">
                        <h4 class="text-muted">Your cart is currently empty!</h4>
                        <a href="index.jsp" class="btn btn-primary mt-3 rounded-pill">Shop Now</a>
                    </div>
            <%
                } else {
            %>
                    <div class="table-responsive">
                        <table class="table align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>Product</th>
                                    <th>Name</th>
                                    <th>Price</th>
                                    <th class="text-center">Quantity</th>
                                    <th>Total</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    double grandTotal = 0;
                                    Connection conn = null;
                                    try {
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shopkaro_db?useSSL=false", "root", "Vansh@140103");
                                        
                                        Set<String> uniqueItems = new HashSet<>(cart);
                                        
                                        for (String productId : uniqueItems) {
                                            String sql = "SELECT * FROM products WHERE id = ?";
                                            PreparedStatement ps = conn.prepareStatement(sql);
                                            ps.setString(1, productId);
                                            ResultSet rs = ps.executeQuery();
                                            
                                            if (rs.next()) {
                                                String productName = rs.getString("name");
                                                double price = rs.getDouble("price");
                                                int quantity = Collections.frequency(cart, productId);
                                                double itemTotal = price * quantity;
                                                grandTotal += itemTotal;
                                %>
                                                <tr>
                                                    <td>
                                                        <img src="<%= rs.getString("image") %>" class="product-thumb" alt="Product">
                                                    </td>
                                                    <td class="fw-bold"><%= productName %></td>
                                                    <td class="text-muted">₹<%= (int)price %></td>
                                                    <td class="text-center">
                                                        <a href="UpdateQuantityServlet?id=<%= productId %>&action=minus" class="btn btn-outline-secondary qty-btn me-2">-</a>
                                                        <span class="fw-bold fs-6"><%= quantity %></span>
                                                        <a href="UpdateQuantityServlet?id=<%= productId %>&action=plus" class="btn btn-outline-secondary qty-btn ms-2">+</a>
                                                    </td>
                                                    <td class="text-primary fw-bold">₹<%= (int)itemTotal %></td>
                                                    <td>
                                                        <a href="DeleteFromCartServlet?id=<%= productId %>" class="btn btn-sm btn-danger rounded-pill">
                                                            <i class="bi bi-trash"></i> Remove
                                                        </a>
                                                    </td>
                                                </tr>
                                <%
                                            }
                                        }
                                        conn.close();
                                    } catch (Exception e) {
                                        out.println("<tr><td colspan='6' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>

                    <div class="row mt-4 justify-content-end">
                        <div class="col-md-4">
                            <div class="card p-3 bg-light border-0">
                                <div class="d-flex justify-content-between mb-3">
                                    <span class="fs-5 fw-bold">Grand Total:</span>
                                    <span class="fs-5 fw-bold text-danger">₹<%= (int)grandTotal %></span>
                                </div>
                                
                                <form action="CheckoutServlet" method="POST">
                                    <button type="submit" class="btn btn-success w-100 rounded-pill fw-bold py-2 shadow-sm">
                                        Place Order (Checkout)
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
            <%
                }
            %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>