<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.CartItem, model.User" %>
<%
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    User user = (User) session.getAttribute("user");
    String error = (String) request.getAttribute("error");
    double total = 0;
    if (cart != null) {
        for (CartItem item : cart) {
            total += item.getTotalPrice();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - TechShop</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/style.css">
    <style>
        .checkout-container {
            max-width: 800px;
            margin: 2rem auto;
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 1.5rem;
        }
        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 0.3rem;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 0.5rem;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
            outline: none;
            border-color: #3498db;
        }
        .btn-submit {
            background-color: #27ae60;
            color: white;
            border: none;
            padding: 0.8rem 2rem;
            border-radius: 5px;
            font-size: 1.1rem;
            cursor: pointer;
            transition: background 0.3s;
            width: 100%;
        }
        .btn-submit:hover {
            background-color: #219a52;
        }
        .error-msg {
            color: red;
            margin-bottom: 1rem;
            text-align: center;
        }
        .summary {
            background: #f8f9fa;
            padding: 1rem;
            border-radius: 5px;
            margin-bottom: 1.5rem;
        }
        .summary-item {
            display: flex;
            justify-content: space-between;
            padding: 0.3rem 0;
            border-bottom: 1px solid #eee;
        }
        .summary-total {
            font-size: 1.2rem;
            font-weight: bold;
            text-align: right;
            margin-top: 0.5rem;
        }
    </style>
</head>
<body>
    <header>
        <h1>📦 TechShop - Checkout</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/jsp/index.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/catalog">Catalogo</a>
            <a href="${pageContext.request.contextPath}/cart">Carrello</a>
            <% if (user != null) { %>
                <a href="${pageContext.request.contextPath}/orders">I miei ordini</a>
                <span style="color: #27ae60;">Benvenuto, <%= user.getName() %>!</span>
                <a href="${pageContext.request.contextPath}/logout">Logout</a>
            <% } %>
        </nav>
    </header>
    <main>
        <div class="checkout-container">
            <h2>📋 Riepilogo ordine</h2>
            
            <% if (error != null) { %>
                <div class="error-msg"><%= error %></div>
            <% } %>
            
            <div class="summary">
                <h3>Prodotti:</h3>
                <% if (cart != null) {
                    for (CartItem item : cart) { %>
                        <div class="summary-item">
                            <span><%= item.getProduct().getName() %> (x<%= item.getQuantity() %>)</span>
                            <span>€ <%= String.format("%.2f", item.getTotalPrice()) %></span>
                        </div>
                <%  }
                } %>
                <div class="summary-total">
                    Totale: € <%= String.format("%.2f", total) %>
                </div>
            </div>
            
            <form action="${pageContext.request.contextPath}/checkout" method="post" onsubmit="return validateCheckoutForm()">
                <div class="form-group">
                    <label for="shippingAddress">📮 Indirizzo di spedizione:</label>
                    <textarea id="shippingAddress" name="shippingAddress" rows="3" onchange="validateShippingAddress()" oninput="validateShippingAddress()" required>Via Roma 1, 00100 Roma</textarea>
                </div>
                
                <div class="form-group">
                    <label for="paymentMethod">💳 Metodo di pagamento:</label>
                    <select id="paymentMethod" name="paymentMethod" required>
                        <option value="">-- Seleziona --</option>
                        <option value="carta">Carta di credito</option>
                        <option value="paypal">PayPal</option>
                        <option value="bonifico">Bonifico bancario</option>
                        <option value="contanti">Contanti alla consegna</option>
                    </select>
                </div>
                
                <button type="submit" class="btn-submit">✅ Conferma ordine</button>
            </form>
            
            <div style="margin-top: 1rem; text-align: center;">
                <a href="${pageContext.request.contextPath}/cart">← Torna al carrello</a>
            </div>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 TechShop - Tutti i diritti riservati</p>
    </footer>
    <script src="${pageContext.request.contextPath}/scripts/validation.js"></script>
</body>
</html>