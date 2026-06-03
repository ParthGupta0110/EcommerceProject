<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>ShopKaro | Discover Products</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f9; font-family: 'Segoe UI', sans-serif; }
        .filter-sidebar { background: #ffffff; padding: 20px; border-radius: 16px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); min-height: 500px; }
        .products-container { background: #ffffff; padding: 25px; border-radius: 16px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        .product-card { transition: transform 0.3s, box-shadow 0.3s; border-radius: 12px; border: 1px solid #e9ecef; overflow: hidden; }
        .product-card:hover { transform: translateY(-5px); box-shadow: 0 8px 24px rgba(0,0,0,0.1); }
        .card-img-top { height: 200px; object-fit: contain; padding: 15px; background-color: #fff; }
        .price-text { color: #2b2b2b; font-weight: 700; font-size: 1.1rem; }
        .btn-warning { background-color: #ffc107; border: none; font-weight: 600; }
        .btn-warning:hover { background-color: #e0a800; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <%
        // Catching parameters from filters and search bar
        String userQuery = request.getParameter("query");
        String[] selectedCategories = request.getParameterValues("category");
        String priceRange = request.getParameter("priceRange");

        if (priceRange == null) priceRange = "all";
        List<String> catList = (selectedCategories != null) ? Arrays.asList(selectedCategories) : new ArrayList<>();
    %>

    <div class="container-fluid px-5 mt-4">
        <div class="row">
            
            <div class="col-md-3 mb-4">
                <div class="filter-sidebar">
                    <form action="index.jsp" method="GET">
                        <% if (userQuery != null && !userQuery.trim().isEmpty()) { %>
                            <input type="hidden" name="query" value="<%= userQuery %>">
                        <% } %>

                        <h5 class="fw-bold mb-3">Filters <span class="small">⚙️</span></h5>
                        
                        <div class="mb-4">
                            <h6 class="fw-bold text-muted mb-2">Category</h6>
                            <div class="form-check mb-1">
                                <input class="form-check-input" type="checkbox" name="category" value="Electronics" id="cat1" <%= catList.contains("Electronics") ? "checked" : "" %>>
                                <label class="form-check-label" for="cat1">Electronics</label>
                            </div>
                            <div class="form-check mb-1">
                                <input class="form-check-input" type="checkbox" name="category" value="Fashion" id="cat2" <%= catList.contains("Fashion") ? "checked" : "" %>>
                                <label class="form-check-label" for="cat2">Fashion</label>
                            </div>
                            <div class="form-check mb-1">
                                <input class="form-check-input" type="checkbox" name="category" value="Footwear" id="cat3" <%= catList.contains("Footwear") ? "checked" : "" %>>
                                <label class="form-check-label" for="cat3">Footwear</label>
                            </div>
                            <div class="form-check mb-2">
                                <input class="form-check-input" type="checkbox" name="category" value="Accessories" id="cat4" <%= catList.contains("Accessories") ? "checked" : "" %>>
                                <label class="form-check-label" for="cat4">Accessories</label>
                            </div>
                        </div>

                        <div class="mb-4">
                            <h6 class="fw-bold text-muted mb-2">Price Range</h6>
                            <div class="form-check mb-1">
                                <input class="form-check-input" type="radio" name="priceRange" value="all" id="priceAll" <%= priceRange.equals("all") ? "checked" : "" %>>
                                <label class="form-check-label" for="priceAll">All Prices</label>
                            </div>
                            <div class="form-check mb-1">
                                <input class="form-check-input" type="radio" name="priceRange" value="under1000" id="price1" <%= priceRange.equals("under1000") ? "checked" : "" %>>
                                <label class="form-check-label" for="price1">Under ₹1,000</label>
                            </div>
                            <div class="form-check mb-1">
                                <input class="form-check-input" type="radio" name="priceRange" value="1000to3000" id="price2" <%= priceRange.equals("1000to3000") ? "checked" : "" %>>
                                <label class="form-check-label" for="price2">₹1,000 - ₹3,000</label>
                            </div>
                            <div class="form-check mb-3">
                                <input class="form-check-input" type="radio" name="priceRange" value="over3000" id="price3" <%= priceRange.equals("over3000") ? "checked" : "" %>>
                                <label class="form-check-label" for="price3">Over ₹3,000</label>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary w-100 rounded-pill mb-2">Apply Filters</button>
                        <a href="index.jsp" class="btn btn-outline-secondary w-100 rounded-pill">Clear All</a>
                    </form>
                </div>
            </div>

            <div class="col-md-9 mb-4">
                <div class="products-container">
                    <h3 class="fw-bold mb-4">Discover Products</h3>
                    
                    <div class="row row-cols-1 row-cols-md-3 g-4">
                        <%
                            Connection conn = null;
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shopkaro_db?useSSL=false", "root", "Vansh@140103");

                                // Dynamic Query building start
                                StringBuilder queryBuilder = new StringBuilder("SELECT * FROM products WHERE 1=1");
                                List<Object> queryParams = new ArrayList<>();

                                // 1. Filter by search query from search bar
                                if (userQuery != null && !userQuery.trim().isEmpty()) {
                                    queryBuilder.append(" AND (name LIKE ? OR category LIKE ?)");
                                    String searchParam = "%" + userQuery.trim() + "%";
                                    queryParams.add(searchParam);
                                    queryParams.add(searchParam);
                                }

                                // 2. Filter by sidebar category checkboxes
                                if (selectedCategories != null && selectedCategories.length > 0) {
                                    queryBuilder.append(" AND category IN (");
                                    for (int i = 0; i < selectedCategories.length; i++) {
                                        queryBuilder.append("?");
                                        queryParams.add(selectedCategories[i]);
                                        if (i < selectedCategories.length - 1) queryBuilder.append(",");
                                    }
                                    queryBuilder.append(")");
                                }

                                // 3. Filter by price range radio buttons
                                if (priceRange.equals("under1000")) {
                                    queryBuilder.append(" AND price < 1000");
                                } else if (priceRange.equals("1000to3000")) {
                                    queryBuilder.append(" AND price BETWEEN 1000 AND 3000");
                                } else if (priceRange.equals("over3000")) {
                                    queryBuilder.append(" AND price > 3000");
                                }

                                PreparedStatement ps = conn.prepareStatement(queryBuilder.toString());
                                for (int i = 0; i < queryParams.size(); i++) {
                                    ps.setObject(i + 1, queryParams.get(i));
                                }

                                ResultSet rs = ps.executeQuery();
                                boolean hasProducts = false;

                                while (rs.next()) {
                                    String imgUrl = rs.getString("image");
                                    
                                    // Backend Check: Agar database mein photo link null ya khali "" hai toh loop skip karo
                                    if (imgUrl == null || imgUrl.trim().isEmpty()) {
                                        continue;
                                    }
                                    
                                    hasProducts = true;
                        %>
                                    <div class="col">
                                        <div class="card product-card h-100 text-center">
                                            <img src="<%= imgUrl %>" class="card-img-top" alt="Product Image" onerror="this.closest('.col').remove();">
                                            <div class="card-body d-flex flex-column">
                                                <h6 class="card-title text-truncate fw-bold mb-1"><%= rs.getString("name") %></h6>
                                                <p class="text-muted small mb-2"><%= rs.getString("category") %></p>
                                                <p class="price-text mt-auto mb-3">₹<%= rs.getDouble("price") %></p>
                                                
                                                <form action="CartServlet" method="POST">
                                                    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                                                    <button type="submit" class="btn btn-warning btn-sm w-100 rounded-pill py-2">Add to Cart</button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                        <%
                                }
                                if (!hasProducts) {
                        %>
                                    <div class="col-12 text-center py-5">
                                        <h5 class="text-muted">Oops! No products matched your criteria.</h5>
                                        <p class="text-muted small">Try adjusting your filters or search keywords.</p>
                                    </div>
                        <%
                                }
                                conn.close();
                            } catch (Exception e) {
                                out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                            }
                        %>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="js/index.js"></script>
</body>
</html>