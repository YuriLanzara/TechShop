<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.CartItem, model.User" %>
<%
    List<CartItem> cart = (List<CartItem>) request.getAttribute("cart");
    User user = (User) session.getAttribute("user");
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
    <title>Carrello - TechShop</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/style.css">
    <style>
        .cart-container {
            max-width: 900px;
            margin: 2rem auto;
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .cart-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid #eee;
            padding: 1rem 0;
        }
        .cart-item:last-child {
            border-bottom: none;
        }
        .cart-item-info {
            flex: 1;
        }
        .cart-item-info h3 {
            margin: 0;
            color: #2c3e50;
        }
        .cart-item-info p {
            margin: 0.3rem 0;
            color: #7f8c8d;
        }
        .cart-item-price {
            font-weight: bold;
            color: #27ae60;
            margin: 0 1rem;
        }
        .cart-item-actions {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .cart-item-actions input {
            width: 50px;
            padding: 0.3rem;
            text-align: center;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .btn-remove {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 0.3rem 0.8rem;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-remove:hover {
            background-color: #c0392b;
        }
        .btn-checkout {
            background-color: #27ae60;
            color: white;
            border: none;
            padding: 0.8rem 2rem;
            border-radius: 5px;
            font-size: 1.1rem;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn-checkout:hover {
            background-color: #219a52;
        }
        .cart-total {
            text-align: right;
            font-size: 1.3rem;
            font-weight: bold;
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 2px solid #2c3e50;
        }
        .empty-cart {
            text-align: center;
            padding: 3rem 0;
            color: #7f8c8d;
        }
        .empty-cart h2 {
            color: #2c3e50;
        }
        .btn-continue {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 0.5rem 1.5rem;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn-continue:hover {
            background-color: #2980b9;
        }
        .btn-clear {
            background-color: #e67e22;
            color: white;
            border: none;
            padding: 0.5rem 1.5rem;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-clear:hover {
            background-color: #d35400;
        }
        .cart-actions {
            display: flex;
            gap: 1rem;
            justify-content: space-between;
            margin-top: 1rem;
        }
        .error-msg {
            color: red;
            text-align: center;
            margin: 1rem 0;
        }
    </style>
</head>
<body>
    <header>
        <h1>🛒 TechShop - Carrello</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/jsp/index.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/catalog">Catalogo</a>
            <a href="${pageContext.request.contextPath}/cart">Carrello</a>
            <a href="${pageContext.request.contextPath}/orders">I miei ordini</a>
            <% if (user != null) { %>
                <span style="color: #27ae60;">Benvenuto, <%= user.getName() %>!</span>
                <a href="${pageContext.request.contextPath}/logout">Logout</a>
            <% } else { %>
                <a href="${pageContext.request.contextPath}/jsp/login.jsp">Login</a>
                <a href="${pageContext.request.contextPath}/jsp/register.jsp">Registrati</a>
            <% } %>
        </nav>
    </header>
    <main>
        <div class="cart-container">
            <h2>🛒 Il tuo carrello</h2>
            
            <% if (cart == null || cart.isEmpty()) { %>
                <div class="empty-cart">
                    <h2>Il carrello è vuoto</h2>
                    <p>Non hai ancora aggiunto prodotti.</p>
                    <a href="${pageContext.request.contextPath}/catalog" class="btn-continue">Continua lo shopping</a>
                </div>
            <% } else { %>
                <% for (CartItem item : cart) { %>
                    <div class="cart-item" id="cart-item-<%= item.getProduct().getId() %>">
                        <div class="cart-item-info">
                            <h3><%= item.getProduct().getName() %></h3>
                            <p><%= item.getProduct().getCategory() %></p>
                        </div>
                        <div class="cart-item-price">
                            € <%= String.format("%.2f", item.getProduct().getPrice()) %>
                        </div>
                        <div class="cart-item-actions">
                            <label>Q.tà:</label>
                            <input type="number" 
                                   id="qty-<%= item.getProduct().getId() %>" 
                                   value="<%= item.getQuantity() %>" 
                                   min="1" 
                                   max="<%= item.getProduct().getStock() %>"
                                   onchange="updateQuantity(<%= item.getProduct().getId() %>, this.value)">
                            <button class="btn-remove" onclick="removeFromCart(<%= item.getProduct().getId() %>)">✕</button>
                        </div>
                    </div>
                <% } %>
                
                <div class="cart-total">
                    Totale: € <%= String.format("%.2f", total) %>
                </div>
                
                <div class="cart-actions">
                    <div>
                        <button class="btn-clear" onclick="clearCart()">🗑️ Svuota carrello</button>
                        <a href="${pageContext.request.contextPath}/catalog" class="btn-continue" style="margin-left: 0.5rem;">Continua shopping</a>
                    </div>
                    <div>
                        <% if (user != null) { %>
                            <button class="btn-checkout" onclick="checkout()">✅ Procedi all'acquisto</button>
                        <% } else { %>
                            <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="btn-checkout" style="text-decoration: none; display: inline-block;">
                                🔐 Accedi per acquistare
                            </a>
                        <% } %>
                    </div>
                </div>
            <% } %>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 TechShop - Tutti i diritti riservati</p>
    </footer>
    
    <script>
        function updateQuantity(productId, quantity) {
            if (quantity < 1) {
                alert('La quantità deve essere almeno 1');
                return;
            }
            
            fetch('${pageContext.request.contextPath}/cart', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: 'action=update&productId=' + productId + '&quantity=' + quantity + '&ajax=true'
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    location.reload();
                }
            })
            .catch(error => console.error('Errore:', error));
        }
        
        function removeFromCart(productId) {
            if (!confirm('Rimuovere questo prodotto dal carrello?')) return;
            
            fetch('${pageContext.request.contextPath}/cart', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: 'action=remove&productId=' + productId + '&ajax=true'
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    location.reload();
                }
            })
            .catch(error => console.error('Errore:', error));
        }
        
        function clearCart() {
            if (!confirm('Svuotare tutto il carrello?')) return;
            
            fetch('${pageContext.request.contextPath}/cart', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: 'action=clear&ajax=true'
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    location.reload();
                }
            })
            .catch(error => console.error('Errore:', error));
        }
        
        function checkout() {
            window.location.href = '${pageContext.request.contextPath}/checkout';
        }
    </script>
</body>
</html>