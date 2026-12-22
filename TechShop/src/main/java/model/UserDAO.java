package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {

    // Metodo per registrare un nuovo utente
    public boolean registerUser(User user) throws SQLException {
        String sql = "INSERT INTO users (email, password_hash, name, surname, role) VALUES (?, ?, ?, ?, 'user')";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, user.getEmail());
            ps.setString(2, user.getPasswordHash());
            ps.setString(3, user.getName());
            ps.setString(4, user.getSurname());
            
            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }

    // Metodo per trovare un utente per email
    public User getUserByEmail(String email) throws SQLException {
        String sql = "SELECT * FROM users WHERE email = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setEmail(rs.getString("email"));
                    user.setPasswordHash(rs.getString("password_hash"));
                    user.setName(rs.getString("name"));
                    user.setSurname(rs.getString("surname"));
                    user.setRole(rs.getString("role"));
                    user.setActive(rs.getBoolean("active"));
                    user.setCreatedAt(rs.getString("created_at"));
                    return user;
                }
            }
        }
        return null;
    }

    // Metodo per verificare le credenziali
    public User checkCredentials(String email, String passwordHash) throws SQLException {
        String sql = "SELECT * FROM users WHERE email = ? AND password_hash = ? AND active = true";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, email);
            ps.setString(2, passwordHash);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setEmail(rs.getString("email"));
                    user.setPasswordHash(rs.getString("password_hash"));
                    user.setName(rs.getString("name"));
                    user.setSurname(rs.getString("surname"));
                    user.setRole(rs.getString("role"));
                    user.setActive(rs.getBoolean("active"));
                    user.setCreatedAt(rs.getString("created_at"));
                    return user;
                }
            }
        }
        return null;
    }
}