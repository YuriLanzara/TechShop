<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.Order, model.OrderItem, model.User" %>
<%
    Order order = (Order) request.getAttribute("order");
    List<OrderItem> items = (List<OrderItem>) request.getAttribute("items");
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dettaglio ordine - TechShop</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/style.css">
    <style>
        .detail-container {
            max-width: 800px;
            margin: 2rem auto;
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .detail-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #2c3e50;
            padding-bottom: 0.5rem;
            margin-bottom: 1.5rem;
        }
        .order-item {
            display: flex;
            justify-content: space-between;
            padding: 0.5rem 0;
            border-bottom: 1px solid #eee;
        }
        .order-total {
            font-size: 1.3rem;
            font-weight: bold;
            text-align: right;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 2px solid #2c3e50;
        }
        .status-pending { background: #f39c12; color: white; padding: 0.2rem 0.8rem; border-radius: 20px; }
        .status-shipped { background: #3498db; color: white; padding: 0.2rem 0.8rem; border-radius: 20px; }
        .status-delivered { background: #27ae60; color: white; padding: 0.2rem 0.8rem; border-radius: 20px; }
        .status-cancelled { background: #e74c3c; color: white; padding: 0.2rem 0.8rem; border-radius: 20px; }
        .btn-back {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 0.5rem 1.5rem;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn-back:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>
    <header>
        <h1>📦 TechShop - Dettaglio ordine</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/jsp/index.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/catalog">Catalogo</a>
            <a href="${pageContext.request.contextPath}/cart">Carrello</a>
            <a href="${pageContext.request.contextPath}/orders">I miei ordini</a>
            <% if (user != null) { %>
                <span style="color: #27ae60;">Benvenuto, <%= user.getName() %>!</span>
                <a href="${pageContext.request.contextPath}/logout">Logout</a>
            <% } %>
        </nav>
    </header>
    <main>
        <div class="detail-container">
            <div class="detail-header">
                <h2>Ordine #<%= order.getId() %></h2>
                <span class="status-<%= order.getStatus() %>"><%= order.getStatus().toUpperCase() %></span>
            </div>
            
            <p><strong>📅 Data:</strong> <%= order.getOrderDate() %></p>
            <p><strong>📮 Spedizione:</strong> <%= order.getShippingAddress() %></p>
            <p><strong>💳 Pagamento:</strong> <%= order.getPaymentMethod() %></p>
            
            <h3 style="margin-top: 1.5rem;">Prodotti:</h3>
            <% if (items != null) {
                for (OrderItem item : items) { %>
                    <div class="order-item">
                        <span><%= item.getProductName() %> (x<%= item.getQuantity() %>)</span>
                        <span>€ <%= String.format("%.2f", item.getTotalPrice()) %></span>
                    </div>
            <%  }
            } %>
            
            <div class="order-total">
                Totale: € <%= String.format("%.2f", order.getTotal()) %>
            </div>
            
            <div style="margin-top: 1.5rem; text-align: center;">
                <a href="${pageContext.request.contextPath}/orders" class="btn-back">← Torna ai miei ordini</a>
            </div>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 TechShop - Tutti i diritti riservati</p>
    </footer>
</body>
</html>