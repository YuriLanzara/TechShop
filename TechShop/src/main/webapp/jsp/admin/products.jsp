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
    <title>Admin Prodotti - TechShop</title>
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
        .btn-add {
            background-color: #27ae60;
            color: white;
            border: none;
            padding: 0.5rem 1.5rem;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1rem;
        }
        .btn-add:hover {
            background-color: #219a52;
        }
        .product-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .product-table th {
            background: #2c3e50;
            color: white;
            padding: 0.8rem;
            text-align: left;
        }
        .product-table td {
            padding: 0.8rem;
            border-bottom: 1px solid #eee;
        }
        .product-table tr:hover {
            background: #f8f9fa;
        }
        .btn-edit {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 0.3rem 0.8rem;
            border-radius: 3px;
            cursor: pointer;
        }
        .btn-edit:hover {
            background-color: #2980b9;
        }
        .btn-delete {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 0.3rem 0.8rem;
            border-radius: 3px;
            cursor: pointer;
        }
        .btn-delete:hover {
            background-color: #c0392b;
        }
        .toolbar {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
            align-items: center;
        }
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            z-index: 1000;
            justify-content: center;
            align-items: center;
        }
        .modal-content {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            max-width: 500px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
        }
        .modal-content h2 {
            margin-top: 0;
        }
        .modal-content .form-group {
            margin-bottom: 1rem;
        }
        .modal-content .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 0.3rem;
        }
        .modal-content .form-group input,
        .modal-content .form-group textarea,
        .modal-content .form-group select {
            width: 100%;
            padding: 0.5rem;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }
        .modal-content .btn-submit {
            background-color: #27ae60;
            color: white;
            border: none;
            padding: 0.7rem;
            border-radius: 5px;
            width: 100%;
            font-size: 1.1rem;
            cursor: pointer;
        }
        .modal-content .btn-submit:hover {
            background-color: #219a52;
        }
        .modal-content .btn-close {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 5px;
            cursor: pointer;
            float: right;
        }
        .modal-content .btn-close:hover {
            background-color: #c0392b;
        }
    </style>
</head>
<body>
    <header>
        <h1>🔐 TechShop - Admin Prodotti</h1>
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
            <div class="toolbar">
                <h2>📦 Gestione Prodotti</h2>
                <button class="btn-add" onclick="openAddModal()">➕ Aggiungi prodotto</button>
            </div>
            
            <table class="product-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Categoria</th>
                        <th>Prezzo</th>
                        <th>Stock</th>
                        <th>Azioni</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (products != null) {
                        for (Product p : products) { %>
                            <tr>
                                <td><%= p.getId() %></td>
                                <td><%= p.getName() %></td>
                                <td><%= p.getCategory() %></td>
                                <td>€ <%= String.format("%.2f", p.getPrice()) %></td>
                                <td><%= p.getStock() %></td>
                                <td>
                                    <button class="btn-edit" onclick="openEditModal(<%= p.getId() %>)">✏️</button>
                                    <button class="btn-delete" onclick="deleteProduct(<%= p.getId() %>)">🗑️</button>
                                </td>
                            </tr>
                    <%  }
                    } else { %>
                        <tr>
                            <td colspan="6" style="text-align: center;">Nessun prodotto trovato.</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>
    
    <!-- Modal Aggiungi/Modifica -->
    <div id="productModal" class="modal">
        <div class="modal-content">
            <button class="btn-close" onclick="closeModal()">✕</button>
            <h2 id="modalTitle">Aggiungi prodotto</h2>
            <form id="productForm" action="${pageContext.request.contextPath}/admin/products/add" method="post">
                <input type="hidden" id="productId" name="id" value="">
                <div class="form-group">
                    <label for="name">Nome:</label>
                    <input type="text" id="name" name="name" required>
                </div>
                <div class="form-group">
                    <label for="description">Descrizione:</label>
                    <textarea id="description" name="description" rows="3"></textarea>
                </div>
                <div class="form-group">
                    <label for="price">Prezzo (€):</label>
                    <input type="number" id="price" name="price" step="0.01" required>
                </div>
                <div class="form-group">
                    <label for="stock">Stock:</label>
                    <input type="number" id="stock" name="stock" required>
                </div>
                <div class="form-group">
                    <label for="category">Categoria:</label>
                    <input type="text" id="category" name="category">
                </div>
                <div class="form-group">
                    <label for="imageUrl">URL Immagine:</label>
                    <input type="text" id="imageUrl" name="imageUrl" placeholder="es. cpu_intel.jpg">
                </div>
                <button type="submit" class="btn-submit">Salva</button>
            </form>
        </div>
    </div>
    
    <footer>
        <p>&copy; 2026 TechShop - Area Amministratore</p>
    </footer>
    
    <script>
        function openAddModal() {
            document.getElementById('modalTitle').textContent = '➕ Aggiungi prodotto';
            document.getElementById('productForm').action = '${pageContext.request.contextPath}/admin/products/add';
            document.getElementById('productId').value = '';
            document.getElementById('name').value = '';
            document.getElementById('description').value = '';
            document.getElementById('price').value = '';
            document.getElementById('stock').value = '';
            document.getElementById('category').value = '';
            document.getElementById('imageUrl').value = '';
            document.getElementById('productModal').style.display = 'flex';
        }
        
        function openEditModal(id) {
            // Carica i dati del prodotto via AJAX e popola il form
            // Per semplicità, redirect alla pagina di modifica
            window.location.href = '${pageContext.request.contextPath}/admin/products/edit?id=' + id;
        }
        
        function closeModal() {
            document.getElementById('productModal').style.display = 'none';
        }
        
        function deleteProduct(id) {
            if (!confirm('Sei sicuro di voler eliminare questo prodotto?')) return;
            window.location.href = '${pageContext.request.contextPath}/admin/products/delete?id=' + id;
        }
    </script>
</body>
</html>