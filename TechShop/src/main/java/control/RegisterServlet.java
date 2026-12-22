package control;

import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;
import model.UserDAO;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String surname = request.getParameter("surname");
        
        // Hash della password (SHA-256)
        String passwordHash = hashPassword(password);
        
        User user = new User();
        user.setEmail(email);
        user.setPasswordHash(passwordHash);
        user.setName(name);
        user.setSurname(surname);
        user.setRole("user");
        
        try {
            UserDAO dao = new UserDAO();
            
            // Verifica se l'email è già registrata
            if (dao.getUserByEmail(email) != null) {
                request.setAttribute("error", "Email già registrata!");
                request.getRequestDispatcher("/jsp/register.jsp").forward(request, response);
                return;
            }
            
            boolean success = dao.registerUser(user);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/jsp/login.jsp?registered=true");
            } else {
                request.setAttribute("error", "Errore durante la registrazione. Riprova.");
                request.getRequestDispatcher("/jsp/register.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Errore del database: " + e.getMessage());
            request.getRequestDispatcher("/jsp/register.jsp").forward(request, response);
        }
    }
    
    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes());
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return null;
        }
    }
}