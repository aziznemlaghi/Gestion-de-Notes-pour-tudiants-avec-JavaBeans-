package dao;

import model.StudentBean;
import model.StudentWithAverage;
import util.DatabaseUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO pour gérer les opérations CRUD sur les étudiants
 * Ne contient AUCUNE logique d'affichage (respecte MVC)
 */
public class StudentDAO {
    
    /**
     * Ajouter un étudiant
     */
    public boolean addStudent(StudentBean student) {
        String query = "INSERT INTO Student (first_name, last_name, email) VALUES (?, ?, ?)";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setString(1, student.getFirstName());
            pstmt.setString(2, student.getLastName());
            pstmt.setString(3, student.getEmail());
            
            int rowsAffected = pstmt.executeUpdate();
            
            if (rowsAffected > 0) {
                // Récupérer l'ID généré
                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    student.setId(rs.getInt(1));
                }
                return true;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    /**
     * Récupérer tous les étudiants
     */
    public List<StudentBean> getAllStudents() {
        List<StudentBean> students = new ArrayList<>();
        String query = "SELECT * FROM Student ORDER BY last_name, first_name";
        
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                StudentBean student = new StudentBean(
                    rs.getInt("id"),
                    rs.getString("first_name"),
                    rs.getString("last_name"),
                    rs.getString("email")
                );
                students.add(student);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return students;
    }
    
    /**
     * Récupérer un étudiant par ID
     */
    public StudentBean getStudentById(int id) {
        String query = "SELECT * FROM Student WHERE id = ?";
        StudentBean student = null;
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                student = new StudentBean(
                    rs.getInt("id"),
                    rs.getString("first_name"),
                    rs.getString("last_name"),
                    rs.getString("email")
                );
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return student;
    }
    
    /**
     * Récupérer tous les étudiants avec leur moyenne
     */
    public List<StudentWithAverage> getAllStudentsWithAverage() {
        List<StudentWithAverage> students = new ArrayList<>();
        String query = 
            "SELECT s.id, s.first_name, s.last_name, s.email, " +
            "COALESCE(AVG(g.score), 0) AS average " +
            "FROM Student s " +
            "LEFT JOIN Grade g ON s.id = g.student_id " +
            "GROUP BY s.id, s.first_name, s.last_name, s.email " +
            "ORDER BY s.last_name, s.first_name";
        
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                StudentWithAverage student = new StudentWithAverage(
                    rs.getInt("id"),
                    rs.getString("first_name"),
                    rs.getString("last_name"),
                    rs.getString("email"),
                    rs.getDouble("average")
                );
                students.add(student);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return students;
    }
    
    /**
     * Calculer la moyenne d'un étudiant
     */
    public double getStudentAverage(int studentId) {
        double average = 0;
        String query = "SELECT AVG(score) AS average FROM Grade WHERE student_id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                average = rs.getDouble("average");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return average;
    }
    
    /**
     * Mettre à jour un étudiant
     */
    public boolean updateStudent(StudentBean student) {
        String query = "UPDATE Student SET first_name = ?, last_name = ?, email = ? WHERE id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, student.getFirstName());
            pstmt.setString(2, student.getLastName());
            pstmt.setString(3, student.getEmail());
            pstmt.setInt(4, student.getId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    /**
     * Supprimer un étudiant
     */
    public boolean deleteStudent(int id) {
        // D'abord supprimer les notes associées
        String deleteGrades = "DELETE FROM Grade WHERE student_id = ?";
        String deleteStudent = "DELETE FROM Student WHERE id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection()) {
            conn.setAutoCommit(false);
            
            try (PreparedStatement pstmt1 = conn.prepareStatement(deleteGrades);
                 PreparedStatement pstmt2 = conn.prepareStatement(deleteStudent)) {
                
                pstmt1.setInt(1, id);
                pstmt1.executeUpdate();
                
                pstmt2.setInt(1, id);
                int rowsAffected = pstmt2.executeUpdate();
                
                conn.commit();
                return rowsAffected > 0;
                
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    /**
     * Vérifier si un email existe déjà
     */
    public boolean emailExists(String email) {
        String query = "SELECT COUNT(*) FROM Student WHERE email = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    /**
     * Obtenir le nombre total d'étudiants
     */
    public int getStudentCount() {
        String query = "SELECT COUNT(*) FROM Student";
        
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
}
