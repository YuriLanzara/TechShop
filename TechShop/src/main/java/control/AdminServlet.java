package control;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Order;
import model.OrderDAO;
import model.Product;
import model.ProductDAO;
import model.User;

@WebServlet("/admin/*")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return false;
        User user = (User) session.getAttribute("user");
        return user != null && "admin".equals(user.getRole());
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }
        
        String path = request.getPathInfo();
        
        try {
            ProductDAO productDAO = new ProductDAO();
            OrderDAO orderDAO = new OrderDAO();
            
            if (path == null || path.equals("/") || path.equals("/dashboard")) {
                // Dashboard
                List<Product> products = productDAO.getAllProducts();
                request.setAttribute("productList", products);
                request.getRequestDispatcher("/jsp/admin/dashboard.jsp").forward(request, response);
                
            } else if (path.equals("/products")) {
                // Gestione prodotti
                List<Product> products = productDAO.getAllProducts();
                request.setAttribute("productList", products);
                request.getRequestDispatcher("/jsp/admin/products.jsp").forward(request, response);
                
            } else if (path.equals("/orders")) {
                // Gestione ordini
                String fromDate = request.getParameter("fromDate");
                String toDate = request.getParameter("toDate");
                
                if (fromDate == null || toDate == null || fromDate.isEmpty() || toDate.isEmpty()) {
                    // Default: ultimi 30 giorni
                    java.time.LocalDate today = java.time.LocalDate.now();
                    java.time.LocalDate thirtyDaysAgo = today.minusDays(30);
                    fromDate = thirtyDaysAgo.toString();
                    toDate = today.toString();
                }
                
                List<Order> orders = orderDAO.getAllOrders(fromDate, toDate);
                request.setAttribute("orders", orders);
                request.setAttribute("fromDate", fromDate);
                request.setAttribute("toDate", toDate);
                request.getRequestDispatcher("/jsp/admin/orders.jsp").forward(request, response);
                
            } else {
                response.sendError(404);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500, "Errore database: " + e.getMessage());
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }
        
        String path = request.getPathInfo();
        
        try {
            ProductDAO productDAO = new ProductDAO();
            
            if (path.equals("/products/add")) {
                // Aggiungi prodotto
                String name = request.getParameter("name");
                String description = request.getParameter("description");
                double price = Double.parseDouble(request.getParameter("price"));
                int stock = Integer.parseInt(request.getParameter("stock"));
                String category = request.getParameter("category");
                String imageUrl = request.getParameter("imageUrl");
                
                Product product = new Product();
                product.setName(name);
                product.setDescription(description);
                product.setPrice(price);
                product.setStock(stock);
                product.setCategory(category);
                product.setImageUrl(imageUrl);
                product.setDeleted(false);
                
                productDAO.addProduct(product);
                response.sendRedirect(request.getContextPath() + "/admin/products");
                
            } else if (path.equals("/products/update")) {
                // Modifica prodotto
                int id = Integer.parseInt(request.getParameter("id"));
                String name = request.getParameter("name");
                String description = request.getParameter("description");
                double price = Double.parseDouble(request.getParameter("price"));
                int stock = Integer.parseInt(request.getParameter("stock"));
                String category = request.getParameter("category");
                String imageUrl = request.getParameter("imageUrl");
                
                Product product = new Product();
                product.setId(id);
                product.setName(name);
                product.setDescription(description);
                product.setPrice(price);
                product.setStock(stock);
                product.setCategory(category);
                product.setImageUrl(imageUrl);
                product.setDeleted(false);
                
                productDAO.updateProduct(product);
                response.sendRedirect(request.getContextPath() + "/admin/products");
                
            } else if (path.equals("/products/delete")) {
                // Cancellazione logica
                int id = Integer.parseInt(request.getParameter("id"));
                productDAO.deleteProduct(id);
                response.sendRedirect(request.getContextPath() + "/admin/products");
                
            } else {
                response.sendError(404);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500, "Errore database: " + e.getMessage());
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendError(400, "Dati non validi: " + e.getMessage());
        }
    }
}