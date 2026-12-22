<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TechShop - Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/style.css">
</head>
<body>
    <header>
        <h1>🖥️ TechShop</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/jsp/index.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/catalog">Catalogo</a>
            <a href="${pageContext.request.contextPath}/cart">Carrello</a>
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
        <h2>Benvenuto su TechShop</h2>
        <p>I migliori componenti hardware per il tuo PC!</p>
        <p>Naviga nel catalogo per scoprire le nostre offerte.</p>
        
        <div style="text-align: center; margin-top: 2rem;">
            <a href="${pageContext.request.contextPath}/catalog" style="background-color: #3498db; color: white; padding: 0.8rem 2rem; border-radius: 5px; text-decoration: none; display: inline-block;">
                🛒 Vedi il catalogo
            </a>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 TechShop - Tutti i diritti riservati</p>
    </footer>
</body>
</html>