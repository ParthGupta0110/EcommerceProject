<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>

<%
    // ====== AUTO-LOGIN VIA COOKIES ENGINE ======
    // Agar current session mein user nahi hai, toh check karo browser mein cookies hain kya
    if (session.getAttribute("userName") == null) {
        Cookie[] cookies = request.getCookies();
        String savedUser = null;
        String savedId = null;
        
        if (cookies != null) {
            for (Cookie c : cookies) {
                if (c.getName().equals("rememberedUser")) {
                    savedUser = c.getValue();
                }
                if (c.getName().equals("rememberedId")) {
                    savedId = c.getValue();
                }
            }
        }
        
        // Agar cookies mil gayi, toh silently session ko wapas recreate kar do
        if (savedUser != null && savedId != null) {
            session.setAttribute("userName", savedUser);
            session.setAttribute("user", savedUser); // Backwards compatibility for older code
            session.setAttribute("userId", Integer.parseInt(savedId));
        }
    }
%>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold text-warning fs-3" href="index.jsp">ShopKaro</a>
        
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#shopKaroNavbar" aria-controls="shopKaroNavbar" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="shopKaroNavbar">
            
            <form action="index.jsp" method="GET" class="d-flex mx-auto my-2 my-lg-0" style="width: 100%; max-width: 450px;">
                <div class="input-group w-100">
                    <input class="form-control" type="search" name="query" placeholder="Search products or categories..." aria-label="Search" style="border-radius: 20px 0 0 20px;" value="<%= request.getParameter("query") != null ? request.getParameter("query") : "" %>">
                    <button class="btn btn-success" type="submit" style="border-radius: 0 20px 20px 0;"><i class="bi bi-search"></i> Search</button>
                </div>
            </form>

            <div class="navbar-nav ms-auto align-items-lg-center">
                
                <a class="nav-link position-relative me-2" href="cart.jsp">
                    <i class="bi bi-cart fs-5"></i> Cart
                    <% 
                        @SuppressWarnings("unchecked")
                        ArrayList<String> headerCart = (ArrayList<String>) session.getAttribute("cart");
                        if (headerCart != null && !headerCart.isEmpty()) {
                    %>
                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" style="font-size: 0.7rem;">
                            <%= headerCart.size() %>
                        </span>
                    <% } %>
                </a>

                <% 
                    String loggedInUser = (String) session.getAttribute("userName");
                    if (loggedInUser != null) { 
                %>
                    <div class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle text-white fw-semibold" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="bi bi-person-circle text-warning"></i> Hi, <%= loggedInUser %>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end shadow border-0" aria-labelledby="userDropdown" style="border-radius: 10px;">
                            <li><a class="dropdown-menu-item dropdown-item py-2" href="orders.jsp"><i class="bi bi-bag-check me-2"></i> My Orders</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-menu-item dropdown-item text-danger py-2" href="LogoutServlet"><i class="bi bi-box-arrow-right me-2"></i> Logout</a></li>
                        </ul>
                    </div>
                <% } else { %>
                    <a class="nav-link btn btn-sm btn-outline-light rounded-pill px-3 text-white my-1 my-lg-0" href="login.jsp">
                        <i class="bi bi-box-arrow-in-right"></i> Login
                    </a>
                <% } %>
                
            </div>
            
        </div>
    </div>
</nav>