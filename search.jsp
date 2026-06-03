<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Results | ShopKaro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
        .product-card { transition: transform 0.3s; border-radius: 15px; border: none; }
        .product-card:hover { transform: scale(1.05); box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
        /* CHANGED: padding removed and changed to object-fit: cover to prevent alignment breaking */
        .card-img-top { height: 200px; object-fit: cover; border-top-left-radius: 15px; border-top-right-radius: 15px; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container mt-5">
        <%
            String userQuery = request.getParameter("query");
            if(userQuery == null) {
                userQuery = "";
            }
        %>
        <h3 class="mb-4">Search Results for: <span class="text-primary">"<%= userQuery %>"</span></h3>
        <hr>
        
        <div class="row">
            <%
                Connection conn = null;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shopkaro_db?useSSL=false", "root", "Vansh@140103");
                    
                    String sql = "SELECT * FROM products WHERE name LIKE ? OR category LIKE ?";
                    PreparedStatement ps = conn.prepareStatement(sql);
                    
                    String searchParam = "%" + userQuery.trim() + "%";
                    ps.setString(1, searchParam);
                    ps.setString(2, searchParam);
                    
                    ResultSet rs = ps.executeQuery();
                    boolean productFound = false;
                    
                    while(rs.next()) {
                        productFound = true;
            %>
                        <div class="col-md-3 mb-4">
                            <div class="card product-card h-100 shadow-sm">
                                
                                <img src="<%= rs.getString("image") %>" 
                                     class="card-img-top" 
                                     alt="Product Image"
                                     onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=500&auto=format&fit=crop&q=60';">
                                
                                <div class="card-body text-center d-flex flex-column">
                                    <h5 class="card-title text-truncate fw-bold"><%= rs.getString("name") %></h5>
                                    <p class="text-muted small mb-2"><%= rs.getString("category") %></p>
                                    <h6 class="text-danger fw-bold mt-auto">₹<%= rs.getDouble("price") %></h6>
                                    
                                    <form action="CartServlet" method="POST">
                                        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                                        <button type="submit" class="btn btn-warning w-100 mt-2 rounded-pill">Add to Cart</button>
                                    </form>
                                </div>
                            </div>
                        </div>
            <%
                    }
                    
                    if(!productFound) {
                        // Displayed when no database rows match the keyword query
                        out.println("<div class='col-12 text-center mt-5'>");
                        out.println("<h4 class='text-muted'>No products found matching this name or category.</h4>");
                        out.println("<p class='text-muted'>Try searching for something else, like: Electronics, Fashion, Footwear.</p>");
                        out.println("</div>");
                    }
                    
                    conn.close();
                } catch(Exception e) {
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                }
            %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>