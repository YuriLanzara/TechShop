<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.Product" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("productList");
    List<String> categories = (List<String>) request.getAttribute("categoryList");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catalogo - TechShop</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/style.css">
</head>
<body>
    <header>
        <h1>🖥️ TechShop - Catalogo</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/jsp/index.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/catalog">Catalogo</a>
            <a href="${pageContext.request.contextPath}/cart">Carrello</a>
            <a href="${pageContext.request.contextPath}/jsp/login.jsp">Login</a>
            <a href="${pageContext.request.contextPath}/jsp/register.jsp">Registrati</a>
            <a href="${pageContext.request.contextPath}/orders">I miei ordini</a>
        </nav>
    </header>
    <main>
        <h2>🛒 I nostri prodotti</h2>
        
        <!-- Filtri per categoria -->
        <div class="filters">
            <label for="categoryFilter">Filtra per categoria:</label>
            <select id="categoryFilter" onchange="filterProducts()">
                <option value="all">Tutte le categorie</option>
                <% if (categories != null) {
                    for (String cat : categories) { %>
                        <option value="<%= cat %>"><%= cat %></option>
                <%  }
                } %>
            </select>
        </div>
        
        <!-- Griglia prodotti -->
        <div class="products-grid" id="productsGrid">
            <% if (products != null && !products.isEmpty()) {
                for (Product p : products) { %>
                    <div class="product-card" data-category="<%= p.getCategory() %>">
                        <img src="${pageContext.request.contextPath}/images/<%= p.getImageUrl() != null ? p.getImageUrl() : "placeholder.jpg" %>" 
                             alt="<%= p.getName() %>" class="product-image">
                        <h3><%= p.getName() %></h3>
                        <p class="product-price">€ <%= String.format("%.2f", p.getPrice()) %></p>
                        <p class="product-stock">Disponibilità: <%= p.getStock() %> pezzi</p>
                        <button onclick="addToCart(<%= p.getId() %>)" id="add-btn-<%= p.getId() %>">🛒 Aggiungi al carrello</button>
                    </div>
            <%  }
            } else { %>
                <p>Nessun prodotto disponibile.</p>
            <% } %>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 TechShop - Tutti i diritti riservati</p>
    </footer>
    <script src="${pageContext.request.contextPath}/scripts/validation.js"></script>
    <script>
        function filterProducts() {
            var category = document.getElementById('categoryFilter').value;
            var cards = document.querySelectorAll('.product-card');
            
            cards.forEach(function(card) {
                if (category === 'all' || card.dataset.category === category) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
        }
        
        function addToCart(productId) {
            var btn = document.getElementById('add-btn-' + productId);
            btn.disabled = true;
            btn.textContent = '⏳ Caricamento...';
            
            fetch('${pageContext.request.contextPath}/cart', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: 'action=add&productId=' + productId + '&ajax=true'
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    btn.textContent = '✅ Aggiunto!';
                    btn.style.backgroundColor = '#27ae60';
                    // Mostra un piccolo badge con il numero di articoli
                    showNotification('Prodotto aggiunto al carrello!');
                }
                setTimeout(() => {
                    btn.disabled = false;
                    btn.textContent = '🛒 Aggiungi al carrello';
                    btn.style.backgroundColor = '#3498db';
                }, 2000);
            })
            .catch(error => {
                console.error('Errore:', error);
                btn.textContent = '❌ Errore';
                setTimeout(() => {
                    btn.disabled = false;
                    btn.textContent = '🛒 Aggiungi al carrello';
                    btn.style.backgroundColor = '#3498db';
                }, 2000);
            });
        }

        function showNotification(message) {
            var notification = document.createElement('div');
            notification.style.cssText = 'position: fixed; bottom: 20px; right: 20px; background: #27ae60; color: white; padding: 1rem 2rem; border-radius: 5px; box-shadow: 0 2px 10px rgba(0,0,0,0.2); z-index: 1000; font-size: 1.1rem;';
            notification.textContent = '✅ ' + message;
            document.body.appendChild(notification);
            setTimeout(() => {
                notification.remove();
            }, 3000);
        }
    </script>
</body>
</html>