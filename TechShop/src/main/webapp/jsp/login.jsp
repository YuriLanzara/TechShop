<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String error = (String) request.getAttribute("error");
    String registered = request.getParameter("registered");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - TechShop</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/style.css">
    <style>
        .login-form {
            max-width: 400px;
            margin: 2rem auto;
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .login-form h2 {
            text-align: center;
            margin-bottom: 1.5rem;
        }
        .form-group {
            margin-bottom: 1rem;
        }
        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 0.3rem;
        }
        .form-group input {
            width: 100%;
            padding: 0.5rem;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }
        .form-group input:focus {
            outline: none;
            border-color: #3498db;
        }
        .btn-submit {
            width: 100%;
            background-color: #3498db;
            color: white;
            border: none;
            padding: 0.7rem;
            border-radius: 5px;
            font-size: 1.1rem;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn-submit:hover {
            background-color: #2980b9;
        }
        .error-msg {
            color: red;
            text-align: center;
            margin-bottom: 1rem;
        }
        .success-msg {
            color: green;
            text-align: center;
            margin-bottom: 1rem;
        }
        .register-link {
            text-align: center;
            margin-top: 1rem;
        }
    </style>
</head>
<body>
    <header>
        <h1>🖥️ TechShop</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/jsp/index.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/catalog">Catalogo</a>
            <a href="${pageContext.request.contextPath}/cart">Carrello</a>
            <a href="${pageContext.request.contextPath}/jsp/login.jsp">Login</a>
            <a href="${pageContext.request.contextPath}/jsp/register.jsp">Registrati</a>
        </nav>
    </header>
    <main>
        <div class="login-form">
            <h2>🔐 Login</h2>
            
            <% if (error != null) { %>
                <div class="error-msg"><%= error %></div>
            <% } %>
            
            <% if (registered != null && registered.equals("true")) { %>
                <div class="success-msg">✅ Registrazione completata! Ora puoi fare il login.</div>
            <% } %>
            
            <form action="${pageContext.request.contextPath}/login" method="post" onsubmit="return validateLoginForm()">
                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" onchange="validateEmail()" oninput="validateEmail()" required>
                </div>
                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" id="password" name="password" onchange="validatePasswordLogin()" oninput="validatePasswordLogin()" required>
                </div>
                <button type="submit" class="btn-submit">Accedi</button>
            </form>
            
            <div class="register-link">
                Non hai un account? <a href="${pageContext.request.contextPath}/jsp/register.jsp">Registrati qui</a>
            </div>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 TechShop - Tutti i diritti riservati</p>
    </footer>
    <script src="${pageContext.request.contextPath}/scripts/validation.js"></script>
</body>
</html>