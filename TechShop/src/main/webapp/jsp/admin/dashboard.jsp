<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.Product, model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    List<Product> products = (List<Product>) request.getAttribute("productList");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - TechShop</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/style.css">
    <style>
        .admin-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1rem;
        }
        .admin-nav {
            background: #2c3e50;
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 2rem;
            display: flex;
            gap: 1rem;
            flex-wrap: wrap;
        }
        .admin-nav a {
            color: white;
            text-decoration: none;
            padding: 0.5rem 1.5rem;
            border-radius: 5px;
            transition: background 0.3s;
        }
        .admin-nav a:hover {
            background: #34495e;
        }
        .admin-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-top: 2rem;
        }
        .admin-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.3s;
        }
        .admin-card:hover {
            transform: scale(1.05);
        }
        .admin-card a {
            text-decoration: none;
            color: #2c3e50;
            display: block;
        }
        .admin-card h3 {
            margin: 0.5rem 0;
        }
        .admin-card .icon {
            font-size: 3rem;
        }
        .admin-card .count {
            font-size: 2rem;
            font-weight: bold;
            color: #3498db;
        }
    </style>
</head>
<body>
    <header>
        <h1>🔐 TechShop - Admin</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/products">Prodotti</a>
            <a href="${pageContext.request.contextPath}/admin/orders">Ordini</a>
            <span style="color: #27ae60;">Admin: <%= user.getName() %></span>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </nav>
    </header>
    <main>
        <div class="admin-container">
            <h2>📊 Dashboard Amministratore</h2>
            
            <div class="admin-grid">
                <div class="admin-card">
                    <a href="${pageContext.request.contextPath}/admin/products">
                        <div class="icon">📦</div>
                        <h3>Prodotti</h3>
                        <div class="count"><%= products != null ? products.size() : 0 %></div>
                        <p>Gestisci il catalogo</p>
                    </a>
                </div>
                <div class="admin-card">
                    <a href="${pageContext.request.contextPath}/admin/orders">
                        <div class="icon">📋</div>
                        <h3>Ordini</h3>
                        <div class="count">📊</div>
                        <p>Visualizza tutti gli ordini</p>
                    </a>
                </div>
            </div>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 TechShop - Area Amministratore</p>
    </footer>
</body>
</html>