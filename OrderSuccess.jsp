<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Placed Successfully | ShopKaro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
        .success-card { max-width: 550px; margin: 80px auto; border-radius: 20px; border: none; }
        .checkmark-circle { width: 80px; height: 80px; background-color: #d1e7dd; color: #0f5132; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container px-4">
        <div class="card success-card shadow-lg p-4 p-md-5 bg-white text-center">
            <div class="card-body">
                <div class="checkmark-circle mb-4 animate__animated animate__zoomIn">
                    <i class="bi bi-check-lg fs-1"></i>
                </div>
                
                <h2 class="fw-bold text-dark mb-2">Order Placed Successfully! 🎉</h2>
                <p class="text-muted mb-4">Thank you for shopping with ShopKaro. Your order data has been verified and recorded in our transactional layer.</p>
                
                <div class="bg-light p-4 rounded-4 text-start mb-4 border border-1">
                    <h5 class="fw-bold text-secondary mb-3" style="font-size: 0.95rem; text-transform: uppercase; letter-spacing: 0.5px;">Transaction Details</h5>
                    
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Order Status:</span>
                        <span class="badge bg-success rounded-pill px-3 align-self-center">Confirmed</span>
                    </div>
                    
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Order ID Reference:</span>
                        <span class="fw-bold text-dark">#<%= request.getAttribute("orderId") != null ? request.getAttribute("orderId") : "N/A" %></span>
                    </div>
                    
                    <hr class="text-muted my-2">
                    
                    <div class="d-flex justify-content-between">
                        <span class="fs-6 fw-bold text-dark">Amount Charged:</span>
                        <% 
                            Object totalAmt = request.getAttribute("totalAmount");
                            int formattedTotal = 0;
                            if (totalAmt instanceof Double) {
                                formattedTotal = ((Double) totalAmt).intValue();
                            } else if (totalAmt instanceof Integer) {
                                formattedTotal = (Integer) totalAmt;
                            }
                        %>
                        <span class="fs-5 fw-bold text-danger">₹<%= formattedTotal %></span>
                    </div>
                </div>
                
                <div class="row g-2">
                    <div class="col-100">
                        <a href="index.jsp" class="btn btn-primary w-100 rounded-pill fw-bold py-2 shadow-sm">Continue Shopping 🛒</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>