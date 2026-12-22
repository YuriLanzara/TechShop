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
import model.OrderItem;
import model.User;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }
        
        String orderIdParam = request.getParameter("orderId");
        
        try {
            OrderDAO orderDAO = new OrderDAO();
            
            if (orderIdParam != null) {
                // Dettaglio di un singolo ordine
                int orderId = Integer.parseInt(orderIdParam);
                Order order = orderDAO.getOrderById(orderId);
                
                if (order == null || order.getUserId() != user.getId()) {
                    response.sendError(403, "Ordine non trovato.");
                    return;
                }
                
                List<OrderItem> items = orderDAO.getOrderItems(orderId);
                request.setAttribute("order", order);
                request.setAttribute("items", items);
                request.getRequestDispatcher("/jsp/orderDetail.jsp").forward(request, response);
                
            } else {
                // Lista di tutti gli ordini
                List<Order> orders = orderDAO.getOrdersByUserId(user.getId());
                request.setAttribute("orders", orders);
                request.getRequestDispatcher("/jsp/orders.jsp").forward(request, response);
            }
            
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            response.sendError(500, "Errore: " + e.getMessage());
        }
    }
}