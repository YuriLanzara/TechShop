<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.Order, model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    String fromDate = (String) request.getAttribute("fromDate");
    String toDate = (String) request.getAttribute("toDate");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Ordini - TechShop</title>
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
        .filter-form {
            display: flex;
            gap: 1rem;
            align-items: center;
            flex-wrap: wrap;
            margin-bottom: 1.5rem;
            background: #f8f9fa;
            padding: 1rem;
            border-radius: 8px;
        }
        .filter-form label {
            font-weight: bold;
        }
        .filter-form input {
            padding: 0.5rem;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .filter-form button {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 0.5rem 1.5rem;
            border-radius: 5px;
            cursor: pointer;
        }
        .filter-form button:hover {
            background-color: #2980b9;
        }
        .order-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .order-table th {
            background: #2c3e50;
            color: white;
            padding: 0.8rem;
            text-align: left;
        }
        .order-table td {
            padding: 0.8rem;
            border-bottom: 1px solid #eee;
        }
        .order-table tr:hover {
            background: #f8f9fa;
        }
        .status-pending { color: #f39c12; font-weight: bold; }
        .status-shipped { color: #3498db; font-weight: bold; }
        .status-delivered { color: #27ae60; font-weight: bold; }
        .status-cancelled { color: #e74c3c; font-weight: bold; }
        .btn-detail {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 0.3rem 0.8rem;
            border-radius: 3px;
            cursor: pointer;
            text-decoration: none;
        }
        .btn-detail:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>
    <header>
        <h1>🔐 TechShop - Admin Ordini</h1>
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
            <h2>📋 Gestione Ordini</h2>
            
            <div class="filter-form">
                <form action="${pageContext.request.contextPath}/admin/orders" method="get" style="display: flex; gap: 1rem; flex-wrap: wrap; width: 100%; align-items: center;">
                    <label for="fromDate">Da:</label>
                    <input type="date" id="fromDate" name="fromDate" value="<%= fromDate %>">
                    <label for="toDate">A:</label>
                    <input type="date" id="toDate" name="toDate" value="<%= toDate %>">
                    <button type="submit">Filtra</button>
                </form>
            </div>
            
            <table class="order-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Utente</th>
                        <th>Data</th>
                        <th>Totale</th>
                        <th>Stato</th>
                        <th>Pagamento</th>
                        <th>Azioni</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (orders != null && !orders.isEmpty()) {
                        for (Order o : orders) { %>
                            <tr>
                                <td><%= o.getId() %></td>
                                <td><%= o.getUserId() %></td>
                                <td><%= o.getOrderDate() %></td>
                                <td>€ <%= String.format("%.2f", o.getTotal()) %></td>
                                <td class="status-<%= o.getStatus() %>"><%= o.getStatus().toUpperCase() %></td>
                                <td><%= o.getPaymentMethod() %></td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/order?orderId=<%= o.getId() %>" class="btn-detail">Dettagli</a>
                                </td>
                            </tr>
                    <%  }
                    } else { %>
                        <tr>
                            <td colspan="7" style="text-align: center;">Nessun ordine trovato.</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 TechShop - Area Amministratore</p>
    </footer>
</body>
</html>