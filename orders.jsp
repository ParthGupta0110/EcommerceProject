<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Orders | ShopKaro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f9; font-family: 'Segoe UI', sans-serif; }
        .orders-container { background: #ffffff; padding: 25px; border-radius: 16px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container mt-5">
        <div class="orders-container">
            <h2 class="fw-bold mb-4">My Orders 📦</h2>
            
            <%
                Integer userId = (Integer) session.getAttribute("userId");
                if (userId == null) {
                    response.sendRedirect("login.jsp");
                } else {
                    Connection conn = null;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shopkaro_db?useSSL=false", "root", "Vansh@140103");
                        
                        // Query fetches columns securely based on user_id
                        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY id DESC";
                        
                        // Fallback check: If your column name is order_id, we catch it gracefully
                        Statement stmt = conn.createStatement();
                        ResultSet rsCheck = stmt.executeQuery("SHOW COLUMNS FROM orders LIKE 'order_id'");
                        boolean useOrderId = rsCheck.next();
                        rsCheck.close();
                        stmt.close();

                        if (useOrderId) {
                            sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_id DESC";
                        }
                        
                        PreparedStatement ps = conn.prepareStatement(sql);
                        ps.setInt(1, userId);
                        ResultSet rs = ps.executeQuery();
            %>
                        <table class="table table-hover align-middle current-table mb-0">
                            <thead class="table-dark">
                                <tr>
                                    <th>Order ID</th>
                                    <th>Date</th>
                                    <th>Total Amount</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                    boolean hasOrders = false;
                                    while(rs.next()) {
                                        hasOrders = true;
                                        // Dynamically handling column fallback if 'id' or 'order_id' is used
                                        int displayedOrderId = useOrderId ? rs.getInt("order_id") : rs.getInt("id");
                                        
                                        // Handling dynamic fallback for date columns if order_date varies
                                        String dateVal = "";
                                        try { dateVal = rs.getTimestamp("order_date").toString(); } 
                                        catch (Exception e) { dateVal = "N/A"; }
                                %>
                                    <tr>
                                        <td class="fw-bold">#<%= displayedOrderId %></td>
                                        <td><%= dateVal %></td>
                                        <td class="fw-bold text-dark">₹<%= (int)rs.getDouble("total_amount") %></td>
                                        <td><span class="badge bg-success px-3 py-2 rounded-pill">Delivered</span></td>
                                    </tr>
                                <% } 
                                   if(!hasOrders) { %>
                                       <tr>
                                           <td colspan="4" class="text-center py-4 text-muted">No orders placed yet!</td>
                                       </tr>
                                <% } %>
                            </tbody>
                        </table>
            <%
                        conn.close();
                    } catch(Exception e) {
                        out.println("<div class='alert alert-danger role='alert'>Error: " + e.getMessage() + "<br><br><b>Tip:</b> Please check if your database table structure matches column tags exactly.</div>");
                    }
                }
            %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>