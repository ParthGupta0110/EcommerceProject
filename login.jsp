<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | ShopKaro</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { 
            background-color: #f8f9fa; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .login-container {
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card { 
            width: 100%;
            max-width: 420px; 
            padding: 25px; 
            border: none;
            border-radius: 15px; 
            background: #ffffff;
        }
        .btn-custom {
            background-color: #0d6efd;
            border: none;
            padding: 10px;
            font-weight: 600;
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            background-color: #0b5ed7;
            transform: translateY(-1px);
        }
        .form-control {
            border-radius: 8px;
            padding: 10px 15px;
        }
        .form-control:focus {
            box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.15);
        }
    </style>
</head>
<body>

    <!-- Header Include -->
    <%@ include file="header.jsp" %>

    <div class="container login-container">
        <div class="card login-card shadow">
            <div class="card-body">
                <h3 class="card-title text-center mb-4 fw-bold text-dark">Welcome Back</h3>
                <p class="text-muted text-center mb-4" style="font-size: 0.9rem;">Sign in to continue shopping on ShopKaro</p>
                
                <!-- Error Handling Block -->
                <% if(request.getParameter("error") != null) { %>
                    <div class="alert alert-danger d-flex align-items-center justify-content-center border-0 rounded-3" role="alert" style="font-size: 0.9rem;">
                        <svg class="bi flex-shrink-0 me-2" width="16" height="16" fill="currentColor" viewBox="0 0 16 16">
                            <path d="M8.982 1.566a1.13 1.13 0 0 0-1.96 0L.165 13.233c-.457.778.091 1.767.98 1.767h13.713c.889 0 1.438-.99.98-1.767L8.982 1.566zM8 5c.535 0 .954.462.9.995l-.35 3.507a.552.552 0 0 1-1.1 0L7.1 5.995A.905.905 0 0 1 8 5zm.002 6a1 1 0 1 1 0 2 1 1 0 0 1 0-2z"/>
                        </svg>
                        <div>Invalid Email or Password!</div>
                    </div>
                <% } %>
                
                <!-- Success Handling Block (From Registration Redirect) -->
                <% if(request.getParameter("success") != null) { %>
                    <div class="alert alert-success d-flex align-items-center justify-content-center border-0 rounded-3" role="alert" style="font-size: 0.9rem;">
                        <svg class="bi flex-shrink-0 me-2" width="16" height="16" fill="currentColor" viewBox="0 0 16 16">
                            <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0zm-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                        </svg>
                        <div>Account created! Please login.</div>
                    </div>
                <% } %>

                <!-- Login Form mapping to LoginServlet -->
                <form action="LoginServlet" method="POST" autocomplete="off">
                    <div class="mb-3">
                        <label class="form-label fw-medium text-secondary">Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
                    </div>
                    <div class="mb-4">
                        <div class="d-flex justify-content-between">
                            <label class="form-label fw-medium text-secondary">Password</label>
                        </div>
                        <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                    </div>
                    <button type="submit" class="btn btn-primary btn-custom w-100 text-white shadow-sm">Sign In</button>
                </form>
                
                <hr class="my-4 text-muted">
                
                <div class="text-center">
                    <p class="mb-0 text-secondary" style="font-size: 0.9rem;">New to ShopKaro? <a href="Registration.jsp" class="text-primary fw-bold text-decoration-none">Sign up here</a></p>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>